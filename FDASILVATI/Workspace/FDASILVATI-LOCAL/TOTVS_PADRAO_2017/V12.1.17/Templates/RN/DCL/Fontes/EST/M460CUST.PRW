#include "tbiconn.ch"
#include "protheus.ch"
#include "rwmake.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M460CUST ³ Autor ³ Materiais             ³ Data ³04/04/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto Entrada gera producao automatica gasolina C          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template DCL SIMP e EST                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³OBS       ³ Este fonte deve estar no projeto do SIMP e do EST  		  ³±±
±±³		     ³ Os dois templates utilizam o mesmo ponto de entrada, porem,³±±
±±³		     ³ podem ser aplicado separados. Sendo assim, os dois         ³±±
±±³		     ³ aplicadores devem possuir este fonte.					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function M460CUST()

Local _aArea        := GetArea()
Local _aAreaSD3 	:= SD3->(GetArea())
Local _TMD          := ""
Local _cLaudo		:= ""
Local cNumOp		:= ""  
Local lDCEPROAUT    := .T. 
Local lRet          := .T.
Local cRET20G		:= 'N'
Local aCusto		:= PARAMIXB[1]

Private lMsErroAuto :=.F.

If HasTemplate("DCLDCP") //Se possui o template SIMP

	_cLaudo		:= Space(TamSX3("D2_LAUDO")[1])

	If GetMv('MV_LAUDONF')
		_cLaudo := T_LaudoSIMP()
	
		DbSelectArea("SD2")
		RecLock("SD2",.F.)
		SD2->D2_LAUDO     := _cLaudo
		MsUnlock()
	EndIf
EndIf

If HasTemplate("DCLEST")

	// Para produtos com estoque zero antecipar entrada do estoque.
	
	IF SB1->(DBSEEK(XFILIAL('SB1')+SD2->D2_COD))
		IF  SB1->B1_X_REQUI=="S"
			SG1->(DBORDERNICKNAME("DCLSG1_01"))
			SG1->(DBSEEK(XFILIAL()+SD2->D2_COD+DTOS(SD2->D2_EMISSAO),.T.))
			dFim:=SG1->G1_FIM
			WHILE SD2->D2_COD == SG1->G1_COD .AND. ! SG1->(EOF()) .AND. dFim == SG1->G1_FIM
				IF ALLTRIM(SG1->G1_COMP) $ SUPERGETMV('MV_ESTZERO',.F.,'  ') .AND. SF4->F4_ESTOQUE == 'S'
					A2460GrEst(SG1->G1_COMP,(SD2->D2_QUANT*SG1->G1_QUANT) )
				ENDIF
				SG1->(DBSKIP())
			ENDDO
		ELSE
			IF ALLTRIM(SD2->D2_COD) $ SUPERGETMV('MV_ESTZERO',.F.,'  ') .AND. SF4->F4_ESTOQUE == 'S'
				A2460GrEst(SD2->D2_COD,SD2->D2_QUANT)
			ENDIF
		ENDIF
	ENDIF
	
	//Por padrao o o RET20G = Nao, caso esteja no parametro e o pedido seja sim. Somente neste caso o RET20G é sim.
	IF !EMPTY(SD2->D2_CF) .AND. ALLTRIM(SD2->D2_CF) $ SuperGetMV('MV_XCFORET',.F.,"") .And. SC5->(FieldPos('C5_RET20G')) > 0 .AND. SC5->C5_RET20G == 'S'
		cRET20G := 'S'  	  
	Endif                           
    RecLock("SD2",.F.)
	SD2->D2_RET20G:= cRET20G
	mSUnlock()

	//Gravar o Codigo do Tes Inteligente utilizado  
	If SD2->(FieldPos('D2_LAUDO')) > 0 .And. ;
	   SD2->(FieldPos('D2_X_REGRA')) > 0 .And. ;
	   SC6->(FieldPos('C6_X_REGRA')) > 0
		DbSelectArea("SD2")
		RecLock("SD2",.F.)
		SD2->D2_LAUDO     := _cLaudo
		SD2->D2_X_REGRA   := SC6->C6_X_REGRA
		mSUnlock()
	EndIf


	IF AllTrim(GetMV("MV_T_REQAU"))=="S" .AND. SB1->B1_X_REQUI =="S" .AND. SF4->F4_ESTOQUE == 'S'
		SB1->(DBSEEK(XFILIAL("SB1")+SD2->D2_COD))
		SF5->(dbOrderNickName("DCLSF5_01"))
		IF SF5->(msSeek(xFilial("SF5")+"GC"+"P"))
			_TMD := SF5->F5_CODIGO
		ENDIF
		SF5->(dbSetOrder(1))
		IF EMPTY(_TMD)
			Aviso("Atencao!","Nao existe Tipo de movimento (GC) no SF5 para producao de gasolina !! Producao automatica nao realizada",{"Ok"},2)
		ELSE         
			If ExistBlock("DCEPROAUT")
				lDCEPROAUT := ExecBlock("DCEPROAUT",.F.,.F.)
				If Valtype(lDCEPROAUT) == "L"
					lRet := lDCEPROAUT
				Endif
			EndIf                  
			If lRet
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Calcula o numero da OP  								     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cNumOp:= GetNumSC2()
				RecLock("SD2",.F.)
				SD2->D2_OP     := cNumOp
				MsUnlock()
	
		        _nModulo := nModulo 
		        nModulo  := 4 
				lMsErroAuto:=.F.
				aVetor:={{"C2_ITEM",SD2->D2_ITEM,NIL},;
				{"C2_NUM",cNumOp,NIL},;
				{"C2_PRODUTO",SD2->D2_COD,NIL},;
				{"C2_QUANT",SD2->D2_QUANT,NIL},;
				{"C2_LOCAL",SD2->D2_LOCAL,NIL},;
				{"AUTEXPLODE","S",NIL},;
				{"C2_DATPRI",SD2->D2_EMISSAO,NIL},;
				{"C2_DATPRF",SD2->D2_EMISSAO,NIL}}
	
				MSExecAuto({|x,y| mata650(x,y)},aVetor,3) //Inclusao da ordem de Producao + Empenho
				If lMsErroAuto
					MOSTRAERRO()
					lRet := .F.
				Endif
	
				If lRet
					lMsErroAuto:=.F.
					aVetor:={{"D3_TM",_TMD,NIL},;
					{"D3_UM",SD2->D2_UM,NIL},;
					{"D3_OP",cNumOp+SD2->D2_ITEM+"001",NIL},;
					{"D3_COD",SD2->D2_COD,NIL},;
					{"D3_QUANT",SD2->D2_QUANT,NIL},;
					{"D3_LOCAL",SD2->D2_LOCAL,NIL},;
					{"D3_EMISSAO",SD2->D2_EMISSAO,NIL}}
					If SD3->(FieldPos("D3_X_NF")) > 0
						Aadd(aVetor,{"D3_X_NF",SD2->D2_DOC,NIL})
					EndIf
					If SD3->(FieldPos("D3_X_TMT")) > 0
						Aadd(aVetor,{"D3_X_TMT","GC",NIL})
		    		EndIf
		
					MSExecAuto({|x,y| mata250(x,y)},aVetor,3) //Inclusao da Producao
					If lMsErroAuto
						MOSTRAERRO()
						lRet := .F.
					Else
						aCusto := T_RetPrdCus(cNumOp+SD2->D2_ITEM+"001")
					Endif
				EndIf
		
				nModulo := _nModulo 
			EndIf
		ENDIF
	ENDIF
