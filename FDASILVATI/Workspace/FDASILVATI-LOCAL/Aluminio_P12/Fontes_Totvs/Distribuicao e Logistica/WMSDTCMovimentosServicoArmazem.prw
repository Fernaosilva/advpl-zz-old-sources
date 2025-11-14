#Include "Totvs.ch"
#Include "WMSDTCMovimentosServicoArmazem.ch"
#Define CLRF  CHR(13)+CHR(10)
#Define POSTAREFA 5
#Define POSQTDSOL 1
#Define POSQTDATD 2
#Define POSIDDCF  3
#Define POSSEQDCF 4
#Define POSQTDMOV 4
//---------------------------------------------
/*/{Protheus.doc} WMSCLS0027
Função para permitir que a classe seja visualizada
no inspetor de objetos
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//---------------------------------------------
Function WMSCLS0027()
Return Nil
//--------------------------------------------------
/*/{Protheus.doc} WMSDTCMovimentosServicoArmazem
Classe movimentos serviço armazem
@author Inovação WMS
@since 16/12/2016
@version 1.0
/*/
//--------------------------------------------------
CLASS WMSDTCMovimentosServicoArmazem FROM LongClassName
	DATA oOrdServ
	DATA oMovServic
	DATA oMovTarefa
	DATA oMovPrdLot
	DATA oMovEndOri
	DATA oMovEndDes
	DATA oMovSeqAbt
	DATA oEstEnder
	DATA cCodVolume
	DATA cIdVolume
	DATA cIdUnitiz
	DATA cStatus
	DATA dDtGeracao
	DATA cHrGeracao
	DATA cSeqPrior
	DATA cSeqCarga
	DATA cPriori
	DATA cRadioF
	DATA nQtdOrig
	DATA nQtdOrig2
	DATA nQtdMovto
	DATA nQtdMovto2
	DATA nQtdLida
	DATA nQtdLida2
	DATA nQuant     // Quantidade da ordem de serviço já atendida
	DATA dDtInicio
	DATA cHrInicio
	DATA dDtFinal
	DATA cHrFinal
	DATA cTempoMov
	DATA cRhFuncao
	DATA cRecHumano
	DATA cRecFisico
	DATA cLibPed
	DATA cAnomalia
	DATA cIdMovto
	DATA cMapaSep
	DATA cMapaCon
	DATA cMapaTipo
	DATA cRecConf
	DATA cRecEmbal
	DATA cEndConf
	DATA cOcorre
	DATA nQtdErro
	DATA cIdOpera
	DATA cMntVol
	DATA cDisSep
	DATA nSitSel
	DATA cOrdMov
	DATA cAtuEst
	DATA lEstAglu
	DATA aColetor AS ARRAY
	DATA aConfEnd AS ARRAY
	DATA aConfDes AS ARRAY
	DATA aRecD12 AS ARRAY
	DATA aWmsReab AS ARRAY
	DATA aOrdAglu AS ARRAY
	DATA aPrdMont AS ARRAY
	DATA cArmInv
	DATA cEndInv
	DATA cAgluti
	DATA cNumOcor
	DATA cSolImpEti
	DATA cGrvPriAux
	DATA cPrioriAux
	DATA cRegraPrio
	DATA cPrAuto
	DATA cBxEsto
	DATA cLog
	DATA lUsuArm
	DATA nRecno
	DATA cErro
	// Mais campos necessário
	METHOD New() CONSTRUCTOR
	METHOD GoToD12(nRecno)
	METHOD LoadData(nIndex)
	METHOD LockD12()
	METHOD UnLockD12()
	// Method Set
	METHOD SetIdDCF(cIdDCF)
	METHOD SetSequen(cSequen)
	METHOD SetIdMovto(cIdMovto)
	METHOD SetIdOpera(cIdOpera)
	METHOD SetOrdAtiv(cOrdAtiv)
	METHOD SetQtdOri(nQtdOrig)
	METHOD SetQtdOri2(nQtdOrig2)
	METHOD SetQtdMov(nQtdMovto)
	METHOD SetQtdMov2(nQtdMovto2)
	METHOD SetQtdLid(nQtdLida)
	METHOD SetQtdLid2(nQtdLida2)
	METHOD SetQuant(nQuant)
	METHOD SetCodVol(cCodVolume)
	METHOD SetStatus(cStatus)
	METHOD SetMapTip(cMapaTipo)
	METHOD SetRhFunc(cRhFuncao)
	METHOD SetLibPed(cLibPed)
	METHOD SetPriori(cPriori)
	METHOD SetGrvPriA(cGrvPri)
	METHOD SetPrioriA(cPriori)
	METHOD SetSeqPrio(cSeqPrior)
	METHOD SetDataIni(dDtInicio)
	METHOD SetHoraIni(cHrInicio)
	METHOD SetDataFim(dDtFinal)
	METHOD SetHoraFim(cHrFinal)
	METHOD SetRecHum(cRecHumano)
	METHOD SetRecFis(cRecFisico)
	METHOD SetAnomal(cAnomalia)
	METHOD SetRecCon(cRecConf)
	METHOD SetRecEmb(cRecEmbal)
	METHOD SetQtdErro(nQtdErro)
	METHOD SetMntVol(cMntVol)
	METHOD SetDisSep(cDisSep)
	METHOD SetAtuEst(cAtuEst)
	METHOD SetOcorre(cOcorre)
	METHOD SetRecD12(aRecD12)
	METHOD SetLibD12(aLibD12)
	METHOD SetWmsReab(aWmsReab)
	METHOD SetRadioF(cRadioF)
	METHOD SetArmInv(cArmInv)
	METHOD SetEndInv(cEndInv)
	METHOD SetAgluti(cAgluti)
	METHOD SetNumOcor(cNumOcor)
	METHOD SetSolImpE(cSolImpEti)
	METHOD SetOrdAglu(aOrdAglu)
	METHOD SetErro(cErro)
	METHOD SetPrAuto(cPrAuto)
	METHOD SetBxEsto(cBxEsto)
	METHOD SetLog(cLog)
	METHOD SetUsuArm(lUsuArm)
	// Method inicialização array
	METHOD IniArrCol()
	METHOD IniArrConf()
	METHOD IniArrDes()
	// Method Get
	METHOD GetIdDCF()
	METHOD GetSequen()
	METHOD GetIdMovto()
	METHOD GetIdOpera()
	METHOD GetOrdAtiv()
	METHOD GetQtdMov()
	METHOD GetQtdMov2()
	METHOD GetQtdLid()
	METHOD GetQtdLid2()
	METHOD GetQuant()
	METHOD GetStatus()
	METHOD GetIdUnit()
	METHOD GetCodVol()
	METHOD GetPriori()
	METHOD GetRadioF()
	METHOD GetSeqPrio()
	METHOD GetDataIni()
	METHOD GetHoraIni()
	METHOD GetDataFim()
	METHOD GetHoraFim()
	METHOD GetRecHum()
	METHOD GetRecFis()
	METHOD GetMapSep()
	METHOD GetMapaTip()
	METHOD GetLibPed()
	METHOD GetRhFunc()
	METHOD GetOcorre()
	METHOD GetRecCon()
	METHOD GetQtdErro()
	METHOD GetEndCon()
	METHOD GetArrCol()
	METHOD GetArrConf()
	METHOD GetArrDes()
	METHOD GetMntVol()
	METHOD GetDisSep()
	METHOD GetAtuEst()
	METHOD GetArmInv()
	METHOD GetEndInv()
	METHOD GetAgluti()
	METHOD GetNumOcor()
	METHOD GetSolImpE()
	METHOD GetOrdAglu()
	METHOD GetPrAuto()
	METHOD GetBxEsto()
	// Method processos
	METHOD AssignD12()
	METHOD RecordD12()
	METHOD DeleteD12()
	METHOD UpdateD12(lMsUnLock)
	METHOD RecEnter()
	METHOD RecExit()
	METHOD MakeInput()
	METHOD RunInput()
	METHOD MakeOutput()
	METHOD UpdMovEst()
	METHOD RunOutput()
	METHOD IsUltAtiv()
	METHOD IsPriAtiv()
	METHOD IsUpdEst()
	METHOD HasUsrAtv(cRecHum,cFuncao,cUsuArma)
	METHOD OrdColetor(nOriDest)
	METHOD UpdLibCrs()
	METHOD UpdEmpSC9()
	METHOD UpdEndOri(cNewEnd)
	METHOD UpdEndDes(cNewEnd)
	METHOD UpdLibSer()
	METHOD MakeTrfSD3()
	METHOD MakeUpdSD3()
	METHOD RevOriSD3()
	METHOD HasConfSai()
	METHOD UpdMntVol(nQtde,cVolume)
	METHOD ChkMntVol(cTipoMnt)
	METHOD ChkDisSep()
	METHOD ChkConfExp()
	METHOD ChkSolImpE()
	METHOD UpdSepMov()
	METHOD UpdUltMov()
	METHOD UpdLibRec()
	METHOD ChkEndOri(lConsMov,lMovEst)
	METHOD ChkEndDes(lConsMov)
	METHOD UpdLibVol()
	METHOD HitMovEst()
	METHOD ReverseAgl(cIdDCF,nQtdMovto)
	METHOD VldEndInv()
	METHOD HasAgluAti()
	METHOD UpdExpedic()
	METHOD GetRecno()
	METHOD GetErro()
	METHOD Destroy()
	METHOD ChkSitMov()
	METHOD ChkFinMov(aErroFin)
	METHOD ChkEndD0F()
	METHOD ChkEndD0B()
	METHOD ValCapReab()
	METHOD ValMntExc()
	METHOD HasPrdSep()
ENDCLASS
//--------------------------------------------------
/*/{Protheus.doc} New
Método construtor
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD New() CLASS WMSDTCMovimentosServicoArmazem
	Self:oOrdServ   := WMSDTCOrdemServico():New()
	Self:oMovServic := Self:oOrdServ:oServico
	Self:oMovTarefa := WMSDTCTarefaAtividade():New()
	Self:oMovPrdLot := WMSDTCProdutoLote():New()
	Self:oMovEndOri := WMSDTCEndereco():New()
	Self:oMovEndDes := WMSDTCEndereco():New()
	Self:oMovSeqAbt := WMSDTCSequenciaAbastecimento():New()
	Self:oEstEnder  := WMSDTCEstoqueEndereco():New()
	// Inicializa campos
	Self:cIdMovto   := PadR("",TamSx3("D12_IDMOV")[1])
	Self:cIdOpera   := PadR("",TamSx3("D12_IDOPER")[1])
	Self:cStatus    := "-"
	Self:dDtGeracao := dDataBase
	Self:cHrGeracao := Time()
	Self:cSeqPrior  := PadR("",TamSx3("D12_SEQPRI")[1])
	Self:cPriori    := PadR("",TamSx3("D12_PRIORI")[1])
	Self:cRadioF    := PadR("",TamSx3("D12_RADIOF")[1])
	Self:cCodVolume := PadR("",TamSx3("D12_CODVOL")[1])
	Self:cIdVolume  := PadR("",TamSx3("D12_IDVOLU")[1])
	Self:cIdUnitiz  := PadR("",TamSx3("D12_IDUNIT")[1])
	Self:nQtdOrig   := 0
	Self:nQtdOrig2  := 0
	Self:nQtdMovto  := 0
	Self:nQtdMovto2 := 0
	Self:nQtdLida   := 0
	Self:nQtdLida2  := 0
	Self:nQuant     := 0
	Self:cSeqCarga  := PadR("",TamSx3("D12_SEQCAR")[1])
	Self:dDtInicio  := CtoD('  /  /  ')
	Self:cHrInicio  := PadR("",TamSx3("D12_DATINI")[1])
	Self:dDtFinal   := CtoD('  /  /  ')
	Self:cHrFinal   := PadR("",TamSx3("D12_HORFIM")[1])
	Self:cRhFuncao  := PadR("",TamSx3("D12_RHFUNC")[1])
	Self:cRecHumano := PadR("",TamSx3("D12_RECHUM")[1])
	Self:cRecFisico := PadR("",TamSx3("D12_RECFIS")[1])
	Self:cLibPed    := PadR("",TamSx3("D12_LIBPED")[1])
	Self:cAnomalia  := PadR("",TamSx3("D12_ANOMAL")[1])
	Self:cIdMovto   := PadR("",TamSx3("D12_IDMOV")[1])
	Self:cMapaSep   := PadR("",TamSx3("D12_MAPSEP")[1])
	Self:cMapaCon   := PadR("",TamSx3("D12_MAPCON")[1])
	Self:cMapaTipo  := "2" // Default - Caixa
	Self:cRecConf   := PadR("",TamSx3("D12_RECCON")[1])
	Self:cRecEmbal  := PadR("",TamSx3("D12_RECEMB")[1])
	Self:cEndConf   := PadR("",TamSx3("D12_ENDCON")[1])
	Self:cOcorre    := PadR("",TamSx3("D12_OCORRE")[1])
	Self:nQtdErro   := 0
	Self:cMntVol    := PadR("",TamSx3("D12_MNTVOL")[1])
	Self:cDisSep    := PadR("",TamSx3("D12_DISSEP")[1])
	Self:cIdOpera   := PadR("",TamSx3("D12_IDOPER")[1])
	Self:cSolImpEti := PadR("",TamSx3("D12_IMPETI")[1])
	Self:lUsuArm    := .F.
	Self:cOrdMov    := "1"
	Self:cAtuEst    := "2"
	Self:lEstAglu   := .F.
	Self:aColetor   := {}
	Self:aConfEnd   := {}
	Self:aConfDes   := {}
	Self:aRecD12    := {}
	Self:aOrdAglu   := {}
	Self:aPrdMont   := {}
	Self:cAgluti    := "2"
	Self:cNumOcor   := PadR("",TamSx3("D12_NUMERO")[1])
	Self:cRegraPrio := SuperGetMV('MV_WMSPRIO', .F., '' ) // Prioridade de convocacao no WMS.
	Self:cErro      := ""
	Self:nRecno     := 0
	Self:cPrAuto    := "2"
	Self:cBxEsto    := "2"
	Self:cLog       := "2"
Return

METHOD Destroy() CLASS WMSDTCMovimentosServicoArmazem
	FreeObj(Self)
Return Nil
//--------------------------------------------------
/*/{Protheus.doc} GoToD12
Método utilizado para posicionamentos dos dados
@author felipe.m
@since 23/12/2014
@version 1.0
@param nRecno, numérico, (Descrição do parâmetro)
/*/
//--------------------------------------------------
METHOD GoToD12(nRecno) CLASS WMSDTCMovimentosServicoArmazem
	Self:nRecno := nRecno
