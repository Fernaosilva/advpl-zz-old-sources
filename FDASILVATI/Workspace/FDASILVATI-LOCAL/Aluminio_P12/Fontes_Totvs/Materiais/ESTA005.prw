#INCLUDE "Protheus.ch"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ESTXDEF.CH"

Static nRecCopia := 0
Static cOperId   := 0

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTA005()
Inventário

@author Bruno.Schmidt
@since  18/08/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function ESTA005()

Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('IN1')
oBrowse:SetDescription('Automação') //Inventário
oBrowse:SetFilterDefault( "IN1->IN1_AUTOMA == .T." )

//Legendas
oBrowse:AddLegend("IN1->IN1_SITUAC == '01' "	,"GREEN"	,'Ativo')		// Ativo
oBrowse:AddLegend("IN1->IN1_SITUAC == '02' "	,"RED"		,'Inativo')	// Inativo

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

Local aRotina := {}

ADD OPTION aRotina Title 'Incluir' 		Action 'A005Inclui'	OPERATION MODEL_OPERATION_INSERT 	ACCESS 0	//"Incluir"
ADD OPTION aRotina Title 'Visualizar' 		Action 'A005Visual'	OPERATION MODEL_OPERATION_VIEW 		ACCESS 0	//"Visualizar"
ADD OPTION aRotina Title 'Alterar' 		Action 'A005Altera()'OPERATION MODEL_OPERATION_UPDATE 	ACCESS 0 	//'Alterar'
ADD OPTION aRotina Title 'Equipe Padrão' 	Action 'A001EQPAD()'	OPERATION MODEL_OPERATION_INSERT 	ACCESS 0  	//"Equipe Padrão"
ADD OPTION aRotina TITLE 'Deletar' 		ACTION "A005Delete()"OPERATION MODEL_OPERATION_DELETE	ACCESS 3 	// Deletar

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

