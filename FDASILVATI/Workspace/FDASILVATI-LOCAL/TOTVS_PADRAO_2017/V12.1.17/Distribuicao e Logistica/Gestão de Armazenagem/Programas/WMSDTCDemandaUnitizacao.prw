#Include "Totvs.ch"
#Include "WMSDTCDemandaUnitizacao.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0053
Função para permitir que a classe seja visualizada
no inspetor de objetos
@author Squad WMS
@since 20/03/2017
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0053()
Return Nil
//----------------------------------------
/*/{Protheus.doc} WMSDTCDemandaUnitizacao
Classe demanda de unitização
@author Squad WMS
@since 20/03/2017
@version 1.0
/*/
//----------------------------------------
CLASS WMSDTCDemandaUnitizacao FROM LongClassName
	// Data
	DATA oProdLote
	DATA oDmdEndOri
	DATA oDmdEndDes
	DATA oServico
	DATA dData
	DATA cOrigem
	DATA cDocumento
	DATA cSerie
	DATA cCliFor
	DATA cLoja
	DATA cProduto
	DATA cPrdOri
	DATA cLoteCtl
	DATA cNumLote
	DATA cStatus
	DATA cNumSeq
	DATA cLocal
	DATA cEnder
	DATA cIdD0Q
	DATA cErro
	DATA nQuant
	DATA nQtdUni
	DATA nRecno
	DATA nIndex
	DATA lGeraSaldo
	DATA aWmsAviso AS array
	// Setters e Getters
	METHOD New() CONSTRUCTOR
	METHOD SetServico(cServico)
	METHOD SetData(dData)
	METHOD SetOrigem(cOrigem)
	METHOD SetDocto(cDocumento)
	METHOD SetSerie(cSerie)
	METHOD SetCliFor(cCliFor)
	METHOD SetLoja(cLoja)
	METHOD SetProduto(cProduto)
	METHOD SetPrdOri(cPrdOri)
	METHOD SetLoteCtl(cLoteCtl)
	METHOD SetNumLote(cNumLote)
	METHOD SetStatus(cStatus)
	METHOD SetNumSeq(cNumSeq)
	METHOD SetLocal(cLocal)
	METHOD SetEnder(cEnder)
	METHOD SetIdD0Q(cIdD0Q)
	METHOD SetQuant(nQuant)
	METHOD SetQtdUni(nQtdUni)
	METHOD SetGeraSld(lGeraSaldo)
	METHOD GetServico()
	METHOD GetData()
	METHOD GetOrigem()
	METHOD GetDocto()
	METHOD GetSerie()
	METHOD GetCliFor()
	METHOD GetLoja()
	METHOD GetProduto()
	METHOD GetPrdOri()
	METHOD GetLoteCtl()
	METHOD GetNumLote()
	METHOD GetStatus()
	METHOD GetNumSeq()
	METHOD GetLocal()
	METHOD GetEnder()
	METHOD GetIdD0Q()
	METHOD GetQuant()
	METHOD GetQtdUni()
	METHOD GetGeraSld()
	METHOD GetRecno()
	METHOD GetErro()
	//Demais Métodos
	METHOD LoadData(nIndex)
	METHOD RecordD0Q()
	METHOD ReverseMO(nQtdEst)
	METHOD GoToD0Q(nRecno)
	METHOD MakeArmaz()
	METHOD MakeOutput()
	METHOD MakeInput()
	METHOD ShowWarnig()
	METHOD UpdateD0Q()
	METHOD UpdIntegra()
	METHOD UndoIntegr()
	METHOD UndoMntDes()
	METHOD UndoConv()
	METHOD UndoMovSD3()
	METHOD ReverseMA()
	METHOD ExcludeD0Q()
	METHOD SaiMovEst()
	METHOD Destroy()
ENDCLASS
//----------------------------------------
/*/{Protheus.doc} New
Método construtor
@author Squad WMS
@since 20/03/2017
@version 1.0
/*/
//----------------------------------------
METHOD New() CLASS WMSDTCDemandaUnitizacao
	Self:oProdLote  := WMSDTCProdutoLote():New()
	Self:oDmdEndOri := WMSDTCEndereco():New()
	Self:oDmdEndDes := WMSDTCEndereco():New()
	Self:oServico   := WMSDTCServicoTarefa():New()
	//Atribui demais campos
	Self:dData      := dDataBase
	Self:cOrigem    := Padr("", TamSX3("D0Q_ORIGEM")[1])
	Self:cDocumento := Padr("", TamSX3("D0Q_DOCTO")[1])
	Self:cSerie     := Padr("", TamSX3("D0Q_SERIE")[1])
	Self:cCliFor    := Padr("", TamSX3("D0Q_CLIFOR")[1])
	Self:cLoja      := Padr("", TamSX3("D0Q_LOJA")[1])
	Self:cProduto   := Padr("", TamSX3("D0Q_CODPRO")[1])
	Self:cPrdOri    := Padr("", TamSX3("D0Q_PRDORI")[1])
	Self:cLoteCtl   := Padr("", TamSX3("D0Q_LOTECT")[1])
	Self:cNumLote   := Padr("", TamSX3("D0Q_NUMLOT")[1])
	Self:cStatus    := Padr("", TamSX3("D0Q_STATUS")[1])
	Self:cNumSeq    := Padr("", TamSX3("D0Q_NUMSEQ")[1])
	Self:cLocal     := Padr("", TamSX3("D0Q_LOCAL")[1])
	Self:cEnder     := Padr("", TamSX3("D0Q_ENDER")[1])
	Self:cIdD0Q     := Padr("", TamSX3("D0Q_ID")[1])
	Self:cErro      := ""
	Self:nQuant     := 0
	Self:nQtdUni    := 0
	Self:nRecno     := 0
	Self:lGeraSaldo := .T.
	Self:aWmsAviso  := {}
Return

METHOD Destroy() CLASS WMSDTCDemandaUnitizacao
	FreeObj(Self)
Return Nil
//----------------------------------------
/*/{Protheus.doc} GoToD0Q
Posicionamento para atualização das propriedades
@author Squad WMS
@since 20/03/2017
@version 1.0
@param nRecno, numérico, (Descrição do parâmetro)
/*/
//----------------------------------------
METHOD GoToD0Q(nRecno) CLASS WMSDTCDemandaUnitizacao
	Self:nRecno := nRecno
