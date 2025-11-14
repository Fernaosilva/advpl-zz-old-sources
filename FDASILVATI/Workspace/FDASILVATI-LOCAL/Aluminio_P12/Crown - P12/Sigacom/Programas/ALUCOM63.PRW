#include "protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ALUCOM63 ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/07/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de recusa da solucao da divergencia					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A002/15 - RECUSA SOLUC DIVERGENCIA - Chamado: 326129 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM63()

//VARIAVEIS LOCAIS
Local _aAreaAtu := GetArea()
Local _aAreaSAK := SAK->(GetArea())
Local _nNivel   := 0
Local _cMens    := "Aguarde, finalizando a rotina..."
Local _cCRWMens := ""

//VARIAVEIS PRIVADAS
Private _cCRWUser := "__CUSERID"

//VERIFICA QUAL NIVEL DE APROVACAO QUE ESTA RECUSANDO
If Alltrim(Upper(Funname())) == "PETR10" //Recusa via rotina N1
	If SZD->ZD_LIBERA <> "S"
		_nNivel := 1
	Else
		_nNivel   := 0
		_cCRWMens := "Divergência já aprovada em N1. Para recusar a solução dessa divergência acesse a rotina de liberação N2."
		MsgInfo(_cCRWMens,"Já Aprovado N1")
	EndIf
ElseIf Alltrim(Upper(Funname())) == "PETR11" //Recusa via rotina N2
	If SZD->ZD_LIBFIN <> "S"
		_nNivel := 2
	Else
		_nNivel   := 0
		_cCRWMens := "Divergência já aprovada nos 2 níveis. Solução não pode ser recusada."
		MsgInfo(_cCRWMens,"Já Aprovado N2")
	EndIf
EndIf

//VERIFICA SE EH APROVADOR
dbSelectArea("SAK")
dbSetOrder(2)
If !dbSeek( xFilial("SAK") + &_cCRWUser) .AND. _nNivel > 0
	_nNivel   := 0
	_cCRWMens := "Usuário <" + UPPER(AllTrim(SubStr(CUSERNAME,1,15))) + "> não cadastrado como Aprovador. Favor verificar."
	MsgInfo(_cCRWMens,"Não Aprovador")
EndIf

//VERIFICA SE DIVERGENCIA JA ESTA SOLUCIONADA
If _nNivel > 0 .AND. Empty(SZD->ZD_SOLUCAO)
	_nNivel   := 0
	_cCRWMens := "Divergência não solucionada, não pode ser recusada. Favor verificar."
	MsgInfo(_cCRWMens,"Não Solucionada")
EndIf

//EXECUTA ROTINA DE RECUSA DA SOLUCAO
If _nNivel > 0
	Processa({|| COM63REC(_nNivel) }, _cMens )
EndIf

RestArea(_aAreaSAK)
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM63REC ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Executa a recusa da solucao da divergencia				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM63REC(_nNivel)

//VARIAVEIS LOCAIS
Local _nOpc    := 0
Local _cSoluc1 := UPPER(SUBSTR(SZD->ZD_SOLUCAO,1,50))
Local _cSoluc2 := UPPER(SUBSTR(SZD->ZD_SOLUCAO,51,50))
Local _cSoluc3 := UPPER(SUBSTR(SZD->ZD_SOLUCAO,101,50))
Local _cSoluc4 := UPPER(SUBSTR(SZD->ZD_SOLUCAO,151,50))
Local _cMotRe1 := SPACE(50)
Local _cMotRe2 := SPACE(50)
Local _cMotRe3 := SPACE(50)

//VARIAVEIS PRIVADAS
Private oDlgRecusa

