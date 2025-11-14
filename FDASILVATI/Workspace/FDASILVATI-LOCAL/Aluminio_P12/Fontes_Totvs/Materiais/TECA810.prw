#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TECA810.CH'

//------------------------------------------------------------------------------
/*/{Protheus.doc} TECA810
	Cadastro Kit para Alocaçaõ
@sample 	TECA810() 
@since		29/08/2013       
@version	P11.90
/*/
//------------------------------------------------------------------------------
Function TECA810()

Local oBrw := FwMBrowse():New()

oBrw:SetAlias( 'TEZ' )
oBrw:SetMenudef( "TECA810" )
oBrw:SetDescription( OEmToAnsi( STR0001 ) ) // "Kits para Locação"
oBrw:Activate()

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} Menudef
	Rotina para construção do menu
@sample 	Menudef() 
@since		29/08/2013       
@version 	P11.90
@return 	aMenu, ARRAY, lista de opções disponíveis para usuário x rotina
/*/
//------------------------------------------------------------------------------
Static Function Menudef()

Local aMenu := {}

ADD OPTION aMenu Title STR0002  Action 'PesqBrw'        OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aMenu Title STR0003  Action 'VIEWDEF.TECA810' OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aMenu Title STR0004  Action 'VIEWDEF.TECA810' OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aMenu Title STR0005  Action 'VIEWDEF.TECA810' OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aMenu Title STR0006  Action 'VIEWDEF.TECA810' OPERATION 5 ACCESS 0 //"Excluir"

Return aMenu

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@since 29/08/2013
@version 	P11.90
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView := Nil
Local oMdlKit := ModelDef()

Local oStrCabec := FWFormStruct( 2,'TEZ', {|cCampo|  ( Alltrim( cCampo )$"TEZ_PRODUT+TEZ_PRODES" ) } )
Local oStrGrid  := FWFormStruct( 2,'TEZ', {|cCampo| !( Alltrim( cCampo )$"TEZ_PRODUT+TEZ_PRODES" ) } )

oStrGrid:RemoveField( "TEZ_PRODUT" )

oView := FWFormView():New()

oView:SetModel(oMdlKit)
oView:SetDescription(STR0007) // "Cadastro de Kit"

oView:AddField("CABEC",oStrCabec,"TEZ_CABEC")
oView:AddGrid("GRID",oStrGrid,"TEZ_GRID")

//--------------------------------------
//		Cria os Box's
//--------------------------------------
oView:CreateHorizontalBox( "SUPERIOR", 10 )  // Cabeçalho
oView:CreateHorizontalBox( "INFERIOR", 90 )  // Grid

//--------------------------------------
//		Associa os componentes ao Box
//--------------------------------------
oView:SetOwnerView( 'CABEC', 'SUPERIOR' ) 
oView:SetOwnerView( 'GRID' , 'INFERIOR' )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@since 29/08/2013
@version 11.90
/*/
//-------------------------------------------------------------------

Static Function ModelDef()

Local oModel := Nil

Local oStrCabec := FWFormStruct(1,'TEZ', {|cCampo|  ( Alltrim( cCampo )$"TEZ_PRODUT+TEZ_PRODES" ) } )
Local oStrGrid  := FWFormStruct(1,'TEZ', {|cCampo| !( Alltrim( cCampo )$"TEZ_PRODES" ) } )

oStrGrid:SetProperty( "TEZ_PRODUT", MODEL_FIELD_OBRIGAT, .F. )

oModel := MPFormModel():New('TECA810')
oModel:AddFields("TEZ_CABEC",/*cOwner*/,oStrCabec)
oModel:AddGrid("TEZ_GRID", "TEZ_CABEC", oStrGrid, {|oMdlG,nLine,cAcao,cCampo| At810DelPrd( oMdlG,nLine,cAcao,cCampo ) },/*bLinePost*/,/*bPreVal*/,/*bPosVal*/,/*bLoad*/)

oModel:SetRelation("TEZ_GRID",{ { "TEZ_FILIAL", "xFilial('TEZ')" }, { "TEZ_PRODUT", "TEZ_PRODUT" } },TEZ->(IndexKey( 1 ) ) )
oModel:SetPrimaryKey( {} )
oModel:SetDescription(STR0007) // 'Cadastro de Kit'

Return oModel