Return Self:LoadData(0)
//----------------------------------------
/*/{Protheus.doc} LoadData
Carregamento dos dados D0Q
@author Squad WMS
@since 21/03/2017
@version 1.0
@param nIndex, numérico, (Descrição do parâmetro)
/*/
//----------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCDemandaUnitizacao
Local lRet        := .T.
Local cQuery      := ""
Local cAliasD0Q   := ""
Local aAreaD0Q    := D0Q->(GetArea())
Local aD0Q_QUANT  := TamSx3("D0Q_QUANT")
Local aD0Q_QTDUNI := TamSx3("D0Q_QTDUNI")

	Default nIndex := 3
	Do Case
		Case nIndex == 0 // R_E_C_N_O_
			If Empty(Self:nRecno)
				lRet := .F.
			EndIf
		Case nIndex == 1 // D0Q_FILIAL+D0Q_SERVIC+D0Q_DOCTO+D0Q_SERIE+D0Q_CLIFOR+D0Q_LOJA+D0Q_CODPRO
			If (Empty(Self:oServico:GetServico()) .Or. Empty(Self:cDocumento))
				lRet := .F.
			EndIf
		Case nIndex == 2 // D0Q_FILIAL+D0Q_SERVIC+D0Q_CODPRO+D0Q_DOCTO+D0Q_SERIE+D0Q_CLIFOR+D0Q_LOJA
			If (Empty(Self:oServico:GetServico()) .Or. Empty(Self:oProdLote:GetProduto()) .Or. Empty(Self:cDocumento))
				lRet := .F.
			EndIf
		Case nIndex == 3 // D0Q_FILIAL+D0Q_ID
			If Empty(Self:cIdD0Q)
				lRet := .F.
			EndIf
		Otherwise
		lRet := .F.
	EndCase
	If !lRet
		Self:cErro := STR0001 // Dados para busca não foram informados!
	Else
		cQuery := " SELECT D0Q.D0Q_SERVIC,"
		cQuery +=        " D0Q.D0Q_DATA,"
		cQuery +=        " D0Q.D0Q_ORIGEM,"
		cQuery +=        " D0Q.D0Q_DOCTO,"
		cQuery +=        " D0Q.D0Q_SERIE,"
		cQuery +=        " D0Q.D0Q_CLIFOR,"
		cQuery +=        " D0Q.D0Q_LOJA,"
		cQuery +=        " D0Q.D0Q_CODPRO,"
		cQuery +=        " D0Q.D0Q_LOTECT,"
		cQuery +=        " D0Q.D0Q_NUMLOT,"
		cQuery +=        " D0Q.D0Q_STATUS,"
		cQuery +=        " D0Q.D0Q_QUANT,"
		cQuery +=        " D0Q.D0Q_QTDUNI,"
		cQuery +=        " D0Q.D0Q_PRDORI,"
		cQuery +=        " D0Q.D0Q_NUMSEQ,"
		cQuery +=        " D0Q.D0Q_LOCAL,"
		cQuery +=        " D0Q.D0Q_ENDER,"
		cQuery +=        " D0Q.D0Q_ID,"
		cQuery +=        " D0Q.R_E_C_N_O_ RECNOD0Q"
		cQuery +=   " FROM "+RetSqlName('D0Q')+ " D0Q"
		cQuery +=  " WHERE D0Q.D0Q_FILIAL = '"+xFilial('D0Q')+"'"
		Do Case
			Case nIndex == 0 // R_E_C_N_O_
				cQuery += " AND D0Q.R_E_C_N_O_ = " + AllTrim(Str(Self:nRecno))
			Case nIndex == 1 // D0Q_FILIAL+D0Q_SERVIC+D0Q_DOCTO+D0Q_SERIE+D0Q_CLIFOR+D0Q_LOJA+D0Q_CODPRO
				cQuery += " AND D0Q.D0Q_SERVIC = '"+Self:oServico:GetServico()+"'"
				cQuery += " AND D0Q.D0Q_DOCTO  = '"+Self:cDocumento+"'"
				If !Empty(Self:cSerie)
					cQuery += " AND D0Q.D0Q_SERIE  = '"+Self:cSerie+"'"
				EndIf
				If !Empty(Self:cCliFor)
					cQuery += " AND D0Q.D0Q_CLIFOR = '"+Self:cCliFor+"'"
				EndIf
				If !Empty(Self:cLoja)
					cQuery += " AND D0Q.D0Q_LOJA   = '"+Self:cLoja+"'"
				EndIf
				If !Empty(Self:cProduto)
					cQuery += " AND D0Q.D0Q_CODPRO = '"+Self:cProduto+"'"
				EndIf
				If !Empty(Self:cNumSeq)
					cQuery += " AND D0Q.D0Q_NUMSEQ = '"+Self:cNumSeq+"'"
				EndIf
			Case nIndex == 2 // D0Q_FILIAL+D0Q_SERVIC+D0Q_CODPRO+D0Q_DOCTO+D0Q_SERIE+D0Q_CLIFOR+D0Q_LOJA
				cQuery += " AND D0Q.D0Q_SERVIC = '"+Self:oServico:GetServico()+"'"
				cQuery += " AND D0Q.D0Q_CODPRO = '"+Self:cProduto+"'"
				cQuery += " AND D0Q.D0Q_DOCTO  = '"+Self:cDocumento+"'"
				If !Empty(Self:cSerie)
					cQuery += " AND D0Q.D0Q_SERIE  = '"+Self:cSerie+"'"
				EndIf
				If !Empty(Self:cCliFor)
					cQuery += " AND D0Q.D0Q_CLIFOR = '"+Self:cCliFor+"'"
				EndIf
				If !Empty(Self:cLoja)
					cQuery += " AND D0Q.D0Q_LOJA   = '"+Self:cLoja+"'"
				EndIf
			Case nIndex == 3 // D0Q_FILIAL+D0Q_ID
				cQuery += " AND D0Q.D0Q_ID = '"+Self:cIdD0Q+"'"
		EndCase
		cQuery +=    " AND D0Q.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasD0Q := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0Q,.F.,.T.)
		TCSetField(cAliasD0Q,'D0Q_QUANT','N',aD0Q_QUANT[1],aD0Q_QUANT[2])
		TCSetField(cAliasD0Q,'D0Q_QTDUNI','N',aD0Q_QTDUNI[1],aD0Q_QTDUNI[2])
		TcSetField(cAliasD0Q,'D0Q_DATA','D')

		If (lRet := (cAliasD0Q)->(!Eof()))
			// Busca dados endereco origem
			Self:oDmdEndOri:SetArmazem((cAliasD0Q)->D0Q_LOCAL)
			Self:oDmdEndOri:SetEnder((cAliasD0Q)->D0Q_ENDER)
			Self:oDmdEndOri:LoadData()
			// Busca dados endereco destino
			Self:oDmdEndDes:SetArmazem((cAliasD0Q)->D0Q_LOCAL)
			Self:oDmdEndDes:SetEnder((cAliasD0Q)->D0Q_ENDER)
			Self:oDmdEndDes:LoadData()
			// Busca dados lote/produto
			Self:oProdLote:SetArmazem((cAliasD0Q)->D0Q_LOCAL)
			Self:oProdLote:SetPrdOri((cAliasD0Q)->D0Q_PRDORI)
			Self:oProdLote:SetProduto((cAliasD0Q)->D0Q_CODPRO)
			Self:oProdLote:SetLoteCtl((cAliasD0Q)->D0Q_LOTECT)
			Self:oProdLote:SetNumLote((cAliasD0Q)->D0Q_NUMLOT)
			Self:oProdLote:SetNumSer("")
			Self:oProdLote:LoadData()
			// Atribui dados servico
			Self:oServico:SetServico((cAliasD0Q)->D0Q_SERVIC)
			Self:oServico:LoadData()
			// Atribui dados aos demais campos
			Self:dData     := (cAliasD0Q)->D0Q_DATA
			Self:cOrigem   := (cAliasD0Q)->D0Q_ORIGEM
			Self:cDocumento:= (cAliasD0Q)->D0Q_DOCTO
			Self:cSerie    := (cAliasD0Q)->D0Q_SERIE
			Self:cCliFor   := (cAliasD0Q)->D0Q_CLIFOR
			Self:cLoja     := (cAliasD0Q)->D0Q_LOJA
			Self:cProduto  := (cAliasD0Q)->D0Q_CODPRO
			Self:cLoteCtl  := (cAliasD0Q)->D0Q_LOTECT
			Self:cNumLote  := (cAliasD0Q)->D0Q_NUMLOT
			Self:cStatus   := (cAliasD0Q)->D0Q_STATUS
			Self:nQuant    := (cAliasD0Q)->D0Q_QUANT
			Self:nQtdUni   := (cAliasD0Q)->D0Q_QTDUNI
			Self:cPrdOri   := (cAliasD0Q)->D0Q_PRDORI
			Self:cNumSeq   := (cAliasD0Q)->D0Q_NUMSEQ
			Self:cLocal    := (cAliasD0Q)->D0Q_LOCAL
			Self:cEnder    := (cAliasD0Q)->D0Q_ENDER
			Self:cIdD0Q    := (cAliasD0Q)->D0Q_ID
			Self:nRecno    := (cAliasD0Q)->RECNOD0Q
		Else
			Self:cErro := WmsFmtMsg(STR0002,{{"[VAR01]",AllTrim(Self:cIdD0Q)}})// Demanda de Unitização para o identificador [VAR01] não cadastrado!
		EndIf
		(cAliasD0Q)->(dbCloseArea())
	EndIf
	RestArea(aAreaD0Q)
