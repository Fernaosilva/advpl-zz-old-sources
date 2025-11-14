#include "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MSD2520  ³ Autor ³ANTONIO CORDEIRO              ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto Entrada Exclusao Nota Venda                          ³±±
±±³          ³ Estorna Mov. Interna para produtos com opcao de requisita  ³±±
±±³          ³ igual a "S"                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Exclusivo para Template                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function Msd2520()

Local _aArea	:= GetArea()
Local _nModulo
Local aMSD2520:= {}
Local nI		:= 0
Local cMv_par
Local cNumOp
Local aProd	:={}
Local nCont	:=0
Local cMvEstZero	:= SUPERGETMV('MV_ESTZERO',.F.,'  ')
Local cMVTmpRv	:= SUBSTR(SUPERGETMV('MV_TMPRV',,'  '),1,3)
Local cMVTmpVes	:= SUBSTR(SUPERGETMV('MV_TMPRVES',,'  '),5,3)
Local lRet 	:= .T.

Private lMsErroAuto := .F.

If HasTemplate("DCLEST")
	if AllTrim(GetMV("MV_T_REQAU"))=="S" .AND. SB1->B1_X_REQUI =="S" .AND. SF4->F4_ESTOQUE == 'S'
		If ExistBlock("DCEPROAUT")
			lRet := ExecBlock("DCEPROAUT",.F.,.F.)
			If Valtype(lRet) <> "L"
				lRet := .T.
			Endif
		EndIf 
		If lRet
			//Salvar variaveis existentes
			For ni := 1 to 100
				cMv_par := "mv_par"+StrZero(ni,2)
				If Type(cMv_par) == "U"
					Exit
				ElseIf ValType(&(cMv_par)) <> "U"
					Aadd(aMSD2520,&(cMv_par))
				EndIf
			Next ni
		
			cNumOp := Left(If(Empty(SD2->D2_OP),SD2->D2_DOC,SD2->D2_OP),6)
	
		    _nModulo := nModulo 
		    nModulo  := 4 
			//estorna producao
			aVetor:={{"D3_OP",PadR(cNumOp + SD2->D2_ITEM + "001",TamSx3("D3_OP")[1]),NIL},; 
					{"D3_COD",SD2->D2_COD,NIL},;
					{"D3_LOCAL",SD2->D2_LOCAL,NIL}}
			MSExecAuto({|x,y| mata250(x,y)},aVetor,5)
			If lMsErroAuto
				MOSTRAERRO()
				Aviso(OemToAnsi("Aviso - DCL"),OemToAnsi("A Exclusão do Documento de Saída não será concluida devido aos erros apresentados."),{"Ok"})
				lContDCL := .F.
				Return()
			Endif
			
			//exclusao da ordem de produçao
			aVetor1:={{"C2_ITEM",SD2->D2_ITEM,NIL},;
					{"C2_NUM",cNumOp,NIL},;
					{"C2_PRODUTO",SD2->D2_COD,NIL},;
					{"C2_LOCAL",SD2->D2_LOCAL,NIL}}
			MSExecAuto({|x,y| mata650(x,y)},aVetor1,5)
			If lMsErroAuto
				MOSTRAERRO()
				Aviso(OemToAnsi("Aviso - DCL"),OemToAnsi("A Exclusão do Documento de Saída não será concluida devido aos erros apresentados."),{"Ok"})
				lContDCL := .F.
				Return()
			Endif
			
			nModulo := _nModulo 
		
			//Restaura variaveis existentes
			For ni := 1 to Len(aMSD2520)
				cMv_par := "mv_par"+StrZero(ni,2)			
				&(cMv_par) := aMSD2520[ni]
			Next ni
		EndIf 

	EndIf
	
	// Produtos sem estoque , estorna movimentos provisórios de entrada no caso da exclusão da nota fiscal de saida.
	
	IF SB1->(DBSEEK(XFILIAL('SB1')+SD2->D2_COD))
		IF  SB1->B1_X_REQUI=="S"
			SG1->(DBORDERNICKNAME("DCLSG1_01"))
			SG1->(DBSEEK(XFILIAL()+SD2->D2_COD+DTOS(SD2->D2_EMISSAO),.T.))
			dFim:=SG1->G1_FIM
			WHILE SD2->D2_COD == SG1->G1_COD .AND. ! SG1->(EOF()) .AND. dFim == SG1->G1_FIM
				IF ALLTRIM(SG1->G1_COMP) $ SUPERGETMV('MV_ESTZERO',.F.,'  ') .AND. SF4->F4_ESTOQUE == 'S'
					lContDCL := EstornaDCL(SF2->(F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE)+SD2->D2_ITEM , 2)
				ENDIF
				SG1->(DBSKIP())
			ENDDO
		ELSE
			IF ALLTRIM(SD2->D2_COD) $ SUPERGETMV('MV_ESTZERO',.F.,'  ') .AND. SF4->F4_ESTOQUE == 'S'
				lContDCL := EstornaDCL(SF2->(F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE)+SD2->D2_ITEM , 2)
			ENDIF
		ENDIF
	ENDIF
	
EndIf

RestArea(_aArea)

Return()
