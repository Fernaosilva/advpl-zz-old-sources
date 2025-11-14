#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "LOGMANAGER.CH"

#define LMOK     1
#define LMINFO   2
#define LMALERT  3
#define LMSTOP   4
#define LMCONFIG 5

#DEFINE LMTECH   1
#DEFINE LMPROC   2

Static oMarkBrowse	:= Nil  // Objeto da FwMarkBrowse
Static oTimer     	:= Nil  // Objeto TTimer para atualizacao da tela

//-------------------------------------------------------------------
/*{Protheus.doc} LogManager
Chamada através do menu, cria o browse do Gerenciador de Logs.

@param
@author  Varejo
@version P12
@since   11/09/2013
@return  Nil
@obs
@sample
/*/
//-------------------------------------------------------------------
Function LogManager()
Local oLogMng 		:= GetLogManager()    // Cria instancia publica do Log Manager
Local aDLOGFields 	:= GetTableFields()   // Estrutura da tabela temporaria

Private aRotina	:= MenuDef()              // Opcoes do MenuDef

If !File(oLogMng:oConfiguration:cPath)
	LoggerOut( STR0001, LMALERT, LMTECH ) // "Log inicializado"
EndIf

DbUseArea(.T.,__LOCALDRIVER,oLogManager:oConfiguration:cPath,"DLOG",.T.,.F.)

oMarkBrowse := FWMarkBrowse():New()
oMarkBrowse:SetTemporary(.T.)
oMarkBrowse:SetFields(aDLOGFields)
oMarkBrowse:SetUseFilter(.T.)
oMarkBrowse:SetDBFFilter(.T.)
oMarkBrowse:SetAlias("DLOG")
oMarkBrowse:SetDescription(STR0002) // "Gerenciamento de Logs"
oMarkBrowse:AddLegend("AllTrim(DLOG_LEVEL) == 'OK'","GREEN" , STR0004+STR0003) // 'OK'           ### "Nivel: "
oMarkBrowse:AddLegend("AllTrim(DLOG_LEVEL) == 'INFORMACAO'","WHITE" , STR0004+STR0005) // 'INFORMACAO'   ### "Nivel: "
oMarkBrowse:AddLegend("AllTrim(DLOG_LEVEL) == 'ALERTA'","YELLOW", STR0004+STR0006) // 'ALERTA'       ### "Nivel: "
oMarkBrowse:AddLegend("AllTrim(DLOG_LEVEL) == 'CRITICO'","RED"   , STR0004+STR0007) // 'CRITICO'      ### "Nivel: "
oMarkBrowse:AddLegend("AllTrim(DLOG_LEVEL) == 'CONFIGURACAO'","BROWN" , STR0004+STR0008) // 'CONFIGURACAO' ### "Nivel: "
oMarkBrowse:AddFilter(STR0009+STR0010,"AllTrim(DLOG_TYPE) == 'TECNICO'")            // "Tipo: "       ### 'TECNICO'
oMarkBrowse:AddFilter(STR0009+STR0011,"AllTrim(DLOG_TYPE) == 'PROCESSO'")            // "Tipo: "       ### 'PROCESSO'
oMarkBrowse:SetFieldMark( 'DLOG_MARK' )
oMarkBrowse:Activate()

DLOG->(DbCloseArea())

Return 

//-------------------------------------------------------------------
/*{Protheus.doc} Class LogManager
Classe principal do Log Manager, utilizado pelo emissor de mensagens

@param
@author  Varejo
@version P12
@since   11/09/2013
@return  Nil
@obs
@sample
/*/
//-------------------------------------------------------------------

Class LogManager
	Data oConfiguration
	Data aoAccumulators
	Data lAccumulating
	
	Method New()
	Method SetConfiguration()
	Method AddAccumulator()
	Method StartAcc()
	Method StopAcc()
EndClass

//-------------------------------------------------------------------
/*{Protheus.doc} Method New Class LogManager
Metodo construtor da classe LogManager

@param
@author  Varejo
@version P12
@since   11/09/2013
@return  Nil
@obs
@sample
/*/
//-------------------------------------------------------------------

Method New() Class LogManager
	Self:oConfiguration := LogConfiguration():New()
	Self:aoAccumulators	:= {}
	Self:lAccumulating := .F.
Return

//-------------------------------------------------------------------
/*{Protheus.doc} Method SetConfiguration Class LogManager
Instancia o objeto com as configuracoes do Log Manager

@param	 oConfiguration - Objeto com as configuracoes do Log Manager.
@author  Varejo
@version P12
@since   11/09/2013
@return  Nil
@obs
@sample
/*/
//-------------------------------------------------------------------
Method SetConfiguration( oConfiguration ) Class LogManager
	Self:oConfiguration := oConfiguration
Return

Method AddAccumulator( oAccumulator ) Class LogManager
	aAdd(Self:aoAccumulators, oAccumulator)
Return

Method StartAcc() Class LogManager
	Self:lAccumulating := .T.
Return

Method StopAcc() Class LogManager
	Self:lAccumulating := .F.
	Self:aoAccumulators := {}
