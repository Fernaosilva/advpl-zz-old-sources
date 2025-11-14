#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FWSMALLAPPLICATION.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "TSMTRF.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TSM_TRF   ³ Autor ³Gustavo G. Rueda       ³ Data ³17.03.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao principal da rotina, onde eh feita a transmissao dos ³±±
±±³          ³ documentos fiscais a SEFAZ.                                ³±±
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
Function TSM_TRF(oPanel,oApp,cURL,cIdEnt,cCNPJEnt,cRazaoS)
MsgRun(STR0001,STR0002,{||Proc_TRF(oPanel,oApp,cURL,cIdEnt,cCNPJEnt)})	//"Verificando status de comunicação com a SEFAZ..."###"Aguarde"
Return

Static Function Proc_TRF(oPanel,oApp,cURL,cIdEnt,cCNPJEnt)
Local	oDir, oWizard, oPn, oPn1, oPnLn, oImg, oXML, oProcura, oPanelXML, oMemo, oPnBut, oMarcar, oDesmarcar, oTpArq, oVisSchema, oPnForm1
Local	aXML		:=	{{.F.,"","","","","",""}}
Local	aTexto		:=	{}
Local	cDir		:=	GetSrvProfString("TSMDIRORI",Space(250))
Local   oOk			:=  LoadBitmap( GetResources(), "LBOK" )
Local   oNo     	:=  LoadBitmap( GetResources(), "LBNO" )
Local	lRet		:=	.T.
Local	cAmbiente	:=	""
Local	cModalidade	:= 	""
Local	cVersao		:=	""
Local	cMonitorSEF	:=	""
Local	nTop		:=	0
Local	nAltura		:=	17
Local	cTpArq 		:=	"3-TXT/XML"
Local	aTpArq		:=	{"1-XML","2-TXT","3-TXT/XML"}
Local	cMaskFile	:=	"Arquivos .XML|*.XML"
Local	aNotas		:=	{}
Local	aNotasC		:=	{}
Local	aNotasCon	:=	{}
Local	cMemo		:=	""
Local	lEnd		:=	.F.
Local	lCertificado:=	.F.
Local	aConting	:=	{}
Local	lOperCont	:=	.F.
Local	cCodStat	:=	""