Return Self:LoadData(0)
//--------------------------------------------------
/*/{Protheus.doc} LockD12
Prende a tabela para alteração D12
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD LockD12() CLASS WMSDTCMovimentosServicoArmazem
Local lRet := .T.
	D12->(dbGoTo(Self:nRecno))
	If !D12->(SimpleLock())
		lRet := .F.
		Self:cErro := STR0002 // Lock não foi efetuado!
	Else
		Self:cStatus := D12->D12_STATUS
	EndIf
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} UnLockD12
Libera a tabela para alteração D12
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD UnLockD12() CLASS WMSDTCMovimentosServicoArmazem
	D12->(dbGoTo(Self:nRecno))
Return D12->(MsUnlock())
//--------------------------------------------------
/*/{Protheus.doc} LoadData
Carregamentos dos dados D12
@author felipe.m
@since 23/12/2014
@version 1.0
@param nIndex, numérico, (Descrição do parâmetro)
/*/
//--------------------------------------------------
METHOD LoadData(nIndex) CLASS WMSDTCMovimentosServicoArmazem
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasD12  := GetNextAlias()
Local aD12_QTDORI:= TamSx3("D12_QTDORI")
Local aD12_QTDOR2:= TamSx3("D12_QTDOR2")
Local aD12_QTDMOV:= TamSx3("D12_QTDMOV")
Local aD12_QTDMO2:= TamSx3("D12_QTDMO2")
Local aD12_QTDLID:= TamSx3("D12_QTDLID")
Local aD12_QTDLI2:= TamSx3("D12_QTDLI2")
Local aAreaD12 := D12->(GetArea())
Default nIndex := 4
	Do Case
		Case nIndex == 0
			If Empty(Self:nRecno)
				lRet := .F.
			EndIf
		Case nIndex == 4
			If (Empty(Self:GetIdDCF()) .OR. Empty(Self:cIdMovto).OR. Empty(Self:cIdOpera))
				lRet := .F.
			EndIf
		otherwise
			lRet := .F.
	EndCase

	If !lRet
		Self:cErro := STR0004 // Dados para busca não foram informados!
	EndIf

	If lRet
		cQuery := "SELECT D12.D12_IDDCF,"
		cQuery +=       " D12.D12_SERVIC,"
		cQuery +=       " D12.D12_ORDTAR,"
		cQuery +=       " D12.D12_TAREFA,"
		cQuery +=       " D12.D12_ORDATI,"
		cQuery +=       " D12.D12_PRDORI,"
		cQuery +=       " D12.D12_PRODUT,"
		cQuery +=       " D12.D12_LOTECT,"
		cQuery +=       " D12.D12_NUMLOT,"
		cQuery +=       " D12.D12_NUMSER,"
		cQuery +=       " D12.D12_LOCORI,"
		cQuery +=       " D12.D12_ENDORI,"
		cQuery +=       " D12.D12_LOCDES,"
		cQuery +=       " D12.D12_ENDDES,"
		cQuery +=       " D12.D12_STATUS,"
		cQuery +=       " D12.D12_DTGERA,"
		cQuery +=       " D12.D12_HRGERA,"
		cQuery +=       " D12.D12_SEQPRI,"
		cQuery +=       " D12.D12_PRIORI,"
		cQuery +=       " D12.D12_RADIOF,"
		cQuery +=       " D12.D12_QTDORI,"
		cQuery +=       " D12.D12_QTDOR2,"
		cQuery +=       " D12.D12_QTDMOV,"
		cQuery +=       " D12.D12_QTDMO2,"
		cQuery +=       " D12.D12_QTDLID,"
		cQuery +=       " D12.D12_QTDLI2,"
		cQuery +=       " D12.D12_DATINI,"
		cQuery +=       " D12.D12_HORINI,"
		cQuery +=       " D12.D12_DATFIM,"
		cQuery +=       " D12.D12_HORFIM,"
		cQuery +=       " D12.D12_RHFUNC,"
		cQuery +=       " D12.D12_RECHUM,"
		cQuery +=       " D12.D12_RECFIS,"
		cQuery +=       " D12.D12_LIBPED,"
		cQuery +=       " D12.D12_SEQCAR,"
		cQuery +=       " D12.D12_CODVOL,"
		cQuery +=       " D12.D12_IDVOLU,"
		cQuery +=       " D12.D12_IDUNIT,"
		cQuery +=       " D12.D12_ANOMAL,"
		cQuery +=       " D12.D12_IDMOV,"
		cQuery +=       " D12.D12_MAPSEP,"
		cQuery +=       " D12.D12_MAPCON,"
		cQuery +=       " D12.D12_MAPTIP,"
		cQuery +=       " D12.D12_RECCON,"
		cQuery +=       " D12.D12_RECEMB,"
		cQuery +=       " D12.D12_ENDCON,"
		cQuery +=       " D12.D12_OCORRE,"
		cQuery +=       " D12.D12_QTDERR,"
		cQuery +=       " D12.D12_MNTVOL,"
		cQuery +=       " D12.D12_DISSEP,"
		cQuery +=       " D12.D12_IDOPER,"
		cQuery +=       " D12.D12_ORDMOV,"
		cQuery +=       " D12.D12_ATUEST,"
		cQuery +=       " D12.D12_AGLUTI,"
		cQuery +=       " D12.D12_NUMERO,"
		cQuery +=       " D12.D12_IMPETI,"
		cQuery +=       " D12.D12_PRAUTO,"
		cQuery +=       " D12.D12_BXESTO,"
		cQuery +=       " D12.D12_LOG,"
		cQuery +=       " D12.R_E_C_N_O_ RECNOD12"
		cQuery +=  " FROM "+RetSqlName('D12')+" D12"
		cQuery += " WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
		Do Case
			Case nIndex == 0
				cQuery += " AND D12.R_E_C_N_O_ = " + AllTrim(Str(Self:nRecno))
			Case nIndex == 4
				cQuery += " AND D12.D12_IDDCF = '" + Self:GetIdDCF() + "'"
				cQuery += " AND D12.D12_IDMOV = '" + Self:cIdMovto + "'"
				cQuery += " AND D12.D12_IDOPER = '" + Self:cIdOpera + "'"
			otherwise
				lRet := .F.
		EndCase
		cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
		TCSetField(cAliasD12,'D12_QTDORI','N',aD12_QTDORI[1],aD12_QTDORI[2])
		TCSetField(cAliasD12,'D12_QTDOR2','N',aD12_QTDOR2[1],aD12_QTDOR2[2])
		TCSetField(cAliasD12,'D12_QTDMOV','N',aD12_QTDMOV[1],aD12_QTDMOV[2])
		TCSetField(cAliasD12,'D12_QTDMO2','N',aD12_QTDMO2[1],aD12_QTDMO2[2])
		TCSetField(cAliasD12,'D12_QTDLID','N',aD12_QTDLID[1],aD12_QTDLID[2])
		TCSetField(cAliasD12,'D12_QTDLI2','N',aD12_QTDLI2[1],aD12_QTDLI2[2])
		TcSetField(cAliasD12,'D12_DTGERA','D')
		TcSetField(cAliasD12,'D12_DATINI','D')
		TcSetField(cAliasD12,'D12_DATFIM','D')
		If (lRet := (cAliasD12)->(!Eof()))
			// Busca dados Ordem Servico
			Self:oOrdServ:SetIdDCF((cAliasD12)->D12_IDDCF)
			Self:oOrdServ:LoadData()
			// Busca dados Servico
			Self:oMovServic:SetServico((cAliasD12)->D12_SERVIC)
			Self:oMovServic:SetOrdem((cAliasD12)->D12_ORDTAR)
			Self:oMovServic:LoadData()
			// Busca dados Tarefa
			Self:oMovTarefa:SetTarefa((cAliasD12)->D12_TAREFA)
			Self:oMovTarefa:SetOrdem((cAliasD12)->D12_ORDATI)
			Self:oMovTarefa:LoadData()
			// Busca dados Produto/Lote
			Self:oMovPrdLot:SetArmazem((cAliasD12)->D12_LOCORI)
			Self:oMovPrdLot:SetPrdOri((cAliasD12)->D12_PRDORI)
			Self:oMovPrdLot:SetProduto((cAliasD12)->D12_PRODUT)
			Self:oMovPrdLot:SetLoteCtl((cAliasD12)->D12_LOTECT)
			Self:oMovPrdLot:SetNumLote((cAliasD12)->D12_NUMLOT)
			Self:oMovPrdLot:SetNumSer((cAliasD12)->D12_NUMSER)
			Self:oMovPrdLot:LoadData()
			// Busca dados Endereco Origem
			Self:oMovEndOri:SetArmazem((cAliasD12)->D12_LOCORI)
			Self:oMovEndOri:SetEnder((cAliasD12)->D12_ENDORI)
			Self:oMovEndOri:LoadData()
			// Busca dados Endereco Destino
			Self:oMovEndDes:SetArmazem((cAliasD12)->D12_LOCDES)
			Self:oMovEndDes:SetEnder((cAliasD12)->D12_ENDDES)
			Self:oMovEndDes:LoadData()
			// Busca UM Movimento na sequencia de abastecimento
			If Self:oMovServic:HasOperac({'3','4'})
				Self:oMovSeqAbt:SetArmazem(Self:oMovEndOri:GetArmazem())
				Self:oMovSeqAbt:SetProduto(Self:oMovPrdLot:GetProduto())
				Self:oMovSeqAbt:SetEstFis(Self:oMovEndOri:GetEstFis())
			Else
				Self:oMovSeqAbt:SetArmazem(Self:oMovEndDes:GetArmazem())
				Self:oMovSeqAbt:SetProduto(Self:oMovPrdLot:GetProduto())
				Self:oMovSeqAbt:SetEstFis(Self:oMovEndDes:GetEstFis())
			EndIf
			Self:oMovSeqAbt:LoadData(2)
			// Atribui restante das informações
			Self:cStatus    := (cAliasD12)->D12_STATUS
			Self:dDtGeracao := (cAliasD12)->D12_DTGERA
			Self:cHrGeracao := (cAliasD12)->D12_HRGERA
			Self:cSeqPrior  := (cAliasD12)->D12_SEQPRI
			Self:cPriori    := (cAliasD12)->D12_PRIORI
			Self:cRadioF    := (cAliasD12)->D12_RADIOF
			Self:nQtdOrig   := (cAliasD12)->D12_QTDORI
			Self:nQtdOrig2  := (cAliasD12)->D12_QTDOR2
			Self:nQtdMovto  := (cAliasD12)->D12_QTDMOV
			Self:nQtdMovto2 := (cAliasD12)->D12_QTDMO2
			Self:nQtdLida   := (cAliasD12)->D12_QTDLID
			Self:nQtdLida2  := (cAliasD12)->D12_QTDLI2
			Self:dDtInicio  := (cAliasD12)->D12_DATINI
			Self:cHrInicio  := (cAliasD12)->D12_HORINI
			Self:dDtFinal   := (cAliasD12)->D12_DATFIM
			Self:cHrFinal   := (cAliasD12)->D12_HORFIM
			Self:cRhFuncao  := (cAliasD12)->D12_RHFUNC
			Self:cRecHumano := (cAliasD12)->D12_RECHUM
			Self:cRecFisico := (cAliasD12)->D12_RECFIS
			Self:cLibPed    := (cAliasD12)->D12_LIBPED
			Self:cSeqCarga  := (cAliasD12)->D12_SEQCAR
			Self:cCodVolume := (cAliasD12)->D12_CODVOL
			Self:cIdVolume  := (cAliasD12)->D12_IDVOLU
			Self:cIdUnitiz  := (cAliasD12)->D12_IDUNIT
			Self:cAnomalia  := (cAliasD12)->D12_ANOMAL
			Self:cIdMovto   := (cAliasD12)->D12_IDMOV
			Self:cMapaSep   := (cAliasD12)->D12_MAPSEP
			Self:cMapaCon   := (cAliasD12)->D12_MAPCON
			Self:cMapaTipo  := (cAliasD12)->D12_MAPTIP
			Self:cRecConf   := (cAliasD12)->D12_RECCON
			Self:cRecEmbal  := (cAliasD12)->D12_RECEMB
			Self:cEndConf   := (cAliasD12)->D12_ENDCON
			Self:cOcorre    := (cAliasD12)->D12_OCORRE
			Self:nQtdErro   := (cAliasD12)->D12_QTDERR
			Self:cMntVol    := (cAliasD12)->D12_MNTVOL
			Self:cDisSep    := (cAliasD12)->D12_DISSEP
			Self:cIdOpera   := (cAliasD12)->D12_IDOPER
			Self:cOrdMov    := (cAliasD12)->D12_ORDMOV
			Self:cAtuEst    := (cAliasD12)->D12_ATUEST
			Self:cAgluti    := (cAliasD12)->D12_AGLUTI
			Self:cNumOcor   := (cAliasD12)->D12_NUMERO
			Self:cSolImpEti := (cAliasD12)->D12_IMPETI
			Self:cPrAuto    := (cAliasD12)->D12_PRAUTO
			Self:cBxEsto    := (cAliasD12)->D12_BXESTO
			Self:cLog       := (cAliasD12)->D12_LOG
			Self:nRecno     := (cAliasD12)->RECNOD12
		EndIf
		(cAliasD12)->(dbCloseArea())
	EndIf
	RestArea(aAreaD12)
	RestArea(aAreaAnt)
Return lRet
//-----------------------------------
// Setters
//-----------------------------------
METHOD SetIdDCF(cIdDCF) CLASS WMSDTCMovimentosServicoArmazem
	Self:oOrdServ:SetIdDCF(cIdDCF)
Return

METHOD SetSequen(cSequen) CLASS WMSDTCMovimentosServicoArmazem
	Self:oOrdServ:SetSequen(cSequen)
Return

METHOD SetIdMovto(cIdMovto) CLASS WMSDTCMovimentosServicoArmazem
	Self:cIdMovto := PadR(cIdMovto,TamSx3("D12_IDMOV")[1])
Return

METHOD SetIdOpera(cIdOpera) CLASS WMSDTCMovimentosServicoArmazem
	Self:cIdOpera := PadR(cIdOpera,TamSx3("D12_IDOPER")[1])
Return

METHOD SetStatus(cStatus) CLASS WMSDTCMovimentosServicoArmazem
	Self:cStatus := PadR(cStatus, TamSx3("D12_STATUS")[1])
Return

METHOD SetOrdAtiv(cOrdAtiv) CLASS WMSDTCMovimentosServicoArmazem
	Self:cOrdemAtiv := PadR(cOrdAtiv,TamSx3("D12_ORDATI")[1])
Return

METHOD SetQtdOri(nQtdOrig) CLASS WMSDTCMovimentosServicoArmazem
	Self:nQtdOrig := nQtdOrig
Return

METHOD SetQtdOri2(nQtdOrig2) CLASS WMSDTCMovimentosServicoArmazem
	Self:nQtdOrig2 := nQtdOrig2
Return

METHOD SetQtdMov(nQtdMovto) CLASS WMSDTCMovimentosServicoArmazem
	Self:nQtdMovto := nQtdMovto
Return

METHOD SetQtdMov2(nQtdMovto2) CLASS WMSDTCMovimentosServicoArmazem
	Self:nQtdMovto2 := nQtdMovto2
Return

METHOD SetQtdLid(nQtdLida) CLASS WMSDTCMovimentosServicoArmazem
	Self:nQtdLida := nQtdLida
Return

METHOD SetQtdLid2(nQtdLida2) CLASS WMSDTCMovimentosServicoArmazem
	Self:nQtdLida2 := nQtdLida2
Return

METHOD SetQuant(nQuant) CLASS WMSDTCMovimentosServicoArmazem
	Self:nQuant := nQuant
Return

METHOD SetCodVol(cCodVolume) CLASS WMSDTCMovimentosServicoArmazem
	Self:cCodVolume := PadR(cCodVolume, TamSx3("D12_CODVOL")[1])
Return

METHOD SetMapTip(cMapaTipo) CLASS WMSDTCMovimentosServicoArmazem
	Self:cMapaTipo := PadR(cMapaTipo, TamSx3("D12_MAPTIP")[1])
Return

METHOD SetRhFunc(cRhFuncao) CLASS WMSDTCMovimentosServicoArmazem
	Self:cRhFuncao := PadR(cRhFuncao, TamSx3("D12_RHFUNC")[1])
Return

METHOD SetLibPed(cLibPed) CLASS WMSDTCMovimentosServicoArmazem
	Self:cLibPed := PadR(cLibPed, TamSx3("D12_LIBPED")[1])
Return

METHOD SetPriori(cPriori) CLASS WMSDTCMovimentosServicoArmazem
	Self:cPriori := PadR(cPriori, TamSx3("D12_PRIORI")[1])
Return

METHOD SetSeqPrio(cSeqPrior) CLASS WMSDTCMovimentosServicoArmazem
	Self:cSeqPrior := PadR(cSeqPrior, TamSx3("D12_SEQPRI")[1])
Return

METHOD SetDataIni(dDtInicio) CLASS WMSDTCMovimentosServicoArmazem
	Self:dDtInicio := dDtInicio
Return

METHOD SetHoraIni(cHrInicio) CLASS WMSDTCMovimentosServicoArmazem
	Self:cHrInicio := PadR(cHrInicio, TamSx3("D12_HORINI")[1])
Return

METHOD SetDataFim(dDtFinal) CLASS WMSDTCMovimentosServicoArmazem
	Self:dDtFinal := dDtFinal
Return

METHOD SetHoraFim(cHrFinal) CLASS WMSDTCMovimentosServicoArmazem
	Self:cHrFinal := PadR(cHrFinal, TamSx3("D12_HORFIM")[1])
Return

METHOD SetRecHum(cRecHumano) CLASS WMSDTCMovimentosServicoArmazem
	Self:cRecHumano := PadR(cRecHumano, TamSx3("D12_RECHUM")[1])
Return

METHOD SetRecFis(cRecFisico) CLASS WMSDTCMovimentosServicoArmazem
	Self:cRecFisico := PadR(cRecFisico, TamSx3("D12_RECFIS")[1])
Return

METHOD SetAnomal(cAnomalia) CLASS WMSDTCMovimentosServicoArmazem
	Self:cAnomalia := PadR(cAnomalia, TamSx3("D12_ANOMAL")[1])
Return

METHOD SetRecCon(cRecConf) CLASS WMSDTCMovimentosServicoArmazem
	Self:cRecConf := PadR(cRecConf, TamSx3("D12_RECCON")[1])
Return

METHOD SetRecEmb(cRecEmbal) CLASS WMSDTCMovimentosServicoArmazem
	Self:cRecEmbal := PadR(cRecEmbal, TamSx3("D12_RECEMB")[1])
Return

METHOD SetQtdErro(nQtdErro) CLASS WMSDTCMovimentosServicoArmazem
	Self:nQtdErro := nQtdErro
Return

METHOD SetMntVol(cMntVol) CLASS WMSDTCMovimentosServicoArmazem
	Self:cMntVol := PadR(cMntVol, TamSx3("D12_MNTVOL")[1])
Return

METHOD SetDisSep(cDisSep) CLASS WMSDTCMovimentosServicoArmazem
	Self:cDisSep := PadR(cDisSep, TamSx3("D12_DISSEP")[1])
Return

METHOD SetAtuEst(cAtuEst) CLASS WMSDTCMovimentosServicoArmazem
	Self:cAtuEst := PadR(cAtuEst, TamSx3("D12_ATUEST")[1])
Return

METHOD SetOcorre(cOcorre) CLASS WMSDTCMovimentosServicoArmazem
	Self:cOcorre := PadR(cOcorre, TamSx3("D12_OCORRE")[1])
Return

METHOD SetRecD12(aRecD12) CLASS WMSDTCMovimentosServicoArmazem
	Self:aRecD12 := aRecD12
Return

METHOD SetLibD12(aLibD12) CLASS WMSDTCMovimentosServicoArmazem
	Self:oOrdServ:aLibD12 := aLibD12
Return

METHOD SetWmsReab(aWmsReab) CLASS WMSDTCMovimentosServicoArmazem
	Self:aWmsReab := aWmsReab
Return

METHOD SetRadioF(cRadioF) CLASS WMSDTCMovimentosServicoArmazem
	Self:cRadioF := PadR(cRadioF, TamSx3("D12_RADIOF")[1])
Return

METHOD SetArmInv(cArmInv) CLASS WMSDTCMovimentosServicoArmazem
	Self:cArmInv := PadR(cArmInv, TamSx3("D12_LOCORI")[1])
Return

METHOD SetEndInv(cEndInv) CLASS WMSDTCMovimentosServicoArmazem
	Self:cEndInv := PadR(cEndInv, TamSx3("D12_ENDORI")[1])
Return

METHOD SetAgluti(cAgluti) CLASS WMSDTCMovimentosServicoArmazem
	Self:cAgluti := PadR(cAgluti, TamSx3("D12_AGLUTI")[1])
Return

METHOD SetNumOcor(cNumOcor) CLASS WMSDTCMovimentosServicoArmazem
	Self:cNumOcor := PadR(cNumOcor, TamSx3("D12_NUMERO")[1])
Return

METHOD SetSolImpE(cSolImpEti) CLASS WMSDTCMovimentosServicoArmazem
	Self:cSolImpEti := PadR(cSolImpEti, TamSx3("D12_IMPETI")[1])
Return

METHOD SetOrdAglu(aOrdAglu) CLASS WMSDTCMovimentosServicoArmazem
	Self:aOrdAglu := aOrdAglu
Return

METHOD SetErro(cErro) CLASS WMSDTCMovimentosServicoArmazem
	Self:cErro := cErro
Return

METHOD SetPrAuto(cPrAuto) CLASS WMSDTCMovimentosServicoArmazem
	Self:cPrAuto := cPrAuto
Return

METHOD SetBxEsto(cBxEsto) CLASS WMSDTCMovimentosServicoArmazem
	Self:cBxEsto := cBxEsto
Return

METHOD SetLog(cLog) CLASS WMSDTCMovimentosServicoArmazem
	Self:cLog := cLog
Return

METHOD SetUsuArm(lUsuArm) CLASS WMSDTCMovimentosServicoArmazem
	Self:lUsuArm := lUsuArm
Return

//-----------------------------------
// Getters
//-----------------------------------
METHOD GetIdDCF() CLASS WMSDTCMovimentosServicoArmazem
Return Self:oOrdServ:GetIdDCF()

METHOD GetSequen() CLASS WMSDTCMovimentosServicoArmazem
Return Self:oOrdServ:GetSequen()

METHOD GetIdMovto() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cIdMovto

METHOD GetIdOpera() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cIdOpera

METHOD GetOrdAtiv() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cOrdemAtiv

METHOD GetStatus() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cStatus

METHOD GetIdUnit() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cIdUnitiz

METHOD GetCodVol() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cCodVolume

METHOD GetPriori() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cPriori

METHOD GetRadioF() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cRadioF

METHOD GetSeqPrio() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cSeqPrior

METHOD GetQtdMov() CLASS WMSDTCMovimentosServicoArmazem
Return Self:nQtdMovto

METHOD GetQtdMov2() CLASS WMSDTCMovimentosServicoArmazem
Return Self:nQtdMovto2

METHOD GetQtdLid() CLASS WMSDTCMovimentosServicoArmazem
Return Self:nQtdLida

METHOD GetQtdLid2() CLASS WMSDTCMovimentosServicoArmazem
Return Self:nQtdLida2

METHOD GetQuant() CLASS WMSDTCMovimentosServicoArmazem
Return Self:nQuant

METHOD GetDataIni() CLASS WMSDTCMovimentosServicoArmazem
Return Self:dDtInicio

METHOD GetHoraIni() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cHrInicio

METHOD GetDataFim() CLASS WMSDTCMovimentosServicoArmazem
Return Self:dDtFinal

METHOD GetHoraFim() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cHrFinal

METHOD GetRecHum() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cRecHumano

METHOD GetRecFis() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cRecFisico

METHOD GetLibPed() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cLibPed

METHOD GetMapSep() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cMapaSep

METHOD GetMapaTip() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cMapaTipo

METHOD GetRhFunc() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cRhFuncao

METHOD GetOcorre() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cOcorre

METHOD GetRecCon() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cRecConf

METHOD GetQtdErro() CLASS WMSDTCMovimentosServicoArmazem
Return Self:nQtdErro

METHOD GetMntVol() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cMntVol

METHOD GetDisSep() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cDisSep

METHOD GetAtuEst() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cAtuEst

METHOD GetEndCon() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cEndConf

METHOD GetArrCol() CLASS WMSDTCMovimentosServicoArmazem
Return Self:aColetor

METHOD GetArrConf() CLASS WMSDTCMovimentosServicoArmazem
Return Self:aConfEnd

METHOD GetArrDes() CLASS WMSDTCMovimentosServicoArmazem
Return Self:aConfDes

METHOD GetRecno() CLASS WMSDTCMovimentosServicoArmazem
Return Self:nRecno

METHOD GetErro() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cErro

METHOD IniArrCol() CLASS WMSDTCMovimentosServicoArmazem
	Self:aColetor := {}
Return

METHOD IniArrConf() CLASS WMSDTCMovimentosServicoArmazem
	Self:aConfEnd := {}
Return

METHOD IniArrDes() CLASS WMSDTCMovimentosServicoArmazem
	Self:aConfDes := {}
Return

METHOD GetArmInv() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cArmInv

METHOD GetEndInv() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cEndInv

METHOD GetAgluti() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cAgluti

METHOD GetNumOcor() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cNumOcor

METHOD GetSolImpE() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cSolImpEti

METHOD GetOrdAglu() CLASS WMSDTCMovimentosServicoArmazem
Return Self:aOrdAglu

METHOD GetPrAuto() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cPrAuto

METHOD GetBxEsto() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cBxEsto
//--------------------------------------------------
/*/{Protheus.doc} AssignD12
Atribui os dados as propriedades
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD AssignD12() CLASS WMSDTCMovimentosServicoArmazem
Local lRet       := .T.
Local aAtividade := {}
Local aExOrigem  := {}
Local aExDestino := {}
Local lNoExcec   := .T.
Local nAtividade := 0
Local cIdMovto   := ""
Local nRecnoD12  := 0
Local nContMov   := 0
Local nI         := 0
Local nPos       := 0
Local nQtSol     := 0
Local nOrdTar    := 0
Local nOrdPrd    := 0
Local aAgluMov   := {}
Local aAgluLot   := {}
Local aProduto   := {}
Local nRecnoDCF  := Self:oOrdServ:GetRecno()
Local nRegraWMS  := Self:oOrdServ:GetRegra()
Local cNoExOri   := ""
Local cNoExDes   := ""

	// Gera IDMOVTO
	cIdMovto   := GetSX8Num('D12', 'D12_IDMOV')
	ConfirmSx8()
	// Atribui identificador de movimento
	Self:SetIdMovto(cIdMovto)
	// Excecao endereco origem
	aExOrigem  := Self:oMovEndOri:GetArrExce()
	// Excecao endereco destino
	aExDestino := Self:oMovEndDes:GetArrExce()
	// Carrega as atividades da tarefa
	Self:oMovTarefa:SetTarefa(Self:oMovServic:GetTarefa())
	Self:oMovTarefa:TarefaAtiv()
	Self:cOrdMov := "1" // Primeira Atividade
	Self:cAtuEst := "2" // Atividade não atualiza estoque
	aAtividade := Self:oMovTarefa:GetArrAti()
	// Quando documentos aglutinados
	If !Empty(Self:aOrdAglu)
		//Realiza o rateio para a tarefa da quantidade total solicitada dentre os ID DCF que estão no array,
		//determinando neste momento quanto de cada ID DCF que será atendido pela quantidade total deste movimento
		nQtSol := Self:nQtdMovto

		nOrdPrd := Self:oOrdServ:nProduto
		nOrdTar := Self:oOrdServ:nTarefa
		For nI := 1 To Len(Self:aOrdAglu)
			aAgluMov := Self:aOrdAglu[nI][POSTAREFA][nOrdPrd][nOrdTar]
			// Reserva um novo array para os lotes que podem ser atendidos para o primeiro item
			// Exemplo de rateio para dois documentos DOC 01 e DOC 02 ambos com 5 unidades:
			//  MOV01 -> FILHO-01 -> LOTE A -> 2
			//                       DOC 01 -> 2 -> Sobram 3
			//  MOV02 -> FILHO-01 -> LOTE B -> 2
			//                       DOC 01 -> 2 -> Sobram 1
			//  MOV03 -> FILHO-01 -> LOTE A -> 6
			//                       DOC 01 -> 1 -> Sobram 0
			//                       DOC 02 -> 5 -> Sobram 0
			// Somando está gerando LOTE A -> 8 e LOTE B -> 2
			// Ao executar o segundo movimento vai tentar atender com os lotes na ordem,
			// forçando o rateio dos demais produtos serem para os lotes errados nos documentos
			// pois o rateio seria forçado a ser DOC 01 -> 5 e DOC 02 -> 3 + 2
			If nOrdPrd == 1
				If Len(aAgluMov) <= POSQTDMOV
					AAdd(aAgluMov,{})
				EndIf
			Else
				If Len(aAgluMov) <= POSQTDMOV
					// Copia o rateio de lotes para os outros produtos filhos
					aAgluLot := Self:aOrdAglu[nI][POSTAREFA][1][nOrdTar][POSQTDMOV+1]
					aAgluLot := AClone(aAgluLot)
					aProduto := Self:oOrdServ:oProdLote:GetArrProd()
					// Reserva uma linha para a quantidade já atendida para os demais produtos para o lote
					aEval(aAgluLot, {|x| x[3] := ((x[3]/aProduto[1][2])*(aProduto[nOrdPrd][2])), AAdd(x,0)})
					AAdd(aAgluMov,aAgluLot)
				EndIf
			EndIf
			If (aAgluMov[POSQTDSOL] - aAgluMov[POSQTDATD]) > 0
				aAgluMov[POSIDDCF] := Self:oOrdServ:GetIdDCF()
				If nOrdPrd == 1
					If nQtSol > (aAgluMov[POSQTDSOL] - aAgluMov[POSQTDATD])
						nQtSol -= (aAgluMov[POSQTDSOL] - aAgluMov[POSQTDATD])
						aAgluMov[POSQTDMOV] := (aAgluMov[POSQTDSOL] - aAgluMov[POSQTDATD]) //Utiliza todo o saldo
					Else
						aAgluMov[POSQTDMOV] := nQtSol
						nQtSol := 0
					EndIf
					// Grava o total atendido
					aAgluMov[POSQTDATD] += aAgluMov[POSQTDMOV]
					// Grava o rateio por lote para o primeiro produto
					If (nPos := AScan(aAgluMov[POSQTDMOV+1],{|x| x[1]+x[2] == Self:oMovPrdLot:GetLoteCtl()+Self:oMovPrdLot:GetNumLote()})) > 0
						aAgluMov[POSQTDMOV+1][nPos][3] += aAgluMov[POSQTDMOV]
					Else
						 AAdd(aAgluMov[POSQTDMOV+1],{Self:oMovPrdLot:GetLoteCtl(),Self:oMovPrdLot:GetNumLote(),aAgluMov[POSQTDMOV]})
					EndIf

					If nQtSol == 0
						Exit
					EndIf
				Else
					// Deve fazer o rateio levando em consideração os lotes rateados para o primeiro produto
					nPos := AScan(aAgluMov[POSQTDMOV+1],{|x| x[1]+x[2] == Self:oMovPrdLot:GetLoteCtl()+Self:oMovPrdLot:GetNumLote()})
					If nPos > 0
						aAgluLot := aAgluMov[POSQTDMOV+1][nPos]
						If nQtSol > (aAgluLot[3] - aAgluLot[4])
							nQtSol -= (aAgluLot[3] - aAgluLot[4])
							aAgluMov[POSQTDMOV] := (aAgluLot[3] - aAgluLot[4]) //Utiliza todo o saldo
						Else
							aAgluMov[POSQTDMOV] := nQtSol
							nQtSol := 0
						EndIf
						// Grava o total atendido
						aAgluLot[4] += aAgluMov[POSQTDMOV]
						aAgluMov[POSQTDATD] += aAgluMov[POSQTDMOV]

						If nQtSol == 0
							Exit
						EndIf
					EndIf
				EndIf
			EndIf
		Next nI
	EndIf
	// Atividades
	For nAtividade := 1 To Len(aAtividade)
		Self:oMovTarefa:SetOrdem(aAtividade[nAtividade][1])
		Self:oMovTarefa:LoadData()
		// Valida Excecoes
		lNoExcec := .T.
		If Self:oMovServic:GetTipo() == "1" // Nas Entradas, verifica as Excecoes nos Enderecos Destino (Ex.: DOCA->Picking)
			lNoExcec := AScan(aExDestino, Self:oMovTarefa:GetAtivid()) == 0
		ElseIf Self:oMovServic:GetTipo() == "2" // Nas Saidas, verifica as Excecoes nos Enderecos Origem (Ex.: Picking->DOCA)
			lNoExcec := AScan(aExOrigem, Self:oMovTarefa:GetAtivid()) == 0
		ElseIf Self:oMovServic:GetTipo() == "3" // Nos Movtos.Internos, verifica as Excecoes nos Enderecos Destino ou Origem
			// Valida excessões
			If Len(aAtividade) > 1 .And. nAtividade == 1 // Se possuir mais de uma atividade, e for a primeira, deve verificar apenas na origem
				lNoExcec := AScan(aExOrigem, Self:oMovTarefa:GetAtivid()) == 0
			ElseIf Len(aAtividade) > 1                   // Se possuir mais de uma atividade, e não for a primeira, deve verificar apenas no destino
				lNoExcec := AScan(aExDestino, Self:oMovTarefa:GetAtivid()) == 0
			ElseIf Len(aAtividade) == 1                  // Se possuir uma unica atividade, deve verificar se há excessão na origem e/ou no destino
				lNoExcec := (AScan(aExOrigem, Self:oMovTarefa:GetAtivid()) == 0 .Or. AScan(aExDestino, Self:oMovTarefa:GetAtivid()) == 0)
			EndIf
		EndIf
		If lNoExcec // Se nao houverem excecoes
			Self:cRadioF := IIf(Empty(Self:oMovTarefa:GetRadioF()),"2",Self:oMovTarefa:GetRadioF())
			Self:RecordD12()
			Self:cOrdMov := "2" // Atividade Intermediaria
			nRecnoD12    := Self:nRecno
			nContMov++
		Else
			If Self:oMovServic:GetTipo() == "1"
				cNoExDes += IIf(Empty(cNoExDes),Alltrim(Self:oMovEndDes:GetEnder())," ,"+Alltrim(Self:oMovEndDes:GetEnder()))
			ElseIf Self:oMovServic:GetTipo() == "2"
				cNoExOri += IIf(Empty(cNoExOri),Alltrim(Self:oMovEndOri:GetEnder())," ,"+Alltrim(Self:oMovEndOri:GetEnder()))
			ElseIf Self:oMovServic:GetTipo() == "3"
				cNoExDes += IIf(Empty(cNoExDes),Alltrim(Self:oMovEndDes:GetEnder())," ,"+Alltrim(Self:oMovEndDes:GetEnder()))
				cNoExOri += IIf(Empty(cNoExOri),Alltrim(Self:oMovEndOri:GetEnder())," ,"+Alltrim(Self:oMovEndOri:GetEnder()))
			EndIf
		EndIf
	Next
	// Quando documentos aglutinados
	If !Empty(Self:aOrdAglu)
		// Zera as quantidades distribuídas nesta movimentação
		For nI := 1 To Len(Self:aOrdAglu)
			Self:aOrdAglu[nI][POSTAREFA][nOrdPrd][nOrdTar][POSQTDMOV] := 0
		Next nI
	EndIf
	// Verifica se foram criadas atividades
	If !Empty(nRecnoD12)
		Self:GoToD12(nRecnoD12)

		If Self:oMovServic:ChkSepara()
			// Efetua o ajuste na tabela de liberação de pedidos (SC9)
			// Cria tabelas:
			// Montagem de volumes
			// Distribuição da separação
			// Conferência expedição
			If Self:oOrdServ:GetOrigem() != "DH1" .And. (Self:oMovServic:ChkMntVol() .Or. Self:oMovServic:ChkConfExp() .Or. Self:oMovServic:ChkDisSep())
				// Cria os processos de expedição
				lRet := Self:UpdExpedic()
			EndIf
		EndIf

		If lRet
			If nContMov > 1
				Self:cOrdMov := "3" // Ultima Atividade
			Else
				Self:cOrdMov := "4" // Ultima e Primeira Atividade
			EndIf
			If Self:oMovServic:ChkMovEst()
				Self:cAtuEst := "1" // Ultima tarefa atualiza estoque
			EndIf
			Self:UpdateD12()
		EndIf
		Self:oOrdServ:GoToDCF(nRecnoDCF) // Recarrega a DCF original quando aglutina tarefas
		Self:oOrdServ:SetRegra(nRegraWMS) // Recarrega também a regra WMS, que pode estar em branco no registro da DCF, porém foi definida no processo de separação
	Else
		Self:cErro := WmsFmtMsg(STR0019,{{"[VAR01]",Self:oMovServic:GetTarefa()}}) // Não foi gerado atividade para a tarefa [VAR01]
		If !Empty(cNoExOri)
			Self:cErro += CLRF + WmsFmtMsg(STR0029,{{"[VAR01]",cNoExOri}}) // Verifique as excessoes dos endereços origem ([VAR01])
		EndIf
		If !Empty(cNoExDes)
			Self:cErro += CLRF + WmsFmtMsg(STR0030,{{"[VAR01]",cNoExDes}}) // Verifique as excessoes dos endereços destido ([VAR01])
		EndIf
		lRet := .F.
	EndIf
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} RecordD12
Gravação dos dados D12
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD RecordD12() CLASS WMSDTCMovimentosServicoArmazem
Local lRet      := .T.
Local lAglutina := .F.
Local nQtdNorma := 0
Local nQtdMovto := 0
Local nQtdMovto2:= 0
Local nQtdLida  := 0
Local nQtdLida2 := 0
Local nQtdOrig  := 0
Local nQtdOrig2 := 0
Local nOrdTar   := 0
Local nI        := 0
Local nQtdTotal := 0
Local cIdDCF    := ""
Local cSequen   := ""
Local cIdMovto  := ""
Local cIdOpera  := ""
Local cAliasD12 := ""
Local aAreaD12  := D12->(GetArea())
Local cQuery    := ""
Local oRelacMov := WMSDTCRelacionamentoMovimentosServicoArmazem():New()
	// Armazena informações origem
	cIdDCF          := Self:GetIdDCF()
	cSequen         := Self:GetSequen()
	cIdMovto        := Self:cIdMovto
	cIdOpera        := GetSx8Num('D12','D12_IDOPER'); ConfirmSX8()
	Self:cIdOpera   := cIdOpera
	// Atribui quantidades
	nQtdMovto  := Self:nQtdMovto
	nQtdMovto2 := ConvUm(Self:oMovPrdLot:GetProduto(),Self:nQtdMovto,0,2)
	nQtdLida   := Self:nQtdLida
	nQtdLida2  := ConvUm(Self:oMovPrdLot:GetProduto(),Self:nQtdLida,0,2)

	// Preenche a Sequencia da Carga
	If !Empty(Self:oOrdServ:GetCarga()) .And. Empty(Self:cSeqCarga)
		DAK->(dbSetOrder(1))
		If DAK->(MsSeek(xFilial('DAK')+Self:oOrdServ:GetCarga(), .F.))
			Self:cSeqCarga := DAK->DAK_SEQCAR
		EndIf
	EndIf

	// Posiciona no Registro para Aglutinacao
	nQtdNorma := DLQtdNorma(Self:oMovPrdLot:GetProduto(),Self:oMovEndDes:GetArmazem(),Self:oMovEndDes:GetEstFis(),,.F.)
	// Verifica tipo de aglutinação defido e se não é
	// um movimento de estorno de movimento aglutinado
	If Self:cStatus <> '0' .And.QtdComp(Self:nQtdMovto) < QtdComp(nQtdNorma) .And. Self:oMovTarefa:GetTpAglu() > "1" .And. !Self:lEstAglu .And. !Self:oMovServic:ChkConfer()
		If !Self:oMovTarefa:GetTpAglu() $ "4|5"  .Or. (Self:oMovTarefa:GetTpAglu() $ "4|5" .And. WmsCarga(Self:oOrdServ:GetCarga()))
			cQuery := "SELECT D12.R_E_C_N_O_ RECNOD12"
			cQuery +=  " FROM "+RetSqlName("D12")+" D12"
			cQuery += " WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
			cQuery +=   " AND D12.D12_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
			cQuery +=   " AND D12.D12_PRDORI = '"+Self:oMovPrdLot:GetPrdOri()+"'"
			cQuery +=   " AND D12.D12_LOTECT = '"+Self:oMovPrdLot:GetLoteCtl()+"'"
			cQuery +=   " AND D12.D12_NUMLOT = '"+Self:oMovPrdLot:GetNumLote()+"'"
			cQuery +=   " AND D12.D12_NUMSER = '"+Self:oMovPrdLot:GetNumSer()+"'"
			cQuery +=   " AND D12.D12_LOCORI = '"+Self:oMovEndOri:GetArmazem()+"'"
			cQuery +=   " AND D12.D12_ENDORI = '"+Self:oMovEndOri:GetEnder()+"'"
			cQuery +=   " AND D12.D12_LOCDES = '"+Self:oMovEndDes:GetArmazem()+"'"
			cQuery +=   " AND D12.D12_ENDDES = '"+Self:oMovEndDes:GetEnder()+"'"
			cQuery +=   " AND D12.D12_SERVIC = '"+Self:oMovServic:GetServico()+"'"
			cQuery +=   " AND D12.D12_TAREFA = '"+Self:oMovServic:GetTarefa()+"'"
			cQuery +=   " AND D12.D12_ATIVID = '"+Self:oMovTarefa:GetAtivid()+"'"
			cQuery +=   " AND D12.D12_MAPTIP = '"+Self:cMapaTipo+"'"
			cQuery +=   " AND D12.D12_STATUS IN ('"+Self:cStatus+"','-')"
			cQuery +=   " AND D12.D12_MNTVOL = '"+Self:cMntVol+"'"
			cQuery +=   " AND D12.D12_DISSEP = '"+Self:cDisSep+"'"
			cQuery +=   " AND D12.D12_RADIOF = '"+Self:cRadioF+"'"
			cQuery +=   " AND D12.D12_ORIGEM <> 'D0A'"
			cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
			cQuery +=   " AND D12.D12_QTDMOV  +  " + AllTrim(Str(Self:nQtdMovto)) + " <= " + AllTrim(Str(nQtdNorma))
			If Self:oMovTarefa:GetTpAglu() == "2" // 2 = Aglutina por Documento+Serie
				cQuery += " AND D12.D12_DOC = '"+Self:oOrdServ:GetDocto()+"'"
				If Self:oMovServic:ChkRecebi()
					cQuery += " AND D12.D12_SERIE = '"+Self:oOrdServ:GetSerie()+"'"
				EndIf
			ElseIf Self:oMovTarefa:GetTpAglu() == "3" // 3 = Aglutina por Cliente/Fornecedor+Loja
				cQuery += " AND D12.D12_CLIFOR = '"+Self:oOrdServ:GetCliFor()+"'"
				cQuery += " AND D12.D12_LOJA = '"+Self:oOrdServ:GetLoja()+"'"
			ElseIf Self:oMovTarefa:GetTpAglu() == "4"// 4 = Aglutina por Carga+Sequencia da Carga
				cQuery += " AND D12.D12_CARGA = '"+Self:oOrdServ:GetCarga()+"'"
				cQuery += " AND D12.D12_SEQCAR = '"+Self:cSeqCarga+"'"
			ElseIf Self:oMovTarefa:GetTpAglu() == "5" // 5 = Aglutina por Carga+Sequencia da Carga+Cliente+loja
				cQuery += " AND D12.D12_CARGA = '"+Self:oOrdServ:GetCarga()+"'"
				cQuery += " AND D12.D12_SEQCAR = '"+Self:cSeqCarga+"'"
				cQuery += " AND D12.D12_CLIFOR = '"+Self:oOrdServ:GetCliFor()+"'"
				cQuery += " AND D12.D12_LOJA = '"+Self:oOrdServ:GetLoja()+"'"
			EndIf
			cQuery := ChangeQuery(cQuery)
			cAliasD12 := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
			If (cAliasD12)->(!Eof())
				lAglutina := .T.
				// Verifica se aglutina e posiciona no registro aglutinador
				D12->(dbGoTo((cAliasD12)->RECNOD12))
			EndIf
			(cAliasD12)->(DbCloseArea())
		EndIf
	EndIf
	dbSelectArea('D12')
	// Utiliza o array quando documentos aglutinados
	If !Empty(Self:aOrdAglu)
		// Grava relacionamento movimento servico armazem
		nOrdPrd := Self:oOrdServ:nProduto
		nOrdTar := Self:oOrdServ:nTarefa
		For nI := 1 To Len(Self:aOrdAglu)
			aAgluMov := Self:aOrdAglu[nI][POSTAREFA][nOrdPrd][nOrdTar]

			If aAgluMov[POSQTDMOV] > 0
				cIdDCF     := aAgluMov[POSIDDCF]
				nQtdMovto  := aAgluMov[POSQTDMOV]
				nQtdMovto2 := ConvUm(Self:oMovPrdLot:GetProduto(),nQtdMovto,0,2)

				oRelacMov:SetIdOrig(Iif(lAglutina,D12->D12_IDDCF,cIdDCF))
				oRelacMov:SetIdDCF(Self:aOrdAglu[nI][1])
				oRelacMov:SetIdMovto(Iif(lAglutina,D12->D12_IDMOV,cIdMovto))
				oRelacMov:SetIdOpera(Iif(lAglutina,D12->D12_IDOPER,cIdOpera))
				oRelacMov:SetSequen(Self:aOrdAglu[nI][4])
				If oRelacMov:LoadData()
					oRelacMov:SetQuant(oRelacMov:GetQuant()+nQtdMovto)
					oRelacMov:SetQuant2(oRelacMov:GetQuant2()+nQtdMovto2)
					oRelacMov:UpdateDCR()
				Else
					oRelacMov:SetQuant(nQtdMovto)
					oRelacMov:SetQuant2(nQtdMovto2)
					oRelacMov:RecordDCR()
				EndIf
				nQtdTotal += nQtdMovto
			EndIf
		Next nI
		nQtdMovto := nQtdTotal
		nQtdMovto2 := ConvUm(Self:oMovPrdLot:GetProduto(),nQtdMovto,0,2)
	Else
		// Grava relacionamento movimento servico armazem
		oRelacMov:SetIdOrig(IIf(lAglutina,D12->D12_IDDCF,cIdDCF))
		oRelacMov:SetIdDCF(cIdDCF)
		oRelacMov:SetSequen(cSequen)
		oRelacMov:SetIdMovto(IIf(lAglutina,D12->D12_IDMOV,cIdMovto))
		oRelacMov:SetIdOpera(IIf(lAglutina,D12->D12_IDOPER,cIdOpera))
		If oRelacMov:LoadData()
			oRelacMov:SetQuant(oRelacMov:GetQuant()+nQtdMovto)
			oRelacMov:SetQuant2(oRelacMov:GetQuant2()+nQtdMovto2)
			oRelacMov:UpdateDCR()
		Else
			oRelacMov:SetQuant(nQtdMovto)
			oRelacMov:SetQuant2(nQtdMovto2)
			oRelacMov:RecordDCR()
		EndIf
	EndIf

	If lAglutina
		// Somatorias
		nQtdMovto  += D12->D12_QTDMOV
		nQtdMovto2 += D12->D12_QTDMO2
	EndIf
	// Ajusta quantidades
	nQtdOrig  := nQtdMovto
	nQtdOrig2 := nQtdMovto2
	// Grava dados
	Reclock('D12', !lAglutina)
	If !lAglutina
		//Busca sequencia de execução da OS
		Self:cSeqPrior := Self:oOrdServ:GetSeqPri()
		D12->D12_FILIAL := xFilial("D12")
		D12->D12_IDDCF  := cIdDCF //Self:GetIdDCF()
		D12->D12_IDMOV  := Self:cIdMovto
		D12->D12_IDOPER := Self:cIdOpera
		D12->D12_NUMSEQ := Self:oOrdServ:GetNumSeq()
		D12->D12_SEQUEN := Self:oOrdServ:GetSequen()
		D12->D12_PRDORI := Self:oMovPrdLot:GetPrdOri()
		D12->D12_PRODUT := Self:oMovPrdLot:GetProduto()
		D12->D12_LOTECT := Self:oMovPrdLot:GetLoteCtl()
		D12->D12_NUMLOT := Self:oMovPrdLot:GetNumLote()
		D12->D12_NUMSER := Self:oMovPrdLot:GetNumSer()
		D12->D12_CODVOL := Self:cCodVolume
		D12->D12_IDVOLU := Self:cIdVolume
		D12->D12_IDUNIT := Self:cIdUnitiz
		D12->D12_ORIGEM := Self:oOrdServ:GetOrigem()
		D12->D12_DOC    := Self:oOrdServ:GetDocto()
		D12->D12_SDOC   := Self:oOrdServ:GetSerie() // Self:oOrdServ:GetSDoc()
		D12->D12_CLIFOR := Self:oOrdServ:GetCliFor()
		D12->D12_LOJA   := Self:oOrdServ:GetLoja()
		D12->D12_SERIE  := Self:oOrdServ:GetSerie()
		D12->D12_CARGA  := Self:oOrdServ:GetCarga()
		D12->D12_CODREC := Self:oOrdServ:GetCodRec()
		D12->D12_SEQCAR := Self:cSeqCarga
		// Muda o status do movimento para posterior analise da regra de convoca
		If ValType(Self:oOrdServ:aLibD12)=="A" .And. !Self:lEstAglu
			D12->D12_STATUS := "-"
		Else
			D12->D12_STATUS := Self:cStatus
		EndIf
		D12->D12_DTGERA := Self:dDtGeracao
		D12->D12_HRGERA := Self:cHrGeracao
		D12->D12_SEQPRI := Self:cSeqPrior
		D12->D12_PRIORI := Self:cPriori
		D12->D12_SERVIC := Self:oMovServic:GetServico()
		D12->D12_TAREFA := Self:oMovServic:GetTarefa()
		D12->D12_ORDTAR := Self:oMovServic:GetOrdem()
		D12->D12_LIBPED := Self:cLibPed
		D12->D12_ATIVID := Self:oMovTarefa:GetAtivid()
		D12->D12_ORDATI := Self:oMovTarefa:GetOrdem()
		D12->D12_RHFUNC := Self:oMovTarefa:GetFuncao()
		D12->D12_RECFIS := Self:oMovTarefa:GetTpRec()
		D12->D12_RADIOF := Self:cRadioF
		D12->D12_PRAUTO := Self:cPrAuto
		D12->D12_QTDLID := Self:nQtdLida
		D12->D12_QTDLI2 := Self:nQtdLida2
		D12->D12_TM     := "0"
		D12->D12_LOCORI := Self:oMovEndOri:GetArmazem()
		D12->D12_ENDORI := Self:oMovEndOri:GetEnder()
		D12->D12_LOCDES := Self:oMovEndDes:GetArmazem()
		D12->D12_ENDDES := Self:oMovEndDes:GetEnder()
		D12->D12_DATINI := Self:dDtInicio
		D12->D12_HORINI := Self:cHrInicio
		D12->D12_DATFIM := Self:dDtFinal
		D12->D12_HORFIM := Self:cHrFinal
		D12->D12_RECHUM := Self:cRecHumano
		D12->D12_ORIGEM := Self:oOrdServ:GetOrigem()
		D12->D12_ANOMAL := Self:cAnomalia
		D12->D12_MAPSEP := Self:cMapaSep
		D12->D12_MAPCON := Self:cMapaCon
		D12->D12_MAPTIP := Self:cMapaTipo
		D12->D12_RECCON := Self:cRecConf
		D12->D12_RECEMB := Self:cRecEmbal
		D12->D12_ENDCON := Self:cEndConf
		D12->D12_OCORRE := Self:cOcorre
		D12->D12_QTDERR := Self:nQtdErro
		D12->D12_MNTVOL := Self:cMntVol
		D12->D12_DISSEP := Self:cDisSep
		D12->D12_ORDMOV := Self:cOrdMov
		D12->D12_ATUEST := Self:cAtuEst
		D12->D12_BXESTO := Self:cBxEsto
		D12->D12_AGLUTI := Self:cAgluti
		D12->D12_IMPETI := Self:oMovServic:GetSolImpE()
	EndIf
	// Quantidade
	D12->D12_QTDORI := nQtdOrig
	D12->D12_QTDOR2 := nQtdOrig2
	D12->D12_QTDMOV := nQtdMovto
	D12->D12_QTDMO2 := nQtdMovto2
	D12->D12_QTDLID := nQtdLida
	D12->D12_QTDLI2 := nQtdLida2
	D12->D12_NUMERO := Self:cNumOcor
	D12->D12_LOG    := Self:cLog
	D12->(MsUnLock())
	// Inclui movimento para analise de regra de convocação quando não for um
	// estorno de movimento aglutinado
	If ValType(Self:oOrdServ:aLibD12)=="A" .And. !Self:lEstAglu
		AAdd(Self:aRecD12, {Self:cStatus, D12->(Recno()),D12->D12_LOCORI, D12->D12_SERVIC," ",D12->D12_PRODUT})
	EndIf
	// Grava Recno da D12
	Self:nRecno := D12->(Recno())
	// Ponto de Entrada WMSPOSDCF apos as gravacoes
	// Recebe o recno da D12 criada
	// Recebe o recno da DCF da D12 criada
	If ExistBlock('WMSPOSD12')
		ExecBlock('WMSPOSD12',.F.,.F.,{Self:nRecno,Self:oOrdServ:GetRecno()})
	EndIf
	RestArea(aAreaD12)
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} UpdateD12
Atualiza a movimentação D12
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD UpdateD12(lMsUnLock) CLASS WMSDTCMovimentosServicoArmazem
Local lRet       := .T.
Local aAreaD12   := D12->(GetArea())

