#Include "Totvs.ch"
#Include "WMSDTCMovimentosEstoqueEndereco.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0026
Função para permitir que a classe seja visualizada
no inspetor de objetos
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0026()
Return Nil
//------------------------------------------------
/*/{Protheus.doc} WMSDTCMovimentosEstoqueEndereco
Classe movimentos estoque endereço
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//------------------------------------------------
CLASS WMSDTCMovimentosEstoqueEndereco FROM longClassName
	DATA oOrdServ // [OBSOLETO]
	// Dados da ordem de serviço, quando existir
	DATA cDocumento
	DATA cSerieDoc
	DATA cSerie
	DATA cCliFor
	DATA cLoja
	DATA cOrigem
	DATA cNumSeq
	DATA cIdDCF
	DATA cUsaCalc
	// --
	DATA oMovimento // [OBSOLETO]
	// Dados do movimento, quando existir
	DATA cIdMovto
	DATA cIdOpera
	DATA cIdUnitiz
	// --
	DATA oMovPrdLot // [OBSOLETO]
	// Dados do produto, quanto existir
	DATA cPrdOri
	DATA cProduto
	DATA cLoteCtl
	DATA cNumLote
	DATA cNumSer
	// --
	DATA oMovEndOri // [OBSOLETO]
	DATA oMovEndDes // [OBSOLETO]
	DATA oEndereco // [OBSOLETO]
	// Datos do Endereço, quando existir
	DATA cArmazem
	DATA cEndereco
	// Dados do movimento estoque endereço
	DATA cTipoMovto
	DATA nQtdEst
	DATA nQtdEs2
	DATA dDtEsto
	DATA cHrEsto
	DATA dUlMes
	DATA dDataFech
	DATA lFechto
	DATA nRecno
	DATA cErro
	DATA lObjeto // Propriedade temporária
	// Controle dados anteriores
	DATA cIdDCFAnt
	DATA cIdMovAnt
	DATA cIdOperAnt
	// Method
	METHOD New(lObjeto) CONSTRUCTOR
	METHOD GoToD13(nRecno)
	METHOD LoadData(nIndex)
	METHOD AssignD12(oMovimento)
	// Dados da ordem de serviço
	METHOD SetDocto(cDocumento)
	METHOD SetSerie(cSerie)
	METHOD SetCliFor(cCliFor)
	METHOD SetLoja(cLoja)
	METHOD SetOrigem(cOrigem)
	METHOD SetNumSeq(cNumSeq)
	METHOD SetIdDCF(cIdDCF)
	// Dados do movimento
	METHOD SetIdMovto(cIdMovto)
	METHOD SetIdOpera(cIdOpera)
	METHOD SetIdUnit(cIdUnitiz)
	// Dados do produto
	METHOD SetPrdOri(cPrdOri)
	METHOD SetProduto(cProduto)
	METHOD SetLoteCtl(cLoteCtl)
	METHOD SetNumLote(cNumLote)
	METHOD SetNumSer(cNumSer)
	// Dados do endereço
	METHOD SetArmazem(cArmazem)
	METHOD SetEnder(cEnder)
	// Dados do movimento estoque endereço
	METHOD SetTipMov(cTipoMovto)
	METHOD SetQtdEst(nQtdEst)
	METHOD SetDtEsto(dDtEsto)
	METHOD SetHrEsto(cHrEsto)
	METHOD SetFechto(lFechto)
	METHOD SetUsaCalc(cUsaCalc)
	METHOD SetlUsaCal(lUsaCalc)
	// Dados da ordem de serviço
	METHOD GetDocto()
	METHOD GetSerie()
	METHOD GetCliFor()
	METHOD GetLoja()
	METHOD GetOrigem()
	METHOD GetNumSeq()
	METHOD GetIdDCF()
	// Dados do movimento
	METHOD GetIdMovto()
	METHOD GetIdOpera()
	METHOD GetIdUnit()
	// Dados do produto
	METHOD GetPrdOri()
	METHOD GetProduto()
	METHOD GetLoteCtl()
	METHOD GetNumLote()
	METHOD GetNumSer()
	// Dados do endereço
	METHOD GetArmazem()
	METHOD GetEnder()
	// Dados movimento estoque endereço
	METHOD GetQtdEst()
	METHOD GetQtdEs2()
	METHOD GetDtEsto()
	METHOD GetHrEsto()
	METHOD GetTipMov()
	METHOD GetUsaCalc()
	METHOD GetlUsaCal()

	METHOD GetRecno()
	METHOD GetErro()
	METHOD MovEstEnter()
	METHOD MovEstExit()
	METHOD UpdMovEst()
	METHOD EnterMovEst()
	METHOD ExitMovEst()
	METHOD RecordD13()
	METHOD UpdateD13()
	// Saldo Inicial
	METHOD WmsFechto()
	METHOD SldPeriod()
	METHOD SetUlMes()
	METHOD SetDatFech()
	METHOD Destroy()
ENDCLASS
//------------------------------------------------
/*/{Protheus.doc} New
Método construtor
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//------------------------------------------------
METHOD New(lObjeto) CLASS WMSDTCMovimentosEstoqueEndereco
Default lObjeto := .T.
	Self:lObjeto := lObjeto

	If Self:lObjeto
		Self:oMovimento := WMSDTCMovimentosServicoArmazem():New() // [OBSOLETO]
	EndIf
	// --
	If Self:lObjeto
		Self:oOrdServ   := Self:oMovimento:oOrdServ // [OBSOLETO]
	EndIf
	// Dados da ordem de serviço
	Self:cDocumento := PadR("",TamSx3("D13_DOC")[1])
	Self:cSerieDoc  := PadR("",TamSx3("D13_SDOC")[1])
	Self:cSerie     := PadR("",TamSx3("D13_SERIE")[1])
	Self:cCliFor    := PadR("",TamSx3("D13_CLIFOR")[1])
	Self:cLoja      := PadR("",TamSx3("D13_LOJA")[1])
	Self:cOrigem    := PadR("",TamSx3("D13_ORIGEM")[1])
	Self:cNumSeq    := PadR("",TamSx3("D13_NUMSEQ")[1])
	Self:cIdDCF     := PadR("",TamSx3("D13_IDDCF")[1])

	Self:cIdDCFAnt  := PadR("",TamSx3("D13_IDDCF")[1])
	// --
	// Dados do movimento
	Self:cIdMovto   := PadR("",TamSx3("D13_IDMOV")[1])
	Self:cIdOpera   := PadR("",TamSx3("D13_IDOPER")[1])
	Self:cIdUnitiz  := PadR("",TamSx3("D13_IDUNIT")[1])

	Self:cIdMovAnt  := PadR("",TamSx3("D13_IDMOV")[1])
	Self:cIdOperAnt := PadR("",TamSx3("D13_IDOPER")[1])
	// --
	If Self:lObjeto
		Self:oMovPrdLot := Self:oMovimento:oMovPrdLot // [OBSOLETO]
	EndIf
	// Dados do produto
	Self:cPrdOri    := PadR("",TamSx3("D13_PRDORI")[1])
	Self:cProduto   := PadR("",TamSx3("D13_PRODUT")[1])
	Self:cLoteCtl   := PadR("",TamSx3("D13_LOTECT")[1])
	Self:cNumLote   := PadR("",TamSx3("D13_NUMLOT")[1])
	Self:cNumSer    := PadR("",TamSx3("D13_NUMSER")[1])
	// --
	If Self:lObjeto
		Self:oMovEndOri := Self:oMovimento:oMovEndOri // [OBSOLETO]
		Self:oMovEndDes := Self:oMovimento:oMovEndDes // [OBSOLETO]
	EndIf
	Self:oEndereco  := WMSDTCEndereco():New() // [OBSOLETO]
	// Dados do endereço
	Self:cArmazem   := PadR("",TamSx3("D13_LOCAL")[1])
	Self:cEndereco  := PadR("",TamSx3("D13_ENDER")[1])
	// Dados do movimento estoque endereço
	Self:cTipoMovto := PadR("",TamSx3("D13_TM")[1])
	Self:cUsaCalc   := "1"
	Self:nQtdEst    := 0
	Self:nQtdEs2    := 0
	Self:dDtEsto    := dDataBase
	Self:cHrEsto    := Time()
	Self:nRecno     := 0
	// Saldo inicial
	Self:dUlMes     := SuperGetMv("MV_ULMES",.F.,"14990101")
	Self:dDataFech  := dDataBase
	Self:lFechto    := .T.
