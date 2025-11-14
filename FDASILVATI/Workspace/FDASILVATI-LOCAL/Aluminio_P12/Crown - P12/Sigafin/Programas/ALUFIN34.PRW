#include "protheus.ch"
#include "tbiConn.ch"
#include "topconn.ch"
#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFIN34 ³ Autor ³ Alex Borges           ³ Data ³ 22/11/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa que efetua baixa titulos a pagar em moeda         ³±±     
±±º          ³ estrangeira.                                 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN - CONTAS A PAGAR                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ Motivo da Alteracao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes³20/01/14³	Aumento casa decimal 5 digitos. Cham. 285345  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³26/07/17³Chamado 362811. Ajuste de Layout Protheus 12     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User function ALUFIN34

Local aButton    := {}
Local nOpcA      := 0
Local nX         := 0
Local nCols      := 0
Local lRet       := .F.
Local nCDI       := 0
Local nTaxaDia   := 0

Private oDlg       := Nil

Private oSay
Private oBanco
Private cBanco       := CriaVar("A6_COD")
Private oAgencia
Private cAgencia     := CriaVar("A6_AGENCIA")
Private oConta
Private cConta       := CriaVar("A6_NUMCON")
Private oNumBor
Private cNumBor      := CriaVar("E2_NUMBOR")
Private oTaxa                                                       
Private nTaxa        := 0
Private oFechamento 
Private dFechamento  := DataValida(ddatabase-1,.F.)
Private oCredito 
Private dCredito     := DataValida(ddatabase+1,.T.)
Private oModalidade 
Private cModalidade  := "PTAX"
Private aModalidade  := {}

aModalidade := {"PTAX","PRONTO"}

DEFINE MSDIALOG oDlg  FROM 00,00 TO 350,400 TITLE "Fechamento de Cambio do Bordero"  Of oMainWnd PIXEL 
// Alex Borges - 24/07/17
@ 40,30 	SAY "Num Bordero: " OF oDlg PIXEL SIZE 100,09 
@ 40,80		MSGET oNumBor VAR cNumBor OF oDlg PIXEL SIZE 30,09 Valid (Len(alltrim(cNumBor)) = Len(cNumBor)).AND. VldNumBord() .AND. BuscaTx(oNumBor)
//-------------------------------------------------------------------------------------------------
// 20.01.2014 - Adriano Guedes , Chamado 285345 aumento casa decimal 5 digitos
@ 55,30 	SAY "Taxa Câmbio: " OF oDlg PIXEL SIZE 100,09 
@ 55,80 	MSGET oTaxa VAR nTaxa Picture "@E 99.99999" OF oDlg PIXEL SIZE 10,09 Valid nTaxa > 0 
//-------------------------------------------------------------------------------------------------
@ 70,30 	SAY "Banco: " OF oDlg PIXEL SIZE 100,09 
@ 70,80		MSGET oBanco VAR cBanco OF oDlg PIXEL SIZE 30,09 F3 "SA6" Valid (CarregaSA6(@cBanco,,,.T.)) 
	  																
@ 85,30 	SAY "Agencia: " OF oDlg PIXEL SIZE 100,09 
@ 85,80		MSGET oAgencia VAR cAgencia OF oDlg PIXEL SIZE 30,09 Valid (CarregaSA6(@cBanco,@cAgencia,,.T.))

@ 100,30 	SAY "Conta: " OF oDlg PIXEL SIZE 100,09 
@ 100,80		MSGET oConta VAR cConta OF oDlg PIXEL SIZE 30,09 Valid CarregaSA6(@cBanco,@cAgencia,@cConta,.T.,,.T.)

@ 115,30     SAY "Data Fechamento:" OF oDlg PIXEL SIZE 100,09 
@ 115,80 	MSGET oFechamento VAR dFechamento  SIZE 30,09 OF oDlg PIXEL  Valid !Empty(dFechamento)

@ 130,30 	SAY "Data Credito:" OF oDlg PIXEL SIZE 100,09 
@ 130,80     MSGET oCredito VAR dCredito  SIZE 30,09 OF oDlg PIXEL Valid !Empty(dCredito)

@ 145,30 	SAY "Modalidade Cambio:" OF oDlg PIXEL SIZE 100,09 
@ 145,80     MSCOMBOBOX oModalidade VAR cModalidade ITEMS aModalidade SIZE 40,09  OF oDlg  PIXEL 

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||IIF(VldCmps(),(nOpcA:=1,oDlg:End()),(nOpcA:=0))},{||oDlg:End()},,aButton)
	

If nOpca == 1

	If MsgBox(OemToAnsi("Deseja continuar? "),"ATENCAO","YESNO") 
 		Processa({||BaixaTit()}, "Aguarde, Baixando títulos do borderô "+cNumBor )
    	
   	EndIf
    	
Endif 

Return lRet


Static Function BaixaTit

// Query que retorna todos os titulos do Borderô
cQuery := "SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_LOJA, E2_TIPO, E2_SALDO,E2_MOEDA "
cQuery += "  FROM "+ RetSqlName("SE2")
cQuery += " WHERE E2_FILIAL = '"+xFilial("SE2")+"' "
cQuery += "   AND E2_NUMBOR = '"+cNumBor+"'
cQuery += "   AND D_E_L_E_T_ = '' 

