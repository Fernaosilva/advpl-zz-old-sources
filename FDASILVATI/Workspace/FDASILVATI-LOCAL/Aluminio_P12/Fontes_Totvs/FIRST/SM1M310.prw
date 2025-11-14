#INCLUDE "Protheus.ch"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM1M310.CH"
#INCLUDE "sdic.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM1M130
Lançamentos Contábeis
@author Felipe Leno
@since 14/11/2012
/*/
//-------------------------------------------------------------------
Function SM1M310()

Local oBrowse   := FWMBrowse():New()

//Objeto para "enganar" as validações dos campos que utilizam a getdados
Private oGetDB  := GetDadosFirst():New()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("CT2")
oBrowse:SetMenuDef("SM1M310")

// Titulo da Browse
oBrowse:SetDescription(STR0001)//"Lançamentos Contábeis"

// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)

//Adiciona Legendas no Browse
Legendas(oBrowse)

oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
MenuDef
@author Felipe Leno
@since 14/11/2012
/*/
//-------------------------------------------------------------------
Static Function MenuDef() 
Local aRet       := {}

ADD OPTION aRet TITLE STR0002   ACTION 'AxPesqui'        OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0003   ACTION 'VIEWDEF.SM1M310' OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0004   ACTION 'VIEWDEF.SM1M310' OPERATION 3  ACCESS 0 //"Incluir" 
ADD OPTION aRet TITLE STR0005   ACTION 'VIEWDEF.SM1M310' OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0006   ACTION 'VIEWDEF.SM1M310' OPERATION 5  ACCESS 0 //"Excluir" 

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} Legendas
Adiciona Legendas no Browse
@author Felipe Leno
@since 26/11/2012
/*/
//-------------------------------------------------------------------
Static Function Legendas(oBrowse)
oBrowse:AddLegend("CT2_EXPPRO == '1'","BLUE", STR0009)//"Lançamento Exportado"
oBrowse:AddLegend("CT2_EXPPRO <> '1'","BLACK",STR0010)//"Lançamento não Exportado"
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model
@author Felipe Leno
@since 26/11/2012
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruCab := FWFormStruct( 1, "CT2", {|cCampo|AvalCT2Cpo(cCampo,.T.)})//StruModCab()
Local oStruItem:= FWFormStruct( 1, "CT2") 
Local oStruTot := StruModTot()

Local nLock    := 0 //Lock do Documento para liberar a numeração caso clique em cancelar

Local oModel

//Sera Blocos de Inicializador padrão nos campos do cabeçalho.
oStruCab:SetProperty("CT2_LOTE",MODEL_FIELD_INIT,{|oModel|InitField("CT2_LOTE",oModel)})
oStruCab:SetProperty("CT2_DOC",MODEL_FIELD_INIT, {|oModel|InitField("CT2_DOC",oModel,@nLock)})

//Adiciona Gatilhos para atualizar os totalizadores
oStruItem:AddTrigger( ;
	"CT2_DC"		, ;            // [01] Id do campo de origem
	"CT2_DC"		, ;            // [02] Id do campo de destino
	{ |oModel| .T. } , ;            // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| AtuTotFlds(oModel)}  )   // [04] Bloco de codigo de execução do gatilho
oStruItem:AddTrigger( ;
	"CT2_VALOR"		, ;            // [01] Id do campo de origem
	"CT2_VALOR"		, ;            // [02] Id do campo de destino
	{ |oModel| .T. } , ;            // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| AtuTotFlds(oModel)}  )   // [04] Bloco de codigo de execução do gatilho
	

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM1M310", /*bPre*/, {|oMdl|M1M310Pos(oMdl)}, { |oMdl| M1M310Grv( oMdl ) }, { |oMdl| UnlockDoc( nLock ) })




// Adiciona ao modelo uma estrutura de formulário de edição por campo
// Campos do cabeçalho do Lançamento Contábil
oModel:AddFields( "CT2CAB", /*cOwner*/, oStruCab, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/ )

oModel:AddFields( "CT2TOTAIS","CT2CAB", oStruTot, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/ {||LoadTotais()})

