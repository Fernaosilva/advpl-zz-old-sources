#INCLUDE 'Protheus.ch'
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ESTA002.CH"

Static cRetTipo := ""
Static lExecVld := .T. 
Static cRecIN4  := ""


//-------------------------------------------------------------------
/*/{Protheus.doc} ESTA002()
Função para a ageração das planilhas de contagem, conforme o plano 
de inventário e os filtros gerados
@author Leandro Heilig
@since 10/09/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------

Function ESTA002()
Local oBrowse := FWMBrowse():New() 

oBrowse:SetAlias('INC')
oBrowse:SetDescription(STR0001) //'Planilha de contagem'
oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu
@author Leandro Heilig
@since  10/09/2015
@version 1.0
@return aRotina
/*/
//-------------------------------------------------------------------	

Static Function MenuDef()
Local aRotina:={}

aAdd(aRotina, {STR0004 , "PesqBrw"		    , 0, 1, 1, NIL})//"Pesquisar"
aAdd(aRotina, {STR0005 , "VIEWDEF.ESTA002", 0, 2, 1, NIL})//"Visualizar"
aAdd(aRotina, {STR0006 , "VIEWDEF.ESTA002", 0, 3, 1, NIL})//"Incluir"
aAdd(aRotina, {STR0007 , "VIEWDEF.ESTA002", 0, 4, 1, NIL})//"Alterar"
aAdd(aRotina, {STR0008 , "A002BLQ        ", 0, 5, 1, NIL})//"Bloquear Planilha"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo
@author Leandro Heilig
@since 10/09/2015
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruINC   := FWFormStruct( 1, 'INC' ) // cabeçalho da Planilha 
Local oStruIND01 := FWFormStruct( 1, 'IND') // Filtros da Planilha
Local oStruIND02 := FWFormStruct( 1, 'IND') // Filtros da Planilha
Local oStruIND03 := FWFormStruct( 1, 'IND') // Filtros da Planilha
Local oStruIND04 := FWFormStruct( 1, 'IND') // Filtros da Planilha
Local oStruIND05 := FWFormStruct( 1, 'IND') // Filtros da Planilha
Local oStruIND06 := FWFormStruct( 1, 'IND') // Filtros da Planilha
Local oStruIND07 := FWFormStruct( 1, 'IND') // Filtros da Planilha
Local oStruIND08 := FWFormStruct( 1, 'IND') // Filtros da Planilha

//-- Cria a estrutura basica
oModel := MPFormModel():New('ESTA002', /* bPreValidacao*/, {|oModel| A00201Lpos(oModel)}/*bPosValidacao*/,  {|oModel|ESTA002Grv(oModel)} /*bCommit*/, /*bCancel*/ )

oModel:AddFields( 'INCMASTER', /*cOwner*/  , oStruINC)

oModel:AddGrid( 'INDDETAIL01', 'INCMASTER', oStruIND01, {|oModel,nLine,cAction,cField, xValue| IN002Pvld(oModel,nLine,cAction,cField, xValue)}, /*Pós-Validação*/ ) // Filtrar Tipo
oModel:AddGrid( 'INDDETAIL02', 'INCMASTER', oStruIND02, {|oModel,nLine,cAction,cField, xValue| IN002Pvld(oModel,nLine,cAction,cField, xValue)}, /*Pós-Validação*/ ) // Filtrar Grupo
oModel:AddGrid( 'INDDETAIL03', 'INCMASTER', oStruIND03, {|oModel,nLine,cAction,cField, xValue| IN002Pvld(oModel,nLine,cAction,cField, xValue)}, /*Pós-Validação*/ ) // Filtrar Categoria	
oModel:AddGrid( 'INDDETAIL04', 'INCMASTER', oStruIND04, {|oModel,nLine,cAction,cField, xValue| IN002Pvld(oModel,nLine,cAction,cField, xValue)}, /*Pós-Validação*/ ) // Filtrar Mix
oModel:AddGrid( 'INDDETAIL05', 'INCMASTER', oStruIND05, {|oModel,nLine,cAction,cField, xValue| IN002Pvld(oModel,nLine,cAction,cField, xValue)}, /*Pós-Validação*/ ) // Filtrar Armazens
oModel:AddGrid( 'INDDETAIL06', 'INCMASTER', oStruIND06, {|oModel,nLine,cAction,cField, xValue| IN002Pvld(oModel,nLine,cAction,cField, xValue)}, /*Pós-Validação*/ ) // Filtrar Endereços
oModel:AddGrid( 'INDDETAIL07', 'INCMASTER', oStruIND07, {|oModel,nLine,cAction,cField, xValue| IN002Pvld(oModel,nLine,cAction,cField, xValue)}, /*Pós-Validação*/ ) // Filtrar Estruturas
oModel:AddGrid( 'INDDETAIL08', 'INCMASTER', oStruIND08, {|oModel,nLine,cAction,cField, xValue| IN002Pvld(oModel,nLine,cAction,cField, xValue)}, /*Pós-Validação*/ ) // Filtrar Formula 

oModel:SetRelation('INDDETAIL01', {{'IND_FILIAL','xFilial("IND")'},{'IND_CODINV','INC_CODINV'},{'IND_PLANIL','INC_PLANIL'},{'IND_DTREFE','INC_DTREFE'},{'IND_TIPOFL','"01"'}},IND->(IndexKey(1)))
oModel:SetRelation('INDDETAIL02', {{'IND_FILIAL','xFilial("IND")'},{'IND_CODINV','INC_CODINV'},{'IND_PLANIL','INC_PLANIL'},{'IND_DTREFE','INC_DTREFE'},{'IND_TIPOFL','"02"'}},IND->(IndexKey(1)))
oModel:SetRelation('INDDETAIL03', {{'IND_FILIAL','xFilial("IND")'},{'IND_CODINV','INC_CODINV'},{'IND_PLANIL','INC_PLANIL'},{'IND_DTREFE','INC_DTREFE'},{'IND_TIPOFL','"03"'}},IND->(IndexKey(1)))
oModel:SetRelation('INDDETAIL04', {{'IND_FILIAL','xFilial("IND")'},{'IND_CODINV','INC_CODINV'},{'IND_PLANIL','INC_PLANIL'},{'IND_DTREFE','INC_DTREFE'},{'IND_TIPOFL','"04"'}},IND->(IndexKey(1)))
oModel:SetRelation('INDDETAIL05', {{'IND_FILIAL','xFilial("IND")'},{'IND_CODINV','INC_CODINV'},{'IND_PLANIL','INC_PLANIL'},{'IND_DTREFE','INC_DTREFE'},{'IND_TIPOFL','"05"'}},IND->(IndexKey(1)))
oModel:SetRelation('INDDETAIL06', {{'IND_FILIAL','xFilial("IND")'},{'IND_CODINV','INC_CODINV'},{'IND_PLANIL','INC_PLANIL'},{'IND_DTREFE','INC_DTREFE'},{'IND_TIPOFL','"06"'}},IND->(IndexKey(1)))
oModel:SetRelation('INDDETAIL07', {{'IND_FILIAL','xFilial("IND")'},{'IND_CODINV','INC_CODINV'},{'IND_PLANIL','INC_PLANIL'},{'IND_DTREFE','INC_DTREFE'},{'IND_TIPOFL','"07"'}},IND->(IndexKey(1)))
oModel:SetRelation('INDDETAIL08', {{'IND_FILIAL','xFilial("IND")'},{'IND_CODINV','INC_CODINV'},{'IND_PLANIL','INC_PLANIL'},{'IND_DTREFE','INC_DTREFE'},{'IND_TIPOFL','"08"'}},IND->(IndexKey(1)))

