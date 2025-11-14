#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TSM_PANEL.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSM_PANEL ³ Autor ³Roberto Souza          ³ Data ³11/09/2009³±±          
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Painel de controle de configuracoes Avancadas do TSM.       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TSM_PANEL(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cUFEnt,cRazaoS,cIEEnt)

Local	oPn1, oPn2, oPn3, oPn4, oPn5, oImg0, oImg1, oImg2, oPesq, oBtPesq
Local	oXML, oRefresh, oPnBut1, oPnBut2, oSchema, oMens, oCons, oDANFE, oPanelXML, oMarcar, oDesmarcar, oGetDe, oGetAte, oPnGet, oPnSay, oConfirma, oSay1, oSay2, 	oRecXml , oAutoPrint
Local	oTipMor, oMSG, oPanelMSG, oVoltar, oPnBut3, oParam, oCancInut, oPnBut4, oFiltro, oTemp
Local	aXML		:=	{{ "", "", "", "", ""}}
Local   oOk			:= LoadBitmap( GetResources(), "ENABLE" )
Local   oNo     	:= LoadBitmap( GetResources(), "DISABLE" )
Local   oOkM		:= LoadBitmap( GetResources(), "LBOK" )
Local   oNoM    	:= LoadBitmap( GetResources(), "LBNO" )
Local	cGetDe		:=	Replicate("0",12)	//Serie+nota
Local	cGetAte		:=	Replicate("9",12)
Local	aTipMor		:=	{STR0001,STR0002}	//"1-Por Faixa"###"2-Por Tempo"
Local	cTipMor		:=	STR0001		//"1-Por Faixa"
Local	nTemp		:=	0
Local	bConfirma	:=	{||}
Local	aMSG		:=	{{"", "", "", "", "","", "", "", "", ""}}
Local	bMensagens	:=	{||}
Local	bVoltar		:=	{|| oApp:SetPanel(1)}
Local	bParam		:=	{||}
Local	bRecXml		:=	{||}
Local	bAutoPrint	:=	{||}
Local	cPesq		:=	Space(250)
Local	bPesq		:=	{||}
Local	nPosXML		:=	0
Local	aFiltro		:=	{STR0003,STR0004,STR0005}	//"1-Não Transmitidos"###"2-Somente Transmitidos"###"3-Ambos"
Local	cFiltro		:=	STR0005	//"3-Ambos"
Local	cFiltroAnt	:=	STR0005	//"3-Ambos"
Local	lCertificado:=	.F.
Local   cProfId     := Substr(cCNPJEnt,1,8)+"TSMPANEL"
Local   cRootPath   := GetSrvProfString("ROOTPATH","")
Local   cStartPath  := GetSrvProfString("STARTPATH","")
Local   cVerDanfe   := ""
Local   cFunName    := ""
Local   cAbout      := VerTsm()[2]
Local   aAbout      := VerTsm()[1]                         
Local   nWbutton    := 80   
Local   nHbutton    := 60
Local   bDisable    := {|| MyAviso("",STR0006,{"OK"})}	//"Botao Desabilitado"
Local   bEditMenu   := {|| TSM_EDITMENU(cIdEnt, oPanel)}
Local   bCancInut   := {|| TSM_CI(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cUFEnt,2)}
Local   bEditConfig := {|| TSM_EDITCONFIG(cIdEnt, oPanel)}
Local	bConfServ	:= {|| ConfServ(cCNPJEnt)}
Local   cDescPad    := "-"
Private	lJobNfe     := Iif(Val(GetSrvProfString("TSMJOBSLEEP","30"))>=5,.T.,.F.)
Private aParam      := {}
Private aPar        := {Space(12),0,Space(12),Space(12)}
Private aPerg       := {}

