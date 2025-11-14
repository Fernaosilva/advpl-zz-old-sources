#INCLUDE "CRC.CH"
#DEFINE ARQOP   "OP.REG"
#DEFINE OP        1
#DEFINE TM        2
#DEFINE QTD       3
#DEFINE QTDSPROD  4
#DEFINE PRODUTO   5
#DEFINE DESCRICAO 6
#DEFINE PESOB     7
#DEFINE MODOAPONT 8
#DEFINE LINHA     9
#DEFINE QTDSIMP   10 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³DEFINE usado no array de controle de etiqueta                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE POSPRODUTO  1
#DEFINE POSQTD      2
#DEFINE POSUSUARIO  3
#DEFINE POSNOTA     4
#DEFINE POSSERIE    5
#DEFINE POSFORNECE  6
#DEFINE POSLOJA     7
#DEFINE POSOP      11

Static nSegundo   := Seconds()

Static lManual    := .F.
STATIC lOPEncerra := .F. //OP encerrada


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CEAEST12   ³ Autor ³ Katia C.Cruz Bugov  ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de impressao de etiquetas de Tampas Intermediarias  ³±±
±±³          ³ CEA - Baseado no CRC070.prw                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Katia (JMJ)   ³17/08/07³Inibicao do campo Encerra/Finaliza            ³±±
±±³ Katia (JMJ)   ³13/06/08³ Alterada a variavel cusuario p/cusername,    Ù±±
±±                ³        ³ devido a conversao para o P10.               Ù±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function CEAEST12()
Local oOP
Local oProduto
Local oDescricao
Local oMeter
Local oQTD
Local _oQuant
Local oQTDSPallet
Local oQTDISPALLET
Local oLocalImp
Local oModoApont
Local oLinha
Local aModoApont :={"Manual"}
Local oTimer
Local aTamanho := {space(6),space(11),space(15),space(10),space(10),space(25),space(10)}
Local aArea2 := {}

Private oQTDSPROD
Private cCRWDirPlc := GetMv("MV_CRWDPLC")
Private oDlg
Private cOP            :=space(11)
Private cTM 		     :=space(3)
Private nQtdProducao   := 0          
Private _nQuant        := 0        
Private nSaldoPallet   := 0
Private nSaldoIPallet  := 0
Private nSaldoProducao := 0
Private nSaldoImp      := 0
Private cProdProducao  :=space(15)
Private cDescricao	   :=space(30)
Private cLocalImp      :=space(06)
Private cLinhaProd     :=space(1)
Private cModoApont     :=space(10)
Private nProd          := 0

Private lMSHelpAuto := .F.
Private aListBox    := {}
Private bRefresh    := {||oProduto:Refresh(),oDescricao:Refresh(),oQTDSPROD:Refresh(),_oQuant:Refresh(),oOP:Refresh(),oModoApont:Refresh(),oLinha:Refresh(),oMeter:Refresh()}
Private bMeter      := {|x|oMeter:Set(x)}
Private bOP         := {||oOP:SetFocus()}
Private oList
Private oBotaoPar
Private oBotaoExclui
Private oBotao
Private oBotao2
Private _lContinua := .f.

//Ú´PA0 - Tabela de LogÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !U_DDPA0()
	Aviso("Tabela de Log","Tabela de Log (PA0) não está disponível!",{"OK"})
EndIf
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´PA0 - Tabela de LogÃ

__cInternet := NIL

NewVar()
DEFINE MSDIALOG oDlg FROM 5, 5 TO 25, 80 TITLE OemToAnsi("Apontamento Tampa Intermediaria" )
oDlg:lEscClose := .F.

@ 002 ,003 To 060, 295 PIXEL
@ 002 ,133 To 060, 134 PIXEL
@ 008 ,007 SAY 'Tipo de Movimento' OF oDlg PIXEL SIZE 45 ,9
@ 007 ,052 MSGET cTM OF oDlg PIXEL SIZE 24 ,9 VALID ExistCpo("SF5") .and. a250TM() F3 "SF5" When Empty(cTM)
@ 021 ,007 SAY 'OP' OF oDlg PIXEL SIZE 45 ,9
@ 020 ,052 MSGET oOP VAR cOP OF oDlg PIXEL SIZE 54 ,9 Valid VldOP() F3 "SC2"