If (lRet := GENIsReady(cURL,cIdEnt,3,.T.,@lCertificado))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem o ambiente de execucao do Totvs Services SPED                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWS := WsSpedCfgNFe():New()
	oWS:cUSERTOKEN := "TOTVS"
	oWS:cID_ENT    := cIdEnt
	oWS:nAmbiente  := 0	
	oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
	lOk := oWS:CFGAMBIENTE()
	cAmbiente := oWS:cCfgAmbienteResult
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a modalidade de execucao do Totvs Services SPED                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lOk
		oWS:cUSERTOKEN := "TOTVS"
		oWS:cID_ENT    := cIdEnt
		oWS:nModalidade:= 0
		oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		lOk := oWS:CFGModalidade()
		cModalidade    := oWS:cCfgModalidadeResult
	EndIf
	
	If lOk
		oWS:dDATEINIC	:=	Date()-30
		oWS:dDATEFIM	:=	Date()
		oWS:GetDateCont()
		aConting	:=	oWS:oWSGETDATECONTRESULT:oWSGETCONT
		        
		If Len(aConting)>0 .And. Empty(aConting[Len(aConting)]:DDATEFIM)
			aConting	:=	{aConting[Len(aConting)]:CCODCONT,;
				aConting[Len(aConting)]:CTIMEFIM,;
				aConting[Len(aConting)]:CTIMEINIC,;
				aConting[Len(aConting)]:CXMOTIVO,;
				aConting[Len(aConting)]:DDATEFIM,;
				aConting[Len(aConting)]:DDATEINIC}
		Else
			aConting	:=	{}
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a versao de trabalho da NFe do Totvs Services SPED                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lOk
		oWS:cUSERTOKEN := "TOTVS"
		oWS:cID_ENT    := cIdEnt
		oWS:cVersao    := "0.00"
		oWS:_URL       := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		lOk := oWS:CFGVersao()
		cVersao        := oWS:cCfgVersaoResult
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o status na SEFAZ                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lOk
		oWS:= WSNFeSBRA():New()
		oWS:cUSERTOKEN := "TOTVS"
		oWS:cID_ENT    := cIdEnt
		oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
		lOk := oWS:MONITORSEFAZ()
		cMonitorSEF := oWS:cMonitorSefazResult

		If cMonitorSEF<>Nil
			cCodStat	:=	AllTrim(SubStr(cMonitorSEF,At("STATUS:",Upper(cMonitorSEF))+8,3))
		Else
			cCodStat	:=	"999"
		EndIf
		lOperCont	:=	!cCodStat$"107,289,226"
		
	EndIf
	
	If lOk
		aadd(aTexto,{})
		aTexto[01] := STR0003+CRLF+CRLF+CRLF	//"Esta rotina tem como objetivo ajuda-lo na transmissão das notas fiscais eletrônicas para o serviço Totvs SPED Service. Neste momento o TSS está operando com a seguinte configuração:"
		aTexto[01] += STR0004+cAmbiente+CRLF	//"Ambiente: "
		aTexto[01] += STR0005+cModalidade+CRLF	//"Modalidade de emissão: "
		aTexto[01] += STR0006+cVersao+CRLF	//"Versão do layout: "
		aTexto[01] += cMonitorSEF
	
		oApp:SetFolderTitle(STR0007)	//"Assistente de transmissão das Notas Fiscais Eletrônicas"
		oWizard:= FwSmallWizard():New(oPanel, STR0008, STR0009, aTexto[01], {|| .T.}, {|| oApp:SetPanel(1),.T.}, {|| .T.},.T.)	//"Atenção"###"Siga atentamente os passos apresentados para que as notas fiscais eletrônicas sejam transmitidas com corretamente."
		
		oWizard:NewPanel(STR0008,STR0010, {|| .T.}, {|| LeXMLsDir(cURL,cIdEnt,cDir,@aXML,cAmbiente,cModalidade,cTpArq,@aNotas,@oXML,@aNotasC,@aNotasCon,cCNPJEnt,cVersao,aConting,lOperCont)}, {|| .T.}, {|| .T.}, /*lPanel*/)	//"Atenção"###"Neste passo devemos informar o diretório origem dos arquivos das notas fiscais eletrônicas que serão transmitidas para SEFAZ. Todos os arquivos contidos no diretório serão considerados e exibidos para confirmação da transmissão no passo seguinte."
	
		@ 000, 000 MSPANEL oPn OF oWizard:oMPanel[2] SIZE 000,000
		oPn:Align := CONTROL_ALIGN_TOP 
		
		@ nTop+4,000 SAY STR0011 SIZE 100,015 PIXEL RIGHT OF oPn COLOR RGB(103, 103, 103)	//"Tipo de arquivo para importação"
		@ nTop	,110 MSPANEL oPn1 OF oPn SIZE 080,015
		@ 000,000 COMBOBOX oTpArq VAR cTpArq ITEMS aTpArq SIZE 080,015 OF oPn1 PIXEL VALID (cMaskFile := Iif(Left(cTpArq,1)=="1","Arquivos .XML|*.XML","Arquivos .TXT|*.TXT"),.T.)
		oTpArq:Align := CONTROL_ALIGN_LEFT
		nTop	+=	nAltura
		
		@ nTop+4,000 SAY STR0012 SIZE 100,15 PIXEL RIGHT OF oPn COLOR RGB(103, 103, 103)	//"Informe o diretório origem dos arquivos"
		@ nTop,110 MSGET oDir VAR cDir SIZE 300,15 PIXEL OF oPn COLOR RGB(103, 103, 103) WHEN Empty(AllTrim(cDir))
		oProcura	:=	TButton():New(nTop,420,STR0013,oPn,{||If(Empty(AllTrim(cDir)),cDir := cGetFile(cMaskFile,STR0014,,"",.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD+128),),.T.},40,15,,,,.T.,.F.,,.T., ,, .F.) 	//"Diretório:"###"Selecione o diretório contendo os arquivos de imagem"
	    nTop	+=	nAltura
	    
		oPn:ReadClientCoors()
		oPn:nHeight := nTop*2
		
		oWizard:NewPanel(STR0008,STR0015, {|| .T.}, {|| Processa({|lEnd| cMemo := SpedNFeTrf(cURL,cIDEnt,aNotas,cAmbiente,cModalidade,cVersao,@lEnd,aXML,cDir,aNotasC,aNotasCon,cCNPJEnt)}),.T.}, {|| .T.}, {|| .T.}, /*lPanel*/)	//"Atenção"###"Verifique atentamente os arquivos apresentados, pois os que vieram selecionados automaticamente estão com os schemas válidos e prontos para serem transmitidos."
		
		@ 000, 000 MSPANEL oPnForm1 SIZE 000,000 OF oWizard:oMPanel[3]
		oPnForm1:Align := CONTROL_ALIGN_ALLCLIENT
	
		@ 000, 000 MSPANEL oPanelXML OF oPnForm1 SIZE 000,130
		oPanelXML:Align := CONTROL_ALIGN_ALLCLIENT
		oXML := TwBrowse():New(000,000,000,000,,,,oPanelXML,,,,,,,,,,,,.F.,,.T.,,.F.,,)
		oXML:SetArray(aXML)     
		oXML:AddColumn(TCColumn():New(" "						,{|| Iif(aXML[oXML:nAT,1],oOk,oNo) },,,,'LEFT', 16, .T., .F.,,,, .T., ))
		oXML:AddColumn(TCColumn():New(OemToAnsi(STR0016)		,{|| aXML[oXML:nAt,2] },,,,'LEFT',100,.F.,.F.,,,,.F.,)) //"Arquivo XML"
		oXML:AddColumn(TCColumn():New(OemtoAnsi("ID")			,{|| aXML[oXML:nAt,3] },,,,'LEFT',50,.F.,.F.,,,,.F.,)) // "Descrição"
		oXML:AddColumn(TCColumn():New(OemtoAnsi(STR0036),		{|| aXML[oXML:nAt,4] },,,,'LEFT',50,.F.,.F.,,,,.F.,)) // "Nome Fantasia"
		oXML:AddColumn(TCColumn():New(OemtoAnsi(STR0017)		,{|| aXML[oXML:nAt,5] },,,,'LEFT',50,.F.,.F.,,,,.F.,)) // "Ambiente"
		oXML:AddColumn(TCColumn():New(OemtoAnsi(STR0018)		,{|| aXML[oXML:nAt,6] },,,,'LEFT',50,.F.,.F.,,,,.F.,)) // "Modalidade"
		oXML:AddColumn(TCColumn():New(OemtoAnsi(STR0019)		,{|| aXML[oXML:nAt,7] },,,,'LEFT',50,.F.,.F.,,,,.F.,)) // "Schema"
		oXML:bLDbLClick := {|| aXML[oXML:nAT,1] := Iif("Schema valido"$aXML[oXML:nAT,7],!aXML[oXML:nAT,1],aXML[oXML:nAT,1])}
		oXML:Align := CONTROL_ALIGN_ALLCLIENT
		
		@ 000, 000 MSPANEL oPnBut OF oWizard:oMPanel[3] SIZE 000,15
		oPnBut:Align := CONTROL_ALIGN_BOTTOM
		oMarcar		:= TButton():New( 10, 50, STR0020, oPnBut,{|| MarcaDes(1,oMarcar,aXML,oXML)},40,10,,,,,,,,,,)  		//"Marcar"
		oDesmarcar	:= TButton():New( 10, 50, STR0021, oPnBut,{|| MarcaDes(2,oDesmarcar,aXML,oXML)},40,10,,,,,,,,,,)	//"Desmarcar"
		oVisSchema	:= TButton():New( 10, 50, STR0022, oPnBut,{|| DetSchema(aXML,oXML:nAt)},40,10,,,,,,,,,,)			//"Det.Schema"
		oMarcar:Align := CONTROL_ALIGN_LEFT
		oMarcar:SETCSS( STYLE_BTN_COMFIRM )
		oDesmarcar:Align := CONTROL_ALIGN_LEFT
		oDesmarcar:SETCSS( STYLE_BTN_COMFIRM )
		oVisSchema:Align := CONTROL_ALIGN_LEFT
		oVisSchema:SETCSS( STYLE_BTN_COMFIRM )
		
		oWizard:NewPanel(STR0008,STR0023, {|| .T.}, {|| .T.}, {|| oApp:SetPanel(5),.T.}, {|| .T.}, /*lPanel*/)	//"Atenção"###"O resumo apresentado neste quadro deve ser utilizado como guia para futuras análise e monitoramento."
		@ 000,000 GET oMemo VAR cMemo MEMO SIZE 475, 145 READONLY PIXEL OF oWizard:oMPanel[4]
		oWizard:Activate()
		
		oTpArq:SETCSS(STYLE_COMBOBOX)
		oDir:setCSS( STYLE_FORM )
		oProcura:SETCSS( STYLE_BTN_COMFIRM )
		oMemo:Align := CONTROL_ALIGN_LEFT
		oMemo:setCSS( STYLE_FORM )
	Else
		oApp:SetPanel(1)
	EndIf
	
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