Return lRet
//----------------------------------------
// Setters
//----------------------------------------,
METHOD SetServico(cServico) CLASS WMSDTCDemandaUnitizacao
	Self:oServico:SetServico(cServico)
Return

METHOD SetData(dData) CLASS WMSDTCDemandaUnitizacao
	Self:dData := PadR(dData, TamSx3("D0Q_DATA")[1])
Return

METHOD SetOrigem(cOrigem) CLASS WMSDTCDemandaUnitizacao
	Self:cOrigem := PadR(cOrigem, TamSx3("D0Q_ORIGEM")[1])
Return

METHOD SetDocto(cDocumento) CLASS WMSDTCDemandaUnitizacao
	Self:cDocumento := PadR(cDocumento, TamSx3("D0Q_DOCTO")[1])
Return

METHOD SetSerie(cSerie) CLASS WMSDTCDemandaUnitizacao
	Self:cSerie := PadR(cSerie, TamSx3("D0Q_SERIE")[1])
Return

METHOD SetCliFor(cCliFor) CLASS WMSDTCDemandaUnitizacao
	Self:cCliFor := PadR(cCliFor, TamSx3("D0Q_CLIFOR")[1])
Return

METHOD SetLoja(cLoja) CLASS WMSDTCDemandaUnitizacao
	Self:cLoja := PadR(cLoja, TamSx3("D0Q_LOJA")[1])
Return

METHOD SetProduto(cProduto) CLASS WMSDTCDemandaUnitizacao
	Self:cProduto := PadR(cProduto, TamSx3("D0Q_CODPRO")[1])
Return

METHOD SetPrdOri(cPrdOri) CLASS WMSDTCDemandaUnitizacao
	Self:cPrdOri := PadR(cPrdOri, TamSx3("D0Q_PRDORI")[1])
Return

METHOD SetLoteCtl(cLoteCtl) CLASS WMSDTCDemandaUnitizacao
	Self:cLoteCtl := PadR(cLoteCtl, TamSx3("D0Q_LOTECT")[1])
Return

METHOD SetNumLote(cNumLote) CLASS WMSDTCDemandaUnitizacao
	Self:cNumLote := PadR(cNumLote, TamSx3("D0Q_NUMLOT")[1])
Return

METHOD SetStatus(cStatus) CLASS WMSDTCDemandaUnitizacao
	Self:cStatus := PadR(cStatus, TamSx3("D0Q_STATUS")[1])
Return

METHOD SetNumSeq(cNumSeq) CLASS WMSDTCDemandaUnitizacao
	Self:cNumSeq := PadR(cNumSeq, TamSx3("D0Q_NUMSEQ")[1])
Return

METHOD SetLocal(cLocal) CLASS WMSDTCDemandaUnitizacao
	Self:cLocal := PadR(cLocal, TamSx3("D0Q_LOCAL")[1])
Return

METHOD SetEnder(cEnder) CLASS WMSDTCDemandaUnitizacao
	Self:cEnder := PadR(cEnder, TamSx3("D0Q_ENDER")[1])
Return

METHOD SetIdD0Q(cIdD0Q) CLASS WMSDTCDemandaUnitizacao
	Self:cIdD0Q := PadR(cIdD0Q, TamSx3("D0Q_ID")[1])
Return

METHOD SetQuant(nQuant) CLASS WMSDTCDemandaUnitizacao
	Self:nQuant := nQuant
Return

METHOD SetQtdUni(nQtdUni) CLASS WMSDTCDemandaUnitizacao
	Self:nQtdUni := nQtdUni
Return

METHOD SetGeraSld(lGeraSaldo) CLASS WMSDTCDemandaUnitizacao
	Self:lGeraSaldo := lGeraSaldo
Return
//----------------------------------------
// Getters
//----------------------------------------
METHOD GetServico() CLASS WMSDTCDemandaUnitizacao
Return Self:oServico:GetServico()

METHOD GetData() CLASS WMSDTCDemandaUnitizacao
Return Self:dData

METHOD GetOrigem() CLASS WMSDTCDemandaUnitizacao
Return Self:cOrigem

METHOD GetDocto() CLASS WMSDTCDemandaUnitizacao
Return Self:cDocumento

METHOD GetSerie() CLASS WMSDTCDemandaUnitizacao
Return Self:cSerie

METHOD GetCliFor() CLASS WMSDTCDemandaUnitizacao
Return Self:cCliFor

METHOD GetLoja() CLASS WMSDTCDemandaUnitizacao
Return Self:cLoja

METHOD GetProduto() CLASS WMSDTCDemandaUnitizacao
Return Self:cProduto

METHOD GetPrdOri() CLASS WMSDTCDemandaUnitizacao
Return Self:cPrdOri

METHOD GetLoteCtl() CLASS WMSDTCDemandaUnitizacao
Return Self:cLoteCtl

METHOD GetNumLote() CLASS WMSDTCDemandaUnitizacao
Return Self:cNumLote

METHOD GetStatus() CLASS WMSDTCDemandaUnitizacao
Return Self:cStatus

METHOD GetNumSeq() CLASS WMSDTCDemandaUnitizacao
Return Self:cNumSeq

METHOD GetLocal() CLASS WMSDTCDemandaUnitizacao
Return Self:cLocal

METHOD GetEnder() CLASS WMSDTCDemandaUnitizacao
Return Self:cEnder

METHOD GetIdD0Q() CLASS WMSDTCDemandaUnitizacao
Return Self:cIdD0Q

METHOD GetQuant() CLASS WMSDTCDemandaUnitizacao
Return Self:nQuant

METHOD GetQtdUni() CLASS WMSDTCDemandaUnitizacao
Return Self:nQtdUni


METHOD GetGeraSld() CLASS WMSDTCDemandaUnitizacao
Return Self:lGeraSaldo

METHOD GetErro() CLASS WMSDTCDemandaUnitizacao
Return Self:cErro