oModel:SetPrimaryKey( {} )

oModel:SetDescription(STR0010) //"geração de Planilhas de Inventario"

oModel:GetModel( 'INCMASTER' ):SetDescription(STR0010) //"geração de Planilhas de Inventario"

oModel:GetModel('INDDETAIL01'):SetOptional(.T.)
oModel:GetModel( 'INDDETAIL01' ):SetUniqueLine({"IND_TIPCOD"})
oModel:GetModel( 'INDDETAIL01' ):SetNoUpdateLine(.T.)

oModel:GetModel('INDDETAIL02'):SetOptional(.T.)
oModel:GetModel( 'INDDETAIL02' ):SetUniqueLine({"IND_GRUCOD"})
oModel:GetModel( 'INDDETAIL02' ):SetNoUpdateLine(.T.)

oModel:GetModel('INDDETAIL03'):SetOptional(.T.)
oModel:GetModel( 'INDDETAIL03' ):SetUniqueLine({"IND_CATCOD"})
oModel:GetModel( 'INDDETAIL03' ):SetNoUpdateLine(.T.)

oModel:GetModel('INDDETAIL04'):SetOptional(.T.)
oModel:GetModel( 'INDDETAIL04' ):SetUniqueLine({"IND_MIXPRD"})
oModel:GetModel( 'INDDETAIL04' ):SetNoUpdateLine(.T.)

oModel:GetModel('INDDETAIL05'):SetOptional(.T.)
oModel:GetModel( 'INDDETAIL05' ):SetUniqueLine({"IND_ARMCOD"})
oModel:GetModel( 'INDDETAIL05' ):SetNoUpdateLine(.T.)

oModel:GetModel('INDDETAIL06'):SetOptional(.T.)
oModel:GetModel( 'INDDETAIL06' ):SetUniqueLine({"IND_ENDCOD"})
oModel:GetModel( 'INDDETAIL06' ):SetNoUpdateLine(.T.)

oModel:GetModel('INDDETAIL07'):SetOptional(.T.)
oModel:GetModel( 'INDDETAIL07' ):SetUniqueLine({"IND_ESTITE"})
oModel:GetModel( 'INDDETAIL07' ):SetNoUpdateLine(.T.)

oModel:GetModel('INDDETAIL08'):SetOptional(.T.)
oModel:GetModel( 'INDDETAIL08' ):SetUniqueLine({"IND_FORCOD"})
oModel:GetModel( 'INDDETAIL08' ):SetNoUpdateLine(.T.)

oModel:SetActivate({|oModel| Est02Activ(oModel)})

Return oModel

//--------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definicao da View
@author Leandro Heilig
@since 10/09/2015
@version 1.0
@return oView
/*/
//--------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel( 'ESTA002' )
Local oStruINC	:= FWFormStruct( 2, 'INC' )
Local oStruIND01	:= FWFormStruct( 2, 'IND' ,{|cCampo| AllTrim(cCampo) $ "IND_CHKFIL|IND_TIPCOD|IND_TIPDES"							})	// Filtrar Tipo
Local oStruIND02	:= FWFormStruct( 2, 'IND' ,{|cCampo| AllTrim(cCampo) $ "IND_CHKFIL|IND_GRUCOD|IND_GRUDES|IND_GRUPRO|IND_GRUSTA"	})	// Filtrar Grupos
Local oStruIND03	:= FWFormStruct( 2, 'IND' ,{|cCampo| AllTrim(cCampo) $ "IND_CHKFIL|IND_CATCOD|IND_CATSUP|IND_CATDES"				})	// Filtrar Categoria
Local oStruIND04	:= FWFormStruct( 2, 'IND' ,{|cCampo| AllTrim(cCampo) $ "IND_CHKFIL|IND_MIXPRD|IND_MIXDES"							})	// Filtrar MIX
Local oStruIND05	:= FWFormStruct( 2, 'IND' ,{|cCampo| AllTrim(cCampo) $ "IND_CHKFIL|IND_ARMCOD|IND_ARMDES|IND_ARMTIP"				})	// Filtrar Armazens
Local oStruIND06	:= FWFormStruct( 2, 'IND' ,{|cCampo| AllTrim(cCampo) $ "IND_CHKFIL|IND_ENDCOD|IND_ENDARM|IND_ENDDES"				})	// Filtrar Endereços
Local oStruIND07	:= FWFormStruct( 2, 'IND' ,{|cCampo| AllTrim(cCampo) $ "IND_CHKFIL|IND_ESTITE|IND_ESTDES|IND_ESTEND"				})	// Filtrar Estruturas
Local oStruIND08	:= FWFormStruct( 2, 'IND' ,{|cCampo| AllTrim(cCampo) $ "IND_CHKFIL|IND_FORCOD|IND_FORMUL"							})	// Filtrar Formulas
Local oView		:= Nil
Local cFolder		:= ""

oView := FWFormView():New()

//-- Verifica parametros e tabelas pra visualização das folders
cFolder:= ESTXVISFLD()

//-- Associa o View ao Model
oView:SetModel( oModel )

//-- Insere os componentes na view
oView:AddField( 'VIEW_INC'	, oStruINC,	'INCMASTER' )

//--Insere os Gris na View
oView:AddGrid( 'VIEW_IND01', oStruIND01, 'INDDETAIL01')
oView:AddGrid( 'VIEW_IND02', oStruIND02, 'INDDETAIL02')
oView:AddGrid( 'VIEW_IND03', oStruIND03, 'INDDETAIL03')
If "1" $ cFolder //-- Filtrar Mix
	oView:AddGrid( 'VIEW_IND04', oStruIND04, 'INDDETAIL04')
Endif
oView:AddGrid( 'VIEW_IND05', oStruIND05, 'INDDETAIL05')
oView:AddGrid( 'VIEW_IND06', oStruIND06, 'INDDETAIL06')
oView:AddGrid( 'VIEW_IND07', oStruIND07, 'INDDETAIL07')
oView:AddGrid( 'VIEW_IND08', oStruIND08, 'INDDETAIL08')

//-- Cria os Box's
oView:CreateHorizontalBox( 'CABEC'	,10)
oView:CreateHorizontalBox( 'FOLDER',90)

oView:SetOwnerView( 'VIEW_INC'	, 'CABEC')

//-- Cria a pasta e planilhas da Manutencao de Contratos
oView:CreateFolder('FLDTP01','FOLDER')

//--Aba Filtrar Tipos
oView:AddSheet('FLDTP01', 'GRDTP04', STR0011)	//Filtrar Tipos												
oView:CreateHorizontalBox('Filtrar Tipos', 100,/*owner*/, /*lUsePixel*/, 'FLDTP01', 'GRDTP04')	
oView:SetOwnerView( 'VIEW_IND01', 'Filtrar Tipos'		)

//--Aba Filtrar Grupos
oView:AddSheet('FLDTP01', 'GRDTP05', STR0012)//Filtrar Grupos												
oView:CreateHorizontalBox('Filtrar Grupos', 100, /*owner*/, /*lUsePixel*/, 'FLDTP01', 'GRDTP05')	
oView:SetOwnerView( 'VIEW_IND02', 'Filtrar Grupos'		)

