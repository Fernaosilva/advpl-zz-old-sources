#INCLUDE 'Protheus.ch'
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ESTA001.CH"
#INCLUDE "ESTXDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTA001()
Inventário

@author Bruno.Schmidt
@since  18/08/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTA001()

Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('INF')
oBrowse:SetDescription(STR0027) //Inventário

//Legendas

oBrowse:AddLegend("INF->INF_SITUAC == '00' "	,"WHITE"	,STR0001)	// "Em Elaboração"
oBrowse:AddLegend("INF->INF_SITUAC == '01' "	,"VIOLET"	,STR0044)	// "Em Definição de Itens"
oBrowse:AddLegend("INF->INF_SITUAC == '02' "	,"BLUE"	,STR0004)	// "Em Definição de Contagens"
oBrowse:AddLegend("INF->INF_SITUAC == '03' "	,"GREEN"	,STR0002)	// "Execução"
oBrowse:AddLegend("INF->INF_SITUAC == '04' "	,"YELLOW"	,STR0003)	// "Em Apuração"
oBrowse:AddLegend("INF->INF_SITUAC == '05' "	,"RED"		,STR0005)	// "Finalizado"
oBrowse:AddLegend("INF->INF_SITUAC == '06' "	,"BLACK"	,STR0006)	// "Cancelado"

AjustaSX2()

oBrowse:Activate()

Return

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
Local aRotina 	:= {}
Local aRotVision	:= {}
Local aRotExec	:= {}  
Local oInvent 	:= InventoryVision():New()
Local aVisions	:= oInvent:GetVisions()

Local nX			:= 0

For nX:=1 To Len(aVisions)
	aAdd(aRotVision, {aVisions[nX,2],"A001Gestao('"+aVisions[nX,1]+"')", 0, MODEL_OPERATION_UPDATE})
Next nX

aAdd(aRotExec,{"Iniciar Contagem","A03IniCont()", 0, MODEL_OPERATION_INSERT})
aAdd(aRotExec,{"Lançar Contagens","A03LanCont()"	, 0, MODEL_OPERATION_INSERT})

ADD OPTION aRotina Title STR0008 Action "VIEWDEF.ESTA001"	OPERATION MODEL_OPERATION_INSERT 	ACCESS 0	//"Incluir"
ADD OPTION aRotina Title STR0007 Action "VIEWDEF.ESTA001"	OPERATION MODEL_OPERATION_VIEW 		ACCESS 0	//"Visualizar"
ADD OPTION aRotina Title STR0030 Action "A001Alt()"			OPERATION MODEL_OPERATION_UPDATE 	ACCESS 0 	//'Alterar'
ADD OPTION aRotina Title STR0009 Action "A001Sit()"			OPERATION MODEL_OPERATION_UPDATE 	ACCESS 0	//"Situação"
ADD OPTION aRotina Title STR0010 Action aRotVision			OPERATION MODEL_OPERATION_UPDATE 	ACCESS 0	//"Gestão Analítica"
ADD OPTION aRotina Title "Execução" Action aRotExec			OPERATION MODEL_OPERATION_UPDATE 	ACCESS 0	//"Gestão Analítica"
ADD OPTION aRotina Title STR0011 Action 'A006CompAj'		OPERATION MODEL_OPERATION_UPDATE 	ACCESS 0	//"Compensação e Ajustes"
ADD OPTION aRotina Title STR0012 Action 'A001EQPAD()'		OPERATION MODEL_OPERATION_INSERT 	ACCESS 0  	//"Equipe Padrão"
ADD OPTION aRotina TITLE STR0026 ACTION "VIEWDEF.ESTA001"	OPERATION MODEL_OPERATION_DELETE	ACCESS 3

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo
@author Bruno.Schmidt
@since  18/08/2015
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruINF	:= FWFormStruct( 1, 'INF' )

Local oStruIN1	:= FWFormStruct( 1, 'IN1' )	// Plano

Local oStruIN501	:= FWFormStruct( 1, 'IN5' ,{|cCampo| AllTrim(cCampo) $ "IN5_CODUSU|IN5_DESCRI|IN5_LOCAIS|IN5_ESTRUT|IN5_ENDERE"	})	// Operador																				// Equipe
Local oStruIN502	:= FWFormStruct( 1, 'IN5' ,{|cCampo| AllTrim(cCampo) $ "IN5_CODUSU|IN5_DESCRI"										})	// Supervisor
Local oStruING01	:= FWFormStruct( 1, 'ING' ,{|cCampo| AllTrim(cCampo) $ "ING_CODCFG|ING_SEQUEN|ING_POSIC|ING_PLANO"				})	// Endereços WMS do Operador

Local oStruIN301	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_TIPCOD|IN3_TIPDES"									})	// Filtrar Tipo
Local oStruIN302	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_GRUCOD|IN3_GRUDES|IN3_GRUPRO|IN3_GRUSTA"			})	// Filtrar Grupos
Local oStruIN303	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_CATCOD|IN3_CATSUP|IN3_CATDES"						})	// Filtrar Categoria
Local oStruIN304	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_MIXPRD|IN3_MIXDES"									})	// Filtrar MIX
Local oStruIN305	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ARMCOD|IN3_ARMDES|IN3_ARMTIP"						})	// Filtrar Armazens

Local oStruIN306	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ENDCOD|IN3_ENDDES"									})	// Filtrar Endereços
Local oStruIN307	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_CODCFG|IN3_SEQUEN|IN3_FILTRO"						})	// Filtrar Estruturas

Local oStruIN308	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_FORCOD|IN3_FORMUL"									})	// Filtrar Formulas

Local oModel		:= Nil 
		
//-- Cria a estrutura basica
oModel := MPFormModel():New('ESTA001', /* bPreValidacao*/,{ |oModel| A001Lpos( oModel ) }/*bPosValidacao*/, { |oModel| A001Commit( oModel ) }/*bCommit*/, /*bCancel*/ )

//--	Adiciona o componente de formulario no model 
oModel:AddFields( 'INFMASTER', /*cOwner*/  , oStruINF) // Inventário
oModel:AddFields( 'IN1DETAIL', 'INFMASTER'  , oStruIN1) // Plano


//-- Adiciona Grids e outros Fields Filhos
oModel:AddGrid( 'IN5DETAIL01', 'IN1DETAIL', oStruIN501) // Operador
oModel:AddGrid( 'INGDETAIL01', 'IN5DETAIL01', oStruING01) // Endereços WMS do Operador
oModel:AddGrid( 'IN5DETAIL02', 'IN1DETAIL', oStruIN502) // Supervisor

oModel:AddGrid( 'IN3DETAIL01', 'IN1DETAIL', oStruIN301) // Tipo
oModel:AddGrid( 'IN3DETAIL02', 'IN1DETAIL', oStruIN302) // Grupo
oModel:AddGrid( 'IN3DETAIL03', 'IN1DETAIL', oStruIN303) // Categoria
oModel:AddGrid( 'IN3DETAIL04', 'IN1DETAIL', oStruIN304) // Mix
oModel:AddGrid( 'IN3DETAIL05', 'IN1DETAIL', oStruIN305) // Armazém
oModel:AddGrid( 'IN3DETAIL06', 'IN1DETAIL', oStruIN306) // Endereço
oModel:AddGrid( 'IN3DETAIL07', 'IN1DETAIL', oStruIN307) // Estrutura
oModel:AddGrid( 'IN3DETAIL08', 'IN1DETAIL', oStruIN308,{ |oModel, nLine, cAction, cField| A001IN08pv(oModel, nLine, cAction, cField)}/*Pré-validação*/,/*Pos-validação*/ ) // Filtrar Formula 

//-- Seta relacao entre os grids
oModel:SetRelation('IN1DETAIL',   {{'IN1_FILIAL','xFilial("IN1")'},{'IN1_CPLANO','INF_CPLANO'}},IN1->(IndexKey(2)))

oModel:SetRelation('IN5DETAIL01', {{'IN5_FILIAL','xFilial("IN5")'},{'IN5_CODINV','INF_CODINV'},{'IN5_CPLANO','IN1_CPLANO'},{'IN5_TIPOEQ','"01"'},{'IN5_DTREFE','INF_DTREFE'}},IN5->(IndexKey(1)))
oModel:SetRelation('IN5DETAIL02', {{'IN5_FILIAL','xFilial("IN5")'},{'IN5_CODINV','INF_CODINV'},{'IN5_CPLANO','IN1_CPLANO'},{'IN5_TIPOEQ','"02"'},{'IN5_DTREFE','INF_DTREFE'}},IN5->(IndexKey(1)))
oModel:SetRelation('INGDETAIL01', {{'ING_FILIAL','xFilial("IN5")'}	,{'ING_CODINV','INF_CODINV'},{'ING_DTREFE','INF_DTREFE'},{'ING_TIPOEQ','"01"'},{'ING_CODUSU','IN5_CODUSU'}},ING->( IndexKey(1)))