// Adiciona ao modelo uma estrutura de formulário de edição por grid
// Campos dos itens do Lançamento Contábil
oModel:AddGrid( "CT2ITENS","CT2CAB", oStruItem,{ |oModel, nLine,cOp| M1M310LPre(oModel,nLine,cOp)}, { |oModelGrid, nLine | M1M310LPos( oModelGrid, nLine )}/*bLinePost*/, /*bPreVal*/, /*bPosVal*/,/*BLoad*/ )

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "CT2ITENS", { { "CT2_FILIAL", "xFilial( 'CT2' )" }, {"CT2_DATA","CT2_DATA"},{"CT2_LOTE","CT2_LOTE"},{"CT2_SBLOTE","CT2_SBLOTE"},{"CT2_DOC","CT2_DOC"} }, CT2->( IndexKey( 1 ) ) )


//Cabeçalho e totalizadores não são gravados na base
oModel:GetModel("CT2CAB"):SetOnlyQuery(.T.)
oModel:GetModel("CT2TOTAIS"):SetOnlyQuery(.T.)


// Liga o controle de nao repeticao de linha
oModel:GetModel( "CT2ITENS" ):SetUniqueLine( {"CT2_LINHA"} )

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0001 ) //"Lançamentos Contábeis"

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "CT2CAB" )   :SetDescription( STR0011 ) //"Cabeçalho"
oModel:GetModel( "CT2ITENS" ):SetDescription( STR0012 ) //"Itens"
oModel:GetModel( "CT2TOTAIS" ):SetDescription( STR0022 ) //"Totais"

oModel:SetPrimaryKey({"CT2_FILIAL","CT2_DATA","CT2_LOTE","CT2_DOC"})


// Valida a ativação do Model.
oModel:SetVldActivate({|oModel| ValidAct(oModel)})


// Executa bloco de código ao ativar o Model.
oModel:SetActivate({|oModel| InitModel(oModel)})  


Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF
ViewDEF dos Lançamentos Contábeis
@author Felipe Leno
@since 26/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel     := ModelDef( "SM1M310" )
// Cria a estrutura a ser usada na View
Local oStruCab   := FWFormStruct( 2, "CT2", {|cCampo|AvalCT2Cpo(cCampo,.T.)})//StruVieCab()
Local oStruItem  := FWFormStruct( 2, "CT2", {|cCampo|AvalCT2Cpo(cCampo,.F.)}) //Carrega na grid sem os campos do cabeçalho
Local oStruTot   := StruVieTot() //Carrega estrutura dos Campos de somatória
Local oView  

// Grupos
oStruTot:AddGroup( "Grupo01", ".", "Total Digitado", 1 )
oStruTot:AddGroup( "Grupo02", ".", "Totais de Impostos", 1 )

oStruTot:SetProperty( "*"         , MVC_VIEW_GROUP_NUMBER, "Grupo02" ) 
oStruTot:SetProperty( "TOTDIG", MVC_VIEW_GROUP_NUMBER, "Grupo01" )


//Deixa sub-lote oculto
oStruCab:RemoveField("CT2_SBLOTE")

//Deixa inalteravel todos os campos do cabeçalho
oStruCab:SetProperty( "*", MVC_VIEW_CANCHANGE, .F. )

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_CAB", oStruCab, "CT2CAB" )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  "VIEW_ITENS", oStruItem, "CT2ITENS" )
oView:AddIncrementField("VIEW_ITENS","CT2_LINHA")

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_TOTAIS",oStruTot ,"CT2TOTAIS"  )

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( "SUPERIOR",	10 ) // Box do Cabeçalho do Lançamento
oView:CreateHorizontalBox( "MEIO",		60 ) // Box dos Itens
oView:CreateHorizontalBox( "BAIXO", 	30 ) // Box dos totalizadores

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( "VIEW_CAB"      ,"SUPERIOR" )  // Cabeçalho 
oView:SetOwnerView( "VIEW_ITENS"    ,"MEIO" )      // Itens do Lançamento
oView:SetOwnerView( "VIEW_TOTAIS"   ,"BAIXO" )    //Totalizadores

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidAct
Valida ativação do model
@author Felipe Leno
@since 26/11/2012
/*/
//-------------------------------------------------------------------
Static Function ValidAct(oModel)
Local lRet       := .T.
Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} StruModTot
Estrutura dos totalizadores para o model
@author Felipe Leno
@since 26/11/2012
/*/
//-------------------------------------------------------------------
Static Function StruModTot()
Local oStruct   := FWFormModelStruct():New()