DEFINE MSDIALOG oDlgRecusa FROM 10,10 TO 30,65 TITLE OemToAnsi("Motivo Recusa Solução")
@ 012,010 SAY    'SOLUÇÃO DA DIVERGÊNCIA:' OF oDlgRecusa PIXEL
@ 022,010 MSGET _cSoluc1 SIZE 200,07 OF oDlgRecusa PIXEL WHEN .F.
@ 032,010 MSGET _cSoluc2 SIZE 200,07 OF oDlgRecusa PIXEL WHEN .F.
@ 042,010 MSGET _cSoluc3 SIZE 200,07 OF oDlgRecusa PIXEL WHEN .F.
@ 052,010 MSGET _cSoluc4 SIZE 200,07 OF oDlgRecusa PIXEL WHEN .F.
@ 072,010 SAY    'INFORME O MOTIVO DA RECUSA DA SOLUÇÃO DA DIVERGÊNCIA:' OF oDlgRecusa PIXEL
@ 082,010 MSGET _cMotRe1 PICTURE "@!" SIZE 200,07 OF oDlgRecusa PIXEL VALID U_VldSoluc(Alltrim(_cMotRe1)+Alltrim(_cMotRe2)+Alltrim(_cMotRe3))
@ 092,010 MSGET _cMotRe2 PICTURE "@!" SIZE 200,07 OF oDlgRecusa PIXEL WHEN !Empty(Alltrim(_cMotRe1)) VALID U_VldSoluc(Alltrim(_cMotRe1)+Alltrim(_cMotRe2)+Alltrim(_cMotRe2))
@ 102,010 MSGET _cMotRe3 PICTURE "@!" SIZE 200,07 OF oDlgRecusa PIXEL WHEN !Empty(Alltrim(_cMotRe1)) .AND. !Empty(Alltrim(_cMotRe2)) VALID U_VldSoluc(Alltrim(_cMotRe1)+Alltrim(_cMotRe2)+Alltrim(_cMotRe2))
_bOk     := { || _nOpc:=1,oDlgRecusa:End() }
_bCancel := { || _nOpc:=0,oDlgRecusa:End() }
ACTIVATE MSDIALOG oDlgRecusa CENTERED ON INIT EnchoiceBar(oDlgRecusa,_bOk,_bCancel)

If _nOpc = 1
	COM63ATU( _nNivel , Alltrim(_cMotRe1) , Alltrim(_cMotRe2) , Alltrim(_cMotRe3) )
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM63ATU ³ Autor ³ Felipe Geraldo        ³ Data ³ 08/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza as informacoes na tabela de divergencias SZD 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function COM63ATU(_nNivel,_cMotRe1,_cMotRe2,_cMotRe3)

//VARIAVEIS LOCAIS
Local _aAntAtu   := GetArea()
Local _aAntSAK   := SAK->(GetArea())
Local _aAntSCS   := SCS->(GetArea())
Local _aAntSM2   := SM2->(GetArea())
Local _dDtAprN1  := SZD->ZD_DTLIB1
Local _cCodAprN1 := SZD->ZD_A_CDUS1
Local _cUsrSoluc := Alltrim(SZD->ZD_USUAR)
Local _cSolucao  := Alltrim(SZD->ZD_SOLUCAO)
Local _nVlrAprN1 := SZD->ZD_VALOR
Local _nTxAprN1  := 0

SZD->(Reclock("SZD",.F.))

//LIMPA CAMPOS ATUALIZADOS PELA SOLUCAO DA DIVERGENCIA
SZD->ZD_DATA    := sTod("")
SZD->ZD_USUAR   := ""
SZD->ZD_SOLUCAO := ""
SZD->ZD_VENCTIT := sTod("")
SZD->ZD_A_RECSO := _cMotRe1 + _cMotRe2 + _cMotRe3
SZD->ZD_A_USREC := cUserName
SZD->ZD_A_HRECU := Time()
SZD->ZD_A_DTREC := Date()
If SZD->ZD_DIVERG = '8'
	SZD->ZD_DTVENC1 := sTod("")
Endif
If SZD->ZD_DIVERG = '2'
	SZD->ZD_DTVENC2 := sTod("")
	SZD->ZD_CCNDF   := ""
	SZD->ZD_OBSNDF  := ""
	SZD->ZD_VLRNDF  := 0
Endif

//SE JA APROVADO N1 
If _nNivel = 2 

	//LIMPA CAMPOS ATUALIZADOS PELA APROVACAO N1
	SZD->ZD_LIBERA  := ""
	SZD->ZD_USULIB  := ""
	SZD->ZD_DTLIB1  := sTod("")
	SZD->ZD_A_CDUS1 := ""
	
EndIf

SZD->(MsUnlock())