Default lMsUnLock := .T.

	Self:nQtdMovto2 := ConvUm(Self:oMovPrdLot:GetProduto(),Self:nQtdMovto,0,2)
	Self:nQtdLida2  := ConvUm(Self:oMovPrdLot:GetProduto(),Self:nQtdLida,0,2)
	Self:nQtdOrig2  := ConvUm(Self:oMovPrdLot:GetProduto(),Self:nQtdOrig,0,2)
	// Garante que a D12 está posicionada
	D12->(dbGoTo(Self:GetRecno()))
	// Grava dados
	Reclock('D12', .F.)
	D12->D12_IDDCF  := Self:GetIdDCF()
	D12->D12_LOTECT := Self:oMovPrdLot:GetLoteCtl()
	D12->D12_NUMLOT := Self:oMovPrdLot:GetNumLote()
	D12->D12_NUMSER := Self:oMovPrdLot:GetNumSer()
	D12->D12_CODVOL := Self:cCodVolume
	D12->D12_IDVOLU := Self:cIdVolume
	D12->D12_IDUNIT := Self:cIdUnitiz
	D12->D12_STATUS := Self:cStatus
	D12->D12_SEQPRI := Self:cSeqPrior
	D12->D12_PRIORI := Self:cPriori
	D12->D12_RHFUNC := Self:oMovTarefa:GetFuncao()
	D12->D12_RECFIS := Self:oMovTarefa:GetTpRec()
	D12->D12_RADIOF := Self:cRadioF
	D12->D12_QTDORI := Self:nQtdOrig
	D12->D12_QTDOR2 := Self:nQtdOrig2
	D12->D12_QTDMOV := Self:nQtdMovto
	D12->D12_QTDMO2 := Self:nQtdMovto2
	D12->D12_QTDLID := Self:nQtdLida
	D12->D12_QTDLI2 := Self:nQtdLida2
	D12->D12_LOCORI := Self:oMovEndOri:GetArmazem()
	D12->D12_ENDORI := Self:oMovEndOri:GetEnder()
	D12->D12_LOCDES := Self:oMovEndDes:GetArmazem()
	D12->D12_ENDDES := Self:oMovEndDes:GetEnder()
	D12->D12_DATINI := Self:dDtInicio
	D12->D12_HORINI := Self:cHrInicio
	D12->D12_DATFIM := Self:dDtFinal
	D12->D12_HORFIM := Self:cHrFinal
	D12->D12_RECHUM := Self:cRecHumano
	D12->D12_ANOMAL := Self:cAnomalia
	D12->D12_MAPSEP := Self:cMapaSep
	D12->D12_MAPCON := Self:cMapaCon
	D12->D12_MAPTIP := Self:cMapaTipo
	D12->D12_RECCON := Self:cRecConf
	D12->D12_RECEMB := Self:cRecEmbal
	D12->D12_ENDCON := Self:cEndConf
	D12->D12_OCORRE := Self:cOcorre
	D12->D12_QTDERR := Self:nQtdErro
	D12->D12_MNTVOL := Self:cMntVol
	D12->D12_DISSEP := Self:cDisSep
	D12->D12_ORDMOV := Self:cOrdMov
	D12->D12_ATUEST := Self:cAtuEst
	D12->D12_PRAUTO := Self:cPrAuto
	D12->D12_NUMERO := Self:cNumOcor
	D12->D12_IMPETI := Self:cSolImpEti
	D12->D12_AGLUTI := IIf(Self:HasAgluAti(),"1","2")
	D12->D12_LOG    := Self:cLog
	D12->D12_DOC    := Self:oOrdServ:GetDocto()
	D12->D12_SDOC   := Self:oOrdServ:GetSerie() // Self:oOrdServ:GetSDoc()
	D12->D12_CLIFOR := Self:oOrdServ:GetCliFor()
	D12->D12_LOJA   := Self:oOrdServ:GetLoja()
	D12->D12_SERIE  := Self:oOrdServ:GetSerie()
	D12->D12_CARGA  := Self:oOrdServ:GetCarga()
	D12->D12_CODREC := Self:oOrdServ:GetCodRec()
	D12->D12_SEQCAR := Self:cSeqCarga
	D12->(dbCommit())
	If lMsUnLock
		D12->(MsUnLock())
	EndIf
	RestArea(aAreaD12)
Return lRet

