#INCLUDE "TSMMON.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"                        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSM_MON   ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±          
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de monitoramento das notas fiscais transmitidas a    ³±±
±±³          ³ SEFAZ.                                                     ³±±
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
Function TSM_MON(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cUFEnt,cRazaoS)

Local	oPn1, oPn2, oPn3, oPn4, oPn5, oImg1, oImg2, oPesq, oBtPesq, oPnXML1, oPnMSG1
Local	oXML, oRefresh, oPnBut1,oPnBut1B, oPnBut2, oSchema, oMens, oCons, oDANFE, oPanelXML, oMarcar, oDesmarcar, oGetDe, oGetAte, oPnGet, oPnSay, oConfirma, oSay1, oSay2, 	oRecXml , oAutoPrint
Local	oTipMor, oMSG, oPanelMSG, oVoltar, oPnBut3, oParam, oCancInut, oPnBut4, oFiltro, oTemp , oSaldo, oGetDe2, oGetAte2
Local	aXML		:=	{{ "", "", "", "", ""}}
Local   oOk			:= LoadBitmap( GetResources(), "ENABLE" )
Local   oNo     	:= LoadBitmap( GetResources(), "DISABLE" )
Local   oOkM		:= LoadBitmap( GetResources(), "LBOK" )
Local   oNoM    	:= LoadBitmap( GetResources(), "LBNO" )
Local	cGetDe		:=	Replicate("0",3)	//Serie+nota
Local	cGetDe2		:=	Replicate("0",9)	//Serie+nota
Local	cGetAte		:=	Replicate("9",3)
Local	cGetAte2	:=	Replicate("9",9)
Local	aTipMor		:=	{STR0001,STR0002}		//"1-Por Faixa"###"2-Por Tempo"
Local	cTipMor		:=	STR0001	//"1-Por Faixa"
Local	nTemp		:=	0
Local	bConfirma	:=	{||}
Local	aMSG		:=	{{"", "", "", "", "","", "", "", "", ""}}
Local	bMensagens	:=	{||}
Local	bVoltar		:=	{||}
Local	bParam		:=	{||}
Local	bRecXml		:=	{||}
Local	bAutoPrint	:=	{||}
Local 	bCancInut   := {|| MsgRun(STR0020,STR0004,{||ProcCanc(cURL,cIdEnt,aXML,cCNPJEnt,cUFEnt)}),MsgRun(STR0021,STR0004,{||aXML := ProcMnt(cIdEnt,cURL,Val(SubStr(cTipMor,1,1)),{cGetDe,cGetAte,nTemp,cGetDe2,cGetAte2},cFiltro,lViewIDNFe),oXML:SetArray(aXML),oXML:Refresh()})}
Local	cPesq		:=	Space(250)
Local	bPesq		:=	{||}
Local	nPosXML		:=	0
Local	aFiltro		:=	{STR0070,STR0071,STR0072}	//"1-Não Transmitidos"###"2-Somente Transmitidos"###"3-Ambos"
Local	cFiltro		:=	STR0072	//"3-Ambos"
Local	cFiltroAnt	:=	STR0072	//"3-Ambos"
Local	bRefresh	:=	{||MsgRun(STR0012,STR0004,{||aXML := ProcMnt(cIdEnt,cURL,Val(SubStr(cTipMor,1,1)),{cGetDe,cGetAte,nTemp,cGetDe2,cGetAte2},cFiltro,lViewIDNFe),oXML:SetArray(aXML),oXML:nAt:=1,oXML:Refresh()})}
Local	lCertificado:=	.F.
Local   cProfId     := cCNPJEnt+"TSMMON"
Local   cRootPath   := GetSrvProfString("ROOTPATH","")
Local   cStartPath  := GetSrvProfString("STARTPATH","")
Local   cVerDanfe   := ""
Local   cFunName    := ""
Local   cAbout      := VerTsm()[2]
Local   aAbout      := VerTsm()[1]                         
Local 	lCancInut   := (IsUserAdv(oApp) .Or. AllTrim(TSMGetSx6(Space(6), "MV_JOBCANC", "0")) == "1")
Local	lEof		:=	.F.
Local	lViewIDNFe	:=	GetSrvProfString("TSM_VIEW_IDS","0")=="1"

Private	lJobNfe     := Iif(Val(GetSrvProfString("TSMJOBSLEEP","30"))>=5,.T.,.F.)
Private aParam      := {}
Private aPar        := {Space(12),0,Space(3),Space(9),Space(3),Space(9)}
Private aPerg       := {}
	
oApp:SetCenterMessage("ID: "+cIdEnt+" -- CNPJ: "+cCNPJEnt+STR0073+cRazaoS)	//" -- Razão Social: "
	
aadd(aPerg,{1,STR0005,aPar[01],"",         ".T.","",".T.",12,.F.})
aadd(aPerg,{1,STR0006,aPar[02],"",         ".T.","",".T.",05,.F.})
aadd(aPerg,{1,STR0007,aPar[03],"000",      ".T.","",".T.",03,.F.})
aadd(aPerg,{1,STR0008,aPar[04],"000000000",".T.","",".T.",09,.F.})
aadd(aPerg,{1,STR0008,aPar[05],"999",      ".T.","",".T.",03,.F.})
aadd(aPerg,{1,STR0008,aPar[06],"999999999",".T.","",".T.",09,.F.})

FwParLoad(cProfId,aPerg,6,aPar[06],@lEof)
If lEof
	cTipMor      := FwParLoad(cProfId,aPerg,1,aPar[01])
	nTemp        := FwParLoad(cProfId,aPerg,2,aPar[02])
	cGetDe       := PadR(SubStr(FwParLoad(cProfId,aPerg,3,aPar[03]),1,3),3)
	cGetDe2      := PadR(SubStr(FwParLoad(cProfId,aPerg,3,aPar[03]),4),9)
	cGetAte      := PadR(SubStr(FwParLoad(cProfId,aPerg,4,aPar[04]),1,3),3)
	cGetAte2     := PadR(SubStr(FwParLoad(cProfId,aPerg,4,aPar[04]),4),9)
Else
	cTipMor      := FwParLoad(cProfId,aPerg,1,aPar[01])
	nTemp        := FwParLoad(cProfId,aPerg,2,aPar[02])
	cGetDe       := FwParLoad(cProfId,aPerg,3,aPar[03])
	cGetDe2      := FwParLoad(cProfId,aPerg,4,aPar[04])
	cGetAte      := FwParLoad(cProfId,aPerg,5,aPar[05])
	cGetAte2     := FwParLoad(cProfId,aPerg,6,aPar[06])
EndIf

