#Include "Protheus.ch"
#Include "FwMvcDef.CH"
#include "TafDiag.ch"
#include "APWIZARD.CH"

#Define _CRLF	Chr(13) + Chr(10)

//------------------------------------------------------------------------------------------------
/*{Protheus.doc} TafDiag 

Diagnóstico do TAF para demonstrar aos usuários os possíveis problemas de ambiente, facilitando a 
identificação e correção dos problemas

@Author  Rodrigo Aguilar
@Since   03/04/2018
@Version 2.0  

@Return ( Nil )
*/  
//--------------------------------------------------------------------------------------------------
Function TafDiag()

	Local cVerWeb := GetRemoteType(@cVerWeb)
	Local aSizeMain	:= FWGetDialogSize( oMainWnd )
	
	If cVerWeb ==  5 // WebAPP
		MsgAlert( "Esta funcionalidade não pode ser acessada através do SmartClient Web devido a questões de segurança do ambiente.")
		Return()

	Else
		// Controle para tamanho de tela
		If aSizeMain[4] < 1260
			MsgAlert( "Para correto funcionamento desta ferramenta a resolução minima do monitor deve ser 1280 x 768. Algumas informações podem não ser apresentadas corretamente!")
		EndIf
			
		dbSelectArea('C1E')
		C1E->( dbSetOrder(3))
		If C1E->( mSSeek(xfilial('C1E')+cFilAnt))
			If C1E->C1E_MATRIZ
				MsgRun( "Realizando a análise do ambiente.... Aguarde...", "Diagnóstico do TAF", {|| MontaTela() } )
			Else
				MsgAlert("Esta funcionalidade somente pode ser acessada pela filial indicada como matriz no cadastro de complemento de empresas")
			EndIf
		Else
			MsgAlert("Esta funcionalidade somente pode ser acessada pela filial indicada como matriz no cadastro de complemento de empresas")
		EndIf
	EndIf
Return

//--------------------------------------------------------------------------------------------------
/*{Protheus.doc} MontaTela 

Monta a tela de exibição do diagnóstico realizado

@Author  Rodrigo Aguilar
@Since   03/04/2018
@Version 1.0  

@Return ( Nil )
*/  
//--------------------------------------------------------------------------------------------------
Static Function MontaTela()

	Local oDlg, oLayer, oBrowse	:= Nil

	Local oHabilitado   := LoadBitmap( GetResources(), 'br_verde'    )
	Local oNHabilitado  := LoadBitmap( GetResources(), 'br_vermelho' )
	Local oCheck        := LoadBitmap( GetResources(), 'br_amarelo'  )

	Local oFontNeg  := TFont():New( 'Arial', , -12, , .T. )
	Local oFont   	:= TFont():New( 'Arial', , -13, , .F. )

	Local aSizeMain	:= FWGetDialogSize( oMainWnd )
	Local aButtons  := {}

	//----------------------------------------------------
	//Monta os botões que existirão na tela de diagnóstico
	//----------------------------------------------------
	Aadd( aButtons, { "Gerar Extrato (.ZIP)",  			{|| Processa( {|| TafWizard(Nil,5) }, "Aguarde!", "Inicio do Processamento...")},"Gerar Extrato (.ZIP)","Gerar Extrato (.ZIP)", {|| .T.}} )
	Aadd( aButtons, { "Abrir Log do TAF", 				{|| TafGeraLog( "TAF" ) }, "Abrir Log do TAF", "Abrir Log do TAF" , { || .T. } } )
	Aadd( aButtons, { "Abrir Log do WS",  				{|| TafGeraLog( "WS" )  }, "Abrir Log do WS", "Abrir Log do WS" , { || .T. } } )
	Aadd( aButtons, { "Lista de Fontes",  				{|| MsgRun( "Realizando a análise do repositório de dados.... Aguarde...", "Listagem de Fontes do TAF", {|| TafListaFontes(.F.) } ) }, "Lista de Fontes", "Lista de Fontes" , {|| .T.}} )
	Aadd( aButtons, { "Valida Campo Filial",		 	{|| Processa( {|| TafCheckFil(.F.) }, "Aguarde!", "Inicio do Processamento...")},"Valida Campo Filial","Valida Campo Filial", {|| .T.}} )
	Aadd( aButtons, { "Valida Relac. Tabelas",  		{|| Processa( {|| TafTabValid(1,.F.) }, "Aguarde!", "Inicio do Processamento...")},"Valida Relac. Tabelas","Valida Relac. Tabelas", {|| .T.}} )
	Aadd( aButtons, { "Lista Tabelas dos Cadastros",  	{|| Processa( {|| TafTabValid(2,.F.) }, "Aguarde!", "Inicio do Processamento...")},"Lista Tabelas dos Cadastros","Lista Tabelas dos Cadastros", {|| .T.}} )
	Aadd( aButtons, { "Histórico de Atualizações",  	{|| Processa( {|| TafAplPat(.F.) }, "Aguarde!", "Inicio do Processamento...")},"Histórico de Atualizações","Histórico de Atualizações", {|| .T.}} )
	Aadd( aButtons, { "Copiar tabela LOG _PROTUL",  	{|| TafWizard(Nil,6)  }, "Copiar tabela LOG _PROTUL", "Copiar tabela LOG _PROTUL" , { || .T. } } )	
	//Aadd( aButtons, { "Copiar Dados (Suporte TOTVS)",  	{|| TafClone01() },"Copiar Dados (Suporte TOTVS)","Copiar Dados (Suporte TOTVS)", {|| .T.}} )
	
	//-------------------------------------
	//Montando a tela de Diagnóstico do TAF
	//-------------------------------------
	oDlg := MsDialog():New( aSizeMain[1], aSizeMain[2], aSizeMain[3], aSizeMain[4], "Diagnóstico de ambiente", , , , nOr( WS_VISIBLE, WS_POPUP ), , , , , .T. , , , , .F. )

	oDlg:bInit := {|| EnchoiceBar( oDlg,{||lOk:=.T.,oDlg:End()},{||oDlg:End()},,@aButtons,,,.F.,.F.,.F.,.F.,.F. ) }

	oLayer := FWLayer():New()

	oLayer:Init( oDlg, .T. )

	oLayer:AddLine   ( "LinUp", 28 )
	oLayer:AddLine   ( "LinMiddle", 28 )
	oLayer:AddLine   ( "LinDown", 44 )

	oLayer:AddCollumn( "Col01", 33, , "LinUp"  )
	oLayer:AddWindow ( "Col01", "Window01", "Informações da Release corrente no ambiente do TAF", 100, .F., , , "LinUp" )

	oLayer:AddCollumn( "Col02", 33, , "LinUp"  )
	oLayer:AddWindow ( "Col02", "Window02", "Informações da última atualização realizada no ambiente do TAF", 100, .F., , , "LinUp" )

	oLayer:AddCollumn( "Col03", 34, , "LinUp"  )
	oLayer:AddWindow ( "Col03", "Window03", "Link para o portal do cliente - Atualizações do TAF", 100, .F., , , "LinUp" )

	oLayer:AddCollumn( "Col01", 33, , "LinMiddle"  )
	oLayer:AddWindow ( "Col01", "Window01", "Informações do WebService (Integração do ERP com o TAF)", 100, .F., , , "LinMiddle" )

	oLayer:AddCollumn( "Col02", 33, , "LinMiddle"  )
	oLayer:AddWindow ( "Col02", "Window02", "Informações do TSS", 100, .F., , , "LinMiddle" )

	oLayer:AddCollumn( "Col03", 34, , "LinMiddle"  )
	oLayer:AddWindow ( "Col03", "Window03", "Procedimentos para atualização do TAF", 100, .F., , , "LinMiddle" )

	oLayer:AddCollumn( "Col01", 100, , "LinDown"  )
	oLayer:AddWindow ( "Col01", "Window01", "Resultado da análise do ambiente (Duplo clique na linha para mais informações)", 100, .F., , , "LinDown" )

	TafPrtRls( oLayer:GetWinPanel( "Col01", "Window01", "LinUp" ), oFontNeg, oFont )

	TafPrtAcm( oLayer:GetWinPanel( "Col02", "Window02", "LinUp" ), oFontNeg, oFont )

	TafPrtDic( oLayer:GetWinPanel( "Col03", "Window03", "LinUp" ),oFontNeg, oFont )

	TafPrtWs( oLayer:GetWinPanel( "Col01", "Window01", "LinMiddle" ),oFontNeg, oFont )

	TafPrtTss( oLayer:GetWinPanel( "Col02", "Window02", "LinMiddle" ),oFontNeg, oFont )

	TafPrtRep( oLayer:GetWinPanel( "Col03", "Window03", "LinMiddle" ),oFontNeg, oFont )

	TafStatAtu( oLayer:GetWinPanel( "Col01", "Window01", "LinDown" ), { oHabilitado, oNHabilitado, oCheck }, oBrowse, oFont )

	oDlg:Activate()

	//---------------------------------------------------------------
	//Liberando os objetos criados durante o processamento da memória
	//---------------------------------------------------------------
	Freeobj( oBrowse )   ; Freeobj( oDlg )      ; Freeobj( oLayer )
	Freeobj( oLayer )    ; Freeobj( oFontNeg )  ; Freeobj( oHabilitado ) ; Freeobj( oNHabilitado )
	Freeobj( oCheck )    ; Freeobj( oFont )

	//-----------------------------------------------------
	//Zerando os arrays utilizados durante o processamento
	//-----------------------------------------------------
	aSize( aSizeMain, 0 )
	aSizeMain := Nil

Return


//------------------------------------------------------------------------------------------
/* {Protheus.doc} TafPrtTss
Printa as informações do TSS na Tela

@Param	
oPanel 	 - Objeto da area de trabalho da tela
oFontNeg - Fonte Negrita a ser usada
oFont    - Fonte de texto comum a ser usada

@author    Ronaldo Tapia
@version   12.1.17
@since     13/04/2018
@protected

@Return	aDiag
[1] - URL de configuração do TSS
[2] - Status da conexão com o TSS
[3] - Validade do certificado digital
[4] - Versão do TSS
*/
//------------------------------------------------------------------------------------------
Static Function TafPrtTss( oPanel, oFontNeg, oFont )

	Local aDiag	   	  := {}
	Local aSizeDialog := {}
	Local aRetorno    := {}
	Local cEndTSS     := ""
	Local oFont11Neg  := TFont():New( 'Arial', , -11, , .T. )
	Local ni
	Local nLin		  := 40 // Controle de linha para impressão do certificado

	aSizeDialog	:=	FWGetDialogSize( oPanel )

	// 1 - URL de configuração do TSS
	aAdd(aDiag, VldURLTSS())

	// 2 - Status de comunicação com o TSS
	aRetorno := VldConTSS()
	aAdd(aDiag, aRetorno[1])

	// 3 - Validade do certificado digital
	If Empty( aRetorno[2] )
		aAdd(aDiag, VldDtCert(aRetorno[1]))
	Else
		aAdd(aDiag, aRetorno[2])
	Endif
	
	// 4 - Versão do TSS
	aAdd(aDiag, VldVerTSS(aRetorno[1]))
	
	// URL de configuração do TSS
	If Empty( aRetorno[2] )
		TSay():New( aSizeDialog[1] + 5, aSizeDialog[2], { || "URL TSS: " }, oPanel,,oFontNeg,,,, .T.,    ,, 110, 010 ) //"URL TSS"
		If aDiag[1][1][1]
			cEndTSS := aDiag[1][1][2]
			
			@aSizeDialog[1] + 15,aSizeDialog[2] Say oLinkWs PROMPT "<u>" + cEndTSS + "</u>" Size 150,010 Font oFont OF oPanel Html Pixel
			oLinkWs:bLClicked := {|| MsgRun( "Abrindo o link do TSS.... Aguarde...", "TSS", {|| ShellExecute("open",cEndTSS,"","",1) } ) }
		Else
			TSay():New( aSizeDialog[1] + 15, aSizeDialog[2], { || "Não Configurado" }, oPanel,,oFont,,,, .T.,CLR_RED,, 150, 010 ) //"NÃO CONFIGURADO"
		EndIf
	EndIf

	// Comunicação com o TSS
	If Empty( aRetorno[2] )
		TSay():New( aSizeDialog[1] + 5, aSizeDialog[2] + 140, { || "Status TSS: " }, oPanel,,oFontNeg,,,, .T.,    ,, 110, 010 ) //"Status TSS"
		If aDiag[2]
			TSay():New( aSizeDialog[1] + 15, aSizeDialog[2] + 140, { || "Conectado" }, oPanel,,oFontNeg,,,, .T.,CLR_GREEN,, 150, 010 ) //"CONECTADO"
		Else
			TSay():New( aSizeDialog[1] + 15, aSizeDialog[2] + 140, { || "Não Conectado" }, oPanel,,oFontNeg,,,, .T.,CLR_RED,, 150, 010 ) //"NÃO CONECTADO"
		EndIf
	EndIf

	// Validade certificado TSS
	If !Empty( aRetorno[2] )
		TSay():New( aSizeDialog[1] + 5, aSizeDialog[2] , { || aDiag[3] }, oPanel,,oFontNeg,,,, .T.,CLR_RED,, 205, 050 )
	Else
		TSay():New( aSizeDialog[1] + 29, aSizeDialog[2], { || "Validade Certificado: " }, oPanel,,oFontNeg,,,, .T.,    ,, 110, 010 ) //""Validade Certificado: ""
		If len(aDiag[3]) > 0
			For ni := 1 to Len(aDiag[3])
				TSay():New( aSizeDialog[1] + nLin, aSizeDialog[2] , { || cValToChar(aDiag[3][1]) }, oPanel,,oFont,,,, .T.,CLR_BLACK,, 150, 010 )
				nLin := nLin + 10
			Next ni
		else
			If aSizeDialog[4] > 1800 // Aumenta tamanho da fonte em monitores maiores
				TSay():New( aSizeDialog[1] + 40, aSizeDialog[2] , { || "Certificado digital não encontrado no TSS."}, oPanel,,oFontNeg,,,, .T.,CLR_RED,, 205, 040 )
				TSay():New( aSizeDialog[1] + 48, aSizeDialog[2] , { || "Utilize a Wizard de comunicação do TAF"}, oPanel,,oFontNeg,,,, .T.,CLR_RED,, 205, 040 )
				TSay():New( aSizeDialog[1] + 55, aSizeDialog[2] , { || "com o TSS para envio do certificado digital"}, oPanel,,oFontNeg,,,, .T.,CLR_RED,, 205, 040 )
			Else
				TSay():New( aSizeDialog[1] + 39, aSizeDialog[2] , { || "Certificado digital não encontrado no TSS."}, oPanel,,oFont11Neg,,,, .T.,CLR_RED,, 205, 040 )
				TSay():New( aSizeDialog[1] + 46, aSizeDialog[2] , { || "Utilize a Wizard de comunicação do TAF"}, oPanel,,oFont11Neg,,,, .T.,CLR_RED,, 205, 040 )
				TSay():New( aSizeDialog[1] + 53, aSizeDialog[2] , { || "com o TSS para envio do certificado digital"}, oPanel,,oFont11Neg,,,, .T.,CLR_RED,, 205, 040 )
			EndIf
		EndIf
	EndIf

	// Versão do TSS
	If Empty( aRetorno[2] )
		TSay():New( aSizeDialog[1] + 30, aSizeDialog[2] + 140, { || "Versão do TSS: " }, oPanel,,oFontNeg,,,, .T.,    ,, 110, 010 ) //"Versão do TSS"
		TSay():New( aSizeDialog[1] + 40, aSizeDialog[2] + 140, { || aDiag[4] }, oPanel,,oFont,,,, .T.,CLR_BLACK,, 150, 010 )
	EndIf
	
Return(aDiag)