//--Aba Filtrar Categorias
oView:AddSheet('FLDTP01', 'GRDTP06', STR0013)//Filtrar Categoria													
oView:CreateHorizontalBox('Filtrar Categorias', 100, /*owner*/, /*lUsePixel*/, 'FLDTP01', 'GRDTP06')	
oView:SetOwnerView( 'VIEW_IND03', 'Filtrar Categorias'	)

If "1" $ cFolder 	//-- Aba Filtrar MIX
	oView:AddSheet('FLDTP01', 'GRDTP07', STR0014)//Filtrar MIX													
	oView:CreateHorizontalBox('Filtrar MIX', 100, /*owner*/, /*lUsePixel*/, 'FLDTP01', 'GRDTP07')	
	oView:SetOwnerView( 'VIEW_IND04', 'Filtrar MIX'			)
Endif

//--Aba Filtrar Armazens
oView:AddSheet('FLDTP01', 'GRDTP08', STR0015) //Filtrar Armazém													
oView:CreateHorizontalBox('Filtro Armazen', 100, /*owner*/, /*lUsePixel*/, 'FLDTP01', 'GRDTP08')	
oView:SetOwnerView( 'VIEW_IND05', 'Filtro Armazen'		)

//--Aba Filtrar Endereços
oView:AddSheet('FLDTP01', 'GRDTP09', STR0016) //Filtrar Endereços													
oView:CreateHorizontalBox('Filtro Endereços', 100, /*owner*/, /*lUsePixel*/, 'FLDTP01', 'GRDTP09')	
oView:SetOwnerView( 'VIEW_IND06', 'Filtro Endereços'	)

//--Aba Filtrar Estruturas
oView:AddSheet('FLDTP01', 'GRDTP10', STR0017)//Filtrar Estruturas												
oView:CreateHorizontalBox('Filtro Estruturas', 100, /*owner*/, /*lUsePixel*/, 'FLDTP01', 'GRDTP10')	
oView:SetOwnerView( 'VIEW_IND07', 'Filtro Estruturas'	)

//--Aba Filtrar Formula
oView:AddSheet('FLDTP01', 'GRDTP11', STR0018)//Filtrar Fórmulas													
oView:CreateHorizontalBox('Filtro Formula', 100, /*owner*/, /*lUsePixel*/, 'FLDTP01', 'GRDTP11')	
oView:SetOwnerView( 'VIEW_IND08', 'Filtro Formula'		)

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} A002LoadIN3(oModel, cIvent, cPlan)
Função para geração de Planilhas de contagem.
Carrega para a tabela IND os filtros gerados no plano de inventário,
gravados na tabela (IN3)

@author 
@since 10/09/2015
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Function A002LoadIN3(oModel, cCodInv, cCodPlan, cPlanAnt, dDtRefe )
Local cOrigem 	:= ''
Local cAliasINV	:= GetNextAlias() 
Local aSaveLines := FWSaveRows()
Local oMdlINC   := oModel:GetModel('INCMASTER')
Local oMdlInd01 := oModel:GetModel('INDDETAIL01')
Local oMdlInd02 := oModel:GetModel('INDDETAIL02')
Local oMdlInd03 := oModel:GetModel('INDDETAIL03')
Local oMdlInd04 := oModel:GetModel('INDDETAIL04')
Local oMdlInd05 := oModel:GetModel('INDDETAIL05')
Local oMdlInd06 := oModel:GetModel('INDDETAIL06')
Local oMdlInd07 := oModel:GetModel('INDDETAIL07')
Local oMdlInd08 := oModel:GetModel('INDDETAIL08')

If (oModel:GetOperation() == MODEL_OPERATION_INSERT) 	
	
	dbSelectArea("INC")
	dbSetOrder(1)
	cOrigem := 'IN3'		
	
	IN3->(DbSetOrder(1))
			
	EST00Load(cCodInv,cPlanAnt,'01',oMdlInd01,{'IND_TIPCOD'},cOrigem,dDtRefe )
	EST00Load(cCodInv,cPlanAnt,'02',oMdlInd02,{'IND_GRUCOD'},cOrigem,dDtRefe )
	EST00Load(cCodInv,cPlanAnt,'03',oMdlInd03,{'IND_CATCOD'},cOrigem,dDtRefe )
	EST00Load(cCodInv,cPlanAnt,'04',oMdlInd04,{'IND_MIXPRD'},cOrigem,dDtRefe )
	EST00Load(cCodInv,cPlanAnt,'05',oMdlInd05,{'IND_ARMCOD'},cOrigem,dDtRefe )
	EST00Load(cCodInv,cPlanAnt,'06',oMdlInd06,{'IND_ENDCOD'},cOrigem,dDtRefe )
	EST00Load(cCodInv,cPlanAnt,'07',oMdlInd07,{'IND_ESTITE'},cOrigem,dDtRefe )
	EST00Load(cCodInv,cPlanAnt,'08',oMdlInd08,{'IND_FORCOD','IND_FORMUL'},cOrigem,dDtRefe)
	
Endif	
		
FwRestRows(aSaveLines)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} EST00Load(cCodInv,cCodPlan,cTipoFl,oModelIt,aField,cOrigem)

Carrega Modelo de dados da IN3 para nova planilha ou carregado dados
da planilha anterior

@author 
@since 10/09/2015
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Function EST00Load(cCodInv,cCodPlan,cTipoFl,oModelIt,aField,cOrigem,dDtRefe)
Local cAliasINV	:= GetNextAlias()  
Local cQuery		:= ""
Local nX			:= 1
Local cField		:= ""
Local lContinua	:= .F.

oModelIt:SetNoUpdateLine(.F.)
EST2CLRMDL(oModelIt, aField[1])

If cOrigem == 'IN3'
	INF->(dbSetOrder(1)) //INF_FILIAL+INF_CODINV+INF_CPLANO+INF_SEQUEN
	If INF->(dbSeek(xFilial("INF") + cCodInv ))
		IN5->(dbSetOrder(1)) //-- IN5_FILIAL+IN5_CODINV+DTOS(IN5_DTREFE)+IN5_CODUSU+IN5_TIPOEQ
		If IN5->(dbSeek(xFilial("IN5") + cCodInv + INF->INF_CPLANO ))
			lContinua := IN3->(DbSeek(xFilial('IN3') + IN5->IN5_CPLANO + cTipoFl ))
		EndIf	
	EndIf	
Endif

While lContinua
	lExecVld := .F.
	If !Empty(oModelIt:GetValue("IND_STATUS"))
		oModelIt:AddLine()
	EndIf
	
	oModelIt:SetValue ('IND_CHKFIL'	, .T.	)
	oModelIt:LoadValue('IND_ORIGEM'	, cOrigem)
	oModelIt:LoadValue('IND_STATUS'	, "01"	)
	oModelIt:LoadValue('IND_CAUTO'	, .T.	)

	For nX := 1 to Len(aField)
		cField := cOrigem + Substr(aField[nX],At('_',aField[nX]),Len(aField[nX]))
		oModelIt:SetValue( aField[nX],(cOrigem)->&(cField) )
	Next nX	
	

	If cOrigem=='IN3'
		IN3->(dbSkip())
		lContinua := IN3->(IN3_CPLANO+DTOS(IN3_DTREFE)+IN3_TIPOFL) == INF->INF_CPLANO+DTOS(dDtRefe)+cTipoFl
	Else
		IND->(dbSkip())
		lContinua := IND->(IND_CODINV+IN3_DTREFE+IND_PLANIL+IND_TIPOFL) == cCodInv+DTOS(dDtRefe)+cTipoFl
	Endif		