Static Function LeXMLsDir(cURL,cIdEnt,cDir,aXML,cAmbiente,cModalidade,cTpArq,aNotas,oXML,aNotasC,aNotasCon,cCNPJEnt,cVersao,aConting,lOperCont)
Local	lRet	:=	.T.
MsgRun(STR0035, STR0002, {||lRet:=LeTDir(cURL,cIdEnt,cDir,@aXML,cAmbiente,cModalidade,cTpArq,@aNotas,@oXML,@aNotasC,@aNotasCon,cCNPJEnt,cVersao,aConting,lOperCont)})	//"Preparando arquivos para transmissão..."###"Aguarde"
Return lRet

Static Function LeTDir(cURL,cIdEnt,cDir,aXML,cAmbiente,cModalidade,cTpArq,aNotas,oXML,aNotasC,aNotasCon,cCNPJEnt,cVersao,aConting,lOperCont)
Local	lRet		:=	.T.
Local	aFiles		:=	{}
Local	nI			:=	0
Local	cAviso		:=	""
Local	cErro		:=	""
Local	cNFe		:=	""
Local	cSerNFe		:=	""
Local 	cStartPath 	:= 	GetSrvProfString("StartPath","")        
Local 	lFiltra     :=  GetSrvProfString("TSMADVPAR01","")=="X1"
Local	cNewFile	:=	""
Local	cExt		:=	""
Local	nHandle		:=	0
Local	cArquivo	:=	""
Local	nTamanho	:=	0
Local	cRetSchema	:=	""
Local	cAvisErr	:=	STR0037+CRLF+CRLF	//"Observações importantes antes da transmissão"
Local	lAvisErr	:=	.F.
Local	lCancel		:=	.F.
Local	lInutil		:=	.F.
Local	cChvNFE		:=	""
Local	cFantasia	:=	""
Local	cDrive		:=	""
Local	cPath		:=	""
Local	lCopied		:=	.F.
Local	cCNPJXML	:=	""
Local   cLogProc    :=  ""
Local	cTpEmis		:=	""
Local	cArqBKP		:=	""
Local 	cTSM_MODALID:= GetSrvProfString("TSM_MODALIDADE","0")

Private	oNfe

Default	aConting	:=	{}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Opcoes do parametro de modalidade da aplicacao                                                                                                          ³
//³                                                                                                                                                        ³
//³"1-Normal", "2-Contingência Off-line", "3-Contingência SCAN", "4-Ambiente Nacional", "5-Contingência DPEC", "6-Sefaz Virtual RS", "7-Contingencia FS-DA"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case cVersao <= "1.07"
		cModalCorr	:=	Substr(cModalidade,1,1)
	Case Substr(cModalidade,1,1)=="2" .And. cVersao <= "2.00"
		cModalCorr	:=	'2'
	Case Substr(cModalidade,1,1)=="3" .And. cVersao <= "2.00"
		cModalCorr	:=	'3'
	Case Substr(cModalidade,1,1)=="5"
		cModalCorr	:=	'4'
	Case Substr(cModalidade,1,1)=="7"
		cModalCorr	:=	'5'
	OtherWise                
		cModalCorr	:=	'1'
EndCase


cDir		:=	AllTrim(cDir)
aXML		:=	{}
aNotas		:=	{}
aNotasC		:=	{}
aNotasC		:=	{}
aNotasCon	:=	{}

