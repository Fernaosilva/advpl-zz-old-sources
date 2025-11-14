#INCLUDE "PROTHEUS.CH"
#INCLUDE "SPEDNFE.CH"
#INCLUDE "ISAMQry.ch"

/*/{Protheus.doc} SPEDMANIFE
Função principal

@author Natalia Sartori
@since 04.07.2012
@version 1.00
/*/
Function SPEDMANIFE()
Local aArea      := GetArea()
Local lRetorno   := .T.
Local nVezes     := 0

Private lBtnFiltro := .F.
Private oFilial    := FilialHash():New()

dbSelectArea("C00")
If RecCount() == 0
	Append blank
	dbDelete()
EndIf

While lRetorno
	lBtnFiltro:= .F.
	lRetorno := FiltroManif(nVezes==0)
	nVezes++
	If !lBtnFiltro
		Exit
	EndIf
EndDo
RestArea(aArea)
Return Nil

/*/{Protheus.doc} FiltroManif
Função de montagem das perguntas e condição para efeturar o filtro

@author Natalia Sartori
@since 04.07.2012
@version 1.00
/*/
Static Function FiltroManif(lInit,cAlias)

Local aPerg      :={}
Local aStatus    :={}
Local aMes       :={}
Local aCores     :={}
Local aIndArq    :={}
Local aCampos    :={}

Local aAmbiente :={}

Local cMes       := ""
Local cFilMani   := oFilial:Get("EMPRESA")+oFilial:Get("FILIAL")+"FILTMANIFEST"

Local lEvento	:= .F.
Local lEntAtiva	:= .T.

Private aRotina		:= MarkBr()
Private aFilBrw		:= {}
Private cCadastro	:= "Manifestação do Destinatário"
Private cMarca		:= GetMark()

Private bFiltraBrw

Private cCondicao   := ""

aadd(aStatus,"0 - "+STR0414)//"Sem manifestação"
aadd(aStatus,"1 - "+STR0415)//"Confirmada"
aadd(aStatus,"2 - "+STR0416)//"Desconhecida"
aadd(aStatus,"3 - "+STR0417)//"Não realizada"
aadd(aStatus,"4 - "+STR0418)//"Ciência"
aadd(aStatus,"5 - Todas")

aadd(aMes,"             ")
aadd(aMes,"1 - Janeiro")
aadd(aMes,"2 - Fevereiro")
aadd(aMes,"3 - Março")
aadd(aMes,"4 - Abril")
aadd(aMes,"5 - Maio")
aadd(aMes,"6 - Junho")
aadd(aMes,"7 - Julho")
aadd(aMes,"8 - Agosto")
aadd(aMes,"9 - Setembro")
aadd(aMes,"10 - Outubro")
aadd(aMes,"11 - Novembro")
aadd(aMes,"12 - Dezembro")

aadd(aAmbiente,"1 - Produção")
aadd(aAmbiente,"2 - Homologação")

aadd(aPerg,{1,STR0423,Space(Len(C00->C00_CNPJEM)),'@R 99.999.999/9999-99',"ValidAPerg('Cnpj')",,'Empty(MV_PAR02)',55,.F.})//"Cnpj"
aadd(aPerg,{1,STR0424,Space(Len(C00->C00_CNPJEM)),'@R 999.999.999-99',"ValidAPerg('Cpf')",,'Empty(MV_PAR01)',55,.F.})//"Cpf"
aadd(aPerg,{1,STR0229,Space(Len(C00->C00_SERNFE)),,,,,30,.F.})//"Serie de"
aadd(aPerg,{1,STR0230,Space(Len(C00->C00_SERNFE)),,,,,30,.F.})//"Serie Até"
aadd(aPerg,{1,STR0227,Space(Len(C00->C00_NUMNFE)),,,,,55,.F.})//"Nota de"
aadd(aPerg,{1,STR0228,Space(Len(C00->C00_NUMNFE)),,,,,55,.F.})//"Nota Ate"
aadd(aPerg,{2,STR0425,1,aMes,105,".T.",.F.,".T."}) //Mês
aadd(aPerg,{1,STR0426,Space(Len(C00->C00_ANONFE)),,"ValidAPerg('Ano')",,,55,.F.})//"Ano"
aadd(aPerg,{2,STR0427,1,aStatus,105,".T.",.F.,".T."})//Status
aadd(aPerg,{2,"Ambiente",1,aAmbiente,105,".T.",.F.,".T."})//Ambiente

    
//Verifica se o serviço foi configurado - Somente o Adm pode configurar 
If lInit
	If (!ReadyTss() .Or. !ReadyTss(,2))
		If IsAdmin(cUsuario()) // Validar se o usuario é administrador
			SpedNFeCFG()
		Else
			HelProg(,"FISTRFNFe")
		EndIf
	EndIf
	lEntAtiva := .T.
EndIf

If lEntAtiva .And. (!lInit .Or. ReadyTSS())
	If ShowParams(aPerg, cFilMani, "Filtro")
    		
		aCores    := {{"C00_STATUS=='1'",'ENABLE'},;
			{"C00_STATUS=='2'",'BR_CINZA'},;
			{"C00_STATUS=='3'",'DISABLE'},;
			{"C00_STATUS=='4'",'BR_AZUL'},;
			{"C00_STATUS=='0'",'BR_BRANCO'}}
	
		/*Realiza a Filtragem*/
		cCondicao := "C00_FILIAL=='"+xFilial("C00")+"'
	
		If ValType(MV_PAR07) == "N"
			MV_PAR07 := aMes[MV_PAR07]
		EndIf
	
		If ValType(MV_PAR09) == "N"
			MV_PAR09 := aStatus[MV_PAR09]
		EndIf
		
		If ValType(MV_PAR10) == "N"
			MV_PAR10 := aStatus[MV_PAR10]
		EndIf
	
		If !Empty(MV_PAR01) //"Cnpj"
			cCondicao+=".and. C00_CNPJEM == '"+MV_PAR01+"' "
		EndIF
	
		If !Empty(MV_PAR02) //"Cpf"
			cCondicao+=".and. C00_CNPJEM == '"+MV_PAR02+"' "
		EndIF
	 
		If !Empty(MV_PAR03) //"Serie de"
			cCondicao+=".and. C00_SERNFE	>= '"+MV_PAR03+"' "
		EndIF
		If !Empty(MV_PAR04) //"Serie até"
			cCondicao+=".and. C00_SERNFE	<= '"+MV_PAR04+"' "
		EndIF
		If !Empty(MV_PAR05) //"Nota de"
			cCondicao+=".and. C00_NUMNFE	>= '"+MV_PAR05+"' "
		EndIF
		If !Empty(MV_PAR06) //"Nota até"
			cCondicao+=".and. C00_NUMNFE	<= '"+MV_PAR06+"' "
		EndIF
		If !Empty(MV_PAR07)//Mês
			cMes:= Strzero(Val(SubStr(MV_PAR07, 1, 2)),2)
			cCondicao+=".and. C00_MESNFE	== '"+cMes+"' "
		Endif

		If !Empty(MV_PAR08) //"Ano"
			cCondicao+=".and. C00_ANONFE	== '"+MV_PAR08+"' "
		EndIF
	 
		If !Empty(MV_PAR09) .and. SubStr(MV_PAR09,1,1) <> '5'  //"Status"
			cCondicao += ".and. C00_STATUS == '"+SubStr(MV_PAR09,1,1)+"' "
		EndIf
	
		aFilBrw		:=	{'C00',cCondicao}
		bFiltraBrw := {|| FilBrowse("C00",@aIndArq,@cCondicao) }
		Eval(bFiltraBrw)

		AADD(aCampos,{"C00_OK","",""})
		AADD(aCampos,{"C00_CHVNFE","","Chave da NFe"})
		AADD(aCampos,{"C00_SERNFE","","Serie"})
		AADD(aCampos,{"C00_NUMNFE","","Numero"})
		AADD(aCampos,{"C00_VLDOC","","Valor Nfe","@E 99,999,999,999.99"})
		AADD(aCampos,{{||RetSitDoc(C00_SITDOC)},"","Sit.Nfe"})
		AADD(aCampos,{{||RetSitEve(C00_CODEVE)},"","Sit.Evento"})
	
	//MarkBrowse("C00","C00_OK",,aCampos,.F.,GetMark(,"C00","C00_OK"),,,,,,,,,aCores)
		MarkBrowse("C00","MDe",aRotina,"C00_OK",,aCampos, .T. ,GetMark(,"C00","C00_OK"))
	
		/*Restaura a integridade da rotina*/
		RetIndex("C00")
		dbClearFilter()
		aEval(aIndArq,{|x| Ferase(x[1]+OrdBagExt())})
	EndIf
EndIf

Return

