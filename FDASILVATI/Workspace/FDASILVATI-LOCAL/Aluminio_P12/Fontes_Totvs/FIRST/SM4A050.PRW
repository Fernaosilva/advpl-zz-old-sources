#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM4A050.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM4A050
Configuração de exportação para Série 3
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM4A050()
Local oModel     := FwLoadModel("SM4A050")
Local cArquivo	 := ""  
Local nTamArq	 := 0
Local lFileName  := ExistDir("\cfg_exps3\")

Private nHandle1   := 0
Private cBuffer	   := ""
Private aDic       := SmallBra()                 
Private nOperIni   := 0

//Cria pasta no diretório do First
If  !lFileName
	MakeDir( "\cfg_exps3\" )
	MakeDir( "\cfg_exps3\Backup" )
EndIf

If MsgYesNo("Deseja abrir um layout existente?")
	 cArquivo := cGetFile("*.XML|*.XML",OemToAnsi("Abrir Arquivo..."),,"SERVIDOR\cfg_exps3\",.T.,GETF_NOCHANGEDIR,.T.)	 					
	 If !Empty(cArquivo)
		nHandle1 := FOpen(cArquivo,64)
		FSEEK(nHandle1,0,0)
		nTamArq  := FSEEK(nHandle1,0,2)
		FSEEK(nHandle1,0,0)   
		FREAD(nHandle1,@cBuffer,nTamArq)
		
		oModel:SetLoadXML({ || cBuffer})
				
		nRet := FWExecView("Alterar","SM4A050",MODEL_OPERATION_UPDATE, , , , , , , , ,oModel)				
	Else
		oModel:SetOperation(MODEL_OPERATION_INSERT)
		nRet := FWExecView("Incluir", "SM4A050", MODEL_OPERATION_INSERT, , , , , , , , , )
	EndIf
Else
	oModel:SetOperation(MODEL_OPERATION_INSERT)
	// Incluir um arquivo de configuração
	nRet := FWExecView("Incluir", "SM4A050", MODEL_OPERATION_INSERT, , , , , , , , , )
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model
@author Wilson Jorge Tedokon
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruTRA := DefStrMTra()
Local oStruTRB := DefStrMTrb()
Local oStruTRC := DefStrMTrc()

Local oModel
Local nI       := 0
Local aFields  := {}

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SM4A050",/*{ |oMdl| M4MA050Pre( oMdl ) }*/,{ |oMdl| M4MA050Pos( oMdl ) } , { |oMdl| M4A050Grv( oMdl ) } , )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( "TRAMASTER", /*cOwner*/, oStruTRA, , ,{ || {} })

// Adiciona ao modelo uma estrutura de formulário de edição por grid
//Folder Campos Principal
oModel:AddGrid( "TRBDETAIL", "TRAMASTER", oStruTRB, ,/* {||ValidTam("TRB")}*/, , ,{ || {} })

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "TRBDETAIL", { {"TRB_ARQ", "TRA_ARQ"} }, "TRB_ARQ" )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
// Folder Campos Detalhe
oModel:AddGrid( "TRCDETAIL", "TRAMASTER", oStruTRC, ,/*{||ValidTam("TRC")} */, , , { || {} })

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( "TRCDETAIL", { { "TRC_ARQ", "TRA_ARQ" } }, "TRC_ARQ" )

// Liga o controle de nao repeticao de linha
oModel:GetModel( "TRBDETAIL" ):SetUniqueLine( {"TRB_SEQ"} )

//Grid de vencimentos não é obrigatória
oModel:GetModel( "TRCDETAIL" ):SetOptional(.T.) 
                                                                                                   	 
// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( "Configuração do layout de exportação...." ) //"Configuração do layout de exportação...."

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( "TRAMASTER" ):SetDescription( "Configuração do cabeçalho" ) 
oModel:GetModel( "TRCDETAIL" ):SetDescription( "Configuração dos campos do cabeçalho" ) 
oModel:GetModel( "TRCDETAIL" ):SetDescription( "Configuração dos campos do detalhe" ) 

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF
ViewDEF do Pedido de Venda
@author Wilson Jorge Tedokon
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel     := ModelDef( "SM4A050" )
Local oStruTRA   := DefStrVTra()
Local oStruTRB   := DefStrVTrb()
Local oStruTRC   := DefStrvTrc()
Local oView  

/*
// Altero propriedades dos campos da estrutura, no caso colocando cada campo no seu grupo
//
// SetProperty( <Campo>, <Propriedade>, <Valor> )
//
// Propriedades existentes para View (lembre-se de incluir o FWMVCDEF.CH):
//			MVC_VIEW_IDFIELD
//			MVC_VIEW_ORDEM
//			MVC_VIEW_TITULO
//			MVC_VIEW_DESCR
//			MVC_VIEW_HELP
//			MVC_VIEW_PICT
//			MVC_VIEW_PVAR
//			MVC_VIEW_LOOKUP
//			MVC_VIEW_CANCHANGE
//			MVC_VIEW_FOLDER_NUMBER
//			MVC_VIEW_GROUP_NUMBER
//			MVC_VIEW_COMBOBOX
//			MVC_VIEW_MAXTAMCMB
//			MVC_VIEW_INIBROW
//			MVC_VIEW_VIRTUAL
//			MVC_VIEW_PICTVAR	    
//
*/
// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( "VIEW_TRA", oStruTRA, "TRAMASTER" )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  "VIEW_TRB", oStruTRB, "TRBDETAIL" )
oView:AddIncrementField("VIEW_TRB","TRB_SEQ")

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  "VIEW_TRC", oStruTRC, "TRCDETAIL" )
oView:AddIncrementField("VIEW_TRC","TRC_SEQ")

//Inclui botão para alterar sequencia Aba Principal.
oView:AddOtherObject( "BOTAO_PRINCIPAL", { |oPanel| M4ASeqPrin(oPanel ,oView ) } )

//Inclui botão para alterar sequencia Aba Detalhe.
oView:AddOtherObject( "BOTAO_DETALHE", { |oPanel| M4ASeqDet(oPanel ,oView ) } )

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( "SUPERIOR", 	40 ) // Box dos Cabeçalho Superior
oView:CreateHorizontalBox( "INFERIOR", 	60 ) // Box dos folders Inferior

// Folders do rodapé da tela 
oView:CreateFolder("MYFOLDER","INFERIOR")
oView:addSheet("MYFOLDER", "Campos_principais", "Campos principais") // Campos Alias principal
oView:addSheet("MYFOLDER", "Campos_detalhes", 	"Campos detalhes") // Campos Alias detalhe

// Criação dos box horizontais
oView:CreateVerticalBox( "CAMPOS_PRINCIPAIS" , 92 , , , "MYFOLDER" , "Campos_principais" ) //Campos principais
oView:CreateVerticalBox( "BOTAO_PRINCIPAL"   , 08 , , , "MYFOLDER" , "Campos_principais" ) //Botao sequencia Principal
oView:CreateVerticalBox( "CAMPOS_DETALHES"   , 92 , , , "MYFOLDER" , 	"Campos_detalhes") //Campos detalhes
oView:CreateVerticalBox( "BOTAO_DETALHE"     , 08 , , , "MYFOLDER" , "Campos_detalhes" )   //Botao sequencia Detalhe

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( "VIEW_TRA"	 	   , "SUPERIOR" ) 
    
// Folders do rodapé da tela
oView:SetOwnerView(	"VIEW_TRB"	       , "CAMPOS_PRINCIPAIS" ) //CAMPOS_PRINCIPAIS
oView:SetOwnerView(	"VIEW_TRC"	       , "CAMPOS_DETALHES" ) //CAMPOS_DETALHES
oView:SetOwnerView(	"BOTAO_PRINCIPAL"  , "BOTAO_PRINCIPAL" )//Botao sequencia Principal
oView:SetOwnerView(	"BOTAO_DETALHE"    , "BOTAO_DETALHE" )    //Botao sequencia Detalhe    

nOperIni := oModel:GetOperation()

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})
 
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrMTRA
@author Wilson Jorge Tedokon
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrMTRA(  )
Local aArea    := GetArea()
Local bValid   := {||} 
Local bWhen    := {||} 
Local Nil      := {||} 
Local aCombo   := {}
Local aTeste   := {}

oStruct := FWFormModelStruct():New()