cStartPath 	:= 	StrTran(cStartPath,"/","\")
cStartPath 	+=	Iif(Right(cStartPath,1)=="\","","\")   

If Left(cTpArq,1)=="3"
	cTpArq := "2-TXT"
EndIf
// Tratamento para conversao do TXT para XML
If Left(cTpArq,1)=="2"
	aFiles	:=	Directory(cDir+Iif(Left(cTpArq,1)=="1","*.XML","*.TXT"),"D")
	For nI := 1 To Len(aFiles)
		SplitPath(cDir+AllTrim(aFiles[nI,1]),@cDrive,@cPath, @cNewFile,@cExt)
		ConvTxtXml(cNewFile+cExt,cDir,cTpArq,cDrive,@cLogProc,/*aInfXML*/,/*lConverteu*/,cCNPJEnt,/*cModalidade*/,/*cVersao*/,/*aConting*/,/*cModalConv*/)   
	Next nI
	cTpArq := "1-XML"
EndIf				
                                                             
If !Empty(cLogProc)
	MyAviso(STR0038,cLogProc,{"Ok"},3)	//"Avisos - Conversao TXT-XML"
EndIf

aFiles	:=	Directory(cDir+Iif(Left(cTpArq,1)=="1","*.XML","*.TXT"),"D")
nFiles  := Len(aFiles)
If !Empty(cDir) .And. !Empty(aFiles)
	For nI := 1 To Len(aFiles)

		cArquivo	:=	""
		cRetSchema	:=	""
		cChvNFE		:=	""
		cFantasia	:=	""
		cTpEmis		:=	""
		cArqBKP		:=	""
		
		SplitPath(cDir+AllTrim(aFiles[nI,1]),@cDrive,@cPath, @cNewFile,@cExt)
		cNewFile	:=	cNewFile+cExt
		If Empty(cDrive)
			lCopied := __CopyFile( cDir+cNewFile, cStartPath+cNewFile)
		Else
			lCopied := CpyT2S(cDir+cNewFile,cStartPath)
		EndIf		

		nHandle 	:= 	FOpen(cNewFile)
		nTamanho	:= 	Fseek(nHandle,0,FS_END)
		FSeek(nHandle,0,FS_SET)
		FRead(nHandle,@cArquivo,nTamanho)
		
		cArquivo := StrTran(cArquivo,'<?xml version="1.0" encoding="UTF-8"?>','')
		cArquivo := StrTran(cArquivo,"<?xml version='1.0' encoding='UTF-8'?>","")		
		
		lCancel	 :=	Upper(SubStr(cArquivo,1,8) )==Upper("<cancNFe")
		lInutil	 :=	Upper(SubStr(cArquivo,1,8) )==Upper("<inutNFe")
		lConsult :=	Upper(SubStr(cArquivo,1,11))==Upper("<consSitNFe")
		lNfe     :=	("<infNFe" $ cArquivo)

		If Left(cTpArq,1)=="1"
			oNfe 	:= XmlParserFile(SubStr(cStartPath,2)+AllTrim(aFiles[nI,1]),"_",@cAviso,@cErro)
			If ValType(oNfe)=="O"
				cNFe		:=	""
				cSerNFe		:=	""
				cFantasia	:=	""
				cCNPJXML	:=	""
				cAmbXml		:=	""
				If !lCancel .And. !lInutil .And. !lConsult .And. lNfe

					If Type("oNfe:_NFE:_INFNFE:_IDE:_NNF")=="O"
						cNFe   		:=	StrZero(Val(oNfe:_NFE:_INFNFE:_IDE:_NNF:TEXT),9)
					EndIf
					
					If Type("oNfe:_NFE:_INFNFE:_IDE:_SERIE")=="O"
						cSerNFe		:=	StrZero(Val(oNfe:_NFE:_INFNFE:_IDE:_SERIE:TEXT),3)
					EndIf

					If Type("oNfe:_NFE:_INFNFE:_EMIT:_XFANT")=="O"
						cFantasia	:=	AllTrim(oNfe:_NFE:_INFNFE:_EMIT:_XFANT:TEXT)
                    EndIf
                                                                   
                    If Type("oNfe:_NFE:_INFNFE:_EMIT:_CNPJ")=="O"
						cCNPJXML	:=	AllTrim(oNfe:_NFE:_INFNFE:_EMIT:_CNPJ:TEXT)
                    EndIf
					If Type("oNfe:_NFE:_INFNFE:_IDE:_TPAMB")=="O"
						cAmbXml     :=  AllTrim(oNfe:_NFE:_INFNFE:_IDE:_TPAMB:TEXT) 
					EndIf

					If Type("oNfe:_NFE:_INFNFE:_IDE:_TPEMIS")=="O"
						cTpEmis     :=  AllTrim(oNfe:_NFE:_INFNFE:_IDE:_TPEMIS:TEXT) 
					EndIf					
										
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Somente considera os XMLs da entidade selecionada e o ambiente atual    |                                          
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lFiltra				
						If cCNPJEnt<>cCNPJXML .Or. cAmbXml <> Substr(cAmbiente,1,1) .Or. Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cFantasia) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml)
							If Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cFantasia) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml)
								MyAviso(STR0024,STR0039+cNewFile,{"Ok"},3)					    		//"Arquivo formado incorretamente :"
							EndIf
							FClose(nHandle)
							If lCopied
								FErase(cNewFile)
							EndIf
							Loop
						EndIf
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³cTSM_MODALID eh uma chave de INI que permite a alteracao do arquivo recebido pela aplicacao TSM.³
					//|                                                                                                |
					//| Obs: Este tratamento eh somente para XML, pois TXT jah faco no momento da conversao, gerando o |
					//|   XML no formato correto                                                                       |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTSM_MODALID=="1" .And. cTpEmis<>cModalCorr
						FClose(nHandle)
						If lCopied
							FErase(cNewFile)
						EndIf

						cArqBKP		:=	cArquivo
						cArquivo	:=	GENConvMod(cVersao, cArquivo, Substr(cModalidade,1,1),oNfe,cTpEmis,aConting)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Sobreponho o arquivo antigo pelo novo.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cRetSchema	:=	""
						ProcSchema(cURL,cIdEnt,cSerNFe+cNFe,2,cArquivo,@cRetSchema)
						If  !"Schema valido"$cRetSchema
							ConOut("[ThreadID:"+AllTrim(Str(ThreadID(),15))+"]"+'[TSM_TRF - '+DToS(Date())+"-"+Time()+" Nao foi possivel efetuar a conversao do arquivo ["+cDir+cNewFile+"] para o ambiente de contingencia configurado [Apl:"+AllTrim(cModalidade)+"( Sefaz:"+cModalCorr+")"+"]. O seguinte erro de schema foi apresentado: "+cRetSchema)
							cArquivo	:=	cArqBKP
						Else
							MemoWrit(cDir+cNewFile,cArquivo)
							cTpEmis	:=	cModalCorr
						EndIf
					EndIf
					
					If cTSM_MODALID=="1" .And. cTpEmis == "3"
						FClose(nHandle)
						If lCopied
							FErase(cNewFile)
						EndIf

						cArqBKP		:=	cArquivo
						cArquivo	:=	GENConvMod(cVersao, cArquivo, Substr(cModalidade,1,1),oNfe,cTpEmis,aConting)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Sobreponho o arquivo antigo pelo novo.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						cRetSchema	:=	""
						ProcSchema(cURL,cIdEnt,cSerNFe+cNFe,2,cArquivo,@cRetSchema)
						If  !"Schema valido"$cRetSchema
							ConOut("[ThreadID:"+AllTrim(Str(ThreadID(),15))+"]"+'[TSM_TRF - '+DToS(Date())+"-"+Time()+" Nao foi possivel efetuar a conversao do arquivo ["+cDir+cNewFile+"] para o ambiente de contingencia configurado [Apl:"+AllTrim(cModalidade)+"( Sefaz:"+cModalCorr+")"+"]. O seguinte erro de schema foi apresentado: "+cRetSchema)
							cArquivo	:=	cArqBKP
						Else
							MemoWrit(cDir+cNewFile,cArquivo)
							cTpEmis	:=	cModalCorr
						EndIf
					EndIf
					
					//"1-Normal", "2-Contingência Off-line", "3-Contingência SCAN", "4-Ambiente Nacional", "5-Contingência DPEC", "6-Sefaz Virtual RS", "7-Contingencia FS-DA"
					If lOperCont .And. !cTpEmis$"2#3#5#7"
						ConOut("[ThreadID:"+AllTrim(Str(ThreadID(),15))+"]"+'[TSM_TRF - '+DToS(Date())+"-"+Time()+" Autorizada operacao em contingencia, porem o arquivo nao esta com a modalidade correta configurada (modalidade do arquivo="+cTpEmis+"). A SEFAZ nao esta com o servico ativo, uma modalidade de contingencia deve ser configurada. O arquivo esta sendo desconsiderado do processamento.")
						Loop
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³O TPEMIS eh o que estah configurado no arquivo de integracao (TXT ou XML) no formato original, ou;³
					//³alterado conforme configurado na aplicacao, porem para que a aplicacao altere eh necessario que a ³
					//³chave de INI TSM_MODALIDADE esteja como "1"                                                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If cTpEmis<>cModalCorr
						ConOut("[ThreadID:"+AllTrim(Str(ThreadID(),15))+"]"+'[TSM_TRF - '+DToS(Date())+"-"+Time()+" A modalidade ["+cTpEmis+"] de transmissao configurada no arquivo da NF-e ["+cDir+cNewFile+"] nao condiz com a configurada na aplicacao [ Apl:"+AllTrim(cModalidade)+"( Sefaz:"+cModalCorr+")"+"], ambas devem estar compativeis. O arquivo esta sendo desconsiderado do processamento.")
						Loop
					EndIf					
					
				ElseIf lCancel
					cNFe	 :=	SubStr(oNfe:_CANCNFE:_INFCANC:_CHNFE:TEXT,26,9)
					cSerNFe	 :=	SubStr(oNfe:_CANCNFE:_INFCANC:_CHNFE:TEXT,23,3)
					cChvNFE	 :=	oNfe:_CANCNFE:_INFCANC:_CHNFE:TEXT
					cCNPJXML :=	SubStr(oNfe:_CANCNFE:_INFCANC:_CHNFE:TEXT,7,14)
					cAmbXml  := AllTrim(oNfe:_CANCNFE:_INFCANC:_TPAMB:TEXT) 
					If !lFiltra				
						If cCNPJEnt<>cCNPJXML .Or. cAmbXml <> Substr(cAmbiente,1,1) .Or. Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml)
							If Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml)
								MyAviso(STR0024,STR0039+cNewFile,{"Ok"},3)					    		//"Arquivo formado incorretamente :"
							EndIf
							FClose(nHandle)
							If lCopied
								FErase(cNewFile)
							EndIf
							Loop
						EndIf
					EndIf

				ElseIf lInutil
					cNFe	 :=	StrZero(Val(oNfe:_INUTNFE:_INFINUT:_NNFINI:TEXT),9)
					cSerNFe	 :=	StrZero(Val(oNfe:_INUTNFE:_INFINUT:_SERIE:TEXT),3)
					cChvNFE	 :=	SubStr(oNfe:_INUTNFE:_INFINUT:_ID:TEXT,3)
					cCNPJXML :=	oNfe:_INUTNFE:_INFINUT:_CNPJ:TEXT
					cAmbXml  := AllTrim(oNfe:_INUTNFE:_INFINUT:_TPAMB:TEXT) 
					If !lFiltra				
						If cCNPJEnt<>cCNPJXML .Or. cAmbXml <> Substr(cAmbiente,1,1) .Or. Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml)
							If Empty(cNFe) .Or. Empty(cSerNFe) .Or. Empty(cCNPJXML) .Or. Empty(cAmbXml)
								MyAviso(STR0024,STR0039+cNewFile,{"Ok"},3)					    		//"Arquivo formado incorretamente :"
							EndIf
							FClose(nHandle)
							If lCopied
								FErase(cNewFile)
							EndIf
							Loop
						EndIf
					EndIf

				ElseIf lConsult
					cNFe	:=	SubStr(oNfe:_consSitNFe:_chNFe:TEXT,26,9)
					cSerNFe	:=	SubStr(oNfe:_consSitNFe:_chNFe:TEXT,23,3)
					cChvNFE	:=	oNfe:_consSitNFe:_chNFe:TEXT				
				Else
					lAvisErr	:=	.T.
					cAvisErr	+=	STR0040+AllTrim(aFiles[nI,1])+CRLF	//"Arquivo: "
					cAvisErr	+=	STR0045+CRLF+CRLF	//"O Arquivo nao pertence a nenhum formato conhecido."
				EndIf
			Else
				lAvisErr	:=	.T.
				cAvisErr	+=	STR0040+AllTrim(aFiles[nI,1])+CRLF	//"Arquivo: "
				If !Empty(cAviso)
					cAvisErr	+=	STR0042+cAviso+CRLF	//"AVISO:"
				EndIf
				If !Empty(cErro)
					cAvisErr	+=	STR0043+cErro+CRLF	//"ERRO:"
				EndIf
			EndIf 
			
			If !lCancel .And. !lInutil .And. !lConsult
				ProcSchema(cURL,cIdEnt,cSerNFe+cNFe,2,cArquivo,@cRetSchema)
				aAdd(aNotas,{cSerNFe+cNFe,cArquivo,AllTrim(aFiles[nI,1]),cCNPJXML})
			ElseIf lCancel .Or. lInutil
				cRetSchema	:=	Iif(lCancel,"Cancelamento","Inutilização")
				aAdd(aNotasC,{cSerNFe+cNFe,cArquivo,AllTrim(aFiles[nI,1]),cChvNFE})
			ElseIf lConsult
				cRetSchema	:=	"Consulta NF"
				aAdd(aNotasCon,{cSerNFe+cNFe,cArquivo,AllTrim(aFiles[nI,1]),cChvNFE})
			EndIf
			aAdd(aXML,{"Schema valido"$cRetSchema .Or. "Cancelamento"$cRetSchema .Or. "Inutilização"$cRetSchema .Or. "Consulta NF"$cRetSchema,;
				AllTrim(aFiles[nI,1]),;
				cSerNFe+cNFe,;
				cFantasia,;
				cAmbiente,;
				cModalidade,;
				SubStr(cRetSchema,1,1000)})			
		Else
		
		
		EndIf

		FClose(nHandle)
		If lCopied
			FErase(cNewFile)
		EndIf
	Next nI
	
	oXML:SetArray(aXML)
	oXML:nAt:=1
	If lAvisErr
		MyAviso(STR0024,cAvisErr,{"Ok"},3)
	EndIf