Local oStruIN1	:= FWFormStruct( 1, 'IN1' )
Local oStruIN501	:= FWFormStruct( 1, 'IN5' ,{|cCampo| AllTrim(cCampo) $ "IN5_CODUSU|IN5_DESCRI|IN5_LOCAIS|IN5_ESTRUT|IN5_ENDERE|IN5_CODINV|IN5_CPLANO"	})	// Operador
Local oStruIN502	:= FWFormStruct( 1, 'IN5' ,{|cCampo| AllTrim(cCampo) $ "IN5_CODUSU|IN5_DESCRI|IN5_CODINV|IN5_CPLANO"									})	// Supervisor
Local oStruIN301	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_TIPCOD|IN3_TIPDES"									})	// Filtrar Tipo
Local oStruIN302	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_GRUCOD|IN3_GRUDES|IN3_GRUPRO|IN3_GRUSTA"			})	// Filtrar Grupos
Local oStruIN303	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_CATCOD|IN3_CATSUP|IN3_CATDES"						})	// Filtrar Categoria
Local oStruIN304	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_MIXPRD|IN3_MIXDES"									})	// Filtrar MIX
Local oStruIN305	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ARMCOD|IN3_ARMDES|IN3_ARMTIP"						})	// Filtrar Armazens
Local oStruIN306	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ENDCOD|IN3_ENDDES"									})	// Filtrar Endereços
Local oStruIN307	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ESTCOD|IN3_ESTDES|IN3_ESTTIP"						})	// Filtrar Estruturas
Local oStruIN308	:= FWFormStruct( 1, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_FORCOD|IN3_FORMUL"									})	// Filtrar Formulas
Local oStruINF01	:= FWFormStruct( 1, 'INF')	// Inventários
Local oModel		:= Nil 
		
If !INCLUI
	oStruINF01:AddField( ;                                                  
                            AllTrim('') , ;             // [01] C Titulo do campo
                            AllTrim('') , ;             // [02] C ToolTip do campo
                            'INF_LEGEND' , ;               // [03] C identificador (ID) do Field
                            'C' , ;                     // [04] C Tipo do campo
                            50 , ;                      // [05] N Tamanho do campo
                            0 , ;                       // [06] N Decimal do campo
                            NIL , ;                     // [07] B Code-block de validação do campo
                            NIL , ;                     // [08] B Code-block de validação When do campo
                            NIL , ;                     // [09] A Lista de valores permitido do campo
                            NIL , ;                     // [10] L Indica se o campo tem preenchimento obrigatório
                            { || Est05SetLg('INF_SITUAC') } , ;          // [11] B Code-block de inicializacao do campo
                            NIL , ;                     // [12] L Indica se trata de um campo chave
                            NIL , ;                     // [13] L Indica se o campo pode receber valor em uma operação de update.
                            .T. )                       // [14] L Indica se o campo é virtual
EndIf


//-- Cria a estrutura basica
oModel := MPFormModel():New('ESTA005', /* bPreValidacao*/,/*bPosValidacao*/, { |oModel| A005Commit( oModel ) }/*bCommit*/, /*bCancel*/ )

//--	Adiciona o componente de formulario no model 
oModel:AddFields( 'IN1MASTER', /*cOwner*/  , oStruIN1)

//-- Adiciona Grids e outros Fields Filhos
oModel:AddGrid( 'INFDETAIL01', 'IN1MASTER', oStruINF01) // Inventario

oModel:AddGrid( 'IN5DETAIL01', 'IN1MASTER', oStruIN501) // Operador
oModel:AddGrid( 'IN5DETAIL02', 'IN1MASTER', oStruIN502) // Supervisor

oModel:AddGrid( 'IN3DETAIL01', 'IN1MASTER', oStruIN301) // Tipo
oModel:AddGrid( 'IN3DETAIL02', 'IN1MASTER', oStruIN302) // Grupo
oModel:AddGrid( 'IN3DETAIL03', 'IN1MASTER', oStruIN303) // Categoria
oModel:AddGrid( 'IN3DETAIL04', 'IN1MASTER', oStruIN304) // Mix
oModel:AddGrid( 'IN3DETAIL05', 'IN1MASTER', oStruIN305) // Armazém
oModel:AddGrid( 'IN3DETAIL06', 'IN1MASTER', oStruIN306) // Endereço
oModel:AddGrid( 'IN3DETAIL07', 'IN1MASTER', oStruIN307) // Estrutura
oModel:AddGrid( 'IN3DETAIL08', 'IN1MASTER', oStruIN308,{ |oModel, nLine, cAction, cField| A001IN08pv(oModel, nLine, cAction, cField)}/*Pré-validação*/,/*Pos-validação*/ ) // Filtrar Formula 

//-- Seta relacao entre os grids
oModel:SetRelation('INFDETAIL01', {{'INF_FILIAL','xFilial("INF")'},{'INF_CPLANO','IN1_CPLANO'},{'INF_DTREFE','IN1_DTREFE'}},INF->(IndexKey(1)))

oModel:SetRelation('IN5DETAIL01', {{'IN5_FILIAL','xFilial("IN5")'},{'IN5_CPLANO','IN1_CPLANO'},{'IN5_TIPOEQ','"01"'}},IN5->(IndexKey(1)))
oModel:SetRelation('IN5DETAIL02', {{'IN5_FILIAL','xFilial("IN5")'},{'IN5_CPLANO','IN1_CPLANO'},{'IN5_TIPOEQ','"02"'}},IN5->(IndexKey(1)))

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

oModel:SetDescription('Automação') 

oModel:GetModel( 'IN1MASTER' ):SetDescription("Automação") 

oModel:GetModel('IN5DETAIL01'):SetOptional(.T.)
oModel:GetModel('IN5DETAIL02'):SetOptional(.T.)

oModel:GetModel('IN3DETAIL01'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL02'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL03'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL04'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL05'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL06'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL07'):SetOptional(.T.)
oModel:GetModel('IN3DETAIL08'):SetOptional(.T.)

oModel:GetModel('INFDETAIL01'):SetOptional(.T.)

oModel:GetModel('IN3DETAIL01'):SetUniqueLine({"IN3_TIPCOD"})
oModel:GetModel('IN3DETAIL02'):SetUniqueLine({"IN3_GRUCOD"})
oModel:GetModel('IN3DETAIL03'):SetUniqueLine({"IN3_CATCOD"})
oModel:GetModel('IN3DETAIL04'):SetUniqueLine({"IN3_MIXPRD"})
oModel:GetModel('IN3DETAIL05'):SetUniqueLine({"IN3_ARMCOD"})
oModel:GetModel('IN3DETAIL06'):SetUniqueLine({"IN3_ENDCOD"})
oModel:GetModel('IN3DETAIL07'):SetUniqueLine({"IN3_ESTCOD"})
oModel:GetModel('IN3DETAIL08'):SetUniqueLine({"IN3_FORCOD"})

oModel:GetModel( "INFDETAIL01"):SetOnlyQuery ( .T. )

oModel:SetActivate({|oModel| A001Active(oModel ),Est05LdINF(oModel)})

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

Local oModel     := FWLoadModel( 'ESTA005' )

Local oStruIN1	:= FWFormStruct( 2, 'IN1' ,{|cCampo|	!AllTrim(cCampo) $ "IN1_PRODMV|IN1_PRODTP|IN1_CUSMED|IN1_CUSUNI|IN1_ENDDOC|IN1_SITUAC|IN1_AUTOMA"	})
Local oStruIN101 := FWFormStruct( 2, 'IN1' ,{|cCampo|	 AllTrim(cCampo) $ "IN1_PRODMV|IN1_PRODTP|IN1_CUSMED|IN1_CUSUNI|IN1_ENDDOC"				})

Local oStruIN501 := FWFormStruct( 2, 'IN5' ,{|cCampo| AllTrim(cCampo) $ "IN5_CODUSU|IN5_DESCRI|IN5_LOCAIS|IN5_ESTRUT|IN5_ENDERE"	         })
Local oStruIN502 := FWFormStruct( 2, 'IN5' ,{|cCampo| AllTrim(cCampo) $ "IN5_CODUSU|IN5_DESCRI"										            })

Local oStruIN301 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_TIPCOD|IN3_TIPDES"														})	// Filtrar Tipo
Local oStruIN302 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_GRUCOD|IN3_GRUDES|IN3_GRUPRO|IN3_GRUSTA"		                	})	// Filtrar Grupos
Local oStruIN303 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_CATCOD|IN3_CATSUP|IN3_CATDES"				                		})	// Filtrar Categoria
Local oStruIN304 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_MIXPRD|IN3_MIXDES"						                  		  	})	// Filtrar MIX	
Local oStruIN305 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ARMCOD|IN3_ARMDES|IN3_ARMTIP"			                			})	// Filtrar Armazens
Local oStruIN306 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ENDCOD|IN3_ENDDES"				            							})	// Filtrar Endereços
Local oStruIN307 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_ESTCOD|IN3_ESTDES|IN3_ESTTIP"				            				})	// Filtrar Estruturas
Local oStruIN308 := FWFormStruct( 2, 'IN3' ,{|cCampo| AllTrim(cCampo) $ "IN3_FORCOD|IN3_FORMUL"							            				})	// Filtrar Formulas

Local oStruINF01 := FWFormStruct( 2, 'INF' ,{|cCampo| AllTrim(cCampo) $ "INF_CODINV|INF_DTEXEC|INF_SEQUEN|INF_LEGEND"							           	})	// Filtrar Formulas
Local oView		:= Nil

Local cFolder	:= ""
Local nX		:= 0
local aCpoIN11	:= {}
local aCpoIN12	:= {}

If !INCLUI
	oStruINF01:AddField( ;                                                            // Ord. Tipo Desc.
                                                   'INF_LEGEND' , ;                    // [01] C Nome do Campo
                                                   '00' , ;                         // [02] C Ordem
                                                   AllTrim('') , ;                       // [03] C Titulo do campo
                                                   AllTrim( 'Teste Bitmap' ) , ;       // [04] C Descrição do campo
                                                   { 'teste bitmap' } , ;           // [05] A Array com Help
                                                   'C' , ;                          // [06] C Tipo do campo
                                                   '@BMP' , ;                       // [07] C Picture
                                                   NIL , ;                          // [08] B Bloco de Picture Var
                                                   '' , ;                           // [09] C Consulta F3
                                                   .F. , ;                          // [10] L Indica se o campo é evitável
                                                   NIL , ;                          // [11] C Pasta do campo
                                                   NIL , ;                          // [12] C Agrupamento do campo
                                                   NIL , ;                          // [13] A Lista de valores permitido do campo (Combo)
                                                   NIL , ;                          // [14] N Tamanho Maximo da maior opção do combo
                                                   NIL , ;                          // [15] C Inicializador de Browse
                                                   .T. , ;                          // [16] L Indica se o campo é virtual
                                                   NIL )                            // [17] C Picture Variável
EndIf


oView := FWFormView():New()

//-- Verifica parametros e tabelas pra visualização das folders
cFolder:= ESTXVISFLD()

//-- Associa o View ao Model
oView:SetModel( oModel )

//-- Insere os componentes na view
oView:AddField( 'VIEW_IN1'	, oStruIN1,	'IN1MASTER' )
oView:AddField( 'VIEW_IN101', oStruIN101, 'IN1MASTER' )

//--Insere os Gris na View

oView:AddGrid( 'VIEW_IN501', oStruIN501, 'IN5DETAIL01')
oView:AddGrid( 'VIEW_IN502', oStruIN502, 'IN5DETAIL02')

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

If cOperId == OP_VIS
	oView:AddGrid( 'VIEW_INF01', oStruINF01, 'INFDETAIL01')
Endif

If !("3" $ cFolder)
	oStruIN101:RemoveField("IN1_ENDDOC")
EndIf

//-- Cria os Box's
oView:CreateHorizontalBox( 'CABEC'	,40)
oView:CreateHorizontalBox( 'FOLDER' ,60)

//-- Cria a pasta e planilhas da Manutencao de Contratos
oView:CreateFolder('FLDTP01','FOLDER')

//--Aba Inventários
If cOperId == OP_VIS
	oView:AddSheet('FLDTP01','GRDTP12','Inventários') 												
	oView:CreateHorizontalBox('Inventários'	,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP12')
Endif	

//--Aba Equipe
oView:AddSheet('FLDTP01','GRDTP01','Equipe') 
											
oView:CreateHorizontalBox('Equipe',100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP01')	

oView:CreateFolder('FL01','Equipe')

oView:AddSheet('FL01','Operador'	,'Operador') //
oView:AddSheet('FL01','Supervisor'	,'Supervisor') //

oView:CreateHorizontalBox('Operador'  ,100,/*owner*/,/*lUsePixel*/,'FL01','Operador'  )
oView:CreateHorizontalBox('Supervisor',100,/*owner*/,/*lUsePixel*/,'FL01','Supervisor')

//--Aba Filtros Padrões
oView:AddSheet('FLDTP01','GRDTP03','Filtros Padrões')//								
oView:CreateHorizontalBox('Filtro Padrao'			,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP03')	

//--Aba Filtrar Tipos
oView:AddSheet('FLDTP01','GRDTP04','Filtrar Tipos') //													
oView:CreateHorizontalBox('Filtrar Tipos'			,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP04')	

//--Aba Filtrar Grupos
oView:AddSheet('FLDTP01','GRDTP05','Filtrar Grupos') //													
oView:CreateHorizontalBox('Filtrar Grupos'		,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP05')	

//--Aba Filtrar Categorias
oView:AddSheet('FLDTP01','GRDTP06','Filtrar Categorias') //													
oView:CreateHorizontalBox('Filtrar Categorias'	,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP06')	

//--Aba Filtrar MIX
If "1" $ cFolder 
	oView:AddSheet('FLDTP01','GRDTP07','Filtrar MIX') //												
	oView:CreateHorizontalBox('Filtrar MIX'		,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP07')	
Endif

//--Aba Filtrar Armazens
oView:AddSheet('FLDTP01','GRDTP08','Filtrar Armazém	')	//											
oView:CreateHorizontalBox('Filtro Armazen'		,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP08')	

	//--Aba Filtrar Endereços	
If "2" $ cFolder 
	oView:AddSheet('FLDTP01','GRDTP09','Filtrar Endereços')	//											
	oView:CreateHorizontalBox('Filtro Endereços'	,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP09')	
EndIf

//--Aba Filtrar Estruturas
If "3" $ cFolder 
	oView:AddSheet('FLDTP01','GRDTP10','Filtar Estruturas') //												
	oView:CreateHorizontalBox('Filtro Estruturas'	,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP10')
Endif	

//--Aba Filtrar Formula
oView:AddSheet('FLDTP01','GRDTP11','Fórmulas') //													
oView:CreateHorizontalBox('Filtro Formula'		,100,/*owner*/,/*lUsePixel*/,'FLDTP01','GRDTP11')	

If cOperId == OP_VIS
	oView:SetOwnerView( 'VIEW_INF01', 'Inventários')
Endif

//-- Associa os componentes Cabecalio
oView:SetOwnerView( 'VIEW_IN1'	, 'CABEC')

//-- Associa os componentes Corpo
oView:SetOwnerView( 'VIEW_IN501', 'Operador'				)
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

If "3" $ cFolder 
	oView:SetOwnerView( 'VIEW_IN307', 'Filtro Estruturas')
Endif
	
oView:SetOwnerView( 'VIEW_IN308', 'Filtro Formula'		)

// Grupos da tela
oStruIN1:AddGroup( "GRP1" , "Automação", "" , 2 )
oStruIN1:AddGroup( "GRP2" , "Parâmetros", "" , 2 )

aCpoIN11 := {"IN1_RECUNI","IN1_RECPRZ","IN1_DTEXEU","IN1_DTEXEP"}
aCpoIN12 := {"IN1_CPLANO","IN1_DTREFE","IN1_BLQEST","IN1_MTCONT","IN1_QTDCON","IN1_REPDIV","IN1_REPSUP","IN1_SUGCOM","IN1_COMPLO","IN1_PROAJU","IN1_CATEGO","IN1_INDFAL"}

For nX := 1 to Len(aCpoIN11)
	oStruIN1:SetProperty( aCpoIN11[nX], MVC_VIEW_GROUP_NUMBER, "GRP1" )
Next nX

For nX := 1 to Len(aCpoIN12)
	oStruIN1:SetProperty( aCpoIN12[nX], MVC_VIEW_GROUP_NUMBER, "GRP2" )
Next nX

oView:AddIncrementField('VIEW_IN308' , 'IN3_FORCOD' 		)

oView:addUserButton("Formula","Formula",{||A001Filtro()})
oView:AddUserButton("Legenda","Legenda",{|oView|Est05Leg()})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} A005Visual()
Visualiza a Automação

@author Totvs
@since  03/02/2016
@version 1.0
@return aRotina
/*/
//-------------------------------------------------------------------	
Static Function A005Visual()

cOperId   := OP_VIS
FWExecView ('Visualizar', "ESTA005", MODEL_OPERATION_VIEW,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} A005Inclui()
Inclui uma Automação

@author Totvs
@since  03/02/2016
@version 1.0
@return aRotina
/*/
//-------------------------------------------------------------------	
Static Function A005Inclui()

cOperId   := OP_INC
FWExecView ('Incluir', "ESTA005", MODEL_OPERATION_INSERT,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )

Return NIL
//-------------------------------------------------------------------
/*/{Protheus.doc} A005Altera()
Alteração de Automação

@author Totvs
@since  03/02/2016
@version 1.0
@return aRotina
/*/
//-------------------------------------------------------------------	

Static Function A005Altera()
Local cCodPlano	:= IN1->IN1_CPLANO
Local cTableINF 	:= RetSqlName("INF")
Local cGetSeq		:= getNextAlias()
Local cQuery		:= ""
Local lRet			:= .F.

cOperId   := OP_ALT

INF->(DbSelectArea("INF"))
INF->(DbSetorder(2))

If INF->(dbSeek(xFilial("INF")+cCodPlano)) 
	
	cQuery := " SELECT INF_SEQUEN,INF_SITUAC,INF_CPLANO FROM " + cTableINF + " WHERE INF_CPLANO = '" + cCodPlano + "' AND D_E_L_E_T_=' ' ORDER BY INF_SEQUEN DESC  "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cGetSeq)
	
	If ((cGetSeq)->INF_SEQUEN == "000" .And. (cGetSeq)->INF_SITUAC <> "00") .Or. (cGetSeq)->INF_SEQUEN <> "000" 
	
		If IN1->IN1_SITUAC == "01"
	
			If MsgYesNo( 'Não é possivel alterar esta automação, pois, já foram gerados inventários para a mesma. Deseja criar uma nova automação com essas modificações ? ','Alerta')
				Est05Copy()
			EndIf
		Else
			Help( ,, 'Est05NoAlt',, "Não é possível alterar uma automação inativa.", 1, 0 )
			lRet := .F.
		EndIf
	Else
		FWExecView ('Alterar', "ESTA005", MODEL_OPERATION_UPDATE,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )
	EndIf
		
Else
	FWExecView ('Alterar', "ESTA005", MODEL_OPERATION_UPDATE,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )
EndIf


Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} A005Delete()
Efetuar o delete da automação

@author Totvs
@since  03/02/2016
@version 1.0
@return aRotina
/*/
//-------------------------------------------------------------------	
Static Function A005Delete( )
Local cCodPlano	:= IN1->IN1_CPLANO
Local cTableINF 	:= RetSqlName("INF")
Local cGetSeq		:= getNextAlias()
Local cQuery		:= ""
Local lRet			:= .F.

cOperId   := OP_DEL

INF->(DbSelectArea("INF"))
INF->(DbSetorder(2))

If INF->(dbSeek(xFilial("INF")+cCodPlano)) 
	
	cQuery := " SELECT INF_SEQUEN,INF_SITUAC FROM " + cTableINF + " WHERE INF_CPLANO = '" + cCodPlano + "' AND D_E_L_E_T_=' ' ORDER BY INF_SEQUEN DESC "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cGetSeq)
	
	If ((cGetSeq)->INF_SEQUEN == "000" .And. (cGetSeq)->INF_SITUAC <> "00") .Or. (cGetSeq)->INF_SEQUEN <> "000"
	
		If IN1->IN1_SITUAC == "01"
			
			If MsgYesNo( 'Não é possível excluir essa automação, deseja deixá-la inativa ? ','Alerta')
				RecLock("IN1",.F.)
				IN1->IN1_SITUAC := "02" //-- Contagem Reaberta
				IN1->(MsUnLock())
				IN1->(dbSkip())
			EndIf
		Else
			Help( ,, 'Est05NoDel',, "Não é possível excluir uma automação inativa.", 1, 0 )
			lRet := .F.
		EndIf
	Else
		FWExecView ('Excluir', "ESTA005", MODEL_OPERATION_DELETE,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )
	EndIf
Else
	FWExecView ('Excluir', "ESTA005", MODEL_OPERATION_DELETE,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ ,{||.T.} /*bCancel*/ )
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} Est05SetLg(cCampo)
Rotina responsável pelo preenchimento do campo de legenda 

@author José Eulálio
@since 04/03/2016
@version 1.0
@return cRet
/*/
//-------------------------------------------------------------------
Function Est05SetLg(cCampo)
Local cValor	:= IIF(cCampo == "INF_SITUAC",INF->INF_SITUAC,"") 
Local cRet		:= "BR_VERDE"

If cValor == "00"
	cRet := "BR_BRANCO"
ElseIf cValor == "01"
	cRet := "BR_ROXO"
ElseIf cValor == "02"
	cRet := "BR_AZUL"
ElseIf cValor == "03"
	cRet := "BR_VERDE"
ElseIf cValor == "04"
	cRet := "BR_AMARELO"
ElseIf cValor == "05"
	cRet := "BR_VERMELHO"
ElseIf cValor == "06"
	cRet := "BR_PRETO"
Else
	cRet := "BR_BRANCO"
EndIf

Return cRet

//*-------------------------------------------------------------------------------------
/*/{Protheus.doc} Est05Leg()
Apresenta tela de legenda para Inventários 

@author: José Eulálio
@since: 04/03/2016
/*/
//--------------------------------------------------------------------------------------
Function Est05Leg()
Local aLeg	:= {}

aAdd(aLeg,{"BR_BRANCO"		,"Em Elaboração" 					})
aAdd(aLeg,{"BR_ROXO"			,"Em Definição de Itens"			})
aAdd(aLeg,{"BR_AZUL"			,"Em Definição de Contagens" 	})    
aAdd(aLeg,{"BR_VERDE"		,"Execução" 						})
aAdd(aLeg,{"BR_AMARELO"		,"Em Apuração" 					})
aAdd(aLeg,{"BR_VERMELHO"		,"Finalizado" 					})
aAdd(aLeg,{"BR_PRETO"		,"Cancelado" 						})

BrwLegenda("LEGENDA","Inventários" ,aLeg)

Return

//*-------------------------------------------------------------------------------------
/*/{Protheus.doc} A005Commit(oModel)
Commit do modelo 

@author: José Eulálio
@since: 04/03/2016
/*/
//--------------------------------------------------------------------------------------
Static Function A005Commit(oModel)
Local lRet 		:= .F.
Local lCopia		:= IsInCallStack("Est05Copy")
Local aAreaIN1	:= IN1->(GetArea()) 
Local oModelM		:= oModel:GetModel("IN1MASTER")

oModelM:SetValue("IN1_AUTOMA",.T.)

lRet:= FwFormCommit(oModel)

If lRet .And. lCopia
	IN1->(DbGoTo(nIN1Copia))
	RecLock("IN1",.F.)
	IN1->IN1_SITUAC := "02"
	IN1->(MsUnLock())
EndIf

RestArea(aAreaIN1)

Return lRet

//*-------------------------------------------------------------------------------------
/*/{Protheus.doc} Est05Leg()
Apresenta tela de legenda para Inventários 

@author: José Eulálio
@since: 04/03/2016
/*/
//--------------------------------------------------------------------------------------
Static Function Est05Copy()

nRecCopia := IN1->(Recno())

FWExecView ('Automação', 'ESTA005', OP_COPIA, /*oDlg*/, { || .T. } )

nRecCopia := 0

Return 

//*-------------------------------------------------------------------------------------
/*/{Protheus.doc} Est05LdINF()
Realiza carga nos valores da tabela INF - Inventários e novo número de plano IN1

@author: José Eulálio
@since: 04/03/2016
/*/
//--------------------------------------------------------------------------------------
Static Function Est05LdINF(oModel)
Local aSaveLines	:= FWSaveRows()
Local lRet			:= .T.
Local nX			:= 0
Local cPlano		:= ""
Local oModINF 	:= oModel:GetModel( 'INFDETAIL01' )
Local oModIN1 	:= oModel:GetModel( 'IN1MASTER' )
Local oModIN501	:= oModel:GetModel( 'IN5DETAIL01' )
Local oModIN502	:= oModel:GetModel( 'IN5DETAIL02' )

If nRecCopia > 0
	//Seta o valor no novo plano
	cPlano := GetSXENum("IN1","IN1_CPLANO")
	oModIN1:SetValue("IN1_CPLANO",cPlano)
	oModINF:SetValue("INF_CODINV",GetSXENum("INF","INF_CODINV"))
	
	For nX := 1 To oModIN501:Length()
		oModIN501:GoLine(nX)
		oModIN501:SetValue("IN5_CPLANO",cPlano)
	Next nX
	
	For nX := 1 To oModIN502:Length()
		oModIN502:GoLine(nX)
		oModIN502:SetValue("IN5_CPLANO",cPlano)
	Next nX
	
	oModINF:SetNoInsertLine(.T.)
	oModINF:SetNoDeleteLine(.T.)
	
	FWRestRows( aSaveLines )
EndIf

Return lRet