oApp:SetCenterMessage("ID: "+cIdEnt+" -- CNPJ: "+cCNPJEnt+" -- "+STR0007+": "+cRazaoS)	//Razão Social
If IsUserAdv(oApp)    

	If (lRet := GENIsReady(cURL,cIdEnt,3,.T.,@lCertificado))

		@ 000, 000 MSPANEL oPnBut1 OF oPanel SIZE 000,040
		oPnBut1:Align := CONTROL_ALIGN_TOP
	                                       
		oBt1:= TButton():New( 40, 70, STR0008, oPnBut1,bEditMenu,nWbutton,nHbutton,,,,,,,,,,)	//"CONFIGURA MENUS"
		oBt1:Align := CONTROL_ALIGN_LEFT
		oBt1:SETCSS( STYLE_BTN_COMFIRM )

		oBt2:= TButton():New( 40, 70, STR0009+CRLF+STR0010+CRLF+STR0011, oPnBut1,{|| TSM_IMPXML(oPanel,oApp,cCNPJEnt,cURL,cIdEnt,cUFEnt,cIEEnt)} ,nWbutton,nHbutton,,,,,,,,,,)	//"IMPORTA"###"CADASTROS DE "###"ARQUIVOS XML"
		oBt2:Align := CONTROL_ALIGN_LEFT
		oBt2:SETCSS( STYLE_BTN_COMFIRM )
	                                    
		oBt3:= TButton():New( 40, 70, STR0012+CRLF+STR0013+CRLF+STR0014, oPnBut1,bCancInut,nWbutton,nHbutton,,,,,,,,,,)	//"INUTILIZAÇÃO"###"EM"###"LOTE"
		oBt3:Align := CONTROL_ALIGN_LEFT
		oBt3:SETCSS( STYLE_BTN_COMFIRM )
	
		oBt4:= TButton():New( 40, 70, STR0015 + CRLF + STR0016, oPnBut1,bEditConfig,nWbutton,nHbutton,,,,,,,,,,)	//"CONFIGURAÇÕES"###"BÁSICAS"
		oBt4:Align := CONTROL_ALIGN_LEFT
		oBt4:SETCSS( STYLE_BTN_COMFIRM )
	
		oBt5:= TButton():New( 40, 70, STR0017+ CRLF +STR0018, oPnBut1,bConfServ,nWbutton,nHbutton,,,,,,,,,,)	//"CONFIGURAÇÃO DOS SERVIÇOS"###"IMP, TRF E EXP"
		oBt5:Align := CONTROL_ALIGN_LEFT
		oBt5:SETCSS( STYLE_BTN_COMFIRM )	
	
		oBt6:= TButton():New( 40, 70, cDescPad, oPnBut1,bDisable,nWbutton,nHbutton,,,,,,,,,,)
		oBt6:Align := CONTROL_ALIGN_LEFT
		oBt6:SETCSS( STYLE_BTN_COMFIRM )
	

		@ 000, 000 BITMAP oImg1 RESOURCE "line.png" SIZE 000,15 OF oPanel PIXEL NO BORDER
		oImg1:lStretch:= .T.
		oImg1:Align := CONTROL_ALIGN_TOP
		
	
		@ 000, 000 MSPANEL oPnBut2 OF oPanel SIZE 000,040
		oPnBut2:Align := CONTROL_ALIGN_TOP
		
		oBt1:= TButton():New( 40, 70, cDescPad, oPnBut2,bDisable,nWbutton,nHbutton,,,,,,,,,,)
		oBt1:Align := CONTROL_ALIGN_LEFT
		oBt1:SETCSS( STYLE_BTN_COMFIRM )
	                                       
		oBt2:= TButton():New( 40, 70, cDescPad, oPnBut2,bDisable,nWbutton,nHbutton,,,,,,,,,,)
		oBt2:Align := CONTROL_ALIGN_LEFT
		oBt2:SETCSS( STYLE_BTN_COMFIRM )
	
		oBt3:= TButton():New( 40, 70, cDescPad, oPnBut2,bDisable,nWbutton,nHbutton,,,,,,,,,,)
		oBt3:Align := CONTROL_ALIGN_LEFT
		oBt3:SETCSS( STYLE_BTN_COMFIRM )
	
		oBt4:= TButton():New( 40, 70, cDescPad, oPnBut2,bDisable,nWbutton,nHbutton,,,,,,,,,,)
		oBt4:Align := CONTROL_ALIGN_LEFT
		oBt4:SETCSS( STYLE_BTN_COMFIRM )
	
		oBt5:= TButton():New( 40, 70, cDescPad, oPnBut2,bDisable,nWbutton,nHbutton,,,,,,,,,,)
		oBt5:Align := CONTROL_ALIGN_LEFT
		oBt5:SETCSS( STYLE_BTN_COMFIRM )	
	
		oBt6:= TButton():New( 40, 70, cDescPad, oPnBut2,bDisable,nWbutton,nHbutton,,,,,,,,,,)
		oBt6:Align := CONTROL_ALIGN_LEFT
		oBt6:SETCSS( STYLE_BTN_COMFIRM )
	
	
	Else
		If lCertificado
			oApp:SetPanel(2)
		Else
			oApp:SetPanel(1)
		EndIf
	EndIf