Else
	If Empty(cDir)
		MyAviso(STR0024,STR0025,{"Ok"},3)	//"Totvs SPED Manager"###"O diretório origem dos arquivos a serem transmitidos deve ser informado." 
	Else
		MyAviso(STR0024,STR0026,{"Ok"},3)	//"Totvs SPED Manager"###"Nenhum arquivo foi encontrado no diretório informado para serem transmitidos."
	EndIf
	lRet	:=	.F.
EndIf

Return lRet

Static Function DetSchema(aXML,nPos)

MyAviso(STR0024,aXML[nPos,Len(aXML[nPos])],{"Ok"},3)	//"Totvs SPED Manager"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SpedNFeTrf³ Autor ³Eduardo Riera          ³ Data ³21.06.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de remessa da Nota fiscal eletronica para o Totvs    ³±±
±±³          ³Service SPED                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1: Mensagem de retorno                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias da tabela da Mbrowse                           ³±±
±±³          ³ExpC2: Serie                                                ³±±
±±³          ³ExpC3: Nota inicial                                         ³±±
±±³          ³ExpC4: Nota final                                           ³±±
±±³          ³ExpC5: Id da entidade empresarial                           ³±±
±±³          ³ExpC6: Ambiente de emissao da NFe                           ³±±
±±³          ³ExpC7: Modalidade de emissao da NFe                         ³±±
±±³          ³ExpC8: Versa da NFe                                         ³±±
±±³          ³ExpL9: Controle de encerramento                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SpedNFeTrf(cURL,cIDEnt,aNotas,cAmbiente,cModalidade,cVersao,lEnd,aXML,cDir,aNotasC,aNotasCon,cCNPJEnt)
Local aRetNotas := {}
Local cRetorno  := ""
Local cErro     := ""
Local lRetorno  := .T.
Local nX        := 0
Local nY        := 0
Local nNFes     := 0
Local nXmlSize  := 0
Local dDataIni  := Date()
Local cHoraIni  := Time()
Local oWs
Local cDirRec	:=	AllTrim(GetSrvProfString("TSMDIRTRF",""))
Local cSubDir	:=	AllTrim(GetSrvProfString("TSMSUBDIR","2"))
Local nPos		:=	0
Local cDrive	:=	""
Local cPath		:=	""
Local cNewFile	:=	""
Local cExt		:=	""
Local cErrOutFil:=	""