METHOD GetRecno() CLASS WMSDTCDemandaUnitizacao
Return Self:nRecno
//----------------------------------------
/*/{Protheus.doc} RecordD0Q
Grava D0Q
@author Squad WMS
@since 20/03/2017
@version 1.0
/*/
//----------------------------------------
METHOD RecordD0Q() CLASS WMSDTCDemandaUnitizacao
Local lRet     := .T.
Local aAreaD0Q := D0Q->(GetArea())
	Self:cIdD0Q := WMSProxSeq('MV_DOCSEQ','DCF_ID')
	// Verifica se o Armazem está vazio e atribui para os enderecos
	If Empty(Self:oDmdEndOri:GetArmazem())
		Self:oDmdEndOri:SetArmazem(Self:oDmdEndDes:GetArmazem())
	EndIf
	If Empty(Self:oDmdEndDes:GetArmazem())
		Self:oDmdEndDes:SetArmazem(Self:oDmdEndOri:GetArmazem())
	EndIf
	If Empty(Self:dData)
		Self:dData := dDataBase
	EndIf
	If Empty(Self:cStatus)
		Self:cStatus := "1"
	EndIf
	// Grava D0Q
	D0Q->(dbSetOrder(3)) //D0Q_FILIAL+D0Q_ID
	If !D0Q->(dbSeek(xFilial('D00')+Self:cIdD0Q))
		Reclock('D0Q',.T.)
		D0Q->D0Q_FILIAL := xFilial('D0Q')
		D0Q->D0Q_SERVIC := Self:oServico:GetServico()
		D0Q->D0Q_DATA   := Self:dData
		D0Q->D0Q_ORIGEM := Self:cOrigem
		D0Q->D0Q_DOCTO  := Self:cDocumento
		D0Q->D0Q_SERIE  := Self:cSerie
		D0Q->D0Q_CLIFOR := Self:cCliFor
		D0Q->D0Q_LOJA   := Self:cLoja
		D0Q->D0Q_CODPRO := Self:oProdLote:GetProduto()
		D0Q->D0Q_PRDORI := Self:oProdLote:GetPrdOri()
		D0Q->D0Q_LOTECT := Self:oProdLote:GetLoteCtl()
		D0Q->D0Q_NUMLOT := Self:oProdLote:GetNumLote()
		D0Q->D0Q_STATUS := Self:cStatus
		D0Q->D0Q_NUMSEQ := Self:cNumSeq
		D0Q->D0Q_LOCAL  := Self:oDmdEndOri:GetArmazem()
		D0Q->D0Q_ENDER  := Self:oDmdEndOri:GetEnder()
		D0Q->D0Q_ID     := Self:cIdD0Q
		D0Q->D0Q_QUANT  := Self:nQuant
		D0Q->D0Q_QTDUNI := Self:nQtdUni
		D0Q->(MsUnlock())
		//Grava Recno
		Self:nRecno := D0Q->(Recno())
	Else
		lRet := .F.
		Self:cErro := STR0003 // Chave duplicada!
	EndIf
	RestArea(aAreaD0Q)
Return lRet
//----------------------------------------
/*/{Protheus.doc} UpdateD0Q
Atualização dos dados D0Q
@author Squad WMS
@since 20/03/2017
@version 1.0
/*/
//----------------------------------------
METHOD UpdateD0Q() CLASS WMSDTCDemandaUnitizacao
Local lRet     := .T.
Local aAreaD0Q := D0Q->(GetArea())
	If !Empty(Self:GetRecno())
		D0Q->(dbGoto(Self:GetRecno()))
		Reclock('D0Q',.F.)
		D0Q->D0Q_SERVIC := Self:oServico:GetServico()
		D0Q->D0Q_DATA   := Self:dData
		D0Q->D0Q_ORIGEM := Self:cOrigem
		D0Q->D0Q_DOCTO  := Self:cDocumento
		D0Q->D0Q_SERIE  := Self:cSerie
		D0Q->D0Q_CLIFOR := Self:cCliFor
		D0Q->D0Q_LOJA   := Self:cLoja
		D0Q->D0Q_CODPRO := Self:cProduto
		D0Q->D0Q_PRDORI := Self:cPrdOri
		D0Q->D0Q_LOTECT := Self:cLoteCtl
		D0Q->D0Q_NUMLOT := Self:cNumLote
		D0Q->D0Q_STATUS := Self:cStatus
		D0Q->D0Q_NUMSEQ := Self:cNumSeq
		D0Q->D0Q_LOCAL  := Self:cLocal
		D0Q->D0Q_ENDER  := Self:cEnder
		D0Q->D0Q_ID     := Self:cIdD0Q
		D0Q->D0Q_QUANT  := Self:nQuant
		D0Q->D0Q_QTDUNI := Self:nQtdUni
		D0Q->(MsUnlock())
	Else
		lRet := .F.
		Self:cErro := STR0004 // Recno inválido!
	EndIf
	RestArea(aAreaD0Q)
Return lRet
//----------------------------------------
/*/{Protheus.doc} MakeArmaz
Realiza a armazenagem
@author Squad WMS
@since 21/03/2017
@version 1.0
/*/
//----------------------------------------
METHOD MakeArmaz() CLASS WMSDTCDemandaUnitizacao
Local lRet       := .T.
Local aProduto   := {}
Local nProduto   := 0
Local oEstEnder  := WMSDTCEstoqueEndereco():New()
	// Atualiza Saldo
	// Carrega estrutura do produto x componente
	aProduto := Self:oProdLote:GetArrProd()
	If Len(aProduto) > 0
		For nProduto := 1 To Len(aProduto)
			// Carrega dados para Estoque por Endereço
			oEstEnder:oEndereco:SetArmazem(Self:oDmdEndOri:GetArmazem())
			oEstEnder:oEndereco:SetEnder(Self:oDmdEndOri:GetEnder())
			oEstEnder:oProdLote:SetArmazem(Self:oProdLote:GetArmazem()) // Armazem
			oEstEnder:oProdLote:SetPrdOri(Self:oProdLote:GetPrdOri())   // Produto Origem
			oEstEnder:oProdLote:SetProduto(aProduto[nProduto][1])       // Componente
			oEstEnder:oProdLote:SetLoteCtl(Self:oProdLote:GetLotectl()) // Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumLote(Self:oProdLote:GetNumLote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumSer(Self:oProdLote:GetNumSer())   // Numero de serie
			oEstEnder:SetQuant(QtdComp(Self:nQuant * aProduto[nProduto][2]) )
			// Seta o bloco de código para informações do documento
			oEstEnder:SetBlkDoc({|oMovEstEnd|;
				oMovEstEnd:SetOrigem(Self:cOrigem),;
				oMovEstEnd:SetDocto(Self:cDocumento),;
				oMovEstEnd:SetSerie(Self:cSerie),;
				oMovEstEnd:SetCliFor(Self:cCliFor),;
				oMovEstEnd:SetLoja(Self:cLoja),;
				oMovEstEnd:SetNumSeq(Self:cNumSeq),;
				oMovEstEnd:SetIdDCF(Self:cIdD0Q);
			})
			// Seta o bloco de código para informações do movimento
			oEstEnder:SetBlkMov({|oMovEstEnd|;
				oMovEstEnd:SetIdMovto(""),;
				oMovEstEnd:SetIdOpera(""),;
				oMovEstEnd:SetIdUnit("");
			})
			// Realiza Entrada Armazem Estoque por Endereço
			If !(lRet := oEstEnder:UpdSaldo('499',.T. /*lEstoque*/,.F. /*lEntPrev*/,.T. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/,.F./*lEmpPrev*/,.T./*lMovEstEnd*/))
				Self:cErro := oEstEnder:GetErro()
				Exit
			EndIf
		Next
	EndIf

