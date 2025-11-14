#Include "Totvs.ch"
#Include "WMSDTCDemandaUnitizacaoCreate.ch"
//---------------------------------------------
/*{Protheus.doc} WMSCLS0054
Função para permitir que a classe seja visualizada
no inspetor de objetos
@author Inovação WMS
@since 21/03/2017
@version 1.0
*/
//---------------------------------------------
Function WMSCLS0054()
Return Nil
//-------------------------------------------------
/*{Protheus.doc} WMSDTCDemandaUnitizacaoCreate
Classe criação da ordem de serviço
@author Inovação WMS
@since 21/03/2017
@version 1.0
*/
//-------------------------------------------------
CLASS WMSDTCDemandaUnitizacaoCreate FROM WMSDTCDemandaUnitizacao
	// Data
	DATA cCf
	DATA cCodRec
	// Method
	METHOD New() CONSTRUCTOR
	METHOD SetCf(cCf)
	METHOD SetCodRec(cCodRec)
	METHOD CreateD0Q()
	METHOD AssignSD1()
	METHOD AssignD0A()
	METHOD AssignSC2()
	METHOD AssignSD7()
	METHOD AssignSD3()
	METHOD AssignDCW()
	METHOD RecordD0G()
	METHOD MakeAmzUni()
	METHOD Destroy()
ENDCLASS
//-------------------------------------------------
/*{Protheus.doc} New
Método construtor
@author Inovação WMS
@since 21/03/2017
@version 1.0
*/
//-------------------------------------------------
METHOD New() CLASS WMSDTCDemandaUnitizacaoCreate
	_Super:New()
	Self:cCf     := Space(TamSx3("D3_CF")[1])
	Self:cCodRec := Space(TamSx3("DCW_EMBARQ")[1])
Return

METHOD Destroy() CLASS WMSDTCDemandaUnitizacaoCreate
	FreeObj(Self)
Return
//----------------------------------------
// Setters
//----------------------------------------
METHOD SetCf(cCf) CLASS WMSDTCDemandaUnitizacaoCreate
	Self:cCf := PadR(cCf, TamSx3("D3_CF")[1])
Return
//----------------------------------------
METHOD SetCodRec(cCodRec) CLASS WMSDTCDemandaUnitizacaoCreate
	Self:cCodRec := PadR(cCodRec, TamSx3("DCW_EMBARQ")[1])
Return
//-------------------------------------------------
/*{Protheus.doc} CreateD0Q
Criação da ordem de serviço
@author Inovação WMS
@since 21/03/2017
@version 1.0
*/
//-------------------------------------------------
METHOD CreateD0Q() CLASS WMSDTCDemandaUnitizacaoCreate
Local lRet := .T.
	Do Case
		Case Self:cOrigem == 'SD1'
			lRet := Self:AssignSD1()
		Case Self:cOrigem == 'D0A'
			lRet := Self:AssignD0A()
		Case Self:cOrigem == 'SC2'
			lRet := Self:AssignSC2()
		Case Self:cOrigem == 'SD3'
			lRet := Self:AssignSD3()
		Case Self:cOrigem == 'SD7'
			lRet := Self:AssignSD7()
		Case Self:cOrigem == 'DCW'
			lRet := Self:AssignDCW()
	EndCase
	If !lRet
		AADD(Self:aWmsAviso, WmsFmtMsg(STR0001,{{"[VAR01]",Self:GetDocto()+Iif(!Empty(Self:GetSerie()),"/"+AllTrim(Self:GetSerie()),'')},{"[VAR02]",Self:oProdLote:GetProduto()}}) + CRLF +Self:GetErro()) //"SIGAWMS - OS [VAR01] - Produto: [VAR02]"
	EndIf