/*/{Protheus.doc} MarkBr
Utilizacao de menu Funcional

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param aRotina, array, Vetor aRotina
@return array, Array com opcoes da rotina

@description

A estrutura de aRotina é a seguinte:
1. Nome a aparecer no cabecalho   
2. Nome da Rotina associada
3. Reservado
4. Tipo de Transação a ser efetuada:                       
          	  			1 - Pesquisa e Posiciona em um Banco de Dados         
	2 - Simplesmente Mostra os Campos                      
	3 - Inclui registros no Bancos de Dados                 
	4 - Altera o registro corrente                         
	5 - Remove o registro corrente do Banco de Dados       
5. Nivel de acesso                                         
6. Habilita Menu Funcional	

/*/
Static Function MarkBr()
 
Private aRotina := menudef()
Private cMark:=GetMark()
                             
Return aRotina

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{ STR0004,		"PesqBrw"		,1}) //Pesquisar
Aadd(aRotina,{ STR0005,		"SpedNFeCfg"	,3}) //Wiz.Config.
Aadd(aRotina,{ STR0430,		"Sincronizar"	,3}) //Sincronizar
Aadd(aRotina,{ STR0431,		"Manifest"		,2}) //Manifestar
Aadd(aRotina,{ STR0432,		"MontaMonitor"	,2}) //Monitorar
Aadd(aRotina,{ "Exportar",	"BaixaZip" 		,2}) //Exportar Zip
Aadd(aRotina,{ STR0299,		"BtLegenda"		,3})  //Legenda

return aRotina

/*/{Protheus.doc} BtLegenda
Legenda da MarkBrowse

@author Natalia Sartori
@since 04.07.2012
@version 1.00
/*/
Function BtLegenda()

Local aLegenda:= {}

AADD(aLegenda, {"BR_BRANCO"		,STR0414})//Sem manifestação
AADD(aLegenda, {"ENABLE"		,STR0415})//Confirmada
AADD(aLegenda, {"BR_CINZA"		,STR0416})//Desconhecida
AADD(aLegenda, {"DISABLE"		,STR0417})//Não realizada
AADD(aLegenda, {"BR_AZUL"		,STR0418})//Ciência

BrwLegenda(cCadastro,STR0117,aLegenda)

Return

/*/{Protheus.doc} ReadyTSS
Verifica se a conexao com o TSS pode ser estabelecida

@return boolean, Se a conexao pode ser estabelecida

@author Natalia Sartori
@since 04.07.2012
@version 1.00
/*/
Function RetRdTSS(cURL,nTipo,lHelp)
Return  ReadyTSS(cURL,nTipo,lHelp)

Static Function ReadyTSS(cURL,nTipo,lHelp)
Return (CTIsReady(cURL,nTipo,lHelp))

/*/{Protheus.doc} Sincronizar
Montagem da Dialog 'Sincronizar'

@author Natalia Sartori
@since 04.07.2012
@version 1.00
/*/
Function Sincronizar()

Local oTButton2
Local oTButton1
Local oDlg
Local oSay
Local oCheck

Local lCheck := .F.

Local lContinua := .F.

If ReadyTSS()
	DEFINE MSDIALOG oDlg TITLE "Sincronização de Documentos" FROM 0,0 TO  135, 400 PIXEL

	DEFINE FONT oFont BOLD

//======================= Inicializa uma linha com SAY ===========================
	@ 5,5 SAY oSay PROMPT STR0434 OF oDlg FONT oFont PIXEL SIZE 230, 030 //"Esta opção tem por objetivo sincronizar com a Sefaz os documentos"
	@ 15,5 SAY oSay PROMPT STR0435 OF oDlg FONT oFont PIXEL SIZE 230, 030//"que ainda não sofreram manifestações do destinatário."
	@ 30,5 SAY oSay PROMPT STR0436 OF oDlg FONT oFont PIXEL SIZE 230, 030 //"Deseja sincronizar os documentos agora? "