cQuery := ChangeQuery(cQuery)

If Select("TMPX") > 0
	TMPX->(dbCloseArea())
EndIf
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TMPX", .F., .T.)
cMsg := ""
dbSelectArea("TMPX")
While !Eof() .AND. !Empty(TMPX->E2_NUM)

	If TMPX->E2_SALDO > 0
	   	// Prepara o array para efetuar a baixa
		nAbatTit    := TMPX->( SumAbatPag(E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_MOEDA, "S", dDataBase, E2_LOJA) )
	   
		_aCabec      := {}
		Aadd(_aCabec, {"E2_PREFIXO"      , TMPX->E2_PREFIXO       , nil})
		Aadd(_aCabec, {"E2_NUM"          , TMPX->E2_NUM           , nil})
		Aadd(_aCabec, {"E2_PARCELA"      , TMPX->E2_PARCELA       , nil})
		Aadd(_aCabec, {"E2_TIPO"         , TMPX->E2_TIPO          , nil})
		Aadd(_aCabec, {"E2_FORNECE"      , TMPX->E2_FORNECE       , nil})
		Aadd(_aCabec, {"E2_LOJA"         , TMPX->E2_LOJA          , nil})
		
		Aadd(_aCabec, {"AUTMOTBX"        , "DEB"                   , nil})          
		Aadd(_aCabec, {"AUTBANCO"        , cBanco                  , nil})
		Aadd(_aCabec, {"AUTAGENCIA"      , cAgencia                , nil})
		Aadd(_aCabec, {"AUTCONTA"        , cConta                  , nil})
		          		
		Aadd(_aCabec, {"AUTTXMOEDA"      , nTaxa                   , nil})  

		lMsErroAuto := .F.
		lMSHelpAuto := .F.
		lAutoErrNoFile := .T.
		
		IncProc("Baixando o título: "+TMPX->E2_PREFIXO+"-"+TMPX->E2_NUM)       
		// Executa o msexecauto
		MSExecAuto({|x,y| fina080(x,y)},_aCabec, 3 )
		       		
		IF lMsErroAuto
			MostraErro()	
		Else
		   	// Atualiza as informações do título referente ao cambio.
			SE2->(Reclock("SE2",.F.))
			SE2->E2_A_TXCAM := nTaxa
			SE2->E2_A_DTFEC := dFechamento
			SE2->E2_A_DTCRE := dCredito
			SE2->E2_A_MODCA := cModalidade
			SE2->(msUnlock())
	   	Endif

	EndIf
	TMPX->(DbSkip())
EndDo

Return 


Static Function VldCmps

lRet:= .T.

// Valida o Numero do Bordero
If !VldNumBord()
	Return .F.
EndIf

// Valida Banco
If CarregaSA6(cBanco,,,.T.,,.T.)
	// Valida Agencia
	If CarregaSA6(cBanco,cAgencia,,.T.,,.T.)
		// Valida Conta
		If !(CarregaSA6(cBanco,cAgencia,cConta,.T.,,.T.))
			Return .F.
		EndIf
	Else
		Return .F.
	EndIf
Else
	Return .F.
EndIf	

// Valida a Taxa de cambio
If nTaxa <= 0
	MsgAlert("A Taxa de Câmbio deverá ser maior que Zero") 
	lRet:= .F.
EndIF

//Valida as datas 
If dFechamento > dCredito
	MsgAlert("A Data de Fechamento não pode ser maior que a Data de Crédito") 
	lRet:= .F.
EndIF

Return lRet 


STATIC FUNCTION XCONVERRLOG(aAutoErro)

LOCAL cRet := ""
LOCAL nX := 1

FOR nX := 1 to Len(aAutoErro)
	cRet += aAutoErro[nX]+CHR(13)+CHR(10)
NEXT nX

RETURN cRet   

Static Function VldNumBord

lRet := .T.

If Empty(cNumBor)
	MsgAlert("Favor informar o número do Borderô") 
	Return .F.
EndIf

Moeda := Posicione("SE2",15,xFilial("SE2")+cNumBor,"E2_MOEDA") 

If Empty(Moeda)
	MsgAlert("Não existe títulos com este número de borderô")
	Return .F. 
Else
   If Moeda = 1
   		MsgAlert("A moeda deste borderô não é estrangeira, portanto não poderá utilizar esta rotina.")  
   		Return .F.
   EndIf 
   
EndIf 

Return lRet

Static Function BuscaTx(oSay)

Moeda  := Posicione("SE2",15,xFilial("SE2")+cNumBor,"E2_MOEDA")
nTaxa  := 0

If Moeda > 1
	nTaxaDia := Posicione("SM2",1,DTOS(ddatabase),"M2_MOEDA"+cvaltochar(Moeda))
	nCDI     := Posicione("SM2",1,DTOS(ddatabase),"M2_A_CDI")  
 //------------------------------------------------------------------------------
 // 20.01.2014 - Adriano Guedes , chamado 285345, aumento casa decimal 5 digitos
	nTaxa := ROUND(nTaxaDia / (((nCDI/100)+1)^(1/252) ),5)
 //------------------------------------------------------------------------------	
EndIf

// Preenche descricao do produto
oNumBor:SetText(nTaxa)

RETURN .T.