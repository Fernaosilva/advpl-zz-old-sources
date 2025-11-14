#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM3M020.CH"
#INCLUDE "ISAMQRY.CH"
#INCLUDE "SDIC.CH"

Static lUpdSaldo := .F.

//------------------------------------------------------------------------------
/*/{Protheus.doc} SM3M020MVC
Cadastro de saldos iniciais

@author		Jonatas Martins
@since		08/12/2015
@version	11.8
/*/
//------------------------------------------------------------------------------
Function SM3M020MVC()

Local oBrowse := Nil

oBrowse := FWMBrowse():New()

oBrowse:SetAlias("SB9")
oBrowse:SetDescription(STR0006) //"Saldos Iniciais"

oBrowse:Activate()

Return Nil

//==============================================================================
/*/{Protheus.doc} MenuDef
Monta estrutura de funções do Browse

@return		aRotina, array, Array de Rotinas

@author		Jonatas Martins
@since		08/12/2015
@version	11.8
/*/
//==============================================================================
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION "VIEWDEF.SM3M020MVC" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.SM3M020MVC" OPERATION 3 ACCESS 0 //"Incluir" 
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.SM3M020MVC" OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE "Imprimir" ACTION "VIEWDEF.SM3M020MVC" OPERATION 8 ACCESS 0 //"Imprimir"

Return ( aRotina )

//==============================================================================
/*/{Protheus.doc} ModelDef
Modelo de dados do Cadastro de saldos iniciais

@return		oModel, objeto, Estrutura do modelo de Dados	

@author		Jonatas Martins
@since		08/12/2015
@version	11.8
/*/
//==============================================================================
Static Function ModelDef()

Local oStructSB9	:= FWFormStruct(1,"SB9",/*bAvalCampo*/,/*lViewUsado*/)
Local bPosValid		:= { |oModel| M3020PosVld( oModel ) }
Local bCommit		:= { |oModel| M3020Commit( oModel ) }
Local oModel		:= Nil

oModel := MPFormModel():New("SM3M020MVC",/*bPreValid*/,bPosValid, bCommit ,/*bCancel*/)
oModel:AddFields("SB9MASTER",/*cOwner*/,oStructSB9,/*bPreValid*/,/*bPosValid*/,/*bCarga*/)

oModel:SetDescription(STR0001)//"Categorias Financeiras"

Return ( oModel )

//==============================================================================
/*/{Protheus.doc} ViewDef
Monta interface do Categorias Financeiras

@return		oView, objeto, Estrtura da interface 

@author		Jonatas Martins
@since		08/12/2015
@version	12
/*/
//==============================================================================
Static Function ViewDef()