EndDo

oModelIt:GoLine(1)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}  A00201Lpos( oModel )
Função para pós-validação da linhha do grid

@author Leandro Heilig
@since 16/09/2015
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function A00201Lpos( oModel )
Local lRet       := .T.
Local aSaveLines := FWSaveRows()
Local cIdModel   := oModel:GetId()
Local nOperation := oModel:GetOperation()
Local oMdlInd01  := oModel:GetModel('INDDETAIL01')
Local cOrigem    := oMdlInd01:getValue('IND_ORIGEM')
Local lChkFil    := oMdlInd01:getValue('IND_CHKFIL')
Local lAtuali		:= .F.
Local cStatus    := oMdlInd01:getValue('IND_STATUS')
Local oModGrv   	:= oModel:GetModel('INCMASTER')
Local oView		:= FwViewActive()

If oMdlInd01:IsInserted()

	lRet := .T.
	
ElseIf oMdlInd01:IsUpdated() .And. nOperation==3 .OR. nOperation==4 

	lAtuali := .T.

	If cOrigem=="IN3" .OR. cOrigem=="IND" .AND. cStatus=="02"
		Help( ,, 'Help',, STR0019, 1, 0 ) //'Não é permitido alterar filtros já utilizados para a geração das planilhas'
		lRet:=.F.	
	Endif
	
ElseIf oMdlInd01:IsDeleted() .AND. nOperation==3 .OR. nOperation==4 

	If cOrigem=="IN3" .OR. cOrigem=="IND" .AND. cStatus=="02"
		Help( ,, 'Help',, STR0020, 1, 0 )//'Não permitido deletar  filtros já utilizados na geração das planilhas'
		lRet:=.F.	
	Endif
	
Endif

If lRet 
	lRet := A002CtnIN4(oModel,AllTrim(oModel:GetValue('INCMASTER','INC_CODINV')),lAtuali)
EndIf

FwRestRows(aSaveLines)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A00201LPre( oModel, nLine, cAction, cField) 
Função para pós-validação da linha do grid do tipo 01

@author Leandro Heilig
@since 21/09/2015
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function A00201LPre( oModel, nLinha, cAcao, cCampo) 
Local lRet       := .T.
Local aSaveLines := FWSaveRows()
Local nOperation := oModel:GetOperation()
Local oMdlInd01  := oModel:GetModel('INDDETAIL01')
Local cIdModel   := oModel:GetId()
Local cOrigem    := oModel:getValue('IND_ORIGEM')
Local cStatus    := AllTrim(oModel:getValue('IND_STATUS'))

If cAcao=="CANSETVALUE" 
	If cCampo=="IND_TIPCOD" .AND. cOrigem =="IN3"
		lRet := .F. //STR0021: "Linhas: "
		Help( ,, 'Help',, STR0021 +str(nLinha)+ STR0022 + cCampo+'', 1, 0 ) //'Não permitido alterar linhas originadas pelo plano de Inventário. Campo '
	ElseIf cCampo=="IND_CHKFIL" .AND. cStatus =="02"
		lRet := .F.
		Help( ,, 'Help',, STR0021 +str(nLinha)+ STR0023 +cCampo+'', 1, 0 )//'.Não permitido desabilitar um filtro já selecionado. Campo '
	Endif
Endif

If cAcao=="DELETE"
	If cCampo=="IND_TIPCOD" .AND. cOrigem =="IN3"
		lRet := .F.
		Help( ,, 'Help',, STR0021 +str(nLinha)+STR0024+cCampo+'', 1, 0 ) //'Não permitido deletar linhas originadas pelo plano de Inventário. Campo '
	ElseIf cCampo=="IND_CHKFIL" .AND. cStatus =="02"
		lRet := .F.
		Help( ,, 'Help',, STR0021 +str(nLinha)+STR0025+cCampo+'', 1, 0 ) //'.Não permitido deletar um filtro já selecionado. Campo '
	Endif
Endif

FwRestRows(aSaveLines)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A002AtuIn4( oModel )
Função para gravar número de inventário e código da planilha em filtros
do inventário já gerados na IN4.