@ 034 ,007 SAY 'Quantidade' OF oDlg PIXEL SIZE 45 ,9
@ 033 ,052 MSGET _oQuant VAR _nQuant    Picture "@E 999999.999" OF oDlg PIXEL SIZE 64 ,9 Valid _nQuant > 0 .and. _nQuant <= nSaldoProducao

@ 047 ,007 SAY 'Produto' OF oDlg PIXEL SIZE 45 ,9
@ 046 ,052 MSGET oProduto VAR cProdProducao OF oDlg PIXEL SIZE 64 ,9 When .F.

@ 008 ,137 SAY 'Descricao' OF oDlg PIXEL SIZE 45 ,9
@ 007 ,187 MSGET oDescricao VAR cDescricao OF oDlg PIXEL SIZE 94 ,9 When .F.
@ 021 ,137 SAY 'Falta produzir MI' OF oDlg PIXEL SIZE 45 ,9
@ 020 ,187 MSGET oQTDSPROD VAR nSaldoProducao OF oDlg PIXEL SIZE 44 ,9 When .F.

@ 047 ,234 SAY 'Linha' OF oDlg PIXEL SIZE 14 ,9
@ 046 ,267 MSGET oLinha VAR cLinhaProd OF oDlg PIXEL SIZE 14 ,9  When .f.

@ 047 ,137 SAY 'Modo Apontamento' OF oDlg PIXEL SIZE 45 ,9
@ 046, 187 MSCOMBOBOX oModoApont  VAR cModoApont    ITEMS aModoApont    SIZE 40,09 PIXEL OF oDlg VALID  (Var2ListBox(oList:nAT),.t.)
																										  
@ 065 ,003 LISTBOX oList ITEMS aTamanho FIELDS HEADER "Linha","OP", "Produto","Qtd por Pallet","Falta produzir","Falta Imprimir","Modo" ,"Local Imp" SIZE 290, 55 ON CHANGE ListBox2Var(oList:nAT) OF oDlg PIXEL
@ 125 ,003 METER oMeter VAR nProd TOTAL 100 SIZE 290, 10 OF oDlg BARCOLOR GetSysColor(13),GetSysColor() PIXEL
@ 137 ,208 BUTTON oBotao PROMPT "Apontar" SIZE 40 ,11  FONT oDlg:oFont ACTION  Aponta(oList:nAT,.t.) OF oDlg PIXEL

*---------------------------------------------------------*
* Alterado - Katia (JMJ) 17/08/2007                              *
*---------------------------------------------------------*
//@ 137 ,258 BUTTON oBotao2 PROMPT "Encerra OP" SIZE 40 ,11  FONT oDlg:oFont ACTION FinalizaOP() OF oDlg PIXEL

*---------------------------------------------------------*

NewListBox()
DEFINE TIMER oTimer INTERVAL 3000 ACTION AnalisaSinal() OF oDlg
oTimer:Activate()

ACTIVATE MSDIALOG oDlg  CENTERED
Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GeraSD3    ³ Autor ³ Katia C.Cruz Bugov  ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava dados na tabela dos movimentos internos SD3          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GeraSD3(nQtdPerd,nX)

Local aMATA250 := {}
Local cDoc
Private lMSErroAuto := .F.
DEFAULT nQtdPerd := 0

cDoc := u_ProxDoc()

aMata250      :={{"D3_TM"     ,cTM       , NIL},;
{"D3_COD"    ,SC2->C2_PRODUTO		  , NIL},;
{"D3_UM"     ,SC2->C2_UM            , NIL},;
{"D3_OP"     ,aListBox[nX,OP]       , NIL},;
{"D3_LOCAL"  ,SC2->C2_LOCAL         , NIL},;
{"D3_CLINHA" ,SC2->C2_CLINHA        , NIL},;
{"D3_CTURNO" ,SC2->C2_CTURNO        , NIL},;
{"D3_EMISSAO",U_RetData()           , NIL},;
{"D3_DOC"    ,cDoc , NIL}}

If nQtdPerd == 0
	aadd(aMata250,{"D3_QUANT"  ,_nQuant      , NIL})
Else
	aadd(aMata250,{"D3_PERDA"  ,nQtdPerd              , NIL})
	aadd(aMata250,{"D3_QUANT"  ,0                     , NIL})
	aadd(aMata250,{"D3_PARCTOT","T"                   , NIL})
EndIf