//Total Débito
oStruct:AddField( ;
	STR0013               , ;              // [01] Titulo do campo
	STR0013               , ;              // [02] ToolTip do campo
	"TOTDEB"              , ;              // [03] Id do Field
	"N"                   , ;              // [04] Tipo do campo
	17                    , ;              // [05] Tamanho do campo
	2                     , ;              // [06] Decimal do campo
	Nil                   , ;              // [07] Code-block de validação do campo
	{||.F.}               , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	{||0}                 , ;              // [11] Code-block de inicializacao do campo
	Nil                   , ;              // [12] Indica se trata-se de um campo chave
	.T.                   , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)          		                   // [14] Indica se o campo é virtual
                                 
//Total Crédito
oStruct:AddField( ;
	STR0014               , ;              // [01] Titulo do campo
	STR0014               , ;              // [02] ToolTip do campo
	"TOTCRED"             , ;              // [03] Id do Field
	"N"                   , ;              // [04] Tipo do campo
	17                    , ;              // [05] Tamanho do campo
	2                     , ;              // [06] Decimal do campo
	Nil                  , ;              // [07] Code-block de validação do campo
	{||.F.}               , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	{||0}                 , ;              // [11] Code-block de inicializacao do campo
	Nil                   , ;              // [12] Indica se trata-se de um campo chave
	.T.                  , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.) 

//Total Digitado
oStruct:AddField( ;
	STR0015               , ;              // [01] Titulo do campo
	STR0015               , ;              // [02] ToolTip do campo
	"TOTDIG"              , ;              // [03] Id do Field
	"N"                   , ;              // [04] Tipo do campo
	17                    , ;              // [05] Tamanho do campo
	2                     , ;              // [06] Decimal do campo
	Nil                   , ;              // [07] Code-block de validação do campo
	{||.F.}               , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	{||0}                 , ;              // [11] Code-block de inicializacao do campo
	Nil                   , ;              // [12] Indica se trata-se de um campo chave
	.T.                   , ;              // [13] Indica se o campo pode receber valor em uma operação de update.
	.T.)

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} StruVieTot
Estrutura dos totalizadores para o View
@author Felipe Leno
@since 26/11/2012
/*/
//-------------------------------------------------------------------
Static Function StruVieTot()
Local oStruct   := FWFormViewStruct():New()
Local cPictVal  := PesqPict("CT2","CT2_VALOR")

//Total Débito
oStruct:AddField( ;
	"TOTDEB"               , ;              // [01] Campo
	"01"                   , ;              // [02] Ordem
	STR0013                , ;              // [03] Titulo
	STR0013                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	cPictVal               , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	                , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)                                    // [16] Virtual

//Total Crédito
oStruct:AddField( ;
	"TOTCRED"              , ;              // [01] Campo
	"02"                   , ;              // [02] Ordem
	STR0014                , ;              // [03] Titulo
	STR0014                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	cPictVal               , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	                , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.)	 									 // [16] Virtual
	
//Total Digitado
oStruct:AddField( ;
	"TOTDIG"               , ;              // [01] Campo
	"03"                   , ;              // [02] Ordem
	STR0015                , ;              // [03] Titulo
	STR0015                , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	"GET"                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	cPictVal               , ;              // [07] Picture
	                       , ;              // [08] PictVar
	                       , ;              // [09] F3
	.F.   	                , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.F.) 								 		 // [16] Virtual


Return oStruct
//-------------------------------------------------------------------
/*/{Protheus.doc} InitModel
Inicia o Model
@author Felipe Leno
@since 26/11/2012
/*/
//-------------------------------------------------------------------
Static Function InitModel(oModel)
Local nOperation:= oModel:GetOperation()

If(nOperation == MODEL_OPERATION_INSERT)
	//Atribuido neste momento para não apresentar erro na hora de salvar.
	oModel:GetModel("CT2CAB"):SetValue("CT2_DATA",dDatabase())
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AvalCT2CPO
Avalia se o campo deve ser adicionado à estrutura(usado nos itens)
@author Felipe Leno
@since 26/11/2012
/*/
//-------------------------------------------------------------------
Static Function AvalCT2Cpo(cCampo,lCab)
Local aCab       := {"CT2_FILIAL","CT2_SBLOTE","CT2_DATA","CT2_LOTE","CT2_DOC"} //Campos apresentados para o Cabeçalho
Local lRet       := .T.
Local lFind      := .F.
Local nI         := 0