Else
	MyAviso(STR0019,STR0020,{"OK"},3) 	//"Painel de Controle"###"Usuario sem permissão de acessar o painel de controle."
	oApp:SetPanel(1)
EndIf

Return                                                                                 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³IsUserAdv ³ Autor ³Roberto Souza          ³ Data ³11/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao de usuario, somente MASTER.             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function IsUserAdv(oApp)
Local lRet := .F.
Private oAmb:=oApp

If Type("oAmb:CUSERLOGIN")<>"U"
	If AllTrim(oAmb:CUSERLOGIN) == "MASTER"
		lRet := .T.
	EndIf
EndIf	

Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ConfServ  ³ Autor ³Roberto Souza          ³ Data ³11/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que monta uma tela para manutencao dos CNPJs para    ³±±
±±³          ³ os servicos de IMPRESSAO, TRANSMISSAO e EXPORTACAO         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ConfServ(cCNPJEnt)
Local	lRet		:=	.T.
Local	oBmp1 		:= 	Nil
Local	oBmp2 		:= 	Nil
Local	oBmp3 		:=	Nil
Local	oDlg 		:= 	Nil
Local	oCNPJTrf 	:=	Nil
Local	oCNPJImp 	:=	Nil
Local	oCNPJExp 	:=	Nil
Local	oChkImp 	:=	Nil
Local	oChkExp 	:=	Nil
Local	oButOk		:=	Nil
Local	oButCanc	:=	Nil
Local 	cTrfCnpjs   := 	GetString("TSM_SERVICOS.INI","TSM_PANEL:ConfServ():1","[TSM_TRANSMISSAO]","TMSJOBCNPJ")
Local	cExpCnpjs	:=	GetString("TSM_SERVICOS.INI","TSM_PANEL:ConfServ():1","[TSM_EXPORTACAO]","TSM_JOBEXP_CNPJ","")
Local	cImpCnpjs	:=	GetString("TSM_SERVICOS.INI","TSM_PANEL:ConfServ():1","[TSM_IMPRESSAO]","TMSPRINTCNPJ","")
Local	cCNPJTrf	:=	""
Local	cCNPJImp	:=	""
Local	cCNPJExp	:=	""
Local	lChkImp		:=	.T.
Local	lChkExp		:=	.T.
Local 	nV 			:= 	30
Local 	nH 			:= 	0
Local	nCSayGet	:=	95
Local	lOpc		:=	.F.
Local	nCtrTSM		:=	0
Local	nI			:=	0
Local	oFont08N	:= 	TFont():New("Arial",08,15,,.T.,,,,.T.,.F.)
Local	oFont08		:= 	TFont():New("Arial",08,15,,.F.,,,,.T.,.F.)
Local	aSvString	:=	{}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para os CNPJs das entidades³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTratam		:=	GetString("TSM_SERVICOS.INI","TSM_PANEL:ConfServ():1","[TSM_TRANSMISSAO]","TSMJOBCNPJ")
cTrfCnpjs 	:= 	Iif(Empty(cTratam),cTrfCnpjs,cTratam)
cTratam		:=	GetString("TSM_SERVICOS.INI","TSM_PANEL:ConfServ():1","[TSM_IMPRESSAO]","TSMPRINTCNPJ")
cImpCnpjs 	:= 	Iif(Empty(cTratam),cImpCnpjs,cTratam)