Return lRet
//----------------------------------------
/*/{Protheus.doc} MakeOutput
Realiza uma saída
@author Squad WMS
@since 21/03/2017
@version 1.0
/*/
//----------------------------------------
METHOD MakeOutput() CLASS WMSDTCDemandaUnitizacao
Local lRet       := .T.
Local aProduto   := {}
Local nProduto   := 0
Local oEstEnder  := WMSDTCEstoqueEndereco():New()

	// Atualiza Saldo
	// Carrega estrutura do produto x componente
	aProduto := Self:oProdLote:GetArrProd()
	// Verifica se há produtos
	If Len(aProduto) > 0
		For nProduto := 1 To Len(aProduto)
			// Carrega dados para Estoque por Endereço
			oEstEnder:oEndereco:SetArmazem(Self:oDmdEndOri:GetArmazem())
			oEstEnder:oEndereco:SetEnder(Self:oDmdEndOri:GetEnder())
			oEstEnder:oProdLote:SetArmazem(Self:oProdLote:GetArmazem()) // Armazem
			oEstEnder:oProdLote:SetPrdOri(Self:oProdLote:GetPrdOri())   // Produto Origem
			oEstEnder:oProdLote:SetProduto(aProduto[nProduto][1])       // Componente
			oEstEnder:oProdLote:SetLoteCtl(Self:oProdLote:GetLotectl()) // Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumLote(Self:oProdLote:GetNumLote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumSer(Self:oProdLote:GetNumSer())   // Numero de serie
			oEstEnder:SetQuant(QtdComp(Self:nQuant * aProduto[nProduto][2]) )
			// Realiza Entrada Armazem Estoque por Endereço
			If !(lRet := oEstEnder:UpdSaldo('499',.F. /*lEstoque*/,.F. /*lEntPrev*/,.T./*lSaiPrev*/,.F./*lEmpenho*/,.F. /*lBloqueio*/,.F./*lEmpPrev*/))
				Self:cErro := oEstEnder:GetErro()
				Exit
			EndIf
		Next
	EndIf
Return lRet
//----------------------------------------
/*/{Protheus.doc} MakeInput
Realiza uma entrada
@author Squad WMS
@since 21/03/2017
@version 1.0
/*/
//----------------------------------------
METHOD MakeInput() CLASS WMSDTCDemandaUnitizacao
Local lRet       := .T.
Local aProduto   := {}
Local nProduto   := 0
Local oEstEnder  := WMSDTCEstoqueEndereco():New()
	// Atualiza Saldo
	// Carrega estrutura do produto x componente
	aProduto := Self:oProdLote:GetArrProd()
	// Verifica se há produtos
	If Len(aProduto) > 0
		For nProduto := 1 To Len(aProduto)
			// Carrega dados para Estoque por Endereço
			oEstEnder:oEndereco:SetArmazem(Self:oDmdEndDes:GetArmazem())
			oEstEnder:oEndereco:SetEnder(Self:oDmdEndDes:GetEnder())
			oEstEnder:oProdLote:SetArmazem(Self:oProdLote:GetArmazem()) // Armazem
			oEstEnder:oProdLote:SetPrdOri(Self:oProdLote:GetPrdOri())   // Produto Origem
			oEstEnder:oProdLote:SetProduto(aProduto[nProduto][1])       // Componente
			oEstEnder:oProdLote:SetLoteCtl(Self:oProdLote:GetLotectl()) // Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumLote(Self:oProdLote:GetNumLote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumSer(Self:oProdLote:GetNumSer())   // Numero de serie
			oEstEnder:SetQuant(QtdComp(Self:nQuant * aProduto[nProduto][2]) )
			// Realiza Entrada Armazem Estoque por Endereço
			If !(lRet := oEstEnder:UpdSaldo('499',.F. /*lEstoque*/,.T. /*lEntPrev*/,.F. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/))
				Self:cErro := oEstEnder:GetErro()
				Exit
			EndIf
		Next
	EndIf
Return lRet
//----------------------------------------
/*/{Protheus.doc} ShowWarnig
Mostra a mensagem de erro
@author Squad WMS
@since 21/03/2017
@version 1.0
/*/
//----------------------------------------
METHOD ShowWarnig() CLASS WMSDTCDemandaUnitizacao
Local nCntFor := 0
Local cMemo   := ""
Local cMask   := STR0005 // Arquivos Texto (*.TXT) |*.txt|
Local cFile   := Space(100)
Local cTitle  := OemToAnsi(OemToAnsi(STR0006)) // Salvar Aquivo
	If !Empty(Self:aWmsAviso)
		For nCntFor := 1 To Len(Self:aWmsAviso)
			If nCntFor == 1
				cMemo := Self:aWmsAviso[nCntFor]
			Else
				cMemo += CRLF+Self:aWmsAviso[nCntFor]
			EndIf
		Next
		DEFINE FONT oFont NAME "Courier New" SIZE 5,0   //6,15

		DEFINE MSDIALOG oDlg TITLE "SIGAWMS" From 3,0 to 340,717 PIXEL

		@ 5,5 GET oMemo  VAR cMemo MEMO SIZE 351,145 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue()}
		oMemo:oFont:=oFont

		DEFINE SBUTTON  FROM 153,330 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL // Apaga
		DEFINE SBUTTON  FROM 153,300 TYPE 13 ACTION (cFile:=cGetFile(cMask,cTitle),If(cFile="",.T.,MemoWrite(cFile,cMemo)),oDlg:End()) ENABLE OF oDlg PIXEL // Salva e Apaga //"Salvar Como..."

		ACTIVATE MSDIALOG oDlg CENTER
		// Limpa as mensagens anteriores
		Self:aWmsAviso := {}
	EndIf
Return

//----------------------------------------
/*/{Protheus.doc} ExcludeD0Q
Realiza a exclusão da demanda de unitização
@author Squad WMS
@since 12/04/2017
@version 1.0
/*/
//----------------------------------------
METHOD ExcludeD0Q() CLASS WMSDTCDemandaUnitizacao
Local lRet := .T.
Local aAreaD0Q := D0Q->(GetArea())
	//Se exclui a demanda de unitização, deve apagar os campos de "IDDCF" na D0G  e SD1
	Self:UpdIntegra()
	If !Empty(Self:GetRecno())
		//Apaga D0Q
		D0Q->(dbGoTo( Self:GetRecno() ))
		RecLock('D0Q', .F.)
		D0Q->(dbDelete())
		D0Q->(MsUnLock())
	Else
		lRet := .F.
		Self:cErro := STR0007 // Dados não encontrados!
	EndIf
	RestArea(aAreaD0Q)
Return lRet
//----------------------------------------
/*/{Protheus.doc} UpdIntegra
Atualiza a integração da demanda de unitização
@author Squad WMS
@since 08/05/2017
@version 1.0
/*/
//----------------------------------------
METHOD UpdIntegra() CLASS WMSDTCDemandaUnitizacao
Local lRet := .T.
Local aAreaSD1 := SD1->(GetArea())
Local aAreaD0G := D0G->(GetArea())
	//Ajusta SD1
	SD1->(DbSetOrder(1))
	If SD1->(dbSeek(xFilial('SD1')+Self:cDocumento+Self:cSerie+Self:cCliFor+Self:cLoja+Self:cProduto))
		RecLock('SD1', .F.)
		SD1->D1_IDDCF := ""
		SD1->(MsUnLock())
	EndIf
	//Ajusta D0G
	D0G->(DbSetOrder(3))
	If D0G->(dbSeek(xFilial('D0G')+Self:cIdD0Q))
		RecLock('D0G', .F.)
		D0G->D0G_IDDCF := ""
		D0G->(MsUnLock())
	EndIf
	RestArea(aAreaSD1)
	RestArea(aAreaD0G)
Return lRet
//----------------------------------------
/*/{Protheus.doc} ReverseMO
Estorno MO
@author Squad WMS
@since 12/04/2017
@version 1.0
/*/
//----------------------------------------
METHOD ReverseMO(nQtdEst) CLASS WMSDTCDemandaUnitizacao
Local lRet       := .T.
Local aProduto   := {}
Local nProduto   := 0
Local oEstEnder  := WMSDTCEstoqueEndereco():New()