If !ExistDir(cDirRec)
	Makedir(cDirRec)
EndIf

If !SubStr(AllTrim(cDirRec),Len(AllTrim(cDirRec)),1)$"\"
	cDirRec	+=	"\"
EndIf

If cSubDir=="1"
	cDirRec	+=	DToS(Date())+"_"+StrTran(Time(),":","")
	
	If !SubStr(AllTrim(cDir),Len(AllTrim(cDir)),1)$"\"
		cDir	+=	"\"
	EndIf
	Makedir(cDirRec)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transmite as NFe canceladas                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetNotas	:=	{}
For nX:=1 To Len(aNotasC)
	nPos	:=	aScan(aXML,{|aX|aX[3]==aNotasC[nX,1]})
	If aXML[nPos,1]
		aadd(aRetNotas,aNotasC[nX])
	EndIf
Next nX

If Len(aRetNotas)>0
	oWs:= WsNFeSBra():New()
	oWs:cUserToken := "TOTVS"
	oWs:cID_ENT    := cIdEnt
	oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
	oWs:oWsNFe:oWsNotas :=  NFESBRA_ARRAYOFNFES():New()
	For nX := 1 To Len(aRetNotas)
		nY++
		nNFes++
		aadd(oWs:oWsNFe:oWsNotas:oWSNFES,NFESBRA_NFES():New())
		oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cID := aRetNotas[nX,1]
		oWs:oWsNFe:oWsNotas:oWSNFES[nY]:cXML:= 'Id="'+aRetNotas[nX,4]+'"' 
		
		SplitPath(cDir+aRetNotas[nY,3],@cDrive,@cPath, @cNewFile,@cExt)
		cNewFile	:=	cNewFile+cExt
		If Empty(cDrive)
			If __CopyFile( cDir+cNewFile, cDirRec+"\"+cNewFile) 
				FErase(cDir+cNewFile)
			EndIF
		Else
			If CpyT2S(cDir+aRetNotas[nY,3],cDirRec)
				FErase(cDir+aRetNotas[nY,3])
			EndIf
		EndIf
		
		If nY >=50 .Or. nX == Len(aRetNotas)
			If oWs:CancelaNotas()
				oWs:= WsNFeSBra():New()
				oWs:cUserToken := "TOTVS"
				oWs:cID_ENT    := cIdEnt
				oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
				oWs:oWsNFe:oWsNotas :=  NFESBRA_ARRAYOFNFES():New()
				nY := 0
			Else
				Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0044},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	        EndIf
		EndIf
	Next nX 
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transmite XMLs consultas NF    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetNotas	:=	{}
For nX:=1 To Len(aNotasCon)
	nPos	:=	aScan(aXML,{|aX|aX[3]==aNotasCon[nX,1]})
	If aXML[nPos,1]
		aadd(aRetNotas,aNotasCon[nX])
	EndIf