//Procura se o campo está incluido
For nI := 1 To Len(aCab)
	If(cCampo==aCab[nI])
		lFind := .T.
	EndIf
Next
//Verificação quando é item
If(lFind .And. !lCab)
	lRet := .F.
//Verificação quando é cab
ElseIf(lCab .And. !lFind)
	lRet := .F.
EndIf


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDoc
Pega o número do próximo Documento
@author Felipe Leno
@since 26/11/2012
/*/
//-------------------------------------------------------------------
Static Function GetDoc(cLote,nLock)
Local cDoc       := space(6)
Local dDataLanc  := dDatabase()
Local cSubLote   := "001"	
Do While !ProxDoc(dDataLanc,cLote,cSubLote,@cDoc,@nLock)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o N§ do Doc estourou, incrementa o lote         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cLote := SOMA1(cLote)
	DbSelectArea("SX5")
	MsSeek(xFilial("SX5")+"09"+cModulo)
	RecLock("SX5")
	SX5->X5_DESCRI := Substr(cLote,3,4)
	MsUnlock()
Enddo


Return cDoc

//-------------------------------------------------------------------
/*/{Protheus.doc} M1M310LPos
Pós Validação da grid, foram consideradas as validações relevantes
da função CT105LINOK
@author Felipe Leno
@since 27/11/2012
/*/
//-------------------------------------------------------------------
Static Function M1M310LPos( oModelGrid, nLine )
Local nOperation  := oModelGrid:GetOperation()		
Local cDc         := oModelGrid:GetValue("CT2_DC")
Local lRet        := .T.
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Bloco de Valida‡oes Lancamentos a Debito                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOperation <> MODEL_OPERATION_DELETE
	If cDC $ "13"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ CONTA CONTABIL A DEBITO                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a conta foi preenchida                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty( oModelGrid:GetValue("CT2_DEBITO") )
			Help(2,"FALTA DEB",STR0016,STR0017) // "A Conta de Débito não foi preenchida"###"Para esse tipo de Lançamento, é necessário preencher a Conta de Débito"
			lRet := .F.				
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a conta existe e nao e sintetica                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			lRet:= ValidaConta(oModelGrid:GetValue("CT2_DEBITO"),"1",,,.T.,)
		Endif			
	Endif

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Bloco de Valida‡oes Lancamentos a Credito                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If cDC $ "23"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CONTA CONTABIL A CREDITO                                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a conta foi preenchida                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty( oModelGrid:GetValue("CT2_CREDIT") )
				Help(2,"FALTA CRD",STR0018,STR0019) // "A Conta de Crédito não foi preenchida"###"Para esse tipo de Lançamento, é necessário preencher a Conta de Crédito"
				lRet := .F.
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se a conta existe e nao e sintetica                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lRet     
					lRet := ValidaConta(cCredito,"2",,,.T.,)
				Endif
			EndIf
		EndIf
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validar Lancamentos com Contas Credito/Debito Iguais                                ³
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If (oModelGrid:GetValue("CT2_DEBITO") == oModelGrid:GetValue("CT2_CREDIT")) .And. cDC == "3"
			Help(2,"CTAEQUA123",STR0020,STR0021) // "As Contas de Crédito e Débito são iguais"###"Preencha os campos com contas diferentes"
			lRet  := .F.
		EndIf
	EndIf
	
	//------------------------------------------
	//Lançamento sem valor
	//------------------------------------------
	If lRet
		If(oModelGrid:GetValue("CT2_VALOR")<=0)
			Help(2,"ZERADO",STR0023,STR0024) // "O Valor do Lançamento Contábil está zerado ou negativo"###"Prencha o valor corretamente"
			lRet  := .F.
		EndIf
	EndIf

EndIf
	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M1M310Grv
Grava os Lançamentos Contábeis
@author Felipe Leno
@since 27/11/2012
/*/
//-------------------------------------------------------------------
Static Function M1M310Grv(oModel)
Local nOperation := oModel:GetOperation()

