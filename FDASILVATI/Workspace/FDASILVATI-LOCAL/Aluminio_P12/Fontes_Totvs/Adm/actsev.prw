#include "PROTHEUS.CH"
#define NAME_PROC    "Normalização do SEV"
#define LAST_UPDATED "05/06/2007"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ActSEV2   ³ Autor ³ Gustavo Henrique     ³ Data ³05/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a abertura do SM0 antes e processa a atualizacao dos   ³±±
±±³          ³ registro de rateio por natureza.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIN                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ActSEV()

Local aSaveArea := GetArea()
Local lHistorico:= .F.

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

FINOpenSM0(.T.)
DbGoTop()

If Aviso("Atenção", "Este Processo visa normalizar os registros de rateio do contas a pagar por multiplas naturezas utilizando contabilização on-line. Iniciar processo ?",{"Continuar","Sair"}) == 1
	lHistorico 	:= MsgYesNo("Sistema em modo exclusivo - Ok !"+CHR(13)+CHR(10)+"Deseja continuar com a "+NAME_PROC+" neste momento ? ", "Atenção")
	If lHistorico
		DEFINE WINDOW oMainWnd FROM 0, 0 TO 1, 1 TITLE "Efetuando "+NAME_PROC
		ACTIVATE WINDOW oMainWnd ICONIZED ;
		ON INIT If(lHistorico,(Processa({|| ActSEV2()},"Processando Atualizações - "+NAME_PROC,"Aguarde, normalizando registros do SEV"), oMainWnd:End()), oMainWnd:End())
		MSGAlert("Processo concluído!")
	Endif
Endif
RestArea(aSaveArea)

Return .T.                                     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ActSEV2   ³ Autor ³ Gustavo Henrique     ³ Data ³05/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a abertura do SM0 antes e processa a atualizacao dos   ³±±
±±³          ³ registro de rateio por natureza.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIN                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ActSEV2()

Local nRecno := 0
Local cMsg	 := ""
Local cTexto := ""
Local cFile  := ""
Local cMask  := "Arquivos Texto (*.TXT) |*.txt|"
Local oDlg
Local oFont
Local oMemo

dbSelectArea("SM0")
dbGotop()
Do While !Eof()
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))
	RpcClearEnv()
	FINOpenSm0()
	SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
Do While !Eof()
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	ActSEV3(@cMsg)
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))
	RpcClearEnv()
	FINOpenSm0()
	SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { "AE1" })

If Empty(cMsg)
	cTexto := "Não foram encontrados registros para normalização."
Else
	cTexto := "Foram atualizados os registros de rateio do contas a pagar por multiplas naturezas."+CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cTexto += "Log da atualização:"+CHR(13)+CHR(10)+CHR(13)+CHR(10)
	cTexto += "Titulo  Prefixo  Parcela  Tipo  Fornecedor  Loja"+CHR(13)+CHR(10)
	cTexto += "------------------------------------------------"
	cTexto += CHR(13)+CHR(10)+cMsg
EndIf
cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)

DEFINE FONT oFont NAME "Courier New" SIZE 7,15
DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
@ 5,5 GET oMemo VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL
ACTIVATE MSDIALOG oDlg CENTER

Return      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ActSEV3   ³ Autor ³ Gustavo Henrique     ³ Data ³05/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Corrige a chave dos rateios por natureza gerados para o    ³±±
±±³          ³ titulo do contas a pagar.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIN                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ActSEV3(cMsg)

Local cFiltro	:= ""
Local cAlias	:= ""
Local aAreaSEV	:= SEV->(GetArea())
Local aDadosSEV:= {}
Local cChave	:= ""

Local cPrefSEV := ""
Local cNumSEV	:= ""
Local cParcSEV	:= ""
Local cTipoSEV	:= ""
Local cCFSEV	:= ""
Local cLojaSEV	:= ""

Local nTamNum	:= TamSX3("EV_NUM")[1]
Local nTamPref	:= TamSX3("EV_PREFIXO")[1]
Local nTamParc	:= TamSX3("EV_PARCELA")[1]
Local nTamTipo	:= TamSX3("EV_TIPO")[1]
Local nTamFor	:= TamSX3("EV_CLIFOR")[1]
Local nTamLoja	:= TamSX3("EV_LOJA")[1]
Local nX			:= 0

dbSelectArea("SEV")
dbSetOrder(0)
dbGoTop()

// Selecionar os registros da SEV com chave preenchida
Do While !Eof()             
	If !Empty( AllTrim(EV_PREFIXO+EV_NUM+EV_PARCELA+EV_TIPO+EV_CLIFOR+EV_LOJA) )
		cPrefSEV := EV_PREFIXO
		cNumSEV	:= EV_NUM
		cParcSEV	:= EV_PARCELA
		cTipoSEV	:= EV_TIPO
		cCFSEV	:= EV_CLIFOR
		cLojaSEV	:= EV_LOJA
	EndIf	
	dbSkip()
	If !EoF() .And. Empty( AllTrim(EV_PREFIXO+EV_NUM+EV_PARCELA+EV_TIPO+EV_CLIFOR+EV_LOJA) )
		AAdd( aDadosSEV, { cPrefSEV,cNumSEV,cParcSEV,cTipoSEV,cCFSEV,cLojaSEV,Recno() } )
	EndIf
EndDo 

If Len( aDadosSEV ) > 0
	dbSetOrder(1)
	dbGoTop()
	// Gravar a chave nos registros em branco
	For nX := 1 To Len( aDadosSEV )
		dbGoTo(aDadosSEV[nX,7])
		RecLock("SEV",.F.)
		SEV->EV_PREFIXO := aDadosSEV[nX,1]
		SEV->EV_NUM     := aDadosSEV[nX,2]
		SEV->EV_PARCELA := aDadosSEV[nX,3]
		SEV->EV_TIPO    := aDadosSEV[nX,4]
		SEV->EV_CLIFOR  := aDadosSEV[nX,5]
		SEV->EV_LOJA    := aDadosSEV[nX,6]
		SEV->(MsUnLock())
		cMsg +=	PadR(aDadosSEV[nX,2],nTamNum)  + Space(8-nTamNum)		+;
					PadR(aDadosSEV[nX,1],nTamPref) + Space(9-nTamPref)	+;
					PadR(aDadosSEV[nX,3],nTamParc) + Space(9-nTamParc)	+; 
					PadR(aDadosSEV[nX,4],nTamTipo) + Space(6-nTamTipo)	+;
					PadR(aDadosSEV[nX,5],nTamFor)  + Space(12-nTamFor)	+;
					PadR(aDadosSEV[nX,6],nTamLoja)
		cMsg += Chr(13) + Chr(10)
	Next nX
EndIf

RestArea(aAreaSEV)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FINOpenSM0 ³ Autor ³Adriano Ueda          ³ Data ³20/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIN                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FINOpenSM0(lShared)

Local lOpen := .F.                  
Local i := 0 

If Empty(lShared)
	lShared := .F.
EndIf	

For i := 1 To 20

	dbUseArea(.T., , "SIGAMAT.EMP", "SM0", lShared, .F.) 
	
	If !Empty(Select("SM0")) 
		lOpen := .T. 
		dbSetIndex("SIGAMAT.IND") 
		Exit	
	EndIf
	Sleep(500) 
Next 

Return lOpen