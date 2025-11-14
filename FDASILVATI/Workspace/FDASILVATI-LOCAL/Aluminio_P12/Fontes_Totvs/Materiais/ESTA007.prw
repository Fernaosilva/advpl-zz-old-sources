#INCLUDE 'Protheus.ch'
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ESTA001.CH"

//Situacoes do Inventário
#DEFINE DEF_SELAB "00" //-- Elaboração
#DEFINE DEF_SDEIT "01" //-- Em Definição de Itens
#DEFINE DEF_DECON "02" //-- Em Definição de Contagens
#DEFINE DEF_SEXEC "03" //-- Execução
#DEFINE DEF_SAPUR "04" //-- Em Apuração
#DEFINE DEF_SFINA "05" //-- Finalizado
#DEFINE DEF_SVIGE "06" //-- Cancelado

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTA007()
Inventário

@author Leonardo Quintania
@since  25/02/2016
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function ESTA007()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo
@author Leonardo Quintania
@since  25/02/2016
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruXXX  := NIL
Local oStruIN301:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ID|IN3_TIPCOD|IN3_TIPDES"									})	// Filtrar Tipo
Local oStruIN302:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ID|IN3_GRUCOD|IN3_GRUDES|IN3_GRUPRO|IN3_GRUSTA"			})	// Filtrar Grupos
Local oStruIN303:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ID|IN3_CATCOD|IN3_CATSUP|IN3_CATDES"						})	// Filtrar Categoria
Local oStruIN304:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ID|IN3_MIXPRD|IN3_MIXDES"									})	// Filtrar MIX
Local oStruIN305:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ID|IN3_ARMCOD|IN3_ARMDES|IN3_ARMTIP"						})	// Filtrar Armazens
Local oStruIN306:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ID|IN3_ENDCOD|IN3_ENDDES"									})	// Filtrar Endereços
Local oStruIN307:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ID|IN3_ESTCOD|IN3_ESTDES|IN3_ESTTIP"						})	// Filtrar Estruturas
Local oStruIN308:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ID|IN3_FORCOD|IN3_FORMUL"									})	// Filtrar Formulas
Local oModel	  := Nil 
Local nId       := A007IdAtu() + 1 //-- Traz Id atual que soma + 1 para controle de transação
Local lInclui	  := IsInCallStack("A007Inc")

oStruXXX := FWFormModelStruct():New()
oStruXXX:AddTable("   ",{" "}," ")
oStruXXX:AddField( ;                                                  
                        AllTrim('') , ; 			// [01] C Titulo do campo
                        AllTrim('') , ; 			// [02] C ToolTip do campo
                        'XXX_X' , ;               // [03] C identificador (ID) do Field
                        'C' , ;                     // [04] C Tipo do campo
                        1 , ;                      // [05] N Tamanho do campo
                        0 , ;                       // [06] N Decimal do campo
                        NIL , ;                     // [07] B Code-block de validação do campo
                        NIL , ;                     // [08] B Code-block de validação When do campo
                        NIL , ;                     // [09] A Lista de valores permitido do campo
                        NIL , ;                     // [10] L Indica se o campo tem preenchimento obrigatório
                        Nil , ;  					// [11] B Code-block de inicializacao do campo
                        NIL , ;                     // [12] L Indica se trata de um campo chave
                        NIL , ;                     // [13] L Indica se o campo pode receber valor em uma operação de update.
                        .T. )                       // [14] L Indica se o campo é virtual

//-- Cria a estrutura basica
oModel := MPFormModel():New('ESTA007', /* bPreValidacao*/,{ |oModel| A007TudoOk( oModel ) }/*bPosValidacao*/,/*bCommit*/, /*bCancel*/ )

//--	Adiciona o componente de formulario no model 
oModel:AddFields( 'XXXMASTER', /*cOwner*/  , oStruXXX)