Return lRet
//-------------------------------------------------
/*{Protheus.doc} AssignSD1
Registra os dados as propriedades SD1
@author Inovação WMS
@since 21/03/2017
@version 1.0
*/
//-------------------------------------------------
METHOD AssignSD1() CLASS WMSDTCDemandaUnitizacaoCreate
Local lRet       := .T.
Local aAreaSD1   := SD1->(GetArea())

	If Empty(Self:cNumSeq)
		lRet := .F.
		Self:cErro := STR0002 // Dados para busca não foram informados!
	EndIf

	If lRet
		If !(xFilial("SD1")+Self:cNumSeq == SD1->(D1_FILIAL+D1_NUMSEQ))
			SD1->(dbSetOrder(4))
			If !SD1->(dbSeek(xFilial("SD1")+Self:cNumSeq))
				lRet := .F.
			ElseIf !Empty(SD1->D1_IDDCF)
				Self:cErro := STR0003 // Documento já possui D0Q Gerada
				lRet := .F.
			EndIf
		EndIf
	EndIf

	If lRet
		Self:cDocumento:= SD1->D1_DOC
		Self:cSerie    := SD1->D1_SERIE
		Self:cCliFor   := SD1->D1_FORNECE
		Self:cLoja     := SD1->D1_LOJA
		Self:nQuant    := SD1->D1_QUANT
		// Busca dados Lote/Produto
		Self:oProdLote:SetArmazem(SD1->D1_LOCAL)
		Self:oProdLote:SetPrdOri(SD1->D1_COD)
		Self:oProdLote:SetProduto(SD1->D1_COD)
		Self:oProdLote:SetLoteCtl(SD1->D1_LOTECTL)
		Self:oProdLote:SetNumLote(SD1->D1_NUMLOTE)
		Self:oProdLote:SetNumSer("")
		Self:oProdLote:LoadData()
	EndIf

	// Valida bloqueio produto (B1_MSBLQL)
	If lRet .And. !WmsSB1Blq(Self:oProdLote:GetProduto(),@Self:cErro)
		lRet := .F.
	EndIf

	// Valida se serviço foi informado
	If lRet .And. Empty(SD1->D1_SERVIC)
		Self:cErro := STR0004 // Serviço não informado!
		lRet := .F.
	EndIf

	If lRet
		// Busca dados Servico
		Self:oServico:SetServico(SD1->D1_SERVIC)
		If !Self:oServico:LoadData()
			Self:cErro := Self:oServico:GetErro()
			lRet := .F.
		EndIf
	EndIf

	// Valida se endereco foi informado
	If lRet .And. Empty(SD1->D1_ENDER)
		Self:cErro := STR0005 // Endereco não informado!
		lRet := .F.
	EndIf

	// Busca dados Endereco Destino
	Self:oDmdEndOri:SetArmazem(SD1->D1_LOCAL)
	Self:oDmdEndOri:SetEnder(SD1->D1_ENDER)
	If !Self:oDmdEndOri:LoadData()
		Self:cErro := Self:oDmdEndOri:GetErro()
		lRet := .F.
	EndIf

	If lRet
		// Busca dados Endereco Origem
		Self:oDmdEndDes:SetArmazem(SD1->D1_LOCAL)
	EndIf

	If lRet
		WmsChkDCW("5",SD1->D1_DOC,SD1->D1_SERIE,SD1->D1_FORNECE,SD1->D1_LOJA,@Self:cCodRec)
		//Quando possui conferência de recebimento não gera D0Q novamente
		If Empty(Self:cCodRec)
			lRet := Self:RecordD0Q()
		Else
			Self:cIdD0Q := SD1->D1_IDDCF
			If(lRet := Self:LoadData(3))
				//Atualiza informações da demanda que podem ter sofrido alteração
				Self:oServico:SetServico(SD1->D1_SERVIC)
				Self:oServico:LoadData()
				Self:cNumSeq := SD1->D1_NUMSEQ
				Self:UpdateD0Q()
			EndIf
		EndIf
	EndIf

	// Grava entrada saldo doca
	If lRet .And. Self:lGeraSaldo .And. Self:oServico:HasOperac({'1','2'}) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking
		lRet := Self:MakeArmaz()
		If lRet
			lRet := Self:RecordD0G()
		EndIf
		// Se já possui conferência do recebimento, deve ser uma pré-nota que está sendo classificada
		// Deve gerar o estoque já com base nos unitizadores montados, efetuando o rateio do saldo por unitizador
		If lRet .And. !Empty(Self:cCodRec)
			lRet := Self:MakeAmzUni()
		EndIf
		If lRet .And. !Empty(Self:oDmdEndDes:GetEnder())
			lRet := Self:MakeInput()
		EndIf
	EndIf

	If lRet .And. Empty(Self:cCodRec)
		// Grava o ID da demanda de unitização na SD1
		RecLock('SD1', .F.)
		SD1->D1_IDDCF  := Self:cIdD0Q
		SD1->D1_STSERV := Self:cStatus
		SD1->(MsUnLock())
	EndIf
	RestArea(aAreaSD1)
Return lRet
//-------------------------------------------------
/*{Protheus.doc} RecordD0G
Grava saldo a distribuir D0G.
@author Inovação WMS
@since 24/03/2017
@version 1.0
*/
//-------------------------------------------------
METHOD RecordD0G() CLASS WMSDTCDemandaUnitizacaoCreate
Local lRet       := .T.
Local oSaldoADis := Nil
	If SuperGetMV("MV_WMSBLQE",.F.,.F.)
		oSaldoADis := WMSDTCSaldoADistribuir():New()
		oSaldoADis:oProdLote := Self:oProdLote // Utiliza a mesma referência do objeto já carregado
		oSaldoADis:SetQtdOri(Self:nQuant)
		oSaldoADis:SetQtdSld(Self:nQuant)
		oSaldoADis:SetDocto(Self:cDocumento)
		oSaldoADis:SetSerie(Self:cSerie)
		oSaldoADis:SetCliFor(Self:cCliFor)
		oSaldoADis:SetLoja(Self:cLoja)
		oSaldoADis:SetOrigem(Self:cOrigem)
		oSaldoADis:SetNumSeq(Self:cNumSeq)
		oSaldoADis:SetIdDCF(Self:cIdD0Q)
		If !oSaldoADis:RecordD0G()
			Self:cErro := oSaldoADis:GetErro()
			lRet := .F.
		EndIf
	EndIf
