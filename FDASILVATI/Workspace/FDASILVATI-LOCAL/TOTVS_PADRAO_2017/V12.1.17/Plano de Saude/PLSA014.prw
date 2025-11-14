#Include 'Protheus.ch'
#Include 'FWMVCDEF.CH'
#Include "topconn.ch"
#Include "APWIZARD.CH"    
#Include "FWBROWSE.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA014
Tela de reajuste 
@author Fábio Siqueira dos Santos
@since 25/07/2016
@version P12 
/*/
//-------------------------------------------------------------------
Function PLSA014()

Local oBrowse
PRIVATE aVAlores := {}

//Instancia objeto
oBrowse := FWMBrowse():New()

//Define tabela de origem do Browse
oBrowse:SetAlias('B4S')

//Define nome da tela
oBrowse:SetDescription("Reajuste do Prestador")

oBrowse:Activate()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menus
@author Fábio Siqueira dos Santos
@since 25/07/2016
@version P12 
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

Add Option aRotina Title  "Visualizar"/*'Visualizar'*/					Action 'VIEWDEF.PLSA014' Operation 2 Access 0
Add Option aRotina Title  "Incluir Reajuste"/*'Analisar'*/  	 		Action "PLS014IREA()" Operation 3 Access 0
Add Option aRotina Title  "Cancelar Reajuste"/*'Legenda'*/		 		Action "PLS014CREA()" Operation 7 Access 0
//Add Option aRotina Title  "Imprimir Contrato RDA"/*'Legenda'*/			Action "PLS014RCON()" Operation 8 Access 0
Add Option aRotina Title  "Imprimir Lista RDA a vencer"/*'Legenda'*/	Action "PLSR014()" Operation 8 Access 0
//Add Option aRotina Title  "Imprimir Histórico Reajustes"/*'Legenda'*/	Action "PLS014RHIS()" Operation 8 Access 0
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados.
@author Fábio Siqueira dos Santos
@since 28/07/2015
@version P12
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oModel // Modelo de dados construído
Local oStrB4S	:= FWFormStruct(1,'B4S')// Cria as estruturas a serem usadas no Modelo de Dados, ajustando os campos que irá considerar


oModel := MPFormModel():New( 'PLSA014', , { |oModel| PLS014OK(oModel) }  ) // Cria o objeto do Modelo de Dados e insere a funçao de pós-validação e de cancelamento

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'B4SMASTER', /*cOwner*/, oStrB4S )
 
// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( "Reajuste do Prestador" )

// Adiciona a descrição dos Componentes do Modelo de Dados
oModel:GetModel( 'B4SMASTER' ):SetDescription( "Reajuste do Prestador" )
oModel:SetPrimaryKey({"B4S_FILIAL","B4S_CODOPE","B4S_CODIGO"})

oModel:SetVldActivate({ |oModel| PLS014Pre(oModel) })

Return oModel // Retorna o Modelo de dados

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição da interface.
@author Fábio Siqueira dos Santos
@since 28/07/2015
@version P12
/*/
//-------------------------------------------------------------------
Static Function ViewDef() // Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
Local oView  // Interface de visualização construída
Local oModel	:= FWLoadModel( 'PLSA014' ) // Cria as estruturas a serem usadas na View
Local oB72		:= Nil
Local oStrB4S	:= FWFormStruct(2,'B4S', { |cCampo| PLS014B4SV(cCampo)})

oModel:SetPrimaryKey( { "B4S_FILIAL","B4S_CODOPE","B4S_CODIGO" } )


// Cria o objeto de View
oView := FWFormView():New()


// Define qual Modelo de dados será utilizado
oView:SetModel( oModel )


oView:AddOtherObject('BTN',{|oPanel| PLSVTTTT(oPanel, oModel)})


// Adiciona no nosso View um controle do tipo formulário (antiga Enchoice)
oView:AddField( 'VIEW_B4S', oStrB4S, 'B4SMASTER' )


// Cria um "box" horizontal para receber cada elemento da view
oView:CreateHorizontalBox( 'SUPERIOR', 40 )
oView:CreateHorizontalBox( 'INFERIOR', 60 )


// Relaciona o identificador (ID) da View com o "box" para exibição
oView:SetOwnerView( 'VIEW_B4S', 'SUPERIOR' )

oView:SetOwnerView('BTN','INFERIOR')


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} PLS014B4SV
Definição dos campos que pertencerão ao Model.
@author Fábio Siqueira dos Santos
@since 28/07/2015
@version P12
/*/
//-------------------------------------------------------------------
Function PLS014B4SV(cCampo)
Local lRet := .T.

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} PLS014Pre
Pré validação do registro
@author Fábio Siqueira dos Santos
@since 28/07/2015
@version P12
/*/
//-------------------------------------------------------------------
Function PLS014Pre(oModel)
Local lRet	:= .T.
/*Local nOperation := oModel:GetOperation()
If nOperation == MODEL_OPERATION_UPDATE .And. BBA->BBA_STATUS == "3"
	Help( ,, 'HELP',, STR0009, 1, 0)//'A solicitação já se encontra processada, não poderá ser analisada!!!'
	lRet := .F.	
EndIf */

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} PLS014OK
Valida a inclusão do Registro.
@author Fábio Siqueira dos Santos
@since 28/07/2015
@version P12
/*/
//-------------------------------------------------------------------
Function PLS014OK(oModel)
Local lRet		:= .T.
Local oB4S		:= oModel:getmodel("B4SMASTER")
cResult->(DbCloseArea())
Return lRet

Function PLSVTTTT (oPanel, oModel)
Local oPnl 		:= nil


Local aResultados	:= {}
Local cQuery 		:= ""

Local oRetD		:= Nil
Local lExb			:= .F.

//CheckBox para marcar todos
@ 001, 010 CheckBox oChKP Var lExb OF oPanel SIZE 100, 15 PROMPT "Exibe Reajustes" PIXEL ON Click PlsVrRetRe(oModel, oPanel)
                   
//oRetD:SetArray(aResultados)    
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} PLS014IREA
Wizard do reajuste
@author Fábio Siqueira dos Santos
@since 29/07/2015
@version P12
/*/
//-------------------------------------------------------------------
Function PLS014IREA()
Local nI			:= 0
Local oWizard		:= nil
Local cTitulo 	:= "Preparação para Reajuste dos Preços dos Prestadores."//""
Local cText		:= "Agora, iremos configurar os parâmetros para reajustes dos prestadores," + CRLF + "de forma que os valores serão atualziados conforme suas ncessidades." + CRLF + "Clique em Avançar para prosseguir."
//Private de Objetos
PRIVATE oNiveis	:= NIl
PRIVATE oProc		:= NIl
PRIVATE oProcFuturo		:= NIl

