#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM3M120.CH"
#INCLUDE "ISAMQRY.CH"

//==============================================================================
/*/{Protheus.doc} SM3M120MVC
Cadastro de inventário

@author		Jonatas Martins
@since		15/12/2015
@version	11.8
/*/
//==============================================================================
Function SM3M120MVC()
Local oBrowse := Nil
Private cColetor
Private cLoadType := "1"
Private cCloseInv := "1"

//--------------------------------------
// Inicializa perguntas
//--------------------------------------
Pergunte("M3M120",.F.)

//--------------------------------------
// Define tecla de atalho dos parâmtros
//--------------------------------------
SetKey(VK_F12,{|a,b|AcessaPerg("M3M120",.T.)})

oBrowse := FWMBrowse():New()

oBrowse:SetAlias("SB7")
oBrowse:SetDescription(STR0006) //"Inventário"

//--------------------------------------
// Cria legendas
//--------------------------------------
oBrowse:AddLegend( "Empty(SB7->B7_DTPROC)"	, "GREEN"	, "Não Processado" )
oBrowse:AddLegend( "!Empty(SB7->B7_DTPROC)"	, "BLACK"	, "Processado" )	

oBrowse:Activate()

Return Nil

//==============================================================================
/*/{Protheus.doc} MenuDef
Monta estrutura de funções do Browse

@return		aRotina, array, Array de Rotinas

@author		Jonatas Martins
@since		15/12/2015
@version	11.8
/*/
//==============================================================================
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION "VIEWDEF.SM3M120MVC" OPERATION 2 ACCESS 0		//"Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.SM3M120MVC" OPERATION 3 ACCESS 0		//"Incluir" 
ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.SM3M120MVC" OPERATION 4 ACCESS 0		//"Alterar"
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.SM3M120MVC" OPERATION 5 ACCESS 0		//"Excluir"

ADD OPTION aRotina TITLE "Processa"	ACTION "SM3M120Prc" OPERATION 6 ACCESS 0				//"Processa"
ADD OPTION aRotina TITLE "Legenda"	ACTION "M3M120Lege" OPERATION 7 ACCESS 0	 			//"Legenda"
ADD OPTION aRotina TITLE STR0039 	ACTION "Pergunte('M3M120',.T.)" OPERATION 8 ACCESS 0	//"Parâmetros"

Return ( aRotina )

//==============================================================================
/*/{Protheus.doc} ModelDef
Modelo de dados de Inventário

@return		oModel, objeto, Estrutura do modelo de Dados	

@author		Jonatas Martins
@since		15/12/2015
@version	11.8
/*/
//==============================================================================
Static Function ModelDef()

Local bAvalCabCpo 	:= { |cCampo| AllTrim(cCampo) $ "B7_DATA|B7_DESCINV|B7_LOCAL|B7_SEQ" }