Return lRet
//-------------------------------------------------
/*{Protheus.doc} MakeAmzUni
Faz o armazenamento unitizado.
@author Inovação WMS
@since 24/03/2017
@version 1.0
*/
//-------------------------------------------------
METHOD MakeAmzUni() CLASS WMSDTCDemandaUnitizacaoCreate
Local lRet      := .F.
Local cQuery    := ""
Local cAliasQry := GetNextAlias()
Local cWmsLcFt  := SuperGetMV('MV_WMSLCFT',.F.,'') // Local de falta
	cQuery := "SELECT DISTINCT DCX.DCX_DOC"
	cQuery +=  " FROM "+RetSqlName("DCX")+" DCX"
	cQuery += " WHERE DCX.DCX_FILIAL = '"+xFilial("DCX")+"'"
	cQuery +=   " AND DCX.DCX_EMBARQ = '"+Self:cCodRec+"'"
	cQuery +=   " AND DCX.D_E_L_E_T_ = ' '"
	// Caso exista algum documento sem classificar, não gera o saldo nem OS
	cQuery +=   " AND EXISTS (SELECT DISTINCT SD1.D1_DOC"
	cQuery +=                 " FROM "+RetSqlName("SD1")+" SD1"
	cQuery +=                " INNER JOIN "+RetSqlName('NNR')+" NNR"
	cQuery +=                   " ON NNR.NNR_FILIAL = '"+xFilial('NNR')+"'"
	cQuery +=                  " AND NNR.NNR_CODIGO = SD1.D1_LOCAL"
	cQuery +=                  " AND NNR.NNR_AMZUNI = '1'"
	cQuery +=                  " AND NNR.D_E_L_E_T_ = ' '"
	cQuery +=                " WHERE SD1.D1_FILIAL = '"+xFilial("SD1")+"'"
	cQuery +=                  " AND SD1.D1_DOC = DCX.DCX_DOC"
	cQuery +=                  " AND SD1.D1_SERIE = DCX.DCX_SERIE"
	cQuery +=                  " AND SD1.D1_FORNECE = DCX.DCX_FORNEC"
	cQuery +=                  " AND SD1.D1_LOJA = DCX.DCX_LOJA"
	cQuery +=                  " AND SD1.D1_LOCAL <> '"+cWmsLcFt+"'"
	cQuery +=                  " AND SD1.D1_TES = ' '"
	cQuery +=                  " AND SD1.D_E_L_E_T_ = ' ')"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	If (cAliasQry)->(Eof())
		// Gera o estoque por endereço e unitizador
		If (lRet := WMSA320D14(Self:cCodRec))
			// Gera as ordens de serviço de endereçamento de cada unitizador
			lRet := WMSA320DCF(Self:cCodRec)
		EndIf
	EndIf
	(cAliasQry)->(dbCloseArea())