If(nOperation<>MODEL_OPERATION_DELETE)
	//Aplica últimas alterações necessárias antes da gravação
	PrepareGrv(oModel)
EndIf

//Grava modelo
FormCommit(oModel)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} PrepareGrv
Efetua as últimas alterações necessárias no modelo antes da gravação
@author Felipe Leno
@since 27/11/2012
/*/
//-------------------------------------------------------------------
Static Function PrepareGrv(oModel)
Local cSubLote  := "001"
Local cLote     := oModel:GetValue("CT2CAB","CT2_LOTE")
Local cDoc      := oModel:GetValue("CT2CAB","CT2_DOC")
Local dData     := oModel:GetValue("CT2CAB","CT2_DATA")

Local nI        := 0
Local nOperation:= oModel:GetOperation()

Local oModelGrid:= oModel:GetModel("CT2ITENS")

For nI := 1 To oModelGrid:Length()
	oModelGrid:GoLine(nI)
	If(!oModelGrid:IsDeleted())
		//Campos recuperados por padrão do cabeçalho
		oModelGrid:SetValue("CT2_LOTE",cLote)
		oModelGrid:LoadValue("CT2_SBLOTE",cSubLote)
		oModelGrid:SetValue("CT2_DOC",cDoc)
		oModelGrid:SetValue("CT2_DATA",dData)
			
		//Campo indicando inclusão manual
		If(nOperation==MODEL_OPERATION_INSERT)
			oModelGrid:LoadValue("CT2_MANUAL","1")
		EndIf
		
		//Indica que não foi realizada Exportação da prosoft.
		oModelGrid:LoadValue("CT2_EXPPRO","2")
	EndIf

Next

oModelGrid:GoLine(1)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuTotFlds
Atualiza os campos totalizadores
@author Felipe Leno
@since 28/11/2012
/*/
//-------------------------------------------------------------------
Static Function AtuTotFlds(oModelGrid,nLinha)
Local nI         := 0
Local cDC        := ""
Local oMod
Local nCred      := 0
Local nDeb       := 0
Local nDigit     := 0
Local nSaveLine  := oModelGrid:GetLine()

Local oModelTot  := oModelGrid:GetModel("CT2CAB"):GetModel("CT2TOTAIS")

Default nLinha   := 0 //Caso nLinha seja informado, irá desconsiderar essa linha no somatorio.

//Atualiza Totalizadores
For nI:= 1 To oModelGrid:GetQtdLine()
	oModelGrid:GoLine(nI)
	//Será considerado pelo totalizador se a linha estiver deletada e for informada no segundo parametro
	//ou se a linha não estiver deletada e nao for informada no segundo parametro
	If((!oModelGrid:IsDeleted() .And. nLinha<>nI).Or.(oModelGrid:IsDeleted().And.nLinha==nI))
		//Tipo de Lançamento
		cDC := oModelGrid:GetValue("CT2_DC")
		nDigit+= oModelGrid:GetValue("CT2_VALOR")
		//Débito
		If (cDC $'1|3')
			nDeb+= oModelGrid:GetValue("CT2_VALOR")
		EndIf
		//Crédito
		If (cDC $'2|3')
			nCred+= oModelGrid:GetValue("CT2_VALOR")
		EndIf
	EndIf
Next
//Atualiza Totalizadores
oModelTot:LoadValue("TOTDEB",nDeb)
oModelTot:LoadValue("TOTCRED",nCred)
oModelTot:LoadValue("TOTDIG",nDigit)