//Variavéis Private
Private cHeader	:= "Reajuste da Rede de Atendimento"
PRIVATE cCodRDA 	:= Space(6)
PRIVATE cBCKRDA 	:= ""
PRIVATE aValores 	:= {}
PRIVATE aProced	:= {}
PRIVATE aProcedFuturo	:= {}
PRIVATE cNomeRDA	:= ""
PRIVATE cVetBCK	:= ""
PRIVATE oVlUS
Private oUco
Private oBanda
Private cUS			:= Space(6)
Private cBanda		:= Space(6)
Private cUco		:= Space(6)
Private cComboUS    := "Não"
Private cComboBanda := "Não"
Private cComboUCO   := "Não"
Private cCodOpe		:= Space(4)
Private cAnoRea		:= Space(4)
Private cComboMes	:= Space(2)
Private cPerRea		:= Space(5)

Private cVigIni		:= Space(10)
Private cVigFim		:= Space(10)
Private lHouveAltVal := .F.
Private lVar		:= .F.
Private lVar1		:= .F.

//wizard
DEFINE WIZARD oWizard;
		TITLE cTitulo;
		HEADER cHeader;
		TEXT cText;
		PANEL

//Dados Iniciais - painel 2
PLWPassoRda(@oWizard)

//Seleção de Níveis
PLRPassoNV(@oWizard)

//Portal - panel 4
PLRPassoPRO(@oWizard)

//AVISO

PLRPassoAVI(@oWizard)

//Processa
PLRPassoFin(@oWizard)
//Conclusao - panel 6
//PLWPassoCC(@oWizard)

Activate WIZARD oWizard Centered //VALID {|| iIf(__lExec,.t., getVld() ) }

Return


//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLWPassoRda
Painel para informar os dados iniciais
@param oWizard	Objeto onde os componentes serão criados