@author Leandro Heilig
@since 22/09/2015
@version 1.0
@return lRet
/*/
//-------------------------------------------------------------------
Function A002AtuIn4(cInvent, cCodPlan,dDataRefe,lAtuali)
Local aArea   	:= GetArea()
Local aAreaIN5	:= IN5->(GetArea())
Local nTamCont	:= TamSx3("INE_CODCON")[1]
Local nTamPlan	:= TamSx3("IN4_PLANIL")[1]
Local cTableINE 	:= RetSqlName("INE")
Local cTableIN4	:= RetSQLName("IN4")
Local lRet    	:= .T.
Local cQuery  	:= ""
Local nRetIn4 	:= 0 
Local nResIND	 	:= -1
Local nI			:= 0

Default cInvent 	:= ''
Default cCodPlan 	:= ''
Default dDataRefe	:= ' / / '
Default lAtuali	:= .F.

BEGIN TRANSACTION
							
	If lRet
	
		If lAtuali
			cQuery := "UPDATE " + cTableIN4 
			cQuery += " SET IN4_PLANIL   = '" + Replicate(" ",nTamPlan) + "' "
			cQuery += " WHERE IN4_PLANIL   = '" + cCodPlan + "' "
			cQuery += " AND IN4_CODINV   = '" + cInvent + "' "
			cQuery += " AND IN4_DTREFE   = '" + DtoS(dDataRefe) + "' "
			cQuery += "AND D_E_L_E_T_= ''"
			
			If lRet .And. (nRetIn4 := TCSQLEXEC(cQuery)) < 0
				FWWriteLog( cTableIN4, TCSQLError(), 1, .F.  )
				lRet := .F.	
				DisarmTransaction()
			EndIf
		EndIf
		
		If lRet .And. nRetIn4 == 0
		
		cQuery := "UPDATE " + cTableIN4 
		cQuery += " SET IN4_PLANIL   = '" + cCodPlan + "' "
		cQuery += " WHERE R_E_C_N_O_ IN (" + cRecIN4 + ") "
		
			If lRet .And. (nRetIn4 := TCSQLEXEC(cQuery)) < 0
			FWWriteLog( cTableIN4, TCSQLError(), 1, .F.  )
			lRet := .F.	
			DisarmTransaction()
		EndIf
		EndIf
		
		IN4->(dbSetOrder(2)) //IN4_FILIAL+IN4_CODINV+DTOS(IN4_DTREFE)+IN4_PLANIL
		If lRet .And. !IN4->(dbSeek(xFilial("IN4")+cInvent+DTOS(dDataRefe)+cCodPlan))
			Help( ,, 'A002NPLAN',,'Não foram encontrados itens no Inventário que atendam aos filtros cadastrados na planilha', 1, 0 )// 'Não existem produtos a serem inventariados, que atendam aos filtros cadastrado para o plano '	   		
			lRet:= .F.	
			DisarmTransaction()
		EndIf
	EndIf
	
	//Função para exclusão de INE que não tem filhos
	If nRetIn4 > 0 .and. lRet
		If !(lRet := A002ExcINE(cInvent))
			Help( ,, 'Help',, STR0026 + TCSQLError() +'  ', 1, 0 ) //'Erro durante a Atualização dos itens para inventariar (IN4) 
			lRet:= .F.	
			DisarmTransaction()
		EndIf
	EndIf
	
	If lRet
		//Atualiza a IND					
		If nRetIn4 >= 0
			cQuery := "UPDATE "+ RetSQLName("IND")+" SET IND_STATUS  = '02' " 	
			cQuery += "WHERE IND_FILIAL ='"+xFilial("IND")+"' AND IND_CODINV='"+cInvent+"' "
			cQuery += "AND IND_PLANIL='"+cCodPlan+"' " 
			cQuery += "AND D_E_L_E_T_= ''"
			nResIND := TCSQLEXEC(cQuery)				
		EndIf
		
		If (nRetIn4 < 0) .Or. (nResIND  < 0) 
			Help( ,, 'Help',, STR0026 + TCSQLError() +'  ', 1, 0 ) //'Erro durante a Atualização dos itens para inventariar (IN4) 
			lRet := .F.
			DisarmTransaction()
		Endif
		
		If !lAtuali
		
		DbSelectArea("IN5")
		IN5->(DbSetOrder(1))
		IN1->(dbSetOrder(2))
		
//		If IN5->(MsSeek(FwFilial("IN5") + cIvent + IN1->IN1_DTREFE))

//			While IN5->(IN5_CODINV + IN5_DTREFE) == cIvent + IN1->IN1_DTREFE
		
				INF->(dbSetOrder(1)) //INF_FILIAL+INF_CODINV+INF_CPLANO+INF_SEQUEN
				If INF->(dbSeek(xFilial("INF") + cCodInv ))
				
					If IN1->(dbSeek(xFilial('IN1') + INF->INF_CPLANO)) .And. lRet
					
					For nI:= 1 To IN1->IN1_QTDCON				
						//Insere cabeçalho INE com o numero da planilha
						cQuery := "INSERT INTO " + cTableINE
						//cQuery +=	"(INE_FILIAL,INE_CODINV,INE_DTREFE,INE_PLANIL,INE_CODCON,INE_CODOPE,INE_SITUAC "
						cQuery +=	"(INE_FILIAL,INE_CODINV,INE_DTREFE,INE_PLANIL,INE_CODCON,INE_SITUAC "
						cQuery +=	" ) "
					
						cQuery +=	" VALUES ( "
						cQuery +=	" '"+xFilial("INE")+"'  "
						cQuery +=	" ,'"+cInvent+"'  "
						cQuery +=	" ,"+DTOS(IN1->IN1_DTREFE)+" "
						cQuery +=	" ,'"+cCodPlan+"'  "
						cQuery +=	" ,'" + StrZero(nI,nTamCont) + "' "
						//cQuery +=	" ,'" + IN5->IN5_CODUSU + "' "
						cQuery +=	" ,'" + '0' + "' "
						cQuery +=	" ) "
					
						If ( TCSqlExec( cQuery ) < 0)
							FWWriteLog( cTableINE, TCSQLError(), 1, .F.  )
							Help( ,, 'Help',, STR0028 + TCSQLError() +'  ', 1, 0 ) //'Erro durante a Atualização dos itens para inventariar (INE) 
							lRet:= .F.	
							DisarmTransaction()
						EndIf
					Next nI
					
					EndIf
				
				EndIf
//			EndDo
//		Else
//			Help( ,, 'ESTA001EQUIP',, "Não foi localizada equipe para este inventário." , 1, 0 ) //"Não foi localizada equipe para este inventário."
//			lRet:= .F.	
//			DisarmTransaction()
//		EndIf
		EndIf
	EndIf		
	
	dbCloseArea()	

End Transaction

RestArea(aArea)
RestArea(aAreaIN5)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A002Next( cInvent )
Gera numeração da planilha.
@author Leandro Heilig
@since 25/09/2015
@version 1.0
@return cCodPlan
/*/
//-------------------------------------------------------------------
Function A002Next(cCodInv)
Local cCodPlan  := space(TamSX3("INC_PLANIL")[1])
Local cPlanAnt  := space(TamSX3("INC_PLANIL")[1])
Local cAliasINC := GetNextAlias()
Local dDtRefe   := INF->INF_DTREFE
Local lRet      := .T.
Local oModel    := FWModelActive()

INC->(DbSetOrder(1))
If INC->(DbSeek(xFilial("INC")+cCodInv))
	//Posiciona o ultimo registro		
	While INC->INC_CODINV == cCodInv
		INC->(DbSkip())
	End
	//Caso passe volta para o correto
	INC->(DbSkip(-1))
	cPlanAnt:= INC->INC_PLANIL
Endif

cCodPlan := Soma1(cPlanAnt)


oModel:SetValue('INCMASTER','INC_PLANIL',cCodPlan)

// Chama os itens do plano ou da planilha anterior.
A002LoadIN3( oModel, cCodInv, cCodPlan, cPlanAnt,dDtRefe )

Return lret


//-------------------------------------------------------------------
/*/{Protheus.doc}EST2CLRMDL()
Função que deleta todos os registros de um modelo

@author Filipe Gonçalves 
@since 14/10/2015
@version P11

/*/
//-------------------------------------------------------------------
Function EST2CLRMDL(oModel,cCampo)
Local nI			:= 1
Local aSaveLines	:= FWSaveRows()
Local lCanInsLin	:= oModel:CanInsertLine()

If !Empty(oModel:GetValue(cCampo))
	//Verifica se não pode inserir linha e libera
	If !lCanInsLin
		oModel:SetNoInsertLine( .F. )
	EndIf
	//Deleta todas as linhas -- este trecho foi adicionado, pois, a função não funcionava caso os campos obrigatórios da grid não estivessem preenchidos
	For nI := oModel:Length() to  1 Step -1
		oModel:Goline(nI)
		oModel:DeleteLine(.T.,.T.)
	Next nI
	//Adiciona uma nova linha e troca o valor dela com a ultima linha que ficou como deletada
	nNewLine := oModel:AddLine()
	oModel:LineShift(1,nNewLine)
	//deleta novamente
	For nI := oModel:Length() to  1 Step -1
		oModel:Goline(nI)
		oModel:DeleteLine(.T.,.T.)
	Next nI
	//tira o delete da linha em branco
	oModel:UnDeleteLine()
	//Limpa o modelo da Grid como se não tivesse alteração, porém, NÃO deve ser utilizado sozinho na ALTERAÇÃO, pois,;
	//limpa apenas o que está na memória (modelo) e não no banco de dados, permanecendo os dados no banco após o commit.;
	//No caso desta função primeiro deletamos todas as linhas e apenas chamamos o ClearData para limpar a última linha em branco
EndIf

//Devolve para a posição anterior
If !lCanInsLin
	oModel:SetNoInsertLine( .T. )
EndIf

FWRestRows(aSaveLines)

Return Nil

//------------------------------------------------------------------
/*/{Protheus.doc} IN002Pvld()
Pre Valid do modelo 

@since 20/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function IN002Pvld(oModel,nLine,cAction,cField, xValue)
Local lRet := .T.

If (cAction == 'DELETE' .Or. cAction == 'CANSETVALUE') .And. (cField <> 'IND_CHKFIL')
	If oModel:GetValue('IND_CAUTO')
		Help ('', 1,'Help',, STR0027, 4 ,1) //Não permitido deletar ou alterar linhas originadas pelo plano de Inventário ou por Planilhas anteriores
		lRet := .F.
	EndIf
EndIf
 	
Return lRet

//------------------------------------------------------------------
/*/{Protheus.doc} ESTA002Grv()
Função que realiza o commit do modelo 

