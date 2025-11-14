#Include "Totvs.ch"  
#Include "WMSDTCDistribuicaoProdutosDocumentosItens.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0014
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0014()
Return Nil
//-----------------------------------------
/*/{Protheus.doc} WMSDTCDistribuicaoProdutosDocumentosItens
Classe distribuição de produtos documentos e itens
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//-----------------------------------------
CLASS WMSDTCDistribuicaoProdutosDocumentosItens FROM LongClassName
	// Data
	DATA oMntDist // D06
	DATA oProduto
	DATA cDocumento
	DATA cFornec
	DATA cLoja
	DATA cSerie
	DATA cSerieDoc
	DATA dDataEmis
	DATA cArmazem
	DATA cLoteCtl
	DATA cNumLote
	DATA cItem
	DATA nQtdEnt
	DATA nQtdEn2
	DATA nQtdDis
	DATA nQtdDi2
	DATA cErro
	DATA nRecno
	// Method
	METHOD New() CONSTRUCTOR
	METHOD LoadData(nIndex)
	METHOD RecordD07()
	METHOD UpdateD07()
	// Setters
	METHOD SetCodDis(cCodDis)
	METHOD SetDocto(cDocumento)
	METHOD SetSerie(cSerie)
	METHOD SetSerDoc(cSerieDoc)
	METHOD SetFornec(cFornec)
	METHOD SetLoja(cLoja)
	METHOD SetItem(cItem)
	METHOD SetDatEmis(dDataEmis)
	METHOD SetArmazem(cArmazem)
	METHOD SetProduto(cProduto)
	METHOD SetLoteCtl(cLoteCtl)
	METHOD SetNumLote(cNumLote)
	METHOD SetQtdEnt(nQtdEnt)
	METHOD SetQtdEn2(nQtdEn2)
	METHOD SetQtdDis(nQtdDis)
	METHOD SetQtdDi2(nQtdDi2)
	// Getters
	METHOD GetCodDis()
	METHOD GetDocto()
	METHOD GetSerie()
	METHOD GetFornec()
	METHOD GetLoja()
	METHOD GetItem()
	METHOD GetDatEmis()
	METHOD GetArmazem()
	METHOD GetProduto()
	METHOD GetLoteCtl()
	METHOD GetNumLote()
	METHOD GetQtdEnt()
	METHOD GetQtdEn2()
	METHOD GetQtdDis()
	METHOD GetQtdDi2()	
	METHOD GetErro()
	METHOD GetRecno()
	METHOD Destroy()
ENDCLASS

//-----------------------------------------------------------------
METHOD New() CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:oMntDist   := WMSDTCDistribuicaoProdutos():New()
	Self:oProduto   := WMSDTCProdutoDadosAdicionais():New()
	Self:cDocumento := PadR("", TamSx3("D07_DOC")[1])
	Self:cSerie     := PadR("", TamSx3("D07_SERIE")[1])
	Self:cSerieDoc  := PadR("", TamSx3("D07_SDOC")[1])
	Self:cFornec    := PadR("", TamSx3("D07_FORNEC")[1])
	Self:cLoja      := PadR("", TamSx3("D07_LOJA")[1])
	Self:cItem      := PadR("", TamSx3("D07_ITEM")[1])
	Self:dDataEmis  := CtoD("  /  /    ")
	Self:cArmazem   := PadR("", TamSx3("D07_LOCAL")[1])
	Self:cLoteCtl   := PadR("", TamSx3("D07_LOTECT")[1])
	Self:cNumLote   := PadR("", TamSx3("D07_NUMLOT")[1])
	Self:nQtdEnt    := 0
	Self:nQtdEn2    := 0
	Self:nQtdDis    := 0
	Self:nQtdDi2    := 0	
	Self:cErro      := ""
	Self:nRecno     := 0
Return

METHOD Destroy() CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	FreeObj(Self)
Return

METHOD LoadData(nIndex) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
Local aAreaAnt    := GetArea()
Local aAreaD07    := D07->(GetArea())
Local cQuery      := ""
Local cAliasD07   := ""
Local aD07_QTDENT := TamSx3("D07_QTDENT")
Local aD07_QTDEN2 := TamSx3("D07_QTDEN2")
Local aD07_QTDDIS := TamSx3("D07_QTDDIS")
Local aD07_QTDDI2 := TamSx3("D07_QTDDI2")
Local lRet        := .T.

Default nIndex := 1

	Do Case 
		Case nIndex == 1 // D07_FILIAL+D07_CODDIS+D07_DOC+D07_SERIE+D07_FORNEC+D07_LOJA+D07_PRODUT+D07_ITEM
			If Empty(Self:GetCodDis()) .Or. Empty(Self:cDocumento) .Or. Empty(Self:cFornec);
				.Or. Empty(Self:cLoja) .Or. Empty(Self:GetProduto()) .Or. Empty(Self:cItem)
				lRet := .F.
			EndIf		
		Otherwise
			lRet := .F.
	EndCase
	If !lRet
		Self:cErro := STR0001 // Dados para busca não foram informados!
	Else
		cQuery := "SELECT D07.D07_CODDIS,"
		cQuery +=       " D07.D07_DOC,"
		cQuery +=       " D07.D07_SDOC,"
		cQuery +=       " D07.D07_FORNEC,"
		cQuery +=       " D07.D07_LOJA,"
		cQuery +=       " D07.D07_DTEMIS,"
		cQuery +=       " D07.D07_SERIE,"
		cQuery +=       " D07.D07_ITEM,"
		cQuery +=       " D07.D07_LOCAL,"
		cQuery +=       " D07.D07_PRODUT,"
		cQuery +=       " D07.D07_LOTECT,"	
		cQuery +=       " D07.D07_NUMLOT,"
		cQuery +=       " D07.D07_QTDENT,"
		cQuery +=       " D07.D07_QTDEN2,"
		cQuery +=       " D07.D07_QTDDIS,"
		cQuery +=       " D07.D07_QTDDI2,"
		cQuery +=       " D07.R_E_C_N_O_ RECNOD07"
		cQuery +=  " FROM "+RetSqlName('D07')+" D07"
		cQuery += " WHERE D07.D07_FILIAL = '"+xFilial("D07")+"'"
		Do Case
			Case nIndex == 1 // D07_FILIAL+D07_CODDIS+D07_DOC+D07_SERIE+D07_FORNEC+D07_LOJA+D07_PRODUT+D07_ITEM
				cQuery += " AND D07.D07_CODDIS = '" + Self:GetCodDis() + "'"
				cQuery += " AND D07.D07_DOC    = '" + Self:cDocumento  + "'"
				cQuery += " AND D07.D07_SERIE  = '" + Self:cSerie      + "'"
				cQuery += " AND D07.D07_FORNEC = '" + Self:cFornec     + "'"
				cQuery += " AND D07.D07_LOJA   = '" + Self:cLoja       + "'"
				cQuery += " AND D07.D07_PRODUT = '" + Self:GetProduto()+ "'"
				cQuery += " AND D07.D07_ITEM   = '" + Self:cItem       + "'"
		EndCase
		cQuery += " AND D07.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD07:= GetNextAlias()		
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD07,.F.,.T.)
		TCSetField(cAliasD07,'D07_QTDENT','N',aD07_QTDENT[1],aD07_QTDENT[2])
		TCSetField(cAliasD07,'D07_QTDEN2','N',aD07_QTDEN2[1],aD07_QTDEN2[2])
		TCSetField(cAliasD07,'D07_QTDDIS','N',aD07_QTDDIS[1],aD07_QTDDIS[2])
		TCSetField(cAliasD07,'D07_QTDDI2','N',aD07_QTDDI2[1],aD07_QTDDI2[2])
		If (lRet := (cAliasD07)->(!Eof()))
			//
			Self:SetCodDis((cAliasD07)->D07_CODDIS)
			Self:SetSerie((cAliasD07)->D07_SERIE)
			Self:SetSerDoc((cAliasD07)->D07_SDOC)
			Self:SetFornec((cAliasD07)->D07_FORNEC)
			Self:SetLoja((cAliasD07)->D07_LOJA)
			Self:SetItem((cAliasD07)->D07_ITEM)
			Self:oMntDist:LoadData()
			//
			Self:SetProduto((cAliasD07)->D07_PRODUT)
			Self:oProduto:LoadData()
			//
			Self:dDataEmis:= (cAliasD07)->D07_DTEMIS
			Self:cArmazem := (cAliasD07)->D07_LOCAL
			Self:cLoteCtl := (cAliasD07)->D07_LOTECT
			Self:cNumLote := (cAliasD07)->D07_NUMLOT
			Self:nQtdEnt  := (cAliasD07)->D07_QTDENT
			Self:nQtdEn2  := (cAliasD07)->D07_QTDEN2
			Self:nQtdDis  := (cAliasD07)->D07_QTDDIS
			Self:nQtdDi2  := (cAliasD07)->D07_QTDDI2
			Self:nRecno   := (cAliasD07)->RECNOD07
		EndIf
		(cAliasD07)->(dbCloseArea())
	EndIf
	RestArea(aAreaD07)
	RestArea(aAreaAnt)
Return lRet

METHOD RecordD07() CLASS WMSDTCDistribuicaoProdutosDocumentosItens
Local lRet := .T.
	Self:nQtdEn2 := ConvUm(Self:GetProduto(),Self:nQtdEnt,0,2)
	Self:nQtdDi2 := ConvUm(Self:GetProduto(),Self:nQtdDis,0,2)
	DbSelectArea("D07")
	D07->(dbSetOrder(1)) // D07_FILIAL+D07_CODDIS+D07_DOC+D07_SERIE+D07_FORNEC+D07_LOJA+D07_PRODUT+D07_ITEM
	If !D07->(dbSeek(xFilial("D07")+Self:GetCodDis()+Self:cDocumento+Self:cSerie+Self:cFornec+Self:cLoja+Self:GetProduto()+Self:cItem ))
		Reclock('D07',.T.)
		D07->D07_FILIAL := xFilial("D07")
		D07->D07_CODDIS := Self:GetCodDis() 
		D07->D07_DOC    := Self:cDocumento
		D07->D07_SERIE  := Self:cSerie
		D07->D07_SDOC   := Self:cSerieDoc
		D07->D07_FORNEC := Self:cFornec
		D07->D07_LOJA   := Self:cLoja
		D07->D07_ITEM   := Self:cItem
		D07->D07_DTEMIS := Self:dDataEmis
		D07->D07_LOCAL  := Self:cArmazem
		D07->D07_PRODUT := Self:GetProduto()
		D07->D07_LOTECT := Self:cLoteCtl
		D07->D07_NUMLOT := Self:cNumLote
		D07->D07_QTDENT := Self:nQtdEnt
		D07->D07_QTDEN2 := Self:nQtdEn2
		D07->D07_QTDDIS := Self:nQtdDis
		D07->D07_QTDDI2 := Self:nQtdDi2
		D07->(MsUnLock())
		// Grava recno
		Self:nRecno := D07->(Recno())
	Else
		lRet := .F.
		Self:cErro := STR0002 // Chave duplicada!
	EndIf
Return lRet

METHOD UpdateD07() CLASS WMSDTCDistribuicaoProdutosDocumentosItens
Local lRet := .T.
Local aAreaD07 := D07->(GetArea())
	// Converte 2UM
	Self:nQtdEn2 := ConvUm(Self:GetProduto(),Self:nQtdEnt,0,2)
	Self:nQtdDi2 := ConvUm(Self:GetProduto(),Self:nQtdDis,0,2)
	If !Empty(Self:nRecno)
		D07->(dbGoTo( Self:nRecno))
		// Grava D07
		RecLock('D07', .F.)
		D07->D07_QTDDIS := Self:nQtdDis
		D07->D07_QTDDI2 := Self:nQtdDi2
		D07->(MsUnLock())		
	Else
		lRet := .F.
		Self:cErro := STR0003 // Dados não encontrados!
	EndIf
	RestArea(aAreaD07)
Return lRet

//-----------------------------------
// Setters
//-----------------------------------
METHOD SetCodDis(cCodDis) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:oMntDist:SetCodDis(cCodDis)
Return

METHOD SetDocto(cDocumento) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:cDocumento := PadR(cDocumento, TamSx3("D07_DOC")[1])
Return

METHOD SetSerie(cSerie) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:cSerie := PadR(cSerie, TamSx3("D07_SERIE")[1])
Return

METHOD SetSerDoc(cSerieDoc) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:cSerieDoc := PadR(cSerieDoc, TamSx3("D07_SDOC")[1])
Return

METHOD SetFornec(cFornec) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:cFornec := PadR(cFornec, TamSx3("D07_FORNEC")[1])
Return

METHOD SetLoja(cLoja) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:cLoja := PadR(cLoja, TamSx3("D07_LOJA")[1])
Return

METHOD SetItem(cItem) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:cItem := PadR(cItem, TamSx3("D07_ITEM")[1])
Return

METHOD SetDatEmis(dDataEmis) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:dDataEmis := dDataEmis
Return

METHOD SetArmazem(cArmazem) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:cArmazem := PadR(cArmazem, TamSx3("D07_LOCAL")[1])
Return
	
METHOD SetProduto(cProduto) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:oProduto:SetProduto(cProduto)
Return

METHOD SetLoteCtl(cLoteCtl) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:cLoteCtl := PadR(cLoteCtl, TamSx3("D07_LOTECT")[1])
Return

METHOD SetNumLote(cNumLote) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:cNumLote := PadR(cNumLote, TamSx3("D07_NUMLOT")[1])
Return

METHOD SetQtdEnt(nQtdEnt) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:nQtdEnt := nQtdEnt
Return

METHOD SetQtdEn2(nQtdEn2) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:nQtdEn2 := nQtdEn2
Return

METHOD SetQtdDis(nQtdDis) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:nQtdDis := nQtdDis
Return

METHOD SetQtdDi2(nQtdDi2) CLASS WMSDTCDistribuicaoProdutosDocumentosItens
	Self:nQtdDi2 := nQtdDi2
Return
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetCodDis() CLASS WMSDTCDistribuicaoProdutosDocumentosItens	
Return Self:oMntDist:GetCodDis()

METHOD GetDocto() CLASS WMSDTCDistribuicaoProdutosDocumentosItens
Return Self:cDocumento

METHOD GetSerie() CLASS WMSDTCDistribuicaoProdutosDocumentosItens	
Return Self:cSerie

METHOD GetFornec() CLASS WMSDTCDistribuicaoProdutosDocumentosItens
Return Self:cFornec

METHOD GetLoja() CLASS WMSDTCDistribuicaoProdutosDocumentosItens	
Return Self:cLoja

METHOD GetItem() CLASS WMSDTCDistribuicaoProdutosDocumentosItens	
Return Self:cItem

METHOD GetDatEmis() CLASS WMSDTCDistribuicaoProdutosDocumentosItens
Return Self:dDataEmis

METHOD GetArmazem() CLASS WMSDTCDistribuicaoProdutosDocumentosItens	
Return Self:cArmazem
	
METHOD GetProduto() CLASS WMSDTCDistribuicaoProdutosDocumentosItens	
Return Self:oProduto:GetProduto()

METHOD GetLoteCtl() CLASS WMSDTCDistribuicaoProdutosDocumentosItens	
Return Self:cLoteCtl

METHOD GetNumLote() CLASS WMSDTCDistribuicaoProdutosDocumentosItens	
Return Self:cNumLote

METHOD GetQtdEnt() CLASS WMSDTCDistribuicaoProdutosDocumentosItens
Return Self:nQtdEnt

METHOD GetQtdEn2() CLASS WMSDTCDistribuicaoProdutosDocumentosItens	
Return Self:nQtdEn2

METHOD GetQtdDis() CLASS WMSDTCDistribuicaoProdutosDocumentosItens
Return Self:nQtdDis

METHOD GetQtdDi2() CLASS WMSDTCDistribuicaoProdutosDocumentosItens	
Return Self:nQtdDi2

METHOD GetErro() CLASS WMSDTCDistribuicaoProdutosDocumentosItens
Return Self:cErro

METHOD GetRecno() CLASS WMSDTCDistribuicaoProdutosDocumentosItens
Return Self:nRecno