@author  Fábio Siqueira dos Santos
@version P12
@since   29/07/2016
/*/
//---------------------------------------------------------------------------------
Static function PLWPassoRda(oWizard)	
Local oPanel		:= Nil
Local oFont		:= TFont():New('Courier New',,16,.t.)


Local oComboMes	:= Nil




Local oCombo		:= Nil
Local cCombo		:= Space(10)
Local oNomeRDA 	:= Nil
//Local oVlUS     := NIL

lHouveAltVal := .F.

//Panel
CREATE PANEL oWizard;
		HEADER cHeader; 
		MESSAGE CRLF + "Informações para o reajuste."; 
		BACK {||.T.};
		NEXT {|| showNextParam(oWizard) };
		PANEL
	
	oPanel := oWizard:getPanel(oWizard:nTPanel)
	
	@ 010, 005 Say "Operadora" Of oPanel SIZE 150, 008 Pixel 
	@ 018, 005 MsGet cCodOpe OF oPanel SIZE 50, 9 Pixel Picture "@R !.!!!" F3 "BA0OPE" Valid(ExistCpo("BA0",cCodOpe)) 

	@ 010, 065 SAY "Cód. RDA" OF oPanel SIZE 150, 008 PIXEL 
	@ 018, 065 MsGet cCodRda OF oPanel SIZE 50, 9 PIXEL Picture "999999" F3 "BAU" Valid(ExistCpo("BAU",cCodRda) .AND. PLSENRPPG(cCodRDA)) //ON CHANGE oNomeRda:Refresh() 
	
	//Busca nome da RDA
	cNomeRda := Posicione("BAU",1,xFilial("BAU")+cCodRda,"BAU_NOME")
			
	@ 010, 125 SAY "Nome RDA" OF oPanel SIZE 150, 008 PIXEL 
	@ 018, 125 MsGet oNomeRda VAR cNomeRDA OF oPanel SIZE 100, 9 PIXEL 
	oNomeRDA:Disable()

	@ 040, 005 SAY "Ano Reajuste" OF oPanel SIZE 150, 008 PIXEL 
	@ 048, 005 MsGet cAnoRea OF oPanel SIZE 20, 9 PIXEL Picture "@ 9999" 
	
	@ 040, 065 SAY "Mês Reajuste" OF oPanel SIZE 150, 008 PIXEL 
	@ 048, 065 COMBOBOX oComboMes VAR cComboMes ITEMS {"01","02","03","04","05","06","07","08","09","10","11","12"} SIZE 50,010 OF oPanel PIXEL
	
	@ 040, 125 SAY "Vigência Inicial" OF oPanel SIZE 150, 008 PIXEL 
	@ 048, 125 MsGet cVigIni OF oPanel SIZE 50, 9 PIXEL Picture "99/99/9999" Valid(ValidData(cVigIni))
	
	@ 040, 185 SAY "Vigência Final" OF oPanel SIZE 150, 008 PIXEL 
	@ 048, 185 MsGet cVigFim OF oPanel SIZE 50, 9 PIXEL Picture "99/99/9999" Valid(ValidData(cVigFim))
	
	@ 070, 005 SAY "% Reajuste" OF oPanel SIZE 150, 008 PIXEL 
	@ 078, 005 MsGet cPerRea OF oPanel SIZE 50, 9 PIXEL Picture "@E 99,99" ON CHANGE lHouveAltVal := .T.

	@ 070, 065 SAY "Reaj. US" OF oPanel SIZE 150, 008 PIXEL 
	@ 078, 065 COMBOBOX oComboUS VAR cComboUS ITEMS {"Não","Aplicar %","Valor Novo"} SIZE 045,010 OF oPanel PIXEL  Valid(AlterPictu(cComboUS, "oVlUS", "cUS"))
		
	@ 070, 125 SAY "US" OF oPanel SIZE 150, 008 PIXEL 	
	@ 078, 125 MsGet oVlUS var cUS OF oPanel SIZE 50, 9 PIXEL ON CHANGE lHouveAltVal := .T. // Picture "@R 99,99"
	oVlUS:Disable()
	
	@ 070, 185 SAY "Reaj. Banda" OF oPanel SIZE 150, 008 PIXEL 
	@ 078, 185 COMBOBOX oComboBanda VAR cComboBanda ITEMS {"Não","Aplicar %","Valor Novo"} SIZE 045,010 OF oPanel PIXEL Valid(AlterPictu(cComboBanda, "oBanda","cBanda"))
	
	@ 100, 005 SAY "Banda" OF oPanel SIZE 150, 008 PIXEL 
	@ 108, 005 MsGet oBanda var cBanda OF oPanel SIZE 50, 9 PIXEL ON CHANGE lHouveAltVal := .T. // Picture "@R 999"
	oBanda:Disable()
	
	@ 100, 065 SAY "Reaj. UCO" OF oPanel SIZE 150, 008 PIXEL 
	@ 108, 065 COMBOBOX oComboUCO VAR cComboUCO ITEMS {"Não","Aplicar %","Valor Novo"} SIZE 045,010 OF oPanel PIXEL Valid(AlterPictu(cComboUCO, "oUco", "cUCO")) 
		
	@ 100, 125 SAY "UCO" OF oPanel SIZE 150, 008 PIXEL 
	@ 108, 125 MsGet oUco var cUco OF oPanel SIZE 50, 9 PIXEL ON CHANGE lHouveAltVal := .T.// Picture "@R 999,99"
	oUco:Disable()
	
Return


function AlterPictu(cValor, cCampo, cCampoTexto)
		lHouveAltVal := .T.
		if cValor = "Valor Novo"
			/*oVlUS:Enable()
			cUS := Space(12)
			oVlUS:Picture := "@R 999999999,99"
			oVlUS:Refresh()*/
			&(cCampo):Enable()
			&(cCampoTexto) 	  := Space(12)
			&(cCampo):Picture := "@E 99999999999,9999"
			&(cCampo):Refresh()
		else
			if cValor = "Aplicar %"
				/*oVlUS:Enable()
				cUS := Space(6)
				oVlUS:Picture := "@R 999,99"
				oVlUS:Refresh()*/
				&(cCampo):Enable()
				&(cCampoTexto) := Space(6)
				&(cCampo):Picture := "@E 999,99"
				&(cCampo):Refresh()
			else
				/*cUS := Space(6)
				oVlUS:Picture := "@!"
				oVlUS:Disable()*/
				&(cCampoTexto) := Space(6)
				&(cCampo):Picture := "@!"
				&(cCampo):Disable()
				&(cCampo):Refresh()				
			endif
		endif
	//endif