Return

METHOD Destroy() CLASS WMSDTCMovimentosEstoqueEndereco
	FreeObj(Self)
Return
//--------------------------------------------------
/*/{Protheus.doc} GoToD13
Método utilizado para posicionamentos dos dados
@author felipe.m
@since 23/12/2014
@version 1.0
@param nRecno, numérico, (Descrição do parâmetro)
/*/
//--------------------------------------------------
METHOD GoToD13(nRecno) CLASS  WMSDTCMovimentosEstoqueEndereco
	Self:nRecno := nRecno
Return Self:LoadData(0)
//------------------------------------------------
/*/{Protheus.doc} LoadData
Carregamento dos dados D13
@author felipe.m
@since 23/12/2014
@version 1.0
@param nIndex, numérico, (Descrição do parâmetro)
/*/
//------------------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCMovimentosEstoqueEndereco
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasD13  := GetNextAlias()
Local aD13_QTDEST:= TamSx3("D13_QTDEST")
Local aD13_QTDES2:= TamSx3("D13_QTDES2")
Local aAreaD13   := D13->(GetArea())
Local lCarrega   := .T.
Default nIndex   := 3
	Do Case
		Case nIndex == 0
			If Empty(Self:nRecno)
				lRet := .F.
			EndIf
		Case nIndex == 3 // D13_FILIAL+D13_IDDCF+D13_IDMOV+D13_IDOPER
			If (Empty(Self:GetIdDCF()) .OR. Empty(Self:GetIdMovto()) .OR. Empty(Self:GetIdOpera()))
				lRet := .F.
			Else
				If Self:GetIdDCF() == Self:cIdDCFAnt .And. Self:GetIdMovto() == Self:cIdMovAnt .And. Self:GetIdOpera() == Self:cIdOperAnt
					lCarrega := .F.
				EndIf
			EndIf
		Otherwise
			lRet := .F.
	EndCase
	If !lRet
		Self:cErro := STR0001 // Dados para busca não foram informados!
	Else
		If lCarrega
			cQuery := "SELECT D13.D13_LOCAL,"
			cQuery +=       " D13.D13_ENDER,"
			cQuery +=       " D13.D13_PRODUT,"
			cQuery +=       " D13.D13_LOTECT,"
			cQuery +=       " D13.D13_NUMLOT,"
			cQuery +=       " D13.D13_NUMSER,"
			cQuery +=       " D13.D13_DOC,"
			cQuery +=       " D13.D13_SERIE,"
			cQuery +=       " D13.D13_CLIFOR,"
			cQuery +=       " D13.D13_LOJA,"
			cQuery +=       " D13.D13_TM,"
			cQuery +=       " D13.D13_QTDEST,"
			cQuery +=       " D13.D13_QTDES2,"
			cQuery +=       " D13.D13_DTESTO,"
			cQuery +=       " D13.D13_HRESTO,"
			cQuery +=       " D13.D13_ORIGEM,"
			cQuery +=       " D13.D13_IDDCF,"
			cQuery +=       " D13.D13_IDMOV,"
			cQuery +=       " D13.D13_NUMSEQ,"
			cQuery +=       " D13.D13_SDOC,"
			cQuery +=       " D13.D13_IDOPER,"
			cQuery +=       " D13.D13_PRDORI,"
			cQuery +=       " D13.D13_IDUNIT,"
			If WmsX312118("D13","D13_USACAL")
				cQuery +=       " D13.D13_USACAL,"
			EndIf
			cQuery +=       " D13.R_E_C_N_O_ RECNOD13"
			cQuery +=  " FROM "+RetSqlName('D13')+" D13"
			cQuery += " WHERE D13.D13_FILIAL = '"+xFilial("D13")+"'"
			Do Case
				Case nIndex == 0
					cQuery += " AND D13.R_E_C_N_O_ = " + AllTrim(Str(Self:nRecno))
				Case nIndex == 3 // D13_FILIAL+D13_IDDCF+D13_IDMOV+D13_IDOPER
					cQuery += " AND D13.D13_IDDCF = '" + Self:GetIdDCF() + "'"
					cQuery += " AND D13.D13_IDMOV = '" + Self:GetIdMovto() + "'"
					cQuery += " AND D13.D13_IDOPER = '" + Self:GetIdOpera() + "'"
			EndCase
			cQuery +=   " AND D13.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD13,.F.,.T.)
			TCSetField(cAliasD13,'D13_QTDEST','N',aD13_QTDEST[1],aD13_QTDEST[2])
			TCSetField(cAliasD13,'D13_QTDES2','N',aD13_QTDES2[1],aD13_QTDES2[2])
			TCSetField(cAliasD13,'D13_DTESTO','D')
			If (lRet := (cAliasD13)->(!Eof()))
				// Dados da ordem de serviço
				Self:SetDocto((cAliasD13)->D13_DOC)
				Self:SetSerie((cAliasD13)->D13_SERIE)
				Self:SetCliFor((cAliasD13)->D13_CLIFOR)
				Self:SetLoja((cAliasD13)->D13_LOJA)
				Self:SetOrigem((cAliasD13)->D13_ORIGEM)
				Self:SetNumSeq((cAliasD13)->D13_NUMSEQ)
				Self:SetIdDCF((cAliasD13)->D13_IDDCF)
				// Dados do movimento
				Self:SetIdMovto((cAliasD13)->D13_IDMOV)
				Self:SetIdOpera((cAliasD13)->D13_IDOPER)
				Self:SetIdUnit((cAliasD13)->D13_IDUNIT)
				// Dados do produto
				Self:SetPrdOri((cAliasD13)->D13_PRDORI)
				Self:SetProduto((cAliasD13)->D13_PRODUT)
				Self:SetLoteCtl((cAliasD13)->D13_LOTECT)
				Self:SetNumLote((cAliasD13)->D13_NUMLOT)
				Self:SetNumSer((cAliasD13)->D13_NUMSER)
				// Dados endereco
				Self:SetArmazem((cAliasD13)->D13_LOCAL)
				Self:SetEnder((cAliasD13)->D13_ENDER)
				// Dados movimento estoque endereço
				Self:cTipoMovto := (cAliasD13)->D13_TM
				Self:nQtdEst    := (cAliasD13)->D13_QTDEST
				Self:nQtdEs2    := (cAliasD13)->D13_QTDES2
				Self:dDtEsto    := (cAliasD13)->D13_DTESTO
				Self:cHrEsto    := (cAliasD13)->D13_HRESTO
				If WmsX312118("D13","D13_USACAL")
					Self:cUsaCalc := (cAliasD13)->D13_USACAL
				EndIf
				Self:nRecno     := (cAliasD13)->RECNOD13
				// Controle dados anteriores
				Self:cIdDCFAnt  := Self:GetIdDCF()
				Self:cIdMovAnt  := Self:GetIdMovto()
				Self:cIdOperAnt := Self:GetIdOpera()
			EndIf
			(cAliasD13)->(dbCloseArea())
		EndIf
	EndIf
	RestArea(aAreaD13)
	RestArea(aAreaAnt)