@author Filipe Gonçalves
@since 05/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function ESTA002Grv(oModel) 
Local lRet      := .T.
Local lAtuali		:= IIF(oModel:GetOperation() == MODEL_OPERATION_UPDATE,.T.,.F.)
Local oModGrv   := oModel:GetModel('INCMASTER')
Local oModIND
Local cInvent   	:= AllTrim(oModGrv:GetValue('INC_CODINV'))
Local cCodPlan  := oModGrv:GetValue('INC_PLANIL')
Local dDataRefe := oModGrv:GetValue('INC_DTREFE')
Local nX			:= 0
Local nY			:= 0

//Seta o campo IND_ORIGEM caso não tenha sido preenchido
For nY := 1 to 8
	oModIND   	:= oModel:GetModel('INDDETAIL0' + CValToChar(nY))
	For nX := 1 to oModIND:Length()
		oModIND:GoLine(nX)
		If Empty(oModIND:GetValue("IND_ORIGEM"))
			oModIND:SetValue("IND_ORIGEM","IND")
		EndIf
	Next nX
Next nY

If lRet := A002AtuIn4(cInvent,cCodPlan,dDataRefe,lAtuali)
	lRet := FwFormCommit(oModel)
EndIf

cRecIN4 := ""		

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} GetESTF3()
Consulta especifica

@author Matheus Lando Raimundo
@since 24/06/2015
@version P12.1.6
@param oModel Modelo ativo
@return Nil
/*/
//------------------------------------------------------------------
Function GetESTF3(cRetorno,cCampoIN2,cDescr,cConsulta,cIDModel)		  		  		  		
Local lRet     	:= .T.
Local oBrowse  	:= Nil
Local cTabela 	:= SubStr(cRetorno,1,3) 
Local cCampoOrig 	:= SubStr(cRetorno,6,Len(cRetorno))
Local cAls     	:= GetNextAlias()
Local nSuperior  	:= 0
Local nEsquerda  	:= 0
Local nInferior  	:= 0
Local nDireita   	:= 0
Local oDlgTela   	:= Nil
Local cQry       	:= ""
Local oView		:= FwViewActive()
Local oModel		:= FwModelActive()
Local oModelGrid  := oModel:GetModel(cIDModel)
Local oINCMaster  := oModel:GetModel('INCMASTER')
Local aIndex      := {cCampoOrig}
Local aSeek       := {{ cDescr, {{cDescr,"C",TAMSX3(cCampoOrig),0,"",,}} }}
Local nI			:= 0
Local aCpos		:= {}
Local aColuns		:= {}
Local cCampos		:= ""

lExecVld := .F.
cRetTipo := ""

If MTFindMVC(oModelGrid, {{'IND_CAUTO', .T.}}) == 0
	If CONPAD1(,,,cConsulta,,,.F.)				
		cRetTipo := &(cRetorno)
	EndIf			
Else	
	aColuns := E002GetCps(@aCpos)
	
	cPre :=  SubStr(aCpos[1],1, At('_',aCpos[1])-1)  
		
	For nI := 1 To Len(aCpos)
		If nI == 1
			cCampos += aCpos[nI]
		Else				
			cCampos += ", " + aCpos[nI]											  
		EndIf	
	Next nI
	
	cQry := " SELECT DISTINCT " + cCampos +  " FROM " + RetSqlName(cTabela) + " TAB "		
		
	If cTabela <> 'SX5'	 
		cQry += " WHERE " + cPre + "_FILIAL = '" + xFilial(cTabela) + "' "
	ElseIf ReadVar() ==  'M->IND_TIPCOD' 			
		cQry += " WHERE X5_TABELA = '02' " 
	EndIf	
	
	cQry += " AND EXISTS (SELECT 1 FROM " + RetSqlName("IN2") + " WHERE " + cCampoIN2 + " = TAB." + cCampoOrig + "" 		
 	If cTabela <> 'SX5'	
		cQry += " AND IN2_FILIAL = '" +  xFilial('IN2') + "'"
	EndIf		

	cQry += " AND IN2_CODINV = '" + oINCMaster:GetValue("INC_CODINV")  + "' "
	cQry += " AND IN2_DTREFE = '" + DToS(oINCMaster:GetValue("INC_DTREFE"))  + "' "
	cQry += " AND " + cCampoIN2 + " <>  '')"
	
	
	nSuperior := 0
	nEsquerda := 0
	nInferior := 460
	nDireita  := 800 
	
	
	DEFINE MSDIALOG oDlgTela TITLE cDescr FROM nSuperior,nEsquerda TO nInferior,nDireita PIXEL //"Nota de Empenho"
	 
	oBrowse := FWFormBrowse():New()
	oBrowse:SetDescription(cDescr) // "Notas de Empenho"
	oBrowse:SetAlias(cAls)
	oBrowse:SetDataQuery(.T.)
	oBrowse:SetQuery(cQry)
	oBrowse:SetOwner(oDlgTela)

	oBrowse:SetDoubleClick({ || cRetTipo := (oBrowse:Alias())->(&cCampoOrig), oDlgTela:End()})
	oBrowse:AddButton( OemTOAnsi("Confirmar"), {|| cRetTipo := (oBrowse:Alias())->(&cCampoOrig), oDlgTela:End() } ,, 2 ) //"Confirmar"
	oBrowse:AddButton( OemTOAnsi("Cancelar"),  {|| cRetTipo := "", lRet := .F., oDlgTela:End() } ,, 2 ) //"Cancelar"
	oBrowse:DisableDetails()
	oBrowse:SetQueryIndex(aIndex)
	oBrowse:SetSeek({||.T.},aSeek)

	oBrowse:SetColumns(aColuns)	 	
	
	            
   oBrowse:Activate()
	
	 
	ACTIVATE MSDIALOG oDlgTela CENTERED
EndIf
     	
Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTipo()
Retorno da consulta especifica

@author Matheus Lando Raimundo
@since 24/06/2015
@version P12.1.6
@return Nil
/*/
//------------------------------------------------------------------
Function GetTipo()

Return cRetTipo


//-------------------------------------------------------------------
/*/{Protheus.doc} ()
Retorno da consulta especifica

@author Matheus Lando Raimundo
@since 24/06/2015
@version P12.1.6
@return Nil
/*/
//------------------------------------------------------------------
Function E002VldCmp(cCampo,cValor,cIDModel)
Local lRet := .T.
Local cQry := ""
Local oModel		:= FwModelActive()
Local oINCMaster  := oModel:GetModel('INCMASTER')
Local oModelGrid  := oModel:GetModel(cIDModel)

If lExecVld .And.  MTFindMVC(oModelGrid, {{'IND_CAUTO', .T.}}) > 0 	
	cQry := " SELECT 1 FROM " + RetSqlName("IN2")
	cQry += " INNER JOIN  " + RetSqlName("SB1") + " SB1  ON IN2_CODPRO = SB1.B1_COD 
	cQry += " WHERE IN2_FILIAL = '" + xFilial("IN2") + "' "		
	cQry += " AND IN2_CODINV = '" + oINCMaster:GetValue("INC_CODINV")  + "' "
	cQry += " AND IN2_DTREFE = '" + DToS(oINCMaster:GetValue("INC_DTREFE"))  + "' "
	cQry += " AND " + cCampo + " = '" + cValor + "' "

	cQuery := ChangeQuery(cQry)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QRYALIAS")

	If QRYALIAS->(Eof())
		Help( ,, 'A002NPLAN',,'Não foram encontrados itens no Inventário que atendam aos filtros cadastrados na planilha', 1, 0 )// 'Não existem produtos a serem inventariados, que atendam aos filtros cadastrado para o plano '
		lRet:= .F.
	EndIf

	QRYALIAS->(DbCloseArea())			                                                                                     		
