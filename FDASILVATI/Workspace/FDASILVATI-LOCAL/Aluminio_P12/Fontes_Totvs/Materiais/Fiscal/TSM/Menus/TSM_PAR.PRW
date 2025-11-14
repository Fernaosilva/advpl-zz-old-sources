#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TSMPAR.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSM_PAR   ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de configuracao dos parametros de transmissao e de   ³±±
±±³          ³ impressao da DANFE relacionadas aos documentos fiscais.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±                                                     S
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TSM_PAR(oPanel,oApp,cIdEnt,cURL,cCNPJEnt,cRazaoS)
Local	oPn1, oPn2, oPn3, oPn4, oPn5, oPnGet, oPnSay
Local	oCombo1, oCombo2, oCombo3, oTempo, oSalvar, oVerDpec ,oStat
Local	aCombo1		:=	{STR0001,STR0002}	//"1-Produção"###"2-Homologação"
Local	cAmbiente	:=	STR0001	//"1-Produção"
Local	aCombo2		:=	{STR0003,STR0004,STR0005,STR0015,STR0016,STR0017,STR0018 }	//"1-Normal"###"2-Contingência off-line"###"3-Contingência SCAN###"5-Contigência Eletrônica - DPEC"###"7-Contingência FS-DA"
Local	cModalidade	:=	"" //STR0003	//"1-Normal"
Local	aCombo3		:=	{"1.07","1.10","1.11","1.12","2.00"}
Local	cVersao		:=	"1.10"
Local	aVerDpec	:=	{"1.01","9.99"}
Local   cVerDpec	:=  "9.99"
Local	nTempo		:=	3
Local	lRet		:=	.F.
Local	lCertificado:=	.F.
Local   lVis        :=  .T.
Local   lMudaAmb    :=  Iif(AllTrim(GetSrvProfString("TSMHOMOLOGACAO","DISABLE")) =='ENABLE',.T.,.F.)                         
Local   cAmbAnt     :=  "" 
Local	cModaliAnt	:=	""

oApp:SetCenterMessage("ID: "+cIdEnt+" -- CNPJ: "+cCNPJEnt+STR0019+cRazaoS)	//" -- Razão Social: "

If (lRet := GENIsReady(cURL,cIdEnt,3,.T.,@lCertificado))

	ProcParam(cIdEnt,cURL,@cAmbiente,@cModalidade,@cVersao,@nTempo,.F.,@cVerDpec,@cAmbAnt,aCombo2)
	cModaliAnt	:=	cModalidade
	                                           
	Do Case
		Case Substr(cAmbAnt,1,1) =="1" .And. lMudaAmb                        
			aCombo1		:=	{STR0001,STR0002}	//"1-Produção"###"2-Homologação"
		Case Substr(cAmbAnt,1,1) =="2"                        
			aCombo1		:=	{STR0001,STR0002}	//"1-Produção"###"2-Homologação"
		OtherWise
		   	aCombo1		:=	{STR0001}	//"1-Produção"				
	EndCase
	
	aCombo3		:=	{"1.07","1.10","1.11","1.12","2.00"}
	
	@ 000, 000 MSPANEL oPn1 OF oPanel SIZE 000,015
	oPn1:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn1 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn1 SIZE 070,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,010 SAY STR0006 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"Ambiente"
	@ 000,070 COMBOBOX oCombo1 VAR cAmbiente ITEMS aCombo1 SIZE 120,010 OF oPnGet PIXEL WHEN !IsSrvUnix() .And. lVis
	
	@ 000, 000 MSPANEL oPn2 OF oPanel SIZE 000,015
	oPn2:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn2 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn2 SIZE 070,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,010 SAY STR0007 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"Modalidade"
	@ 000,070 COMBOBOX oCombo2 VAR cModalidade ITEMS aCombo2 SIZE 120,010 OF oPnGet PIXEL WHEN !IsSrvUnix()
	
	@ 000, 000 MSPANEL oPn3 OF oPanel SIZE 000,015
	oPn3:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn3 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn3 SIZE 70,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,010 SAY STR0008 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"Versão"
	@ 000,070 COMBOBOX oCombo3 VAR cVersao ITEMS aCombo3 SIZE 120,010 OF oPnGet PIXEL WHEN !IsSrvUnix() .And. lVis

	@ 000, 000 MSPANEL oPn4 OF oPanel SIZE 000,015
	oPn4:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn4 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn4 SIZE 70,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,010 SAY "Versao DPEC" SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"Versão"
	@ 000,070 COMBOBOX oVerDpec VAR cVerDpec ITEMS aVerDpec SIZE 120,010 OF oPnGet PIXEL WHEN !IsSrvUnix() .And. lVis

	
	@ 000, 000 MSPANEL oPn5 OF oPanel SIZE 000,015
	oPn5:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn5 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn5 SIZE 70,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	@ 004,010 SAY STR0009 SIZE 050,010 PIXEL RIGHT OF oPnSay COLOR RGB(103, 103, 103)	//"Tempo de espera ?"
	@ 000,070 MSGET oTempo VAR nTempo SIZE 30,010 PICTURE "999" PIXEL OF oPnGet PASSWORD COLOR RGB(103, 103, 103) WHEN lVis

	@ 000,000 BITMAP oImg2 RESOURCE "line.png" SIZE 000,5 OF oPanel PIXEL NO BORDER
	oImg2:lStretch := .T.
	oImg2:Align := CONTROL_ALIGN_TOP
	
	@ 000, 000 MSPANEL oPn6 OF oPanel SIZE 000,015
	oPn6:Align := CONTROL_ALIGN_TOP
	@ 000, 000 MSPANEL oPnGet OF oPn6 SIZE 000,000
	oPnGet:Align := CONTROL_ALIGN_ALLCLIENT
	@ 000, 000 MSPANEL oPnSay OF oPn6 SIZE 070,000
	oPnSay:Align := CONTROL_ALIGN_LEFT
	oSalvar:= TButton():New( 000, 000, STR0010, oPnGet,{||ProcParam(cIdEnt,cURL,cAmbiente,@cModalidade,cVersao,nTempo,.T.,cVerDpec,cAmbAnt,aCombo2,cModaliAnt),oCombo2:Refresh()},40,10,,,,,,,,,,)	//"Salvar"
	oStat  := TButton():New( 000, 000, STR0020, oPnGet,{|| MsgRun(STR0021,STR0022,{|| TSM_STATUS(cURL,cIdEnt)})},40,10,,,,,,,,,,)	//"Status Sefaz"###"Verificando Status..."###"Aguarde"
	oCombo1:Align := CONTROL_ALIGN_LEFT
	oCombo1:setCSS( STYLE_COMBOBOX )
	oCombo2:Align := CONTROL_ALIGN_LEFT
	oCombo2:setCSS( STYLE_COMBOBOX )
	oCombo3:Align := CONTROL_ALIGN_LEFT
	oCombo3:setCSS( STYLE_COMBOBOX )
	oVerDpec:Align := CONTROL_ALIGN_LEFT
	oVerDpec:setCSS( STYLE_COMBOBOX )

	oTempo:Align := CONTROL_ALIGN_LEFT
	oTempo:SETCSS( STYLE_FORM )
	oSalvar:Align := CONTROL_ALIGN_LEFT
	oSalvar:SETCSS( STYLE_BTN_COMFIRM )
	
	oStat:Align := CONTROL_ALIGN_LEFT
	oStat:SETCSS( STYLE_BTN_COMFIRM )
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
±±³Fun‡…o    ³ProcParam ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que permite retornar os parametros de configuracao do³±±
±±³          ³ TSS ou gravar as alteracoes no mesmo.                      ³±±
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
Function ProcParam(cIdEnt,cURL,cAmbiente,cModalidade,cVersao,nTempo,lGrava,cVerDpec,cAmbAnt,aMod,cModaliAnt)
Local	oWs
Local	lOk			:=	.T.
Local	cMotivo		:=	""
Local	lConting	:=	SubStr(cModalidade,1,1)$"2#3#5"