//======================= Buttons ===========================
	oTButton1	:= TButton():New( 045, 060, "Sim",oDlg,{|| (lContinua := .T.,oDlg:End())},40,10,,,.F.,.T.,.F.,,.F.,,,.F. )

	oTButton2	:= TButton():New( 045, 105, "Não",oDlg,{||(lContinua :=.F.,oDlg:End())},40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
 
	oCheck		:= TCheckBox():New( 057, 005, "Sincronizar até finalizar todos os documentos", {||lCheck }, oDlg, 200 ,,,{||lCheck := !lCheck,oDlg:Refresh()},,,,,,.T.,"Esta opção sincroniza todos documentos, aumentando o processamento e o tempo para finalização.",,)

	ACTIVATE MSDIALOG oDlg CENTERED
	
	If lContinua
		Processa({|| SincDados(lCheck)}, "Aguarde Sincronização")
	EndIf
Else
	Aviso("SPED",STR0021,{STR0114},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf
	
Return

/*/{Protheus.doc} SincDados
Executa a funcionalidade do menu 'Sincronizar'

@param lCheck, boolean, Define se será realizado a sincronziação até finalizar os documentos disponíveis na SEFAZ.

@author Natalia Sartori
@since 04.07.2012
@version 1.00
/*/
Static Function SincDados(lProcAll)

Local aChave	:= {}
Local aDocs		:= {}

Local cURL		:= GetMV("MV_SPEDURL")
Local cIdEnt	:= GetIdEnt()
Local cChave	:= ""
Local cAlert	:= ""
Local cSitConf	:= ""
Local cAmbiente	:= LEFT(MV_PAR10,1)
Local lContinua	:= .T.

Local dData		:= CtoD("  /  /    ")

Local lOk       := .F.

Local nX		:= 0

Private oWs		:= Nil

Default lProcAll := .F.

	If ReadyTSS()
		oWs :=WSMANIFESTACAODESTINATARIO():New()
		oWs:cUserToken   := "TOTVS"
		oWs:cIDENT	     := cIdEnt
		oWs:cINDNFE		 := "0"
		oWs:cINDEMI      := "0"
		oWs:cAMBIENTE	 := LEFT(MV_PAR10,1)
		oWs:cVERSAO      := "1.00"
		oWs:_URL         := AllTrim(cURL)+"/MANIFESTACAODESTINATARIO.apw"
		oWs:CONFIGURARPARAMETROS()
		oWs:OWSCONFIGURARPARAMETROSRESULT:CAMBIENTE := LEFT(MV_PAR10,1)
		cAmbiente		 := oWs:OWSCONFIGURARPARAMETROSRESULT:CAMBIENTE
	
	//Tratamento para solicitar a sincronização enaquanto o IDCONT não retornar zero.
	
		While lContinua
			IncProc()
			If oWs:SINCRONIZARDOCUMENTOS()
				If Type ("oWs:OWSSINCRONIZARDOCUMENTOSRESULT:OWSDOCUMENTOS:OWSSINCDOCUMENTOINFO") <> "U"
					If Type("oWs:OWSSINCRONIZARDOCUMENTOSRESULT:OWSDOCUMENTOS:OWSSINCDOCUMENTOINFO")=="A"
						aDocs := oWs:OWSSINCRONIZARDOCUMENTOSRESULT:OWSDOCUMENTOS:OWSSINCDOCUMENTOINFO
					Else
						aDocs := {oWs:OWSSINCRONIZARDOCUMENTOSRESULT:OWSDOCUMENTOS:OWSSINCDOCUMENTOINFO}
					EndIf
	
					For nX := 1 To Len(aDocs)
						If Type(aDocs[nX]:CCHAVE) <> "U" .and. Type(aDocs[nX]:CSITCONF) <> "U"
							cSitConf  := aDocs[Nx]:CSITCONF
							cChave    := aDocs[Nx]:CCHAVE
							If !DbSeek( xFilial("C00") + cChave)
								RecLock("C00",.T.)
								C00->C00_FILIAL     := xFilial("C00")
								C00->C00_STATUS     := cSitConf
								C00->C00_CHVNFE		:= cChave
								dData := CtoD("01/"+Substr(cChave,5,2)+"/"+Substr(cChave,3,2))
								C00->C00_ANONFE		:= Strzero(Year(dData),4)
								C00->C00_MESNFE		:= Strzero(Month(dData),2)
								C00->C00_SERNFE		:= Substr(cChave,23,3)
								C00->C00_NUMNFE		:= Substr(cChave,26,9)
								C00->C00_CODEVE		:= Iif(cSitConf $ '0',"1","3")
								aadd(aChave,cChave)
								lOk := .T.
								MsUnLock()
							EndIf
						EndIf
					Next
				
					If lOk
						MonitoraManif(aChave,cAmbiente,cIdEnt,cUrl)
					EndIf
				
					If Type("oWs:OWSSINCRONIZARDOCUMENTOSRESULT:CINDCONT") <> "U"
						
						If oWs:OWSSINCRONIZARDOCUMENTOSRESULT:CINDCONT == "0"
							lContinua := .F.
						endif
					else
						lContinua := .F.
					endif
				
				If Empty(aDocs) .And. !lContinua .And. !lOk
						cAlert:= STR0437 //"Não há documentos para serem sincronizados"
						Aviso("Sincronização",cAlert,{"OK"},3)
					EndIF
				
					if lContinua .And. !lProcAll
						lContinua := MsgYesNo("Ainda existem documentos na SEFAZ a serem sincronizados, deseja solicitar novamente a sincronização ?")
					endif
					Sleep(2000)
				EndIf
			Else
				Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
				lContinua := .F.
			EndIf
		EndDo
	Else
		Aviso("SPED",STR0021,{STR0114},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	EndIf
	
	oWs := Nil
	DelClassIntf()  

Return

/*/{Protheus.doc} Manifest
Montagem da Dialog 'Manifestar'

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param cAlias, character, Alias a consultar
@param nReg, integer, ()
@param nOpc, integer, ()
@param cMarca, character, ()
@param lInverte, boolean, ()
/*/
Function Manifest(cAlias, nReg, nOpc,cMarca, lInverte)

	Local aListBox	:= {}
	Local aItensCb	:= {}
	Local aMontXml	:= {}
	Local cWhere	:= ""
	Local cCNPJEM	:= ""
	Local cRazao	:= ""
	Local cIEemit	:= ""
	Local cDataEmis	:= ""
	Local cDtAut	:= ""
	Local cCbCpo	:= ""
	Local cRetorno	:= ""
	Local cJustific := Space(255)
	Local cTexto	:= ""

	Local nOpcJust	:= 0
	Local nX		:= 0

	Local lContinue := .F.
	Local lEnvOk 	:= .F.
	Local lProc		:= .T.
	Local lMarkAll	:= .T.

	Local oOkx		:= LoadBitmap( GetResources(), "LBOK" )
	Local oNo		:= LoadBitmap( GetResources(), "LBNO" )
	Local oBmpVerm	:= LoadBitmap( GetResources(), "BR_VERMELHO" )
	Local oBmpVerd	:= LoadBitmap( GetResources(), "BR_VERDE" )
	Local oBmpAzul	:= LoadBitmap( GetResources(), "BR_AZUL" )
	Local oBmpBran	:= LoadBitmap( GetResources(), "BR_BRANCO" )
	Local oBmpCinz	:= LoadBitmap( GetResources(), "BR_CINZA" )
	Local oDlg
	Local oTBut1
	Local oTBut2
	Local oListBox
	Local oGrpForm2
	Local oGrpForm1
	Local oGrpForm
	Local oCombo
	Local oSay
	Local oRazao
	Local oCnpjEmi
	Local oCnpjEmi1
	Local oIEEst
	Local oIEEst1
	Local oDtEmis
	Local oDtEmis1
	Local oDtAut
	Local oDtAut1

	If ReadyTss()
		cWhere+= cCondicao+" .AND. C00_OK "+IIF(lInverte, "<> '", "= '")+cMarca+"'"
	
		aListBox := XSELECT oNo, #(C00_CHVNFE),#(C00_SERNFE),#(C00_NUMNFE),#(C00_VLDOC),;
			#(C00_CNPJEM),#(C00_NOEMIT),#(C00_IEEMIT),#(C00_DTEMI),;
			#(C00_DTREC), .T., #(C00_STATUS),#(C00_CODEVE) ;
			FROM (TAB C00 WHERE &cWhere ORDER 2)

		If Len(aListBox) > 0

			DEFINE MSDIALOG oDlg TITLE "Manifestar" FROM 0,0 TO  540, 700 PIXEL
	
			DEFINE FONT oFont BOLD

		//======================= ListBox ===========================
			@065,020 LISTBOX oListBox FIELDS HEADER "","","Chave","Serie","Numero","Valor NFe" SIZE 310,115 PIXEL OF oDlg ON dblClick (aListBox[oListBox:nAt,11]:= !aListBox[oListBox:nAt,11])
			oListBox:SetArray( aListBox )
			oListBox:bLine := {||     {If(aListBox[oListBox:nAt,11],oOkx,oNo),;
				getColorStat( aListBox[oListBox:nAt,12] ),;
				aListBox[oListBox:nAt,2],;
				aListBox[oListBox:nAt,3],;
				aListBox[oListBox:nAt,4],;
				Transform(aListBox[oListBox:nAt,5],"@E 99,999,999,999.99")}}
				
			oListBox:bChange := {|| AtuDetalhe(aListBox[oListBox:nAt],@cCNPJEM,@cRazao,@cIEemit,@cDataEmis,@cDtAut),oCnpjEmi1:Refresh(),oRazao:Refresh(),oIEEst1:Refresh(),oDtEmis1:Refresh(),oDtAut1:Refresh()}
			oListBox:bHeaderClick := {|| aEval(aListBox, {|e| e[11] := lMarkAll}),lMarkAll:=!lMarkAll, oListBox:Refresh()}
		//======================= Adicionando dados no Array do Combo ===========================
			aadd(aItensCb,STR0419)//"210200 - Confirmação da Operação"
			aadd(aItensCb,STR0420)//"210210 - Ciência da Operação"
			aadd(aItensCb,STR0421)//"210220 - Desconhecimento da Operação"
			aadd(aItensCb,STR0422)//"210240 - Operação não Realizada"
		
		//======================= Borda ===========================
			@010,010 GROUP oGrpForm2 TO 050,340  OF oDlg PIXEL
			@055,010 GROUP oGrpForm TO 250,340  PROMPT "Dados da Nota" OF oDlg PIXEL
			@185,015 GROUP oGrpForm1 TO 200,335  PROMPT "Legenda" OF oGrpForm PIXEL
		
		//======================= Combo ===========================
			@035,020 COMBOBOX oCombo VAR cCbCpo ITEMS aItensCb SIZE 120,30 PIXEL OF oDlg
		
		//======================= Says ===========================	
			@015,020 SAY oSay PROMPT STR0438 OF oDlg FONT oFont PIXEL SIZE 290, 030 //"Esta rotina permite que o destinatário da NFe se manifeste sobre as notas emitidas para o seu CNPJ.  "
			@025,020 SAY oSay PROMPT STR0439 OF oDlg FONT oFont PIXEL SIZE 290, 030 //"Escolha uma das opções abaixo para as notas selecionadas: "
		
			@210,020 SAY oRazao PROMPT "Nome/Razao Social: " OF oDlg FONT oFont PIXEL SIZE 300, 200
			@210,075 SAY oRazao PROMPT cRazao OF oDlg PIXEL SIZE 300, 200
		         	        		
			@220,020 SAY oCnpjEmi PROMPT "Cpf/Cnpj Emitente: " OF oDlg FONT oFont PIXEL SIZE 230, 030
			@220,075 SAY oCnpjEmi1 PROMPT cCNPJEM  OF oDlg PIXEL SIZE 230, 030
		
			@220,230 SAY oIEEst PROMPT "IE Emitente: " OF oDlg FONT oFont PIXEL SIZE 230, 030
			@220,265 SAY oIEEst1 PROMPT cIEemit OF oDlg PIXEL SIZE 230, 030
		
			@230,020 SAY oDtEmis PROMPT "Data Emissão: " OF oDlg FONT oFont PIXEL SIZE 230, 030
			@230,060 SAY oDtEmis1 PROMPT cDataEmis OF oDlg PIXEL PICTURE "@D" SIZE 230, 030
		  
			@230,230 SAY oDtAut PROMPT "Data Autorização: " OF oDlg FONT oFont PIXEL SIZE 230, 030
			@230,279 SAY oDtAut1 PROMPT cDtAut OF oDlg PIXEL PICTURE "@D" SIZE 230, 030
		
		//======================= Legendas ===========================
			@ 190,040 BITMAP oBmpVerd RESOURCE "BR_VERDE.PNG" NO BORDER SIZE 017, 017 OF oDlg PIXEL
			@ 190,050 SAY oSay PROMPT STR0415 SIZE 100,010 PIXEL OF oDlg //Confirmada
		
			@ 190, 095 BITMAP oBmpVerm RESOURCE "BR_VERMELHO.PNG" NO BORDER SIZE 017, 017 OF oDlg PIXEL
			@ 190, 105 SAY oSay PROMPT STR0417 SIZE 100,010 PIXEL OF oDlg //Não realizada
	
			@ 190, 155 BITMAP oBmpAzul RESOURCE "BR_AZUL.PNG" NO BORDER SIZE 017, 017 OF oDlg PIXEL
			@ 190, 165 SAY oSay PROMPT STR0418 SIZE 100,010 PIXEL OF oDlg //Ciência
		
			@ 190, 200 BITMAP oBmpCinz RESOURCE "BR_CINZA.PNG" NO BORDER SIZE 017, 017 OF oDlg PIXEL
			@ 190, 210 SAY oSay PROMPT STR0416 SIZE 100,010 PIXEL OF oDlg //Desconhecida
		
			@ 190, 256 BITMAP oBmpbran RESOURCE "BR_BRANCO.PNG" NO BORDER SIZE 017, 017 OF oDlg PIXEL
			@ 190, 270 SAY oSay PROMPT STR0414 SIZE 100,010 PIXEL OF oDlg //Sem manifestação
		
		//======================= Buttons ===========================
			oTBut1 := TButton():New( 255, 245, "Manifestar",oDlg,{|| (lContinue := ValidManif( cCbCpo, @cJustific, aListBox, aMontXml ),if(lContinue,oDlg:End(),(cJustific := "",cJustific := space(255))))},40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
			oTBut2 := TButton():New( 255, 290, "Cancelar",oDlg,{||(lContinue :=.F.,oDlg:End())},40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
		
        
			ACTIVATE MSDIALOG oDlg CENTERED
		
		
			If lContinue
				MsgRun("Aguarde Manifestação","Processando",{|| lEnvOk := MontaXmlManif(cCbCpo,aMontXml,@cRetorno,cJustific)})
			EndIf
		
			If lEnvOk
				Aviso("Envio Manifesto",cRetorno,{"OK"},3)
			EndIF
		Else
			Aviso("Envio Manifesto",STR0440,{"OK"},3)//"Selecione uma ou mais chaves pendentes de manifestação"
		EndIf
		
	Else
		Aviso("SPED",STR0021,{STR0114},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	EndIf
		
Return

/*/{Protheus.doc} AtuDetalhe
Atualiza os dados dos Says ao trocar a seleção no ListBox

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param 	aList, array, Dados da Nota selecionada no ListBox	
@param 	cCNPJEM, character, Cnpj Emitente
@param 	cRazao, character, Razao Social
@param 	cIEemit, character, Ie do emitente
@param 	cDataEmis, character, Data de Emissao da Nota
@param 	cDtAut, character, Data de autorização da Nota
/*/
Static Function AtuDetalhe(aList,cCNPJEM,cRazao,cIEemit,cDataEmis,cDtAut)

	cCNPJEM := 	aList[6]
	cRazao  :=  aList[7]
	cIEemit :=  aList[8]
	cDataEmis:= aList[9]
	cDtAut  :=  aList[10]

Return

/*/{Protheus.doc} MontaXmlManif
Monta xml para transmissão da manifestação

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param cCbCpo, character, Evento Selecionado no listbox
@param aMontXml, array, Dados da nota que deve ser transmitida
@param cRetorno, character, Chaves de acesso das notas transmitidas
@param cJustific, character, Justificativa da Operação não realizada

@Return lRetOk, boolean, Se a transmissão foi concluída ou não		
/*/
Static Function MontaXmlManif(cCbCpo,aMontXml,cRetorno,cJustific)

	Local aRet			:={}

	Local cAmbiente		:= LEFT(MV_PAR10,1)
	Local cXml			:= ""
	Local cTpEvento		:= SubStr(cCbCpo,1,6)
	Local cIdEnt		:= GetIdEnt()
	Local cURL			:= GetMV("MV_SPEDURL")
	Local cChavesMsg	:= ""
	Local cMsgManif		:= ""

	Local lRetOk		:= .T.

	Local nX 			:= 0
	Local nZ 			:= 0

	Private oWs			:= Nil

	Default cJustific 	:= ""

	If ReadyTSS()
		oWs :=WSMANIFESTACAODESTINATARIO():New()
		oWs:cUserToken   := "TOTVS"
		oWs:cIDENT	     := cIdEnt
		oWs:cAMBIENTE	 := LEFT(MV_PAR10,1)
		oWs:cVERSAO      := "1.00"
		oWs:_URL         := AllTrim(cURL)+"/MANIFESTACAODESTINATARIO.apw"
	
		If oWs:CONFIGURARPARAMETROS()
			oWs:OWSCONFIGURARPARAMETROSRESULT:CAMBIENTE := LEFT(MV_PAR10,1)
			cAmbiente		 := oWs:OWSCONFIGURARPARAMETROSRESULT:CAMBIENTE
	
			cXml+='<envEvento>'
			cXml+='<eventos>'
		
			For nX:=1 To Len(aMontXml)
				cXml+='<detEvento>'
				cXml+='<tpEvento>'+cTpEvento+'</tpEvento>'
				cXml+='<chNFe>'+Alltrim(aMontXml[nX][2])+'</chNFe>'
				cXml+='<ambiente>'+cAmbiente+'</ambiente>'
				If '210240' $ cTpEvento .and. !Empty(cJustific)
					cXml+='<xJust>'+Alltrim(cJustific)+'</xJust>'
				EndIf
				cXml+='</detEvento>'
			Next
			cXml+='</eventos>'
			cXml+='</envEvento>'
		
		
			lRetOk:= EnvioManif(cXml,cIdEnt,cUrl,@aRet)
		
			If lRetOk .And. Len(aRet) > 0
				For nZ:=1 to Len(aRet)
					aRet[nZ]:= Substr(aRet[nZ],9,44)
					cChavesMsg += aRet[nZ] + Chr(10) + Chr(13)
				Next
				cMsgManif := STR0441+ Chr(10) + Chr(13)//"Transmissão da Manifestação concluída com sucesso!"
				cMsgManif += cCbCpo + Chr(10) + Chr(13)
				cMsgManif += "Chave(s): "+ Chr(10) + Chr(13)
				cMsgManif += cChavesMsg
				cRetorno := Alltrim(cMsgManif)
			
			EndIf
		
			AtuStatus(aRet,cTpEvento)
				
		Else
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
		EndIF
	Else
		Aviso("SPED",STR0021,{STR0114},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	EndIf
		
Return lRetOk

/*/{Protheus.doc} EnvioManif()
Envia o xml para transmissão da manifestação

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param cXmlReceb, character, String com o XML a ser transmitido
@param cIdEnt, character, Codigo da Entidade
@param cUrl, character, URL
@param aRetorno, array, Retorno do RemessaEvento

@Return lRetOk, boolean, Se a transmissão foi concluída ou não		
/*/
Function RetEnvManif(cXmlReceb,cIdEnt,cUrl,aRetorno,cModel)
Return EnvioManif(cXmlReceb,cIdEnt,cUrl,aRetorno,cModel)

Static Function EnvioManif(cXmlReceb,cIdEnt,cUrl,aRetorno,cModel)

	Local lRetOk		:= .T.

	Default cURL		:= GetMV("MV_SPEDURL")
	Default cIdEnt		:= GetIdEnt()
	Default aRetorno	:= {}
	Default cModel		:= ""

	If ReadyTSS()
	// Chamada do metodo e envio
		oWs:= WsNFeSBra():New()
		oWs:cUserToken	:= "TOTVS"
		oWs:cID_ENT		:= cIdEnt
		oWs:cXML_LOTE	:= cXmlReceb
		oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw"
		If !Empty(cModel)
			oWS:cModelo := cModel
		EndIf
	
		If oWs:RemessaEvento()
			If Type("oWS:oWsRemessaEventoResult:cString") <> "U"
				If Type("oWS:oWsRemessaEventoResult:cString") <> "A"
					aRetorno:={oWS:oWsRemessaEventoResult:cString}
				Else
					aRetorno:=oWS:oWsRemessaEventoResult:cString
				EndIf
			EndIf
		Else
			lRetOk := .F.
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
		Endif
	Else
		Aviso("SPED",STR0021,{STR0114},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	EndIf

Return lRetOk

/*/{Protheus.doc} MonitoraManif
Realiza o monitoramento da Manifestação ao sincronizar os dados.

@author Natalia Sartori
@since 04.07.2012
@version 1.00 

@param aChave, array, Array com as chaves de acesso sincronizadas e gravadas na tabela C00
@param cAmbiente, character, Ambiente (1-Produção,2-Homologação)
@param cIdEnt, character, Codigo da Entidade
@param cUrl, character, URL 

/*/
Static Function MonitoraManif(aChave,cAmbiente,cIdEnt,cUrl)

	Local aMonDoc	:={}
	Local nZ := 0
	Local nY := 0

	Private oWS		:= Nil

	If ReadyTss()
		oWs :=WSMANIFESTACAODESTINATARIO():New()
		oWs:cUserToken   := "TOTVS"
		oWs:cIDENT	     := cIdEnt
		oWs:cAMBIENTE	 := cAmbiente
		oWs:OWSMONDADOS:OWSDOCUMENTOS  := MANIFESTACAODESTINATARIO_ARRAYOFMONDOCUMENTO():New()
		For nY := 1 to Len(aChave)
			aadd(oWs:OWSMONDADOS:OWSDOCUMENTOS:OWSMONDOCUMENTO,MANIFESTACAODESTINATARIO_MONDOCUMENTO():New())
			oWs:OWSMONDADOS:OWSDOCUMENTOS:OWSMONDOCUMENTO[nY]:CCHAVE := aChave[nY]
		Next
		oWs:_URL         := AllTrim(cURL)+"/MANIFESTACAODESTINATARIO.apw"
	
		If oWs:MONITORARDOCUMENTOS()
			If Type ("oWs:OWSMONITORARDOCUMENTOSRESULT:OWSDOCUMENTOS:OWSMONDOCUMENTORET") <> "U"
				If Type ("oWs:OWSMONITORARDOCUMENTOSRESULT:OWSDOCUMENTOS:OWSMONDOCUMENTORET") == "A"
					aMonDoc := oWs:OWSMONITORARDOCUMENTOSRESULT:OWSDOCUMENTOS:OWSMONDOCUMENTORET
				Else
					aMonDoc := {oWs:OWSMONITORARDOCUMENTOSRESULT:OWSDOCUMENTOS:OWSMONDOCUMENTORET}
				EndIf
			EndIF
			For nZ :=1 to Len(aMonDoc)
				If Type(aMonDoc[nZ]:CCHAVE) <> "U"
					cChave := aMonDoc[nZ]:CCHAVE
					C00->(DbsetOrder(1))
					If C00->(DbSeek( xFilial("C00") + cChave))
						RecLock("C00",.F.)
						C00->C00_CNPJEM     := Iif(!Empty(Alltrim(aMonDoc[nZ]:CEMITENTECNPJ)),Alltrim(aMonDoc[nZ]:CEMITENTECNPJ),Alltrim(aMonDoc[nZ]:CEMITENTECPF))
						C00->C00_IEEMIT		:= AllTrim(aMonDoc[nZ]:CEMITENTEIE)
						C00->C00_NOEMIT     := Alltrim(aMonDoc[nZ]:CEMITENTENOME)
						C00->C00_STATUS     := aMonDoc[nZ]:CSITUACAOCONFIRMACAO
						C00->C00_SITDOC     := aMonDoc[nZ]:CSITUACAO
						C00->C00_DESRES     := Alltrim(aMonDoc[nZ]:CRESPOSTADESCRICAO)
						C00->C00_CODRET		:= aMonDoc[nZ]:CRESPOSTASTATUS
						C00->C00_DTEMI  	:= StoD(StrTran(aMonDoc[nZ]:CDATAEMISSAO,"-",""))
						C00->C00_DTREC      := StoD(StrTran(aMonDoc[nZ]:CDATAAUTORIZACAO,"-",""))
						C00->C00_VLDOC		:= aMonDoc[nZ]:NVALORTOTAL
						C00->(MsUnLock())
					EndIf
				EndIf
			Next
		Else
			Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{"OK"},3)
		EndIf
	Else
		Aviso("SPED",STR0021,{STR0114},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
	EndIf

	oWs := Nil
	DelClassIntf()

Return

/*/{Protheus.doc} MontaMonitor
Montagem da Dialog 'Monitorar'

@author Natalia Sartori
@since 04.07.2012
@version 1.00

/*/
Function MontaMonitor()

Local aPerg		:= {}
Local aChaves	:= {}
Local aListBox 	:= {}
Local aSize		:= MsAdvSize()
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Local aArea		:= GetArea()
Local aCodEve	:= {}
Local cParManif := oFilial:Get("EMPRESA")+oFilial:Get("FILIAL")+"MonitManif"
Local cWhere	:= ""
Local cAliasTemp:= GetNextAlias()
Local cChvIni
Local cChvFin
Local cCodEve

Local oWS
Local oDlg
Local oListBox
Local oBtn1
Local oBtn2
Local oBtn3
Local oBtn4

aadd(aCodEve,STR0419)//"210200 - Confirmação da Operação"
aadd(aCodEve,STR0420)//"210210 - Ciência da Operação"
aadd(aCodEve,STR0421)//"210220 - Desconhecimento da Operação"
aadd(aCodEve,STR0422)//"210240 - Operação não Realizada"

aadd(aPerg,{1,STR0010,Space(Len(SF2->F2_SERIE)),"",".T.","",".T.",30,.F.})	//"Serie da Nota Fiscal"
aadd(aPerg,{1,STR0011,Space(Len(SF2->F2_DOC)),"",,"",".T.",30,.F.})	//"Nota fiscal inicial"
aadd(aPerg,{1,STR0012,Space(Len(SF2->F2_DOC)),"",,"",".T.",30,.F.}) 	//"Nota fiscal final"
aadd(aPerg,{2,"Codigo do Evento",1,aCodEve,115,".T.",.F.,".T."})  //Código do Evento

If ReadyTSS()
	If ShowParams(aPerg,cParManif,"Monitor Manifestação")

		If ValType(MV_PAR04) == "N"
			MV_PAR04 := aCodEve[MV_PAR04]
		EndIf
	
		cCodEve	:= SubStr(MV_PAR04,1,6)
	
		XSELECT	#MIN(C00_CHVNFE), #MAX(C00_CHVNFE) ;
			FROM (TAB C00 WHERE C00_FILIAL == ?xFilial("C00")? ;
			.AND. C00_NUMNFE >= ?MV_PAR02? .AND. C00_NUMNFE <= ?MV_PAR03? ;
			.AND. C00_SERNFE == ?MV_PAR01? ;
			ORDER 1) ;
			PROC (cChvIni := aLine[1], cChvFin := aLine[2])
				
		If Empty(cChvIni)
			MsgInfo(STR0398)//"Nenhum registro à monitorar "
		Else
			aListBox:= MonitEven(cChvIni,cChvFin,cCodEve)
		
			If !Empty(aListBox)
				AAdd( aObjects, { 100, 100, .t., .t. } )
				AAdd( aObjects, { 100, 015, .t., .f. } )
				aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
				aPosObj := MsObjSize( aInfo, aObjects )
			
				DEFINE FONT oBold BOLD
				DEFINE MSDIALOG oDlg TITLE "Monitoramento da Manifestação" From aSize[7],0 to aSize[6],aSize[5] OF oMainWnd PIXEL
			                                                                                         //607,365
				@aPosObj[1,1],aPosObj[1,2] LISTBOX oListBox 	FIELDS HEADER "","Protocolo","ID","Ambiente","Mensagem" ;
					SIZE aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1] PIXEL
				oListBox:SetArray(aListBox)
				oListBox:bLine:={||	{	aListBox[oListBox:nAt][01],;
					Alltrim(aListBox[oListBox:nAt][02]),;
					Alltrim(aListBox[oListBox:nAt][03]),;
					Alltrim(aListBox[oListBox:nAt][04]),;
					Alltrim(aListBox[oListBox:nAt][06])}}
	
				@ aPosObj[2,1],aPosObj[2,4]-080 BUTTON oBtn1 PROMPT STR0118		ACTION (aListBox := MonitEven(cChvIni,cChvFin,cCodEve),oListBox:nAt := 1,IIF(Empty(aListBox),oDlg:End(),oListBox:Refresh())) OF oDlg PIXEL SIZE 035,011 //"Refresh"
				@ aPosObj[2,1],aPosObj[2,4]-040 BUTTON oBtn2 PROMPT STR0294		ACTION oDlg:End() OF oDlg PIXEL SIZE 035,011 //Sair
				@ aPosObj[2,1],aPosObj[2,4]-120 BUTTON oBtn3 PROMPT "Legenda"	ACTION btLegMonit() OF oDlg PIXEL SIZE 035,011
				@ aPosObj[2,1],aPosObj[2,4]-160 BUTTON oBtn4 PROMPT "Vis. XML"	ACTION btVisuXml(Alltrim(aListBox[oListBox:nAt][03])) OF oDlg PIXEL SIZE 035,011
			
				ACTIVATE MSDIALOG oDLg CENTERED
		
			EndIf
		EndIf
	EndIf
Else
	Aviso("SPED",STR0021,{STR0114},3) //"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf
		
Return

/*/{Protheus.doc} MonitEven
Realiza o monitoramento do Evento

@author Natalia Sartori
@since 04.07.2012
@version 1.00 

@param cChvIni, character, Chave inicial a ser monitorada
@param cChvFin, character, Chave final a ser monitorada		    
@param cCodEve, character, Codigo de Evento utilizado na busca

@return array, Retorna o resultado da solicitação 
/*/
Function RetMonEven(cChvIni,cChvFin,cCodEve,cModelo)
Return  MonitEven(cChvIni,cChvFin,cCodEve,cModelo)

Static Function MonitEven(cChvIni,cChvFin,cCodEve,cModelo)

Local aArea			:= GetArea()
Local aListBox		:= {}

Local oOk			:= LoadBitMap(GetResources(), "ENABLE")
Local oNo			:= LoadBitMap(GetResources(), "DISABLE")

Local cURL     		:= GetMV("MV_SPEDURL")
Local cOpcUpd		:= ""
Local cIdEnt		:= GetIdEnt()

Local nX			:= 0

Local lOk      		:= .T.

Private oXmlCCe
Private oDados
Private oWS			:= Nil

Default cModelo 	:= ""
If ReadyTss()

// Executa o metodo NfeRetornaEvento()
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN	:= "TOTVS"
	oWS:cID_ENT		:= cIdEnt
	oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw"
	If cModelo == '58' //Mdfe
		oWS:nLOTE_INICIAL	:= 0
		oWS:nLOTE_FINAL		:= 999999999999999
	EndIf
	oWS:cEVENTO			:= cCodEve
	oWS:cCHVINICIAL		:= cChvIni
	oWS:cCHVFINAL		:= cChvFin
	lOk:=oWS:NFEMONITORLOTEEVENTO()

	If lOk

	// Tratamento do retorno do evento
		If Type("oWS:oWsNfemonitorLoteEventoResult:OWSNfeMonitorEvento") <> "U"
		
			If Valtype(oWS:oWsNfemonitorLoteEventoResult:OWSNfeMonitorEvento) <> "A"
				aMonitor := {oWS:oWsNfemonitorLoteEventoResult:OWSNfeMonitorEvento}
			Else
				aMonitor := oWS:oWsNfemonitorLoteEventoResult:OWSNfeMonitorEvento
			EndIF

			For nX:=1 To Len(aMonitor)
				AADD( aListBox, {	If(aMonitor[nX]:nStatus <> 6 .And. aMonitor[nX]:nStatus <> 7 ,oNo,oOk),;
					If(aMonitor[nX]:nProtocolo <> 0 ,Alltrim(Str(aMonitor[nX]:nProtocolo)),""),;
					aMonitor[nX]:cId_Evento,;
					Alltrim(Str(aMonitor[nX]:nAmbiente)),;
					Alltrim(Str(aMonitor[nX]:nStatus)),;
					If(!Empty(aMonitor[nX]:cCMotEven),Alltrim(aMonitor[nX]:cCMotEven),Alltrim(aMonitor[nX]:cMensagem)) })
			//Atualizacao do Status do registro de saida
				cOpcUpd := "0"
				If aListBox[nX][5]	== "3" .Or. aListBox[nX][5] == "5"
					cOpcUpd :=	"4"  //Evento rejeitado +msg rejeiçao
				ElseIf aListBox[nX][5] == "6"
					cOpcUpd := "3"  //Evento vinculado com sucesso
				ElseIf aListBox[nX][5] == "1"
					cOpcUpd := "2"  //Envio de Evento realizado - Aguardando processamento
				EndIF

				cChave:= Substr(aMonitor[nX]:cId_Evento,9,44)
				C00->(DbSetOrder(1))
				If C00->(DBSEEK(xFilial("C00")+cChave))
					RecLock("C00")
					C00->C00_CODEVE := cOpcUpd
					MsUnlock()
				EndIf

			/*If cModelo <> '58' //MDFe
				C00->(DbSetOrder(1))
				If C00->(DBSEEK(xFilial("C00")+cChave))
					RecLock("C00")
					C00->C00_CODEVE := cOpcUpd  
					MsUnlock()
				EndIf
			Else	
				If cCodEve == '110112'
					DTX->(DbSetOrder(7))
					If DTX->(DbSeek(xFilial("DTX")+cFilAnt+AllTrim(cChave)))
						RecLock("DTX")
						DTX->DTX_CODEVE := cOpcUpd  
						MsUnlock()
					EndIf
				Else
					DYN->(DbSetOrder(2))
					If DYN->(DbSeek(xFilial("DYN")+cFilAnt+AllTrim(cChave)))
						RecLock("DYN")
						DYN->DYN_CODEVE := cOpcUpd  
						MsUnlock()
					EndIf							
				EndIf
			EndIf	*/
			Next
			RestArea(aArea)
		Else
			Aviso("SPED",STR0106,{STR0114})
		EndIF
		
	Else
		Aviso("SPED",IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)),{STR0114},3)
	EndIf

Else
	Aviso("SPED",STR0021,{STR0114},3)	//"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf

Return aListBox

/*/{Protheus.doc} AtuStatus()
Atualiza o Status da Manifestação de acordo com o Tipo de Evento

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param aRet, array, Chaves de acesso das notas transmitidas
@param cTpEvento, character, Tipo do Evento em que a nota foi transmitida
	
/*/
Static Function AtuStatus(aRet,cTpEvento)

Local aAreas	:= {}

Local cStat		:= "0"
Local nX		:= 0

If cTpEvento $ '210200'
	cStat:= "1"  //Confirmada operação
ElseIf cTpEvento $ '210220'
	cStat:= "2"  //Desconhecimento da Operação
ElseIf cTpEvento $ '210240'
	cStat:= "3"  //Operação não Realizada
ElseIf cTpEvento $ '210210'
	cStat:= "4"  //Ciência da operação
EndIf

If Len(aRet) > 0
	aAreas := GetArea()
	For nX:=1 to Len(aRet)
		C00->(DbSetOrder(1))
		If C00->(DBSEEK(xFilial("C00")+aRet[nX]))
			RecLock("C00")
			C00->C00_STATUS := cStat
			C00->C00_CODEVE := "2"
			MsUnlock()
		EndIf
	Next
	RestArea(aAreas)
EndIf

Return

/*/{Protheus.doc} RetSitDoc()
Retorna a descrição do tipo da NF para mostrar a descrição na MarkBrowse
Coluna (Sit.Nfe)

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param cSitDoc, character, Codigo da Situação da NF(C00_SITDOC)

@return character, Retorna a descrição do tipo da Nota
	
/*/
Static Function RetSitDoc(cSitDoc)

Local cDescSit	:= ""

If !Empty(cSitDoc)
	If Alltrim(cSitDoc) $ "1"
		cDescSit	:= STR0442  //"Uso autorizado da NFe"
	ElseIf Alltrim(cSitDoc) $ "2"
		cDescSit	:= STR0443	//"Uso denegado"
	ElseIf Alltrim(cSitDoc) $ "3"
		cDescSit	:= STR0444	//"NFe cancelada"
	EndIf
EndIf

Return cDescSit

/*/{Protheus.doc} RetSitEve()
Retorna a descrição do processamento do Evento
Coluna (Sit.Evento)

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param cCodEve, character, Codigo do Evento(C00_CODEVE)

@return chacter, Retorna a descrição do Codigo do evento
	
/*/
Static Function RetSitEve(cCodEve)

Local cDescEve	:= ""

If !Empty(cCodEve)
	If Alltrim(cCodEve) $ "1"
		cDescEve	:=	STR0445//"Envio de Evento não realizado"
	ElseIf Alltrim(cCodEve) $ "2"
		cDescEve	:=	STR0446//"Envio de Evento realizado - Aguardando processamento"
	ElseIf Alltrim(cCodEve) $ "3"
		cDescEve	:=	STR0447//"Evento vinculado com sucesso"
	ElseIf Alltrim(cCodEve) $ "4"
		cDescEve	:=	STR0448//"Evento rejeitado - Verifique o monitor para saber os motivos"
	EndIf
EndIf

Return cDescEve

/*/{Protheus.doc} btLegMonit()
Legenda dos eventos no menu 'Monitorar'

@author Natalia Sartori
@since 04.07.2012
@version 1.00
/*/
Function RetLegMon()
Return btLegMonit()

Static Function btLegMonit()

Local aLegenda:= {}

AADD(aLegenda, {"ENABLE"		,STR0447})//"Evento vinculado com sucesso"
AADD(aLegenda, {"DISABLE"		,STR0449})//"Evento não vinculado"

BrwLegenda(cCadastro,STR0117,aLegenda)

Return

/*/{Protheus.doc} btVisuXml()
Visualização do xml do evento no menu Monitorar

@author Natalia Sartori
@since 04.07.2012
@version 1.00 

@param cIdEvento, character, ID do Evento
/*/
Function RetVisuXml(cIdEvento)
Return btVisuXml(cIdEvento)

Static Function btVisuXml(cIdEvento)

Local cURL     		:= GetMV("MV_SPEDURL")
Local cIdEnt		:= GetIdEnt()

Local lOk      		:= .T.

Local oWS			:= Nil

If ReadyTSS()
// Executa o metodo NfeRetornaEvento()
	oWS:= WSNFeSBRA():New()
	oWS:cUSERTOKEN	:= "TOTVS"
	oWS:cID_ENT		:= cIdEnt
	oWS:_URL		:= AllTrim(cURL)+"/NFeSBRA.apw"
	oWS:cID_EVENTO	:= cIdEvento
	lOk:=oWS:NFERETORNAEVENTO()

	If lOk
		If ValType(oWS:oWsNfeRetornaEventoResult:oWsNfeRetornaEvento) <> "U" .and. Len(oWS:oWsNfeRetornaEventoResult:oWsNfeRetornaEvento) > 0
			If !Empty(oWS:oWsNfeRetornaEventoResult:oWsNfeRetornaEvento[1]:CXML_SIG)
				Aviso("Xml do Evento",DecodeUtf8(oWS:oWsNfeRetornaEventoResult:oWsNfeRetornaEvento[1]:CXML_SIG),{STR0114},3)
			Else
				Aviso("Xml do Evento","Xml ainda não gerado",{STR0114},3)
			EndIf
		EndIf
	EndIf
Else
	Aviso("SPED",STR0021,{STR0114},3)	//"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf
	
Return

/*/{Protheus.doc} BaixaZip()
Montagem da Dialog 'Exportar Zip'

@author Natalia Sartori
@since 04.07.2012
@version 1.00

/*/
Function BaixaZip()

Local aArea		:= GetArea()
Local aPerg		:= {}
Local aChaves	:= {}
Local aXmlRet	:= {}

Local cPaExpXml	:= oFilial:Get("EMPRESA")+oFilial:Get("FILIAL")+"BxXml"
Local cWhere	:= ""
Local cAliasTemp:= GetNextAlias()
Local cURL		:= GetMV("MV_SPEDURL")
Local cIdEnt	:= GetIdEnt()
Local cAmbiente	:= LEFT(MV_PAR10,1)
Local cAviso	:= ""
Local cHelp		:= ""

Local lRet		:= .F.

Local nX		:= 0
Local nY		:= 0
Local nZ		:= 0
Local nW		:= 0
Local nXAux		:= 0
Local nQtdChv	:= 0

Private oRet

If ReadyTss()
	aadd(aPerg,{1,STR0010,Space(Len(SF2->F2_SERIE)),"",".T.","",".T.",30,.F.})	//"Serie da Nota Fiscal"
	aadd(aPerg,{1,STR0011,Space(Len(SF2->F2_DOC)),"",,"",".T.",30,.F.})	//"Nota fiscal inicial"
	aadd(aPerg,{1,STR0012,Space(Len(SF2->F2_DOC)),"",,"",".T.",30,.F.}) 	//"Nota fiscal final"
	aadd(aPerg,{6,STR0119,Space(250),"",".T.","!Empty(mv_par04)",80,.T.," |*.","c:\",,,,GETF_RETDIRECTORY}) //"Diretório de destino"

	MsgInfo(STR0450)//"Serão consideradas apenas as notas com status 'Confirmada Operação e 'Ciência da Operação'"

	If ShowParams(aPerg,cPaExpXml,"Exportar")
		aChaves := XSELECT #(C00_CHVNFE) ;
			FROM (TAB C00 ALIAS TMP ;
			WHERE C00_FILIAL == ?xFilial("C00")? ;
			.And. C00_NUMNFE >= ?MV_PAR02? .And. C00_NUMNFE <= ?MV_PAR03? ;
			.And. C00_SERNFE == ?MV_PAR01? ;
			.And. (C00_STATUS == '1' .Or. C00_STATUS == '4'))
				
		If Len(aChaves) == 0
			Aviso("Baixar ZIP",STR0451,{STR0114},3)//"As notas selecionadas não foram localizadas. Verifique os parâmetros de busca."
		Else
			oWs :=WSMANIFESTACAODESTINATARIO():New()
			oWs:cUserToken   := "TOTVS"
			oWs:cIDENT	     := cIdEnt
			oWs:cAMBIENTE	 := LEFT(MV_PAR10,1)
			oWs:cVERSAO      := "1.00"
			oWs:_URL         := AllTrim(cURL)+"/MANIFESTACAODESTINATARIO.apw"
			oWs:CONFIGURARPARAMETROS()
			oWs:OWSCONFIGURARPARAMETROSRESULT:CAMBIENTE := LEFT(MV_PAR10,1)
			cAmbiente		 := oWs:OWSCONFIGURARPARAMETROSRESULT:CAMBIENTE
		
			oWs:cUserToken   := "TOTVS"
			oWs:cIDENT	     := cIdEnt
			oWs:cAMBIENTE	 := cAmbiente
		
			oWs:_URL         := AllTrim(cURL)+"/MANIFESTACAODESTINATARIO.apw"
		
			cAviso := "Arquivos gerados: "+ CRLF + CRLF + "Série  Número" + CRLF
		
			While nQtdChv < Len(aChaves)
		
				oWs:oWSDOCUMENTOS:oWSDOCUMENTO  := MANIFESTACAODESTINATARIO_ARRAYOFBAIXARDOCUMENTO():New()
			
				If (Len(aChaves) - nQtdChv) < 5
					nXAux := 1
					For nX:= nQtdChv+1 to Len(aChaves)
						aadd(oWs:oWSDOCUMENTOS:oWSDOCUMENTO:oWSBAIXARDOCUMENTO,MANIFESTACAODESTINATARIO_BAIXARDOCUMENTO():New())
						oWs:oWSDOCUMENTOS:oWSDOCUMENTO:oWSBAIXARDOCUMENTO[nXAux]:CCHAVE := aChaves[nX]
						nXAux++
						nQtdChv++
					Next nX
					If oWs:BAIXARXMLDOCUMENTOS()
						If Type ("oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET") <> "U"
							If Type ("oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET") == "A"
								aXmlRet := oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET
							Else
								aXmlRet := {oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET}
							EndIf
						EndIF
					
						Processa({|| lRet := VerifProces(oRet,aXmlRet,aPerg,@cAviso)},"Processando","Aguarde, exportando arquivos",.T.)
					
					EndIf
				Else
					For nY:= 1 to 5
						aadd(oWs:oWSDOCUMENTOS:oWSDOCUMENTO:oWSBAIXARDOCUMENTO,MANIFESTACAODESTINATARIO_BAIXARDOCUMENTO():New())
						oWs:oWSDOCUMENTOS:oWSDOCUMENTO:oWSBAIXARDOCUMENTO[nY]:CCHAVE := aChaves[nY+nQtdChv]
					Next nY
					nQtdChv := nQtdChv + 5
		    	
					If oWs:BAIXARXMLDOCUMENTOS()
						If Type ("oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET") <> "U"
							If Type ("oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET") == "A"
								aXmlRet := oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET
							Else
								aXmlRet := {oWs:OWSBAIXARXMLDOCUMENTOSRESULT:OWSDOCUMENTORET:OWSBAIXARDOCUMENTORET}
							EndIf
						EndIF
						Processa({|| lRet := VerifProces(oRet,aXmlRet,aPerg,@cAviso)},"Processando","Aguarde, exportando arquivos",.T.)
					EndIf
				EndIf
			EndDo
			If lRet
				Aviso("Baixar ZIP",cAviso,{STR0114},3)
			Else
				cHelp := STR0452//"Não existem arquivos para serem exportados."
				Aviso("Baixar ZIP",cHelp,{STR0114},3)
			EndIF
		EndIf
	EndIf
Else
	Aviso("SPED",STR0021,{STR0114},3)	//"Execute o módulo de configuração do serviço, antes de utilizar esta opção!!!"
EndIf
 
Return

/*/{Protheus.doc} getColorStat
Atualiza cor da legenda do listbox no menu 'manifestar'

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param cStatus, character, Status da Manifestaçao (C00_STATUS)	

@return	object, Cor da legenda no listbox		
/*/
Static function getColorStat( cStatus )

Local oAzul    := LoadBitmap( GetResources(), "BR_AZUL" )
Local oBranco  := LoadBitmap( GetResources(), "BR_BRANCO" )
Local oCinza   := LoadBitmap( GetResources(), "BR_CINZA" )
Local oVerde   := LoadBitmap( GetResources(), "BR_VERDE" )
Local oVermelho:= LoadBitmap( GetResources(), "BR_VERMELHO" )
Local oClrRet

If ( cStatus == "0" )
	oClrRet := oBranco
Elseif ( cStatus == "1" )
	oClrRet := oVerde
Elseif ( cStatus == "2" )
	oClrRet := oCinza
Elseif ( cStatus == "3" )
	oClrRet := oVermelho
Elseif ( cStatus == "4" )
	oClrRet := oAzul
endif

return oClrRet

/*/{Protheus.doc} ValidManif
Função de validação do botão Manifestar, para continuar ou não o 
processamento

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param cOpcEve, character, Opção da manifestação	
@param cJustific, character, Justificativa do Operação não realizada
@param aListBox, character, Array com todas as notas do listbox
@param aMontXml, character, Array com as notas selecionadas no listbox
	
@return	boolean, Continua ou não o processamento da manifestação		
/*/
Static Function ValidManif( cOpcEve, cJustific, aListBox, aMontXml, lValid )

Local aProcessa := {}

Local lContinua	:= .T.
Local lCiencia	:= .F.

Local nOpcJust	:= 2
Local nX		:= 0
Local nCount	:= 0

Default lValid	:= .T.

If lValid
	For nX:=1 to Len(aListBox)
		If aListBox[nX][11]
			aadd(aMontXml,aListBox[nX])
		else
			nCount++
		EndIf
	Next

	If ( nCount == len(aListBox) )
		msgInfo(STR0453)//"Para manifestar deve ser selecionada ao menos uma nota."
	return .F.
	endif
EndIf
If ( cOpcEve $ "210240 - Operação não Realizada" )

	cJustific := ""
	nOpcJust := Aviso("Manifesto - Justificativa de Op. não realizada",@cJustific,{"Confirma","Cancela"},3,,,,.T.)

	cJustific := allTrim(cJustific)

	If( ( nOpcJust == 1 .and. ( len(cJustific) <= 15 .or. empty(cJustific) ) ) )
		msgInfo("A justificativa para "+cOpcEve+" deve ser preenchida com mais de 15 caracteres.")
		lContinua := ValidManif( cOpcEve, @cJustific,aListBox,aMontXml,.F.)
	Elseif ( nOpcJust == 2 )
		lContinua	:= .F.
		aMontXml	:= {}
	Endif

Elseif ( cOpcEve $ "210210 - Ciência da Operação" )

	For nX := 1 to Len(aMontXml)

		If !(Alltrim(aMontXml[nX][12]) == "4" .and. Alltrim(aMontXml[nX][13]) == "3")
			aAdd(aProcessa,aMontXml[nX])
		else
			lCiencia := .T.
		EndIf
	
	Next

	If ( lCiencia )
		If ( empty(aProcessa) )
			msgInfo("As notas selecionadas já foram manifestadas com a opção:"+CRLF+cOpcEve+CRLF+"Selecione outras notas")
			lContinua := .F.
		Else
			If MsgYesNo("Existem notas selecionadas que já foram manifestadas com a opção:"+CRLF+cOpcEve+CRLF+CRLF+"Deseja ignorá-las na transmissão?"+CRLF+CRLF+;
					"IMPORTANTE"+CRLF+;
					"Ao selecionar a opção 'Não', nenhuma manifestação será transmitida!")
		
				lContinua := .T.
			Else
				lContinua := .F.
				aMontXml  := {}
			Endif
		Endif
	Endif
	
	If ( lContinua )
		aMontXml  := aclone(aProcessa)
	Endif

Endif

Return lContinua

/*/{Protheus.doc} VerifProces

Função auxiliar para o processamento da exportação do arquivo zip

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param oRet, aXmlRet, aParam, cAviso 

@return lRet - Se o arquivo foi gerado ou não
/*/
Static Function VerifProces(oRet,aXmlRet,aParam,cAviso)

Local nZ 		:= 0
Local lRet 		:= .F.

ProcRegua(Len(aXmlRet))

For nZ:=1 to Len(aXmlRet)
	IncProc()
	oRet := aXmlRet[nZ]
	lRet := GeraArq(Alltrim(aParam[04,3]),oRet)
	If lRet
		cAviso += SubStr(oRet:CCHAVE,23,3)+ "    "+SubStr(oRet:CCHAVE,26,9) + CRLF
	EndIf
Next

Return(lRet)

/*/{Protheus.doc} GeraArq() 

Função que exporta os arquivos conforme o retorno do método

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param cDest, character, Destino do arquivo a ser salvo
@param oRetorno, object, Retorno do metodo com o resultado da solicitação
       
@return boolean, Arquivo gerado ou não       
/*/
Static Function GeraArq(cDest,oRetorno)

Local cDestino 	:= ""
Local cDrive   	:= ""
Local cNfeProt  := ""
Local cNfe		:= ""
Local cNfeProc	:= ""
Local cChave	:= ""
Local cNfeProtzi:= ""
Local cNfeZip	:= ""
Local cNfeProcZi:= ""

Local lRet		:= .F.

Local nHandle	:= 0

oRet := oRetorno

SplitPath(cDest,@cDrive,@cDestino,"","")
cDestino := cDrive+cDestino


If Type ("oRet:CCHAVE") <> "U" .and. !Empty(oRet:CCHAVE)
	cChave	:= oRet:CCHAVE
EndIf
If Type ("oRet:CCHVSTATUS") <> "U" .and. (!Empty(oRet:CCHVSTATUS) .and. ('140' $ oRet:CCHVSTATUS .or. '656' $ oRet:CCHVSTATUS))   //140: Download disponibilizado - 656:Consumo indevido (tras dos campos da SPED156)
	If Type ("oRet:CNFEPROTZIP") <> "U" .and. !Empty(oRet:CNFEPROTZIP)
		cNfeProtZi	:= oRet:CNFEPROTZIP
	EndIf
	If Type ("oRet:CNFEZIP") <> "U" .and. !Empty(oRet:CNFEZIP)
		cNfeZip	:= oRet:CNFEZIP
	EndIf
	If Type ("oRet:CNFEPROCZIP") <> "U" .and. !Empty(oRet:CNFEPROCZIP)
		cNfeProcZi	:= oRet:CNFEPROCZIP
	EndIf
EndIf

If !Empty(cChave)

	If !Empty(cNfeProtZi) .AND. !'<protNFe' $ cNfeProtZi
		cNfeProt := Decode64(cNfeProtZi)
		cNfeProt := Decode64(cNfeProtZi)
		nHandle  := FCreate(cDestino+cChave+"-"+"protNFe.zip")
		If nHandle > 0
			FWrite ( nHandle, cNfeProt)
			FClose(nHandle)
			lRet	:= .T.
		EndIf
	EndIf
	/*Inserido este If pois para os Estados diferentes de RS,o retorno não vem zipado e não é necessário dar o decode64*/
	If '<protNFe' $ cNfeProtZi
		nHandle  := FCreate(cDestino+cChave+"-"+"protNFe.xml")
		If nHandle > 0
			FWrite ( nHandle, cNfeProtZi)
			FClose(nHandle)
			lRet	:= .T.
		EndIf
	EndIf

	If !Empty(cNfeZip) .AND. !'<NFe' $ cNfeZip
		cNfe := Decode64(cNfeZip)
		cNfe := Decode64(cNfeZip)
		nHandle  := FCreate(cDestino+cChave+"-"+"NFeZip.zip")
		If nHandle > 0
			FWrite ( nHandle, cNfe)
			FClose(nHandle)
			lRet	:= .T.
		EndIf
	EndIf
	/*Inserido este If pois para os Estados diferentes de RS,o retorno não vem zipado e não é necessário dar o decode64*/
	If '<NFe' $ cNfeZip
		nHandle  := FCreate(cDestino+cChave+"-"+"XmlNFe.xml")
		If nHandle > 0
			FWrite ( nHandle, cNfeZip)
			FClose(nHandle)
			lRet	:= .T.
		EndIf
	EndIf
	If !Empty(cNfeProcZi)
		cNfeProc := Decode64(cNfeProcZi)
		cNfeProc := Decode64(cNfeProcZi)
		nHandle  := FCreate(cDestino+cChave+"-"+"procNFe.zip")
		If nHandle > 0
			FWrite ( nHandle, cNfeProc)
			FClose(nHandle)
			lRet	:= .T.
		EndIf
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} ValidAPerg() 

Função que valida a máscara das perguntas do filtro

@author Natalia Sartori
@since 04.07.2012
@version 1.00

@param cPerg, character, Pergunta do parambox

@return boolean, Libera o cursor para o proximo campo      
/*/
Function ValidAPerg(cPerg)

Local lRet := .F.

If cPerg == "Cnpj"
	If Len(Alltrim(MV_PAR01)) == 14 .or. Empty(MV_PAR01)
		lRet := .T.
	EndIf
Elseif cPerg == "Cpf"
	If Len(Alltrim(MV_PAR02)) == 11 .or. Empty(MV_PAR02)
		lRet := .T.
	EndIf
ElseIf cPerg == "Ano"
	If len(Alltrim(MV_PAR08)) == 4 .or. Empty(MV_PAR08)
		lRet := .T.
	EndIf
EndIf

Return lRet