Return lRet
//------------------------------------------------
/*/{Protheus.doc} AssignD12
Seta o movimentos correspondente D12
@author felipe.m
@since 23/12/2014
@version 1.0
@param oMovimento, objeto, (Objeto movimento serviço armazem)
/*/
//------------------------------------------------
METHOD AssignD12(oMovimento) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:oMovimento := oMovimento // [OBSOLETO]
	Self:cIdMovto   := oMovimento:GetIdMovto()
	Self:cIdOpera   := oMovimento:GetIdOpera()
	Self:cIdUnitiz  := oMovimento:GetIdUnit()
	// --
	Self:oOrdServ   := Self:oMovimento:oOrdServ // [OBSOLETO]
	// Dados da ordem de serviço
	Self:cDocumento := oMovimento:oOrdServ:GetDocto()
	Self:cSerie     := oMovimento:oOrdServ:GetSerie()
	Self:cCliFor    := oMovimento:oOrdServ:GetCliFor()
	Self:cLoja      := oMovimento:oOrdServ:GetLoja()
	Self:cOrigem    := oMovimento:oOrdServ:GetOrigem()
	Self:cNumSeq    := oMovimento:oOrdServ:GetNumSeq()
	Self:cIdDCF     := oMovimento:oOrdServ:GetIdDCF()
	// --
	Self:oMovPrdLot := Self:oMovimento:oMovPrdLot // [OBSOLETO]
	// Dados do produto
	Self:cPrdOri    := oMovimento:oMovPrdLot:GetPrdOri()
	Self:cProduto   := oMovimento:oMovPrdLot:GetProduto()
	Self:cLoteCtl   := oMovimento:oMovPrdLot:GetLoteCtl()
	Self:cNumLote   := oMovimento:oMovPrdLot:GetNumLote()
	Self:cNumSer    := oMovimento:oMovPrdLot:GetNumSer()
	// --
	Self:oMovEndOri := Self:oMovimento:oMovEndOri // [OBSOLETO]
	Self:oMovEndDes := Self:oMovimento:oMovEndDes // [OBSOLETO]
Return
//-----------------------------------
// Setters
//-----------------------------------
// Dados da ordem de serviço
METHOD SetDocto(cDocumento) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cDocumento := PadR(cDocumento, TamSx3("D13_DOC")[1])
Return Iif(Self:lObjeto,Self:oMovimento:oOrdServ:SetDocto(cDocumento),) // [OBSOLETO]

METHOD SetSerie(cSerie) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cSerie := PadR(cSerie, TamSx3("D13_SERIE")[1])
Return Iif(Self:lObjeto,Self:oMovimento:oOrdServ:SetSerie(cSerie),) // [OBSOLETO]