If (lRet := GENIsReady(cURL,cIdEnt,3,.T.,@lCertificado))
	bMensagens	:=	{||oPnBut1:Hide(),oPnBut1B:Hide(),oPanelXML:Hide(),oPnBut3:Hide(),aMsg := aXML[oXML:nAt,9],oMSG:SetArray(aMsg),oPnMSG1:Show(),oPnMSG1:Refresh(),oPnBut2:Show()}
	
	bVoltar		:=	{||oPnMSG1:Hide(),oPnBut2:Hide(),aMSG := {{"","","","","","","","","",""}},oPnBut1:Show(),oPnBut1b:Show(),oPanelXML:Show(),oPnBut3:Show()}
	
	bParam		:=	{||oPnBut1:Hide(),oPnBut1b:Hide(),oPanelXML:Hide(),oPnBut3:Hide(),oPnMSG1:Hide(),oPnBut2:Hide(),oImg2:Hide(),oPn1:Show(),oPn2:Show(),oPn3:Show(),oPn4:Show(),oImg1:Show(),oPn5:Show()}

	bConfirma	:=	{||MsgRun(STR0003,STR0004,{|| FwParSave(cProfId,{cTipMor,nTemp,cGetDe,cGetDe2,cGetAte,cGetAte2},"1"), aXML := ProcMnt(cIdEnt,cURL,Val(SubStr(cTipMor,1,1)),{cGetDe,cGetAte,nTemp,cGetDe2,cGetAte2},cFiltro,lViewIDNFe)}),;	//"Processando o filtro selecionado..."###"Aguarde"
		Iif(aXML==Nil.Or.Len(aXML)==0,,(oPn1:Hide(), oPn2:Hide(), oPn3:Hide(), oPn4:Hide(), oImg1:Hide(), oPn5:Hide(), oPnBut1:Show(),oPnBut1b:Show(), oPanelXML:Show(),oPnBut3:Show(),oImg2:Show(),oXML:nAt:=1,oXML:SetArray(aXML)))}

	bPesq		:=	{|| Iif((nPosXML:=aScan(aXML,{|aX|Left(aX[2],Len(AllTrim(cPesq)))==AllTrim(cPesq)}))>0,oXML:nAt:=nPosXML,),.t.}
	
	bRecXml     :=  {|| XmlExport(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cUFEnt)}
                  
    bAutoPrint  :=  {|| MyAviso("Sobre",cAbout,{"Ok"},3)}       
           
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros para monitoramento.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 000, 000 MSPANEL oPn1 OF oPanel SIZE 000,015
	oPn1:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn1 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn1 SIZE 080,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0005 SIZE 070,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"Tipo de monitoramento ?"
	@ 000,000 COMBOBOX oTipMor VAR cTipMor ITEMS aTipMor SIZE 50,010 OF oPnGet PIXEL
	
	@ 000, 000 MSPANEL oPn2 OF oPanel SIZE 000,015
	oPn2:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn2 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn2 SIZE 080,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,000 SAY STR0006 SIZE 070,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"Tempo ?"
	@ 000,000 MSGET oTemp VAR nTemp SIZE 30,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) PICTURE "99999" WHEN SubStr(cTipMor,1,1)=="2"
	
	@ 000, 000 MSPANEL oPn3 OF oPanel SIZE 000,015
	oPn3:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn3 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn3 SIZE 080,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	
	If lViewIDNFe
		cGetDe	:=	PadR(cGetDe,250)
		@ 004,000 SAY "ID Inicial" SIZE 070,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)
		@ 000,000 MSGET oGetDe  VAR cGetDe  SIZE 100,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) PICTURE "@!" WHEN SubStr(cTipMor,1,1)=="1"
		oGetDe2 := oGetDe
	Else
		@ 004,000 SAY STR0007 SIZE 070,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"Faixa inicial ?"
		@ 000,000 MSGET oGetDe  VAR cGetDe  SIZE 025,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) PICTURE "999" WHEN SubStr(cTipMor,1,1)=="1"
		@ 000,030 MSGET oGetDe2 VAR cGetDe2 SIZE 045,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) PICTURE "999999999" WHEN SubStr(cTipMor,1,1)=="1"
	EndIf
	
	@ 000, 000 MSPANEL oPn4 OF oPanel SIZE 000,015
	oPn4:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn4 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn4 SIZE 080,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	
	If lViewIDNFe
		cGetAte	:=	PadR(cGetAte,250)
		@ 004,000 SAY "ID Final" SIZE 070,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"Faixa Final ?"
		@ 000,000 MSGET oGetAte  VAR cGetAte  SIZE 100,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) PICTURE "@!" WHEN SubStr(cTipMor,1,1)=="1"
		oGetAte2	:=	oGetAte
	Else
		@ 004,000 SAY STR0008 SIZE 070,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"Faixa Final ?"
		@ 000,000 MSGET oGetAte  VAR cGetAte  SIZE 025,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) PICTURE "999" WHEN SubStr(cTipMor,1,1)=="1"
		@ 000,030 MSGET oGetAte2 VAR cGetAte2 SIZE 045,010 PIXEL OF oPnGet COLOR RGB(103, 103, 103) PICTURE "999999999" WHEN SubStr(cTipMor,1,1)=="1"
	EndIf
	
	oTipMor:BCHANGE := {||;
	 Iif(SubStr(cTipMor,1,1)=="1",(oGetDe:lActive:=.T.,oGetAte:lActive:=.T.,oTemp:lActive:=.F.,oGetDe:lCanGotFocus:=.T. ),;
	(oTemp:lActive:=.T.,oGetDe:lActive:=.F.,oGetAte:lActive:=.F.,oTemp:lCanGotFocus:= .T.)) }

	@ 000,000 BITMAP oImg1 RESOURCE "line.png" SIZE 000,5 OF oPanel PIXEL NO BORDER
	oImg1:lStretch := .T.
	oImg1:Align := CONTROL_ALIGN_TOP
	
	@ 000, 000 MSPANEL oPn5 OF oPanel SIZE 000,015
	oPn5:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn5 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn5 SIZE 080,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	oConfirma:= TButton():New( 000, 000, STR0009, oPnGet,bConfirma,40,10,,,,,,,,,,)	//"Confirmar"


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botoes Superiores³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	@ 000, 000 MSPANEL oPnBut1 OF oPanel SIZE 000,015
	oPnBut1:Align := CONTROL_ALIGN_TOP
	oParam		:= TButton():New( 000, 000, STR0010, oPnBut1,bParam,40,10,,,,,,,,,,)	//"Parâmetros"

	oRefresh	:= TButton():New( 000, 000, STR0011, oPnBut1,bRefresh,40,10,,,,,,,,,,)	//"Refresh"###"Atualizando monitor..."###"Aguarde"
	oSchema		:= TButton():New( 000, 000, STR0013, oPnBut1,{||MsgRun(STR0014,STR0004,{||ProcSchema(cURL,cIdEnt,aXML[oXML:nAt,2],2)})},40,10,,,,,,,,,,)	//"Schema"###"Processando Schema..."###"Aguarde"
	oMens		:= TButton():New( 000, 000, STR0015, oPnBut1,bMensagens,40,10,,,,,,,,,,)	//"Mensagens"
	oCons		:= TButton():New( 000, 000, STR0016, oPnBut1,{||MsgRun(STR0017,STR0004,{||ProcConsNF(cURL,cIdEnt,aXML[oXML:nAt,2])})},40,10,,,,,,,,,,)	//"Consulta NF"###"Consultando documento fiscal..."###"Aguarde"
	oDANFE		:= TButton():New( 000, 000, STR0018, oPnBut1,{|| Danfe(cIdEnt,aXML,cURL,cCNPJEnt,oPanel)},40,10,,,,,,,,,,)	//"Impr. DANFE"
	oCancInut	:= TButton():New( 000, 000, STR0019, oPnBut1,{|| Iif(lCancInut, Eval(bCancInut), MyAviso(STR0074,STR0075,{"OK"},3))},44,10,,,,,,,,,,)	//"Cancelamento"###"Usuario sem permissão para o cancelamento de notas."

	oRecXml		:= TButton():New( 000, 000, STR0062, oPnBut1,bRecXml,40,10,,,,,,,,,,)	//"Rec. Xml"	                                                                                                   
	oAutoPrint	:= TButton():New( 000, 000, STR0076, oPnBut1,bAutoPrint,40,10,,,,,,,,,,)//'Sobre'
	
	@ 000,000 MSGET oPesq VAR cPesq SIZE 85,010 PIXEL OF oPnBut1 COLOR RGB(103, 103, 103)
	oBtPesq		:= TButton():New( 000, 000, STR0022, oPnBut1,bPesq,40,10,,,,,,,,,,)	//"Pesquisar"

	oPnBut1:Hide()

	@ 000,000 BITMAP oImg2 RESOURCE "line.png" SIZE 000,5 OF oPanel PIXEL NO BORDER
	oImg2:lStretch := .T.
	oImg2:Align := CONTROL_ALIGN_TOP
	oImg2:Hide()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botoes Inferiores³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	@ 000, 000 MSPANEL oPnBut1b OF oPanel SIZE 000,015
	oPnBut1b:Align := CONTROL_ALIGN_TOP
	oSaldo	:= TButton():New( 000, 000, STR0077, oPnBut1b,{|| TSM_GETSDO(oPanel,cIdEnt, cUrl)},40,10,,,,,,,,,,)	//"Saldo"
	oPnBut1b:Hide()

		
	//ÚÄÄÄÄÄÄÄ¿
	//³Monitor³
	//ÀÄÄÄÄÄÄÄÙ
	@ 000, 000 MSPANEL oPnXML1 SIZE 000,000 OF oPanel
	oPnXML1:Align := CONTROL_ALIGN_ALLCLIENT

	@ 000, 000 MSPANEL oPanelXML OF oPnXML1 SIZE 000,000
	oPanelXML:Align := CONTROL_ALIGN_ALLCLIENT

	oXML := TwBrowse():New(000,000,000,000,,,,oPanelXML,,,,,,,,,,,,.F.,,.T.,,.F.,,)

	oXML:AddColumn(TCColumn():New(OemToAnsi("")				,{|| IIf(!aXML[oXML:nAt,1],oNoM,oOkM) },,,,'LEFT',16,.T.,.F.,,,,.T.,)) // "Nome"
	oXML:AddColumn(TCColumn():New(OemToAnsi("")				,{|| IIf(Empty(aXML[oXML:nAt,5]),oNo,oOk) },,,,'LEFT',16,.T.,.F.,,,,.T.,)) // "Nome"
	If lViewIDNFe
		oXML:AddColumn(TCColumn():New(OemtoAnsi("ID NFe")           ,{|| aXML[oXML:nAt,2] },,,,'LEFT',,.F.,.F.,,,,.F.,)) 	// "Serie"
	Else
		oXML:AddColumn(TCColumn():New(OemtoAnsi(STR0078)           ,{|| Substr(aXML[oXML:nAt,2],1,3) },,,,'LEFT',,.F.,.F.,,,,.F.,)) 	// "Serie"
		oXML:AddColumn(TCColumn():New(OemtoAnsi(STR0079)       	,{|| Substr(aXML[oXML:nAt,2],4,9) },,,,'LEFT',,.F.,.F.,,,,.F.,)) 	// "Documento"
	EndIf
	oXML:AddColumn(TCColumn():New(OemtoAnsi(STR0023)          	,{|| aXML[oXML:nAt,3] },,,,'LEFT',,.F.,.F.,,,,.F.,))	 	// "Ambiente"	
	oXML:AddColumn(TCColumn():New(OemtoAnsi(STR0024)      		,{|| aXML[oXML:nAt,4] },,,,'LEFT',,.F.,.F.,,,,.F.,))	 	// "Modalidade"
	oXML:AddColumn(TCColumn():New(OemtoAnsi(STR0025)			,{|| aXML[oXML:nAt,5] },,,,'LEFT',,.F.,.F.,,,,.F.,)) 	// "Protocolo"
	oXML:AddColumn(TCColumn():New(OemtoAnsi(STR0026)			,{|| aXML[oXML:nAt,6] },,,,'LEFT',300,.F.,.F.,,,,.F.,)) // "Recomendação"
	oXML:bLDbLClick :=  {|| aXML[oXML:nAT,1] := !aXML[oXML:nAT,1]}
	oXML:Align := CONTROL_ALIGN_ALLCLIENT
	oPanelXML:Hide()
	
	@ 000, 000 MSPANEL oPnBut3 OF oPanel SIZE 000,15
	oPnBut3:Align := CONTROL_ALIGN_BOTTOM
	oMarcar		:= TButton():New( 10, 50, STR0080, oPnBut3,{|| MarcaDes(1,oMarcar,aXML,oXML)},40,10,,,,,,,,,,)	//"Marcar"
	oDesmarcar	:= TButton():New( 10, 50, STR0081, oPnBut3,{|| MarcaDes(2,oDesmarcar,aXML,oXML)},40,10,,,,,,,,,,)	//"Desmarcar"
	@ 004,245 SAY STR0082 SIZE 070,010 PIXEL RIGHT OF oPnBut3 COLOR RGB(103, 103, 103)	//"Filtro"
	@ 000, 325 MSPANEL oPnBut4 OF oPnBut3 SIZE 163,15
	@ 000,000 COMBOBOX oFiltro VAR cFiltro ITEMS aFiltro SIZE 000,000 OF oPnBut4 PIXEL VALID Iif(cFiltro<>cFiltroAnt,(Eval(bRefresh),cFiltroAnt:=cFiltro,.T.),.T.)
	oFiltro:Align	:=	CONTROL_ALIGN_ALLCLIENT
	oPnBut3:Hide()
	
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Mensagens³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	
	@ 000, 000 MSPANEL oPnMSG1 SIZE 000,000 OF oPanel
	oPnMSG1:Align := CONTROL_ALIGN_ALLCLIENT

	@ 000, 000 MSPANEL oPanelMSG OF oPnMSG1 SIZE 000,000
	oPanelMSG:Align := CONTROL_ALIGN_ALLCLIENT

	oMSG := TwBrowse():New(000,000,000,000,,,,oPanelMSG,,,,,,,,,,,,.F.,,.T.,,.F.,,)
	oMSG:AddColumn(TCColumn():New(OemToAnsi(STR0027)  	,{|| aMsg[oMSG:nAt,01] },,,,'LEFT',,.F.,.F.,,,,.F.,))	//"Lote"
	oMSG:AddColumn(TCColumn():New(OemToAnsi(STR0028)  	,{|| aMsg[oMSG:nAt,02] },,,,'LEFT',,.F.,.F.,,,,.F.,))	//"Dt.Lote"
	oMSG:AddColumn(TCColumn():New(OemToAnsi(STR0029)  	,{|| aMsg[oMSG:nAt,03] },,,,'LEFT',,.F.,.F.,,,,.F.,))	//"Hr.Lote"
	oMSG:AddColumn(TCColumn():New(OemToAnsi(STR0030)	,{|| aMsg[oMSG:nAt,04] },,,,'LEFT',,.F.,.F.,,,,.F.,))	//"Recibo SEF"
	oMSG:AddColumn(TCColumn():New(OemToAnsi(STR0031)	,{|| aMsg[oMSG:nAt,05] },,,,'LEFT',,.F.,.F.,,,,.F.,))	//"Cod.Env.Lote"
	oMSG:AddColumn(TCColumn():New(OemToAnsi(STR0032)	,{|| aMsg[oMSG:nAt,06] },,,,'LEFT',,.F.,.F.,,,,.F.,))	//"Msg.Env.Lote"
	oMSG:AddColumn(TCColumn():New(OemToAnsi(STR0033)	,{|| aMsg[oMSG:nAt,07] },,,,'LEFT',,.F.,.F.,,,,.F.,))	//"Cod.Ret.Lote"
	oMSG:AddColumn(TCColumn():New(OemToAnsi(STR0034)	,{|| aMsg[oMSG:nAt,08] },,,,'LEFT',,.F.,.F.,,,,.F.,))	//"Msg.Ret.Lote"
	oMSG:AddColumn(TCColumn():New(OemToAnsi(STR0035)	,{|| aMsg[oMSG:nAt,09] },,,,'LEFT',,.F.,.F.,,,,.F.,))   //"Cod.Ret.NFe"
	oMSG:AddColumn(TCColumn():New(OemToAnsi(STR0043)	,{|| aMsg[oMSG:nAt,10] },,,,'LEFT',300,.F.,.F.,,,,.F.,))//"Msg.Ret.NFe"
	oMSG:bLDbLClick := {|| .t.}
	oMSG:Align := CONTROL_ALIGN_ALLCLIENT
	oPnMSG1:Hide()

	@ 000, 000 MSPANEL oPnBut2 OF oPanel SIZE 000,015
	oPnBut2:Align := CONTROL_ALIGN_BOTTOM
	oVoltar:= TButton():New( 10, 50, STR0036, oPnBut2,bVoltar,40,10,,,,,,,,,,)	//"Voltar"
	oPnBut2:Hide()
	
	oTipMor:Align := CONTROL_ALIGN_LEFT
	oTipMor:setCSS( STYLE_COMBOBOX )
	oTemp:Align := CONTROL_ALIGN_LEFT
	oTemp:setCSS( STYLE_FORM )
	oGetDe:Align := CONTROL_ALIGN_LEFT
	oGetDe:setCSS( STYLE_FORM )
	oGetDe2:Align := CONTROL_ALIGN_LEFT
	oGetDe2:setCSS( STYLE_FORM )
	oGetAte:Align := CONTROL_ALIGN_LEFT
	oGetAte:setCSS( STYLE_FORM )
	oGetAte2:Align := CONTROL_ALIGN_LEFT
	oGetAte2:setCSS( STYLE_FORM )
	oConfirma:Align := CONTROL_ALIGN_LEFT
	oConfirma:SETCSS( STYLE_BTN_COMFIRM )
	
	oRefresh:Align := CONTROL_ALIGN_LEFT
	oRefresh:SETCSS( STYLE_BTN_COMFIRM ) 
    
	oSchema:Align := CONTROL_ALIGN_LEFT
	oSchema:SETCSS( STYLE_BTN_COMFIRM )
	oMens:Align := CONTROL_ALIGN_LEFT
	oMens:SETCSS( STYLE_BTN_COMFIRM )
	oCons:Align := CONTROL_ALIGN_LEFT
	oCons:SETCSS( STYLE_BTN_COMFIRM )
	oParam:Align := CONTROL_ALIGN_LEFT
	oParam:SETCSS( STYLE_BTN_COMFIRM )

	oDANFE:Align := CONTROL_ALIGN_LEFT
	oDANFE:SETCSS( STYLE_BTN_COMFIRM )

	oCancInut:Align := CONTROL_ALIGN_LEFT
	oCancInut:SETCSS( STYLE_BTN_COMFIRM )

	oRecXml:Align := CONTROL_ALIGN_LEFT
	oRecXml:SETCSS( STYLE_BTN_COMFIRM )                                      
           
	oAutoPrint:Align := CONTROL_ALIGN_LEFT
	oAutoPrint:SETCSS( STYLE_BTN_COMFIRM )                                      
	
	oPesq:Align := CONTROL_ALIGN_LEFT
	oPesq:setCSS( STYLE_FORM )
	oBtPesq:Align := CONTROL_ALIGN_LEFT
	oBtPesq:SETCSS( STYLE_BTN_COMFIRM )
                                     
	oSaldo:Align := CONTROL_ALIGN_LEFT
	oSaldo:setCSS( STYLE_BTN_COMFIRM )

	oVoltar:Align := CONTROL_ALIGN_LEFT
	oVoltar:SETCSS( STYLE_BTN_COMFIRM )
	oMarcar:Align := CONTROL_ALIGN_LEFT
	oMarcar:SETCSS( STYLE_BTN_COMFIRM )
	oDesmarcar:Align := CONTROL_ALIGN_LEFT
	oDesmarcar:SETCSS( STYLE_BTN_COMFIRM )
	oFiltro:setCSS( STYLE_COMBOBOX )