EndIf

SD3->(RestArea(_aAreaSD3))
RestArea(_aArea)

Return aCusto

//-----------------------------------------------------------
/*/{Protheus.doc} RetPrdCus
Retorna o custo da produção realizada
@author robson.ribeiro
@since 13/04/2016
@version 1.0
@param cChave, character, (Chave para pesquisa da produção)
@return ${return}, ${Custo da Produção}
/*/
//-----------------------------------------------------------
Template Function RetPrdCus(cChave)

Local aAreaSD3		:= SD3->(GetArea())
Local aCusto		:= {0,0,0,0,0}

SD3->(dbSetOrder(1))

If SD3->(MsSeek(xFilial("SD3")+cChave,.T.))
	While Alltrim(SD3->D3_OP) == cChave
		If SD3->D3_CF == "PR0"
			aCusto := {}
			Aadd(aCusto , SD3->D3_CUSTO1 / SD3->D3_QUANT)
			Aadd(aCusto , SD3->D3_CUSTO2 / SD3->D3_QUANT)
			Aadd(aCusto , SD3->D3_CUSTO3 / SD3->D3_QUANT)
			Aadd(aCusto , SD3->D3_CUSTO4 / SD3->D3_QUANT)
			Aadd(aCusto , SD3->D3_CUSTO5 / SD3->D3_QUANT)
		EndIf
		SD3->(dbSkip())
	EndDo
EndIf

RestArea(aAreaSD3)

Return aCusto


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SelecLaudo³ Autor ³Itamar Oliveira			  ³Setembro/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela para seleção de Laudo de Qualidade			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := T_SelecLaudo()							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum						                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ ExpA1 = array contendo: [1] ExpN1 = 1 se confirmado 	      ³±±
±±³          ³                         [2] ExpC1 = Nr.do laudo 		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template DCL - SIMP		                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function SelecLaudo()

Local oDlg, oBtnOK, oSay, oBOLD, oFont, oLaudo, _cLaudo := Space(TamSX3("D2_LAUDO")[1])
Local nOpc:=0, _cMens