Return lRet
//-------------------------------------------------
/*{Protheus.doc} AssignD0A
Criação da demanda de unitização da montagem/Desmontagem
@author Inovação WMS
@since 26/05/2017
@version 1.0
*/
//-------------------------------------------------
METHOD AssignD0A() CLASS WMSDTCDemandaUnitizacaoCreate
Local lRet      := .T.
Local aAreaD0B  := D0B->(GetArea())
Local cAliasD0B := Nil
Local cAliasQry := Nil
Local cQuery    := ""
	//Busca os produtos que deverão ser gerada as demandas
	//No caso da montagem de produto com estrutura é necessário olhar a D0A para gerar a demanda para o produto PAI
	cQuery := " SELECT D0B.D0B_PRDORI,"
	cQuery +=        " D0B.D0B_LOTECT,"
	cQuery +=        " D0B.D0B_NUMLOT,"
	cQuery +=        " D0B.D0B_LOCAL,"
	cQuery +=        " D0B.D0B_ENDORI,"
	cQuery +=        " MIN(D0B1.D0B_QUANT / CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END) D0B_QUANT"
	cQuery +=   " FROM "+RetSqlName('D0B')+" D0B"
	cQuery +=   " LEFT JOIN (SELECT SUM(D0B1.D0B_QUANT) D0B_QUANT,"
	cQuery +=                     " D0B1.D0B_PRODUT,"
	cQuery +=                     " D0B1.D0B_PRDORI,"
	cQuery +=                     " D0B1.D0B_LOTECT,"
	cQuery +=                     " D0B1.D0B_NUMLOT,"
	cQuery +=                     " D0B1.D0B_LOCAL,"
	cQuery +=                     " D0B1.D0B_ENDORI"
	cQuery +=                " FROM "+RetSqlName('D0B')+" D0B1"
	cQuery +=               " WHERE D0B1.D0B_FILIAL = '"+xFilial('D0B')+"'"
	cQuery +=                 " AND D0B1.D0B_DOC = '"+Self:cDocumento+"'"
	cQuery +=                 " AND D0B1.D0B_TIPMOV = '2'"
	cQuery +=                 " AND D0B1.D_E_L_E_T_ = ' '"
	cQuery +=               " GROUP BY D0B1.D0B_PRODUT,"
	cQuery +=                        " D0B1.D0B_PRDORI,"
	cQuery +=                        " D0B1.D0B_LOTECT,"
	cQuery +=                        " D0B1.D0B_NUMLOT,"
	cQuery +=                        " D0B1.D0B_LOCAL,"
	cQuery +=                        " D0B1.D0B_ENDORI"
	cQuery +=                ") D0B1 "
	cQuery +=     " ON D0B1.D0B_PRODUT = D0B.D0B_PRODUT"
	cQuery +=    " AND D0B1.D0B_LOTECT = D0B.D0B_LOTECT"
	cQuery +=    " AND D0B1.D0B_NUMLOT = D0B.D0B_NUMLOT"
	cQuery +=    " AND D0B1.D0B_LOCAL = D0B.D0B_LOCAL"
	cQuery +=   " LEFT JOIN "+RetSqlName('D11')+" D11"
	cQuery +=     " ON D11.D11_FILIAL = '"+xFilial('D11')+"'"
	cQuery +=    " AND D11.D11_PRODUT = D0B.D0B_PRDORI"
	cQuery +=    " AND D11.D11_PRDORI = D0B.D0B_PRDORI"
	cQuery +=    " AND D11.D11_PRDCMP = D0B.D0B_PRODUT"
	cQuery +=    " AND D11.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE D0B.D0B_FILIAL = '"+xFilial('D0B')+"'"
	cQuery +=    " AND D0B.D0B_DOC = '"+Self:cDocumento+"'"
	cQuery +=    " AND D0B.D0B_TIPMOV = '2'"
	cQuery +=    " AND D0B.D_E_L_E_T_ = ' '"
	cQuery +=  " GROUP BY D0B.D0B_PRDORI,"
	cQuery +=           " D0B.D0B_LOTECT,"
	cQuery +=           " D0B.D0B_NUMLOT,"
	cQuery +=           " D0B.D0B_LOCAL,"
	cQuery +=           " D0B.D0B_ENDORI"
	cQuery := ChangeQuery(cQuery)
	cAliasD0B := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD0B,.F.,.T.)
	Do While lRet .And. (cAliasD0B)->(!Eof())
		// Carrega o objeto com as informações do produto.
		Self:oProdLote:SetArmazem((cAliasD0B)->D0B_LOCAL)
		Self:oProdLote:SetPrdOri((cAliasD0B)->D0B_PRDORI)
		Self:oProdLote:SetProduto((cAliasD0B)->D0B_PRDORI)
		Self:oProdLote:SetLoteCtl((cAliasD0B)->D0B_LOTECTL)
		Self:oProdLote:SetNumLote((cAliasD0B)->D0B_NUMLOT)
		Self:oProdLote:LoadData()
		// Atribui endereço origem como vazio, pois será definido posteriormente na execução do serviço
		Self:oDmdEndOri:SetArmazem((cAliasD0B)->D0B_LOCAL)
		Self:oDmdEndOri:SetEnder((cAliasD0B)->D0B_ENDORI)
		Self:oDmdEndOri:LoadData()

		// Valida produtos bloqueados SB1
		If lRet .And. !WmsSB1Blq(Self:oProdLote:GetProduto(),@Self:cErro)
			lRet := .F.
		EndIf
		If lRet
			// Carrega o objeto com as informações do serviço.
			If !Empty(Self:oProdLote:GetSerEnt()) // Serivço de endereçamento preenchido no cadastro SB5.
				Self:oServico:SetServico(Self:oProdLote:GetSerEnt())
			Else
				Self:oServico:SetServico(Self:oServico:ChkServico('1')) // Retorna o primeiro serviço de endereçamento encontrado.
			EndIf
			Self:oServico:LoadData()
			// Atribui quantidade
			Self:SetQuant((cAliasD0B)->D0B_QUANT)
			If lRet
				If Empty(Self:cNumSeq)
					Self:cNumSeq := ProxNum()
				EndIf
				// Grava D0Q
				If Self:RecordD0Q()
					// Atualiza Saldo
					// Caso serviço tenha operação de endereçamento, endereçamento crossdocking
					If Self:oServico:HasOperac({'1','2'})
						// Atualiza estoque endereco com saida prevista
							lRet := Self:MakeArmaz()
						// Quando parametrizado que atualiza saldo a distribuir
						If lRet
							// Cria os saldos a distribuir
							lRet := Self:RecordD0G()
						EndIf
					EndIf
				EndIf
				If lRet
					cQuery := "SELECT D0B.R_E_C_N_O_ RECNOD0B"
					cQuery +=  " FROM "+RetSqlName('D0B')+" D0B"
					cQuery += " WHERE D0B.D0B_FILIAL = '"+xFilial('D0B')+"'"
					cQuery +=   " AND D0B.D0B_DOC = '"+Self:cDocumento+"'"
					cQuery +=   " AND D0B.D0B_TIPMOV = '2'"
					cQuery +=   " AND D0B.D0B_LOCAL = '"+(cAliasD0B)->D0B_LOCAL+"'"
					cQuery +=   " AND D0B.D0B_PRDORI = '"+(cAliasD0B)->D0B_PRDORI+"'"
					cQuery +=   " AND D0B.D0B_LOTECT = '"+(cAliasD0B)->D0B_LOTECT+"'"
					cQuery +=   " AND D0B.D0B_NUMLOT = '"+(cAliasD0B)->D0B_NUMLOT+"'"
					cQuery +=   " AND D0B.D0B_ENDORI = '"+(cAliasD0B)->D0B_ENDORI+"'"
					cQuery +=   " AND D0B.D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					cAliasQry := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
					While (cAliasQry)->(!Eof())
						// Atualiza o ID na Montagem/Desmontagem
						D0B->(dbGoTo((cAliasQry)->RECNOD0B))
						RecLock("D0B",.F.)
						D0B->D0B_IDDCF := Self:cIdD0Q
						D0B->(MsUnlock())
						(cAliasQry)->(DbSkip())
					EndDo
					(cAliasQry)->(DbCloseArea())
				EndIf
			EndIf
		EndIf
		(cAliasD0B)->(dbSkip())
	EndDo
	(cAliasD0B)->(dbCloseArea())
	RestArea(aAreaD0B)
Return lRet
//-------------------------------------------------
/*{Protheus.doc} AssignSC2
Criação da demanda de unitização a partir do apontamento da OP
@author Squad WMS
@since 28/06/2017
@version 1.0
*/
//-------------------------------------------------
METHOD AssignSC2() CLASS WMSDTCDemandaUnitizacaoCreate
Return Self:AssignSD3()

