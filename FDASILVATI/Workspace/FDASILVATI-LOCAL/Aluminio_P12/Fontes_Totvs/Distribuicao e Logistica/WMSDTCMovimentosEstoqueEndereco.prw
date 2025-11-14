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
	// Data
	DATA oMovimento
	DATA oOrdServ
	DATA oMovServic
	DATA oMovTarefa
	DATA oMovPrdLot
	DATA oMovEndOri
	DATA oMovEndDes
	DATA oEndereco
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
	// Controle dados anteriores
	DATA cIdDCFAnt
	DATA cIdMovAnt
	DATA cIdOperAnt	
	// Method	
	METHOD New() CONSTRUCTOR
	METHOD GoToD13(nRecno)	
	METHOD LoadData(nIndex)
	METHOD AssignD12(oMovimento)
	METHOD SetIdDCF(cIdDCF)
	METHOD SetIdMovto(cIdMovto)
	METHOD SetIdOpera(cIdOpera)
	METHOD SetQtdEst(nQtdEst)
	METHOD SetDtEsto(dDtEsto)
	METHOD SetHrEsto(cHrEsto)
	METHOD SetTipMov(cTipoMovto)
	METHOD SetFechto(lFechto)
	METHOD GetIdDCF()
	METHOD GetIdMovto()
	METHOD GetIdOpera()
	METHOD GetQtdEst()
	METHOD GetQtdEs2()
	METHOD GetDtEsto()
	METHOD GetHrEsto()
	METHOD GetTipMov()
	METHOD GetRecno()	
	METHOD GetErro()
	METHOD MovEstEnter()
	METHOD MovEstExit()
	METHOD UpdMovEst()
	METHOD EnterMovEst()
	METHOD ExitMovEst()
	METHOD RecordD13()
	METHOD UpdateD13()
	METHOD DelMovEst()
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
METHOD New() CLASS WMSDTCMovimentosEstoqueEndereco
	Self:oMovimento := WMSDTCMovimentosServicoArmazem():New()
	Self:oOrdServ   := Self:oMovimento:oOrdServ
	Self:oMovServic := Self:oMovimento:oMovServic
	Self:oMovTarefa := Self:oMovimento:oMovTarefa
	Self:oMovPrdLot := Self:oMovimento:oMovPrdLot
	Self:oMovEndOri := Self:oMovimento:oMovEndOri
	Self:oMovEndDes := Self:oMovimento:oMovEndDes	
	Self:oEndereco  := WMSDTCEndereco():New()
	Self:cIdDCFAnt  := PadR("",TamSx3("D13_IDDCF")[1])
	Self:cIdMovAnt  := PadR("",TamSx3("D13_IDMOV")[1])
	Self:cIdOperAnt := PadR("",TamSx3("D13_IDOPER")[1])
	Self:cTipoMovto := PadR("",TamSx3("D13_TM")[1])	
	Self:nQtdEst    := 0
	Self:nQtdEs2    := 0
	Self:dDtEsto    := dDataBase
	Self:cHrEsto    := Time()
	Self:nRecno     := 0
	// Saldo inicial
	Self:dUlMes     := GetMv("MV_ULMES")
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
			cQuery +=       " D13.D13_IDDCF,"
			cQuery +=       " D13.D13_IDMOV,"
			cQuery +=       " D13.D13_IDOPER,"
			cQuery +=       " D13.D13_QTDEST,"
			cQuery +=       " D13.D13_QTDES2,"
			cQuery +=       " D13.D13_DTESTO,"
			cQuery +=       " D13.D13_HRESTO,"
			cQuery +=       " D13.D13_TM,"
			cQuery +=       " D13.R_E_C_N_O_ RECNOD13"
			cQuery +=  " FROM "+RetSqlName('D13')+" D13"
			cQuery += " WHERE D13.D13_FILIAL = '"+xFilial("D13")+"'"
			Do Case
				Case nIndex == 0
					cQuery += " AND D13.R_E_C_N_O_ = " + AllTrim(Str(Self:nRecno))			
				Case nIndex == 3 // D13_FILIAL+D13_IDDCF+D13_IDMOV+D13_IDOPER
					cQuery += " AND D13.D13_IDDCF = '" + Self:GetIdDCF() + "'"
					cQuery += " AND D13.D13_IDMOV = '" + Self:GetIdMovto() + "'
					cQuery += " AND D13.D13_IDOPER = '" + Self:GetIdOpera() + "'"
			EndCase
			cQuery +=   " AND D13.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)		
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD13,.F.,.T.)
			TCSetField(cAliasD13,'D13_QTDEST','N',aD13_QTDEST[1],aD13_QTDEST[2])
			TCSetField(cAliasD13,'D13_QTDES2','N',aD13_QTDES2[1],aD13_QTDES2[2])
			TCSetField(cAliasD13,'D13_DTESTO','D')
			If (lRet := (cAliasD13)->(!Eof()))
				// Busca dados Endereco
				Self:oEndereco:SetArmazem((cAliasD13)->D13_LOCAL)
				Self:oEndereco:SetEnder((cAliasD13)->D13_ENDER)
				// Busca dados oMovimento
				Self:oOrdServ:SetIdDCF((cAliasD13)->D13_IDDCF)
				Self:oOrdServ:LoadData()
				//
				Self:oMovimento:SetIdDCF((cAliasD13)->D13_IDDCF)
				Self:oMovimento:SetIdMovto((cAliasD13)->D13_IDMOV)
				Self:oMovimento:SetIdOpera((cAliasD13)->D13_IDOPER)
				Self:oMovimento:LoadData()
				// Busca demais informações
				Self:nQtdEst    := (cAliasD13)->D13_QTDEST
				Self:nQtdEs2    := (cAliasD13)->D13_QTDES2
				Self:dDtEsto    := (cAliasD13)->D13_DTESTO
				Self:cHrEsto    := (cAliasD13)->D13_HRESTO
				Self:cTipoMovto := (cAliasD13)->D13_TM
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
	Self:oMovimento := oMovimento
	Self:oOrdServ   := Self:oMovimento:oOrdServ
	Self:oMovServic := Self:oMovimento:oMovServic
	Self:oMovTarefa := Self:oMovimento:oMovTarefa
	Self:oMovPrdLot := Self:oMovimento:oMovPrdLot
	Self:oMovEndOri := Self:oMovimento:oMovEndOri
	Self:oMovEndDes := Self:oMovimento:oMovEndDes