Default nQtdEst := Self:nQuant
	// Atualiza Saldo
	// Carrega estrutura do produto x componente
	aProduto := Self:oProdLote:GetArrProd()
	If Len(aProduto) > 0
		For nProduto := 1 To Len(aProduto)
			// Carrega dados para Estoque por Endereço
			oEstEnder:oEndereco:SetArmazem(Self:oDmdEndOri:GetArmazem())
			oEstEnder:oEndereco:SetEnder(Self:oDmdEndOri:GetEnder())
			oEstEnder:oProdLote:SetArmazem(Self:oProdLote:GetArmazem()) // Armazem
			oEstEnder:oProdLote:SetPrdOri(Self:oProdLote:GetPrdOri())   // Produto Origem
			oEstEnder:oProdLote:SetProduto(aProduto[nProduto][1])       // Componente
			oEstEnder:oProdLote:SetLoteCtl(Self:oProdLote:GetLotectl()) // Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumLote(Self:oProdLote:GetNumLote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumSer(Self:oProdLote:GetNumSer())   // Numero de serie
			oEstEnder:LoadData()
			oEstEnder:SetQuant(QtdComp(nQtdEst * aProduto[nProduto][2]) )
			// Realiza Entrada Armazem Estoque por Endereço
			If !(lRet := oEstEnder:UpdSaldo('999',.F. /*lEstoque*/,.F. /*lEntPrev*/,.T./*lSaiPrev*/,.F./*lEmpenho*/,.F. /*lBloqueio*/,.F.))
				Self:cErro := oEstEnder:GetErro()
				Exit
			EndIf
		Next
	EndIf
Return lRet
//----------------------------------------
/*/{Protheus.doc} UndoIntegr
Desfaz a integração da ordem de serviço
@author Squad WMS
@since 08/05/2017
@version 1.0
/*/
//----------------------------------------
METHOD UndoIntegr() CLASS WMSDTCDemandaUnitizacao
Local lRet     := .T.
	// Atualiza estoque por endereco
	If Self:oServico:HasOperac({'1','2'}) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking
		If lRet
			lRet := Self:ReverseMA()
		EndIf
		// Realiza a exclusão da D0G depois do SD3, pois do contrário gera erro de saldo negativo
		If lRet
			oSaldoADis := WMSDTCSaldoADistribuir():New()
			oSaldoADis:oProdLote:SetProduto(Self:oProdLote:GetPrdOri())
			oSaldoADis:oProdLote:SetArmazem(Self:oProdLote:GetArmazem())
			oSaldoADis:SetDocto(Self:cDocumento)
			oSaldoADis:SetSerie(Self:cSerie)
			oSaldoADis:SetCliFor(Self:cCliFor)
			oSaldoADis:SetLoja(Self:cLoja)
			oSaldoADis:SetNumSeq(Self:cNumSeq)
			oSaldoADis:SetIdDCF(Self:cIdD0Q)
			If oSaldoADis:LoadData(1)
				oSaldoADis:DeleteD0G()
			EndIf
		EndIf
	EndIf
	If lRet .And. WmsX312118("D13","D13_USACAL")
		lRet := Self:SaiMovEst()
	EndIf
Return lRet

//----------------------------------------
/*/{Protheus.doc} ReverseMA
Estorno MA
@author Squad WMS
@since 10/05/2017
@version 1.0
/*/
//----------------------------------------
METHOD ReverseMA() CLASS WMSDTCDemandaUnitizacao
Local lRet       := .T.
Local aProduto   := {}
Local nProduto   := 0
Local oEstEnder  := WMSDTCEstoqueEndereco():New()
	// Atualiza Saldo
	// Carrega estrutura do produto x componente
	aProduto := Self:oProdLote:GetArrProd()
	If Len(aProduto) > 0
		For nProduto := 1 To Len(aProduto)
			// Carrega dados para Estoque por Endereço
			oEstEnder:oEndereco:SetArmazem(Self:oDmdEndOri:GetArmazem())
			oEstEnder:oEndereco:SetEnder(Self:oDmdEndOri:GetEnder())
			oEstEnder:oProdLote:SetArmazem(Self:oProdLote:GetArmazem()) // Armazem
			oEstEnder:oProdLote:SetPrdOri(Self:oProdLote:GetPrdOri())   // Produto Origem
			oEstEnder:oProdLote:SetProduto(aProduto[nProduto][1])       // Componente
			oEstEnder:oProdLote:SetLoteCtl(Self:oProdLote:GetLotectl()) // Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumLote(Self:oProdLote:GetNumLote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumSer(Self:oProdLote:GetNumSer())   // Numero de serie
			oEstEnder:LoadData()
			oEstEnder:SetQuant(QtdComp(Self:nQuant * aProduto[nProduto][2]) )
			// Seta o bloco de código para informações do documento
			oEstEnder:SetBlkDoc({|oMovEstEnd|;
				oMovEstEnd:SetOrigem(Self:cOrigem),;
				oMovEstEnd:SetDocto(Self:cDocumento),;
				oMovEstEnd:SetSerie(Self:cSerie),;
				oMovEstEnd:SetCliFor(Self:cCliFor),;
				oMovEstEnd:SetLoja(Self:cLoja),;
				oMovEstEnd:SetNumSeq(Self:cNumSeq),;
				oMovEstEnd:SetIdDCF(Self:cIdD0Q);
			})
			// Seta o bloco de código para informações do movimento
			oEstEnder:SetBlkMov({|oMovEstEnd|;
				oMovEstEnd:SetIdMovto(""),;
				oMovEstEnd:SetIdOpera(""),;
				oMovEstEnd:SetIdUnit(""),;
				oMovEstEnd:SetlUsaCal(.F.);
			})
			
			// Realiza Entrada Armazem Estoque por Endereço
			lRet := oEstEnder:UpdSaldo('999',.T. /*lEstoque*/,.F. /*lEntPrev*/,.T. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/,.F./*lEmpPrev*/,.T./*lMovEstEnd*/)
			If !lRet
				Exit
			EndIf
		Next
	EndIf