//-------------------------------------------------
/*{Protheus.doc} AssignSD7
Criação da demanda de unitização a partir da liberação de CQ
@author Squad WMS
@since 26/07/2017
@version 1.0
*/
//-------------------------------------------------
METHOD AssignSD7() CLASS WMSDTCDemandaUnitizacaoCreate
Local lRet     := .T.

	If (Empty(Self:cDocumento) .Or. Empty(Self:cNumSeq) .Or. Empty(Self:oProdLote:GetProduto()) )
		Self:cErro := STR0006 // Dados para busca não foram informados!
		lRet := .F.
	EndIf

	If lRet
		If !(xFilial("SD7")+Self:oProdLote:GetProduto()+Self:cNumSeq+Self:cDocumento == SD7->(D7_FILIAL+D7_PRODUTO+D7_NUMSEQ+D7_NUMERO))
			SD7->(dbSetOrder(3)) //D7_FILIAL+D7_PRODUTO+D7_NUMSEQ+D7_NUMERO
			If !SD7->(dbSeek(xFilial("SD7")+Self:oProdLote:GetProduto()+Self:cNumSeq+Self:cDocumento))
				Self:cErro := WmsFmtMsg(STR0013,{{"[VAR01]",Self:cDocumento},{"[VAR02]",Self:oProdLote:GetProduto()},{"[VAR03]",Self:cNumSeq}}) // Não foi possível encontrar a liberação do CQ - Documento/Produto/Num.Seq. [VAR01]/[VAR02]/[VAR03].
				lRet := .F.
			EndIf
		EndIf
	EndIf

	If lRet
		Self:cCliFor := SD7->D7_FORNECE
		Self:cLoja   := SD7->D7_LOJA
		Self:oServico:SetServico(SD7->D7_SERVIC)
		// Dados endereço origem
		Self:oDmdEndOri:SetArmazem(SD7->D7_LOCDEST)
		Self:oDmdEndOri:SetEnder(SD7->D7_LOCALIZ)
		// Dados endereço destino
		Self:oDmdEndDes:SetArmazem(SD7->D7_LOCDEST)
	EndIf

	If lRet
		lRet := Self:AssignSD3()
	EndIf
Return lRet

//-------------------------------------------------
// Utilizado para integração com SD3 - Apontamento, Liberação CQ
//-------------------------------------------------
METHOD AssignSD3() CLASS WMSDTCDemandaUnitizacaoCreate
Local aAreaAnt := GetArea()
Local lRet     := .T.
Local cQuery   := ""
Local cAliasQry:= ""

	If (Empty(Self:GetDocto()) .Or. Empty(Self:cNumSeq))
		Self:cErro := STR0006 // Dados para busca não foram informados!
		lRet := .F.
	EndIf

	If lRet
		// Verifica se tabela n esta posicionada
		If !(xFilial("SD3")+Self:GetDocto()+Self:cNumSeq == SD3->(D3_FILIAL+D3_DOC+D3_NUMSEQ))
			cQuery := "SELECT R_E_C_N_O_ RECNOSD3"
			cQuery +=  " FROM "+RetSqlName("SD3")+" SD3"
			cQuery += " WHERE SD3.D3_FILIAL  = '"+xFilial("SD3")+"'"
			cQuery +=   " AND SD3.D3_DOC     = '"+Self:GetDocto()+"'"
			cQuery +=   " AND SD3.D3_NUMSEQ  = '"+Self:cNumSeq+"'"
			cQuery +=   " AND SD3.D3_TM      = '499'"
			cQuery +=   " AND SD3.D_E_L_E_T_ = ' '"
			cAliasQry := GetNextAlias()
			DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
			If (cAliasQry)->(Eof())
				Self:cErro := WmsFmtMsg(STR0012,{{"[VAR01]",Self:GetDocto()},{"[VAR02]",Self:cNumSeq}}) // "Documento: [VAR01] Número Sequencial: [VAR02] não encontrados! (SD3)"
				lRet := .F.
			Else
				SD3->(DbGoTo((cAliasQry)->RECNOSD3))
				If !Empty(SD3->D3_IDDCF)
					Self:cErro := STR0008 // Documento já possui D0Q Gerada
					lRet := .F.
				EndIf
			EndIf
			(cAliasQry)->(DbCloseArea())
		EndIf
	EndIf

	If lRet
		Self:cStatus := "1"
		Self:cCF     := SD3->D3_CF
		Self:nQuant  := SD3->D3_QUANT
	EndIf

	If lRet
		// Busca dados Servico
		If !Self:oServico:LoadData()
			Self:cErro := Self:oServico:GetErro()
			lRet := .F.
		EndIf
	EndIf

	If lRet
		// Busca dados Lote/Produto
		Self:oProdLote:SetArmazem(SD3->D3_LOCAL)
		Self:oProdLote:SetProduto(SD3->D3_COD)
		Self:oProdLote:SetPrdOri(SD3->D3_COD)
		Self:oProdLote:SetLoteCtl(SD3->D3_LOTECTL)
		Self:oProdLote:SetNumLote(SD3->D3_NUMLOTE)
		Self:oProdLote:SetNumSer(SD3->D3_NUMSERI)
		Self:oProdLote:LoadData()
	EndIf

	// Valida produtos bloqueados SB1
	If lRet .And. !WmsSB1Blq(Self:oProdLote:GetProduto(),@Self:cErro)
		lRet := .F.
	EndIf
	// Valida se endereço origem preenchido
	If lRet .And. !Empty(Self:oDmdEndOri:GetEnder()) .And. !Self:oDmdEndOri:LoadData()
		Self:cErro := Self:oDmdEndOri:GetErro()
		lRet := .F.
	EndIf
	// Valida se o endereço destino preenchido
	If lRet .And. !Empty(Self:oDmdEndDes:GetEnder()) .And. !Self:oDmdEndDes:LoadData()
		Self:cErro := Self:oDmdEndDes:GetErro()
		lRet := .F.
	EndIf
	// Validação do serviço x endereço informado.
	If lRet .And. Self:oServico:HasOperac({'1','2'}) .And. Empty(Self:oDmdEndOri:GetEnder()) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking
		Self:cErro := WmsFmtMsg(STR0010,{{"[VAR01]",Self:oServico:GetServico()},{"[VAR02]",Self:oServico:GetDesServ()}}) // Endereço origem não foi informado para o serviço: [VAR01] - [VAR02].
		lRet := .F.
	EndIf

	// Grava D0Q
	If lRet
		// Quando possui conferência de recebimento não gera D0Q novamente
		// Vai gerar a D0Q num momento posterior na função AssignDCW
		If Empty(Self:cCodRec)
			lRet := Self:RecordD0Q()
		EndIf
		// Gera saldo no endereço origem
		If lRet .And. Self:lGeraSaldo .And. Self:oServico:HasOperac({'1','2'}) // Caso serviço tenha operação de endereçamento, endereçamento crossdocking
			// Grava saldo no endereço origem quando enderecamento
			lRet := Self:MakeArmaz()

			If lRet .And. !Empty(Self:oDmdEndDes:GetEnder())
				lRet := Self:MakeInput()
			EndIf
			// Quando parametrizado que atualiza saldo a distribuir
			If lRet
				// Cria os saldos a distribuir
				lRet := Self:RecordD0G()
			EndIf
		EndIf
		// Grava o ID da demanda de unitização na SD3
		If lRet .And. Empty(Self:cCodRec)
			// Grava o IDD0Q no SD3
			SD3->(dbSetOrder(8))
			SD3->(dbSeek(xFilial("SD3")+Self:cDocumento+Self:cNumSeq)) //D3_FILIAL+D3_DOC+D3_NUMSEQ
			Do While SD3->(!Eof()) .And. xFilial("SD3")+Self:cDocumento+Self:cNumSeq == SD3->(D3_FILIAL+D3_DOC+D3_NUMSEQ)
				If Self:oProdLote:GetProduto() == SD3->D3_COD
					RecLock("SD3",.F.)
					SD3->D3_IDDCF := Self:cIdD0Q
					SD3->(MsUnLock())
				EndIf
				SD3->(dbSkip())
			EndDo
		EndIf
	EndIf