Return
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetIdDCF(cIdDCF) CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:oMovimento:SetIdDCF(cIdDCF)

METHOD SetIdMovto(cIdMovto) CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:oMovimento:SetIdMovto(cIdMovto)

METHOD SetIdOpera(cIdOpera) CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:oMovimento:SetIdOpera(cIdOpera)

METHOD SetQtdEst(nQtdEst) CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:nQtdEst := nQtdEst

METHOD SetDtEsto(dDtEsto) CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:dDtEsto := dDtEsto

METHOD SetHrEsto(cHrEsto) CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:cHrEsto := cHrEsto

METHOD SetTipMov(cTipoMovto) CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:cTipoMovto := cTipoMovto

METHOD SetUlMes(dUlMes) CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:dUlMes := dUlMes

METHOD SetFechto(lFechto) CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:lFechto := lFechto
 
METHOD SetDatFech(dDataFech) CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:dDataFech := dDataFech
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetIdDCF() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:oMovimento:GetIdDCF()

METHOD GetIdMovto() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:oMovimento:GetIdMovto()

METHOD GetIdOpera() CLASS WMSDTCMovimentosEstoqueEndereco
Return Self:oMovimento:GetIdOpera()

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
METHOD UpdMovEst() CLASS WMSDTCMovimentosEstoqueEndereco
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
METHOD MovEstEnter() CLASS WMSDTCMovimentosEstoqueEndereco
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
METHOD MovEstExit() CLASS WMSDTCMovimentosEstoqueEndereco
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
METHOD EnterMovEst() CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cTipoMovto := "499"
	Self:oEndereco:SetArmazem(Self:oMovEndDes:GetArmazem())
	Self:oEndereco:SetEnder(Self:oMovEndDes:GetEnder())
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
METHOD ExitMovEst() CLASS WMSDTCMovimentosEstoqueEndereco
	Self:cTipoMovto := "999"
	Self:oEndereco:SetArmazem(Self:oMovEndOri:GetArmazem())
	Self:oEndereco:SetEnder(Self:oMovEndOri:GetEnder())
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
	Self:nQtdEs2 := ConvUm(Self:oMovPrdLot:GetProduto(),Self:nQtdEst,0,2)
		
	RecLock("D13",.T.)
	D13->D13_FILIAL := xFilial("D13")
	D13->D13_LOCAL  := Self:oEndereco:GetArmazem()
	D13->D13_ENDER  := Self:oEndereco:GetEnder()
	D13->D13_PRDORI := Self:oMovPrdLot:GetPrdOri()
	D13->D13_PRODUT := Self:oMovPrdLot:GetProduto()
	D13->D13_LOTECT := Self:oMovPrdLot:GetLoteCtl()
	D13->D13_NUMLOT := Self:oMovPrdLot:GetNumLote()
	D13->D13_NUMSER := Self:oMovPrdLot:GetNumSer()
	D13->D13_DOC    := Self:oOrdServ:GetDocto()
	D13->D13_SDOC   := Self:oOrdServ:GetSerie()
	D13->D13_CLIFOR := Self:oOrdServ:GetCliFor()
	D13->D13_LOJA   := Self:oOrdServ:GetLoja()
	D13->D13_TM     := Self:cTipoMovto
	D13->D13_QTDEST := Self:nQtdEst
	D13->D13_QTDES2 := Self:nQtdEs2
	D13->D13_DTESTO := Self:dDtEsto
	D13->D13_HRESTO := Self:cHrEsto
	D13->D13_ORIGEM := Self:oOrdServ:GetOrigem()
	D13->D13_IDDCF  := Self:oMovimento:GetIdDCF()
	D13->D13_IDMOV  := Self:oMovimento:GetIdMovto()
	D13->D13_IDOPER := Self:oMovimento:GetIdOpera()
	D13->D13_NUMSEQ := Self:oOrdServ:GetNumSeq()
	D13->D13_SERIE  := Self:oOrdServ:GetSerie()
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
Local lRet         := .T.
Local Self:nQtdEs2 := ConvUm(Self:oMovPrdLot:GetProduto(),Self:nQtdEst,0,2)
Local aAreaD13     := D13->(GetArea())
	// Grava dados
	Self:nQtdEs2 := ConvUm(Self:oMovPrdLot:GetProduto(),Self:nQtdEst,0,2)
	// Garante que a D12 está posicionada
	D13->(dbGoTo(Self:GetRecno()))
			
	RecLock("D13",.F.)
	D13->D13_FILIAL := xFilial("D13")
	D13->D13_LOCAL  := Self:oEndereco:GetArmazem()
	D13->D13_ENDER  := Self:oEndereco:GetEnder()
	D13->D13_PRDORI := Self:oMovPrdLot:GetPrdOri()
	D13->D13_PRODUT := Self:oMovPrdLot:GetProduto()
	D13->D13_LOTECT := Self:oMovPrdLot:GetLoteCtl()
	D13->D13_NUMLOT := Self:oMovPrdLot:GetNumLote()
	D13->D13_NUMSER := Self:oMovPrdLot:GetNumSer()
	D13->D13_DOC    := Self:oOrdServ:GetDocto()
	D13->D13_SDOC   := Self:oOrdServ:GetSerie()
	D13->D13_CLIFOR := Self:oOrdServ:GetCliFor()
	D13->D13_LOJA   := Self:oOrdServ:GetLoja()
	D13->D13_TM     := Self:cTipoMovto
	D13->D13_QTDEST := Self:nQtdEst
	D13->D13_QTDES2 := Self:nQtdEs2
	D13->D13_DTESTO := Self:dDtEsto
	D13->D13_HRESTO := Self:cHrEsto
	D13->D13_ORIGEM := Self:oOrdServ:GetOrigem()
	D13->D13_IDDCF  := Self:oMovimento:GetIdDCF()
	D13->D13_IDMOV  := Self:oMovimento:GetIdMovto()
	D13->D13_IDOPER := Self:oMovimento:GetIdOpera()
	D13->D13_NUMSEQ := Self:oOrdServ:GetNumSeq()
	D13->D13_SERIE  := Self:oOrdServ:GetSerie()
	D13->(MsUnlock())
	RestArea(aAreaD13)