//--------------------------------------------------------------------------------------------------
/*{Protheus.doc} TafPrtWs

Printa as informações de WS na tela

@Param	oPanel 	 - Objeto da area de trabalho da tela
oFontNeg - Fonte Negrita a ser usada
oFont    - Fonte de texto comum a ser usada

@Author  Rodrigo Aguilar
@Since   10/04/2018
@Version 1.0  

@Return ( Nil )
*/  
//--------------------------------------------------------------------------------------------------
Static Function TafPrtWs( oPanel, oFontNeg, oFont )

	Local cEndWbs       := ""
	Local lExisWbs      := .F.
	Local lRet          := .F.
	Local xPort         := 0
	Local aSizeDialog   := {}
	Local oLinkWs       := Nil

	//-----------------------------------
	//Busca o tamanho da area de trabalho
	//-----------------------------------
	aSizeDialog	:=	FWGetDialogSize( oPanel )

	//-----------------------------------------------------
	//Busca o endereço de configuração do WebService do TAF
	//-----------------------------------------------------
	cEndWbs := alltrim( VldWS() )

	If !Empty( cEndWbs )

		//----------------------------------------------
		//Verifico se existe porta configurada para o WS
		//----------------------------------------------
		xPort := Substr( SubStr( cEndWbs, 6, Len(cEndWbs) ), AT( ":", SubStr( cEndWbs, 6, Len(cEndWbs) ) ) + 1, 4 )

		//---------------------------------
		//Verifico se a porta existe no INI
		//---------------------------------
		If IsNumeric( xPort )
			lExisWbs := !Empty( SubStr( cEndWbs, AT( ":", SubStr( cEndWbs, 6, Len(cEndWbs) ) ) + 6, Len( cEndWbs ) )  )

			If lExisWbs
				//------------------------------------------
				//Verifico o Status do serviço WS no momento
				//------------------------------------------
				lRet := .F.
				TAFCheckConn( @lRet, .F. )

				oLinkWs := Nil

				TSay():New( aSizeDialog[1] + 5, aSizeDialog[2], { || 'Web Service Configurado corretamente para integração com o ERP' }, oPanel,,oFontNeg,,,, .T.,CLR_BLACK,, 170, 020 )
				TSay():New( aSizeDialog[1] + 25, aSizeDialog[2], { || 'Endereço do WS:' }, oPanel,,oFontNeg,,,, .T.,CLR_BLACK,, 150, 010 )

				@aSizeDialog[1] + 25,aSizeDialog[2] + 70 Say oLinkWs PROMPT "<u>" + cEndWbs + "</u>" Size 150,010 Font oFont OF oPanel Html Pixel
				oLinkWs:bLClicked := {|| MsgRun( "Abrindo o link do WS.... Aguarde...", "WS", {|| ShellExecute("open",cEndWbs,"","",1) } ) }

				TSay():New( aSizeDialog[1] + 40, aSizeDialog[2], { || "Status do Serviço:" }, oPanel,,oFontNeg,,,, .T.,CLR_BLACK,, 150, 010 )

				If lRet
					TSay():New( aSizeDialog[1] + 40, aSizeDialog[2] + 70, { || "Parado" }, oPanel,,oFontNeg,,,, .T.,CLR_RED,, 150, 010 )
				Else
					TSay():New( aSizeDialog[1] + 40, aSizeDialog[2] + 70, { || "Em Execução" }, oPanel,,oFontNeg,,,, .T.,CLR_GREEN,, 150, 010 )
				Endif
			Else
				TSay():New( aSizeDialog[1] + 5, aSizeDialog[2], { || 'Web Service de Integração não Encontrado - Esta ocorrência pode acontecer caso você tenha alterado o caminho padrão da instalação do TAF alterando o ip e porta do Web Service, sendo isso pode ignorar essa mensagem, caso contrário verifique se o serviço está em execução no seu sistema operacional' }, oPanel,,oFontNeg,,,, .T.,CLR_RED,, 190, 070 )
			Endif
		Else
			TSay():New( aSizeDialog[1] + 5, aSizeDialog[2], { || 'Porta do Web Service não encontrada no appserver.ini, verifique a seção [HTTPREST]' }, oPanel,,oFontNeg,,,, .T.,CLR_RED,, 205, 070 )
		EndIf
	Else
		TSay():New( aSizeDialog[1] + 5, aSizeDialog[2], { || 'Web Service não Encontrado/Configurado para integração com o ERP' }, oPanel,,oFontNeg,,,, .T.,CLR_RED,, 205, 070 )
	EndIf

Return


//--------------------------------------------------------------------------------------------------
/*{Protheus.doc} TafPrtRls 

Printa as informações do Release do TAF na tela

@Param	oPanel 	 - Objeto da area de trabalho da tela
oFontNeg - Fonte Negrita a ser usada
oFont    - Fonte de texto comum a ser usada

@Author  Rodrigo Aguilar
@Since   10/04/2018
@Version 1.0  

@Return ( Nil )
*/  
//--------------------------------------------------------------------------------------------------

Static Function TafPrtRls( oPanel, oFontNeg, oFont )

	Local aSizeDialog := {}

	aSizeDialog	:=	FWGetDialogSize( oPanel )

	TSay():New( aSizeDialog[1] + 5, aSizeDialog[2], { || "Versão do Dicionário de Dados do TAF: " }, oPanel,,oFontNeg,,,, .T.,    ,, 110, 010 )
	TSay():New( aSizeDialog[1] + 15, aSizeDialog[2], { || VldDicion()}, oPanel,,oFont,,,, .T.,CLR_BLACK,, 150, 010 )

	TSay():New( aSizeDialog[1] + 30, aSizeDialog[2], { || "Versão do Repositório de fontes do TAF: " }, oPanel,,oFontNeg,,,, .T.,    ,, 120, 010 )
	TSay():New( aSizeDialog[1] + 40, aSizeDialog[2], { || VldRPO()}, oPanel,,oFont,,,, .T.,CLR_BLACK,, 150, 010 )

Return

//--------------------------------------------------------------------------------------------------
/*{Protheus.doc} TafPrtAcm 

Printa as informações do acumulado do TAF na tela

@Param	oPanel 	 - Objeto da area de trabalho da tela
oFontNeg - Fonte Negrita a ser usada
oFont    - Fonte de texto comum a ser usada

@Author  Rodrigo Aguilar
@Since   10/04/2018
@Version 1.0  

@Return ( Nil )
*/  
//--------------------------------------------------------------------------------------------------
Static Function TafPrtAcm( oPanel, oFontNeg, oFont )

	Local aRet := {}
	Local aSizeDialog := {}

	aSizeDialog	:=	FWGetDialogSize( oPanel )

	//-------------------------------------
	//Verifico a versão do acumulado do TAF
	//-------------------------------------
	If FindFunction( "EngRefTaf" )

		aRet := EngRefTaf()

		TSay():New( aSizeDialog[1] + 5, aSizeDialog[2], { || "Release: " }, oPanel,,oFontNeg,,,, .T.,    ,, 120, 010 )
		TSay():New( aSizeDialog[1] + 5, aSizeDialog[2] + 32, { || aRet[1] }, oPanel,,oFont,,,, .T.,CLR_BLACK,, 150, 010 )
		TSay():New( aSizeDialog[1] + 20, aSizeDialog[2], { || "Data: " }, oPanel,,oFontNeg,,,, .T.,    ,, 120, 010 )
		TSay():New( aSizeDialog[1] + 20, aSizeDialog[2] + 32, { || DToC( aRet[3] ) }, oPanel,,oFont,,,, .T.,CLR_BLACK,, 150, 010 )
		TSay():New( aSizeDialog[1] + 35, aSizeDialog[2] , { || "Este ambiente possui todas as correções liberadas no TAF até o dia: " }, oPanel,,oFontNeg,,,, .T.,    ,, 170, 020 )
		TSay():New( aSizeDialog[1] + 43, aSizeDialog[2] + 32, { || DToC( aRet[2] ) }, oPanel,,oFont,,,, .T.,CLR_BLACK,, 150, 010 )

	Else
		TSay():New( aSizeDialog[1] + 10, aSizeDialog[2] + 3, { || "Ambiente Desatualizado - Não foi localizada a atualização do TAF com o último pacote acumulado do portal do cliente, acesse os dois links a direita seguindo as devidas orientações para fazer o download das atualizações mais recente de dicionário/repositório de dados/Menu e help do TAF" }, oPanel,,oFontNeg,,,, .T.,CLR_RED ,, 190, 090 )

	Endif

Return

//--------------------------------------------------------------------------------------------------
/*{Protheus.doc} TafPrtDic 

Printa as informações de Download do Dicionário do TAF na tela

@Param	oPanel 	 - Objeto da area de trabalho da tela
oFontNeg - Fonte Negrita a ser usada
oFont    - Fonte de texto comum a ser usada

@Author  Rodrigo Aguilar
@Since   10/04/2018
@Version 1.0  

@Return ( Nil )
*/  
//--------------------------------------------------------------------------------------------------
Static Function TafPrtDic( oPanel , oFontNeg, oFont )

	Local cLinkTaf    := ""
	Local aSizeDialog := {}
	Local oLinkTaf    := Nil
	Local oSayTaf    := Nil

	aSizeDialog	:=	FWGetDialogSize( oPanel )

	cLinkTaf := "https://suporte.totvs.com/portal/p/10098/download#000052"

	@aSizeDialog[1] + 5  ,aSizeDialog[2] Say oSayTaf PROMPT "Link para atualizações do TAF:" Size 185,030 Font oFontNeg OF oPanel Html Pixel
	@aSizeDialog[1] + 15 ,aSizeDialog[2] Say oLinkTaf PROMPT "<u>" + cLinkTaf + "</u>" Size 185,010 Font oFont OF oPanel Html Pixel

	@aSizeDialog[1] + 40  ,aSizeDialog[2] Say oSayTaf PROMPT "Após abrir o link selecione a versão do seu release e siga os procedimentos citados no quadro abaixo" Size 195,030 Font oFont OF oPanel Html Pixel

	oLinkTaf:bLClicked := {|| MsgAlert("Atenção, você precisa estar logado no portal do cliente da TOTVS em seu navegador padrão para que o link seja aberto corretamente !"),  ShellExecute("open",cLinkTaf,"","",1) }

Return

//--------------------------------------------------------------------------------------------------
/*{Protheus.doc} TafPrtRep 

Printa as informações de Download do acumulado de fontes do TAF na tela

@Param	oPanel 	 - Objeto da area de trabalho da tela
oFontNeg - Fonte Negrita a ser usada
oFont    - Fonte de texto comum a ser usada

@Author  Rodrigo Aguilar
@Since   10/04/2018
@Version 1.0  

@Return ( Nil )
*/  
//--------------------------------------------------------------------------------------------------
Static Function TafPrtRep( oPanel , oFontNeg, oFont )

	Local cLinkTaf    := ""
	Local aSizeDialog := {}
	Local oLinkTaf    := Nil
	Local oSayTaf    := Nil

	aSizeDialog	:=	FWGetDialogSize( oPanel )

	@aSizeDialog[1] + 5  ,aSizeDialog[2] Say oSayTaf PROMPT "Dicionário:" Size 205,030 Font oFontNeg OF oPanel Html Pixel
	@aSizeDialog[1] + 5  ,aSizeDialog[2] + 45 Say oSayTaf PROMPT "Selecione a opção 'Dicionário de Dados'" Size 205,030 Font oFont OF oPanel Html Pixel
	@aSizeDialog[1] + 20  ,aSizeDialog[2] Say oSayTaf PROMPT "Repositório:" Size 205,030 Font oFontNeg OF oPanel Html Pixel
	@aSizeDialog[1] + 20  ,aSizeDialog[2] + 45 Say oSayTaf PROMPT "Selecione a opção 'Atualizações Periódicas'" Size 205,030 Font oFont OF oPanel Html Pixel
	@aSizeDialog[1] + 35  ,aSizeDialog[2] Say oSayTaf PROMPT "Help:" Size 205,030 Font oFontNeg OF oPanel Html Pixel
	@aSizeDialog[1] + 35  ,aSizeDialog[2] +45 Say oSayTaf PROMPT "Help: Selecione a opção 'Help de Campos'" Size 205,030 Font oFont OF oPanel Html Pixel
	@aSizeDialog[1] + 50  ,aSizeDialog[2] Say oSayTaf PROMPT "Menu:" Size 205,030 Font oFontNeg OF oPanel Html Pixel
	@aSizeDialog[1] + 50  ,aSizeDialog[2] + 45 Say oSayTaf PROMPT "Selecione a opção 'Menus'" Size 205,030 Font oFont OF oPanel Html Pixel
Return


//--------------------------------------------------------------------------------------------------
/*{Protheus.doc} TafStatAtu 

Monta tela inferior com as principais informações do ambiente do cliente

@Param   oPanel  - Dialog onde serão criados os objetos
aObjs   - Objetos a serem criados na tela
oBrowse - Objetos a serem criados na tela
oFont   - Objeto referente a fonte utilizada

@Author  Rodrigo Aguilar
@Since   03/04/2018
@Version 1.0  

@Return ( Nil )
*/  
//--------------------------------------------------------------------------------------------------
Static Function TafStatAtu( oPanel, aObjs, oBrowse, oFont )

	Local cDataLib      := ""
	Local cVereSoc      := VldLayeSo()

	Local lVldTopCOnn   := .F.
	Local lExisWbs      := .F.

	Local aBrowse       := {}
	Local aSizeDialog   := {}
	Local aWebApp       := VldWebApp()
	Local aInfoDb       := VldDbATAF()
	Local aInfoWs       := VldDbAWS()
	Local aRetURL		:= VldUrlTSS()

	//-----------------------------------
	//Busca o tamanho da area de trabalho
	//-----------------------------------
	aSizeDialog	:=	FWGetDialogSize( oPanel )

	//---------------------------------------------------------------
	//Validação do DbAccess, quando o banco é Oracle o cliente deve 
	//verificar manualmente se a configuração esta correta
	//---------------------------------------------------------------
	lVldTopConn := VldTopConn()

	//--------------------------
	//Validação de versão da LIB     
	//--------------------------
	If FindFunction( "__FWLibVersion" )
		cDataLib := __FWLibVersion()
	Else
		//---------------------------------------------------------------------
		//Verifica data de um fonte da LIB que foi alterado na release 12.1.005
		//---------------------------------------------------------------------
		cDataLib := DToS( GetAPOInfo( "PROTHEUSFUNCTIONMVC.PRX" )[4] )
	EndIf

	//------------------------------------------------------
	//Monta a GRID com as informações do ambiente do cliente
	//------------------------------------------------------
	aBrowse := {;
		{ Iif( Empty( cVereSoc ), "Red", "Yellow" ), "Versão do Layout do e-Social na base do TAF", cVereSoc },;
		{ Iif( VldAutoCon(), "Green", "Red" ), "Tabelas Auto-Contidas", GetNewPar( "MV_VAUTCON", 1000 ), "http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-autocontidas.taf" },;
		{ Iif( VldBinario() = .T., "Green", "Red" ), 'Totvs Application Server', GetBuild(), "http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-TotvsApplicationServer" },;
		{ Iif( lVldTopConn .and. "ORACLE" $ Upper( TcGetDB() ) , "Yellow", Iif( lVldTopConn, "Green", "Red") ), 'Totvs DbAccess - TAF', TCGetBuild() + Iif( !Empty( aInfoDb[1,1] ), " - Configurado no IP: " + Alltrim(aInfoDb[1,1]) + " - Porta: " + Alltrim(aInfoDb[1,2]), "Configurações do DbAccess do TAF não encontradas no appserver.ini" ), "http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-TotvsDbAccess" },;
		{ Iif( lVldTopConn .and. "ORACLE" $ Upper( TcGetDB() ) , "Yellow", Iif( lVldTopConn, "Green", "Red") ), 'Totvs DbAccess - WS', TCGetBuild() + Iif( !Empty( aInfoWs[1,1] ), " - Configurado no IP: " + Alltrim(aInfoWs[1,1]) + " - Porta: " + Alltrim(aInfoWs[1,2]), "Configurações do DbAccess do WS não encontradas no appserver.ini" ), "http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-TotvsDbAccess" },;
		{ Iif( VldLib(), "Green", "Red" ), "Lib", cDataLib, "http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-LIB" },;
		{ Iif( VldMemoMega(), "Green", "Red" ), "TopMemoMega", "Não se Aplica", "http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-TopMemoMega" },;
		{ Iif( Empty( VldAutoRec() ), "Green", "Red" ), "Auto Recno", "Não se Aplica", "http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-AutoRecno" },;
		{ "Yellow", 'Clob', "Não se Aplica", "http://tdn.totvs.com/pages/viewpage.action?pageId=198934697#DiagnósticodeAmbienteeSistema-CLOB" },;
		{ Iif( aWebApp[2], "Green", "Red" ), "WebApp(SmartClient Web)", Iif( !Empty( aWebApp[1] ), "Configurado no IP: " + getServerIP() + " - Porta:" + aWebApp[1], "Configuração não encontrada"  ) } }

	If aSizeDialog[4] < 1270 // Ajustes para tamanho de tela (Resolução do Vídeo)
		oBrowse := TWBrowse():New( aSizeDialog[1], aSizeDialog[2], aSizeDialog[3] + 16, aSizeDialog[4] - 1180, , { "", "Status", "Nome do Serviço", "Versão / Detalhes" }, { 10, 80, 150, 50 }, oPanel,,,,,{||},,oFont,,,,,.F.,,.T.,,.F.,,.T.,.F. )
	Else
		oBrowse := TWBrowse():New( aSizeDialog[1], aSizeDialog[2], aSizeDialog[3] + 55, aSizeDialog[4] - 1257, , { "", "Status", "Nome do Serviço", "Versão / Detalhes" }, { 10, 80, 150, 50 }, oPanel,,,,,{||},,oFont,,,,,.F.,,.T.,,.F.,,.T.,.F. )
	EndIf
	
	oBrowse:SetArray( aBrowse )
	oBrowse:bLine := { || { Iif( aBrowse[oBrowse:nAt,01] == "Green", aObjs[1], iif( aBrowse[oBrowse:nAt,01] == "Red", aObjs[2], aObjs[3] ) ),Iif( aBrowse[oBrowse:nAt,01] == "Green", "Atualizado(a)", Iif( aBrowse[oBrowse:nAt,01] == "Red", "Desatualizado(a)", "Verificar Manualmente" ) ),;
		aBrowse[oBrowse:nAt,02], aBrowse[oBrowse:nAt,03] } }

	//-------------------------------------------------
	// Abre a página do TDN com o duplo clique do Mouse
	//-------------------------------------------------
	oBrowse:bLDblClick := { || MsgRun( "Abrindo página WEB... Aguarde", "Diagnóstico do TAF", {|| TafExecShell( oBrowse ) } ) }