oModelGrid:GoLine(nSaveLine)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} M1M310LPre
Atualiza totalizadores a cada exclusão de linha.
@author Felipe Leno
@since 28/11/2012
/*/
//-------------------------------------------------------------------
Static Function M1M310LPre(oModel,nLine,cOp)
//Local nOperation := oModel:GetOperation()
Local lRet       := .T.
//Atualiza objeto que simula msnewgetdados
oGetDB:nAt := nLine

//Atualiza totalizadores em caso de Deleção de Linha
If (cOp=="DELETE" .Or. cOp=="UNDELETE")
	AtuTotFlds(oModel,nLine)
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} LoadTotais
Efetua a carga dos totalizadores.
@author Felipe Leno
@since 28/11/2012
/*/
//-------------------------------------------------------------------
Static Function LoadTotais()
Local nDeb       := 0
Local nCred      := 0
Local nDigit     := 0

Local aAreaCT2   := CT2->(GetArea())
Local aArea      := GetArea()

Local cKey       := CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC)
Local cDC        := ""

DBSelectArea("CT2")
DBSetOrder(1)
DBGoTop()
DBSeek(cKey)

//Conta os valores de todos os lançamentos filhos
While !EOF() .And. cKey == CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE+CT2_DOC
	//Tipo de Lançamento
	cDC := CT2_DC
	nDigit+= CT2_VALOR
	//Débito
	If (cDC $'1|3')
		nDeb+= CT2_VALOR
	EndIf
	//Crédito
	If (cDC $'2|3')
		nCred+= CT2_VALOR
	EndIf	
	CT2->(DBSkip())
EndDo

RestArea(aAreaCT2)
RestArea(aArea)
Return {nDeb,nCred,nDigit}




//-------------------------------------------------------------------
/*/{Protheus.doc} FormCommit
Efetua a gravação do Model
@author Felipe Leno
@since 29/11/2012
/*/
//-------------------------------------------------------------------
Static Function FormCommit(oModel)
Local nOperation := oModel:GetOperation()
Local oModelGrid := oModel:GetModel("CT2ITENS")

Local nX         := 0

//Se for inclusão, cria novos registros na tabela ct2
If nOperation==MODEL_OPERATION_INSERT
	//=========
	//Inclusão
	//=========
	//Grava todas as linhas na base
	For nX:= 1 To oModelGrid:Length()
		oModelGrid:GoLine(nX)
		If(!oModelGrid:IsDeleted())
			InsertCT2(oModelGrid)
		EndIf
	Next
	
ElseIf nOperation==MODEL_OPERATION_UPDATE
	//=========
	//Alteração
	//=========	
	For nX:= 1 To oModelGrid:Length()
		oModelGrid:GoLine(nX)
		//Se a linha foi excluida, elimina da base de dados
		If(oModelGrid:IsDeleted())
			DeleteCT2(oModelGrid) //Deleta linha
		//Se a linha foi alterada, altera os valores
		ElseIf(oModelGrid:IsUpdated())
			UpdateCT2(oModelGrid)
		//Para linhas novas são criados novos registros na base
		ElseIf(oModelGrid:IsInserted())
			InsertCT2(oModelGrid)
		EndIf
	Next
	
Else  
	//=========
	//Exclusão
	//=========
	//Deleta todas as linhas
	For nX:= 1 To oModelGrid:Length()
		oModelGrid:GoLine(nX)
		DeleteCT2(oModelGrid)
	Next
EndIf
	

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} InsertCT2
Cria novo registro da tabela ct2 na base
@author Felipe Leno
@since 29/11/2012
/*/
//-------------------------------------------------------------------
Static Function InsertCT2(oModel)
Local oStruct    := oModel:GetStruct()
Local aFields    := oStruct:GetFields()
Local nI         := 0

Begin Transaction
RecLock("CT2",.T.)
//Grava todos os campos
For nI:= 1 To Len(aFields)
	//Exemplo: CT2->CT2_LINHA := oModelGrid:GetValue("CT2_LINHA")
	&("CT2->"+aFields[nI][3]):= oModel:GetValue(aFields[nI][3])
Next

CT2->CT2_FILIAL := xFilial("CT2")
MsUnlock()
End Transaction

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} UpdateCT2
altera um registro da tabela ct2 na base
@author Felipe Leno
@since 29/11/2012
/*/
//-------------------------------------------------------------------
Static Function UpdateCT2(oModel)
Local oStruct    := oModel:GetStruct()
Local aFields    := oStruct:GetFields()
Local nI         := 0
Local lLocate    := .T.