_cMens := "É obrigatório informar o laudo de qualidade para posterior geração "
_cMens += "do arquivo SIMP para a ANP. Caso não preencha o laudo nesse "
_cMens += "momento, será necessário informá-lo através da rotina 'Qualidade NF Saida' " 
_cMens += "disponível no Template SIMP."

DEFINE MSDIALOG oDlg TITLE "Laudo de Qualidade" From 00,00 To 125,350 PIXEL

DEFINE FONT oBOLD Name "ARIAL" SIZE 0, -10 BOLD
DEFINE FONT oFONT Name "ARIAL" SIZE 0, -12 BOLD
@003,003 To 060,173 Of oDlg PIXEL

@007,005 Say _cMens Size 168,050 Of oDlg PIXEL FONT oBOLD COLOR CLR_HBLUE

@041,005 Say oSay PROMPT "Laudo: " Of oDlg PIXEL FONT oFONT COLOR CLR_HBLUE
@040,030 MSGet oLaudo VAR _cLaudo F3('LHW') Valid T_VldLaudo(_cLaudo) Of oDlg PIXEL 
	
@039,135 BUTTON oBtnOK PROMPT "Continuar" SIZE 30,15 ACTION (nOpc:=1, oDlg:End()) OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTER
	
Return {nOpc, _cLaudo}


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LaudoSIMP ³ Autor ³Itamar Oliveira			  ³Setembro/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela para seleção de Laudo de Qualidade			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := T_LaudoSimp()							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum						                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ ExpC1 = Nr.do laudo 								          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template DCL - SIMP		                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function LaudoSIMP()

Local aOpc := {}, _lLoop := .T., _lResp := .F.

Do While _lLoop
	aOpc = T_SelecLaudo()
	If aOpc[1] == 1 .And. AllTrim(aOpc[2]) == ""
		_lResp := MsgYesNo('O número do Laudo de Qualidade não foi informado. Continua assim mesmo?')
		If _lResp
	        _lLoop := .F.   
		EndIf    
	Else
		_lLoop := .F.   
	EndIf
EndDo
	
Return AllTrim(aOpc[2])


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldLaudo  ³ Autor ³Itamar Oliveira			  ³Setembro/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao do campo Laudo 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := VldLaudo(ExpC1)							          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Nr.do laudo	 		                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ .F. / .T.										          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template DCL - SIMP		                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function VldLaudo(_cLaudo)

Local _lRet := .T., _aArea := GetArea()

If AllTrim(_cLaudo) != ""
	DbSelectArea('LHW')
	DbSetOrder(1)
	If !(DbSeek(xFilial("LHW") + _cLaudo))
		MsgInfo('Número do laudo incorreto!')
		_lRet := .F.
	EndIf
EndIf
	
RestArea(_aArea)
Return _lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} A2460GrEst
Gera movimento provisório quando o parâmetro MV_ESTZERO está ativo e TES que atualiza estoque
@return   Nil

@author   José Eulálio
@since    23.04.2014
@version  P11
/*/
//-------------------------------------------------------------------
Function A2460GrEst(cProdZer,nQuant)

Local cTm			:= SuperGetMv('MV_TMPRV',,'')
Local aAreaSB1	:= SB1->(GetArea())
Local aVetor		:= {}
Local cEstZero	:= SuperGetMv('MV_ESTZERO',.F.,'  ')

	//CRIA MOVIMENTO INTERNO COM VALOR DO PEDIDO
	aADD(aVetor,{"D3_FILIAL"	,xFilial("SD3")	,NIL})
	aADD(aVetor,{"D3_TM" 	,cTm  				,NIL})
	aADD(aVetor,{"D3_UM"	  	,SD2->D2_UM		,NIL})
	aADD(aVetor,{"D3_COD"	,cProdZer	,NIL})
	aADD(aVetor,{"D3_DOC"	,SD2->D2_DOC		,NIL})
	aADD(aVetor,{"D3_QUANT"  ,nQuant	,NIL})
	aADD(aVetor,{"D3_LOCAL"  ,SD2->D2_LOCAL	,NIL})
	aADD(aVetor,{"D3_EMISSAO",SD2->D2_EMISSAO	,NIL})
	aADD(aVetor,{"D3_X_TMT"	,"PR"	,NIL})
	aADD(aVetor,{"D3_T_SF2"	,SF2->(F2_CLIENTE+F2_LOJA+F2_DOC+F2_SERIE)+SD2->D2_ITEM,NIL})

	
	lMsErroAuto := .F.
	MSExecAuto({|x,y| mata240(x,y)},aVetor,3) //Inclusao de Internos
	
	If lMsErroAuto
		MostraErro()
	EndIf

SB1->(RestArea(aAreaSB1))

Return !lMsErroAuto