Return .T.

//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLRPassoNV
Painel para exibição dos niveis e quantidade s de procedimentos encontrados.

@author  Renan Martins
@version P12
@since   07/2016
/*/
//---------------------------------------------------------------------------------
Static Function PLRPassoNV(oWizard)
local oPanel	:= nil
LOCAL nInd                     
Local nIteMar
Local cBak := ""

//Panel
CREATE PANEL oWizard;
		HEADER "Seleções Niveis";//"Informações complementares"
		MESSAGE CRLF + "Seleções Niveis"; //"Informações complementares"
		BACK {||.t.};
		NEXT {|| showNextParam(oWizard) };
		PANEL
	
oPanel := oWizard:getPanel(oWizard:nTPanel)

//CheckBox para marcar todos
@ 001, 010 CheckBox oChK Var lVar OF oPanel SIZE 100, 15 PROMPT "Marca / Desmarca Todos" PIXEL ON Click PlsMrArV(aValores, 4, lVar, oNiveis)
	
//Montagem do Browse
oNiveis := TcBrowse():New( 10, 10, 280, 130,,,, oPanel,,,,,,,,,,,, .F.,, .T.,, .F., )
                                            
oNiveis:AddColumn(TcColumn():New(" ",{ ||  IF(aValores[oNiveis:nAt,4],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
         "@!",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))     

oNiveis:AddColumn(TcColumn():New("Tabela",{ || OemToAnsi(aValores[oNiveis:nAt,1]) },; //"Codigo"
         "@!",nil,nil,nil,025,.F.,.F.,nil,nil,nil,.F.,nil))     

oNiveis:AddColumn(TcColumn():New("Nível",{ || OemToAnsi(aValores[oNiveis:nAt,2]) },; //"Descricao"
         "@!",nil,nil,nil,220,.F.,.F.,nil,nil,nil,.F.,nil))    

oNiveis:AddColumn(TcColumn():New("Quantidade",{ || STR((aValores[oNiveis:nAt,3])) },; //"Descricao"
         "@!",nil,nil,nil,12,.F.,.F.,nil,nil,nil,.F.,nil))  

oNiveis:SetArray(aValores)         
oNiveis:bLDblClick := { || aValores[oNiveis:nAt,4] := Eval( { || nIteMar := 0, aEval(aValores, {|x| IIf(x[4], nIteMar++, )}), IIf(nIteMar < 90 .Or. aValores[oNiveis:nAt, 4],IF(aValores[oNiveis:nAt,4],.F.,.T.),.F.) })}

Return


//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLRPassoNV
Painel para exibição dos niveis e quantidade s de procedimentos encontrados.

@author  Renan Martins
@version P12
@since   07/2016
/*/
//---------------------------------------------------------------------------------
Static Function PLRPassoPRO(oWizard)
local oPanel	:= nil
LOCAL nInd                     
Local nIteMar
Local cBak := "" 

//Panel
CREATE PANEL oWizard;
		HEADER "Seleções Niveis";//"Informações complementares"
		MESSAGE CRLF + "Seleções Niveis"; //"Informações complementares"
		BACK {||.t.};
		NEXT {|| showNextParam(oWizard) };
		PANEL
	
oPanel := oWizard:getPanel(oWizard:nTPanel)

//CheckBox para marcar todos
@ 001, 010 CheckBox oChKP Var lVar1 OF oPanel SIZE 100, 15 PROMPT "Marca / Desmarca Todos" PIXEL ON Click PlsMrArV(aProced, 8, lVar1, oProc)

//Montagem do Browse
oProc := TcBrowse():New( 10, 10, 270, 130,,,, oPanel,,,,,,,,,,,, .F.,, .T.,, .F., )
                                            