If !Empty(cTrfCnpjs) .And. Empty(cExpCnpjs) .And. Empty(cImpCnpjs) .And. cTrfCnpjs==cExpCnpjs .And. cTrfCnpjs==cImpCnpjs
	lChkImp		:=	.T.
	lChkExp		:=	.T.
	cCNPJTrf	:=	cTrfCnpjs
	cCNPJImp	:=	cCNPJTrf
	cCNPJExp	:=	cCNPJTrf
Else
	lChkImp		:=	.F.
	lChkExp		:=	.F.
	cCNPJTrf	:=	cTrfCnpjs
	cCNPJImp	:=	cImpCnpjs
	cCNPJExp	:=	cExpCnpjs
EndIf
// ------------------- FIM

DEFINE MSDIALOG oDlg TITLE STR0021  FROM 0,0 TO (nV*1.7)+480,450 OF oDlg PIXEL STYLE DS_MODALFRAME	//"Configuração das entidades por serviço"

oBmp1          := TBITMAP():Create(oDlg)
oBmp1:cName    := "oBmp1"
oBmp1:nWidth   := 520
oBmp1:nHeight  := 60
oBmp1:cBmpFile := "bg_header.png"
oBmp1:lStretch := .T.   
oBmp1:nTop     := 0                     
oBmp1:nLeft    := 0                     

oBmp2          := TBITMAP():Create(oDlg)
oBmp2:cName    := "oBmp2"
oBmp2:nWidth   := 180
oBmp2:nHeight  := 60
oBmp2:cBmpFile := "logo_totvs.png"
oBmp2:lStretch := .T.   
oBmp2:nTop     := 0                     
oBmp2:nLeft    := 0                     

oBmp3          := TBITMAP():Create(oDlg)
oBmp3:cName    := "oBmp3"
oBmp3:nWidth   := 120
oBmp3:nHeight  := 60
oBmp3:cBmpFile := GetPartLogo()
oBmp3:lStretch := .T.   
oBmp3:nTop     := 0                     
oBmp3:nLeft    := 180                     

nColPrint	:=	10
@ nV+010,nH+nColPrint SAY STR0022	SIZE 150,7 PIXEL OF oDlg COLOR CLR_BLUE FONT oFont08N	//"CNPJs do serviço de <Transmissão>"
@ nV+060,nH+nColPrint SAY STR0023 	SIZE 150,7 PIXEL OF oDlg COLOR CLR_BLUE FONT oFont08N	//"CNPJs do serviço de <Impressão>"
@ nV+120,nH+nColPrint SAY STR0024 	SIZE 150,7 PIXEL OF oDlg COLOR CLR_BLUE FONT oFont08N	//"CNPJs do serviço de <Exportação>"
@ nV+183,nH+nColPrint SAY STR0025 	SIZE 200,7 PIXEL OF oDlg COLOR CLR_RED FONT oFont08N	//"    OBS: Os CNPJs devem estar separados por vírgula."

@ nV+020,nH+nColPrint GET oCNPJTrf     VAR cCNPJTrf     SIZE 205,032 PIXEL OF oDlg MEMO VALID (Iif(lChkImp,cCNPJImp:=cCNPJTrf,),Iif(lChkExp,cCNPJExp:=cCNPJTrf,),.T.)
@ nV+070,nH+nColPrint GET oCNPJImp     VAR cCNPJImp     SIZE 205,032 PIXEL OF oDlg MEMO WHEN !lChkImp
@ nV+105,nH+nColPrint CHECKBOX oChkImp VAR lChkImp PROMPT STR0026 SIZE 200,020 PIXEL COLOR CLR_BLUE FONT oFont08 VALID (lChkImp := VldChkServ(lChkImp,@cCNPJImp,cCNPJTrf),oDlg:Refresh(),.T.)	//"Mesmas entidades do serviço de <Transmissão>?"
@ nV+130,nH+nColPrint GET oCNPJExp     VAR cCNPJExp     SIZE 205,032 PIXEL OF oDlg MEMO WHEN !lChkExp
@ nV+165,nH+nColPrint CHECKBOX oChkExp VAR lChkExp PROMPT STR0026 SIZE 200,020 PIXEL COLOR CLR_BLUE FONT oFont08 VALID (lChkExp := VldChkServ(lChkExp,@cCNPJExp,cCNPJTrf),oDlg:Refresh(),.T.)	//"Mesmas entidades do serviço de <Transmissão>?"