METHOD SetCliFor(cCliFor) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cCliFor := PadR(cCliFor, TamSx3("D13_CLIFOR")[1])
Return Iif(Self:lObjeto,Self:oMovimento:oOrdServ:SetCliFor(cCliFor),) // [OBSOLETO]

METHOD SetLoja(cLoja) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cLoja := PadR(cLoja, TamSx3("D13_LOJA")[1])
Return Iif(Self:lObjeto,Self:oMovimento:oOrdServ:SetLoja(cLoja),) // [OBSOLETO]

METHOD SetOrigem(cOrigem) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cOrigem := PadR(cOrigem, TamSx3("D13_ORIGEM")[1])
Return Iif(Self:lObjeto,Self:oMovimento:oOrdServ:SetOrigem(cOrigem),) // [OBSOLETO]

METHOD SetNumSeq(cNumSeq) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cNumSeq := PadR(cNumSeq, TamSx3("D13_NUMSEQ")[1])
Return Iif(Self:lObjeto,Self:oMovimento:oOrdServ:SetNumSeq(cNumSeq),) // [OBSOLETO]

METHOD SetIdDCF(cIdDCF) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cIdDCF := PadR(cIdDCF, TamSx3("D13_IDDCF")[1])
Return Iif(Self:lObjeto,Self:oMovimento:SetIdDCF(cIdDCF),) // [OBSOLETO]
//----------------------------------
// Dados do movimento
//----------------------------------
METHOD SetIdMovto(cIdMovto) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cIdMovto := PadR(cIdMovto, TamSx3("D13_IDMOV")[1])
Return Iif(Self:lObjeto,Self:oMovimento:SetIdMovto(cIdMovto),) // [OBSOLETO]

METHOD SetIdOpera(cIdOpera) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cIdOpera := PadR(cIdOpera, TamSx3("D13_IDOPER")[1])
Return Iif(Self:lObjeto,Self:oMovimento:SetIdOpera(cIdOpera),) // [OBSOLETO]

METHOD SetIdUnit(cIdUnitiz) CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:cIdUnitiz := PadR(cIdUnitiz, TamSx3("D13_IDUNIT")[1])
//----------------------------------
// Dados do produto
//----------------------------------
METHOD SetPrdOri(cPrdOri) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cPrdOri := PadR(cPrdOri, TamSx3("D13_PRDORI")[1])
Return Iif(Self:lObjeto,Self:oMovimento:oMovPrdLot:SetPrdOri(cPrdOri),) // [OBSOLETO]

METHOD SetProduto(cProduto) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cProduto := PadR(cProduto, TamSx3("D13_PRODUT")[1])
Return Iif(Self:lObjeto,Self:oMovimento:oMovPrdLot:SetProduto(cProduto),) // [OBSOLETO]

METHOD SetLoteCtl(cLoteCtl) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cLoteCtl := PadR(cLoteCtl, TamSx3("D13_LOTECT")[1])
Return Iif(Self:lObjeto,Self:oMovimento:oMovPrdLot:SetLoteCtl(cLoteCtl),) // [OBSOLETO]

METHOD SetNumLote(cNumLote) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cNumLote := PadR(cNumLote, TamSx3("D13_NUMLOT")[1])
Return Iif(Self:lObjeto,Self:oMovimento:oMovPrdLot:SetNumLote(cNumLote),) // [OBSOLETO]

METHOD SetNumSer(cNumSer) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cNumSer := PadR(cNumSer, TamSx3("D13_NUMSER")[1])
Return Iif(Self:lObjeto,Self:oMovimento:oMovPrdLot:SetNumSer(cNumSer),) // [OBSOLETO]
//----------------------------------
// Dados do endereço
//----------------------------------
METHOD SetArmazem(cArmazem) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cArmazem := PadR(cArmazem, TamSx3("D13_LOCAL")[1])
Return Iif(Self:lObjeto,Self:oEndereco:SetArmazem(cArmazem),) // [OBSOLETO]

METHOD SetEnder(cEndereco) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cEndereco := PadR(cEndereco, TamSx3("D13_ENDER")[1])
Return Iif(Self:lObjeto,Self:oEndereco:SetEnder(cEndereco),) // [OBSOLETO]
//----------------------------------
// Dados do movimento estoque endereço
//----------------------------------
METHOD SetTipMov(cTipoMovto) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cTipoMovto := cTipoMovto
Return

METHOD SetQtdEst(nQtdEst) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:nQtdEst := nQtdEst
Return

METHOD SetDtEsto(dDtEsto) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:dDtEsto := dDtEsto
Return

METHOD SetHrEsto(cHrEsto) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cHrEsto := cHrEsto
Return

METHOD SetUlMes(dUlMes) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:dUlMes := dUlMes
Return

METHOD SetFechto(lFechto) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:lFechto := lFechto
Return

METHOD SetDatFech(dDataFech) CLASS WMSDTCMovimentosEstoqueEndereco
	Self:dDataFech := dDataFech
Return

METHOD SetUsaCalc(cUsaCalc) CLASS WMSDTCMovimentosEstoqueEndereco
	If WmsX312118("D13","D13_USACAL")
		Self:cUsaCalc := PadR(cUsaCalc, TamSx3("D13_USACAL")[1])
	Else
		Self:cUsaCalc := cUsaCalc
	EndIf
Return

METHOD SetlUsaCal(lUsaCalc) CLASS WMSDTCMovimentosEstoqueEndereco
Default lUsaCalc := .T.
Return Self:cUsaCalc := IIf(lUsaCalc,"1","2")
//-----------------------------------
// Getters
//-----------------------------------
// Dados da ordem de serviço
METHOD GetDocto() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cDocumento),Iif(Self:lObjeto,Self:oOrdServ:GetDocto(),""),Self:cDocumento)

METHOD GetSerie() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cSerie),Iif(Self:lObjeto,Self:oOrdServ:GetSerie(),""),Self:cSerie)

METHOD GetCliFor() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cCliFor),Iif(Self:lObjeto,Self:oOrdServ:GetCliFor(),""),Self:cCliFor)

METHOD GetLoja() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cLoja),Iif(Self:lObjeto,Self:oOrdServ:GetLoja(),""),Self:cLoja)