//-- Adiciona Grids e outros Fields Filhos
oModel:AddGrid( 'IN3DETAIL01', 'XXXMASTER', oStruIN301) // Tipo
oModel:AddGrid( 'IN3DETAIL02', 'XXXMASTER', oStruIN302) // Grupo
oModel:AddGrid( 'IN3DETAIL03', 'XXXMASTER', oStruIN303) // Categoria
oModel:AddGrid( 'IN3DETAIL04', 'XXXMASTER', oStruIN304) // Mix
oModel:AddGrid( 'IN3DETAIL05', 'XXXMASTER', oStruIN305) // Armazém
oModel:AddGrid( 'IN3DETAIL06', 'XXXMASTER', oStruIN306) // Endereço
oModel:AddGrid( 'IN3DETAIL07', 'XXXMASTER', oStruIN307) // Estrutura
oModel:AddGrid( 'IN3DETAIL08', 'XXXMASTER', oStruIN308,{ |oModel, nLine, cAction, cField| A001IN08pv(oModel, nLine, cAction, cField)}/*Pré-validação*/,/*Pos-validação*/ ) // Filtrar Formula 

If lInclui
	oModel:SetRelation('IN3DETAIL01', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"01"'},{'IN3_ID',""+Str(nId)+""}},IN3->(IndexKey(1)))
	oModel:SetRelation('IN3DETAIL02', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"02"'},{'IN3_ID',""+Str(nId)+""}},IN3->(IndexKey(2)))
	oModel:SetRelation('IN3DETAIL03', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"03"'},{'IN3_ID',""+Str(nId)+""}},IN3->(IndexKey(3)))
	oModel:SetRelation('IN3DETAIL04', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"04"'},{'IN3_ID',""+Str(nId)+""}},IN3->(IndexKey(4)))
	oModel:SetRelation('IN3DETAIL05', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"05"'},{'IN3_ID',""+Str(nId)+""}},IN3->(IndexKey(5)))
	oModel:SetRelation('IN3DETAIL06', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"06"'},{'IN3_ID',""+Str(nId)+""}},IN3->(IndexKey(6)))
	oModel:SetRelation('IN3DETAIL07', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"07"'},{'IN3_ID',""+Str(nId)+""}},IN3->(IndexKey(7)))
	oModel:SetRelation('IN3DETAIL08', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"08"'},{'IN3_ID',""+Str(nId)+""}},IN3->(IndexKey(8)))
Else
	oModel:SetRelation('IN3DETAIL01', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"01"'}},IN3->(IndexKey(1)))
	oModel:SetRelation('IN3DETAIL02', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"02"'}},IN3->(IndexKey(2)))
	oModel:SetRelation('IN3DETAIL03', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"03"'}},IN3->(IndexKey(3)))
	oModel:SetRelation('IN3DETAIL04', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"04"'}},IN3->(IndexKey(4)))
	oModel:SetRelation('IN3DETAIL05', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"05"'}},IN3->(IndexKey(5)))
	oModel:SetRelation('IN3DETAIL06', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"06"'}},IN3->(IndexKey(6)))
	oModel:SetRelation('IN3DETAIL07', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"07"'}},IN3->(IndexKey(7)))
	oModel:SetRelation('IN3DETAIL08', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO',"'"+INF->INF_CPLANO+"'"},{'IN3_TIPOFL','"08"'}},IN3->(IndexKey(8)))
EndIf

//-- Configura o model
oModel:SetPrimaryKey( {} )

oModel:SetDescription(STR0013) //"Plano de Inventario"

oModel:GetModel( 'XXXMASTER' ):SetDescription(STR0014)

oModel:GetModel('IN3DETAIL01'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL02'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL03'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL04'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL05'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL06'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL07'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL08'):SetOptional(.T.)

oModel:GetModel('IN3DETAIL01'):SetUniqueLine({"IN3_TIPCOD"})
oModel:GetModel('IN3DETAIL02'):SetUniqueLine({"IN3_GRUCOD"})
oModel:GetModel('IN3DETAIL03'):SetUniqueLine({"IN3_CATCOD"})
oModel:GetModel('IN3DETAIL04'):SetUniqueLine({"IN3_MIXPRD"})
oModel:GetModel('IN3DETAIL05'):SetUniqueLine({"IN3_ARMCOD"})
oModel:GetModel('IN3DETAIL06'):SetUniqueLine({"IN3_ENDCOD"})
oModel:GetModel('IN3DETAIL07'):SetUniqueLine({"IN3_ESTCOD"})
oModel:GetModel('IN3DETAIL08'):SetUniqueLine({"IN3_FORCOD"})

oModel:SetActivate({|oModel| A007Active(oModel )})

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definicao da View
@author Leonardo Quintania
@since  25/02/2016
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel     := FWLoadModel( 'ESTA007' )

Local oStruIN301 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_TIPCOD|IN3_TIPDES"									               })	// Filtrar Tipo
Local oStruIN302 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_GRUCOD|IN3_GRUDES|IN3_GRUPRO|IN3_GRUSTA"		                	})	// Filtrar Grupos
Local oStruIN303 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_CATCOD|IN3_CATSUP|IN3_CATDES"				                		})	// Filtrar Categoria
Local oStruIN304 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_MIXPRD|IN3_MIXDES"						                  		  	})	// Filtrar MIX	
Local oStruIN305 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ARMCOD|IN3_ARMDES|IN3_ARMTIP"			                			})	// Filtrar Armazens
Local oStruIN306 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ENDCOD|IN3_ENDDES"				            				})	// Filtrar Endereços
Local oStruIN307 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ESTCOD|IN3_ESTDES|IN3_ESTTIP"				            				})	// Filtrar Estruturas
Local oStruIN308 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_FORCOD|IN3_FORMUL"							            				})	// Filtrar Formulas
Local oView		:= Nil

Local cFolder		:= ""

oView := FWFormView():New()

//-- Verifica parametros e tabelas pra visualização das folders
cFolder:= ESTXVISFLD()

//-- Associa o View ao Model
oView:SetModel( oModel )

//--Insere os Gris na View

oView:AddGrid( 'VIEW_IN301', oStruIN301, 'IN3DETAIL01')
oView:AddGrid( 'VIEW_IN302', oStruIN302, 'IN3DETAIL02')
oView:AddGrid( 'VIEW_IN303', oStruIN303, 'IN3DETAIL03')

If "1" $ cFolder 
	oView:AddGrid( 'VIEW_IN304', oStruIN304, 'IN3DETAIL04')
Endif	

oView:AddGrid( 'VIEW_IN305', oStruIN305, 'IN3DETAIL05')

If	"2" $ cFolder 
	oView:AddGrid( 'VIEW_IN306', oStruIN306, 'IN3DETAIL06')
EndIf

If	"3" $ cFolder 
	oView:AddGrid( 'VIEW_IN307', oStruIN307, 'IN3DETAIL07')
Endif
	
oView:AddGrid( 'VIEW_IN308', oStruIN308, 'IN3DETAIL08')

//-- Cria os Box's
oView:CreateHorizontalBox( 'FOLDER' ,100)

//-- Cria a pasta e planilhas da Manutencao de Contratos
oView:CreateFolder('FLDTP01','FOLDER')

//--Aba Filtrar Tipos
oView:AddSheet('FLDTP01','GRDTP04',STR0016) //Filtrar Tipos													
oView:CreateHorizontalBox('Filtrar Tipos'			,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP04')	

//--Aba Filtrar Grupos
oView:AddSheet('FLDTP01','GRDTP05',STR0017) //Filtrar Grupos													
oView:CreateHorizontalBox('Filtrar Grupos'		,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP05')	

//--Aba Filtrar Categorias
oView:AddSheet('FLDTP01','GRDTP06',STR0018) //Filtrar Categorias													
oView:CreateHorizontalBox('Filtrar Categorias'	,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP06')	

//--Aba Filtrar MIX
If "1" $ cFolder 
	oView:AddSheet('FLDTP01','GRDTP07',STR0019) //Filtrar MIX													
	oView:CreateHorizontalBox('Filtrar MIX'		,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP07')	
Endif

//--Aba Filtrar Armazens
oView:AddSheet('FLDTP01','GRDTP08',STR0020)	//Filtrar Armazém												
oView:CreateHorizontalBox('Filtro Armazen'		,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP08')	

	//--Aba Filtrar Endereços	
If "2" $ cFolder 
	oView:AddSheet('FLDTP01','GRDTP09',STR0021)	//Filtrar Endereços												
	oView:CreateHorizontalBox('Filtro Endereços'	,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP09')	
EndIf

//--Aba Filtrar Estruturas
If "3" $ cFolder 
	oView:AddSheet('FLDTP01','GRDTP10',STR0022) //Filtar Estruturas												
	oView:CreateHorizontalBox('Filtro Estruturas'	,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP10')
Endif	

//--Aba Filtrar Formula
oView:AddSheet('FLDTP01','GRDTP11',STR0023) //Fórmulas													
oView:CreateHorizontalBox('Filtro Formula'		,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP11')	

//-- Associa os componentes Corpo
oView:SetOwnerView( 'VIEW_IN301', 'Filtrar Tipos'		)
oView:SetOwnerView( 'VIEW_IN302', 'Filtrar Grupos'		)
oView:SetOwnerView( 'VIEW_IN303', 'Filtrar Categorias'	)

If "1" $ cFolder 
	oView:SetOwnerView( 'VIEW_IN304', 'Filtrar MIX'		)
Endif

oView:SetOwnerView( 'VIEW_IN305', 'Filtro Armazen'		)

If "2" $ cFolder 
	oView:SetOwnerView( 'VIEW_IN306', 'Filtro Endereços'	)
EndIf

If "3" $ cFolder 
	oView:SetOwnerView( 'VIEW_IN307', 'Filtro Estruturas')
Endif
	
oView:SetOwnerView( 'VIEW_IN308', 'Filtro Formula'		)

oView:AddIncrementField('VIEW_IN308' , 'IN3_FORCOD' 		)

oView:addUserButton("Formula","Formula",{||A001Filtro()})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu
@author Bruno.Schmidt
@since  18/08/2015
@version 1.0
@return aRotina
/*/
//-------------------------------------------------------------------	
Static Function MenuDef()

Local aRotina := {}


ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.ESTA001'	OPERATION MODEL_OPERATION_VIEW 		ACCESS 0	//"Visualizar"


Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} A007Active
Função de commit

@author Leonardo Quintania
@since  29/10/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Static Function A007Active( oModel )
Local lRet 	:= .T.

oModel:GetModel("XXXMASTER"):LoadValue("XXX_X","X")

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A007IdAtu
Traz o ID atual da tabela IN3 para controle de transação manual

@author Leonardo Quintania
@since  29/10/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function A007IdAtu(cPlano)
Local cAliasIN3	:= GetNextAlias()
Local nID		 	:= ""

Default cPlano := INF->INF_CPLANO

BeginSQL Alias cAliasIN3

	SELECT MAX(IN3_ID) ID 
	FROM %Table:IN3% IN3 
	WHERE IN3_FILIAL = %xFilial:IN3% 
		AND IN3_CPLANO = %Exp:cPlano%
		AND IN3.%NotDel%
	GROUP BY IN3_TIPOFL 

EndSQL

nId:= (cAliasIN3)->ID

Return nId

//-------------------------------------------------------------------
/*/{Protheus.doc} A007TudoOk
Função de validação

@author Leonardo Quintania
@since  29/10/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function A007TudoOk(oModel)
Local oModel01 := oModel:GetModel('IN3DETAIL01')
Local oModel02 := oModel:GetModel('IN3DETAIL02')
Local oModel03 := oModel:GetModel('IN3DETAIL03')
Local oModel04 := oModel:GetModel('IN3DETAIL04')
Local oModel05 := oModel:GetModel('IN3DETAIL05')
Local oModel06 := oModel:GetModel('IN3DETAIL06')
Local oModel07 := oModel:GetModel('IN3DETAIL07')
Local oModel08 := oModel:GetModel('IN3DETAIL08')
Local lRet		 := .F.

If !oModel01:IsEmpty()  .Or. !oModel02:IsEmpty() .Or. !oModel03:IsEmpty() ;
		.Or. !oModel04:IsEmpty() .Or. !oModel05:IsEmpty() .Or. !oModel06:IsEmpty()  ;
		.Or. !oModel07:IsEmpty() .Or. !oModel08:IsEmpty() 
	lRet:= .T.
Else
	Help( ,, 'A007TudoOk',, "É necessario que sejá informado ao menos um filtro para seleção dos produtos" , 1, 0 )
EndIf

Return lRet