//------------------------------------------------------------------------------
/*/{Protheus.doc} At810VldKey
	Valida a chave do cadastro de Kit para Locação
@sample 	At810VldKey() 
@since		29/08/2013       
@version	P11.90
@return 	lRet, LOGICO, permite ou não a inclusão daquele registro
/*/
//------------------------------------------------------------------------------
Function At810VldKey()

Local lRet := ( ExistCpo( "SB1", FwFldGet("TEZ_PRODUT"), 1 ) .And. ;
				Posicione( "SB1", 1, xFilial("SB1")+FwFldGet("TEZ_PRODUT"), "B1_TIPO" ) == "KT" )

If lRet 
	TEZ->( DbSetOrder( 1 ) ) // TEZ_FILIAL+TEZ_PRODUT
	
	If ( TEZ->( DbSeek( xFilial("TEZ")+FwFldGet("TEZ_PRODUT") ) ) )
		lRet := .F.
		Help( , ,'PRODKIT',, STR0008,1,0) //"Produto referência para o kit não pode estar em duas composições ao mesmo tempo." 
	EndIf

EndIf

Return lRet 

//------------------------------------------------------------------------------
/*/{Protheus.doc} At810VldKey
	Valida a chave do cadastro de Kit para Locação
@sample 	At810VldKey() 
@since		29/08/2013       
@version	P11.90
@return 	lRet, LOGICO, permite ou não a inclusão daquele registro
/*/
//------------------------------------------------------------------------------
Function At810VldItem()

Local lRet := ( ExistCpo( "SB1", FwFldGet("TEZ_ITPROD"), 1 ) .And. ;
				Posicione( "SB1", 1, xFilial("SB1")+FwFldGet("TEZ_ITPROD"), "B1_TIPO" ) != "KT" )

Return lRet 

//------------------------------------------------------------------------------
/*/{Protheus.doc} At810IniItDes
	Inicializa a descrição do produto
@sample 	At810IniItDes() 
@since		29/08/2013       
@version	P11.90
@return 	cDescricao, CHARACTER, conteúdo da descrição 
/*/
//------------------------------------------------------------------------------
Function At810IniItDes()

Local cDescricao := ""
Local oMdlAtivo  := FwModelActive()
Local oMdlGrid   := Nil

If oMdlAtivo:GetId()=="TECA810"
	
	oMdlGrid := oMdlAtivo:GetModel( "TEZ_GRID" )
	
	If oMdlGrid:GetOperation()!=MODEL_OPERATION_INSERT .And. oMdlGrid:GetLine()==0
		
		cDescricao := POSICIONE( "SB1", 1, xFilial("SB1")+TEZ->TEZ_ITPROD,"B1_DESC" )
	EndIf

EndIf

Return cDescricao

//------------------------------------------------------------------------------
/*/{Protheus.doc} At810DelPrd
	Valida a exclusão do item do grid
@sample 	At810DelPrd() 
@since		29/08/2013       
@version	P11.90
@param  	oMdlGrid, OBJECT, modelo de dados do grid
@return 	lRet, LOGIC, pode ou não realizar a exclusão da linha 
/*/
//------------------------------------------------------------------------------
Static Function At810DelPrd( oMdlG,nLine,cAcao,cCampo )

Local lRet := .T.
Local cCodKit := M->TEZ_PRODUT
Local cQryAlias := GetnextAlias()

If oMdlG:GetOperation()==MODEL_OPERATION_UPDATE .And. Alltrim( cAcao ) == "DELETE"

	If AliasInDic("TEW")
	
		#IFDEF TOP
			// Executa a consulta na tabela de movimento
			BeginSql Alias cQryAlias
			
				SELECT 
					1 
				FROM 
					%Table:TEZ% TEZ
				WHERE 	TEZ.%NotDel% AND TEZ.TEZ_FILIAL = %xFilial:TEZ% AND 
						TEZ.TEZ_PRODUT = %Exp:cCodKit% AND TEZ.TEZ_ITPROD = %Exp:oMdlG:GetValue("TEZ_ITPROD")% AND
				EXISTS ( SELECT 1 FROM %Table:TEW% TEW
					TEW.%NotDel% AND TEW.TEW.TEW_FILIAL = %xFilial:TEW% AND  
					TEW.TEW_PRODUT = TEZ.TEZ_ITPROD AND TEW.TEW_CODKIT = TEZ.TEZ_PRODUT )
			
			EndSql
		
			If (cQryAlias)->( !EOF() )
				lRet := .F.
			EndIf
		
		#ENDIF
	
	EndIf

EndIf

Return lRet