METHOD GetOrigem() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cOrigem),Iif(Self:lObjeto,Self:oOrdServ:GetOrigem(),""),Self:cOrigem)

METHOD GetNumSeq() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cNumSeq),Iif(Self:lObjeto,Self:oOrdServ:GetNumSeq(),""),Self:cNumSeq)

METHOD GetIdDCF() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cIdDCF),Iif(Self:lObjeto,Self:oMovimento:GetIdDCF(),""),Self:cIdDCF)
// Dados do movimento
METHOD GetIdMovto() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cIdMovto),Iif(Self:lObjeto,Self:oMovimento:GetIdMovto(),""),Self:cIdMovto)

METHOD GetIdOpera() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cIdOpera),Iif(Self:lObjeto,Self:oMovimento:GetIdOpera(),""),Self:cIdOpera)

METHOD GetIdUnit() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:cIdUnitiz
// Dados do produto
METHOD GetPrdOri() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cPrdOri),Iif(Self:lObjeto,Self:oMovPrdLot:GetPrdOri(),""),Self:cPrdOri)

METHOD GetProduto() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cProduto),Iif(Self:lObjeto,Self:oMovPrdLot:GetProduto(),""),Self:cProduto)

METHOD GetLoteCtl() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cLoteCtl),Iif(Self:lObjeto,Self:oMovPrdLot:GetLoteCtl(),""),Self:cLoteCtl)

METHOD GetNumLote() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cNumLote),Iif(Self:lObjeto,Self:oMovPrdLot:GetNumLote(),""),Self:cNumLote)

METHOD GetNumSer() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cNumSer),Iif(Self:lObjeto,Self:oMovPrdLot:GetNumSer(),""),Self:cNumSer)
// Dados do endereço
METHOD GetArmazem() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cArmazem),Iif(Self:lObjeto,Self:oEndereco:GetArmazem(),""),Self:cArmazem)

METHOD GetEnder() CLASS WMSDTCMovimentosEstoqueEndereco
Return Iif(Empty(Self:cEndereco),Iif(Self:lObjeto,Self:oEndereco:GetEnder(),""),Self:cEndereco)
// Dados do movimento estoque endereço
METHOD GetQtdEst() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:nQtdEst

METHOD GetQtdEs2() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:nQtdEs2

METHOD GetDtEsto() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:dDtEsto

METHOD GetHrEsto() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:cHrEsto

METHOD GetTipMov() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:cTipoMovto

METHOD GetUsaCalc() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:cUsaCalc

METHOD GetlUsaCal() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:cUsaCalc == "1"

METHOD GetRecno() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:nRecno

METHOD GetErro() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:cErro
//------------------------------------------------
/*/{Protheus.doc} UpdMovEst
Atualização movimento de estoque
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//------------------------------------------------
METHOD UpdMovEst() CLASS WMSDTCMovimentosEstoqueEndereco // [OBSOLETO]
Local lRet := .T.
	Self:ExitMovEst()
	Self:EnterMovEst()
Return lRet
//------------------------------------------------
/*/{Protheus.doc} MovEstEnter
Realiza uma movimentação de entrada (DOCA)
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//------------------------------------------------
METHOD MovEstEnter() CLASS WMSDTCMovimentosEstoqueEndereco // [OBSOLETO]
	Self:cTipoMovto := "499"
Return Self:RecordD13()
//------------------------------------------------
/*/{Protheus.doc} MovEstExit
Realiza uma movimentação de saída (DOCA)
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//------------------------------------------------
METHOD MovEstExit() CLASS WMSDTCMovimentosEstoqueEndereco // [OBSOLETO]
	Self:cTipoMovto := "999"
Return Self:RecordD13()
//------------------------------------------------
/*/{Protheus.doc} EnterMovEst
Realiza uma movimentação de entrada
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//------------------------------------------------
METHOD EnterMovEst() CLASS WMSDTCMovimentosEstoqueEndereco // [OBSOLETO]
	Self:cTipoMovto := "499"
	Self:SetArmazem(Self:oMovEndDes:GetArmazem())
	Self:SetEnder(Self:oMovEndDes:GetEnder())
   // Carrega quantidade
   Self:nQtdEst := Self:oMovimento:GetQtdMov()
Return Self:RecordD13()
//------------------------------------------------
/*/{Protheus.doc} ExitMovEst
Realiza uma movimentação de saída
@author felipe.m
@since 23/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//------------------------------------------------
METHOD ExitMovEst() CLASS WMSDTCMovimentosEstoqueEndereco // [OBSOLETO]
	Self:cTipoMovto := "999"
	Self:SetArmazem(Self:oMovEndOri:GetArmazem())
	Self:SetEnder(Self:oMovEndOri:GetEnder())
	// Carrega quantidade
	Self:nQtdEst := Self:oMovimento:GetQtdMov()
Return Self:RecordD13()
//------------------------------------------------
/*/{Protheus.doc} RecordD13
Gravação dos dados D13
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//------------------------------------------------
METHOD RecordD13() CLASS WMSDTCMovimentosEstoqueEndereco
Local lRet         := .T.
Local aAreaD13     := D13->(GetArea())
	// Grava dados
	Self:nQtdEs2 := ConvUm(Self:GetProduto(),Self:nQtdEst,0,2)

	RecLock("D13",.T.)
	D13->D13_FILIAL := xFilial("D13")
	D13->D13_DOC    := Self:GetDocto()
	D13->D13_SERIE  := Self:GetSerie()
	D13->D13_SDOC   := Self:GetSerie()
	D13->D13_CLIFOR := Self:GetCliFor()
	D13->D13_LOJA   := Self:GetLoja()
	D13->D13_ORIGEM := Self:GetOrigem()
	D13->D13_NUMSEQ := Self:GetNumSeq()
	D13->D13_IDDCF  := Self:GetIdDCF()
	D13->D13_IDMOV  := Self:GetIdMovto()
	D13->D13_IDOPER := Self:GetIdOpera()
	D13->D13_IDUNIT := Self:GetIdUnit()
	D13->D13_PRDORI := Self:GetPrdOri()
	D13->D13_PRODUT := Self:GetProduto()
	D13->D13_LOTECT := Self:GetLoteCtl()
	D13->D13_NUMLOT := Self:GetNumLote()
	D13->D13_NUMSER := Self:GetNumSer()
	D13->D13_LOCAL  := Self:GetArmazem()
	D13->D13_ENDER  := Self:GetEnder()
	D13->D13_TM     := Self:cTipoMovto
	D13->D13_QTDEST := Self:nQtdEst
	D13->D13_QTDES2 := Self:nQtdEs2
	D13->D13_DTESTO := Self:dDtEsto
	D13->D13_HRESTO := Self:cHrEsto
	If WmsX312118("D13","D13_USACAL")
		D13->D13_USACAL := Self:cUsaCalc
	EndIf
	D13->(MsUnlock())
	RestArea(aAreaD13)