Return lRet
//----------------------------------------
/*/{Protheus.doc} SaiMovEst
Realiza uma movimentação do estoque de saida
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//----------------------------------------
METHOD SaiMovEst() CLASS WMSDTCDemandaUnitizacao
Local lRet := .T.
Local aProduto   := {}
Local nProduto   := 0
Local cQuery     := ""
Local cAliasD13  := ""
	// Atualiza Saldo
	// Busca dados do kardex
	cQuery := " SELECT D13.R_E_C_N_O_ RECNOD13"
	cQuery +=   " FROM "+RetSqlName("D13")+" D13"
	cQuery +=  " WHERE D13.D13_FILIAL = '"+xFilial("D13")+"'"
	cQuery +=    " AND D13.D13_ORIGEM = '"+Self:cOrigem+"'"
	cQuery +=    " AND D13.D13_DOC = '"+Self:cDocumento+"'"
	cQuery +=    " AND D13.D13_SERIE = '"+Self:cSerie+"'"
	cQuery +=    " AND D13.D13_CLIFOR = '"+Self:cCliFor+"'"
	cQuery +=    " AND D13.D13_LOJA = '"+Self:cLoja+"'"
	cQuery +=    " AND D13.D13_NUMSEQ = '"+Self:cNumSeq+"'"
	cQuery +=    " AND D13.D13_IDDCF = '"+Self:cIdD0Q+"'"
	cQuery +=    " AND D13.D13_USACAL <> '2'"
	cQuery +=    " AND D13.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD13 := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD13,.F.,.T.)
	If (cAliasD13)->(Eof())
		Self:cErro := "Registros de kardex por endereço WMS não encontrados!"
		lRet := .F.
	EndIf
	Do While lRet .And. (cAliasD13)->(!Eof())
		// Posiciona D13
		D13->(dbGoTo((cAliasD13)->RECNOD13))
		// Atualiza dados
		Reclock("D13",.F.)
		D13->D13_DTESTO := dDataBase
		D13->D13_HRESTO := Time()
		D13->D13_USACAL := "2"
		D13->(MsUnlock())
		
		(cAliasD13)->(dbSkip())
	EndDo
	(cAliasD13)->(dbCloseArea())
Return lRet
//----------------------------------------
/*/{Protheus.doc} UndoMntDes
Montagem e desmontagem de produtos, ajuste de saldo estorno
produto origem para o produto destino
@author Squad WMS
@since 30/05/2017
@version 1.0
/*/
//----------------------------------------
METHOD UndoMntDes() CLASS WMSDTCDemandaUnitizacao
Local lRet       := .T.
Local cQuery     := ""
Local cAliasD0Q  := ""
Local cAliasD12  := ""
Local lLiberado  := .T.
Local lAchou     := .F.
Local oDmdUniDel := WMSDTCDemandaUnitizacaoDelete():New()

	// Verifica se todos os movimentos foram concluidos
	cAliasD12 := GetNextAlias()
	cQuery := "SELECT D12.R_E_C_N_O_ RECNOD12"
	cQuery +=  " FROM "+RetSqlName("D12")+" D12"
	cQuery += " WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_DOC = '"+Self:GetDocto()+"'"
	cQuery +=   " AND D12.D12_ORIGEM = 'D0A'"
	cQuery +=   " AND D12.D12_STATUS NOT IN ('0','1')"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
	If (cAliasD12)->(!Eof())
		lLiberado := .F.
	EndIf
	If lLiberado
		cAliasD0Q := GetNextAlias()
		cQuery := " SELECT D0Q.D0Q_ID"
		cQuery +=   " FROM "+RetSqlName('D0Q')+" D0Q"
		cQuery +=  " WHERE D0Q.D0Q_FILIAL = '"+xFilial('D0Q')+"'"
		cQuery +=    " AND D0Q.D0Q_DOCTO  = '"+Self:GetDocto()+"'"
		cQuery +=    " AND D0Q.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD0Q,.F.,.T.)
		If (cAliasD0Q)->(!Eof())
			lAchou := .T.
		EndIf
		While lRet .And. (cAliasD0Q)->(!Eof())
			oDmdUniDel:SetIdD0Q((cAliasD0Q)->D0Q_ID)
			If oDmdUniDel:LoadData()
				If !oDmdUniDel:DeleteD0Q()
					lRet := .F.
				EndIf
			Else
				lRet := .F.
			EndIf
			If !lRet
				Self:cErro := oDmdUniDel:GetErro()
				Exit
			EndIf
			(cAliasD0Q)->(dbSkip())
		EndDo
		(cAliasD0Q)->(dbCloseArea())
		If lRet .And. lAchou
			// Movimentação interna SD3
			lRet := Self:UndoConv()
			If lRet
				lRet := Self:UndoMovSD3()
			EndIf
		EndIf
	EndIf
Return lRet
//----------------------------------------
/*/{Protheus.doc} UndoConv
Estorna Montagem/Desmontagem
@author Squad WMS
@since 30/05/2017
@version 1.0
/*/
//----------------------------------------
METHOD UndoConv() CLASS WMSDTCDemandaUnitizacao
Local lRet       := .T.
Local cQuery     := ""
Local cAliasD0B  := GetNextAlias()
Local oEstEnder  := WMSDTCEstoqueEndereco():New()
Local oMntItem   := WMSDTCMontagemDesmontagemItens():New()

	cQuery := " SELECT D0B.R_E_C_N_O_ RESNOD0B"
	cQuery +=   " FROM "+RetSqlName('D0B')+" D0B"
	cQuery +=  " WHERE D0B.D0B_FILIAL = '"+xFilial("D0B")+"'"
	cQuery +=    " AND D0B.D0B_DOC = '"+Self:cDocumento+"'"
	cQuery +=    " AND D0B.D0B_TIPMOV = '1'"
	cQuery +=    " AND D0B.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD0B,.F.,.T.)
	While (cAliasD0B)->(!Eof())
		If oMntItem:GoToD0B((cAliasD0B)->RESNOD0B)
			// Entrada prevista no endereço destino
			oEstEnder:oEndereco:SetArmazem(oMntItem:oMntEndDes:GetArmazem())
			oEstEnder:oEndereco:SetEnder(oMntItem:oMntEndDes:GetEnder())
			oEstEnder:oProdLote:SetArmazem(oMntItem:oProdLote:GetArmazem()) // Armazem
			oEstEnder:oProdLote:SetPrdOri(oMntItem:oProdLote:GetPrdOri())   // Produto Origem
			oEstEnder:oProdLote:SetProduto(oMntItem:oProdLote:GetProduto()) // Componente
			oEstEnder:oProdLote:SetLoteCtl(oMntItem:oProdLote:GetLoteCtl()) // Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumLote(oMntItem:oProdLote:GetNumlote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
			oEstEnder:oProdLote:SetNumSer(oMntItem:oProdLote:GetNumSer())   // Numero de serie
			oEstEnder:LoadData()
			oEstEnder:SetQuant(oMntItem:GetQuant())
			// Seta o bloco de código para informações do documento
			oEstEnder:SetBlkDoc({|oMovEstEnd|;
				oMovEstEnd:SetOrigem(Self:cOrigem),;
				oMovEstEnd:SetDocto(Self:cDocumento),;
				oMovEstEnd:SetSerie(Self:cSerie),;
				oMovEstEnd:SetCliFor(Self:cCliFor),;
				oMovEstEnd:SetLoja(Self:cLoja),;
				oMovEstEnd:SetNumSeq(Self:cNumSeq),;
				oMovEstEnd:SetIdDCF(Self:cIdD0Q);
			})
			// Seta o bloco de código para informações do movimento
			oEstEnder:SetBlkMov({|oMovEstEnd|;
				oMovEstEnd:SetIdMovto(""),;
				oMovEstEnd:SetIdOpera(""),;
				oMovEstEnd:SetIdUnit("");
			})
			// Realiza Entrada Armazem Estoque por Endereço
			oEstEnder:UpdSaldo('499',.T. /*lEstoque*/,.F. /*lEntPrev*/,.F. /*lSaiPrev*/,.F. /*lEmpenho*/,.T. /*lBloqueio*/,.F./*lEmpPrev*/,.T./*lMovEstEnd*/)
		EndIf
		(cAliasD0B)->(dbSkip())
	EndDo
	(cAliasD0B)->(dbCloseArea())
Return lRet
//----------------------------------------
/*/{Protheus.doc} UndoConv
Estorna movimentos SD3.
@author Squad WMS
@since 30/05/2017
@version 1.0
/*/
//----------------------------------------
METHOD UndoMovSD3() CLASS WMSDTCDemandaUnitizacao
Local aAreaD0A   := D0A->(GetArea())
Local aLockProds := {}
Local aApont     := {}
Local cQuery     := ""
Local cAliasD0B  := ""
Local cAliasSD3  := ""
Local lRet       := .T.