//--------------------------------------------------
/*/{Protheus.doc} DeleteD12
Exclusão do registro D12
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD DeleteD12() CLASS WMSDTCMovimentosServicoArmazem
Local lRet     := .T.
Local aAreaD12 := D12->(GetArea())
	// Grava dados
	D12->(dbGoTo(Self:GetRecno()))
	Reclock('D12', .F.)
	D12->(DbDelete())
	D12->(MsUnlock())
	RestArea(aAreaD12)
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} IsUltAtiv
Verifica se é a ultima atividade
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD IsUltAtiv() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cOrdMov $ "3|4"
//--------------------------------------------------
/*/{Protheus.doc} IsPriAtiv
Verifica se é a primeira atividade
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD IsPriAtiv() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cOrdMov $ "1|4"
//--------------------------------------------------
/*/{Protheus.doc} IsUpdEst
Verifica se atividades atualiza estoque
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD IsUpdEst() CLASS WMSDTCMovimentosServicoArmazem
Return Self:cAtuEst == "1"
//--------------------------------------------------
/*/{Protheus.doc} HasUsrAtv
Verifica se tem usuário ativo
@author felipe.m
@since 23/12/2014
@version 1.0
@param cRecHum, character, (Código do recurso humano)
@param cFuncao, character, (Código da função)
@param cUsuArma, character, (Código do usuário)
@example
(examples)
@see (links_or_references)
/*/
//--------------------------------------------------
METHOD HasUsrAtv(cRecHum,cFuncao,cUsuArma) CLASS WMSDTCMovimentosServicoArmazem
Local aAreaD12  := D12->(GetArea())
Local lRet      := .F.
Local cQuery    := ""
Local cAliasD12 := ""
Local cRecD12   := AllTrim(Str(Self:GetRecno()))
Local nCnt      := 0
	For nCnt := 1 To Len(Self:aColetor)
		cRecD12 := cRecD12+","+AllTrim(Str(Self:aColetor[nCnt,1]))
	Next
	cQuery := "SELECT D12.R_E_C_N_O_ RECD12"
	cQuery +=  " FROM "+RetSqlName('D12')+" D12"
	cQuery += " WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery += " AND D12.D12_SERVIC = '"+Self:oMovServic:GetServico()+"'"
	cQuery += " AND D12.D12_TAREFA = '"+Self:oMovTarefa:GetTarefa()+"'"
	cQuery += " AND D12.D12_ATIVID = '"+Self:oMovTarefa:GetAtivid()+"'"
	cQuery += " AND D12.D12_STATUS = '3'"
	cQuery += " AND D12.D12_ORDTAR = '"+Self:oMovServic:GetOrdem()+"'"
	cQuery += " AND D12.D12_ORDATI = '"+Self:oMovTarefa:GetOrdem()+"'"
	cQuery += " AND D12.D12_RECHUM = '"+cRecHum+"'"
	cQuery += " AND D12.D12_RHFUNC = '"+cFuncao+"'"
	If !Empty(cUsuArma)
		cQuery += " AND D12.D12_LOCORI = '"+cUsuArma+"'"
	EndIf
	cQuery += " AND D12.D_E_L_E_T_ = ' '"
	cQuery += " AND D12.R_E_C_N_O_ NOT IN ("+cRecD12+")"
	cQuery := ChangeQuery(cQuery)
	cAliasD12 := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
	If (cAliasD12)->(!Eof())
		lRet := .T.
	EndIf
	(cAliasD12)->(DbCloseArea())
	RestArea(aAreaD12)
Return lRet

//--------------------------------------------------
/*/{Protheus.doc} OrdColetor
Ordem coletor
@author felipe.m
@since 23/12/2014
@version 1.0
@param nOriDest, numérico, (Descrição do parâmetro)
/*/
//--------------------------------------------------
METHOD OrdColetor(nOriDest) CLASS WMSDTCMovimentosServicoArmazem
Local aAux := {}
Local i
Local nWmsMDes  := SuperGetMV('MV_WMSMDES',.F.,0)
Local aColetorX := aClone(Self:aColetor)

Default nOriDest := 1

	If nWmsMDes == 0
		// ordenação por endereço destino
		ASort(aColetorX,,,{|x,y| x[5]+x[6]+x[7]+x[8] < y[5]+y[6]+y[7]+y[8]})

		For i:= 1 to Len(aColetorX)

			// para produtos+lote+sublote no mesmo endereco destino faz o agrupamento somando as quantidades.
			If nOriDest == 1
				nAux := aScan(aAux,{|x|x[5]+x[6]+x[7]+x[8] == aColetorX[i][5]+aColetorX[i][6]+aColetorX[i][7]+aColetorX[i][8] })
			Else
				nAux := aScan(aAux,{|x|x[4]+x[6]+x[7]+x[8] == aColetorX[i][4]+aColetorX[i][6]+aColetorX[i][7]+aColetorX[i][8] })
			EndIf
			If nAux == 0
				aAdd(aAux,aColetorX[i])
			Else
				aAux[nAux][9] += aColetorX[i][9]
			EndIf

			aDel(aColetorX,i) // apaga do array o registro que ja foi gravado no array auxiliar
			aSize(aColetorX,Len(aColetorX)-1)   //exclui fisicamente o registro, reordenando o array

			If Len(aColetorX) > 0
				i--   // como eh eliminado cada registro do array apanhe, decrementa o contador
			Else
				Exit // quando todos os registros ja estiverem reordenados no array auxiliar, sai fora do FOR
			EndIf
		Next i

	ElseIf nWmsMDes == 1 // ordenacao inversa do apanhe agrupando por endereco destino iguais
		aSort(aColetorX,,,{|x,y| x[2] > y[2]}) //1o ordena no inverso do apanhe
		// monta array auxiliar agrupando por endereco destino
		aAux := {}
		cEndDest := ''
		For i:= 1 To Len(aColetorX)

			nReg := aScan(aColetorX,{|x|x[5] == cEndDest }) // verifica se tem algum registro com o mesmo endereco destino
			If nReg > 0 .And. aScan(aAux,{|x| x[2] == aColetorX[nReg][2]}) == 0 // se achar com mesmo endereco verifica ainda se ja foi gravado no array auxiliar

				// para produtos+lote+sublote no mesmo endereco destino faz o agrupamento somando as quantidades.
				nAux := aScan(aAux,{|x|x[5]+x[6]+x[7]+x[8] == aColetorX[nReg][5]+aColetorX[nReg][6]+aColetorX[nReg][7]+aColetorX[nReg][8] })
				If nAux == 0
					aAdd(aAux,aColetorX[nReg])
				Else
					aAux[nAux][9] += aColetorX[nReg][9]
				EndIf

				aDel(aColetorX,nReg) // apaga do array o registro que ja foi gravado no array auxiliar
				aSize(aColetorX,Len(aColetorX)-1)   // exclui fisicamente o registro, reordenando o array
			Else
				cEndDest := aColetorX[i][5] // armazena nessa variavel para agrupar por endereco destino

				// para produtos+lote+sublote no mesmo endereco destino faz o agrupamento somando as quantidades.
				nAux := aScan(aAux,{|x|x[5]+x[6]+x[7]+x[8] == aColetorX[i][5]+aColetorX[i][6]+aColetorX[i][7]+aColetorX[i][8] })
				If nAux == 0
					aAdd(aAux,aColetorX[i])
				Else
					aAux[nAux][9] += aColetorX[i][9]
				EndIf

				aDel(aColetorX,i)
				aSize(aColetorX,Len(aColetorX)-1)
			EndIf
			If Len(aColetorX) > 0
				i--   // como eh eliminado cada registro do array apanhe, decrementa o contador
			Else
				Exit // quando todos os registros ja estiverem reordenados no array auxiliar, sai fora do FOR
			EndIf
		Next i

	EndIf
Return aAux
//--------------------------------------------------
/*/{Protheus.doc} MakeInput
Efetua uma entrada prevista
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD MakeInput() CLASS WMSDTCMovimentosServicoArmazem
	// Carrega dados para LoadData EstEnder
	Self:oEstEnder:ClearData()
	Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndDes:GetArmazem())
	Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndDes:GetEnder())
	Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem()) // Armazem
	Self:oEstEnder:oProdLote:SetPrdOri(Self:oMovPrdLot:GetPrdOri())   // Produto Origem - Componente
	Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto()) // Produto Principal
	Self:oEstEnder:oProdLote:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl()) // Lote do produto principal que deverá ser o mesmo no componentes
	Self:oEstEnder:oProdLote:SetNumLote(Self:oMovPrdLot:GetNumLote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
	Self:oEstEnder:SetQuant(Self:nQtdMovto)
Return Self:oEstEnder:UpdSaldo('499',.F.,.T.,.F.,.F.,.F.)
//--------------------------------------------------
/*/{Protheus.doc} RunInput
Gera uma entrada
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD RunInput() CLASS WMSDTCMovimentosServicoArmazem
Local lRet      := .F.
Local lEmpenho  := .F.
Local lBloqueio := .F.
	If Self:oMovServic:ChkTransf() .AND. Self:oOrdServ:GetOrigem() == "D0A"
		// Deverá bloquear o saldo quando origem for de uma desmontagem de produto com estrutura
		lBloqueio := .T.
	EndIf
	If Self:IsUpdEst() .AND. Self:oMovServic:ChkSepara()
		lEmpenho := .T.
	EndIf
	/* Tratamento para bloqueio de lote no endereçamento não finalizado, será tratado posteriormente. Alex.
	If Self:oMovServic:ChkRecebi()
		If Self:oMovPrdLot:HasRastro() .AND. Self:oMovServic:GetBlqLot() == "1"
			lBloqueio := .T.
		EndIf
	EndIf
	*/
	// Carrega dados para LoadData EstEnder
	Self:oEstEnder:ClearData()
	Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndDes:GetArmazem())
	Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndDes:GetEnder())
	Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem()) // Armazem
	Self:oEstEnder:oProdLote:SetPrdOri(Self:oMovPrdLot:GetPrdOri())   // Produto Origem - Componente
	Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto()) // Produto Principal
	Self:oEstEnder:oProdLote:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl()) // Lote do produto principal que deverá ser o mesmo no componentes
	Self:oEstEnder:oProdLote:SetNumLote(Self:oMovPrdLot:GetNumLote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
	Self:oEstEnder:SetQuant(Self:nQtdMovto)
	lRet := Self:oEstEnder:UpdSaldo('499',.T.,.F.,.F.,lEmpenho,lBloqueio)
	If lRet
		lRet := Self:oEstEnder:UpdSaldo('999',.F.,.T.,.F.,.F.,.F.)
	EndIf
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} HitMovEst
Realiza acerto no estoque para quantidades separadas
a menor.
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD HitMovEst() CLASS WMSDTCMovimentosServicoArmazem
Local lRet      := .T.
	// Caso servico de separação gera quantidade empenho
	// Caso não seja separação gera quantidade saida prevista
	// Carrega dados para LoadData EstEndEr
	Self:oEstEnder:ClearData()
	Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndOri:GetArmazem())
	Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndOri:GetEnder())
	Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem()) // Armazem
	Self:oEstEnder:oProdLote:SetPrdOri(Self:oMovPrdLot:GetPrdOri())   // Produto Origem - Componente
	Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto()) // Produto Principal
	Self:oEstEnder:oProdLote:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl()) // Lote do produto principal que deverá ser o mesmo no componentes
	Self:oEstEnder:oProdLote:SetNumLote(Self:oMovPrdLot:GetNumLote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
	Self:oEstEnder:SetQuant(Self:nQtdMovto)
	Self:oEstEnder:UpdSaldo('999',.F. /*lEstoque*/,.F. /*lEntPrev*/,.T./*lSaiPrev*/,.F./*lEmpenho*/,.F. /*lBloqueio*/,.T. /*lEmpPrev*/)
	// Carrega dados para LoadData EstEndEr
	// Ajusta entrada prevista no endereço destino.
	Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndDes:GetArmazem())
	Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndDes:GetEnder())
	Self:oEstEnder:UpdSaldo('999',.F. /*lEstoque*/,.T. /*lEntPrev*/,.F. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/,.F. /*lEmpPrev*/)
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} MakeOutput
Efetua uma saída prevista
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD MakeOutput() CLASS WMSDTCMovimentosServicoArmazem
Local lEmpPrev   := Self:oMovServic:ChkSepara()
	// Caso servico de separação gera quantidade empenho
	// Caso não seja separação gera quantidade saida prevista
	// Carrega dados para LoadData EstEndEr
	Self:oEstEnder:ClearData()
	Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndOri:GetArmazem())
	Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndOri:GetEnder())
	Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem()) // Armazem
	Self:oEstEnder:oProdLote:SetPrdOri(Self:oMovPrdLot:GetPrdOri())   // Produto Origem - Componente
	Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto()) // Produto Principal
	Self:oEstEnder:oProdLote:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl()) // Lote do produto principal que deverá ser o mesmo no componentes
	Self:oEstEnder:oProdLote:SetNumLote(Self:oMovPrdLot:GetNumLote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
	Self:oEstEnder:SetQuant(Self:nQtdMovto)
Return Self:oEstEnder:UpdSaldo('499',.F. /*lEstoque*/,.F. /*lEntPrev*/,.T./*lSaiPrev*/,.F./*lEmpenho*/,.F. /*lBloqueio*/,lEmpPrev /*lEmpPrev*/)
//--------------------------------------------------
/*/{Protheus.doc} RunOutput
Gera uma saida estoque e uma baixa saida prevista
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD RunOutput() CLASS WMSDTCMovimentosServicoArmazem
Local lEmpPrev   := Self:oMovServic:ChkSepara()
Local lRet := .T.
	// Carrega dados para LoadData EstEnder
	Self:oEstEnder:ClearData()
	Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndOri:GetArmazem())
	Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndOri:GetEnder())
	Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem()) // Armazem
	Self:oEstEnder:oProdLote:SetPrdOri(Self:oMovPrdLot:GetPrdOri())   // Produto Origem - Componente
	Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto()) // Produto Principal
	Self:oEstEnder:oProdLote:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl()) // Lote do produto principal que deverá ser o mesmo no componentes
	Self:oEstEnder:oProdLote:SetNumLote(Self:oMovPrdLot:GetNumLote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
	Self:oEstEnder:SetQuant(Self:nQtdMovto)
	lRet := Self:oEstEnder:UpdSaldo('999',.T./*lEstoque*/,.F. /*lEntPrev*/,.T. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/,lEmpPrev /*lEmpPrev*/)
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} UpdMovEst
Atualiza o movimento
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD UpdMovEst() CLASS WMSDTCMovimentosServicoArmazem
Local oMovEstEnd := WMSDTCMovimentosEstoqueEndereco():New()
Local lRet := .T.
	oMovEstEnd:AssignD12(Self)
	lRet := oMovEstEnd:UpdMovEst()
	oMovEstEnd:Destroy()
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} UpdEndDes
Atualiza endereço destino
@author felipe.m
@since 23/12/2014
@version 1.0
@param cNewEnd, character, (Novo endereço)
/*/
//--------------------------------------------------
METHOD UpdEndDes(cNewEnd) CLASS WMSDTCMovimentosServicoArmazem
Local lRet      := .T.
Local aAreaD12  := D12->(GetArea())
Local cAliasD12 := ""
Local cQuery    := ""
Local oMovAux   := WMSDTCMovimentosServicoArmazem():New()
Local lChanged  := .F.
	cQuery := "SELECT R_E_C_N_O_ RECD12"
	cQuery +=  " FROM "+RetSqlName('D12')+" D12"
	cQuery += " WHERE D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12_DOC = '"+Self:oOrdServ:GetDocto()+"'"
	cQuery +=   " AND D12_SERIE = '"+Self:oOrdServ:GetSerie()+"'"
	cQuery +=   " AND D12_CLIFOR = '"+Self:oOrdServ:GetCliFor()+"'"
	cQuery +=   " AND D12_LOJA = '"+Self:oOrdServ:GetLoja()+"'"
	cQuery +=   " AND D12_SERVIC = '"+Self:oMovServic:GetServico()+"'"
	cQuery +=   " AND D12_TAREFA = '"+Self:oMovServic:GetTarefa()+"'"
	cQuery +=   " AND D12_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	cQuery +=   " AND D12_LOCORI = '"+Self:oMovEndOri:GetArmazem()+"'"
	cQuery +=   " AND D12_ENDORI = '"+Self:oMovEndOri:GetEnder()+"'"
	cQuery +=   " AND D12_LOCDES = '"+Self:oMovEndDes:GetArmazem()+"'"
	cQuery +=   " AND D12_ENDDES = '"+Self:oMovEndDes:GetEnder()+"'"
	cQuery +=   " AND D12_IDMOV = '"+Self:GetIdMovto()+"'"
	cQuery +=   " AND D12_STATUS IN ('2','3','4')"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD12 := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasD12,.F.,.T.)
	While (cAliasD12)->(!Eof())
		oMovAux:GoToD12((cAliasD12)->RECD12)
		// Atualização do endereço do moviemento
		If oMovAux:IsUpdEst()
			Self:oEstEnder:ClearData()
			Self:oEstEnder:oEndereco:SetArmazem(oMovAux:oMovEndDes:GetArmazem())
			Self:oEstEnder:oEndereco:SetEnder(oMovAux:oMovEndDes:GetEnder())
			Self:oEstEnder:oProdLote:SetArmazem(oMovAux:oMovPrdLot:GetArmazem())
			Self:oEstEnder:oProdLote:SetPrdOri(oMovAux:oMovPrdLot:GetPrdOri())
			Self:oEstEnder:oProdLote:SetProduto(oMovAux:oMovPrdLot:GetProduto())
			Self:oEstEnder:oProdLote:SetLoteCtl(oMovAux:oMovPrdLot:GetLoteCtl())
			Self:oEstEnder:oProdLote:SetNumLote(oMovAux:oMovPrdLot:GetNumLote())
			Self:oEstEnder:SetQuant(oMovAux:GetQtdMov())
			// Desfaz entrada prevista do endereco atual
			Self:oEstEnder:UpdSaldo('999',.F./*lEstoque*/,.T./*lEntPrev*/,.F./*lSaiPrev*/,.F./*lEmpenho*/,.F./*lBloqueio*/,.F. /*lEmpPrev*/)
			// Gera entrada prevista para o endereco novo
			Self:oEstEnder:oEndereco:SetEnder(cNewEnd)
			Self:oEstEnder:UpdSaldo('499',.F./*lEstoque*/,.T./*lEntPrev*/,.F./*lSaiPrev*/,.F./*lEmpenho*/,.F./*lBloqueio*/,.F. /*lEmpPrev*/)
			lChanged := .T.
		EndIf
		// Atualiza o endereco na movimentação convocada
		oMovAux:oMovEndDes:SetEnder(cNewEnd)
		oMovAux:UpdateD12()
		(cAliasD12)->(dbSkip())
	EndDo
	(cAliasD12)->(dbCloseArea())

	If lChanged .And. !Empty(oMovAux:oOrdServ:oOrdEndDes:GetEnder())
		If oMovAux:oOrdServ:GetOrigem() == "DH1"
			// Atualiza o endereço na DH1 quando foi informado.
			DH1->(dbSetOrder(1)) // DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ
			DH1->(dbSeek(xFilial("DH1")+oMovAux:oOrdServ:GetDocto()+oMovAux:oMovEndDes:GetArmazem()+oMovAux:oOrdServ:GetNumSeq()))
			Do While DH1->(!Eof()) .And. xFilial("DH1")+oMovAux:oOrdServ:GetDocto()+oMovAux:oMovEndDes:GetArmazem()+oMovAux:oOrdServ:GetNumSeq() == DH1->(DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ)
				If oMovAux:GetIdDCF() == DH1->DH1_IDDCF
					RecLock('DH1',.F.)
					DH1->DH1_LOCALI := cNewEnd
					DH1->(MsUnLock())
				EndIf
				DH1->(dbSkip())
			EndDo
			SD3->(dbSetOrder(3)) // D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ+D3_CF
			SD3->(dbSeek(xFilial("SD3")+oMovAux:oOrdServ:GetDocto()+oMovAux:oMovEndDes:GetArmazem()+oMovAux:oOrdServ:GetNumSeq()))
			Do While SD3->(!Eof()) .And. xFilial("DH1")+oMovAux:oOrdServ:GetDocto()+oMovAux:oMovEndDes:GetArmazem()+oMovAux:oOrdServ:GetNumSeq() == SD3->(D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ)
				If oMovAux:GetIdDCF() == SD3->SD3_IDDCF
					RecLock('SD3',.F.)
					SD3->D3_LOCALIZ := cNewEnd
					SD3->(MsUnLock())
				EndIf
				SD3->(dbSkip())
			EndDo
		EndIf
		oMovAux:oOrdServ:oOrdEndDes:SetEnder(cNewEnd)
		oMovAux:oOrdServ:UpdateDCF()
	EndIf

	// Atualiza registro corrente
	RestArea(aAreaD12)
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} RecEnter
Grava entrada
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD RecEnter() CLASS WMSDTCMovimentosServicoArmazem
Local aAreaAnt  := GetArea()
Local lRet      := .T.
Local oOrdSerAux:= Nil
Local oMovEstEnd:= WMSDTCMovimentosEstoqueEndereco():New()
Local lEmpPrev  := .F.
	oMovEstEnd:SetIdDCF(Self:oOrdServ:GetIdDCF())
	oMovEstEnd:SetIdMovto(Self:GetIdMovto())
	oMovEstEnd:SetIdOpera(Self:GetIdOpera())
	If !oMovEstEnd:LoadData()
		// Ao confirmar a ultima atividade da tarefa registrar o movimento de estoque.
		// Carrega dados para Estoque por Endereço
		// Realiza uma baixa da quantidade de estoque e de saida prevista do endereco origem
		Self:RunOutput()
		// Realiza uma baixa da entrada prevista e um acrescimo da quantidade de estoque do endereco destino
		Self:RunInput()

		If !Empty(Self:oOrdServ:GetIdOrig())
			Self:oEstEnder:ClearData()
			// Carrega dados para LoadData EstEndEr
			Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndDes:GetArmazem())
			Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndDes:GetEnder())
			Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem()) // Armazem
			Self:oEstEnder:oProdLote:SetPrdOri(Self:oMovPrdLot:GetPrdOri())   // Produto Origem - Componente
			Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto()) // Produto Principal
			Self:oEstEnder:oProdLote:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl()) // Lote do produto principal que deverá ser o mesmo no componentes
			Self:oEstEnder:oProdLote:SetNumLote(Self:oMovPrdLot:GetNumLote()) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
			Self:oEstEnder:SetQuant(Self:GetQtdMov())
			oOrdSerAux:= WMSDTCOrdemServico():New()
			oOrdSerAux:SetIdDCF(Self:oOrdServ:GetIdOrig())
			If oOrdSerAux:LoadData()
				// valida se não é servico de separação e servico de reabastecimento
				lEmpPrev := oOrdSerAux:oServico:HasOperac({'3','4','5'})
				// valida se não é servico de separação e servico de reabastecimento
				If !Empty(oOrdSerAux:oOrdEndOri:GetEnder())
					// Soma uma saida prevista no endereço destino
					lRet := Self:oEstEnder:UpdSaldo('499',.F. /*lEstoque*/,.F. /*lEntPrev*/,.T. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/,lEmpPrev)
					If lRet .And. !Empty(oOrdSerAux:oOrdEndDes:GetEnder())
						// Soma uma entrada prevista no endereço origem
						Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndOri:GetArmazem())
						Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndOri:GetEnder())
						lRet := Self:oEstEnder:UpdSaldo('499',.F. /*lEstoque*/,.T. /*lEntPrev*/,.F. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/)
					EndIf
				EndIf
			EndIf
			oOrdSerAux:Destroy()
		EndIf
		// Grava o Kardex com uma movimentação de saida do endereco origem e uma entrada do endereço destino
		Self:UpdMovEst()

		// Analise para liberar os pedidos de cross docking
		If Self:oMovServic:ChkCross()
			Self:UpdLibCrs()
		EndIf
		// Verifica quando origem da ordem de serviço for "D0A"
		If Self:oOrdServ:GetOrigem() == "D0A" .And. Self:oMovServic:ChkTransf()
			Self:oOrdServ:UpdLibD0A( Self:GetIdMovto(),Self:GetIdOpera())
		ElseIf (Self:oMovServic:ChkTransf() .Or. Self:oMovServic:ChkRecebi())
			lRet := Self:UpdUltMov()
		EndIf

		//	If lRet
		//		If Self:oMovServic:GetBlqLot() > 0
		//			If Self:oMovPrdLot:HasRastro()
		//				// Valida se funcao permite Bloqueio de Lote automaticamente
		//				If Self:oMovServic:ChkRecebi() .AND. Self:oMovServic:GetBlqLot() == "1"
		//					cQuery := "SELECT SDD.R_E_C_N_O_ RECNOSDD "
		//					cQuery += "FROM "+RetSqlName('SDD')+" SDD "
		//					cQuery += "WHERE SDD.DD_FILIAL = "+xFilial('SDD')
		//					cQuery += "AND SDD.DD_DOC = '"+Self:oOrdServ:GetDocto()+"' "
		//					cQuery += "AND SDD.DD_PRODUTO = '"+Self:oMovPrdLot:GetProduto()+"' "
		//					cQuery += "AND SDD.DD_LOCAL   = '"+Self:oMovEndDes:GetArmazem()+"' "
		//					cQuery += "AND SDD.DD_LOTECTL = '"+Self:oMovPrdLot:GetLoteCtl()+"' "
		//					cQuery += "AND SDD.DD_NUMLOTE = '"+Self:oMovPrdLot:GetNumLote()+"' "
		//					cQuery += "AND SDD.DD_LOCALIZ = '"+Self:oMovEndDes:GetEnder()+"' "
		//					cQuery += "AND SDD.D_E_L_E_T_ = ' '"
		//					cQuery := ChangeQuery(cQuery)
		//					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSDD,.F.,.T.)
		//					//Grava SDD
		//					RecLock('SDD', (cAliasSDD)->( Eof() )) // Trava para gravacao
		//					If (cAliasSDD)->( Eof() )
		//						SDD->DD_FILIAL  := xFilial('SDD')
		//						SDD->DD_DOC     := Self:oOrdServ:GetDocto()
		//						SDD->DD_PRODUTO := Self:oMovPrdLot:GetProduto()
		//						SDD->DD_LOCAL   := Self:oMovEndDes:GetArmazem()
		//						SDD->DD_LOTECTL := Self:oMovPrdLot:GetLoteCtl()
		//						SDD->DD_NUMLOTE := Self:oMovPrdLot:GetNumLote()
		//						SDD->DD_DTVALID := Self:oMovPrdLot:GetDtValid()
		//						SDD->DD_LOCALIZ := Self:oMovEndDes:GetEnder()
		//						SDD->DD_MOTIVO  := 'IN'
		//						SDD->DD_OBSERVA := 'Gerado automaticamente pelo WMS'
		//					Else
		//						SDD->(DbGoto((cAliasSDD)->RECNOSDD))
		//					EndIf
		//					SDD->DD_QUANT   += Self:GetQtdMov()
		//					SDD->DD_QTSEGUM += Self:GetQtdMov2()
		//					SDD->DD_QTDORIG += Self:GetQtdMov()
		//					SDD->DD_SALDO   += Self:GetQtdMov()
		//					SDD->DD_SALDO2  += Self:GetQtdMov2()
		//
		//					MsUnlock() // Destrava apos gravacao
		//					(cAliasSDD)->( DbCloseArea())
		//
		//					// Atualiza os arquivos de Saldos por Lote, Localizacao e Saldos em Estoque
		//					GravaEmp(SDD->DD_PRODUTO,;
		//								SDD->DD_LOCAL,;
		//								SDD->DD_QUANT,;
		//								SDD->DD_QTSEGUM,;
		//								SDD->DD_LOTECTL,;
		//								SDD->DD_NUMLOTE,;
		//							SDD->DD_LOCALIZ,;
		//								SDD->DD_NUMSERI,;
		//								Nil,;
		//								Nil,;
		//								SDD->DD_DOC,;
		//								Nil,;
		//								"SDD",;
		//								Nil,;
		//								Nil,;
		//								Nil,;
		//								.F.,;
		//								.F.,;
		//								.F.,;
		//								.F.,;
		//								.T.,;
		//								.T.,;
		//								.T.,;
		//								.F.,;
		//								D12->D12_IDDCF,;
		//								Nil,;
		//								Nil,;
		//								Nil,;
		//								Nil,;
		//								Nil)
		//				EndIf
		//			EndIf
		//		EndIf
		//	EndIf
	EndIf
	RestArea(aAreaAnt)
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} RecExit
Grava saída
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD RecExit() CLASS WMSDTCMovimentosServicoArmazem
Local lRet       := .T.
Local oMovEstEnd:= WMSDTCMovimentosEstoqueEndereco():New()
	oMovEstEnd:SetIdDCF(Self:oOrdServ:GetIdDCF())
	oMovEstEnd:SetIdMovto(Self:GetIdMovto())
	oMovEstEnd:SetIdOpera(Self:GetIdOpera())
	If !oMovEstEnd:LoadData()
		// Ao confirmar a ultima atividade da tarefa registrar o movimento de estoque.
		// Atualização baixa saida prevista e baixa estoque do endereco origem
		Self:RunOutput()
		// baixa entrada prevista entrada estoque e gera empenho do endereco destino
		Self:RunInput()
		// Grava o Kardex com uma movimentação de saida do endereco origem e uma entrada do endereço destino
		Self:UpdMovEst()
		// Grava quantidade separada na conferencia de expedicao, distribuicao de separacao e montagem de volume
		If Self:oMovServic:ChkSepara() .And. Self:oOrdServ:GetOrigem() != 'DH1'
			lRet:= Self:UpdSepMov()
		EndIf
		If lRet .And. Self:oMovServic:ChkReabast()
			// Liberar separação dependente do reabastecimento
			lRet := Self:UpdLibSer()
		Else
			// Libera pedido de venda
			If lRet .And. Self:oMovServic:ChkSepara() .And. Self:oOrdServ:GetOrigem() == 'SC9'
				// Empenha pedido e verifica se libera pedido na tarefa de separação
				Self:UpdEmpSC9()
				// Verifica se a liberação do pedido e na montagem de volume e se a montagem é durante a separação
				If Self:GetLibPed() == "6" .And. Self:ChkMntVol("1")
					Self:UpdLibVol()
				EndIf
			EndIf
			If lRet .And. Self:oMovServic:ChkSepara() .And. Self:oOrdServ:GetOrigem() == 'DH1'
				lRet := Self:MakeUpdSD3()
			EndIf
		EndIf
	EndIf
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} UpdLibCrs
Atualiza liberação cross
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD UpdLibCrs() CLASS WMSDTCMovimentosServicoArmazem
Local aAreaD12   := D12->(GetArea())
Local aAreaSC9   := SC9->(GetArea())
Local lRet       := .T.
Local lRetPE     := .T.
Local cQuery     := ""
Local cAliasD12  := ""
Local cAliasSC9  := ""
Local cAliasAux  := ""
Local cAliasD08  := ""
Local nQtdTot    := 0
Local nQuant     := 0
Local oServico   := WMSDTCServicoTarefa():New()
Local oOrdSerExe := WMSDTCOrdemServicoExecute():New()
Local nX         := 0
Local nNewRecno  := 0
Local nRecD08    := 0

Private oOrdServ  := WMSDTCOrdemServicoCreate():New()
Private oRegraConv:= WMSBCCRegraConvocacao():New()

	// Verifica se todos os movimentos da DCF foram concluidos
	// Desconsidera o movimento atual,pois o movimento é a ultima atividade mas não alterou o status
	cQuery := "SELECT D12.R_E_C_N_O_ RECNOD12 "
	cQuery +=  " FROM "+RetSqlName("D12")+" D12 "
	cQuery += " WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_IDDCF = '"+Self:oOrdServ:GetIdDCF()+"'"
	cQuery +=   " AND D12.D12_IDMOV <> '"+Self:GetIdMovto()+"'"
	cQuery +=   " AND D12.D12_IDOPER <> '"+Self:GetIdOpera()+"'"
	cQuery +=   " AND D12.D12_SEQUEN = '"+Self:GetSequen()+"'"
	cQuery +=   " AND D12.D12_STATUS IN ('4','3','2','-')"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD12 := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
	If (cAliasD12)->(Eof())
		// Busca a quantidade total que está sendo endereçada
		cQuery := " SELECT D12.D12_PRDORI, D12.D12_PRODUT,(SUM(D12.D12_QTDMOV) / CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END ) D12_QTDMOV"
		cQuery +=   " FROM "+RetSqlName("D12")+" D12"
		cQuery +=   " LEFT JOIN "+RetSqlName("D11")+" D11"
		cQuery +=     " ON D11.D11_FILIAL = '"+xFilial("D11")+"'"
		cQuery +=    " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
		cQuery +=    " AND D11.D11_PRDORI = D12.D12_PRDORI"
		cQuery +=    " AND D11.D11_PRDCMP = D12.D12_PRODUT"
		cQuery +=    " AND D11.D_E_L_E_T_ = ' '"
		cQuery +=  " WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
		cQuery +=    " AND D12.D12_IDDCF = '"+Self:oOrdServ:GetIdDCF()+"'"
		cQuery +=    " AND D12.D12_SEQUEN = '"+Self:GetSequen()+"'"
		cQuery +=    " AND D12.D12_STATUS <> '0'"
		cQuery +=    " AND D12.D12_ATUEST = '1'"
		cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
		cQuery +=   "GROUP BY D12.D12_PRDORI, D12.D12_PRODUT,D11.D11_QTMULT"
		cQuery := ChangeQuery(cQuery)
		cAliasAux := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasAux,.F.,.T.)
		If (cAliasAux)->(!Eof())
			nQtdTot := (cAliasAux)->D12_QTDMOV
		EndIf
		(cAliasAux)->(dbCloseArea())

		dbSelectArea("SC9")
		// Verifica se existe algum pedido de venda para liberação
		// Procurado por alguma distribuição ou diretamente no SC9.
		(cAliasSC9) := Self:oOrdServ:MntPedido()
		Do While (cAliasSC9)->(!Eof())
			// Avalia se pedido de crossdoking pode ser liberado
			If ExistBlock('UPDLIB01')
				lRetPE := ExecBlock('UPDLIB01',.F.,.F.,{(cAliasSC9)->RECNOSC9})
				If ValType(lRetPE) == 'L' .And. !lRetPE
					(cAliasSC9)->(dbSkip())
					Loop
				EndIf
			EndIf
			oServico:SetServico((cAliasSC9)->C9_SERVIC)
			// Confirmação de serviço Cross-Docking
			If oServico:LoadData() .And. oServico:HasOperac({'4'})
				// Posiciona no SC9 a ser liberado
				SC9->(dbSetOrder(1))
				SC9->(dbGoTo((cAliasSC9)->RECNOSC9))
				// Verifica se o pedido está em uma distribuição (D08)
				cQuery := " SELECT R_E_C_N_O_ RECNOD08"
				cQuery +=   " FROM "+RetSqlName("D08")+" D08"
				cQuery +=  " WHERE D08.D08_FILIAL = '"+xFilial("D08")+"'"
				cQuery +=    " AND D08.D08_PEDIDO = '"+SC9->C9_PEDIDO+"'"
				cQuery +=    " AND D08.D08_ITEM = '"+SC9->C9_ITEM+"'"
				cQuery +=    " AND D08.D08_SEQUEN = '"+SC9->C9_SEQUEN+"'"
				cQuery +=    " AND D08.D08_PRODUT = '"+SC9->C9_PRODUTO+"'"
				cQuery +=    " AND D08.D_E_L_E_T_ = ' '"
				cQuery +=    " AND EXISTS (SELECT 1"
				cQuery +=                  " FROM "+RetSqlName("D06")+" D06"
				cQuery +=                 " WHERE D06.D06_FILIAL = '"+xFilial("D06")+"'"
				cQuery +=                   " AND D06.D06_CODDIS = D08.D08_CODDIS"
				cQuery +=                   " AND D06.D06_SITDIS = '2'"
				cQuery +=                   " AND D06.D_E_L_E_T_ = ' ')"
				cQuery := ChangeQuery(cQuery)
				cAliasD08 := GetNextAlias()
				dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD08,.F.,.T.)
				If (cAliasD08)->(!Eof())
					nRecD08 := (cAliasD08)->RECNOD08
				EndIf
				(cAliasD08)->(dbCloseArea())
				// Quantidade informada pela distribuição ou quantidade do pedido de venda
				nQuant := (cAliasSC9)->QUANT
				If nQuant > nQtdTot
					// Assume a quantidade restante ao invés da quantidade inteira do pedido
					nQuant := nQtdTot
				EndIf
				nQtdTot -= nQuant
				nNewRecno := (cAliasSC9)->RECNOSC9
				// Efetua a divisão do SC9 quando a distribuição não atendeu completamente o pedido
				// ou quando a quantidade exceda o saldo do produto - impedindo que seja liberado
				// um pedido com quantidade maior que o saldo em estoque.
				If SC9->C9_QTDLIB > nQuant
					lRet := WmsDivSC9(SC9->C9_CARGA,SC9->C9_PEDIDO,SC9->C9_ITEM,SC9->C9_PRODUTO,SC9->C9_SERVIC,SC9->C9_LOTECTL,SC9->C9_NUMLOTE,SC9->C9_NUMSERI,nQuant,,,,,.F./*lWmsLibSC9*/,.F./*lGeraEmp*/,,SC9->(Recno()),,,,@nNewRecno)
				EndIf
				If lRet
					// Garante que mantenha o posicionamento do SC9.
					SC9->(dbGoTo(nNewRecno))
					// Caso exista uma distribuição para o item do pedido, atualiza o sequen do D08
					If nRecD08 > 0
						D08->(dbGoTo(nRecD08))
						If D08->D08_SEQUEN <> SC9->C9_SEQUEN
							RecLock("D08",.F.)
							D08->D08_SEQUEN := SC9->C9_SEQUEN
							D08->(MsUnlock())
						EndIf
					EndIf
					// Retira o bloqueio de estoque
					RecLock("SC9",.F.)
					SC9->C9_BLEST := ""
					// Posiciona do SC6 para utilização do dados pela MaAvalSC9.
					If !(xFilial("SC6")==SC6->C6_FILIAL .And.;
						SC6->C6_NUM==SC9->C9_PEDIDO .And.;
						SC6->C6_ITEM==SC9->C9_ITEM .And.;
						SC6->C6_PRODUTO==SC9->C9_PRODUTO)
						dbSelectArea("SC6")
						SC6->(dbSetOrder(1))
						MsSeek(xFilial("SC6")+SC9->(C9_PEDIDO+C9_ITEM+C9_PRODUTO))
					EndIf
					RecLock("SC6",.F.)
					// Regra de desbloqueio de estoque
					MaAvalSC9("SC9",5,{{ "","","","",nQuant,,Ctod(""),"","","",SC9->C9_LOCAL}})
					SC6->(MsUnlock())
					SC9->(MsUnlock())

					//Integração com o WMS
					//Verifica as Ordens de servico geradas para execução automatica
					If Len(oOrdServ:aLibDCF) > 0
						For nX := 1 To Len(oOrdServ:aLibDCF)
							oOrdSerExe:SetIdDCF(oOrdServ:aLibDCF[nX])
							If oOrdSerExe:LoadData()
								oOrdSerExe:SetArrLib(oRegraConv:GetArrLib())
								oOrdSerExe:ExecuteDCF()
							EndIf
						Next nX
						// Limpa o array de ordens de serviço a executar, para não executar novamente o anterior.
						oOrdServ:aLibDCF := {}
					EndIf

					If !Empty(oRegraConv:GetArrLib())
						oRegraConv:LawExecute()
					EndIf
					//Aviso (revisada)
					oOrdSerExe:ShowWarnig()

					// Sai do loop, pois não existe mais saldo para liberar os pedidos restantes.
					If nQtdTot <= 0
						Exit
					EndIf
				EndIf
			EndIf
			(cAliasSC9)->(dbSkip())
		EndDo
		(cAliasSC9)->(dbCloseArea())
	EndIf
	(cAliasD12)->(dbCloseArea())

	oServico:Destroy()
	RestArea(aAreaD12)
	RestArea(aAreaSC9)
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} UpdEmpSC9
Atualização liberação WMS pedido
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD UpdEmpSC9() CLASS WMSDTCMovimentosServicoArmazem
Local lRet        := .T.
Local cQuery      := ""
Local cAliasTRP   := ""
Local cAliasDCF   := ""
Local cAliasSDC   := ""
Local nQuant      := ""
Local aTamSx3     := TamSx3("DCR_QUANT")
Local aAreaAnt    := GetArea()
	// Para produtos que não são componentes permite a reserva a cada movimento
	If Self:oMovPrdLot:GetProduto() == Self:oMovPrdLot:GetPrdOri()
		// Verifica se todos os movimentos da DCF foram concluidos
		// Desconsidera o movimento atual,pois o movimento é a ultima atividade mas não alterou o status
		cQuery := "SELECT DCF.DCF_CARGA,"
		cQuery +=       " DCF.DCF_DOCTO,"
		cQuery +=       " DCF.DCF_SERIE,"
		cQuery +=       " DCF.DCF_CLIFOR,"
		cQuery +=       " DCF.DCF_LOJA,"
		cQuery +=       " DCF.DCF_NUMSEQ,"
		cQuery +=       " DCR.DCR_QUANT,"
		cQuery +=       " DCR.DCR_IDDCF"
		cQuery +=  " FROM "+RetSqlName("DCR")+" DCR, "+RetSqlName("DCF")+" DCF"
		cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial('DCR')+"'"
		cQuery +=   " AND DCR.DCR_IDORI  = '"+Self:oOrdServ:GetIdDCF()+"'"
		cQuery +=   " AND DCR.DCR_IDMOV  = '"+Self:GetIdMovto()+"'"
		cQuery +=   " AND DCR.DCR_IDOPER = '"+Self:GetIdOpera()+"'"
		cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
		cQuery +=   " AND DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
		cQuery +=   " AND DCF.DCF_SEQUEN = DCR.DCR_SEQUEN"
		cQuery +=   " AND DCF.DCF_ID     = DCR.DCR_IDDCF"
		cQuery +=   " AND DCF.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasDCF := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCF,.F.,.T.)
		While lRet .And. (cAliasDCF)->(!Eof())
			// Quando separação origem SC9 gera empenho
			If lRet .And. Self:oMovServic:ChkSepara() .And. Self:oOrdServ:GetOrigem() == "SC9"
				lRet := WmsAtuSC9((cAliasDCF)->DCF_CARGA,(cAliasDCF)->DCF_DOCTO,(cAliasDCF)->DCF_SERIE,Self:oMovPrdLot:GetProduto(),Self:oMovServic:GetServico(),Self:oMovPrdLot:GetLoteCtl(),Self:oMovPrdLot:GetNumLote(),Self:oMovPrdLot:GetNumSer(),(cAliasDCF)->DCR_QUANT,/*nQuant2UM*/,Self:oMovEndDes:GetArmazem(),Self:oMovEndDes:GetEnder(),(cAliasDCF)->DCR_IDDCF,IIf(Empty(Self:oOrdServ:GetRegra()),Nil,Val(Self:oOrdServ:GetRegra())),CtoD(''),Self:GetLibPed() == "1")
			EndIf
			(cAliasDCF)->(DbSkip())
		EndDo
		(cAliasDCF)->(DbCloseArea())
	Else
		cQuery := "SELECT DISTINCT DCF.DCF_CARGA,"
		cQuery +=                " DCF.DCF_DOCTO,"
		cQuery +=                " DCF.DCF_SERIE,"
		cQuery +=                " DCR.DCR_IDDCF,"
		cQuery +=                " DCF.DCF_SEQUEN"
		cQuery +=  " FROM "+RetSqlName("DCR")+" DCR, "+RetSqlName("DCF")+" DCF"
		cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial('DCR')+"'"
		cQuery +=   " AND DCR.DCR_IDORI = '"+Self:oOrdServ:GetIdDCF()+"'"
		cQuery +=   " AND DCR.DCR_IDMOV = '"+Self:GetIdMovto()+"'"
		cQuery +=   " AND DCR.DCR_IDOPER = '"+Self:GetIdOpera()+"'"
		cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
		cQuery +=   " AND DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
		cQuery +=   " AND DCF.DCF_SEQUEN = DCR.DCR_SEQUEN"
		cQuery +=   " AND DCF.DCF_ID = DCR.DCR_IDDCF"
		cQuery +=   " AND DCF.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasDCF := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCF,.F.,.T.)
		Do While lRet .And. (cAliasDCF)->(!Eof())
			// Busca os documentos e retorna a quantidade que poderá ser liberada
			cQuery := "SELECT MIN((CASE WHEN TRP.DCR_QUANT IS NULL THEN 0 ELSE TRP.DCR_QUANT END )/ D11.D11_QTMULT) DCR_QUANT"
			cQuery +=  " FROM "+RetSqlName("D11")+" D11"
			cQuery +=  " LEFT JOIN (SELECT SUM(DCR.DCR_QUANT) DCR_QUANT,"
			cQuery +=                    " D12.D12_PRODUT,"
			cQuery +=                    " D12.D12_PRDORI"
			cQuery +=               " FROM "+RetSqlName("DCR")+" DCR, "+RetSqlName("D12")+" D12"
			cQuery +=              " WHERE DCR.DCR_FILIAL = '"+xFilial('DCR')+"'"
			cQuery +=                " AND DCR.DCR_IDDCF  = '"+(cAliasDCF)->DCR_IDDCF+"'"
			cQuery +=                " AND DCR.DCR_SEQUEN = '"+(cAliasDCF)->DCF_SEQUEN+"'"
			cQuery +=                " AND DCR.D_E_L_E_T_ = ' '"
			cQuery +=                " AND D12.D12_FILIAL = '"+xFilial('D12')+"'"
			cQuery +=                " AND D12.D12_IDDCF = DCR.DCR_IDORI"
			cQuery +=                " AND D12.D12_IDMOV = DCR.DCR_IDMOV"
			cQuery +=                " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
			cQuery +=                " AND D12.D12_LOTECT = '"+Self:oMovPrdLot:GetLoteCtl()+"'"
			cQuery +=                " AND D12.D12_NUMLOT = '"+Self:oMovPrdLot:GetNumLote()+"'"
			cQuery +=                " AND D12.D12_ATUEST = '1'"
			cQuery +=                " AND (D12.D12_STATUS = '1'"
			cQuery +=                      " OR (D12.D12_STATUS = '3'"
			cQuery +=                          " AND  D12.D12_IDMOV = '"+Self:GetIdMovto()+"'"
			cQuery +=                          " AND  D12.D12_IDOPER = '"+Self:GetIdOpera()+"'"
			cQuery +=                          ")"
			cQuery +=                     ")"
			cQuery +=                " AND D12.D_E_L_E_T_ = ' '"
			cQuery +=              " GROUP BY D12.D12_PRODUT,"
			cQuery +=                       " D12.D12_PRDORI) TRP"
			cQuery +=    " ON D11.D11_FILIAL = '"+xFilial('D11')+"'"
			cQuery +=   " AND D11.D11_PRDORI = TRP.D12_PRDORI"
			cQuery +=   " AND D11.D11_PRDCMP = TRP.D12_PRODUT"
			cQuery +=   " AND D11.D_E_L_E_T_ = ' '"
			cQuery += " WHERE D11.D11_FILIAL = '"+xFilial('D11')+"'"
			cQuery +=   " AND D11.D11_PRDORI = '"+Self:oMovPrdLot:GetPrdOri()+"'"
			cQuery +=   " AND D11.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasTRP := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasTRP,.F.,.T.)
			TcSetField(cAliasTRP,'DCR_QUANT','N',aTamSX3[1],aTamSX3[2])
			Do While lRet .And. (cAliasTRP)->(!Eof()) .And. QtdComp(Int((cAliasTRP)->DCR_QUANT)) > 0
				// Atribui a quantidade multipla separada
				nQuant := Int((cAliasTRP)->DCR_QUANT)
				// Busca quantidade já empenhada
				cQuery := "SELECT SUM(SDC.DC_QUANT) DC_QUANT"
				cQuery +=  " FROM "+RetSqlName("SDC")+" SDC"
				cQuery += " WHERE SDC.DC_FILIAL = '"+xFilial('SDC')+"'"
				cQuery +=   " AND SDC.DC_PRODUTO = '"+Self:oMovPrdLot:GetPrdOri()+"'"
				cQuery +=   " AND SDC.DC_LOCAL = '"+Self:oMovEndDes:GetArmazem()+"'"
				cQuery +=   " AND SDC.DC_ORIGEM = 'SC6'"
				cQuery +=   " AND SDC.DC_PEDIDO = '"+(cAliasDCF)->DCF_DOCTO+"'"
				cQuery +=   " AND SDC.DC_ITEM = '"+(cAliasDCF)->DCF_SERIE+"'"
				cQuery +=   " AND SDC.DC_LOTECTL = '"+Self:oMovPrdLot:GetLoteCtl()+"'"
				cQuery +=   " AND SDC.DC_NUMLOTE = '"+Self:oMovPrdLot:GetNumLote()+"'"
				cQuery +=   " AND SDC.DC_LOCALIZ = '"+Self:oMovEndDes:GetEnder()+"'"
				cQuery +=   " AND SDC.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasSDC := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSDC,.F.,.T.)
				TcSetField(cAliasSDC,'DC_QUANT','N',aTamSX3[1],aTamSX3[2])
				If (cAliasSDC)->(!Eof()) .And. QtdComp((cAliasSDC)->DC_QUANT) > 0
					// Se encontrar quantidade empenhada desconta da quantidade total separada para gerar a diferença
					nQuant -=  (cAliasSDC)->DC_QUANT
				EndIf
				(cAliasSDC)->(dbCloseArea())
				RestArea(aAreaAnt)
				// Quando separação origem SC9 gera empenho
				If lRet .And. Self:oMovServic:ChkSepara() .And. Self:oOrdServ:GetOrigem() == "SC9"
					lRet := WmsAtuSC9((cAliasDCF)->DCF_CARGA,(cAliasDCF)->DCF_DOCTO,(cAliasDCF)->DCF_SERIE,Self:oMovPrdLot:GetPrdOri(),Self:oMovServic:GetServico(),Self:oMovPrdLot:GetLoteCtl(),Self:oMovPrdLot:GetNumLote(),Self:oMovPrdLot:GetNumSer(),nQuant,/*nQuant2UM*/,Self:oMovEndDes:GetArmazem(),Self:oMovEndDes:GetEnder(),(cAliasDCF)->DCR_IDDCF,IIf(Empty(Self:oOrdServ:GetRegra()),Nil,Val(Self:oOrdServ:GetRegra())),CtoD(''),Self:GetLibPed() == "1")
				EndIf
				(cAliasTRP)->(dbSkip())
			EndDo
			(cAliasTRP)->(dbCloseArea())
			(cAliasDCF)->(dbSkip())
		EndDo
		(cAliasDCF)->(dbCloseArea())
	EndIf
	RestArea(aAreaAnt)
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} UpdLibSer
Atualização liberação serviço
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD UpdLibSer() CLASS WMSDTCMovimentosServicoArmazem
Local lRet      := .T.
Local aAreaAnt  := GetArea()
Local cAliasD12 := ""
Local cQuery    := ""
Local oMovAux   := Nil

	// Busca tarefas de separação com problema para fazer reinício automático
	cQuery := "SELECT D12.R_E_C_N_O_ AS RECNOD12"
	cQuery +=  " FROM "+RetSqlName('D12')+" D12"
	cQuery += " WHERE D12_FILIAL = '"+xFilial('D12')+"'"
	cQuery +=   " AND D12_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	cQuery +=   " AND D12_LOCORI = '"+Self:oMovEndDes:GetArmazem()+"'"
	cQuery +=   " AND D12_ENDORI = '"+Self:oMovEndDes:GetEnder()+"'"
	cQuery +=   " AND D12_STATUS = '2'"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD12 := GetNextAlias()
	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasD12,.F.,.T.)
	If (cAliasD12)->(!Eof())
		oMovAux := WMSDTCMovimentosServicoArmazem():New()
		While (cAliasD12)->(!Eof())
			oMovAux:GoToD12((cAliasD12)->RECNOD12)
			If oMovAux:oMovServic:ChkSepara()
				oMovAux:SetStatus("4")
				oMovAux:UpdateD12()
			EndIf
			(cAliasD12)->(dbSkip())
		EndDo
		(cAliasD12)->(dbCloseArea())
	EndIf
	RestArea(aAreaAnt)
