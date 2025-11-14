#Include "Totvs.ch"  
#Include "WMSDTCSaldoADistribuir.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0042
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0042()
Return Nil
//------------------------------------------------
/*/{Protheus.doc} WMSDTCSaldoADistribuir
Saldo a distribuir
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//------------------------------------------------
CLASS WMSDTCSaldoADistribuir FROM LongClassName
	// Data
	DATA oOrdServ
	DATA nQtdOri
	DATA nQtOri2
	DATA nSaldo
	DATA nQtSeUm
	DATA nRecno
	DATA cErro
	// Method
	METHOD New() CONSTRUCTOR
	METHOD LoadData(nIndex)
	METHOD GoToD0G(nRecno)
	METHOD RecordD0G()
	METHOD DeleteD0G()
	METHOD UpdateD0G()
	METHOD UpdAClass(lEstorno)	
	METHOD AssignD0G()
	METHOD WmsVldEst(cLocal,cProduto,cDoc,cNumSerie,cCliFor,cLoja,cNumSeq)
	METHOD SetQtdOri(nQtdOri)
	METHOD SetQtdSld(nSaldo)
	METHOD SetQtSeUm(nQtSeUm)
	METHOD GetArmazem()
	METHOD GetProduto()
	METHOD GetLoteCtl()
	METHOD GetNumLote()
	METHOD GetNumSer()
	METHOD GetQtdOri()
	METHOD GetQtOri2()
	METHOD GetSaldo()
	METHOD GetQtSeUm()
	METHOD GetDocto()
	METHOD GetSerie()
	METHOD GetCliFor()
	METHOD GetLoja()
	METHOD GetOrigem()
	METHOD GetIdDCF()
	METHOD GetNumSeq()
	METHOD GetRecno()
	METHOD GetErro()
	METHOD Destroy()
ENDCLASS
//------------------------------------------------
/*/{Protheus.doc} New
Método contrutor
@author felipe.m
@since 04/08/2015
@version 1.0
/*/
//------------------------------------------------
METHOD New() CLASS WMSDTCSaldoADistribuir
	Self:oOrdServ   := WMSDTCOrdemServico():New()
	Self:nQtdOri    := 0
	Self:nQtOri2    := 0
	Self:nSaldo     := 0
	Self:nQtSeUm    := 0
	Self:nRecno     := 0
	Self:cErro      := ""
Return

METHOD Destroy() CLASS WMSDTCSaldoADistribuir
	FreeObj(Self)
Return Nil
//------------------------------------------------
/*/{Protheus.doc} LoadData
Carregamento dos dados D0G
@author felipe.m
@since 04/08/2015
@version 1.0
@param nIndex, numérico, (Index da tabela)
/*/
//------------------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCSaldoADistribuir
Local aAreaAnt    := GetArea()
Local aAreaD0G    := D0G->(GetArea())
Local lRet        := .T.
Local cQuery      := ""
Local cAliasD0G   := ""
Local aD0G_QTDORI := TamSx3("D0G_QTDORI")
Local aD0G_QTORI2 := TamSx3("D0G_QTORI2")
Local aD0G_SALDO  := TamSx3("D0G_SALDO")
Local aD0G_QTSEUM := TamSx3("D0G_QTSEUM")
Default nIndex := 1
	Do Case
		Case nIndex == 0 // R_E_C_N_O_
			If Empty(Self:nRecno)
				lRet := .F.
			EndIf
		Case nIndex == 1 // D0G_FILIAL+D0G_PRODUT+D0G_LOCAL+D0G_NUMSEQ+D0G_DOC+D0G_SERIE+D0G_CLIFOR+D0G_LOJA
			If (Empty(Self:GetProduto()) .Or. Empty(Self:GetArmazem()) .Or.;
			    Empty(Self:GetDocto()) .Or. Empty(Self:GetSerie()) .Or. Empty(Self:GetCliFor()) .Or.;
			    Empty(Self:GetLoja()) .Or. Empty(Self:GetNumSeq()) .Or. Empty(Self:GetIdDCF()))
				lRet := .F.
			EndIf		
		Case nIndex == 2 // D0G_FILIAL+D0G_PRODUT+D0G_LOCAL+D0G_LOTECT+D0G_NUMLOT
			If (Empty(Self:GetProduto()) .Or. Empty(Self:GetArmazem()) .Or. Empty(Self:GetLoteCtl()))
				lRet := .F.
			EndIf
		
		Case nIndex == 3 // D0G_FILIAL+D0G_IDDCF
			If (Empty(Self:GetIdDCF()))
				lRet := .F.
			EndIf
		Otherwise
			lRet := .F.
	EndCase	
	If !lRet
		Self:cErro := STR0001 // Dados para busca não foram informados!
	Else
		cQuery := "SELECT D0G.D0G_LOCAL,"
		cQuery +=       " D0G.D0G_PRODUT,"
		cQuery +=       " D0G.D0G_LOTECT,"
		cQuery +=       " D0G.D0G_NUMLOT,"
		cQuery +=       " D0G.D0G_NUMSER,"
		cQuery +=       " D0G.D0G_DOC,"
		cQuery +=       " D0G.D0G_SERIE,"
		cQuery +=       " D0G.D0G_CLIFOR,"
		cQuery +=       " D0G.D0G_LOJA,"
		cQuery +=       " D0G.D0G_ORIGEM,"
		cQuery +=       " D0G.D0G_NUMSEQ,"
		cQuery +=       " D0G.D0G_IDDCF,"
		cQuery +=       " D0G.D0G_QTDORI,"
		cQuery +=       " D0G.D0G_QTORI2,"
		cQuery +=       " D0G.D0G_SALDO,"
		cQuery +=       " D0G.D0G_QTSEUM," 
		cQuery +=       " D0G.R_E_C_N_O_ RECNOD0G"
		cQuery +=  " FROM "+RetSqlName('D0G')+" D0G"
		cQuery += " WHERE D0G.D0G_FILIAL = '"+xFilial('D0G')+"'"			
		Do Case
			Case nIndex == 0 // R_E_C_N_O_
				cQuery += " AND D0G.R_E_C_N_O_ = " + AllTrim(Str(Self:nRecno))
			Case nIndex == 1 // D0G_FILIAL+D0G_PRODUT+D0G_LOCAL+D0G_NUMSEQ+D0G_DOC+D0G_SERIE+D0G_CLIFOR+D0G_LOJA
				cQuery += " AND D0G.D0G_PRODUT = '" + Self:GetProduto() + "'"
				cQuery += " AND D0G.D0G_LOCAL = '" + Self:GetArmazem() + "'"
				cQuery += " AND D0G.D0G_NUMSEQ = '" + Self:GetNumSeq() + "'"				
				cQuery += " AND D0G.D0G_DOC = '" + Self:GetDocto() + "'"
				cQuery += " AND D0G.D0G_SERIE = '" + Self:GetSerie() + "'"
				cQuery += " AND D0G.D0G_CLIFOR = '" + Self:GetCliFor() + "'"			
				cQuery += " AND D0G.D0G_LOJA = '" + Self:GetLoja() + "'"
				cQuery += " AND D0G.D0G_IDDCF = '" + Self:GetIdDCF() + "'"	
			Case nIndex == 2 // D0G_FILIAL+D0G_PRODUT+D0G_LOCAL+D0G_LOTECT+D0G_NUMLOT
				cQuery += " AND D0G.D0G_PRODUT = '" + Self:GetProduto() + "'"
				cQuery += " AND D0G.D0G_LOCAL = '" + Self:GetArmazem() + "'"
				cQuery += " AND D0G.D0G_LOTECT = '" + Self:GetLoteCtl() + "'"
			Case nIndex == 3 // D0G_FILIAL+D0G_IDDCF
				cQuery += " AND D0G.D0G_IDDCF = '" + Self:GetIdDCF() + "'"
		EndCase
		cQuery +=   " AND D0G.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD0G := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0G,.F.,.T.)
		TCSetField(cAliasD0G,'D0G_QTDORI','N',aD0G_QTDORI[1],aD0G_QTDORI[2])
		TCSetField(cAliasD0G,'D0G_QTORI2','N',aD0G_QTORI2[1],aD0G_QTORI2[2])
		TCSetField(cAliasD0G,'D0G_SALDO','N',aD0G_SALDO[1],aD0G_SALDO[2])
		TCSetField(cAliasD0G,'D0G_QTSEUM','N',aD0G_QTSEUM[1],aD0G_QTSEUM[2])
		lRet := (cAliasD0G)->(!Eof())	
		If lRet
			Self:oOrdServ:oProdLote:SetProduto((cAliasD0G)->D0G_PRODUT)
			Self:oOrdServ:oProdLote:SetArmazem((cAliasD0G)->D0G_LOCAL)
			Self:oOrdServ:SetNumSeq((cAliasD0G)->D0G_NUMSEQ)
			Self:oOrdServ:SetDocto((cAliasD0G)->D0G_DOC)
			Self:oOrdServ:SetSerie((cAliasD0G)->D0G_SERIE)
			Self:oOrdServ:SetCliFor((cAliasD0G)->D0G_CLIFOR)
					
			Self:oOrdServ:SetIdDCF((cAliasD0G)->D0G_IDDCF)
			Self:oOrdServ:LoadData()
			Self:nQtdOri    := (cAliasD0G)->D0G_QTDORI
			Self:nQtOri2    := (cAliasD0G)->D0G_QTORI2
			Self:nSaldo     := (cAliasD0G)->D0G_SALDO
			Self:nQtSeUm    := (cAliasD0G)->D0G_QTSEUM
			Self:nRecno     := (cAliasD0G)->RECNOD0G
			// Controle dados anteriores
		EndIf
		(cAliasD0G)->(dbCloseArea())
	EndIf
	RestArea(aAreaD0G)
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------------------
// Setters
//-----------------------------------------------
METHOD SetQtdOri(nQtdOri) CLASS WMSDTCSaldoADistribuir
	Self:nQtdOri := nQtdOri
Return

METHOD SetQtdSld(nSaldo) CLASS WMSDTCSaldoADistribuir
	Self:nSaldo := nSaldo
Return

METHOD SetQtSeUm(nQtSeUm) CLASS WMSDTCSaldoADistribuir
	Self:nQtSeUm := nQtSeUm
Return
//-----------------------------------------------
// Getters
//-----------------------------------------------
METHOD GetArmazem() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:oProdLote:GetArmazem()

METHOD GetProduto() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:oProdLote:GetProduto()

METHOD GetLoteCtl() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:oProdLote:GetLoteCtl()

METHOD GetNumLote() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:oProdLote:GetNumLote()

METHOD GetNumSer() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:oProdLote:GetNumSer()

METHOD GetQtdOri() CLASS WMSDTCSaldoADistribuir
Return Self:nQtdOri

METHOD GetQtOri2() CLASS WMSDTCSaldoADistribuir
Return Self:nQtOri2

METHOD GetSaldo() CLASS WMSDTCSaldoADistribuir
Return Self:nSaldo

METHOD GetQtSeUm() CLASS WMSDTCSaldoADistribuir
Return Self:nQtSeUm

METHOD GetDocto() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:GetDocto()

METHOD GetSerie() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:GetSerie()

METHOD GetCliFor() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:GetCliFor()

METHOD GetLoja() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:GetLoja()

METHOD GetOrigem() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:GetOrigem()

METHOD GetNumSeq() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:GetNumSeq()

METHOD GetIdDCF() CLASS WMSDTCSaldoADistribuir
Return Self:oOrdServ:GetIdDCF()

METHOD GetRecno() CLASS WMSDTCSaldoADistribuir
Return Self:nRecno

METHOD GetErro() CLASS WMSDTCSaldoADistribuir
Return Self:cErro

//----------------------------------------
/*/{Protheus.doc} GoToD0G
Posicionamento para atualização das propriedades
@author felipe.m
@since 04/08/2015
@version 1.0
@param nRecno, numérico, (Descrição do parâmetro)
/*/
//----------------------------------------
METHOD GoToD0G(nRecno) CLASS WMSDTCSaldoADistribuir
	Self:nRecno := nRecno
Return Self:LoadData(0)

METHOD AssignD0G() CLASS WMSDTCSaldoADistribuir
Local lRet := .T.
	If Empty(Self:GetIdDCF())
		lRet := .F.
	EndIf
	If lRet
		If Self:oOrdServ:LoadData()
			Self:nQtdOri := Self:oOrdServ:GetQuant()
			Self:nQtOri2 := Self:oOrdServ:GetQuant2()
			Self:nSaldo  := Self:oOrdServ:GetQuant()
			Self:nQtSeUm := Self:oOrdServ:GetQuant2()
			If !Self:RecordD0G()
				lRet := .F.
			EndIf
		Else
			lRet := .F.
			Self:cErro := Self:oOrdServ:GetErro()
		EndIf
	EndIf
Return lRet

METHOD RecordD0G() CLASS WMSDTCSaldoADistribuir
Local aAreaAnt := GetArea()
Local lRet := .T.

	// Grava D0G
	dbSelectArea("D0G")
	D0G->(dbSetOrder(1))
	If !D0G->(dbSeek(xFilial("D0G")+Self:GetProduto()+Self:GetArmazem()+Self:GetNumSeq()+Self:GetDocto()+Self:GetSerie()+Self:GetCliFor()+Self:GetLoja()+Self:GetIdDCF()))
		RecLock("D0G", .T.)
		D0G->D0G_FILIAL := xFilial("D0G")
		D0G->D0G_LOCAL  := Self:GetArmazem()
		D0G->D0G_PRODUT := Self:GetProduto()
		D0G->D0G_LOTECT := Self:GetLoteCtl()
		D0G->D0G_NUMLOT := Self:GetNumLote()
		D0G->D0G_NUMSER := Self:GetNumSer()
		D0G->D0G_DOC    := Self:GetDocto()
		D0G->D0G_SERIE  := Self:GetSerie()
		D0G->D0G_CLIFOR := Self:GetCliFor()
		D0G->D0G_LOJA   := Self:GetLoja()
		D0G->D0G_ORIGEM := Self:GetOrigem()
		D0G->D0G_NUMSEQ := Self:GetNumSeq()
		D0G->D0G_IDDCF  := Self:GetIdDCF()
		D0G->D0G_QTDORI := Self:nQtdOri
		D0G->D0G_QTORI2 := Self:nQtOri2
		D0G->D0G_SALDO  := Self:nSaldo
		D0G->D0G_QTSEUM := Self:nQtSeUm
		D0G->(MsUnLock())
		// Grava recno
		Self:nRecno := D0G->(Recno())
	Else
		lRet := .F.
		Self:cErro := STR0003 // Chave duplicada!
	EndIf
	If lRet
		// Atualiza quantidades a classificar
		Self:UpdAClass()
	EndIf
	RestArea(aAreaAnt)
Return lRet

METHOD DeleteD0G() CLASS WMSDTCSaldoADistribuir
Local lRet := .T.
	If !Empty(Self:GetRecno())
		D0G->(dbGoTo( Self:GetRecno() ))
		// Alteração D0G
		RecLock('D0G', .F.)
		D0G->(dbDelete())
		D0G->(MsUnLock())
		// Atualiza quantidades a classificar
		Self:UpdAClass(.T.)
	Else	
		lRet := .F.
		Self:cErro := STR0004 // Dados não encontrados!
	EndIf	
Return lRet

METHOD UpdAClass(lEstorno) CLASS WMSDTCSaldoADistribuir
Local lRet     := .T.
Local cQuery   := ""
Local cAliasSB8:= ""
Local cAliasSB2:= ""
Local aAreaAnt := GetArea()

Default lEstorno:= .F.
	// Atualiza saldo produto
	cQuery := "SELECT SB2.R_E_C_N_O_ RECNOSB2"
	cQuery +=  " FROM "+RetSqlName("SB2")+" SB2"
	cQuery += " WHERE SB2.B2_FILIAL = '"+xFilial("SB2")+"'"
	cQuery +=   " AND SB2.B2_COD = '"+Self:GetProduto()+"'"
	cQuery +=   " AND SB2.B2_LOCAL = '"+Self:GetArmazem()+"'"
	cQuery +=   " AND SB2.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasSB2 := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSB2,.F.,.T.)
	If (cAliasSB2)->(!Eof())
	
	SB2->(dbGoTo((cAliasSB2)->RECNOSB2))
		Reclock("SB2",.F.)
		If lEstorno
			SB2->B2_QACLASS -= Self:nSaldo
		Else
			SB2->B2_QACLASS += Self:nSaldo
		EndIf
		SB2->(MsUnlock())
	EndIf
	// Verifica se controla lote
	If Self:oOrdServ:oProdLote:HasRastro()
		cQuery := "SELECT SB8.R_E_C_N_O_ RECNOSB8"
		cQuery +=  " FROM "+RetSqlName("SB8")+" SB8"
		cQuery += " WHERE SB8.B8_FILIAL = '"+xFilial("SB8")+"'"
		cQuery +=   " AND SB8.B8_PRODUTO = '"+Self:GetProduto()+"'"
		cQuery +=   " AND SB8.B8_LOCAL = '"+Self:GetArmazem()+"'"
		cQuery +=   " AND SB8.B8_LOTECTL = '"+Self:GetLoteCtl()+"'"
		cQuery +=   " AND SB8.B8_NUMLOTE = '"+Self:GetNumLote()+"'"
		cQuery +=   " AND SB8.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasSB8 := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSB8,.F.,.T.)
		If (cAliasSB8)->(!Eof())
			// Atualiza saldo produto/lote/sublote
			SB8->(dbGoTo((cAliasSB8)->RECNOSB8))
			Reclock("SB8",.F.)
			If lEstorno
				SB8->B8_QACLASS -= Self:nSaldo
				SB8->B8_QACLAS2 -= Self:nQtSeUm
			Else
				SB8->B8_QACLASS += Self:nSaldo
				SB8->B8_QACLAS2 += Self:nQtSeUm
			EndIf
			SB8->(MsUnlock())
		EndIf
		(cAliasSB8)->(dbCloseArea())
	EndIf
	RestArea(aAreaAnt)
Return lRet

METHOD WmsVldEst(cLocal,cProduto,cDoc,cNumSerie,cCliFor,cLoja,cNumSeq) CLASS WMSDTCSaldoADistribuir
Local nSaldo      := 0
Local cQuery      := ""
Local cAliasD0G   := ""

Default cNumSerie := ""
Default cCliFor   := ""
Default cLoja     := ""
	// D0G_FILIAL+D0G_PRODUT+D0G_LOCAL+D0G_NUMSEQ+D0G_DOC+D0G_SERIE+D0G_CLIFOR+D0G_LOJA
	cQuery := "SELECT D0G.D0G_SALDO"
	cQuery +=  " FROM "+RetSqlName("D0G")+" D0G"
	cQuery += " WHERE D0G.D0G_FILIAL = '"+xFilial("D0G")+"'"
	cQuery +=   " AND D0G.D0G_PRODUT = '"+cProduto+"'"
	cQuery +=   " AND D0G.D0G_LOCAL = '"+cLocal+"'"
	cQuery +=   " AND D0G.D0G_DOC = '"+cDoc+"'"
	If !Empty(cNumSerie)
		cQuery +=   " AND D0G.D0G_SERIE = '"+cNumSerie+"'"
	EndIf
	If !Empty(cCliFor)
		cQuery +=   " AND D0G.D0G_CLIFOR = '"+cCliFor+"'"
	EndIf
	If !Empty(cLoja)
		cQuery +=   " AND D0G.D0G_LOJA = '"+cLoja+"'"
	EndIf
	cQuery +=   " AND D0G.D0G_NUMSEQ = '"+cNumSeq+"'"
	cQuery +=   " AND D0G.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD0G := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD0G,.F.,.T.)
	If (cAliasD0G)->(!Eof())
		nSaldo := (cAliasD0G)->D0G_SALDO
	EndIf
	(cAliasD0G)->(dbCloseArea())
Return nSaldo

METHOD UpdateD0G() CLASS WMSDTCSaldoADistribuir
Local aAreaAnt := GetArea()
Local lRet := .T.
Local nDifB2Clas := 0
Local lMenor := .F.

	// Atualiza D0G
	dbSelectArea("D0G")
	D0G->(dbSetOrder(3))
	If D0G->(dbSeek(xFilial("D0G")+Self:GetIdDCF()))
		Self:nQtOri2 := ConvUm(Self:GetProduto(),Self:nQtdOri,0,2)
		Self:nQtSeUm := ConvUm(Self:GetProduto(),Self:nSaldo,0,2)
		
		If D0G->D0G_QTDORI > Self:nQtdOri
			nDifB2Clas := D0G->D0G_QTDORI - Self:nQtdOri
			lMenor := .T.
		ElseIf D0G->D0G_QTDORI < Self:nQtdOri
			nDifB2Clas := Self:nQtdOri - D0G->D0G_QTDORI
			lMenor := .F.
		EndIf
		
		RecLock("D0G",.F.)
		D0G->D0G_QTDORI := Self:nQtdOri
		D0G->D0G_QTORI2 := Self:nQtOri2
		D0G->D0G_SALDO  := Self:nSaldo
		D0G->D0G_QTSEUM := Self:nQtSeUm
		D0G->(MsUnLock())
	Else
		lRet := .F.
		Self:cErro := "Saldo a distribuir não encontrado"
	EndIf
	
	If lRet
		// Atualiza quantidades a classificar
		Self:nSaldo := nDifB2Clas
		Self:UpdAClass(lMenor)
	EndIf
	RestArea(aAreaAnt)
Return lRet