EndIf	

lExecVld := .T.
                                                                                    
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ()
Função que retorna os campos do browse de acordo com o campo selecionado 

@author Matheus Lando Raimundo
@since 24/06/2015
@version P12.1.6
@return Nil
/*/
//------------------------------------------------------------------
Function E002GetCps(aCampos)
Local cReadVar	  := StrTran(ReadVar(),"M->","")
Local cCampos := ""
Local nI 		:= 1
Local nJ 		:= 1
Local aArea	:= GetArea()
Local aAreaSX3:= SX3->(GetArea())
Local aColumns := {}	
	
DbSelectArea('SX3')		//Campos da tabela
SX3->( DbSetOrder(2) )	//X3_CAMPO

If cReadVar == "IND_TIPCOD"	
	Aadd(aCampos,'X5_CHAVE')
ElseIf cReadVar == 'IND_GRUCOD'	
	Aadd(aCampos, "BM_GRUPO")
	Aadd(aCampos, "BM_DESC")	 
ElseIf cReadVar == 'IND_CATCOD'
	Aadd(aCampos, "ACU_COD")
	Aadd(aCampos, "ACU_DESC")
ElseIf cReadVar == 'IND_ARMCOD'
If (VAL(GetVersao(.F.)) == 11 .And. GetRpoRelease() >= "R6"  .Or.  VAL(GetVersao(.F.))  > 11) .And. AliasInDic("NNR")
	Aadd(aCampos, "NNR_CODIGO")
	Aadd(aCampos, "NNR_DESCRI")
EndIf
ElseIf cReadVar == 'IND_ENDCOD'
	Aadd(aCampos, "BE_LOCALIZ")
	Aadd(aCampos, "BE_DESCRIC")							
EndIf

For	nI:=1 To Len(aCampos)
	If ( SX3->( MsSeek( aCampos[nI] ) ) )
	
		AAdd( aColumns, FWBrwColumn():New() )
		
		If ( SX3->X3_TIPO == "D"  )
			aColumns[nJ]:SetData( &("{||SToD(" + aCampos[nI] + ")}") )
		Else
			aColumns[nJ]:SetData( &("{||" + aCampos[nI] + "}") )
		EndIf	
	
		aColumns[nJ]:SetTitle( X3Titulo() )
		aColumns[nJ]:SetSize( SX3->X3_TAMANHO )
		aColumns[nJ]:SetDecimal( SX3->X3_DECIMAL )
		aColumns[nJ]:SetPicture( SX3->X3_PICTURE )
				
		nJ++
	EndIf	
Next nI

RestArea(aAreaSX3)
RestArea(aArea)
	
Return aColumns

//-------------------------------------------------------------------
/*/{Protheus.doc} ()
Função que retorna os campos do browse de acordo com o campo selecionado 

@author Matheus Lando Raimundo
@since 24/06/2015
@version P12.1.6
@return Nil
/*/
//------------------------------------------------------------------
Function A002CtnIN4(oModel,cInvent,lAtuali)
Local lRet 	:= .F.
Local oModel  := FwModelActive()
Local aModels := MTGetAllMd({'INCMASTER'},.T.)
Local nI		:= 0
Local nY		:= 0
Local cQuery	:= ""
Local oModelGrid	:= Nil
Local aCodFor		:= {}
Local cPlanilha := ""

Default lAtuali

cPlanilha := IIF(lAtuali,INC->INC_PLANIL,"")

cQuery := "SELECT R_E_C_N_O_ FROM "+ RetSQLName("IN4") 
cQuery += " WHERE IN4_FILIAL = '" + xFilial("IN4") + "'"
cQuery += " AND IN4_CODINV   = '" + cInvent + "' "
cQuery += " AND IN4_PLANIL   = '" + cPlanilha + "' "
cQuery += " AND D_E_L_E_T_   = '' "


For nI := 1 To Len(aModels)
	oModelGrid := Nil
	oModelGrid := oModel:GetModel(aModels[nI])
	If MTFindMVC(oModelGrid,{{'IND_CHKFIL', .T.}}) > 0 .And. !oModelGrid:IsEmpty()
		//-- Filtra tipo		
		If	oModelGrid:GetId() == 'INDDETAIL01'
			cQuery += " AND EXISTS (	SELECT 1 FROM " + RetSQLName("SB1")+  " SB1 " 															
			cQuery += "					WHERE SB1.B1_FILIAL 	= '" + xFilial("SB1") + "'"
			cQuery += "					AND   SB1.B1_COD 		= IN4_CODPRO 		"																
			cQuery += "					AND   SB1.B1_TIPO IN ( " + A002GetFld(oModelGrid, 'IND_TIPCOD')	+ ")"
			cQuery += " 					AND   SB1.D_E_L_E_T_  = '' )				"
		//-- Filtra tipo
		ElseIf oModelGrid:GetId() == 'INDDETAIL02'
			cQuery += "AND EXISTS (	SELECT 1 FROM " + RetSQLName("SB1")+  " SB1 " 														
			cQuery += "					WHERE SB1.B1_FILIAL = '" + xFilial("SB1") + "'"
			cQuery += "					AND   SB1.B1_COD      = IN4_CODPRO 		"											
			cQuery += "					AND   SB1.B1_GRUPO    IN ( " + A002GetFld(oModelGrid, 'IND_GRUCOD')	+ ")"			
			cQuery += " 					AND   SB1.D_E_L_E_T_  = '' )				"							 			
		//-- Filtra Categoria
		ElseIf oModelGrid:GetId() == 'INDDETAIL03'
			
			cQuery +=	" AND EXISTS ( SELECT 1 FROM " +RetSqlName("ACV") + " ACV "						
			cQuery += "					WHERE ACV.ACV_FILIAL = '" + xFilial('ACV') + "'"
			cQuery += "					AND   ACV.ACV_CODPRO = IN4_CODPRO 		"		
			cQuery += "					AND   ACV.ACV_CATEGO IN ( " + A002GetFld(oModelGrid, 'IND_CATCOD')	+ ")"
			cQuery += " 					AND   ACV.D_E_L_E_T_ = '')"
			
			
			
		//-- Filtra Mix			
		ElseIf oModelGrid:GetId() == 'INDDETAIL04'
			cQuery += "  AND EXISTS (	SELECT 1 FROM " + RetSQLName("SB1")+  " SB1 "															
			cQuery += "						WHERE SB1.B1_FILIAL 	= '" + xFilial('SB1') + "'"
			cQuery += "						AND   SB1.B1_COD 	  	= IN4_CODPRO  	"														
			cQuery += "						AND   SB1.B1_TIPO	  	IN ( " + A002GetFld(oModelGrid, 'IND_MIXPRD')	+ ")"			
			cQuery += " 						AND   SB1.D_E_L_E_T_  	= '' )			 	"
		//-- Filtra Armazem
		ElseIf oModelGrid:GetId() == 'INDDETAIL05'
			cQuery += "  AND EXISTS (  SELECT 1 FROM " + RetSQLName("SB2")+  " SB2" 															
			cQuery += "						WHERE SB2.B2_FILIAL 	= '" + xFilial('SB2') + "'"
			cQuery += "						AND   SB2.B2_COD 	  	= IN4_CODPRO 		"												
			cQuery += "						AND   SB2.B2_LOCAL	  	IN ( " + A002GetFld(oModelGrid, 'IND_ARMCOD')	+ ")"		
			cQuery += " 						AND   SB2.D_E_L_E_T_  	= '' )				"
		//-- Filtra Endereço	
		ElseIf oModelGrid:GetId() == 'INDDETAIL06'
			cQuery += "  AND EXISTS ( SELECT 1 FROM " + RetSQLName("SBF")+  " SBF "															
			cQuery += "					WHERE SBF.BF_FILIAL 	= '" + xFilial('SBF') + "'"
			cQuery += "					AND   SBF.BF_PRODUTO 	= IN4_CODPRO 		"												
			cQuery += "					AND   SBF.BF_LOCALIZ 	= IN ( " + A002GetFld(oModelGrid, 'IND_ENDCOD')	+ ")"			
			cQuery += " 					AND   SBF.D_E_L_E_T_   = '' )				"
			If lWMS
				//-- Filtro Endereço com WMS										
				cQuery += "  AND EXISTS ( SELECT 1 FROM " + RetSQLName("D14")+  " D14 "															
				cQuery += "					WHERE D14.D14_FILIAL = '" + xFilial('D14') + "'"
				cQuery += "					AND   D14.D14_PRODUT	= IN4_CODPRO 	"															
				cQuery += "					AND   D14.D14_ENDER 	IN ( " + A002GetFld(oModelGrid, 'IND_ENDCOD')	+ ")"				
				cQuery += " 					AND   D14.D_E_L_E_T_   = '' )	   "	
			EndIf
			//-- Filtro da aba Estruturas						
		ElseIf oModelGrid:GetId() == 'INDDETAIL07'
			cQuery += "  AND EXISTS( SELECT 1 FROM " + RetSQLName("SBF") + " SBF, " + RetSQLName("SBE") + " SBE "   															
			cQuery += "					WHERE SBF.BF_FILIAL 	= '"+ xFilial('SBF') + "'"	
			cQuery += "					AND   SBF.BF_PRODUTO = IN4_CODPRO 		"			
			cQuery += "					AND   SBE.BE_FILIAL 	= '" + xFilial('SBE') + "'"
			cQuery += "					AND   SBF.BF_LOCALIZ = SBE.BE_LOCAL 	"
			cQuery += "					AND   SBE.BE_ESTFIS 	= IN ( " + A002GetFld(oModelGrid, 'IND_ESTITE')	+ ")"
			cQuery += " 					AND   SBF.D_E_L_E_T_   = '' 			"
			cQuery += " 					AND   SBE.D_E_L_E_T_   = '' 			)"
		ElseIf oModelGrid:GetId() == 'INDDETAIL08'
			aCodFor := StrToKarr(A002GetFld(oModelGrid, 'IND_FORMUL'), ',')
			
			For nY := 1 To Len(aCodFor) 					
				cQuery+=	" AND " + aCodFor[nY]				
			Next nY										
		EndIf
	EndIf	
Next nI

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYALIAS")

While QRYALIAS->(!Eof())
	If Empty(cRecIN4)
		cRecIN4 := Str(QRYALIAS->R_E_C_N_O_) 
	Else 
		cRecIN4 += ", " +  Str(QRYALIAS->R_E_C_N_O_)	
	EndIf	
	QRYALIAS->(dbSkip())	
EndDo

QRYALIAS->(DbCloseArea())

If Empty(cRecIN4) 
	Help( ,, 'A002NPLAN',,'Não foram encontrados itens no Inventário que atendam aos filtros cadastrados na planilha', 1, 0 )
EndIf

Return !Empty(cRecIN4)


//-------------------------------------------------------------------
/*/{Protheus.doc} ()
Função que retonar o valos do campo solicitado. 

