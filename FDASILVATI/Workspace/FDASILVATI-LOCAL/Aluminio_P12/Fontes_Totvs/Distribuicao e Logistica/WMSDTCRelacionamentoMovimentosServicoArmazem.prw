#Include "Totvs.ch"  
#Include "WMSDTCRelacionamentoMovimentosServicoArmazem.ch"
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0040
Função para permitir que a classe seja visualizada
no inspetor de objetos 
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0040()
Return Nil
//--------------------------------------
/*/{Protheus.doc} WMSDTCRelacionamentoMovimentosServicoArmazem
Classe relacionamento ordem de servico e movimentos
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//--------------------------------------
CLASS WMSDTCRelacionamentoMovimentosServicoArmazem FROM LongClassName
	// Data
	DATA cIdOrigem
	DATA cIdDCF
	DATA cSequen
	DATA cIdMovto
	DATA cIdOpera
	DATA nQuant
	DATA nQuant2
	DATA lAglutina
	DATA nRecno
	DATA cErro
	// Controle dados anteriores
	DATA cIdOriAnt 
	DATA cIdDCFAnt 
	DATA cIdMovAnt 
	DATA cIdOperAnt
	DATA cSequenAnt	
	// Method
	METHOD New() CONSTRUCTOR
	METHOD GoToDCR(nRecno)
	METHOD LoadData(nIndex)
	METHOD SetIdOrig(cIdOrigem)
	METHOD SetIdDCF(cIdDCF)
	METHOD SetSequen(cSequen)
	METHOD SetIdMovto(cIdMovto)
	METHOD SetIdOpera(cIdOpera)
	METHOD SetQuant(nQuant)
	METHOD SetQuant2(nQuant2)
	METHOD GetIdOrig()
	METHOD GetIdDCF()
	METHOD GetSequen()
	METHOD GetIdMovto()
	METHOD GetIdOpera()
	METHOD GetQuant()
	METHOD GetQuant2()
	METHOD RecordDCR()
	METHOD UpdateDCR()
	METHOD DeleteDCR()
	METHOD UpdQtdDCR()
	METHOD HasAgluAti()
	METHOD UpdQtdMov(nQtdQuebra,lBxEmp)
	METHOD FindIdDCF(cIdDCFRel,cSequenRel)
	METHOD GetErro()
	METHOD Destroy()
ENDCLASS

METHOD New() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
	Self:cIdOriAnt  := PadR("", TamSx3("DCR_IDORI")[1])
	Self:cIdDCFAnt  := PadR("", TamSx3("DCR_IDDCF")[1])
	Self:cIdMovAnt  := PadR("", TamSx3("DCR_IDMOV")[1])
	Self:cIdOperAnt := PadR("", TamSx3("DCR_IDOPER")[1])
	Self:cSequenAnt := PadR("", TamSx3("DCR_SEQUEN")[1])
	Self:nQuant     := 0
	Self:nQuant2    := 0
	Self:lAglutina  := .F.
	Self:cErro      := ""
	Self:nRecno     := 0
Return

METHOD Destroy() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
	FreeObj(Self)
Return 

METHOD GoToDCR(nRecno) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
	Self:nRecno := nRecno	
Return Self:LoadData(0)

METHOD LoadData(nIndex) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Local aAreaAnt    := GetArea()
Local lRet        := .T.
Local cQuery      := ""
Local cAliasDCR   := ""
Local aAreaDCR    := DCR->(GetArea())
Local aDCR_QUANT  := TamSX3("DCR_QUANT")
Local aDCR_QTSEUM := TamSX3("DCR_QTSEUM ")
Local lCarrega    := .T.
Default nIndex := 1
	Do Case
		Case nIndex == 0 // R_E_C_N_O_
			If Empty(Self:nRecno)
				lRet := .F.
			EndIf
		Case nIndex == 1 // DCR_FILIAL+DCR_IDORI+DCR_IDDCF+DCR_IDMOV+DCR_IDOPER
			If (Empty(Self:cIdOrigem) .OR. Empty(Self:cIdDCF) .OR. Empty(Self:cSequen) .OR. Empty(Self:cIdMovto).OR. Empty(Self:cIdOpera))
				lRet := .F.
			Else
				If Self:cIdOrigem == Self:cIdOriAnt .And. Self:cIdDCF == Self:cIdDCFAnt .And. Self:cSequen == Self:cSequenAnt .And. Self:cIdMovto == Self:cIdMovAnt .And. Self:cIdOpera == Self:cIdOperAnt
					lCarrega := .F.
				EndIf
			EndIf
		Otherwise
			lRet := .F.
	EndCase	
	If !lRet
		Self:cErro := STR0002 // Dados para busca não foram informados!
	Else
		If lCarrega
			cQuery := "SELECT DCR.DCR_IDORI," 
			cQuery +=       " DCR.DCR_IDDCF," 
			cQuery +=       " DCR.DCR_IDMOV," 
			cQuery +=       " DCR.DCR_IDOPER,"
			cQuery +=       " DCR.DCR_SEQUEN,"		
			cQuery +=       " DCR.DCR_QUANT,"
			cQuery +=       " DCR.DCR_QTSEUM,"
			cQuery +=       " DCR.R_E_C_N_O_ RECNODCR"
			cQuery +=  " FROM "+RetSqlName('DCR')+" DCR"
			cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial('DCR')+"'"	
			Do Case
				Case nIndex == 0 // R_E_C_N_O_
					cQuery += " AND DCR.R_E_C_N_O_ = " + AllTrim(Str(Self:nRecno))
				Case nIndex == 1 // DCR_FILIAL+DCR_IDORI+DCR_IDDCF+DCR_IDMOV+DCR_IDOPER+DCR_SEQUEN
					cQuery += " AND DCR.DCR_IDORI = '" + Self:cIdOrigem + "'"
					cQuery += " AND DCR.DCR_IDDCF = '" + Self:cIdDCF + "'"
					cQuery += " AND DCR.DCR_IDMOV = '" + Self:cIdMovto + "'"
					cQuery += " AND DCR.DCR_IDOPER = '" + Self:cIdOpera + "'"
					cQuery += " AND DCR.DCR_SEQUEN = '" + Self:cSequen + "'"
			EndCase
			cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasDCR   := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCR,.F.,.T.)
			TCSetField(cAliasDCR,'DCR_QUANT','N',aDCR_QUANT[1],aDCR_QUANT[2])
			TCSetField(cAliasDCR,'DCR_QTSEUM','N',aDCR_QTSEUM[1],aDCR_QTSEUM[2])						
			lRet := (cAliasDCR)->(!Eof())
			If lRet
				Self:cIdOrigem  := (cAliasDCR)->DCR_IDORI
				Self:cIdDCF     := (cAliasDCR)->DCR_IDDCF
				Self:cIdMovto   := (cAliasDCR)->DCR_IDMOV
				Self:cIdOpera   := (cAliasDCR)->DCR_IDOPER
				Self:cSequen    := (cAliasDCR)->DCR_SEQUEN		
				Self:nQuant     := (cAliasDCR)->DCR_QUANT
				Self:nQuant2    := (cAliasDCR)->DCR_QTSEUM		
				Self:nRecno     := (cAliasDCR)->RECNODCR
				// Controle dados anteriores
				Self:cIdOriAnt  := Self:cIdOrigem
				Self:cIdDCFAnt  := Self:cIdDCF
				Self:cIdMovAnt  := Self:cIdMovto
				Self:cIdOperAnt := Self:cIdOpera
				Self:cSequenAnt := Self:cSequen
			Else
				Self:cErro := "Relacionamento DCR/D12/DCF não cadastrado!			
				lRet := .F.
			EndIf
			(cAliasDCR)->(dbCloseArea())
		EndIf
	EndIf
	RestArea(aAreaDCR)
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetIdOrig(cIdOrigem) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
	Self:cIdOrigem := PadR(cIdOrigem, TamSx3("DCR_IDORI")[1])
Return

METHOD SetIdDCF(cIdDCF) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
	Self:cIdDCF := PadR(cIdDCF, TamSx3("DCR_IDDCF")[1])
Return

METHOD SetSequen(cSequen) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
	Self:cSequen := PadR(cSequen, TamSx3("DCR_SEQUEN")[1])
Return

METHOD SetIdMovto(cIdMovto) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
	Self:cIdMovto := PadR(cIdMovto, TamSx3("DCR_IDMOV")[1])
Return

METHOD SetIdOpera(cIdOpera) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
	Self:cIdOpera := PadR(cIdOpera, TamSx3("DCR_IDOPER")[1])
Return

METHOD SetQuant(nQuant) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
	Self:nQuant := nQuant
Return

METHOD SetQuant2(nQuant2) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
	Self:nQuant2 := nQuant2
Return
//-----------------------------------
// Getters
//-----------------------------------
METHOD GetIdOrig() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Return Self:cIdOrigem

METHOD GetIdDCF() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Return Self:cIdDCF

METHOD GetSequen() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Return Self:cSequen

METHOD GetIdMovto() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Return Self:cIdMovto

METHOD GetIdOpera() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Return Self:cIdOpera

METHOD GetQuant() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Return Self:nQuant

METHOD GetQuant2() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Return Self:nQuant2

METHOD RecordDCR() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Local lRet     := .T.
Local aAreaDCR := DCR->(GetArea())
	Reclock('DCR', .T.)
	DCR_FILIAL := xFilial('DCR')
	DCR_IDORI  := Self:cIdOrigem
	DCR_IDDCF  := Self:cIdDCF
	DCR_SEQUEN := Self:cSequen
	DCR_IDMOV  := Self:cIdMovto
	DCR_IDOPER := Self:cIdOpera
	DCR_QUANT  := Self:nQuant
	DCR_QTSEUM := Self:nQuant2
	DCR->( MsUnlock() )
	RestArea(aAreaDCR)
Return lRet

METHOD UpdateDCR() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Local lRet     := .T.
Local aAreaDCR := DCR->(GetArea())
	DCR->(dbGoTo(Self:nRecno))
	Reclock('DCR', .F.)
	DCR_IDORI  := Self:cIdOrigem
	DCR_QUANT  := Self:nQuant
	DCR_QTSEUM := Self:nQuant2
	DCR->( MsUnlock())
	RestArea(aAreaDCR)
Return lRet

METHOD DeleteDCR() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Local lRet     := .T.
Local aAreaDCR := DCR->(GetArea())
	DCR->(dbGoTo(Self:nRecno))
	RecLock("DCR",.F.)
	DCR->(dbDelete())
	DCR->(MsUnlock())
	RestArea(aAreaDCR)
Return lRet

METHOD GetErro() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Return Self:cErro


METHOD FindIdDCF(cIdDCFRel,cSequenRel) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Local aAreaDCR  := GetArea()
Local lRet      := .T.
Local cQuery    := ""
Local cAliasDCR := GetNextAlias()

Default cIdDCFRel  := ""
Default cSequenRel := ""
	cQuery := "SELECT DCR.DCR_IDDCF, DCR.DCR_SEQUEN"
	cQuery +=  " FROM " +RetSqlName("DCR")+" DCR, "+RetSqlName("D12")+" D12""
	cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=   " AND DCR.DCR_IDMOV = '"+Self:cIdMovto+"'"
	cQuery +=   " AND DCR.DCR_IDOPER = '"+Self:cIdOpera+"'"
	cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_IDDCF = DCR.DCR_IDORI"
	cQuery +=   " AND D12.D12_IDMOV = DCR.DCR_IDMOV"
	cQuery +=   " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=   " AND D12.D12_STATUS <> '0'"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCR,.F.,.T.)
	If (cAliasDCR)->(!Eof())
		cIdDCFRel  := (cAliasDCR)->DCR_IDDCF
		cSequenRel := (cAliasDCR)->DCR_SEQUEN
	Else
		lRet := .F.
	EndIf
	(cAliasDCR)->(dbCloseArea())
	RestArea(aAreaDCR)
Return lRet


METHOD HasAgluAti(cIdDCF) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Local aAreaDCR  := GetArea()
Local lRet      := .F.
Local cQuery    := ""
Local cAliasDCR := GetNextAlias()
	cQuery := "SELECT COUNT(DCR.DCR_IDDCF) NRO_COUNT"
	cQuery +=  " FROM " +RetSqlName("DCR")+" DCR, "+RetSqlName("D12")+" D12""
	cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=   " AND DCR.DCR_IDMOV = '"+Self:cIdMovto+"'"
	cQuery +=   " AND DCR.DCR_IDOPER = '"+Self:cIdOpera+"'"
	cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_IDDCF = DCR.DCR_IDORI"
	cQuery +=   " AND D12.D12_IDMOV = DCR.DCR_IDMOV"
	cQuery +=   " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=   " AND D12.D12_STATUS <> '0'"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"	
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCR,.F.,.T.)
	TcSetField(cAliasDCR,'NRO_COUNT','N',5,0)	
	If (cAliasDCR)->(!Eof())
		lRet := ((cAliasDCR)->NRO_COUNT > 1) 
	EndIf
	(cAliasDCR)->(dbCloseArea())
	RestArea(aAreaDCR)
Return lRet


METHOD UpdQtdDCR() CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasDCR  := GetNextAlias()
Local oRelMovAux := WMSDTCRelacionamentoMovimentosServicoArmazem():New()
	cQuery := "SELECT DCR.R_E_C_N_O_ RECNODCR"
	cQuery +=  " FROM "+RetSqlName('DCR')+" DCR"
	cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery += "   AND DCR.DCR_IDORI = '"+Self:cIdOrigem+"'"
	cQuery += "   AND DCR.DCR_IDDCF = '"+Self:cIdDCF+"'"
	cQuery += "   AND DCR.DCR_IDMOV = '"+Self:cIdMovto+"'"
	cQuery += "   AND DCR.DCR_IDOPER = '"+Self:cIdOpera+"'"
	cQuery += "   AND DCR.DCR_SEQUEN = '"+Self:cSequen+"'"
	cQuery += "   AND DCR.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCR,.F.,.T.)
	If (cAliasDCR)->(!Eof())
		oRelMovAux:GoToDCR((cAliasDCR)->RECNODCR)
		If QtdComp(Self:GetQuant()) <= 0
			oRelMovAux:DeleteDCR()
		Else
			oRelMovAux:SetQuant(Self:GetQuant())
			oRelMovAux:SetQuant2(Self:GetQuant2())
			oRelMovAux:UpdateDCR()
		EndIf
	EndIf
	(cAliasDCR)->(DbCloseArea())
	RestArea(aAreaAnt)
Return lRet

/*---------------------------------------------------------
---UpdQtdMov
---Ajusta quantidade movimento
---Alexsander.correa 04/10/2016
---cOpcao, Caracter, 1=Todas as tarefas do movimento;2=Tarefa Atual;3=Ordem Tarefa posterior 
---lQtdMaior, Logico, (Consideração de quantidade maior que a original)
---nQtdDif, Numerico, (Quantidade de diferença quando a original)
---------------------------------------------------------*/
METHOD UpdQtdMov(nQtdQuebra,lBxEmp) CLASS WMSDTCRelacionamentoMovimentosServicoArmazem
Local lRet       := .T.
Local lEmpPrev   := .F.
Local cProduto   := ""
Local cQuery     := ""
Local cAliasD13  := Nil
Local oMovimento := WMSDTCMovimentosServicoArmazem():New()
Local oMovNew    := WMSDTCMovimentosServicoArmazem():New()
Local oMovEstEnd := WMSDTCMovimentosEstoqueEndereco():New()
Local oMovNewEst := WMSDTCMovimentosEstoqueEndereco():New()
Local aAreaD13   := D13->(GetArea())
Local cIdDCFRel  := ""
Local cSequenRel := ""
	oMovimento:SetIdDCF(Self:GetIdOrig())
	oMovimento:SetIdMovto(Self:GetIdMovto())
	oMovimento:SetIdOpera(Self:GetIdOpera())
	If oMovimento:LoadData(4)
		If oMovimento:GetStatus() == '1'
			// Indica que baixa empenho
			lBxEmp := .T.
			If QtdComp(oMovimento:GetQtdMov()) <= QtdComp(nQtdQuebra)
				// Deve atribuir o status cancelado
				oMovimento:SetStatus('0')
				oMovimento:UpdateD12()
			Else
				// Deve alterar o movimento atual e gerar outro com a diferença
				nQtdDif  := oMovimento:GetQtdMov() - nQtdQuebra
				cPriori  := oMovimento:GetPriori()
				cSeqPri  := oMovimento:GetSeqPrio()
				// Atualiza quantidade da DCR
				If QtdComp(Self:GetQuant() - nQtdQuebra) > QtdComp(0) 
					Self:SetQuant(Self:GetQuant() - nQtdQuebra)
					Self:SetQuant2(ConvUm(oMovimento:oMovPrdLot:GetProduto(),Self:GetQuant(),0,2))
					Self:UpdateDCR()
				Else
					Self:DeleteDCR()
				EndIf
				// Cria novo D12 com o restante da quantidade
				oMovNew:oOrdServ:SetIdDCF(Self:GetIdDCF())
				oMovNew:oOrdServ:LoadData()
				oMovNew:SetRadioF(oMovimento:GetRadioF())
				oMovNew:SetPrAuto(oMovimento:GetPrAuto())
				oMovNew:SetBxEsto(oMovimento:GetBxEsto())
				// Atribui dados servico
				oMovNew:oMovServic:SetServico(oMovimento:oMovServic:GetServico())
				oMovNew:oMovServic:SetOrdem(oMovimento:oMovServic:GetOrdem())
				oMovNew:oMovServic:LoadData()
				// Atribui dados Atividade
				oMovNew:oMovTarefa:SetTarefa(oMovimento:oMovTarefa:GetTarefa())
				oMovNew:oMovTarefa:SetOrdem(oMovimento:oMovTarefa:GetOrdem())
				oMovNew:oMovTarefa:LoadData()
				// Atribui dados Produto/Lote
				oMovNew:oMovPrdLot:SetPrdOri(oMovimento:oMovPrdLot:GetPrdOri())
				oMovNew:oMovPrdLot:SetProduto(oMovimento:oMovPrdLot:GetProduto())
				oMovNew:oMovPrdLot:SetLoteCtl(oMovimento:oMovPrdLot:GetLoteCtl())
				oMovNew:oMovPrdLot:SetNumLote(oMovimento:oMovPrdLot:GetNumLote())
				oMovNew:oMovPrdLot:SetNumSer(oMovimento:oMovPrdLot:GetNumSer())
				oMovNew:oMovPrdLot:LoadData()
				// Atribui dados endereço origem
				oMovNew:oMovEndOri:SetArmazem(oMovimento:oMovEndOri:GetArmazem())
				oMovNew:oMovEndOri:SetEnder(oMovimento:oMovEndOri:GetEnder())
				oMovNew:oMovEndOri:LoadData()
				// Atribui dados endereço destino
				oMovNew:oMovEndDes:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
				oMovNew:oMovEndDes:SetEnder(oMovimento:oMovEndDes:GetEnder())
				oMovNew:oMovEndDes:LoadData()
				// Atribui dados gerais movimento serviço
				cIdMovto := GetSX8Num('D12', 'D12_IDMOV')
				ConfirmSx8()
				oMovNew:SetIdMovto(cIdMovto)
				oMovNew:SetQtdMov(nQtdQuebra)
				oMovNew:SetQtdLid(nQtdQuebra)
				oMovNew:SetPriori(cPriori)
				oMovNew:SetSeqPrio(cSeqPri)
				oMovNew:SetStatus('0')
				oMovNew:SetAgluti('2')
				oMovNew:SetRhFunc(oMovimento:GetRhFunc())
				oMovNew:SetRecHum(oMovimento:GetRecHum())
				oMovNew:SetRecFis(oMovimento:GetRecFis())
				oMovNew:SetAtuEst(oMovimento:GetAtuEst())
				oMovNew:SetLibPed(oMovimento:GetLibPed())
				oMovNew:SetMntVol(oMovimento:GetMntVol())
				oMovNew:SetDisSep(oMovimento:GetDisSep())
				oMovNew:SetDataIni(oMovimento:GetDataIni())
				oMovNew:SetHoraIni(oMovimento:GetHoraIni())
				oMovNew:SetDataFim(oMovimento:GetDataFim())
				oMovNew:SetHoraFim(oMovimento:GetHoraFim())
				oMovNew:cOrdMov := oMovimento:cOrdMov
				// Atribui dados das atividades e cria as movimentações
				oMovNew:RecordD12()
				// Cria novo D13 com a informação do movimento criado.
				oMovNew:LoadData(0)						
				// Ajusta D13
				If oMovimento:IsUpdEst()
					cQuery := "SELECT D13.R_E_C_N_O_ RECNOD13"
					cQuery += " FROM "+RetSqlName('D13')+" D13"
					cQuery += " WHERE D13.D13_FILIAL = '"+xFilial("D13")+"'"
					cQuery +=   " AND D13.D13_IDDCF = '"+oMovimento:GetIdDCF()+"'"
					cQuery +=   " AND D13.D13_IDMOV = '"+oMovimento:GetIdMovto()+"'"
					cQuery +=   " AND D13.D13_IDOPER = '"+oMovimento:GetIdOpera()+"'"
					cQuery +=   " AND D13.D_E_L_E_T_ = ' ' "
					cQuery := ChangeQuery(cQuery)
					cAliasD13 := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD13,.F.,.T.)
					// Subtrai quantidade cortada do DCR
					While (cAliasD13)->(!Eof())											
						If oMovEstEnd:GoToD13((cAliasD13)->RECNOD13)
							oMovEstEnd:SetQtdEst(oMovEstEnd:GetQtdEst() - nQtdQuebra)
							oMovEstEnd:UpdateD13()
							// Cria novo D12 com o restante da quantidade para posterior convocacao pelo radio frequencia.
							oMovNewEst:AssignD12(oMovNew)
							oMovNewEst:SetQtdEst(nQtdQuebra)
							// Atribui endereço
							oMovNewEst:oEndereco:SetArmazem(oMovEstEnd:oEndereco:GetArmazem())
							oMovNewEst:oEndereco:SetEnder(oMovEstEnd:oEndereco:GetEnder())
							oMovNewEst:oEndereco:LoadData()
							oMovNewEst:SetDtEsto(oMovEstEnd:GetDtEsto())
							oMovNewEst:SetHrEsto(oMovEstEnd:GetHrEsto())
							oMovNewEst:SetTipMov(oMovEstEnd:GetTipMov())
							oMovNewEst:RecordD13()
						EndIf
						(caliasD13)->(dbSkip())
					EndDo
					(caliasD13)->(dbCloseArea())
				EndIf
				// Atualiza o D12 posicionado com a quantidade informada pelo operador.
				oMovimento:SetQtdMov(nQtdDif)
				oMovimento:SetQtdLid(nQtdDif)
				// Atualiza se movimento é aglutinado
				If oMovimento:GetAgluti() == '1' .And. !oMovimento:HasAgluAti()
					oMovimento:SetAgluti("2")						
					If Self:FindIdDCF(@cIdDCFRel,@cSequenRel)
						oMovimento:SetIdDCF(cIdDCFRel)
						oMovimento:oOrdServ:LoadData()
						// Posiciona na identificador da ordem de serviço restante
						Self:SetIdDCF(cIdDCFRel)
						Self:SetSequen(cSequenRel)
						Self:LoadData()
						// Ajusta o identificador origem da ordem de serviço igual ao identificador restante do relacionamento
						Self:SetIdOrig(cIdDCFRel)
						Self:UpdateDCR()
					EndIf						
				EndIf						
				oMovimento:UpdateD12()
			EndIf
		ElseIf oMovimento:GetStatus() $ "2|3|4"
			// Indica que não baixa empenho
			lBxEmp := .F.
			// Armazema a quantidade da DCR para descontar no final
			nQtdDCR := Self:GetQuant()
			If nQtdQuebra <= Self:GetQuant()
				Self:SetQuant(nQtdQuebra)
			EndIf
			
			If oMovimento:oMovServic:ChkMovEst() .And. oMovimento:IsUpdEst()
				lEmpPrev := oMovimento:oMovServic:ChkSepara()
				// Realiza os estorno da quantidade entrada prevista
				oMovimento:oEstEnder:ClearData()
				oMovimento:oEstEnder:oEndereco:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
				oMovimento:oEstEnder:oEndereco:SetEnder(oMovimento:oMovEndDes:GetEnder())
				oMovimento:oEstEnder:oProdLote:SetArmazem(oMovimento:oMovPrdLot:GetArmazem())
				oMovimento:oEstEnder:oProdLote:SetPrdOri(oMovimento:oMovPrdLot:GetPrdOri())
				oMovimento:oEstEnder:oProdLote:SetProduto(oMovimento:oMovPrdLot:GetProduto())
				oMovimento:oEstEnder:oProdLote:SetLoteCtl(oMovimento:oMovPrdLot:GetLoteCtl())
				oMovimento:oEstEnder:oProdLote:SetNumLote(oMovimento:oMovPrdLot:GetNumLote())
				oMovimento:oEstEnder:oProdLote:SetNumSer(oMovimento:oMovPrdLot:GetNumSer())
				If oMovimento:oEstEnder:LoadData()
					oMovimento:oEstEnder:SetQuant(Self:GetQuant())
					// Diminui entrada prevista
					If (oMovimento:oMovServic:ChkSepara() .And. Empty(oMovimento:oOrdServ:oOrdEndOri:GetEnder())) .Or. (!oMovimento:oMovServic:ChkSepara() .And. Empty(oMovimento:oOrdServ:oOrdEndDes:GetEnder())) .Or.  oMovimento:oMovServic:ChkReabast() 
						If oMovimento:oMovServic:GetTipo() $ "1|2|3"
							oMovimento:oEstEnder:oEndereco:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
							oMovimento:oEstEnder:oEndereco:SetEnder(oMovimento:oMovEndDes:GetEnder())
							If !oMovimento:oEstEnder:UpdSaldo('999',.F. /*lEstoque*/,.T. /*lEntPrev*/,.F. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/)
								Self:cErro := oMovimento:oEstEnder:GetErro()
								lRet := .F.
							EndIf
						EndIf
						// Diminui saida prevista
						If lRet .And. (oMovimento:oMovServic:GetTipo() == "2" .Or. (oMovimento:oMovServic:GetTipo() == "3" .And. (!Empty(oMovimento:oOrdServ:oOrdEndDes:GetEnder()) .Or. !oMovimento:ChkEndD0B() .Or. !oMovimento:ChkEndD0F())) ) 											
							oMovimento:oEstEnder:oEndereco:SetArmazem(oMovimento:oMovEndOri:GetArmazem())
							oMovimento:oEstEnder:oEndereco:SetEnder(oMovimento:oMovEndOri:GetEnder())
							If !oMovimento:oEstEnder:UpdSaldo('999',.F. /*lEstoque*/,.F. /*lEntPrev*/,.T./*lSaiPrev*/,.F./*lEmpenho*/,.F. /*lBloqueio*/,lEmpPrev)
								Self:cErro := oMovimento:oEstEnder:GetErro()
								lRet := .F.
							EndIf
						EndIf
					EndIf
					If lRet
						// Empenho do lote
						If Empty(cProduto)
							cProduto := oMovimento:oMovPrdLot:GetProduto()
						EndIf
						If cProduto == oMovimento:oMovPrdLot:GetProduto()
							// Quando origem pedido de venda sempre estorna o empenho de lote quando não informado no pedido de venda
							// Quando origem movimento interno de requisição estorna o empenho gerado na execução da ordem de serviço 
							If lEmpPrev .And. oMovimento:oOrdServ:oProdLote:HasRastro() .And. Empty(oMovimento:oOrdServ:oProdLote:GetLoteCtl())
								oMovimento:oOrdServ:UpdEmpSB8("-",oMovimento:oOrdServ:oProdLote:GetPrdOri(),oMovimento:oMovPrdLot:GetArmazem(),oMovimento:oMovPrdLot:GetLoteCtl(),oMovimento:oMovPrdLot:GetNumLote(),(Self:GetQuant() / oMovimento:oOrdServ:oProdLote:GetArrProd()[1,2]))
							EndIf
						EndIf
					EndIf
				Else
					Self:cErro := oMovimento:oEstEnder:GetErro()
					lRet := .F.
				EndIf
			EndIf
			If lRet
				If QtdComp(oMovimento:GetQtdMov() - Self:GetQuant()) == QtdComp(0)								
					oMovimento:DeleteD12()
					Self:DeleteDCR()
				Else
					oMovimento:SetQtdMov(oMovimento:GetQtdMov() - Self:GetQuant())
					If oMovimento:GetQtdLid() > 0
						oMovimento:SetQtdLid(oMovimento:GetQtdLid() - Self:GetQuant())
					EndIf
					oMovimento:UpdateD12()
					// Desconta a quantidade na DCR
					If nQtdDCR == Self:GetQuant()
						Self:DeleteDCR()
					Else
						Self:SetQuant(nQtdDCR - Self:GetQuant())
						Self:UpdateDCR()
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
	RestArea(aAreaD13)
Return lRet