Private lMsErroAuto := .F.
Private lExecWMS := Nil
Private lDocWms := Nil

	D0A->(dbSelectArea("D0A"))
	D0A->(dbSetOrder(1))
	If D0A->(dbSeek(xFilial("D0A")+Self:GetDocto()))
		If D0A->D0A_OPERAC == "2"
			// Estorno de uma Desmontagem
			cQuery := " SELECT D0B_LOCAL,"
			cQuery +=        " D0B_PRDORI"
			cQuery +=   " FROM "+RetSqlName("D0B")
			cQuery +=  " WHERE D0B_FILIAL = '"+xFilial("D0B")+"'"
			cQuery +=    " AND D0B_DOC = '"+Self:GetDocto()+"'"
			cQuery +=    " AND D_E_L_E_T_ = ' '"
			cQuery +=  " GROUP BY D0B_LOCAL, D0B_PRDORI"
			cQuery := ChangeQuery(cQuery)
			cAliasD0B := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD0B,.F.,.T.)
			While (cAliasD0B)->(!Eof())

				aAdd(aLockProds, {(cAliasD0B)->D0B_PRDORI,;  // Produto
				(cAliasD0B)->D0B_LOCAL})   // Armazém
				(cAliasD0B)->(dbSkip())
			EndDo
			(cAliasD0B)->(dbCloseArea())

			cQuery := " SELECT DISTINCT D3_NUMSEQ"
			cQuery +=   " FROM "+RetSqlName("SD3")
			cQuery +=  " WHERE D3_FILIAL = '"+xFilial("SD3")+"'"
			cQuery +=    " AND D3_DOC = '"+Self:GetDocto()+"'"
			cQuery +=    " AND D3_ESTORNO <> 'S'"
			cQuery +=    " AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasSD3 := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD3,.F.,.T.)
			While (cAliasSD3)->(!Eof())

				EstDesSD3(aLockProds, (cAliasSD3)->D3_NUMSEQ, D0A->D0A_OPERAC)

				(cAliasSD3)->(dbSkip())
			EndDo
			(cAliasSD3)->(dbCloseArea())

		ElseIf D0A->D0A_OPERAC == "1"
			// Estorno de uma Montagem
			cQuery := " SELECT D0B.D0B_LOCAL,"
			cQuery +=        " D0B.D0B_PRDORI,"
			cQuery +=        " SD3.D3_NUMSEQ,"
			cQuery +=        " CASE WHEN (D0B.D0B_PRDORI = D0A.D0A_PRODUT)  THEN '0' ELSE '1' END D0A_ORDEM"
			cQuery +=   " FROM "+RetSqlName("D0B")+" D0B"
			cQuery +=  " INNER JOIN "+RetSqlName('D0A')+" D0A"
			cQuery +=     " ON D0A.D0A_FILIAL = '"+xFilial('D0A')+"'"
			cQuery +=    " AND D0A.D0A_DOC = D0B.D0B_DOC"
			cQuery +=    " AND D0A.D_E_L_E_T_ = ' '"
			cQuery +=  " INNER JOIN "+RetSqlName("SD3")+" SD3"
			cQuery +=     " ON SD3.D3_FILIAL = '"+xFilial("SD3")+"'"
			cQuery +=    " AND SD3.D3_DOC = D0B.D0B_DOC"
			cQuery +=    " AND SD3.D3_LOCAL = D0B.D0B_LOCAL"
			cQuery +=    " AND SD3.D3_COD = D0B.D0B_PRDORI"
			cQuery +=    " AND SD3.D3_LOTECTL = D0B.D0B_LOTECT"
			cQuery +=    " AND SD3.D3_NUMLOTE = D0B.D0B_NUMLOT"
			cQuery +=    " AND SD3.D_E_L_E_T_= ' '"
			cQuery +=  " WHERE D0B.D0B_FILIAL = '"+xFilial("D0B")+"'"
			cQuery +=    " AND D0B_DOC = '"+Self:GetDocto()+"'"
			cQuery +=    " AND D0B.D_E_L_E_T_ = ' '"
			cQuery +=  " GROUP BY D0B.D0B_LOCAL, D0B.D0B_PRDORI, SD3.D3_NUMSEQ, D0A.D0A_PRODUT"
			cQuery +=  " ORDER BY D0A_ORDEM"
			cQuery := ChangeQuery(cQuery)
			cAliasSD3 := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD3,.F.,.T.)
			Do While (cAliasSD3)->(!Eof())
				SD3->(dbSetOrder(3)) // D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ+D3_CF
				SD3->(dbSeek(xFilial("SD3")+(cAliasSD3)->(D0B_PRDORI+D0B_LOCAL+D3_NUMSEQ)))
				aApont := {}
				If (cAliasSD3)->D0A_ORDEM == "0"
					Aadd(aApont,{"D3_DOC"    ,SD3->D3_DOC       ,Nil})
					Aadd(aApont,{"D3_OP"     ,SD3->D3_OP        ,Nil})
					Aadd(aApont,{"D3_COD"    ,SD3->D3_COD       ,Nil})
					Aadd(aApont,{"D3_UM"     ,SD3->D3_UM        ,Nil})
					Aadd(aApont,{"D3_QUANT"  ,SD3->D3_QUANT     ,Nil})
					Aadd(aApont,{"D3_LOCAL"  ,SD3->D3_LOCAL     ,Nil})
					Aadd(aApont,{"D3_CC"     ,SD3->D3_CC        ,Nil})
					Aadd(aApont,{"D3_EMISSAO",SD3->D3_EMISSAO   ,Nil})
					Aadd(aApont,{"D3_LOTECTL",SD3->D3_LOTECTL   ,Nil})
					Aadd(aApont,{"D3_DTVALID",SD3->D3_DTVALID   ,Nil})
					Aadd(aApont,{"D3_NUMSEQ" ,SD3->D3_NUMSEQ    ,Nil})
					Aadd(aApont,{"D3_CHAVE"  ,SD3->D3_CHAVE     ,Nil})
					Aadd(aApont,{"D3_CF"     ,"PR0"             ,Nil})
					aAdd(aApont,{"INDEX"     , 4                ,Nil})

					lMsErroAuto := .F.
					// Estorno automático do apontamento da ordem de produção
					MsExecAuto({|x,y| MATA250(x,y)},aApont,5)

					If lMsErroAuto
						// Erro na criação da SD3 pelo MsExecAuto
						MostraErro()
						If Intransaction()
							DisarmTransaction()
						EndIf
						lRet := .F.
						Exit
					EndIf
				Else
					Do While SD3->(!Eof()) .And. SD3->(D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ) == xFilial("SD3")+(cAliasSD3)->(D0B_PRDORI+D0B_LOCAL+D3_NUMSEQ)
						If SD3->D3_ESTORNO != "S"
							// Indica que será DH1 e DCF
							lExecWms := .T.
							lDocWms  := .T.
							lMsErroAuto := .F.

							// Estorno do movimento de requisição
							MsExecAuto({|x,y,z| MATA241(x,y,z)},{},Nil,6)

							If lMsErroAuto
								// Erro na criação da SD3 pelo MsExecAuto
								MostraErro()
								If Intransaction()
									DisarmTransaction()
								EndIf
								lRet := .F.
								Exit
							EndIf
						EndIf
						SD3->(dbSkip())
					EndDo
				EndIf

				If !lRet
					Exit
				EndIf

				(cAliasSD3)->(dbSkip())
			EndDo
			(cAliasSD3)->(dbCloseArea())
		EndIf
	EndIf
	RestArea(aAreaD0A)
Return lRet
