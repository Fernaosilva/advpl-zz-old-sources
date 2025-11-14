#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "LOGCONFIGURATIONMANAGER.CH"

Static cCFGArq := ""     // Guarda o caminho do arquivo de Log
Static oWindow := Nil    // Objeto FWMVCWIndow

//-------------------------------------------------------------------
/*{Protheus.doc} LMConfig
Exibe a tela de configuracao do Log Manager

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Function LMConfig()

Local oView   := Nil             // Carrega a View do Configurador do Log Manager          
Local aCampos := {}              // Array com os campos que serao exibidos
Local aRes := GetScreenRes()     // Dimensoes (Resolucao) da tela corrente

Aadd(aCampos,{"ATIVO"	,"L",1	,0})
Aadd(aCampos,{"CONSOLE"	,"L",1	,0})
Aadd(aCampos,{"DBF"		,"L",1	,0})
Aadd(aCampos,{"FILE"	,"C",150,0})
Aadd(aCampos,{"TAGS"	,"C",250,0})
Aadd(aCampos,{"USERS"	,"C",250,0})

cArqTmp := CriaTrab(aCampos)
DbUseArea(.T.,__LOCALDRIVER,cArqTmp,"LMCFG",.F.,.F.)

oView := FwLoadView("LogConfigurationManager")
oView:SetOperation( 4 )

oWindow:= FWMVCWindow():New()
oWindow:SetView( oView )
oWindow:SetUseControlBar(.T.)
oWindow:SetCentered( .T. )
oWindow:SetPos( 0, 0 )
oWindow:SetSize( aRes[2]*0.7, aRes[1]*0.9 )
oWindow:SetTitle( STR0001 ) // "Configurador do Gerenciador de Log"
oWindow:Activate()

LMCFG->(DbCloseArea())

Return Nil

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Definicao do Modelo

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStructLMCFG 	:= CreateModelStruct("MAIN")       // Estrutura do modelo de dados principal do configurador
Local oStructLevel	:= CreateModelStruct("LEVEL")      // Estrutura do modelo de dados da grid Niveis
Local oStructType	:= CreateModelStruct("TYPE")       // Estrutura do modelo de dados da grid Tipos
Local oStructTags	:= CreateModelStruct("TAGS")       // Estrutura do modelo de dados da grid Tags
Local oStructUsers	:= CreateModelStruct("USERS")      // Estrutura do modelo de dados da grid Usuarios
Local oModel 		:= Nil                             // Objeto do Modelo de Dados

//-----------------------------------------
//Monta o modelo do formul·rio 
//-----------------------------------------
oModel:= MPFormModel():New("LOGCONFIGURATIONMANAGER",/*Pre-Validacao*/,/*Pos-Validacao*/{|oModel| ValidConfig(oModel)},/*Commit*/{|oModel| SaveConfig(oModel)},/*Cancel*/)
oModel:AddFields("LMCFGMASTER", Nil/*cOwner*/, oStructLMCFG ,/*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)
oModel:GetModel("LMCFGMASTER"):SetDescription(STR0001) // "Configurador do Gerenciador de Log"
oModel:GetModel("LMCFGMASTER"):SetPrimaryKey({""})

oModel:AddGrid("LMCFGTAGS","LMCFGMASTER",oStructTags,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:GetModel("LMCFGTAGS"):SetDescription(STR0002) // "Tags"
oModel:GetModel("LMCFGTAGS"):SetUniqueLine({'LMCFG_TAGS'})
//oModel:GetModel("LMCFGLEVEL"):SetOptional(.T.)

oModel:AddGrid("LMCFGUSERS","LMCFGMASTER",oStructUsers,/*bLinePre*/,/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:GetModel("LMCFGUSERS"):SetDescription(STR0003) // "Usuarios"
oModel:GetModel("LMCFGUSERS"):SetUniqueLine({'LMCFG_USERS'})
oModel:GetModel("LMCFGUSERS"):SetOptional(.T.)

oModel:AddGrid("LMCFGLEVEL","LMCFGMASTER",oStructLevel,/*bLinePre*/,{||LMCFGLnVld(1)}/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:GetModel("LMCFGLEVEL"):SetDescription(STR0004) // "NÌveis"
oModel:GetModel("LMCFGLEVEL"):SetUniqueLine({'LMCFG_LEVEL'})

oModel:AddGrid("LMCFGTYPE","LMCFGMASTER",oStructType,/*bLinePre*/,{||LMCFGLnVld(2)}/*bLinePost*/,/*bPre*/,/*bPost*/,/*Carga*/)
oModel:GetModel("LMCFGTYPE"):SetDescription(STR0005) // "Tipos"
oModel:GetModel("LMCFGTYPE"):SetUniqueLine({'LMCFG_TYPE'})

Return oModel

//-------------------------------------------------------------------
/*{Protheus.doc} ViewDef
Definicao da Visao

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView      	:= Nil                                         // Objeto da View
Local oModel     	:= FWLoadModel("LOGCONFIGURATIONMANAGER")      // Objeto do Modelo de Dados
Local oStructLMCFG 	:= CreateViewStruct("MAIN")                    // Estrutura de visualizacao do cabecalho
Local oStructLevel	:= CreateViewStruct("LEVEL")                   // Estrutura de visualizacao da grid Niveis
Local oStructType	:= CreateViewStruct("TYPE")                    // Estrutura de visualizacao da grid Tipos
Local oStructTags	:= CreateViewStruct("TAGS")                    // Estrutura de visualizacao da grid Tags
Local oStructUsers	:= CreateViewStruct("USERS")                   // Estrutura de visualizacao da grid Usuarios

//-----------------------------------------
//Monta o modelo da interface do formul·rio
//-----------------------------------------
oView := FWFormView():New()
oView:SetModel(oModel)
oView:EnableControlBar(.T.)
oView:AddField( "VIEW_LMCFG" , oStructLMCFG,"LMCFGMASTER" )
oView:CreateHorizontalBox( "HEADER" , 30 )
oView:SetOwnerView( "VIEW_LMCFG" , "HEADER" )

oView:CreateHorizontalBox( "SUB1" , 35 )
oView:CreateVerticallBox( "SUB1ESQ" , 50,"SUB1" )
oView:AddGrid ("VIEW_LMTAGS",oStructTags,"LMCFGTAGS")
oView:SetOwnerView("VIEW_LMTAGS","SUB1ESQ")

oView:CreateVerticallBox( "SUB1DIR" , 50,"SUB1" )
oView:AddGrid ("VIEW_LMUSERS",oStructUsers,"LMCFGUSERS")
oView:SetOwnerView("VIEW_LMUSERS","SUB1DIR")

oView:CreateHorizontalBox( "SUB2" , 35 )
oView:CreateVerticallBox( "SUB2ESQ" , 50,"SUB2" )
oView:AddGrid ("VIEW_LMLVL",oStructLevel,"LMCFGLEVEL")
oView:SetOwnerView("VIEW_LMLVL","SUB2ESQ")

oView:CreateVerticallBox( "SUB2DIR" , 50,"SUB2" )
oView:AddGrid ("VIEW_LMTYPE",oStructType,"LMCFGTYPE")
oView:SetOwnerView("VIEW_LMTYPE","SUB2DIR")

oView:SetAfterViewActivate({|oView| LoadConfig(oView)})
            
Return oView

//-------------------------------------------------------------------
/*{Protheus.doc} CreateModelStruct
Cria estrutura do Model

@param   cModel - Identificador da estrutura.
@author  Varejo
@since   05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Static Function CreateModelStruct( cModel )
Local oModelStruct := FWFormModelStruct():New()	// Estrutura do modelo de dados

DEFAULT cModel := "" // Identificador da estrutura que sera retornada

If cModel == "MAIN"

	oModelStruct:AddTable( 	"LMCFG"  								,;	// [01] Alias da tabela
							{""}									,;	// [02] Array com os campos que correspondem a primary key
							STR0001   								)	// [03] DescriÁ„o da tabela ### "Configurador do Gerenciador de Log"
	
	oModelStruct:AddField(	STR0006         			,     ; // [01] Titulo do campo ### "Ativo"
			             	STR0006         			,     ; // [02] Desc do campo ### "Ativo"
			              	"LMCFG_ATIVO"       		,     ; // [03] Id do Field
			              	"L"              			,     ; // [04] Tipo do campo
		                  	1  							,     ; // [05] Tamanho do campo
		                  	0               			,     ; // [06] Decimal do campo
		                  	Nil 						,     ; // [07] Code-block de validacao do campo 
		                  	Nil              			,     ; // [08] Code-block de validacao When do campo
		                  	Nil              			,     ; // [09] Lista de valores permitido do campo
		                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
		                  	Nil							,     ; // [11] Code-block de inicializacao do campo
		                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
		                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
		                  	.F.             			)       // [14] Indica se o campo e virtual  
	
	oModelStruct:AddField(	STR0007         			,     ; // [01] Titulo do campo ### "Console"
			             	STR0007         			,     ; // [02] Desc do campo ### "Console"
			              	"LMCFG_CONSOLE"       		,     ; // [03] Id do Field
			              	"L"              			,     ; // [04] Tipo do campo
		                  	1  							,     ; // [05] Tamanho do campo
		                  	0               			,     ; // [06] Decimal do campo
		                  	Nil 						,     ; // [07] Code-block de validacao do campo 
		                  	Nil              			,     ; // [08] Code-block de validacao When do campo
		                  	Nil              			,     ; // [09] Lista de valores permitido do campo
		                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
		                  	Nil							,     ; // [11] Code-block de inicializacao do campo
		                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
		                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
		                  	.F.             			)       // [14] Indica se o campo e virtual  
	
	oModelStruct:AddField(	"DBF"         				,     ; // [01] Titulo do campo
			             	"DBF"         				,     ; // [02] Desc do campo
			              	"LMCFG_DBF"       			,     ; // [03] Id do Field
			              	"L"              			,     ; // [04] Tipo do campo
		                  	1  							,     ; // [05] Tamanho do campo
		                  	0               			,     ; // [06] Decimal do campo
		                  	Nil 						,     ; // [07] Code-block de validacao do campo 
		                  	Nil              			,     ; // [08] Code-block de validacao When do campo
		                  	Nil              			,     ; // [09] Lista de valores permitido do campo
		                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
		                  	Nil							,     ; // [11] Code-block de inicializacao do campo
		                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
		                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
		                  	.F.             			)       // [14] Indica se o campo e virtual 
	
	oModelStruct:AddField(	STR0008			   			,     ; // [01] Titulo do campo ### "Arquivo DBF"
			             	STR0008				   		,     ; // [02] Desc do campo ### "Arquivo DBF"
			              	"LMCFG_FILE"       			,     ; // [03] Id do Field
			              	"C"              			,     ; // [04] Tipo do campo
		                  	150  						,     ; // [05] Tamanho do campo
		                  	0               			,     ; // [06] Decimal do campo
		                  	Nil 						,     ; // [07] Code-block de validacao do campo 
		                  	Nil              			,     ; // [08] Code-block de validacao When do campo
		                  	Nil              			,     ; // [09] Lista de valores permitido do campo
		                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
		                  	Nil							,     ; // [11] Code-block de inicializacao do campo
		                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
		                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
		                  	.F.             			)       // [14] Indica se o campo e virtual 
		                  	
ElseIf cModel == "TAGS"

	oModelStruct:AddField(	STR0009        				,     ; // [01] Titulo do campo ### "Tags"
			             	STR0009        				,     ; // [02] Desc do campo ### "Tags"
			              	"LMCFG_TAGS"       			,     ; // [03] Id do Field
			              	"C"              			,     ; // [04] Tipo do campo
		                  	30  						,     ; // [05] Tamanho do campo
		                  	0               			,     ; // [06] Decimal do campo
		                  	Nil 						,     ; // [07] Code-block de validacao do campo 
		                  	Nil              			,     ; // [08] Code-block de validacao When do campo
		                  	Nil              			,     ; // [09] Lista de valores permitido do campo
		                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
		                  	Nil							,     ; // [11] Code-block de inicializacao do campo
		                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
		                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
		                  	.F.             			)       // [14] Indica se o campo e virtual 

ElseIf cModel == "USERS"

	oModelStruct:AddField(	STR0010         			,     ; // [01] Titulo do campo ### "Usu·rios (Para selecionar todos, deixe em branco)"
			             	STR0010         			,     ; // [02] Desc do campo ### "Usu·rios (Para selecionar todos, deixe em branco)"
			              	"LMCFG_USERS"       		,     ; // [03] Id do Field
			              	"C"              			,     ; // [04] Tipo do campo
		                  	20							,     ; // [05] Tamanho do campo
		                  	0               			,     ; // [06] Decimal do campo
		                  	FwBuildFeature( STRUCT_FEATURE_VALID,"LMChkUsr()")	,     ; // [07] Code-block de validacao do campo 
		                  	Nil              			,     ; // [08] Code-block de validacao When do campo
		                  	Nil              			,     ; // [09] Lista de valores permitido do campo
		                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
		                  	Nil							,     ; // [11] Code-block de inicializacao do campo
		                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
		                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
		                  	.F.             			)       // [14] Indica se o campo e virtual
	
ElseIf cModel == "LEVEL"

	oModelStruct:AddField(	STR0011         			,     ; // [01] Titulo do campo ### "NÌvel"
			             	STR0011         			,     ; // [02] Desc do campo ### "NÌvel"
			              	"LMCFG_LEVEL"       		,     ; // [03] Id do Field
			              	"C"              			,     ; // [04] Tipo do campo
		                  	20 							,     ; // [05] Tamanho do campo
		                  	0               			,     ; // [06] Decimal do campo
		                  	FwBuildFeature( STRUCT_FEATURE_VALID,"LMCFGFldVld(1)"),     ; // [07] Code-block de validacao do campo 
		                  	Nil              			,     ; // [08] Code-block de validacao When do campo
		                  	Nil              			,     ; // [09] Lista de valores permitido do campo
		                  	.T.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
		                  	Nil							,     ; // [11] Code-block de inicializacao do campo
		                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
		                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
		                  	.F.             			)       // [14] Indica se o campo e virtual

ElseIf cModel == "TYPE"

	oModelStruct:AddField(	STR0012        				,     ; // [01] Titulo do campo ### "Tipo"
			             	STR0012        				,     ; // [02] Desc do campo ### "Tipo"
			              	"LMCFG_TYPE"       			,     ; // [03] Id do Field
			              	"C"              			,     ; // [04] Tipo do campo
		                  	20 							,     ; // [05] Tamanho do campo
		                  	0               			,     ; // [06] Decimal do campo
		                  	FwBuildFeature( STRUCT_FEATURE_VALID,"LMCFGFldVld(2)"),     ; // [07] Code-block de validacao do campo 
		                  	Nil              			,     ; // [08] Code-block de validacao When do campo
		                  	Nil              			,     ; // [09] Lista de valores permitido do campo
		                  	.T.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
		                  	Nil							,     ; // [11] Code-block de inicializacao do campo
		                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
		                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
		                  	.F.             			)       // [14] Indica se o campo e virtual

EndIf

Return oModelStruct

//-------------------------------------------------------------------
/*{Protheus.doc} CreateViewStruct
Cria estrutura da view

@param   cView - Identificador da estrutura
@author  Varejo
@since   05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Static Function CreateViewStruct( cView )
Local oViewStruct := FWFormViewStruct():New()  // Estrutura de Visualizacao

DEFAULT cView := ""  // Identificador da estrutura que sera retornada

If cView == "MAIN"
	oViewStruct:AddField( 	"LMCFG_ATIVO"			,; //[01] CIDFIELD - ID DO FIELD
							"01"				,; //[02] CORDEM - ORDEM DO CAMPO
							STR0006				,; //[03] CTITULO - TITULO DO CAMPO ### "Ativo"
							STR0006				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Ativo"
							{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
							"L"					,; //[06] CTYPE - TIPO
							Nil					,; //[07] CPICTURE - PICTURE DO CAMPO
							Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
							""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
							.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
							Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
							Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
							Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
							Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPÁ„O DO COMBO
							Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
							.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO È VIRTUAL
							Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL
						
	oViewStruct:AddField( 	"LMCFG_CONSOLE"		,; //[01] CIDFIELD - ID DO FIELD
							"02"				,; //[02] CORDEM - ORDEM DO CAMPO
							STR0007				,; //[03] CTITULO - TITULO DO CAMPO ### "Console"
							STR0007				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Console"
							{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
							"L"					,; //[06] CTYPE - TIPO
							Nil					,; //[07] CPICTURE - PICTURE DO CAMPO
							Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
							""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
							.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
							Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
							Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
							Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
							Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPÁ„O DO COMBO
							Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
							.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO È VIRTUAL
							Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL
						
	oViewStruct:AddField( 	"LMCFG_DBF"		,; //[01] CIDFIELD - ID DO FIELD
							"03"				,; //[02] CORDEM - ORDEM DO CAMPO
							"DBF"				,; //[03] CTITULO - TITULO DO CAMPO
							"DBF"				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO
							{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
							"L"					,; //[06] CTYPE - TIPO
							Nil				,; //[07] CPICTURE - PICTURE DO CAMPO
							Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
							""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
							.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
							Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
							Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
							Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
							Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPÁ„O DO COMBO
							Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
							.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO È VIRTUAL
							Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL
	
	oViewStruct:AddField( 	"LMCFG_FILE"		,; //[01] CIDFIELD - ID DO FIELD
							"04"				,; //[02] CORDEM - ORDEM DO CAMPO
							STR0008				,; //[03] CTITULO - TITULO DO CAMPO ### "Arquivo DBF"
							STR0008				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Arquivo DBF"
							{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
							"C"					,; //[06] CTYPE - TIPO
							Nil					,; //[07] CPICTURE - PICTURE DO CAMPO
							Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
							'LMDIR'				,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
							.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
							Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
							Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
							Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
							Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPÁ„O DO COMBO
							Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
							.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO È VIRTUAL
							Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL

ElseIf cView == "TAGS"

	oViewStruct:AddField( 	"LMCFG_TAGS"		,; //[01] CIDFIELD - ID DO FIELD
							"01"				,; //[02] CORDEM - ORDEM DO CAMPO
							STR0009				,; //[03] CTITULO - TITULO DO CAMPO ### "Tags"
							STR0009				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Tags"
							{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
							"C"					,; //[06] CTYPE - TIPO
							"@!"				,; //[07] CPICTURE - PICTURE DO CAMPO
							Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
							""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
							.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
							Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
							Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
							Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
							Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPÁ„O DO COMBO
							Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
							.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO È VIRTUAL
							Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL

ElseIf cView == "USERS"

	oViewStruct:AddField( 	"LMCFG_USERS"		,; //[01] CIDFIELD - ID DO FIELD
							"01"				,; //[02] CORDEM - ORDEM DO CAMPO
							STR0010				,; //[03] CTITULO - TITULO DO CAMPO ### "Usu·rios (Para selecionar todos, deixe em branco)"
							STR0010				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Usu·rios (Para selecionar todos, deixe em branco)"
							{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
							"C"					,; //[06] CTYPE - TIPO
							"@!"				,; //[07] CPICTURE - PICTURE DO CAMPO
							Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
							"LMUSER"					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
							.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
							Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
							Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
							Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
							Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPÁ„O DO COMBO
							Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
							.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO È VIRTUAL
							Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL

ElseIf cView == "LEVEL"
	oViewStruct:AddField( 	"LMCFG_LEVEL"		,; //[01] CIDFIELD - ID DO FIELD
							"01"				,; //[02] CORDEM - ORDEM DO CAMPO
							STR0011				,; //[03] CTITULO - TITULO DO CAMPO ### "NÌvel"
							STR0011				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "NÌvel"
							{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
							"C"					,; //[06] CTYPE - TIPO
							"@!"				,; //[07] CPICTURE - PICTURE DO CAMPO
							Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
							"LMLVL"				,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
							.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
							Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
							Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
							Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
							Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPÁ„O DO COMBO
							Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
							.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO È VIRTUAL
							Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL
ElseIf cView == "TYPE"
	oViewStruct:AddField( 	"LMCFG_TYPE"		,; //[01] CIDFIELD - ID DO FIELD
							"01"				,; //[02] CORDEM - ORDEM DO CAMPO
							STR0012				,; //[03] CTITULO - TITULO DO CAMPO ### "Tipo"
							STR0012				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Tipo"
							{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
							"C"					,; //[06] CTYPE - TIPO
							"@!"				,; //[07] CPICTURE - PICTURE DO CAMPO
							Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
							"LMTYPE"			,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
							.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
							Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
							Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
							Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
							Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPÁ„O DO COMBO
							Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
							.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO È VIRTUAL
							Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL
EndIf						

Return oViewStruct


//-------------------------------------------------------------------
/*{Protheus.doc} ValidConfig
Valida as configuracoes antes de salvar em arquivo .INI

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Static Function ValidConfig(oModel)

Local cFile := oModel:GetValue("LMCFGMASTER","LMCFG_FILE")
Local lRet  := File( AllTrim(cFile) )

If !lRet
	Help("",1,"LMCFGFILE")
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} SaveConfig
Salva as configuracoes em arquivo .INI

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Static Function SaveConfig(oModel)
Local nCount		:= 0                                                                                // Contador
Local cTags			:= ""                                                                               // Tags
Local cOuts			:= ""                                                                               // Saidas do mensageiro (LoggerOut)
Local cLevels		:= ""                                                                               // Niveis
Local oLogLevels	:= LogLevels():New()                                                                // Objeto de Niveis de Logs
Local cTypes		:= ""                                                                               // Tipos
Local oLogTypes		:= LogTypes():New()                                                                 // Objeto de Tipos de Logs
Local cUsers		:= ""                                                                               // Usuarios
Local oModelCFG		:= oModel:GetModel("LMCFGMASTER")                                                   // Objeto Model Principal
Local oModelLevel	:= oModel:GetModel("LMCFGLEVEL")                                                    // Objeto Model Niveis
Local oModelType	:= oModel:GetModel("LMCFGTYPE")                                                     // Objeto Model Tipos
Local oModelTags	:= oModel:GetModel("LMCFGTAGS")                                                     // Objeto Model Tags
Local oModelUsers	:= oModel:GetModel("LMCFGUSERS")                                                    // Objeto Model Usuarios
Local oDlg			:= oWindow:oWnd                                                                     // Dialog do configurador
Local cDBFOpen		:= GetPvProfString("LOGMANAGER", "PATH", GetSrvProfString("StartPath", "\SYSTEM\")+"LOG_LOJA"+GetDBExtension(), GetAdv97())   // Caminho do arquivo de registro de logs contido no arquivo .INI
Local cCFGFile		:= oModelCFG:GetValue("LMCFG_FILE")                                                 // Caminho do arquivo de registro de logs informado na tela
           
DeleteSectionINI("LOGMANAGER", GetAdv97())

/*
	Grava propriedade ACTIVE
*/
WritePProString("LOGMANAGER", "ACTIVE", If(oModelCFG:GetValue("LMCFG_ATIVO"),"1","0"), GetAdv97())

/*
	Grava propriedade TAGS
*/
For nCount := 1 To oModelTags:Length()
	oModelTags:GoLine(nCount)
	If !oModelTags:IsDeleted()
		cTags += AllTrim(oModelTags:GetValue("LMCFG_TAGS")) + If(nCount<oModelTags:Length(),", ", "" )
	EndIf
Next
WritePProString("LOGMANAGER", "TAGS", cTags, GetAdv97())

/*
	Grava propriedade USERS
*/
For nCount := 1 To oModelUsers:Length()
	oModelUsers:GoLine(nCount)
	If !oModelUsers:IsDeleted()
		cUsers += AllTrim(oModelUsers:GetValue("LMCFG_USERS")) + If(nCount<oModelUsers:Length(),", ", "" )
	EndIf
Next
WritePProString("LOGMANAGER", "USERS", cUsers, GetAdv97())	

/*
	Grava propriedade LEVELS
*/
For nCount := 1 To oModelLevel:Length()
	oModelLevel:GoLine(nCount)
	If !oModelLevel:IsDeleted()
		cLevels += oModelLevel:GetValue("LMCFG_LEVEL") + If(nCount<oModelLevel:Length(),", ", "" )
	EndIf
Next
WritePProString("LOGMANAGER", "LEVELS", cLevels, GetAdv97())		

/*
	Grava propriedade TYPES
*/
For nCount := 1 To oModelType:Length()
	oModelType:GoLine(nCount)
	If !oModelType:IsDeleted()
		cTypes += oModelType:GetValue("LMCFG_TYPE") + If(nCount < oModelType:Length(),", ", "" )
	EndIf
Next
WritePProString("LOGMANAGER", "TYPES", cTypes, GetAdv97())

/*
	Grava propriedade PATH
*/ 	
WritePProString("LOGMANAGER", "PATH", oModelCFG:GetValue("LMCFG_FILE"), GetAdv97())
 	
/*
	Grava propriedade OUTS
*/
If oModelCFG:GetValue("LMCFG_CONSOLE")
	cOuts += "LOGCONSOLE"
EndIf

If oModelCFG:GetValue("LMCFG_DBF")
	If !Empty(cOuts)
		cOuts += ","
	EndIf
	cOuts += "LOGDBF"
EndIf

WritePProString("LOGMANAGER", "OUTS", cOuts, GetAdv97())

oDlg:End()

If AllTrim(cDBFOpen) <> AllTrim(cCFGFile)

	oLogManager:oConfiguration:cPath := cCFGFile
	LMChgFile( cCFGFile )
	
EndIf

Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc} LoadConfig
Carrega as configuracoes do arquivo .INI do servidor para alimentar a View

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Static Function LoadConfig(oView)
Local cActive		:= ""                                          // Indica se o Log Manager esta ativo
Local cTags			:= ""                                          // Tags
Local cLevels		:= ""                                          // Niveis
Local aLevels		:= {}                                          // Array com os Niveis
Local cTypes		:= ""                                          // Tipos
Local aTypes		:= {}                                          // Array com os Tipos
Local cUsers		:= ""                                          // Usuarios
Local cOut			:= ""                                          // Saidas do mensageiro
Local aOutInstance	:= {}                                          // Array com as saidas do mensageiro
Local nCount		:= 0                                           // Contador
Local nPos			:= 0                                           // Indica o posicionamento do separador
Local oLogUtils		:= LogUtils():New()                            // Objeto Utilitarios do Log Manager 
Local cPATH			:= ""                                          // Caminho do arquivo de registro de logs
Local oModelCFG		:= oView:GetModel("LMCFGMASTER")               // Objeto do Modelo de dados principal
Local oModelLevel	:= oView:GetModel():GetModel("LMCFGLEVEL")     // Objeto do Modelo de dados Niveis
Local oModelType	:= oView:GetModel():GetModel("LMCFGTYPE")      // Objeto do Modelo de dados Tipos
Local oModelTags	:= oView:GetModel():GetModel("LMCFGTAGS")      // Objeto do Modelo de dados Tags
Local oModelUsers	:= oView:GetModel():GetModel("LMCFGUSERS")     // Objeto do Modelo de dados Usuarios

/*
	Pega propriedade ACTIVE
*/

cActive := GetPvProfString("LOGMANAGER", "ACTIVE", "0", GetAdv97())
oModelCFG:LoadValue("LMCFG_ATIVO",IIF(AllTrim(cActive) == "1",.T.,.F.))

/*
	Pega propriedade PATH
*/

cPATH := Upper(GetPvProfString("LOGMANAGER", "PATH", GetSrvProfString("StartPath", "\SYSTEM\")+"LOG_LOJA"+GetDBExtension(), GetAdv97()))
oModelCFG:LoadValue("LMCFG_FILE",cPATH)

/*
	Pega propriedade TAGS
*/

cTags := GetPvProfString("LOGMANAGER", "TAGS", "", GetAdv97())
nCount := 0
While !Empty(cTags)
	nCount++
	If nCount > 1
		oModelTags:AddLine(.t.)
		oModelTags:GoLine(nCount)
	EndIf
	nPos := At(",",cTags)
	If nPos > 0
		oModelTags:LoadValue("LMCFG_TAGS",AllTrim(SubStr(cTags,1,nPos-1)))
		cTags := AllTrim(SubStr(cTags,nPos+1))
	Else
		oModelTags:LoadValue("LMCFG_TAGS",AllTrim(cTags))
		cTags := ""
	EndIf
End
oModelTags:GoLine(1)

/*
	Pega propriedade USERS
*/

cUsers := GetPvProfString("LOGMANAGER", "USERS", "", GetAdv97())
nCount := 0
While !Empty(cUsers)
	nCount++
	If nCount > 1
		oModelUsers:AddLine(.t.)
		oModelUsers:GoLine(nCount)
	EndIf
	nPos := At(",",cUsers)
	If nPos > 0
		oModelUsers:LoadValue("LMCFG_USERS",AllTrim(SubStr(cUsers,1,nPos-1)))
		cUsers := AllTrim(SubStr(cUsers,nPos+1))
	Else
		oModelUsers:LoadValue("LMCFG_USERS",AllTrim(cUsers))
		cUsers := ""
	EndIf
End
oModelUsers:GoLine(1)

/*
	Pega propriedade OUTS
*/

cOuts := GetPvProfString("LOGMANAGER", "OUTS", "", GetAdv97())
aOutInstance		:= oLogUtils:StrToArray(cOuts)
For nCount := 1 To Len(aOutInstance)
	
	Do Case
		Case "CONSOLE" $ Upper(aOutInstance[nCount])
			oModelCFG:LoadValue("LMCFG_CONSOLE",.T.)
		Case "DBF" $ Upper(aOutInstance[nCount])
			oModelCFG:LoadValue("LMCFG_DBF",.T.)
	EndCase
	
	If Upper(aOutInstance[nCount]) == "LOGDBF"
		aOutInstance[nCount] := &(aOutInstance[nCount]+"():New('" + cPATH + "')")
	Else
		aOutInstance[nCount] := &(aOutInstance[nCount]+"():New()")
	EndIf
	
Next

/*
	Pega propriedade LEVELS
*/

cLevels				:= GetPvProfString("LOGMANAGER", "LEVELS", "", GetAdv97())
aLevels				:= oLogUtils:StrToArray(cLevels)

For nCount := 1 To Len(aLevels)
	
	If nCount > 1
		oModelLevel:AddLine()
	EndIf
	oModelLevel:GoLine(nCount)
	oModelLevel:SetValue("LMCFG_LEVEL",aLevels[nCount])

Next
oModelLevel:GoLine(1)

/*
	Pega propriedade TYPES
*/

cTypes 				:= GetPvProfString("LOGMANAGER", "TYPES", "", GetAdv97())
aTypes 				:= oLogUtils:StrToArray(cTypes)	

For nCount := 1 To Len(aTypes)

	If nCount > 1
		oModelType:AddLine()
	EndIf
	oModelType:GoLine(nCount)
	oModelType:SetValue("LMCFG_TYPE",aTypes[nCount])
		
Next	
oModelType:GoLine(1)

oView:Refresh()

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LMCFGFldVld
Validacao de campo da grid do configurador do Log Manager.

@param   nType - Tipo de informacao (Nivel ou Tipo)
@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Function LMCFGFldVld(nType)
Local oModelCFG	:= FwModelActive()        // Modelo de dados principal do configurador
Local cModelId	:= ""                     // ID do Model
Local cFieldId	:= ""                     // ID do campo
Local cText		:= ""                     // Texto
Local oLogObj	:= Nil                    // Objeto do Log Manager
Local lRet		:= .T.                    // Retorno da funcao

If ValType(oModelCFG) == "O"
	If nType == 1 // Nivel
		cModelId	:= "LMCFGLEVEL"
		cFieldId	:= "LMCFG_LEVEL"
		oLogObj		:= oLogLevels
		cText		:= STR0011+" " // "Nivel"
	ElseIf nType == 2 // Tipo
		cModelId	:= "LMCFGTYPE"
		cFieldId	:= "LMCFG_TYPE"
		oLogObj		:= oLogTypes
		cText		:= STR0012+" " // "Tipo"
	EndIf

	If !Empty(cModelId) .AND. !Empty(cFieldId)
		oModelCFG := oModelCFG:GetModel(cModelId)
		
		If oLogObj:GetNumber(AllTrim(oModelCFG:GetValue(cFieldId,oModelCFG:GetLine()))) > 0
		
			If AllTrim(oModelCFG:GetValue(cFieldId,1)) == STR0013 // "TODOS"
				oModelCFG:SetNoInsertLine(.T.)
			Else
				oModelCFG:SetNoInsertLine(.F.)
			EndIf
		Else
			lRet := .F.
		EndIf
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} LMCFGLnVld
Validacao da linha do grid do configurador

@param   nType - Tipo de informacao (Nivel ou Tipo)
@author  Varejo
@since   05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Function LMCFGLnVld(nType)
Local oModelCFG	:= FwModelActive()     // Modelo de dados principal
Local oView		:= FwViewActive()      // View principal
Local cModelId	:= ""                  // ID do model
Local cFieldId	:= ""                  // ID do campo

DEFAULT nType := 0

If ValType(oModelCFG) == "O"
	If nType == 1 // Nivel
		cModelId	:= "LMCFGLEVEL"
		cFieldId	:= "LMCFG_LEVEL"
	ElseIf nType == 2 // Tipo
		cModelId	:= "LMCFGTYPE"
		cFieldId	:= "LMCFG_TYPE"
	EndIf
	
	If !Empty(cModelId) .AND. !Empty(cFieldId)
		oModelCFG := oModelCFG:GetModel(cModelId)
		If oModelCFG:Length() > 1 .AND. AllTrim(oModelCFG:GetValue(cFieldId,oModelCFG:GetLine())) == STR0013 // "TODOS"
			oModelCFG:ClearData()
			oModelCFG:InitLine()
			oModelCFG:GoLine(1)
			oModelCFG:SetValue(cFieldId,STR0013) // "TODOS"
			oView:Refresh()
		EndIf
	EndIf
EndIf

Return .T.

//-------------------------------------------------------------------
/*{Protheus.doc} LMCFGPath
Busca o arquivo de Log dentro da pasta System.

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Function LMCFGPath()

cCFGArq	:= cGetFile(STR0014, STR0015, 1,,.F.,GETF_ONLYSERVER) // "Arquivo DBF (*.DBF)|*.DBF|Arquivo Ctree (*.DTC)|*.DTC|" ### "Selecione arquivo "

Return !Empty(cCFGArq)

//-------------------------------------------------------------------
/*{Protheus.doc} LMCFGArq
Retorna para a consulta padrao LMDIR o arquivo selecionado para geracao do log.

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Function LMCFGArq()

Return cCFGArq

//-------------------------------------------------------------------
/*{Protheus.doc} LMChkUsr
Checa se o usuario informado na Grid de Usuarios existe no cadastro de usuarios

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Function LMChkUsr()
Local lRet       := .T.               // Retorno da funcao
Local oModelUser := FwModelActive()   // Modelo de dados de usuarios
Local cUserAdd   := ""                // Usuario adicionado no grid, que sera validado

oModelUser := oModelUser:GetModel("LMCFGUSERS")
cUserAdd   := oModelUser:GetValue("LMCFG_USERS",oModelUser:GetLine())

PswOrder(1)
If !PswSeek(cUserAdd)
	lRet := .F.
	Help('',1,STR0016,,STR0017,1,0) // 'Atencao!' ### "Usu·rio n„o cadastrado!"
EndIf

Return lRet