oProc:AddColumn(TcColumn():New(" ",{ ||  IF(aProced[oProc:nAt,8],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
         "@!",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))     

oProc:AddColumn(TcColumn():New("Tabela",{ || OemToAnsi(aProced[oProc:nAt,1]) },; //"Codigo"
         "@!",nil,nil,nil,025,.F.,.F.,nil,nil,nil,.F.,nil))     

oProc:AddColumn(TcColumn():New("Cod. Tabela",{ || OemToAnsi(aProced[oProc:nAt,2]) },; //"Descricao"
         "@!",nil,nil,nil,015,.F.,.F.,nil,nil,nil,.F.,nil))    

oProc:AddColumn(TcColumn():New("Cod. Plano",{ || OemToAnsi(aProced[oProc:nAt,3]) },; //"Descricao"
         "@!",nil,nil,nil,025,.F.,.F.,nil,nil,nil,.F.,nil))  
         
oProc:AddColumn(TcColumn():New("Cab / Itens",{ || OemToAnsi(aProced[oProc:nAt,4]) },; //"Descricao"
         "@!",nil,nil,nil,50,.F.,.F.,nil,nil,nil,.F.,nil)) 
         
oProc:AddColumn(TcColumn():New("Cód. Tab. Atend.",{ || OemToAnsi(aProced[oProc:nAt,5]) },; //"Descricao"
         "@!",nil,nil,nil,015,.F.,.F.,nil,nil,nil,.F.,nil)) 
         
oProc:AddColumn(TcColumn():New("Cod. Procedimento",{ || OemToAnsi(aProced[oProc:nAt,6]) },; //"Descricao"
         "@!",nil,nil,nil,60,.F.,.F.,nil,nil,nil,.F.,nil)) 
         
oProc:AddColumn(TcColumn():New("Descricão",{ || OemToAnsi(aProced[oProc:nAt,7]) },; //"Descricao"
         "@!",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))                   

oProc:AddColumn(TcColumn():New("Val. R$ Ant.",{ || OemToAnsi(aProced[oProc:nAt,16]) },; //"US Ant."
         "@!",nil,nil,nil,035,.F.,.F.,nil,nil,nil,.F.,nil))

oProc:AddColumn(TcColumn():New("Val. R$ Reaj.",{ || OemToAnsi(aProced[oProc:nAt,17]) },; //"Us Reaj"
         "@!",nil,nil,nil,035,.F.,.F.,nil,nil,nil,.F.,nil))

oProc:AddColumn(TcColumn():New("US Ant.",{ || OemToAnsi(aProced[oProc:nAt,10]) },; //"US Ant."
         "@!",nil,nil,nil,025,.F.,.F.,nil,nil,nil,.F.,nil))

oProc:AddColumn(TcColumn():New("US Reaj.",{ || OemToAnsi(aProced[oProc:nAt,11]) },; //"Us Reaj"
         "@!",nil,nil,nil,025,.F.,.F.,nil,nil,nil,.F.,nil))
         
oProc:AddColumn(TcColumn():New("Banda Ant.",{ || OemToAnsi(aProced[oProc:nAt,12]) },; //"Banda Ant."
         "@!",nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))

oProc:AddColumn(TcColumn():New("Banda Reaj.",{ || OemToAnsi(aProced[oProc:nAt,13]) },; //"Banda Reaj"
         "@!",nil,nil,nil,032,.F.,.F.,nil,nil,nil,.F.,nil))         
         
oProc:AddColumn(TcColumn():New("UCO Ant.",{ || OemToAnsi(aProced[oProc:nAt,14]) },; //"Banda Ant."
         "@!",nil,nil,nil,026,.F.,.F.,nil,nil,nil,.F.,nil))

oProc:AddColumn(TcColumn():New("UCO Reaj.",{ || OemToAnsi(aProced[oProc:nAt,15]) },; //"Banda Reaj"
         "@!",nil,nil,nil,028,.F.,.F.,nil,nil,nil,.F.,nil)) 

oProc:SetArray(aProced)         
oProc:bLDblClick := { || aProced[oProc:nAt,8] := Eval( { || nIteMar := 0, aEval(aProced, {|x| IIf(x[8], nIteMar++, )}), IIf(nIteMar < 90 .Or. aProced[oProc, nAt, 8],IF(aProced[oProc:nAt,8],.F.,.T.),.F.) })}

Return


//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLRPassoAVi
Painel para exibição do aviso sobre a atualização dos valores, caso continue.

@author  Renan Martins
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function PLRPassoAVI(oWizard)
local oPanel	:= nil
LOCAL nInd                     
Local nIteMar
Local cBak := ""


//Panel
CREATE PANEL oWizard;
		HEADER "ATENÇÃO";//"Informações complementares"
		MESSAGE CRLF + "VERIFIQUE AS INFORMAÇÕES"; //"Informações complementares"
		BACK {||.t.};
		NEXT {|| showNextParam(oWizard) };
		PANEL
	

DEFINE FONT oFontA NAME "Arial" SIZE 0, -30 BOLD	
DEFINE FONT oFontT NAME "Arial" SIZE 0, -15 BOLD

oPanel := oWizard:getPanel(oWizard:nTPanel)

@ 010, 110 SAY "Atenção" OF oPanel FONT oFontA SIZE 150, 030 PIXEL 
@ 030, 015 SAY "Caso continue, os preços serão reajustados conforme parâmetros definidos" OF oPanel FONT oFontT SIZE 400, 030 PIXEL 
@ 045, 015 SAY "nas telas anteriores. Para continuar, clique em AVANÇAR." OF oPanel FONT oFontT SIZE 400, 030 PIXEL


Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLRPassoAVi
Painel para exibição do aviso sobre a atualização dos valores, caso continue.

@author  Renan Martins
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function PLRPassoFin(oWizard)
local oPanel	:= nil
LOCAL nInd                     
Local nIteMar
Local cBak := ""

//Panel
CREATE PANEL oWizard;
		HEADER "ATENÇÃO";//"Informações complementares"
		MESSAGE CRLF + "Processamento Concluído."; //"Informações complementares"
		BACK {||.t.};
		NEXT {|| showNextParam(oWizard) };
		PANEL
	

DEFINE FONT oFontA NAME "Arial" SIZE 0, -30 BOLD	
DEFINE FONT oFontT NAME "Arial" SIZE 0, -15 BOLD

oPanel := oWizard:getPanel(oWizard:nTPanel)

/*@ 020, 110 SAY "Atenção" OF oPanel FONT oFontA SIZE 150, 030 PIXEL 
@ 060, 015 SAY "Processamento finalizado. Os preços foram reajustados conforme parâmetros. " OF oPanel FONT oFontT SIZE 400, 030 PIXEL 
@ 075, 015 SAY "definidos nas telas anteriores." OF oPanel FONT oFontT SIZE 400, 030 PIXEL*/


@ 005, 015 SAY "Na grid abaixo estão listados os itens que possuiam vigência futura já " OF oPanel FONT oFontT SIZE 400, 030 PIXEL
@ 015, 015 SAY "configurada." OF oPanel FONT oFontT SIZE 400, 030 PIXEL
@ 025, 015 SAY "Foram reajustados apenas as vigências que estavam ativas na database atual." OF oPanel FONT oFontT SIZE 400, 030 PIXEL
//Montagem do Browse
oProcFuturo := TcBrowse():New( 40, 10, 275, 095,,,, oPanel,,,,,,,,,,,, .F.,, .T.,, .F., )

oProcFuturo:AddColumn(TcColumn():New("Tabela",{ || OemToAnsi(aProcedFuturo[oProcFuturo:nAt,1]) },; //"Codigo"
         "@!",nil,nil,nil,025,.F.,.F.,nil,nil,nil,.F.,nil))     

oProcFuturo:AddColumn(TcColumn():New("Dt. Ini. Vig.",{ || OemToAnsi(aProcedFuturo[oProcFuturo:nAt,8]) },; //"Descricao"
         "@!",nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil))
         
oProcFuturo:AddColumn(TcColumn():New("Cod. Tabela",{ || OemToAnsi(aProcedFuturo[oProcFuturo:nAt,2]) },; //"Descricao"
         "@!",nil,nil,nil,015,.F.,.F.,nil,nil,nil,.F.,nil))    

oProcFuturo:AddColumn(TcColumn():New("Cod. Plano",{ || OemToAnsi(aProcedFuturo[oProcFuturo:nAt,3]) },; //"Descricao"
         "@!",nil,nil,nil,025,.F.,.F.,nil,nil,nil,.F.,nil))  
         
oProcFuturo:AddColumn(TcColumn():New("Cab / Itens",{ || OemToAnsi(aProcedFuturo[oProcFuturo:nAt,4]) },; //"Descricao"
         "@!",nil,nil,nil,50,.F.,.F.,nil,nil,nil,.F.,nil)) 
         
oProcFuturo:AddColumn(TcColumn():New("Cód. Tab. Atend.",{ || OemToAnsi(aProcedFuturo[oProcFuturo:nAt,5]) },; //"Descricao"
         "@!",nil,nil,nil,015,.F.,.F.,nil,nil,nil,.F.,nil)) 
         
oProcFuturo:AddColumn(TcColumn():New("Cod. Procedimento",{ || OemToAnsi(aProcedFuturo[oProcFuturo:nAt,6]) },; //"Descricao"
         "@!",nil,nil,nil,60,.F.,.F.,nil,nil,nil,.F.,nil)) 
         
oProcFuturo:AddColumn(TcColumn():New("Descricão",{ || OemToAnsi(aProcedFuturo[oProcFuturo:nAt,7]) },; //"Descricao"
         "@!",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))    

oProcFuturo:SetArray(aProcedFuturo)

Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} showNextParam
Função para verificar próximo do paineld e Wizard

@author  Fábio Siqueira / Renan Martins
@version P12
@since   07/2016
/*/
//---------------------------------------------------------------------------------
static function showNextParam(oWizard)
Local lRet 	:= .T.
Local lVerP	:= .F.
Local nI		:= 0
Local cVetTmp := ""
Local nCont := 0

	
DO CASE
	//Tela de seleção de níveis - verificar se RDA está preenchido
	case oWizard:nPanel == 2  
 		if (Empty(cCodRDA))
			msgAlert("Informe a RDA.")
			lRet := .F.
 		elseif (Empty(cVigIni)) .or.  alltrim(cVigIni) = alltrim("/  /")
			msgAlert("Informe a Vigência Inicial.")
			lRet := .F.			
		elseif ctod(cVigIni) <= dDataBase 
			msgAlert("A data de Vigência inicial deve ser maior que a data atual.")
			lRet := .F.					
		ELSEIF (cBCKRDA <> cCodRDA) //Se RDA é a mesma, mantêm na memória os resultados encontrados. Se não, atualiza
		   aValores 	:= {}
		   aProced  	:= {}
		   lVar	  	:= .F.
		   lVar1		:= .F.
		   PLSQRY2RP(cCodRDA) 
		   cBCKRDA := cCodRDA
		ENDIF
		
	//procedimentos de acordo com o nível escolhido
	case oWizard:nPanel == 3
		For nI := 1 TO LEN(aValores)
			IF (aValores[nI,4]) //Se True, significa que está marcada. Guardo então o nível da tabela
				cVetTmp += aValores[nI,1] + ', '
			ENDIF
		Next	
		IF ( Empty(cVetTmp) )
			msgAlert("Selecione ao menos um nível para sua exibição!")
			lRet := .F.
		ELSEIF (cVetBCK <> cVetTmp) .or. lHouveAltVal = .T.
		 	lHouveAltVal  := .F.
			cVetBCK := cVetTmp	
			aProced := {} 	
			PLSQRY3RP(cVetTmp)	
		ENDIF
		
	//Exibir Alerta para o usuário sobre as alterações	
	case oWizard:nPanel == 4
		For nI := 1 TO Len (aProced)
			If ( aProced[nI,8] )
				lVerP := .T.
			EndIf
		Next		
		IF ( !lVerP )
			msgAlert("Selecione ao menos a Tabela ou Procedimentos para atualização!")
			lRet := .F.
		else
			/*For nI := 1 TO LEN(aValores)
				IF (aValores[nI,4]) //Se True, significa que está marcada. Guardo então o nível da tabela
					cVetTmp += aValores[nI,1] + ', '
				ENDIF
			Next
			
			cVetBCK := cVetTmp	
			aProcedFuturo := {} 	
			PLSQRY4RP(cVetTmp)*/
		ENDIF	
	case oWizard:nPanel == 5
		For nI := 1 TO LEN(aValores)
			IF (aValores[nI,4]) //Se True, significa que está marcada. Guardo então o nível da tabela
				cVetTmp += aValores[nI,1] + ', '
			ENDIF
		Next
			
		cVetBCK := cVetTmp	
		aProcedFuturo := {}
		 
		For nI := 1 TO Len (aProced)
			If ( aProced[nI,8] )
				nCont += 1
			EndIf
		Next
		ProcRegua(nCont)
		processa( {|| ReajNiv(nCont, cVetTmp) }, "Processando", "Processando aguarde...", .f.)

ENDCASE
 
return(lRet)


//---------------------------------------------------------------------------------
/*/{Protheus.doc} ValidData ()
Validação de datas

@author  Fábio Siqueira dos Santos
@version P12
@since   29/07/2016
/*/
//---------------------------------------------------------------------------------
Static Function ValidData(cData)

If !Empty(AllTrim(cData)) .and.  alltrim(cData) <> alltrim("/  /") .And. Len(AllTrim(cData)) < 10 
	MsgInfo("A data digitada está incompleta! Informe uma data no formato: 99/99/9999!","Atenção") 
	Return(.F.)
EndIf

Return .T. 



//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLSENRPPG
Retorna o nome da RDA após escolha F3 ou digitação no campo

@author  Renan Martins
@version P12
@since   08/2016
/*/
//---------------------------------------------------------------------------------
Static Function PLSENRPPG(cCodRDA)
cNomeRda := Posicione("BAU",1,xFilial("BAU")+cCodRda,"BAU_NOME")
RETURN



//---------------------------------------------------------------------------------
/*/{Protheus.doc} PlsMrArV
Marca e desmarca todos dos arrays  

@author  Renan Martins
@version P12
@since   08/2016
@Obs aDadMark - Array com os dados / nPosic - Posição do array que contêm o lógico para atualizar
/*/
//---------------------------------------------------------------------------------
Static Function PlsMrArV (aDadMark, nPosic, lCheck, oObjTC)
Local nI	:= 0

IF (lCheck)
	For nI := 1 TO Len(aDadMark)
		aDadMark[nI,nPosic] := .T.
	Next
ELSE
	For nI := 1 TO Len(aDadMark)
		aDadMark[nI,nPosic] := .F.
	Next	
ENDIF

oObjTC:SetArray(aDadMark)
oObjTC:Refresh()

Return

Function PLS014CREA()
	
	if B4S->B4S_VIGINI > ddatabase
		if empty(B4S->B4S_DTCANC)
			If MsgYesNo("Confirma o cancelamento do reajuste ?")
				ProcRegua(12)
				processa( {|| CancReaj(B4S->B4S_CODIGO, B4S->B4S_DTREAJ) }, "Processando", "Processando aguarde...", .f.)
				MsgAlert("Cancelamento realizado com sucesso.")
			endif
		else
			MsgAlert("Reajuste já se encontra cancelado.")
		endif
	else
			MsgAlert("Tabela já se encontra vigente. Não é possível cancelar o reajuste.")
	endif
return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} PLS014RCON

@description Chama a rotina para geração de contratos
@author  Karine Riquena Limp
@version P12
@since   08/2016

/*/
//---------------------------------------------------------------------------------
Function PLS014RCON()
	PLS360GCON(nil,B4S->B4S_CODRDA)
Return

Static Function PlsVrRetRe(oModel, oPanel)
Local cSql 		:= PLSQRREJ("", oModel)
Local aResultados	:= {}
Local oRetD		:= Nil


IF (Empty(aResultados)) 
	cQuery	:= ChangeQuery(cSql)
	TcQuery cQuery New Alias "TResult"
	
	While ! TResult->(Eof())
		aadd(aResultados,{TResult->TABELA, TResult->RDA, TResult->CODPRO, TResult->USCOPGT,  TResult->USREPGT, TResult->USPPPGT,;
			            TResult->USREPGO, TResult->BANPGT,  TResult->UCOPGT,  TResult->VLREAL, TResult->CHPGT, TResult->VLFIXO,;
			            TResult->VLUSSAUDE})
		TResult->(DbSkip())
	Enddo
	
	TResult->(DBCLOSEAREA())
	
	 
	oRetD := TcBrowse():New( 20, 10, ((oPanel:nClientWidth)-300), ((oPanel:nClientHeight)-100),,,, oPanel,,,,,,,,,,,, .F.,, .T.,, .F.,,.T.,.T.)
	                                            
	oRetD:AddColumn(TcColumn():New("Tabela",{ || OemToAnsi(aResultados[oRetD:nAt,1]) },; //"Codigo"
	         "@!",nil,nil,nil,025,.F.,.F.,nil,nil,nil,.F.,nil))     
	
	oRetD:AddColumn(TcColumn():New("Cód RDA",{ || OemToAnsi(aResultados[oRetD:nAt,2]) },; //"Descricao"
	         "@!",nil,nil,nil,050,.F.,.F.,nil,nil,nil,.F.,nil))    
	
	oRetD:AddColumn(TcColumn():New("Cód. Procedimento",{ || ((aResultados[oRetD:nAt,3])) },; //"Descricao"
	         "@!",nil,nil,nil,070,.F.,.F.,nil,nil,nil,.F.,nil))  
	         
	oRetD:AddColumn(TcColumn():New("U.S. Pagamento ",{ || ((aResultados[oRetD:nAt,4])) },; //"Descricao"
	         "@!",nil,nil,nil,070,.F.,.F.,nil,nil,nil,.F.,nil))  
	
	oRetD:AddColumn(TcColumn():New("Banda Pagamento",{ || ((aResultados[oRetD:nAt,5])) },; //"Descricao"
	         "@!",nil,nil,nil,070,.F.,.F.,nil,nil,nil,.F.,nil))  
	
	oRetD:AddColumn(TcColumn():New("UCO Pagamento",{ || ((aResultados[oRetD:nAt,6])) },; //"Descricao"
	         "@!",nil,nil,nil,070,.F.,.F.,nil,nil,nil,.F.,nil))  
	
	oRetD:AddColumn(TcColumn():New("Valor Real",{ || ((aResultados[oRetD:nAt,7])) },; //"Descricao"
	         "@!",nil,nil,nil,070,.F.,.F.,nil,nil,nil,.F.,nil))  
	
	oRetD:AddColumn(TcColumn():New("C.H. Pagamento",{ || ((aResultados[oRetD:nAt,8])) },; //"Descricao"
	         "@!",nil,nil,nil,070,.F.,.F.,nil,nil,nil,.F.,nil)) 
	         
	oRetD:AddColumn(TcColumn():New("Valor Fixo",{ || ((aResultados[oRetD:nAt,9])) },; //"Descricao"
	         "@!",nil,nil,nil,070,.F.,.F.,nil,nil,nil,.F.,nil))  
	
	oRetD:AddColumn(TcColumn():New("Valor U.S. Saúde",{ || ((aResultados[oRetD:nAt,10])) },; //"Descricao"
	         "@!",nil,nil,nil,070,.F.,.F.,nil,nil,nil,.F.,nil))           
	
	oRetD:SetArray(aResultados)
	oRetD:Refresh()
ENDIF

Return