Return

//--------------------------------------------------------------------------------------------------
/*{Protheus.doc} TafGeraLog

Função para abrir o LOG em tela ao cliente

@Param 	cLog - Informa qual LOG deve ser aberto

@Author  Rodrigo Aguilar
@Since   03/04/2018
@Version 1.0  

@Return ( Nil )
*/  
//--------------------------------------------------------------------------------------------------
Static Function TafGeraLog( cLog )

	Local cTafAppServer	:= ""
	Local cBarra        := Iif( IsSrvUnix(), "/", "\" )
	Local cRemotePath	:= GetRemoteIniName()
	Local nAt 	 	    := At(cBarra+'BIN',Upper(cRemotePath))	

	If !Empty( cRemotePath )
		If cLog == "TAF"
			cTafAppServer :=  Substr(cRemotePath,1,nAt) + 'bin'+cBarra+'appserver'+cBarra
		ElseIf cLog == "WS"
			cTafAppServer :=  Substr(cRemotePath,1,nAt) + 'bin'+cBarra+'app'+cBarra
		Endif

		If File( cTafAppServer + "console.log" )
			MsgRun( "Abrindo arquivo de Log do " + cLog + ".... Aguarde...", "Arquivo de Log", {|| ShellExecute( "open", "console.log", "", cTafAppServer, 3) } )
		Else
			MsgAlert( "O arquivo console.log não foi localizado no caminho padrão da instalação." )
		EndIf
	Else
		MsgAlert( "Não foi possível localizar o arquivo appserver.ini do ambiente do TAF no caminho padrão da instalação" )
	Endif

Return

//--------------------------------------------------------------------------------------------------
/*{Protheus.doc} TafExecShell 

Abre a página WEB do TDN

@Param 	oObj - Objeto para saber qual a linha da GRID de onde foi acionado o duplo clique

@Author  Rodrigo Aguilar
@Since   03/04/2018
@Version 1.0  

@Return ( .T. )
*/  
//--------------------------------------------------------------------------------------------------
Function TafExecShell( oObj )
	
	ShellExecute( "open", "http://tdn.totvs.com/pages/viewpage.action?pageId=357597285#Diagn%C3%B3sticodeAmbiente-TAF-Resultadodaan%C3%A1lisedoambiente", "", "", 1 )

Return .T.

//--------------------------------------------------------------------------------------------------
/*{Protheus.doc} TafListaFontes 

Cria Nova tela para exibição dos fontes do taf no repositório

@Param	
lExpFon  - Variavel que para chamada da rotina de exportação ZIP

@author    Ronaldo Tapia
@version   12.1.17
@since     05/04/2018

@Return ( Nil )
*/  
//--------------------------------------------------------------------------------------------------
Static Function TafListaFontes ( lExpFon )

	Local aGetFontes := {}
	Local aRetFontes := {}
	Local aFontes	 := {}
	Local nx
	Local oListEnd   := Nil
	Local cBarra     := If(issrvunix(), "/", "\")
	Local cPath	     := GetSrvProfString("StartPath", "") + If( Right( GetSrvProfString("StartPath",""), 1 ) == cBarra, "", cBarra )
	Local cExpFontes := "Fontes"
	
	Default lExpFon  := .F.

	// Carrega todos os fontes TAFA do rpo
	aGetFontes := GetSrcArray("TAF*")
	
	// Carrego demais fontes do TAF
	aAdd(aGetFontes,"RUPTAF.PRW")
	aAdd(aGetFontes,"UPDTAF.PRW")

	For nx:= 1 to len(aGetFontes)
		aRetFontes := GetApoInfo(aGetFontes[nx])
		aAdd(aFontes,{aRetFontes[1],aRetFontes[4],aRetFontes[5]})
	Next nx

	If !lExpFon
		oListEnd := TAFLisInfo( .T., { "Fonte", "Data", "Hora" }, aFontes, { 60, 50, 20 }, "Analise de Ambiente" )
	Else
		TafExpFon(Nil,cExpFontes,cPath,aFontes,lExpFon)
	EndIf

Return()

//------------------------------------------------------------------------------------------
/* {Protheus.doc} TAFLisInfo
Lista todos os fontes compilados no RPO

@Param	
lSrcFonte - Pesquisar Fonte ou Tabela
aHeader   - aHeader do Grid
aCols     - aCols do Grid
aColSizes - Tamanho do Grid
cTitulo   - Titulo da Tela
lRelac    - Se .T. identifica que a tela foi chamada para exibição do relacionamento entre tabelas
lTodos    - Se .T. identifica que a tela foi chamada para exibição de todos os registros referente os relacionamento entre tabelas
lApliPath - Se .T. identifica que a tela foi chamada para exibição do histórico de atualizações

@author    Ronaldo Tapia
@version   12.1.17
@since     05/04/2018
@protected

@Return ( Nil )
*/
//------------------------------------------------------------------------------------------
Static function TAFLisInfo( lSrcFonte, aHeader, aCols, aColSizes, cTitulo, lRelac, lTodos, lApliPath )

	Local blDblClick 	:= ""
	Local bLine			:= ""
	Local cDesc			:= ""

	Local Nx 			:= 0
	Local oListBox		:= nil
	Local lAllClient	:= .F.
	Local oArea			:= Nil
	Local oFont			:= Nil
	Local oButt1		:= Nil
	Local oButt2		:= Nil
	Local cSearch		:= Space(20)
	Local aCoord    	:= {}
	Local aWindow   	:= {}
	Local aColumn   	:= {}
	Local oValorN		:=	TFont():New( "Courier new",, -14,, .T. )

	Default aColSizes	:= {}
	Default cTitulo		:= "Analise de Ambiente"
	Default lRelac		:= .F.
	Default lRelac		:= .F.
	Default lApliPath	:= .F.

	If lSrcFonte
		cDesc := "Pesquisar Fonte"
	Else
		cDesc := "Pesquisar Tabela"
	EndIf

	aCoord 		:= { 000, 000, 400, 800 }
	lAllClient 	:= .T.

	oFont	:= TFont():New( "Arial", 08, 14, , .T., , , , .T. )

	aWindow := { 020, 080 }
	aColumn := { 100, 012 }

	oArea := FWLayer():New()

	oFather := tDialog():New( aCoord[1], aCoord[2], aCoord[3], aCoord[4], cTitulo, , , , , CLR_BLACK, CLR_WHITE, , , .T. )

	oArea:Init(oFather,.F., .F. )

	oArea:AddLine("L01",100,.T.)

	oArea:AddCollumn("L01C01",aColumn[01],.F.,"L01")
	oArea:AddCollumn("L01C02",aColumn[02],.F.,"L01")

	oArea:AddWindow("L01C01","TEXT","Funções",aWindow[01],.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/)
	oText	:= oArea:GetWinPanel("L01C01","TEXT","L01")

	If lRelac .And. !lTodos // Mostra semente os registros divergentes do relacionamento entre tabelas
		TSay():New( 001, 002, { || "Foram encontradas divergências nos compartilhamentos."}, oText,,oValorN,,,, .T.,CLR_RED,, 350, 020 )
			
		@010,002 SAY oBtlinks PROMPT "<u>"+ 'Clique aqui para obter informações sobre como realizar a correção' +"</u>" SIZE 300,010 OF oText HTML PIXEL
		oBtlinks:bLClicked := {|| ShellExecute("open","http://tdn.totvs.com/display/public/TAF/TAF0150+-+Compartilhamento+manual+de+tabelas","","",1) }
	ElseIf lRelac .And. lTodos // Mostra todos os registros do relacionamento entre tabelas
		TSay():New( 001, 002, { || "Relacionamento entre tabelas do TAF!"}, oText,,oValorN,,,, .T.,CLR_BLACK,, 350, 020 )
	ElseIf lApliPath // Mostra tela com dados do histórico de atualizações
		TSay():New( 001, 002, { || "Histórico de Atualizações"}, oText,,oValorN,,,, .T.,CLR_BLACK,, 350, 020 )
		TSay():New( 010, 002, { || "Total de patchs aplicados: " + cValtoChar(Len(aCols)) }, oText,,oValorN,,,, .T.,CLR_GREEN,, 350, 020 )
	Else // Mostra todos os fontes do repositório
		TSay():New(003,002,{|| cDesc },oText,,,,,,.T.,,,30,20)
		TGet():New(003,050,{|u| if( PCount() > 0, cSearch := u, cSearch ) },oText,120,009,"@!",,,,,,,.T.,,,,.T.,,,.F.,,"","cSearch",,,,.T.,.T.)
		TButton():New(003, 185, "Pesquisar" ,oText,{|| Iif( lSrcFonte, TafFilFon( oListBox, cSearch ), oListBox:nAt := Taffiltab(cSearch, aCols, oListBox:nAt)  )}, 45,11,,,.F.,.T.,.F.,,.F.,,,.F. )
	EndIf
	
	oArea:AddWindow("L01C01","LIST","Fontes",aWindow[02],.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/)
	oList	:= oArea:GetWinPanel("L01C01","LIST","L01")

	If lRelac
		oButt2 := tButton():New(003,243,"&Exportar",oText,{|| TafWizard( oListBox,1) },45,11,,,.F.,.T.,.F.,,.F.,,,.F. )
	ElseIf lApliPath
		oButt2 := tButton():New(003,243,"&Exportar",oText,{|| TafWizard( oListBox,2) },45,11,,,.F.,.T.,.F.,,.F.,,,.F. )
	Else
		oButt2 := tButton():New(003,243,"&Exportar",oText,{|| Iif( !lSrcFonte, TafWizard( oListBox,3), TafWizard( oListBox,4) ) },45,11,,,.F.,.T.,.F.,,.F.,,,.F. )
	EndIf

	oButt1 := tButton():New(003,301,"&Sair",oText,{|| oFather:End() },45,11,,,.F.,.T.,.F.,,.F.,,,.F. )

	nTamCol := Len(aCols[01])
	bLine 	:= "{|| {"
	For Nx := 1 To nTamCol
		bLine += "aCols[oListBox:nAt]["+StrZero(Nx,3)+"]"
		If Nx < nTamCol
			bLine += ","
		EndIf
	Next
	bLine += "} }"

	oListBox := TCBrowse():New(0,0,100,100,,aHeader,,oList,'Fonte')
	oListBox:SetArray( aCols )
	oListBox:bLine := &bLine

	If !Empty( aColSizes )
		oListBox:aColSizes := aColSizes
	EndIf

	If lAllClient
		oListBox:Align := CONTROL_ALIGN_ALLCLIENT
	EndIf
	oListBox:SetFocus()
	
	oFather:Activate(,,,.T.,/*valid*/,,/*On Init*/)


Return()

//------------------------------------------------------------------------------------------
/* {Protheus.doc} TafFilFon
Pesquisa um fonte na tela

@Param	
oListBox - Objeto da area de trabalho da tela
cFonte   - Fonte para pesquisa

@author    Ronaldo Tapia
@version   12.1.17
@since     06/04/2018
@protected

@Return ( Nil )
*/
//------------------------------------------------------------------------------------------
Static Function TafFilFon(oListBox,cFonte)

	Local nPos  	 := 0
	Local lRet  	 := .F.
	Local lPosPesq	 := .F.
	Local ni		 := 1
	Default oListBox := Nil
	Default cFonte	 := ""

	If RAT(".", cFonte) > 0
		cFonte := Alltrim(LEFT(cFonte, RAT(".", cFonte) - 1))
	Else
		cFonte := AllTrim(cFonte)
	EndIf

	// Faz um scan no objeto para encontrar a posição e posicionar no browser
	If Valtype(cFonte) = "C" .And. !Empty(cFonte)
		nPos := aScan( oListBox:aArray, {|x| x[1] == cFonte+".PRW" } )

		If nPos > 0
			oListBox:GoPosition(nPos)
			oListBox:Refresh()
			lRet  := .T.
		Else
			For ni := 1 to Len(oListBox:aArray)
				lPosPesq := cFonte $ oListBox:aArray[ni][1]
				If lPosPesq
					Exit
				EndIf
			Next ni
			If lPosPesq
				oListBox:GoPosition(ni)
				oListBox:Refresh()
			EndIf
		EndIf
	EndIf
	
	If nPos == 0 .And. !lPosPesq
		MsgAlert("Não foi possível encontrar o fonte " + cFonte + " na pesquisa.")
	EndIf
	
Return

//------------------------------------------------------------------------------------------
/* {Protheus.doc} TafExpFon
Exporta a data dos fontes para um arquivo texto

@Param	
oListBox  - Objeto da area de trabalho da tela
cNomeArq  - Nome do arquivo para gravação
cCaminho  - Diretório para gravação

lExpFon   - Define que foi chamado através da rotina de exportação ZIP

@author    Ronaldo Tapia
@version   12.1.17
@since     06/04/2018
@protected

@Return ( Nil )
*/
//------------------------------------------------------------------------------------------
Static Function TafExpFon(oListBox,cNomeArq,cCaminho,aInFontes,lExpFon)

	Local cTexto	:= ""
	Local nHandle	:= 0
	Local cFileTxt	:= ""
	Local lRetorno	:= .T.
	Local cFile		:= ""
	Local nx

	Default oListBox := Nil
	Default cNomeArq := ""
	Default cCaminho := ""
	Default aInFontes:= {}
	Default lExpFon	 := .F.

	cCaminho := AllTrim(cCaminho)
	
	If oListBox <> Nil
		aInFontes := oListBox:aArray
	EndIf

	If Empty(cNomeArq) .And. Empty(cCaminho)
		Aviso("GeraArquivo", "Parametros em Branco, verifique!", {"Ok"}) // "GeraArquivo" ## "Parametros em Branco, verifique!" ## "Ok"
		lRetorno := .F.
	EndIf

	If Len(aInFontes) < 0
		lRetorno := .F.
	EndIf

	If lRetorno
		cTexto := "----------------------------------------------------------------------------------------------------------------------"
		cTexto += _CRLF
		cTexto += "                         				TAF - Diagnóstico de Fontes" // "                         TAF - Diagnóstico de Fonte
		cTexto += _CRLF
		cTexto += "----------------------------------------------------------------------------------------------------------------------"
		cTexto += _CRLF + _CRLF

		cTexto += "Fonte                   Data          Hora"
		cTexto += _CRLF
		For nx := 1 To Len(aInFontes)
			cTexto += PADR((aInFontes[nx][1]),20) + "    " + cValtoChar(aInFontes[nx][2]) + "    " + (aInFontes[nx][3])
			cTexto += _CRLF
		Next nx

		cFile    := Alltrim(cNomeArq) + ".txt"
		cFileTxt := cCaminho + cFile

		// Cria arquivo texto
		nHandle := MsFCreate(cFileTxt)

		If nHandle < 0
			Aviso("Geração de Arquivo Texto","Não foi possível criar o arquivo: " + cFile + "." + " Erro: " + IIf(cValToChar( FError() ) == "13", "Sem permissão de acesso ao diretório, verifique!",cValToChar( FError() )),{"Ok"},3) // "Geração de Arquivo Texto" ## "Não foi possível criar o arquivo: " ## "Erro: " ## "Ok"
		Else
			WrtStrTxt(nHandle,cTexto)
			If !lExpFon
				Aviso("Geração de Arquivo Texto","Arquivo: " + cFile + " " + "gerado com sucesso no Diretório: " + Alltrim(cCaminho) + ".",{"Ok"},3) // "Geração de Arquivo Texto" ## "Arquivo: " ## "gerado com sucesso no Diretório: " ## "Ok"
			EndIf
		EndIf

		FClose(nHandle)
	EndIf

Return()

/*---------------------------------------------------------------------
{Protheus.doc} VldBinario

Valida versão do Binário (AppServer)

@Author	Anderson Costa / Rodrigo Aguilar
@Since		04/04/2018
@Version	1.0

@Return ( Nil )
//---------------------------------------------------------------------/*/
Static Function VldBinario()

	Local lRet := .F.
	Local cVerBinario := GetBuild()

	// Versão binário - AppServer
	lRet := Substr( Trim( cVerBinario ), 1, 12 ) >= "7.00.131227A"

Return lRet

//---------------------------------------------------------------------
/*{Protheus.doc} VldTopConn

Valida versão do DbAccess (TopConnect)

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return ( Nil )
*/
//---------------------------------------------------------------------
Static Function VldTopConn()

	Local lRet := .F.

	// Versão Build DbAccess
	lRet :=  Trim(TCGetBuild()) >= "20141119"

Return(lRet)

//---------------------------------------------------------------------
/*{Protheus.doc} VldLIB

Valida a LIB

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return ( Nil )
*/
//---------------------------------------------------------------------
Static Function VldLIB()

	Local cData	 :=	""

	If FindFunction( "__FWLibVersion" ) //Disponével somente a partir da label 20151008
		cData := __FWLibVersion()
	Else
		//Verifica data de um fonte da LIB que foi alterado na release 12.1.005
		cData := DToS( GetAPOInfo( "PROTHEUSFUNCTIONMVC.PRX" )[4] )
	EndIf

Return( cData >= "20150424" )

//---------------------------------------------------------------------
/*{Protheus.doc} VldMemoMega

Valida a chave TopMemoMega no .INI

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return ( Nil )
*/
//---------------------------------------------------------------------
Static Function VldMemoMega()

	Local lRet		:=	.F.
	Local cBuildBin	:=	AllTrim( GetBuild() )
	Local cBuildTOP	:=	AllTrim( TCGetBuild() )

	//Chave TopMemoMega no .INI
	If GetSrvProfString( "TOPMEMOMEGA", "" ) == "1"
		lRet := .T.
	ElseIf Val(GetSrvProfString( "TOPMEMOMEGA", "" )) > val("1")
		//http://tdn.totvs.com/display/tec/TOPMemoMega
		//Validações executadas:
		//- A atualização do TOTVS | Application Server - build 7.00.131227A com data de geração igual ou superior a 07/10/2016.
		//- No TOTVS | Application Server, o aumento explícito do comprimento máximo de uma cadeia de caracteres em memória através da chave maxStringSize - utilize valor superior ao informado na chave MemoMega.
		//- A atualização do TOTVS | DBAccess - build 42.20161016 com data de geração igual ou superior a 07/10/2016.
		//Validações não executadas:
		//- No TOTVS | DBAccess, o aumento explícito do comprimento máximo de uma cadeia de caracteres em memória através da chave maxStringSize - utilize valor superior ao informado na chave MemoMega.
		//Verificado em consulta a equipe de Tecnologia que não há comando AdvPL para capturar chave do .ini do DBAccess
		If SubStr( cBuildBin, 1, 12 ) >= "7.00.131227A" .and. SubStr( cBuildBin, 14, 8 ) >= "20161007";
				.and. Val( GetPvProfString( "GENERAL", "MAXSTRINGSIZE", "", GetAdv97() ) ) > Val( GetSrvProfString( "TOPMEMOMEGA", "" ) );
				.and. cBuildTOP >= "20161007"
			lRet := .T.
		EndIf
	EndIf

Return( lRet )

//---------------------------------------------------------------------
/*{Protheus.doc} VldAutoRec

Valida se as tabelas possuem Auto Recno controlado pelo SGBD

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return	cRet - String com as tabelas sem auto recno

*/
//---------------------------------------------------------------------
Static Function VldAutoRec()

	Local cRet := ""

	If Substr(Tcinternal(28,"TAFST1"),2,1) == "N"
		cRet := "TAFST1"
	EndIf

	If Substr(Tcinternal(28,"TAFST2"),2,1) == "N"
		cRet += Iif(!Empty(cRet),", TAFST2","TAFST2")
	EndIf

	If Substr(Tcinternal(28,"TAFECF_" + cEmpAnt),2,1) == "N"
		cRet += Iif(!Empty(cRet),", TAFECF_" + cEmpAnt,"TAFECF_" + cEmpAnt)
	EndIf

	If Substr(Tcinternal(28,"TAFSPED_" + cEmpAnt),2,1) == "N"
		cRet += Iif(!Empty(cRet),", TAFSPED_" + cEmpAnt,"TAFSPED_" + cEmpAnt)
	EndIf

	If Substr(Tcinternal(28,"TAFGERCTL"),2,1) == "N"
		cRet += Iif(!Empty(cRet),", TAFGERCTL","TAFGERCTL")
	EndIf

Return(cRet)

//---------------------------------------------------------------------
/*{Protheus.doc} VldCLOB

Valida o CLOB

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return	
.F. - Habilitado
.T. - Desabilitado

*/
//---------------------------------------------------------------------
Static Function VldCLOB()

	Local lRet := .F.

Return(lRet)

//---------------------------------------------------------------------
/*{Protheus.doc} VldDicion

Valida o Dicionário

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return cRet - Release do dicionário de dados
*/
//---------------------------------------------------------------------
Static Function VldDicion()

	Local cRet := ''

	//Versão 12, verifico se existem tabelas e campos para saber qual a versão de release que o cliente está
	If Substr(GetRpoRelease(),1,2) == '12'
		if tafAlsInDic( 'CHA' ) //tabela criada no release 12.1.5
			if tafAlsInDic( 'T07' ) .And. TAFColumnPos( 'C1E_RPPS' ) //tabela criada no release 12.1.6
				if tafAlsInDic( 'T18' ) .And. tafAlsInDic( 'T19' ) //tabela criada no release 12.1.7
					if tafAlsInDic( "LEF" ) //tabela criada no release 12.1.14
						if tafAlsInDic( "CWV" ) //tabela criada no release 12.1.16
							if tafAlsInDic( "T70" ) //tabela criada no release 12.1.17
								cRet := "Release 12.1.017" //Release 12.1.017
							else
								cRet := "Release 12.1.016" //Release 12.1.016
							endif
						else
							cRet := "Release 12.1.014" //Release 12.1.014
						endif
					else
						cRet := STR0042 //Release 12.1.007
					endif
				else
					cRet := STR0041 //Release 12.1.006
				endif
			else
				cRet := STR0040 //Release 12.1.005
			endif
		else
			cRet := STR0039 //Release anterior a 12.1.005
		endif
	Else
		if AliasIndic( 'CHA' )
			if AliasIndic( 'T07' ) .And. TAFColumnPos( 'C1E_RPPS' )
				if AliasIndic( 'T18' ) .And. AliasIndic( 'T19' )
					cRet := STR0043 //Release 11.80.14
				else
					cRet := STR0044 //Release 11.80.13
				endif
			else
				cRet := STR0045 //Release 11.80.12
			endif
		else
			cRet := STR0046 //Release anterior a 11.80.14
		endif
	EndIf

Return(cRet)

//---------------------------------------------------------------------
/*{Protheus.doc} VldRPO

Valida o RPO

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return cRet - Release do dicionário de dados
*/
//---------------------------------------------------------------------
Static Function VldRPO()

	Local lRet := .F.

	If Substr(GetRpoRelease(),1,2) == '12'

		/*// Na 12, utiliza a função que obtem a versão do RPO
		lRet := GetRpoRelease() == '12.1.007'*/

		if len( getApoInfo("TAFXECF.PRW") ) > 0 //fonte criado no release 12.1.5
			if len( getApoInfo("TAFA389.PRW") ) > 0 //fonte criado no release 12.1.6
				if len( getApoInfo("TAFXGIRJ.PRW") ) > 0 //fonte criado no release 12.1.7
					if len( getApoInfo("TAFXDAPI.PRW") ) > 0 //fonte criado no release 12.1.14
						if len( getApoInfo("TAFA444.PRW") ) > 0 //fonte criado no release 12.1.16
							if len( getApoInfo("TAFA473.PRW") ) > 0 //fonte criado no release 12.1.17
								cRet := "Release 12.1.017" //Release 12.1.017
							else
								cRet := "Release 12.1.016" //Release 12.1.016
							endif
						else
							cRet := "Release 12.1.014" //Release 12.1.014
						endif
					else
						cRet := STR0042 //Release 12.1.007
					endif
				else
					cRet := STR0041 //Release 12.1.006
				endif
			else
				cRet := STR0040 //Release 12.1.005
			endif
		else
			cRet := STR0039 //Release anterior a 12.1.005
		endif

	Else
		cRet	:= GetRpoRelease()

	EndIf

Return(cRet)

//---------------------------------------------------------------------
/*{Protheus.doc} VldLayout

Valida o layout.def

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return	0 - Atualizado
1 - Desatualizado
2 - Editado
3 - Não encontrado

*/
//---------------------------------------------------------------------
Static Function VldLayout()
	Local aDate         := {}                // Array que armazenara as datas
	Local aTime         := {}                // Array que armazenara as horas
	Local nRet          := 3
	Local cDataArq := ""				// Data do arquivo no ambiente (utilizada na validação)
	Local cHoraArq := ""				// Hora do arquivo no ambiente (utilizada na validação)

	GetFuncArray( "taflayout", , , , @aDate, @aTime )

	If len(aDate) > 0
		cDataArq := cValToChar(aDate[1])
		cHoraArq := cValToChar(aTime[1])
		nRet := 0
	EndIf

Return({nRet,cDataArq,cHoraArq})

//---------------------------------------------------------------------
/*{Protheus.doc} VldAutoCon

Valida o layout.def

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return	.F. - Desatualizado
.T. - Atualizado

*/
//---------------------------------------------------------------------
Static Function VldAutoCon( nVerAtu )

	Local nVerBase	as numeric
	Local lRet		as logical

	Default nVerAtu	:=	GetNewPar( "MV_VAUTCON", 1000 ) //Parâmetro que indica qual a versão atual das autocontidas na base do cliente

	nVerBase	:=	FTafVAutoC()
	lRet		:=	( nVerAtu >= nVerBase )

Return( lRet )


//---------------------------------------------------------------------
/*{Protheus.doc} ExecDiag

Executa diagnóstico e retorna as informações em um array

@Author	Anderson Costa
@Since		22/07/2015
@Version	1.0

@Return	aDiag
[1] - Totvs Application Server
[2] - Totvs DbAccess (TopConnect)
[3] - LIB
[4] - Chave TopMemoMega no .INI
[5] - Auto Recno
[6] - CLOB
[7] - Dicionário
[8] - RPO
[9] - layout.def
[10] - autocontidas.taf
[11] - TAF no SGBD

*/
//---------------------------------------------------------------------
Static Function ExecDiag()

	Local aDiag	as array

	aDiag	:=	{}

	// 1 - Totvs Application Server (Binário)
	aAdd(aDiag, VldBinario())

	// 2 - Totvs DbAccess (TopConnect)
	aAdd(aDiag, VldTopConn())

	// 3 - LIB
	aAdd(aDiag, VldLIB())

	// 4 - Chave TopMemoMega no .INI
	aAdd(aDiag, VldMemoMega())

	// 5 - Auto Recno ativo 
	aAdd(aDiag, VldAutoRec())

	// 6 - CLOB ativo
	aAdd(aDiag, VldCLOB())

	// 7 - Dicionário
	aAdd(aDiag, VldDicion())

	// 8 - RPO
	aAdd(aDiag, VldRPO())

	// 9 - Layout.def
	aAdd(aDiag, VldLayout())

	// 10 - Autocontidas.taf
	aAdd(aDiag, VldAutoCon())

	// 11 - Valida se o TAF está configurado para acessar o TOP
	aAdd( aDiag, TAFDGTop() )

	// 12 - Status ECF
	aAdd(aDiag, VldDicECF())

	// 13 - Web Service
	aAdd(aDiag, VldWS())

	// 14 - Web Service TSS
	aAdd(aDiag, VldWSTss())

Return( aDiag )

//---------------------------------------------------------------------
/*{Protheus.doc} TAFVldStart

Retorna status de atualização das autocontidas para todos os Grupos de Empresas.

@Return	Array
[1] - Status por Grupo de Empresas
[2] - Status Geral, se uma estiver incorreta, retorna .F.

@Author	Gustavo G. Rueda
@Since		12/08/2016
@Version	1.0
*/
//---------------------------------------------------------------------
Function TAFVldAC()

	Local nX	as numeric
	Local aSM0	as array
	Local aEmp	as array
	Local lRet	as logical
	Local lSXs	as logical

	nX		:=	0
	aSM0	:=	FWLoadSM0()
	aEmp	:=	{}
	lRet	:=	.T.
	lSXs	:=	.F.

	For nX := 1 to Len( aSM0 )
		lSXs := .F.

		If aSM0[nX,SM0_USEROK] .and. ( ValType( aSM0[nX,SM0_EMPOK] ) == "U" .or. aSM0[nX,SM0_EMPOK] ) .and. aSM0[nX,SM0_GRPEMP] == cEmpAnt
			If aScan( aEmp, { |aX| aX[1] == aSM0[nX,SM0_GRPEMP] } ) == 0
				If aSM0[nX,SM0_GRPEMP] == cEmpAnt
					aAdd( aEmp, { aSM0[nX,SM0_GRPEMP], VldAutoCon() } )
					lSXs := .T.
				Else
					OpenSxs( ,,,, aSM0[nX,SM0_GRPEMP], "SX6TAF", "SX6",, .F.,, .T., .F. )
					If Select( "SX6TAF" ) > 0 .and. MsSeek( Space( Len( X6_FIL ) ) + "MV_VAUTCON" )
						aAdd( aEmp, { aSM0[nX,SM0_GRPEMP], VldAutoCon( Val( X6_CONTEUDO ) ) } )
						SX6TAF->( DBCloseArea() )
						lSXs := .T.
					EndIf
				EndIf

				If lSXs .and. !aEmp[ Len( aEmp ), 2]
					lRet := .F.
				EndIf
			EndIf
		EndIf
	Next nX

Return{ aEmp, lRet }

//---------------------------------------------------------------------
/*{Protheus.doc} TAFDGTop

Função que valida se o TAF está sendo executado em TOP ou não.

@Author	Gustavo G. Rueda
@Since		12/08/2016
@Version	1.0

@Return	lOK	- .T. para ambiente em TOP, .F. para não
*/
//---------------------------------------------------------------------
Static Function TAFDGTop()

	Local cDataBase	as	character
	Local cIniFile	as	character
	Local aItens1	as	array
	Local lOK	:=	.F.

	cDataBase	:=	""
	cIniFile	:=	GetAdv97()
	aItens1	:=	{}

	aAdd( aItens1, "MSSQL" )
	aAdd( aItens1, "MSSQL7" )
	aAdd( aItens1, "ORACLE" )
	aAdd( aItens1, "DB2" )
	aAdd( aItens1, "INFORMIX" )
	aAdd( aItens1, "SYBASE" )
	aAdd( aItens1, "POSTGRES" )
	aAdd( aItens1, "MYSQL" )
	aAdd( aItens1, "OPENEDGE" )

	//+--------------------------------------------------------------------+
	//|Busca as configurações de: Server, DataBase e Alias do TOP utilizado|
	//|na Retaguarda. Considera tanto a chave prefixada com "TOP" como     |
	//|também prefixada com "DB", pois ambos podem ser utilizados.         |
	//+--------------------------------------------------------------------+
	//1o. Busca na Seção [DBAccess]
	cDataBase := GetPvProfString( "DBAccess", "DataBase", "ERROR", cIniFile )

	//2o. Busca na Seção [TopConnect]
	cDataBase := GetPvProfString( "TopConnect", "DataBase", cDataBase, cIniFile )

	//3o. Busca na Seção do ENVIRONMENT considerando a chave prefixada com "DB"
	cDataBase := GetSrvProfString( "DBDataBase", cDataBase )

	//4o. Busca na Seção do ENVIRONMENT considerando a chave prefixada com "Top"
	cDataBase := GetSrvProfString( "TopDataBase", cDataBase )

	If aScan( aItens1, { |aX| aX == Upper(cDataBase) } ) > 0
		lOk := .T.
	EndIf

Return( lOk )

//---------------------------------------------------------------------
/*{Protheus.doc} TAFVldStart

Função que publica da ExecDiag

@Return	Array	-	Resultado da função ExecDiag()
[1]		-	Totvs Application Server
[2]		-	Totvs DBAccess ( TopConnect )
[3]		-	LIB
[4]		-	Chave TopMemoMega no .INI
[5]		-	Auto Recno
[6]		-	CLOB
[7]		-	Dicionário
[8]		-	RPO
[9]		-	Layout.def
[10]	-	autocontidas.taf
[11]	-	TAF no SGBD

@Author	Gustavo G. Rueda
@Since		12/08/2016
@Version	1.0
*/
//---------------------------------------------------------------------
Function TAFVldStart()
Return( ExecDiag() )

//---------------------------------------------------------------------
/*{Protheus.doc} VldDICECF

Valida o Dicionário para o ECF 2017

@Author	Ronaldo Tapia
@Since		06/07/2017
@Version	1.0

@Return lRet - Valida pacote do ECF 2017
*/
//---------------------------------------------------------------------
Function VldDICECF()

	Local	lVldECF2017 := TAFAlsInDic("T67")//Validação para a garantia do pacote de 2017
	Local	lRet		:=	.T.

	If !lVldECF2017 .And. Len(GetAPOInfo("TAFA471.PRW")) == 0
		lRet :=	.F.
	EndIf

Return lRet

//---------------------------------------------------------------------
/*{Protheus.doc} VldWS

Valida se o WebService foi criado

@Author	Fabio V Santana
@Since		12/07/2017
@Version	1.0

@Return cString - HTTP do WebService
*/
//---------------------------------------------------------------------
Function VldWS()

	local	cString		as	char
	local 	cPorta		as	char
	local  cSocket   	as	char
	local 	cURL		as	char
	local 	cURI		as	char
	local	cIniFile	as	char
	local 	cIp			as	char
	Local 	cRestPath	as 	char
	Local 	cSocketREST	as  char

	cString	:=	''
	cPorta		:=	''
	cSocket	:=	''
	cURL 		:= ''
	cURI 		:= ''
	cIniFile	:=	getAdv97()
	cIp			:=	getServerIP()
	cRestPath 	:= GetSrvProfString( "RootPath" , "" )+"\bin\app\"+cIniFile
	cSocketREST	:= 'HTTPREST'

	cSocket	:= getPvProfString( 'HTTPV11' , 'SOCKETS' , '' , If (File(cRestPath),cRestPath,getAdv97()), Nil, Nil )
	cSocket := subStr( cSocket , 1 , at( cSocket , ',' ) )

	cSocket := IIf(Empty(cSocket),cSocketREST,cSocket)

	If !Empty(AllTrim(cSocket))
		cPorta :=	getPvProfString( cSocket , 'PORT' , '' , If(File(cRestPath),cRestPath,getAdv97()), Nil, Nil )
		cURI	:= 	getPvProfString( cSocket , 'URIs' , '' , If(File(cRestPath),cRestPath,getAdv97()), Nil, Nil )

		If !Empty(AllTrim(cURI))
			cURL	:= getPvProfString( cURI , 'URL' , '' , If(File(cRestPath),cRestPath,getAdv97()), Nil, Nil )
		EndIf

		cString := 'http://' + cIp + ':' + cPorta + cURL
	EndIf

Return cString

//---------------------------------------------------------------------
/*{Protheus.doc} VldWSTss

Valida se o WebService foi criado

@Author	Ricardo Lovrenovic
@Since		15/08/2017
@Version	1.0

@Return lRet - Retorne se o WebService foi criado
*/
//---------------------------------------------------------------------
Function VldWSTss()

	Local cUrl 		as Char
	Local cCheckURL as Char

	cUrl			:= GetMv("MV_TAFSURL")
	cCheckURL		:= ""

	If !EMPTY(cUrl)
		If !("TSSWSSOCIAL.APW" $ Upper(cUrl))
			cCheckURL := cUrl
			cUrl += "/TSSWSSOCIAL.apw"
		Else
			cCheckURL := Substr(cUrl,1,Rat("/",cUrl)-1)
		EndIf
		lRet := TAFCTSpd(cCheckURL)
	Else
		lRet := .F.
	EndIf


Return(lRet)

//---------------------------------------------------------------------
/*{Protheus.doc} VldTab

Valida se as tabelas C1E e T3M são completamente compartilhadas

@Author	Paulo Duque
@Since		12/03/2017
@Version	1.0

@Return lRet - Retorne .T. se as tabelas C1E e T3M são completamente compartilhadas
*/
//---------------------------------------------------------------------
Function VldTab()
	Local cTabC1E := ''
	Local cTabT3M := ''
	Local cArea   := GETAREA()

	DbSelectArea("SX2")
	DbSetOrder(1)
	SX2->(DbSeek("C1E"))
	cTabC1E := SX2->X2_MODO + SX2->X2_MODOUN + SX2->X2_MODOEMP

	SX2->(DbSeek("T3M"))
	cTabT3M := SX2->X2_MODO + SX2->X2_MODOUN + SX2->X2_MODOEMP

	If alltrim(cTabC1E) == 'CCC' .and. alltrim(cTabT3M) == 'CCC'
		lRet := .T.
	Else
		lRet := .F.
	EndIf

	RESTAREA(cArea)

Return(lRet)

//---------------------------------------------------------------------
/*{Protheus.doc} VldLayeSo

Valida a versão do layout do eSocial

@Author	Ronaldo Tapia
@Since		05/04/2018
@Version	1.0

@Return cVerSchema - Versão do layout do eSocial
[1]
*/
//---------------------------------------------------------------------
Static Function VldLayeSo()

	// Retorna a versão do layout
	Local cVerSchema	:= SuperGetMv('MV_TAFVLES',.F.,"02_04_02")

Return (cVerSchema)

//---------------------------------------------------------------------
/*{Protheus.doc} VldWEBAPP

Verifica se possui a TAG WEBAPP

@Author	Ronaldo Tapia
@Since		05/04/2018
@Version	1.0

@Return aRet
[1] - Porta de conexão com WebAPP
[2] - Verifica se existe configuração para WebAPP
*/
//---------------------------------------------------------------------
Static Function VldWebApp()

	Local cRemotePath 	:= ""
	Local cBinPath		:= ""
	Local cWebAPP		:= ""
	Local aRet	   		:= { "", .F. }

	// Busca o rootpath do servidor
	cRemotePath	:= GetSrvProfString('ROOTPATH',"")

	// Busca o arquivo appserver.ini
	cBinPath := cRemotePath +  'bin\appserver\appserver.ini'

	// Busca a seção WEBAPP no ini do server
	cWebAPP	:= GetPvProfString( "WEBAPP" , "PORT", "", cBinPath )

	aRet[1] := cWebAPP

	If !Empty(cWebAPP)
		aRet[2] := .T.
	EndIf

Return ( aRet )

//---------------------------------------------------------------------
/*{Protheus.doc} VldDbATAF

Verifica IP e Porta do DBAccess do TAF

@Author	Ronaldo Tapia
@Since		05/04/2018
@Version	1.0

@Return aDbAccess
[1] - Endereço de configuração do DBAccess do TAF
[2] - Porta de configuração do DBAccess do TAF
*/
//---------------------------------------------------------------------
Static Function VldDbATAF()

	Local cBinPath		:= ""
	Local cDBServer     := ""
	Local cDBPort       := ""
	Local aDbAccess		:= {}

	// Busca o arquivo appserver.ini
	cBinPath := '\bin\appserver\appserver.ini'
	
	// Workaroud do DbAccess
	//1o. Busca na Seção [DBAccess]
	cDBServer 	:= GetPvProfString( "DBAccess", "Server"	, "ERROR", cBinPath, Nil, Nil)
	cDBPort 	:= GetPvProfString( "DBAccess", "Port"		, "ERROR", cBinPath, Nil, Nil)

	//2o. Busca na Seção [TopConnect]
	cDBServer 	:= GetPvProfString( "TopConnect", "Server"	, cDBServer		, cBinPath, Nil, Nil)
	cDBPort 	:= GetPvProfString( "TopConnect", "Port"	, cDBPort		, cBinPath, Nil, Nil)

	//3o. Busca na Seção do ENVIRONMENT considerando a chave prefixada com "DB"
	cDBServer 	:= GetSrvProfString( "DBServer"		, cDBServer, cBinPath, Nil, Nil)
	cDBPort 	:= GetSrvProfString( "DBPort"		, cDBPort  , cBinPath, Nil, Nil)

	//4o. Busca na Seção do ENVIRONMENT considerando a chave prefixada com "Top"
	cDBServer 	:= GetSrvProfString( "TopServer"	, cDBServer, cBinPath, Nil, Nil)
	cDBPort 	:= GetSrvProfString( "TopPort"		, cDBPort  , cBinPath, Nil, Nil)

	aAdd( aDbAccess, {cDBServer	,cDBPort})

Return ( aDbAccess )

//---------------------------------------------------------------------
/*{Protheus.doc} VldDbAWS

Verifica IP e Porta do DBAccess do WS

@Author	Ronaldo Tapia
@Since		05/04/2018
@Version	1.0

@Return aDbAccess
[1] - Endereço de configuração do DBAccess do WS
[2] - Porta de configuração do DBAccess do WS
*/
//---------------------------------------------------------------------
Static Function VldDbAWS()

	Local cBinPath		:= ""
	Local cDBServer     := ""
	Local cDBPort       := ""
	Local aDbAccess		:= {}

	// Busca o arquivo appserver.ini
	cBinPath := '\bin\app\appserver.ini'
	
	// Workaroud do DbAccess
	//1o. Busca na Seção [DBAccess]
	cDBServer 	:= GetPvProfString( "DBAccess", "Server"	, "ERROR", cBinPath, Nil, Nil)
	cDBPort 	:= GetPvProfString( "DBAccess", "Port"		, "ERROR", cBinPath, Nil, Nil)

	//2o. Busca na Seção [TopConnect]
	cDBServer 	:= GetPvProfString( "TopConnect", "Server"	, cDBServer		, cBinPath, Nil, Nil)
	cDBPort 	:= GetPvProfString( "TopConnect", "Port"	, cDBPort		, cBinPath, Nil, Nil)

	//3o. Busca na Seção do ENVIRONMENT considerando a chave prefixada com "DB"
	cDBServer 	:= GetSrvProfString( "DBServer"		, cDBServer, cBinPath, Nil, Nil)
	cDBPort 	:= GetSrvProfString( "DBPort"		, cDBPort  , cBinPath, Nil, Nil)

	//4o. Busca na Seção do ENVIRONMENT considerando a chave prefixada com "Top"
	cDBServer 	:= GetSrvProfString( "TopServer"	, cDBServer, cBinPath, Nil, Nil)
	cDBPort 	:= GetSrvProfString( "TopPort"		, cDBPort  , cBinPath, Nil, Nil)

	aAdd( aDbAccess, {cDBServer	,cDBPort})

Return (aDbAccess)


//-------------------------------------------------------------------
/*{Protheus.doc} TafCheckFil

Função para comparar campo Filial do Dicionario x Banco de Dados
retorna array com as tabelas divergentes. 

@Param
lExpTab - Variavel que define se a chamada foi realizada pela rotina de exportação ZIP

@author  Lucas Gasparoni
Wagner Soares
@since   04/04/2018
@version 1.0

@Return - array com as tabelas divergentes. 
*/
//-------------------------------------------------------------------
Static Function TafCheckFil(lExpTab)

	Local cSX3      := ""
	Local cFiltro   := "X2_MODULO == 84"
	Local nTamanho  := 0
	Local nNx       := 0
	Local aDifer    := {}
	Local aTabela   := {}
	Local aEstrut   := {}
	Local oListEnd  := Nil
	Local cBarra    := If(issrvunix(), "/", "\")
	Local cPath	    := GetSrvProfString("StartPath", "") + If( Right( GetSrvProfString("StartPath",""), 1 ) == cBarra, "", cBarra )
	Local cExpTab   := "Dif_Filial"
	
	Default lExpTab := .F.

	DBSelectArea( "SX3" )
	SX3->( DbSetOrder(1) )

	DbSelectArea( "SX2" )
	SX2->( DbSetOrder(1) )
	SX2->( DbSetFilter( { || &cFiltro }, cFiltro ) )

	SX2->( DbGoTop() )
	While SX2->( !Eof() )
		Aadd( aTabela, SX2->X2_CHAVE )
		SX2->( DbSkip() )
	EndDo
	
	ProcRegua(Len(aTabela))

	For nNx := 1 To Len( aTabela )
		
		IncProc( "Verificando tabela: " + aTabela[ nNx ]) //"Verificando tabela: "
		cSX3 := aTabela[ nNx ]
		If SX3->( DbSeek( cSX3 ) )

			aEstrut  := (cSX3)->( DbStruct() )
			nTamanho := aEstrut[1][3]

			If nTamanho <> SX3->X3_TAMANHO
				Aadd( aDifer,{ cSX3, aEstrut[1][1], aEstrut[1][3], SX3->X3_TAMANHO } )
			EndIf
		EndIf
	Next

	If Len( aDifer ) > 0
		If !lExpTab
			oListEnd := TAFLisInfo(	.F.,;
				{ "Tabela","Campo","Tamanho no Banco de Dados", "Tamanho no Dicionário" },;
				aDifer,;
				{ 60, 50, 50, 50},;
				"Análise de Ambiente - Comparativo do Campo _Filial")
		Else
			TafExp_Fil(Nil,cExpTab,cPath,aDifer,lExpTab)
		EndIf
	Else
		If !lExpTab
			MsgInfo( "Não foram encontradas divergências no dicionário do TAF" )
		EndIf
	EndIf

Return ( aDifer )

//-------------------------------------------------------------------
/*{Protheus.doc} TafExp_Fil

Gera TXT com as diferenças encontradas 

@Param
oListBox - Array com as tabelas divergentes.
cNomeArq - Nome do arquivo
cCaminho - Caminho do arquivo
aInfTab  - Array com os dados
lExpTab  - Identifica chamada pela rotina de exportação ZIP

@author  Lucas Gasparoni
Wagner Soares
Ronaldo Tapia

@since   04/04/2018
@version 1.0

@Return ( Nil )
*/
//-------------------------------------------------------------------
Static Function TafExp_Fil(oListBox,cNomeArq,cCaminho,aInfTab,lExpTab)

	Local cLinTxt	:= ""
	Local nHandle	:= 0
	Local cFileTxt	:= ""
	Local lRetorno	:= .T.
	Local cFile		:= ""
	Local nx

	Default oListBox := Nil
	Default cNomeArq := ""
	Default cCaminho := ""
	Default aInfTab  := {}
	Default lExpTab  := .F.

	cCaminho := AllTrim(cCaminho)
	
	If oListBox <> Nil
		aInfTab := oListBox:aArray
	EndIf

	If Empty(cNomeArq) .And. Empty(cCaminho)
		Aviso("GeraArquivo", "Parametros em Branco, verifique!", {"Ok"}) // "GeraArquivo" ## "Parametros em Branco, verifique!" ## "Ok"
		lRetorno := .F.
	EndIf

	If Len(aInfTab) < 0
		lRetorno := .F.
	EndIf

	If lRetorno
		cLinTxt := Replicate("*",10)+" L O G  D E  P R O C E S S O - T A F ( VERIFICAR CAMPO _FILIAL) "+Replicate("*",10)
		cLinTxt += _CRLF + _CRLF
	
		cLinTxt += "TABELA  CAMPO          TAMANHO - BD   TAMANHO - DICIONARIO"
		cLinTxt += _CRLF
	
		For nX := 1 to len(aInfTab)
			cLinTxt += PADR(aInfTab[nX,1],8)
			cLinTxt += PADR(aInfTab[nX,2],15)
			cLinTxt += PADR(StrZero(aInfTab[nX,3],4),15)
			cLinTxt += PADR(StrZero(aInfTab[nX,4],4),4)
			cLinTxt += _CRLF
		Next nX
	
		cFile    := Alltrim(cNomeArq) + ".txt"
		cFileTxt := cCaminho + cFile
	
		// Cria arquivo texto
		nHandle := MsFCreate(cFileTxt)
	
		If nHandle < 0
			Aviso("Geração de Arquivo Texto","Não foi possível criar o arquivo: " + cFile + "." + " Erro: " + IIf(cValToChar( FError() ) == "13", "Sem permissão de acesso ao diretório, verifique!",cValToChar( FError() )),{"Ok"},3) // "Geração de Arquivo Texto" ## "Não foi possível criar o arquivo: " ## "Erro: " ## "Ok"
		Else
			WrtStrTxt(nHandle,cLinTxt)
			If !lExpTab
				Aviso("Geração de Arquivo Texto","Arquivo: " + cFile + " " + "gerado com sucesso no Diretório: " + Alltrim(cCaminho) + ".",{"Ok"},3) // "Geração de Arquivo Texto" ## "Arquivo: " ## "gerado com sucesso no Diretório: " ## "Ok"
			EndIf
		EndIf
	
		FClose(nHandle)
	EndIf

Return

//-------------------------------------------------------------------
/*{Protheus.doc} Taffiltab

Pesquisa uma tabela da tela

@Param
cTarget - Tabela a ser pesquisa
aSearch - aCols 
nPos    - Posição

@author  Lucas Gasparoni
Wagner Soares

@since   04/04/2018
@version 1.0

@Return ( nPes ) - Posição encontrada
*/
//-------------------------------------------------------------------

Static Function Taffiltab( cTarget, aSearch, nPos )

	Local nPes := 0

	nPes := aScan( aSearch, { |x| x[ 1 ] == Alltrim(cTarget) } )

	If nPes == 0
		nPes := nPos
	EndIf

Return ( nPes )

//------------------------------------------------------------------------------------------
/* {Protheus.doc} TafWizard
Monta um wizard para exportar os dados

@Param	
oListBox - Objeto da area de trabalho da tela
nOpc	 - 1(Relac. entre Tabelas); 2(Hist. Atualizações); 3(Diver. Tabelas) ;4(Data Fontes) ;5(Exporta ZIP); 6(Exporta Tabela LOG (_PROTUL))

@author    Ronaldo Tapia
@version   12.1.17
@since     06/04/2018
@protected

@Return ( Nil )
*/
//------------------------------------------------------------------------------------------
Static Function TafWizard(oListBox,nOpc)

	Local oWizard 		:= Nil
	Local aPWiz 		:= {}
	Local aRetWiz		:= {}
	Local nOpcRot		:= 0
	Local aArea			:= GetArea()
	Local cTexto1		:= "Essa rotina irá exportar os dados para um arquivo texto."
	Local cTexto2		:= "Essa rotina irá exportar os dados da tabela de Log (TAF x RET)."
	Local lRet			:= .T.

	Default oListBox    := Nil
	Default nOpc		:= 0
	
	If nOpc == 6 .And. !TAFAlsInDic( "V1V" ) // Valida se a tabela existe no dicionário
		cMsg := "O ambiente do TAF encontra-se desatualizado. Para utilização desta funcionalidade, será necessário executar o compatibilizador de dicionário de dados UPDTAF."
		MsgInfo( cMsg, "Ambiente Desatualizado!" )
		lRet := .F.	
	EndIf

	If lRet
		aAdd(aPWiz,{ 1,"Nome do arquivo",Space(50),"","","","",50,	.T.}) //"Nome do arquivo"
		aAdd(aPWiz,{ 6,"Diretorio de Gravacao",Space(100),"","","",100,.T.,"", "",GETF_LOCALHARD + GETF_RETDIRECTORY }) //"Diretorio de Gravacao"
		aAdd(aRetWiz,Space(50))
		aAdd(aRetWiz,Space(50))
		aAdd(aRetWiz,.F.)
	
		DEFINE WIZARD oWizard TITLE "Exportar Dados" HEADER "Geração de Arquivo Texto" 	MESSAGE "Parâmetros Iniciais..." TEXT Iif( nOpc == 6, cTexto2, cTexto1 ) NEXT {||.T.} FINISH {|| .F. } PANEL
	
		CREATE PANEL oWizard HEADER "Dados do Arquivo" MESSAGE "" BACK {|| .T. } NEXT {|| .T. } FINISH {|| nOpcRot := 1 , .T. } PANEL
	
		ParamBox(aPWiz,"Parâmetros...",@aRetWiz,,,,,,oWizard:GetPanel(2))
	
		ACTIVATE WIZARD oWizard CENTERED
	
		If nOpcRot == 1
			Do Case
			Case nOpc == 1
				FWMsgRun( , { || CursorWait(),TafExpRelac( oListBox, aRetWiz[1], aRetWiz[2] ) }, , "Aguarde! Gerando arquivo..." )
			Case nOpc == 2
				FWMsgRun( , { || CursorWait(),TAFExpPatc( oListBox, aRetWiz[1], aRetWiz[2] ) }, , "Aguarde! Gerando arquivo..." )
			Case nOpc == 3
				FWMsgRun( , { || CursorWait(),TafExp_Fil( oListBox, aRetWiz[1], aRetWiz[2] ) }, , "Aguarde! Gerando arquivo..." )
			Case nOpc == 4
				FWMsgRun( , { || CursorWait(),TafExpFon( oListBox, aRetWiz[1], aRetWiz[2] ) }, , "Aguarde! Gerando arquivo..." )
			Case nOpc == 5
				Processa( {|| TAFGerZIP( Nil, aRetWiz[1], aRetWiz[2] ) }, "Aguarde!", "Inicio do Processamento...")
			Case nOpc == 6
				FWMsgRun( , { || CursorWait(),TafTabLog(aRetWiz[1], aRetWiz[2] ) }, , "Aguarde! Gerando arquivo..." )
			EndCase
		EndIf
	EndIf

	RestArea(aArea)

Return()

//---------------------------------------------------------------------
/*{Protheus.doc} VldURLTSS

Valida URL de configuração do TSS

@Author	Ronaldo Tapia
@Since		05/04/2018
@Version	1.0

@Return aRet
[1] - TSS configurado
[2] - Endereço do TSS
*/
//---------------------------------------------------------------------
Static Function VldURLTSS()

	Local cUrlTSS	:= Alltrim( SuperGetMv('MV_TAFSURL',.F.,"") )
	Local aRet		:= {}
	Local lRet		:= .F.

	If !Empty(cUrlTSS)
		If Upper( Substr( cUrlTSS, 1, 4 ) ) <> "HTTP"
			cUrlTSS := lower( "HTTP://" + cUrlTSS )
		Endif
		lret := .T.
	EndIf

	// Retorna se a URL do TSS esta configurada
	aAdd(aRet,{lRet,cUrlTSS})

Return (aRet)


//---------------------------------------------------------------------
/*{Protheus.doc} VldConTSS

Tela de processamento da chamada da função VldSttTSS

@Author	Ronaldo Tapia
@Since		11/04/2018
@Version	1.0

@Return lRetorno
Conexão com TSS

*/
//---------------------------------------------------------------------
Static Function VldConTSS()

	Local aRetorno  := { .F., "" }
	//FWMsgRun(,{|| CursorWait(),aRetorno := VldSttTSS(),CursorArrow()},,"Aguarde! Verificando conexão com TSS..." )
	Processa( {|| aRetorno := VldSttTSS() }, "Aguarde!", "Verificando conexão com TSS...")

Return(aRetorno)


//---------------------------------------------------------------------
/*{Protheus.doc} VldSttTSS

Valida status de comunicação com o TSS

@Author	Ronaldo Tapia
@Since		11/04/2018
@Version	1.0

@Return lRetorno
Conexão com TSS

*/
//---------------------------------------------------------------------

Static Function VldSttTSS()

	Local cURL      := PadR(GetNewPar("MV_TAFSURL","http://"),250)
	Local oWS
	Local aRetorno  := { .F., "" }

	If !( Empty( SM0->M0_NOMECOM ) .Or. Empty( SM0->M0_ENDENT ) .Or. Empty( SM0->M0_CIDENT ) .Or. Empty( SM0->M0_ESTENT ) .Or. Empty( SM0->M0_CEPENT ) .Or. Empty( SM0->M0_CGC ) )
			
		//Verifica se o servidor da Totvs esta no ar
		oWs := WsSpedCfgNFe():New()
		oWs:cUserToken := "TOTVS"
		oWS:_URL := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		If oWs:CFGCONNECT()
			aRetorno[1] := .T.
		EndIf
	Else
		aRetorno[2] := "Existe(m) campos no cadastro da filial matriz do TAF que não estão preenchidos e são obrigatórios para a correta conexão com o TSS, são eles: Nome Comercial, CNPJ ou CPF, Cidade Fiscal/Entrega, Estado Fiscal/Entrega, CEP Fiscal/Entrega e Código Municipio.  "
	EndIf

Return(aRetorno)


//---------------------------------------------------------------------
/*{Protheus.doc} VldDtCert

Verifica validade do certificado digital

@aParam lConTSS - Verifica se TSS foi conectado com sucesso

@Author	Ronaldo Tapia
@Since		11/04/2018
@Version	1.0

@Return aDataValid - Data validade dos certificados do TSS
*/
//---------------------------------------------------------------------
Static Function VldDtCert(lConTSS)

	Local cURL      := PadR(GetNewPar("MV_TAFSURL","http://"),250)
	Local oWS
	Local lRetorno  := .F.
	Local aDataValid:= {}
	Local nX
	Local cIdEnt 	:= ""

	Default lConTSS := .T.

	If lConTSS
		// Verifica código da entidade
		cIdEnt 	:= AllTrim(TAFRIdEnt())

		//Verifica se o servidor da Totvs esta no ar
		oWs := WsSpedCfgNFe():New()
		oWs:cUserToken := "TOTVS"
		oWs:cID_ENT    := cIdEnt
		oWS:_URL := AllTrim(cURL)+"/SPEDCFGNFe.apw"
		If oWs:CFGCONNECT()
			lRetorno := .T.
		EndIf

		If lRetorno
			// Verifica os certificados
			If oWs:CFGStatusCertificate()
				If Len(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE) > 0
					For nX := 1 To Len(oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE)
						// Verifica a data de validade de todos os certificados
						aAdd(aDataValid,oWs:oWSCFGSTATUSCERTIFICATERESULT:OWSDIGITALCERTIFICATE[nx]:DVALIDTO)
					Next nX
				EndIf
			EndIf
		Else
			aAdd(aDataValid,"TSS não conectado")
		EndIf
	Else
		aAdd(aDataValid,"TSS não conectado")
	EndIf

Return(aDataValid)


//---------------------------------------------------------------------
/*{Protheus.doc} VldVerTSS

Verifica versão do TSS

@aParam lConTSS - Verifica se TSS foi conectado com sucesso

@Author	Ronaldo Tapia
@Since		11/04/2018
@Version	1.0

@Return cVersao - Versão do TSS
*/
//---------------------------------------------------------------------
Static Function VldVerTSS(lConTSS)

	Local cURL      := PadR(GetNewPar("MV_TAFSURL","http://"),250)
	Local oWS
	Local cIdEnt 	:= ""
	Local cVersao	:= ""
	Local lRetorno  := .F.

	Default lConTSS := .T.

	If lConTSS
		// Verifica código da entidade
		cIdEnt 	:= AllTrim(TAFRIdEnt())

		//Verifica se o servidor da Totvs esta no ar
		oWs := WsSpedCfgNFe():New()
		oWs:cUserToken := "TOTVS"
		oWs:cID_ENT    := cIdEnt
		oWS:cVersao    := "0.00"
		oWS:_URL := AllTrim(cURL)+"/SPEDCFGNFe.apw"

		If oWs:CFGCONNECT()
			lRetorno := .T.
		EndIf

		If lRetorno
			// Verifica a versão
			//lOk := oWS:CFGVersao()
			//cVersao        := oWS:cCfgVersaoResult
			lOk := oWS:CFGTSSVERSAO()
			cVersao        := oWS:cCfgTSSVersaoResult
		Else
			cVersao:= "TSS não conectado"
		EndIf
	Else
		cVersao:= "TSS não conectado"
	EndIf

Return(cVersao)


//------------------------------------------------------------------------------------------
/* {Protheus.doc} TafTabValid
Verifica quais tabelas tem a chave forte e se o compartilhamento está igual da tabela PAI 
em todos os níveis

@aParam 
nOpc 1 - Integridade das Tabelas ; 2 - Relacionamento entre Tabelas
lExpRelTab - Define que função foi chamada pela rotina de exportação ZIP

@author    Ronaldo Tapia
@version   12.1.17
@since     06/04/2018
@protected

@return aRetFim
array com as divergencias encontrados ou todos os relacioamentos entre tabelas
*/
//------------------------------------------------------------------------------------------

Static Function TafTabValid(nOpc,lExpRelTab)

	Local aRetTRot   := {}
	Local aGetFunc   := {}
	Local aModel	 := {}
	Local aDependency:= {}
	Local aRetorno   := {}
	Local aDiferenca := {}
	Local aTodos	 := {}
	Local lTabPai    := .T.
	Local lImpTodos  := .T.
	Local aRetFim	 := .T.
	Local cMsg		 := ""
	Local nPos
	Local nx
	Local ny
	Local nj
	Local nw
	Local ni
	Local npos
	Local na
	Local aEsocial   := {}
	Local lFound     := .T.
	Local cBarra     := If(issrvunix(), "/", "\")
	Local cPath	     := GetSrvProfString("StartPath", "") + If( Right( GetSrvProfString("StartPath",""), 1 ) == cBarra, "", cBarra )
	Local cExpRelac := "Relac_Tabelas"
	
	Default lExpRelTab := .F.

	// Verifico se o TAF esta atualizado
	If TafAtualizado(.F.) .And. TAFAlsInDic( "V1O" )

		// Relação das rotinas x Tabelas do TAF para o eSocial - Necessirio validar se as tabelas existem no dicionário de dados
		Aadd(aEsocial,{"TAFA050","C1E" , "C1F" , "CR9" , "CRM" , "CUW" , "CZR"})
		Aadd(aEsocial,{"TAFA253","C92" , "T0Z"})
		Aadd(aEsocial,{"TAFA232","C8R" , "T5N"})
		Aadd(aEsocial,{"TAFA246","C99" , "T03"})
		Aadd(aEsocial,{"TAFA235","C8V" , "T10" , "T11"})
		Aadd(aEsocial,{"TAFA467","T5K"})
		Aadd(aEsocial,{"TAFA236","C8X"})
		Aadd(aEsocial,{"TAFA238","C90" , "CRL"})
		Aadd(aEsocial,{"TAFA389","T04" , "T09"})
		Aadd(aEsocial,{"TAFA051","C1G"})
		Aadd(aEsocial,{"TAFA248","C8W"})
		Aadd(aEsocial,{"TAFA250","C91" , "T6W" , "C9K" , "C9L" , "C9M" , "C9N" , "C9O" , "C9P" , "C9Q" , "C9R" , "CRN" , "T14" , "T6Y" , "T6Z" , "T89"})
		Aadd(aEsocial,{"TAFA413","CRN" , "C91" , "T6C" , "T6D" , "T6E" , "T6F" , "T6G" , "T14" , "T61" , "T6H" , "T6U" , "T6I" , "T6J" , "T6K"})
		Aadd(aEsocial,{"TAFA470","T62" , "T63" , "T6O"})
		Aadd(aEsocial,{"TAFA407","T3P" , "T3Q" , "T3R" , "LE2" , "LE3" , "LE4" , "T5V" , "T5U" , "T5Y" , "T5Z" , "T5X" , "T6P" , "T6Q" , "T6R"})
		Aadd(aEsocial,{"TAFA272","CMR" , "CMS" , "CMT" , "CMV" , "T1Z"})
		Aadd(aEsocial,{"TAFA414","T1M" , "T1N" , "T1O" , "T1P" , "T6B"})
		Aadd(aEsocial,{"TAFA408","T2A" , "T1Y"})
		Aadd(aEsocial,{"TAFA410","T3V" , "T3X"})
		Aadd(aEsocial,{"TAFA477","T72"})
		Aadd(aEsocial,{"TAFA416","T1S"})
		Aadd(aEsocial,{"TAFA303","CU0"})
		Aadd(aEsocial,{"TAFA412","T3Z" , "T2L"})
		Aadd(aEsocial,{"TAFA403","T3A"})
		Aadd(aEsocial,{"TAFA278","C9V" , "C9Y" , "CUP" , "CRQ" , "T3L" , "T80" , "T90"})
		Aadd(aEsocial,{"TAFA275","T1U" , "T3T"})
		Aadd(aEsocial,{"TAFA276","T1V" , "T3U" , "T79" , "T91"})
		Aadd(aEsocial,{"TAFA257","CM0" , "CM1" , "CM2"})
		Aadd(aEsocial,{"TAFA258","C8B" , "C9W" , "CRP"})
		Aadd(aEsocial,{"TAFA261","CM6" , "T6M"})
		Aadd(aEsocial,{"TAFA264","CM9" , "T3S" , "T0Q" , "CMA" , "LEA" , "CMB" , "LEB"})
		Aadd(aEsocial,{"TAFA404","T3B" , "T3C" , "T3D" , "T3N" , "T3O"})
		Aadd(aEsocial,{"TAFA263","CM8"})
		Aadd(aEsocial,{"TAFA267","CMF"})
		Aadd(aEsocial,{"TAFA266","CMD" , "T06" , "T3G" , "T05" , "T15" , "T16" , "T5I" , "T5J" , "T5Q" , "T5S" , "T88" , "C9J" , "T3H"})
		Aadd(aEsocial,{"TAFA279","C9V" , "T2F" , "CUU"})
		Aadd(aEsocial,{"TAFA277","T0F"})
		Aadd(aEsocial,{"TAFA280","T92" , "C9J" , "CMK" , "T3I" , "T3J" , "T3H" , "T15" , "T16"})
		Aadd(aEsocial,{"TAFA469","T5T"})
		Aadd(aEsocial,{"TAFA269","CMJ"})
		Aadd(aEsocial,{"TAFA423","T2M" , "T2N" , "T2O" , "T2P" , "T2Q" , "T2R" , "T2S"})
		Aadd(aEsocial,{"TAFA422","T2G" , "T2H" , "T2I" , "T2J"})
		Aadd(aEsocial,{"TAFA425","T2V" , "T2X" , "T70" , "T2Y" , "T2Z" , "T0A" , "T0B" , "T0C" , "T0D" , "T0E"})
		Aadd(aEsocial,{"TAFA426","T0G" , "T0H"})
		Aadd(aEsocial,{"TAFA484","T87"})

		// Carrega todas as rotinas e tabelas pais
		aRetTRot := TafRotinas()
		
		// Algumas funções vem duplicadas do TafRotinas(), sendo assim, não incluo as funções duplicadas
		For npos := 1 to Len(aRetTRot)
			If aScan( aGetFunc, {|x| x[1] == aRetTRot[npos][1] } ) == 0
				aAdd(aGetFunc,aRetTRot[npos])
			EndIf
		Next npos

		// Posiciono no SX2 para buscar o compartilhamento da tabela Pai
		dbSelectArea("SX2")
		SX2->(dbSetOrder(1))
		
		ProcRegua(Len(aGetFunc))

		// Busco as tabelas filhas através das dependencias
		For nx := 1 To Len(aGetFunc)
		
			If len(aGetFunc[nx]) <> Nil
		
				IncProc( "Verificando rotina: " + aGetFunc[nx][1]) //"Verificando rotina: "
				
				lFound := .T. // Variável de controle de busca
	
				// Procuro a mesma rotina no array aEsocial
				nPos := aScan( aEsocial, {|x| x[1] == aGetFunc[nx][1] } )

				If nPos > 0
					For ni := 2 to Len(aEsocial[nPos])
						If !TAFAlsInDic( aEsocial[nPos][ni] ) //Verifico se a tabela existe
							lFound := .F.
						EndIf
					Next ni
				EndIf
				
				// Validação para remover as funções em MVC sem model declarado
				If aGetFunc[nx][1] == "TAFA420" .Or. aGetFunc[nx][1] == "TAFA421" .Or. aGetFunc[nx][1] == "TAFA496" .Or. aGetFunc[nx][1] == "TAFA493";
						.Or. aGetFunc[nx][1] == "TAFA497"
					lFound := .F.
				EndIf
	
				// Se encontrei a tabela, carrego o model para buscar as dependencias
				If lFound .and. FindFunction( aGetFunc[nx][1] )
					
					oModel   := FWLoadModel( aGetFunc[nx][1] )
					aModel   := oModel:GetDependency()
					aDependency := {}
					For ny := 1 To Len(aModel[1][4])
						// Busco os compartilhamentos das tabelas filhas
						If SX2->(DBSeek(SubStr(aModel[1][4][ny][2],7,3)))
							aAdd(aDependency,{SubStr(aModel[1][4][ny][2],7,3),SX2->X2_MODO,SX2->X2_MODOUN,SX2->X2_MODOEMP})
						EndIf
						If Len(aModel[1][4][ny][4]) > 0
							For na := 1 to Len(aModel[1][4][ny][4])
								If SX2->(DBSeek(SubStr(aModel[1][4][ny][4][na][2],7,3)))
									aAdd(aDependency,{SubStr(aModel[1][4][ny][4][na][2],7,3),SX2->X2_MODO,SX2->X2_MODOUN,SX2->X2_MODOEMP})
								EndIf
							Next na
						EndIf
					Next ny
					// Posiciono na X2 para buscar o compartilhamento das tabelas
					If SX2->(DBSeek(SubStr(aModel[1][2],7,3)))
						aAdd(aRetorno,{{aGetFunc[nx][3],SX2->X2_NOME,SX2->X2_MODO,SX2->X2_MODOUN,SX2->X2_MODOEMP},aDependency})
					EndIf
	
					// Destruo o model
					If type('oModel') <> 'U'
						oModel:Destroy()
					Endif
				EndIf
			EndIf
		Next nx

		// Percorro todo o array aRetono validando a diferença nos compartilhamentos
		For nj := 1 to Len(aRetorno)
			lTabPai   := .T.
			lImpTodos := .T.
			For nw := 1 to Len(aRetorno[nj][2])
				If Len(aRetorno[nj][2]) > 0 .And. aRetorno[nj][1][3] + aRetorno[nj][1][4] + aRetorno[nj][1][5] <> aRetorno[nj][2][nw][2] + aRetorno[nj][2][nw][3] + aRetorno[nj][2][nw][4]
					If lTabPai
						// Adiciono as diferenças
						aAdd(aDiferenca,{aRetorno[nj][1][1] + " - " + Alltrim(aRetorno[nj][1][2]),aRetorno[nj][1][3], aRetorno[nj][1][4], aRetorno[nj][1][5]})
						If lImpTodos
							// Adiciono todos os registros
							aAdd(aTodos,{aRetorno[nj][1][1] + " - " + Alltrim(aRetorno[nj][1][2]),aRetorno[nj][1][3], aRetorno[nj][1][4], aRetorno[nj][1][5]})
						EndIf
						lTabPai := .F.
					EndIf
					aAdd(aDiferenca,{aRetorno[nj][2][nw][1],aRetorno[nj][2][nw][2], aRetorno[nj][2][nw][3], aRetorno[nj][2][nw][4]})
				Elseif lImpTodos
					aAdd(aTodos,{aRetorno[nj][1][1] + " - " + Alltrim(aRetorno[nj][1][2]),aRetorno[nj][1][3], aRetorno[nj][1][4], aRetorno[nj][1][5]})
					lImpTodos := .F.
				EndIf
				If Len(aRetorno[nj][2]) > 0
					aAdd(aTodos,{aRetorno[nj][2][nw][1],aRetorno[nj][2][nw][2], aRetorno[nj][2][nw][3], aRetorno[nj][2][nw][4]})
				EndIf
			Next nw
		Next nj

		If !lExpRelTab
			If nOpc == 1
				If Len(aDiferenca) > 0
				// Monta tela com as divergências				
					oListEnd := TAFLisInfo( .T., {'Tabela','Empresa','Unidade de Negócio','Filial'}, aDiferenca, {100,35,60,25}, "Analise de Dados - Compartilhamento entre Tabelas", .T., .F. )
				ElseIf Len(aDiferenca) == 0 .And. Len(aTodos) > 0
					If MsgYesNo( "Relacionamento entre tabelas validados com sucesso, não foram encontradas divergências. Deseja visualizar todos os relacionamentos entre tabelas?", "Atenção" )
					// Monta tela com todos os relacionamentos
						oListEnd := TAFLisInfo( .T., {'Tabela','Empresa','Unidade de Negócio','Filial'}, aDiferenca, {100,35,60,25}, "Analise de Dados - Compartilhamento entre Tabelas", .T., .T.)
					EndIf
				EndIf
			ElseIf Len(aTodos) > 0
			// Monta tela com todos os relacionamentos
				oListEnd := TAFLisInfo( .T., {'Tabela','Empresa','Unidade de Negócio','Filial'}, aTodos, {100,35,60,25}, "Analise de Dados - Compartilhamento entre Tabelas", .T., .T.,)
			EndIf
		ElseIf Len(aDiferenca) > 0
			TafExpRelac(Nil,cExpRelac,cPath,aDiferenca,lExpRelTab)
		EndIf
	Else
		cMsg := "O ambiente do TAF encontra-se desatualizado. Para utilização desta funcionalidade, será necessário executar o compatibilizador de dicionário de dados UPDTAF."
		MsgInfo( cMsg, "Ambiente Desatualizado!" )
	EndIf

	// Defino qual o retorno da função (Mostrar só as diferenças ou todos os registros)
	If nOpc == 1
		aRetFim := aClone( aDiferenca )
	Else
		aRetFim := aClone( aTodos )
	EndIf

Return(aRetFim)


//------------------------------------------------------------------------------------------
/* {Protheus.doc} TafExpRelac
Exporta as diferenças no compartilhamento das tabelas

@Param	
oListBox  - Objeto da area de trabalho da tela
cNomeArq  - Nome do arquivo para gravação
cCaminho  - Diretório para gravação
aInfRelT  - Array com os dados
lExpRelT  - Define que foi chamada pela rotina de exportação ZIP 

@author    Ronaldo Tapia
@version   12.1.17
@since     06/04/2018
@protected

@Return ( Nil )
*/
//------------------------------------------------------------------------------------------
Static Function TafExpRelac(oListBox,cNomeArq,cCaminho,aInfRelT,lExpRelT)

	Local cTexto	:= ""
	Local nHandle	:= 0
	Local cFileTxt	:= ""
	Local lRetorno	:= .T.
	Local cFile		:= ""
	Local nx
	
	Default oListBox := Nil
	Default cNomeArq := ""
	Default cCaminho := ""
	Default aInfRelT := {}
	Default lExpRelT := .F.

	cCaminho := AllTrim(cCaminho)
	
	If oListBox <> Nil
		aInfRelT := oListBox:aArray
	EndIf

	If Empty(cNomeArq) .And. Empty(cCaminho)
		Aviso("GeraArquivo", "Parametros em Branco, verifique!", {"Ok"}) // "GeraArquivo" ## "Parametros em Branco, verifique!" ## "Ok"
		lRetorno := .F.
	EndIf

	If Len(aInfRelT) < 0
		lRetorno := .F.
	EndIf

	If lRetorno
		cTexto := "----------------------------------------------------------------------------------------------------------------------"
		cTexto += _CRLF
		cTexto += "                         				TAF - Relacionamento entre Tabelas" // "                         TAF - Relacionamento entre Tabelas"
		cTexto += _CRLF
		cTexto += "----------------------------------------------------------------------------------------------------------------------"
		cTexto += _CRLF + _CRLF

		cTexto += "Tabela                                                 Empresa     Unidade de Negocio     Filial"
		cTexto += _CRLF
		For nx := 1 To Len(aInfRelT)
			cTexto += OEMToANSI(PADR((aInfRelT[nx][1]),45)) + "            " + cValtoChar(aInfRelT[nx][2]) + "                 " + (aInfRelT[nx][3]) + "                " + (aInfRelT[nx][4])
			cTexto += _CRLF
		Next nx

		cFile    := Alltrim(cNomeArq) + ".txt"
		cFileTxt := cCaminho + cFile

		// Cria arquivo texto
		nHandle := MsFCreate(cFileTxt)

		If nHandle < 0
			Aviso("Geração de Arquivo Texto","Não foi possível criar o arquivo: " + cFile + "." + " Erro: " + IIf(cValToChar( FError() ) == "13", "Sem permissão de acesso ao diretório, verifique!",cValToChar( FError() )),{"Ok"},3) // "Geração de Arquivo Texto" ## "Não foi possível criar o arquivo: " ## "Erro: " ## "Ok"
		Else
			WrtStrTxt(nHandle,cTexto)
			If !lExpRelT
				Aviso("Geração de Arquivo Texto","Arquivo: " + cFile + " " + "gerado com sucesso no Diretório: " + Alltrim(cCaminho) + ".",{"Ok"},3) // "Geração de Arquivo Texto" ## "Arquivo: " ## "gerado com sucesso no Diretório: " ## "Ok"
			EndIf
		EndIf

		FClose(nHandle)
	EndIf

Return()


//------------------------------------------------------------------------------------------
/* {Protheus.doc} TafAplPat
Retorna o histórico de atualizações aplicadas no RPO

@Param	
lExpPatc  - Identifica que foi chamada pela rotina de exportação de fontes

@author    Ronaldo Tapia
@version   12.1.17
@since     16/04/2018
@protected

@Return aDados - Array com dados dos pacotes aplicados no RPO
*/
//------------------------------------------------------------------------------------------
Static Function TafAplPat(lExpPatc)
	
	Local aData  := {}
	Local aDados := {}
	Local nx
	Local cBarra     := If(issrvunix(), "/", "\")
	Local cPath	     := GetSrvProfString("StartPath", "") + If( Right( GetSrvProfString("StartPath",""), 1 ) == cBarra, "", cBarra )
	Local cExpAtAmb := "Atualiza_Ambiente"
	
	Default lExpPatc := .F.
	
	// Proteção para macroexecutar a função GetRpoLog pois o Robo de compilação não possui a função
	If FindFunction("GetRpoLog")
		aData := &("GetRpoLog()")
	EndIf
	
	ProcRegua(Len(aData))

	If len(aData) > 2
		For nx := 3 To Len(aData)
			IncProc( "Verificando atualização: " + aData[nx][1]) //"Verificando atualização: "
			aAdd(aDados,{cValtoChar(aData[nx][1]),cValtoChar(aData[nx][2]),cValtoChar(aData[nx][4]),cValtoChar(aData[nx][6]),aData[nx]})
		Next nx
	EndIf
	
	// Monta tela para exibir os dados dos fontes
	If !lExpPatc
		If Len(aDados) > 0
			oListEnd := TAFLisInfo( .T., {'Nome do patch','Data de geração do patch','Data de aplicação do patch','Número de programas'}, aDados, {75,75,75,75}, "Analise de Dados - Histórico de Atualizações", .F., .F. , .T.)
		Else
			MsgInfo("Não foram aplicadas patchs neste ambiente!")
		EndIf
	Else
		TAFExpPatc(Nil,cExpAtAmb,cPath,aDados,lExpPatc)
	EndIf

Return (aDados)


//------------------------------------------------------------------------------------------
/* {Protheus.doc} TAFExpPatc
Exporta o histórico de atualizações

@Param	
oListBox  - Objeto da area de trabalho da tela
cNomeArq  - Nome do arquivo para gravação
cCaminho  - Diretório para gravação
aInfPatc  - Array com os dados
lExpPatc  - Define se a rotina foi chamada pela rotina de exportação ZIP

@author    Ronaldo Tapia
@version   12.1.17
@since     16/04/2018
@protected

@Return ( Nil )
*/
//------------------------------------------------------------------------------------------
Static Function TAFExpPatc(oListBox,cNomeArq,cCaminho,aInfPatc,lExpPatc)

	Local cTexto	:= ""
	Local nHandle	:= 0
	Local cFileTxt	:= ""
	Local lRetorno	:= .T.
	Local cFile		:= ""
	Local nx
	Local ny

	Default oListBox := Nil
	Default cNomeArq := ""
	Default cCaminho := ""
	Default aInfPatc := {}
	Default lExpPatc := .F.

	cCaminho := AllTrim(cCaminho)
	
	If oListBox <> Nil
		aInfPatc := oListBox:aArray
	EndIf

	If Empty(cNomeArq) .And. Empty(cCaminho)
		Aviso("GeraArquivo", "Parametros em Branco, verifique!", {"Ok"}) // "GeraArquivo" ## "Parametros em Branco, verifique!" ## "Ok"
		lRetorno := .F.
	EndIf

	If lRetorno
		cTexto := "----------------------------------------------------------------------------------------------------------------------"
		cTexto += _CRLF
		cTexto += "                         				RPO - Histórico de Atualizações" // "                         RPO - Histórico de Atualizações"
		cTexto += _CRLF
		cTexto += "----------------------------------------------------------------------------------------------------------------------"
		cTexto += _CRLF + _CRLF

		cTexto += "Quantidade de paths aplicados: " + cValtoChar(Len(aInfPatc))
		cTexto += _CRLF + _CRLF
		For nx := 1 To Len(aInfPatc)
			cTexto += "Nome do patch                 Data de geração do patch         Data de aplicação do patch          Número de programas"
			cTexto += _CRLF
			cTexto += aInfPatc[nx][1] + "                  " + aInfPatc[nx][2] + "                       " + aInfPatc[nx][3] + "                          " + aInfPatc[nx][4]
			cTexto += _CRLF + _CRLF
			cTexto += "Fonte                          Data"
			cTexto += _CRLF
			For ny := 7 to Len(aInfPatc[nx][5])
				If ValType(aInfPatc[nx][5][ny]) == "A"
					cTexto += PADR(aInfPatc[nx][5][ny][1],20) + "             " + cValtoChar(aInfPatc[nx][5][ny][2])
					cTexto += _CRLF
				EndIf
			Next ny
			cTexto += _CRLF + _CRLF
		Next nx

		cFile    := Alltrim(cNomeArq) + ".txt"
		cFileTxt := cCaminho + cFile

		// Cria arquivo texto
		nHandle := MsFCreate(cFileTxt)

		If nHandle < 0
			Aviso("Geração de Arquivo Texto","Não foi possível criar o arquivo: " + cFile + "." + " Erro: " + IIf(cValToChar( FError() ) == "13", "Sem permissão de acesso ao diretório, verifique!",cValToChar( FError() )),{"Ok"},3) // "Geração de Arquivo Texto" ## "Não foi possível criar o arquivo: " ## "Erro: " ## "Ok"
		Else
			WrtStrTxt(nHandle,cTexto)
			If !lExpPatc
				Aviso("Geração de Arquivo Texto","Arquivo: " + cFile + " " + "gerado com sucesso no Diretório: " + Alltrim(cCaminho) + ".",{"Ok"},3) // "Geração de Arquivo Texto" ## "Arquivo: " ## "gerado com sucesso no Diretório: " ## "Ok"
			EndIf
		EndIf

		FClose(nHandle)
	EndIf

Return()



//------------------------------------------------------------------------------------------
/* {Protheus.doc} TAFGerZIP
Exporta todas as informações da tela para um arquivo ZIP

@author    Ronaldo Tapia
@version   12.1.17
@since     17/04/2018
@protected

@Return ( Nil )
*/
//------------------------------------------------------------------------------------------
Static Function TAFGerZIP(oListBox,cNome,cCaminho)

	Local cTexto	:= ""
	Local nHandle	:= 0
	Local cFileTxt	:= ""
	Local ni		:= 0
	Local nx		:= 0
	Local cBarra    := If(issrvunix(), "/", "\")
	Local cRootPatch:= GetSrvProfString("RootPath", "") + If( Right( GetSrvProfString("RootPath",""), 1 ) == cBarra, "", cBarra )
	Local cPath	    := GetSrvProfString("StartPath", "") + If( Right( GetSrvProfString("StartPath",""), 1 ) == cBarra, "", cBarra )
	Local cRemotePath := GetRemoteIniName()
	Local nAt 	 	:= At(cBarra+'BIN',Upper(cRemotePath))
	Local cNomeArq	:= "Diagnostico_TAF.txt"
	Local aURLTSS	:= {}
	Local lConTSS	:= .F.
	Local aValCert  := {}
	Local cVerTSS	:= ""
	Local aRetAtu	:= {}
	Local cEndWbs   := ""
	Local lExisWbs  := .F.
	Local lRetWbs   := .F.
	Local xPort     := 0
	Local cVerESoc	:= ""
	Local cAutoCon	:= GetNewPar( "MV_VAUTCON", 1000 )
	Local aInfDbTa  := VldDbATAF()
	Local aInfDbWs  := VldDbAWS()
	Local cDataLib  :=	""
	Local lTopMemo	:= VldMemoMega()
	Local aDifer_Fil:= {}
	Local aAtuAmbi  := {}
	Local aArquivos	:= {}
	Local nRet		:= 0
	Local cDirFile	:= Alltrim(cNome)+".zip"
	Local lRetorno	:= .T.
	Local cAutoRec	:= ""
	Local aWebApp   := ""
	Local aRetTSS   := {}
	Local bOk
	
	Default oListBox := Nil
	Default cNome    := ""
	Default cCaminho := ""
	
	cCaminho := AllTrim(cCaminho)
		
	If Empty(cNome) .And. Empty(cCaminho)
		Aviso("GeraArquivo", "Parametros em Branco, verifique!", {"Ok"}) // "GeraArquivo" ## "Parametros em Branco, verifique!" ## "Ok"
		lRetorno := .F.
	EndIf
	
	If lRetorno
		cTexto := "----------------------------------------------------------------------------------------------------------------------"
		cTexto += _CRLF
		cTexto += "                         				TAF - Diagnóstico de Ambiente" // "                         TAF - Diagnóstico de Ambiente"
		cTexto += _CRLF
		cTexto += "----------------------------------------------------------------------------------------------------------------------"
		cTexto += _CRLF + _CRLF
	
		IncProc("Gravando informações do ambiente") //"Gravando informações do ambiente"

		/********************************************************************/
		cTexto += "Informações da Release corrente no ambiente do TAF"
		cTexto += _CRLF
		cTexto += "------------------------------------------------------------"
		/********************************************************************/
		cTexto += _CRLF
		cTexto += "Versão do Dicionário de Dados do TAF: " + VldDicion()
		cTexto += _CRLF
		cTexto += "Versão do Repositório de fontes do TAF: " + VldRPO()

		cTexto += _CRLF + _CRLF + _CRLF
		/********************************************************************/
		cTexto += "Informações da última atualização realizada no ambiente do TAF"
		cTexto += _CRLF
		cTexto += "------------------------------------------------------------"
		/********************************************************************/
		cTexto += _CRLF
		If FindFunction( "EngRefTaf" )
			aRetAtu := EngRefTaf()
			cTexto += "Release: " + aRetAtu[1]
			cTexto += _CRLF
			cTexto += "Data: " + DToC( aRetAtu[3])
			cTexto += _CRLF
			cTexto += "Este ambiente possui todas as correções liberadas no TAF até o dia: " + DToC( aRetAtu[2] )
		Else
			cTexto += "Ambiente Desatualizado"
		EndIf

		cTexto += _CRLF + _CRLF + _CRLF
		/********************************************************************/
		cTexto += "Informações do WebService(Integração do ERP com o TAF)"
		cTexto += _CRLF
		cTexto += "------------------------------------------------------------"
		/********************************************************************/
		cTexto += _CRLF
		cEndWbs := alltrim( VldWS())
		If !Empty( cEndWbs )
			xPort := Substr( SubStr( cEndWbs, 6, Len(cEndWbs) ), AT( ":", SubStr( cEndWbs, 6, Len(cEndWbs) ) ) + 1, 4 )
			If IsNumeric( xPort )
				lExisWbs := !Empty( SubStr( cEndWbs, AT( ":", SubStr( cEndWbs, 6, Len(cEndWbs) ) ) + 6, Len( cEndWbs ) )  )
				If lExisWbs
					cTexto += "Web Service Configurado corretamente para integração com o ERP"
					cTexto += _CRLF
					cTexto += "Endereço do WS:" + cEndWbs
					cTexto += _CRLF
					If lRetorno
						cTexto += "Status do Serviço: Em execução"
					Else
						cTexto += "Status do Serviço: Parado"
					EndIf
				Else
					cTexto += "Web Service não Encontrado - O serviço pode estar em outro ip e porta diferentes da instalação padrão"
				EndIf
			Else
				cTexto += "Porta do Web Service não encontrada no appserver.ini, verifique a seção [HTTPREST]"
			EndIf
		Else
			cTexto += "Web Service não Encontrado/Configurado para integração com o ERP"
		EndIf
	
		cTexto += _CRLF + _CRLF + _CRLF
		/********************************************************************/
		cTexto += "Informações do TSS"
		cTexto += _CRLF
		cTexto += "------------------------------------------------------------"
		/********************************************************************/
		cTexto += _CRLF
		
		aRetTSS := VldConTSS()
		If aRetTSS[1]
			cTexto += "Status TSS: Conectado"
			cTexto += _CRLF
		Else
			cTexto += "Status TSS: Não Conectado"
			cTexto += _CRLF
		EndIf
			
		aURLTSS := VldURLTSS()
		Iif( len(aURLTSS) > 0, cTexto += "URL de configuração do TSS: " + aURLTSS[1][2], cTexto += "URL de configuração do TSS não configurada" )
		cTexto += _CRLF
			
		aValCert := VldDtCert(aRetTSS[1])
		If len(aValCert) >= 3
			For ni := 1 to Len(aValCert[3])
				cTexto += "Validade do certificado digital: " + cValToChar(aValCert[3][1])
				cTexto += _CRLF
			Next ni
		Else
			cTexto += "Validade do certificado digital: Certificado digital não encontrado no TSS. Utilize a Wizard de comunicação do TAF com o TSS para o envio do certificado digital"
			cTexto += _CRLF
		EndIf
	
		If aRetTSS[1]
			cVerTSS := VldVerTSS(aRetTSS[1])
			cTexto += "Versão do TSS: " + cVerTSS
		Else
			cTexto += "Status TSS: Não Conectado"
			cTexto += _CRLF
		EndIf
		
		If !Empty( aRetTSS[2] )
			cTexto += "Existe(m) campos no cadastro da filial matriz do TAF que não estão preenchidos e são obrigatórios para a correta conexão com o TSS,"
			cTexto += _CRLF
			cTexto += "são eles: Nome Comercial, CNPJ ou CPF, Cidade Fiscal/Entrega, Estado Fiscal/Entrega, CEP Fiscal/Entrega e Códogp do Município."
		EndIf
			
		cTexto += _CRLF + _CRLF + _CRLF
		/********************************************************************/
		cTexto += "Resultado da análise do ambiente"
		cTexto += _CRLF
		cTexto += "------------------------------------------------------------"
		/********************************************************************/
		cTexto += _CRLF
	
		cVerESoc := VldLayeSo()
		cTexto += "Versão do layout do e-Social na base TAF: " + cVerESoc
		cTexto += _CRLF
	
		cTexto += "Tabelas Auto-Contidas: " + cValtoChar(cAutoCon)
		cTexto += _CRLF
	
		cTexto += "Totvs Application Server: " + GetBuild()
		cTexto += _CRLF
	
		Iif( !Empty( aInfDbTa[1,1] ), cTexto += "Totvs DbAccess - TAF: Configurado no IP: " + Alltrim(aInfDbTa[1,1]) + " - Porta: " + Alltrim(aInfDbTa[1,2]),"Não localizado")
		cTexto += _CRLF
	
		Iif( !Empty( aInfDbWs[1,1] ), cTexto += "Totvs DbAccess - WS: Configurado no IP: " + Alltrim(aInfDbWs[1,1]) + " - Porta: " + Alltrim(aInfDbWs[1,2]),"Não localizado")
		cTexto += _CRLF
				
		If FindFunction( "__FWLibVersion" ) //Disponével somente a partir da label 20151008
			cData := __FWLibVersion()
			cTexto += "LIB:" + cData
		Else
		//Verifica data de um fonte da LIB que foi alterado na release 12.1.005
			cData := DToS( GetAPOInfo( "PROTHEUSFUNCTIONMVC.PRX" )[4] )
			cTexto += "LIB:" + cData
		EndIf
		cTexto += _CRLF
	
		If lTopMemo
			cTexto += "TopMemoMega Habilitado"
		Else
			cTexto += "TopMemoMega Desabilitado"
		EndIf
		
		cTexto += _CRLF
		Iif( Empty( cAutoRec := VldAutoRec() ), cTexto += "Auto Recno: Não se Aplica", cTexto += "Auto Recno: " + cAutoRec)
		
		cTexto += _CRLF
		aWebApp := VldWebApp()
		Iif( !Empty( aWebApp[1] ), cTexto +="WebApp Configurado no IP: " + getServerIP() + " - Porta:" + aWebApp[1], cTexto += "Configuração não encontrada"  )
	
		IncProc("Gravando dados dos fontes") //"Gravando dados dos fontes"
	
	// Cria arquivo com diagnóstico dos Fontes
		TafListaFontes(.T.)
		If File(cRootPatch + 'system' + cBarra + "Fontes.txt")
			aAdd(aArquivos,cPath+"Fontes.txt")
		EndIf	
	
	// Cria arquivo caso haja divergências entre campos de _FILIAL
		aDifer_Fil := TafCheckFil(.T.)
		If Len(aDifer_Fil) == 0
			cTexto += _CRLF + _CRLF + _CRLF
			cTexto += "Resultado da análise dos campos _FILIAL"
			cTexto += _CRLF
			cTexto += "------------------------------------------------------------"
			cTexto += _CRLF
			cTexto += "Não foram encontradas diferenças de tamanho dos campos de Filial"
		Else
			If File(cRootPatch + 'system' + cBarra + "Dif_Filial.txt")
				aAdd(aArquivos,cPath+"Dif_Filial.txt")		
			EndIf	
		EndIf
	
	// Cria arquivo caso haja divergências entre compartilhamentos de tabelas
	// Verifico se o TAF esta atualizado
		If TafAtualizado(.F.) .And. TAFAlsInDic( "V1O" )
			TafTabValid(1,.T.)
			If File(cRootPatch + 'system' + cBarra + "Relac_Tabelas.txt")
				aAdd(aArquivos,cPath+"Relac_Tabelas.txt")
			EndIf
		Else
			cTexto += _CRLF + _CRLF + _CRLF
			cTexto += "Resultado da análise dos relacionamentos entre tabelas do TAF"
			cTexto += _CRLF
			cTexto += "------------------------------------------------------------"
			cTexto += _CRLF
			cTexto += "Não foi possível avaliar, uma vez que, o ambiente encontra-se desatualizado"
		EndIf
	
		aAtuAmbi := TafAplPat(.T.)
		If Len(aAtuAmbi) == 0
			cTexto += _CRLF + _CRLF + _CRLF
			cTexto += "Resultado da análise do histórico do RPO"
			cTexto += _CRLF
			cTexto += "------------------------------------------------------------"
			cTexto += _CRLF
			cTexto += "Não foram aplicados patchs neste ambiente"
		Else
			If File(cRootPatch + 'system' + cBarra + "Atualiza_Ambiente.txt")
				aAdd(aArquivos,cPath+"Atualiza_Ambiente.txt")
			EndIf
		EndIf
		cTexto += _CRLF + _CRLF + _CRLF
		
		// Copia o console.log se estiver configurado na pasta padrão de instalação
		If !Empty( cRemotePath )
			cTafAppServer :=  Substr(cRemotePath,1,nAt) + 'bin'+cBarra+'appserver'+cBarra
			cWsAppServer :=  Substr(cRemotePath,1,nAt) + 'bin'+cBarra+'app'+cBarra
			
			If File( cTafAppServer + "console.log" )
				__CopyFile( cTafAppServer + "console.log", cPath + "consoleTAF.log" )
				If File(cRootPatch + 'system' + cBarra + "consoleTAF.log")
					aAdd(aArquivos,cPath+"consoleTAF.log")
				EndIf
			Else
				cTexto += "Console.log do TAF não encontrado no diretório padrão de instalação"
				cTexto += _CRLF
			EndIf
		
			If File( cWsAppServer + "console.log" )
				__CopyFile( cWsAppServer + "console.log", cPath + "consoleWS.log" )
				If File(cRootPatch + 'system' + cBarra + "consoleWS.log")
					aAdd(aArquivos,cPath+"consoleWS.log")
				EndIf
			Else
				cTexto += "Console.log do WS não encontrado no diretório padrão de instalação"
				cTexto += _CRLF
			EndIf
		Else
			cTexto += "Console.log"
			cTexto += _CRLF
			cTexto += "------------------------------------------------------------"
			cTexto += "Console.log não copiado pois o caminho não foi encontrado"
		EndIf
		
		IncProc("Finalizando geração do arquivo") //"Finalizando geração do arquivo"
	
	// Cria arquivo texto
		cFileTxt := cPath + cNomeArq
		nHandle := MsFCreate(cFileTxt)

		If nHandle < 0
			Aviso("Geração de Arquivo Texto","Não foi possível criar o arquivo: " + cNomeArq + "." + " Erro: " + IIf(cValToChar( FError() ) == "13", "Sem permissão de acesso ao diretório, verifique!",cValToChar( FError() )),{"Ok"},3) // "Geração de Arquivo Texto" ## "Não foi possível criar o arquivo: " ## "Erro: " ## "Ok"
		Else
			WrtStrTxt(nHandle,cTexto)
			aAdd(aArquivos,cPath+cNomeArq)	
		EndIf

		FClose(nHandle)
	
	// Gera arquivo ZIP
		nRet := &("FZip(cPath+cDirFile,aArquivos,cPath)")

	// Move o arquivo para o diretório especificado pelo usuário
		bOk := CpyS2T( cPath+cDirFile, cCaminho,.F. )

		If nRet!=0 .Or. !bOk
			MsgStop("Não foi possível criar o arquivo zip. Verifique permissões de usuário no diretório escolhido!")
		Else
			Aviso("Geração de Arquivo ZIP","Arquivo: " + cDirFile + " " + "gerado com sucesso no Diretório: " + cCaminho + ".",{"Ok"},3) // "Geração de Arquivo Texto" ## "Arquivo: " ## "gerado com sucesso no Diretório: " ## "Ok"
		EndIf
		
		// Apaga arquivos
		For nx := 1 to Len(aArquivos)
			If File(aArquivos[nx])
				FERASE(aArquivos[nx])
			EndIf
		Next nx
		If File(cDirFile)
			FERASE(cDirFile)
		EndIf
	EndIf

Return()


//------------------------------------------------------------------------------------------
/* {Protheus.doc} TafTabLog
Copia tabela de log de alteração manual de protocolo (campo _PROTUL)

@Param	
cNomeArq  - Nome do arquivo para gravação
cCaminho  - Diretório para gravação

@author    Ronaldo Tapia
@version   12.1.17
@since     10/05/2018
@protected

@Return ( Nil )
*/
//------------------------------------------------------------------------------------------
Static Function TafTabLog(cNomeArq,cCaminho)

	Local lRetorno  := .T.
	Local cBarra    := If(issrvunix(), "/", "\")
	Local cRootPatch:= GetSrvProfString("RootPath", "") + If( Right( GetSrvProfString("RootPath",""), 1 ) == cBarra, "", cBarra )
	Local cPath	    := GetSrvProfString("StartPath", "") + If( Right( GetSrvProfString("StartPath",""), 1 ) == cBarra, "", cBarra )
	Local cArquivo  := "Log_PROTUL.dtc"
	Local cArqZip   := Alltrim(cNomeArq)+".zip"
	Local cFile     := cPath + cArquivo
	Local aZip		:= {}
	Local bOk

	Default cNomeArq := ""
	Default cCaminho := ""

	cCaminho := AllTrim(cCaminho)

	If Empty(cNomeArq) .And. Empty(cCaminho)
		Aviso("GeraArquivo", "Parametros em Branco, verifique!", {"Ok"}) // "GeraArquivo" ## "Parametros em Branco, verifique!" ## "Ok"
		lRetorno := .F.
	EndIf
	
	If lRetorno
		// Apago arquivo caso já exista
		If File(cFile)
			If FERASE(cFile) == -1
				MsgStop('Falha na deleção do Arquivo ( FError'+str(ferror(),4)+             ') ' + cFile)
				Return .T.
			EndIf
		EndIf
	
		dbSelectArea("V1V")
		dbGoTop()
		dbSetOrder(1)
		
		// Copio os registros
		COPY TO &cFile
		
		// Gera arquivo ZIP
		aAdd(aZip,cPath+cArquivo)
		nRet := &("FZip(cPath+cArqZip,aZip,cPath,'Totvs@85347')")
		
		// Move o arquivo para o diretório especificado pelo usuário
		bOk := CpyS2T( cPath+cArqZip, cCaminho,.F. )
	
		If !bOk
			MsgStop("Não foi possível criar o arquivo zip. Verifique permissões de usuário no diretório escolhido!")
		Else
			Aviso("Tabela de LOG","Arquivo gerado com sucesso no Diretório: " + cCaminho + ".",{"Ok"},3) // "Arquivo gerado com sucesso no Diretório: " ## "Ok"
		EndIf
	EndIf
	
	// Apaga arquivos do cPath
	If File(cArquivo)
		FERASE(cArquivo)
	EndIf
	If File(cArqZip)
		FERASE(cArqZip)
	EndIf

Return