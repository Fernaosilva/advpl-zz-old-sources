#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "MATA002.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} MATA002()
Cadastro dos Campos da Amarracao Tipo de Operacao X CFOP
@author Bruno Schmidt
@since 22/04/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function MATA002() 
Local oBrowse  

If cPaisLoc == "BRA"
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("DHJ")                                          
	oBrowse:SetDescription(STR0001) 
	oBrowse:Activate()
EndIf

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definicao do Menu
@author Bruno Schmidt
@since 22/04/2015
@version 1.0
@return aRotina (vetor com botoes da EnchoiceBar)
/*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina := {} //Array utilizado para controlar opcao selecionada

aAdd(aRotina,{STR0002,"PesqBrw"			,0,1,1,NIL})//"Pesquisar"
aAdd(aRotina,{STR0003,"VIEWDEF.MATA002",0,2,1,NIL})//"Visualizar"
aAdd(aRotina,{STR0004,"VIEWDEF.MATA002",0,3,1,NIL})//"Incluir"
aAdd(aRotina,{STR0005,"VIEWDEF.MATA002",0,4,1,NIL})//"Alterar"
aAdd(aRotina,{STR0006,"VIEWDEF.MATA002",0,5,1,NIL})//"Excluir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef() 
Definicao do Modelo
@author Bruno Schmidt
@since 22/04/2015
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()  

Local oStruCab	:= FWFormStruct(1,"DHJ",{|cCampo| AllTrim(cCampo) $ "DHJ_TPOP|DHJ_DESCTP"}) //Estrutura Cabecalho Matriz Abastecimento 
Local oStruGrid	:= FWFormStruct(1,"DHJ",{|cCampo| AllTrim(cCampo) $ "DHJ_CFOP|DHJ_DESCCF"})//Estrutura Itens Matriz Abastecimento
Local oModel   := Nil //Modelo de Dados MVC 

If cPaisLoc == "BRA"
	//------------------------------------------------------
	//        Cria a estrutura basica
	//------------------------------------------------------
	oModel:= MPFormModel():New("MATA002", /*Pre-Validacao*/,/*Pos-Validacao*/,/*Commit*/,/*Cancel*/)
	
	//------------------------------------------------------
	//        Adiciona o componente de formulario no model 
	//     Nao sera usado, mas eh obrigatorio ter
	//------------------------------------------------------    
	oModel:AddFields("DHJMASTER",/*cOwner*/,oStruCab)
	oModel:AddGrid("DHJDETAILS","DHJMASTER",oStruGrid,,{|oModel| VldGrd02(oModel)})
	
	//--------------------------------------
	//        Configura o model
	//--------------------------------------
	oModel:SetPrimaryKey( {} ) //Obrigatorio setar a chave primaria (mesmo que vazia)
	oModel:SetRelation("DHJDETAILS",{{"DHJ_FILIAL",'xFilial("DHJ")'},{"DHJ_TPOP","DHJ_TPOP"}},DHJ->(IndexKey(1)))
	oModel:GetModel("DHJDETAILS"):SetUniqueLine({"DHJ_CFOP"})
Endif

Return oModel 


//--------------------------------------------------------------------
/*/{Protheus.doc} ViewDef() 
Definicao da View
@author Bruno Schmidt
@since 22/04/2015
@version 1.0
@return oView
/*/
//--------------------------------------------------------------------
Static Function ViewDef()  

Local oModel		:= FWLoadModel( "MATA002" )     //Carrega model definido
Local oStruCab	:= FWFormStruct(2,"DHJ",{|cCampo| AllTrim(cCampo) $ "DHJ_TPOP|DHJ_DESCTP"}) //Estrutura Cabecalho Matriz Abastecimento 
Local oStruGrid	:= FWFormStruct(2,"DHJ",{|cCampo| AllTrim(cCampo) $ "DHJ_CFOP|DHJ_DESCCF"})//Estrutura Itens Matriz Abastecimento
Local oView		:= FWFormView():New()

//--------------------------------------
//        Associa o View ao Model
//--------------------------------------
oView:SetModel(oModel)  //-- Define qual o modelo de dados será utilizado
oView:SetUseCursor(.F.) //-- Remove cursor de registros'

//--------------------------------------
//      Insere os componentes na view
//--------------------------------------
oView:AddField("MASTER_DHJ",oStruCab,"DHJMASTER")   //Cabecalho da matriz de abastecimento
oView:AddGrid("DETAILS_DHJ",oStruGrid,"DHJDETAILS")      //Itens da matriz de abastecimento

//--------------------------------------
//        Cria os Box's
//--------------------------------------
oView:CreateHorizontalBox("CABEC",20)
oView:CreateHorizontalBox("GRID",80)

//--------------------------------------
//        Associa os componentes
//--------------------------------------
oView:SetOwnerView("MASTER_DHJ","CABEC")
oView:SetOwnerView("DETAILS_DHJ","GRID")


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} A002VldTP()
Valida se o Campo Tipo de operacao existe cadastrado.
@author Bruno Schmidt
@since 22/04/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function A002VldTP()
Local lRet := .T.
 
lRet:= SX5->(dbSeek(xFilial("SX5")+"DJ"+FwFldGet("DHJ_TPOP")))
If !lRet
    Help(" ",1,"REGNOIS")
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} A002VldCF()
Valida se o Campo Tipo de operacao existe cadastrado.
@author Bruno Schmidt
@since 22/04/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function A002VldCF()
Local lRet := .T.
 
lRet:= SX5->(dbSeek(xFilial("SX5")+"13"+FwFldGet("DHJ_CFOP")))
If !lRet
    Help(" ",1,"REGNOIS")
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} A002VldGrd()
Valida se o Campo Tipo de operacao existe cadastrado.
@author Bruno Schmidtadmin
@since 22/04/2015
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function VldGrd02(oModelGrid)
Local lRet := .T.
//Local oModDHJ := oModel:GetModel("DHJDETAILS")

DHJ->(DbSetOrder(2))
lRet := !DHJ->(dbSeek(xFilial("DHJ") + oModelGrid:GetValue('DHJ_CFOP')))

If !lRet
    Help(" ",1,"REGNOIS")
    lRet:= .F.
EndIf

Return lRet