Return lRet

//--------------------------------------------------
/*/{Protheus.doc} MakeTrfSD3
Realiza movimentação de entrada e saida SD3
@author alexsander.correa
@since 03/03/2015
@version 1.0
/*/
//--------------------------------------------------
METHOD MakeTrfSD3() CLASS WMSDTCMovimentosServicoArmazem
Local lRet       := .T.
Local aAreaAnt   := GetArea()
Local cQuery     := ""
Local cErro      := ""
Local cAliasDH1  := Nil
Local nI         := 0
Local lCabecalho := .T.
Local aRotAuto   := {}

Private lMsErroAuto := .F.
Private lExecWms    := Nil
Private lDocWms     := Nil
Private lEstWmsCq   := Nil

	// Movimentação de SD3 quando movimento interno de transferencia.
	If Self:oOrdServ:GetOrigem() == "DH1"
		// Atualiza estoque devolução
		cQuery := " SELECT R_E_C_N_O_ RECNODH1"
		cQuery +=   " FROM "+RetSqlName("DH1")
		cQuery +=  " WHERE DH1_FILIAL = '"+xFilial("DH1")+"'"
		cQuery +=    " AND DH1_IDDCF = '"+Self:oOrdServ:GetIdDCF()+"'"
		cQuery +=    " AND D_E_L_E_T_ = ' '"
		cQuery +=  " ORDER BY R_E_C_N_O_"
		cQuery := ChangeQuery(cQuery)
		cAliasDH1 := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDH1,.F.,.T.)
		While (cAliasDH1)->(!Eof())
			DH1->(dbSetOrder(1))
			DH1->(dbGoTo((cAliasDH1)->RECNODH1))

			If lCabecalho
				aAdd(aRotAuto, {DH1->DH1_DOC, dDataBase})
				cLocOrigem := DH1->DH1_LOCAL
				cEndOrigem := DH1->DH1_LOCALI
				lCabecalho := .F.
			Else
				// ------------Estrutura do Array------------
				// Titulo     Campo      Tipo Tamanho Decimal
				// ---------- ---------- ---- ------- -------
				// Prod.Orig. D3_COD     C         15       0
				// Desc.Orig. D3_DESCRI  C         30       0
				// UM Orig.   D3_UM      C          2       0
				// Armazem Or D3_LOCAL   C          2       0
				// Endereco O D3_LOCALIZ C         15       0
				// Prod.Desti D3_COD     C         15       0
				// Desc.Desti D3_DESCRI  C         30       0
				// UM Destino D3_UM      C          2       0
				// Armazem De D3_LOCAL   C          2       0
				// Endereco D D3_LOCALIZ C         15       0
				// Numero Ser D3_NUMSERI C         20       0
				// Lote       D3_LOTECTL C         10       0
				// Sub-Lote   D3_NUMLOTE C          6       0
				// Validade   D3_DTVALID D          8       0
				// Potencia   D3_POTENCI N          6       2
				// Quantidade D3_QUANT   N         12       2
				// Qt 2aUM    D3_QTSEGUM N         12       2
				// Estornado  D3_ESTORNO C          1       0
				// Sequencia  D3_NUMSEQ  C          6       0
				// Lote Desti D3_LOTECTL C         10       0
				// Validade D D3_DTVALID D          8       0
				// Cod.Servic D3_SERVIC  C          3       0
				// Item Grade D3_ITEMGRD C          3       0
				// ---------- ---------- ---- ------- -------

				// Quando é criado uma transferência por meio de um estorno da liberação do CQ, ao confirmar, a
				// movimentação não deve gerar um novo SD7
				If AllTrim(DH1->DH1_ROTINA) == "MATA175" .And. DH1->DH1_LOCAL == SuperGetMv("MV_CQ",.F.,"98")
					lEstWmsCq := .F. // Variável utilizada na função a261Grava, para impedir a criação do CQ.
				EndIf
				aAdd(aRotAuto,{})
				aAdd(aRotAuto[02],{"D3_COD"    , Self:oMovPrdLot:GetProduto()       , Nil}) // [01] Produto origem
				aAdd(aRotAuto[02],{"D3_DESCRI" , Self:oMovPrdLot:oProduto:GetDesc() , Nil}) // [02] Descrição origem
				aAdd(aRotAuto[02],{"D3_UM"     , Self:oMovPrdLot:oProduto:GetUM()   , Nil}) // [03] Unidade de medica origem
				aAdd(aRotAuto[02],{"D3_LOCAL"  , cLocOrigem                         , Nil}) // [04] Armazém origem
				aAdd(aRotAuto[02],{"D3_LOCALIZ", cEndOrigem                         , Nil}) // [05] Endereço origem
				aAdd(aRotAuto[02],{"D3_COD"    , Self:oMovPrdLot:GetProduto()       , Nil}) // [06] Produto destino
				aAdd(aRotAuto[02],{"D3_DESCRI" , Self:oMovPrdLot:oProduto:GetDesc() , Nil}) // [07] Descrição origem
				aAdd(aRotAuto[02],{"D3_UM"     , Self:oMovPrdLot:oProduto:GetUM()   , Nil}) // [08] Unidade de medida destino
				aAdd(aRotAuto[02],{"D3_LOCAL"  , DH1->DH1_LOCAL                     , Nil}) // [09] Armazém destino
				aAdd(aRotAuto[02],{"D3_LOCALIZ", Self:oMovEndDes:GetEnder()         , Nil}) // [10] Endereço destino DH1->DH1_LOCALI
				aAdd(aRotAuto[02],{"D3_NUMSERI", DH1->DH1_NUMSER                    , Nil}) // [11] Numero de série
				If Self:oMovPrdLot:HasRastro()
					aAdd(aRotAuto[02],{"D3_LOTECTL", DH1->DH1_LOTECT                    , Nil}) // [12] Lote
					aAdd(aRotAuto[02],{"D3_NUMLOTE", DH1->DH1_NUMLOT                    , Nil}) // [13] Sub-Lote
					aAdd(aRotAuto[02],{"D3_DTVALID", DH1->DH1_DTVALI                    , Nil}) // [14] Data de validade
				EndIf
				aAdd(aRotAuto[02],{"D3_POTENCI", CriaVar('D3_POTENCI')              , Nil}) // [15]
				aAdd(aRotAuto[02],{"D3_QUANT"  , DH1->DH1_QUANT                     , Nil}) // [16] Quantidade
				aAdd(aRotAuto[02],{"D3_QTSEGUM", CriaVar("D3_QTSEGUM")              , Nil}) // [17]
				aAdd(aRotAuto[02],{"D3_ESTORNO", CriaVar("D3_ESTORNO")              , Nil}) // [18]
				aAdd(aRotAuto[02],{"D3_NUMSEQ" , DH1->DH1_NUMSEQ                    , Nil}) // [19] Numero sequencial
				aAdd(aRotAuto[02],{"D3_LOTECTL", DH1->DH1_LOTECT                    , Nil}) // [20] Lote destino
				aAdd(aRotAuto[02],{"D3_DTVALID", DH1->DH1_DTVALI                    , Nil}) // [21] Data de validade destino
				aAdd(aRotAuto[02],{"D3_SERVIC" , DH1->DH1_SERVIC                    , Nil}) // [22] Servico
				aAdd(aRotAuto[02],{"D3_ITEMGRD", CriaVar("D3_ITEMGRD")              , Nil}) // [23]
				aAdd(aRotAuto[02],{"D3_IDDCF"  , DH1->DH1_IDDCF                     , Nil}) // [24] Id DCF
			EndIf
			(cAliasDH1)->(dbSkip())
		EndDo
		(cAliasDH1)->(dbCloseArea())

		// Valida se SB2 existe - Armazém Origem
		WmsAvalSB2(cLocOrigem,Self:oMovPrdLot:GetProduto())
		// Valida se SB2 existe - Armazém Destino
		WmsAvalSB2(DH1->DH1_LOCAL,Self:oMovPrdLot:GetProduto())

		// Indica que será DH1 e DCF
		lExecWms       := .T.
		lDocWms        := .T.
		MSExecAuto({|x,y| MATA261(x,y)},aRotAuto,3) //Inclusão
		If lMsErroAuto
			// Erro na criação da SD3 pelo MsExecAuto
			If !IsTelNet()
				MostraErro()
			Else
				VTDispFile(NomeAutoLog(),.t.)
			EndIf
			lRet := .F.
		EndIf
		If lRet
			// Atualiza estoque devolução
			cQuery := " SELECT R_E_C_N_O_ RECNODH1"
			cQuery +=   " FROM "+RetSqlName("DH1")
			cQuery +=  " WHERE DH1_FILIAL = '"+xFilial("DH1")+"'"
			cQuery +=    " AND DH1_IDDCF = '"+Self:oOrdServ:GetIdDCF()+"'"
			cQuery +=    " AND D_E_L_E_T_ = ' '"
			cQuery +=  " ORDER BY R_E_C_N_O_"
			cQuery := ChangeQuery(cQuery)
			cAliasDH1 := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDH1,.F.,.T.)
			While (cAliasDH1)->(!Eof())
				DH1->(dbSetOrder(1))
				DH1->(dbGoTo((cAliasDH1)->RECNODH1))
				// Atualiza DH1
				RecLock("DH1",.F.)
				DH1->DH1_STATUS = "2" // Finalizada
				DH1->(MsUnlock())
				(cAliasDH1)->(dbSkip())
			EndDo
			(cAliasDH1)->(dbCloseArea())
		EndIf
	ElseIf Self:oMovEndOri:GetArmazem() != Self:oMovEndDes:GetArmazem()
		aAdd(aRotAuto, {Self:oOrdServ:GetDocto(), dDataBase})
		aAdd(aRotAuto,{})
		aAdd(aRotAuto[02],{"D3_COD"    , Self:oMovPrdLot:GetProduto()       , Nil}) // [01] Produto origem
		aAdd(aRotAuto[02],{"D3_DESCRI" , Self:oMovPrdLot:oProduto:GetDesc() , Nil}) // [02] Descrição origem
		aAdd(aRotAuto[02],{"D3_UM"     , Self:oMovPrdLot:oProduto:GetUM()   , Nil}) // [03] Unidade de medica origem
		aAdd(aRotAuto[02],{"D3_LOCAL"  , Self:oMovEndOri:GetArmazem()       , Nil}) // [04] Armazém origem
		aAdd(aRotAuto[02],{"D3_LOCALIZ", Self:oMovEndOri:GetEnder()         , Nil}) // [05] Endereço origem
		aAdd(aRotAuto[02],{"D3_COD"    , Self:oMovPrdLot:GetProduto()       , Nil}) // [06] Produto destino
		aAdd(aRotAuto[02],{"D3_DESCRI" , Self:oMovPrdLot:oProduto:GetDesc() , Nil}) // [07] Descrição origem
		aAdd(aRotAuto[02],{"D3_UM"     , Self:oMovPrdLot:oProduto:GetUM()   , Nil}) // [08] Unidade de medida destino
		aAdd(aRotAuto[02],{"D3_LOCAL"  , Self:oMovEndDes:GetArmazem()       , Nil}) // [09] Armazém destino
		aAdd(aRotAuto[02],{"D3_LOCALIZ", Self:oMovEndDes:GetEnder()         , Nil}) // [10] Endereço destino DH1->DH1_LOCALI
		aAdd(aRotAuto[02],{"D3_NUMSERI", Self:oMovPrdLot:GetNumSer()        , Nil}) // [11] Numero de série
		If Self:oMovPrdLot:HasRastro()
			aAdd(aRotAuto[02],{"D3_LOTECTL", Self:oMovPrdLot:GetLoteCtl()       , Nil}) // [12] Lote
			aAdd(aRotAuto[02],{"D3_NUMLOTE", Self:oMovPrdLot:GetNumLote()       , Nil}) // [13] Sub-Lote
			aAdd(aRotAuto[02],{"D3_DTVALID", Self:oMovPrdLot:GetDtValid()       , Nil}) // [14] Data de validade
		EndIf
		aAdd(aRotAuto[02],{"D3_POTENCI", CriaVar('D3_POTENCI')              , Nil}) // [15]
		aAdd(aRotAuto[02],{"D3_QUANT"  , Self:GetQtdMov()                   , Nil}) // [16] Quantidade
		aAdd(aRotAuto[02],{"D3_QTSEGUM", CriaVar("D3_QTSEGUM")              , Nil}) // [17]
		aAdd(aRotAuto[02],{"D3_ESTORNO", CriaVar("D3_ESTORNO")              , Nil}) // [18]
		aAdd(aRotAuto[02],{"D3_NUMSEQ" , ProxNum()                          , Nil}) // [19] Numero sequencial
		aAdd(aRotAuto[02],{"D3_LOTECTL", Self:oMovPrdLot:GetLoteCtl()       , Nil}) // [20] Lote destino
		aAdd(aRotAuto[02],{"D3_DTVALID", Self:oMovPrdLot:GetNumLote()       , Nil}) // [21] Data de validade destino
		aAdd(aRotAuto[02],{"D3_SERVIC" , Self:oMovServic:GetServico()       , Nil}) // [22] Servico
		aAdd(aRotAuto[02],{"D3_ITEMGRD", CriaVar("D3_ITEMGRD")              , Nil}) // [23]
		aAdd(aRotAuto[02],{"D3_IDDCF"  , Self:oOrdServ:GetIdDCF()           , Nil}) // [24] Id DCF

		// Valida se SB2 existe - Armazém Origem
		WmsAvalSB2(Self:oMovEndOri:GetArmazem(),Self:oMovPrdLot:GetProduto())
		// Valida se SB2 existe - Armazém Destino
		WmsAvalSB2(Self:oMovEndDes:GetArmazem(),Self:oMovPrdLot:GetProduto())

		lExecWms := .T.
		lDocWms  := .T.
		MSExecAuto({|x,y| MATA261(x,y)},aRotAuto,3) //Inclusão
		If lMsErroAuto
			// Erro na criação da SD3 pelo MsExecAuto
			If !IsTelNet()
				MostraErro()
			Else
				VTDispFile(NomeAutoLog(),.t.)
			EndIf
			lRet := .F.
		EndIf
	EndIf
	RestArea(aAreaAnt)
Return lRet

