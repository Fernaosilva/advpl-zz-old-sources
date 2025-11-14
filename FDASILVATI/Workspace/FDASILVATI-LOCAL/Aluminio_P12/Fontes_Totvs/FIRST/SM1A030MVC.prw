#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM1A030.CH"
#INCLUDE "ISAMQRY.CH"

//------------------------------------------------------------------------------
/*/{Protheus.doc} SM1A030MVC
Cadastro de Categorias Financeiras

@author		Jonatas Martins
@since		02/12/2015
@version	11.8
/*/
//------------------------------------------------------------------------------
Function SM1A030MVC()
Local oBrowse := Nil

oBrowse := FWMBrowse():New()

oBrowse:SetAlias("SED")
oBrowse:SetDescription(STR0001) //"Categorias Financeiras"

//Cria legendas
oBrowse:AddLegend( "SED->ED_TPCART $ '1/7'"			, "GREEN"	, STR0015 )	//"Categorias de Receita"
oBrowse:AddLegend( "SED->ED_TPCART $ '2/3/4/5/6'"	, "RED"		, STR0016 )	//"Categorias de Despesa"
oBrowse:AddLegend( "SED->ED_TPCART $ '8/9/0'"		, "BLACK"	, STR0017 )	//"Depreciação/Apropriação/Provisão"

oBrowse:Activate()

Return Nil

//==============================================================================
/*/{Protheus.doc} MenuDef
Monta estrutura de funções do Browse

@return		aRotina, array, Array de Rotinas

@author		Jonatas Martins
@since		02/12/2015
@version	11.8
/*/
//==============================================================================
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.SM1A030MVC" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.SM1A030MVC" OPERATION 3 ACCESS 0 //"Incluir" 
ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.SM1A030MVC" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0008 ACTION "VIEWDEF.SM1A030MVC" OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE STR0009 ACTION "VIEWDEF.SM1A030MVC" OPERATION 8 ACCESS 0 //"Imprimir"

ADD OPTION aRotina TITLE STR0018 ACTION "Pergunte('M1A030',.T.)" OPERATION 8 ACCESS 0	//"Parâmetros
ADD OPTION aRotina TITLE "Legenda" ACTION "M1A030Leg()" OPERATION 6 ACCESS 0	
ADD OPTION aRotina TITLE STR0019 ACTION "M1A030Video(.T.)" OPERATION 3 ACCESS 0	//"Vídeo de Treinamento" 

Return ( aRotina )

//==============================================================================
/*/{Protheus.doc} ModelDef
Modelo de dados do Cadastro de Categorias Financeiras

@return		oModel, objeto, Estrutura do modelo de Dados	

@author		Jonatas Martins
@since		02/12/2015
@version	11.8
/*/
//==============================================================================
Static Function ModelDef()

Local oStructSED	:= FWFormStruct(1,"SED",/*bAvalCampo*/,/*lViewUsado*/)
Local bPreActive	:= { |oModel| M1030PreAct( oModel ) }
Local oModel		:= Nil

oModel := MPFormModel():New("SM1A030MVC",/*bPreValid*/, SM1A030MVC_A030TDOK():New(), {|o| commit(o)},/*bCancel*/)
oModel:AddFields("SEDMASTER",/*cOwner*/,oStructSED,/*bPreValid*/,/*bPosValid*/,/*bCarga*/)
oModel:SetVldActivate( bPreActive )

oModel:SetDescription(STR0001)//"Categorias Financeiras"

Return ( oModel )

SMCREATE EVENT SM1A030MVC_A030TDOK PARAMS (oModel)

Return a030TdOk(oModel:GetOperation(), oModel)

//==============================================================================
/*/{Protheus.doc} ViewDef
Monta interface do Categorias Financeiras

@return		oView, objeto, Estrtura da interface 

@author		Jonatas Martins
@since		02/12/2015
@version	12
/*/
//==============================================================================
Static Function ViewDef()