oStruct:AddTable( ;
	"TRA"               	 , ;  // [01] Alias da tabela
	{"TRA_ARQ"} 			 , ;  // [02] Array com os campos que correspondem a primary key
	"Cabeçalho temporário"    )   // [03] Descrição da tabela
	

oStruct:AddIndex( ;
	1      			, ;             // [01] Ordem do indice
	"01"    		, ;             // [02] ID
	"TRA_ARQ"    	, ;             // [03] Chave do indice
	"Indice 1" 		, ;             // [04] Descrição do indice
	""       		, ;             // [05] Expressão de lookUp dos campos de indice
	"" 				, ;             // [06] Nickname do indice
	.T. )      						// [07] Indica se o indice pode ser utilizado pela interface

bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := (ValidName(oModel:GetValue("TRA_ARQ")) .And. ValidEspac( oModel:GetValue("TRA_ARQ")) ), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )
bWhen  := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := EditCpo( oModel ) , FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' ) 

oStruct:AddField( ;
	"Nome do Arquivo"     , ;              // [01] Titulo do campo
	"Nome do Arquivo"     , ;              // [02] ToolTip do campo
	"TRA_ARQ"             , ;              // [03] Id do Field
	"C"                   , ;              // [04] Tipo do campo
	40                    , ;              // [05] Tamanho do campo
	0                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	bWhen                 , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.T.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                   , ;              // [11] Code-block de inicializacao do campo
	NIL                   , ;              // [12] Indica se trata-se de um campo chave
	.F.                   , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                   // [14] Indica se o campo é virtual

oStruct:AddField( ;
	"Nome do Layout"     , ;              // [01] Titulo do campo
	"Nome do Layout"     , ;              // [02] ToolTip do campo
	"TRA_NOME"           , ;              // [03] Id do Field
	"C"                  , ;              // [04] Tipo do campo
	40                   , ;              // [05] Tamanho do campo
	0                    , ;              // [06] Decimal do campo
	Nil                  , ;              // [07] Code-block de validação do campo
	Nil                  , ;              // [08] Code-block de validação When do campo
	Nil                  , ;              // [09] Lista de valores permitido do campo
	.T.                  , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                  , ;              // [11] Code-block de inicializacao do campo
	NIL                  , ;              // [12] Indica se trata-se de um campo chave
	.F.                  , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                  // [14] Indica se o campo é virtual]

bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := ValidAlias( oModel , oModel:GetValue("TRA_ALIAS1") ), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )
bWhen  := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := EditCpo( oModel ) , FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' ) 

oStruct:AddField( ;
	"Alias"               , ;              // [01] Titulo do campo
	"Alias"               , ;              // [02] ToolTip do campo
	"TRA_ALIAS1"          , ;              // [03] Id do Field
	"C"                   , ;              // [04] Tipo do campo
	3                     , ;              // [05] Tamanho do campo
	0                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	bWhen                 , ;              // [08] Code-block de validação When do campo
	Nil                   , ;              // [09] Lista de valores permitido do campo
	.T.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                   , ;              // [11] Code-block de inicializacao do campo
	NIL                   , ;              // [12] Indica se trata-se de um campo chave
	.F.                   , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                   // [14] Indica se o campo é virtual 

bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := ValidOrdem(oModel:GetValue("TRA_ALIAS1"),oModel:GetValue("TRA_ORDEM1")), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )
bWhen  := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := EditCpo( oModel ) , FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' ) 

oStruct:AddField( ;
	"Ordem"               , ;              // [01] Titulo do campo
	"Ordem"               , ;              // [02] ToolTip do campo
	"TRA_ORDEM1"          , ;              // [03] Id do Field
	"N"                   , ;              // [04] Tipo do campo
	2                     , ;              // [05] Tamanho do campo
	0                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	bWhen                 , ;              // [08] Code-block de validação When do campo
	                      , ;              // [09] Lista de valores permitido do campo
	.T.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                   , ;              // [11] Code-block de inicializacao do campo
	NIL                   , ;              // [12] Indica se trata-se de um campo chave
	.F.                   , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                   // [14] Indica se o campo é virtual 
	
oStruct:AddField( ;
	"Indice Principal"		, ;              // [01] Titulo do campo
	"Indice Principal"		, ;              // [02] ToolTip do campo
	"TRA_IND1"              , ;              // [03] Id do Field
	"C"						, ;              // [04] Tipo do campo
	60						, ;              // [05] Tamanho do campo
	0				 		, ;              // [06] Decimal do campo
	Nil				        , ;              // [07] Code-block de validação do campo
	Nil					    , ;              // [08] Code-block de validação When do campo
	Nil						, ;              // [09] Lista de valores permitido do campo
	.F.						, ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil					    , ;              // [11] Code-block de inicializacao do campo
	NIL						, ;              // [12] Indica se trata-se de um campo chave
	.F.						, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                     // [14] Indica se o campo é virtual
	

oStruct:AddField( ;
	"Agrupamento"			, ;              // [01] Titulo do campo
	"Agrupamento"			, ;              // [02] ToolTip do campo
	"TRA_AGRUP1"            , ;              // [03] Id do Field
	"C"						, ;              // [04] Tipo do campo
	60						, ;              // [05] Tamanho do campo
	0						, ;              // [06] Decimal do campo
	Nil			    		, ;              // [07] Code-block de validação do campo
	Nil          			, ;              // [08] Code-block de validação When do campo
	Nil						, ;              // [09] Lista de valores permitido do campo
	.F.						, ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil				    	, ;              // [11] Code-block de inicializacao do campo
	NIL						, ;              // [12] Indica se trata-se de um campo chave
	.F.						, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                     // [14] Indica se o campo é virtual	

oStruct:AddField( ;
	"Filtro"				, ;              // [01] Titulo do campo
	"Filtro"				, ;              // [02] ToolTip do campo
	"TRA_FILTR1"            , ;              // [03] Id do Field
	"C"						, ;              // [04] Tipo do campo
	200						, ;              // [05] Tamanho do campo
	0						, ;              // [06] Decimal do campo
	Nil				    	, ;              // [07] Code-block de validação do campo
	Nil					    , ;              // [08] Code-block de validação When do campo
	Nil						, ;              // [09] Lista de valores permitido do campo
	.F.						, ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil				     	, ;              // [11] Code-block de inicializacao do campo
	NIL						, ;              // [12] Indica se trata-se de um campo chave
	.F.						, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                     // [14] Indica se o campo é virtual
	
oStruct:AddField( ;
	"Gerar Registro com o Nome do Campo", ;              // [01] Titulo do campo
	"Gerar Registro com o Nome do Campo", ;              // [02] ToolTip do campo
	"TRA_REGCA1"         				, ;              // [03] Id do Field
	"C"									, ;              // [04] Tipo do campo
	1									, ;              // [05] Tamanho do campo
	0									, ;              // [06] Decimal do campo
	Nil								    , ;              // [07] Code-block de validação do campo
	Nil								    , ;              // [08] Code-block de validação When do campo
	{'1=Sim','2=Não'}				 	, ;              // [09] Lista de valores permitido do campo
	.F.									, ;              // [10] Indica se o campo tem preenchimento obrigatório
	{||"1"}							    , ;              // [11] Code-block de inicializacao do campo
	NIL									, ;              // [12] Indica se trata-se de um campo chave
	.F.									, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.T.)          		                    			 // [14] Indica se o campo é virtual

bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := Vazio() .Or. ValidAlias( oModel , oModel:GetValue("TRA_ALIAS2") ), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )
	
oStruct:AddField( ;
	"Alias Detalhe"				, ;              // [01] Titulo do campo
	"Alias Detalhe"				, ;              // [02] ToolTip do campo
	"TRA_ALIAS2"	            , ;              // [03] Id do Field
	"C"							, ;              // [04] Tipo do campo
	3							, ;              // [05] Tamanho do campo
	0							, ;              // [06] Decimal do campo
	bValid   			     	, ;              // [07] Code-block de validação do campo
	Nil						    , ;              // [08] Code-block de validação When do campo
	Nil							, ;              // [09] Lista de valores permitido do campo
	.F.							, ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil						    , ;              // [11] Code-block de inicializacao do campo
	NIL							, ;              // [12] Indica se trata-se de um campo chave
	.F.							, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                         // [14] Indica se o campo é virtual

bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := Vazio() .Or. ValidOrdem(oModel:GetValue("TRA_ALIAS2"),oModel:GetValue("TRA_ORDEM2")), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	"Ordem"               , ;              // [01] Titulo do campo
	"Ordem"               , ;              // [02] ToolTip do campo
	"TRA_ORDEM2"          , ;              // [03] Id do Field
	"N"                   , ;              // [04] Tipo do campo
	2                     , ;              // [05] Tamanho do campo
	0                     , ;              // [06] Decimal do campo
	bValid                , ;              // [07] Code-block de validação do campo
	Nil                   , ;              // [08] Code-block de validação When do campo
	                      , ;              // [09] Lista de valores permitido do campo
	.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                   , ;              // [11] Code-block de inicializacao do campo
	NIL                   , ;              // [12] Indica se trata-se de um campo chave
	.F.                   , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                   // [14] Indica se o campo é virtual 	

oStruct:AddField( ;
	"Indice Detalhe"			, ;              // [01] Titulo do campo
	"Indice Detalhe"			, ;              // [02] ToolTip do campo
	"TRA_IND2"	                , ;              // [03] Id do Field
	"C"							, ;              // [04] Tipo do campo
	60							, ;              // [05] Tamanho do campo
	0							, ;              // [06] Decimal do campo
	Nil						    , ;              // [07] Code-block de validação do campo
	Nil						    , ;              // [08] Code-block de validação When do campo
	Nil							, ;              // [09] Lista de valores permitido do campo
	.F.							, ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil					     	, ;              // [11] Code-block de inicializacao do campo
	NIL							, ;              // [12] Indica se trata-se de um campo chave
	.F.							, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                         // [14] Indica se o campo é virtual
	
oStruct:AddField( ;
	"AGRUPAMENTO"				, ;              // [01] Titulo do campo
	"AGRUPAMENTO"				, ;              // [02] ToolTip do campo
	"TRA_AGRUP2"	            , ;              // [03] Id do Field
	"C"							, ;              // [04] Tipo do campo
	60							, ;              // [05] Tamanho do campo
	0							, ;              // [06] Decimal do campo
	Nil						    , ;              // [07] Code-block de validação do campo
	Nil						    , ;              // [08] Code-block de validação When do campo
	Nil							, ;              // [09] Lista de valores permitido do campo
	.F.							, ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil						    , ;              // [11] Code-block de inicializacao do campo
	NIL							, ;              // [12] Indica se trata-se de um campo chave
	.F.							, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                         // [14] Indica se o campo é virtual

oStruct:AddField( ;
	"Filtro"					, ;              // [01] Titulo do campo
	"Filtro"					, ;              // [02] ToolTip do campo
	"TRA_FILTR2"	            , ;              // [03] Id do Field
	"C"							, ;              // [04] Tipo do campo
	200							, ;              // [05] Tamanho do campo
	0							, ;              // [06] Decimal do campo
	Nil						    , ;              // [07] Code-block de validação do campo
	Nil					     	, ;              // [08] Code-block de validação When do campo
	Nil							, ;              // [09] Lista de valores permitido do campo
	.F.							, ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil						    , ;              // [11] Code-block de inicializacao do campo
	NIL							, ;              // [12] Indica se trata-se de um campo chave
	.F.							, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                         // [14] Indica se o campo é virtual
		
oStruct:AddField( ;
	"Gerar Registro com o Nome do Campo"	, ;              // [01] Titulo do campo
	"Gerar Registro com o Nome do Campo"	, ;              // [02] ToolTip do campo
	"TRA_REGCA2"          			     	, ;              // [03] Id do Field
	"C"										, ;              // [04] Tipo do campo
	1										, ;              // [05] Tamanho do campo
	0										, ;              // [06] Decimal do campo
	Nil									    , ;              // [07] Code-block de validação do campo
	Nil									    , ;              // [08] Code-block de validação When do campo
	{"1=Sim","2=Não"}						, ;              // [09] Lista de valores permitido do campo
	.F.										, ;              // [10] Indica se o campo tem preenchimento obrigatório
	{||"1"}							    	, ;              // [11] Code-block de inicializacao do campo
	NIL										, ;              // [12] Indica se trata-se de um campo chave
	.F.										, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.T.)          		                    			   	// [14] Indica se o campo é virtual

oStruct:AddField( ;
	"Gerar Registro com Delimitador"	, ;              // [01] Titulo do campo
	"Gerar Registro com Delimitador"	, ;              // [02] ToolTip do campo
	"TRA_REGLIM"          			    , ;              // [03] Id do Field
	"C"									, ;              // [04] Tipo do campo
	1									, ;              // [05] Tamanho do campo
	0									, ;              // [06] Decimal do campo
	Nil								    , ;              // [07] Code-block de validação do campo
	Nil								    , ;              // [08] Code-block de validação When do campo
	{'1=Sim','2=Não'}					, ;              // [09] Lista de valores permitido do campo
	.F.									, ;              // [10] Indica se o campo tem preenchimento obrigatório
	{||"1"}	     					    , ;              // [11] Code-block de inicializacao do campo
	NIL									, ;              // [12] Indica se trata-se de um campo chave
	.F.									, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.T.)                                   			     // [14] Indica se o campo é virtual	

oStruct:AddField( ;
	"Delimitador"		, ;              // [01] Titulo do campo
	"Delimitador"		, ;              // [02] ToolTip do campo
	"TRA_DELIM"		    , ;              // [03] Id do Field
	"C"					, ;              // [04] Tipo do campo
	1					, ;              // [05] Tamanho do campo
	0					, ;              // [06] Decimal do campo
	Nil				    , ;              // [07] Code-block de validação do campo
	Nil				    , ;              // [08] Code-block de validação When do campo
	Nil					, ;              // [09] Lista de valores permitido do campo
	.F.					, ;              // [10] Indica se o campo tem preenchimento obrigatório
	{||";"}			    , ;              // [11] Code-block de inicializacao do campo
	NIL					, ;              // [12] Indica se trata-se de um campo chave
	.F.					, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                 // [14] Indica se o campo é virtual

oStruct:AddField( ;
	"Ativo"					, ;              // [01] Titulo do campo
	"Ativo"					, ;              // [02] ToolTip do campo
	"TRA_ATIVO"          	, ;              // [03] Id do Field
	"C"						, ;              // [04] Tipo do campo
	1						, ;              // [05] Tamanho do campo
	0						, ;              // [06] Decimal do campo
	Nil				     	, ;              // [07] Code-block de validação do campo
	Nil					    , ;              // [08] Code-block de validação When do campo
	{'1=Sim','2=Não'}		, ;              // [09] Lista de valores permitido do campo
	.F.						, ;              // [10] Indica se o campo tem preenchimento obrigatório
	{||"1"} 			    , ;              // [11] Code-block de inicializacao do campo
	NIL						, ;              // [12] Indica se trata-se de um campo chave
	.F.						, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.T.)          		       			   	 // [14] Indica se o campo é virtual

//Gatilho com o Indice principal
oStruct:AddTrigger( ;
	"TRA_ORDEM1"      , ;                                 // [01] Id do campo de origem
	"TRA_IND1"     , ;                                 // [02] Id do campo de destino
	{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| TrigIndice(oModel:GetValue("TRA_ALIAS1"),oModel:GetValue("TRA_ORDEM1"))}  ) // [04] Bloco de codigo de execução do gatilho

	
//Gatilho com o Indice detalhe
oStruct:AddTrigger( ;
	"TRA_ORDEM2"   , ;                                 // [01] Id do campo de origem
	"TRA_IND2"       , ;                                 // [02] Id do campo de destino
	{ |oModel| .T. } , ;                                  // [03] Bloco de codigo de validação da execução do gatilho
	{ |oModel| TrigIndice(oModel:GetValue("TRA_ALIAS2"),oModel:GetValue("TRA_ORDEM2"))}  ) // [04] Bloco de codigo de execução do gatilho				

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrVTRA
@author Wilson Jorge Tedokon
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrVTRA( cAlias )
Local aArea     := GetArea()
Local oStruct   := FWFormViewStruct():New()
Local aCombo    := {}
Local nInitCBox := 0
Local nMaxLenCb := 0
Local aAux      := {}
Local nI        := 0
Local cGSC      := ''
bPictVar := Nil
bValid := &('{|| Nil}')
Nil := &('{|| Nil}')

oStruct:AddField( ;
	"TRA_ARQ"             	, ;              // [01] Campo
	"01"                 	, ;              // [02] Ordem
	"Nome do Arquivo"       , ;              // [03] Titulo
	"Nome do Arquivo"      	, ;              // [04] Descricao
	NIL                 	, ;              // [05] Help
	""             		    , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"	              	, ;              // [07] Picture
	                      	, ;              // [08] PictVar
	""                 		, ;              // [09] F3
	.T.   	              	, ;              // [10] Editavel
	                      	, ;              // [11] Folder
	                      	, ;              // [12] Group
	                      	, ;              // [13] Lista Combo
	                      	, ;              // [14] Tam Max Combo
	                      	, ;              // [15] Inic. Browse
	.F.)                                     // [16] Virtual


oStruct:AddField( ;
	"TRA_NOME"   				, ;              // [01] Campo
	"02"          				, ;              // [02] Ordem
	"Nome do Layout"			, ;              // [03] Titulo
	"Nome do Layout"    		, ;              // [04] Descricao
	NIL              			, ;              // [05] Help
	""            				, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"                    	, ;              // [07] Picture
	                 			, ;              // [08] PictVar
	""                  		, ;              // [09] F3
	.T.   	               		, ;              // [10] Editavel
								, ;              // [11] Folder
	                       		, ;              // [12] Group
	                       		, ;              // [13] Lista Combo
	                       		, ;              // [14] Tam Max Combo
	                       		, ;              // [15] Inic. Browse
	.F.)                         		         // [16] Virtual

oStruct:AddField( ;
	"TRA_ALIAS1"      	, ;              // [01] Campo
	"03"             	, ;              // [02] Ordem
	"Alias"         	, ;              // [03] Titulo
	"Alias"         	, ;              // [04] Descricao
	NIL              	, ;              // [05] Help
	""                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"            	, ;              // [07] Picture
	                  	, ;              // [08] PictVar
	""              	, ;              // [09] F3
	.T.   	      		, ;              // [10] Editavel
	                	, ;              // [11] Folder
	                 	, ;              // [12] Group
	               		, ;              // [13] Lista Combo
	              		, ;              // [14] Tam Max Combo
	            		, ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual
	
oStruct:AddField( ;
	"TRA_ORDEM1"      	, ;              // [01] Campo
	"04"             	, ;              // [02] Ordem
	"Ordem"         	, ;              // [03] Titulo
	"Ordem"         	, ;              // [04] Descricao
	NIL              	, ;              // [05] Help
	""                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"99"            	, ;              // [07] Picture
	                  	, ;              // [08] PictVar
	""              	, ;              // [09] F3
	.T.   	      		, ;              // [10] Editavel
	                	, ;              // [11] Folder
	                 	, ;              // [12] Group
	               		, ;              // [13] Lista Combo
	              		, ;              // [14] Tam Max Combo
	            		, ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual  	  
	
oStruct:AddField( ;
	"TRA_IND1"             , ;              // [01] Campo
	"05"                   , ;              // [02] Ordem
	"Indice Principal"     , ;              // [03] Titulo
	"Indice Principal"     , ;              // [04] Descricao
	NIL                    , ;              // [05] Help
	""					   , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"                   , ;              // [07] Picture
	                       , ;              // [08] PictVar
	""                     , ;              // [09] F3
	.F.   	               , ;              // [10] Editavel
	                       , ;              // [11] Folder
	                       , ;              // [12] Group
	                       , ;              // [13] Lista Combo
	                       , ;              // [14] Tam Max Combo
	                       , ;              // [15] Inic. Browse
	.T.)                                    // [16] Virtual 

oStruct:AddField( ;
	"TRA_AGRUP1"			, ;              // [01] Campo
	"06"					, ;              // [02] Ordem
	"Agrupamento"			, ;              // [03] Titulo
	"Agrupamento"			, ;              // [04] Descricao
	NIL						, ;              // [05] Help
	""						, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"					, ;              // [07] Picture
							, ;              // [08] PictVar
	""             			, ;              // [09] F3
	.T.   	        		, ;              // [10] Editavel
	             			, ;              // [11] Folder
	                		, ;              // [12] Group
	                 		, ;              // [13] Lista Combo
	                		, ;              // [14] Tam Max Combo
	               			, ;              // [15] Inic. Browse
	.F.)                                     // [16] Virtual
	
oStruct:AddField( ;
	"TRA_FILTR1"			, ;              // [01] Campo
	"07"					, ;              // [02] Ordem
	"Filtro"				, ;              // [03] Titulo
	"Filtro"				, ;              // [04] Descricao
	NIL						, ;              // [05] Help
	""						, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"					, ;              // [07] Picture
							, ;              // [08] PictVar
	""             			, ;              // [09] F3
	.T.   	        		, ;              // [10] Editavel
	             			, ;              // [11] Folder
	                		, ;              // [12] Group
	                 		, ;              // [13] Lista Combo
	                		, ;              // [14] Tam Max1 Combo
	               			, ;              // [15] Inic. Browse
	.F.)                                     // [16] Virtual

oStruct:AddField( ;
	"TRA_REGCA1"									, ;              // [01] Campo
	"08"											, ;              // [02] Ordem
	"Gerar Registro com o Nome do Campo"			, ;              // [03] Titulo
	"Gerar Registro com o Nome do Campo"			, ;              // [04] Descricao
	NIL												, ;              // [05] Help
	"C"												, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"											, ;              // [07] Picture
													, ;              // [08] PictVar
	""             									, ;              // [09] F3
	.T.   	        								, ;              // [10] Editavel
	             									, ;              // [11] Folder
	                								, ;              // [12] Group
	{'1=Sim','2=Não'}  								, ;              // [13] Lista Combo
	                								, ;              // [14] Tam Max Combo
	               									, ;              // [15] Inic. Browse
	.T.)                                    						 // [16] Virtual	  
	
oStruct:AddField( ;
	"TRA_ALIAS2"			, ;              // [01] Campo
	"09"					, ;              // [02] Ordem
	"Alias Detalhe"			, ;              // [03] Titulo
	"Alias Detalhe"			, ;              // [04] Descricao
	NIL						, ;              // [05] Help
	""						, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"					, ;              // [07] Picture
							, ;              // [08] PictVar
	""             			, ;              // [09] F3
	.T.   	        		, ;              // [10] Editavel
	             			, ;              // [11] Folder
	                		, ;              // [12] Group
	                 		, ;              // [13] Lista Combo
	                		, ;              // [14] Tam Max Combo
	               			, ;              // [15] Inic. Browse
	.T.)                                     // [16] Virtual
	
oStruct:AddField( ;
	"TRA_ORDEM2"        , ;              // [01] Campo
	"10"             	, ;              // [02] Ordem
	"Ordem"         	, ;              // [03] Titulo
	"Ordem"         	, ;              // [04] Descricao
	NIL              	, ;              // [05] Help
	""                  , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"99"            	, ;              // [07] Picture
	                  	, ;              // [08] PictVar
	""              	, ;              // [09] F3
	.T.   	      		, ;              // [10] Editavel
	                	, ;              // [11] Folder
	                 	, ;              // [12] Group
	               		, ;              // [13] Lista Combo
	              		, ;              // [14] Tam Max Combo
	            		, ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual  		

oStruct:AddField( ;
	"TRA_IND2"		    	, ;              // [01] Campo
	"11"					, ;              // [02] Ordem
	"Indice Detalhe"		, ;              // [03] Titulo
	"Indice Detalhe"		, ;              // [04] Descricao
	NIL						, ;              // [05] Help
	""						, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"					, ;              // [07] Picture
							, ;              // [08] PictVar
	""             			, ;              // [09] F3
	.F.   	        		, ;              // [10] Editavel
	             			, ;              // [11] Folder
	                		, ;              // [12] Group
	                 		, ;              // [13] Lista Combo
	                		, ;              // [14] Tam Max Combo
	               			, ;              // [15] Inic. Browse
	.T.)                                     // [16] Virtual	

oStruct:AddField( ;
	"TRA_AGRUP2"			, ;              // [01] Campo
	"12"					, ;              // [02] Ordem
	"Agrupamento"			, ;              // [03] Titulo
	"Agrupamento"			, ;              // [04] Descricao
	NIL						, ;              // [05] Help
	""						, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"					, ;              // [07] Picture
							, ;              // [08] PictVar
	""             			, ;              // [09] F3
	.T.   	        		, ;              // [10] Editavel
	             			, ;              // [11] Folder
	                		, ;              // [12] Group
	                 		, ;              // [13] Lista Combo
	                		, ;              // [14] Tam Max Combo
	               			, ;              // [15] Inic. Browse
	.F.)                                     // [16] Virtual	

oStruct:AddField( ;
	"TRA_FILTR2"			, ;              // [01] Campo
	"13"					, ;              // [02] Ordem
	"Filtro"		   		, ;              // [03] Titulo
	"Filtro"		   		, ;              // [04] Descricao
	NIL				   		, ;              // [05] Help
	""						, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"					, ;              // [07] Picture
							, ;              // [08] PictVar
	""             			, ;              // [09] F3
	.T.   	        		, ;              // [10] Editavel
	             			, ;              // [11] Folder
	                		, ;              // [12] Group
	                 		, ;              // [13] Lista Combo
	                		, ;              // [14] Tam Max Combo
	               			, ;              // [15] Inic. Browse
	.F.)                                     // [16] Virtual
	
oStruct:AddField( ;
	"TRA_REGCA2"									, ;              // [01] Campo
	"14"											, ;              // [02] Ordem
	"Gerar Registro com o Nome do Campo"			, ;              // [03] Titulo
	"Gerar Registro com o Nome do Campo"			, ;              // [04] Descricao
	NIL												, ;              // [05] Help
	"C"												, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"											, ;              // [07] Picture
													, ;              // [08] PictVar
	""             									, ;              // [09] F3
	.T.   	        								, ;              // [10] Editavel
	             									, ;              // [11] Folder
	                								, ;              // [12] Group
	{'1=Sim','2=Não'}  								, ;              // [13] Lista Combo
	                								, ;              // [14] Tam Max Combo
	               									, ;              // [15] Inic. Browse
	.T.)                                    						// [16] Virtual 

oStruct:AddField( ;
	"TRA_REGLIM"								, ;              // [01] Campo
	"15"										, ;              // [02] Ordem
	"Gerar Registro com delimitador"			, ;              // [03] Titulo
	"Gerar Registro com delimitador"			, ;              // [04] Descricao
	NIL											, ;              // [05] Help
	"C"											, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"										, ;              // [07] Picture
												, ;              // [08] PictVar
	""             								, ;              // [09] F3
	.T.   	        							, ;              // [10] Editavel
	             								, ;              // [11] Folder
	                							, ;              // [12] Group
	{'1=Sim','2=Não'}  							, ;              // [13] Lista Combo
	                							, ;              // [14] Tam Max Combo
	               								, ;              // [15] Inic. Browse
	.T.)                                    					 // [16] Virtual 			


oStruct:AddField( ;
	"TRA_DELIM"		     	, ;              // [01] Campo
	"16"					, ;              // [02] Ordem
	"Delimitador"	   		, ;              // [03] Titulo
	"Delimitador"	   		, ;              // [04] Descricao
	NIL				   		, ;              // [05] Help
	""						, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"		    	    , ;              // [07] Picture
							, ;              // [08] PictVar
	""             			, ;              // [09] F3
	.T.   	        		, ;              // [10] Editavel
	             			, ;              // [11] Folder
	                		, ;              // [12] Group
	                 		, ;              // [13] Lista Combo
	                		, ;              // [14] Tam Max Combo
	               			, ;              // [15] Inic. Browse
	.F.)                                     // [16] Virtual

oStruct:AddField( ;
	"TRA_ATIVO"				, ;              // [01] Campo
	"17"					, ;              // [02] Ordem
	"Ativo"					, ;              // [03] Titulo
	"Ativo"					, ;     		 // [04] Descricao
	NIL						, ;              // [05] Help
	"C"						, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"					, ;              // [07] Picture
							, ;              // [08] PictVar
	""             			, ;              // [09] F3
	.T.   	        		, ;              // [10] Editavel
	             			, ;              // [11] Folder
	                		, ;              // [12] Group
	{'1=Sim','2=Não'}  		, ;              // [13] Lista Combo
	                		, ;              // [14] Tam Max Combo
	               			, ;              // [15] Inic. Browse
	.T.)                    				 // [16] Virtual	 	

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrMTRB
Estrutura auxiliar para o model de titulos do financeiro
@author Wilson Jorge Tedokon
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrMTRB()
Local aArea    := GetArea()
Local bValid   := Nil
Local bWhen    := Nil
Local Nil      := Nil

oStruct := FWFormModelStruct():New()

oStruct:AddTable( ;
	"TRB"               	, ;  // [01] Alias da tabela
	{"TRB_ARQ"} 		    , ;  // [02] Array com os campos que correspondem a primary key
	"Item principal"    )   	 // [03] Descrição da tabela

oStruct:AddIndex( ;
	1      				, ;             // [01] Ordem do indice
	"01"    			, ;             // [02] ID
	"TRB_ARQ"  	        , ;             // [03] Chave do indice
	"Indice 1" 			, ;             // [04] Descrição do indice
	""       			, ;             // [05] Expressão de lookUp dos campos de indice
	"" 					, ;             // [06] Nickname do indice
	.T. )     							// [07] Indica se o indice pode ser utilizado pela interface

bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := ValidCont("TRB_CAMPO"), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )
	
oStruct:AddField( ;
	"Nome do Campo"     , ;              // [01] Titulo do campo
	"Nome do Campo"     , ;              // [02] ToolTip do campo
	"TRB_CAMPO"     	, ;              // [03] Id do Field
	"C"                 , ;              // [04] Tipo do campo
	10                  , ;              // [05] Tamanho do campo
	0                   , ;              // [06] Decimal do campo
	bValid              , ;              // [07] Code-block de validação do campo
	Nil                 , ;              // [08] Code-block de validação When do campo
	Nil                 , ;              // [09] Lista de valores permitido do campo
	.F.                 , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil               	, ;              // [11] Code-block de inicializacao do campo
	NIL                	, ;              // [12] Indica se trata-se de um campo chave
	.F.                 , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                 // [14] Indica se o campo é virtual 


oStruct:AddField( ;
	"Conteúdo"         	, ;              // [01] Titulo do campo
	"Conteúdo"        	, ;              // [02] ToolTip do campo
	"TRB_CONT"     	  	, ;              // [03] Id do Field
	"C"               	, ;              // [04] Tipo do campo
	40                	, ;              // [05] Tamanho do campo
	0                 	, ;              // [06] Decimal do campo
    Nil               	, ;              // [07] Code-block de validação do campo
	Nil             	, ;              // [08] Code-block de validação When do campo
	Nil               	, ;              // [09] Lista de valores permitido do campo
	.F.               	, ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil              	, ;              // [11] Code-block de inicializacao do campo
	NIL                	, ;              // [12] Indica se trata-se de um campo chave
	.F.               	, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                 // [14] Indica se o campo é virtual


oStruct:AddField( ;
	"Sequência"       , ;              // [01] Titulo do campo
	"Sequência"       , ;              // [02] ToolTip do campo
	"TRB_SEQ"     	  , ;              // [03] Id do Field
	"C"               , ;              // [04] Tipo do campo
	2                 , ;              // [05] Tamanho do campo
	0                 , ;              // [06] Decimal do campo
	Nil               , ;              // [07] Code-block de validação do campo
	Nil               , ;              // [08] Code-block de validação When do campo
	Nil               , ;              // [09] Lista de valores permitido do campo
	.F.               , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil               , ;              // [11] Code-block de inicializacao do campo
	NIL               , ;              // [12] Indica se trata-se de um campo chave
	.T.               , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		               // [14] Indica se o campo é virtual

bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := ValidTam( oModel:GetValue("TRB_TAM") ), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	"Tamanho"        , ;              // [01] Titulo do campo
	"Tamanho"        , ;              // [02] ToolTip do campo
	"TRB_TAM"        , ;              // [03] Id do Field
	"N"              , ;              // [04] Tipo do campo
	3                , ;              // [05] Tamanho do campo
	0                , ;              // [06] Decimal do campo
	bValid           , ;              // [07] Code-block de validação do campo
	Nil              , ;              // [08] Code-block de validação When do campo
	Nil              , ;              // [09] Lista de valores permitido do campo
	.F.              , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil              , ;              // [11] Code-block de inicializacao do campo
	NIL              , ;              // [12] Indica se trata-se de um campo chave
	.F.              , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		              // [14] Indica se o campo é virtual 	
	
oStruct:AddField( ;
	"Cabeçalho"      , ;              // [01] Titulo do campo
	"Cabeçalho"      , ;              // [02] ToolTip do campo
	"TRB_CABEC"      , ;              // [03] Id do Field
	"C"              , ;              // [04] Tipo do campo
	40               , ;              // [05] Tamanho do campo
	0                , ;              // [06] Decimal do campo
	Nil              , ;              // [07] Code-block de validação do campo
	bWhen            , ;              // [08] Code-block de validação When do campo
	Nil              , ;              // [09] Lista de valores permitido do campo
	.F.              , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil              , ;              // [11] Code-block de inicializacao do campo
	NIL              , ;              // [12] Indica se trata-se de um campo chave
	.F.              , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		              // [14] Indica se o campo é virtual 		 	 	
		
bValid := Nil

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrVTRB
@author Wilson Jorge Tedokon
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrVTRB( cAlias )
Local aArea     := GetArea()
Local oStruct   := FWFormViewStruct():New()
Local aCombo    := {}
Local nInitCBox := 0
Local nMaxLenCb := 0
Local aAux      := {}
Local nI        := 0
Local cGSC      := ''
bPictVar := Nil
bValid := &('{|| Nil}')
Nil := &('{|| Nil}')

oStruct:AddField( ;
	"TRB_CAMPO"         , ;              // [01] Campo
	"01"                , ;              // [02] Ordem
	"Nome do Campo"     , ;              // [03] Titulo
	"Nome do Campo"	    , ;              // [04] Descricao
	NIL                 , ;              // [05] Help
	"GET"               , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"                , ;              // [07] Picture
	                    , ;              // [08] PictVar
	""	                , ;              // [09] F3
	.T.   	            , ;              // [10] Editavel
	                    , ;              // [11] Folder
	                    , ;              // [12] Group
	                    , ;              // [13] Lista Combo
	                    , ;              // [14] Tam Max Combo
	                    , ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual 

oStruct:AddField( ;
	"TRB_CONT"     		, ;              // [01] Campo
	"02"                , ;              // [02] Ordem
	"Conteúdo"          , ;              // [03] Titulo
	"Conteúdo"	        , ;              // [04] Descricao
	NIL                 , ;              // [05] Help
	"GET"               , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
  	"@!"                , ;              // [07] Picture
	                    , ;              // [08] PictVar
	""	                , ;              // [09] F3
	.T.   	            , ;              // [10] Editavel
	                    , ;              // [11] Folder
	                    , ;              // [12] Group
	                    , ;              // [13] Lista Combo
	                    , ;              // [14] Tam Max Combo
	                    , ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual 

oStruct:AddField( ;
	"TRB_SEQ"     		, ;              // [01] Campo
	"03"                , ;              // [02] Ordem
	"Sequência"         , ;              // [03] Titulo
	"Sequência"	        , ;              // [04] Descricao
	NIL                 , ;              // [05] Help
	"GET"               , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
   	"@!"                , ;              // [07] Picture
	                    , ;              // [08] PictVar
	""	                , ;              // [09] F3
	.F.   	            , ;              // [10] Editavel
	                    , ;              // [11] Folder
	                    , ;              // [12] Group
	                    , ;              // [13] Lista Combo
	                    , ;              // [14] Tam Max Combo
	                    , ;              // [15] Inic. Browse
	.T.)                                 // [16] Virtual

oStruct:AddField( ;
	"TRB_TAM"     	    , ;              // [01] Campo
	"04"                , ;              // [02] Ordem
	"Tamanho"         	, ;              // [03] Titulo
	"Tamanho"	        , ;              // [04] Descricao
	NIL                 , ;              // [05] Help
	"GET"               , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999"            , ;              // [07] Picture
	                    , ;              // [08] PictVar
	""	                , ;              // [09] F3
	.T.   	            , ;              // [10] Editavel
	                    , ;              // [11] Folder
	                    , ;              // [12] Group
	                    , ;              // [13] Lista Combo
	                    , ;              // [14] Tam Max Combo
	                    , ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual

oStruct:AddField( ;
	"TRB_CABEC"   	    , ;              // [01] Campo
	"05"                , ;              // [02] Ordem
	"Cabeçalho"        	, ;              // [03] Titulo
	"Cabeçalho"	        , ;              // [04] Descricao
	NIL                 , ;              // [05] Help
	"GET"               , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"                , ;              // [07] Picture
	                    , ;              // [08] PictVar
	""	                , ;              // [09] F3
	.T.   	            , ;              // [10] Editavel
	                    , ;              // [11] Folder
	                    , ;              // [12] Group
	                    , ;              // [13] Lista Combo
	                    , ;              // [14] Tam Max Combo
	                    , ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual
	
RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrMTRB
Estrutura auxiliar para o model de titulos do financeiro
@author Wilson Jorge Tedokon
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrMTRC()
Local aArea    := GetArea()
Local bValid   := Nil
Local bWhen    := Nil
Local Nil   := Nil

oStruct := FWFormModelStruct():New()

oStruct:AddTable( ;
	"TRC"                , ;  // [01] Alias da tabela
	{"TRC_ARQ"} 		 , ;  // [02] Array com os campos que correspondem a primary key
	"Item detalhe"  )         // [03] Descrição da tabela
	

oStruct:AddIndex( ;
	1      				, ;             // [01] Ordem do indice
	"01"    			, ;             // [02] ID
	"TRC_ARQ"    		, ;             // [03] Chave do indice
	"Indice 1" 			, ;             // [04] Descrição do indice
	""       			, ;             // [05] Expressão de lookUp dos campos de indice
	"" 					, ;             // [06] Nickname do indice
	.T. )      							// [07] Indica se o indice pode ser utilizado pela interface

bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := ValidCont("TRC_CAMPO"), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	"Nome do Campo"     , ;              // [01] Titulo do campo
	"Nome do Campo"     , ;              // [02] ToolTip do campo
	"TRC_CAMPO"  	    , ;              // [03] Id do Field
	"C"                 , ;              // [04] Tipo do campo
	10                  , ;              // [05] Tamanho do campo
	0                   , ;              // [06] Decimal do campo
	bValid              , ;              // [07] Code-block de validação do campo
	Nil                 , ;              // [08] Code-block de validação When do campo
	Nil                 , ;              // [09] Lista de valores permitido do campo
	.F.                 , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil              	, ;              // [11] Code-block de inicializacao do campo
	NIL                	, ;              // [12] Indica se trata-se de um campo chave
	.F.                 , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                 // [14] Indica se o campo é virtual 


oStruct:AddField( ;
	"Conteúdo"         	, ;              // [01] Titulo do campo
	"Conteúdo"        	, ;              // [02] ToolTip do campo
	"TRC_CONT"     	    , ;              // [03] Id do Field
	"C"               	, ;              // [04] Tipo do campo
	40                	, ;              // [05] Tamanho do campo
	0                 	, ;              // [06] Decimal do campo
	Nil              	, ;              // [07] Code-block de validação do campo
	bWhen             	, ;              // [08] Code-block de validação When do campo
	Nil               	, ;              // [09] Lista de valores permitido do campo
	.F.               	, ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil              	, ;              // [11] Code-block de inicializacao do campo
	NIL               	, ;              // [12] Indica se trata-se de um campo chave
	.F.               	, ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                 // [14] Indica se o campo é virtual


oStruct:AddField( ;
	"Sequência"        , ;              // [01] Titulo do campo
	"Sequência"        , ;              // [02] ToolTip do campo
	"TRC_SEQ"          , ;              // [03] Id do Field
	"C"                , ;              // [04] Tipo do campo
	2                  , ;              // [05] Tamanho do campo
	0                  , ;              // [06] Decimal do campo
	bValid             , ;              // [07] Code-block de validação do campo
	bWhen              , ;              // [08] Code-block de validação When do campo
	Nil                , ;              // [09] Lista de valores permitido do campo
	.F.                , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil                , ;              // [11] Code-block de inicializacao do campo
	NIL                , ;              // [12] Indica se trata-se de um campo chave
	.T.                , ;	            // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		                // [14] Indica se o campo é virtual

bValid := &( ' { | oModel, cID, xValue | FwInitCpo( oModel, cID, xValue ), lRetorno := ValidTam( oModel:GetValue("TRC_TAM") ), FwCloseCpo( oModel, cID, xValue, lRetorno), lRetorno } ' )

oStruct:AddField( ;
	"Tamanho"        , ;              // [01] Titulo do campo
	"Tamanho"        , ;              // [02] ToolTip do campo
	"TRC_TAM"        , ;              // [03] Id do Field
	"N"              , ;              // [04] Tipo do campo
	3                , ;              // [05] Tamanho do campo
	0                , ;              // [06] Decimal do campo
	bValid           , ;              // [07] Code-block de validação do campo
	Nil              , ;              // [08] Code-block de validação When do campo
	Nil              , ;              // [09] Lista de valores permitido do campo
	.F.              , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil              , ;              // [11] Code-block de inicializacao do campo
	NIL              , ;              // [12] Indica se trata-se de um campo chave
	.F.              , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		              // [14] Indica se o campo é virtual

oStruct:AddField( ;
	"Cabeçalho"      , ;              // [01] Titulo do campo
	"Cabeçalho"      , ;              // [02] ToolTip do campo
	"TRC_CABEC"      , ;              // [03] Id do Field
	"C"              , ;              // [04] Tipo do campo
	40               , ;              // [05] Tamanho do campo
	0                , ;              // [06] Decimal do campo
	Nil              , ;              // [07] Code-block de validação do campo
	bWhen            , ;              // [08] Code-block de validação When do campo
	Nil              , ;              // [09] Lista de valores permitido do campo
	.F.              , ;              // [10] Indica se o campo tem preenchimento obrigatório
	Nil              , ;              // [11] Code-block de inicializacao do campo
	NIL              , ;              // [12] Indica se trata-se de um campo chave
	.F.              , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)          		              // [14] Indica se o campo é virtual

bValid := Nil

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrVTRB
Estrutura auxiliar para a view dos titulos do financeiro
@author Wilson Jorge Tedokon
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrVTRC( cAlias )
Local aArea     := GetArea()
Local oStruct   := FWFormViewStruct():New()
Local aCombo    := {}
Local nInitCBox := 0
Local nMaxLenCb := 0
Local aAux      := {}
Local nI        := 0
Local cGSC      := ''
bPictVar := Nil
bValid := &('{|| Nil}')
bRelac := &('{|| Nil}')

oStruct:AddField( ;
	"TRC_CAMPO"         , ;              // [01] Campo
	"01"                , ;              // [02] Ordem
	"Nome do Campo"    	, ;              // [03] Titulo
	"Nome do Campo"	    , ;              // [04] Descricao
	NIL                 , ;              // [05] Help
	"GET"               , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"                , ;              // [07] Picture
	                    , ;              // [08] PictVar
	""	                , ;              // [09] F3
	.T.   	            , ;              // [10] Editavel
	                    , ;              // [11] Folder
	                    , ;              // [12] Group
	                    , ;              // [13] Lista Combo
	                    , ;              // [14] Tam Max Combo
	                    , ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual 

oStruct:AddField( ;
	"TRC_CONT"  		, ;              // [01] Campo
	"02"                , ;              // [02] Ordem
	"Conteúdo"          , ;              // [03] Titulo
	"Conteúdo"	        , ;              // [04] Descricao
	NIL                 , ;              // [05] Help
	"GET"               , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
  	"@!"                , ;              // [07] Picture
	                    , ;              // [08] PictVar
	""	                , ;              // [09] F3
	.T.   	            , ;              // [10] Editavel
	                    , ;              // [11] Folder
	                    , ;              // [12] Group
	                    , ;              // [13] Lista Combo
	                    , ;              // [14] Tam Max Combo
	                    , ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual 

oStruct:AddField( ;
	"TRC_SEQ"   		, ;              // [01] Campo
	"03"                , ;              // [02] Ordem
	"Sequência"         , ;              // [03] Titulo
	"Sequência"	        , ;              // [04] Descricao
	NIL                 , ;              // [05] Help
	"GET"               , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
   	"@!"                , ;              // [07] Picture
	                    , ;              // [08] PictVar
	""	                , ;              // [09] F3
	.F.   	            , ;              // [10] Editavel
	                    , ;              // [11] Folder
	                    , ;              // [12] Group
	                    , ;              // [13] Lista Combo
	                    , ;              // [14] Tam Max Combo
	                    , ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual

oStruct:AddField( ;
	"TRC_TAM"       	, ;              // [01] Campo
	"04"                , ;              // [02] Ordem
	"Tamanho"         	, ;              // [03] Titulo
	"Tamanho"	        , ;              // [04] Descricao
	NIL                 , ;              // [05] Help
	"GET"               , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@E 999"            , ;              // [07] Picture
	                    , ;              // [08] PictVar
	""	                , ;              // [09] F3
	.T.   	            , ;              // [10] Editavel
	                    , ;              // [11] Folder
	                    , ;              // [12] Group
	                    , ;              // [13] Lista Combo
	                    , ;              // [14] Tam Max Combo
	                    , ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual      
	                          
oStruct:AddField( ;
	"TRC_CABEC"       	, ;              // [01] Campo
	"05"                , ;              // [02] Ordem
	"Cabeçalho"        	, ;              // [03] Titulo
	"Cabeçalho"	        , ;              // [04] Descricao
	NIL                 , ;              // [05] Help
	"GET"               , ;              // [06] Tipo do campo   COMBO, Get ou CHECK
	"@!"                , ;              // [07] Picture
	                    , ;              // [08] PictVar
	""	                , ;              // [09] F3
	.T.   	            , ;              // [10] Editavel
	                    , ;              // [11] Folder
	                    , ;              // [12] Group
	                    , ;              // [13] Lista Combo
	                    , ;              // [14] Tam Max Combo
	                    , ;              // [15] Inic. Browse
	.F.)                                 // [16] Virtual 
	
RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc}M4A050Grv
Exporta e grava para XML
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4A050Grv( oModel )
Local cXML		   := oModel:GetXMLData( ,4, , , .F. )
Local cArqLocal    := ("\cfg_exps3\"+AllTrim(oModel:GetValue("TRAMASTER","TRA_ARQ"))+".xml")
Local cDestino     := ("\cfg_exps3\Backup\"+AllTrim(oModel:GetValue("TRAMASTER","TRA_ARQ"))+".bak")
Local lRet		   := .T.
Local nByteSalvo   := 0

//Faz backup dos arquivos antes de alterar
SmCopy(cArqLocal,cDestino)

If nOperIni != oModel:GetOperation()  
	oModel:DeActivate()
	oModel:SetOperation(nOperIni)
	oModel:Activate()
EndIf

If oModel:GetOperation() == MODEL_OPERATION_INSERT 
	nHandle1 := FCreate(cArqLocal)		
Else 
	FClose(nHandle1)
	FErase(cArqLocal)
	nHandle1 := FCreate(cArqLocal)
EndIf

nByteSalvo := FWrite(nHandle1,cXML)

IIF(nByteSalvo > 0,,lRet := .F. )

FClose(nHandle1)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc}EditCpo
Verifica se é atualização ou inclusão   
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function EditCpo( oModel )
Local lRet  := .T.

If oModel:GetOperation() == MODEL_OPERATION_UPDATE//Se for atualização os campos (Nome do Arquivo/Alias/Ordem não poderão ser alterados. 
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4MA050Pos
Valida os campos do oModel       
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function M4MA050Pos( oModel )
Local lRet       := .T.
Local cGerLimite := oModel:GetValue("TRAMASTER","TRA_REGLIM")//Gera delimitador
Local cDelimita  := oModel:GetValue("TRAMASTER","TRA_DELIM")//Delimitador
Local cAlias2    := oModel:GetValue("TRAMASTER","TRA_ALIAS2")//Alias Detalhe
Local cOrdem2    := oModel:GetValue("TRAMASTER","TRA_ORDEM2")//Ordem Detalhe

If cGerLimite == "1" .And. Empty(cDelimita) //Verifica se gera registro delimitador, se sim é obritório o preenchimento do campo delimitador
	HELP(2,"",STR0001,STR0002)//"Campo delimitador em branco","Favor informar o caracter delimitador"
	lRet := .F.	
EndIf

If !Empty(cAlias2) .And. Empty(cOrdem2)
 	HELP(2,"",STR0009,STR0021)//"Ordem inválida","Favor informar ordem válida para o Alias"
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidaArq
Verifica se o nome do arquivo já está gravado
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function ValidName( cNameArq )
Local lRet       := .T. 
Local lFileName  := File("\cfg_exps3\"+Alltrim(cNameArq)+".xml")

If  lFileName
	HELP(2,"",STR0003,STR0004)//"Nome do arquivo duplicado.","Favor informar nome não cadastrado!"
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidAlias
Verifica se o Alias existe no dicionário 
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function ValidAlias( oModel , cAlias )
Local cAliasPri    := oModel:GetValue("TRA_ALIAS1")//Alias Principal
Local cAliasDet    := oModel:GetValue("TRA_ALIAS2")//Alias Detalhe
Local nPosAlias    := Ascan(aDic,{ |x| x[1]==cAlias})
Local aOrdem       := {} 
Local lRet         := .T.

If nPosAlias == 0
	HELP(2,"",STR0005,STR0006)//"Alias não cadastrado.","Favor informar Alias cadastrado no dicionário de dados!"
	lRet := .F.	
ElseIf Empty(cAliasPri)
	HELP(2,"",STR0017,STR0006)//"Alias principal obrigatório.","Favor informar Alias cadastrado no dicionário de dados!"
	lRet := .F.
ElseIf cAliasPri == cAliasDet 
	HELP(2,"",STR0007,STR0008)//"Alias duplicado","Favor alterar o Alias!"
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TrigIndice
Gatilho com o Indice
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function TrigIndice(cAlias,nOrdem)
Local nPosAlias := Ascan(aDic,{ |x| x[1]==cAlias})
Local cIndPrc   := ""

If !Empty(nOrdem)
	cIndPrc := aDic[nPosAlias][3][nOrdem][2]
Else
	cIndPrc := ""
EndIf

Return cIndPrc

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidOrdem
Verifica se a Ordem é válida.
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function ValidOrdem(cAlias,nOrdem)
Local nPosAlias := Ascan(aDic,{ |x| x[1]==cAlias})
Local lRet		:= .T.
Local aOrdemInd := {}
Local nPosOrdem := 0
Local nX		:= 0

If nPosAlias == 0
	HELP(2,"",STR0018,STR0006)//"Alias não informado.","Favor informar Alias cadastrado no dicionário de dados!"
	lRet := .F.
Else	
	For nX := 1 To Len(aDic[nPosAlias][3])
		aAdd(aOrdemInd, nX)
	Next nX
EndIf

nPosOrdem := Ascan(aOrdemInd,{ |x| x==nOrdem})

If nPosOrdem == 0 .And. lRet 
	HELP(2,"",STR0009,STR0010)//"Ordem Inválida","Favor informar Ordem cadastrado no dicionário de dados!"
	lRet := .F.	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidEspac
Não permite deixar espaços em branco
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function ValidEspac( cArquivo )
Local cArq       := Alltrim( cArquivo )//Nome do Arquivo
Local nY         := 0
Local lRet       := .T.

nY := At(" ",cArq)

If nY <> 0
	HELP(2,"",STR0011,STR0012)//"Não é permitido espaços em branco","Favor retirar os espaços"
	lRet := .F.	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M4ASeqPrin
Inclui botão para alterar sequencia Aba Campos Principal
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4ASeqPrin( oPanel, oView )

@ oPanel:nTop + 15, 5     Button 'Acima'  Size 37, 10 Message 'Move linha para cima'   Pixel Action GridMove(.T.,.T.,.F.,.F.,'TRBDETAIL','TRB_SEQ') of oPanel
@ oPanel:nTop + 30, 5     Button 'Abaixo' Size 37, 10 Message 'Move linha para baixo'  Pixel Action GridMove(.F.,.T.,.F.,.F.,'TRBDETAIL','TRB_SEQ') of oPanel

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} M4ASeqDet
Inclui botão para alterar sequencia Aba Campos Detalhe.
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M4ASeqDet( oPanel, oView )

@ oPanel:nTop + 15, 5     Button 'Acima'  Size 37, 10 Message 'Move linha para cima'   Pixel Action GridMove(.T.,.T.,.F.,.F.,'TRCDETAIL','TRC_SEQ') of oPanel
@ oPanel:nTop + 30, 5     Button 'Abaixo' Size 37, 10 Message 'Move linha para baixo'  Pixel Action GridMove(.F.,.T.,.F.,.F.,'TRCDETAIL','TRC_SEQ') of oPanel

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} GridMove
Movimentacao da linha
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GridMove(lAcima,lRefresh,lIni,lFim,cId,cSeq)
Local nFrom    := 0
Local nLine    := 0
Local nTo      := 0
Local nX       := 0
Local oGrid, oModel, oView

oView    := FwViewActive()
oModel   := oView:GetModel()
oGrid    := oModel:GetModel( cId )
nLine    := oGrid:GetLine()

If lIni
     If nLine == 1
          Return NIL
     EndIf
     
     For nX := nLine To 2 Step -1
          GridChange( oGrid, nX, nX-1 )
     Next
     
ElseIf lFim
     If nLine == oGrid:Length()
          Return NIL
     EndIf
     
     For nX := nLine To oGrid:Length() - 1
          GridChange( oGrid, nX, nX+1 )
     Next     
Else
     If lAcima
          nFrom := nLine
          nTo   := nLine - 1
     Else
          nFrom := nLine
          nTo   := nLine + 1
     EndIf
     //Altera a sequencia da linha
     GridChange( oGrid, nFrom, nTo, cId, cSeq)
     
EndIf

If lRefresh .AND. oView <> NIL
     oView:Refresh(cId)
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} GridChange
Altera a sequencia da linha
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GridChange( oGrid, nFrom, nTo, cId, cSeq)
Local cSeqAux1 := ""
Local cSeqAux2 := ""

If oGrid:LineShift( nFrom, nTo )
    cSeqAux1 := oGrid:GetValue( cSeq, nTo   )
    cSeqAux2 := oGrid:GetValue( cSeq, nFrom )
     
    oGrid:GoLine( nTo )
    oGrid:LoadValue( cSeq, cSeqAux2 )
	oGrid:GoLine( nFrom )
    oGrid:LoadValue( cSeq, cSeqAux1 )
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidCont
Valida se o Conteúdo existe no Alias
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function ValidCont(cConteudo)
Local oModel     := FWModelActive()
Local oMdlTRA    := oModel:GetModel("TRAMASTER")
Local oMdlTRB    := oModel:GetModel("TRBDETAIL")
Local oMdlTRC    := oModel:GetModel("TRCDETAIL")
Local nPosAlias  := ""
Local lRet		 := .T.
Local cCont      := ""
Local nPosCampo  := 0

If  Left(cConteudo,3) == "TRB"
	cCont      := AllTrim(oMdlTRB:GetValue("TRB_CAMPO"))  
	cAlias     := oMdlTRA:GetValue("TRA_ALIAS1")
Else
	cCont      := AllTrim(oMdlTRC:GetValue("TRC_CAMPO"))
	cAlias     := oMdlTRA:GetValue("TRA_ALIAS2")
EndIf 

If !Empty(cAlias)
	nPosAlias := Ascan(aDic,{ |x| x[1]==cAlias})
	nPosCampo := Ascan(aDic[nPosAlias][4],{ |x| x[1]==cCont})
	If nPosCampo == 0 
		HELP(2,"",STR0015,STR0016)//"Conteúdo inválido","Favor informar conteúdo válido para o Alias informado"		
		lRet := .F.
	EndIf
Else
	HELP(2,"",STR0018,STR0006)// "Alias não informado.","Favor informar Alias cadastrado no dicionário de dados!"		
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidTam
Verifica se o tamanho é maior que zero.
@author David Moraes
@since 01/11/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function ValidTam( nTam )
Local lRet       := .T.

If nTam <= 0
	HELP(2,"",STR0019,STR0020)//"Valor inválido.","Favor informar valor maior que zero."		
	lRet := .F.
EndIf

Return lRet