MSExecAuto({|x|MATA250(x)},aMata250)
If lMsErroAuto
	conout(replicate("-",80))
	conout("E R R O")
	conout("Falha no apontamento da producao")
	conout("Data: "+dtoc(ddataBase))
	conout("Hora: "+Time())
	conout("Verifique o arquivo AUTOERRO.LOG")
	conout(replicate("-",80))
	Aviso("ERRO","Falha no apontamento da producao, verifique o arquivo AUTOERRO.LOG para maiores detalhes.",{"OK"})
Else
	dbSelectArea("SC2")
	If RecLock("SC2",.F.)
		SC2->C2_APNA := 0
		msUnLock()
	EndIf
endIf

Return !lMSErroAuto

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FinalizaOP ³ Autor ³ Katia C.Cruz Bugov  ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Encerra OP                                                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FinalizaOP()
Local nCont:=0
Local nH

If cModoApont#'Manual'
	MsgStop('Em modo automatico','AVISO')
	Return .f.
EndIf

If	Aviso("Atencao","Esta opcao ira encerrar a OP nao permitindo mais o apontamento, com isso a quantidade restante estara registrada como qtde perdida, confirma a finalizacao da OP?",{"Sim","Nao"}) == 2
	Return .f.
EndIf

CB0->(DBSetOrder(4))
CB0->(DBSeek(xFilial()+aListBox[oList:nAT,OP]+Space(6)))

While CB0->(! Eof() .and. CB0_FILIAL+CB0_OP+CB0_NUMSEQ == xFilial()+aListBox[oList:nAT,OP]+Space(6))
	nCont++
	CB0->(DBSkip())
End

If ! Empty(nCont)
	If	Aviso("Atencao","Existem "+Alltrim(Str(nCont,5))+" pallets ainda nao apontados, confirma o encerramento da OP?",{"Sim","Nao"}) == 2
		Return .f.
	EndIf
EndIf

If nSaldoProducao > 0
	If RecLock("SC2",.f.)
		SC2->C2_DATRF   := dDatabase
		SC2->C2_CRWFINA := Alltrim(cUserName)
		SC2->C2_CRWQFIN := SC2->C2_CRWQIMP
		SC2->C2_CRWQIMP := SC2->C2_QUANT
		MsUnlock()
	Endif
EndIf

Close(oDlg)
Return .t.
                    
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AnalisaSinal³ Autor ³ Katia C.Cruz Bugov  ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua Refresh na tela                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AnalisaSinal()
Local nX:= 0
Local aDir
Local cFile:=''