Local oStructSED	:= FWFormStruct(2,"SED",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   		:= FWLoadModel("SM1A030MVC")
Local oView	 		:= Nil

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField("VIEW_SED",oStructSED,"SEDMASTER")

oView:CreateHorizontalBox("PAINEL",100)
oView:SetOwnerView("VIEW_SED","PAINEL") 

oView:SetCloseOnOk( {|| .T.} )

Return ( oView )

//==============================================================================
/*/{Protheus.doc} M1030PreAct
Função de Pré-Ativação do modelo de dados

@param		oModel	, Objeto, Estrutura do modelo de dados
@return		lRet	, Logico, Verdadeiro/Falso

@author		Jonatas Martins
@since		01/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M1030PreAct( oModel )

Local lRetVld		:= .T.
Local nOperation	:= oModel:GetOperation()
	
If nOperation == MODEL_OPERATION_DELETE	
	//------------------------
	// Validação de exclusão 
	//------------------------
	lRetVld :=	M1030Exlc()
EndIf	

Return ( lRetVld )

//==============================================================================
/*/{Protheus.doc} M1030Exlc
Função de validação da exclusão do registro

@param		Nenhum
@return		lDelet	, Logico, Verdadeiro/Falso

@author		Jonatas Martins
@since		01/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M1030Exlc()

Local aArea		:= GetArea()
Local aAreaSED	:= SED->( GetArea() )
Local cCodCat	:= SED->ED_CODCAT
Local lDelet	:= .T.

If SmCanDel(.T.,{	{"SE1",3,.T.},;
					{"SE2",3,.T.},;
					{"SE5",6,.T.},;						
					{"SE9",1,.T.},;
					{"SEE",1,.F.,{|| SEE->EE_CODCAT == SED->ED_CODCAT }} },;
					SED->ED_CODCAT, "SED")

	SED->( DbSetOrder(1) )		//ED_FILIAL+ED_CODCAT
	If SED->ED_CLASSE == "1" 	// Sintetica
		SED->( DbSkip() )
		If SED->( ! EOF() ) .And. SED->ED_FILIAL == xFilial("SED") .And. Alltrim(cCodCat) == Alltrim(SED->ED_CATSUP) 
			Help(2,"CCSINT",STR0013,STR0014)	//"Existem contas abaixo deste nível sintético"###"Exclua primeiramente todas as contas abaixo desde nível"
			lDelet := .F.
		EndIf
	EndIf
	
Else
	lDelet := .F.
EndIf

RestArea( aAreaSED )
RestArea( aArea )

Return ( lDelet )

Static Function commit(oModel)
Local nOper := oModel:GetOperation()
Local lRet := FWFormCommit(oModel,, {|o| SmDREDefCt(nOper) })

Return lRet

/*/{Protheus.doc} SmDREDefCt
Função para garantir que o registro padrão de DRE esteja atualizado

@param nOper, numeric, operação sendo executada

@author thiago.santos
@since 16/09/2016
@version 1.0
/*/
Function SmDREDefCt(nOper)
#IFDEF TOP
	Local nSelect := Select()
	Local cCodigo := Repl("0", TamSX3("Z26_CODIGO")[1])
	
	If nOper == MODEL_OPERATION_DELETE
		DelZ25(SED->ED_CODCAT)
	Else
		dbSelectArea("Z26")
		dbSetOrder(2)
		If !dbSeek(xFilial("Z26") + SED->ED_CODCAT + cCodigo)
			RecLock("Z26", .T.)
			Z26_FILIAL := xFilial("Z26")
			Z26_CODIGO := cCodigo
			Z26_CODCAT := SED->ED_CODCAT
			Z26_ITEM := IIF(ED_TPCART <> "1" .And. ED_TPCART <> "7", "0002", "0001")
			MSUnlock()
			RecLock("Z26", .T.)
			Z26_FILIAL := xFilial("Z26")
			Z26_CODIGO := cCodigo
			Z26_CODCAT := SED->ED_CODCAT
			Z26_ITEM := "0003"
			MSUnlock()
		EndIf
	EndIf
	
	dbSelectArea(nSelect)
#ENDIF
Return

Static Function DelZ25(cCodCat)

dbSelectArea("Z26")
dbSetOrder(2)
//Deletar todos os registros associados
While dbSeek(xFilial("Z26") + cCodCat)
	RecLock("Z26", .F.)
	dbDelete()
	MSUnlock()
EndDo

Return

/*/{Protheus.doc} SmVldSED
Valida SED

@author		thiago.santos
@since		04/10/2016
@version	1.0
/*/
Function SmVldSED()
Local lRet := .T.
Local cCampo := ReadVar()

If cCampo == "M->ED_CATSUP"
	lRet := Vazio() .Or. (ExistCpo("SED",, 1) .and. ValEntSup(M->ED_CATSUP, "SED", M->ED_CODCAT, "ED_CLASSE"))
	lRet := _atuCod()
EndIf

Return lRet

//Atualiza código de categoria sendo incluída de acordo com categoria pai
Static Function _atuCod()
Local lRet    := .T.

#IFDEF TOP
Local oModel  := FWModelActive()
Local oCab    := oModel:GetModel("SEDMASTER")
Local cCodSup := Alltrim(M->ED_CATSUP)
Local oLic    := SmGetLicense()
Local cSQL
Local nTam
If ValType(oModel) == "O" .And. oModel:GetId() == "SM1A030MVC" ;
	.And. oModel:GetOperation() == MODEL_OPERATION_INSERT ;
	.And. (Empty(oCab:GetValue("ED_CODCAT")) .Or. oLic:nProdId == 18)
	//Se o código automaticamente calculado estourar o limite do campo
	nTam := TamSX3("ED_CODCAT")[1]
	If Len(cCodSup) + 2 > nTam
		SmHelp(2, "operationDenied", "Operação não permitida", "Não é permitido incluir mais um nível de categoria")
		lRet := .F.
	ElseIf Empty(cCodSup)
		oCab:LoadValue("ED_CODCAT", Space(nTam))
	Else
		cSQL := "ED_CODCAT LIKE " + Any2DbStr(cCodSup + "%") + " and ED_CODCAT != " + Any2DbStr(cCodSup)
		cCod := SmSQLGet("SED", "MAX(ED_CODCAT)", cSQL)
		If Empty(cCod)
			cCod := cCodSup + "01"
		Else
			cCod := cCodSup + Soma1(SubStr(cCod, Len(cCodSup) + 1, 2))
			If cCod == cCodSup + "01"
				SmHelp(2, "operationDenied", "Operação não permitida", "Número máximo de subcategorias atingido")
				lRet := .F.
			EndIf
		EndIf
		If cCod != nil
			lRet := lRet .And. oCab:LoadValue("ED_CODCAT", cCod)
		EndIf
	EndIf
EndIf
#ENDIF

Return lRet

/*/{Protheus.doc} SmVldSED
When para SED

@author		thiago.santos
@since		04/10/2016
@version	1.0
/*/
Function SmWhenSED(cCampo)
Local lRet := .T.
#IFDEF TOP
Local oLic

If cCampo == "ED_CODCAT"
	oLic := SmGetLicense()
	lRet := (oLic:nProdId != 18)
EndIf
#ENDIF
Return lRet