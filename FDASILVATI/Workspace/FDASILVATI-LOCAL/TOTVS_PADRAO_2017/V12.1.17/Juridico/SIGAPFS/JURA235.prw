#INCLUDE "JURA235.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA235
Solicitação de Despesa

@author Jorge Luis Branco Martins Junior
@since 20/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA235()
Local oBrowse   := Nil
Local cLojaAuto := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) // Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 ) // "Solicitação de Despesa"
oBrowse:SetAlias( "NZQ" )
oBrowse:SetLocate()
Iif(cLojaAuto == "1", JurBrwRev(oBrowse, "NZQ", {"NZQ_CLOJA"}), )
oBrowse:SetFilterDefault( "NZQ_CPART == '"+JURUSUARIO(__CUSERID)+"'" )

//-----------------------------
// Adiciona legenda no Browse
//-----------------------------
oBrowse:AddLegend( "NZQ_SITUAC == '1'", "GREEN" , JurInfBox('NZQ_SITUAC', '1') ) // "Pendente"
oBrowse:AddLegend( "NZQ_SITUAC == '2'", "BLUE"  , JurInfBox('NZQ_SITUAC', '2') ) // "Aprovada"
oBrowse:AddLegend( "NZQ_SITUAC == '3'", "RED"   , JurInfBox('NZQ_SITUAC', '3') ) // "Reprovada"

JurSetLeg( oBrowse, "NZQ" )
JurSetBSize( oBrowse )
oBrowse:Activate()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Jorge Luis Branco Martins Junior
@since 20/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA235", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA235", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA235", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA235", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA235", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Solicitação de Despesa

@author Jorge Luis Branco Martins Junior
@since 20/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView     := Nil
Local oModel    := FWLoadModel( "JURA235" )
Local oStruct   := FWFormStruct( 2, "NZQ" )
Local cLojaAuto := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

oStruct:RemoveField( "NZQ_CPART" )
oStruct:RemoveField( "NZQ_CODPRO" )
oStruct:RemoveField( "NZQ_CODRES" )
oStruct:RemoveField( "NZQ_DTAPRV" )
oStruct:RemoveField( "NZQ_APROVA" )
oStruct:RemoveField( "NZQ_DTEMSO" )
oStruct:RemoveField( "NZQ_DTEMCA" )
oStruct:RemoveField( "NZQ_DTEMAP" )
oStruct:RemoveField( "NZQ_EMSOLI" )
oStruct:RemoveField( "NZQ_EMCANC" )
oStruct:RemoveField( "NZQ_EMAPRO" )
oStruct:RemoveField( "NZQ_CTADES" )
oStruct:RemoveField( "NZQ_DCTADE" )
oStruct:RemoveField( "NZQ_SIGPRO" )
oStruct:RemoveField( "NZQ_NOMPRO" )
oStruct:RemoveField( "NZQ_CRATEI" )
oStruct:RemoveField( "NZQ_DRATEI" )
oStruct:RemoveField( "NZQ_FILLAN" )
oStruct:RemoveField( "NZQ_CLANC" )
oStruct:RemoveField( "NZQ_CPAGTO" )
oStruct:RemoveField( "NZQ_ITDES" )
oStruct:RemoveField( "NZQ_ITDPGT" )

Iif(cLojaAuto == "1", oStruct:RemoveField( "NZQ_CLOJA" ), )

JurSetAgrp( 'NZQ',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA235_VIEW", oStruct, "NZQMASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA235_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) //"Solicitação de Despesa"
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Solicitação de Despesa

@author Jorge Luis Branco Martins Junior
@since 20/04/17
@version 1.0

@obs NZQMASTER - Dados do Solicitação de Despesa
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel      := NIL
Local oStructNZQ  := FWFormStruct( 1, "NZQ" )
Local oCommit     := JA235COMMIT():New()
Local bBlockFalse := FwBuildFeature( STRUCT_FEATURE_WHEN , ".F." )

oStructNZQ:SetProperty( 'NZQ_REVISA' , MODEL_FIELD_WHEN,  bBlockFalse)
oStructNZQ:SetProperty( 'NZQ_CTADES' , MODEL_FIELD_WHEN,  bBlockFalse)
oStructNZQ:SetProperty( 'NZQ_SIGPRO' , MODEL_FIELD_WHEN,  bBlockFalse)
oStructNZQ:SetProperty( 'NZQ_CRATEI' , MODEL_FIELD_WHEN,  bBlockFalse)
oStructNZQ:SetProperty( 'NZQ_MOTREP' , MODEL_FIELD_WHEN,  bBlockFalse)