//SE DIVERGENCIA TEM VALOR E JA APROVADO N1 
If _nVlrAprN1 > 0 .AND. _nNivel = 2

	//POSICIONA NO APROVADOR N1
	dbSelectArea("SAK")
	dbSetOrder(2)
	If dbSeek( xFilial("SAK") + _cCodAprN1)

		//POSICIONA NA ALCADA DO APROVADOR N1 NO MES QUE LIBEROU
		dbSelectArea("SCS")
		dbSetOrder(2)
		If dbSeek( xFilial("SCS") + SAK->AK_COD + dToS(cToD('01' + '/' + Str(Month(_dDtAprN1)) + '/' + Str(Year(_dDtAprN1)))))	   					  
	
			//VERIFICA SE A ALCADA EH EM DOLAR
			If SCS->CS_MOEDA = 2
				_nTxAprN1  := U_COM63TAX(_dDtAprN1)
				_nVlrAprN1 := _nVlrAprN1 / _nTxAprN1
			Endif
			SCS->(Reclock("SCS",.F.))
			SCS->CS_SALDO := SCS->CS_SALDO + _nVlrAprN1
			SCS->(MsUnlock())

		Endif
	
	EndIf

Endif

//ENVIA EMAIL A QUEM SOLUCIONOU E APROVADOR N1
U_COM63EML(_cUsrSoluc,_cCodAprN1,_cSolucao,Alltrim(cUserName),.T.)

RestArea(_aAntSAK)
RestArea(_aAntSCS)
RestArea(_aAntSM2)
RestArea(_aAntAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM63EML ³ Autor ³ Felipe Geraldo        ³ Data ³ 13/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Envia email ao solucionador e aprovador N1				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM63EML(_cUsrSol,_cAproN1,_cSolucao,_cUserRecu,_lWF)

//VARIAVEIS LOCAIS
Local _cEOL     := CHR(13)+CHR(10)	 
Local _cHoraRec	:= Time()
Local _cMensag  := ""
Local _cDestina := "" 
Local _cCopia   := "protheus@crowncork.com.br"
Local _aRetPSW  := {}

//CORPO DO EMAIL
_cMensag := "Foi recusada a solução da divergência " + Alltrim(SZD->ZD_NUM) + ", da filial " + Alltrim(SM0->M0_FILIAL) + ", pelo aprovador " + Alltrim(_cUserRecu) + ". <br><br>"
_cMensag += "Fornecedor: " + SZD->ZD_FORNECE + "/" + SZD->ZD_LOJA + " - " + Alltrim(SZD->ZD_NREDUZ) + ". <br><br>"
_cMensag += "Solução da divergência: " + _cSolucao + ". <br><br>"
_cMensag += "<TR bgcolor=rgb(213,213,213)>"
_cMensag += "<td><b><font size=4>Motivo da recusa da solução da divergência: "  + Alltrim(SZD->ZD_A_RECSO) + ". </font></b></td>"
_cMensag += "</TR> <br><br>"
_cMensag += "Favor verificar e solucionar novamente a divergência o mais breve possível. <br><br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"
_cMensag += "Data: " + dToC(ddatabase) + " -  Hora: " + _cHoraRec + _cEOL + "<br>"
_cMensag += "Mensagem gerada automaticamente pelo Gerenciador de Mensagens do Protheus <br>"
_cMensag += "--------------------------------------------------------------------------------------------------------<br>"

//BUSCA EMAIL DO SOLUCIONADOR
PSWOrder(2)
If PSWSeek(_cUsrSol,.T.)
	_aRetPSW := PSWRet(1)
	If Len(_aRetPSW) > 0
		_cDestina := Alltrim(_aRetPSW[1,14])
	EndIf
EndIf	

//BUSCA EMAIL DO APROVADOR N1
If !Empty(_cAproN1)
	PSWOrder(1)
	If PSWSeek(_cAproN1,.T.)
		_aRetPSW := {}
		_aRetPSW := PSWRet(1)
		If Len(_aRetPSW) > 0
			_cCopia := Alltrim(_aRetPSW[1,14])
		EndIf
	EndIf
EndIf

//ENVIA O EMAIL
U_EnviaEml( _cDestina , _cCopia , "Recusa de Solução da Divergência: " + Alltrim(SZD->ZD_NUM) , _cMensag , "" , _lWF )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ COM63TAX ³ Autor ³ Felipe Geraldo        ³ Data ³ 13/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a taxa do dolar na data da aprovacao N1			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function COM63TAX(_dDtAprN1)

Local _nRetTaxa := 1

dbSelectArea("SM2")
dbSetOrder(1)
If dbSeek(_dDtAprN1)
	_nRetTaxa := SM2->M2_MOEDA2
Endif

Return _nRetTaxa