Local cKey       := xFilial("CT2")+DTOS(oModel:GetValue("CT2_DATA"))+oModel:GetValue("CT2_LOTE")+;
					   oModel:GetValue("CT2_SBLOTE")+oModel:GetValue("CT2_DOC")+oModel:GetValue("CT2_LINHA")

lLocate := CT2->(DBSeek(cKey))

//Se encontrou registro na base altera, senao inclui
Begin Transaction
RecLock("CT2",!lLocate)
//Grava todos os campos
For nI:= 1 To Len(aFields)
	//Exemplo: CT2->CT2_LINHA := oModelGrid:GetValue("CT2_LINHA")
	&("CT2->"+aFields[nI][3]):= oModel:GetValue(aFields[nI][3])
Next

//Flag de registro manual
If (!lLocate)
	CT2->CT2_MANUAL := "1"
EndIf
CT2->CT2_FILIAL := xFilial("CT2")
MsUnlock()
End Transaction

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} DeleteCT2
Apaga um registro da tabela ct2 na base
@author Felipe Leno
@since 29/11/2012
/*/
//-------------------------------------------------------------------
Static Function DeleteCT2(oModel)
Local oStruct    := oModel:GetStruct()
Local aFields    := oStruct:GetFields()

Local cKey       := xFilial("CT2")+DTOS(oModel:GetValue("CT2_DATA"))+oModel:GetValue("CT2_LOTE")+;
					   oModel:GetValue("CT2_SBLOTE")+oModel:GetValue("CT2_DOC")+oModel:GetValue("CT2_LINHA")
//Deleta registro da base
If(CT2->(DBSeek(cKey)))
	RecLock("CT2",.F.)
	DBDelete()
	MsUnlock()
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} M1M310Pos
Pós Validação do Model
@author Felipe Leno
@since 04/12/2012
/*/
//-------------------------------------------------------------------
Static Function M1M310Pos(oModel)
Local lRet       := .T.
Local nOp        := oModel:GetOperation()

//Caso os valores de crédito e débito não confiram, pergunta se o usuário quer prosseguir.
If ( nOp<>MODEL_OPERATION_DELETE .And. oModel:GetValue("CT2TOTAIS","TOTDEB") <> oModel:GetValue("CT2TOTAIS","TOTCRED") )
	lRet := MsgYesNo(STR0025,"Totais") //"Os Totais de Débito e Crédito não conferem. Deseja prosseguir?"
	If(!lRet)
		Help(2,"TOTAIS",STR0026,STR0027)//"Os Totais de Débito e Crédito não conferem."#"Insira valores iguais para Débito e Crédito ou confirme para prosseguir com valores divergentes"
	EndIf
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} InitField
Trata os valores iniciais do campo do cabeçalho
@author Felipe Leno
@since 05/12/2012
/*/
//-------------------------------------------------------------------
Static Function InitField(cField,oModel,nLock)
Local xVal      := CriaVar("CT2",cField)
Local nOperation:= oModel:GetOperation()
Local cLote      := PadL(AllTrim(Posicione("SX5",1,"09FIN","X5_DESCRI")),FieldDIC("CT2_LOTE",SD_FSIZE,"CT2" ),"0")  //Lote contabil
//Apenas inicia o campo se for operação de inserção
If (nOperation==MODEL_OPERATION_INSERT)
	If(cField == "CT2_DATA")
		xVal := dDatabase()
	ElseIf (cField == "CT2_LOTE")
		xVal := cLote
	ElseIf (cField == "CT2_DOC")
		xVal := GetDoc(cLote,@nLock)
	EndIf
EndIf

Return xVal