oModel:= MPFormModel():New( "JURA235", /*Pre-Validacao*/, { |oModel| Jur235TOk(oModel) } /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NZQMASTER", NIL, oStructNZQ, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:InstallEvent("JA235COMMIT", /*cOwner*/, oCommit)
oModel:SetDescription( STR0008 ) //"Modelo de Dados de Solicitação de Despesa"
oModel:GetModel( "NZQMASTER" ):SetDescription( STR0009 ) //"Dados de Solicitação de Despesa"

JurSetRules( oModel, 'NZQMASTER',, 'NZQ' )
oModel:SetVldActivate( { |oModel| J235VldACT( oModel ) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} J235Desc
Inicializador padrão do campo NZQ_DCASO

@Param cCampo Nome do campo que deve ter sua descrição retornada

@Return cRet Descrição do campo informado como parâmetro 

@author Jorge Luis Branco Martins Junior
@since 20/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J235Desc(cCampo)
Local cRet   := ""

If cCampo == "NZQ_DCASO"
	cRet := POSICIONE('NVE',1,xFilial('NVE')+NZQ->NZQ_CCLIEN+NZQ->NZQ_CLOJA+NZQ->NZQ_CCASO,'NVE_TITULO')
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J235VldCli
Validação dos campos de cliente, loja e caso.

@Return lRet Indica se os valores nos campos estão corretos (.T.) ou não (.F.)

@author Jorge Luis Branco Martins Junior
@since 20/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J235VldCli()
Local lRet    := .T.
Local oModel  := FWModelActive()
Local cClien  := ''
Local cLoja   := ''
Local cCaso   := ''
Local cCampo  := AllTrim(__ReadVar)

	cClien  := oModel:GetValue("NZQMASTER", "NZQ_CCLIEN")
	cLoja   := oModel:GetValue("NZQMASTER", "NZQ_CLOJA")
	cCaso   := oModel:GetValue("NZQMASTER", "NZQ_CCASO")

	If (cCampo == "M->NZQ_CCLIEN")
		lRet := JurVldCli(, cClien, cLoja,,,"CLI")

	ElseIf (cCampo == "M->NZQ_CLOJA")
		lRet := JurVldCli(, cClien, cLoja,,,"LOJ")

	ElseIf(cCampo == "M->NZQ_CCASO")
		lRet := JurVldCli(, cClien, cLoja, cCaso, , "CAS")
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J235NVEF3
Rotina para pesquisa de Caso

@Return cRet Expressão para filtro do caso

@author Jorge Luis Branco Martins Junior
@since 28/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J235NVEF3()
Local cRet     := "@#@#"
Local cCliente := M->NZQ_CCLIEN
Local cLoja    := M->NZQ_CLOJA

If !Empty(cCliente) .And. !Empty(cLoja)
	cRet := "@#NVE->NVE_CCLIEN == '" + cCliente + "' .And. NVE->NVE_LCLIEN == '" + cLoja + "' @#"
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J235LmpCpo
Realiza a limpeza do conteúdo dos campos dos agrupamentos de 
cliente e escritório conforme a opção selecionada no campo NZQ_DESPES

@author Jorge Luis Branco Martins Junior
@since 02/05/17
@version 1.0
/*/
//-------------------------------------------------------------------
Function J235LmpCpo()
Local oModelAct := FWModelActive()
Local oModel    := oModelAct:GetModel("NZQMASTER")

	If oModel:GetValue('NZQ_DESPES') == '1'
		oModel:ClearField("NZQ_CESCR")
		oModel:ClearField("NZQ_DESCR")
		oModel:ClearField("NZQ_GRPJUR")
		oModel:ClearField("NZQ_DGRJUR")
		oModel:ClearField("NZQ_CTADES")
		oModel:ClearField("NZQ_DCTADE")
		oModel:ClearField("NZQ_SIGPRO")
		oModel:ClearField("NZQ_CODPRO")
		oModel:ClearField("NZQ_NOMPRO")
		oModel:ClearField("NZQ_CRATEI")
		oModel:ClearField("NZQ_DRATEI")

	ElseIf oModel:GetValue('NZQ_DESPES') == '2'
		oModel:ClearField("NZQ_CCLIEN")
		oModel:ClearField("NZQ_CLOJA")
		oModel:ClearField("NZQ_DCLIEN")
		oModel:ClearField("NZQ_CCASO")
		oModel:ClearField("NZQ_DCASO")
		oModel:ClearField("NZQ_CTPDSP")
		oModel:ClearField("NZQ_DTPDSP")
		oModel:ClearField("NZQ_CLOCAL")
		oModel:ClearField("NZQ_DLOCAL")
		oModel:ClearField("NZQ_COBRAR")
		oModel:ClearField("NZQ_QTD")
		oModel:ClearField("NZQ_KM")

	Else
		oModel:ClearField("NZQ_CTPCTA")
		oModel:ClearField("NZQ_DTPCTA")
		oModel:ClearField("NZQ_CESCR")
		oModel:ClearField("NZQ_DESCR")
		oModel:ClearField("NZQ_GRPJUR")
		oModel:ClearField("NZQ_DGRJUR")
		oModel:ClearField("NZQ_CTADES")
		oModel:ClearField("NZQ_DCTADE")
		oModel:ClearField("NZQ_SIGPRO")
		oModel:ClearField("NZQ_CODPRO")
		oModel:ClearField("NZQ_NOMPRO")
		oModel:ClearField("NZQ_CCLIEN")
		oModel:ClearField("NZQ_CLOJA")
		oModel:ClearField("NZQ_DCLIEN")
		oModel:ClearField("NZQ_CCASO")
		oModel:ClearField("NZQ_DCASO")
		oModel:ClearField("NZQ_CTPDSP")
		oModel:ClearField("NZQ_DTPDSP")
		oModel:ClearField("NZQ_CLOCAL")
		oModel:ClearField("NZQ_DLOCAL")
		oModel:ClearField("NZQ_COBRAR")
		oModel:ClearField("NZQ_QTD")
		oModel:ClearField("NZQ_CRATEI")
		oModel:ClearField("NZQ_DRATEI")
		oModel:ClearField("NZQ_KM")
	EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur235TOk
Validação na gravação do modelo.
Verifica o preenchimento do Escritório e do Centro de Custo quando a 
despesa for do tipo Escritório.

@author Cristina Cintra Santos
@since 27/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function Jur235TOk(oModel)
Local lRet      := .T.
Local cSolucao  := ""
Local cProblema := ""
Local cCampo    := ""

If oModel:GetOperation() != 5
	If  oModel:GetValue("NZQMASTER", "NZQ_DESPES") == "1" // Despesa de Cliente
		If Empty(oModel:GetValue("NZQMASTER", "NZQ_CCLIEN"))
			cProblema := I18N(STR0026, {AllTrim(RetTitle('NZQ_CCLIEN'))}) + CRLF   // "O campo '#1' não foi preenchido."
		EndIf
		If Empty(oModel:GetValue("NZQMASTER", "NZQ_CLOJA"))
			cProblema += I18N(STR0026, {AllTrim(RetTitle('NZQ_CLOJA'))}) + CRLF   // "O campo '#1' não foi preenchido."
		EndIf
		If Empty(oModel:GetValue("NZQMASTER", "NZQ_CCASO"))
			cProblema += I18N(STR0026, {AllTrim(RetTitle('NZQ_CCASO'))}) + CRLF   // "O campo '#1' não foi preenchido."
		EndIf
		If Empty(oModel:GetValue("NZQMASTER", "NZQ_CTPDSP"))
			cProblema += I18N(STR0026, {AllTrim(RetTitle('NZQ_CTPDSP'))}) + CRLF   // "O campo '#1' não foi preenchido."
		EndIf
		If Empty(oModel:GetValue("NZQMASTER", "NZQ_COBRAR"))
			cProblema += I18N(STR0026, {AllTrim(RetTitle('NZQ_COBRAR'))}) + CRLF   // "O campo '#1' não foi preenchido."
		EndIf
		If Empty(oModel:GetValue("NZQMASTER", "NZQ_QTD"))
			cProblema += I18N(STR0026, {AllTrim(RetTitle('NZQ_QTD'))}) // "O campo '#1' não foi preenchido."
		EndIf

	ElseIf oModel:GetValue("NZQMASTER", "NZQ_DESPES") == "2" // Despesa de Escritório
		If Empty(oModel:GetValue("NZQMASTER", "NZQ_CESCR"))
			cProblema := I18N(STR0026, {AllTrim(RetTitle('NZQ_CESCR'))}) + CRLF   // "O campo '#1' não foi preenchido."
		EndIf
		If Empty(oModel:GetValue("NZQMASTER", "NZQ_GRPJUR"))
			cProblema += I18N(STR0026, {AllTrim(RetTitle('NZQ_GRPJUR'))})  // "O campo '#1' não foi preenchido."
		EndIf
	EndIf

	If Empty(oModel:GetValue("NZQMASTER", "NZQ_CPART"))
		cCampo    := IIf(IsBlind(),"NZQ_CPART","NZQ_SIGLA") // Caso seja chamado via REST indica o campo de Código e não o de Sigla
		cProblema := I18N(STR0026, {AllTrim(RetTitle(cCampo))}) + CRLF   // "O campo '#1' não foi preenchido."
	EndIf

	If !Empty(cProblema)
		cSolucao  := STR0025 // "Preencha o(s) campo(s) citado(s) acima."
		JurMsgErro(cProblema,,cSolucao)
		lRet := .F.
	EndIf

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur235Valid
Função utilizada no Valid dos campos da NZQ.

@param  cCampo  Nome do campo que deve ter o when executado  

@author Jorge Luis Branco Martins Junior
@since 13/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function Jur235Valid(cCampo)
Local lRet     := .T.
Local cCliente := FwFldGet("NZQ_CCLIEN")
Local cLoja    := FwFldGet("NZQ_CLOJA")

Do Case
Case cCampo == "NZQ_CLOCAL"

	aCposNTP := JurGetDados("NTP", 1, xFilial("NTP") + FwFldGet("NZQ_CLOCAL"), {"NTP_CCLIEN", "NTP_CLOJA"})

	If Empty(aCposNTP)
		lRet := .F.
		JurMsgErro(STR0027,,STR0028) // #"Localidade não encontrada." ##"Informe um código de localidade válido."
	Else

		cCliNTP  := aCposNTP[1]
		cLojaNTP := aCposNTP[2]	
		
		If !Empty(cCliNTP) .And. !Empty(cLojaNTP)
			If !(cCliente == cCliNTP .And. cLoja == cLojaNTP)
				lRet := .F.
				JurMsgErro(STR0029,,I18N(STR0030, {cCliente+"/"+cLoja})) // #"Localidade não pertence ao cliente/loja selecionado." ##"Informe uma localidade correspondente ao cliente/loja '#1'."
			EndIf
		EndIf
	
	EndIf

EndCase

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur235When
Função utilizada na condição When de campos (NZQ_CLOCAL e NZQ_KM) 
para verificar se o Tipo de Despesa utiliza Localidade.

@Param  Campo que está fazendo a chamada do When

@author Cristina Cintra Santos
@since 13/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function Jur235When(cCampo)
Local lRet      := .T.
Local oModel    := FWModelActive()
Local oModelNZQ := oModel:GetModel("NZQMASTER")
Local cCdTpDsp  := Alltrim(oModelNZQ:GetValue("NZQ_CTPDSP"))

If cCampo $ 'NZQ_CLOCAL|NZQ_KM'
	lRet := !Empty(oModelNZQ:GetValue("NZQ_CCLIEN")) .And. !Empty(oModelNZQ:GetValue("NZQ_CLOJA")) 
	
	If lRet .And. !Empty(cCdTpDsp)
		lRet := JurGetDados("NRH", 1, xFILIAL("NRH") + cCdTpDsp, "NRH_LOCALI") == "1"
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J235CTPDSP
Gatilho para preencher a descricao da despesa baseada no idioma do caso.
Campo que dispara esse gatilho: NZQ_CTPDPD

@author Cristina Cintra
@since 13/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J235CTPDSP()
Local oModel   := FWModelActive()
Local cClient  := oModel:GetValue("NZQMASTER", "NZQ_CCLIEN")
Local cLoja    := oModel:GetValue("NZQMASTER", "NZQ_CLOJA")
Local cCaso    := oModel:GetValue("NZQMASTER", "NZQ_CCASO")
Local cCodDsp  := oModel:GetValue("NZQMASTER", "NZQ_CTPDSP")
Local cIdio    := ""
Local cRet     := ""

cIdio := POSICIONE('NVE', 1, xFilial('NVE') + cClient + cLoja + cCaso, 'NVE_CIDIO')

If !Empty(cIdio)
	cRet  := POSICIONE('NR4', 3, xFilial("NR4") + cCodDsp + cIdio, 'NR4_DESC')
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur235Valor
Função para cálculo do valor da despesa quando preenchida a quilometragem.
Usado em gatilhos dos campos NZQ_KM e NZQ_QTD.

@author Cristina Cintra
@since 13/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function Jur235Valor()
Local nValor    := 0
Local oModel    := FWModelActive()
Local nQtd      := 0
Local nKM       := 0
Local cCdTpDsp  := ""
Local nVlrUnit  := 0

If !Empty(oModel:GetValue("NZQMASTER", "NZQ_CLOCAL"))
	nQtd     := oModel:GetValue("NZQMASTER", "NZQ_QTD")
	nKM      := oModel:GetValue("NZQMASTER", "NZQ_KM")
	cCdTpDsp := oModel:GetValue("NZQMASTER", "NZQ_CTPDSP")
	nVlrUnit := JurGetDados("NRH", 1, xFILIAL("NRH") + cCdTpDsp, "NRH_VALORU")

	nValor   := nQtd * nKM * nVlrUnit
Else
	nValor := oModel:GetValue("NZQMASTER", "NZQ_VALOR")
EndIf

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} J235NTPF3
Rotina para pesquisa de Localidades

@Return cRet Expressão para filtro do caso

@author Jorge Luis Branco Martins Junior
@since 13/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J235NTPF3()
Local cRet     := "@#@#"
Local cCliente := M->NZQ_CCLIEN
Local cLoja    := M->NZQ_CLOJA

IF !Empty(cCliente) .And. !Empty(cLoja)
	cRet := "@# ( NTP->NTP_CCLIEN == '" + cCliente + "' .And. NTP->NTP_CLOJA == '" + cLoja + "' ) .Or. "
	cRet +=   " ( Empty(NTP->NTP_CCLIEN) .And. Empty(NTP->NTP_CLOJA)) @#" 
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J235VldACT(oModel)
Função de validação da ativação do modelo.

@author bruno.ritter
@since 17/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J235VldACT(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()

 	If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_DELETE
		If NZQ->NZQ_SITUAC != "1" //Pendente
			lRet := .F.
			JurMsgErro(STR0031; // "Não é possível executar essa operação para situação atual da solicitação."
			    ,,I18n(STR0032,{JurInfBox('NZQ_SITUAC', '1')})) // "Operação disponível apenas para solicitações com situação '#1'."
		EndIf
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J235ClxCa()
Rotina para verificar se o cliente/loja pertece ao caso.
Utilizado para condição de gatilho

@Return - lRet  .T. quando o cliente PERTENCE ao caso informado OU
                .F. quando o cliente NÃO pertence ao caso informado

@author bruno.ritter
@since 18/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J235ClxCa()
Local lRet      := .F.
Local oModel    := FWModelActive()
Local cClien    := ""
Local cLoja     := ""
Local cCaso     := ""

cClien := oModel:GetValue("NZQMASTER", "NZQ_CCLIEN")
cLoja  := oModel:GetValue("NZQMASTER", "NZQ_CLOJA")
cCaso  := oModel:GetValue("NZQMASTER", "NZQ_CCASO")

lRet := JurClxCa(cClien, cLoja, cCaso)

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA235COMMIT
Classe interna implementando o FWModelEvent, para execução de função 
durante o commit.

@author Jorge Martins
@since 27/09/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA235COMMIT FROM FWModelEvent
	Method New()
    Method InTTS()
End Class

Method New() Class JA235COMMIT
Return

Method InTTS(oSubModel, cModelId) Class JA235COMMIT
	JFILASINC(oSubModel:GetModel(), "NZQ", "NZQMASTER", "NZQ_COD") // Fila de sincronização
Return 