Local oStruCab		:= FWFormStruct(1,"SB7",bAvalCabCpo,/*lViewUsado*/)
Local oStruGrid		:= FWFormStruct(1,"SB7",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel		:= Nil

Local bPreActive	:= { |oModel| M3M120PAct( oModel ) }
Local bPreGridVld	:= { || M3M120GridVld() }	
Local bCommit		:= { |oModel| commit( oModel ) }

//-------------------------------------------
// Habilita campo como obrigatório
//-------------------------------------------
//oStruCab:SetProperty('B7_DESCINV', MODEL_FIELD_OBRIGAT, .T.)

//--------------------------------------------
// Remove obrigatoriedade de campos do grid
//--------------------------------------------
oStruGrid:SetProperty('B7_DATA', MODEL_FIELD_OBRIGAT, .F.)
oStruGrid:SetProperty('B7_LOCAL', MODEL_FIELD_OBRIGAT, .F.)

//---------------------------
// Inicializa campo de data
//---------------------------
oStruCab:SetProperty("B7_DATA",MODEL_FIELD_INIT,FWBuildFeature( STRUCT_FEATURE_INIPAD , "dDataBase" ) )

//--------------------------------------
// Insere validação nos campos
//--------------------------------------
oStruCab:SetProperty("B7_LOCAL",MODEL_FIELD_VALID,FWBuildFeature( STRUCT_FEATURE_VALID , "M3M120Vld(2)" ) )
oStruGrid:SetProperty("B7_COD",MODEL_FIELD_VALID,FWBuildFeature( STRUCT_FEATURE_VALID , "M3M120PrdVld()" ) )
oStruCab:SetProperty("B7_LOCAL",MODEL_FIELD_WHEN,FWBuildFeature( STRUCT_FEATURE_WHEN , "INCLUI" ) )

//--------------------------
// Istância modelo de dados
//--------------------------
oModel := MPFormModel():New("SM3M120MVC",/*bPreValid*/,/*bPosValid*/,bCommit,/*bCancel*/)

//---------------------------------
// Cria cabeçalho e itens
//---------------------------------
oModel:AddFields("SB7MASTER",/*cOwner*/,oStruCab,/*bPreValid*/,/*bPosValid*/,/*bCarga*/)
oModel:AddGrid("SB7DETAIL","SB7MASTER",oStruGrid,/*bPreGridVld*/,/*bPosValid*/,/*bCarga*/)
oModel:GetModel("SB7DETAIL"):SetUseOldGrid(.F.) //Performance
//---------------------------------------------
// Cria relacionamento do cabeçalho e itens
//---------------------------------------------
oModel:SetRelation("SB7DETAIL",{ {"B7_FILIAL","xFilial('SB7')"},{"B7_DATA","B7_DATA"},{"B7_LOCAL","B7_LOCAL"},{"B7_SEQ","B7_SEQ"} },SB7->(IndexKey(7)) )

//---------------------------------------
// Ativa cotrole de duplicidade da linha
//---------------------------------------
oModel:GetModel("SB7DETAIL"):SetUniqueLine({"B7_COD", "B7_LOTE"})	
oModel:GetModel("SB7DETAIL"):SetMaxLine(999999999999) //Não pode ter limite
//---------------------------
// Valida ativação do modelo
//---------------------------
oModel:SetVldActivate( bPreActive )

//-----------------------------
// Aciona descrição no modelo
//-----------------------------
oModel:SetDescription(STR0006)//"Inventário"

Return ( oModel )

//==============================================================================
/*/{Protheus.doc} ViewDef
Monta estrutura da interface de Inventário

@return		oView, objeto, Estrtura da interface 

@author		Jonatas Martins
@since		15/12/2015
@version	11.8
/*/
//==============================================================================
Static Function ViewDef()

Local bAvalCabCpo := { |cCampo| AllTrim(cCampo) $ "B7_DATA|B7_DESCINV|B7_LOCAL|" }

Local oStruCab	:= FWFormStruct(2,"SB7",bAvalCabCpo,/*lViewUsado*/)
Local oStruGrid	:= FWFormStruct(2,"SB7",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   	:= FWLoadModel("SM3M120MVC")
Local oView	 	:= Nil

//-------------------------
// Remove campos do grid 
//-------------------------
oStruGrid:RemoveField("B7_DATA")
oStruGrid:RemoveField("B7_DESCINV")
oStruGrid:RemoveField("B7_LOCAL")

oView := FWFormView():New()
oView:SetModel(oModel)

//--------------------------
// Cria cabeçalho e itens
//--------------------------
oView:AddField("VIEW_CAB",oStruCab,"SB7MASTER")
oView:AddGrid("VIEW_SB7",oStruGrid,"SB7DETAIL")

//--------------------------
// Cria paneis
//--------------------------
oView:CreateHorizontalBox("SUPERIOR",30)
oView:CreateHorizontalBox("INFERIOR",70)

//-----------------------------------------
// Vincula cabeçalho e intes aos paineis
//-----------------------------------------
oView:SetOwnerView("VIEW_CAB","SUPERIOR")
oView:SetOwnerView("VIEW_SB7","INFERIOR") 

//------------------------------
// Ativa fechamento da tela
//------------------------------
oView:SetCloseOnOk( {|| .T.} )

Return ( oView )

//==============================================================================
/*/{Protheus.doc} M3M120PAct
Bloco de pré-ativação do modelo, valida exclusão e deleção dos dados

@param		oModel, objeto, Estrutura do modelo de dados
@return		boolean, se o model pode ser ativado

@author		Jonatas Martins
@since		15/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M3M120PAct( oModel )
Local lRet	:= .T.
Local nOper		:= oModel:GetOperation()

If nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_DELETE
	If !Empty( SB7->B7_DTPROC )  
		lRet := .F.
		Help(2,"M3M120PAct",STR0013,STR0014)
	EndIf

	#IFDEF TOP
		If lRet .and. Empty(SB7->B7_DTPROC)
			//
			lRet := SmSQLRun("UPDATE SB7 SET B7_ATUEST = '2' FROM SB2 WHERE " + SmSubRegFil("SB2",, "SB7") ;
					+	" and B2_CODPROD = B7_COD" ;
					+	" and B2_LOCAL = B7_LOCAL" ;
					+	" and B2_LOTE = B7_LOTE" ;
					+	" and B2_QATU != B7_QTDEST " ;
					+	" and " + SmSubRegFil("SB7", xFilial("SB7")) ;
					+	" and B7_DATA = " + Any2DbStr(SB7->B7_DATA) ;
					+	" and B7_LOCAL = " + Any2DbStr(SB7->B7_LOCAL) ;
					+	" and B7_SEQ   = " + Any2DbStr(SB7->B7_SEQ) ;
				)
		EndIf
	#ENDIF
EndIf

Return lRet

//==============================================================================
/*/{Protheus.doc} M3M120Vld
Validações de data e amrmazém, valida movimentações

@param		Nenhum
@return		lRet , lógico , Verdadeiro/Falso

@author		Jonatas Martins
@since		15/12/2015
@version	11.8
/*/
//==============================================================================
Function M3M120Vld(nOpcao)
Local oModel	:= FwModelActive()
Local aAreas	:= GetAreas({"SB7","SD1","SD2","SD3"})
Local dData		:= oModel:GetValue("SB7MASTER","B7_DATA") 
Local cLocal	:= oModel:GetValue("SB7MASTER","B7_LOCAL") 
Local nOpc		:= oModel:GetOperation()
Local lRet 		:= .T.

//--------------------------------------------------
// Valida armazem existe e está ativo 
//--------------------------------------------------
If !Empty( cLocal )
	lRet := ExistCpo("SAG",cLocal) .And. VldLocal(cLocal)
EndIf

//-----------------------------------------------------
// Verifica se existe movimentações na data informada
//-----------------------------------------------------
If lRet .And. !Empty(cLocal)
	lRet := XSELECT #(.T.) ;
		FROM (TAB SB7 ;
			WHERE B7_FILIAL == ?xFilial("SB7")? ;
				.And. B7_LOCAL == ?cLocal? ;
				.And. DTOS(B7_DTPROC) ==?Space(8)? ;
			ORDER 8) ;
			PARAMS {{"dData", dData}, {"cLocal", cLocal}} ;
		TOP 1
	lRet := Empty(lRet)

	If !lRet
		Help(2,"EXISTINV",STR0015,STR0016) //Inventário já cadastrado.###Já existe um inventário para esta data. Localize e altere o existente caso seja necessário.
		lRet := .F.
	EndIf

	If lRet .and. nOpcao = 2
		SmVldSB7()
	EndIf
EndIf

RestAreas( aAreas )

Return ( lRet )

//==============================================================================
/*/{Protheus.doc} M3M120PrdVld
Validações do produto

@param		Nenhum
@return		lRet , lógico , Verdadeiro/Falso

@author		Jonatas Martins
@since		15/12/2015
@version	11.8
/*/
//==============================================================================
Function M3M120PrdVld()

Local oModel	:= FwModelActive()
Local oMldGrid	:= oModel:GetModel("SB7DETAIL")
Local oView		:= FwViewActive()
Local aArea		:= GetArea()
Local aAreaSB1	:= SB1->( GetArea() )
Local aAreaSB2	:= SB2->( GetArea() )
Local cLocal	:= oModel:GetValue("SB7MASTER","B7_LOCAL") 
Local cCodProd	:= oModel:GetValue("SB7DETAIL","B7_COD") 	
Local cLote		:= oModel:GetValue("SB7DETAIL","B7_LOTE")
Local nOpc		:= oModel:GetOperation()
Local nQuantAtu	:= 0
Local lRet		:= .T.

//----------------------------
// Carrega grupo de perguntas
//----------------------------
Pergunte("M3M120",.F.)

//-----------------------------------------------
// Verifica se o produto existe e se está ativo
//-----------------------------------------------
lRet := ExistCpo("SB1",cCodProd) .And. FValProAti( cCodProd ) 

//------------------------------------------------
// Verifica se o produto possui saldo em estoque
//------------------------------------------------
If lRet
	DbSelectArea("SB2")
	SB2->(DbSetOrder(1)) // B2_FILIAL+B2_CODPROD+B2_LOCAL+B2_LOTE
	If SB2->(SMSeek(xFilial("SB2") + cCodProd + cLocal + cLote)) 
		nQuantAtu := SB2->B2_QATU
	EndIf
EndIf

//---------------------------------
// Preenche valores de quantidade
//--------------------------------
If lRet .And. ( nOpc == 3 .Or. oMldGrid:IsInserted() )
	oMldGrid:SetValue("B7_QTDEST",nQuantAtu)
	If MV_PAR02 == 1
		oMldGrid:SetValue("B7_QUANT",nQuantAtu)
	EndIf
	//-------------------------------------------
	// Verifica se existe interface e atualiza
	//------------------------------------------
	If !IsBlind() .And. ValType( oView ) == "O"
		oView:Refresh()
	EndIf
EndIf

RestArea( aAreaSB2 )
RestArea( aAreaSB1 )
RestArea( aArea )

Return ( lRet )

//============================================================================== 
/*/{Protheus.doc} M3M120GridVld
Valida se o campo de armazem foi preenchido

@param		Nenhum
@return		lRetGrd , lógico , Verdadeiro/Falso

@author		Jonatas Martins
@since		15/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M3M120GridVld()

Local oModel	:= FwModelActive()
Local lRetGrd	:= .T.

If Empty( oModel:GetValue("SB7MASTER","B7_LOCAL" ) )
	lRetGrd	:= .F.
	If !IsBlind()
		MsgInfo( "Preencha o campo de armazém !" )
	EndIf
EndIf

Return ( lRetGrd )

//==============================================================================
/*/{Protheus.doc} commit
Bloco de commit dos dados

@param		oModel	, objeto , Estrura do modelo de dados
@return		.T.		, lógico , Verdadeiro

@author		Jonatas Martins
@since		15/12/2015
@version	11.8
/*/
//==============================================================================
Static Function commit( oModel )
Local nOper			:= oModel:GetOperation()
Local oMdlGrid		:= oModel:GetModel("SB7DETAIL")
Local dData			:= oModel:GetValue("SB7MASTER","B7_DATA")		
Local cLocal 		:= oModel:GetValue("SB7MASTER","B7_LOCAL")
Local cDescri		:= oModel:GetValue("SB7MASTER","B7_DESCINV")
Local cSeq          := oModel:GetValue("SB7MASTER","B7_SEQ")
Local aCampos
Local nItens		:= 0
Local cNumSeq       := ProxNum()
Local aInsert
Local nI, nLen

If nOper == MODEL_OPERATION_INSERT
	//O código abaixo é para substituir a persistência do MVC por uma mais rápida neste caso particular
	nLen := oMdlGrid:GetQTDLine()
	cSeq := SmNextSB7(dData, cLocal)
	For nI := 1 to nLen
		If !oMdlGrid:IsDeleted(nI)
			//GoLine se mostrou mto lento e loadvalue n aceita receber linha
			oMdlGrid:nLine := nI
			_before(oMdlGrid, nOper, dData, cDescri, cLocal, cNumSeq, nI, cSeq)
		EndIf
	Next
	oMdlGrid:GoLine(1)

	lRet := SmMVCGridSave(oMdlGrid)
	If lRet
		//Posiciona em um dos registros incluídos, para poder retornar o id correto via REST
		dbSelectArea("SB7")
		dbSetOrder(4)
		SMSeek(xFilial("SB7") + DTOS(dData) + cLocal)
	EndIf
	//lRet := FwFormCommit( oModel, {|o| _before(o, nOper, dData, cDescri, cLocal, cNumSeq)})
#ifdef TOP
ElseIf nOper == MODEL_OPERATION_DELETE
	lRet := SmSQLRun("DELETE FROM SB7 WHERE " + SmSubRegFil("SB7", xFilial("SB7")) ;
				+	" and B7_DTPROC = '' and B7_DATA = " + Any2DbStr(dData) ;
				+	" and B7_LOCAL = " + Any2DbStr(cLocal) ;
				+	" and B7_SEQ = " + Any2DbStr(cSeq) ;
			)
Else
#ENDIF
	lRet := FwFormCommit( oModel, {|o| _before(o, nOper, dData, cDescri, cLocal, cNumSeq)})
EndIf

Return lRet

//Executado logo antes de efetuar a persistência
Static Function _Before(oFW, nOper, dData, cDescri, cLocal, cNumSeq, nLine, cSeq)

If nOper == MODEL_OPERATION_INSERT .Or. nOper == MODEL_OPERATION_UPDATE
	//Se entrou aqui, é porque o modelo vai ser salvo, ou seja, teve alteração
	If oFW:GetId() == "SB7DETAIL"
		If nOper == MODEL_OPERATION_UPDATE
			oFW:LoadValue("B7_QTDEST", Posicione("SB2", 1, oFW:GetValue("B7_COD", nLine) + oFW:GetValue("B7_LOCAL", nLine) ;
										+ oFW:GetValue("B7_LOTE", nLine), "B2_QATU"), nLine)
		Else
			oFW:LoadValue("B7_SEQ", cSeq, nLine)
		EndIf
		oFW:LoadValue("B7_DATA", dData, nLine)
		oFW:LoadValue("B7_DESCINV", cDescri, nLine)
		oFW:LoadValue("B7_LOCAL", cLocal, nLine)
		oFW:LoadValue("B7_NUMSEQ", cNumSeq, nLine)
		oFW:LoadValue("B7_ATUEST", "1", nLine)
	EndIf
EndIf

Return

/*/{Protheus.doc} SmVldSB7
Validações dos campos da SB7

@return	boolean, se o valor do campo foi aceito

@author		thiago.santos
@since		01/11/2016
/*/
Function SmVldSB7()
Local oModel := FWModelActive()
Local lRet   := .T.
Local cField := ReadVar()
Local oCab
Local oIte
Local cTmp
Local cData
Local cLocal
Local cDescInv
Local aLin
Local aLinEmpty
Local nLin := 1
Local oStru
Local aAux
Local nB7_DATA
Local nB7_LOCAL
Local nB7_DESCINV
Local nB7_COD
Local nB7_LOTE
Local nB7_DTFABRI
Local nB7_DTVALID
Local nB7_QTDEST
Local nB7_QUANT
Local aCampos
Local nSecs
Local aColetor

If cField == "M->B7_LOCAL"
	lRet := ExistCpo("SAG") .And. VldLocal(M->B7_LOCAL)
	If lRet .And. oModel != nil
		oCab := oModel:GetModel("SB7MASTER")
		oIte := oModel:GetModel("SB7DETAIL")

		If !oIte:IsEmpty()
			SmHelp(2, "operationDenied", "Não é permitido mudar o local com itens preenchidos", "Inclua outro inventário para outro armazém")
			lRet := .F.
		ElseIf cField == "M->B7_LOCAL" .aND. !Empty(M->B7_LOCAL)
			#IFDEF TOP
				aCampos := oIte:GetStruct():GetFields()
				aAux := Array(Len(aCampos))
				aLinEmpty := SmMVCEmpty(oIte)
				aAdd(aLinEmpty, .F.)
				aEval(aAux, {|a, n| aAux[n] := .T.})
				nB7_DATA    := aScan(aCampos, {|a| a[3] == "B7_DATA"})
				nB7_LOCAL   := aScan(aCampos, {|a| a[3] == "B7_LOCAL"})
				nB7_DESCINV := aScan(aCampos, {|a| a[3] == "B7_DESCINV"})
				nB7_COD     := aScan(aCampos, {|a| a[3] == "B7_COD"})
				nB7_LOTE    := aScan(aCampos, {|a| a[3] == "B7_LOTE"})
				nB7_DTFABRI := aScan(aCampos, {|a| a[3] == "B7_DTFABRI"})
				nB7_DTVALID := aScan(aCampos, {|a| a[3] == "B7_DTVALID"})
				nB7_QTDEST  := aScan(aCampos, {|a| a[3] == "B7_QTDEST"})
				nB7_QUANT   := aScan(aCampos, {|a| a[3] == "B7_QUANT"})
				aColetor    := GetColetor()

				cData  := M->B7_DATA
				cLocal := M->B7_LOCAL
				cDescInv := M->B7_DESCINV
				nSecs := Seconds()
				cTmp := SmSQLExec("SELECT B1_CODPROD, ISNULL(MAX(B2_QATU), 0) B2_QATU,ISNULL(MIN(B2_LOTE), '') B2_LOTE" ;
						+ ",ISNULL(MIN(B2_DTFABRI), '') B2_DTFABRI,ISNULL(MIN(B2_DTVALID), '') B2_DTVALID" ;
						+ " FROM SB1 LEFT JOIN SB2 ON " + SmSubRegFil("SB2", xFilial("SB2")) + " and B2_CODPROD = B1_CODPROD" ;
						+	" and B2_LOCAL = " + Any2BDStr(cLocal) ;
						+	" and B2_LOTE = ''" ;
						+ " WHERE " + SmSubRegFil("SB1", xFilial("SB1")) ;
						+ " and B1_RASTRO != 'L' and (B1_LOCAL = " + Any2BDStr(cLocal) ;
						+ 	" or B2_LOCAL = " + Any2BDStr(cLocal) ;
						+ ") and B1_TIPO >= '1' AND B1_TIPO <= '5'" ;
						+ " and B1_ATIVO = '1' GROUP BY B1_CODPROD, B2_LOTE" ;
						+ " ORDER BY B2_QATU DESC" ;
					)
				While !Eof()
					If nLin > 1
						aLin := aClone(aLinEmpty)
						aLin[nB7_DATA]    := cData
						aLin[nB7_LOCAL]   := cLocal
						aLin[nB7_DESCINV] := cDescInv
						aLin[nB7_COD]     := (cTmp)->B1_CODPROD
						aLin[nB7_LOTE]    := (cTmp)->B2_LOTE
						aLin[nB7_DTFABRI] := STOD((cTmp)->B2_DTFABRI)
						aLin[nB7_DTVALID] := STOD((cTmp)->B2_DTVALID)
						aLin[nB7_QTDEST]  := (cTmp)->B2_QATU
						aLin[nB7_QUANT]   := (cTmp)->B2_QATU

						If nLin > 1
							aadd(oIte:aDataModel,{{, aClone(aAux)}, .F.,.F.,0,{},.F.,.T.,.F.,.F.})
						EndIf

						oIte:aDataModel[nLin, 1, 1] := aLin
						oIte:aDataModel[nLin, MODEL_GRID_MODIFY] := .T.
					Else
						If nLin > 1
							oIte:AddLine(.T.)
						EndIf
						lRet := lRet .And. oIte:LoadValue("B7_DATA", cData)
						lRet := lRet .And. oIte:LoadValue("B7_LOCAL", cLocal)
						lRet := lRet .And. oIte:LoadValue("B7_COD", (cTmp)->B1_CODPROD)
						lRet := lRet .And. oIte:LoadValue("B7_LOTE", (cTmp)->B2_LOTE)
						lRet := lRet .And. oIte:LoadValue("B7_DTFABRI", STOD((cTmp)->B2_DTFABRI))
						lRet := lRet .And. oIte:LoadValue("B7_DTVALID", STOD((cTmp)->B2_DTVALID))
						lRet := lRet .And. oIte:LoadValue("B7_QTDEST", (cTmp)->B2_QATU)
						lRet := lRet .And. oIte:LoadValue("B7_QUANT", (cTmp)->B2_QATU)
						lRet := lRet .And. oIte:VldLineData()
					EndIf
					nLin++
					dbSkip()
				EndDo
				(cTmp)->(dbCloseArea())
				//oIte:DiffuseVoid()
				//Performance: o modelo acabou de ser carregado automaticamente.
				//a validade dos dados está garantida programaticamente
				oIte:lValid := .T.
				//------------------------------------
				//Sinaliza que o model precisa ser atualizado
				//------------------------------------
				If (aScan(oModel:aChangeModel, "SB7DETAIL")) == 0
					aadd(oModel:aChangeModel, "SB7DETAIL")
				EndIf
				oIte:GoLine(1)
				ConOut("[" + FWEnvServer() + "] Tempo de carregamento do inventário: " + cValToChar(FWDeltaSecs(nSecs)))
			#ENDIF
		EndIf
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} SM3M120RST
Chamada REST

@return	boolean, se o valor do campo foi aceito

@author		thiago.santos
@since		01/11/2016
/*/
Function SM3M120RST(nOper, aContent, aFormModel)
Local oModel := FwLoadModel("SM3M120MVC")
Local cDate
Local cLocal
Local cDescInv
Local aItems := aContent[#"stockTakingItems"]
Local cQuery
Local cNumSeq
Local cSeq

If nOper != MODEL_OPERATION_INSERT .Or. SmIsSimulation() .Or. !Empty(aItems)
	oModel:SetOperation(nOper)
	If !oModel:Activate()
		SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel)
	EndIf
	
	lRet := SmJson2MVC(aContent, oModel,, aFormModel)
	Default lRet := .T.

	If nOper != MODEL_OPERATION_DELETE .And. lRet .And. (NVL(aContent[#"subtitleCode"], "1") == "2")
		ConOut("Começando o processamento")
		lRet := SM3M120Prc(.T.)
	Else
		ConOut("Sem processar")
	EndIf
Else
	//Checando armazém
	cLocal := aContent[#"warehouse"]
	lRet := !Empty(cLocal) .And. ExistCpo("SAG", cLocal) .And. VldLocal(cLocal)
	If !lRet
		SMTHROW TYPE "ERROR" ERROR "Armazem inválido!"
	EndIf

	//Garantindo uma data válida
	cDate := NVL(aContent[#"date"], "")
	If Empty(STOD(cDate))
		cDate := DTOS(DATE())
	EndIf

	cDescInv := NVL(aContent[#"stocktakingDescription"], "")
	//Checando unicidade
	dbSelectArea("SB7")
	dbSetOrder(4)
	If SMSeek(xFilial("SB7") + cDate + cLocal)
		SMTHROW TYPE "ERROR" ERROR "Ja existe inventario para esta data!"
	EndIf

	If cLoadType == "3"
		SMTHROW TYPE "ERROR" ERROR "Nao foram informados produtos para este inventário!"
	EndIf

	If cLoadType == "1"
		cQuery := "SB1 LEFT JOIN SB2 ON " + SmSubRegFil("SB2",, "SB2") + " and B2_CODPROD = B1_CODPROD"
	Else
		cQuery := "SB1 INNER JOIN SB2 ON " + SmSubRegFil("SB2",, "SB2") + " and B2_CODPROD = B1_CODPROD and B2_QATU > 0"
	Endif

	cQuery += " and B2_LOCAL = " + Any2BDStr(cLocal)
	cQuery += " and B2_LOTE = ''"
	cQuery +=	" WHERE " + SmSubRegFil("SB1", xFilial("SB1")) ;
				+	" and B1_RASTRO != 'L' and B1_TIPO >= '1' AND B1_TIPO <= '5' and B1_ATIVO = '1'"
	If cLoadType == "1"
		cQuery +=		" and (B1_LOCAL = " + Any2BDStr(cLocal) ;
					+ 	" or B2_LOCAL = " + Any2BDStr(cLocal) ;
					+ ")"
	EndIf

	If !SmSQLExists("SELECT SB1.R_E_C_N_O_ FROM " + cQuery)
		SMTHROW TYPE "ERROR" ERROR "Nao ha produtos para este armazem!"
	EndIf
	cNumSeq := Any2DbStr(ProxNum())
	cSeq    := Any2DbStr(SmNextSB7(cDate, cLocal))

	SmInsertFrom("SB7", "B7_DATA,B7_LOCAL,B7_DESCINV,B7_NUMSEQ,B7_SEQ" ;
					+	",B7_COD,B7_LOTE,B7_DTFABRI,B7_DTVALID,B7_QTDEST,B7_QUANT";
				, Any2DbStr(cDate) + "," + Any2DbStr(cLocal) + "," + Any2DbStr(cDescInv) + "," + cNumSeq + "," + cSeq ;
				+ ",B1_CODPROD, ISNULL(B2_LOTE,''), ISNULL(MAX(B2_DTFABRI),''),ISNULL(MAX(B2_DTVALID),''),ISNULL(MAX(B2_QATU), 0) B2_QATU,ISNULL(MAX(B2_QATU),0)" ;
				, cQuery + " GROUP BY B1_CODPROD, B2_LOTE ORDER BY B2_QATU DESC", "MAX(SB1.R_E_C_N_O_)")
	If lRet
		//Posiciona em um dos registros incluídos, para poder retornar o id correto via REST
		dbSelectArea("SB7")
		dbSetOrder(4)
		SMSeek(xFilial("SB7") + cDate + cLocal)
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} SmNextSB7
Retorna o próximo código de sequência para SB7, para inventários no mesmo dia

@return	character, próximo código de sequência do dia

@author		thiago.santos
@since		14/11/2016
/*/
Function SmNextSB7(dData, cLocal)
Local cCod := SmSQLGet("SB7", "MAX(B7_SEQ)", "B7_DATA=" + Any2DbStr(dData) + " and B7_LOCAL=" + Any2DbStr(cLocal))

If Empty(cCod)
	cCod := "0001"
Else
	cCod := Soma1(cCod)
	If cCod == "0001"
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Limite de inventários por dia atingido"
		lRet := .F.
	EndIf
EndIf

Return cCod

//Obtém dados lidos do coletor
Static Function GetColetor()
Local oHM
Local cDados := cColetor
Local lFirst := .T.
Local aRet   := {}
Local oReader
Local uLine
Local nVal
Local nValNew
Local cSQL

If !Empty(cDados)
	oHM    := &("THashMap:New()")
	If ValType(cDados) != "C" .Or. Empty(cDados := Decode64(cDados))
		SMTHROW TYPE "INVALIDREQUEST" ERROR "collectorCSV deve ser uma string em base4!"
	Endif

	oReader := BufferedReader():New(cDados, 0)
	cSQL := ""
	
	While !oReader:EndOfStream()
		uLine := oReader:ReadLine()
		uLine := Split(uLine, ",")

		If Len(uLine[2]) < 13
			_add(oHM, uLine[1], Val(uLine[2]))
		Else
			//No caso de leitura contínua
			_add(oHM, uLine[1], 1)
			_add(oHM, uLine[2], 1)
		EndIf
	EndDo

	oHM:List(@aRet)

	
	FreeObj(oHM)
EndIf

Return aRet

Static Function _add(oHM, cK, nV)
Local nV

If oHM:Get(cK, @nVal)
	oHM:Set(cK, nVal + nV)
Else
	oHM:Set(cK, nV)
Endif

Return