Local oStructSB9	:= FWFormStruct(2,"SB9",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   		:= FWLoadModel("SM3M020MVC")
Local oView	 		:= Nil

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField("VIEW_SB9",oStructSB9,"SB9MASTER")

oView:CreateHorizontalBox("PAINEL",100)
oView:SetOwnerView("VIEW_SB9","PAINEL") 

oView:SetCloseOnOk( {|| .T.} )

Return ( oView )

//==============================================================================
/*/{Protheus.doc} M3020PosVld
Bloco de Pós-validação do modelo de dados

@param		oModel		, Objeto, Estrutura do modelo de dados
@return		lRetPosVld	, Logico, Verdadeiro/Falso

@author		Jonatas Martins
@since		01/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M3020PosVld( oModel )

Local lRetPosVld	:= .T.
Local nOperation	:= oModel:GetOperation()
Local oSB9          := oModel:GetModel("SB9MASTER")
Local cCodProd		:= oSB9:GetValue("B9_CODPROD")
Local cLocal		:= oSB9:GetValue("B9_LOCAL")
Local cLote			:= oSB9:GetValue("B9_LOTE")
Local cDtFabri		:= oSB9:GetValue("B9_DTFABRI")
Local cDtValid		:= oSB9:GetValue("B9_DTVALID")
Local cDataCad		:= oSB9:GetValue("B9_DATA")

If nOperation <> MODEL_OPERATION_VIEW
	//--------------------------------------------------
	// Validação de campos / Validação de movimentações
	//--------------------------------------------------
	If M020VALID(cCodProd,cLocal,cLote,cDtValid,cDataCad,nOperation) .And. M020VERMOV(cCodProd,cLocal,cLote,nOperation)	 
		//----------------------------------
		// Habilita a atualização de Saldo  
		//----------------------------------
		lUpdSaldo := .T.
	Else
		lRetPosVld := .F.
	EndIf
EndIf

Return ( lRetPosVld )

//==============================================================================
/*/{Protheus.doc} M020VALID
Função de validação de campos  

@param		oModel	, Objeto	, Estrutura do modelo de dados
@param		cCodProd, caracter	, Codigo do Produto
@param		cLocal	, caracter	, Armazem
@param		cLote	, caracter	, Codigo do Lote
@param		cDtValid, caracter	, Data de Fabricação
@param		cDataCad, caracter	, Data de Cadstro

@return		lRet	, Logico, Verdadeiro/Falso

@author		Jonatas Martins
@since		01/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M020VALID(cCodProd,cLocal,cLote,cDtValid,cDataCad,nOper) 

Local lRet	 	:= .T.

Default cCodProd:= ""
Default cLocal	:= ""
Default cLote	:= ""
Default cDataCad:= ""

lRet := ExistChav("SB9", cCodProd + cLocal + cLote + DtoS(cDataCad) , 1) .And. SmVldDtLot("SB9",Nil) 

If lRet 
	If SmUseLote(cCodProd) $ "L/F" .And. ( Empty(cLocal) .Or. Empty(cDtValid) )
		Help(2,'CTRLLOTE','Este produto possue controle de lote!','Preencha os campos de lote e data de validade!')
		lRet := .F.
	EndIf
EndIf

If lRet 
	If !SmUseLote(cCodProd) $ "L/F" .And. ( !Empty(cLote) .Or. !Empty(cDtValid) )
		Help(2,'CTRLLOTE','Este produto não possue controle de lote!','Os campos de lote e data de validade devem estar em branco!')
		lRet := .F.
	EndIf
EndIf

Return ( lRet )

//==============================================================================
/*/{Protheus.doc} M020VERMOV
Verifica se existe movimentacao do produto.

@param		cCodProd	, caracter, Codigo do produto
@param		cLocal		, caracter, Codigo do Armazem 
@param		cLote		, caracter, Codigo do lote
@param		nOper		, numerico, Tipo da operação

@return		lExitMov, Logico, Verdadeiro/Falso

@author		Jonatas Martins
@since		08/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M020VERMOV( cCodProd,cLocal,cLote, nOper )

Local aArea		:= GetArea()
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSD3	:= SD3->(GetArea())
Local lExistMov := .T.

Default cCodProd 	:= ""
Default cLocal	 	:= ""
Default cLote	 	:= CriaVar("SB2","B2_LOTE")
Default nOper		:= 0

If Empty(cCodProd) .Or. Empty(cLocal)     
	Help(2,'M020VerMov','Erro na Funcao M020VERMOV!','Entre em contato com o suporte First')
	lExistMov := .F.
EndIf

If nOper == MODEL_OPERATION_DELETE     
	//-------------------------------------------
	// Verifica Movimentacao no SD1                   
	//-------------------------------------------       
	If lExistMov
		dbSelectArea('SD1')
		dbSetOrder(10)
		If SMSeek(xFilial("SD1")+cCodProd+cLocal+cLote, .F.)
			lExistMov := .F.
			Help(2,'M3M020Mov',STR0008,STR0009) //"Este produto não pode ser excluído, pois existe movimentação para o mesmo."###"Não poderá excluir o saldo inicial de um produto que já sofreu movimentação"
		EndIf
	EndIf		
	
	//-------------------------------------------
	// Verifica Movimentacao no SD2                   
	//-------------------------------------------
	If lExistMov
		dbSelectArea('SD2')
		dbSetOrder(10)
		If SMSeek(xFilial("SD2")+cCodProd+cLocal+cLote, .F.)
			lExistMov := .F.
			Help(2,'M3M020Mov',STR0008,STR0009) //"Este produto não pode ser excluído, pois existe movimentação para o mesmo."###"Não poderá excluir o saldo inicial de um produto que já sofreu movimentação"
		EndIf
	EndIf
	
	//-------------------------------------------
	// Verifica Movimentacao no SD3                   
	//-------------------------------------------
	If lExistMov
		dbSelectArea('SD3')
		dbSetOrder(7)
		If SMSeek(xFilial("SD3")+cCodProd+cLocal+cLote, .F.)
			lExistMov := .F.
			Help(2,'M3M020Mov',STR0008,STR0009) //"Este produto não pode ser excluído, pois existe movimentação para o mesmo."###"Não poderá excluir o saldo inicial de um produto que já sofreu movimentação"
		EndIf
	EndIf   
EndIf         

RestArea(aAreaSD1)
RestArea(aAreaSD2)
RestArea(aAreaSD3)
RestArea(aArea)

Return ( lExistMov )

//==============================================================================
/*/{Protheus.doc} M3020Commit
Bloco de Commit do dados

@param		oModel	, Objeto, Estrutura do modelo de dados

@return		.T.		, Logico, Verdadeiro

@author		Jonatas Martins
@since		08/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M3020Commit( oModel )
Local nOper		:= oModel:GetOperation()
Local oSB9      := oModel:GetModel("SB9MASTER")
Local cCodProd	:= ""
Local cLocal	:= ""
Local cLote		:= ""
Local dValidade	:= Nil
Local dFabrica	:= Nil

Local bAfter	:= {|oModel,cId,cAlias| M3020AtSld( oModel, cId, cAlias, ;
										nOper, cCodProd, cLocal, cLote, dValidade, dFabrica) }

Default oModel := Nil

If ValType( oModel ) == "O" 	
	cCodProd	:= oSB9:GetValue("B9_CODPROD")
	cLocal		:= oSB9:GetValue("B9_LOCAL")
	cLote		:= oSB9:GetValue("B9_LOTE")
	dValidade	:= oSB9:GetValue("B9_DTVALID")
	dFabrica	:= oSB9:GetValue("B9_DTFABRI")

	If nOper <> MODEL_OPERATION_VIEW .And. lUpdSaldo
		FwFormCommit( oModel, Nil , bAfter )
	EndIf 
EndIf

Return ( .T. )

//==============================================================================
/*/{Protheus.doc} M3020AtSld
Função executada no bloco de "AfterCommit" do modelo
responsável pela atualizacao do Saldo SB2            

@param		oModel		, Objeto	, Estrutura do modelo de dados
@param		cId			, caracter	, ID do modelo de dados
@param		nOper		, numerico	, Tipo da operação
@param		cCodProd	, caracter	, Codigo do Produto
@param		cLocal		, caracter	, Armazem
@param		cLote		, caracter	, Codigo do Lote
@param		dValidade	, data		, Data de validade
@param		dFabrica	, data		, Data de fabricação

@return		lSaldoOk, Logico	, Verdadeiro/Falso

@author		Jonatas Martins
@since		01/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M3020AtSld( oModel,cId,cAlias,nOper,cCodProd,cLocal,cLote,dValidade,dFabrica)

Local aArea		:= GetArea()
Local aAreaSB2	:= SB2->(GetArea())

Local nSaldo	:= 0
Local aSaldo  	:= {}

Default oModel 		:= Nil
Default cId			:= ""
Default cAlias		:= ""
Default nOper		:= 0
Default cCodProd	:= ""
Default cLocal		:= ""
Default dValidade	:= Nil
Default dFabrica	:= Nil

If ValType( oModel ) == "O" .And. cId == "SB9MASTER" .And. ! Empty( cCodProd )
	aSaldo := SMCalEst(cCodProd,cLocal,Ctod("31/12/49","ddmmyy"),cLote)
	nSaldo := aSaldo[1]  // quantidade

	If SMSeekSB2(cCodProd,cLocal,xFilial("SB2"),cLote,dValidade,dFabrica)
		RecLock("SB2",.F.)
	
		If nOper == MODEL_OPERATION_DELETE
			dbDelete()
		Else
			SB2->B2_QATU := nSaldo
		EndIf
	
		SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
		MsUnlock()
	EndIf
Else
	Help(2,'M3020AtSld','Erro na função (M3020AtSld) de atualização de saldo SB2 !','Entre em contato com o suporte First')
EndIf

RestArea(aAreaSB2)
RestArea(aArea)

Return Nil

//=============================================================================
/*/{Protheus.doc} SM3LOADMDL
Função chamado no método rest do arquivo MVCInitialBalance para carregar 
o modelo de dados e inicializar a variável "INLCUI" devido a necessidade
da função "ExistCpo" do fonte Smxfun.prw.            

@param		aInput			, array		, Dados de input
@param		nOper			, numerico	, Tipo da operação
@param		aContent		, array		, Estrutura do formulário de dados
@param		cCaFormModel	, caracter	, Id do fomulário

@return		SmJson2MVC, função , Metodo de retorno REST

@author		Jonatas Martins
@since		08/12/2015
@version	11.8
/*/
//=============================================================================
Function SM3LOADMDL(nOper, aContent, aFormModel)

Local oModel := FwLoadModel("SM3M020MVC")

Private INCLUI   := (nOper == MODEL_OPERATION_INSERT)

oModel:SetOperation(nOper)

If !oModel:Activate()
	SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
EndIf

Return SmJson2MVC(aContent, oModel,, aFormModel) 

//=============================================================================