Return lRet
//------------------------------------------------
/*/{Protheus.doc} UpdateD13
Atualização dos dados D13
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//------------------------------------------------
METHOD UpdateD13() CLASS WMSDTCMovimentosEstoqueEndereco
Local aAreaD13     := D13->(GetArea())
Local lRet         := .T.
Local Self:nQtdEs2 := ConvUm(Self:GetProduto(),Self:nQtdEst,0,2)

	// Grava dados
	Self:nQtdEs2 := ConvUm(Self:GetProduto(),Self:nQtdEst,0,2)
	// Garante que a D12 está posicionada
	D13->(dbGoTo(Self:nRecno))

	RecLock("D13",.F.)
	D13->D13_FILIAL := xFilial("D13")
	D13->D13_DOC    := Self:GetDocto()
	D13->D13_SERIE  := Self:GetSerie()
	D13->D13_SDOC   := Self:GetSerie()
	D13->D13_CLIFOR := Self:GetCliFor()
	D13->D13_LOJA   := Self:GetLoja()
	D13->D13_ORIGEM := Self:GetOrigem()
	D13->D13_NUMSEQ := Self:GetNumSeq()
	D13->D13_IDDCF  := Self:GetIdDCF()
	D13->D13_IDMOV  := Self:GetIdMovto()
	D13->D13_IDOPER := Self:GetIdOpera()
	D13->D13_IDUNIT := Self:GetIdUnit()
	D13->D13_PRDORI := Self:GetPrdOri()
	D13->D13_PRODUT := Self:GetProduto()
	D13->D13_LOTECT := Self:GetLoteCtl()
	D13->D13_NUMLOT := Self:GetNumLote()
	D13->D13_NUMSER := Self:GetNumSer()
	D13->D13_LOCAL  := Self:GetArmazem()
	D13->D13_ENDER  := Self:GetEnder()
	D13->D13_TM     := Self:cTipoMovto
	D13->D13_QTDEST := Self:nQtdEst
	D13->D13_QTDES2 := Self:nQtdEs2
	D13->D13_DTESTO := Self:dDtEsto
	D13->D13_HRESTO := Self:cHrEsto
	If WmsX312118("D13","D13_USACAL")
		D13->D13_USACAL := Self:cUsaCalc
	EndIf	
	D13->(MsUnlock())
	RestArea(aAreaD13)
Return lRet
//------------------------------------------------------------//
//--------Função que realiza o fechamento dos saldos----------//
//-------------chamada do programa MATA280--------------------//
//------------------------------------------------------------//
METHOD WmsFechto() CLASS WMSDTCMovimentosEstoqueEndereco
Local aAreaAnt := GetArea()
Local lRet := .T.
Local nI := 0
Local cArmazem  := ""
Local cEndereco := ""
Local cPrdOri   := ""
Local cProduto  := ""
Local cLoteCtl  := ""
Local cNumLote  := ""
Local cNumSerie := ""
Local cIdUnitiz := ""
Local nSaldo    := 0
Local nSaldo2UM := 0
Local aSldIni := Self:SldPeriod()

	Begin Transaction
		D15->(dbSetOrder(1)) // D15_FILIAL+D15_LOCAL+D15_ENDER+D15_PRDORI+D15_PRODUT+D15_LOTECT+D15_NUMLOT+D15_NUMSER+D15_IDUNIT+DTOS(D15_DATA)
		For nI := 1 To Len(aSldIni)
			cArmazem  := aSldIni[nI][1]
			cEndereco := aSldIni[nI][2]
			cPrdOri   := aSldIni[nI][3]
			cProduto  := aSldIni[nI][4]
			cLoteCtl  := aSldIni[nI][5]
			cNumLote  := aSldIni[nI][6]
			cNumSerie := aSldIni[nI][7]
			cIdUnitiz := aSldIni[nI][8]
			nSaldo    := aSldIni[nI][9]
			nSaldo2UM := aSldIni[nI][10]
			If !D15->(dbSeek( xFilial("D15")+cArmazem+cEndereco+cPrdOri+cProduto+cLoteCtl+cNumLote+cNumSerie+cIdUnitiz+DTOS(Self:dDataFech)))
				RecLock("D15",.T.)
				D15->D15_FILIAL := xFilial("D15")
				D15->D15_LOCAL  := cArmazem       // Armazém
				D15->D15_ENDER  := cEndereco      // Endereço
				D15->D15_PRDORI := cPrdOri        // Produto Origem
				D15->D15_PRODUT := cProduto       // Produto
				D15->D15_LOTECT := cLoteCtl       // Lote
				D15->D15_NUMLOT := cNumLote       // Sub-Lote
				D15->D15_NUMSER := cNumSerie      // Número de Série
				D15->D15_IDUNIT := cIdUnitiz      // Id Unitizador
				D15->D15_QINI   := nSaldo         // Saldo
				D15->D15_QISEGU := nSaldo2UM      // Saldo 2 UM -- ConvUm(cProduto, aSldIni[nI][9], 0, 2)
				D15->D15_DATA   := Self:dDataFech // Data de Fechamento
				D15->D15_PRIOR  := ""             // Prioridade do Endereço
				D15->(MsUnlock())
			EndIf
		Next
	End Transaction
	RestArea(aAreaAnt)
Return lRet

METHOD SldPeriod() CLASS WMSDTCMovimentosEstoqueEndereco
Local cQuery := ""
Local cAliasQry := ""
Local aSldPeriod := {}
Local nPos := 0

	// Saldo do fechamento anterior
	cQuery := " SELECT '000' NIVEL,"
	cQuery +=        " D15.D15_LOCAL LOCAL,"
	cQuery +=        " D15.D15_ENDER ENDER,"
	cQuery +=        " D15.D15_PRDORI PRDORI,"
	cQuery +=        " D15.D15_PRODUT PRODUT,"
	cQuery +=        " D15.D15_LOTECT LOTECT,"
	cQuery +=        " D15.D15_NUMLOT NUMLOT,"
	cQuery +=        " D15.D15_NUMSER NUMSER,"
	cQuery +=        " D15.D15_IDUNIT IDUNIT,"
	cQuery +=        " D15.D15_QINI SALDO,"
	cQuery +=        " D15.D15_QISEGU SALDO2"
	cQuery +=   " FROM "+RetSqlName("D15")+" D15"
	cQuery +=  " WHERE D15.D15_FILIAL = '"+xFilial("D15")+"'"
	cQuery +=    " AND D15.D15_DATA = '"+DTOS(Self:dUlMes)+"'"
	// Verifica se Armazem informado
	If !Empty(Self:GetArmazem())
		cQuery += " AND D15.D15_LOCAL = '"+Self:GetArmazem()+"'"
	EndIf
	// Verifica se produto origem informado
	If !Empty(Self:GetPrdOri())
		cQuery += " AND D15.D15_PRDORI = '"+Self:GetPrdOri()+"'"
	EndIf
	// Verifica se produto informado
	If !Empty(Self:GetProduto())
		cQuery += " AND D15.D15_PRODUT = '"+Self:GetProduto()+"'"
	EndIf
	// Verifica se lote informado
	If !Empty(Self:GetLoteCtl())
		cQuery += " AND D15.D15_LOTECT = '"+Self:GetLoteCtl()+"'"
	EndIf
	// Verifica se sub-lote informado
	If !Empty(Self:GetNumLote())
		cQuery += " AND D15.D15_NUMLOT = '"+Self:GetNumLote()+"'"
	EndIf
	// Verifica se numero de serie informado
	If !Empty(Self:GetNumSer())
		cQuery += " AND D15.D15_NUMSER = '"+Self:GetNumSer()+"'"
	EndIf
	// Verifica se unitizador informado
	If !Empty(Self:GetIdUnit())
		cQuery += " AND D15.D15_IDUNIT = '"+Self:GetIdUnit()+"'"
	EndIf
	// Verifica se endereço informado
	If !Empty(Self:GetEnder())
		cQuery += " AND D15.D15_ENDER = '"+Self:GetEnder()+"'"
	EndIf
	cQuery +=    " AND D15.D_E_L_E_T_ = ' '"
	cQuery +=  " UNION ALL"
	// Saldo das entradas
	cQuery += " SELECT '499' NIVEL,"
	cQuery +=        " D13A.D13_LOCAL LOCAL,"
	cQuery +=        " D13A.D13_ENDER ENDER,"
	cQuery +=        " D13A.D13_PRDORI PRDORI,"
	cQuery +=        " D13A.D13_PRODUT PRODUT,"
	cQuery +=        " D13A.D13_LOTECT LOTECT,"
	cQuery +=        " D13A.D13_NUMLOT NUMLOT,"
	cQuery +=        " D13A.D13_NUMSER NUMSER,"
	cQuery +=        " D13A.D13_IDUNIT IDUNIT,"
	cQuery +=        " SUM(D13A.D13_QTDEST) SALDO,"
	cQuery +=        " SUM(D13A.D13_QTDES2) SALDO2"
	cQuery +=   " FROM "+RetSqlName("D13")+" D13A"
	cQuery +=  " WHERE D13A.D13_FILIAL = '"+xFilial("D13")+"'"
	If Self:lFechto
		cQuery +=    " AND D13A.D13_DTESTO > '"+DTOS(Self:dUlMes)+"'"
		cQuery +=    " AND D13A.D13_DTESTO <= '"+DTOS(Self:dDataFech)+"'"
	Else
		cQuery +=    " AND D13A.D13_DTESTO = '"+DTOS(Self:dUlMes)+"'"
	EndIf
	// Verifica se Armazem informado
	If !Empty(Self:GetArmazem())
		cQuery += " AND D13A.D13_LOCAL = '"+Self:GetArmazem()+"'"
	EndIf
	// Verifica se produto origem informado
	If !Empty(Self:GetPrdOri())
		cQuery += " AND D13A.D13_PRDORI = '"+Self:GetPrdOri()+"'"
	EndIf
	// Verifica se produto informado
	If !Empty(Self:GetProduto())
		cQuery += " AND D13A.D13_PRODUT = '"+Self:GetProduto()+"'"
	EndIf
	// Verifica se lote informado
	If !Empty(Self:GetLoteCtl())
		cQuery += " AND D13A.D13_LOTECT = '"+Self:GetLoteCtl()+"'"
	EndIf
	// Verifica se sub-lote informado
	If !Empty(Self:GetNumLote())
		cQuery += " AND D13A.D13_NUMLOT = '"+Self:GetNumLote()+"'"
	EndIf
	// Verifica se numero de serie informado
	If !Empty(Self:GetNumSer())
		cQuery += " AND D13A.D13_NUMSER = '"+Self:GetNumSer()+"'"
	EndIf
	// Verifica se unitizador informado
	If !Empty(Self:GetIdUnit())
		cQuery += " AND D13A.D13_IDUNIT = '"+Self:GetIdUnit()+"'"
	EndIf
	// Verifica se endereço informado
	If !Empty(Self:GetEnder())
		cQuery += " AND D13A.D13_ENDER = '"+Self:GetEnder()+"'"
	EndIf
	cQuery +=    " AND D13A.D13_TM = '499'"
	If WmsX312118("D13","D13_USACAL")
		cQuery += " AND D13A.D13_USACAL <> '2'"
	EndIf
	cQuery +=    " AND D13A.D_E_L_E_T_ = ' '"
	cQuery +=  " GROUP BY D13A.D13_LOCAL,"
	cQuery +=           " D13A.D13_ENDER,"
	cQuery +=           " D13A.D13_PRDORI,"
	cQuery +=           " D13A.D13_PRODUT,"
	cQuery +=           " D13A.D13_LOTECT,"
	cQuery +=           " D13A.D13_NUMLOT,"
	cQuery +=           " D13A.D13_NUMSER,"
	cQuery +=           " D13A.D13_IDUNIT"
	cQuery +=  " UNION ALL"
	// Saldo das saídas
	cQuery += " SELECT '999' AS NIVEL,"
	cQuery +=        " D13B.D13_LOCAL LOCAL,"
	cQuery +=        " D13B.D13_ENDER ENDER,"
	cQuery +=        " D13B.D13_PRDORI PRDORI,"
	cQuery +=        " D13B.D13_PRODUT PRODUT,"
	cQuery +=        " D13B.D13_LOTECT LOTECT,"
	cQuery +=        " D13B.D13_NUMLOT NUMLOT,"
	cQuery +=        " D13B.D13_NUMSER NUMSER,"
	cQuery +=        " D13B.D13_IDUNIT IDUNIT,"
	cQuery +=        " SUM(D13B.D13_QTDEST) SALDO,"
	cQuery +=        " SUM(D13B.D13_QTDES2) SALDO2"
	cQuery +=   " FROM "+RetSqlName("D13")+" D13B"
	cQuery +=  " WHERE D13B.D13_FILIAL = '"+xFilial("D13")+"'"
	If Self:lFechto
		cQuery +=    " AND D13B.D13_DTESTO > '"+DTOS(Self:dUlMes)+"'"
		cQuery +=    " AND D13B.D13_DTESTO <= '"+DTOS(Self:dDataFech)+"'"
	Else
		cQuery +=    " AND D13B.D13_DTESTO = '"+DTOS(Self:dUlMes)+"'"
	EndIf
	// Verifica se Armazem informado
	If !Empty(Self:GetArmazem())
		cQuery += " AND D13B.D13_LOCAL = '"+Self:GetArmazem()+"'"
	EndIf
	// Verifica se produto origem informado
	If !Empty(Self:GetPrdOri())
		cQuery += " AND D13B.D13_PRDORI = '"+Self:GetPrdOri()+"'"
	EndIf
	// Verifica se produto informado
	If !Empty(Self:GetProduto())
		cQuery += " AND D13B.D13_PRODUT = '"+Self:GetProduto()+"'"
	EndIf
	// Verifica se lote informado
	If !Empty(Self:GetLoteCtl())
		cQuery += " AND D13B.D13_LOTECT = '"+Self:GetLoteCtl()+"'"
	EndIf
	// Verifica se sub-lote informado
	If !Empty(Self:GetNumLote())
		cQuery += " AND D13B.D13_NUMLOT = '"+Self:GetNumLote()+"'"
	EndIf
	// Verifica se numero de serie informado
	If !Empty(Self:GetNumSer())
		cQuery += " AND D13B.D13_NUMSER = '"+Self:GetNumSer()+"'"
	EndIf
	// Verifica se unitizador informado
	If !Empty(Self:GetIdUnit())
		cQuery += " AND D13B.D13_IDUNIT = '"+Self:GetIdUnit()+"'"
	EndIf
	// Verifica se endereço informado
	If !Empty(Self:GetEnder())
		cQuery += " AND D13B.D13_ENDER = '"+Self:GetEnder()+"'"
	EndIf
	cQuery +=    " AND D13B.D13_TM = '999'"
	If WmsX312118("D13","D13_USACAL")
		cQuery += " AND D13B.D13_USACAL <> '2'"
	EndIf
	cQuery +=    " AND D13B.D_E_L_E_T_ = ' '"
	cQuery +=  " GROUP BY D13B.D13_LOCAL,"
	cQuery +=           " D13B.D13_ENDER,"
	cQuery +=           " D13B.D13_PRDORI,"
	cQuery +=           " D13B.D13_PRODUT,"
	cQuery +=           " D13B.D13_LOTECT,"
	cQuery +=           " D13B.D13_NUMLOT,"
	cQuery +=           " D13B.D13_NUMSER,"
	cQuery +=           " D13B.D13_IDUNIT"
	cQuery +=  " ORDER BY LOCAL,"
	cQuery +=           " ENDER,"
	cQuery +=           " PRDORI,"
	cQuery +=           " PRODUT,"
	cQuery +=           " LOTECT,"
	cQuery +=           " NUMLOT,"
	cQuery +=           " NUMSER,"
	cQuery +=           " IDUNIT,"
	cQuery +=           " NIVEL"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	Do While (cAliasQry)->(!Eof())

		nPos := aScan(aSldPeriod,{ |x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8] == (cAliasQry)->(LOCAL+ENDER+PRDORI+PRODUT+LOTECT+NUMLOT+NUMSER+IDUNIT) })
		If nPos == 0
			(cAliasQry)->( aAdd(aSldPeriod,{LOCAL,ENDER,PRDORI,PRODUT,LOTECT,NUMLOT,NUMSER,IDUNIT,SALDO,SALDO2}) )
		Else
			If (cAliasQry)->NIVEL == "000" // Considera o saldo do fechamento anterior
				aSldPeriod[nPos][9] := (cAliasQry)->SALDO
				aSldPeriod[nPos][10] := (cAliasQry)->SALDO2

			ElseIf (cAliasQry)->NIVEL == "499" // Adiciona o saldo das movimentações de entrada
				aSldPeriod[nPos][9] += (cAliasQry)->SALDO
				aSldPeriod[nPos][10] += (cAliasQry)->SALDO2

			ElseIf (cAliasQry)->NIVEL == "999" // Subtrai o saldo das movimentações de saída
				aSldPeriod[nPos][9] -= (cAliasQry)->SALDO
				aSldPeriod[nPos][10] -= (cAliasQry)->SALDO2
			EndIf
		EndIf

		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
Return aSldPeriod