@ nV+005,005 TO nV+195,221 OF oDlg PIXEL  
@ nV+006,006 TO nV+194,220 OF oDlg PIXEL 

@ nV+199,005 TO nV+231,221 OF oDlg PIXEL 
@ nV+200,006 TO nV+230,220 OF oDlg PIXEL 

oButOk	    := TButton():New(nV-6.7, 30, STR0027, oDlg,{|| Iif(VldConfir(@cCNPJTrf,@cCNPJExp,@cCNPJImp),(lOpc:=.T.,oDlg:End()),)},45,20,,,,,,,,,,)	//"Confirmar"
oButOk:SETCSS( STYLE_BTN_COMFIRM )

oButCanc    := TButton():New(nV-6.7, 42, STR0028 , oDlg,{|| lOpc:=.F.,oDlg:End()},45,20,,,,,,,,,,)	//"Cancelar"
oButCanc:SETCSS( STYLE_BTN_COMFIRM )

ACTIVATE MSDIALOG oDlg CENTERED

If lOpc
	aSvString	:=	{}
	aAdd(aSvString,{"TSM_TRANSMISSAO","TMSJOBCNPJ",""})
	aAdd(aSvString,{"TSM_TRANSMISSAO","TSMJOBCNPJ",cCNPJTrf})
	aAdd(aSvString,{"TSM_IMPRESSAO","TMSPRINTCNPJ",""})
	aAdd(aSvString,{"TSM_IMPRESSAO","TSMPRINTCNPJ",cCNPJImp})
	aAdd(aSvString,{"TSM_EXPORTACAO","TSM_JOBEXP_CNPJ",cCNPJExp})

	If SaveString("TSM_SERVICOS.INI","TSM_PANEL.PRW:ConfServ():2",aSvString)
		//Limpo as chaves do appserver.ini
		WriteSrvProfString("TMSJOBCNPJ", "")
		WriteSrvProfString("TSMJOBCNPJ", "")
		WriteSrvProfString("TSM_JOBEXP_CNPJ", "")
		WriteSrvProfString("TMSPRINTCNPJ", "")
		WriteSrvProfString("TSMPRINTCNPJ", "")
		For nI := 1 To 50
			If !Empty(GetSrvProfString ("TMSJOBCNPJ"+AllTrim(Str(nI,2)),""))
				WriteSrvProfString("TMSJOBCNPJ"+AllTrim(Str(nI,2)), "")
			EndIf
			If !Empty(GetSrvProfString ("TSMJOBCNPJ"+AllTrim(Str(nI,2)),""))							
				WriteSrvProfString("TSMJOBCNPJ"+AllTrim(Str(nI,2)), "")
			EndIf
			If !Empty(GetSrvProfString ("TSM_JOBEXP_CNPJ"+AllTrim(Str(nI,2)),""))
				WriteSrvProfString("TSM_JOBEXP_CNPJ"+AllTrim(Str(nI,2)), "")
			EndIf
			If !Empty(GetSrvProfString ("TMSPRINTCNPJ"+AllTrim(Str(nI,2)),""))
				WriteSrvProfString("TMSPRINTCNPJ"+AllTrim(Str(nI,2)), "")
			EndIf
			If !Empty(GetSrvProfString ("TSMPRINTCNPJ"+AllTrim(Str(nI,2)),""))
				WriteSrvProfString("TSMPRINTCNPJ"+AllTrim(Str(nI,2)), "")
			EndIf
		Next nI
	EndIf	
	
	MyAviso(STR0029,STR0030,{"OK"},3)	//"Alerta"###"Alteração efetuada com sucesso, não é necessário reiniciar os serviços, eles utilizaram esta nova configuração automaticamente."
EndIf

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldChkServ³ Autor ³Roberto Souza          ³ Data ³11/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que valida e exibe uma mensagem ao selecionar um box ³±±
±±³          ³ na tela de configuracao dos CNPJs                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VldChkServ(lChk,cStrRefr,cStrAtu)
Local	lRet	:=	lChk