Next nX

If Len(aRetNotas)>0
	oWs:= WsNFeSBra():New()
	oWs:cUserToken   := "TOTVS"
	oWs:cID_ENT      := cIdEnt
	oWs:_URL         := AllTrim(cURL)+"/NFeSBRA.apw" 
	For nX := 1 To Len(aRetNotas)
		oWs:cNFECONSULTAPROTOCOLOID := aNotasCon[nX,4]
		If !oWs:ConsultaProtocoloNfe()
			MyAviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0044},3)	//"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
		EndIf
	Next nX
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transmite notas fiscais normais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetNotas	:=	{}                                                                                                   	
For nX:=1 To Len(aNotas)
	nPos	:=	aScan(aXML,{|aX|aX[3]==aNotas[nX,1]})
	If aXML[nPos,1]
		aadd(aRetNotas,aNotas[nX])
	EndIf
Next nX

If Len(aRetNotas)>0
	oWs:= WsNFeSBra():New()
	oWs:cUserToken := "TOTVS"
	oWs:cID_ENT    := cIdEnt
	oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
	oWs:oWsNFe:oWSNOTAS :=  NFeSBRA_ARRAYOFNFeS():New()
	For nX := 1 To Len(aRetNotas)
		If cCNPJEnt<>aRetNotas[nX,4]
			If Empty(cErrOutFil)
				cErrOutFil	:=	STR0045+CRLF	//"As notas fiscais abaixo foram recusadas por pertencerem a outra entidade."
			EndIf
			cErrOutFil	+=	aRetNotas[nX,1]+" - CNPJ/CPF: "+aRetNotas[nX,4]+CRLF
			Loop
		EndIf
		IncProc("(2/2) "+STR0027+aRetNotas[nX,1])	//"Transmitindo ID: "
		nNFes++
		nY++
		nXmlSize += Len(aRetNotas[nX,2])
		aadd(oWs:oWsNFe:oWSNOTAS:oWSNFeS,NFeSBRA_NFeS():New())
		
		oWs:oWsNFe:oWSNOTAS:oWsNFes[nY]:cID := aRetNotas[nX,1]
		oWs:oWsNFe:oWSNOTAS:oWsNFes[nY]:cXML:= aRetNotas[nX,2]
	                                            
		SplitPath(cDir+aRetNotas[nX,3],@cDrive,@cPath, @cNewFile,@cExt)
		cNewFile	:=	cNewFile+cExt
		If Empty(cDrive)
			If __CopyFile( cDir+cNewFile, cDirRec+"\"+cNewFile) 
				FErase(cDir+cNewFile)
			EndIF
		Else
			If CpyT2S(cDir+aRetNotas[nX,3],cDirRec)
				FErase(cDir+aRetNotas[nX,3])
			EndIf
		EndIf
						
		If (nY >=50 .Or. nX == Len(aRetNotas) .Or. nXmlSize>=400000) .And. nNFes > 0
			If nXmlSize>0 .And. oWs:Remessa()
				If Len(oWs:oWsRemessaResult:oWSID:cString) <> nY
					cErro := STR0028+CRLF+CRLF	//"As notas abaixo foram recusadas, verifique a rotina 'Monitor' para saber os motivos."
				EndIf
				For nY := 1 To Len(aRetNotas)
					If Len(oWs:oWsRemessaResult:oWSID:cString) <> nY
						If aScan(oWs:oWsRemessaResult:oWSID:cString,aRetNotas[nY,1])==0
							cErro += "NFe: "+aRetNotas[nY,1]+CRLF
						EndIf
					EndIf
				Next nY
				oWs:= WsNFeSBra():New()
				oWs:cUserToken := "TOTVS"
				oWs:cID_ENT    := cIdEnt	
				oWS:_URL       := AllTrim(cURL)+"/NFeSBRA.apw"
				oWs:oWsNFe:oWSNOTAS :=  NFeSBRA_ARRAYOFNFeS():New()
				nY := 0
				nXmlSize := 0
			Else
				cErro := GetWscError(3)
				DEFAULT cErro := STR0046+" ("+AllTrim(Str(nXmlSize))+"), "+STR0047	//"Um erro não catalogado ocorreu durante o processo de transmissão. Verificar se o lote a ser transmitido superou o limite de 400.000 bytes"###"ou o método 'Remessa' finalizou a conexão por time-out, isso se deve ao tempo de resposta do servidor TSS estar muito alto."
				lRetorno := .F.
				Exit
	        EndIf
		EndIf
	Next nX
EndIf

If lRetorno
	cRetorno := STR0030+CRLF	//"Você concluíu com sucesso a transmissão do Protheus para o Totvs SPED Services."
	cRetorno += STR0031+CRLF+CRLF	//"Verifique se as notas foram autorizadas na SEFAZ, utilizando a rotina 'Monitor'. Antes de imprimir a DANFe."
	cRetorno += STR0032+AllTrim(Str(nNFes,18))+STR0033+IntToHora(SubtHoras(dDataIni,cHoraIni,Date(),Time()))+CRLF+CRLF	//"Foram transmitidas "###" nota(s) em "
	cRetorno += cErro
	cRetorno += cErrOutFil
Else
	cRetorno := STR0034+CRLF+CRLF	//"Houve erro durante a transmissão para o Totvs Services SPED."
	cRetorno += cErro
EndIf
Return(cRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IntToHora ³ Autor ³Gustavo G.Rueda        ³ Data ³ 25.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte Inteiro em Horas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1: String no Formato "HH:MM"                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1: Numero de Horas                                     ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function IntToHora(nHora,nDigitos)

Local nHoras    := 0 
Local nMinutos  := 0 
Local cHora     := ""             
Local lNegativo := .F.

lNegativo := ( nHora < 0 ) 

nHora     := ABS( nHora ) 

nHoras    := Int(nHora)
nMinutos  := (nHora-nHoras)*60
											
nDigitos := If( ValType( nDigitos )=="N", nDigitos, 2 ) - If( lNegativo, 1, 0 ) 

If nHoras > 99                                                           
	cHora := If( lNegativo, "-", "" ) + StrZero( nHoras, 3 )+":"+StrZero( nMinutos, 2 )
Else
	cHora := If( lNegativo, "-", "" ) + StrZero( nHoras, nDigitos )+":"+StrZero( nMinutos, 2 )
Endif

Return(cHora)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SubtHoras ³ Autor ³Gustavo G.Rueda        ³ Data ³ 25.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o Numero de Horas entre dois tempos.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1: Numero de Horas entre duas datas                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1: Data Inicial                                        ³±±
±±³          ³ ExpH1: Hora Inicial                                        ³±±
±±³          ³ ExpD2: Data Final                                          ³±±
±±³          ³ ExpH2: Hora Final                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SubtHoras(dDataIni,cHoraIni,dDataFim,cHoraFim)

Local nDias := dDataFim - dDataIni
Local nHoras:= HoraToInt(cHoraFim)-HoraToInt(cHoraIni)

Return(nHoras+(nDias*24))
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HoraToInt ³ Autor ³Gustavo G.Rueda        ³ Data ³ 25.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte Horas em Inteiro.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1: Inteiro                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: String no Formato "HH:MM"                           ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function HoraToInt(cHora,nDigitos)

Local nHoras   
Local nMinutos                            
Local nExtDigit 

nExtDigit := If( ValType( nDigitos ) == "N", nDigitos - 2, 0 ) 
					
nHoras    := Val(SubStr(cHora,1,2 + nExtDigit ))
nMinutos  := Val(SubStr(cHora,4 + nExtDigit,2))/60

Return(nHoras+nMinutos)