Default aMod := {"1","2","3","4","5","6","7"}

If lGrava
	If MyAviso(STR0013,STR0011,{STR0023,STR0024},3)==2	//"Sim"###"Não"
		lOk	:=	.F.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o ambiente de execucao do Totvs Services SPED                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	oWS := WsSpedCfgNFe():New()
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:nAmbiente  := Iif(lGrava,Val(SubStr(cAmbiente,1,1)),0)
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	lOk := oWS:CFGAMBIENTE()
	cAmbiente := oWS:cCfgAmbienteResult
	cAmbAnt:=cAmbiente
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a modalidade de execucao do Totvs Services SPED                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lConting .And. lGrava .And. lOk 
	MyAviso(STR0013+STR0025,@cMotivo,{"Ok"},,,,,.T.)	//"Totvs Sped Manager"###" - Motivo contingência."
	If Empty(cMotivo) .Or. Len(AllTrim(cMotivo))<=30
		MyAviso(STR0013+STR0025,STR0026+CRLF+CRLF+STR0027,{"Ok"},3)	//" - Motivo contingência."###"Para modalidade de contingência, o motivo da mesma deve ser informado."###"Obs: A modalidade informada está sendo desconsiderada."
		cModalidade	:=	cModaliAnt
	EndIf
EndIf
If lOk
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:nModalidade:= Iif(lGrava,Val(SubStr(cModalidade,1,1)),0)
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	lOk := oWS:CFGModalidade()
	cModalidade    := oWS:cCfgModalidadeResult
	cModalidade    := aMod[Val(Left(cModalidade,1))]
	
    oWS:cUSERTOKEN := "TOTVS"
    oWS:cID_ENT    := cIdEnt
    oWS:nModalidade:= Iif(lGrava,Val(SubStr(cModalidade,1,1)),0)
    oWS:cMotivo    := cMotivo
    oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
    oWS:CfgModalidGrv()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a versao de trabalho da NFe do Totvs Services SPED                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:cVersao    := Iif(lGrava,cVersao,"0.00")
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	lOk := oWS:CFGVersao()
	cVersao        := oWS:cCfgVersaoResult
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o tempo de espera                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	oWS:cUSERTOKEN  := "TOTVS"
	oWS:cID_ENT     := cIdEnt
	oWS:nTempoEspera:= Iif(lGrava,nTempo,0)
	oWS:_URL        := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	oWS:CFGTempoEspera()
	nTempo := oWS:nCfgTempoEsperaResult
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem a versao de trabalho da NFe do Totvs Services SPED para DPEC                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:cVersao    := Iif(lGrava,cVerDpec,"0.00")
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	lOk := oWS:CFGVersaoDpec()
	cVerDpec    := oWS:cCfgVersaoDpecResult
EndIf
If lGrava .And. lOk        
	MyAviso(STR0013,STR0014,{"Ok"},3)	//"Totvs Sped Manager"###"As Informações foram salvas com sucesso."
EndIf
Return(lOk)