//--------------------------------------------------
/*/{Protheus.doc} HasConfSai
Verifica se existe tarefa de conferencia
@author jackson.werka
@since 03/03/2015
@version 1.0
/*/
//--------------------------------------------------
METHOD HasConfSai() CLASS WMSDTCMovimentosServicoArmazem
Local aAreaAnt  := GetArea()
Local lRet      := .F.
Local cQuery    := ""
Local cAliasQry := ""

	cQuery := "SELECT DISTINCT 1"
	cQuery +=  " FROM "+RetSqlName("D12")
	cQuery += " WHERE D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12_SERVIC = '"+Self:oMovServic:GetServico()+"'"
	cQuery +=   " AND D12_ORDTAR > '"+Self:oMovServic:GetOrdem()+"'"
	cQuery +=   " AND D12_TAREFA IN (SELECT DC5.DC5_TAREFA"
	cQuery +=                        " FROM "+RetSqlName("SX5")+" SX5, "+RetSqlName("DC5")+" DC5"
	cQuery +=                       " WHERE X5_FILIAL = '"+xFilial("SX5")+"' "
	cQuery +=                         " AND X5_TABELA = 'L6'"
	cQuery +=                         " AND X5_DESCRI = 'DLConfSai()'"
	cQuery +=                         " AND DC5_FILIAL = '"+xFilial("DC5")+"'"
	cQuery +=                         " AND DC5_SERVIC = '"+Self:oMovServic:GetServico()+"'"
	cQuery +=                         " AND DC5_ORDEM > '"+Self:oMovServic:GetOrdem()+"'"
	cQuery +=                         " AND X5_CHAVE = DC5_FUNEXE"
	cQuery +=                         " AND DC5.D_E_L_E_T_ = ' '"
	cQuery +=                         " AND SX5.D_E_L_E_T_ = ' ')"
	If WmsCarga(Self:oOrdServ:GetCarga())
		cQuery += " AND D12_CARGA = '"+Self:oOrdServ:GetCarga()+"'"
	Else
		cQuery += " AND D12_DOC = '"+Self:oOrdServ:GetDocto()+"'"
	EndIf
	cQuery += " AND D12_STATUS IN ('3','2','4')"
	cQuery += " AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	lRet := (cAliasQry)->(!Eof())
	(cAliasQry)->(DbCloseArea())

	RestArea(aAreaAnt)
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} UpdMntVol
Atualiza montagem de volume
@author felipe.m
@since 08/04/2015
@version 1.0
/*/
//--------------------------------------------------
METHOD UpdMntVol(nQtde,cVolume) CLASS WMSDTCMovimentosServicoArmazem
Local lRet        := .T.
Local cAliasQry   := ""
Local cQuery      := ""
Local aAreaAnt    := GetArea()
Local oMntVolItem := WMSDTCMontagemVolumeItens():New()
Local oVolumeItem := WMSDTCVolumeItens():New()
Local cAliasDCV   := ""
Local nQtdVol     := 0
	cQuery := " SELECT DCF.DCF_CARGA, SC9.C9_PEDIDO, SC9.C9_ITEM, SC9.C9_SEQUEN, SC9.C9_QTDLIB,DCF.DCF_ID,DCR.DCR_QUANT"
	cQuery +=   " FROM "+RetSqlName("DCR")+" DCR"
	cQuery +=  " INNER JOIN "+RetSqlName("D12")+" D12"
	cQuery +=     " ON D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=    " AND DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND D12.D12_IDDCF = DCR.DCR_IDORI"
	cQuery +=    " AND D12.D12_IDMOV = DCR.DCR_IDMOV"
	cQuery +=    " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName("SC9")+" SC9"
	cQuery +=     " ON SC9.C9_FILIAL = '"+xFilial("SC9")+"'"
	cQuery +=    " AND DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND SC9.C9_IDDCF = DCR.DCR_IDDCF"
	cQuery +=    " AND SC9.C9_LOTECTL = D12.D12_LOTECT"
	cQuery +=    " AND SC9.C9_NUMLOTE = D12.D12_NUMLOT"
	cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName("DCF")+" DCF"
	cQuery +=     " ON DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
	cQuery +=    " AND DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND DCF.DCF_ID = DCR.DCR_IDDCF"
	cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND DCR.DCR_IDMOV = '"+Self:GetIdMovto()+"'"
	cQuery +=    " AND DCR.DCR_IDOPER = '"+Self:GetIdOpera()+"'"
	cQuery +=    " AND DCR.DCR_IDORI = '"+Self:oOrdServ:GetIdDCF()+"'"
	cQuery +=    " AND DCR.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	Do While (cAliasQry)->(!Eof()) .And. QtdComp(nQtde) > 0
		// É preciso descontar a quantidade embalada em volumes anteriores
		cQuery := "SELECT SUM(DCV_QUANT) AS SOMADCV"
		cQuery +=  " FROM "+RetSqlName('DCV')+" DCV"
		cQuery += " WHERE DCV_FILIAL = '"+xFilial('DCV')+"'"
		cQuery +=   " AND DCV_CARGA = '"+(cAliasQry)->DCF_CARGA+"'"
		cQuery +=   " AND DCV_PEDIDO = '"+(cAliasQry)->C9_PEDIDO+"'"
		cQuery +=   " AND DCV_CODPRO = '"+Self:oMovPrdLot:GetProduto()+"'"
		cQuery +=   " AND DCV_LOTE = '"+Self:oMovPrdLot:GetLoteCtl()+"'"
		cQuery +=   " AND DCV_SUBLOT = '"+Self:oMovPrdLot:GetNumLote()+"'"
		cQuery +=   " AND DCV_ITEM = '"+(cAliasQry)->C9_ITEM+"'"
		cQuery +=   " AND DCV_SEQUEN = '"+(cAliasQry)->C9_SEQUEN+"'"
		cQuery +=   " AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasDCV := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCV,.F.,.T.)
		// Calculo multiplo para os filhos
		Self:oMovPrdLot:oProduto:oProdComp:SetPrdCmp(Self:oMovPrdLot:GetProduto())
		Self:oMovPrdLot:oProduto:oProdComp:LoadData(2)
		nQtdSld := (((cAliasQry)->C9_QTDLIB * Self:oMovPrdLot:oProduto:oProdComp:GetQtMult()) - (cAliasDCV)->SOMADCV)
		(cAliasDCV)->(dbCloseArea()) // Fecha a query da soma
		If QtdComp(nQtdSld) > QtdComp(nQtde)
			nQtdVol := nQtde
		Else
			nQtdVol := nQtdSld
		EndIf
		If QtdComp(nQtdVol) > QtdComp((cAliasQry)->DCR_QUANT)
			nQtdVol := (cAliasQry)->DCR_QUANT
		EndIf
		If QtdComp(nQtdVol) <= 0
			(cAliasQry)->(dbSkip())
			Loop
		EndIf

		oMntVolItem:SetCarga((cAliasQry)->DCF_CARGA)
		oMntVolItem:SetPedido((cAliasQry)->C9_PEDIDO)
		oMntVolItem:SetPrdOri(Self:oMovPrdLot:GetPrdOri())
		oMntVolItem:SetProduto(Self:oMovPrdLot:GetProduto())
		oMntVolItem:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl())
		oMntVolItem:SetNumLote(Self:oMovPrdLot:GetNumLote())
		// Busca o codigo da montagem de volume
		oMntVolItem:SetCodMnt(oMntVolItem:oMntVol:FindCodMnt())
		If oMntVolItem:LoadData()
			// DCV
			oVolumeItem:SetCodMnt(oMntVolItem:GetCodMnt())
			oVolumeItem:SetCarga(oMntVolItem:GetCarga())
			oVolumeItem:SetPedido(oMntVolItem:GetPedido())
			oVolumeItem:SetCodVol(cVolume)
			oVolumeItem:SetPrdOri(oMntVolItem:GetPrdOri())
			oVolumeItem:SetProduto(oMntVolItem:GetProduto())
			oVolumeItem:SetLoteCtl(oMntVolItem:GetLoteCtl())
			oVolumeItem:SetNumLote(oMntVolItem:GetNumLote())
			oVolumeItem:SetCodOpe(__CUSERID)
			oVolumeItem:SetItem((cAliasQry)->C9_ITEM)
			oVolumeItem:SetSequen((cAliasQry)->C9_SEQUEN)
			oVolumeItem:SetQuant(nQtdVol)
			oVolumeItem:AssignDCV()
			// DCT
			oMntVolItem:SetQtdSep(oMntVolItem:GetQtdSep() + nQtdVol)
			oMntVolItem:SetQtdEmb(oMntVolItem:GetQtdEmb() + nQtdVol)
			oMntVolItem:SetIdDCF((cAliasQry)->DCF_ID)
			If oMntVolItem:UpdateDCT()
				If WmsCarga(oMntVolItem:GetCarga())
					WMV081Fina(1,oMntVolItem:GetCarga(),oMntVolItem:GetPedido(),oMntVolItem:GetCodMnt(),.F.,Self:ChkSolImpE())
				Else
					WMV081Fina(2,Nil,oMntVolItem:GetPedido(),oMntVolItem:GetCodMnt(),.F.,Self:ChkSolImpE())
				EndIf
			Else
				lRet := .F.
				Self:cErro := MntVolItem:oMntVol:GetErro()
			EndIf
			nQtde -= nQtdVol
		EndIf
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
	RestArea(aAreaAnt)
Return lRet

METHOD ChkMntVol(cTipoMnt) CLASS WMSDTCMovimentosServicoArmazem
Return (Self:cMntVol != "0" .And. Self:cMntVol == cTipoMnt)

METHOD ChkDisSep() CLASS WMSDTCMovimentosServicoArmazem
Return (Self:cDisSep == "1")

METHOD ChkConfExp() CLASS WMSDTCMovimentosServicoArmazem
Return (Self:oMovServic:ChkConfExp())

METHOD ChkSolImpE() CLASS WMSDTCMovimentosServicoArmazem
Return (Self:cSolImpEti == "1" .Or. Empty(Self:cSolImpEti))

METHOD UpdSepMov() CLASS WMSDTCMovimentosServicoArmazem
Local lRet        := .T.
Local cAliasQry   := ""
Local cQuery      := ""
Local aAreaAnt    := GetArea()
Local oMntVolItem := Nil
Local oDisSepItem := Nil
Local oConExpItem := Nil
	If Self:ChkConfExp() .Or. Self:ChkDisSep() .Or. Self:ChkMntVol("2") .Or. (Self:ChkMntVol("1") .And. Self:cRadiof == "2")  .Or. (Self:ChkMntVol("1") .And. !oMovimento:ValMntExc())
		cQuery := " SELECT DCF.DCF_CARGA, DCF.DCF_DOCTO, DCR.DCR_QUANT"
		cQuery +=   " FROM "+RetSqlName("DCR")+" DCR"
		cQuery +=  " INNER JOIN "+RetSqlName("DCF")+" DCF"
		cQuery +=     " ON DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
		cQuery +=    " AND DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
		cQuery +=    " AND DCF.DCF_ID = DCR.DCR_IDDCF"
		cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
		cQuery +=  " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
		cQuery +=    " AND DCR.D_E_L_E_T_ = ' '"
		cQuery +=    " AND DCR.DCR_IDMOV = '"+Self:GetIdMovto()+"'"
		cQuery +=    " AND DCR.DCR_IDOPER = '"+Self:GetIdOpera()+"'"
		cQuery +=    " AND DCR.DCR_IDORI = '"+Self:oOrdServ:GetIdDCF()+"'"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
		Do While lRet .And. (cAliasQry)->(!Eof())
			// Montagem de volume
			If Self:ChkMntVol("2") .Or. (Self:ChkMntVol("1") .And. Self:cRadiof == "2") .Or. (Self:ChkMntVol("1") .And. !oMovimento:ValMntExc())
				oMntVolItem := WMSDTCMontagemVolumeItens():New()
				oMntVolItem:SetCarga((cAliasQry)->DCF_CARGA)
				oMntVolItem:SetPedido((cAliasQry)->DCF_DOCTO)
				oMntVolItem:SetPrdOri(Self:oMovPrdLot:GetPrdOri())
				oMntVolItem:SetProduto(Self:oMovPrdLot:GetProduto())
				oMntVolItem:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl())
				oMntVolItem:SetNumLote(Self:oMovPrdLot:GetNumLote())
				// Busca o codigo da montagem de volume
				oMntVolItem:SetCodMnt(oMntVolItem:oMntVol:FindCodMnt())
				If oMntVolItem:LoadData()
					// DCT
					oMntVolItem:SetQtdSep(oMntVolItem:GetQtdSep() + (cAliasQry)->DCR_QUANT)
					If !oMntVolItem:UpdateDCT()
						lRet := .F.
						Self:cErro := MntVolItem:oMntVol:GetErro()
					EndIf
				EndIf
				oMntVolItem:Destroy()
			EndIf
			// Distribuicao de separacao
			If Self:ChkDisSep()
				oDisSepItem := WMSDTCDistribuicaoSeparacaoItens():New()
				oDisSepItem:SetCarga((cAliasQry)->DCF_CARGA)
				oDisSepItem:SetPedido((cAliasQry)->DCF_DOCTO)
				oDisSepItem:SetPrdOri(Self:oMovPrdLot:GetPrdOri())
				oDisSepItem:SetProduto(Self:oMovPrdLot:GetProduto())
				oDisSepItem:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl())
				oDisSepItem:SetNumLote(Self:oMovPrdLot:GetNumLote())
				oDisSepItem:oDisEndOri:SetArmazem(Self:oMovEndDes:GetArmazem())
				oDisSepItem:oDisSep:oDisEndDes:SetArmazem(Self:oMovEndDes:GetArmazem())
				// Busca codigo da distribuição da separação
				oDisSepItem:SetCodDis(oDisSepItem:oDisSep:FindCodDis())
				If oDisSepItem:LoadData()
					oDisSepItem:SetQtdSep(oDisSepItem:GetQtdSep()+(cAliasQry)->DCR_QUANT)
					If !oDisSepItem:UpdateD0E()
						lRet := .F.
						Self:cErro := oDisSepItem:GetErro()
					EndIf
				EndIf
				oDisSepItem:Destroy()
			EndIf
			// Conferencia de expedicao
			If Self:ChkConfExp()
				oConExpItem := WMSDTCConferenciaExpedicaoItens():New()
				oConExpItem:SetCarga((cAliasQry)->DCF_CARGA)
				oConExpItem:SetPedido((cAliasQry)->DCF_DOCTO)
				oConExpItem:SetPrdOri(Self:oMovPrdLot:GetPrdOri())
				oConExpItem:SetProduto(Self:oMovPrdLot:GetProduto())
				oConExpItem:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl())
				oConExpItem:SetNumLote(Self:oMovPrdLot:GetNumLote())
				oConExpItem:SetLibPed(Self:oMovServic:GetLibPed())
				// Busca codigo da conferencia de expedição
				oConExpItem:SetCodExp(oConExpItem:oConfExp:FindCodExp())
				If oConExpItem:LoadData()
					oConExpItem:SetQtdSep(oConExpItem:GetQtdSep()+(cAliasQry)->DCR_QUANT)
					If !oConExpItem:UpdateD02()
						lRet := .F.
						Self:cErro := oConExpItem:GetErro()
					EndIf
				EndIf
				oConExpItem:Destroy()
			EndIf
			(cAliasQry)->(dbSkip())
		EndDo
		(cAliasQry)->(dbCloseArea())
	EndIf
	RestArea(aAreaAnt)
Return lRet

METHOD UpdUltMov() CLASS WMSDTCMovimentosServicoArmazem
Local lRet      := .T.
Local cQuery    := ""
Local cAliasDCF := ""
Local aAreaAnt  := GetArea()
Local oSaldoADis:= Nil
	// Verifica se todos os movimentos da DCF foram concluidos
	// Desconsidera o movimento atual,pois o movimento é a ultima atividade mas não alterou o status
	cQuery := " SELECT DISTINCT DCF.R_E_C_N_O_ RECNODCF"
	cQuery +=   " FROM "+RetSqlName("DCR")+" DCR1"
	cQuery +=  " INNER JOIN "+RetSqlName("DCR")+" DCR2"
	cQuery +=     " ON DCR2.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND DCR1.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND DCR2.DCR_IDORI = DCR1.DCR_IDORI"
	cQuery +=    " AND DCR2.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName("D12")+" D12"
	cQuery +=     " ON D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=    " AND DCR2.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND D12.D12_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	cQuery +=    " AND D12.D12_ORDMOV IN ( '3', '4' )"
	cQuery +=    " AND D12.D12_IDDCF = DCR2.DCR_IDORI"
	cQuery +=    " AND D12.D12_IDMOV = DCR2.DCR_IDMOV"
	cQuery +=    " AND D12.D12_IDOPER = DCR2.DCR_IDOPER"
	cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN "+RetSqlName("DCF")+" DCF"
	cQuery +=     " ON DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
	cQuery +=    " AND DCR2.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND DCF.DCF_ID = DCR2.DCR_IDDCF"
	cQuery +=    " AND DCF.DCF_SEQUEN = DCR2.DCR_SEQUEN"
	cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE DCR1.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND DCR1.DCR_IDORI = '"+Self:oOrdServ:GetIdDCF()+"'"
	cQuery +=    " AND DCR1.DCR_IDMOV = '"+Self:GetIdMovto()+"'"
	cQuery +=    " AND DCR1.DCR_IDOPER = '"+Self:GetIdOpera()+"'"
	cQuery +=    " AND DCR1.D_E_L_E_T_ = ' '"
	cQuery +=    " AND NOT EXISTS (SELECT 1"
	cQuery +=                      " FROM "+RetSqlName("D12")+" D12E"
	cQuery +=                     " WHERE D12E.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=                       " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=                       " AND D12E.D12_STATUS IN ( '4', '3', '2', '-' )"
	cQuery +=                       " AND D12E.D12_IDMOV <> '"+Self:GetIdMovto()+"'"
	cQuery +=                       " AND D12E.D12_IDOPER <> '"+Self:GetIdOpera()+"'"
	cQuery +=                       " AND D12E.D12_SERVIC = D12.D12_SERVIC"
	cQuery +=                       " AND D12E.D12_TAREFA = D12.D12_TAREFA"
	cQuery +=                       " AND D12E.D12_IDDCF = DCR2.DCR_IDORI"
	cQuery +=                       " AND D12E.D_E_L_E_T_ = ' ')"
	cQuery := ChangeQuery(cQuery)
	cAliasDCF := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCF,.F.,.T.)
	If (cAliasDCF)->(!Eof())
		If Self:oMovServic:ChkRecebi()
			// Verifica se controla saldo a distribuir e libera
			oSaldoADis := WMSDTCSaldoADistribuir():New()
			oSaldoADis:oOrdServ:SetIdDCF(Self:oOrdServ:GetIdDCF())
			oSaldoADis:SetQtdSld(Self:oOrdServ:GetQuant())
			If oSaldoADis:LoadData(3)
				oSaldoADis:DeleteD0G()
			EndIf
		EndIf

		// Realiza a verificação quando for um produto partes para realizar a
		// analise de saldo dos filhos e montar o produto pai automaticamente
		If Self:oMovServic:ChkRecebi() .And. Self:oOrdServ:GetOrigem() != "D0A"
			Self:oOrdServ:oProdLote:oProduto:oProdComp:SetPrdCmp(Self:oOrdServ:oProdLote:GetProduto())
			// Quando a movimentação é de um produto pai e ele monta o produto
			If Self:oOrdServ:oProdLote:oProduto:oProdComp:LoadData(2) .And. Self:oOrdServ:oProdLote:oProduto:oProdComp:IsMntPrd()
				Self:oEstEnder:ClearData()
				lRet := Self:oEstEnder:MontPrdPai(.F.,; // lInventario
					{{; // aPais
						Self:oMovEndDes:GetArmazem(),; // Armazém
						Self:oOrdServ:oProdLote:oProduto:oProdComp:GetProduto(),; // Produto Pai
						Self:oMovPrdLot:GetLoteCtl(),; // Lote
						Self:oMovPrdLot:GetNumLote(),; // Sub-Lote
						Self:oMovPrdLot:GetNumSer();   // Numero de Série
					}},;
					{; // aParam - Informações do SD3
						Self:oMovEndDes:GetArmazem(),; // [01] cLocal
						dDataBase,;                    // [02] dData
						Self:oMovPrdLot:GetNumLote(),; // [03] cNumLote
						Self:oMovPrdLot:GetLoteCtl(),; // [04] cLoteCtl
						Self:oMovPrdLot:GetDtValid(),; // [05] dDtValid
						0,;                            // [06] nQtSegUm
						Self:oMovPrdLot:GetNumSer(),;  // [07] cNumSerie
						Self:oMovEndDes:GetEstFis(),;  // [08] cEstFis
						"",;                           // [09] cContagem
						Self:oOrdServ:GetDocto(),;     // [10] cNumDoc
						Self:oOrdServ:GetSerie(),;     // [11] cSerie
						Self:oOrdServ:GetCliFor(),;    // [12] cFornece
						Self:oOrdServ:GetLoja(),;      // [13] cLoja
						dDataBase,;                    // [14] mv_par01 -> D3_EMISSAO
						Self:oOrdServ:oProdLote:oProduto:oProdGen:GetCC(),; // [15] mv_par02 -> D3_CC
						2;                             // [16] mv_par14 -> 1=Pega os custos medios finais;2=Pega os custos medios atuais
					},;
					{dDataBase},;                     // [17] Data da montagem
					@Self:aPrdMont)                   // [18] Array de produtos montados
			EndIf
		EndIf

		If lRet .And. Self:oOrdServ:GetOrigem() == "DH1"
			// Baixa reserva para movimentos de DH1 que não são de endereçamento
			If !Self:oMovServic:ChkRecebi()
				// Baixa da reserva do SB2
				Self:oOrdServ:UpdEmpSB2("-",Self:oMovPrdLot:GetPrdOri(),Self:oMovEndOri:GetArmazem(),Self:oOrdServ:GetQuant())
				// Baixa da reserva do SB8
				If Self:oMovPrdLot:HasRastro() .And. !Empty(Self:oMovPrdLot:GetLoteCtl()+Self:oMovPrdLot:GetNumLote())
					Self:oOrdServ:UpdEmpSB8("-",Self:oMovPrdLot:GetPrdOri(),Self:oMovEndOri:GetArmazem(),Self:oMovPrdLot:GetLoteCtl(), Self:oMovPrdLot:GetNumLote(), Self:oOrdServ:GetQuant())
				EndIf
			EndIf
		EndIf
		// Efetua movimentação de estoque SD3 para os movimentos de transferencia
		If lRet .And. Self:oMovServic:ChkTransf()
			lRet := Self:MakeTrfSD3()
		EndIf

		If Self:oMovServic:ChkRecebi()
			If ExistBlock("ULTMOVENDCA")
				ExecBlock("ULTMOVENDCA",.F.,.F.,{Self:oOrdServ:GetIdDCF()})
			EndIf
		EndIf
	EndIf
	(cAliasDCF)->(dbCloseArea())
	RestArea(aAreaAnt)
Return lRet

METHOD ChkEndOri(lConsMov,lMovEst) CLASS WMSDTCMovimentosServicoArmazem
Local lRet      := .T.
Local nSaldoPrd := 0
Local nSaldoPRE := 0
Local nSaldoPRS := 0
Default lConsMov := .F. // Desconta quantidade da movimentação da quantidade saida prevista, pois quantidade do movimento está inclusa.
Default lMovEst  := .F. // Considera apenas o saldo atual do endereço, pois está efetuando efetivamente a movimentação de estoque

	If Self:oMovEndOri:LoadData(Nil,.T.)
		If Self:oMovEndOri:GetStatus() == "3" // Endereço bloqueado
			Self:cErro := WmsFmtMsg(STR0020,{{"[VAR01]",Self:oMovEndOri:GetEnder()}}) // O endereço origem [VAR01] está bloqueado.
			lRet := .F.
		ElseIf Self:oMovEndOri:GetStatus() == "5" // Endereço com bloqueio de saída
			Self:cErro := WmsFmtMsg(STR0021,{{"[VAR01]",Self:oMovEndOri:GetEnder()}}) // O endereço origem [VAR01] está com bloqueio de saída.
			lRet := .F.
		ElseIf Self:oMovEndOri:GetStatus() == "6" // Endereço com bloqueio de inventário
			Self:cErro := WmsFmtMsg(STR0022,{{"[VAR01]",Self:oMovEndOri:GetEnder()}}) // O endereço origem [VAR01] está com bloqueio de inventário.
			lRet := .F.
		EndIf
	EndIf
	If lRet .And. !Self:oMovServic:ChkConfer()
		Self:oEstEnder:ClearData()
		Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndOri:GetArmazem())
		Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndOri:GetEnder())
		Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem())
		Self:oEstEnder:oProdLote:SetPrdOri(Self:oMovPrdLot:GetPrdOri())   // Produto Origem
		Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto())
		Self:oEstEnder:oProdLote:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl())
		Self:oEstEnder:oProdLote:SetNumLote(Self:oMovPrdLot:GetNumLote())
		Self:oEstEnder:oProdLote:SetNumSer(Self:oMovPrdLot:GetNumSer())
		If Self:oEstEnder:LoadData()
			nSaldoPrd := Self:oEstEnder:GetQtdEst() - ( Self:oEstEnder:GetQtdEmp() + Self:oEstEnder:GetQtdBlq() )
			nSaldoPRE := Self:oEstEnder:GetQtdEPr()
			nSaldoPRS := Self:oEstEnder:GetQtdSPr()
			// Utiliza o saldo descontando a saida prevista
			If (Iif(lMovEst,QtdComp(nSaldoPrd),QtdComp(nSaldoPrd - IIf(lConsMov,(nSaldoPRS-Self:nQuant),nSaldoPRS))) < QtdComp(Self:nQuant))
				If QtdComp(nSaldoPRE) > 0 .Or. QtdComp(nSaldoPRS) > 0
					Self:cErro := WmsFmtMsg(STR0016,{{"[VAR01]",Self:oMovPrdLot:GetProduto()},{"[VAR02]",Self:oMovEndOri:GetEnder()}})  // Existem atividades a executar que comprometem o saldo do produto [VAR01] no endereço [VAR02].
					Self:cErro += CLRF+WmsFmtMsg(STR0011,{{"[VAR01]",Transf(nSaldoPrd,PesqPictQt('D12_QTDMOV',14))}})                   // Endereço possui saldo de [VAR01].
					Self:cErro += CLRF+WmsFmtMsg(STR0012,{{"[VAR01]",Transf(nSaldoPRE,PesqPictQt('D12_QTDMOV',14))}})                   // Entrada prevista de [VAR01].
					Self:cErro += CLRF+WmsFmtMsg(STR0015,{{"[VAR01]",Transf(nSaldoPRS,PesqPictQt('D12_QTDMOV',14))}})                   // Saída prevista de [VAR01].
				Else
					Self:cErro += WmsFmtMsg(STR0017,{{"[VAR01]",Self:oMovPrdLot:GetProduto()},{"[VAR02]",Self:oMovEndOri:GetEnder()}})  // Saldo do produto [VAR01] no endereço [VAR02] insuficiente para movimentação.
					Self:cErro += CLRF+WmsFmtMsg(STR0011,{{"[VAR01]",Transf(nSaldoPrd,PesqPictQt('D12_QTDMOV',14))}})                   // Endereço possui saldo de [VAR01].
				EndIf
				lRet := .F.
			EndIf
		Else
			Self:cErro := WmsFmtMsg(STR0026,{{"[VAR01]",Self:oMovEndOri:GetEnder()},{"[VAR02]",Self:oMovPrdLot:GetProduto()}}) // Não existe saldo no endereço: [VAR01] para o produto: [VAR02]
			lRet := .F.
		EndIf
	EndIf
Return lRet

METHOD ChkEndDes(lConsMov) CLASS WMSDTCMovimentosServicoArmazem
Local lRet       := .T.
Local nCapEnder  := 0
Local oEstFis    := WMSDTCEstruturaFisica():New()
Local lPercOcup  := .F.
Local cTipEstVld := "3|5"
Local nSaldoPrd  := 0
Local nSaldoPRF  := 0
Local nSaldoD14  := 0
Local nSaldoRF   := 0
Local nQtdNorma  := 0
Local oProdZona  := Nil
Default lConsMov := .F.

	If Self:oMovEndDes:LoadData(Nil,.T.)
		If Self:oMovEndDes:GetStatus() == "3" // Endereço bloqueado
			Self:cErro := WmsFmtMsg(STR0005,{{"[VAR01]",Self:oMovEndDes:GetEnder()}}) // Endereço destino [VAR01] está bloqueado.
			lRet := .F.
		EndIf
		If Self:oMovEndDes:GetStatus() == "4" // Endereço com bloqueio de entrada
			Self:cErro := WmsFmtMsg(STR0023,{{"[VAR01]",Self:oMovEndDes:GetEnder()}}) // Endereço destino [VAR01] está com bloqueio de entrada.
			lRet := .F.
		EndIf
		If Self:oMovEndDes:GetStatus() == "6" // Endereço com bloqueio de inventário
			Self:cErro := WmsFmtMsg(STR0024,{{"[VAR01]",Self:oMovEndDes:GetEnder()}}) // Endereço destino [VAR01] está com bloqueio de inventário.
			lRet := .F.
		EndIf
	Else
		Self:cErro := Self:oMovEndDes:GetErro() // Erro do LoadData
		lRet := .F.
	EndIf
	If lRet
		oEstFis:SetEstFis(Self:oMovEndDes:GetEstFis())
		If !oEstFis:LoadData()
			Self:cErro := WmsFmtMsg(STR0006,{{"[VAR01]",Self:oMovEndDes:GetEstFis()}}) // Estrutura física [VAR01] não cadastrada. (DC8)
			lRet := .F.
		EndIf
	EndIf
	// Valida se tipo de estrutura é picking e estorno não realiza a
	// validação de capacidade do endereço.
	If lRet .And. oEstFis:GetTipoEst() == '2'
		cTipEstVld := "2|3|5"
	EndIf
	If lRet .And. !(oEstFis:GetTipoEst() $ cTipEstVld)
		// Verifica Sequência de Abastecimento
		Self:oMovSeqAbt:SetProduto(self:oMovPrdLot:GetProduto())
		Self:oMovSeqAbt:SetArmazem(Self:oMovEndDes:GetArmazem())
		Self:oMovSeqAbt:SetEstFis(Self:oMovEndDes:GetEstFis())
		If !Self:oMovSeqAbt:LoadData(2)
			Self:cErro := WmsFmtMsg(STR0007,{{"[VAR01]",self:oMovPrdLot:GetProduto()},{"[VAR02]",Self:oMovEndDes:GetArmazem()},{"[VAR03]",Self:oMovEndDes:GetEstFis()}}) // Produto [VAR01] não possui sequência de abastecimento para Armazém/Estrutura [VAR02]/[VAR03]. (DC3)
			lRet := .F.
		EndIf
		If lRet
			// Verifica Zona Armazenagem Alternativa
			If Self:oMovPrdLot:GetCodZona() <> Self:oMovEndDes:GetCodZona()
				oProdZona := WMSDTCProdutoZona():New()
				oProdZona:SetProduto(Self:oMovPrdLot:GetProduto())
				oProdZona:SetCodZona(Self:oMovEndDes:GetCodZona())
				If !oProdZona:LoadData()
					Self:cErro := WmsFmtMsg(STR0008,{{"[VAR01]",Self:oMovPrdLot:GetProduto()},{"[VAR02]",Self:oMovEndDes:GetCodZona()}}) // Produto [VAR01] não está cadastrado para a zona armazenagem [VAR02]. (SB5,DCH)
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
	If lRet .And. !(oEstFis:GetTipoEst() $ cTipEstVld)
		// Verifica se o endereço utiliza percentual de ocupação
		lPercOcup := WmsChkDCP(Self:oMovEndDes:GetArmazem(),Self:oMovEndDes:GetEnder(),Self:oMovEndDes:GetEstFis(),Self:oMovSeqAbt:GetCodNor(),Self:oMovPrdLot:GetProduto())
		Self:oEstEnder:ClearData()
		Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndDes:GetArmazem())
		Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndDes:GetEnder())
		Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem())
		Self:oEstEnder:oProdLote:SetPrdOri("")
		Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto())
		Self:oEstEnder:oProdLote:SetNumSer(Self:oMovPrdLot:GetNumSer())
		// Saldo do produto
		nSaldoPrd := Self:oEstEnder:ConsultSld(.F.,.F.,.F.,.F.)
		// Saldo Previsto Entrada
		nSaldoPRF := Self:oEstEnder:ConsultSld(.T.,.F.,.F.,.F.) - nSaldoPrd
		// Saldo produto/lote/sublote
		Self:oEstEnder:oProdLote:SetLoteCtl(Self:oMovPrdlot:GetLoteCtl())
		Self:oEstEnder:oProdLote:SetNumLote(Self:oMovPrdLot:GetNumLote())
		nSaldoLT  := Self:oEstEnder:ConsultSld(.T.)
		If lPercOcup
			nSaldoD14 := nSaldoPrd
			nSaldoRF  := nSaldoPRF
		Else
			Self:oEstEnder:oProdLote:SetPrdOri("")
			Self:oEstEnder:oProdLote:SetProduto("")
			Self:oEstEnder:oProdLote:SetLoteCtl("")
			Self:oEstEnder:oProdLote:SetNumLote("")
			// Saldo do endereco
			nSaldoD14 := Self:oEstEnder:ConsultSld(.F.,.F.,.F.,.F.)
			// Saldo Previsto entrada no Endereco
			nSaldoRF  := Self:oEstEnder:ConsultSld(.T.,.F.,.F.,.F.) - nSaldoD14
		EndIf
		nCapEnder := DLQtdNorma(Self:oMovPrdLot:GetProduto(),Self:oMovEndDes:GetArmazem(),Self:oMovEndDes:GetEstFis(),/*cDesUni*/,.T.,Self:oMovEndDes:GetEnder()) // Considerar a qtd pelo nr de unitizadores
		// Deve verificar se a quantidade a transferir não ultrapassa a capacidade do endereço
		If QtdComp(nSaldoD14 + IIf(lConsMov,(nSaldoRF - Self:nQuant),nSaldoRF) + Self:nQuant) > QtdComp(nCapEnder)
			Self:cErro := WmsFmtMsg(STR0009,{{"[VAR01]",Transf(Self:nQuant,PesqPictQt('D12_QTDMOV',14))},{"[VAR02]",Self:oMovEndDes:GetEnder()}}) // Movimentação de [VAR01] para o endereço [VAR02] excedendo a capacidade de armazenagem.
			Self:cErro += CLRF+WmsFmtMsg(STR0010,{{"[VAR01]",Transf(nCapEnder,PesqPictQt('D12_QTDMOV',14))}})                                     // Capacidade total do endereço de [VAR01].
			If nSaldoD14 > 0
				Self:cErro += CLRF+WmsFmtMsg(STR0011,{{"[VAR01]",Transf(nSaldoD14,PesqPictQt('D12_QTDMOV',14))}}) // Endereço possui saldo de [VAR01].
			EndIf
			If nSaldoRF > 0
				Self:cErro += CLRF+WmsFmtMsg(STR0012,{{"[VAR01]",Transf(nSaldoRF,PesqPictQt('D12_QTDMOV',14))}})  // Entrada prevista de [VAR01].
			EndIf
			lRet := .F.
		EndIf

		// Se não compartilha endereço, deve verificar se o endereço está em uso por outro produto
		If lRet .And. Self:oMovSeqAbt:GetTipoEnd() != "4"
			If QtdComp(nSaldoPrd + nSaldoPRF) != QtdComp(nSaldoD14 + nSaldoRF)
				Self:cErro := WmsFmtMsg(STR0013,{{"[VAR01]",Self:oMovEndDes:GetEnder()}}) // Endereço [VAR01] em uso por outro produto.
				lRet := .F.
			EndIf
		EndIf
		// Se não compartilha endereço e não endereça produtos de mesmo lote,
		// deve verificar se o endereço está em uso por outro lote
		If lRet .And. Self:oMovSeqAbt:GetTipoEnd() == '3'
			If nSaldoLT != (nSaldoD14 + nSaldoRF) // A consulta de saldo por lote não está sendo feita separadamente, por isso não precisa somar RF
				Self:cErro := WmsFmtMsg(STR0014,{{"[VAR01]",Self:oMovEndDes:GetEnder()}}) // Endereço [VAR01] em uso por outro lote.
				lRet := .F.
			EndIf
		EndIf
	EndIf

	If lRet
		nQtdNorma := DLQtdNorma(Self:oMovPrdLot:GetProduto(),Self:oMovEndDes:GetArmazem(),Self:oMovEndDes:GetEstFis(),/*cDesUni*/,.F.,Self:oMovEndDes:GetEnder()) //Considerar somente a norma
		If QtdComp(nQtdNorma) == QtdComp(0)
			Self:cErro := STR0032 // Norma do endereço destino não cadastrada!
			lRet := .F.
		EndIf
	EndIf