oModel:SetRelation('IN3DETAIL01', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO','IN1_CPLANO'},{'IN3_TIPOFL','"01"'}},IN3->(IndexKey(1)))
oModel:SetRelation('IN3DETAIL02', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO','IN1_CPLANO'},{'IN3_TIPOFL','"02"'}},IN3->(IndexKey(2)))
oModel:SetRelation('IN3DETAIL03', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO','IN1_CPLANO'},{'IN3_TIPOFL','"03"'}},IN3->(IndexKey(3)))
oModel:SetRelation('IN3DETAIL04', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO','IN1_CPLANO'},{'IN3_TIPOFL','"04"'}},IN3->(IndexKey(4)))
oModel:SetRelation('IN3DETAIL05', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO','IN1_CPLANO'},{'IN3_TIPOFL','"05"'}},IN3->(IndexKey(5)))
oModel:SetRelation('IN3DETAIL06', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO','IN1_CPLANO'},{'IN3_TIPOFL','"06"'}},IN3->(IndexKey(6)))
oModel:SetRelation('IN3DETAIL07', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO','IN1_CPLANO'},{'IN3_TIPOFL','"07"'}},IN3->(IndexKey(7)))
oModel:SetRelation('IN3DETAIL08', {{'IN3_FILIAL','xFilial("IN3")'},{'IN3_CPLANO','IN1_CPLANO'},{'IN3_TIPOFL','"08"'}},IN3->(IndexKey(8)))

//-- Configura o model
oModel:SetPrimaryKey( {} )

oModel:SetDescription(STR0013) //"Plano de Inventario"

oModel:GetModel( 'INFMASTER' ):SetDescription(STR0014) //"Equipe"

oModel:GetModel( 'IN1DETAIL' ):SetDescription("Plano")

oModel:GetModel('IN5DETAIL01'):SetOptional(.T.)
oModel:GetModel('IN5DETAIL02'):SetOptional(.T.)
oModel:GetModel('INGDETAIL01'):SetOptional(.T.)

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
oModel:GetModel('IN3DETAIL07'):SetUniqueLine({"IN3_CODCFG","IN3_SEQUEN"})
oModel:GetModel('IN3DETAIL08'):SetUniqueLine({"IN3_FORCOD"})

oModel:SetVldActivate({|oModel| A001VldAct(oModel)})
oModel:SetActivate({|oModel| A001Active(oModel )})

Return oModel

//--------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definicao da View
@author Bruno.Schmidt
@since 26/05/2015
@version 1.0
@return oView
/*/
//--------------------------------------------------------------------
Static Function ViewDef()

Local oModel     := FWLoadModel( 'ESTA001' )

Local oStruINF	:= FWFormStruct( 2, 'INF' ,{|cCampo|	!AllTrim(cCampo) $ "INF_SITUAC|INF_CPLANO"	}) 

Local oStruIN1	:= FWFormStruct( 2, 'IN1' ,{|cCampo|	!AllTrim(cCampo) $ "IN1_PRODMV|IN1_PRODTP|IN1_CUSMED|IN1_CUSUNI|IN1_ENDDOC|IN1_SITUAC|IN1_DTREFE"	})
Local oStruIN101	:= FWFormStruct( 2, 'IN1' ,{|cCampo|	 AllTrim(cCampo) $ "IN1_PRODMV|IN1_PRODTP|IN1_CUSMED|IN1_CUSUNI|IN1_ENDDOC"				})

Local oStruIN501 := FWFormStruct( 2, 'IN5' ,{|cCampo| AllTrim(cCampo) $ "IN5_CODUSU|IN5_DESCRI|IN5_LOCAIS|IN5_ESTRUT|IN5_ENDERE"	         		})
Local oStruIN502 := FWFormStruct( 2, 'IN5' ,{|cCampo| AllTrim(cCampo) $ "IN5_CODUSU|IN5_DESCRI"										            	})
Local oStruING01 := FWFormStruct( 2, 'ING' ,{|cCampo| AllTrim(cCampo) $ "ING_CODCFG|ING_SEQUEN|ING_POSIC"								})	// Endereços WMS do Operador

Local oStruIN301 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_TIPCOD|IN3_TIPDES"									               	})	// Filtrar Tipo
Local oStruIN302 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_GRUCOD|IN3_GRUDES|IN3_GRUPRO|IN3_GRUSTA"		                		})	// Filtrar Grupos
Local oStruIN303 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_CATCOD|IN3_CATSUP|IN3_CATDES"				                			})	// Filtrar Categoria
Local oStruIN304 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_MIXPRD|IN3_MIXDES"						                  		  	})	// Filtrar MIX	
Local oStruIN305 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ARMCOD|IN3_ARMDES|IN3_ARMTIP"			                				})	// Filtrar Armazens
Local oStruIN306 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ENDCOD|IN3_ENDDES"				            							})	// Filtrar Endereços
Local oStruIN307 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_CODCFG|IN3_SEQUEN|IN3_FILTRO"				            				})	// Filtrar Estruturas
Local oStruIN308 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_FORCOD|IN3_FORMUL"							            				})	// Filtrar Formulas
Local oView		:= Nil

Local cFolder		:= ""
Local nX			:= 0

oView := FWFormView():New()

//-- Verifica parametros e tabelas pra visualização das folders
cFolder:= ESTXVISFLD()

//-- Associa o View ao Model
oView:SetModel( oModel )

//-- Insere os componentes na view
oView:AddField( 'VIEW_INF'	, oStruINF,	'INFMASTER' )

oView:AddField( 'VIEW_IN1'	, oStruIN1,	'IN1DETAIL' )
oView:AddField( 'VIEW_IN101', oStruIN101, 'IN1DETAIL' )

//--Insere os Gris na View

oView:AddGrid( 'VIEW_IN501', oStruIN501, 'IN5DETAIL01')
oView:AddGrid( 'VIEW_IN502', oStruIN502, 'IN5DETAIL02')
If ("3" $ cFolder)
	oView:AddGrid( 'VIEW_ING01', oStruING01, 'INGDETAIL01')
EndIf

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

If	"3" $ cFolder .And. "2" $ cFolder 
	oView:AddGrid( 'VIEW_IN307', oStruIN307, 'IN3DETAIL07')
Endif
	
oView:AddGrid( 'VIEW_IN308', oStruIN308, 'IN3DETAIL08')

If !("3" $ cFolder)
	oStruIN101:RemoveField("IN1_ENDDOC")
EndIf

//-- Cria os Box's
oView:CreateHorizontalBox( 'CABEC1',15)
oView:CreateHorizontalBox( 'CABEC'	,25)
oView:CreateHorizontalBox( 'FOLDER',60)

oView:CreateFolder('CABINV','CABEC1')
oView:AddSheet('CABINV','CABINV1',"Inventário") // Inventário
oView:CreateHorizontalBox('Inventário',100,/*owner*/,/*lUsePixel*/,'CABINV','CABINV1')
oView:CreateFolder('CABPLA','CABEC')
oView:AddSheet('CABPLA','CABPLA1',"Plano") // Plano
oView:CreateHorizontalBox('Plano',100,/*owner*/,/*lUsePixel*/,'CABPLA','CABPLA1')

//-- Cria a pasta e planilhas da Manutencao de Contratos
oView:CreateFolder('FLDTP01','FOLDER')

//--Aba Equipe
oView:AddSheet('FLDTP01','GRDTP01',STR0014) // Equipe
											
oView:CreateHorizontalBox('Equipe',100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP01')	

oView:CreateFolder('FL01','Equipe')

oView:AddSheet('FL01','Operador'	,STR0024) //Operador
oView:AddSheet('FL01','Supervisor'	,STR0025) //Supervisor

//-- Caso o WMS estiver ativo retira campo IN0_ENDERE
If ("3" $ cFolder)
	oStruIN501:RemoveField("IN5_ENDERE")
	oView:CreateHorizontalBox('Operador'  ,60,/*owner*/,/*lUsePixel*/,'FL01','Operador'  )
	oView:CreateHorizontalBox('WMSEnd'  ,40,/*owner*/,/*lUsePixel*/,'FL01','Operador'  )
Else
	oStruIN501:RemoveField("IN5_ESTRUT")
	oView:CreateHorizontalBox('Operador'  ,100,/*owner*/,/*lUsePixel*/,'FL01','Operador'  )
EndIf
oView:CreateHorizontalBox('Supervisor',100,/*owner*/,/*lUsePixel*/,'FL01','Supervisor')

//--Aba Filtros Padrões
oView:AddSheet('FLDTP01','GRDTP03',STR0015)//Filtros Padrões									
oView:CreateHorizontalBox('Filtro Padrao'			,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP03')	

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

//-- Associa os componentes Cabeçalho
oView:SetOwnerView( 'VIEW_INF'	, 'CABEC1')

//-- Associa os componentes Cabecalio
oView:SetOwnerView( 'VIEW_IN1'	, 'CABEC')

//-- Associa os componentes Corpo
oView:SetOwnerView( 'VIEW_IN501', 'Operador'				)
//-- Caso o WMS estiver ativo retira campo IN0_ENDERE
If ("3" $ cFolder)
	oView:SetOwnerView( 'VIEW_ING01', 'WMSEnd'				)
Endif
oView:SetOwnerView( 'VIEW_IN502', 'Supervisor'			)

oView:SetOwnerView( 'VIEW_IN101', 'Filtro Padrao'		)	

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

If "3" $ cFolder .And. "2" $ cFolder 
	oView:SetOwnerView( 'VIEW_IN307', 'Filtro Estruturas')
Endif
	
oView:SetOwnerView( 'VIEW_IN308', 'Filtro Formula'		)

oView:AddIncrementField('VIEW_IN308' , 'IN3_FORCOD' 		)

//Grupos de campos no cabeçalho
oStruIN1:AddGroup( "GRP1" , "Plano de Inventário", "" , 2 )
oStruIN1:AddGroup( "GRP2" , "Automação", "" , 2 )

aCpoIN1a := {"IN1_CPLANO","IN1_BLQEST","IN1_MTCONT","IN1_QTDCON","IN1_REPDIV","IN1_REPSUP","IN1_SUGCOM","IN1_COMPLO","IN1_PROAJU","IN1_CATEGO","IN1_INDFAL"}
aCpoIN1b := {"IN1_RECUNI","IN1_RECPRZ","IN1_DTEXEU","IN1_DTEXEP"}

For nX := 1 to Len(aCpoIN1a)
	oStruIN1:SetProperty( aCpoIN1a[nX], MVC_VIEW_GROUP_NUMBER, "GRP1" )
Next nX

For nX := 1 to Len(aCpoIN1b)
	oStruIN1:SetProperty( aCpoIN1b[nX], MVC_VIEW_GROUP_NUMBER, "GRP2" )
Next nX	
	
oView:addUserButton("Formula","Formula",{||A001Filtro()})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} A001Alt()
Alteração do Inventário

@author guilherme.pimentel

@since  18/11/2015
@version 1.0

/*/
//-------------------------------------------------------------------	
Function A001Alt()

If INF->INF_SITUAC <> '00'
	Help( ,, 'A001Alt',, STR0031, 1, 0 ) //Somente é possível a alteração de Inventários em Elaboração
Else
	FWExecView (STR0030, "ESTA001", MODEL_OPERATION_UPDATE,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A001Del()
Realiza validação de exclusão de registro

@since  18/11/2015
@version 1.0

/*/
//-------------------------------------------------------------------	
Function A001Del()

If INF->INF_SITUAC <> '00'
	Help( ,, 'A001Del',, "Não é permitido a exclusão do registro que não esteja na situação de elaboração." , 1, 0 ) //-- Não é permitido a exclusão do registro que não esteja na situação de elaboração
Else
	FWExecView ("Excluir", "ESTA001", MODEL_OPERATION_DELETE,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )
EndIf 

Return NIL
//-------------------------------------------------------------------
/*/{Protheus.doc} A001Lpos( oMdl )
Validação da equipe do Inventário.
Exige que pelos um supervisor esteja cadasatrado.

@author Leonardo Quintania
@since  26/08/2015
@version 1.0
@return aRotina
/*/
//-------------------------------------------------------------------	

Static Function A001Lpos( oModel )

Local oMdlOpe		:= oModel:GetModel('IN5DETAIL01')
Local oMdlSup		:= oModel:GetModel('IN5DETAIL02')
Local lRet			:= .T.
Local nOperation 	:= oModel:GetOperation()
Local nI			:= 0
Local aSaveLines	:= FWSaveRows()

If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE
	For nI:=1 to oMdlOpe:Length()
		oMdlOpe:GoLine( nI )
		If !oMdlOpe:IsDeleted()
			If Empty(oMdlOpe:GetValue('IN5_CODUSU')) 
				Help( ,, 'Help',, STR0032, 1, 0 ) //É necessário informar pelo menos um Operador para o Inventário
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next nI
	If lRet
		For nI:=1 to oMdlSup:Length()
			oMdlSup:GoLine( nI )
			If !oMdlSup:IsDeleted()
				If Empty(oMdlSup:GetValue('IN5_CODUSU')) 
					Help( ,, 'Help',, "É necessário informar pelo menos um supervisor para o Inventário", 1, 0 ) //É necessário informar pelo menos um supervisor para o Inventário
					lRet := .F.
					Exit
				EndIf
			EndIf
		Next nI
	EndIf
Endif

FWRestRows(aSaveLines)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc}  A001EQPAD()
Função para executar a view do modelo de equipe padrão
@author Bruno Schmidt
@since  26/08/2015
@version 1.0
@return Nil
/*/
//-------------------------------------------------------------------	

Function A001EQPAD()
Local lRet := .F.

dbSelectArea("IN0")
dbSetOrder(1)
lRet := DBSeek(xFilial("IN0"))

If lRet //STR0010: Gestão Analítica
	FWExecView (STR0010, "ESTA000", MODEL_OPERATION_UPDATE,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )
Else
	FWExecView (STR0010, "ESTA000", MODEL_OPERATION_INSERT,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )
EndIf	    

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} A001GESTP()
@author Bruno Schmidt
@since  26/08/2015
@version 1.0
@return Nil
/*/
//-------------------------------------------------------------------	
Function A001GESTP()

FWExecView (STR0028, "ESTA004", MODEL_OPERATION_UPDATE,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} A001Gestao()
Efetua validação na gestão analitica

@author Bruno.Schmidt

@since  18/11/2015
@version 1.0

/*/
//-------------------------------------------------------------------	
Function A001Gestao(cVision)

If INF->INF_SITUAC <> '00'
	ESTA004(cVision)
Else
	Help( ,1, 'Gestao Analitica',, "Não é possivel abertura da Gestão Analítica na fase de elaboração.", 1, 0 ) //Não é possivel abertura da Gestão Analítica na fase de elaboração.
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A001GESTE(nOpc)
@author Bruno Schmidt
@since  26/08/2015
@version 1.0
@return Nil
/*/
//-------------------------------------------------------------------	
Function A001GESTE()

FWExecView(STR0029, "ESTA005", MODEL_OPERATION_UPDATE,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A001Sit( )
Tela para mudança de situação do Inventário
@author Leonardo Quintania
@since  31/08/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function A001Sit(cAlias,nReg,nOpc,lAuto,cSitAtu,nOpca)

Local oGet1		:= Nil
Local oGet2		:= Nil
Local oSituCb	:= Nil
Local oInv 		:= Nil
Local oDlg		:= Nil
Local cSitOri	:= ""
Local cbxSitu	:= ""
Local cFiltro	:= ""
Local cElab		:= Space(25)
Local cUsr   	:= RetCodUsr()
Local cInvent	:= INF->INF_CODINV
Local cPlano	:= INF->INF_CPLANO
Local dDtRefe	:= INF->INF_DTREFE
Local aArea  	:= GetArea()
Local aSituac	:= {}
Local lRet		:= .T.
Local lCanc  	:= .F.

Default nOpca  	:= 0
Default lAuto		:= .F.
Default cSitAtu	:= ""
/*
Situações Possíveis para o Inventário

"00" - Elaboração
"02" - Em Definição de Itens
"01" - Em Definição de Contagens
"03" - Execução
"04" - Em Apuração
"05" - Finalizado
"06" - Cancelado     
*/

IN5->(dbSetOrder(1)) //-- IN5_FILIAL+IN5_CODINV+IN5_CPLANO+IN5_CODUSU+IN5_TIPOEQ                                                                                                          
If IN5->(dbSeek(xFilial("IN5") + cInvent + cPlano + cUsr))

	If !lAuto .And. cSitOri== "06" // STR0033: Este inventário está com status de Cancelado. Não é possível alterar a situação
		Help( ,, 'Help',, STR0033, 1, 0 )
		Return	
	Endif	
	
	//+------------------------------------------------
	// Monta lista de opções, de acordo com a situação
	//+------------------------------------------------ 

	If !lAuto
	
	 	// Criação automatica conforme a situação escolhida
		aSituac:= EstSelSituac(INF->INF_SITUAC,@cSitAtu)

	 	//Cria tela com a opção de alteração da Situação do Inventário
		
		DEFINE MSDIALOG oDlg TITLE "Alteração de Situação de inventátio" From 165,115 TO 290,430 PIXEL //"Alteração de Situação de inventátio"
				//"Inventario"
				@ 7,10 Say STR0027 Of oDlg PIXEL
				@ 5,50 MsGet oGet01 Var cInvent Picture PesqPict("INF","INF_CODINV") When .F. PIXEL  Size 50,5 Of oDlg
				//"Situacao Atual"
				@ 22,10 Say STR0034 Of oDlg PIXEL
				@ 20,50 MsGet oGet02 Var cSitAtu When .F. SIZE 85,5 Of oDlg PIXEL
				//"Nova Situacao"
				@ 37,10 Say STR0035 Of oDlg PIXEL
				@ 35,50 MsComboBox oSituCb ITEMS aSituac When (len(aSituac) > 0) SIZE 85,5 OF oDlg PIXEL
		                                                
				DEFINE SBUTTON FROM 50, 93  TYPE 1 ACTION (nOpca:=1,oDlg:End()) ENABLE OF oDlg
				DEFINE SBUTTON FROM 50, 123 TYPE 2 ACTION (nOpca:=2,oDlg:End()) ENABLE OF oDlg
		
		ACTIVATE MSDIALOG oDlg CENTERED	
		
		//+------------------------------
		//    Situações do Inventário
		//+------------------------------		
		Do Case
			case oSituCb $ "Elaboração"
				cSitAtu := DEF_SELAB
			Case oSituCb $ "Em Definição de Itens"
				cSitAtu := DEF_SDEIT			
			Case oSituCb $ "Em Definição de Contagens"
				cSitAtu := DEF_DECON
			Case oSituCb $ "Execução"
				cSitAtu := DEF_SEXEC
			Case oSituCb $ "Em Apuração"
				cSitAtu := DEF_SAPUR
			Case oSituCb $ "Finalizado"
				cSitAtu := DEF_SFINA
			Case oSituCb $ "Cancelado"
				cSitAtu := DEF_SVIGE 	
		End Case
	EndIf
	
	//Posiciona no plano
	IN1->(DbSetOrder(2))
	If IN1->(DbSeek(xFilial("IN1") + cPlano)) .and. nOpca == 1
		If  Val(cSitAtu) > VAl(INF->INF_SITUAC)
			// Função que irá executar conforme a proxima situação informada
			EstProxSituac(INF->INF_SITUAC,cSitAtu,cInvent,cPlano,lAuto)
		Else
			// Função que irá executar conforme a situação anterior informada
			EstAntSituac(INF->INF_SITUAC,cSitAtu,cInvent,cPlano,lAuto)
		EndIf	
	EndIf

Else
	Help( ,, 'Est01NoUsr',, STR0038, 1, 0 ) //'O seu usuário não está cadastrado no plano de Inventário. Não será possível alterar a situação atual do Inventário'
Endif

RestArea(aArea)

Return NIL
	
//-------------------------------------------------------------------
/*/{Protheus.doc} A001Blq( )
Função para bloqueio do Estoque.
Conforme mudança a situação do Plano de Inventário, esta função 
irá considerar os itens já filtrados e gravados na tabela IN2
@author Leonardo Quintania
@since  01/09/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function A001Blq(cInvent,lAuto,cAliasIN,cPlanilha,cCodOpe)

Local aArea     	:= GetArea()
Local aPlanilha	:= {}
Local cCodInv   	:= AllTrim(cInvent)
Local dDtInv    	:= dDataBase
Local cQuery    	:= ""
Local cAliasSDC 	:= ""
Local cTabIn		:= ""
Local cLoopIN4	:= GetNextAlias()
Local lRet      	:= .F.
Local nX			:= 0
Local nCont		:= 0

Default cAliasIN	:= "IN2"
Default cPlanilha	:= ""
Default cCodOpe	:= ""
Default lAuto 	:= .F.

cTabIn := RetSQLName(cAliasIN)

If cAliasIN == "IN4" .And. Empty(cPlanilha)
	cQuery := " SELECT DISTINCT IN4_PLANIL FROM " + cTabIn + " WHERE IN4_CODINV = '" + cInvent + "' AND IN4_CODOPE = '" + cCodOpe + "'"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cLoopIN4, .T., .T. )
	While (cLoopIN4)->(!(EoF()))
		Aadd(aPlanilha,(cLoopIN4)->IN4_PLANIL)
		nCont++
		(cLoopIN4)->(DbSkip())
	EndDo
Else
	nCont := 1
EndIf

For nX := 1 To nCont

	If	nCont > 1
		cPlanilha := aPlanilha[nX]
	EndIf

	cAliasSDC := GetNextAlias()

	//+----------------------------------------------------------------
	//Para produtos sem controle de lote e sem controle de localização:
	//+----------------------------------------------------------------					
	cQuery := "UPDATE "+ RetSQLName("SB2")+" SET B2_DTINV ='"+ DToS(dDtInv)+"' , B2_DINVFIM  = '20491231' " 	
	cQuery += "WHERE B2_FILIAL ='"+xFilial("SB2")+"' AND B2_DTINV='' AND B2_DINVFIM='' " 
	cQuery += "AND B2_COD IN "			
	cQuery += "	 ( SELECT " + cAliasIN + "." + cAliasIN + "_CODPRO FROM "+cTabIn+" " + cAliasIN + " ,"+RetSQLName("SB2")+" SB2 "  
	cQuery += "	     WHERE " + cAliasIN + "." + cAliasIN + "_FILIAL = SB2.B2_FILIAL "
	cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_CODINV= '"+cCodInv+"' "
	If cAliasIN == "IN4"
		cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_PLANIL= '" + cPlanilha + "' "
		cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_CODOPE= '" + cCodOpe + "' "
	EndIf
	cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_CODPRO = SB2.B2_COD "
	cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_LOCAL =  SB2.B2_LOCAL "		
	cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_LOCALI= '' " 
	cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_LOTECT='' " 
	cQuery += "        AND " + cAliasIN + ".D_E_L_E_T_='' ) " 			
	
	If TCSQLEXEC(cQuery) < 0
		If lAuto
			Conout('Erro durante a Atualização da tabela SB2 ' + TCSQLError() +'  ')
		Else
			Help( ,, 'Help',, 'Erro durante a Atualização da tabela SB2 ' + TCSQLError() +'  ', 1, 0 )
		EndIf
	Else  
		cQuery:= ""
		//+-------------------------------------------------------
		//  produtos com controle de lote (com ou sem localização)
		//+-------------------------------------------------------
		cQuery := "INSERT INTO "+RetSqlName("SDD") 
		cQuery +=	"(DD_FILIAL,DD_DOC,DD_PRODUTO,DD_LOCAL,DD_LOTECTL,DD_NUMLOTE,DD_DTVALID,DD_LOCALIZ,DD_NUMSERI,DD_MOTIVO) "
		cQuery	+= " SELECT " + cAliasIN + "." + cAliasIN + "_FILIAL, " + cAliasIN + "." + cAliasIN + "_CODINV," + cAliasIN + "." + cAliasIN + "_CODPRO, " + cAliasIN + "." + cAliasIN + "_LOCAL, " + cAliasIN + "." + cAliasIN + "_LOTECT, " + cAliasIN + "." + cAliasIN + "_NUMLOT ,'" + DTOS(dDataBase) + "' DD_DTVALID, " + cAliasIN + "." + cAliasIN + "_LOCALI," + cAliasIN + "." + cAliasIN + "_NUMSER, 'IN' DD_MOTIVO "
		cQuery	+= " FROM "+ cTabIn+" " + cAliasIN + "" 
		cQuery	+= "	INNER JOIN "+ RetSqlName("SB8")+" SB8 ON"
		cQuery	+= "		" + cAliasIN + "." + cAliasIN + "_FILIAL = SB8.B8_FILIAL AND"
		cQuery	+= "		" + cAliasIN + "." + cAliasIN + "_CODPRO = SB8.B8_PRODUTO "
		cQuery	+= "		AND " + cAliasIN + "." + cAliasIN + "_LOCAL = SB8.B8_LOCAL "
		cQuery	+= "		AND " + cAliasIN + "." + cAliasIN + "_LOTECT = SB8.B8_LOTECTL"
		cQuery	+= "		AND " + cAliasIN + "." + cAliasIN + "_NUMLOT = SB8.B8_NUMLOTE "
		cQuery	+= "	WHERE " + cAliasIN + "." + cAliasIN + "_CODINV='"+cInvent+"' "
		cQuery	+= "		AND " + cAliasIN + "." + cAliasIN + "_LOTECT <> '' " 
		If cAliasIN == "IN4"
			cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_PLANIL= '" + IN1->IN1_CODPLA + "' "
			cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_CODOPE= '" + cCodOpe + "' "
		EndIf
		cQuery	+= "	    AND " + cAliasIN + ".D_E_L_E_T_ = '' AND SB8.D_E_L_E_T_ = '' "
		cQuery += " GROUP BY " + cAliasIN + "." + cAliasIN + "_FILIAL, " + cAliasIN + "." + cAliasIN + "_CODINV," + cAliasIN + "." + cAliasIN + "_CODPRO, " + cAliasIN + "." + cAliasIN + "_LOCAL, " + cAliasIN + "." + cAliasIN + "_LOTECT,	" + cAliasIN + "." + cAliasIN + "_NUMLOT," + cAliasIN + "." + cAliasIN + "_LOCALI," + cAliasIN + "." + cAliasIN + "_NUMSER "	
		
		If ( TCSqlExec( cQuery ) < 0)
			FWWriteLog( cTabIn, TCSQLError(), 1, .F.  )
			lRet := .F.
		Else
			lRet := .T.	
		EndIf
		
		If lRet
			SDD->(dbGoTop())
			SDD->(dbSetOrder(4)) //DD_FILIAL+DD_DOC+DD_COMPLEM+DD_PRODUTO+DD_LOCAL+DD_LOTECTL+DD_NUMLOTE                 
			SDD->(dbSeek(xFilial("SDD") + cCodInv + cPlanilha + cCodOpe))
			While SDD->(!Eof() ) .And. SDD->(DD_FILIAL+DD_DOC+DD_COMPLEM) == xFilial("SDD") + cCodInv + cPlanilha + cCodOpe
				ProcSDD(.F.)
				SDD->(dbSkip())					
			EndDo								
			//+----------------------------------------------
			// Produtos com controle de localização (apenas)
			//+----------------------------------------------
			cQuery	:= " SELECT	" + cAliasIN + "." + cAliasIN + "_FILIAL, " + cAliasIN + "." + cAliasIN + "_CODINV," + cAliasIN + "." + cAliasIN + "_CODPRO, " + cAliasIN + "." + cAliasIN + "_LOCAL, "
			cQuery	+= "    		" + cAliasIN + "." + cAliasIN + "_LOTECT,	" + cAliasIN + "." + cAliasIN + "_LOCALI," + cAliasIN + "." + cAliasIN + "_NUMSER "
			cQuery	+= "FROM "+ cTabIn+" " + cAliasIN + "" 
			cQuery	+= "	INNER JOIN "+ RetSqlName("SBF")+" SBF ON"
			cQuery	+= "		"	+ cAliasIN + "." + cAliasIN + "_FILIAL = SBF.BF_FILIAL AND "
			cQuery	+= "		"	+ cAliasIN + "." + cAliasIN + "_CODPRO = SBF.BF_PRODUTO AND "
			cQuery	+= "  		"	+ cAliasIN + "." + cAliasIN + "_LOTECT = SBF.BF_LOTECTL AND "
			cQuery	+= "      	" 	+ cAliasIN + "." + cAliasIN + "_LOCALI = SBF.BF_LOCALIZ "
			cQuery	+= "	WHERE " + cAliasIN + "." + cAliasIN + "_CODINV='"+cInvent+"' "
			If cAliasIN == "IN4"
				cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_PLANIL= '" + IN1->IN1_CODPLA + "' "
				cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_CODOPE= '" + cCodOpe + "' "
			EndIf
			cQuery	+= "	    AND " + cAliasIN + ".D_E_L_E_T_ = '' AND SBF.D_E_L_E_T_ = '' "
			cQuery += " GROUP BY " + cAliasIN + "." + cAliasIN + "_FILIAL," + cAliasIN + "." + cAliasIN + "_CODINV," + cAliasIN + "." + cAliasIN + "_CODPRO," + cAliasIN + "." + cAliasIN + "_LOCAL," + cAliasIN + "." + cAliasIN + "_LOTECT," + cAliasIN + "." + cAliasIN + "_LOCALI," + cAliasIN + "." + cAliasIN + "_NUMSER "
			
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSDC, .T., .T. )
		
			Do While (cAliasSDC)->(!Eof())
				RecLock("SDC",.T.)
					SDC->DC_FILIAL  := xFilial("SDC")
					SDC->DC_ORIGEM  := "IN1"
					SDC->DC_PRODUTO := IIF(cAliasIN == "IN2",(cAliasSDC)->IN2_CODPRO,	(cAliasSDC)->IN4_CODPRO)
					SDC->DC_LOCAL   := IIF(cAliasIN == "IN2",(cAliasSDC)->IN2_LOCAL,	(cAliasSDC)->IN4_LOCAL)
					SDC->DC_LOCALIZ := IIF(cAliasIN == "IN2",(cAliasSDC)->IN2_LOCALI,	(cAliasSDC)->IN4_LOCALI)
					SDC->DC_LOTECTL := IIF(cAliasIN == "IN2",(cAliasSDC)->IN2_LOTECT,	(cAliasSDC)->IN4_LOTECT)
					SDC->DC_NUMLOTE := ""                        //Incluir no dicionário campo de sub-lote
					SDC->DC_QUANT   := 0
					SDC->DC_OP      := ""
					SDC->DC_TRT     := ""
					SDC->DC_PEDIDO  := ""
					SDC->DC_ITEM    := ""
					SDC->DC_QTDORIG := 0
					SDC->DC_SEQ     :=  ""
					SDC->DC_QTSEGUM := 0
					SDC->DC_ESTFIS  := ""
					SDC->DC_IDDCF   := ""				
				SDC->(MsUnlock())			
					
				GravaEmp(   SDC->DC_PRODUTO,;
							SDC->DC_LOCAL,;
							SDC->DC_QUANT,;
							SDC->DC_QTSEGUM,;
							SDC->DC_LOTECTL,;
							SDC->DC_NUMLOTE,;
							SDC->DC_LOCALIZ,;
							SDC->DC_NUMSERIE,;
							SDC->DC_OP,;
							SDC->DC_TRT,;
							NIL,;
							NIL,;
							"IN1",;
							NIL,;
							NIL,;
							NIL,;
							.F.,;
							.F.,;
							.T.,;
							.F.,;
							NIL,;
							.T.,;
							.F.)						
				ProcSDD(.F.)
				(cAliasSDC)->(dbSkip())
			EndDo				
			lRet := .T.
		EndIf
	Endif
	If lRet
		(cAliasSDC)->(dbCloseArea())
	EndIf
Next nX


RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A001GerIn2( )
Validação da equipe do Inventário
@author Leonardo Quintania
@since  26/08/2015
@version 1.0
@return aRotina
/*/
//-------------------------------------------------------------------	
Function A001GerIn2(lManual,lGera,lAuto,CQUERYIN2)	
Local aDadosRange	:= {}
Local aDados		:= {}
Local aTamDC7		:= {}

Local cQuery		:= ""
Local cInvent 	:= INF->INF_CODINV
Local cPlano 		:= INF->INF_CPLANO
Local cTarget 	:= RetSqlName("IN2")
Local cAbas		:= ""
Local cSinal		:= ""
Local cFolder		:= ESTXVISFLD()
Local cAliasCPO	:= "INV"

Local nRange		:= Nil
Local nX			:= 0
Local nY			:= 0
Local nId			:= 0
Local lRet			:= .T.
Local lProximo	:= .F.

Default lGera	:= .F.
Default lManual	:= .F.
Default lAuto	:= .F.
Default cQueryIn2 := ""

If lManual
	nId:= A007IdAtu(cPlano)
EndIf 

	//-- Query para verificar quais filtros serão utilizados
	BeginSQL Alias "TRBIN3"
		SELECT IN3.IN3_TIPOFL IN3_TIPOFL
		FROM %Table:IN3% IN3
	WHERE IN3_FILIAL = %xFilial:IN3%
		AND IN3_CPLANO = %Exp:INF->INF_CPLANO%
		AND IN3_ID = %Exp:Str(nId)%
		AND IN3.%NotDel%
	GROUP BY IN3_TIPOFL  
	EndSQL
	
	While !TRBIN3->(Eof())
		If Empty(cAbas)
			cAbas := CvalToChar(TRBIN3->IN3_TIPOFL)
		Else
			cAbas += '|' + CvalToChar(TRBIN3->IN3_TIPOFL)	
		EndIf
		TRBIN3->(dbSkip())
	EndDo
	TRBIN3->(dbCloseArea())

/*   
   AUTORECNOINCREMENTAL para popular o campo R_E_C_N_O_ automaticamente
   A copia será feita por "range" de RECNOS para não estourar o log de transação 
   Para que a funcionalidade AUTORECNOINCREMENTAL, é importante que o campo X2_AUTREC
   esteja com o conteúdo igual a "1" e o dbAccess atualizado, a partir de novembro de 2014
   http://tdn.totvs.com/display/framework/campos+RECNO+auto-incremental
   0
   Quem cria o X2_AUTOREC no dicionário é o SDBFBRA.TXT, juntamente com o SXBRA mais atualizado
*/
If !lManual
	cQuery := "INSERT INTO "+RetSqlName("IN2")
	cQuery +=	"(IN2_FILIAL,IN2_CODINV,IN2_DTREFE,IN2_CODPRO,IN2_LOCAL "

	If "4" $ cFolder //-- Rastro habilitado 
		cQuery +=	" ,IN2_LOTECT,IN2_NUMLOT "
	EndIf
	
	If "2" $ cFolder //-- Endereço habilitado 
		cQuery +=	" ,IN2_LOCALI,IN2_NUMSER "
	EndIf
	cQuery +=	" ) "
EndIf

cQuery +=	" SELECT "
cQuery +=	" '"+xFilial("IN3")+"' "+cAliasCPO+"_FILIAL "

If lManual .and. Empty(CQUERYIN2) 
	cQuery +=	", '  ' "+cAliasCPO+"_MARK "
EndIf

cQuery +=	" ,'"+INF->INF_CODINV+"' "+cAliasCPO+"_CODINV "
cQuery +=	" ,'"+DTOS(INF->INF_DTREFE)+"' "+cAliasCPO+"_DTREFE "
cQuery +=	" ,SB1.B1_COD " + cAliasCPO + "_CODPRO "

If lManual .and. Empty(CQUERYIN2)
	cQuery +=	", SB1.B1_DESC "+cAliasCPO+"_DESCPRO "
EndIf

cQuery +=	" ,B2_LOCAL "+cAliasCPO+"_LOCAL"

If "4" $ cFolder //-- Rastro habilitado 
	cQuery +=	" ,ISNULL(B8_LOTECTL,'') "+cAliasCPO+"_LOTECT "
	cQuery +=	" ,ISNULL(B8_NUMLOTE,'') "+cAliasCPO+"_NUMLOT "
EndIf

If "2" $ cFolder //-- Endereço habilitado 
	cQuery +=	" ,ISNULL(BF_LOCALIZ,'') "+cAliasCPO+"_LOCALI "
	cQuery +=	" ,ISNULL(BF_NUMSERI,'') "+cAliasCPO+"_NUMSER "
EndIf

cQuery +=	" FROM " +RetSqlName("SB1")+ " SB1 "
cQuery +=	" INNER JOIN " +RetSqlName("SB2")+ " SB2 "
cQuery +=	"   ON SB1.B1_COD = SB2.B2_COD "
cQuery +=	"   AND SB2.B2_FILIAL = '"+xFilial("SB2")+"'"

If IN1->IN1_CUSMED == "1"
	cSinal:= " = "
ElseIf IN1->IN1_CUSMED == "2"
	cSinal:= " < "
ElseIf IN1->IN1_CUSMED == "3"
	cSinal:= " > "
EndIf

If !Empty(cSinal)
	cQuery += " AND SB2.B2_CM1 "+ cSinal +" "+ STR(IN1->IN1_CUSUNI)
EndIf
	
cQuery +=	"   AND SB2.D_E_L_E_T_ = '' "

If "4" $ cFolder //-- Rastro habilitado 
	cQuery +=	" LEFT JOIN " +RetSqlName("SB8")+ " SB8 "
	cQuery +=	"   ON SB1.B1_COD = SB8.B8_PRODUTO AND SB2.B2_LOCAL = SB8.B8_LOCAL "
	cQuery +=	"   AND SB8.B8_FILIAL = '"+xFilial("SB8")+"'"
	cQuery +=	"   AND SB8.D_E_L_E_T_ = '' "
EndIf

If "2" $ cFolder //-- Endereço habilitado 
	cQuery +=	" LEFT JOIN " +RetSqlName("SBF")+ " SBF "
	cQuery +=	"   ON SB1.B1_COD = SBF.BF_PRODUTO AND SB2.B2_LOCAL = SBF.BF_LOCAL "
	cQuery +=	"   AND SBF.BF_FILIAL = '"+xFilial("SBF")+"'"
	If "4" $ cFolder //-- Rastro habilitado 
	cQuery +=	"		AND ((SB8.B8_LOTECTL = SBF.BF_LOTECTL AND SB8.B8_NUMLOTE = SBF.BF_NUMLOTE) "
	cQuery +=	"        	OR (SB8.B8_NUMLOTE IS NULL AND SB8.B8_LOTECTL IS NULL ) ) "
	EndIf
	cQuery +=	"   AND SB2.D_E_L_E_T_ = '' "
EndIf

//-- Filtro da aba Categoria
If "03" $ AllTrim(cAbas)
	cQuery +=	" LEFT JOIN " +RetSqlName("ACV")+ " ACV "
	cQuery +=	"   ON ACV.ACV_FILIAL = '"+xFilial("ACV")+"' AND ((ACV.ACV_GRUPO = SB1.B1_GRUPO AND ACV_CODPRO = '' ) OR (ACV.ACV_CODPRO = SB1.B1_COD AND ACV_GRUPO = '')) " 
	cQuery +=	"   AND SB2.D_E_L_E_T_ = '' "
EndIf

//-- Filtro da aba MIX de Produtos
If "04" $ AllTrim(cAbas)
	cQuery +=	" LEFT JOIN " +RetSqlName("MFU")+ " MFU "
	cQuery +=	"   ON MFU.MFU_FILIAL = '"+xFilial("MFU")+"' AND SB1.B1_COD = MFU.MFU_PRODUT "
	cQuery +=	"   AND MFU.D_E_L_E_T_ = '' "
EndIf

//-- Filtro da aba Endereços
If "06" $ AllTrim(cAbas) .And. ( "3" $ cFolder )
	cQuery +=	" LEFT JOIN " +RetSqlName("D14")+ " D14 "
	cQuery +=	"   ON D14.D14_FILIAL = '"+xFilial("D14")+"' AND SB1.B1_COD = D14.D14_PRODUT AND SB2.B2_LOCAL = D14.D14_LOCAL AND SB8.B8_LOTECTL = D14.D14_LOTECT AND SBF.BF_LOCALIZ = D14.D14_ENDER "
	cQuery +=	"   AND D14.D_E_L_E_T_ = '' "
EndIf

//-- Filtro da aba Estruturas
If "2" $ cFolder 
	cQuery +=	" LEFT JOIN " +RetSqlName("SBE")+ " SBE "
	cQuery +=	"   ON SBE.BE_FILIAL = '"+xFilial("SBE")+"' AND SB2.B2_LOCAL = SBE.BE_LOCAL AND SBF.BF_LOCALIZ = SBE.BE_LOCALIZ "
	cQuery +=	"   AND SBE.D_E_L_E_T_ = '' "
EndIf

//--Habilitado WMS?
If "3" $ cFolder .And. IN1->IN1_ENDDOC .And. "2" $ cFolder 
//-- Apenas se estiver marcado Filtro por Doca e se estiver habilitado endereçamento de produtos
	cQuery +=	" JOIN " +RetSqlName("DC8")+ " DC8 "
	cQuery +=	"   ON DC8.DC8_FILIAL = '"+xFilial("DC8")+"' AND SB2.B2_LOCAL = SBE.BE_LOCAL AND SBF.BF_LOCALIZ = SBE.BE_LOCALIZ AND SBE.BE_ESTFIS = DC8.DC8_CODEST AND DC8.DC8_TPESTR = '5' "
	cQuery +=	"   AND SBE.D_E_L_E_T_ = '' "
EndIf

cQuery +=	" WHERE SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
cQuery +=	" AND NOT EXISTS (SELECT 1 FROM " +RetSqlName("IN2")+ " IN2
cQuery +=	" WHERE SB1.B1_COD = IN2.IN2_CODPRO
cQuery +=	" AND SB2.B2_LOCAL = IN2.IN2_LOCAL
cQuery +=	" AND IN2.IN2_FILIAL = '"+xFilial("IN2")+"'
    
If "4" $ cFolder //-- Rastro habilitado
	cQuery +=	" AND (SB8.B8_LOTECTL = IN2.IN2_LOTECT
	cQuery +=	" AND SB8.B8_NUMLOTE = IN2.IN2_NUMLOT
	cQuery +=	" OR (SB8.B8_NUMLOTE IS NULL
	cQuery +=	" AND SB8.B8_LOTECTL IS NULL))
EndIf

If "2" $ cFolder //-- Endereço habilitado
	cQuery +=	" AND (SBF.BF_LOTECTL = IN2.IN2_LOTECT
	cQuery +=	" AND SBF.BF_NUMLOTE = IN2.IN2_NUMLOT
	cQuery +=	" OR (SBF.BF_NUMLOTE IS NULL
	cQuery +=	" AND SBF.BF_LOTECTL IS NULL))
EndIf

cQuery +=	" AND IN2.D_E_L_E_T_ = ''
cQuery +=	" AND IN2.IN2_CODINV= '"+cInvent+"') "
 
//-- Filtro da Aba Tipo
If "01" $ AllTrim(cAbas)
	cQuery +=	" AND EXISTS (SELECT 1 FROM " +RetSqlName("IN3")+ " IN3 WHERE IN3.IN3_TIPCOD IN (SB1.B1_TIPO) AND IN3.IN3_CPLANO = '" + cPlano + "' AND IN3.IN3_ID = " + Str(nId) + ") "
EndIf

//-- Filtro da Aba Grupos
If "02" $ AllTrim(cAbas)
	cQuery +=	" AND EXISTS (SELECT 1 FROM " +RetSqlName("IN3")+ " IN3 WHERE IN3.IN3_GRUCOD IN (SB1.B1_GRUPO) AND SB1.B1_GRUPO <> '' AND IN3.IN3_CPLANO = '" + cPlano + "' AND IN3.IN3_ID = " + Str(nId) + ") "
EndIf

//-- Filtro da aba Categoria
If "03" $ AllTrim(cAbas)
	cQuery +=	" AND EXISTS (SELECT 1 FROM " +RetSqlName("IN3")+ " IN3 WHERE IN3.IN3_CATCOD IN (ACV.ACV_CATEGO) AND IN3.IN3_CPLANO = '" + cPlano + "' AND IN3.IN3_ID = " + Str(nId) + ") "
EndIf

//-- Filtro da aba MIX de Produtos
If "04" $ AllTrim(cAbas)
	cQuery +=	" AND EXISTS (SELECT 1 FROM " +RetSqlName("IN3")+ " IN3 WHERE IN3.IN3_MIXPRD IN (MFU.MFU_CODIGO) AND IN3.IN3_CPLANO = '" + cPlano + "' AND IN3.IN3_ID = " + Str(nId) + ") "
EndIf

//-- Filtro da aba Armazéns
If "05" $ AllTrim(cAbas)
	cQuery +=	" AND EXISTS (SELECT 1 FROM " +RetSqlName("IN3")+ " IN3 WHERE IN3.IN3_ARMCOD IN (SB2.B2_LOCAL) AND IN3.IN3_CPLANO = '" + cPlano + "' AND IN3.IN3_ID = " + Str(nId) + ") "
EndIf

//-- Filtro da aba Endereços
If "06" $ AllTrim(cAbas)
	If !( "3" $ cFolder )
		cQuery +=	" AND EXISTS (SELECT 1 FROM " +RetSqlName("IN3")+ " IN3 WHERE IN3.IN3_ENDCOD IN (SBF.BF_LOCALIZ) AND IN3.IN3_CPLANO = '" + cPlano + "' AND IN3.IN3_ID = " + Str(nId) + ") "
	Else
		cQuery +=	" AND EXISTS (SELECT 1 FROM " +RetSqlName("IN3")+ " IN3 WHERE IN3.IN3_ENDCOD IN (SBF.BF_LOCALIZ) AND IN3.IN3_CPLANO = '" + cPlano + "' AND IN3.IN3_ID = " + Str(nId) + ") "
		cQuery +=	" AND EXISTS (SELECT 1 FROM " +RetSqlName("IN3")+ " IN3 WHERE IN3.IN3_ENDCOD IN (D14.D14_ENDER) AND IN3.IN3_CPLANO = '" + cPlano + "' AND IN3.IN3_ID = " + Str(nId) + ") "
	EndIf
EndIf

//-- Filtro da aba Estruturas
If "07" $ AllTrim(cAbas)
	IN3->(dbSetOrder(7)) //-- IN3_FILIAL+IN3_CPLANO+IN3_TIPOFL+IN3_CODCFG+IN3_SEQUEN
	If IN3->(dbSeek(xFilial("IN3") + INF->INF_CPLANO + "07"))
		cQuery+= " AND EXISTS (SELECT 1 FROM " +RetSqlName("IN3")+ " IN3 WHERE IN3.IN3_CPLANO = '" + cPlano + "' AND IN3.IN3_ID = " + Str(nId) + "AND "
		While !IN3->(EOF()) .And. IN3->(IN3_FILIAL+IN3_CPLANO+IN3_TIPOFL) == xFilial("IN3")+cPlano+"07"
			aTamDC7:= EstPesqDC7(IN3->IN3_CODCFG,IN3->IN3_SEQUEN) //-- Primeira posição tamanho total de caracteres, segunda posição diferença de DC7_POSIC entre as sequencias
			aDados := StrToKarr(IN3->IN3_FILTRO,";")
			For nX := 1 To Len(aDados)
				If lProximo
					cQuery+= " OR "
				EndIf
				aDadosRange := StrToKarr(aDados[nX],"-")
				If Len(aDadosRange) > 1
					For nY := 1 To Len(aDadosRange)
						If nY == 1
							cQuery+= " SUBSTRING(BE_LOCALIZ," + Str(aTamDC7[2]) +"," + If(Empty(IN3->IN3_POSIC),"1",Str(IN3->IN3_POSIC))+ ") BETWEEN '"+ AllTrim(aDadosRange[nY])+ "' "
						Else
							cQuery+= " AND '"+ AllTrim(aDadosRange[nY])+ "' "
						EndIf
						lProximo:= .T.
					Next nY
				Else
					cQuery+= " SUBSTRING(BE_LOCALIZ," + Str(aTamDC7[2]) +"," + If(Empty(IN3->IN3_POSIC),"1",Str(IN3->IN3_POSIC))+ ") = '"+ AllTrim(aDadosRange[1])+ "'"
					lProximo:= .T.
				EndIf
			Next nX
			IN3->(dbSkip())
		EndDo
		cQuery+= " ) "
	EndIf
	
EndIf

If IN1->IN1_ENDDOC .And. "4" $ cFolder 
	cQuery +=	" AND EXISTS (SELECT 1 FROM " +RetSqlName("DC8")+ " DC8 WHERE DC8.DC8_CODEST IN (SBE.BE_ESTFIS) AND SB2.B2_LOCAL = SBE.BE_LOCAL AND SBF.BF_LOCALIZ = SBE.BE_LOCALIZ AND DC8_TPESTR = '5') "
EndIf
	
//Filtro da aba Filtro Geral
If "08" $ AllTrim(cAbas)
	IN3->(dbSetOrder(8)) //-- IN3_FILIAL+IN3_CPLANO+IN3_TIPOFL+IN3_FORCOD
	If IN3->(dbSeek(xFilial("IN3") + INF->INF_CPLANO + "08"))
		cQuery+= " AND ( "
		While !IN3->(EOF()) .And. IN3->(IN3_FILIAL+IN3_CPLANO+IN3_TIPOFL) == xFilial("IN3")+cPlano+"08"
			If lProximo
				cQuery+= " OR "
			EndIf
			cQuery+= AllTrim(IN3->IN3_FORMUL)
			lProximo:= .T.
			IN3->(dbSkip())
		EndDo
		cQuery+= " ) "
	EndIf
EndIf

//Fltro do parametro que verifica se deve verificar movimentações
If IN1->IN1_PRODTP <> "0"
	nRange:= DTOS(A001RngPer(IN1->IN1_PRODTP))

	cQuery+=" AND EXISTS ( "
	cQuery+=	" SELECT SD1.D1_COD "
	cQuery+=	" 	FROM "+RetSQLName("SD1")+" SD1 "
	cQuery+=	"      WHERE SB1.B1_COD = SD1.D1_COD"
	cQuery+=	" 		AND IN3.IN3_CPLANO = '" + cPlano + "' AND  IN3.D_E_L_E_T_=' ' AND SD1.D_E_L_E_T_=' '"
	cQuery+=	" 		AND SD1.D1_EMISSAO >= '" + nRange + "' )"
	cQuery+=" OR EXISTS ( "
	cQuery+=	" SELECT SD2.D2_COD "
	cQuery+=	" 	FROM "+RetSQLName("SD2")+" SD2 "
	cQuery+=	"      WHERE SB1.B1_COD = SD2.D2_COD"
	cQuery+=	" 		AND IN3.IN3_CPLANO = '" + cPlano + "' AND  IN3.D_E_L_E_T_=' ' AND SD2.D_E_L_E_T_=' '"
	cQuery+=	" 		AND SD2.D2_EMISSAO >= '" + nRange + "' )"
	cQuery+=" OR EXISTS ( " 
	cQuery+=	" SELECT SD3.D3_COD "
	cQuery+=	" 	FROM "+RetSQLName("SD3")+" SD3 "
	cQuery+=	"      WHERE SB1.B1_COD = SD3.D3_COD"
	cQuery+=	" 		AND IN3.IN3_CPLANO = '" + cPlano + "' AND  IN3.D_E_L_E_T_=' ' AND SD3.D_E_L_E_T_=' '"
	cQuery+=	" 		AND SD3.D3_EMISSAO >= '" + nRange + "' ) "
EndIf

//Verifica se o produto está em algum inventário com situação "04-Em apuração" ou "03-Em execução"
cQuery += " AND NOT EXISTS (SELECT 1 FROM " + RetSqlName("INF") + " INF " 
cQuery += " JOIN " + RetSqlName("IN4") + " IN4 "
cQuery += " ON INF.INF_CODINV = IN4.IN4_CODINV "
cQuery += " WHERE " 
cQuery += " 		INF.INF_SITUAC IN ('03','04') AND " 
cQuery += " 		IN4.IN4_CODPRO = SB1.B1_COD "
cQuery += "		AND IN4.IN4_SITUAC ='0'"
cQuery += " 		AND IN4.IN4_LOCAL = B2_LOCAL AND "

If "4" $ cFolder //-- Rastro habilitado 
	cQuery +=	" IN4.IN4_LOTECT = ISNULL(B8_LOTECTL,'') AND "
	cQuery +=	" IN4.IN4_NUMLOT = ISNULL(B8_NUMLOTE,'') AND "
EndIf

If "2" $ cFolder //-- Endereço habilitado 
	cQuery +=	" IN4.IN4_LOCALI = ISNULL(BF_LOCALIZ,'') AND "
	cQuery +=	" IN4.IN4_NUMSER = ISNULL(BF_NUMSERI,'') AND "
EndIf

cQuery += " 		INF.D_E_L_E_T_ = '' AND "
cQuery += " 		IN4.D_E_L_E_T_ = '') "

If Empty(CQUERYIN2)
	If !lManual 
		If ( TCSqlExec( cQuery ) < 0)
			FWWriteLog( cTarget, TCSQLError(), 1, .F.  )
			lRet:= .F.
		Else
			//Verifica se mesmo com a execução da Query, não houve registros.
			// Caso não haja, retorna .F. e não altera a situação do inventário
			If !IN2->(dbSeek(xFilial("IN2")+cInvent))
				If lAuto
					Conout('Não existem produtos a serem inventariados, que atendam aos filtros cadastrado para o plano ')
				Else
					Help( ,, 'A03GerIn2',, STR0039 + cInvent + '. ' + STR0045,1,0)// 'Não existem produtos a serem inventariados, que atendam aos filtros cadastrado para o plano '
				EndIf
				lRet:= .F.
			Endif
		EndIf
	Else
		cArquivo := 'INV' + cInvent + RetCodUsr()
		If MsFile(cArquivo,Nil,__cRDD)
			TcDelFile(cArquivo)	
			FErase(cArquivo+GetDBExtension())	
			TCRefresh(cArquivo)    
		Endif
		
		cArquivo := 'INV' + cInvent + RetCodUsr()
		cAlias:=GetNextAlias()
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .T., .F.)
		COPY TO &cArquivo VIA "TOPCONN"
		dbCloseArea()

		dbUseArea(.T., "TOPCONN", cArquivo , cArquivo, .T., .F.)
		DBCreateIndex(cArquivo+"1","INV_CODPRO+INV_LOCAL+INV_LOTECT+INV_NUMLOT+INV_LOCALI+INV_NUMSER")
		Set Index To (cArquivo+"1")
		DBClearIndex()
		DbCloseArea()
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .T., .F.)
	EndIf
Else
	cQueryIn2 := cQuery
EndIf

//Busca inventários que ainda não estejam em apuração de itens ou Execução de contagens para excluir os itens que acabaram de ser contemplados
If lRet
	EstVlNewInv(cInvent)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A001VldAct
Validação de ativação do modelo

@author guilherme.pimentel
@since  18/11/2015
@version 1.0

@return lRet
/*/
//-------------------------------------------------------------------
Function A001VldAct(oModel)
Local lRet := .T.

If (oModel:GetOperation() == MODEL_OPERATION_DELETE) .And. !(INF->INF_SITUAC == '00' .Or. INF->INF_SITUAC == '01')
	Help("",1,'Help!',, STR0040,4,1) //'Não é possível excluir Inventários que não estejam em Elaboração ou Execução.'
	lRet := .F.
EndIf 

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A001Active(oModel )
Activate do modelo

@author Leandro Heilig
@since  08/09/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function A001Active( oModel )
Local oMdlIn51	:= oModel:GetModel('IN5DETAIL01')
Local oMdlInG1	:= oModel:GetModel('INGDETAIL01')
Local oMdlIn52	:= oModel:GetModel('IN5DETAIL02')
Local nOperation	:= oModel:GetOperation()
Local cQuery		:= "" 	
Local cAliasIN0	:= getNextAlias()
Local cAliasING	:= ""
Local nLinSup		:= 0
Local nLinOpe		:= 0
Local nLinING		:= 0
Local lRet			:= .T.
Local lCopia		:= IsInCallStack("Est05Copy")

//Carga da equipe padrão
If (nOperation == MODEL_OPERATION_INSERT) .And. !lCopia
	cQuery:="SELECT * FROM "+RetSQLName("IN0")+" IN0 "
	cQuery+=" WHERE IN0.D_E_L_E_T_ = '' " 
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasIN0)
	While !(cAliasIN0)->(EOF())
	
		If (cAliasIN0)->IN0_TIPOEQ == '01'
			nLinOpe++
			If nLinOpe<>1
				oMdlIn51:AddLine()
			Endif
		Else
			nLinSup++
			If nLinSup<>1
				oMdlIn52:AddLine()
			Endif
		Endif		
		
		If (cAliasIN0)->IN0_TIPOEQ == '01'
			oMdlIn51:LoadValue('IN5_CODUSU',(cAliasIN0)->IN0_CODUSU)
			oMdlIn51:LoadValue('IN5_DESCRI',(cAliasIN0)->IN0_DESCRI)
			oMdlIn51:LoadValue('IN5_LOCAIS',(cAliasIN0)->IN0_LOCAIS)
			oMdlIn51:LoadValue('IN5_ESTRUT',(cAliasIN0)->IN0_ESTRUT)
			oMdlIn51:LoadValue('IN5_ENDERE',(cAliasIN0)->IN0_ENDERE)
			
			cQuery:="SELECT * FROM "+RetSQLName("ING")+" ING "
			cQuery+=" WHERE ING.D_E_L_E_T_ = '' AND ING.ING_CODUSU = '" + (cAliasIN0)->IN0_CODUSU + "'" 
			cQuery+=" AND ING.ING_CODINV = '" + Space(TamSX3("ING_CODINV")[1])+"'"
			cQuery+=" AND ING.ING_FILIAL = '" + xFilial('ING') + "'"
			
			cAliasING	:= getNextAlias()
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasING)
			While !(cAliasING)->(EOF())
				nLinING++
				If nLinING<>1
					oMdlInG1:AddLine()
				EndIf
				
				oMdlInG1:LoadValue('ING_CODCFG',(cAliasING)->ING_CODCFG)
				oMdlInG1:LoadValue('ING_SEQUEN',(cAliasING)->ING_SEQUEN)
				oMdlInG1:LoadValue('ING_POSIC' ,(cAliasING)->ING_POSIC)
				
				(cAliasING)->(dbSkip())
			EndDo
			
			(cAliasING)->(DbCloseArea())
			
		Else
			oMdlIn52:LoadValue('IN5_CODUSU',(cAliasIN0)->IN0_CODUSU)
			oMdlIn52:LoadValue('IN5_DESCRI',(cAliasIN0)->IN0_DESCRI)	
		EndIf
		(cAliasIN0)->(dbSkip())
	EndDo
	(cAliasIN0)->(dbCloseArea())
	oMdlIn51:GoLine(1)
	oMdlIn52:GoLine(1)
	If oMdlInG1 <> Nil 
	oMdlInG1:GoLine(1)
	EndIf
EndIf	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A001Canc(cInvent)
Cancelar o Bloqueio do inventário caso o iventário esteja em execução.
@author Leonardo Quintania
@since  08/09/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------	
Function A001Canc(cInvent,cAliasIN,cPlanilha,cCodOpe)
Local lRet      := .T.
Local cCodInv   := cInvent
Local cQuery    := ""
Local cAliasIN2 := GetNextAlias()
Local cAliasSDC := GetNextAlias()

Local cTabIn    := ""
Local cDoc      := ""
Local cProd     := ""
Local cLocal    := "" 
Local cLote     := ""
Local cSubL     := "" 
Local cLocali   := ""
Local cNumSer   := ""
Local cOri      := ""

Default cAliasIN	:= "IN2"
Default cPlanilha	:= ""
Default cCodOpe	:= ""

cTabIn:= RetSQLName(cAliasIN)

//+----------------------------------------------------------------
//Para produtos sem controle de lote e sem controle de localização:
//+----------------------------------------------------------------		
cQuery := "UPDATE "+ RetSQLName("SB2")+" SET B2_DTINV ='' , B2_DINVFIM  = '' " 	
cQuery += "WHERE B2_FILIAL ='"+xFilial("SB2")+"' AND B2_DTINV<>'' AND B2_DINVFIM='20491231' " 
cQuery += "AND B2_COD IN "			
cQuery += "	 ( SELECT " + cAliasIN + "." + cAliasIN + "_CODPRO FROM "+cTabIn+" " + cAliasIN + " ,"+RetSQLName("SB2")+" SB2 "  
cQuery += "	     WHERE " + cAliasIN + "." + cAliasIN + "_FILIAL = SB2.B2_FILIAL "
cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_CODINV= '"+cCodInv+"' " 
cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_CODPRO = SB2.B2_COD "
cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_LOCAL =  SB2.B2_LOCAL "		
cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_LOCALI= '' " 
cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_LOTECT='' "
If cAliasIN == "IN4"
	cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_PLANIL= '" + cPlanilha + "' "
	cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_CODOPE= '" + cCodOpe + "' "
EndIf 
cQuery += "        AND " + cAliasIN + ".D_E_L_E_T_='' ) " 			

If TcSqlExec(cQuery) <> 0
	Help( ,, 'Help',, STR0041 + TCSQLError() +'  ', 1, 0 ) // 'Erro durante a cancelamento do inventário da tabela SB2 '
	lRet:= .F.
Else
	cQuery:=""
	//+-------------------------------------------------------
	//  produtos com controle de lote (com ou sem localização)
	//+-------------------------------------------------------
	cQuery	:= " SELECT " + cAliasIN + "." + cAliasIN + "_FILIAL, " + cAliasIN + "." + cAliasIN + "_CODINV," + cAliasIN + "." + cAliasIN + "_CODPRO, " + cAliasIN + "." + cAliasIN + "_LOCAL, "
	cQuery	+= " " + cAliasIN + "." + cAliasIN + "_LOTECT," + cAliasIN + "." + cAliasIN + "_LOCALI," + cAliasIN + "." + cAliasIN + "_NUMSER, " + cAliasIN + "." + cAliasIN + "_NUMLOT "
	cQuery	+= " FROM "+ cTabIn+" " + cAliasIN + "" 
	cQuery	+= " INNER JOIN "+ RetSqlName("SB8")+" SB8 ON"
	cQuery	+= " " + cAliasIN + "." + cAliasIN + "_FILIAL = SB8.B8_FILIAL AND"
	cQuery	+= " " + cAliasIN + "." + cAliasIN + "_CODPRO = SB8.B8_PRODUTO "
	cQuery	+= " AND " + cAliasIN + "." + cAliasIN + "_LOCAL = SB8.B8_LOCAL "
	cQuery	+= " AND " + cAliasIN + "." + cAliasIN + "_LOTECT = SB8.B8_LOTECTL"
	cQuery	+= " WHERE " + cAliasIN + "." + cAliasIN + "_CODINV='"+cInvent+"' "
	cQuery	+= " AND " + cAliasIN + "." + cAliasIN + "_LOTECT <> '' "
	If cAliasIN == "IN4"
		cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_PLANIL= '" + cPlanilha + "' "
		cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_CODOPE= '" + cCodOpe + "' "
	EndIf
	cQuery	+= " AND " + cAliasIN + ".D_E_L_E_T_ = '' AND SB8.D_E_L_E_T_ = '' "
	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasIN2)

	While (cAliasIN2)->(!Eof())
		
		cDoc  := IIF(cAliasIN == "IN2",(cAliasIN2)->IN2_CODINV,	(cAliasIN2)->IN4_CODINV)
		cProd := IIF(cAliasIN == "IN2",(cAliasIN2)->IN2_CODPRO,	(cAliasIN2)->IN4_CODPRO)
		cLocal:= IIF(cAliasIN == "IN2",(cAliasIN2)->IN2_LOCAL,	(cAliasIN2)->IN4_LOCAL)
		cLote := IIF(cAliasIN == "IN2",(cAliasIN2)->IN2_LOCALI,	(cAliasIN2)->IN4_LOCALI)
		cSubL := IIF(cAliasIN == "IN2",(cAliasIN2)->IN2_LOTECT,	(cAliasIN2)->IN4_LOTECT)  
		
		//-- Delete logico de registros
		cQuery := " UPDATE " + RetSqlName('SDD')
		cQuery += " SET D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_ "
		cQuery += " WHERE "
		cQuery += " DD_FILIAL = '"+xFilial("SDD")+"'"
		cQuery += " AND DD_DOC = '"+cDoc+"' "
		cQuery += " AND DD_PRODUTO = '"+cProd+"' "
		cQuery += " AND DD_LOCAL = '"+cLocal+"' "
		cQuery += " AND DD_LOTECTL = '"+cLote+"' "
		cQuery += " AND DD_NUMLOTE = '"+cSubL+"' "
		cQuery += " AND D_E_L_E_T_ = ' '"
		
		If TcSqlExec(cQuery) <> 0
			UserException( "Erro na exclusão dos bloqueios de lote"+ CRLF + "Processo cancelado..."+ CRLF + TCSqlError() )  //"Erro na exclusão dos bloqueios de lote"##"Processo cancelado..."
			lRet:= .F.
		Else
			ProcSDD(.F.)
		EndIf		
		(cAliasIN2)->(dbSkip())					
	EndDo
	
	If lRet
		//+----------------------------------------------
		// Produtos com controle de localização (apenas)
		//+----------------------------------------------
		cQuery	:= " SELECT " + cAliasIN + "." + cAliasIN + "_FILIAL, " + cAliasIN + "." + cAliasIN + "_CODINV," + cAliasIN + "." + cAliasIN + "_CODPRO, " + cAliasIN + "." + cAliasIN + "_LOCAL, "
		cQuery	+= "		" + cAliasIN + "." + cAliasIN + "_LOTECT,	" + cAliasIN + "." + cAliasIN + "_LOCALI," + cAliasIN + "." + cAliasIN + "_NUMSER "
		cQuery	+= "FROM "+ cTabIn+" " + cAliasIN + "" 
		cQuery	+= "	INNER JOIN "+ RetSqlName("SBF")+" SBF ON "
		cQuery	+= "		" + cAliasIN + "." + cAliasIN + "_FILIAL = SBF.BF_FILIAL AND "
		cQuery	+= "		" + cAliasIN + "." + cAliasIN + "_CODPRO = SBF.BF_PRODUTO "
		cQuery	+= "		AND " + cAliasIN + "." + cAliasIN + "_LOTECT = SBF.BF_LOTECTL "
		cQuery	+= "		AND " + cAliasIN + "." + cAliasIN + "_LOCALI = SBF.BF_LOCALIZ "
		cQuery	+= "	WHERE " + cAliasIN + "." + cAliasIN + "_CODINV='"+cInvent+"' "
		cQuery	+= "		AND " + cAliasIN + "." + cAliasIN + "_LOCALI='' AND " + cAliasIN + "." + cAliasIN + "_LOTECT <>'' " 
		If cAliasIN == "IN4"
			cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_PLANIL= '" + cPlanilha + "' "
			cQuery += "        AND " + cAliasIN + "." + cAliasIN + "_CODOPE= '" + cCodOpe + "' "
		EndIf
		
		cQuery	+= "		AND " + cAliasIN + ".D_E_L_E_T_ = '' AND SBF.D_E_L_E_T_ = '' "
			
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSDC)
				
		While (cAliasSDC)->(!Eof())
			cProd 	:= IIF(cAliasIN == "IN2",(cAliasSDC)->IN2_CODPRO,(cAliasSDC)->IN4_CODPRO)
			cLocal	:= IIF(cAliasIN == "IN2",(cAliasSDC)->IN2_LOCAL,	(cAliasSDC)->IN4_LOCAL)
			cLote 	:= IIF(cAliasIN == "IN2",(cAliasSDC)->IN2_LOTECT,(cAliasSDC)->IN4_LOTECT)
			cSubL 	:= IIF(cAliasIN == "IN2",(cAliasSDC)->IN2_NUMLOT,(cAliasSDC)->IN4_NUMLOT)
			cLocali:= IIF(cAliasIN == "IN2",(cAliasSDC)->IN2_LOCALI,(cAliasSDC)->IN4_LOCALI) 
			cNumSer:= IIF(cAliasIN == "IN2",(cAliasSDC)->IN2_NUMSER,(cAliasSDC)->IN4_NUMSER)      
			cOri  	:= "IN1"
			
			//-- Delete logico de registros
			cQuery := " UPDATE " + RetSqlName('SDC') 
			cQuery += " SET D_E_L_E_T_ = '*', R_E_C_D_E_L_ = R_E_C_N_O_ "
			cQuery += " WHERE "
			cQuery += " DC_FILIAL = '"+xFilial("SDC")+"'"
			cQuery += " AND DC_PRODUTO = '"+cProd+"' "
			cQuery += " AND DC_LOCAL = '"+cLocal+"' "
			cQuery += " AND DC_LOTECTL = '"+cLote+"' "
			cQuery += " AND DC_NUMLOTE = '"+cSubL+"' "
			cQuery += " AND DC_LOCALIZ = '"+cLocali+"' "
			cQuery += " AND DC_NUMSERI = '"+cNumSer+"' "
			cQuery += " AND DC_ORIGEM = '"+cOri+"' "
			cQuery += " AND D_E_L_E_T_ = ' '"
			
			If TcSqlExec(cQuery) <> 0
				UserException( "Erro na exclusão dos bloqueios de lote"+ CRLF + "Processo cancelado..."+ CRLF + TCSqlError() )  //"Erro na exclusão dos bloqueios de lote"##"Processo cancelado..."
				lRet:= .F.
			EndIf
			(cAliasSDC)->(dbSkip())
		EndDo
	EndIf													   
Endif		
		
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} A001GerIn4( )
Efetua criação da tabela IN4 com contagens a serem feitas.
@author Leonardo Quintania
@since  16/12/2015
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------	

Function A001GerIn4(cOpera)
Local cInvent		:= INF->INF_CODINV
Local cTableIN2 	:= RetSqlName("IN2")
Local cTableIN4 	:= RetSqlName("IN4")
Local cQuery		:= ""
Local nTamCont	:= TamSx3("INE_CODCON")[1]
Local nI			:= 0
Local lRet			:= .T.

Default cOpera	:= ""

For nI:= 1 To IN1->IN1_QTDCON
	
	If lRet
		//-- Insere Itens
		cQuery := "INSERT INTO " + cTableIN4
		cQuery +=	"(IN4_FILIAL,IN4_CODINV,IN4_DTREFE,IN4_CODCON,IN4_CODPRO,IN4_LOCAL "
		cQuery +=	",IN4_LOTECT,IN4_NUMLOT "
		cQuery +=	",IN4_LOCALI,IN4_NUMSER "
		cQuery +=	",IN4_SITUAC "
		cQuery +=	" ) "
		
		cQuery +=	" SELECT "
		cQuery +=	" '"+xFilial("IN2")+"' FILIAL "
		cQuery +=	" ,'"+cInvent+"' CODINV "
		cQuery +=	" ,"+DTOS(INF->INF_DTREFE)+" DTREFE "
		cQuery +=	" ,'" + StrZero(nI,nTamCont) + "' IN2_CODCON "
		cQuery +=	" ,IN2.IN2_CODPRO "
		cQuery +=	" ,IN2.IN2_LOCAL "
		cQuery +=	" ,IN2.IN2_LOTECT, IN2.IN2_NUMLOT "
		cQuery +=	" ,IN2.IN2_LOCALI, IN2.IN2_NUMSER"
		//cQuery +=	" ,'2' SITUAC "
		cQuery +=	" ,'0' SITUAC " //Não iniciada
		
		cQuery += " FROM " + cTableIN2 + " IN2 WHERE IN2.IN2_CODINV = '" + cInvent + "' " 
		cQuery += " AND IN2.IN2_GERADO = 'F' "
		cQuery += " AND IN2.D_E_L_E_T_ = '' "
		
		If ( TCSqlExec( cQuery ) < 0)
			FWWriteLog( cTableIN4, TCSQLError(), 1, .F.  )
			lRet:= .F.	
		EndIf
	EndIf
	
Next nI

If lRet
		cQuery := "UPDATE "+ RetSQLName("IN2")+" SET IN2_GERADO = 'T' " 	
		cQuery += "WHERE IN2_CODINV = '" + cInvent + "' AND IN2_GERADO = 'F'  AND D_E_L_E_T_ = '' " 
		
		If TcSqlExec(cQuery) <> 0
			Help( ,, 'Help',, "Erro durante atualização da tabela IN2" + TCSQLError() +'  ', 1, 0 )
			lRet:= .F.
		EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A001Filtro()
Função para montar tela de expressões, chamada via botão
@author Leandro Heilig
@since  08/09/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function A001Filtro()

Local oView       := FwViewActive()
Local oModel      := FwModelActive()
Local oMdlForm    := oModel:GetModel('IN3DETAIL08')
Local oFWFilter   := FWFilter():New(GetWndDefault())
Local aRelation   := {}
Local cExp        := ""
Local lRet        := .T.

oFWFilter:SetAlias("SB1")
oFWFilter:DisableSave()
oFWFilter:SetSelectedFilter(.T.)

aAdd(aRelation,{.F.,"SB2","Saldos Físico e Financeiro"	,"B1_COD","B2_COD"})	
aAdd(aRelation,{.F.,"SB8","Saldos Pro Lote"				,"B1_COD","B8_PRODUTO"})
aAdd(aRelation,{.F.,"SBF","Saldos por Endereço"			,"B1_COD","BF_PRODUTO"})

oFWFilter:SetRelation(aRelation, { |oFWFilter,cAlias| FWFieldFilter(oFWFilter,cAlias) } ) 
 
If oFWFilter:FilterBar()	
	
	cExp:= oFWFilter:GetExprSQL()	

	oMdlForm:SetValue("IN3_FORMUL",cExp )		
	oView:SetModified(.T.)
   	 	
Endif

oFWFilter:DeActivate()
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A001IN08pv
Função para pré-validação do submodelo de formulas
@author Leandro Heilig
@since  05/10/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function A001IN08pv(oModel, nLine, cAction, cField)
Local lRet := .T.

If cAction == 'CANSETVALUE' .And. cField=='IN3_FORMUL'
	Help( ,, 'Help',, STR0042, 1, 0 ) //Por favor utilize a opção fórmulas, disponível em ações relacionadas
	lRet:=.F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A001Commit
Função de commit

@author Leonardo Quintania
@since  29/10/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function A001Commit(oModel)
Local lRet	:= .T.
Local cCodInv	:= INF->INF_CODINV
Local oModINF	:= oModel:GetModel("INFMASTER")
Local oModIN1	:= oModel:GetModel("IN1DETAIL")

If oModel:GetOperation() == MODEL_OPERATION_DELETE
	If lRet := A001Exclui(cCodInv)
		lRet := FwFormCommit(oModel)
	EndIf
Else
	If !Empty(oModIN1:GetValue("IN1_RECUNI"))
		oModIN1:SetValue("IN1_AUTOMA",.T.)
	Else
		oModIN1:SetValue("IN1_AUTOMA",.F.)
	EndIf
	oModINF:LoadValue("INF_CPLANO",oModIN1:GetValue("IN1_CPLANO"))
	oModIN1:LoadValue("IN1_DTREFE",oModINF:GetValue("INF_DTREFE"))
	lRet:= FwFormCommit(oModel)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A001Exclui
Função para realizar a exclução do Inventario

@author Leonardo Quintania
@since  29/10/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function A001Exclui(cCodInv)
Local cQuery := ''
Local lRet := .T.

cQuery := " DELETE FROM " +RetSQLName("IN2")  
cQuery += " WHERE IN2_FILIAL = '" + xFilial("IN2") + "'"
cQuery += " AND IN2_CODINV= '"+cCodInv+"' " 

If ( TCSqlExec( cQuery ) < 0)
	lRet := .F.
	Help( ,, 'A001Exclui',, STR0043 + TCSQLError() +'  ', 1, 0 ) //Erro durante a exclusão da tabela IN2  
EndIf	   		
		
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} A001RngPer
Função para definir o range do periodo escolhido

@author Leonardo Quintania
@since  06/11/2015
@version 1.0
@return nRange
/*/
//-------------------------------------------------------------------

Function A001RngPer (cOpc)

Local nRange := 0

Do Case
	case cOpc=='1' // dia anterior
		nRange := INF->INF_DTREFE - 1
	case cOpc=='2'// semana anterior
		nRange := INF->INF_DTREFE - 7
	case cOpc=='3'//quizena anterior
		nRange := INF->INF_DTREFE - 15
	case cOpc=='4' //mes anterior
		nRange := monthSub(INF->INF_DTREFE,1)
	case cOpc=='5'//trimestre anterior
		nRange := monthSub(INF->INF_DTREFE,3)
	case cOpc=='6'// semestre anterior
		nRange := monthSub(INF->INF_DTREFE,6)
	case cOpc=='7'// ano anterior
		nRange := YearSub(INF->INF_DTREFE,1)
End Case

Return nRange

//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX2
Ajustes gerais do SX2

@author guilherme.pimentel

@since  06/11/2015
@version 1.0
@return nRange
/*/
//-------------------------------------------------------------------
Static Function AjustaSX2()
Local aArea    := SX2->(GetArea())

SX2->(dbSetOrder(1))

If SX2->(dbSeek("IN2"))
	If SX2->X2_AUTREC == "2" 
		RecLock("SX2",.F.)
		SX2->X2_AUTREC := "1"
		MsUnlock()
	EndIf 
EndIf   

If SX2->(dbSeek("IN4"))
	If SX2->X2_AUTREC == "2" 
		RecLock("SX2",.F.)
		SX2->X2_AUTREC := "1"
		MsUnlock()
	EndIf 
EndIf    

If SX2->(dbSeek("IN5"))
	If SX2->X2_AUTREC == "2" 
		RecLock("SX2",.F.)
		SX2->X2_AUTREC := "1"
		MsUnlock()
	EndIf 
EndIf

If SX2->(dbSeek("INE"))
	If SX2->X2_AUTREC == "2" 
		RecLock("SX2",.F.)
		SX2->X2_AUTREC := "1"
		MsUnlock()
	EndIf 
EndIf

If SX2->(dbSeek("INF"))
	If SX2->X2_AUTREC == "2" 
		RecLock("SX2",.F.)
		SX2->X2_AUTREC := "1"
		MsUnlock()
	EndIf 
EndIf

If SX2->(dbSeek("SDD"))
	If SX2->X2_AUTREC == "2" 
		RecLock("SX2",.F.)
		SX2->X2_AUTREC := "1"
		MsUnlock()
	EndIf 
EndIf     

RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} Est01WnRpD()
When do campo IN1_REPDIV

@since  01/02/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function Est01WnRpD()
Local lRet := FwFldGet("IN1_QTDCON") == 1
Local oView
Local oModel
Local oModelIN1

If !lRet
	oModel	:= FwModelActive()
	oView	:= FwViewActive()
	oModelIN1 := oModel:GetModel("IN1DETAIL")
	oModelIN1:LoadValue("IN1_REPDIV",.F.)
	oModelIN1:LoadValue("IN1_REPSUP",.F.)
	If oView:IsActive()
		oView:Refresh()
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Est01WnRpS()
When do campo IN1_REPSUP

@since  01/02/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function Est01WnRpS()
Local lRet := FwFldGet("IN1_REPDIV")
Local oView
Local oModel
Local oModelIN1

If !lRet .And. FwFldGet("IN1_REPSUP")
	oModel	:= FwModelActive()
	oView	:= FwViewActive()
	oModelIN1 := oModel:GetModel("IN1DETAIL")
	oModelIN1:LoadValue("IN1_REPSUP",.F.)
	If oView:IsActive()
		oView:Refresh()
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Est01GtRec()
Gatilho para calcular a data da próxima execução

@since  16/02/2016
@version 1.0
@return dDtExeP
/*/
//--------------------------------------------------------------------
Function Est01GtRec()
Local oModel	:= FwModelActive()
Local cModINF := iif(oModel:GetId() == "ESTA001","INFMASTER","INFDETAIL01") //pode ser chamado do ESTA005 também
Local cModIN1 := iif(oModel:GetId() == "ESTA001","IN1DETAIL","IN1MASTER") //pode ser chamado do ESTA005 também
Local oModINF	:= oModel:GetModel(cModINF)
Local oModIN1	:= oModel:GetModel(cModIN1)
Local cBase	:= "M"
Local cRecUni	:= oModIN1:GetValue("IN1_RECUNI")
Local nDias	:= 0
Local nRecPrz	:= oModIN1:GetValue("IN1_RECPRZ")
Local dDtExeU	:= oModIN1:GetValue("IN1_DTEXEU")
Local dDtExeP	:= oModIN1:GetValue("IN1_DTEXEP")
Local dDtRefe	:= oModINF:GetValue("INF_DTREFE")

If !(Empty(cRecUni)) .And. !(Empty(nRecPrz))
	If Empty(dDtRefe)
		dDtRefe := oModIN1:GetValue("IN1_DTREFE")
		oModINF:SetValue("INF_DTREFE",dDtRefe)		
	EndIf	
	If Empty(dDtExeU)
		oModIN1:SetValue("IN1_DTEXEU",dDtRefe)
		dDtExeU := dDtRefe
	EndIf
	Do Case
		Case cRecUni == "2"
			cBase := "M"
		Case cRecUni == "3"
			cBase := "A"
	EndCase
	If cRecUni <> "1"
		nDias := EstBissest(nRecPrz,dDtRefe,cBase)
	Else
		nDias := nRecPrz
	EndIf
	dDtExeP := dDtExeU + nDias
Else
	dDtExeP := CtoD("  /  /    ")
EndIf 

Return dDtExeP

//-------------------------------------------------------------------
/*/{Protheus.doc} Est01WnRec()
When dos campos IN1_RECUNI e IN1_RECPRZ

@since  16/02/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function Est01WnRec()
Local lRet := !(Empty(FwFldGet("INF_CODINV"))) .And. (!(Empty(FwFldGet("INF_DTREFE"))) .Or. !(Empty(FwFldGet("IN1_DTREFE"))))

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} A001GerINB()
Realiza a geração da tabela INB

@since  16/02/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function A001GerINB()
Local cInvent	:= INF->INF_CODINV
Local cQuery	:= ""

Local lRet		:= .T.

cQuery := "INSERT INTO "+RetSqlName("INB") 
cQuery +=	"(INB_FILIAL,INB_CODINV,INB_CODPRO,INB_FILORI,INB_LOCAL,INB_LOCALI,INB_NSERIE,INB_LOTECT,INB_NUMLOT,INB_QUANT,INB_SALDO,INB_CUSTO,INB_CM1) "
cQuery	+= " SELECT '" + xFilial("INB") + "' INB_FILIAL"
cQuery +=	" ,'"+INF->INF_CODINV+"' INB_CODINV "
cQuery +=	" ,IN4_CODPRO"
cQuery +=	" ,'" + cFilAnt + "' INB_FILORI""
cQuery +=	" ,IN4_LOCAL"
cQuery +=	" ,IN4_LOCALI"
cQuery +=	" ,IN4_NUMSER"
cQuery +=	" ,IN4_LOTECT"
cQuery +=	" ,IN4_NUMLOT"
cQuery +=	" ,IN4_SOBRAQ"
cQuery +=	" ,IN4_SOBRAQ"
cQuery +=	" ,IN4_SOBRAC"
cQuery +=	" ,B2_CM1"
cQuery +=	" FROM " + RetSqlName("IN4") + " IN4 "
cQuery +=	" INNER JOIN " +RetSqlName("SB2")+ " SB2 "
cQuery +=	"   ON IN4.IN4_CODPRO = SB2.B2_COD "
cQuery +=	"   AND IN4.IN4_LOCAL = SB2.B2_LOCAL "
cQuery +=	" WHERE IN4_CODINV = '" + cInvent + "' " 
cQuery +=	" AND (IN4_SOBRAQ > 0 OR IN4_SOBRAC > 0) AND IN4_CONTOK = '01' "

If ( TCSqlExec( cQuery ) < 0)
	FWWriteLog( RetSqlName("INB"), TCSQLError(), 1, .F.  )
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A001GerINH()
Realiza a geração da tabela INH

@since  16/02/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function A001GerINH()
Local cInvent	:= INF->INF_CODINV
Local cQuery	:= ""

Local lRet		:= .T.

cQuery := "INSERT INTO "+RetSqlName("INH") 
cQuery +=	"(INH_FILIAL,INH_CODINV,INH_CODPRO,INH_FILORI,INH_LOCAL,INH_LOCALI,INH_NSERIE,INH_LOTECT,INH_NUMLOT,INH_QUANT,INH_SALDO,INH_CUSTO,INH_CM1) "
cQuery	+= " SELECT '" + xFilial("INH") + "' INB_FILIAL"
cQuery +=	" ,'"+INF->INF_CODINV+"' INH_CODINV "
cQuery +=	" ,IN4_CODPRO"
cQuery +=	" ,'" + cFilAnt + "' INB_FILORI""
cQuery +=	" ,IN4_LOCAL"
cQuery +=	" ,IN4_LOCALI"
cQuery +=	" ,IN4_NUMSER"
cQuery +=	" ,IN4_LOTECT"
cQuery +=	" ,IN4_NUMLOT"
cQuery +=	" ,IN4_FALTAQ"
cQuery +=	" ,IN4_FALTAQ"
cQuery +=	" ,IN4_FALTAC"
cQuery +=	" ,B2_CM1"
cQuery +=	" FROM " + RetSqlName("IN4") + " IN4 "
cQuery +=	" INNER JOIN " +RetSqlName("SB2")+ " SB2 "
cQuery +=	"   ON IN4.IN4_CODPRO = SB2.B2_COD "
cQuery +=	"   AND IN4.IN4_LOCAL = SB2.B2_LOCAL "
cQuery +=	" WHERE IN4_CODINV = '" + cInvent + "' " 
cQuery +=	" AND (IN4_FALTAQ > 0 OR IN4_FALTAC > 0) AND IN4_CONTOK = '01' "

If ( TCSqlExec( cQuery ) < 0)
	FWWriteLog( RetSqlName("INH"), TCSQLError(), 1, .F.  )
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A001VldCont()
Validação da quantidade de contagens validas VS quantidade de produtos

@since  16/02/2016
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Function A001VldCont(cInvent)
Local lRet 		:= .T.
Local cAliasTMP	:= GetNextAlias()
Local nQtdMark	:= 0
Local nQtd			:= 0

BeginSQL Alias cAliasTMP

	SELECT COUNT(1) QTDMARCADA
	FROM %Table:IN4%
	WHERE IN4_CODINV = %Exp:cInvent%
	AND IN4_CONTOK = '01' AND %NotDel%

EndSQL

nQtdMark := (cAliasTMP)->QTDMARCADA
(cAliasTMP)->(dbCloseArea())

BeginSQL Alias cAliasTMP

	SELECT
	  COUNT(*) QTD
	FROM %Table:IN4% IN4
	WHERE IN4.IN4_CODINV = %Exp:cInvent%
	AND IN4.IN4_CODCON = (SELECT
	  MIN(IN4M.IN4_CODCON)
	FROM %Table:IN4% IN4M
	WHERE IN4M.IN4_CODINV = %Exp:cInvent%
	AND IN4M.IN4_CODPRO = IN4.IN4_CODPRO
	AND IN4M.IN4_LOCAL = IN4.IN4_LOCAL
	AND IN4M.IN4_LOCALI = IN4.IN4_LOCALI
	AND IN4M.IN4_NUMSER = IN4.IN4_NUMSER
	AND IN4M.IN4_LOTECT = IN4.IN4_LOTECT
	AND IN4M.IN4_NUMLOT = IN4.IN4_NUMLOT
	AND IN4M.%NotDel%)
	AND IN4.%NotDel%

EndSQL

nQtd := (cAliasTMP)->QTD
(cAliasTMP)->(dbCloseArea())

If nQtd # nQtdMark
	Help( ,, 'A001VldCont',, "Existem contagens que ainda não foram executadas.", 1, 0 ) //Existem contagens que ainda não foram executadas.
	lRet:= .F.
EndIf

Return lRet