Else
	If lCertificado
		oApp:SetPanel(2)
	Else
		oApp:SetPanel(1)
	EndIf
EndIf




Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcMnt   ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que retorna as mensagens apresentadas no monitor.    ³±±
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
Static Function ProcMnt(cIdEnt,cURL,nModelo,aParam,cFiltro,lViewIDNFe)
Local aListBox := {}
Local aMsg     := {}
Local nX       := 0
Local nY       := 0
Local lOk      := .T.
Local oWS
Local oRetorno
Private oXml

If (lRet := GENIsReady(cURL,cIdEnt,3,.T.,))
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN    := "TOTVS"
	oWS:cID_ENT       := cIdEnt 
	oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"
	
	If nModelo == 1
		oWS:cIdInicial    := Iif(lViewIDNFe,aParam[01],SubStr(aParam[01],1,3)+SubStr(aParam[04],1,9))
		oWS:cIdFinal      := Iif(lViewIDNFe,aParam[02],SubStr(aParam[02],1,3)+SubStr(aParam[05],1,9))
		lOk := oWS:MONITORFX()
		oRetorno := oWS:oWsMonitorFxResult
	Else
		oWS:nIntervalo := Max(aParam[03],60)
		lOk := oWS:MonitorTmp()
		oRetorno := oWS:oWsMonitorTmpResult
	EndIf
	If lOk
	    For nX := 1 To Len(oRetorno:oWSMONITORNFE)
	  		aMsg := {}
	 		oXml := oRetorno:oWSMONITORNFE[nX]
	 		If Type("oXml:OWSERRO:OWSLOTENFE")<>"U"
		 		For nY := 1 To Len(	oXml:OWSERRO:OWSLOTENFE) 				                            
	 				If oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE<>0
		 				aadd(aMsg,{oXml:OWSERRO:OWSLOTENFE[nY]:NLOTE,oXml:OWSERRO:OWSLOTENFE[nY]:DDATALOTE,oXml:OWSERRO:OWSLOTENFE[nY]:CHORALOTE,;
		 							oXml:OWSERRO:OWSLOTENFE[nY]:NRECIBOSEFAZ,;
		 							oXml:OWSERRO:OWSLOTENFE[nY]:CCODENVLOTE,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGENVLOTE,50),;
		 							oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETRECIBO,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETRECIBO,50),;
		 							oXml:OWSERRO:OWSLOTENFE[nY]:CCODRETNFE,PadR(oXml:OWSERRO:OWSLOTENFE[nY]:CMSGRETNFE,50)})
					EndIf					 		
	 			Next nY
	 		EndIf
	 		If (Left(cFiltro,1)=="1" .And. Empty(oXml:cPROTOCOLO)) .Or.;
		 		(Left(cFiltro,1)=="2" .And. !Empty(oXml:cPROTOCOLO)) .Or.;
		 		Left(cFiltro,1)=="3"
		 		
		    	aadd(aListBox,{ .F.,;
		    					oXml:cID,;
		    					IIf(oXml:nAMBIENTE==1,STR0083,STR0084),;	//"Produção"###"Homologação"
		    					SubStr(TSMRetMod(oXml:nMODALIDADE),3),;
		    					oXml:cPROTOCOLO,;
		    					PadR(oXml:cRECOMENDACAO,100),;
		    					oXml:cTEMPODEESPERA,;
		    					oXml:nTEMPOMEDIOSEF,;
		    					aMsg})
			EndIf
	    Next nX
	    If Empty(aListBox)
	    	MyAviso(STR0037,STR0038,{"Ok"})	//"Totvs Sped Manager"###"Não há dados"
	    Else
	    	aSort(aListBox,,,{|x,y| x[2]>y[2]})	    	
	    EndIf    
	Else
		MyAviso(STR0037,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs Sped Manager"
	EndIf   
	oWs:= Nil
	DelClassIntf()
	
EndIf        

Return(aListBox)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcSchema³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que apresenta e valida o schema do XML          .    ³±±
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
Function ProcSchema(cURL,cIdEnt,cIdNFe,nTipo,cXML,cRetSchema)
Local 	oWS
Local 	cMsg		:= 	""
Local	lRet		:=	.T.

DEFAULT nTipo  	:= 	1
DEFAULT cXML	:=	""

aRetSchema	:=	{}
If !Empty(cXML)
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN     := "TOTVS"
	oWS:cID_ENT        := cIdEnt
	oWs:oWsNFe:oWSNOTAS:=  NFeSBRA_ARRAYOFNFeS():New()
	aadd(oWs:oWsNFe:oWSNOTAS:oWSNFeS,NFeSBRA_NFeS():New())
	oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cID := cIdNfe
	oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cXML:= EncodeUtf8(cXML)
	oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"
	If oWS:Schema()
		If Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)
			cRetSchema	:=	STR0039		//"Schema valido"
		Else
			cRetSchema	:=	IIF(Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM),STR0039,oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)	//"Schema valido"
		EndIf
	Else
		cRetSchema	:=	IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
	EndIf