Return lRet

METHOD UpdLibVol() CLASS WMSDTCMovimentosServicoArmazem
Local lRet      := .T.
Local oMntVol   := Nil
Local cAliasDCF := ""
Local cQuery    := ""
	// Verifica se todos os movimentos da DCF foram concluidos
	// Desconsidera o movimento atual,pois o movimento é a ultima atividade mas não alterou o status
	cQuery := "SELECT DISTINCT DCF.DCF_CARGA, DCF.DCF_DOCTO"
	cQuery +=  " FROM "+RetSqlName("DCR")+" DCR1,"+RetSqlName("D12")+" D12,"+RetSqlName("DCR")+" DCR,"+RetSqlName("DCF")+" DCF"
	cQuery += " WHERE DCR1.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=   " AND DCR1.DCR_IDORI = '"+Self:oOrdServ:GetIdDCF()+"'"
	cQuery +=   " AND DCR1.DCR_IDMOV = '"+Self:GetIdMovto()+"'"
	cQuery +=   " AND DCR1.DCR_IDOPER = '"+Self:GetIdOpera()+"'"
	cQuery +=   " AND DCR1.D_E_L_E_T_ = ' '"
	cQuery +=   " AND DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=   " AND DCR.DCR_IDORI = DCR1.DCR_IDORI"
	cQuery +=   " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	cQuery +=   " AND DCR.DCR_IDORI = D12.D12_IDDCF"
	cQuery +=   " AND DCR.DCR_IDMOV = D12.D12_IDMOV"
	cQuery +=   " AND DCR.DCR_IDOPER = D12.D12_IDOPER"
	cQuery +=   " AND DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
	cQuery +=   " AND DCF.DCF_ID = DCR.DCR_IDDCF"
	cQuery +=   " AND DCR.DCR_SEQUEN = DCF.DCF_SEQUEN"
	cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=   " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D12.D12_STATUS <> '0'"
	cQuery +=   " AND D12.D12_ORDTAR = '"+Self:oMovServic:GetOrdem()+"'"
	cQuery +=   " AND D12.D12_ORDMOV IN ('3','4')"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	cQuery +=   " AND NOT EXISTS (SELECT 1"
	cQuery +=                     " FROM "+RetSqlName("D12")+" D12E"
	cQuery +=                    " WHERE D12E.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=                      " AND DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=                      " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=                      " AND D12E.D12_IDDCF = DCR.DCR_IDORI"
	cQuery +=                      " AND D12E.D12_IDMOV <> '"+Self:GetIdMovto()+"'"
	cQuery +=                      " AND D12E.D12_IDOPER <> '"+Self:GetIdOpera()+"'"
	cQuery +=                      " AND D12E.D12_SERVIC = D12.D12_SERVIC"
	cQuery +=                      " AND D12E.D12_TAREFA = D12.D12_TAREFA"
	cQuery +=                      " AND D12E.D12_ORDATI = D12.D12_ORDATI"
	cQuery +=                      " AND D12E.D12_STATUS IN ('4','3','2','-')"
	cQuery +=                      " AND D12E.D_E_L_E_T_ = ' ')"
	cQuery := ChangeQuery(cQuery)
	cAliasDCF := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCF,.F.,.T.)
	If (cAliasDCF)->(!Eof())
		oMntVol := WMSDTCMontagemVolume():New()
	EndIf
	Do While (cAliasDCF)->(!Eof())
		oMntVol:SetCarga((cAliasDCF)->DCF_CARGA)
		oMntVol:SetPedido((cAliasDCF)->DCF_DOCTO)
		// Busca codigo da montagem
		oMntVol:SetCodMnt(oMntVol:FindCodMnt())
		If oMntVol:LoadData()
			If oMntVol:GetStatus() == "3"
				oMntVol:LiberSC9()
			EndIf
		EndIf
		(cAliasDCF)->(dbSkip())
	EndDo
	(cAliasDCF)->(dbCloseArea())
Return lRet

//--------------------------------------------------
/*/{Protheus.doc} MakeUpdSD3
Atualiza SD3 liberação requisição
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD MakeUpdSD3() CLASS WMSDTCMovimentosServicoArmazem
Local lRet       := .T.
Local cAliasD12  := ""
Local cAliasDH1  := ""
Local cQuery     := ""
Local aAreaAnt   := GetArea()
Local aTamSX3    := TamSx3("DCR_QUANT")
Local aCab       := {}
Local aRotAuto   := {}
Local cProduto   := ""
Local nQuant     := 0
Local oMovEstEnd := WMSDTCMovimentosEstoqueEndereco():New()
Local nI         := 0
Local aErro      := {}
Local cErro      := ""
Local lBaixaEst  := Self:GetBxEsto() == "1"

Private lMsErroAuto := .F.
Private lExecWms    := Nil
Private lDocWms     := Nil

	cQuery := "SELECT D12.D12_PRODUT,"
	cQuery +=       " D12.D12_LOTECT,"
	cQuery +=       " D12.D12_NUMLOT,"
	cQuery +=       " D12.D12_NUMSER,"
	cQuery +=       " SUM(DCR.DCR_QUANT) DCR_QUANT"
	cQuery +=  " FROM "+RetSqlName("DCR")+" DCR, "+RetSqlName("D12")+" D12"
	cQuery += " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=   " AND DCR.DCR_IDDCF  = '"+Self:oOrdServ:GetIdDCF()+"'"
	cQuery +=   " AND DCR.DCR_SEQUEN = '"+Self:oOrdServ:GetSequen()+"'"
	cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_SERVIC = '"+Self:oMovServic:GetServico()+"'"
	cQuery +=   " AND D12.D12_PRDORI = '"+Self:oOrdServ:oProdLote:GetPrdOri()+"'"
	cQuery +=   " AND D12.D12_SEQUEN = DCR.DCR_SEQUEN"
	cQuery +=   " AND D12.D12_IDDCF  = DCR.DCR_IDORI"
	cQuery +=   " AND D12.D12_IDMOV  = DCR.DCR_IDMOV"
	cQuery +=   " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D12.D12_ORDTAR = '"+Self:oMovServic:GetOrdem()+"'"
	cQuery +=   " AND D12.D12_ORDMOV IN ('3','4')"
	cQuery +=   " AND NOT EXISTS (SELECT 1"
	cQuery +=                     " FROM "+RetSqlName("D12")+" D12E"
	cQuery +=                    " WHERE D12E.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=                      " AND DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=                      " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=                      " AND D12E.D12_IDDCF = DCR.DCR_IDORI"
	cQuery +=                      " AND D12E.D12_IDMOV <> '"+Self:GetIdMovto()+"'"
	cQuery +=                      " AND D12E.D12_IDOPER <> '"+Self:GetIdOpera()+"'"
	cQuery +=                      " AND D12E.D12_SERVIC = D12.D12_SERVIC"
	cQuery +=                      " AND D12E.D12_TAREFA = D12.D12_TAREFA"
	cQuery +=                      " AND D12E.D12_ORDATI = D12.D12_ORDATI"
	cQuery +=                      " AND D12E.D12_STATUS IN ('4','3','2','-')"
	cQuery +=                      " AND D12E.D_E_L_E_T_ = ' ')"
	cQuery += " GROUP BY D12.D12_PRODUT,"
	cQuery +=          " D12.D12_LOTECT,"
	cQuery +=          " D12.D12_NUMLOT,"
	cQuery +=          " D12.D12_NUMSER"
	cQuery += " ORDER BY D12.D12_PRODUT,"
	cQuery +=          " D12.D12_LOTECT,"
	cQuery +=          " D12.D12_NUMLOT"
	cQuery := ChangeQuery(cQuery)
	cAliasD12 := GetNextAlias()
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
	TcSetField(cAliasD12,'DCR_QUANT','N',aTamSX3[1],aTamSX3[2])
	Do While lRet .And. (cAliasD12)->(!Eof())
		// Para efetuar a movimentação da SD3 somente para o primeiro produto
		If Empty(cProduto)
			cProduto := (cAliasD12)->D12_PRODUT
		EndIf
		If cProduto == (cAliasD12)->D12_PRODUT
			// Somente para o primeiro item, ajusta o item pai
			Self:oMovPrdLot:oProduto:oProdComp:SetPrdCmp((cAliasD12)->D12_PRODUT)
			Self:oMovPrdLot:oProduto:oProdComp:LoadData(2)
			nQuant  := ((cAliasD12)->DCR_QUANT / Self:oMovPrdLot:oProduto:oProdComp:GetQtMult())

			Self:oMovPrdLot:SetLoteCtl((cAliasD12)->D12_LOTECT)
			Self:oMovPrdLot:SetNumLote((cAliasD12)->D12_NUMLOT)
			Self:oMovPrdLot:LoadData()
			cQuery := " SELECT R_E_C_N_O_ RECNODH1"
			cQuery +=   " FROM "+RetSqlName("DH1")
			cQuery +=  " WHERE DH1_FILIAL = '"+xFilial("DH1")+"'"
			cQuery +=    " AND DH1_IDDCF = '"+Self:GetIdDCF()+"'"
			cQuery +=    " AND D_E_L_E_T_ = ' '"
			cQuery +=  " ORDER BY R_E_C_N_O_"
			cQuery := ChangeQuery(cQuery)
			cAliasDH1 := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDH1,.F.,.T.)
			If (cAliasDH1)->(!Eof())
				DH1->(dbSetOrder(1))
				DH1->(dbGoTo((cAliasDH1)->RECNODH1))

				// Baixa da reserva do SB2
				Self:oOrdServ:UpdEmpSB2("-",Self:oMovPrdLot:GetPrdOri(),Self:oMovEndOri:GetArmazem(),Self:oOrdServ:GetQuant())
				// Baixa da reserva do SB8
				If Self:oMovPrdLot:HasRastro() .And. !Empty(Self:oMovPrdLot:GetLoteCtl()+Self:oMovPrdLot:GetNumLote())
					Self:oOrdServ:UpdEmpSB8("-",Self:oMovPrdLot:GetPrdOri(),Self:oMovEndOri:GetArmazem(),Self:oMovPrdLot:GetLoteCtl(), Self:oMovPrdLot:GetNumLote(), Self:oOrdServ:GetQuant())
				EndIf

				// Verifica se movimentação baixa estoque
				If lBaixaEst
					// Cabeçalho SD3
					aAdd(aCab,{"D3_TM"     , DH1->DH1_TM , Nil})
					aAdd(aCab,{"D3_DOC"    , DH1->DH1_DOC, Nil})
					aAdd(aCab,{"D3_EMISSAO", dDataBase   , Nil})
					// Itens SD3
					aAdd(aRotAuto,{})
					aAdd(aRotAuto[01], {"D3_NUMSEQ" , DH1->DH1_NUMSEQ           ,Nil})
					aAdd(aRotAuto[01], {"D3_COD"    , DH1->DH1_PRODUT           ,Nil})
					If Self:oMovPrdLot:HasRastro()
						aAdd(aRotAuto[01], {"D3_LOTECTL", Self:oMovPrdLot:GetLoteCtl(),Nil})
						aAdd(aRotAuto[01], {"D3_NUMLOTE", Self:oMovPrdLot:GetNumLote(),Nil})
						aAdd(aRotAuto[01], {"D3_DTVALID", Self:oMovPrdLot:GetDtValid(),Nil}) // [21] Data de validade destino
					EndIf
					aAdd(aRotAuto[01], {"D3_LOCAL"  , DH1->DH1_LOCAL            ,Nil})
					aAdd(aRotAuto[01], {"D3_LOCALIZ", DH1->DH1_LOCALI           ,Nil})
					aAdd(aRotAuto[01], {"D3_QUANT"  , nQuant                    ,Nil})
					aAdd(aRotAuto[01], {"D3_TRT"    , DH1->DH1_TRT              ,Nil})
					aAdd(aRotAuto[01], {"D3_PROJPMS", DH1->DH1_PROJPM           ,Nil})
					aAdd(aRotAuto[01], {"D3_TASKPMS", DH1->DH1_TASKPM           ,Nil})
					aAdd(aRotAuto[01], {"D3_CLVL"   , DH1->DH1_CLVL             ,Nil})
					aAdd(aRotAuto[01], {"D3_SERVIC" , DH1->DH1_SERVIC           ,Nil})
					aAdd(aRotAuto[01], {"D3_STSERV" , Self:oOrdServ:GetStServ() ,Nil})
					aAdd(aRotAuto[01], {"D3_CC"     , DH1->DH1_CC               ,Nil})
					aAdd(aRotAuto[01], {"D3_CONTA"  , DH1->DH1_CONTA            ,Nil})
					aAdd(aRotAuto[01], {"D3_ITEMCTA", DH1->DH1_ITEMCT           ,Nil})
					aAdd(aRotAuto[01], {"D3_OP"     , DH1->DH1_OP               ,Nil})
					aAdd(aRotAuto[01], {"D3_NUMSA"  , DH1->DH1_NUMSA            ,Nil})
					aAdd(aRotAuto[01], {"D3_ITEMSA" , DH1->DH1_ITEMSA           ,Nil})
					aAdd(aRotAuto[01], {"D3_IDDCF"  , DH1->DH1_IDDCF            ,Nil})
					aAdd(aRotAuto[01], {"D3_REGWMS" , Self:oOrdServ:GetRegra()  ,Nil})

					// Valida se SB2 existe
					WmsAvalSB2(DH1->DH1_LOCAL,DH1->DH1_PRODUT)

					// Indica que será DH1 e DCF
					lExecWms       := .T.
					lDocWms        := .T.
					// Realiza a baixa do SD3 com base no DH1
					MSExecAuto({|x,y,z| MATA241(x,y,z)},aCab,aRotAuto,3) //Inclusão
					If lMsErroAuto
						// Erro na criação da SD3 pelo MsExecAuto
						If !IsTelNet()
							MostraErro()
						Else
							VTDispFile(NomeAutoLog(),.t.)
						EndIf
						lRet := .F.
					EndIf
				EndIf
				If lRet
					DH1->(dbGoTo((cAliasDH1)->RECNODH1))
					// Atualiza Status
					RecLock("DH1",.F.)
					DH1->DH1_STATUS = "2" // Ordem de serviço realizada
					DH1->(MsUnlock())
				EndIf
				(cAliasDH1)->(dbCloseArea())
			EndIf
		EndIf
		If lRet
			// AtualizaSaldo
			// Carrega dados para Estoque por Endereço
			Self:oEstEnder:ClearData()
			Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndDes:GetArmazem() )
			Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndDes:GetEnder() )
			Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem())
			Self:oEstEnder:oProdLote:SetPrdOri(Self:oOrdServ:oProdLote:GetPrdOri())
			Self:oEstEnder:oProdLote:SetProduto((cAliasD12)->D12_PRODUT ) // Componente
			Self:oEstEnder:oProdLote:SetLoteCtl((cAliasD12)->D12_LOTECT ) // Lote do produto principal que deverá ser o mesmo no componentes
			Self:oEstEnder:oProdLote:SetNumLote((cAliasD12)->D12_NUMLOT ) // Sub-Lote do produto principal que deverá ser o mesmo no componentes
			Self:oEstEnder:SetQuant((cAliasD12)->DCR_QUANT )
			// Realiza Saída Armazem Estoque por Endereço
			Self:oEstEnder:UpdSaldo("999",lBaixaEst /*lEstoque*/,.F. /*lEntPrev*/,.F. /*lSaiPrev*/,.T. /*lEmpenho*/,.F. /*lBloqueio*/)
			// Ajusta Kardex
			// Ordem de servico
			If lBaixaEst
				oMovEstEnd:oOrdServ:SetIdDCF(Self:oOrdServ:GetIdDCF())
				oMovEstEnd:oOrdServ:LoadData()
				// Produto/Lote
				oMovEstEnd:oMovPrdLot:SetArmazem(Self:oMovPrdLot:GetArmazem())
				oMovEstEnd:oMovPrdLot:SetPrdOri(Self:oOrdServ:oProdLote:GetPrdOri())
				oMovEstEnd:oMovPrdLot:SetProduto((cAliasD12)->D12_PRODUT)
				oMovEstEnd:oMovPrdLot:SetLoteCtl((cAliasD12)->D12_LOTECT)
				oMovEstEnd:oMovPrdLot:SetNumLote((cAliasD12)->D12_NUMLOT)
				oMovEstEnd:oMovPrdLot:SetNumSer((cAliasD12)->D12_NUMSER)
				oMovEstEnd:oMovPrdLot:LoadData()
				// Endereço
				oMovEstEnd:oEndereco:SetArmazem(Self:oMovEndDes:GetArmazem())
				oMovEstEnd:oEndereco:SetEnder(Self:oMovEndDes:GetEnder())
				oMovEstEnd:oEndereco:LoadData()
				// Quantidade
				oMovEstEnd:SetQtdEst((cAliasD12)->DCR_QUANT)
				lRet := oMovEstEnd:MovEstExit()
			EndIf
			(cAliasD12)->(dbSkip())
		Else
			Exit
		EndIf
	EndDo
	(cAliasD12)->(dbCloseArea())
	RestArea(aAreaAnt)
Return lRet
//--------------------------------------------------
/*/{Protheus.doc} RevOriSD3
Atualiza SD3 estorno registro origem
@author felipe.m
@since 23/12/2014
@version 1.0
/*/
//--------------------------------------------------
METHOD RevOriSD3() CLASS WMSDTCMovimentosServicoArmazem
Local aAreaAnt   := GetArea()
Local aAreaSD3   := SD3->(GetArea())
Local cAliasSD3  := ""
Local cQuery     := ""
Local cDocumento := PadR(Self:oOrdServ:GetDocto(),TamSx3("D3_DOC")[1])
Local cTm        := ""
	cAliasSD3 := GetNextAlias()
	cQuery := "SELECT R_E_C_N_O_ RECSD3"
	cQuery += " FROM "+RetSqlName('SD3')+" SD3"
	cQuery += " WHERE SD3.D3_FILIAL = '"+xFilial("SD3")+"'"
	cQuery += " AND SD3.D3_DOC = '"+cDocumento+"'"
	cQuery += " AND SD3.D3_NUMSEQ = '"+Self:oOrdServ:GetNumSeq()+"'"
	cQuery += " AND SD3.D3_TM > '500'"
	cQuery += " AND SD3.D3_ESTORNO = ' '"
	cQuery += " AND SD3.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD3,.F.,.T.)
	If (cAliasSD3)->(!Eof())
		SD3->(MsGoTo((cAliasSD3)->RECSD3))
		RecLock('SD3',.F.)
		SD3->D3_ESTORNO := 'S'
		MsUnlock()
		cTm := SD3->D3_TM
	EndIf
	(cAliasSD3)->(dbCloseArea())
	RestArea(aAreaSD3)
	RestArea(aAreaAnt)
Return cTm
//--------------------------------------------------
/*/{Protheus.doc} ReverseAgl
Estorno de movimentação aglutinada
@author alexsander.correa
@since 13/07/2015
@version 1.0
/*/
//--------------------------------------------------
METHOD ReverseAgl(cIdDCF,nQtdMovto) CLASS WMSDTCMovimentosServicoArmazem
Local lRet    := .T.
Local oMovAux := WMSDTCMovimentosServicoArmazem():New()

	If Empty(cIdDCF) .Or. !(QtdComp(nQtdMovto) > 0)
		Self:cErro := STR0027 // Parâmetros não informados!
		lRet := .F.
	EndIf
	If lRet

		// Ajusta o movimento origem descontando a quantidade a ser estornada
		Self:nQtdOrig  -= nQtdMovto
		Self:nQtdMovto -= nQtdMovto
		If Self:nQtdLida > 0
			Self:nQtdLida  -= nQtdMovto
		EndIf
		// Atualiza movimento origem
		Self:UpdateD12()
		// Cria novo movimento considerando com base no origem
		// Contendo as informações do movimentos aglutinado que será
		// Estornado
		// Atribui ordem de serviço
		oMovAux:oOrdServ:SetIdDCF(cIdDCF)
		oMovAux:oOrdServ:LoadData()
		// Atribui o produto/lote/sublote
		oMovAux:oMovPrdLot:SetArmazem(Self:oMovPrdLot:GetArmazem())
		oMovAux:oMovPrdLot:SetPrdOri(Self:oMovPrdLot:GetPrdOri())
		oMovAux:oMovPrdLot:SetProduto(Self:oMovPrdLot:GetProduto())
		oMovAux:oMovPrdLot:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl())
		oMovAux:oMovPrdLot:SetNumLote(Self:oMovPrdLot:GetNumLote())
		oMovAux:oMovPrdLot:LoadData()
		// Atribui servico x tarefa
		oMovAux:oMovServic:SetServico(Self:oMovServic:GetServico())
		oMovAux:oMovServic:SetTarefa(Self:oMovServic:GetTarefa())
		oMovAux:oMovServic:SetOrdem(Self:oMovServic:GetOrdem())
		oMovAux:oMovServic:LoadData()
		// Atribui atividade
		oMovAux:oMovTarefa:SetTarefa(Self:oMovServic:GetTarefa())
		oMovAux:oMovTarefa:SetOrdem(Self:oMovTarefa:GetOrdem())
		oMovAux:oMovTarefa:LoadData()
		// Atribui endereço origem
		oMovAux:oMovEndOri:SetArmazem(Self:oMovEndOri:GetArmazem())
		oMovAux:oMovEndOri:SetEnder(Self:oMovEndOri:GetEnder())
		oMovAux:LoadData()
		// Atribui endereço destino
		oMovAux:oMovEndDes:SetArmazem(Self:oMovEndDes:GetArmazem())
		oMovAux:oMovEndDes:SetEnder(Self:oMovEndDes:GetEnder())
		oMovAux:oMovEndDes:LoadData()
		// Atribui demais dados
		oMovAux:cIdMovto   := Self:cIdMovto
		oMovAux:cLibPed    := Self:cLibPed
		oMovAux:cRadioF    := Self:cRadioF
		oMovAux:cCodVolume := Self:cCodVolume
		oMovAux:cIdVolume  := Self:cIdVolume
		oMovAux:cIdUnitiz  := Self:cIdUnitiz
		oMovAux:cSeqCarga  := Self:cSeqCarga
		oMovAux:dDtGeracao := Self:dDtGeracao
		oMovAux:cHrGeracao := Self:cHrGeracao
		oMovAux:cSeqPrior  := Self:cSeqPrior
		oMovAux:cPriori    := Self:cPriori
		oMovAux:dDtInicio  := Self:dDtGeracao
		oMovAux:cHrInicio  := Self:cHrGeracao
		oMovAux:dDtFinal   := Self:dDtGeracao
		oMovAux:cHrFinal   := Self:cHrGeracao
		oMovAux:cRecHumano := Self:cRecHumano
		oMovAux:cAnomalia  := Self:cAnomalia
		oMovAux:cMapaSep   := Self:cMapaSep
		oMovAux:cMapaCon   := Self:cMapaCon
		oMovAux:cMapaTipo  := Self:cMapaTipo
		oMovAux:cRecConf   := Self:cRecConf
		oMovAux:cRecEmbal  := Self:cRecEmbal
		oMovAux:cEndConf   := Self:cEndConf
		oMovAux:cOcorre    := Self:cOcorre
		oMovAux:nQtdErro   := Self:nQtdErro
		oMovAux:cMntVol    := Self:cMntVol
		oMovAux:cOrdMov    := Self:cOrdMov
		oMovAux:cAtuEst    := Self:cAtuEst
		oMovAux:nQtdMovto  := nQtdMovto
		oMovAux:nQtdLida   := nQtdMovto
		oMovAux:cStatus    := "1"
		oMovAux:lEstAglu   := .T.
		// Grava novo movimento
		If oMovAux:RecordD12()
			// Carrega classe com o novo movimento
			If !Self:GoToD12(oMovAux:GetRecno())
				lRet := .F.
			EndIf
		Else
			Self:cErro := oMovAux:GetErro()
			lRet := .F.
		EndIf
	EndIf
Return lRet

METHOD VldEndInv() CLASS WMSDTCMovimentosServicoArmazem
Local lRet := .T.
Local oEndAux := WMSDTCEndereco():New()

	If Self:oMovServic:GetTipo() == "1" // Movimento de entrada
		// Seta o armazem destino do inventario
		Self:SetArmInv(Self:oMovEndDes:GetArmazem())
		oEndAux:SetArmazem(Self:oMovEndDes:GetArmazem())

	ElseIf Self:oMovServic:GetTipo() $ "2|3" // Movimento de saida/interno
		// Seta o armazem origem do inventario
		Self:SetArmInv(Self:oMovEndOri:GetArmazem())
		oEndAux:SetArmazem(Self:oMovEndOri:GetArmazem())
	EndIf

	oEndAux:SetEnder(Self:GetEndInv())
	If oEndAux:LoadData()
		If oEndAux:GetStatus() == "6"
			Self:cErro := WmsFmtMsg(STR0025,{{"[VAR01]",cEndereco}})// Endereço [VAR01] está bloqueado para inventário.
			lRet := .F.
		EndIf
	Else
		Self:cErro := oEndAux:GetErro()
		lRet := .F.
	EndIf

	If !lRet .And. Self:oMovServic:GetTipo() == "3" .And. Self:oMovEndOri:GetArmazem() != Self:oMovEndDes:GetArmazem()
		// Seta o armazem destino do inventario
		Self:SetArmInv(Self:oMovEndDes:GetArmazem())
		oEndAux:SetArmazem(Self:oMovEndDes:GetArmazem())

		oEndAux:SetEnder(Self:GetEndInv())
		If oEndAux:LoadData()
			If oEndAux:GetStatus() == "6"
				Self:cErro := WmsFmtMsg(STR0025,{{"[VAR01]",cEndereco}}) // Endereço [VAR01] está bloqueado para inventário.
				lRet := .F.
			Else
				lRet := .T.
			EndIf
		Else
			Self:cErro := oEndAux:GetErro()
			lRet := .F.
		EndIf
	EndIf

Return lRet

METHOD HasAgluAti() CLASS WMSDTCMovimentosServicoArmazem
Local lRet := .T.
Local oRelacMov := WMSDTCRelacionamentoMovimentosServicoArmazem():New()
	oRelacMov:SetIdDCF(Self:oOrdServ:GetIdDCF())
	oRelacMov:SetIdMovto(Self:GetIdMovto())
	oRelacMov:SetIdOpera(Self:GetIdOpera())
	lRet := oRelacMov:HasAgluAti()
Return lRet