@author Matheus Lando Raimundo
@since 24/06/2015
@version P12.1.6
@return Nil
/*/
//------------------------------------------------------------------
Function A002GetFld(oModelGrid, cCampo)
Local cValues := ""
Local nI 		:= 1


For nI := 1 To oModelGrid:Length()
	oModelGrid:GoLine(nI)	
	If !oModelGrid:IsDeleted()
		If oModelGrid:GetValue('IND_CHKFIL')  
			If cValues == ""
				cValues := "'" + Alltrim(oModelGrid:GetValue(cCampo)) + "'"
			Else
				cValues += ", '" + Alltrim(oModelGrid:GetValue(cCampo)) + "'"
			EndIf
		EndIf			 
	EndIf
Next nI  

cValues := cValues

Return cValues

//-------------------------------------------------------------------
/*/{Protheus.doc} A002ExcINE(cInvent)
Funçao para exclusão de uma INE sem itens

@author Matheus Lando Raimundo
@since 24/06/2015
@version P12.1.6
@return Nil
/*/
//------------------------------------------------------------------
Function A002ExcINE(cInvent)
Local lRet := .T.

cQuery := "SELECT * FROM "+ RetSQLName("INE")
cQuery += " WHERE NOT EXISTS ( SELECT 1 FROM " + RetSQLName("IN4") 
cQuery += " WHERE IN4_CODINV = INE_CODINV AND "
cQuery += " IN4_PLANIL = INE_PLANIL) AND"
cQuery += " INE_CODINV = '" + cInvent + "' AND"
cQuery += " D_E_L_E_T_ = ''"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYALIAS")

While QRYALIAS->(!Eof())
	INE->(dbSetOrder(1))//INE_FILIAL+INE_CODINV+DTOS(INE_DTREFE)+INE_CODCON+INE_PLANIL+INE_CODOPE
	If INE->(dbSeek(xFilial("INE")+QRYALIAS->INE_CODINV+QRYALIAS->INE_DTREFE+QRYALIAS->INE_CODCON+QRYALIAS->INE_PLANIL+QRYALIAS->INE_CODOPE))
		Reclock("INE",.F.,.T.)
        DbDelete()
        MsUnlock()           
     EndIf
 	QRYALIAS->(dbSkip())	
EndDo

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} Est02Activ(oModel)
Ativação do Modelo, seta a variável cRecIN4 e libera o modelo para alteração

@author José Eulálio
@since 14/02/2016
@version P11
@return Nil
/*/
//------------------------------------------------------------------
Static Function Est02Activ(oModel)

cRecIN4 := ""

If oModel:GetOperation() == MODEL_OPERATION_UPDATE
	oModel:GetModel("INCMASTER"):GetStruct():SetProperty('INC_CODINV',MODEL_FIELD_WHEN,{||.F.})
	oModel:GetModel( 'INDDETAIL01' ):SetNoUpdateLine(.F.)
	oModel:GetModel( 'INDDETAIL02' ):SetNoUpdateLine(.F.)
	oModel:GetModel( 'INDDETAIL03' ):SetNoUpdateLine(.F.)
	oModel:GetModel( 'INDDETAIL04' ):SetNoUpdateLine(.F.)
	oModel:GetModel( 'INDDETAIL05' ):SetNoUpdateLine(.F.)
	oModel:GetModel( 'INDDETAIL06' ):SetNoUpdateLine(.F.)
	oModel:GetModel( 'INDDETAIL07' ):SetNoUpdateLine(.F.)
	oModel:GetModel( 'INDDETAIL08' ):SetNoUpdateLine(.F.)
ElseIf oModel:GetOperation() == MODEL_OPERATION_INSERT
	oModel:GetModel("INCMASTER"):GetStruct():SetProperty('INC_CODINV',MODEL_FIELD_WHEN,{||.T.})
EndIf

Return 