If lChk .And. cStrRefr<>cStrAtu
	If MyAviso(STR0031, STR0032+CRLF+CRLF+STR0033, {STR0034,STR0035},3) == 1	//"Config. Serviços"###"Confirma atribuição das mesmas entidades do serviço de <Transmissão> para este serviço ?"###"Obs: O conteúdo deste campo será substituído."###"Sim"###"Não"
		cStrRefr:=cStrAtu
	Else
		lRet	:=	.F.
	EndIf
EndIf
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldConfir ³ Autor ³Roberto Souza          ³ Data ³11/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que valida e exibe uma mensagem ao selecionar um box ³±±
±±³          ³ na tela de configuracao dos CNPJs                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VldConfir(cCNPJTrf,cCNPJExp,cCNPJImp)
Local	lRet   		:=	.T.
Local	nCtdChar	:=	0
Local	cValid		:=	""
Local	nI			:=	0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para os CNPJs de transmissao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCNPJTrf	:=	AllTrim(cCNPJTrf)
For nI := 1 To Len(cCNPJTrf)
	If SubStr(cCNPJTrf,nI,1)$"," .Or. nI==Len(cCNPJTrf)
		If (nI<Len(cCNPJTrf) .And. (nCtdChar==11 .Or. nCtdChar==14)) .Or.;
			(nI==Len(cCNPJTrf) .And. (nCtdChar==10 .Or. nCtdChar==13))
			nCtdChar	:=	0
			Loop
		Else
			cValid	+=	STR0036	//"O CNPJ/CPF da entidade para o serviço de transmissão está informado errado. Deve ser informado com todos os caracteres, sem a necessidade da máscara (/, - ou .); deve também ser um CNPJ/CPF válido e ter 14 ou 11 caracteres(CNPJ ou CPF)."
			lRet	:=	.F.
			Exit
		EndIf
	EndIf
	nCtdChar++
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para os CNPJs de impressao  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	nCtdChar	:=	0
	cCNPJImp	:=	AllTrim(cCNPJImp)
	For nI := 1 To Len(cCNPJImp)
		If SubStr(cCNPJImp,nI,1)$"," .Or. nI==Len(cCNPJImp)
			If (nI<Len(cCNPJImp) .And. (nCtdChar==11 .Or. nCtdChar==14)) .Or.;
				(nI==Len(cCNPJImp) .And. (nCtdChar==10 .Or. nCtdChar==13))
				nCtdChar	:=	0
				Loop
			Else
				cValid	+=	STR0037	//"O CNPJ/CPF da entidade para o serviço de impressão está informado errado. Deve ser informado com todos os caracteres, sem a necessidade da máscara (/, - ou .); deve também ser um CNPJ/CPF válido e ter 14 ou 11 caracteres(CNPJ ou CPF)."
				lRet	:=	.F.
				Exit
			EndIf
		EndIf
		nCtdChar++
	Next nI
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para os CNPJs de exportacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	nCtdChar	:=	0
	cCNPJExp	:=	AllTrim(cCNPJExp)
	For nI := 1 To Len(cCNPJExp)
		If SubStr(cCNPJExp,nI,1)$"," .Or. nI==Len(cCNPJExp)
			If (nI<Len(cCNPJExp) .And. (nCtdChar==11 .Or. nCtdChar==14)) .Or.;
				(nI==Len(cCNPJExp) .And. (nCtdChar==10 .Or. nCtdChar==13))
				nCtdChar	:=	0
				Loop
			Else
				cValid	+=	STR0038	//"O CNPJ/CPF da entidade para o serviço de exportação está informado errado. Deve ser informado com todos os caracteres, sem a necessidade da máscara (/, - ou .); deve também ser um CNPJ/CPF válido e ter 14 ou 11 caracteres(CNPJ ou CPF)."
				lRet	:=	.F.
				Exit
			EndIf
		EndIf
		nCtdChar++
	Next nI
EndIf

If !Empty(cValid)
	cValid	+=	CRLF+CRLF+STR0039	//"OBS: Para mais de um CNPJ/CPF, informá-los separando por vírgula. Ex: 12345678901234,22333444555566,12345678901"
	MyAviso(STR0040,cValid,{"OK"},3)	//"Erro - Corrigir"
EndIf

Return lRet