METHOD UpdExpedic() CLASS WMSDTCMovimentosServicoArmazem
Local lRet        := .T.
Local cQuery      := ""
Local cAliasQry   := ""
Local oMntVolItem := Nil
Local oDisSepItem := Nil
Local oConExpItem := Nil
	cQuery := " SELECT DCF.DCF_CARGA,"
	cQuery +=        " DCF.DCF_DOCTO,"
	cQuery +=        " DCF.DCF_ID,"
	cQuery +=        " DCR.DCR_QUANT"
	cQuery +=   " FROM "+RetSqlName("DCR")+" DCR"
	cQuery +=  " INNER JOIN "+RetSqlName("DCF")+" DCF"
	cQuery +=     " ON DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
	cQuery +=    " AND DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND DCF.DCF_ID = DCR.DCR_IDDCF"
	cQuery +=    " AND DCF.DCF_STSERV <> '3'"
	cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=  " WHERE DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=    " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=    " AND DCR.DCR_IDORI = '"+Self:oOrdServ:GetIdDCF()+"'"
	cQuery +=    " AND DCR.DCR_IDMOV = '"+Self:GetIdMovto()+"'"
	cQuery +=    " AND DCR.DCR_IDOPER = '"+Self:GetIdOpera()+"'"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	Do While (cAliasQry)->(!Eof())
		// Valida se possui montagem de volume
		If Self:oMovServic:ChkMntVol()
			oMntVolItem := WMSDTCMontagemVolumeItens():New()
			oMntVolItem:SetCarga((cAliasQry)->DCF_CARGA)
			oMntVolItem:SetPedido((cAliasQry)->DCF_DOCTO)
			oMntVolItem:SetPrdOri(Self:oMovPrdLot:GetPrdOri())
			oMntVolItem:SetProduto(Self:oMovPrdLot:GetProduto())
			oMntVolItem:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl())
			oMntVolItem:SetNumLote(Self:oMovPrdLot:GetNumLote())
			oMntVolItem:SetLibPed(Self:oMovServic:GetLibPed())
			oMntVolItem:SetMntExc(Self:oMovServic:GetMntExc())
			// Busca o código da montagem de volume
			oMntVolItem:SetCodMnt(oMntVolItem:oMntVol:FindCodMnt())
			oMntVolItem:SetIdDCF((cAliasQry)->DCF_ID)
			oMntVolItem:SetQtdOri((cAliasQry)->DCR_QUANT)
			lRet := oMntVolItem:AssignDCT()
			If !lRet
				Self:cErro := oMntVolItem:GetErro()
			EndIf
			oMntVolItem:Destroy()
		EndIf
		// Enquanto for maior que zero, vai separando a quantidade de uma norma ou o restante
		// Deve verificar se a estrutura da sequência de abastecimento utiliza distribuição da separação
		If lRet .And. Self:oMovServic:ChkDisSep()
			oDisSepItem := WMSDTCDistribuicaoSeparacaoItens():New()
			oDisSepItem:oDisSep:SetCarga((cAliasQry)->DCF_CARGA)
			oDisSepItem:oDisSep:SetPedido((cAliasQry)->DCF_DOCTO)
			oDisSepItem:oDisSep:oDisEndDes:SetArmazem(Self:oMovEndDes:GetArmazem())
			oDisSepItem:SetPrdOri(Self:oMovPrdLot:GetPrdOri())
			oDisSepItem:oDisPrdLot:SetProduto(Self:oMovPrdLot:GetProduto())
			oDisSepItem:oDisPrdLot:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl())
			oDisSepItem:oDisPrdLot:SetNumLote(Self:oMovPrdLot:GetNumLote())
			oDisSepItem:oDisPrdLot:SetNumSer(Self:oMovPrdLot:GetNumSer())
			oDisSepItem:oDisEndOri:SetArmazem(Self:oMovEndDes:GetArmazem())
			oDisSepItem:oDisEndOri:SetEnder(Self:oMovEndDes:GetEnder())
			// Busca codigo da distribuição da separação
			oDisSepItem:SetCodDis(oDisSepItem:oDisSep:FindCodDis())
			oDisSepItem:SetIdDCF((cAliasQry)->DCF_ID)
			oDisSepItem:SetQtdOri((cAliasQry)->DCR_QUANT)
			lRet := oDisSepItem:AssignD0E()
			If !lRet
				Self:cErro := oDisSepItem:GetErro()
			EndIf
			oDisSepItem:Destroy()
		EndIf
		// Valida se possui conferencia de expedição
		If lRet .And. Self:oMovServic:ChkConfExp()
			oConExpItem := WMSDTCConferenciaExpedicaoItens():New()
			oConExpItem:SetCarga((cAliasQry)->DCF_CARGA)
			oConExpItem:SetPedido((cAliasQry)->DCF_DOCTO)
			oConExpItem:SetPrdOri(Self:oMovPrdLot:GetPrdOri())
			oConExpItem:SetProduto(Self:oMovPrdLot:GetProduto())
			oConExpItem:SetLoteCtl(Self:oMovPrdLot:GetLoteCtl())
			oConExpItem:SetNumLote(Self:oMovPrdLot:GetNumLote())
			oConExpItem:SetLibPed(Self:oMovServic:GetLibPed())
			// Busca codigo da conferencia de expedição
			oConExpItem:SetCodExp(oConExpItem:oConfExp:FindCodExp())
			oConExpItem:SetIdDCF((cAliasQry)->DCF_ID)
			oConExpItem:SetQtdOri((cAliasQry)->DCR_QUANT)
			lRet := oConExpItem:AssignD02()
			If !lRet
				Self:cErro := oConExpItem:GetErro()
			EndIf
			oConExpItem:Destroy()
		EndIf
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
Return lRet
/*---------------------------------------------------------
---ChkSitMov
---Verifica a situação do moviemento para permitir alterar o endereço.
---felipe.m 13/11/2015
---------------------------------------------------------*/
METHOD ChkSitMov() CLASS WMSDTCMovimentosServicoArmazem
Local lRet := .T.
Local cQuery := ""
Local cAliasD12 := ""

	cQuery := " SELECT D12.D12_STATUS"
	cQuery +=   " FROM "+RetSqlName("D12")+" D12"
	cQuery += "  WHERE D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=    " AND D12.D12_IDDCF = '"+Self:GetIdDCF()+"'"
	cQuery +=    " AND D12.D12_IDMOV = '"+Self:GetIdMovto()+"'"
	cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD12 := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
	Do While (cAliasD12)->(!Eof())

		If !((cAliasD12)->D12_STATUS $ "2|4")
			lRet := .F.
			Exit
		EndIf

		(cAliasD12)->(dbSkip())
	EndDo
	(cAliasD12)->(dbCloseArea())

Return lRet

METHOD UpdEndOri(cNewEnd) CLASS WMSDTCMovimentosServicoArmazem
Local aAreaD12  := D12->(GetArea())
Local lRet      := .T.
Local cQuery    := ""
Local cAliasD12 := ""
Local oMovAux   := WMSDTCMovimentosServicoArmazem():New()
Local lEmpPrev  := Self:oMovServic:ChkSepara()
Local lChanged  := .F.
	cQuery := " SELECT R_E_C_N_O_ RECD12"
	cQuery +=   " FROM "+RetSqlName('D12')+" D12"
	cQuery +=  " WHERE D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=    " AND D12_DOC = '"+Self:oOrdServ:GetDocto()+"'"
	cQuery +=    " AND D12_CLIFOR = '"+Self:oOrdServ:GetCliFor()+"'"
	cQuery +=    " AND D12_LOJA = '"+Self:oOrdServ:GetLoja()+"'"
	cQuery +=    " AND D12_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	cQuery +=    " AND D12_LOCDES = '"+Self:oMovEndDes:GetArmazem()+"'"
	cQuery +=    " AND D12_ENDDES = '"+Self:oMovEndDes:GetEnder()+"'"
	cQuery +=    " AND D12_LOCORI = '"+Self:oMovEndOri:GetArmazem()+"'"
	cQuery +=    " AND D12_ENDORI = '"+Self:oMovEndOri:GetEnder()+"'"
	cQuery +=    " AND D12_IDMOV = '"+Self:GetIdMovto()+"'"
	cQuery +=    " AND D12_STATUS IN ('2','4')"
	cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD12 := GetNExtAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD12,.F.,.T.)
	While (cAliasD12)->(!Eof())
		oMovAux:GoToD12((cAliasD12)->RECD12)
		// Atualização do endereço do moviemento
		If oMovAux:IsUpdEst()
			Self:oEstEnder:ClearData()
			Self:oEstEnder:oEndereco:SetArmazem(oMovAux:oMovEndOri:GetArmazem())
			Self:oEstEnder:oEndereco:SetEnder(oMovAux:oMovEndOri:GetEnder())
			Self:oEstEnder:oProdLote:SetArmazem(oMovAux:oMovPrdLot:GetArmazem())
			Self:oEstEnder:oProdLote:SetPrdOri(oMovAux:oMovPrdLot:GetPrdOri())
			Self:oEstEnder:oProdLote:SetProduto(oMovAux:oMovPrdLot:GetProduto())
			Self:oEstEnder:oProdLote:SetLoteCtl(oMovAux:oMovPrdLot:GetLoteCtl())
			Self:oEstEnder:oProdLote:SetNumLote(oMovAux:oMovPrdLot:GetNumLote())
			Self:oEstEnder:SetQuant(oMovAux:GetQtdMov())
			// Desfaz saída prevista e empenho previsto do endereco atual
			Self:oEstEnder:UpdSaldo('999',.F. /*lEstoque*/,.F. /*lEntPrev*/,.T./*lSaiPrev*/,.F./*lEmpenho*/,.F. /*lBloqueio*/,lEmpPrev /*lEmpPrev*/)
			// Gera saída prevista e empenho previsto para o endereco novo
			Self:oEstEnder:oEndereco:SetEnder(cNewEnd)
			Self:oEstEnder:UpdSaldo('499',.F. /*lEstoque*/,.F. /*lEntPrev*/,.T./*lSaiPrev*/,.F./*lEmpenho*/,.F. /*lBloqueio*/,lEmpPrev /*lEmpPrev*/)
			lChanged := .T.
		EndIf
		// Atualiza o endereco na movimentação convocada
		oMovAux:oMovEndOri:SetEnder(cNewEnd)
		oMovAux:UpdateD12()

		If lChanged .And. !Empty(oMovAux:oOrdServ:oOrdEndOri:GetEnder())
			If oMovAux:oOrdServ:GetOrigem() == "DH1"
				// Atualiza o endereço na DH1 quando foi informado.
				DH1->(dbSetOrder(1)) // DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ
				DH1->(dbSeek(xFilial("DH1")+oMovAux:oOrdServ:GetDocto()+oMovAux:oMovEndOri:GetArmazem()+oMovAux:oOrdServ:GetNumSeq()))
				Do While DH1->(!Eof()) .And. xFilial("DH1")+oMovAux:oOrdServ:GetDocto()+oMovAux:oMovEndDes:GetArmazem()+oMovAux:oOrdServ:GetNumSeq() == DH1->(DH1_FILIAL+DH1_DOC+DH1_LOCAL+DH1_NUMSEQ)
					If oMovAux:GetIdDCF() == DH1->DH1_IDDCF
						RecLock('DH1',.F.)
						DH1->DH1_LOCALI := cNewEnd
						DH1->(MsUnLock())
					EndIf
					DH1->(dbSkip())
				EndDo
				SD3->(dbSetOrder(3)) // D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ+D3_CF
				SD3->(dbSeek(xFilial("SD3")+oMovAux:oOrdServ:GetDocto()+oMovAux:oMovEndOri:GetArmazem()+oMovAux:oOrdServ:GetNumSeq()))
				Do While SD3->(!Eof()) .And. xFilial("DH1")+oMovAux:oOrdServ:GetDocto()+oMovAux:oMovEndDes:GetArmazem()+oMovAux:oOrdServ:GetNumSeq() == SD3->(D3_FILIAL+D3_COD+D3_LOCAL+D3_NUMSEQ)
					If oMovAux:GetIdDCF() == SD3->SD3_IDDCF
						RecLock('SD3',.F.)
						SD3->D3_LOCALIZ := cNewEnd
						SD3->(MsUnLock())
					EndIf
					SD3->(dbSkip())
				EndDo
			ElseIf oMovAux:oOrdServ:GetOrigem() == "SC9"
				SC9->(dbSetOrder(9)) // C9_FILIAL+C9_IDDCF
				If SC9->(dbSeek(xFilial("SC9")+Self:GetIdDCF()))
					SC6->(dbSetOrder(1)) // C6_FILIAL+C6_NUM+C6_ITEM+C6_PRODUTO
					If SC6->(dbSeek(xFilial("SC6")+SC9->(C9_PEDIDO+C9_ITEM+C9_PRODUTO)))
						RecLock('SC6',.F.)
						SC6->C6_LOCALIZ := cNewEnd
						SC6->(MsUnLock())
					EndIf
				EndIf
			EndIf
			oMovAux:oOrdServ:oOrdEndOri:SetEnder(cNewEnd)
			oMovAux:oOrdServ:UpdateDCF()
		EndIf

		(cAliasD12)->(dbSkip())
	EndDo
	(cAliasD12)->(dbCloseArea())

	RestArea(aAreaD12)
Return lRet

METHOD ChkFinMov(aErroFin) CLASS WMSDTCMovimentosServicoArmazem
Local lRet       := .T.

Default aErroFin := {}
	// Finalizar ou Apontar a movimentação
	Self:SetQuant(Self:GetQtdMov())
	// Valida bloqueio produto (B1_MSBLQL)
	If !WmsSB1Blq(Self:oMovPrdLot:GetProduto(),@Self:cErro)
		lRet := .F.
	EndIf
	// Chama o ChkEndDes ou ChkEndOri
	If lRet .And. Self:oMovServic:ChkReabast() .And. !Self:ChkEndDes(.T.)
		lRet := .F.
	EndIf
	// Desconsidera bloqueio, bloqueio de saída, bloqueio de inventário.
	If lRet .And. !Self:oMovServic:ChkConfer()
		If !Self:ChkEndOri(.T.,.T.)
			lRet := .F.
		EndIf
		// Desconsidera bloqueio, bloqueio de entrada, bloqueio de inventário.
		If lRet .And. !Self:ChkEndDes(.T.)
			lRet := .F.
		EndIf
	EndIf
	// Grava array de erros se houver
	If !lRet
		Aadd(aErroFin, WmsFmtMsg(STR0028,{{"[VAR01]",Self:oOrdServ:GetDocto()+Iif(!Empty(Self:oOrdServ:GetSerie()),"/"+AllTrim(Self:oOrdServ:GetSerie()),'')},{"[VAR02]",Self:oOrdServ:oProdLote:GetProduto()},{"[VAR03]",Self:GetIdDCF()},{"[VAR04]",Self:GetIdMovto()},{"[VAR05]",Self:GetIdOpera()}}) + CLRF +Self:GetErro()) // SIGAWMS - OS [VAR01] - Produto: [VAR02] - Id. OS: [VAR03] - Id. Movimento: [VAR04] - Id. Operação: [VAR05].
	EndIf
Return lRet

/*----------------------------------------------------------------------
---ChkEndD0F
---Método utilizado para verificar se o endereço destino está definido
---felipe.m 22/04/2016
----------------------------------------------------------------------*/
METHOD ChkEndD0F() CLASS WMSDTCMovimentosServicoArmazem
Local lRet       := .T.
Local aAreaD0F   := D0F->(GetArea())
Local cAliasD0F  := ""
Local cQuery     := ""
	// Busca as informações do documento de montagem/desmontagem
	cAliasD0F := GetNextAlias()
	cQuery := " SELECT D0F.D0F_ENDER"
	cQuery +=   " FROM "+RetSqlName("SD1")+" SD1, "+RetSqlName("D06")+" D06, "+RetSqlName("D0F")+" D0F"
	cQuery +=  " WHERE SD1.D1_FILIAL = '"+xFilial("SD1")+"'"
	cQuery +=    " AND SD1.D1_NUMSEQ = '"+Self:oOrdServ:GetNumSeq()+"'"
	cQuery +=    " AND SD1.D_E_L_E_T_ = ' '"
	cQuery +=    " AND D06.D06_FILIAL = '"+xFilial("D06")+"'"
	cQuery +=    " AND D06.D06_CODDIS = SD1.D1_CODDIS"
	cQuery +=    " AND D06.D_E_L_E_T_ = ' '"
	cQuery +=    " AND D0F.D0F_FILIAL = '"+xFilial("D0F")+"'"
	cQuery +=    " AND D0F.D0F_CODDIS = D06.D06_CODDIS"
	cQuery +=    " AND D0F.D0F_DOC = SD1.D1_DOC"
	cQuery +=    " AND D0F.D0F_SERIE = SD1.D1_SERIE"
	cQuery +=    " AND D0F.D0F_FORNEC = SD1.D1_FORNECE"
	cQuery +=    " AND D0F.D0F_LOJA = SD1.D1_LOJA"
	cQuery +=    " AND D0F.D0F_PRODUT = SD1.D1_COD"
	cQuery +=    " AND D0F.D0F_ITEM = SD1.D1_ITEM"
	cQuery +=    " AND D0F.D0F_LOCAL = '"+Self:oMovEndDes:GetArmazem() +"'"
	cQuery +=    " AND D0F.D0F_ENDER = '"+Self:oMovEndDes:GetEnder() +"'"
	cQuery +=    " AND D0F.D_E_L_E_T_ = ' '"
	cQuery +=  " ORDER BY D0F.D0F_ENDER"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD0F,.F.,.T.)
	lRet := !(cAliasD0F)->(!Eof())
	(cAliasD0F)->(dbCloseArea())
	RestArea(aAreaD0F)
Return lRet
/*----------------------------------------------------------------------
---ChkEndD0B
---Método utilizado para verificar se o endereço destino está definido
---felipe.m 22/04/2016
----------------------------------------------------------------------*/
METHOD ChkEndD0B() CLASS WMSDTCMovimentosServicoArmazem
Local lRet       := .T.
Local aAreaD0B   := D0B->(GetArea())
Local cAliasD0B  := ""
Local cQuery     := ""
	cQuery := "SELECT D0B.D0B_ENDDES"
	cQuery +=  " FROM "+RetSqlName("D0B")+" D0B"
	cQuery += " WHERE D0B.D0B_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=   " AND D0B.D0B_IDDCF = '"+Self:oOrdServ:GetIdDCF()+"'"
	cQuery +=   " AND D0B.D0B_ENDDES = '" +Space(TamSx3("D0B_ENDDES")[1])+ "'"
	cQuery +=   " AND D0B.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasD0B := GetNextAlias()
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasD0B,.F.,.T.)
	lRet :=!(cAliasD0B)->(!Eof())
	(cAliasD0B)->(dbCloseArea())
	RestArea(aAreaD0B)
Return lRet
/*----------------------------------------------------------------------
---ValCapReab
---Método utilizado para verificar a capacidade da estrutura de picking
---para convocar a atividades de reabastecimento
---alexsander.correa 07/11/2016
----------------------------------------------------------------------*/
METHOD ValCapReab() CLASS WMSDTCMovimentosServicoArmazem
Local lRet       := .T.
Local nCapEnder  := 0
Local lPercOcup  := .F.
Local nSaldoPrd  := 0
Local nSaldoD14  := 0
	// Verifica se o endereço utiliza percentual de ocupação
	lPercOcup := WmsChkDCP(Self:oMovEndDes:GetArmazem(),Self:oMovEndDes:GetEnder(),Self:oMovEndDes:GetEstFis(),Self:oMovSeqAbt:GetCodNor(),Self:oMovPrdLot:GetProduto())
	Self:oEstEnder:ClearData()
	Self:oEstEnder:oEndereco:SetArmazem(Self:oMovEndDes:GetArmazem())
	Self:oEstEnder:oEndereco:SetEnder(Self:oMovEndDes:GetEnder())
	Self:oEstEnder:oProdLote:SetArmazem(Self:oMovPrdLot:GetArmazem())
	Self:oEstEnder:oProdLote:SetPrdOri("")
	Self:oEstEnder:oProdLote:SetProduto(Self:oMovPrdLot:GetProduto())
	Self:oEstEnder:oProdLote:SetNumSer(Self:oMovPrdLot:GetNumSer())
	// Saldo do produto
	nSaldoPrd := Self:oEstEnder:ConsultSld(.F.,.F.,.F.,.F.)

	If lPercOcup
		nSaldoD14 := nSaldoPrd
	Else
		Self:oEstEnder:oProdLote:SetPrdOri("")
		Self:oEstEnder:oProdLote:SetProduto("")
		Self:oEstEnder:oProdLote:SetLoteCtl("")
		Self:oEstEnder:oProdLote:SetNumLote("")
		// Saldo do endereco
		nSaldoD14 := Self:oEstEnder:ConsultSld(.F.,.F.,.F.,.F.)
	EndIf
	nCapEnder := DLQtdNorma(Self:oMovPrdLot:GetProduto(),Self:oMovEndDes:GetArmazem(),Self:oMovEndDes:GetEstFis(),/*cDesUni*/,.T.,Self:oMovEndDes:GetEnder()) // Considerar a qtd pelo nr de unitizadores
	If nSaldoD14 > nCapEnder
		lRet := .F.
	EndIf
Return lRet
/*----------------------------------------------------------------------
---ValMntExc
---Método utilizado para verificar a montagem de volume exclusiva para movimentos aglutinados
---amanda.vieira 09/11/2016
----------------------------------------------------------------------*/
METHOD ValMntExc() CLASS WMSDTCMovimentosServicoArmazem
Local cQuery    := ""
Local cAliasQry := ""
Local lRet      := .T.
Local lCarga    := (SuperGetMV('MV_WMSACAR', .F., 'S')=='S')

	If Self:GetAgluti() == "1"
		cQuery := " SELECT DCFA.DCF_CARGA,"
		cQuery +=        " DCFA.DCF_DOCTO"
		cQuery +=   " FROM "+RetSqlName('DCR')+" DCRA"
		cQuery +=  " INNER JOIN "+RetSqlName('DCF')+" DCFA"
		cQuery +=     " ON DCFA.DCF_FILIAL = '"+xFilial('DCF')+"'"
		cQuery +=    " AND DCFA.DCF_ID     = DCRA.DCR_IDDCF"
		cQuery +=    " AND DCFA.DCF_STSERV = '3'"
		cQuery +=    " AND DCFA.D_E_L_E_T_ = ' '"
		cQuery +=  " INNER JOIN "+RetSqlName('DCS')+" DCSA"
		cQuery +=     " ON DCSA.DCS_FILIAL = '"+xFilial('DCS')+"'"
		cQuery +=    " AND DCSA.DCS_CODMNT = (SELECT MAX(DCSB.DCS_CODMNT) DCS_CODMNT"
		cQuery +=                            " FROM "+RetSqlName('DCS')+" DCSB"
		cQuery +=                           " WHERE DCSB.DCS_FILIAL = DCSA.DCS_FILIAL"
		cQuery +=                             " AND DCSB.DCS_CARGA  = DCSA.DCS_CARGA"
		cQuery +=                             " AND DCSB.DCS_PEDIDO = DCSA.DCS_PEDIDO"
		cQuery +=                             " AND DCSB.D_E_L_E_T_ = ' ')"
		cQuery +=    " AND DCSA.DCS_CARGA  = DCFA.DCF_CARGA"
		cQuery +=    " AND DCSA.DCS_PEDIDO = DCFA.DCF_DOCTO"
		cQuery +=    " AND DCSA.DCS_MNTEXC <> '0'"
		cQuery +=    " AND DCSA.D_E_L_E_T_ = ' '"
		cQuery +=  " WHERE DCRA.DCR_FILIAL = '"+xFilial('DCR')+"'"
		cQuery +=    " AND DCRA.DCR_IDMOV  = '"+Self:GetIdMovto()+"'"
		cQuery +=    " AND DCRA.DCR_IDOPER = '"+Self:GetIdOpera()+"'"
		cQuery +=    " AND DCRA.DCR_IDORI  = '"+Self:oOrdServ:GetIdDCF()+"'"
		cQuery +=    " AND ((DCSA.DCS_MNTEXC = '1' AND EXISTS( SELECT DCFB.DCF_CARGA"
		cQuery +=                                              " FROM "+RetSqlName('DCR')+" DCRB"
		cQuery +=                                             " INNER JOIN "+RetSqlName('DCF')+" DCFB"
		cQuery +=                                                " ON DCFB.DCF_FILIAL = DCFA.DCF_FILIAL"
		cQuery +=                                               " AND DCFB.DCF_ID     = DCRB.DCR_IDDCF"
		cQuery +=                                               " AND DCFB.DCF_STSERV = '3'"
		cQuery +=                                               " AND DCFB.D_E_L_E_T_ = ' '"
		cQuery +=                                             " WHERE DCRB.DCR_FILIAL = DCRA.DCR_FILIAL"
		cQuery +=                                               " AND DCRB.DCR_IDMOV  = DCRA.DCR_IDMOV"
		cQuery +=                                               " AND DCRB.DCR_IDOPER = DCRA.DCR_IDOPER"
		cQuery +=                                               " AND DCRB.DCR_IDORI  = DCRA.DCR_IDORI"
		If lCarga
			cQuery +=                                           " AND (DCFB.DCF_CARGA = '"+Space(TamSx3("DCF_CARGA")[1])+"'"
			cQuery +=                                            " OR DCFB.DCF_CARGA <> DCFA.DCF_CARGA)"
		Else
			cQuery +=                                           " AND DCFB.DCF_DOCTO <> DCFA.DCF_DOCTO"
		EndIf
		cQuery +=                                               " AND DCRB.D_E_L_E_T_ = ' ') )"
		cQuery +=      " OR (DCSA.DCS_MNTEXC = '2' AND EXISTS( SELECT DCFB.DCF_DOCTO"
		cQuery +=                                              " FROM "+RetSqlName('DCR')+" DCRB"
		cQuery +=                                             " INNER JOIN "+RetSqlName('DCF')+" DCFB"
		cQuery +=                                                " ON DCFB.DCF_FILIAL = DCFA.DCF_FILIAL"
		cQuery +=                                               " AND DCFB.DCF_ID     = DCRB.DCR_IDDCF"
		cQuery +=                                               " AND DCFB.DCF_STSERV = '3'"
		If lCarga
			cQuery +=                                           " AND (DCFB.DCF_CARGA = '"+Space(TamSx3("DCF_CARGA")[1])+"'"
			cQuery +=                                            " OR DCFB.DCF_CARGA <> DCFA.DCF_CARGA)"
		EndIf
		cQuery +=                                               " AND DCFB.DCF_DOCTO <> DCFA.DCF_DOCTO"
		cQuery +=                                               " AND DCFB.D_E_L_E_T_ = ' '"
		cQuery +=                                             " WHERE DCRB.DCR_FILIAL = DCRA.DCR_FILIAL"
		cQuery +=                                               " AND DCRB.DCR_IDMOV  = DCRA.DCR_IDMOV"
		cQuery +=                                               " AND DCRB.DCR_IDOPER = DCRA.DCR_IDOPER"
		cQuery +=                                               " AND DCRB.DCR_IDORI  = DCRA.DCR_IDORI"
		cQuery +=                                               " AND DCRB.D_E_L_E_T_  = ' '))"
		cQuery +=      " OR (DCSA.DCS_MNTEXC = '3' AND EXISTS( SELECT DCFB.DCF_DOCTO"
		cQuery +=                                              " FROM "+RetSqlName('DCR')+" DCRB"
		cQuery +=                                             " INNER JOIN "+RetSqlName('DCF')+" DCFB"
		cQuery +=                                                " ON DCFB.DCF_FILIAL = DCFA.DCF_FILIAL"
		cQuery +=                                               " AND DCFB.DCF_ID     = DCRB.DCR_IDDCF"
		cQuery +=                                               " AND DCFB.DCF_STSERV = '3'"
		cQuery +=                                               " AND (DCFB.DCF_CLIFOR <> DCFA.DCF_CLIFOR"
		cQuery +=                                                " OR DCFB.DCF_LOJA <> DCFA.DCF_LOJA)"
		cQuery +=                                               " AND DCFB.D_E_L_E_T_ = ' '"
		cQuery +=                                             " WHERE DCRB.DCR_FILIAL = DCRA.DCR_FILIAL"
		cQuery +=                                               " AND DCRB.DCR_IDMOV  = DCRA.DCR_IDMOV"
		cQuery +=                                               " AND DCRB.DCR_IDOPER = DCRA.DCR_IDOPER"
		cQuery +=                                               " AND DCRB.DCR_IDORI  = DCRA.DCR_IDORI"
		cQuery +=                                               " AND DCRB.D_E_L_E_T_ = ' ')))"
		cQuery +=    " AND DCRA.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
		If (cAliasQry)->(!Eof())
			lRet := .F.
		EndIf
		(cAliasQry)->(dbCloseArea())
	EndIf
Return lRet
/*--------------------------------------------------------------------------------
---HasPrdSep
---Verifica se o produto foi totalmente separado
---alexsander.correa - 28/11/2016
----------------------------------------------------------------------------------*/
METHOD HasPrdSep() CLASS WMSDTCMovimentosServicoArmazem
Local lRet      := .F.
Local cQuery    := ""
Local cAliasQry := GetNextAlias()

	cQuery := "SELECT DISTINCT 1"
	cQuery +=  " FROM "+RetSqlName("DCF")+" DCF, "+RetSqlName("DCR")+" DCR, "+RetSqlName("D12")+" D12"
	cQuery += " WHERE DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
	cQuery +=   " AND DCF.DCF_SERVIC = '"+Self:oMovServic:GetServico()+"'"
	If WmsCarga(Self:oOrdServ:GetCarga())
		cQuery += " AND DCF.DCF_CARGA = '"+Self:oOrdServ:GetCarga()+"'"
	Else
		cQuery += " AND DCF.DCF_DOCTO = '"+Self:oOrdServ:GetDocto()+"'"
	EndIf
	cQuery +=   " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=   " AND DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
	cQuery +=   " AND DCR.DCR_IDDCF  = DCF.DCF_ID"
	cQuery +=   " AND DCR.DCR_SEQUEN = DCF.DCF_SEQUEN"
	cQuery +=   " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D12.D12_FILIAL = '"+xFilial("D12")+"'"
	cQuery +=   " AND D12.D12_SERVIC = DCF.DCF_SERVIC"
	cQuery +=   " AND D12.D12_PRODUT = '"+Self:oMovPrdLot:GetProduto()+"'"
	If Self:oMovPrdLot:HasRastro()
		cQuery +=   " AND D12.D12_LOTECT = '"+Self:oMovPrdLot:GetLoteCtl()+"'"
		cQuery +=   " AND D12.D12_NUMLOT = '"+Self:oMovPrdLot:GetNumLote()+"'"
	EndIf
	cQuery +=   " AND D12.D12_IDDCF  = DCR.DCR_IDORI"
	cQuery +=   " AND D12.D12_IDMOV  = DCR.DCR_IDMOV"
	cQuery +=   " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=   " AND D12.D12_ORDTAR = '"+Self:oMovServic:FindOrdAnt()+"'" // Assume a tarefa exatamante anterior
	cQuery +=   " AND D12.D12_ORDMOV IN ('3','4')"
	cQuery +=   " AND D12.D12_STATUS IN ('-','2','3','4')"
	cQuery +=   " AND D12.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	// Se não encontrar movimentos anteriores pendentes de finalização
	lRet := (cAliasQry)->(Eof())
	(cAliasQry)->(DbCloseArea())
Return lRet