RestArea(aAreaAnt)
Return lRet
//-------------------------------------------------------------------------
// Utilizado para geração de demanda ao finalzar conferência de recebimento
//-------------------------------------------------------------------------
METHOD AssignDCW() CLASS WMSDTCDemandaUnitizacaoCreate
Local lRet      := .T.
Local nQuant    := 0
Local nI        := 0
Local cQuery    := ""
Local cAliasQry := ""
Local cAliasD0S := ""
Local oProdComp := WMSDTCProdutoComponente():New()
Local aProdComp := {}
	cQuery := " SELECT 'SD1'          DMD_ORIGEM,"
	cQuery +=        " SD1.D1_DOC     DMD_DOCTO,"
	cQuery +=        " SD1.D1_SERIE   DMD_SERIE,"
	cQuery +=        " SD1.D1_FORNECE DMD_FORNEC,"
	cQuery +=        " SD1.D1_LOJA    DMD_LOJA,"
	cQuery +=        " SD1.D1_COD     DMD_CODPRO,"
	cQuery +=        " SD1.D1_LOTECTL DMD_LOTECTL,"
	cQuery +=        " SD1.D1_NUMLOTE DMD_NUMLOTE,"
	cQuery +=        " SD1.D1_QTDCONF DMD_QUANT,"
	cQuery +=        " SD1.D1_NUMSEQ  DMD_NUMSEQ,"
	cQuery +=        " SD1.D1_LOCAL   DMD_LOCAL,"
	cQuery +=        " SD1.D1_ENDER   DMD_ENDER,"
	cQuery +=        " SD1.D1_SERVIC  DMD_SERVIC,"
	cQuery +=        " SD1.R_E_C_N_O_ RECNODOC,"
	cQuery +=        " DCW.DCW_TPCONF DMD_TPCONF,"
	cQuery +=        " DCW.DCW_EMBARQ DMD_EMBARQ,"
	cQuery +=        " D0G.R_E_C_N_O_ RECNOD0G"
	cQuery +=   " FROM "+RetSqlName('DCX')+" DCX"
	cQuery +=  " INNER JOIN "+RetSqlName('SD1')+" SD1"
	cQuery +=     " ON SD1.D1_FILIAL  = '"+xFilial("SD1")+"'"
	cQuery +=    " AND SD1.D1_DOC     = DCX.DCX_DOC"
	cQuery +=    " AND SD1.D1_SERIE   = DCX.DCX_SERIE"
	cQuery +=    " AND SD1.D1_FORNECE = DCX.DCX_FORNEC"
	cQuery +=    " AND SD1.D1_LOJA    = DCX.DCX_LOJA"
	cQuery +=    " AND SD1.D1_QTDCONF > 0"
	cQuery +=    " AND SD1.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName('NNR')+" NNR"
	cQuery +=     " ON NNR.NNR_FILIAL = '"+xFilial('NNR')+"'"
	cQuery +=    " AND NNR.NNR_CODIGO = SD1.D1_LOCAL"
	cQuery +=    " AND NNR.NNR_AMZUNI = '1'"
	cQuery +=    " AND NNR.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName('DCW')+" DCW"
	cQuery +=     " ON DCW.DCW_FILIAL = '"+xFilial('DCW')+"'"
	cQuery +=    " AND DCW.DCW_EMBARQ = DCX.DCX_EMBARQ"
	cQuery +=    " AND DCW.D_E_L_E_T_ = ' '"
	cQuery +=   " LEFT JOIN "+RetSqlName('D0G')+" D0G"
	cQuery +=     " ON D0G.D0G_FILIAL = '"+xFilial('D0G')+"'"
	cQuery +=    " AND D0G.D0G_PRODUT = SD1.D1_COD"
	cQuery +=    " AND D0G.D0G_LOCAL  = SD1.D1_LOCAL"
	cQuery +=    " AND D0G.D0G_NUMSEQ = SD1.D1_NUMSEQ"
	cQuery +=    " AND D0G.D0G_DOC    = SD1.D1_DOC"
	cQuery +=    " AND D0G.D0G_SERIE  = SD1.D1_SERIE"
	cQuery +=    " AND D0G.D0G_CLIFOR = SD1.D1_FORNECE"
	cQuery +=    " AND D0G.D0G_LOJA   = SD1.D1_LOJA"
	cQuery +=    " AND D0G.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE DCX.DCX_FILIAL = '"+xFilial('DCX')+"'"
	cQuery +=    " AND DCX.DCX_EMBARQ = '"+Self:cCodRec+"'"
	cQuery +=    " AND DCX.D_E_L_E_T_ = ' '"
	cQuery +=  " UNION ALL"
	cQuery += " SELECT 'SD3'           DMD_ORIGEM,"
	cQuery +=         " SD3.D3_DOC     DMD_DOCTO,"
	cQuery +=         " ' '            DMD_SERIE,"
	cQuery +=         " ' '            DMD_FORNEC,"
	cQuery +=         " ' '            DMD_LOJA,"
	cQuery +=         " SD3.D3_COD     DMD_CODPRO,"
	cQuery +=         " SD3.D3_LOTECTL DMD_LOTECTL,"
	cQuery +=         " SD3.D3_NUMLOTE DMD_NUMLOTE,"
	cQuery +=         " SD3.D3_QUANT   DMD_QUANT,"
	cQuery +=         " SD3.D3_NUMSEQ  DMD_NUMSEQ,"
	cQuery +=         " SD3.D3_LOCAL   DMD_LOCAL,"
	cQuery +=         " SD3.D3_LOCALIZ DMD_ENDER,"
	cQuery +=         " SD3.D3_SERVIC  DMD_SERVIC,"
	cQuery +=         " SD3.R_E_C_N_O_ RECNODOC,"
	cQuery +=         " DCW.DCW_TPCONF DMD_TPCONF,"
	cQuery +=         " DCW.DCW_EMBARQ DMD_EMBARQ,"
	cQuery +=         " D0G.R_E_C_N_O_ RECNOD0G"
	cQuery +=   " FROM "+RetSqlName('SD3')+" SD3"
	cQuery +=  " INNER JOIN "+RetSqlName('NNR')+" NNR"
	cQuery +=     " ON NNR.NNR_FILIAL = '"+xFilial('NNR')+"'"
	cQuery +=    " AND NNR.NNR_CODIGO = SD3.D3_LOCAL"
	cQuery +=    " AND NNR.NNR_AMZUNI = '1'"
	cQuery +=    " AND NNR.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName('DCW')+" DCW"
	cQuery +=     " ON DCW.DCW_FILIAL = '"+xFilial('DCW')+"'"
	cQuery +=    " AND DCW.DCW_EMBARQ = SD3.D3_IDENT"
	cQuery +=    " AND DCW.D_E_L_E_T_ = ' '"
	cQuery +=   " LEFT JOIN "+RetSqlName('D0G')+" D0G"
	cQuery +=     " ON D0G.D0G_FILIAL = '"+xFilial('D0G')+"'"
	cQuery +=    " AND D0G.D0G_PRODUT = SD3.D3_COD"
	cQuery +=    " AND D0G.D0G_LOCAL  = SD3.D3_LOCAL"
	cQuery +=    " AND D0G.D0G_NUMSEQ = SD3.D3_NUMSEQ"
	cQuery +=    " AND D0G.D0G_DOC    = SD3.D3_DOC"
	cQuery +=    " AND D0G.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE SD3.D3_FILIAL = '"+xFilial('SD3')+"'"
	cQuery +=    " AND SD3.D3_IDENT  = '"+Self:cCodRec+"'"
	cQuery +=    " AND Substring(SD3.D3_DOC,1,3) = 'CEX'" // Para garantir que é uma movimentação de excesso de conferência
	cQuery +=    " AND SD3.D3_ESTORNO = ' '"
	cQuery +=    " AND SD3.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	While (cAliasQry)->(!EoF()) .And. lRet
		Self:oServico:SetServico((cAliasQry)->DMD_SERVIC)
		Self:oProdLote:SetProduto((cAliasQry)->DMD_CODPRO)
		Self:oProdLote:SetPrdOri((cAliasQry)->DMD_CODPRO)
		Self:oProdLote:SetLoteCtl((cAliasQry)->DMD_LOTECTL)
		Self:oProdLote:SetNumLote((cAliasQry)->DMD_NUMLOTE)
		Self:oDmdEndOri:SetArmazem((cAliasQry)->DMD_LOCAL)
		Self:oDmdEndOri:SetEnder((cAliasQry)->DMD_ENDER)
		Self:cOrigem    := (cAliasQry)->DMD_ORIGEM
		Self:cDocumento := (cAliasQry)->DMD_DOCTO
		Self:cSerie     := (cAliasQry)->DMD_SERIE
		Self:cCliFor    := (cAliasQry)->DMD_FORNEC
		Self:cLoja      := (cAliasQry)->DMD_LOJA
		Self:cNumSeq    := (cAliasQry)->DMD_NUMSEQ
		Self:nQuant     := (cAliasQry)->DMD_QUANT
		Self:nQtdUni    := (cAliasQry)->DMD_QUANT
		Self:cStatus    := '3'
		//Grava D0Q
		lRet := Self:RecordD0Q()
		//Atualiza SD1_IDDCF com a demanda gerada
		If lRet .And. (cAliasQry)->DMD_ORIGEM = 'SD1'
			SD1->(DbGoTo((cAliasQry)->RECNODOC))
			RecLock("SD1",.F.)
			SD1->D1_IDDCF := Self:cIdD0Q
			SD1->(MsUnLock())
		EndIf
		//Atualiza SD3_IDDCF com a demanda gerada
		If lRet .And. (cAliasQry)->DMD_ORIGEM = 'SD3'
			SD3->(DbGoTo((cAliasQry)->RECNODOC))
			RecLock("SD3",.F.)
			SD3->D3_IDDCF := Self:cIdD0Q
			SD3->(MsUnLock())
		EndIf
		//Atualiza D0G_IDDCF com o ID da demanda gerada, para possibiliar a "baixa" do saldo a distribuir no finalização da movimentação
		If lRet .And. (cAliasQry)->DMD_TPCONF == "2"  .And. !Empty((cAliasQry)->RECNOD0G)
			D0G->(DbGoTo((cAliasQry)->RECNOD0G))
			RecLock("D0G",.F.)
			D0G->D0G_IDDCF := Self:cIdD0Q
			D0G->(MsUnLock())
		EndIf
		If lRet
			oProdComp:SetProduto((cAliasQry)->DMD_CODPRO)
			oProdComp:SetPrdOri((cAliasQry)->DMD_CODPRO)
			oProdComp:EstProduto()
			aProdComp := oProdComp:GetArrProd()
			For nI := 1 To Len(aProdComp)
				//Atualiza os itens do unitizador (D0V) com o ID da demanda gerada (D0Q)
				nQuant := (cAliasQry)->DMD_QUANT * aProdComp[nI][2]
				cQuery := " SELECT D0S.D0S_IDUNIT,"
				cQuery +=        " D0S.D0S_PRDORI,"
				cQuery +=        " D0S.D0S_CODPRO,"
				cQuery +=        " D0S.D0S_LOTECT,"
				cQuery +=        " D0S.D0S_NUMLOT,"
				cQuery +=        " D0S.D0S_CODOPE,"
				cQuery +=        " D0S.D0S_QUANT,"
				cQuery +=        " D0S.D0S_ENDREC,"
				cQuery +=        " D0S.R_E_C_N_O_ RECNOD0S"
				cQuery +=   " FROM "+RetSqlName('DCZ')+" DCZ"
				cQuery +=  " INNER JOIN "+RetSqlName('D0S')+" D0S"
				cQuery +=     " ON D0S.D0S_FILIAL = '"+xFilial('NNR')+"'"
				cQuery +=    " AND D0S.D0S_IDUNIT = DCZ.DCZ_IDUNIT"
				cQuery +=    " AND D0S.D0S_PRDORI = DCZ.DCZ_PRDORI"
				cQuery +=    " AND D0S.D0S_CODPRO = DCZ.DCZ_PROD"
				cQuery +=    " AND D0S.D0S_LOTECT = DCZ.DCZ_LOTE"
				cQuery +=    " AND D0S.D0S_NUMLOT = DCZ.DCZ_SUBLOT"
				cQuery +=    " AND D0S.D0S_IDD0Q  = ' '"
				cQuery +=    " AND D0S.D_E_L_E_T_ = ' '"
				cQuery +=  " WHERE DCZ.DCZ_FILIAL = '"+xFilial('DCZ')+"'"
				cQuery +=    " AND DCZ.DCZ_EMBARQ = '"+(cAliasQry)->DMD_EMBARQ+"'"
				cQuery +=    " AND DCZ.DCZ_PRDORI = '"+(cAliasQry)->DMD_CODPRO+"'"
				cQuery +=    " AND D0S.D0S_CODPRO = '"+aProdComp[nI][1]+"'"
				cQuery +=    " AND DCZ.DCZ_LOTE   = '"+(cAliasQry)->DMD_LOTECTL+"'"
				cQuery +=    " AND DCZ.DCZ_SUBLOT = '"+(cAliasQry)->DMD_NUMLOTE+"'"
				cQuery +=    " AND DCZ.DCZ_LOCAL  = '"+(cAliasQry)->DMD_LOCAL+"'"
				cQuery +=    " AND DCZ.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasD0S := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD0S,.F.,.T.)
				While (cAliasD0S)->(!EoF()) .And. QtdComp(nQuant) > 0
					If QtdComp((cAliasD0S)->D0S_QUANT) <= QtdComp(nQuant)
						//Grava ID da demanda para o unitizador
						D0S->(DbGoTo((cAliasD0S)->RECNOD0S))
						RecLock("D0S",.F.)
						D0S->D0S_IDD0Q := Self:cIdD0Q
						D0S->(MsUnlock())
						//Desconta quantidade atendida
						nQuant -= (cAliasD0S)->D0S_QUANT
					Else
						//Grava ID da demanda para o unitizador
						D0S->(DbGoTo((cAliasD0S)->RECNOD0S))
						RecLock("D0S",.F.)
						D0S->D0S_IDD0Q := Self:cIdD0Q
						D0S->D0S_QUANT := nQuant
						D0S->(MsUnlock())
						//Cria nova linha de unitizador para a quantidade restante
						Reclock('D0S',.T.)
						D0S->D0S_FILIAL := xFilial("D0S")
						D0S->D0S_IDUNIT := (cAliasD0S)->D0S_IDUNIT
						D0S->D0S_CODPRO := (cAliasD0S)->D0S_CODPRO
						D0S->D0S_LOTECT := (cAliasD0S)->D0S_LOTECT
						D0S->D0S_NUMLOT := (cAliasD0S)->D0S_NUMLOT
						D0S->D0S_QUANT  := (cAliasD0S)->D0S_QUANT - nQuant
						D0S->D0S_PRDORI := (cAliasD0S)->D0S_PRDORI
						D0S->D0S_CODOPE := (cAliasD0S)->D0S_CODOPE
						D0S->D0S_ENDREC := (cAliasD0S)->D0S_ENDREC
						D0S->D0S_IDD0Q  := ""
						D0S->(MsUnLock())
						//Zera quantidade restante para finalizar o rateio
						nQuant := 0
					EndIf
					(cAliasD0S)->(DbSkip())
				EndDo
				(cAliasD0S)->(DbCloseArea())
			Next nI
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())
Return lRet