Else
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN        := "TOTVS"
	oWS:cID_ENT           := cIdEnt
	oWS:oWSNFEID          := NFESBRA_NFES2():New()
	oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
	aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
	Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := cIdNfe
	oWS:nDIASPARAEXCLUSAO := 0
	oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"			
	If oWS:RETORNANOTAS()
		If nTipo == 1
			Do Case
				Case oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA <> Nil
					MyAviso(STR0037,oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFECANCELADA:cXML,{"Ok"},3)	//"Totvs SPED Manager"
				OtherWise
					MyAviso(STR0037,oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML,{"Ok"},3)		//"Totvs SPED Manager"
			EndCase
		Else
			cMsg := AllTrim(oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML)
			MyAviso(STR0037,@cMsg,{"Ok"},3,/*cCaption2*/,/*nRotAutDefault*/,/*cBitmap*/,.T.)		//"Totvs SPED Manager"
		    If Substr(Upper(cMsg),1,3)=="ID="
				MyAviso(STR0037,STR0039,{"Ok"})		//"Totvs SPED Manager"
			Else
				oWS:= WSNFeSBRA():New()
				oWS:cUSERTOKEN     := "TOTVS"
				oWS:cID_ENT        := cIdEnt
				oWs:oWsNFe:oWSNOTAS:=  NFeSBRA_ARRAYOFNFeS():New()
				aadd(oWs:oWsNFe:oWSNOTAS:oWSNFeS,NFeSBRA_NFeS():New())
				oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cID := cIdNfe
				oWs:oWsNFe:oWSNOTAS:oWsNFes[1]:cXML:= EncodeUtf8(cMsg)
				oWS:_URL          := AllTrim(cURL)+"/NFeSBRA.apw"
	
				If oWS:Schema()
					If Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM)
						MyAviso(STR0037,STR0039,{"Ok"})		//"Totvs SPED Manager"###"Schema valido"
					Else
						MyAviso(STR0037,IIF(Empty(oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM),STR0039,oWS:oWSSCHEMARESULT:oWSNFES4[1]:cMENSAGEM),{"Ok"},3)	//"Totvs SPED Manager"###"Schema valido"
					EndIf
				Else
					MyAviso(STR0037,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs SPED Manager"
				EndIf
			EndIf	
		EndIf
	Else
		MyAviso(STR0037,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"STotvs SPED Manager"
	EndIf
EndIf
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcConsNF³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que apresenta o posicionamento da SEFAZ referente a  ³±±
±±³          ³ um determinado documento fiscal.                           ³±±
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
Static Function ProcConsNF(cURL,cIdEnt,cProtID)
Local cMensagem:= ""
Local oWS

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o codigo da entidade                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If !Empty(cIdEnt)

	oWs:= WsNFeSBra():New()
	oWs:cUserToken   := "TOTVS"
	oWs:cID_ENT      := cIdEnt
	oWs:_URL         := AllTrim(cURL)+"/NFeSBRA.apw"
	oWs:cNFECONSULTAPROTOCOLOID := cProtID
	If oWs:ConsultaProtocoloNfe()
		cMensagem := ""
		If !Empty(oWs:oWSCONSULTAPROTOCOLONFERESULT:cVERSAO)
			cMensagem += STR0040+oWs:oWSCONSULTAPROTOCOLONFERESULT:cVERSAO+CRLF	//"Versão: "
		EndIf
		cMensagem += STR0041+IIf(oWs:oWSCONSULTAPROTOCOLONFERESULT:nAMBIENTE==1,STR0047,STR0048)+CRLF //"Produção"###"Homologação"###"Ambiente: "
		cMensagem += STR0042+oWs:oWSCONSULTAPROTOCOLONFERESULT:cCODRETNFE+CRLF	//"Cod.Ret.NFe: "
		cMensagem += STR0043+oWs:oWSCONSULTAPROTOCOLONFERESULT:cMSGRETNFE+CRLF	//"Msg.Ret.NFe: "
		If !Empty(oWs:oWSCONSULTAPROTOCOLONFERESULT:cPROTOCOLO)
			cMensagem += STR0044+oWs:oWSCONSULTAPROTOCOLONFERESULT:cPROTOCOLO+CRLF	//"Protocolo: "
		EndIf
		MyAviso(STR0045,cMensagem,{"Ok"},3)	//"Consulta NF"
	Else
		MyAviso(STR0037,IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3)	//"Totvs SPED Manager"
	EndIf
Else
	MyAviso(STR0037,STR0046,{"Ok"},3)	//"Totvs SPED Manager"###"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcCanc  ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de cancelamento dos documentos fiscais, conforme faixa±±
±±³          ³ de IDs passados.                                           ³±±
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
Function ProcCanc(cURL,cIdEnt,aIds,cCNPJEnt,cUFEnt,lFaixa,cTipo)
Local	nX	   		:=	0
Local	aIdsAux		:=	{}
Local	cSerie 		:=	""
Local	lRet  		:=	.F.
Local	cIDs   		:=	""
Local	lSel		:=	.F.
      
Default cTipo       :=  "1"

If (lRet := GENIsReady(cURL,cIdEnt,3,.T.))
	If MyAviso(STR0037,Iif(cTipo=="1",STR0049,STR0085),{STR0086,STR0087},3)==1	//"Totvs SPED Manager"###"Confirma a inutilizacao dos IDs selecionados ?"###"Sim"###"Não"
		If lFaixa
			cSerie	:=	Left(aIds[1],3)
			For nX := Val(aIds[1]) To Val(aIds[2])
				aAdd(aIdsAux,{.T.,Right(StrZero(nX,12),9)})
			Next nX
		Else
			aIdsAux	:=	aClone(aIds)
		EndIf
	
		For nX := 1 To Len(aIdsAux)
			If aIdsAux[nX,1]			
				If !Proc_Canc(cURL,cIdEnt,cSerie+aIdsAux[nX,2],cCNPJEnt,cUFEnt,cSerie,cTipo)
					cIDs	+=	cSerie+aIdsAux[nX,2]+CRLF
				EndIf
				lSel	:=	.T.
			EndIf
		Next nX
		
		If !lSel
			MyAviso(STR0037,STR0051,{"Ok"},3)	//"Totvs SPED Manager"###"Nenhum ID foi selecionado para se efetuar o cancelamento."
		Else
			If Empty(cIDs)
				MyAviso(STR0037,STR0052,{"Ok"},3)	//"Totvs SPED Manager"###"Todos os IDs foram cancelados com sucesso."
			Else
				cIDs	:=	STR0053+CRLF+CRLF+cIDs	//"Os IDs abaixo não foram cancelados, verificar status no monitor."
				MyAviso(STR0037,cIDs,{"Ok"},3)	//"Totvs SPED Manager"###
			EndIf
		EndIf
	EndIf
Else
	oApp:SetPanel(1)
EndIf
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcCanc  ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao utilizada pela ProcCanc que processa documento a     |±±
±±³          ³ documento efetuando os cancelamentos.                      ³±±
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
Static Function Proc_Canc(cURL,cIdEnt,cId,cCNPJEnt,cUFEnt,cSerie,cTipo)
Local	oWs
Local	lRet		:=	.F.
Local	cVersao		:=	""
Local	cModalidade	:=	""
Local	cAviso		:=	""
Local	cErro		:=	""
Local	cNFe   		:=	""
Local	cSerNFe		:=	""
Local	cChvNFe		:=	""

Private	oNfe		:=	Nil

If Len(cId)>0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³WS das configuracoes do TSS para transmissao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS := WsSpedCfgNFe():New()
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a versao de trabalho da NFe do Totvs Services SPED                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS:cVersao    := "0.00"
	oWS:CFGVersao()
	cVersao        := oWS:cCfgVersaoResult
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a modalidade de execucao do Totvs Services SPED                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oWS:nModalidade:= 0
	oWS:CFGModalidade()
	cModalidade    := oWS:cCfgModalidadeResult
	
	If Empty(cSerie)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificando a numeracao da nota fiscal dentro do XML.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oWs:= WsNFeSBra():New()
		oWs:cUserToken := "TOTVS"
		oWs:cID_ENT    := cIdEnt
		oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
		oWS:oWSNFEID          := NFESBRA_NFES2():New()
		oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
		aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
		Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := cId
		oWS:nDIASPARAEXCLUSAO := 0
		If oWS:RETORNANOTAS()
			oNfe 	:= XmlParser(oWs:oWsRetornaNotasResult:OWSNOTAS:oWSNFES3[1]:oWSNFE:cXML,"_",@cAviso,@cErro)
			If ValType(oNfe)=="O" .And. Type("oNfe:_ENVDPEC")=="U"
				cNFe	:=	StrZero(Val(oNfe:_NFE:_INFNFE:_IDE:_NNF:TEXT),9)
				cSerNFe	:=	StrZero(Val(oNfe:_NFE:_INFNFE:_IDE:_SERIE:TEXT),3)
			Else
				cNFe	:=	Right(cId,9)
				cSerNFe	:=	Left(cId,3)
			EndIf
		EndIf
	Else
		cNFe	:=	Right(cId,9)
		cSerNFe	:=	cSerie
	EndIf
	
	If !(Empty(cNFe) .Or. Empty(cSerNFe))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Transmite as NFe canceladas                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oWs:= WsNFeSBra():New()
		oWs:cUserToken := "TOTVS"
		oWs:cID_ENT    := cIdEnt
		oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
		oWs:oWsNFe:oWsNotas :=  NFESBRA_ARRAYOFNFES():New()
		aadd(oWs:oWsNFe:oWsNotas:oWSNFES,NFESBRA_NFES():New())

 		//Para cancelamento ele utiliza o ID para comparar com a tabela SPED050 e efetuar o cancelamento
		aTail(oWs:oWsNFe:oWsNotas:oWSNFES):cID := cId

		//Para inutilização, devo mantar a chave para o TSS tratar internamente, pois este tipo de documento nao existe no TSS
		cChvNFe		:= 	GENGetUFCd(cUFEnt)
		cChvNFe		+=	GENDtConv(Date(),"YYMM")
		cChvNFe		+=	cCNPJEnt
		cChvNFe		+=	"55"
		cChvNFe		+=	cSerNFe
		cChvNFe		+=	cNFe
		
		If cVersao < "1.11"	
			cChvNFe		+=	GENInverte(cNFe)
		Else
			cChvNFe		+= 	Left(cModalidade,1)+Right(GENInverte(cNFe),8)
		EndIf
		aTail(oWs:oWsNFe:oWsNotas:oWSNFES):cXML			:= 	'Id="'+cChvNFe+Modulo11(cChvNFe)+'"'

		If oWs:CancelaNotas()
			lRet	:=	.T.
		Else
			//MyAviso("Totvs SPED Manager",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"Ok"},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
        EndIf
	EndIf
EndIf
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MarcaDes  ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de verificacao dos caracteres especiais.             ³±±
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
Static Function MarcaDes(nTipo,oMarDes,aXML,oXML)
Local	nI	:=	0
For nI := 1 To Len(aXML)
	aXML[nI,1]	:=	Iif(nTipo==1,.T.,.F.)
Next 
oMarDes:Refresh()
oXML:Refresh()
Return   



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³XmlExport ³ Autor ³Roberto Souza          ³ Data ³29.01.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de seleção de parametros para o programa de          ³±±
±±³          ³exportacao das notas fiscais eletronicas                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function XmlExport(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cUFEnt)

Local oWS , oDlg
Local aPerg    := {}
Local aParam   := {Space(60),Space(3),Space(9),Space(3),Space(9),CToD(""),CToD(""),Space(14),Space(14),.T.}
Local lOpc     := .F.
Local oButRec1, oButRec2, oButRec3, oButOk, oButCanc
Local oDirDest, oIdInicial, oIdFinal, oDtInicial, oDtFinal, oCnpjInicial, oCnpjFinal, oId2Inicial, oId2Final
Local cDirDest := Space(60)
Local cIdInicial := cIdFinal := Space(3)
Local cId2Inicial := cId2Final := Space(9)
Local dDtInicial := dDtFinal  := cTod(SPace(8))
Local cCnpjInicial:= cCnpjFinal  := Space(14)  
Local cTipImp  
Local lTipImp := .T.
Local oTipImp 
Local nV := 30
Local nH := 0
Local lEof := .F.
Private nEpoch	:= Set( _SET_EPOCH , 1949 )   
Private oFont08    := TFont():New("Arial",08,15,,.T.,,,,.T.,.F.)
Private cProfId := cCNPJEnt+"TSMEXP"

aadd(aPerg,{6,STR0054,aParam[01],"",".T.","!Empty(cDirDest)",80,.T.," |*.","c:\",GETF_RETDIRECTORY+GETF_LOCALHARD}) //"Diretório de destino"
aadd(aPerg,{1,STR0055,aParam[02],"",".T.","",".T.",03,.F.})
aadd(aPerg,{1,STR0055,aParam[03],"",".T.","",".T.",09,.F.})
aadd(aPerg,{1,STR0056,aParam[04],"",".T.","",".T.",03,.T.})
aadd(aPerg,{1,STR0056,aParam[05],"",".T.","",".T.",09,.T.})
aadd(aPerg,{1,STR0057,aParam[06],"",".T.","",".T.",10,.T.})
aadd(aPerg,{1,STR0058,aParam[07],"",".T.","",".T.",10,.F.})
aadd(aPerg,{1,STR0059,aParam[08],"",".T.","",".T.",14,.T.})
aadd(aPerg,{1,STR0060,aParam[09],"",".T.","",".T.",14,.F.})
aadd(aPerg,{1,STR0066,aParam[10],"",".T.","",".T.",01,.T.})

FwParLoad(cProfId,aPerg,10,aParam[10],@lEof)

cDirDest     := FwParLoad(cProfId,aPerg,1,aParam[01])
If lEof
	cIdInicial   := PadR(SubStr(FwParLoad(cProfId,aPerg,2,aParam[02]),1,3),3)
	cId2Inicial  := PadR(SubStr(FwParLoad(cProfId,aPerg,2,aParam[02]),4),9)
	cIdFInal     := PadR(SubStr(FwParLoad(cProfId,aPerg,3,aParam[04]),1,3),3)
	cId2FInal    := PadR(SubStr(FwParLoad(cProfId,aPerg,3,aParam[04]),4),9)
	dDtInicial   := FwParLoad(cProfId,aPerg,4,aParam[06])
	dDtFInal     := FwParLoad(cProfId,aPerg,5,aParam[07])
	cCnpjInicial := FwParLoad(cProfId,aPerg,6,aParam[08])
	cCnpjFInal   := FwParLoad(cProfId,aPerg,7,aParam[09])
	lTipImp      := FwParLoad(cProfId,aPerg,8,aParam[10])
Else
	cIdInicial   := FwParLoad(cProfId,aPerg,2,aParam[02])
	cId2Inicial  := FwParLoad(cProfId,aPerg,3,aParam[03])
	cIdFInal     := FwParLoad(cProfId,aPerg,4,aParam[04])
	cId2FInal    := FwParLoad(cProfId,aPerg,5,aParam[05])
	dDtInicial   := FwParLoad(cProfId,aPerg,6,aParam[06])
	dDtFInal     := FwParLoad(cProfId,aPerg,7,aParam[07])
	cCnpjInicial := FwParLoad(cProfId,aPerg,8,aParam[08])
	cCnpjFInal   := FwParLoad(cProfId,aPerg,9,aParam[09])
	lTipImp      := FwParLoad(cProfId,aPerg,10,aParam[10])

EndIf


DEFINE MSDIALOG oDlg TITLE STR0061  FROM 0,0 TO (nV*1.7)+330,345 OF oDlg PIXEL STYLE DS_MODALFRAME //"Recuperação de arquivo Xml"     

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
oBmp3:cBmpFile := GetPartLogo()//"logo_moore.png"
oBmp3:lStretch := .T.   
oBmp3:nTop     := 0                     
oBmp3:nLeft    := 180                     


@ nV+007,nH+010 SAY STR0054 SIZE 60,7 PIXEL OF oDlg COLOR CLR_BLUE FONT oFont08 //"Destino             "
@ nV+021,nH+010 SAY STR0055 SIZE 90,7 PIXEL OF oDlg COLOR CLR_BLUE FONT oFont08 //"Id NFe Inicial      "
@ nV+036,nH+010 SAY STR0056 SIZE 90,7 PIXEL OF oDlg COLOR CLR_BLUE FONT oFont08 //"Id NFe Final        "
@ nV+051,nH+010 SAY STR0057 SIZE 60,7 PIXEL OF oDlg COLOR CLR_BLUE FONT oFont08 //"Data Inicial        "
@ nV+066,nH+010 SAY STR0058 SIZE 60,7 PIXEL OF oDlg COLOR CLR_BLUE FONT oFont08 //"Data Final          "
@ nV+081,nH+010 SAY STR0059 SIZE 60,7 PIXEL OF oDlg COLOR CLR_BLUE FONT oFont08 //"CNPJ Inicial        "
@ nV+096,nH+010 SAY STR0060 SIZE 60,7 PIXEL OF oDlg COLOR CLR_BLUE FONT oFont08 //"CNPJ Final          "
@ nV+111,nH+010 SAY STR0066 SIZE 60,7 PIXEL OF oDlg COLOR CLR_BLUE FONT oFont08 //"Xml Unificado?"     "

nColPrint	:=	95
@ nV+005,nH+nColPrint-40 MSGET oDirDest     VAR cDirDest     SIZE 92,012 PIXEL OF oDlg COLOR RGB(103, 103, 103) PICTURE "@!" READONLY
oButRec1	:= TButton():New( (nv/10)+000.2, nH+nColPrint-59, "..."     , oDlg, {||cDirDest := cGetFile(,STR0064,0,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD),.T.},20,15,,,,,,,,,,)	//""Selecione""	         

@ nV+020,nH+nColPrint MSGET oIdInicial   VAR cIdInicial   SIZE 25,012 PIXEL OF oDlg COLOR RGB(103, 103, 103) PICTURE "999"  
@ nV+020,nH+nColPrint+23 MSGET oId2Inicial  VAR cId2Inicial  SIZE 46,012 PIXEL OF oDlg COLOR RGB(103, 103, 103) PICTURE "999999999"  

@ nV+035,nH+nColPrint MSGET oIdFinal     VAR cIdFInal     SIZE 25,012 PIXEL OF oDlg COLOR RGB(103, 103, 103) PICTURE "999" Valid !Empty(cIdFInal) .And. cIdFInal>=cIdInicial
@ nV+035,nH+nColPrint+23 MSGET oId2Final    VAR cId2FInal    SIZE 46,012 PIXEL OF oDlg COLOR RGB(103, 103, 103) PICTURE "999999999" Valid !Empty(cIdFInal) .And. cIdFInal>=cIdInicial

@ nV+050,nH+nColPrint MSGET oDtInicial   VAR dDtInicial   SIZE 68,012 PIXEL OF oDlg COLOR RGB(103, 103, 103) PICTURE "@D"
@ nV+065,nH+nColPrint MSGET oDTFinal     VAR dDtFInal     SIZE 68,012 PIXEL OF oDlg COLOR RGB(103, 103, 103) PICTURE "@D" Valid !Empty(dDtFInal) .And. dDtFInal>=dDtInicial

@ nV+080,nH+nColPrint MSGET oCnpjInicial VAR cCnpjInicial SIZE 70,012 PIXEL OF oDlg COLOR RGB(103, 103, 103) PICTURE "99999999999999"
@ nV+095,nH+nColPrint MSGET oCnpjFinal   VAR cCnpjFInal   SIZE 70,012 PIXEL OF oDlg COLOR RGB(103, 103, 103) PICTURE "99999999999999" Valid !Empty(cCnpjFInal) .And. cCnpjFInal>=cCnpjInicial  .And. Len(AllTrim(cCnpjFInal)) == 14

@ nV+110,nH+nColPrint CHECKBOX oTipImp VAR lTipImp PROMPT "" SIZE 40,020 OF oDlg PIXEL COLOR RGB(103, 103, 103)

oButOk	    := TButton():New( (nv/10)+013.3  , nH+017, STR0009 , oDlg,{|| lOpc:=.T.,oDlg:End()},45,20,,,,,,,,,,)	//"Confirmar"	         
oButCanc    := TButton():New( (nv/10)+013.3  , nH+029, STR0063 , oDlg,{|| lOpc:=.F.,oDlg:End()},45,20,,,,,,,,,,)	//"Cancelar"	         

@ nV+000,005 TO nV+128,168 OF oDlg PIXEL  
@ nV+001,006 TO nV+127,167 OF oDlg PIXEL 

@ nV+130,005 TO nV+158,168 OF oDlg PIXEL 
@ nV+131,006 TO nV+157,167 OF oDlg PIXEL 

oDlg:setCSS( STYLE_FORM )
oDirDest:setCSS( STYLE_FORM )
oIdInicial:setCSS( STYLE_FORM )
oIdFinal:setCSS( STYLE_FORM )
oDtInicial:setCSS( STYLE_FORM )
oDtFinal:setCSS( STYLE_FORM )
oCnpjInicial:setCSS( STYLE_FORM )
oCnpjFinal:setCSS( STYLE_FORM )
oTipImp:setCSS( STYLE_FORM )

oButRec1:SETCSS( STYLE_BTN_COMFIRM ) 
oButOk:SETCSS( STYLE_BTN_COMFIRM )
oButCanc:SETCSS( STYLE_BTN_COMFIRM )

ACTIVATE MSDIALOG oDlg CENTERED
 
If !lOpc
	Return
Else
	aParam[01] := cDirDest     
	aParam[02] := cIdInicial   
	aParam[03] := cId2Inicial   
	aParam[04] := cIdFInal     
	aParam[05] := cId2FInal     
	aParam[06] := dDtInicial   
	aParam[07] := dDtFInal     
	aParam[08] := cCnpjInicial 
	aParam[09] := cCnpjFInal   
	aParam[10] := lTipImp   
	
	FwParSave(cProfId,aParam,"1")

	Processa( {|| TsmXmlExp(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cUFEnt,cDirDest,cIdInicial+cId2Inicial,cIdFinal+cId2Final,dDtInicial,dDtFinal,cCnpjInicial,cCnpjFinal,lTipImp)}, "Aguarde...","Processando a solicitação.", .T. )
EndIf

Return              
                                                                             
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |TsmXmlExp | Autor ³Roberto Souza          ³ Data ³29.01.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de exportacao das notas fiscais eletronicas          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Static Function TsmXmlExp(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cUFEnt,cDirDest,cIdInicial,cIdFinal,dDtInicial,dDtFinal,cCnpjInicial,cCnpjFinal,lTipImp)
Local lDelXml  := .F.
Local nDIASEXC := 0
Local nHandle  := 0
Local cChvNFe  := ""
Local cDestino := ""
Local cDrive   := ""
Local cModelo  := ""
Local cPrefixo := ""
Local lFinal   := .F.
Local aDeleta  := {}
Local nX       := 0
Local oWS
Local oRetorno
Local oXML  
Local cNFes    := ""
Local cIdflush := cIdInicial
Local lFlush   := .T.
Local lTipoXml := lTipImp

cDestino := AllTrim(cDirDest)
SplitPath(cDirDest,@cDrive,@cDestino,"","")
cDestino := cDrive+cDestino

ProcRegua(0)

Do While lFlush

//	Do While !lFinal .And. !lEnd
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicia processamento                                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oWS:= WSNFeSBRA():New()
		oWS:cUSERTOKEN        := "TOTVS"
		oWS:cID_ENT           := cIdEnt 
		oWS:_URL              := AllTrim(cURL)+"/NFeSBRA.apw"
		oWS:cIdInicial        := cIdflush // cIdInicial
		oWS:cIdFinal          := cIdFinal  
		oWS:dDataDe           := dDtInicial
		oWS:dDataAte          := dDtFinal
		oWS:cCNPJDESTInicial  := cCnpjInicial
		oWS:cCNPJDESTFinal    := cCnpjFinal
		oWS:nDiasparaExclusao := nDIASEXC
		lOk := oWS:RETORNANX()
		oRetorno:= oWS:oWsRetornaNxResult
	
		If lOk
			ProcRegua(Len(oRetorno:OWSNOTAS:OWSNFES5))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exporta as notas                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		    For nX := 1 To Len(oRetorno:OWSNOTAS:OWSNFES5)
		 		oXml := oRetorno:OWSNOTAS:OWSNFES5[nX]
				oXmlExp   := XmlParser(oRetorno:OWSNOTAS:OWSNFES5[nX]:OWSNFE:CXML,"","","")
		 		If !Empty(oXml:oWSNFe:cProtocolo)
			    	cNotaIni := oXml:cID	 		
					cIdflush := cNotaIni
			 		cNFes := cNFes+cNotaIni+CRLF
			 		IncProc("ID: "+cNotaIni)
		
		 			cChvNFe  := GENNfeId(oXml:oWSNFe:cXML,"Id")	 			
					cModelo := cChvNFe
					cModelo := StrTran(cModelo,"NFe","")
					cModelo := StrTran(cModelo,"CTe","")
					cModelo := SubStr(cModelo,21,02)
					
					Do Case
						Case cModelo == "57"
							cPrefixo := "CTe"
						OtherWise
							cPrefixo := "NFe"
					EndCase	 				
					
			 		If lTipoXml
			 			nHandle := FCreate(cDestino+cChvNFe+"-proc"+cPrefixo+".xml")
			 			If nHandle > 0
							cCab1 := '<?xml version="1.0" encoding="UTF-8"?><nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" xmlns:ds="http://www.w3.org/2000/09/xmldsig#" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.portalfiscal.inf.br/nfe procNFe_v1.00.xsd" versao="1.10">'
							cRodap:= '</nfeProc>'
							FWrite(nHandle,AllTrim(cCab1))							
				 			FWrite(nHandle,AllTrim(oXml:oWSNFe:cXML))
				 			FWrite(nHandle,AllTrim(oXml:oWSNFe:cXMLPROT))
							FWrite(nHandle,AllTrim(cRodap))							
				 			FClose(nHandle)
				 			aadd(aDeleta,oXml:cID)
				 		EndIf					
	                Else
	
			 			nHandle := FCreate(cDestino+cChvNFe+"-"+cPrefixo+".xml")
			 			If nHandle > 0
				 			FWrite(nHandle,oXml:oWSNFe:cXML)
				 			FClose(nHandle)
				 			aadd(aDeleta,oXml:cID)
				 		EndIf
			 			nHandle := FCreate(cDestino+"\"+cChvNFe+"-aut.xml")
			 			If nHandle > 0
				 			FWrite(nHandle,oXml:oWSNFe:cXMLPROT)
				 			FClose(nHandle)
				 		EndIf
					EndIf
			 	EndIf
			 	If oXml:OWSNFECANCELADA<>Nil .And. !Empty(oXml:oWSNFeCancelada:cProtocolo)
			    	cNotaIni := oXml:cID	 		
					cIdflush := cNotaIni
			 		cNFes := cNFes+cNotaIni+CRLF
				 	cChvNFe  := GENNfeId(oXml:oWSNFeCancelada:cXML,"Id")
				 	If !"INUT"$oXml:oWSNFeCancelada:cXML

				 		If lTipoXml	
				 			nHandle := FCreate(cDestino+cChvNFe+"-proc-can.xml")
				 			If nHandle > 0
					 			FWrite(nHandle,AllTrim(oXml:oWSNFeCancelada:cXML))
					 			FWrite(nHandle,AllTrim(oXml:oWSNFeCancelada:cXMLPROT))
					 			aadd(aDeleta,oXml:cID)
					 			FClose(nHandle)
					 		EndIf				 		
				 		Else
				 			nHandle := FCreate(cDestino+cChvNFe+"-ped-can.xml")
				 			If nHandle > 0
					 			FWrite(nHandle,oXml:oWSNFeCancelada:cXML)
					 			FClose(nHandle)
					 			aadd(aDeleta,oXml:cID)
					 		EndIf
				 			nHandle := FCreate(cDestino+"\"+cChvNFe+"-can.xml")
				 			If nHandle > 0
					 			FWrite(nHandle,oXml:oWSNFeCancelada:cXMLPROT)
					 			FClose(nHandle)
					 		EndIf
			            EndIf
	
				 	Else
				
				 		If lTipoXml	
				 			nHandle := FCreate(cDestino+cChvNFe+"-proc-inu.xml")
				 			If nHandle > 0
					 			FWrite(nHandle,oXml:oWSNFeCancelada:cXML)
					 			FWrite(nHandle,oXml:oWSNFeCancelada:cXMLPROT)
					 			aadd(aDeleta,oXml:cID)
					 			FClose(nHandle)
					 		EndIf		 	
						Else
				 			nHandle := FCreate(cDestino+cChvNFe+"-ped-inu.xml")
				 			If nHandle > 0
					 			FWrite(nHandle,oXml:oWSNFeCancelada:cXML)
					 			FClose(nHandle)
					 			aadd(aDeleta,oXml:cID)
					 		EndIf
				 			nHandle := FCreate(cDestino+"\"+cChvNFe+"-inu.xml")
				 			If nHandle > 0
					 			FWrite(nHandle,oXml:oWSNFeCancelada:cXMLPROT)
					 			FClose(nHandle)
					 		EndIf		 	
						EndIf
				 	EndIf
				 EndIf
				 If oXml:oWSDPEC <> Nil .And. !Empty(oXml:OWSDPEC:CPROTOCOLO)
			    	cNotaIni := oXml:cID	 		
					cIdflush := cNotaIni
			 		cNFes := cNFes+cNotaIni+CRLF
			 		IncProc("ID: "+cNotaIni)
		
		 			cChvNFe  := GENNfeId(oXml:oWSNFe:cXML,"Id")	 			
					cModelo := cChvNFe
					cModelo := StrTran(cModelo,"NFe","")
					cModelo := StrTran(cModelo,"CTe","")
					cModelo := SubStr(cModelo,21,02)
					
					cPrefixo :="DPEC"

			 		If lTipoXml
			 			nHandle := FCreate(cDestino+cChvNFe+"-proc"+cPrefixo+".xml")
			 			If nHandle > 0
							cCab1 := '<?xml version="1.0" encoding="UTF-8"?><nfeProc xmlns="http://www.portalfiscal.inf.br/nfe" xmlns:ds="http://www.w3.org/2000/09/xmldsig#" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:schemaLocation="http://www.portalfiscal.inf.br/nfe procNFe_v1.00.xsd" versao="1.10">'
							cRodap:= '</nfeProc>'
							FWrite(nHandle,AllTrim(cCab1))							
				 			FWrite(nHandle,AllTrim(oXml:OWSDPEC:cXML))
				 			FWrite(nHandle,AllTrim(oXml:OWSDPEC:cXMLPROT))
							FWrite(nHandle,AllTrim(cRodap))							
				 			FClose(nHandle)
				 			aadd(aDeleta,oXml:cID)
				 		EndIf					
	      			Else
			 			nHandle := FCreate(cDestino+cChvNFe+"-"+cPrefixo+".xml")
			 			If nHandle > 0
				 			FWrite(nHandle,oXml:OWSDPEC:cXML)
				 			FClose(nHandle)
				 			aadd(aDeleta,oXml:cID)
				 		EndIf
			 			nHandle := FCreate(cDestino+"\"+cChvNFe+"-retDpec.xml")
			 			If nHandle > 0
				 			FWrite(nHandle,oXml:OWSDPEC:cXMLPROT)
				 			FClose(nHandle)
				 		EndIf
					EndIf
			 	EndIf
				 IncProc()
		    Next nX
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exclui as notas                                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(aDeleta) .And. lDelXml
				oWS:= WSNFeSBRA():New()
				oWS:cUSERTOKEN        := "TOTVS"
				oWS:cID_ENT           := cIdEnt
				oWS:nDIASPARAEXCLUSAO := nDIASEXC
				oWS:_URL              := AllTrim(cURL)+"/NFeSBRA.apw"		
				oWS:oWSNFEID          := NFESBRA_NFES2():New()
				oWS:oWSNFEID:oWSNotas := NFESBRA_ARRAYOFNFESID2():New()
			    oWS:nDanfe			  :=0
			    For nX := 1 To Len(aDeleta)	    
					aadd(oWS:oWSNFEID:oWSNotas:oWSNFESID2,NFESBRA_NFESID2():New())
					Atail(oWS:oWSNFEID:oWSNotas:oWSNFESID2):cID := aDeleta[nX]
			    Next nX
				If !oWS:RETORNANOTAS()
					Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0046},3)
					lFlush := .F.	
				EndIf
			EndIf
			aDeleta  := {}

		    If Len(oRetorno:OWSNOTAS:OWSNFES5) == 0 .And. Empty(cNfes)
			   	MyAviso(STR0037,STR0038,{"Ok"})	//"Totvs Sped Manager"###"Não há dados"
				lFlush := .F.	
		    EndIf
		Else
			MyAviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))+CRLF+STR0046,{"OK"},3)
			lFinal := .T.
		EndIf

	cIdflush := AllTrim(Substr(cIdflush,1,3) + StrZero((Val( Substr(cIdflush,4,9))) + 1 ,9))

	If cIdflush >= cIdFinal .Or. Len(oRetorno:OWSNOTAS:OWSNFES5) == 0 .or. Empty(cNfes)// Importou o range completo
		lFlush := .F.	
               
	   	If MyAviso(STR0037,STR0065+CRLF+CRLF+STR0067,{"Sim","Não"}) == 1	//"Totvs Sped Manager"###"Solicitação processada com sucesso."
			MyAviso(STR0068,STR0069+Upper(cDestino)+CRLF+CRLF+cNFes,{"Ok"})
		EndIf
		
	EndIf

EndDo

Return(.T.)


Static Function Danfe(cIdEnt,aXML,cURL,cCNPJEnt,oPanel)
Local 	cMsg        	:= 	""
Local 	cRootPath   	:= 	GetSrvProfString("ROOTPATH","")
Local 	cStartPath  	:= 	GetSrvProfString("STARTPATH","")
Local 	nVias       	:= 	Val(GetPvProfString(GetEnvServer(),"PRINTVIAS","1","TSM.INI"))
Local	cVerDanfe 		:= AllTrim(GetPvProfString(GetEnvServer(),"VERSAODANFE","DEFAULT","TSM.INI"))
Local 	cFunName    	:= 	""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o layout de impressao do DANFE.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//DEFAULT utiliza uma outra tela para gerenciar a impressao, pois eh o mesmo que está sendo executado via JOB.
IF TsmPrtSetup()
	cVerDanfe 		:= AllTrim(GetPvProfString(GetEnvServer(),"VERSAODANFE","DEFAULT","TSM.INI"))
	nVias       	:= 	Val(GetPvProfString(GetEnvServer(),"PRINTVIAS","1","TSM.INI"))
	If UPPER(cVerDanfe) == "DEFAULT"
		cFunName := Upper('U_PrtDanfe')
	Else 
		cFunName := Upper('U_Danfe'+cVerDanfe)
	EndIf	
	 
	cFunDanfe := StrTran(cFunName,"U_","")
	
	If ExistBlock(cFunDanfe)
		&cFunName.(cIdEnt,aXML,cURL,cCNPJEnt,oPanel,.F.,nVias,{})     
		DelClassIntf()
	Else
		cMsg:= STR0088+ StrTran(cFunName,"U_Danfe","")+CRLF+CRLF	//"Layout não disponivel : "
		cMsg+= STR0089+CRLF	//"Utilize a versão correta ou altere o MODELO."
		cMsg+= STR0090+CRLF	//"Caso seja necessário, verifique a documentação do sistema."
		MyAviso("Danfe",cMsg,{"OK"} )
	EndIf      	
EndIf	

Return