oDlg:cCaption := "Apontamento Tampa Intermediaria"
dbSelectArea("SC2")
dbSetOrder(1)
For nX:= 1 to Len(aListBox)

	cFile:=''
	
	If SC2->(dbSeek(xFilial("SC2")+aListBox[nx,1]))
       aListBox[nX,QTDSPROD] := Round(SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA,3)
       aListBox[nX,QTDSIMP ] := Round(SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA,3)
       
	   oList:Refresh()
	   
	Endif
	
	If aListBox[nX,MODOAPONT] # 'Automatico'
		loop
	EndIf
	
	IF Val(aListBox[nX,LINHA]) <= 0
		loop
	EndIf
	
	aDir := Directory(Alltrim(cCRWDirPlc)+"\*."+StrZero(Val(aListBox[nX,LINHA]),3))
	
	If Len (aDir) <= 0
		Loop
	EndIf

	If Aponta(nX,.F.)
		cFile:=aDir[1,1]
		__CopyFile(Alltrim(cCRWDirPlc)+"\"+cFile,Alltrim(cCRWDirPlc)+'\lidos\'+cFile)
		FErase(Alltrim(cCRWDirPlc)+"\"+cFile)
	EndIf
	
Next
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Aponta     ³ Autor ³ Katia C.Cruz Bugov  ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de impressao de etiquetas de Tampas Intermediarias  ³±±
±±³          ³ CEA - Baseado no CRC070.prw                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Aponta(nX,lPergunta)
Local lEtiqPrd  := ExistBlock("EtiqPrdc")
Local lOk := .t.
Local nH

If lPergunta#NIL 
	If lPergunta 
		If cModoApont#'Manual'
			MsgStop('Em modo automatico','AVISO')
			Return .f.
		EndIf
		If aListBox[nX,QTDSIMP] < aListBox[nX,3] .OR. aListBox[nX,QTDSIMP] <= 0 
			MsgStop('Op Finalizada ou com saldo insuficiente!'  + '               O saldo da OP e' + Transf(aListBox[nX,10],"@E 999,999,999.999"),'AVISO')
			return .f.
		EndIf
		If aListBox[nX,QTDSPROD] < aListBox[nX,3] .OR. aListBox[nX,QTDSPROD] <= 0
			MsgStop('Op Finalizada ou com saldo insuficiente!!' + '               O saldo da OP e' + Transf(aListBox[nX,10],"@E 999,999,999.999"),'AVISO')
			return .f.
		EndIf
		If	! MsgYesNo("Confirma o Apontamento?")
			Return .f.
		EndIf
	Else  
		If aListBox[nX,QTDSIMP] < aListBox[nX,3] .OR. aListBox[nX,QTDSIMP] <= 0 
			MsgStop('Op Finalizada ou com saldo insuficiente!'  + '               O saldo da OP e' + Transf(aListBox[nX,10],"@E 999,999,999.999"),'AVISO')
			return .f.
		EndIf
		If aListBox[nX,QTDSPROD] < aListBox[nX,3] .OR. aListBox[nX,QTDSPROD] <= 0
			MsgStop('Op Finalizada ou com saldo insuficiente!!' + '               O saldo da OP e' + Transf(aListBox[nX,10],"@E 999,999,999.999"),'AVISO')
			return .f.
		EndIf
	EndIf
EndIf

If aListBox[nX,QTDSIMP] <= 0
  	return .f.
EndIf
If aListBox[nX,QTDSPROD] <= 0
   return .f.
EndIf

nH := U_SemD3Lock() 
dbSelectArea("SC2")
SC2->(DbSetOrder(1))
SC2->(DbSeek(xFilial()+aListBox[nX,1]))
RecLock("SC2",.F.)
SC2->C2_APNA := SC2->C2_APNA + aListBox[nX,QTD]
SC2->C2_CRWQIMP +=  aListBox[nX,QTD]
MsUnLock()
nSaldoProducao := Round(SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA,3)
If VerficaSeAponta()
	GeraSD3(,nX)
EndIf
U_SemD3UnLock(nH)
oList:Refresh()
oQTDSPROD:Refresh()

Return .T.

Static Function VerficaSeAponta()
Local nTimePar := 0
If Empty(GetNewPar("MV_TIMEPRD",0) )
	Return .t.
EndIF
nTimePar := nPar*60
If (nSegundo+nTimePar <= Seconds()) .and. nTimePar > 0
	nSegundo := Seconds()
	Return .t.
EndIf
If SC2->C2_APNA == 0
	Return .f.
EndIf
Return .f.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³VldOP       ³ Autor ³ Katia C.Cruz Bugov  ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida OP                                                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VldOP()
Local nX
dbSelectArea("SC2")
dbSetOrder(1)
If ! SC2->(dbSeek(xFilial()+cOP))
	Aviso("Erro","Op nao cadastrada",{"Ok"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf                

If SC2->C2_TPOP = "P"
  MsgStop("Esta OP está com status de Prevista. Portanto ela não poderá ser produzida.")
  If Empty(aListBox[oList:nAT,OP])
  	Return .f.
  EndIf
  cOp := aListBox[oList:nAT,OP]
  Return .t.
Endif

If cTM <> SC2->C2_CRWTM
	Aviso("Erro","Tipo de Movimento Invalido. Favor verificar.",{"OK"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf

If (SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA <= 0)
	Aviso("Erro","OP ja foi encerrada, nao podera ser apontada.",{"OK"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf
If Ascan(aListBox,{|x|x[1] == cOP}) > 0
	Aviso("Erro","OP ja inserida",{"OK"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf
nX := Ascan(aListBox,{|x|Alltrim(x[LINHA]) == SC2->C2_CLINHA})
If  nX> 0
	Aviso("Erro","A Linha "+SC2->C2_CLINHA+" da OP "+cOP+" ja esta em uso na OP "+aListBox[nX,OP],{"Ok"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
EndIf

CarregaSC2(.t.)

If ! _lContinua

	Aviso("Erro"," O produto "+SC2->C2_PRODUTO+" da OP "+cOP+" nao pode ser apontado nesta rotina !",{"Ok"})
	If Empty(aListBox[oList:nAT,OP])
		Return .f.
	EndIf
	cOp := aListBox[oList:nAT,OP]
	Return .t.
	
Endif	
nProd := ((SC2->C2_CRWQIMP/SC2->C2_QUANT) *100)
eval(bMeter,nProd)
eval(bRefresh)
IncListBox()
SysRefresh()
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CarregaSC2  ³ Autor ³ Katia C.Cruz Bugov  ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega dados da ordem de producao.                         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CarregaSC2(lPrimeiraVez)

_cProdApont := GETMV("CE_PRODOP")
lPrimeiraVez := If(lPrimeiraVez==NIL,.f.,lPrimeiraVez)
cProdProducao := SC2->C2_PRODUTO
nSaldoProducao := Round(SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA,3)
nSaldoImp      := Round(SC2->C2_QUANT - SC2->C2_CRWQIMP - SC2->C2_PERDA,3)
dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial()+cProdProducao)
cDescricao := SB1->B1_DESC
dbSelectArea("SB5")   
dbSetOrder(1)
dbSeek(xFilial()+cProdProducao)
cLinhaProd := SC2->C2_CLINHA

_lContinua  :=  Iif(substr(cProdProducao,1,4) $ _cProdApont .and. sb1->b1_tipo = "PI",.t.,.f.)

If lPrimeiraVez
	cModoApont   := 'Manual'
EndIf

nSaldoPallet   := Round(nSaldoProducao/nQtdProducao,3)
nSaldoIPallet   := Round(nSaldoImp/nQtdProducao,3)
nProd := ((SC2->C2_CRWQIMP/SC2->C2_QUANT) *100)
Return .t.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³NewListBox  ³ Autor ³ Katia C.Cruz Bugov  ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializa objetos tela principal                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function NewListBox()

Local nLinha

aadd(aListBox,Array(10))
nLinha := Len(aListBox)
aListBox[nLinha,OP]       := 	""
aListBox[nLinha,PRODUTO]  := 	""
aListBox[nLinha,QTD]      := 	0
aListBox[nLinha,QTDSPROD] := 	0
aListBox[nLinha,QTDSIMP]  := 	0
aListBox[nLinha,TM]       := 	""
aListBox[nLinha,DESCRICAO]:= 	""
aListBox[nLinha,PESOB]    := 	0
aListBox[nLinha,MODOAPONT]:= 	""
aListBox[nLinha,LINHA]    := 	" "
aListBox[nLinha,PESOB]    := 	0
nProd := 0
eval(bMeter,nProd)
oList:nAT:=Len(aListBox)
oList:SetArray(aListBox)
oList:bLine := { || {aListBox[oList:nAT,LINHA],aListBox[oList:nAT,OP],aListBox[oList:nAT,PRODUTO],aListBox[oList:nAT,QTD], aListBox[oList:nAT,QTDSPROD],aListBox[oList:nAT,QTDSIMP],aListBox[oList:nAT,MODOAPONT],aListBox[oList:nAT,PESOB]} }
oList:Refresh()
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³IncListBox  ³ Autor ³ Katia C.Cruz Bugov  ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua Refresh na tela                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function IncListBox()

Local nLinha

If Len(aListBox) == 1 .and. Empty(aListBox[1,OP])
	nLinha := 1
Else
	aadd(aListBox,Array(10))
	nLinha := len(aListBox)
EndIf
aListBox[nLinha,OP]       :=  cOP
aListBox[nLinha,PRODUTO]  :=  cProdProducao
aListBox[nLinha,QTD]      :=  nQtdProducao
aListBox[nLinha,QTDSPROD] :=  nSaldoProducao
aListBox[nLinha,QTDSIMP]  :=  nSaldoImp
aListBox[nLinha,TM]       :=  cTM
aListBox[nLinha,DESCRICAO]:=  cDescricao
aListBox[nLinha,PESOB]    :=  _nQuant
aListBox[nLinha,MODOAPONT]:=  cModoApont
aListBox[nLinha,LINHA]    :=  cLinhaProd
oList:nAT:=Len(aListBox)
oList:SetArray(aListBox)
oList:bLine := { || {aListBox[oList:nAT,LINHA],aListBox[oList:nAT,OP],aListBox[oList:nAT,PRODUTO],aListBox[oList:nAT,QTD], aListBox[oList:nAT,QTDSPROD],aListBox[oList:nAT,QTDSIMP],aListBox[oList:nAT,MODOAPONT],aListBox[oList:nAT,PESOB]} }
oList:Refresh()
lManual := 	(cModoApont=='Manual')
Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Var2ListBox ³ Autor ³                     ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza informacoes no array que mostrado na tela         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork          	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Static Function Var2ListBox(nLinha)

aListBox[nLinha,OP]       := cOP
aListBox[nLinha,PRODUTO]  := cProdProducao
aListBox[nLinha,QTD]      := nQtdProducao
aListBox[nLinha,QTDSPROD] := nSaldoProducao
aListBox[nLinha,QTDSIMP]  := nSaldoImp
aListBox[nLinha,TM]       := cTM
aListBox[nLinha,DESCRICAO]:= cDescricao
aListBox[nLinha,PESOB]    := _nQuant
aListBox[nLinha,MODOAPONT]:= cModoApont
aListBox[nLinha,LINHA]    := cLinhaProd
oList:SetArray(aListBox)
oList:bLine 			  := { || {aListBox[oList:nAT,LINHA],aListBox[oList:nAT,OP],aListBox[oList:nAT,PRODUTO],aListBox[oList:nAT,QTD],aListBox[oList:nAT,QTDSPROD],aListBox[oList:nAT,QTDSIMP],aListBox[oList:nAT,MODOAPONT],aListBox[oList:nAT,PESOB]} }
oList:Refresh()
eval(bMeter,nProd)
lManual 				  := 	(cModoApont=='Manual')
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³NewVar      ³ Autor ³ Katia C.Cruz Bugov  ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializa variaveis tela principal                        ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function NewVar()
cOP		  	  := space(11)
cTM           := space(3)
nQtdProducao  := 0
nSaldoProducao:= 0
nSaldoImp     := 0
nSaldoPallet  := 0
nSaldoIPallet := 0
cProdProducao := space(15)
cDescricao    := space(30)  
nPesoBruto    := 0
cLocalImp     := MV_PAR01
cModoApont    := "Manual"
cLinhaProd 	  := ' '

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ListBox2Var ³ Autor ³ Katia C.Cruz Bugov  ³ Data ³ 14/05/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza objetos tela principal                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork - CEA    	    								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ListBox2Var(nLinha)

If Empty(aListBox[nLinha,1])
	Return
EndIf

cOP 			:= aListBox[nLinha,1]
cProdProducao 	:= aListBox[nLinha,PRODUTO]
yucao 	        := aListBox[nLinha,QTD]
nSaldoProducao  := aListBox[nLinha,QTDSPROD]
nSaldoImp       := aListBox[nLinha,QTDSIMP]
nSaldoPallet    := Round(nSaldoProducao/nQtdProducao,3)
nSaldoIPallet   := Round(nSaldoImp/nQtdProducao,3)
cTM				:= aListBox[nLinha,TM]
cDescricao 		:= aListBox[nLinha,DESCRICAO]
nPesoBruto    	:= aListBox[nLinha,PESOB]
cModoApont		:= aListBox[nLinha,MODOAPONT]
cLinhaProd		:= aListBox[nLinha,LINHA]
lManual         := (cModoApont=='Manual')

SC2->(DbSeek(xFilial()+cOP))

nProd 			:= ((SC2->C2_CRWQIMP/SC2->C2_QUANT) *100)

eval(bMeter,nProd)
eval(bRefresh)
SysRefresh()
Return

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

/*/
´Funcao LocLogÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

Grava Log

´ParametrosÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

01. Comentario

´RetornoÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

NIL

ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´Fim do ComentarioÃ
/*/

Static Function LocLog(cMensagem)
Local aArea   := SX2->(GetArea())  // Salva Area


//Ú´PA0 - Tabela de LogÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
RecLock("PA0",.T.)
PA0->PA0_FILIAL	:= xFilial("PA0")					// Filial
PA0->PA0_DATA	:= Date()							// Data do Servidor
PA0->PA0_HORA	:= Left(Time(),5)					// Hora do Servidor
PA0->PA0_USUOPE	:= Alltrim(cUserName)   			// Usuario
PA0->PA0_CODIGO	:= GetSX8Num("PA0","PA0_CODIGO")	// Sequencia
PA0->PA0_CODORI	:= GetClientIp()					// IP do Cliente
PA0->PA0_MSG 	:= cMensagem						// Mesnsagem
ConfirmSx8()
MsUnLock()
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´PA0 - Tabela de LogÃ

RestArea(aArea)						// Retorna Area
Return Nil

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
