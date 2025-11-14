#INCLUDE "Protheus.ch"
#include "AJTQLY001.CH"

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AJTQLY001³ Autor ³Adilson Soeiro         ³ Data ³ 07.11.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tabela QAC                                                 ³±±     
±±³          ³ Complementa os dados Cargo e descricao    			  	  ³±±
±±³          ³ Faz a busca no GPE e atualiza na tabela QAC/Qualidade  	  ³±±
±±³          ³          											  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ajuste de dados na tabela de Cargos e Funçoes              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AJTQLY001

If MsgYesNo(OemToAnsi(STR0001),OemToAnsi(STR0002)) // "Deseja efetuar o ajuste para as tabela Cargos e Funcoes/QAC? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"###"Atencao" 
		Processa({|lEnd| AJTQLYProc()})
EndIf
Return Nil

Static Function AJTQLYProc
Local nOrdQAC	:= 0
Local nOrdSQ3	:= 0
Local lMvQgint	:= GetMV("MV_QGINT",.F.,"N") == "S"
Local lRHTOQA	:= GetMV("MV_QRHTOQA",.T.) 
Local nRecQAC	:= 0
Local lTemCampos:= .F.
Local cCodCargo := ""
Local cCodFuncao:= ""

// Local nRecnoSM0	:= SM0->(RecNo())
// Local aSM0CodFil:= {}
// Local aFilQAC:= {}
// Local nBusca	:= 0  
// Local cSvFilAnt	:= cFilAnt

// dbSelectArea("SM0")
// dbGoTop()
// do While ! Eof()
//	If SM0->M0_CODIGO == cEmpAnt
// 		Aadd(aSM0CodFil, SM0->M0_CODFIL)
//	Endif
//	dbSkip()
// Enddo	
// dbGoto(nRecnoSM0)     

// aFilQAC := If(! Empty(Alltrim(xFilial("QAC"))), aClone(aSM0CodFil), aClone({xFilial("QAC")}))

nTamSQ3	:= TamSx3("Q3_CARGO")[1]
nOrdSQ3	:= SQ3->(IndexOrd())
nOrdQAC	:= QAC->(IndexOrd())
nRecQAC	:= QAC->(recno())  // posicao inicial 

dbSelectArea("SQ3")
DbSetOrder(1) 

dbSelectArea("QAC") 
DbSetOrder(1) 

lTemCampos := QAC->(FieldPos("QAC_CARGO")) > 0 .AND. QAC->(FieldPos("QAC_DESCCG")) > 0

If lRHTOQA .and. lTemCampos .and. lMvQgint

	If  TamSx3("Q3_CARGO")[1]+4 > TamSx3("QAC_CARGO")[1] .OR.;
		TamSx3("Q3_DESCSUM")[1] > TamSx3("QAC_DESCCG")[1] 
		MsgAlert(STR0006) // "Tamanho dos campos 'QAC_CARGO' e 'QAC_DESCCG' incompatíveis!"+chr(13)+chr(10)+"Utilize tamanho de campo: 'Q3_CARGO'+4 e 'Q3_DESCSUM'."
		Return Nil
	EndIf

	CONOUT("---------------------------------------------------------")
	CONOUT("Inicio de Processamento QAC: "+DtoC(dDataBase)+"-"+Time())
    
		
	dbSelectArea("QAC")  
   	ProcRegua(QAC->(LastRec()))
	dbSetorder(1)
	dbGoTop()

	While QAC->(!Eof())
		cCodFuncao := Right( QAC->QAC_FUNCAO, nTamSQ3)
		
	    dbSelectArea("SRJ")
	    If dbSeek(QAC->QAC_Filial+cCodFuncao)  // Tabela RH - funcao - order 1/filial + funcao
			cCodCARGO := SRJ->RJ_CARGO
			SQ3->(dbSeek(QAC->QAC_Filial+cCodCARGO))  // Tabela RH - cargos - order 1/filial + cargo
   	       	cDescCARG := SQ3->Q3_DESCSUM

			RecLock("QAC",.F.)
			Replace QAC->QAC_CARGO  With iif(Empty(cCodCARGO), "", Left(QAC->QAC_FUNCAO,4)) + cCodCARGO
			Replace QAC->QAC_DESCCG With cDescCARG
			MsUnLock()
		EndIf
		IncProc(STR0005) //"Atualizando QAC ..."

		DbSelectArea("QAC")
		QAC->(dbSkip())
	EndDo 

	CONOUT("Final Processamento QAC: "+DtoC(dDataBase)+"-"+Time())
	CONOUT("---------------------------------------------------------")

	dbSelectArea("SQ3")
	DbSetOrder(nOrdSQ3) 

	dbSelectArea("QAC")
	dbSetOrder(nOrdQAC)
	dbgoto(nRecQAC)

//	cFilAnt	  := cSvFilAnt
	MsgAlert(STR0003) // "Atualização Finalizada!"
Else

	If !lMvQgint
		MsgAlert(STR0007) // "Ambiente sem integracao. Ajuste não necessário." // "Ajuste não executado!"
    ElseIf !lRHTOQA 
		MsgAlert(STR0008) // "Ajuste não executado! Ambiente preparado para integracao. Execute a rotina de integracao Qualidade x Gestao Pessoal (RHTOQUA)."  // "Ajuste não executado!"
	Else // !lTemCampos    
		MsgAlert(STR0009) // "Ajuste não executado! Execute primeiramente UPDQLY e em seguida o AJTQLY001."  // "Ajuste não executado!"
    Endif
    
EndIf
	  
Return Nil                  