Return

//-------------------------------------------------------------------
/*{Protheus.doc} GetLogManager
Instancia as variaveis publicas e inicializa o objeto do log manager com suas configuracoes, para ser utilizado pelo emissor de mensagens ( Funcao LoggerOut())

@author  Varejo
@version P12
@since   11/09/2013
@return  oLogManager - Objeto com toda a estrutura do Log Manager, 
@obs
@sample
/*/
//-------------------------------------------------------------------
Function GetLogManager()
	Public oLogManager      // Objeto publico do LogManager
	Public oLogLevels       // Objeto publico dos Niveis do LogManager
	Public oLogTypes        // Objeto publico dos Tipos do LogManager

	If oLogLevels == Nil
		oLogLevels := LogLevels():New()
	EndIf
	
	If oLogTypes == Nil
		oLogTypes := LogTypes():New()
	EndIf
	
	If oLogManager == Nil
		oLogManager := LogManager():New()
		oLogConfigurarion := LogConfiguration():New()
		oLogConfiguration:ReadFromINI()
		oLogManager:SetConfiguration(oLogConfiguration)
	EndIf
Return oLogManager                        

//-------------------------------------------------------------------
/*{Protheus.doc} MenuDef
Menu Funcional

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina        := {}  // Opcoes do Menu Def

ADD OPTION aRotina TITLE STR0012  ACTION "VIEWDEF.LOGMANAGER"  OPERATION MODEL_OPERATION_VIEW	ACCESS 0 // "Visualizar"
ADD OPTION aRotina TITLE STR0013  ACTION "LMConfig"            OPERATION 0 					    ACCESS 0 // "Configurar"
ADD OPTION aRotina TITLE STR0014  ACTION "LMDifference"        OPERATION 0      				ACCESS 0 // "Diferença entre Registros"
ADD OPTION aRotina TITLE STR0015  ACTION "LMImport"            OPERATION 0      				ACCESS 0 // "Importar Arquivo"
ADD OPTION aRotina TITLE STR0016  ACTION "LMRefresh"           OPERATION 0      				ACCESS 0 // "Monitorar"
ADD OPTION aRotina TITLE STR0017  ACTION "LMNoRefresh"         OPERATION 0      				ACCESS 0 // "Parar Monitoramento"
ADD OPTION aRotina TITLE STR0018  ACTION "LJLMLegenda"           OPERATION 0      				ACCESS 0 // "Legenda"
ADD OPTION aRotina TITLE STR0019  ACTION "LMNewFile"           OPERATION 0      				ACCESS 0 // "Criar Novo Arquivo"

Return aRotina

//-------------------------------------------------------------------
/*{Protheus.doc} ModelDef
Definicao do Modelo

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStructDLOG := CreateModelStruct()   // Estrutura do Modelo de Dados
Local oModel      := Nil                   // Modelo de dados

//-----------------------------------------
//Monta o modelo do formulário 
//-----------------------------------------
oModel:= MPFormModel():New("LOGMANAGER",/*Pre-Validacao*/,/*Pos-Validacao*/,/*Commit*/,/*Cancel*/)
oModel:AddFields("DLOGMASTER", Nil/*cOwner*/, oStructDLOG ,/*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)
oModel:GetModel("DLOGMASTER"):SetDescription(STR0002) // "Gerenciamento de Logs"
oModel:GetModel("DLOGMASTER"):SetPrimaryKey({"DLOG_USER","DLOG_DATE","DLOG_HOUR","DLOG_SECS"})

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
Local oView       := Nil                        // Objeto de visualizacao
Local oModel      := FWLoadModel("LOGMANAGER")  // Modelo de Dados principal
Local oStructDLOG := CreateViewStruct()         // Estrutura da tabela para construcao do View

//-----------------------------------------
//Monta o modelo da interface do formulário
//-----------------------------------------
oView := FWFormView():New()
oView:SetModel(oModel)   
oView:EnableControlBar(.T.)
oView:AddField( "VIEW_DLOG" , oStructDLOG,"DLOGMASTER" )
oView:CreateHorizontalBox( "HEADER" , 100 )
oView:SetOwnerView( "VIEW_DLOG" , "HEADER" )
                
Return oView

//-------------------------------------------------------------------
/*{Protheus.doc} CreateModelStruct
Cria estrutura do Model

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Static Function CreateModelStruct()
Local oModelStruct := FWFormModelStruct():New()	// Estrutura do modelo de dados


oModelStruct:AddTable( 	"DLOG"  					                       ,; // [01] Alias da tabela
						{"DLOG_USER","DLOG_DATE","DLOG_HOUR","DLOG_SECS"}  ,; // [02] Array com os campos que correspondem a primary key
						STR0020												) // [03] Descrição da tabela ### "Gerenciador de Logs"

oModelStruct:AddIndex(1,"01","Dtos(DLOG_DATE)+DLOG_HOUR+DLOG_SECS+DLOG_USER","Data+Hora+Segundos+Usuario", "" , "" , .T. )

oModelStruct:AddField(	STR0021         			,     ; // [01] Titulo do campo ### "Nivel"
		             	STR0021         			,     ; // [02] Desc do campo ### "Nivel"
		              	"DLOG_LEVEL"       			,     ; // [03] Id do Field
		              	"C"              			,     ; // [04] Tipo do campo
	                  	20  						,     ; // [05] Tamanho do campo
	                  	0               			,     ; // [06] Decimal do campo
	                  	Nil 						,     ; // [07] Code-block de validacao do campo 
	                  	Nil              			,     ; // [08] Code-block de validacao When do campo
	                  	Nil              			,     ; // [09] Lista de valores permitido do campo
	                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
	                  	Nil							,     ; // [11] Code-block de inicializacao do campo
	                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
	                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
	                  	.F.             			)       // [14] Indica se o campo e virtual  

oModelStruct:AddField(	STR0022        				,     ; // [01] Titulo do campo ### "Tipo"
		             	STR0022        				,     ; // [02] Desc do campo ### "Tipo"
		              	"DLOG_TYPE"       			,     ; // [03] Id do Field
		              	"C"              			,     ; // [04] Tipo do campo
	                  	20 							,     ; // [05] Tamanho do campo
	                  	0               			,     ; // [06] Decimal do campo
	                  	Nil 						,     ; // [07] Code-block de validacao do campo 
	                  	Nil              			,     ; // [08] Code-block de validacao When do campo
	                  	Nil              			,     ; // [09] Lista de valores permitido do campo
	                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
	                  	Nil							,     ; // [11] Code-block de inicializacao do campo
	                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
	                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
	                  	.F.             			)       // [14] Indica se o campo e virtual  

oModelStruct:AddField(	STR0023        				,     ; // [01] Titulo do campo ### "Data"
		             	STR0023        				,     ; // [02] Desc do campo ### "Data"
		              	"DLOG_DATE"       			,     ; // [03] Id do Field
		              	"D"              			,     ; // [04] Tipo do campo
	                  	8  							,     ; // [05] Tamanho do campo
	                  	0               			,     ; // [06] Decimal do campo
	                  	Nil 						,     ; // [07] Code-block de validacao do campo 
	                  	Nil              			,     ; // [08] Code-block de validacao When do campo
	                  	Nil              			,     ; // [09] Lista de valores permitido do campo
	                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
	                  	Nil							,     ; // [11] Code-block de inicializacao do campo
	                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
	                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
	                  	.F.             			)       // [14] Indica se o campo e virtual 
	                  	
oModelStruct:AddField(	STR0024        				,     ; // [01] Titulo do campo ### "Hora"
		             	STR0024        				,     ; // [02] Desc do campo ### "Hora"
		              	"DLOG_HOUR"       			,     ; // [03] Id do Field
		              	"C"              			,     ; // [04] Tipo do campo
	                  	8  							,     ; // [05] Tamanho do campo
	                  	0               			,     ; // [06] Decimal do campo
	                  	Nil 						,     ; // [07] Code-block de validacao do campo 
	                  	Nil              			,     ; // [08] Code-block de validacao When do campo
	                  	Nil              			,     ; // [09] Lista de valores permitido do campo
	                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
	                  	Nil							,     ; // [11] Code-block de inicializacao do campo
	                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
	                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
	                  	.F.             			)       // [14] Indica se o campo e virtual 

oModelStruct:AddField(	STR0025         			,     ; // [01] Titulo do campo ### "Mensagem"
		             	STR0025         			,     ; // [02] Desc do campo ### "Mensagem"
		              	"DLOG_MSG"       			,     ; // [03] Id do Field
		              	"C"              			,     ; // [04] Tipo do campo
	                  	250							,     ; // [05] Tamanho do campo
	                  	0               			,     ; // [06] Decimal do campo
	                  	Nil 						,     ; // [07] Code-block de validacao do campo 
	                  	Nil              			,     ; // [08] Code-block de validacao When do campo
	                  	Nil              			,     ; // [09] Lista de valores permitido do campo
	                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
	                  	Nil							,     ; // [11] Code-block de inicializacao do campo
	                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
	                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
	                  	.F.             			)       // [14] Indica se o campo e virtual 

oModelStruct:AddField(	STR0026         			,     ; // [01] Titulo do campo ### "Usuário"
		             	STR0026         			,     ; // [02] Desc do campo ### "Usuário"
		              	"DLOG_USER"       			,     ; // [03] Id do Field
		              	"C"              			,     ; // [04] Tipo do campo
	                  	20 							,     ; // [05] Tamanho do campo
	                  	0               			,     ; // [06] Decimal do campo
	                  	Nil 						,     ; // [07] Code-block de validacao do campo 
	                  	Nil              			,     ; // [08] Code-block de validacao When do campo
	                  	Nil              			,     ; // [09] Lista de valores permitido do campo
	                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
	                  	Nil							,     ; // [11] Code-block de inicializacao do campo
	                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
	                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
	                  	.F.             			)       // [14] Indica se o campo e virtual 
	                  	
oModelStruct:AddField(	"Thread"         			,     ; // [01] Titulo do campo 
		             	"Thread"         			,     ; // [02] Desc do campo
		              	"DLOG_THRD"       			,     ; // [03] Id do Field
		              	"C"              			,     ; // [04] Tipo do campo
	                  	6  							,     ; // [05] Tamanho do campo
	                  	0               			,     ; // [06] Decimal do campo
	                  	Nil 						,     ; // [07] Code-block de validacao do campo 
	                  	Nil              			,     ; // [08] Code-block de validacao When do campo
	                  	Nil              			,     ; // [09] Lista de valores permitido do campo
	                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
	                  	Nil							,     ; // [11] Code-block de inicializacao do campo
	                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
	                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
	                  	.F.             			)       // [14] Indica se o campo e virtual 

oModelStruct:AddField(	STR0027         			,     ; // [01] Titulo do campo ### "Segundos"
		             	STR0027         			,     ; // [02] Desc do campo ### "Segundos"
		              	"DLOG_SECS"       			,     ; // [03] Id do Field
		              	"C"              			,     ; // [04] Tipo do campo
	                  	8 							,     ; // [05] Tamanho do campo
	                  	0               			,     ; // [06] Decimal do campo
	                  	Nil 						,     ; // [07] Code-block de validacao do campo 
	                  	Nil              			,     ; // [08] Code-block de validacao When do campo
	                  	Nil              			,     ; // [09] Lista de valores permitido do campo
	                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
	                  	Nil							,     ; // [11] Code-block de inicializacao do campo
	                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
	                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
	                  	.F.             			)       // [14] Indica se o campo e virtual 

oModelStruct:AddField(	STR0028         			,     ; // [01] Titulo do campo ### "Marcação"
		             	STR0028         			,     ; // [02] Desc do campo ### "Marcação"
		              	"DLOG_MARK"       			,     ; // [03] Id do Field
		              	"C"              			,     ; // [04] Tipo do campo
	                  	2							,     ; // [05] Tamanho do campo
	                  	0               			,     ; // [06] Decimal do campo
	                  	Nil 						,     ; // [07] Code-block de validacao do campo 
	                  	Nil              			,     ; // [08] Code-block de validacao When do campo
	                  	Nil              			,     ; // [09] Lista de valores permitido do campo
	                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
	                  	Nil							,     ; // [11] Code-block de inicializacao do campo
	                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
	                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
	                  	.F.             			)       // [14] Indica se o campo e virtual 
		                  	
oModelStruct:AddField(	STR0029        				,     ; // [01] Titulo do campo ### "Tags"
		             	STR0029        				,     ; // [02] Desc do campo ### "Tags"
		              	"DLOG_TAGS"       			,     ; // [03] Id do Field
		              	"C"              			,     ; // [04] Tipo do campo
	                  	250							,     ; // [05] Tamanho do campo
	                  	0               			,     ; // [06] Decimal do campo
	                  	Nil 						,     ; // [07] Code-block de validacao do campo 
	                  	Nil              			,     ; // [08] Code-block de validacao When do campo
	                  	Nil              			,     ; // [09] Lista de valores permitido do campo
	                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
	                  	Nil							,     ; // [11] Code-block de inicializacao do campo
	                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
	                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
	                  	.F.             			)       // [14] Indica se o campo e virtual     
	                  	
oModelStruct:AddField(	STR0030	    				,     ; // [01] Titulo do campo ### "Variaveis"
		             	STR0030	    				,     ; // [02] Desc do campo ### "Variaveis"
		              	"DLOG_VARS"       			,     ; // [03] Id do Field
		              	"C"              			,     ; // [04] Tipo do campo
	                  	250							,     ; // [05] Tamanho do campo
	                  	0               			,     ; // [06] Decimal do campo
	                  	Nil 						,     ; // [07] Code-block de validacao do campo 
	                  	Nil              			,     ; // [08] Code-block de validacao When do campo
	                  	Nil              			,     ; // [09] Lista de valores permitido do campo
	                  	.F.             			,     ; // [10] Indica se o campo tem preenchimento obrigatorio
	                  	Nil							,     ; // [11] Code-block de inicializacao do campo
	                  	NIL             			,     ; // [12] Indica se trata-se de um campo chave
	                  	NIL            				,     ; // [13] Indica se o campo pode receber valor em uma operacao de update.
	                  	.F.             			)       // [14] Indica se o campo e virtual  	                  	            	

Return oModelStruct

//-------------------------------------------------------------------
/*{Protheus.doc} CreateViewStruct
Cria a estrutura da View

@author leandro.dourado
@since 21/08/2013
@version 12
*/
//-------------------------------------------------------------------
Static Function CreateViewStruct()
Local oViewStruct := FWFormViewStruct():New() // Estrutura de visualizacao
				
oViewStruct:AddField( 	"DLOG_LEVEL"		,; //[01] CIDFIELD - ID DO FIELD
						"01"				,; //[02] CORDEM - ORDEM DO CAMPO
						STR0021				,; //[03] CTITULO - TITULO DO CAMPO ### "Nivel"
						STR0021				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Nivel"
						{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
						"C"					,; //[06] CTYPE - TIPO
						"@!"				,; //[07] CPICTURE - PICTURE DO CAMPO
						Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
						""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
						.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
						Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
						Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
						Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
						Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPçãO DO COMBO
						Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
						.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO é VIRTUAL
						Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL

oViewStruct:AddField( 	"DLOG_TYPE"			,; //[01] CIDFIELD - ID DO FIELD
						"02"				,; //[02] CORDEM - ORDEM DO CAMPO
						STR0022				,; //[03] CTITULO - TITULO DO CAMPO ### "Tipo"
						STR0022				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Tipo"
						{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
						"C"					,; //[06] CTYPE - TIPO
						"@!"				,; //[07] CPICTURE - PICTURE DO CAMPO
						Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
						""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
						.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
						Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
						Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
						Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
						Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPçãO DO COMBO
						Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
						.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO é VIRTUAL
						Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL

oViewStruct:AddField( 	"DLOG_DATE"			,; //[01] CIDFIELD - ID DO FIELD
						"03"				,; //[02] CORDEM - ORDEM DO CAMPO
						STR0023				,; //[03] CTITULO - TITULO DO CAMPO ### "Data"
						STR0023				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Data"
						{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
						"D"					,; //[06] CTYPE - TIPO
						Nil					,; //[07] CPICTURE - PICTURE DO CAMPO
						Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
						""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
						.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
						Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
						Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
						Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
						Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPçãO DO COMBO
						Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
						.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO é VIRTUAL
						Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL

oViewStruct:AddField( 	"DLOG_HOUR"			,; //[01] CIDFIELD - ID DO FIELD
						"04"				,; //[02] CORDEM - ORDEM DO CAMPO
						STR0024				,; //[03] CTITULO - TITULO DO CAMPO ### "Hora"
						STR0024				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Hora"
						{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
						"C"					,; //[06] CTYPE - TIPO
						"@!"				,; //[07] CPICTURE - PICTURE DO CAMPO
						Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
						""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
						.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
						Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
						Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
						Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
						Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPçãO DO COMBO
						Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
						.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO é VIRTUAL
						Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL

oViewStruct:AddField( 	"DLOG_USER"			,; //[01] CIDFIELD - ID DO FIELD
						"05"				,; //[02] CORDEM - ORDEM DO CAMPO
						STR0026				,; //[03] CTITULO - TITULO DO CAMPO ### "Usuário"
						STR0026				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Usuário"
						{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
						"C"					,; //[06] CTYPE - TIPO
						Nil					,; //[07] CPICTURE - PICTURE DO CAMPO
						Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
						""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
						.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
						Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
						Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
						Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
						Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPçãO DO COMBO
						Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
						.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO é VIRTUAL
						Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL

oViewStruct:AddField( 	"DLOG_THRD"			,; //[01] CIDFIELD - ID DO FIELD
						"06"				,; //[02] CORDEM - ORDEM DO CAMPO
						"Thread"			,; //[03] CTITULO - TITULO DO CAMPO
						"Thread"			,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO
						{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
						"C"					,; //[06] CTYPE - TIPO
						"@!"				,; //[07] CPICTURE - PICTURE DO CAMPO
						Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
						""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
						.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
						Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
						Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
						Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
						Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPçãO DO COMBO
						Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
						.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO é VIRTUAL
						Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL

oViewStruct:AddField( 	"DLOG_MSG"			,; //[01] CIDFIELD - ID DO FIELD
						"07"				,; //[02] CORDEM - ORDEM DO CAMPO
						STR0025				,; //[03] CTITULO - TITULO DO CAMPO ### "Mensagem"
						STR0025				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Mensagem"
						{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
						"C"					,; //[06] CTYPE - TIPO
						"@!"				,; //[07] CPICTURE - PICTURE DO CAMPO
						Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
						""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
						.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
						Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
						Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
						Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
						Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPçãO DO COMBO
						Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
						.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO é VIRTUAL
						Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL

oViewStruct:AddField( 	"DLOG_TAGS"			,; //[01] CIDFIELD - ID DO FIELD
						"08"				,; //[02] CORDEM - ORDEM DO CAMPO
						STR0029				,; //[03] CTITULO - TITULO DO CAMPO ### "Tags"
						STR0029				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Tags"
						{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
						"C"					,; //[06] CTYPE - TIPO
						"@!"				,; //[07] CPICTURE - PICTURE DO CAMPO
						Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
						""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
						.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
						Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
						Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
						Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
						Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPçãO DO COMBO
						Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
						.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO é VIRTUAL
						Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL
						
oViewStruct:AddField( 	"DLOG_VARS"			,; //[01] CIDFIELD - ID DO FIELD
						"09"				,; //[02] CORDEM - ORDEM DO CAMPO
						STR0030				,; //[03] CTITULO - TITULO DO CAMPO ### "Variaveis"
						STR0030				,; //[04] CDESCRIC - ESCRICAO COMPLETA DO CAMPO ### "Variaveis"
						{}					,; //[05] AHELP - ARRAY COM O HELP DOS CAMPOS
						"C"					,; //[06] CTYPE - TIPO
						"@!"				,; //[07] CPICTURE - PICTURE DO CAMPO
						Nil					,; //[08] BPICTVAR - BLOCO DE PICTURE VAR
						""					,; //[09] CLOOKUP - CHAVE PARA SER USADO NO LOOKUP
						.T.					,; //[10] LCANCHANGE - LOGICO DIZENDO SE O CAMPO PODE SER ALTERADO
						Nil					,; //[11] CFOLDER - ID DA FOLDER ONDE O FIELD ESTA
						Nil					,; //[12] CGROUP - ID DO GROUP ONDE O FIELD ESTA
						Nil					,; //[13] ACOMBOVALUES - ARRAY COM OS VALORES DO COMBO
						Nil					,; //[14] NMAXLENCOMBO - TAMANHO MAXIMO DA MAIOR OPçãO DO COMBO
						Nil					,; //[15] CINIBROW - INICIALIZADOR DO BROWSE
						.F.					,; //[16] LVIRTUAL - INDICA SE O CAMPO é VIRTUAL
						Nil					)  //[17] CPICTVAR - PICTURE VARIAVEL												

Return oViewStruct

//-------------------------------------------------------------------
/*{Protheus.doc} GetTableFields
Monta a estrutura da tabela temporaria DLOG, para poder ser apresentado pelo Browse do Gerenciador de Log.

@return   aRet - Array com a estrutura de campos da tabela DLOG
@author   Varejo
@since    05/09/2013
@version  12.0
*/
//-------------------------------------------------------------------
Static Function GetTableFields()
Local aRet 			:= {}                                                    // Retorno (estrutura de campos da tabela DLOG)
Local oView 		:= ViewDef()                                             // Objeto de visualizacao
Local aFieldsView 	:= oView:GetModel("DLOGMASTER"):GetStruct():GetFields()  // Campos contidos na estrutura do View
Local nX			:= 1                                                     // Contador

For nX := 1 To Len( aFieldsView )
	If aFieldsView[nX,3] <> "DLOG_MARK" .AND. aFieldsView[nX,3] <> "DLOG_LEVEL" .AND. aFieldsView[nX,3] <> "DLOG_SECS"
		Aadd(aRet,{	aFieldsView[nX,1],; //Descrição do campo
					aFieldsView[nX,3],; //Nome do campo
					aFieldsView[nX,4],; //Tipo
					aFieldsView[nX,5],; //Tamanho
					aFieldsView[nX,6],; //Decimal
					""			   	 }) //Picture
	EndIf
Next nX

Return aRet

//-------------------------------------------------------------------
/*{Protheus.doc} LJLMLegenda
Monta a legenda dos registros apresentados no Browse.

@author Varejo
@since 05/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Function LJLMLegenda()
Local aCores	:= { 	;                       // Array com as cores da legenda
				    {"BR_BRANCO"   ,STR0005} ,; // 'INFORMACAO' 
					{"BR_MARROM"   ,STR0008} ,; // 'CONFIGURACAO'
				    {"BR_VERMELHO" ,STR0007} ,; // 'CRITICO'
					{"BR_AMARELO"  ,STR0006} ,; // 'ALERTA'
					{"BR_VERDE"    ,STR0003} }  // 'OK'

BrwLegenda(STR0020,STR0018,aCores )   // "Gerenciador de Logs" ### "Legenda"

Return(.T.)

//-------------------------------------------------------------------
/*{Protheus.doc} LoggerOut
Emite a mensagem via Log Manager, podendo gravar em um arquivo .DBF ou apenas exibi-la no console.

@param   cMessage - Mensagem
@param   nLevel   - Codigo numerico do Nivel da mensagem
@param   nType    - Codigo numerico do Tipo da mensagem
@param   uTags    - Tags da mensagem
@param   aVars    - Variaveis relaciondas
@author  Varejo
@since   13/09/2013
@version 12.0
*/
//-------------------------------------------------------------------
Function LoggerOut( cMessage, nLevel, nType , uTags , aVars )
Local aArea         := GetArea()
Local oLogMng 		:= Nil       // Objeto da classe LogManager
Local lToLog		:= .T.       // Verifica se sera feita gravacao do Log
Local aTags			:= {}        // Array com as tags
Local nCount 		:= 0         // Contador
Local aTemp			:= {}        // Array temporario
Local oLogLevels	:= Nil       // Objeto da Classe LogLevels
Local oLogTypes		:= Nil       // Objeto da Classe LogTypes
Local oLogUtils		:= Nil       // Objeto da Classe LogUtils
Local oLogRecord	:= Nil       // Objeto da Classe LogRecord
Local cUserId		:= ""        // ID do usuario
Local nSeconds		:= 0         // Quantidade de segundos passados desde a meia noite
Local nThread		:= 0         // Numero da thread
Local dDate			:= Nil       // Data da mensagem
Local cTime			:= Nil       // Hora da mensagem
Local oLogFilter	:= Nil       // Objeto da classe LogFilter

DEFAULT uTags := {}
DEFAULT aVars := {}

If Type("oLogManager") == "U"
	oLogMng := GetLogManager()
Else
	oLogMng := oLogManager
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o log está ativo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !oLogMng:oConfiguration:lActive
	RestArea( aArea )
	Return .F.
EndIf	

oLogLevels	:= LogLevels():New()
oLogTypes	:= LogTypes():New()
oLogUtils	:= LogUtils():New() 
oLogFilter	:= LogFilter():New( oLogMng:oConfiguration )
         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega as Tags desse registro de log.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(uTags) == "C"
	aTags := oLogUtils:StrToArray(uTags)
ElseIf ValType(uTags) == "A"
	aTags := uTags
EndIf		

If ValType(aVars) == "U"
	aVars := {}
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona Tags padrões.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Número do módulo
If Type("nModulo") <> "U"
	aTemp := RetModName(.T.)
	// Nome do módulo
	If Len(aTemp) > nModulo
		aAdd( aTags, aTemp[nModulo][2])
	EndIf
EndIf	
// Última função
If !Empty(ProcName(1))
	aAdd( aTags, ProcName(1))
EndIf
// Opção do menu
If !Empty(FunName())
	aAdd( aTags, FunName())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega as informações adicionais.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dDate		:= Date()
cTime		:= Time()
If Type("__cUserId") <> "U"
	cUserID	:= __cUserId
EndIf
nThread		:= ThreadID()
nSeconds	:= Round(Seconds(),2)

If lToLog
	oLogRecord := LogRecord():New( aTags, nLevel, nType, cMessage, aVars, dDate, cTime, cUserID, nThread, nSeconds )
	lToLog := oLogFilter:Filter( oLogRecord )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³Faz o log.³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
If lToLog		
	If ValType(oLogMng:oConfiguration:aoOutInstance) == "A"
		For nCount := 1 TO Len(oLogMng:oConfiguration:aoOutInstance)				 
			oLogMng:oConfiguration:aoOutInstance[nCount]:Log( oLogRecord )
		Next
	EndIf
	
	If oLogMng:lAccumulating
		For nCount := 1 To Len(oLogMng:aoAccumulators)
			oLogMng:aoAccumulators[nCount]:Log( oLogRecord )
		Next		
	EndIf
EndIf

RestArea( aArea ) 

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LMDifference
Calcula a diferenca entre 2 ou mais registros do log

@author Varejo
@since 18/08/2011
@version 1.0
*/
//-------------------------------------------------------------------
Function LMDifference()
Local aArea  := GetArea()            // Guarda a area corrente
Local cMarca := oMarkBrowse:Mark()   // Marca da FwMarkBrowse
Local nSec1  := 0                    // Segundos (Utilizados no calculo de diferenca de tempo)
Local nSec2  := 0                    // Segundos (Utilizados no calculo de diferenca de tempo)
Local nCont  := 0                    // Contador
Local nVoltas:= 0                    // Numero de voltas
Local cText  := ""                   // Texto apresentado

DLOG->(DbGoTop())
While !DLOG->( EOF() )
	If oMarkBrowse:IsMark(cMarca)
		nCont++
		
		If nCont > 2
			nSec1 := nSec2
			nCont := 2
		EndIf
		
		If nCont == 1
			nSec1 := DLOG->DLOG_SECS
		ElseIf nCont == 2
			nSec2 := DLOG->DLOG_SECS
			nVoltas++
			cText += AllTrim(Str(nVoltas))+STR0032 + AllTrim(Str(Val(nSec2)-Val(nSec1))) + STR0033+CRLF // "ª Volta: " ### " segundos"
		EndIf
		
	EndIf
	DLOG->(DbSkip())
End

If nCont < 2
	MsgAlert(STR0034) // "Ao menos 2 registros devem ser marcados."
Else
	MsgInfo(cText,STR0035) // "Diferença entre os registros"
EndIf

RestArea(aArea)

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LMImport
Importa arquivo codebase para carregar no Browse do Log Manager.

@author Varejo
@since 18/08/2011
@version 1.0
*/
//-------------------------------------------------------------------
Function LMImport()
Local cDBFFile := cGetFile(STR0036, STR0037, 1,,.F.,GETF_ONLYSERVER) // "Arquivo DBF (*.DBF)|*.DBF|Arquivo Ctree (*.DTC)|*.DTC|" ### "Selecione o arquivo"

If !Empty(cDBFFile)
	LMChgFile( cDBFFile )
EndIf

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LMRefresh
Permite configurar o periodo (em segundos) de atualizacao do Browse.

@author Varejo
@since 18/08/2011
@version 1.0
*/
//-------------------------------------------------------------------
Function LMRefresh()
Local oDlg       := Nil    // Dialog da tela
Local oPanel     := Nil    // Objeto panel que sera inserido na Dialog
Local oBtnOk     := Nil    // Objeto do botao Ok
Local oBtnCancel := Nil    // Objeto do botao Cancelar
Local oSpin      := Nil    // Objeto TSpin para escolha do intervalo de atualizacao
Local lRet       := .T.    // Retorno da tela ( Se selecionado Ok ou Cancelar )
Local nInterval  := 0      // Intervalo em milissegundos

DEFINE DIALOG oDlg TITLE STR0020 FROM 0,0 TO 100,240 PIXEL // "Gerenciador de Logs"
	
oPanel:= TPanel():New(0,0,"",oDlg,,,,,,0,0)
oPanel:Align:= CONTROL_ALIGN_ALLCLIENT	

TSay():New(05,05,{|| STR0038 },oPanel,,,,,,.T.,,) // "Intervalo de atualização (segundos):"
oSpin := TSpinBox():New( 04,95,oPanel,{|oSpin| nInterval := oSpin},20,10,STR0039,) // "Segundos de intervalo"
oBtnOk    := TButton():New( 30, 30,STR0040,oPanel,{||lRet:=.T.,oDlg:End()},30,11,,,.F.,.T.,.F.,,.F.,,,.F. ) // "OK"
oBtnCancel:= TButton():New( 30, 70,STR0041, oPanel,{||lRet:=.F.,oDlg:End()},30,11,,,.F.,.T.,.F.,,.F.,,,.F.) // "Cancelar"					

ACTIVATE DIALOG oDlg CENTER

If lRet
	oTimer := TTimer():New(nInterval*1000, {|| oMarkBrowse:Refresh()  }, oMarkBrowse:GetOwner() )
	oTimer:Activate()
EndIf

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LMNoRefresh
Para a atualizacao da tela.

@author Varejo
@since 18/08/2011
@version 1.0
*/
//-------------------------------------------------------------------
Function LMNoRefresh()

If ValType(oTimer) == "O"
	oTimer:Deactivate()
EndIf

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LMChgFile
Permite configurar o periodo (em segundos) de atualizacao do Browse.

@author Varejo
@since 18/08/2011
@version 1.0
*/
//-------------------------------------------------------------------
Function LMChgFile( cFile )
DEFAULT cFile := ""    // Arquivo de registro de log

If !Empty(cFile)
	DLOG->(DbCloseArea())
	DbUseArea(.T.,__LOCALDRIVER,cFile,"DLOG",.T.,.F.)
	oMarkBrowse:Refresh()
EndIf

Return

//-------------------------------------------------------------------
/*{Protheus.doc} LMRefresh
Permite configurar o periodo (em segundos) de atualizacao do Browse.

@author Varejo
@since 18/08/2011
@version 1.0
*/
//-------------------------------------------------------------------
Function LMNewFile()
Local oDlg       := Nil        // Dialog da tela
Local oPanel     := Nil        // Objeto panel que sera inserido na Dialog
Local oBtnOk     := Nil        // Objeto do botao Ok
Local oBtnCancel := Nil        // Objeto do botao Cancelar
Local oGet       := Nil        // Objeto do get do caminho do arquivo que sera criado
Local cGet       := Space(20)  // Variavel que guarda o caminho do arquivo que sera criado
Local lRet       := .T.        // Retorno da tela


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o log está ativo.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetPvProfString("LOGMANAGER", "ACTIVE", "0", GetAdv97()) <> "1"  //Diferente de True ou 1
	MsgAlert(STR0042) //"Para criar novo arquivo, o checkbox Ativo (na pasta Configurações) deverá estar marcado."
	Return .F.
EndIf	

DEFINE DIALOG oDlg TITLE STR0020 FROM 0,0 TO 150,250 PIXEL // "Gerenciador de Logs"
	
oPanel:= TPanel():New(0,0,"",oDlg,,,,,,0,0)
oPanel:Align:= CONTROL_ALIGN_ALLCLIENT	

TSay():New(05,05,{|| STR0031 },oPanel,,,,,,.T.,,) // "Digite o nome do novo arquivo (sem extensao):"
oGet      := TGet():New( 20, 05, {|u| If(PCount()>0,cGet:=u,cGet)}, oPanel, 80, 10, "@!",,,,,,,.T.,,,,,,,,,,/*[ cReadVar]*/ )
oBtnOk    := TButton():New( 45, 30,STR0040,oPanel,{||lRet:=.T.,oDlg:End()},30,11,,,.F.,.T.,.F.,,.F.,,,.F. ) // "OK"
oBtnCancel:= TButton():New( 45, 70,STR0041, oPanel,{||lRet:=.F.,oDlg:End()},30,11,,,.F.,.T.,.F.,,.F.,,,.F. ) // "Cancelar"					

ACTIVATE DIALOG oDlg CENTER

If lRet .AND. !Empty( cGet )
	cGet := AllTrim( cGet )
	WritePProString( "LOGMANAGER", "PATH", cGet+GetDBExtension(), GetAdv97() )
	DLOG->(DbCloseArea())
	oLogManager := Nil
	GetLogManager()
	LoggerOut( STR0001, LMALERT, LMTECH ) // "Log inicializado"
	DbUseArea( .T.,__LOCALDRIVER,cGet+GetDBExtension(),"DLOG",.T.,.F. )
	oMarkBrowse:Refresh()
EndIf

Return