Return lRet
//------------------------------------------------
/*/{Protheus.doc} DelMovEst
Deleta uma movimentação
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//------------------------------------------------
METHOD DelMovEst() CLASS WMSDTCMovimentosEstoqueEndereco
Local lRet      := .T.
Local cQuery    := ""
Local aAreaD13  := GetArea()
Local cAliasD13 := GetNextAlias()

	cQuery := "SELECT D13.R_E_C_N_O_ RECNOD13"
	cQuery +=  " FROM "+RetSqlName('D13')+" D13"
	cQuery += " WHERE D13.D13_FILIAL = '"+xFilial('D13')+"'"
	cQuery +=   " AND D13.D13_IDDCF = '"+Self:oOrdServ:GetIdDCF()+"'"
	cQuery +=   " AND D13.D13_IDMOV = '"+Self:oMovimento:GetIdMovto()+"'"
	cQuery +=   " AND D13.D13_IDOPER = '"+Self:oMovimento:GetIdOpera()+"'"
	cQuery +=   " AND D13.D13_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	cQuery +=   " AND D13.D13_LOTECT = '"+Self:oMovPrdLot:GetLoteCtl()+"'"
	cQuery +=   " AND D13.D13_NUMLOT = '"+Self:oMovPrdLot:GetNumLote()+"'"
	cQuery +=   " AND D13.D13_NUMSER = '"+Self:oMovPrdLot:GetNumSer()+"'"
	cQuery +=   " AND D13.D13_LOCAL = '"+Self:oEndereco:GetArmazem()+"'"
	cQuery +=   " AND D13.D13_ENDER = '"+Self:oEndereco:GetEnder()+"'"
	cQuery +=   " AND D13.D13_ORIGEM = '"+Self:oOrdServ:GetOrigem()+"'"	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD13,.F.,.T.)
	While (cAliasD13)->(!Eof())
		D13->(dbGoTo((cAliasD13)->RECNOD13))
		RecLock('D13', .F.)
		D13->(dbDelete())
		D13->( MsUnlock())
		(cAliasD13)->(dbSkip())
	EndDo	
	(cAliasD13)->(dbCloseArea())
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
Local aSldIni := Self:SldPeriod()

	Begin Transaction
		D15->(dbSetOrder(1)) // D15_FILIAL+D15_LOCAL+D15_ENDER+D15_PRDORI+D15_PRODUT+D15_LOTECT+D15_NUMLOT+D15_NUMSER+DTOS(D15_DATA)
		For nI := 1 To Len(aSldIni)
			If !D15->(dbSeek( xFilial("D15")+aSldIni[nI][1]+aSldIni[nI][2]+aSldIni[nI][3]+aSldIni[nI][4]+aSldIni[nI][5]+aSldIni[nI][6]+aSldIni[nI][7]+DTOS(Self:dDataFech)))
				RecLock("D15",.T.)
				D15->D15_FILIAL := xFilial("D15")
				D15->D15_LOCAL  := aSldIni[nI][1] // Armazém
				D15->D15_ENDER  := aSldIni[nI][2] // Endereço
				D15->D15_PRDORI := aSldIni[nI][3] // Produto Origem
				D15->D15_PRODUT := aSldIni[nI][4] // Produto
				D15->D15_LOTECT := aSldIni[nI][5] // Lote
				D15->D15_NUMLOT := aSldIni[nI][6] // Sub-Lote
				D15->D15_NUMSER := aSldIni[nI][7] // Número de Série
				D15->D15_QINI   := aSldIni[nI][8] // Saldo
				D15->D15_QISEGU := aSldIni[nI][9] // Saldo 2 UM -- ConvUm(aSldIni[nI][4], aSldIni[nI][8], 0, 2)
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
	cQuery +=        " D15.D15_QINI SALDO,"
	cQuery +=        " D15.D15_QISEGU SALDO2"
	cQuery +=   " FROM "+RetSqlName("D15")+" D15"
	cQuery +=  " WHERE D15.D15_FILIAL = '"+xFilial("D15")+"'"
	cQuery +=    " AND D15.D15_DATA = '"+DTOS(Self:dUlMes)+"'"
	// Verifica se Armazem informado
	If !Empty(Self:oMovPrdLot:GetArmazem())
		cQuery += " AND D15.D15_LOCAL = '"+Self:oMovPrdLot:GetArmazem()+"'"
	EndIf	
	// Verifica se produto origem informado
	If !Empty(Self:oMovPrdLot:GetPrdOri())
		cQuery += " AND D15.D15_PRDORI = '"+Self:oMovPrdLot:GetPrdOri()+"'"
	EndIf	
	// Verifica se produto informado
	If !Empty(Self:oMovPrdLot:GetProduto())
		cQuery += " AND D15.D15_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	EndIf	
	// Verifica se lote informado
	If !Empty(Self:oMovPrdLot:GetLoteCtl())
		cQuery += " AND D15.D15_LOTECT = '"+Self:oMovPrdLot:GetLoteCtl()+"'"
	EndIf	
	// Verifica se sub-lote informado
	If !Empty(Self:oMovPrdLot:GetNumLote())
		cQuery += " AND D15.D15_NUMLOT = '"+Self:oMovPrdLot:GetNumLote()+"'"
	EndIf	
	// Verifica se numero de serie informado
	If !Empty(Self:oMovPrdLot:GetNumSer())
		cQuery += " AND D15.D15_NUMSER = '"+Self:oMovPrdLot:GetNumSer()+"'"
	EndIf
	// Verifica se endereço informado
	If !Empty(Self:oEndereco:GetEnder())
		cQuery += " AND D15.D15_ENDER = '"+Self:oEndereco:GetEnder()+"'"
	EndIf
	cQuery +=    " AND D15.D_E_L_E_T_ = ' '"
	cQuery +=  " UNION ALL"
	// Saldo das entradas
	cQuery += " SELECT '499' NIVEL,"
	cQuery +=        " D13A.D13_LOCAL,"
	cQuery +=        " D13A.D13_ENDER,"
	cQuery +=        " D13A.D13_PRDORI,"
	cQuery +=        " D13A.D13_PRODUT,"
	cQuery +=        " D13A.D13_LOTECT,"
	cQuery +=        " D13A.D13_NUMLOT,"
	cQuery +=        " D13A.D13_NUMSER,"
	cQuery +=        " SUM(D13A.D13_QTDEST) SALDO,"
	cQuery +=        " SUM(D13A.D13_QTDES2) SALDO2"
	cQuery +=   " FROM "+RetSqlName("D13")+" D13A"
	cQuery +=  " WHERE D13A.D13_FILIAL = '"+xFilial("D13")+"'"
	cQuery +=    " AND D13A.D_E_L_E_T_ = ' '"
	cQuery +=    " AND D13A.D13_TM = '499'"
	If Self:lFechto
		cQuery +=    " AND D13A.D13_DTESTO > '"+DTOS(Self:dUlMes)+"'"
		cQuery +=    " AND D13A.D13_DTESTO <= '"+DTOS(Self:dDataFech)+"'"
	Else
		cQuery +=    " AND D13A.D13_DTESTO = '"+DTOS(Self:dUlMes)+"'"
	EndIf
	// Verifica se Armazem informado
	If !Empty(Self:oMovPrdLot:GetArmazem())
		cQuery += " AND D13A.D13_LOCAL = '"+Self:oMovPrdLot:GetArmazem()+"'"
	EndIf	
	// Verifica se produto origem informado
	If !Empty(Self:oMovPrdLot:GetPrdOri())
		cQuery += " AND D13A.D13_PRDORI = '"+Self:oMovPrdLot:GetPrdOri()+"'"
	EndIf		
	// Verifica se produto informado
	If !Empty(Self:oMovPrdLot:GetProduto())
		cQuery += " AND D13A.D13_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	EndIf	
	// Verifica se lote informado
	If !Empty(Self:oMovPrdLot:GetLoteCtl())
		cQuery += " AND D13A.D13_LOTECT = '"+Self:oMovPrdLot:GetLoteCtl()+"'"
	EndIf	
	// Verifica se sub-lote informado
	If !Empty(Self:oMovPrdLot:GetNumLote())
		cQuery += " AND D13A.D13_NUMLOT = '"+Self:oMovPrdLot:GetNumLote()+"'"
	EndIf	
	// Verifica se numero de serie informado
	If !Empty(Self:oMovPrdLot:GetNumSer())
		cQuery += " AND D13A.D13_NUMSER = '"+Self:oMovPrdLot:GetNumSer()+"'"
	EndIf
	// Verifica se endereço informado
	If !Empty(Self:oEndereco:GetEnder())
		cQuery += " AND D13A.D13_ENDER = '"+Self:oEndereco:GetEnder()+"'"
	EndIf
	cQuery +=  " GROUP BY D13A.D13_LOCAL,"
	cQuery +=           " D13A.D13_ENDER,"
	cQuery +=           " D13A.D13_PRDORI,"
	cQuery +=           " D13A.D13_PRODUT,"
	cQuery +=           " D13A.D13_LOTECT,"
	cQuery +=           " D13A.D13_NUMLOT,"
	cQuery +=           " D13A.D13_NUMSER"
	cQuery +=  " UNION ALL"
	// Saldo das saídas
	cQuery += " SELECT '999' AS NIVEL,"
	cQuery +=        " D13B.D13_LOCAL,"
	cQuery +=        " D13B.D13_ENDER,"
	cQuery +=        " D13B.D13_PRDORI,"
	cQuery +=        " D13B.D13_PRODUT,"
	cQuery +=        " D13B.D13_LOTECT,"
	cQuery +=        " D13B.D13_NUMLOT,"
	cQuery +=        " D13B.D13_NUMSER,"
	cQuery +=        " SUM(D13B.D13_QTDEST) SALDO,"
	cQuery +=        " SUM(D13B.D13_QTDES2) SALDO2"
	cQuery +=   " FROM "+RetSqlName("D13")+" D13B"
	cQuery +=  " WHERE D13B.D13_FILIAL = '"+xFilial("D13")+"'"
	cQuery +=    " AND D13B.D_E_L_E_T_ = ' '"
	cQuery +=    " AND D13B.D13_TM = '999'"
	If Self:lFechto
		cQuery +=    " AND D13B.D13_DTESTO > '"+DTOS(Self:dUlMes)+"'"
		cQuery +=    " AND D13B.D13_DTESTO <= '"+DTOS(Self:dDataFech)+"'"
	Else
		cQuery +=    " AND D13B.D13_DTESTO = '"+DTOS(Self:dUlMes)+"'"
	EndIf
	// Verifica se Armazem informado
	If !Empty(Self:oMovPrdLot:GetArmazem())
		cQuery += " AND D13B.D13_LOCAL = '"+Self:oMovPrdLot:GetArmazem()+"'"
	EndIf	
	// Verifica se produto origem informado
	If !Empty(Self:oMovPrdLot:GetPrdOri())
		cQuery += " AND D13B.D13_PRDORI = '"+Self:oMovPrdLot:GetPrdOri()+"'"
	EndIf			
	// Verifica se produto informado
	If !Empty(Self:oMovPrdLot:GetProduto())
		cQuery += " AND D13B.D13_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	EndIf	
	// Verifica se lote informado
	If !Empty(Self:oMovPrdLot:GetLoteCtl())
		cQuery += " AND D13B.D13_LOTECT = '"+Self:oMovPrdLot:GetLoteCtl()+"'"
	EndIf	
	// Verifica se sub-lote informado
	If !Empty(Self:oMovPrdLot:GetNumLote())
		cQuery += " AND D13B.D13_NUMLOT = '"+Self:oMovPrdLot:GetNumLote()+"'"
	EndIf	
	// Verifica se numero de serie informado
	If !Empty(Self:oMovPrdLot:GetNumSer())
		cQuery += " AND D13B.D13_NUMSER = '"+Self:oMovPrdLot:GetNumSer()+"'"
	EndIf
	// Verifica se endereço informado
	If !Empty(Self:oEndereco:GetEnder())
		cQuery += " AND D13B.D13_ENDER = '"+Self:oEndereco:GetEnder()+"'"
	EndIf
	cQuery +=  " GROUP BY D13B.D13_LOCAL,"
	cQuery +=           " D13B.D13_ENDER,"
	cQuery +=           " D13B.D13_PRDORI,"
	cQuery +=           " D13B.D13_PRODUT,"
	cQuery +=           " D13B.D13_LOTECT,"
	cQuery +=           " D13B.D13_NUMLOT,"
	cQuery +=           " D13B.D13_NUMSER"
	cQuery +=  " ORDER BY LOCAL,"
	cQuery +=           " ENDER,"
	cQuery +=           " PRDORI,"
	cQuery +=           " PRODUT,"
	cQuery +=           " LOTECT,"
	cQuery +=           " NUMLOT,"
	cQuery +=           " NUMSER,"
	cQuery +=           " NIVEL"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	Do While (cAliasQry)->(!Eof())
		
		nPos := aScan(aSldPeriod,{ |x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7] == (cAliasQry)->(LOCAL+ENDER+PRDORI+PRODUT+LOTECT+NUMLOT+NUMSER) })
		If nPos == 0
			(cAliasQry)->( aAdd(aSldPeriod,{LOCAL,ENDER,PRDORI,PRODUT,LOTECT,NUMLOT,NUMSER,SALDO,SALDO2}) )
		Else
			If (cAliasQry)->NIVEL == "000" // Considera o saldo do fechamento anterior
				aSldPeriod[nPos][8] := (cAliasQry)->SALDO
				aSldPeriod[nPos][9] := (cAliasQry)->SALDO2
				
			ElseIf (cAliasQry)->NIVEL == "499" // Adiciona o saldo das movimentações de entrada
				aSldPeriod[nPos][8] += (cAliasQry)->SALDO
				aSldPeriod[nPos][9] += (cAliasQry)->SALDO2
				
			ElseIf (cAliasQry)->NIVEL == "999" // Subtrai o saldo das movimentações de saída
				aSldPeriod[nPos][8] -= (cAliasQry)->SALDO
				aSldPeriod[nPos][9] -= (cAliasQry)->SALDO2
			EndIf
		EndIf
		
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
Return aSldPeriod
