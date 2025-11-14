#INCLUDE "PROTHEUS.CH"
#INCLUDE "TJurPreFat.CH"
#INCLUDE "FWEVENTVIEWCONSTS.CH"

/**************************
Classes: 	TJPREFATPARAM 	- Valida e agrupa os parâmetros passados para as rotinas
			TJPREFAT       	- Chama as rotinas de emissão de pré
**************************/

//-------------------------------------------------------------------
/*/{Protheus.doc} Class TJPREFATPARAM 

Classe usada para agrupar e validar os parâmetros de pré-faturamento

@cCodUser		Código do usuário.

@lFltrHH		Considera contratos com cobrança de honorários "Por hora" para faturar os honorários: '.T.' - Considera; '.F.' - Não Considera.
@lFltrHO		Considera contratos com cobrança de honorários com Outros Tipos para faturar os honorários: '.T.' - Considera; '.F.' - Não Considera.
@dDIniH			Data inicial de referência para Honorários.
@dDFinH			Data final de referência para honorários.
@lFltrDH		Considera contratos com cobrança de honorários "Por Hora" para faturar as Despesas: '.T.' - Considera; '.F.' - Não Considera.
@lFltrDO		Considera Despesas para faturamento Fixo: '.T.' - Considera; '.F.' - Não Considera.
@dDIniD			Data inicial de referência da Despesa.
@dDFinD			Data final de referência da Despesa.
@lFltrTH		Considera Lançamento Tabelado para faturamento por hora: '.T.' - Considera; '.F.' - Não Considera.
@lFltrTO		Considera Lançamento Tabelado para faturamento Fixo: '.T.' - Considera; '.F.' - Não Considera.
@dInitLT		Data inicial de referência do Lançamento Tabelado.
@dFinLT			Data final de referência do Lançamento Tabelado.
@lFltrFA		Considera Fatura Adicional: '.T.' - Considera; '.F.' - Não Considera.
@dInIfA			Data inicial de referência da Fatura Adicional.
@dFinFA			Data final de referência da Fatura Adicional.
@cSocio			Código do Sócio.
@cMoeda			Código da Moeda.
@cContrato		Código do contrato.
@lTdContr		Todos os Contrados? '.T.' - Todos os Contratos Vinculados '.F.' - Somente o Contrato Filtrado
@cGrpCli		Código do grupo de cliente.
@cCliente		Código do Cliente.
@cloja			Código da Loja.
@cCasos			Variável que recebe a lista de casos há serem pré-faturados.
@lTdCasos		Todos os Casos? '.T.' - Todos os Casos Vinculados '.F.' - Somente o Caso Filtrado

@cExceto		Variável que recebe a lista de Cliente+Loja que será exclusa do processo de pré-fatura.
@cExcSoc		Variável que recebe a lista de Socios que será exclusa do processo de pré-fatura.
@cSitSoc		Variável que recebe a situação do cadastro do sócio do processo de pré-fatura.
@cEscrit		Código do Escritório.
@cTipoDP		Código de Tipo de desconto.
@lChkPend		Emitir tudo que for pendente: '.T.' - Emite; '.F.' - Não Emite.

@cTipoHon		Codigo do Tipo de honorário.
@cSituac		Situação: 1 - Conferência; 2 - Pré-Fatura; 3 - Emitir Fatura;  4 - Emitir Minuta.
@cTipoRel		Código do tipo de relatório.
@lChkApaga		Apagar fatura anterior?: '.T.' - Sim; '.F.' - Não.
@lChkApaMP		Apagar minuta de pré-fatura anterior?: '.T.' - Sim; '.F.' - Não.
@lChkCorr		Corrige valor base do(s) contrato(s) fixo(s)?: '.T.' - Sim; '.F.' - Não.

@cTpExec		Tipo de Execução: 1 - Pré-Fatura; 2 - Reemissão Pré-fatura; 3 - Minuta Pré; 4 - Minuta Fatura; 5 - Emissão de Fatura; 6 - Reemissão de Fatura; 7 - Conferência.
@dDAtual		Data de atual.


@cPreFat		Código da Pré-fatura.	(para reeimpressão de pré)
@lTodosVinc		Pré-faturar Todos casos ou contratos vinculados? '.T.' - Sim; '.F.' - Não.

@cCodFilaImp	Código da fila de impressão (para emissão de Fatura ou Minuta)

@cFatura		Código da Fatura para Reemitir a Pré
@cEscr			Código do Escritório da Fatura para Reemitir a Pré
@lConsist		Indica se a pré-fatura sendo emitida está consistente. .T. - sim / .F. - Não


@Return aRet    Retorna variavél logica de: '.T.' - Commit Trasaction; '.F.' - Rollback Trasaction.

@author David G. Fernandes

@since 12/07/11

@version 1.0
/*/
//-------------------------------------------------------------------

Function __TJPREFATPARAM() // Function Dummy
ApMsgInfo( 'TJPREFATPARAM -> Utilizar Classe ao inves da funcao' )
Return NIL

Class TJPREFATPARAM From FWSerialize
	Data	cCodUser

	Data	lFltrHH
	Data	lFltrHO
	Data	dDIniH
	Data	dDFinH

	Data	lFltrDH
	Data	lFltrDO
	Data	dDIniD
	Data	dDFinD

	Data	lFltrTH
	Data	lFltrTO
	Data	dDIniT
	Data	dDFinT

	Data	lFltrFA
	Data	dDInIfA
	Data	dDFinFA

	Data	cSocio
	Data	cMoeda
	Data	cContrato
	Data	aContratos
	Data	lTDContr
	Data	cGrpCli
	Data	cCliente
	Data	cloja
	Data	cCasos
	Data	lTDCasos

	Data	cExceto
	Data	cExcSoc
	Data	cSitSoc
	Data	cEscrit
	Data	cTipoDP
	Data	lChkPend

	Data	cTipoHon
	Data	cSituac
	Data	cTipoRel
	Data	lChkApaga
	Data	lChkApaMP
	Data	lChkCorr

	Data	cTpExec
	Data	dDAtual

	Data	cTipoFat
	Data	cPreFat
	Data	lTodosVinc
	Data	cMarkEsc
	Data	cMarkFat
	Data	cCodFilaImp

	Data	cFatura
	Data	cEscr

	Data	aParams

	Data	cMoedaFt

	Data	lIsThread

	Data	aMsgs

	Data	cQueryPre

	Data	cNameFunction

	Data	lMarkInvert
	Data	lConsist

	Data	cFatSub
	Data	cEscSub

	Data	lTsZero
	Data	nTsZero

	Data	lResomaFt
	Data 	aFaturas

	Data    oTmpContr

	Method New() Constructor
	Method Destroy()
	Method ValidInf()

 	Method GetCodUser()
 	Method SetCodUser(cCdUser)

 	Method GetMarkEsc()
 	Method GetMarkFat()
 	Method SetMark(cMark)

 	Method GetFltrHH()
 	Method SetFltrHH(lFltrHH)
	Method GetFltrHO()
 	Method SetFltrHO(lFltrHO)
	Method GetDIniH()
	Method SetDIniH(dDIniH)
 	Method GetDFinH()
	Method SetDFinH(dDIniH)

	Method GetFltrDH()
 	Method SetFltrDH(lFltrDH)
	Method GetFltrDO()
 	Method SetFltrDO(lFltrDO)
	Method GetDIniD()
	Method SetDIniD(dDIniD)
 	Method GetDFinD()
	Method SetDFinD(dDIniD)

	Method GetFltrTH()
 	Method SetFltrTH(lFltrTH)
	Method GetFltrTO()
 	Method SetFltrTO(lFltrTO)
	Method GetDIniT()
	Method SetDIniT(dDIniT)
 	Method GetDFinT()
	Method SetDFinT(dDFinT)

	Method GetFltrFA()
 	Method SetFltrFA(lFltrFA)
	Method GetDInIFA()
	Method SetDInIFA(dDInIFA)
 	Method GetDFinFA()
	Method SetDFinFA(dDInIFA)

	Method GetSocio()
	Method SetSocio(cSocio)

 	Method GetMoeda()
	Method SetMoeda(cMoeda)

	Method GetContrato()
	Method SetContrato(cContrato)
	Method GetTDContr()
	Method SetTDContr(lTDContr)

	Method GetCliente()
	Method SetCliente(cCliente)

	Method GetLoja()
	Method SetLoja(cLoja)

	Method GetCasos()
	Method SetCasos(cCasos)
	Method GetTDCasos()
	Method SetTDCasos(lTDCasos)

	Method GetGrpCli()
	Method SetGrpCli(cGrpCli)

	Method GetExceto()
	Method SetExceto(cExceto)

	Method GetExcSoc()
	Method SetExcSoc(cExcSoc)

	Method GetSitSoc()
	Method SetSitSoc(cSitSoc)

	Method GetEscrit()
	Method SetEScrit(cEscrit)

	Method GetTipoDP()
	Method SetTipoDP(cTipoDP)

	Method GetChkPend()
	Method SetChkPend(lChkPend)

	Method GetTipoHon()
	Method SetTipoHon(cTipoHon)

	Method GetSituac()
	Method SetSituac(cSituac)

	Method GetTipRel()
	Method SetTipRel(cTipoRel)

	Method GetChkApaga()
	Method SetChkApaga(lChkApaga)

	Method GetChkApaMP()
	Method SetChkApaMP(lChkApaMP)

	Method GetChkCorr()
	Method SetChkCorr(lChkCorr)

	Method GetTpExec()
	Method SetTpExec(cTpExec)

	Method GetDEmi()
	Method SetDEmi(dDAtual)

	Method GetcTipoFat()
	Method SetcTipoFat(cTipoFat)

	Method GetPreFat()
	Method SetPreFat(cPreFat)

	Method GetCFilaImpr()
	Method SetCFilaImpr(cCodFilaImp)

	Method GetCodFatur()
	Method SetCodFatur(cFatura)
	Method GetCodEscr()
	Method SetCodEscr(cEscr)

	Method GetParams()
	Method SetParams(aParams)

	Method GetMoedaFt()
	Method SetMoedaFt(cMoedaFt)

	Method EventInsert()

	Method SetIsThread()
	Method IsThread()

	Method AddLog(cNewMsg)
	Method GetLog()
	Method ShowLog()

	Method GetQueryPre()
	Method GetCONTRS()
	Method LockContratos()
	Method UnLockContratos()

	Method SetNameFunction()
	Method GetNameFunction()
	Method PtInternal()
	Method SetMarkInvert()
	Method GetMarkInvert()
	Method GetConsist()
	Method SetConsist(lConsist)

	Method GetFatSub()
	Method SetFatSub(cFatSub)
	Method GetEscSub()
	Method SetEscSub(cEscSub)
	Method GetMsgErro(cCodErro)

	Method GetTsZero(nTsZero)
	Method SetTsZero(lTsZero)

	Method GetResomaFt()
	Method SetResomaFt(lResomaFt)

	Method GetFatEmite()
	Method SetFatEmite(aNXARecnos)

	Method GetQryTmpCtr()
	Method GeraTmpContrato()
	Method DelTmpContrato()
	Method JSerialize()

EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New()

Construtor da Classe TJPREFATPARAM

@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method New() Class TJPREFATPARAM
	self:cCodUser := __cUserID
	self:lFltrHH  := .F.
	self:lFltrHO	:= .F.
	self:dDIniH	  := CToD( '  /  /    ' )
	self:dDFinH	  := Date()

	self:lFltrDH := .F.
	self:lFltrDO := .F.
	self:dDIniD	 := CToD( '  /  /    ' )
	self:dDFinD  := Date()

	self:lFltrTH := .F.
	self:lFltrTO := .F.
	self:dDIniT	 := CToD( '  /  /    ' )
	self:dDFinT	 := Date()

	self:lFltrFA := .F.
	self:dDInIfA := CToD( '  /  /    ' )
	self:dDFinFA := Date()

	self:cSocio    := " "
	self:cMoeda    := " "
	self:cCliente  := " "
	self:cloja     := " "
	self:cCasos    := " "
	self:lTDCasos  := .F.
	self:cGrpCli   := " "
	self:cContrato := " "
	Self:aContratos:= {}
	self:lTDContr	 := .F.
	self:cExceto   := " "
	self:cExcSoc   := " "
	self:cSitSoc   := ""
	self:cEscrit   := " "
	self:cTipoDP   := " "
	self:lChkPend  := .F.

	self:cTipoHon  := " "
	self:cSituac   := "2"
	self:cTipoRel	 := " "
	self:lChkApaga := .F.
	self:lChkApaMP := .F.
	self:lChkCorr  := .F.

	self:cTpExec := " "
	self:dDAtual := Date()

	self:cTipoFat	 := ""
	self:cPreFat     := " "
	self:cMarkEsc	 := RandMark(TamSX3("NS7_COD")[1]) //Marca temporário para escritório
	self:cMarkFat	 := RandMark(TamSX3("NXA_COD")[1]) //Marca temporário para o número da Fatura
	self:cCodFilaImp := " "

	self:cFatura := " "
	self:cEscr	 := " "

	self:aParams := {}

	self:lIsThread := .F.

	self:aMsgs := {}

	self:cQueryPre := " " // inicializa a variavel para poder concatenar as querys

	self:cNameFunction := ""

	self:lMarkInvert := .F.
	self:lConsist	 := .T. // o padrão é estar consistente.

	self:lTsZero   := .F. // Ativa JA201ATS para verificar se existem timesheet com participantes se valor na tabela de honorários

	self:lResomaFt  := .F.

	self:aFaturas   := {}

Return self

Method Destroy() Class TJPREFATPARAM
Local lRet := .T.

	lRet := Self:UnLockContratos()
	Self:DelTmpContrato()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCodUser()

	Método Get do Parâmetro cCodUser

@Return cCodUser	 	  Código do usuário
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetCodUser()  Class TJPREFATPARAM
Return (self:cCodUser)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetCodUser(cCdUser)

	Método SET do Parâmetro cCdUser

@param cCdUser	    		Código do usuário
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetCodUser(cCdUser)  Class TJPREFATPARAM
	Local aRet := {.F.,"SetCodUser"}
	self:cCodUser := cCdUser
	aRet := {.T.,"SetCodUser"}
Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetMarkEsc()

Método do Parâmetro da chave temporário do escritório

@Return cMarkEsc  Marca do escritório para filtrar as prés emitidas pelo usuário
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetMarkEsc()  Class TJPREFATPARAM
Return (self:cMarkEsc)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetMarkFat()

Método do Parâmetro da chave temporário do número da Fatura

@Return cMarkEsc  Marca do número da Fatura para filtrar as prés emitidas pelo usuário
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetMarkFat()  Class TJPREFATPARAM
Return (self:cMarkFat)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetMark(cCdUser)

	Método SET do Parâmetro cMark

@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author David G. Fernandes
@since 13/07/11
@version 1.0
@protect Método descontinuado por segurança
/*/
//-------------------------------------------------------------------
Method SetMark(cpMark)  Class TJPREFATPARAM
	aRet := {.F.,"SetMark"}
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFltrHH()

	Método Get do Parâmetro lFltrHH

@Return lFltrHH	 	  Filtra Time Sheet? - .T. / .F.
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetFltrHH() Class TJPREFATPARAM
Return self:lFltrHH

//-------------------------------------------------------------------
/*/{Protheus.doc} SetFltrHH(lFltrHH)

	Método SET do Parâmetro lFltrHH

@param lFltrHH	    		 Filtra Time Sheet? - .T. / .F.
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFltrHH(lFltrHH) Class TJPREFATPARAM
	Local aRet := {.F.,"SetFltrHH"}
	If ValType(lFltrHH) == "L"
		self:lFltrHH := lFltrHH
		aRet := {.T.,"SetFltrHH"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFltrHO()

	Método Get do Parâmetro lFltrHO

@Return lFltrHO	 	  Filtra Fixo? .T. / .F.
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
// -- Filtro de Fixo
Method GetFltrHO() Class TJPREFATPARAM
Return (self:lFltrHO)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetFltrHO(lFltrHO)

	Método SET do Parâmetro lFltrHO

@param lFltrHO	    		Filtra Fixo? .T. / .F.
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFltrHO(lFltrHO) Class TJPREFATPARAM
	local aRet := {.F.,"SetFltrHO"}
	If ValType(lFltrHO) == "L"
		self:lFltrHO := lFltrHO
		aRet := {.T., "SetFltrHO"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDIniH()

	Método Get do Parâmetro dDIniH

@Return dDIniH	 	  Data de referência Inicial para Time-Sheets
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetDIniH() Class TJPREFATPARAM
Return (self:dDIniH)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDIniH(dDIniH)

	Método SET do Parâmetro dDIniH

@param dDIniH	    		Data de referência Inicial para Time-Sheets
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetDIniH(dDIniH) Class TJPREFATPARAM
	Local aRet := {.F., "SetDIniH"}
	If ValType(dDIniH) == "D" .Or. Empty(dDIniH)
		self:dDIniH := dDIniH
		aRet := {.T.,"SetDIniH"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDFinH()

	Método Get do Parâmetro dDFinH

@Return dDFinH	 	  Data de referência Final para Time-Sheets
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetDFinH() Class TJPREFATPARAM
Return (self:dDFinH)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDFinH(dDFinH)

	Método SET do Parâmetro dDFinH

@param dDFinH	    		Data de referência Final para Time-Sheets
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetDFinH(dDFinH) Class TJPREFATPARAM
	local aRet := {.F.,	"SetDFinH"}
	If ValType(dDFinH) == "D" .Or. Empty(dDFinH)
		self:dDFinH := dDFinH
		aRet := {.T.,"SetDFinH"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFltrDH()

	Método Get do Parâmetro lFltrDH

@Return lFltrDH	 	  Filtra Despesas? .T. / .F.
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetFltrDH() Class TJPREFATPARAM
Return self:lFltrDH

//-------------------------------------------------------------------
/*/{Protheus.doc} SetFltrDH(lFltrDH)

	Método SET do Parâmetro lFltrDH

@param lFltrDH	    		Filtra Despesas? .T. / .F.
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFltrDH(lFltrDH) Class TJPREFATPARAM
	local aRet := {.F., "SetFltrDH"}
	If ValType(lFltrDH) == "L"
		self:lFltrDH := lFltrDH
		aRet := {.T., "SetFltrDH"}
	EndIf
Return (aRet)

//Despesas de Fixo
//-------------------------------------------------------------------
/*/{Protheus.doc} GetFltrDO()

	Método Get do Parâmetro lFltrDO

@Return lFltrDO	 	  Filtra Despesas do Faturamento Fixo? .T. / .F.
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetFltrDO() Class TJPREFATPARAM
Return self:lFltrDO

//-------------------------------------------------------------------
/*/{Protheus.doc} SetFltrDO(lFltrDO)

	Método SET do Parâmetro lFltrDO

@param lFltrDO	    		Filtra Despesas? .T. / .F.
@Return aRet	 	  			Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFltrDO(lFltrDO) Class TJPREFATPARAM
	local aRet := {.F., "SetFltrDO"}
	If ValType(lFltrDO) == "L"
		self:lFltrDO := lFltrDO
		aRet := {.T., "SetFltrDO"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDIniD()

	Método Get do Parâmetro dDIniD

@Return dDIniD	 	  Data de Referência Inicial para Despesas
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetDIniD() Class TJPREFATPARAM
Return (self:dDIniD)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDIniD(dDIniD)

	Método SET do Parâmetro dDIniD

@param dDIniD	    		Data de Referência Inicial para Despesas
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetDIniD(dDIniD) Class TJPREFATPARAM
	local aRet := {.F.,"SetDIniD"}
	If ValType(dDIniD) == "D" .Or. Empty(dDIniD)
		self:dDIniD := dDIniD
		aRet := {.T., "SetDIniD"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDFinD()

	Método Get do Parâmetro dDFinD

@Return dDFinD	 	  Data de Referência Final para Despesas
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetDFinD() Class TJPREFATPARAM
Return (self:dDFinD)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDFinD(dDFinD)

	Método SET do Parâmetro dDFinD

@param dDFinD	    		Data de Referência Final para Despesas
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetDFinD(dDFinD) Class TJPREFATPARAM
	local aRet := {.F., "SetDFinD"}
	If ValType(dDFinD) == "D" .Or. Empty(dDFinD)
		self:dDFinD := dDFinD
		aRet := {.T.,"SetDFinD"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFltrTH()

	Método Get do Parâmetro lFltrTH

@Return lFltrTH	 	  Filtra Lançamento Tabelado? .T. / .F.
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
// -- Filtro de Lançamento tabelado
Method GetFltrTH() Class TJPREFATPARAM
Return (self:lFltrTH)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetFltrTH(lFltrTH)

	Método SET do Parâmetro lFltrTH

@param lFltrTH	    		Filtra Lançamento Tabelado? .T. / .F.
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFltrTH(lFltrTH) Class TJPREFATPARAM
	local aRet := {.F.,"SetFltrTH"}
	If ValType(lFltrTH) == "L"
		self:lFltrTH := lFltrTH
		aRet := {.T., "SetFltrTH"}
	EndIf
Return (aRet)

//Serviços do Faturamento Fixo

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFltrTO()

	Método Get do Parâmetro lFltrTO

@Return lFltrTO	 	  Filtra Lançamento Tabelado do faturamento fixo? .T. / .F.
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
// -- Filtro de Lançamento tabelado
Method GetFltrTO() Class TJPREFATPARAM
Return (self:lFltrTO)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetFltrTO(lFltrTO)

	Método SET do Parâmetro lFltrTO

@param lFltrTO	    		Filtra Lançamento Tabelado do faturamento fixo? .T. / .F.
@Return aRet		 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFltrTO(lFltrTO) Class TJPREFATPARAM
	local aRet := {.F.,"SetFltrTO"}
	If ValType(lFltrTO) == "L"
		self:lFltrTO := lFltrTO
		aRet := {.T., "SetFltrTO"}
	EndIf
Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetDIniT()

	Método Get do Parâmetro dDIniT

@Return dDIniT	 	  Data de referência Inicial para Lançamento Tabelado
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetDIniT() Class TJPREFATPARAM
return (self:dDIniT)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDIniT(dDIniT)

	Método SET do Parâmetro dDIniT

@param dDIniT	    		Data de referência Inicial para Lançamento Tabelado
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetDIniT(dDIniT) Class TJPREFATPARAM
	local aRet := {.F., "SetDIniT"}
	If ValType(dDIniT) == "D" .Or. Empty(dDIniT)
		self:dDIniT := dDIniT
		aRet := {.T., "SetDIniT"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDFinT()

	Método Get do Parâmetro dDFinT

@Return dDFinT	 	  Data de referência Final para Lançamento Tabelado
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetDFinT() Class TJPREFATPARAM
Return (self:dDFinT)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDFinT(dDFinT)

	Método SET do Parâmetro dDFinT

@param dDFinT	    		Data de referência Final para Lançamento Tabelado
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetDFinT(dDFinT) Class TJPREFATPARAM
	local aRet := {.F., "SetDFinT"}
	If ValType(dDFinT) == "D" .Or. Empty(dDFinT)
		self:dDFinT := dDFinT
		aRet := {.T.,"SetDFinT"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFltrFA()

	Método Get do Parâmetro lFltrFA

@Return lFltrFA	 	  Filtra Fatura Adicional? .T. / .F.
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
// -- Filtro de Fatura Adicional
Method GetFltrFA() Class TJPREFATPARAM
Return (self:lFltrFA)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDInIfA(dDInIfA)

	Método SET do Parâmetro lFltrFA

@param lFltrFA	    		Filtra Fatura Adicional? .T. / .F.
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFltrFA(lFltrFA) Class TJPREFATPARAM
	local aRet := {.F., "SetFltrFA"}
	If ValType(lFltrFA) == "L"
		self:lFltrFA := lFltrFA
		aRet := {.T., "SetFltrFA"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDInIFA()

	Método Get do Parâmetro dDInIfA

@Return dDInIfA	 	  Data de referência Inicial para Fatura Adicional
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetDInIFA() Class TJPREFATPARAM
Return (self:dDInIFA)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDInIfA(dDInIfA)

	Método SET do Parâmetro dDInIfA

@param dDInIfA	    		Data de referência Inicial para Fatura Adicional
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetDInIfA(dDInIfA) Class TJPREFATPARAM
	Local aRet := {.F.,"SetDInIfA"}
	If ValType(dDInIfA) == "D" .Or. Empty(dDInIfA)
		self:dDInIfA := dDInIfA
		aRet := {.T., "SetDInIfA"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDFinFA()

	Método Get do Parâmetro dDFinFA

@Return dDFinFA	 	  Data de referência Final para Fatura Adicional
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetDFinFA() Class TJPREFATPARAM
Return (self:dDFinFA)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDFinFA(dDFinFA)

	Método SET do Parâmetro dDFinFA

@param dDFinFA	    		Data de referência Final para Fatura Adicional
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetDFinFA(dDFinFA) Class TJPREFATPARAM
	Local aRet := {.F., "SetDFinFA"}
	If ValType(dDFinFA) == "D" .Or. Empty(dDFinFA)
		self:dDFinFA := dDFinFA
		aRet := {.T., "SetDFinFA"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetSocio()

	Método Get do Parâmetro cSocio

@Return cSocio	 	  Sócio responsável
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetSocio() Class TJPREFATPARAM
Return (self:cSocio)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetSocio(cSocio)

	Método SET do Parâmetro cSocio

@param cSocio	    		Sócio responsável
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetSocio(cSocio) Class TJPREFATPARAM
Local aRet := {.F., "SetSocio"}

self:cSocio := cSocio
aRet := {.T., "SetSocio"}

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetMoeda()

	Método Get do Parâmetro cMoeda

@Return cMoeda	 	  Moeda
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetMoeda() Class TJPREFATPARAM
Return (self:cMoeda)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetMoeda(cMoeda)

	Método SET do Parâmetro cMoeda

@param cMoeda	    		Moeda
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetMoeda(cMoeda) Class TJPREFATPARAM
Local aRet := {.F., "SetMoeda"}

self:cMoeda := cMoeda
aRet := {.T., "SetMoeda"}

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCliente()

	Método Get do Parâmetro cCliente

@Return cCliente	 	  Cliente
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetCliente()Class TJPREFATPARAM
Return (self:cCliente)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetCliente(cCliente)

	Método SET do Parâmetro cCliente

@param cCliente	    		Cliente
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetCliente(cCliente) Class TJPREFATPARAM
Local aRet := {.F., "SetCliente"}

self:cCliente := cCliente
aRet := {.T., "SetCliente"}

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetLoja()

	Método Get do Parâmetro cLoja

@Return cLoja	 	  Loja
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetLoja() Class TJPREFATPARAM
Return (self:cLoja)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetLoja(cLoja)

	Método SET do Parâmetro cLoja

@param cLoja	    		Loja
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetLoja(cLoja) Class TJPREFATPARAM
Local aRet := {.F., "SetLoja"}

self:cLoja := cLoja
aRet := {.T., "SetLoja"}

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCasos()

	Método Get do Parâmetro cCasos

@Return cCasos	 	  Lista de Casos separados por ';'
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetCasos() Class TJPREFATPARAM
Return (self:cCasos)

//-------------------------------------------------------------------
/*/{Protheus.doc}  SetCasos(cCasos)

	Método SET do Parâmetro cCasos

@param cCasos	    		Lista de Casos separados por ';'
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetCasos(cCasos) Class TJPREFATPARAM
Local aRet    := {.T., "SetCasos"}

If !Empty(cCasos)
	self:cCasos := CodToSqlIn(cCasos, 'NVE_NUMCAS')
Else
	aRet := {.F., "SetCasos"}
EndIf

Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetTDCasos()

	Método Get do Parâmetro lTDCasos

@Return lTDCasos	 	  Transfere todos os Casos Vinculados?
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetTDCasos() Class TJPREFATPARAM
Return (self:lTDCasos)

//-------------------------------------------------------------------
/*/{Protheus.doc}  SetCasos(cCasos)

	Método SET do Parâmetro cCasos

@param cCasos	    		Transfere todos os Casos vinculados?
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetTDCasos(lTDCasos) Class TJPREFATPARAM
	Local aRet := {.F., "SetTDCasos"}
	If ValType(lTDCasos) == "L"
		self:lTDCasos := lTDCasos
		aRet := {.T., "SetTDCasos"}
	EndIf
Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetGrpCli()

	Método Get do Parâmetro cGrpCli

@Return cGrpCli	 	  Grupo de Cliente
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetGrpCli() Class TJPREFATPARAM
Return (self:cGrpCli)

//-------------------------------------------------------------------
/*/{Protheus.doc}  SetGrpCli(cGrpCli)

	Método SET do Parâmetro cGrpCli

@param cGrpCli	    		Grupo de Cliente
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetGrpCli(cGrpCli) Class TJPREFATPARAM
Local aRet := {.F., "SetGrpCli"}

self:cGrpCli := cGrpCli
aRet := {.T., "SetGrpCli" }

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetContrato()

	Método Get do Parâmetro cContrato

@Return cContrato	 	  Contrato
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetContrato() Class TJPREFATPARAM
Return (self:cContrato)

//-------------------------------------------------------------------
/*/{Protheus.doc}  SetContrato(cContrato)

	Método SET do Parâmetro cContrato

@param cContrato  Código do Contrato
@Return aRet      Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetContrato(cContrato) Class TJPREFATPARAM
Local aRet    := {.T., "SetContrato"}

If !Empty(cContrato)
	self:cContrato := CodToSqlIn(cContrato, 'NT0_COD')
Else
	aRet := {.F., "SetContrato"}
EndIf

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTDContr()

	Método Get do Parâmetro lTDContr

@Return cContrato	 	  lTDContr
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetTDContr() Class TJPREFATPARAM
Return (self:lTDContr)

//-------------------------------------------------------------------
/*/{Protheus.doc}  SetContrato(cContrato)

	Método SET do Parâmetro cContrato

@param cContrato  Todos os contratos vinculados?
@Return aRet       Parâmetro setado com sucesso? .T. / .F.

@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetTDContr(lTDContr) Class TJPREFATPARAM
	Local aRet := {.F., "SetTDContr"}
	If ValType(lTDContr) == "L"
		self:lTDContr := lTDContr
		aRet := {.T., "'"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetExceto()

	Método Get do Parâmetro cExceto

@Return cExceto	 	  Lista de excessão de casos, separados por ';'
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetExceto() Class TJPREFATPARAM
Return (self:cExceto)

//-------------------------------------------------------------------
/*/{Protheus.doc}  SetExceto(cExceto)

	Método SET do Parâmetro cExceto

@param  cExceto   Lista de excessão de cliente, separados por ';'
@Return aRet      Parâmetro setado com sucesso? .T. / .F.

@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetExceto(cExceto) Class TJPREFATPARAM
Local aRet    := {.T., "SetExceto"}

If !Empty(cExceto)
	self:cExceto := CodToSqlIn(cExceto, 'A1_COD')
Else
	aRet := {.F., "SetExceto"}
EndIf

Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetExcSoc()

	Método Get do Parâmetro cExcSoc

@Return cExcSoc  Lista de excessão de sócios do(s) caso(s), separados por ';'
@author Jorge Martins
@since 06/02/17
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetExcSoc() Class TJPREFATPARAM
Return (self:cExcSoc)

//-------------------------------------------------------------------
/*/{Protheus.doc}  SetExcSoc(cExcSoc)

	Método SET do Parâmetro cExceto

@param cExcSoc  Lista de excessão de sócios do(s) caso(s), separados por ';'
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Jorge Martins
@since 06/02/17
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetExcSoc(cExcSoc) Class TJPREFATPARAM
Local aRet    := {.T., "SetExcSoc"}
Local cTmpCod := ""
Local cPart   := ""
Local aExcSoc := StrTokArr(AllTrim(cExcSoc), ";")
Local nI      := 0

If Len(aExcSoc) > 0
	For nI := 1 to Len(aExcSoc)
		cPart := JurGetDados('RD0', 9, xFilial('RD0') + aExcSoc[nI], 'RD0_CODIGO')
		If !Empty(cPart)
			cTmpCod += cPart + Iif(Len(aExcSoc) != nI, "','", "")
		EndIf
	Next

	If !Empty(cTmpCod)
		self:cExcSoc := "'"+cTmpCod+"'"
	Else
		aRet := {.F., "SetExcSoc"}
	EndIf
EndIf

Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetSitSoc()

	Método Get do Parâmetro cSitSoc

@Return cSitSoc  Situação do cadastro do(s) sócios do(s) caso(s) para filtro
@author Jorge Martins
@since 06/02/17
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetSitSoc() Class TJPREFATPARAM
Return (self:cSitSoc)

//-------------------------------------------------------------------
/*/{Protheus.doc}  SetSitSoc(cExcSoc)

	Método SET do Parâmetro cExceto

@param cSitSoc  Situação do cadastro do(s) sócios do(s) caso(s) para filtro
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Jorge Martins
@since 06/02/17
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetSitSoc(cSitSoc) Class TJPREFATPARAM
	Local aRet := {.F., "SetSitSoc"}

	If Empty(cSitSoc)
		self:cSitSoc := ""
	Else
		self:cSitSoc := cSitSoc
	EndIf

	aRet := {.T., "SetSitSoc"}

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetEscrit()

	Método Get do Parâmetro cEscrit

@Return cEscrit	 	  Escritório
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetEscrit() Class TJPREFATPARAM
Return (self:cEscrit)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetTipoDP(cTipoDP)

	Método SET do Parâmetro cTipoDP

@param cEscrit	    		Tipo de Despesa
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetEScrit(cEscrit) Class TJPREFATPARAM
Local aRet := {.F., "SetEScrit"}

self:cEscrit := cEscrit
aRet := {.T., "SetEScrit"}

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTipoDP()

	Método Get do Parâmetro cTipoDP

@Return cTipoDP	 	  Tipo de Despesa
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetTipoDP() Class TJPREFATPARAM
Return (self:cTipoDP)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetTipoDP(cTipoDP)

Método SET do Parâmetro cTipoDP

@param cTipoDP   Tipo de Despesa
@Return aRet     Parâmetro setado com sucesso? .T. / .F.

@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetTipoDP(cTipoDP) Class TJPREFATPARAM
Local aRet    := {.T., "SetTipoDP"}

If !Empty(cTipoDP)
	self:cTipoDP := CodToSqlIn(cTipoDP, 'NRH_COD')
Else
	aRet := {.F., "SetTipoDP"}
EndIf

Return(aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetChkPend(lChkPend)
	Método Get do Parâmetro lChkPend

@Return lChkPend	 	  Emitir Tudo pendente? .T. / .F.
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetChkPend() Class TJPREFATPARAM
Return (self:lChkPend)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetChkPend(lChkPend)

	Método SET do Parâmetro lChkPend

@param lChkPend	    		Emitir Tudo pendente? .T. / .F.
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetChkPend(lChkPend) Class TJPREFATPARAM
	Local aRet := {.F., "SetChkPend"}
	If ValType(lChkPend) == "L"
		self:lChkPend := lChkPend
		aRet := {.T., "SetChkPend"}
	EndIf
Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetTipoHon()

	Método Get do Parâmetro cTipoHon

@Return cTipoHon	 	  Tipo de Honorários
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetTipoHon() Class TJPREFATPARAM
Return (self:cTipoHon)

//-------------------------------------------------------------------
/*/{Protheus.doc}  SetTipoHon(cTipoHon)

	Método SET do Parâmetro cTipoHon

@param cTipoHon	    	Tipo de Honorários
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetTipoHon(cTipoHon) Class TJPREFATPARAM
Local aRet := {.F., "SetSituac"}

If !Empty(cTipoHon)
	self:cTipoHon := CodToSqlIn(cTipoHon, 'NT0_CTPHON')
	aRet := {.T., "SetSituac"}
EndIf

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetSituac(

	Método Get do Parâmetro cSituac

@Return cSituac	 	  Situação que será emitida a pré
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetSituac() Class TJPREFATPARAM
Return (self:cSituac)

//-------------------------------------------------------------------
/*/{Protheus.doc}  SetSituac(cSituac)

	Método SET do Parâmetro cSituac

@param cSituac	    	Situação que será emitida a pré
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetSituac(cpSituac) Class TJPREFATPARAM
Local aRet := {.F., "SetSituac"}
Local cSituac := cpSituac

	If ValType(cSituac) == "N"
		cSituac := Strzero(cSituac,1)
	EndIf

	If Empty(cSituac) .Or. cSituac $ '123456'
		self:cSituac := cSituac
		aRet := {.T., "SetSituac"}
	EndIf

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTipRel()

	Método Get do Parâmetro cTipoRel

@Return cTipoRel	 	  Tipo do relatório que será emitida a pré
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetTipRel() Class TJPREFATPARAM
Return (self:cTipoRel)

//-------------------------------------------------------------------
/*/{Protheus.doc}  SetTipRel(cTipoRel)

	Método SET do Parâmetro cTipoRel

@param cTipoRel	    	Tipo do relatório que será emitida a pré
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetTipRel(cTipoRel) Class TJPREFATPARAM
Local aRet := {.F., "SetTipRel"}

self:cTipoRel := cTipoRel
aRet := {.T., "SetTipRel"}

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetChkApaga()

	Método Get do Parâmetro lChkApaga

@Return lChkApaga	 	  Apagar / Substituir Pré-Faturas existentes? .T. / .F.
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetChkApaga() Class TJPREFATPARAM
Return (self:lChkApaga)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetChkApaga(lChkApaga)

	Método SET do Parâmetro lChkApaga

@param lChkApaga	    Apagar / Substituir Pré-Faturas existentes? .T. / .F.
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetChkApaga(lChkApaga) Class TJPREFATPARAM
	Local aRet := {.F., "SetChkApaga"}
	If ValType(lChkApaga) == "L"
		self:lChkApaga := lChkApaga
		aRet := {.T., "SetChkApaga"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetChkApaMP()

	Método Get do Parâmetro lChkApaMP

@Return lChkApaMP	 	  Apagar / Substituir Minuta de Pré-Faturas existentes? .T. / .F.
@author Jorge Martins
@since 07/02/17
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetChkApaMP() Class TJPREFATPARAM
Return (self:lChkApaMP)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetChkApaMP(lChkApaMP)

	Método SET do Parâmetro lChkApaMP

@param lChkApaMP	    Apagar / Substituir Minuta de Pré-Faturas existentes? .T. / .F.
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Jorge Martins
@since 07/02/17
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetChkApaMP(lChkApaMP) Class TJPREFATPARAM
	Local aRet := {.F., "SetChkApaMP"}
	If ValType(lChkApaMP) == "L"
		self:lChkApaMP := lChkApaMP
		aRet := {.T., "SetChkApaMP"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetChkCorr()

	Método Get do Parâmetro lChkCorr

@Return lChkCorr  Corrige valor base do(s) contrato(s) fixo(s)? .T. / .F.
@author Jorge Martins
@since 07/02/17
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetChkCorr() Class TJPREFATPARAM
Return (self:lChkCorr)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetChkCorr(lChkCorr)

	Método SET do Parâmetro lChkCorr

@param lChkCorr  Corrige valor base do(s) contrato(s) fixo(s)? .T. / .F.
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetChkCorr(lChkCorr) Class TJPREFATPARAM
	Local aRet := {.F., "SetChkCorr"}
	If ValType(lChkCorr) == "L"
		self:lChkCorr := lChkCorr
		aRet := {.T., "SetChkCorr"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTpExec()

	Método Get do Parâmetro cTpExec

@param cTpExec	 	  Tipo de execução da rotina de faturamento:
						1 - Emissão de Pré-Fatura
						2 - Reemissão Pré-fatura
						3 - Emissão de Minuta Pré
						4 - Emissão de Minuta Fatura
						5 - Emissão de Fatura
						6 - Reemissão de Fatura
						**7 - Emissão de Relatório de Conferência (não existe isso)
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetTpExec() Class TJPREFATPARAM
Return (self:cTpExec)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetTpExec(cTpExec)

	Método SET do Parâmetro cTpExec

@param 	cTpExec		  	Tipo de execução da rotina de faturamento:
						1 - Emissão de Pré-Fatura
						2 - Reemissão Pré-fatura
						3 - Emissão de Minuta Pré
						4 - Emissão de Minuta Fatura
						5 - Emissão de Fatura
						6 - Reemissão da Pré ao Cancelar a Fatura
						MS - Minuta Sócio
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetTpExec(cTpExec) Class TJPREFATPARAM
	Local aRet := {.F., "SetTpExec"}
	If Empty(cTpExec) .Or. Pertence('1|2|3|4|5|6|7|MS',cTpExec)
		self:cTpExec := cTpExec
		aRet := {.T., "SetTpExec"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetDEmi()

	Método Get do Parâmetro dDAtual

@Return dDAtual	 	  Data da emissão
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetDEmi() Class TJPREFATPARAM
Return (self:dDAtual)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetDEmi(dDAtual)

	Método SET do Parâmetro dDAtual

@param 	dDAtual		  	Data da emissão
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetDEmi(dDAtual) Class TJPREFATPARAM
	Local aRet := {.F., "SetDEmi"}
	If ValType(dDAtual) == "D"
		self:dDAtual := dDAtual
		aRet := {.T., "SetDEmi"}
	EndIf
	If Empty(dDAtual)
		self:dDAtual := Date()
		aRet := {.T., "SetDEmi"}
	EndIf
Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTipoFat()

Método Get do Parâmetro cTipoFat

@Return cTipoFat	 	  1 - Fatura / 2 - Minuta de Fatura / 3 - Minuta de Pré-fatura

@author Luciano Pereira dos Santos
@since 01/12/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetcTipoFat() Class TJPREFATPARAM
Return (self:cTipoFat)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetTipoFat(cTipoFat)

Método SET do Parâmetro cTipoFat

@param cTipoFat	    		1 - Fatura / 2 - Minuta de Fatura / 3 - Minuta de Pré-fatura
@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.

@author Luciano Pereira dos Santos
@since 01/12/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetcTipoFat(cTipoFat) Class TJPREFATPARAM
	Local aRet := {.F., "SetTipoFat"}
	If Empty(cTipoFat) .or. (cTipoFat $ "1|2|3|4" )
		self:cTipoFat := cTipoFat
		aRet := {.T., "SetTipoFat"}
	EndIf
Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetPreFat()

	Método Get do Parâmetro cPreFat

@Return cPreFat	 	  Número da pré-fatura (para reemissão)
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetPreFat() Class TJPREFATPARAM
Return (self:cPreFat)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetPreFat(cPreFat)

	Método SET do Parâmetro cPreFat

@param 	cPreFat		  	Número da pré-fatura (para reemissão)
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetPreFat(cPreFat) Class TJPREFATPARAM
Local aRet := {.F., "SetPreFat"}

self:cPreFat := cPreFat
aRet := {.T., "SetPreFat"}

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetPreFat()

	Método Get do Parâmetro cCodFilaImp

@Return cPreFat	 	  Código da Fila de emissão (para Emissão de Fatura ou minuta)
@author David G. Fernandes
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetCFilaImpr() Class TJPREFATPARAM
Return (self:cCodFilaImp)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetPreFat(cPreFat)

	Método SET do Parâmetro cCodFilaImp

@param 	cPreFat		  	Código da Fila de emissão (para Emissão de Fatura ou minuta)
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetCFilaImpr(cCodFilaImp) Class TJPREFATPARAM
Local aRet := {.F., "SetPreFat"}

self:cCodFilaImp := cCodFilaImp
aRet := {.T., "SetPreFat"}

Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetCodFatur()

	Método SET do Parâmetro cFatura

@param 	cFatura		  	Código da Fatura que será
						utilizada como base para reemitir a pré-fatura
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetCodFatur() Class TJPREFATPARAM
Return (self:cFatura)
//-------------------------------------------------------------------
/*/{Protheus.doc} SetCodFatur(cFatura)

	Método SET do Parâmetro cFatura

@param 	cFatura		  	Código da Fatura que será
						utilizada como base para reemitir a pré-fatura
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetCodFatur(cFatura) Class TJPREFATPARAM
	Local aRet := {.F., "SetCodFatur"}

	self:cFatura := cFatura
	aRet := {.T., "SetCodFatur"}

Return (aRet)
//-------------------------------------------------------------------
/*/{Protheus.doc} GetCodEscr()

	Método Get do Parâmetro cEscr

@param 	cEscr		  	Código do Escritório da Fatura que será
						utilizada como base para reemitir a pré-fatura
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetCodEscr() Class TJPREFATPARAM
Return (self:cEscr)
//-------------------------------------------------------------------
/*/{Protheus.doc} SetCodEscr(cEscr)

	Método SET do Parâmetro cEscr

@param 	cEscr		  	Código do Escritório da Fatura que será
						utilizada como base para reemitir a pré-fatura
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetCodEscr(cEscr) Class TJPREFATPARAM
	Local aRet := {.F., "SetCodEscr"}

	self:cEscr := cEscr
	aRet := {.T., "SetCodEscr"}

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetaParams()

@author Felipe Bonvicini Conti
@since 12/09/11
/*/
//-------------------------------------------------------------------
Method GetParams() Class TJPREFATPARAM
Return self:aParams

//-------------------------------------------------------------------
/*/{Protheus.doc} SetParams(aParams)

@author Felipe Bonvicini Conti
@since 12/09/11
/*/
//-------------------------------------------------------------------
Method SetParams(aParams) Class TJPREFATPARAM
Local aRet := {.T., "SetParams"}

	If ValType(aParams) == "A"
		self:aParams := aParams
	Else
		aRet := {.F., "SetParams"}
	EndIf

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GetFatSub()

Método GET do Parâmetro cFatSub

@param 	cFatSub		  	Código da Fatura Substituida

@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.

@author Luciano Pereira dos Santos
@since 04/05/12
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetFatSub() Class TJPREFATPARAM
Return (self:cFatSub)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetFatSub(cFatSub)

	Método SET do Parâmetro cFatura

@param 	cFatSub		  	Código da Fatura Substituida

@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.

@author Luciano Pereira dos Santos
@since 04/05/12
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFatSub(cFatSub) Class TJPREFATPARAM
	Local aRet := {.F., "SetFatSub"}

	self:cFatSub := cFatSub
	aRet := {.T., "SetFatSub"}

Return (aRet)
//-------------------------------------------------------------------
/*/{Protheus.doc} GetCodEscr()

	Método Get do Parâmetro cEscr

@param 	cEscSub		  	Código do Escritório da Fatura Substituida

@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.

@author Luciano Pereira dos Santos
@since 04/05/12
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetEscSub() Class TJPREFATPARAM
Return (self:cEscSub)
//-------------------------------------------------------------------
/*/{Protheus.doc} SetEscSub(cEscSub)

	Método SET do Parâmetro cEscr

@param 	cEscSub		  	Código do Escritório da Fatura que será
						utilizada como base para reemitir a pré-fatura
@Return aRet	 	  	Parâmetro setado com sucesso? .T. / .F.

@author Luciano Pereira dos Santos
@since 04/05/12
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetEscSub(cEscSub) Class TJPREFATPARAM
	Local aRet := {.F., "SetEscSub"}

	self:cEscSub := cEscSub
	aRet := {.T., "SetEscSub"}

Return (aRet)



//-------------------------------------------------------------------
/*/{Protheus.doc} ValidInf()

	Método de validação dos parâmetros

@Return aRet	 	 Validação OK? .T. / .F.
@author Luciano Pereira
@since 13/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
//Confirmar com a TudoOk da Jura201
Method ValidInf() Class TJPREFATPARAM
	Local aRet := {.T., "ValidInf"}

	If aRet[1] .AND. ((Self:GetFltrHH()).Or.(Self:GetFltrTH()).Or.(Self:GetFltrDH()).Or.(Self:GetFltrHO())) .and. (Self:GetFltrFA())
		aRet := {.F., "ValidInf - " + STR0001}
	EndIf

	If  aRet[1] .AND. !Empty(Self:GetLoja()) .and. Empty(self:GetCliente())
		MsgStop(STR0003)  //"Informe o código do cliente!"
		aRet := {.F., "ValidInf - " + STR0003}
	EndIf

	If  aRet[1] .AND. !Empty(self:GetCliente()) .and. Empty(Self:GetLoja())
		MsgStop(STR0004)  //"Informe o código da loja!"
		aRet := {.F., "ValidInf - " + STR0004}
	EndIF

	If aRet[1] .AND. (SuperGetMV("MV_JCASO1",, "1") == "1") .and. Empty(self:GetCasos()) .and. Empty(Self:GetLoja())
		MsgStop(STR0005)  //"Informe o código do cliente e loja!"
		aRet := {.F., "ValidInf - " + STR0005}
	EndIf

	If aRet[1] .AND. !Empty(self:GetExceto()) .and. !Empty(self:GetCliente()) .and. !Empty(Self:GetLoja())
		MsgStop(STR0010)  //"Não é possivel usar ao mesmo tempo os filtros de cliente e exceção de cliente!"
		aRet := {.F., "ValidInf - " + STR0010}
	EndIf

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} EventInsert()
Método de inserção de evento.

@Return aRet	 	 Validação OK? .T. / .F.
@author Felipe Bonvicini Conti
@since 06/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method EventInsert(nEventID, cpMsg, nLevel) Class TJPREFATPARAM
Local aRet     := {.T., "EventInsert"}
Local cChannel := FW_EV_CHANEL_ENVIRONMENT
Local cCateg   := FW_EV_CATEGORY_MODULES
Local cEventID := ""
Local cTitle   := ""
Local cMessage := ""
Local lPublic  := .F.

Default nEventID := 1
Default cpMsg    := ""
Default nLevel   := 1 // 1 = FW_EV_LEVEL_INFO // 2 = FW_EV_LEVEL_WARNING // 3 = FW_EV_LEVEL_ERROR

	cEventID := IIF(nEventID == 1, "054", "055")
	cTitle   := IIF(cEventID == "054", STR0012, STR0013) //"Emissão de Pré-Fatura" e "Emissão de fatura"

	If Empty(cpMsg)
		cMessage := STR0014 //"Processando"
	Else
		cMessage := cpMsg
	endIf

	EventInsert( cChannel, cCateg, cEventID, nLevel, Self:GetMarkEsc(), cTitle, cMessage, lPublic )

Return aRet


Method SetIsThread(lIsThread) Class TJPREFATPARAM
Return ::lIsThread := lIsThread

Method IsThread() Class TJPREFATPARAM
Return ::lIsThread

//-------------------------------------------------------------------
/*/{Protheus.doc} RandMark()
Gera uma marca aleatória por meio da função Randomize()

@Param	nMarkTam	Tamanho da marca

@Retun	cMark		Marca gerada por número aleatório

@author Luciano Pereira dos Santos
@since 23/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static function RandMark(nMarkTam)
Local cMark 	 := ""
Local ni		 := 0
Default nMarkTam := 2

For ni := 1 to nMarkTam
	If (Randomize(0,100)%2 == 0)
		cMark := cMark + chr(Randomize(97,123))
	Else
		cMark := cMark + chr(Randomize(48,58) )
	EndIf
Next ni

Return cMark


//-------------------------------------------------------------------
/*/{Protheus.doc} CodToSqlIn(cCods, cCampo)
Transforma uma cadeia de codigos separados por ";" em uma cadeira de codigos
para condição Sql IN.

@Param cCods  Cadeia de codigos para ser transformada 000001;000002
@Param cCampo Nome do campo referente a cadeia de codigos Ex: A1_COD

@Return cRet   Cadeia de codigos com aspas simples e separados por "," Ex: '000001','000002'

@author Luciano Pereira dos Santos
@since 18/12/17
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function CodToSqlIn(cCods, cCampo)
Local cRet    := ""
Local aCods   := StrTokArr(AllTrim(cCods), ";")
Local nTamCod := TamSX3(cCampo)[1]
Local cTmpCod := ""
Local nI      := 0

If Len(aCods) > 0
	For nI := 1 To Len(aCods)
		cCod := PADR(aCods[nI], nTamCod, " ") //Tratamento de espaços p/ Oracle
		If !Empty(cCod)
			cRet += cCod + Iif(Len(aCods) != nI, "','", "")
		EndIf
	Next nI

	If !Empty(cRet)
		cRet := "'"+cRet+"'"
	EndIf
EndIf

Return(cRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} AddLog()
Metodo para alimentar o Log da emissao da Pre/Fatura

@Param	cNewMsg		Mensagem a ser adicionada ao log

@Retun	lRet		Mensagem adicionada? T/F

@author Daniel Magalhaes
@since 12/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Method AddLog(cNewMsg) Class TJPREFATPARAM
Local lRet := .F.

If ValType(cNewMsg) == "C"

	AAdd(self:aMsgs,cNewMsg)
	lRet := .T.

EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GetLog()
Metodo para recuperar o array com o Log da emissao da Pre/Fatura

@Param	nil

@Retun	aRet	Array com as mensagens de log gravadas

@author Daniel Magalhaes
@since 12/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetLog() Class TJPREFATPARAM
Local aRet := {}

aRet := self:aMsgs

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GetLog()
Metodo para apresentar uma tela apresentando o conteudo do log

@Param	nil

@Retun	lRet	Existem itens no log? T/F

@author Daniel Magalhaes
@since 12/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Method ShowLog() Class TJPREFATPARAM
Local lRet     := .F.
Local aPages   := {}
Local cPageTmp := ""
Local nIdx     := 0

lRet := Len(self:aMsgs) > 0

If lRet

	For nIdx := 1 To Len(self:aMsgs)
		If Len(cPageTmp) + Len(self:aMsgs[nIdx]) > 1048575 //tamanho maximo de string alocado pelo Protheus
			AAdd(aPages,cPageTmp)
			cPageTmp := self:aMsgs[nIdx]
		Else
			cPageTmp += If(Len(cPageTmp) > 0, CRLF, "") + self:aMsgs[nIdx]
		EndIf

	Next nIdx

	If Len(cPageTmp) > 0
		AAdd(aPages,cPageTmp)
		cPageTmp := ""
	EndIf

	PreFtMsgDlg("Log da emissão",aPages)

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetQueryPre() Class TJPREFATPARAM
Metodo para montar a query da emissão de préfatura

@Retun	cRet	Query

@author Felipe Bonvicini Conti
@since 22/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetQueryPre() Class TJPREFATPARAM
Local oTmpContr   := Nil

	Self:cQueryPre := ""

	If self:GetFltrFA()
		Self:cQueryPre := JA201AFA(self)
	
	Else
		Self:GeraTmpContrato()
		cNameTbTmp  := Self:oTmpContr:GetRealName()

		If self:GetFltrHH()
			Self:cQueryPre := JA201ATS(self, cNameTbTmp)
		EndIF

		If self:GetFltrTH() .OR. self:GetFltrTO()
			If !Empty(Self:cQueryPre)
				Self:cQueryPre := Self:cQueryPre + " UNION ALL " + CRLF
			EndIf
			Self:cQueryPre := Self:cQueryPre + JA201ALT(self, cNameTbTmp)

		EndIF
		If self:GetFltrDH() .OR. self:GetFltrDO()
			If !Empty(Self:cQueryPre)
				Self:cQueryPre := Self:cQueryPre + " UNION ALL " + CRLF
			EndIf
			Self:cQueryPre := Self:cQueryPre + JA201ADP(self, cNameTbTmp)
		EndIF

		If self:GetFltrHO()
			If !Empty(Self:cQueryPre)
				Self:cQueryPre := Self:cQueryPre + " UNION ALL " + CRLF
			EndIf
			Self:cQueryPre := Self:cQueryPre + JA201AFX(self, cNameTbTmp)
		EndIF
	EndIF
Return Self:cQueryPre

Method GetCONTRS() Class TJPREFATPARAM
Local aSQL      := {}
Local nI        := 0
Local nQtd      := 0
Local aAUX      := aClone(Self:aContratos)

	If Empty(aAUX)
		aSQL := JurSQL(Self:GetQueryPre(), {"NT0_COD"})

		If !Empty(aSQL)

			nQtd := Len(aSQL)
			For nI := 1 to nQtd
				If aScan(aAUX, aSQL[nI][1]) == 0
					aAdd(aAUX, aSQL[nI][1])
				EndIf
			Next

			Self:aContratos := aClone(aAUX)

	  EndIf

  EndIf

Return Self:aContratos

//-------------------------------------------------------------------
/*/{Protheus.doc} LockContratos() Class TJPREFATPARAM
Metodo para bloquear os contratos da emissão para que mais ninguem emita ao mesmo tempo.

@author Felipe Bonvicini Conti
@since 23/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Method LockContratos() Class TJPREFATPARAM
Local lRet  := .T.
Local nI    := 0
Local nQtd  := 0

	If !Empty(Self:GetCONTRS())

		nQtd := Len(Self:aContratos)
		For nI := 1 to nQtd
			lRet := LockName(Self:aContratos[nI], Self)
			If !lRet
				Exit
			EndIf
		Next

		If !lRet

			nQtd := Len(Self:aContratos)
			For nI := 1 to nQtd
				UnLockName(Self:aContratos[nI], Self)
			Next

		EndIf

	Else
		lRet := .F.
	EndIf

Return {lRet, Self:aContratos}


//-------------------------------------------------------------------
/*/{Protheus.doc} UnLockContratos() Class TJPREFATPARAM
Metodo para desbloquear os contratos da emissão.

@author Felipe Bonvicini Conti
@since 23/12/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Method UnLockContratos() Class TJPREFATPARAM
Local lRet  := .T.
Local nQtd  := 0, nI := 0

	if !Empty(Self:aContratos)
		nQtd := Len(Self:aContratos)
		For nI := 1 to nQtd

			lRet := UnLockName(Self:aContratos[nI], self)
			If !lRet
				Exit
			EndIf

		Next
	EndIf

Return lRet

Method SetNameFunction(cNameFunction) Class TJPREFATPARAM
Local aRet := {.F., "SetNameFunction"}

	self:cNameFunction := cNameFunction
	aRet := {.T., "SetNameFunction"}

Return (aRet)

Method GetNameFunction() Class TJPREFATPARAM
Return IIF(empty(::cNameFunction), "Emissão", ::cNameFunction)

Method PtInternal(cTexto) Class TJPREFATPARAM
Local lRet := .F.

Default cTexto := "Working"

	If ::IsThread()
		PtInternal(1, ::GetNameFunction()+": "+cTexto)
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetMarkInvert()

	Método Get do Parâmetro lMarkInvert

@author Felipe Bonvicini Conti
@since 18/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetMarkInvert()  Class TJPREFATPARAM
Return (self:lMarkInvert)

//-------------------------------------------------------------------
/*/{Protheus.doc} SetMarkInvert(cCdUser)

	Método SET do Parâmetro lMarkInvert

@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author Felipe Bonvicini Conti
@since 18/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetMarkInvert(lpMarkInvert)  Class TJPREFATPARAM
Local aRet := {.F.,"SetMarkInvert"}
	self:lMarkInvert := lpMarkInvert
	aRet := {.T.,"SetMarkInvert"}
Return (aRet)
//-------------------------------------------------------------------
/*/{Protheus.doc} GetConsist()

	Método Get do Parâmetro lConsist

@author David G. Fernandes
@since 18/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetConsist()  Class TJPREFATPARAM
Return (self:lConsist)
//-------------------------------------------------------------------
/*/{Protheus.doc} SetConsist(lConsist)

	Método SET do Parâmetro lConsist

@Return aRet	 	  		Parâmetro setado com sucesso? .T. / .F.
@author David G. Fernandes
@since 18/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetConsist(lConsist)  Class TJPREFATPARAM
Local aRet := {.F.,"SetConsist"}

self:lConsist := lConsist
aRet := {.T.,"SetConsist"}

Return (aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFatEmite()

Método Get para pegar o array com os recnos das faturas emitidas

@Return aFaturas array com os codigos do registro das faturas

@author Jonatas
@since 18/04/17
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetFatEmite()  Class TJPREFATPARAM
Return (self:aFaturas)
//-------------------------------------------------------------------
/*/{Protheus.doc} SetFatEmite()

Método SET para gravar o Recno do registro das faturas Emitidas

@Param	aNXARecnos, array, Recnos dos registro de faturas
@Return aFaturas  , array, Recnos dos registro de faturas
@author Jonatas
@since 18/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFatEmite(aNXARecnos)  Class TJPREFATPARAM

self:aFaturas := aNXARecnos

Return (self:aFaturas)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetMsgErro()

	Método Get para as mesnagens de erro em CH

@author David G. Fernandes
@since 18/04/12
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetMsgErro(cCodErro)  Class TJPREFATPARAM
Local cMsgErro

	Do case
		Case cCodErro == "STR0015" // "Erro ao recuperar informações dos Time Sheets para o caso"
			cMsgErro := STR0015
		Case cCodErro == "STR0016" // "Erro ao recuperar informações das Despesas para o caso"
			cMsgErro := STR0016
		Case cCodErro == "STR0017" // "Erro ao recuperar informações de Serviços Tabelados para o caso"
			cMsgErro := STR0017
		Case cCodErro == "STR0019" // "Valor de Time-Sheets não pode ser negativo na fatura"
			cMsgErro := STR0019
		Case cCodErro == "STR0020" // "Valor de Despesas não pode ser negativo na fatura"
			cMsgErro := STR0020
		Case cCodErro == "STR0021" // "Valor de Serviços Tabelados não pode ser negativo na fatura"
			cMsgErro := STR0021
		Case cCodErro == ""
			cMsgErro :=  STR0018 // Cód Erro não cadastrado

		OtherWise
			cMsgErro :=  "Cód Erro não cadastrado"
	EndCase


Return (cMsgErro)

Static Function LockName(cContrato, oObj)
Local lRet  := .T.

	If oObj:GetFltrHH()
		lRet := LockByName("SIGAPFS_CONTR_"+cContrato+"_TIMESHEET", .T., .T., /*lMayIUseDisk*/)
	EndIf
	If lRet .And. oObj:GetFltrHO()
		lRet := LockByName("SIGAPFS_CONTR_"+cContrato+"_TIMESHEET_PARCELA", .T., .T., /*lMayIUseDisk*/)
	EndIf

	If lRet .And. oObj:GetFltrDH()
		lRet := LockByName("SIGAPFS_CONTR_"+cContrato+"_DESPESA", .T., .T., /*lMayIUseDisk*/)
	EndIf
	If lRet .And. oObj:GetFltrDO()
		lRet := LockByName("SIGAPFS_CONTR_"+cContrato+"_DESPESA_PARCELA", .T., .T., /*lMayIUseDisk*/)
	EndIf

	If lRet .And. oObj:GetFltrTH()
		lRet := LockByName("SIGAPFS_CONTR_"+cContrato+"_TABELADO", .T., .T., /*lMayIUseDisk*/)
	EndIf
	If lRet .And. oObj:GetFltrTO()
		lRet := LockByName("SIGAPFS_CONTR_"+cContrato+"_TABELADO_PARCELA", .T., .T., /*lMayIUseDisk*/)
	EndIf

	If lRet .And. oObj:GetFltrFA()
		lRet := LockByName("SIGAPFS_CONTR_"+cContrato+"_FATADICIONAL", .T., .T., /*lMayIUseDisk*/)
	EndIf

Return lRet

Static Function UnLockName(cContrato, oObj)
Local lRet  := .T.

	If oObj:GetFltrHH()
		lRet := UnLockByName("SIGAPFS_CONTR_"+cContrato+"_TIMESHEET", .T., .T., /*lMayIUseDisk*/)
	EndIf
	If lRet .And. oObj:GetFltrHO()
		lRet := UnLockByName("SIGAPFS_CONTR_"+cContrato+"_TIMESHEET_PARCELA", .T., .T., /*lMayIUseDisk*/)
	EndIf

	If lRet .And. oObj:GetFltrDH()
		lRet := UnLockByName("SIGAPFS_CONTR_"+cContrato+"_DESPESA", .T., .T., /*lMayIUseDisk*/)
	EndIf
	If lRet .And. oObj:GetFltrDO()
		lRet := UnLockByName("SIGAPFS_CONTR_"+cContrato+"_DESPESA_PARCELA", .T., .T., /*lMayIUseDisk*/)
	EndIf

	If lRet .And. oObj:GetFltrTH()
		lRet := UnLockByName("SIGAPFS_CONTR_"+cContrato+"_TABELADO", .T., .T., /*lMayIUseDisk*/)
	EndIf
	If lRet .And. oObj:GetFltrTO()
		lRet := UnLockByName("SIGAPFS_CONTR_"+cContrato+"_TABELADO_PARCELA", .T., .T., /*lMayIUseDisk*/)
	EndIf

	If lRet .And. oObj:GetFltrFA()
		lRet := UnLockByName("SIGAPFS_CONTR_"+cContrato+"_FATADICIONAL", .T., .T., /*lMayIUseDisk*/)
	EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} GetTsZero()

Método Get do Parâmetro lTsZero

@Param  nTsZero Se 0 - Retorna lTsZero
				Se 1 - Retorna as clausulas where do filtro

@Return xValor  Ver paramentro nTsZero

@author Luciano Pereira dos Santos
@since 28/10/15
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetTsZero(nTsZero)  Class TJPREFATPARAM
Local xValor    := self:lTsZero
Local cQueryTS  := ''

Default nTsZero := 0

Do Case
	Case nTsZero == 0
		xValor := self:lTsZero

	Case nTsZero == 1
		cQueryTS :=   " AND NOT EXISTS ( "+CRLF //histórico do caso
		cQueryTS +=                   " SELECT NUU.R_E_C_N_O_ "+CRLF // VERIFICA SE ESTÁ APTO PARA O CALCULO COM BASE NA TABELA DE HONORÁRIOS
		cQueryTS +=                     " FROM " + RetSqlName("NUU") + " NUU, "+CRLF // HISTÓRICO DO CASO
		cQueryTS +=                          " " + RetSqlName("NTV") + " NTV, "+CRLF // HISTÓRICO DA TABELA DE HONORÁRIOS
		cQueryTS +=                          " " + RetSqlName("NUS") + " NUS, "+CRLF // HISTÓRICO DO PARTICIPANTE
		cQueryTS +=                          " " + RetSqlName("NTU") + " NTU "+CRLF // HISTÓRICO POR CATEGORIA DA TABELA DE HONORÁRIOS
		cQueryTS +=                    " WHERE NUU.NUU_FILIAL = '" + xFilial("NUU") + "' "+CRLF
		cQueryTS +=                      " AND NTV.NTV_FILIAL = '" + xFilial("NTV") + "' "+CRLF
		cQueryTS +=                      " AND NUS.NUS_FILIAL = '" + xFilial("NUS") + "' "+CRLF
		cQueryTS +=                      " AND NTU.NTU_FILIAL = '" + xFilial("NTU") + "' "+CRLF

		cQueryTS +=                      " AND NUU.NUU_CCLIEN = NUE.NUE_CCLIEN "+CRLF
		cQueryTS +=                      " AND NUU.NUU_CLOJA = NUE.NUE_CLOJA "+CRLF
		cQueryTS +=                      " AND NUU.NUU_CCASO = NUE.NUE_CCASO "+CRLF
		cQueryTS +=                      " AND ((NUE.NUE_ANOMES >= NUU.NUU_AMINI AND NUU.NUU_AMFIM = '      ') "+CRLF
		cQueryTS +=                       " OR (NUE.NUE_ANOMES BETWEEN NUU.NUU_AMINI AND NUU.NUU_AMFIM)) "+CRLF

		cQueryTS +=                      " AND NTV.NTV_CTAB = NUU.NUU_CTABH "+CRLF
		cQueryTS +=                      " AND ((NUE.NUE_ANOMES >= NTV.NTV_AMINI AND NTV.NTV_AMFIM = '      ') "+CRLF
		cQueryTS +=                       " OR (NUE.NUE_ANOMES BETWEEN NTV.NTV_AMINI AND NTV.NTV_AMFIM)) "+CRLF

		cQueryTS +=                      " AND NUE.NUE_CPART2 = NUS.NUS_CPART "+CRLF
		cQueryTS +=                      " AND ((NUE.NUE_ANOMES >= NUS.NUS_AMINI AND NUS.NUS_AMFIM = '      ') "+CRLF
		cQueryTS +=                       " OR (NUE.NUE_ANOMES BETWEEN NUS.NUS_AMINI AND NUS.NUS_AMFIM)) "+CRLF

		cQueryTS +=                      " AND NTU.NTU_CCAT = NUS.NUS_CCAT "+CRLF
		cQueryTS +=                      " AND NTU.NTU_CTAB = NTV.NTV_CTAB AND NTU.NTU_CHIST = NTV.NTV_COD "+CRLF

		cQueryTS +=                      " AND NUU.D_E_L_E_T_ = ' ' "+CRLF
		cQueryTS +=                      " AND NTV.D_E_L_E_T_ = ' ' "+CRLF
		cQueryTS +=                      " AND NUS.D_E_L_E_T_ = ' ' "+CRLF
		cQueryTS +=                      " AND NTU.D_E_L_E_T_ = ' ' "+CRLF

		cQueryTS +=                    " UNION "+CRLF

		cQueryTS +=                   " SELECT NUU.R_E_C_N_O_ "+CRLF // VERIFICA SE EXISTE EXCEÇÃO PARA O PARTICIPANTE NA TABELA DE HONORÁRIOS
		cQueryTS +=                     " FROM " + RetSqlName("NUU") + " NUU, "+CRLF // HISTÓRICO DO CASO
		cQueryTS +=                          " " + RetSqlName("NTV") + " NTV, "+CRLF // HISTÓRICO DA TABELA DE HONORÁRIOS
		cQueryTS +=                          " " + RetSqlName("NTT") + " NTT "+CRLF // HISTÓRICO DE EXCEÇÃO POR PARTICIPANTE DA TABELA DE HONORÁRIOS - NÃO OBRIGATÓRIO

		cQueryTS +=                    " WHERE NUU.NUU_FILIAL = '" + xFilial("NUU") + "' "+CRLF
		cQueryTS +=                      " AND NTV.NTV_FILIAL = '" + xFilial("NTV") + "' "+CRLF
		cQueryTS +=                      " AND NTT.NTT_FILIAL = '" + xFilial("NTT") + "' "+CRLF
		cQueryTS +=                      " AND NUU.NUU_CCLIEN = NUE.NUE_CCLIEN "+CRLF
		cQueryTS +=                      " AND NUU.NUU_CLOJA = NUE.NUE_CLOJA "+CRLF
		cQueryTS +=                      " AND NUU.NUU_CCASO = NUE.NUE_CCASO "+CRLF
		cQueryTS +=                      " AND NTV.NTV_CTAB = NUU.NUU_CTABH "+CRLF
		cQueryTS +=                      " AND ((NUE.NUE_ANOMES >= NTV.NTV_AMINI AND NTV.NTV_AMFIM = '      ') "+CRLF
		cQueryTS +=                       " OR (NUE.NUE_ANOMES BETWEEN NTV.NTV_AMINI AND NTV.NTV_AMFIM)) "+CRLF
		cQueryTS +=                      " AND ((NUE.NUE_ANOMES >= NUU.NUU_AMINI AND NUU.NUU_AMFIM = '      ') "+CRLF
		cQueryTS +=                       " OR (NUE.NUE_ANOMES BETWEEN NUU.NUU_AMINI AND NUU.NUU_AMFIM)) "+CRLF
		cQueryTS +=                      " AND NTT.NTT_CHIST = NTV.NTV_COD "+CRLF
		cQueryTS +=                      " AND NTT.NTT_CPART = NUE.NUE_CPART2 "+CRLF
		cQueryTS +=                      " AND NUU.D_E_L_E_T_ = ' ' "+CRLF
		cQueryTS +=                      " AND NTV.D_E_L_E_T_ = ' ' "+CRLF
		cQueryTS +=                      " AND NTT.D_E_L_E_T_ = ' ' "+CRLF

		cQueryTS +=                    " UNION "+CRLF

		cQueryTS +=                   " SELECT NUS.R_E_C_N_O_ "+CRLF // VERIFICA SE EXISTE EXCEÇÃO PARA A CATEGORIA NO CASO
		cQueryTS +=                     " FROM " + RetSqlName("NUS") + " NUS, "+CRLF // HISTÓRICO DO PARTICIPANTE
		cQueryTS +=                          " " + RetSqlName("NUW") + " NUW "+CRLF // HISTÓRICO DE EXCEÇÃO POR CATEGORIA DA TABELA DE HONORÁRIOS NO CASO - NÃO OBRIGATÓRIO
		cQueryTS +=                    " WHERE	NUS.NUS_FILIAL = '" + xFilial("NUS") + "' "+CRLF
		cQueryTS +=                      " AND NUW.NUW_FILIAL = '" + xFilial("NUW") + "' "+CRLF
		cQueryTS +=                      " AND NUE.NUE_CPART2 = NUS.NUS_CPART "+CRLF
		cQueryTS +=                      " AND ((NUE.NUE_ANOMES >= NUS.NUS_AMINI AND NUS.NUS_AMFIM = '      ') "+CRLF
		cQueryTS +=                       " OR (NUE.NUE_ANOMES BETWEEN NUS.NUS_AMINI AND NUS.NUS_AMFIM)) "+CRLF
		cQueryTS +=                      " AND NUW.NUW_CCLIEN = NUE.NUE_CCLIEN "+CRLF
		cQueryTS +=                      " AND NUW.NUW_CLOJA = NUE.NUE_CLOJA "+CRLF
		cQueryTS +=                      " AND NUW.NUW_CCASO = NUE.NUE_CCASO "+CRLF
		cQueryTS +=                      " AND NUW.NUW_CCAT = NUS.NUS_CCAT "+CRLF
		cQueryTS +=                      " AND ((NUW.NUW_AMINI <= NUE.NUE_ANOMES AND NUW.NUW_AMFIM = '      ') "+CRLF
		cQueryTS +=                       " OR (NUW.NUW_AMINI <= NUE.NUE_ANOMES AND NUW.NUW_AMFIM >= NUE.NUE_ANOMES)) "+CRLF
		cQueryTS +=                      " AND NUS.D_E_L_E_T_ = ' ' "+CRLF
		cQueryTS +=                      " AND NUW.D_E_L_E_T_ = ' ' "+CRLF

		cQueryTS +=                    " UNION "+CRLF

		cQueryTS +=                   " SELECT NV0.R_E_C_N_O_ "+CRLF // VERIFICA SE EXISTE EXCEÇÃO PARA O PARTICIPANTE NO CASO
		cQueryTS +=                     " FROM " + RetSqlName("NV0") + " NV0 "+CRLF // HISTÓRICO DE EXCEÇÃO POR PARTICIPANTE DA TABELA DE HONORÁRIOS NO CASO - NÃO OBRIGATÓRIO
		cQueryTS +=                    " WHERE NV0.NV0_FILIAL = '" + xFilial("NV0") + "' "+CRLF
		cQueryTS +=                      " AND NV0.NV0_CCLIEN = NUE.NUE_CCLIEN "+CRLF
		cQueryTS +=                      " AND NV0.NV0_CLOJA = NUE.NUE_CLOJA "+CRLF
		cQueryTS +=                      " AND NV0.NV0_CCASO = NUE.NUE_CCASO "+CRLF
		cQueryTS +=                      " AND NV0.NV0_CPART = NUE.NUE_CPART2 "+CRLF
		cQueryTS +=                      " AND ((NUE.NUE_ANOMES >= NV0.NV0_AMINI AND NV0.NV0_AMFIM = '      ') "+CRLF
		cQueryTS +=                       " OR  (NUE.NUE_ANOMES >= NV0.NV0_AMINI AND NV0.NV0_AMFIM >= NUE.NUE_ANOMES)) "+CRLF
		cQueryTS +=                      " AND NV0.D_E_L_E_T_ = ' ' "+CRLF
		cQueryTS +=                  " ) "+CRLF
		xValor   := cQueryTS

EndCase

Return xValor

//-------------------------------------------------------------------
/*/{Protheus.doc} SetTsZero(lTsZero)

Método SET do Parâmetro lTsZero para identificar timesheets com problemas de valorização

@Return aRet Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira dos Santos
@since 28/10/15
@version 1.0
/*/
//-------------------------------------------------------------------

Method SetTsZero(lTsZero)  Class TJPREFATPARAM
Local aRet := {.F.,"SetTsZero"}
	self:lTsZero := lTsZero
	aRet := {.T.,"SetTsZero"}
Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} SetResomaFt(lResomaFt)

Método SET do Parâmetro lResomaFt que diz se a fatura pode ser resomada por Buttom up

@Return aRet Parâmetro setado com sucesso? .T. / .F.
@author Luciano Pereira dos Santos
@since 02/05/16
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetResomaFt(lResoma)  Class TJPREFATPARAM
Local aRet := {.F.,"SetResomaFt"}
	self:lResomaFt := lResoma
	aRet := {self:lResomaFt, "SetResomaFt"}
Return (aRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} GetResomaFt(lResomaFt)

Método GET do Parâmetro lResomaFt que diz se a fatura pode ser resomada por Buttom up

@Return self:lResomaFt
@author Luciano Pereira dos Santos
@since 02/05/16
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetResomaFt()  Class TJPREFATPARAM
Return self:lResomaFt


//-------------------------------------------------------------------
/*/{Protheus.doc} PreFtMsgDlg
Dialogo para exibicao do historico do processamento

@author Daniel Magalhaes
@since 10/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PreFtMsgDlg(cTitulo, aMsgPages)
Local oDlgResumo  := Nil
Local oFont1      := Nil
Local cMsgDisplay := ""
Local cNoPage     := ""
Local cLastPage   := ""
Local nPage       := 1
Local nLastPage   := 0

nPage       := 1
cMsgDisplay := aMsgPages[nPage]
nLastPage   := Len(aMsgPages)
cLastPage   := AllTrim(Str(nLastPage))
cNoPage     := PadL( AllTrim(Str(nPage)), Len(cLastPage) )

Define MsDialog oDlgResumo Title cTitulo From 7,2 To 26,78 Of oMainWnd

Define FONT oFont1 NAME "Courier New" Bold Size 0,14

oDlgResumo:SetFont(oFont1)

@ 06.5,03 Get cMsgDisplay MEMO HSCROLL READONLY SIZE 295,120 OF oDlgResumo Pixel

Define SButton From 130,140 Type 1 Action (oDlgResumo:End()) Enable Of oDlgResumo Pixel

@ 130,260 Get cNoPage Picture "@9" SIZE 15,10 ON CHANGE (nPage:=VldPage(cNoPage,nLastPage),RefreshMsg(@cMsgDisplay,@cNoPage,aMsgPages[nPage],nPage)) WHEN {|| nLastPage > 1} OF oDlgResumo Pixel
@ 132,274 Say "/"+cLastPage OF oDlgResumo Pixel

@ 130,175 BUTTON "<<" SIZE 40 ,11 ACTION (nPage-=1,RefreshMsg(@cMsgDisplay,@cNoPage,aMsgPages[nPage],nPage) ) WHEN {|| nPage > 1 } OF oDlgResumo PIXEL
@ 130,215 BUTTON ">>" SIZE 40 ,11 ACTION (nPage+=1,RefreshMsg(@cMsgDisplay,@cNoPage,aMsgPages[nPage],nPage) ) WHEN {|| nPage < nLastPage } OF oDlgResumo PIXEL

Activate MSdialog oDlgResumo Centered
oFont1:End()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} RefreshMsg
Funcao para atualizar o conteudo campo Memo conforme a pagina
selecionada

@author Daniel Magalhaes
@since 10/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RefreshMsg(cCpoMemo,cCpoPage,cNewMsg,nNewPage)

cCpoMemo := ""
cCpoMemo := cNewMsg

cCpoPage := ""
cCpoPage := AllTrim(Str(nNewPage))

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} VldPage
Funcao para validar a pagina recebida por digitacao direta no campo

@author Daniel Magalhaes
@since 10/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VldPage(cNoPage,nLastPage)
Local nNewPage		:= 1
Local nPageInput	:= Val(cNoPage)

If nPageInput < 1
	nNewPage:= 1
ElseIf nPageInput > nLastPage
	nNewPage:= nLastPage
Else
	nNewPage:= nPageInput
EndIf

Return nNewPage

//TIPO EXEC = 1 (EMISSÃO DE PRÉ)
//-------------------------------------------------------------------
/*/{Protheus.doc} JA201ATS(oParams, cNameTbTmp)

Rotina para filtrar os Time-Sheets que atendam aos parâmetros na
	emissão da pré-fatura

@param cNameTbTmp, nome da tabela temporária com os contratos passiveis de emissão (GeraTmpContrato)

@author David G. Fernandes
@since 19/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA201ATS(oParams, cNameTbTmp)
	Local cQueryTS   := ""
	Local lAtivNaoC  := SuperGetMV( 'MV_JURTS4',, .F. ) //Zera a hora revisada dos TS com atividade não cobrável

	cQueryTS :=     "SELECT DISTINCT '"+ Space(TamSx3('NVV_COD')[1]) +"' NVV_COD, "+CRLF
	cQueryTS +=        " TMP.NW2_COD,"+CRLF
	cQueryTS +=        " TMP.NT0_COD,"+CRLF
	cQueryTS +=        " TMP.NT0_CRELAT,"+CRLF
	cQueryTS +=        " NVE.NVE_CCLIEN,"+CRLF
	cQueryTS +=        " NVE.NVE_LCLIEN,"+CRLF
	cQueryTS +=        " NVE.NVE_NUMCAS,"+CRLF
	cQueryTS +=        " '1' TEMTS,"+CRLF
	cQueryTS +=        " '2' TEMLT,"+CRLF
	cQueryTS +=        " '2' TEMDP,"+CRLF
	cQueryTS +=        " '2' TEMFX,"+CRLF
	cQueryTS +=        " '2' TEMFA,"+CRLF
	cQueryTS +=        " '2' SEPARA "+CRLF
	cQueryTS +=     " FROM " + cNameTbTmp + " TMP "+CRLF
	cQueryTS +=          " INNER JOIN " + RetSqlName("NUT") + " NUT ON (NUT.NUT_FILIAL = '" + xFilial("NUT") + "' AND "+CRLF
	cQueryTS +=                                                       " NUT.NUT_CCONTR = TMP.NT0_COD AND "+CRLF
	cQueryTS +=                                                       " NUT.D_E_L_E_T_ = ' ') "+CRLF
	cQueryTS +=          " INNER JOIN " + RetSqlName("NTH") + " NTH ON (NTH.NTH_FILIAL = '" + xFilial("NTH") +"' AND "+CRLF
	cQueryTS +=                                                       " NTH.NTH_CTPHON = TMP.NRA_COD AND "+CRLF
	cQueryTS +=                                                       " NTH.NTH_CAMPO = 'NT0_TPCEXC' AND "+CRLF
	cQueryTS +=                                                       " NTH.D_E_L_E_T_ = ' ') "+CRLF
	cQueryTS +=         " LEFT OUTER JOIN " + RetSqlName("NT1") + " NT1 ON (NT1.NT1_FILIAL = '" + xFilial("NT1") +"' AND "+CRLF
	cQueryTS +=                                                       " NT1.NT1_CCONTR = TMP.NT0_COD AND "+CRLF
	//cQueryTS +=                                                       " NT1.NT1_SITUAC = '1' AND "+CRLF //Não pode filtrar apenas pendentes devido ao Misto
	If !Empty(oParams:GetDIniH()) .AND. !Empty(oParams:GetDFinH())
		cQueryTS += " NT1.NT1_DATAFI >= '" + DtoS(oParams:GetDIniH()) +"' AND "+CRLF
		cQueryTS += " NT1.NT1_DATAFI <= '" + DtoS(oParams:GetDFinH()) +"' AND "+CRLF
	EndIf
	cQueryTS +=                                                       " NT1.D_E_L_E_T_ = ' ') "+CRLF
	cQueryTS +=          " INNER JOIN " + RetSqlName("NVE") + " NVE ON (NVE.NVE_FILIAL = '" + xFilial("NVE") + "' AND "+CRLF
	cQueryTS +=                                                       " NVE.NVE_CCLIEN = NUT.NUT_CCLIEN AND "+CRLF
	cQueryTS +=                                                       " NVE.NVE_LCLIEN = NUT.NUT_CLOJA AND "+CRLF
	cQueryTS +=                                                       " NVE.NVE_ENCHON = '2' AND "+CRLF
	cQueryTS +=                                                       " NVE.NVE_NUMCAS = NUT.NUT_CCASO AND "+CRLF
	cQueryTS +=                                                       " NVE.D_E_L_E_T_ = ' ' AND "+CRLF
	/*Bloco criado para verificar a existência de casos válidos quando houver a cobrança de excedente
	(Misto e Mínimo), de forma que se não houver casos válidos, o excedente também não seja emitido.
	Para hora e fixo a emissão de horas deve ocorrer normalmente. */
	cQueryTS +=                                                       " ( CASE WHEN NTH.NTH_VISIV = '1' THEN "+CRLF
	cQueryTS +=                                                           "(CASE WHEN NVE.NVE_SITUAC = '1' THEN (CASE WHEN NVE.NVE_DTENTR <= NT1.NT1_DATAFI THEN '1' ELSE '2' END) ELSE "+CRLF
	cQueryTS +=                                                              "(CASE WHEN NVE.NVE_DTENCE >= NT1.NT1_DATAIN AND NVE.NVE_DTENTR <= NT1.NT1_DATAFI THEN '1' ELSE '2' END) "+CRLF
	cQueryTS +=                                                           " END) "+CRLF
	cQueryTS +=                                                         " ELSE '1' END ) <> '2' "+CRLF
	cQueryTS +=                                                       " ) "+CRLF
	cQueryTS +=          " INNER JOIN " + RetSqlName("NUE") + " NUE ON (NUE.NUE_FILIAL = '" + xFilial("NUE") + "' AND "+CRLF
	cQueryTS +=                                                       " NUE.NUE_CCLIEN = NVE.NVE_CCLIEN AND "+CRLF
	cQueryTS +=                                                       " NUE.NUE_CLOJA  = NVE.NVE_LCLIEN AND "+CRLF
	cQueryTS +=                                                       " NUE.NUE_CCASO  = NVE.NVE_NUMCAS AND "+CRLF
	cQueryTS +=                                                       " NUE.NUE_COBRAR = '1' AND "+CRLF
	cQueryTS +=                                                       " NUE.NUE_SITUAC = '1' AND "+CRLF
	If !Empty(oParams:GetDIniH()) .AND. !Empty(oParams:GetDFinH())
		cQueryTS +=                                                   " NUE.NUE_DATATS >= '" + dtos(oParams:GetDIniH()) +"' AND "+CRLF
		cQueryTS +=                                                   " NUE.NUE_DATATS <= '" + dtos(oParams:GetDFinH()) +"' AND "+CRLF
	EndIf
	cQueryTS +=                                                       " NUE.D_E_L_E_T_ = ' ') "+CRLF

	If !lAtivNaoC
		cQueryTS +=   " INNER JOIN " + RetSqlName("NRC") + " NRC ON (NRC.NRC_FILIAL = '" + xFilial("NRC") + "' AND "+CRLF
		cQueryTS +=                                                     " NRC.NRC_COD = NUE.NUE_CATIVI AND "+CRLF
		cQueryTS +=                                                     " NRC.NRC_TEMPOZ  = '1' AND "+CRLF
		cQueryTS +=                                                     " NRC.D_E_L_E_T_  = ' ') "+CRLF
	EndIf
	cQueryTS +=    " WHERE TMP.NT0_ENCH = '2' "+CRLF
	cQueryTS +=      " AND NVE.NVE_ENCHON = '2' "+CRLF

	cQueryTS +=      " AND NOT EXISTS (SELECT NTJ.R_E_C_N_O_ "+CRLF
	cQueryTS +=                              " FROM " + RetSqlName("NTJ") + " NTJ "+CRLF
	cQueryTS +=                              " WHERE NTJ.NTJ_FILIAL = '" +xFilial("NTJ") +"' "+CRLF
	cQueryTS +=                                " AND NTJ.NTJ_CCONTR = TMP.NT0_COD "+CRLF
	cQueryTS +=                                " AND NTJ.NTJ_CTPATV = NUE.NUE_CATIVI "+CRLF
	cQueryTS +=                                " AND NTJ.D_E_L_E_T_ = ' ' ) "+CRLF

	cQueryTS +=      " AND NOT EXISTS (SELECT NXG.R_E_C_N_O_ "+CRLF
	cQueryTS +=                              " FROM " + RetSqlName("NXG") + " NXG "+CRLF
	cQueryTS +=                              " WHERE NXG.NXG_FILIAL = '" +xFilial("NXG") +"' "+CRLF
	cQueryTS +=                                " AND NXG.NXG_CPREFT = NUE.NUE_CPREFT "+CRLF
	cQueryTS +=                                " AND NXG.NXG_CPREFT > '"+ Space(TamSx3('NXG_CPREFT')[1]) + "' "+CRLF
	cQueryTS +=                                " AND NXG.NXG_CFATUR > '"+ Space(TamSx3('NXG_CFATUR')[1]) + "' "+CRLF
	cQueryTS +=                                " AND NXG.NXG_CESCR > '"+ Space(TamSx3('NXG_CESCR')[1]) + "' "+CRLF
	cQueryTS +=                                " AND NXG.D_E_L_E_T_ = ' ') "+CRLF


	cQueryTS +=      " AND (NUE.NUE_CLTAB = '"+ Space(TamSx3('NUE_CLTAB')[1]) + "' "+CRLF
	cQueryTS +=           " OR EXISTS (SELECT NV4.R_E_C_N_O_ "+CRLF
	cQueryTS +=                              " FROM " + RetSqlName("NV4") + " NV4 "+CRLF
	cQueryTS +=                              " WHERE NV4.NV4_FILIAL = '" +xFilial("NV4") +"' "+CRLF
	cQueryTS +=                              " AND NV4.NV4_COD = NUE.NUE_CLTAB "+CRLF
	cQueryTS +=                              " AND NV4.NV4_SITUAC = '1' "+CRLF
	cQueryTS +=                              " AND NV4.NV4_COBRAR = '1' "+CRLF
	cQueryTS +=                              " AND NV4.NV4_CONC = '1' "+CRLF
	cQueryTS +=                              " AND " + IiF(oParams:GetFltrTH(),"'1'","'2'" )+ " = '1' "+CRLF
	cQueryTS +=                              " AND NV4.D_E_L_E_T_ = ' ')) "+CRLF


	// clausula where  do filtro de participantes com tabela de honorarios zerada
	If oParams:GetTsZero()
		cQueryTS += oParams:GetTsZero(1)
	EndIf

	If oParams:GetSituac() <> "1" // Se não for conferência
		If oParams:GetChkApaga() // Se apaga pré-fatuas existentes = .T. -> Usa o que tiver
			cQueryTS +=  " AND (NUE.NUE_CPREFT = '"+ Space(TamSx3('NUE_CPREFT')[1]) + "' "+CRLF
			cQueryTS +=       " OR EXISTS (SELECT NX0.R_E_C_N_O_ "+CRLF
			cQueryTS +=                       " FROM " + RetSqlName("NX0") + " NX0 "+CRLF
			cQueryTS +=                       " WHERE NX0.NX0_FILIAL = '" +xFilial("NX0") +"' "+CRLF
			cQueryTS +=                       " AND NX0.NX0_COD = NUE.NUE_CPREFT "+CRLF
			If oParams:GetChkApaMP() // Se Apaga/Substituí minutas existentes incluí as situações de minuta nos filtros
				cQueryTS +=                   " AND NX0.NX0_SITUAC IN ('2', '3', '5', '6', '7', '9', 'A', 'B') "+CRLF
			Else
				cQueryTS +=                   " AND NX0.NX0_SITUAC IN ('2', '3') "+CRLF
			EndIf
			cQueryTS +=                       " AND NX0.D_E_L_E_T_ = ' ')) "+CRLF
			If !oParams:GetChkApaMP() // Se apaga minutas existentes = .F. -> Usa só o que não tiver minuta
				cQueryTS += " AND NOT EXISTS ( SELECT NXA.NXA_COD "+ CRLF
				cQueryTS +=                   " FROM " + RetSqlName("NXA") + " NXA "+ CRLF
				cQueryTS +=                   " WHERE NXA.NXA_FILIAL = '" + xFilial("NXA") +"' "+ CRLF
				cQueryTS +=                     " AND NXA.NXA_CPREFT = NUE.NUE_CPREFT "+ CRLF
				cQueryTS +=                     " AND NXA.NXA_SITUAC = '1' "+ CRLF
				cQueryTS +=                     " AND NXA.NXA_TIPO IN ('MP','MS') "+ CRLF
				cQueryTS +=                     " AND NXA.D_E_L_E_T_ = ' '  "+ CRLF
				cQueryTS +=                 " ) "+ CRLF
			EndIf
		Else //Se apaga pré-fatuas existentes = .F. -> Usa só as pendentes
			cQueryTS +=  " AND NUE.NUE_CPREFT = '"+ Space(TamSx3('NUE_CPREFT')[1]) + "' "+CRLF
		Endif
	Else // Senão usa o que tiver
		cQueryTS +=  " AND (NUE.NUE_CPREFT = '"+ Space(TamSx3('NUE_CPREFT')[1]) + "' "+CRLF
		cQueryTS +=       " OR EXISTS (SELECT NX0.R_E_C_N_O_ "+CRLF
		cQueryTS +=                       " FROM " + RetSqlName("NX0") + " NX0 "+CRLF
		cQueryTS +=                       " WHERE NX0.NX0_FILIAL = '" +xFilial("NX0") +"' "+CRLF
		cQueryTS +=                       " AND NX0.NX0_COD = NUE.NUE_CPREFT "+CRLF
		cQueryTS +=                       " AND NX0.NX0_SITUAC IN ('2', '3') "+CRLF
		cQueryTS +=                       " AND NX0.D_E_L_E_T_ = ' ')) "+CRLF
	EndIF

	If oParams:GetSituac() <> '1'
		cQueryTS +=  " AND TMP.NRA_NCOBRA = '2' " + CRLF
	EndIf
	If oParams:GetFltrHH()
		cQueryTS += " AND TMP.NRA_COBRAH = '1' "+CRLF
	Else
		cQueryTS += " AND ( TMP.NRA_COBRAF = '1' AND TMP.NT0_FIXEXC = '1' ) " + CRLF
	EndIf

Return (cQueryTS)

//-------------------------------------------------------------------
/*/{Protheus.doc} JA201ALT(oParams, cNameTbTmp)

Rotina para filtrar os Lançamentos Tabelados que atendam aos parâmetros na
	emissão da pré-fatura

@param cNameTbTmp, nome da tabela temporária com os contratos passiveis de emissão (GeraTmpContrato)

@author David G. Fernandes
@since 20/07/11
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function JA201ALT(oParams, cNameTbTmp)
//Local aRet := {.T.,"JAFATLT"}
Local cQueryLT := ""

	cQueryLT :=     "SELECT DISTINCT '"+ Space(TamSx3('NVV_COD')[1]) +"' NVV_COD, "+CRLF
	cQueryLT +=       " TMP.NW2_COD,"+CRLF
	cQueryLT +=       " TMP.NT0_COD,"+CRLF
	cQueryLT +=       " TMP.NT0_CRELAT,"+CRLF
	cQueryLT +=       " NVE.NVE_CCLIEN,"+CRLF
	cQueryLT +=       " NVE.NVE_LCLIEN,"+CRLF
	cQueryLT +=       " NVE.NVE_NUMCAS,"+CRLF
	cQueryLT +=       " '2' TEMTS,"+CRLF
	cQueryLT +=       " '1' TEMLT,"+CRLF
	cQueryLT +=       " '2' TEMDP,"+CRLF
	cQueryLT +=       " '2' TEMFX,"+CRLF
	cQueryLT +=       " '2' TEMFA,"+CRLF
	cQueryLT +=       " '2' SEPARA "+CRLF
	cQueryLT +=     " FROM " + cNameTbTmp + " TMP "+CRLF
	cQueryLT +=          " INNER JOIN " + RetSqlName("NUT") + " NUT ON (NUT.NUT_FILIAL = '" + xFilial("NUT") + "' AND "+CRLF
	cQueryLT +=                                                       " NUT.NUT_CCONTR = TMP.NT0_COD AND "+CRLF
	cQueryLT +=                                                       " NUT.D_E_L_E_T_ = ' ') "+CRLF
	cQueryLT +=          " INNER JOIN " + RetSqlName("NVE") + " NVE ON (NVE.NVE_FILIAL = '" + xFilial("NVE") + "' AND "+CRLF
	cQueryLT +=                                                       " NVE.NVE_CCLIEN = NUT.NUT_CCLIEN AND "+CRLF
	cQueryLT +=                                                       " NVE.NVE_LCLIEN = NUT.NUT_CLOJA AND "+CRLF
	cQueryLT +=                                                       " NVE.NVE_NUMCAS = NUT.NUT_CCASO AND "+CRLF
	cQueryLT +=                                                       " NVE.NVE_ENCTAB = '2' AND "+CRLF
	cQueryLT +=                                                       " NVE.D_E_L_E_T_ = ' ') "+CRLF
	cQueryLT +=     " LEFT OUTER JOIN " + RetSqlName("NV4") + " NV4 ON (NV4.NV4_FILIAL = '" + xFilial("NV4") + "' AND "+CRLF
	cQueryLT +=                                                       " NV4.NV4_CCLIEN = NVE.NVE_CCLIEN AND "+CRLF
	cQueryLT +=                                                       " NV4.NV4_CLOJA  = NVE.NVE_LCLIEN AND "+CRLF
	cQueryLT +=                                                       " NV4.NV4_CCASO  = NVE.NVE_NUMCAS AND "+CRLF
	cQueryLT +=                                                       " NV4.NV4_SITUAC = '1' AND "+CRLF
	cQueryLT +=                                                       " NV4.NV4_COBRAR = '1' AND "+CRLF
	cQueryLT +=                                                       " NV4.NV4_CONC   = '1' AND "+CRLF
	If !Empty(oParams:GetDIniT()) .AND. !Empty(oParams:GetDFinT())
		cQueryLT +=                                                   "	NV4.NV4_DTCONC >= '" + DtoS(oParams:GetDIniT()) +"' AND "+CRLF
		cQueryLT +=                                                   "	NV4.NV4_DTCONC <= '" + DtoS(oParams:GetDFinT()) +"' AND "+CRLF
	EndIf
	cQueryLT +=                                                       " NV4.D_E_L_E_T_ = ' ') "+CRLF
	cQueryLT +=     " WHERE TMP.NT0_SERTAB = '1' "+CRLF
	cQueryLT +=       " AND	TMP.NT0_ENCT = '2' "+CRLF

	cQueryLT +=      " AND NOT EXISTS (SELECT NXG.R_E_C_N_O_ "+CRLF
	cQueryLT +=                              " FROM " + RetSqlName("NXG") + " NXG "+CRLF
	cQueryLT +=                              " WHERE NXG.NXG_FILIAL = '" +xFilial("NXG") +"' "+CRLF
	cQueryLT +=                                " AND NXG.NXG_CPREFT = NV4.NV4_CPREFT "+CRLF
	cQueryLT +=                                " AND NXG.NXG_CPREFT > '"+ Space(TamSx3('NXG_CPREFT')[1]) + "' "+CRLF
	cQueryLT +=                                " AND NXG.NXG_CFATUR > '"+ Space(TamSx3('NXG_CFATUR')[1]) + "' "+CRLF
	cQueryLT +=                                " AND NXG.NXG_CESCR > '"+ Space(TamSx3('NXG_CESCR')[1]) + "' "+CRLF
	cQueryLT +=                                " AND NXG.D_E_L_E_T_ = ' ') "+CRLF

	If oParams:GetSituac() <> "1" // Se não for conferência
		If oParams:GetChkApaga() // Se apaga pré-fatuas existentes = .T. -> Usa o que tiver
			cQueryLT +=  " AND (NV4.NV4_CPREFT = '"+ Space(TamSx3('NV4_CPREFT')[1]) + "' "+CRLF
			cQueryLT +=       " OR EXISTS (SELECT NX0.R_E_C_N_O_ "+CRLF
			cQueryLT +=                       " FROM " + RetSqlName("NX0") + " NX0 "+CRLF
			cQueryLT +=                       " WHERE NX0.NX0_FILIAL = '" +xFilial("NX0") +"' "+CRLF
			cQueryLT +=                       " AND NX0.NX0_COD = NV4.NV4_CPREFT "+CRLF
			If oParams:GetChkApaMP() // Se Apaga/Substituí minutas existentes incluí as situações de minuta nos filtros
				cQueryLT +=                   " AND NX0.NX0_SITUAC IN ('2', '3', '5', '6', '7', '9', 'A', 'B') "+CRLF
			Else
				cQueryLT +=                   " AND NX0.NX0_SITUAC IN ('2', '3') "+CRLF
			EndIf
			cQueryLT +=                       " AND NX0.D_E_L_E_T_ = ' ')) "+CRLF

			If !oParams:GetChkApaMP() // Se apaga minutas existentes = .F. -> Usa só o que não tiver minuta
				cQueryLT += " AND NOT EXISTS ( SELECT NXA.NXA_COD "+ CRLF
				cQueryLT +=                   " FROM " + RetSqlName("NXA") + " NXA "+ CRLF
				cQueryLT +=                   " WHERE NXA.NXA_FILIAL = '" + xFilial("NXA") +"' "+ CRLF
				cQueryLT +=                     " AND NXA.NXA_CPREFT = NV4.NV4_CPREFT "+ CRLF
				cQueryLT +=                     " AND NXA.NXA_SITUAC = '1' "+ CRLF
				cQueryLT +=                     " AND NXA.NXA_TIPO IN ('MP','MS') "+ CRLF
				cQueryLT +=                     " AND NXA.D_E_L_E_T_ = ' '  "+ CRLF
				cQueryLT +=                 " ) "+ CRLF
			EndIf
		Else //Se apaga pré-fatuas existentes = .F. -> Usa só as pendentes
			cQueryLT +=  " AND NV4.NV4_CPREFT = '"+ Space(TamSx3('NV4_CPREFT')[1]) + "' "+CRLF
		Endif
	Else // Senão usa o que tiver
		cQueryLT +=  " AND (NV4.NV4_CPREFT = '"+ Space(TamSx3('NV4_CPREFT')[1]) + "' "+CRLF
		cQueryLT +=       " OR EXISTS (SELECT NX0.R_E_C_N_O_ "+CRLF
		cQueryLT +=                       " FROM " + RetSqlName("NX0") + " NX0 "+CRLF
		cQueryLT +=                       " WHERE NX0.NX0_FILIAL = '" +xFilial("NX0") +"' "+CRLF
		cQueryLT +=                       " AND NX0.NX0_COD = NV4.NV4_CPREFT "+CRLF
		cQueryLT +=                       " AND NX0.NX0_SITUAC IN ('2', '3') "+CRLF
		cQueryLT +=                       " AND NX0.D_E_L_E_T_ = ' ')) "+CRLF
	EndIF

	If oParams:GetFltrTH() .AND. !oParams:GetFltrTO()
		cQueryLT +=   " AND (TMP.NRA_COBRAH = '1' "+CRLF
		cQueryLT +=            " OR TMP.NT0_FIXEXC = '1' "+CRLF
		cQueryLT +=            " OR TMP.NT0_SERTAB = '1' "+CRLF
		If oParams:GetSituac() <> '1'
			cQueryLT +=        " OR TMP.NRA_NCOBRA = '1' "+CRLF
		EndIF
		cQueryLT +=        " ) "+CRLF
	Else
		If !oParams:GetFltrTH() .AND. oParams:GetFltrTO() //OUTROS TIPOS
			cQueryLT += "  AND (TMP.NRA_COBRAF = '1' "+CRLF
			cQueryLT +=           " OR TMP.NT0_FIXEXC = '1'  "+CRLF
			If oParams:GetSituac() <> '1'
				cQueryLT +=       " OR TMP.NRA_NCOBRA = '1'  "+CRLF
			EndIF
			cQueryLT +=       " ) "+CRLF
		EndIf
	EndIf

Return (cQueryLT)

//-------------------------------------------------------------------
/*/{Protheus.doc} JA201ADP(oParams, cNameTbTmp)

Rotina para filtrar as Despesas que atendam aos parâmetros na
	emissão da pré-fatura

@param cNameTbTmp, nome da tabela temporária com os contratos passiveis de emissão (GeraTmpContrato)

@author David G. Fernandes
@since 20/07/11
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function JA201ADP(oParams, cNameTbTmp)
Local cQueryDP   := ""

	cQueryDP :=     "SELECT DISTINCT '"+ Space(TamSx3('NVV_COD')[1]) +"' NVV_COD, "+CRLF
	cQueryDP +=         " TMP.NW2_COD,"+CRLF
	cQueryDP +=         " TMP.NT0_COD,"+CRLF
	cQueryDP +=         " TMP.NT0_CRELAT,"+CRLF
	cQueryDP +=         " NVE.NVE_CCLIEN,"+CRLF
	cQueryDP +=         " NVE.NVE_LCLIEN,"+CRLF
	cQueryDP +=         " NVE.NVE_NUMCAS,"+CRLF
	cQueryDP +=         " '2' TEMTS,"+CRLF
	cQueryDP +=         " '2' TEMLT,"+CRLF
	cQueryDP +=         " '1' TEMDP,"+CRLF
	cQueryDP +=         " '2' TEMFX,"+CRLF
	cQueryDP +=         " '2' TEMFA,"+CRLF
	cQueryDP +=         " '2' SEPARA "+CRLF
	cQueryDP +=     " FROM " + cNameTbTmp + " TMP "+CRLF
	cQueryDP +=          " INNER JOIN " + RetSqlName("NUT") + " NUT ON (NUT.NUT_FILIAL = '" + xFilial("NUT") + "' AND "+CRLF
	cQueryDP +=                                                       " NUT.NUT_CCONTR = TMP.NT0_COD AND "+CRLF
	cQueryDP +=                                                       " NUT.D_E_L_E_T_ = ' ') "+CRLF
	cQueryDP +=          " INNER JOIN " + RetSqlName("NVE") + " NVE ON (NVE.NVE_FILIAL = '" + xFilial("NVE") + "' AND "+CRLF
	cQueryDP +=                                                       " NVE.NVE_CCLIEN = NUT.NUT_CCLIEN AND "+CRLF
	cQueryDP +=                                                       " NVE.NVE_LCLIEN = NUT.NUT_CLOJA AND "+CRLF
	cQueryDP +=                                                       " NVE.NVE_NUMCAS = NUT.NUT_CCASO AND "+CRLF
	cQueryDP +=                                                       " NVE.NVE_ENCDES = '2' AND "+CRLF
	cQueryDP +=                                                       " NVE.D_E_L_E_T_ = ' ') "+CRLF
	cQueryDP +=     " LEFT OUTER JOIN " + RetSqlName("NVY") + " NVY ON (NVY.NVY_FILIAL = '" + xFilial("NVY") + "' AND "+CRLF
	cQueryDP +=                                                       " NVY.NVY_CCLIEN = NVE.NVE_CCLIEN AND "+CRLF
	cQueryDP +=                                                       " NVY.NVY_CLOJA  = NVE.NVE_LCLIEN AND "+CRLF
	cQueryDP +=                                                       " NVY.NVY_CCASO  = NVE.NVE_NUMCAS AND "+CRLF
	cQueryDP +=                                                       " NVY.NVY_COBRAR = '1' AND "+CRLF
	cQueryDP +=                                                       " NVY.NVY_SITUAC = '1' AND "+CRLF
	If !Empty(oParams:GetDIniD()) .AND. !Empty(oParams:GetDFinD())
		cQueryDP +=                                                   "	NVY.NVY_DATA >= '" + DtoS(oParams:GetDIniD()) +"' AND "+CRLF
		cQueryDP +=                                                   "	NVY.NVY_DATA <= '" + DtoS(oParams:GetDFinD()) +"' AND "+CRLF
	EndIf
	If !Empty(oParams:GetTipoDP())
		cQueryDP +=                                                   " NVY.NVY_CTPDSP IN (" + oParams:GetTipoDP() +") AND "+CRLF
	EndIf
	If oParams:GetSituac() == "1" // Se for conferência
		cQueryDP +=  " (NVY.NVY_CPREFT = '"+ Space(TamSx3('NVY_CPREFT')[1]) + "' "+CRLF
		cQueryDP +=       " OR EXISTS (SELECT NX0.R_E_C_N_O_ "+CRLF
		cQueryDP +=                       " FROM " + RetSqlName("NX0") + " NX0 "+CRLF
		cQueryDP +=                       " WHERE NX0.NX0_FILIAL = '" +xFilial("NX0") +"' "+CRLF
		cQueryDP +=                       " AND NX0.NX0_COD = NVY.NVY_CPREFT "+CRLF
		cQueryDP +=                       " AND NX0.NX0_SITUAC IN ('2', '3') "+CRLF
		cQueryDP +=                       " AND NX0.D_E_L_E_T_ = ' ')) AND "+CRLF
	EndIf
	cQueryDP +=                                                       " NVY.D_E_L_E_T_ = ' ') "+CRLF
	cQueryDP +=     " WHERE TMP.NT0_DESPES = '1' "+CRLF
	cQueryDP +=       " AND TMP.NT0_ENCD = '2' "+CRLF

	cQueryDP +=      " AND NOT EXISTS (SELECT NTK.R_E_C_N_O_ "+CRLF
	cQueryDP +=                              " FROM " + RetSqlName("NTK") + " NTK " +CRLF
	cQueryDP +=                              " WHERE NTK.NTK_FILIAL = '" + xFilial("NTK") + "' "+CRLF
	cQueryDP +=                                " AND NTK.NTK_CCONTR = TMP.NT0_COD "+CRLF
	cQueryDP +=                                " AND NTK.NTK_CTPDSP = NVY.NVY_CTPDSP "+CRLF
	cQueryDP +=                                " AND NTK.D_E_L_E_T_ = ' ') "+CRLF

	cQueryDP +=      " AND NOT EXISTS (SELECT NXG.R_E_C_N_O_ "+CRLF
	cQueryDP +=                              " FROM " + RetSqlName("NXG") + " NXG "+CRLF
	cQueryDP +=                              " WHERE NXG.NXG_FILIAL = '" +xFilial("NXG") +"' "+CRLF
	cQueryDP +=                                " AND NXG.NXG_CPREFT = NVY.NVY_CPREFT "+CRLF
	cQueryDP +=                                " AND NXG.NXG_CPREFT > '"+ Space(TamSx3('NXG_CPREFT')[1]) + "' "+CRLF
	cQueryDP +=                                " AND NXG.NXG_CFATUR > '"+ Space(TamSx3('NXG_CFATUR')[1]) + "' "+CRLF
	cQueryDP +=                                " AND NXG.NXG_CESCR > '"+ Space(TamSx3('NXG_CESCR')[1]) + "' "+CRLF
	cQueryDP +=                                " AND NXG.D_E_L_E_T_ = ' ') "+CRLF

	If oParams:GetSituac() <> "1" // Se não for conferência
		If oParams:GetChkApaga() // Se apaga pré-fatuas existentes = .T. -> Usa o que tiver
			cQueryDP +=  " AND (NVY.NVY_CPREFT = '"+ Space(TamSx3('NVY_CPREFT')[1]) + "' "+CRLF
			cQueryDP +=       " OR EXISTS (SELECT NX0.R_E_C_N_O_ "+CRLF
			cQueryDP +=                       " FROM " + RetSqlName("NX0") + " NX0 "+CRLF
			cQueryDP +=                       " WHERE NX0.NX0_FILIAL = '" +xFilial("NX0") +"' "+CRLF
			cQueryDP +=                       " AND NX0.NX0_COD = NVY.NVY_CPREFT "+CRLF
			If oParams:GetChkApaMP() // Se Apaga/Substituí minutas existentes incluí as situações de minuta nos filtros
				cQueryDP +=                   " AND NX0.NX0_SITUAC IN ('2', '3', '5', '6', '7', '9', 'A', 'B') "+CRLF
			Else
				cQueryDP +=                   " AND NX0.NX0_SITUAC IN ('2', '3') "+CRLF
			EndIf
			cQueryDP +=                       " AND NX0.D_E_L_E_T_ = ' ')) "+CRLF

			If !oParams:GetChkApaMP() // Se apaga minutas existentes = .F. -> Usa só o que não tiver minuta
				cQueryDP += " AND NOT EXISTS ( SELECT NXA.NXA_COD "+ CRLF
				cQueryDP +=                   " FROM " + RetSqlName("NXA") + " NXA "+ CRLF
				cQueryDP +=                   " WHERE NXA.NXA_FILIAL = '" + xFilial("NXA") +"' "+ CRLF
				cQueryDP +=                     " AND NXA.NXA_CPREFT = NVY.NVY_CPREFT "+ CRLF
				cQueryDP +=                     " AND NXA.NXA_SITUAC = '1' "+ CRLF
				cQueryDP +=                     " AND NXA.NXA_TIPO IN ('MP','MS') "+ CRLF
				cQueryDP +=                     " AND NXA.D_E_L_E_T_ = ' '  "+ CRLF
				cQueryDP +=                 " ) "+ CRLF
			EndIf
		Else //Se apaga pré-fatuas existentes = .F. -> Usa só as pendentes
			cQueryDP +=  " AND NVY.NVY_CPREFT = '"+ Space(TamSx3('NVY_CPREFT')[1]) + "' "+CRLF
		Endif
	EndIF

	If oParams:GetFltrDH() .AND. !oParams:GetFltrDO()
		cQueryDP +=   " AND  (TMP.NRA_COBRAH = '1' "+CRLF
		cQueryDP +=              " OR TMP.NT0_FIXEXC = '1' "+CRLF
		If oParams:GetSituac() <> '1'
			cQueryDP +=          " OR TMP.NRA_NCOBRA = '1' "+CRLF
		EndIF
		cQueryDP +=         " ) "+CRLF
	Else
		If !oParams:GetFltrDH() .AND. oParams:GetFltrDO() //OUTROS TIPOS
			cQueryDP += " AND (TMP.NRA_COBRAF = '1' "+CRLF
			cQueryDP +=           " OR TMP.NT0_FIXEXC = '1' "+CRLF
			If oParams:GetSituac() <> '1'
				cQueryDP +=       " OR TMP.NRA_NCOBRA = '1' "+CRLF
			EndIF
			cQueryDP +=      " ) "+CRLF
		EndIf
	EndIf

Return (cQueryDP)

//-------------------------------------------------------------------
/*/{Protheus.doc} JA201AFX(oParams, cNameTbTmp)

Rotina para filtrar as Parcelas Fixas que atendam aos parâmetros na
	emissão da pré-fatura

@param cNameTbTmp, nome da tabela temporária com os contratos passiveis de emissão (GeraTmpContrato)

@author David G. Fernandes
@since 20/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA201AFX(oParams, cNameTbTmp)
Local cQueryFX := ""

	cQueryFX :=     "SELECT '"+ Space(TamSx3('NVV_COD')[1]) +"' NVV_COD, "+CRLF
	cQueryFX +=        " TMP.NW2_COD,"+CRLF
	cQueryFX +=        " TMP.NT0_COD,"+CRLF
	cQueryFX +=        " TMP.NT0_CRELAT,"+CRLF
	cQueryFX +=        " TMP.NT0_CCLIEN as NVE_CCLIEN,"+CRLF
	cQueryFX +=        " TMP.NT0_CLOJA as NVE_LCLIEN,"+CRLF
	cQueryFX +=        " '"+ Space(TamSx3('NVE_NUMCAS')[1]) +"' NVE_NUMCAS,"+CRLF
	cQueryFX +=        " '2' TEMTS,"+CRLF
	cQueryFX +=        " '2' TEMLT,"+CRLF
	cQueryFX +=        " '2' TEMDP,"+CRLF
	cQueryFX +=        " '1' TEMFX,"+CRLF
	cQueryFX +=        " '2' TEMFA,"+CRLF
	cQueryFX +=        " CASE WHEN NTH.NTH_VISIV = '1' THEN "+CRLF
	cQueryFX +=             " (CASE WHEN TMP.NT0_FIXEXC = '2' AND TMP.NRA_COBRAH = '1' "+CRLF
	cQueryFX +=                   " THEN '1' ELSE '2' END) "+CRLF
	cQueryFX +=        " ELSE "+ (Iif(oParams:GetFltrHO(), "'2'", "'1'")) +" END SEPARA "+CRLF
	cQueryFX +=     " FROM " + cNameTbTmp + " TMP "+CRLF
	cQueryFX +=     " INNER JOIN " + RetSqlName("NTH") + " NTH ON (NTH.NTH_FILIAL = '" + xFilial("NTH") +"' AND "+CRLF
	cQueryFX +=                                                    " NTH.NTH_CTPHON = TMP.NRA_COD AND "+CRLF
	cQueryFX +=                                                    " NTH.NTH_CAMPO = 'NT0_TPCEXC' AND "+CRLF
	cQueryFX +=                                                    " NTH.D_E_L_E_T_ = ' ') "+CRLF
	cQueryFX +=     " INNER JOIN " + RetSqlName("NTH") + " NTH1 ON (NTH1.NTH_FILIAL = '" + xFilial("NTH") +"' AND "+CRLF
	cQueryFX +=                                                    " NTH1.NTH_CTPHON = TMP.NRA_COD AND "+CRLF
	cQueryFX +=                                                    " NTH1.NTH_CAMPO = 'NT0_FXABM' AND "+CRLF
	cQueryFX +=                                                    " NTH1.D_E_L_E_T_ = ' '), "+CRLF
	cQueryFX +=          " " + RetSqlName("NT1") + " NT1 "+CRLF
	cQueryFX +=     " WHERE NT1.NT1_FILIAL = '" + xFilial("NT1") +"'  "+CRLF
	cQueryFX +=       " AND TMP.NT0_ENCH = '2' "+CRLF
	cQueryFX +=       " AND TMP.NT0_COD = NT1.NT1_CCONTR  "+CRLF
	cQueryFX +=       " AND NT1.NT1_SITUAC = '1'  "+CRLF

	If oParams:GetSituac() <> '1'
		cQueryFX +=   " AND TMP.NRA_NCOBRA = '2' " + CRLF
		If oParams:GetFltrHO()
			cQueryFX += " AND TMP.NRA_COBRAF = '1' "+CRLF
		EndIf
	Else
		cQueryFX += " AND TMP.NRA_COBRAF = '1' " + CRLF
		If !oParams:GetFltrHO()
			cQueryFX += " AND TMP.NT0_FIXEXC = '1' " + CRLF
		EndIf
	EndIf

	/*Bloco criado para exibir na fila apenas as parcelas cujo contrato possui casos válidos.*/
	cQueryFX +=       " AND EXISTS ( SELECT NVE.R_E_C_N_O_ FROM " + RetSqlName("NVE") + " NVE, " + CRLF
	cQueryFX +=                                               " " + RetSqlName("NUT") + " NUT "+ CRLF

	cQueryFX +=                                   " WHERE NVE.NVE_FILIAL = '"+ xFilial("NVE") +"' AND "+ CRLF
	cQueryFX +=                                   " NUT.NUT_FILIAL = '"+ xFilial("NUT") +"' AND "+ CRLF
	cQueryFX +=                                   " NVE.NVE_CCLIEN = NUT.NUT_CCLIEN AND "+ CRLF
	cQueryFX +=                                   " NVE.NVE_LCLIEN = NUT.NUT_CLOJA AND "+ CRLF
	cQueryFX +=                                   " NVE.NVE_ENCHON = '2' AND "+ CRLF
	cQueryFX +=                                   " NVE.NVE_NUMCAS = NUT.NUT_CCASO AND "+ CRLF
	cQueryFX +=                                   " NVE.D_E_L_E_T_ = ' ' AND "+ CRLF
	cQueryFX +=                                   " NUT.NUT_CCONTR = TMP.NT0_COD AND "+ CRLF
	cQueryFX +=                                   " NUT.D_E_L_E_T_ = ' ' AND "+ CRLF

  //Se não for Faixa - Qtdade de Casos - verifica regra para considerar apenas casos abertos
	cQueryFX +=                                 " ( CASE WHEN NTH1.NTH_VISIV = '2' THEN "+CRLF
	cQueryFX +=                                           "(CASE WHEN NVE.NVE_SITUAC = '1' THEN (CASE WHEN NVE.NVE_DTENTR <= NT1.NT1_DATAFI THEN '1' ELSE '2' END) ELSE "+CRLF
	cQueryFX +=                                               "(CASE WHEN NVE.NVE_DTENCE >= NT1.NT1_DATAIN AND NVE.NVE_DTENTR <= NT1.NT1_DATAFI THEN '1' ELSE '2' END) "+CRLF
	cQueryFX +=                                           " END) "+CRLF
	cQueryFX +=                                   " ELSE "+CRLF
	//Se for Faixa - Qtdade de Casos - verifica o conteúdo dos campos NT0_FXABM e NT0_FXENCM além da situação do caso
	cQueryFX +=                                      " (CASE WHEN NTH1.NTH_VISIV = '1' THEN "+CRLF
	cQueryFX +=                                             " (CASE WHEN NVE.NVE_SITUAC = '1' THEN (CASE WHEN TMP.NT0_FXABM = '1' THEN (CASE WHEN NVE.NVE_DTENTR <= NT1.NT1_DATAFI THEN '1' ELSE '2' END) "+CRLF
	cQueryFX +=                                              " ELSE "+CRLF
	cQueryFX +=                                             " (CASE WHEN NVE.NVE_DTENTR < NT1.NT1_DATAIN THEN '1' ELSE '2' END) "+CRLF
	cQueryFX +=                                              " END) " +CRLF
	cQueryFX +=                                       " ELSE (CASE WHEN TMP.NT0_FXABM = '1' THEN (CASE WHEN TMP.NT0_FXENCM = '1' THEN (CASE WHEN NVE.NVE_DTENTR <= NT1.NT1_DATAFI AND NVE.NVE_DTENCE >= NT1.NT1_DATAIN THEN '1' ELSE '2' END) "+CRLF
	cQueryFX +=                                             " ELSE (CASE WHEN NVE.NVE_DTENTR <= NT1.NT1_DATAFI AND NVE.NVE_DTENCE >= NT1.NT1_DATAIN THEN '1' ELSE '2' END) "+CRLF
	cQueryFX +=                                              " END) "+CRLF
	cQueryFX +=                                              " ELSE (CASE WHEN TMP.NT0_FXENCM = '1' THEN (CASE WHEN NVE.NVE_DTENTR < NT1.NT1_DATAIN AND NVE.NVE_DTENCE >= NT1.NT1_DATAIN THEN '1' ELSE '2' END) "+CRLF
	cQueryFX +=                                                    " ELSE (CASE WHEN NVE.NVE_DTENTR < NT1.NT1_DATAIN AND NVE.NVE_DTENCE > NT1.NT1_DATAFI THEN '1' ELSE '2' END) " +CRLF
	cQueryFX +=                                               " END) "+CRLF
	cQueryFX +=                                              " END) "+CRLF
	cQueryFX +=                                            " END) "+CRLF
	cQueryFX +=                                          " END) "+CRLF
	cQueryFX +=                                   " END ) <> '2' "+CRLF
	cQueryFX +=                                 " ) "+CRLF

	If !Empty(oParams:GetDIniH()) .AND. !Empty(oParams:GetDFinH())
		cQueryFX += " AND NT1.NT1_DATAFI >= '" + DtoS(oParams:GetDIniH()) +"' "+CRLF
		cQueryFX += " AND NT1.NT1_DATAFI <= '" + DtoS(oParams:GetDFinH()) +"' "+CRLF
	EndIf

	If oParams:GetSituac() <> "1" // Se não for conferência
		If oParams:GetChkApaga() // Se apaga pré-fatuas existentes = .T. -> Usa o que tiver
			cQueryFX += " AND ( EXISTS ( SELECT NX0A.R_E_C_N_O_ "+CRLF
			cQueryFX +=                 " FROM " + RetSqlName("NX0") + " NX0A "+CRLF
			cQueryFX +=                 " WHERE NX0A.NX0_FILIAL = '" + xFilial("NX0") +"' "+CRLF
			If oParams:GetChkApaMP() // Se Apaga/Substituí minutas existentes incluí as situações de minuta nos filtros
				cQueryFX +=               " AND NX0A.NX0_SITUAC IN ('2', '3', '5', '6', '7', '9', 'A', 'B') "+CRLF
			Else
				cQueryFX +=               " AND NX0A.NX0_SITUAC IN ('2', '3') "+CRLF
			EndIf
			cQueryFX +=                   " AND NX0A.D_E_L_E_T_ = ' ' "+CRLF
			cQueryFX +=                   " AND NX0A.NX0_COD = NT1.NT1_CPREFT "+CRLF
			cQueryFX +=               " ) "+CRLF
			cQueryFX +=       " OR NT1.NT1_CPREFT = '"+ Space(TamSx3('NT1_CPREFT')[1]) + "' "+CRLF
			cQueryFX +=      " ) "+CRLF
			If !oParams:GetChkApaMP() // Se apaga minutas existentes = .F. -> Usa só o que não tiver minuta
				cQueryFX += " AND NOT EXISTS ( SELECT NXA.NXA_COD "+ CRLF
				cQueryFX +=                   " FROM " + RetSqlName("NXA") + " NXA "+ CRLF
				cQueryFX +=                   " WHERE NXA.NXA_FILIAL = '" + xFilial("NXA") +"' "+ CRLF
				cQueryFX +=                     " AND NXA.NXA_CPREFT = NT1.NT1_CPREFT "+ CRLF
				cQueryFX +=                     " AND NXA.NXA_SITUAC = '1' "+ CRLF
				cQueryFX +=                     " AND NXA.NXA_TIPO IN ('MP','MS') "+ CRLF
				cQueryFX +=                     " AND NXA.D_E_L_E_T_ = ' '  "+ CRLF
				cQueryFX +=                 " ) "+ CRLF
			EndIf
		Else //Se apaga pré-fatuas existentes = .F. -> Usa só as pendentes
			cQueryFX +=  " AND NT1.NT1_CPREFT = '"+ Space(TamSx3('NT1_CPREFT')[1]) + "' "+CRLF
		Endif
	Else // Senão usa o que tiver
		cQueryFX += " AND ( EXISTS ( SELECT NX0A.R_E_C_N_O_ "+CRLF
		cQueryFX +=                 " FROM " + RetSqlName("NX0") + " NX0A "+CRLF
		cQueryFX +=                 " WHERE NX0A.NX0_FILIAL = '" + xFilial("NX0") +"' "+CRLF
		cQueryFX +=                   " AND NX0A.NX0_SITUAC IN ('2', '3', '5', '6', '7', '9', 'A', 'B') "+CRLF
		cQueryFX +=                   " AND NX0A.D_E_L_E_T_ = ' ' "+CRLF
		cQueryFX +=                   " AND NX0A.NX0_COD = NT1.NT1_CPREFT "+CRLF
		cQueryFX +=               " ) "+CRLF
		cQueryFX +=       " OR NT1.NT1_CPREFT = '"+ Space(TamSx3('NT1_CPREFT')[1]) + "' "+CRLF
		cQueryFX +=      " ) "+CRLF
	EndIF
	cQueryFX +=     " AND NOT EXISTS ( SELECT NXA.NXA_COD "+ CRLF
	cQueryFX +=                       " FROM " + RetSqlName("NXA") + " NXA "+ CRLF
	cQueryFX +=                       " WHERE NXA.NXA_FILIAL = '" + xFilial("NXA") +"' "+ CRLF
	cQueryFX +=                         " AND NXA.NXA_CFIXO  = NT1.NT1_SEQUEN "+ CRLF
	cQueryFX +=                         " AND NXA.NXA_SITUAC = '1' "+ CRLF
	cQueryFX +=                         " AND NXA.NXA_TIPO = 'FT' "+ CRLF
	cQueryFX +=                         " AND NXA.D_E_L_E_T_ = ' ' "+ CRLF
	cQueryFX +=                     " ) "+ CRLF
	cQueryFX +=     " AND NOT EXISTS ( SELECT NXG.NXG_CPREFT  "+CRLF
	cQueryFX +=                       " FROM " + RetSqlName("NXG") + " NXG  "+CRLF
	cQueryFX +=                       " WHERE NXG.NXG_FILIAL = '" + xFilial("NXG") +"' "+CRLF
	cQueryFX +=                         " AND NXG.NXG_CPREFT = NT1.NT1_CPREFT "+CRLF
	cQueryFX +=                         " AND NXG.NXG_CPREFT > '"+ Space(TamSx3('NXG_CPREFT')[1]) + "' "+CRLF
	cQueryFX +=                         " AND NXG.NXG_CFATUR > '"+ Space(TamSx3('NXG_CFATUR')[1]) + "' "+CRLF
	cQueryFX +=                         " AND NXG.NXG_CESCR > '"+ Space(TamSx3('NXG_CESCR')[1]) + "' "+CRLF
	cQueryFX +=                         " AND NXG.D_E_L_E_T_ = ' ' "+CRLF
	cQueryFX +=                     " ) "+CRLF
	cQueryFX +=     " AND NTH.D_E_L_E_T_ = ' ' "+CRLF
	cQueryFX +=     " AND NT1.D_E_L_E_T_ = ' ' "+CRLF

Return (cQueryFX)

//-------------------------------------------------------------------
/*/{Protheus.doc} JA201AFA(oParams)

Rotina para filtrar as Faturas Adicionais que atendam aos parâmetros na
	emissão da pré-fatura

@author David G. Fernandes
@since 20/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA201AFA(oParams)
Local cQueryFA := ""

cQueryFA := "SELECT NVV.NVV_COD,"+CRLF
cQueryFA +=       " '"+ Space(TamSx3('NW2_COD')[1]) +"' NW2_COD,"+CRLF
cQueryFA +=       " NT0.NT0_COD,"+CRLF
cQueryFA +=       " NT0.NT0_CRELAT,"+CRLF
cQueryFA +=       " NVW.NVW_CCLIEN NVE_CCLIEN,"+CRLF
cQueryFA +=       " NVW.NVW_CLOJA NVE_LCLIEN,"+CRLF
cQueryFA +=       " NVW.NVW_CCASO NVE_NUMCAS,"+CRLF
cQueryFA +=       " CASE WHEN NVW.NVW_VALORH > 0 THEN '1' ELSE '2' END TEMTS, "+CRLF
cQueryFA +=       " CASE WHEN NVW.NVW_VALORT > 0 THEN '1' ELSE '2' END TEMLT, "+CRLF
cQueryFA +=       " CASE WHEN NVW.NVW_VALORD > 0 THEN '1' ELSE "+CRLF
cQueryFA +=       " (CASE WHEN NVV.NVV_TRADSP = '1' AND (SELECT COUNT(NVY.R_E_C_N_O_) "+CRLF //Verifica se existe despesa para emitir no caso da FA
cQueryFA +=                      " FROM " + RetSqlName("NVY") + " NVY, "+CRLF
cQueryFA +=                         " " + RetSqlName("NRH") + " NRH "+CRLF
cQueryFA +=                     " WHERE NVY.NVY_FILIAL = '" + xFilial("NVY") +"' "+CRLF
cQueryFA +=                       " AND NRH.NRH_FILIAL = '" + xFilial("NRH") +"' "+CRLF
cQueryFA +=                       " AND NVY.NVY_CTPDSP = NRH.NRH_COD "+CRLF
cQueryFA +=                       " AND NRH.NRH_COBRAR = '1' "+CRLF
cQueryFA +=                       " AND NVY.NVY_CCLIEN = NVW.NVW_CCLIEN "+CRLF
cQueryFA +=                       " AND NVY.NVY_CLOJA = NVW.NVW_CLOJA "+CRLF
cQueryFA +=                       " AND NVY.NVY_CCASO = NVW.NVW_CCASO "+CRLF
cQueryFA +=                       " AND NVY.NVY_COBRAR = '1' "+CRLF
cQueryFA +=                       " AND NVY.NVY_SITUAC = '1' "+CRLF
If !Empty(oParams:GetTipoDP())
	cQueryFA +=                   " AND NVY.NVY_CTPDSP IN (" + oParams:GetTipoDP() +") "+CRLF
EndIf
cQueryFA +=                       " AND NVY.NVY_DATA >= NVV.NVV_DTINID "+CRLF //Perido da despesa na FA
cQueryFA +=                       " AND NVY.NVY_DATA <= NVV.NVV_DTFIMD "+CRLF
cQueryFA +=                       " AND NOT EXISTS (SELECT NTK.R_E_C_N_O_ "+CRLF
cQueryFA +=                                         " FROM " + RetSqlName("NTK") + " NTK "+CRLF
cQueryFA +=                                         " WHERE NTK.NTK_FILIAL = '" + xFilial("NTK") +"' "+CRLF
cQueryFA +=                                         " AND NTK.NTK_CCONTR = NT0.NT0_COD "+CRLF
cQueryFA +=                                         " AND NTK.NTK_CTPDSP = NVY.NVY_CTPDSP "+CRLF
cQueryFA +=                                         " AND NTK.D_E_L_E_T_ = ' ') "+CRLF

If oParams:GetSituac() <> "1" // Se não for conferência
	If oParams:GetChkApaga() // Se apaga pré-fatuas existentes = .T. -> Usa o que tiver
		cQueryFA +=                " AND (NVY.NVY_CPREFT = '"+ Space(TamSx3('NVY_CPREFT')[1]) + "' "+CRLF
		cQueryFA +=                 " OR EXISTS (SELECT NX0.R_E_C_N_O_ "+CRLF
		cQueryFA +=                              " FROM " + RetSqlName("NX0") + " NX0 "+CRLF
		cQueryFA +=                              " WHERE NX0.NX0_FILIAL = '" +xFilial("NX0") +"' "+CRLF
		cQueryFA +=                              " AND NX0.NX0_COD = NVY.NVY_CPREFT "+CRLF
		cQueryFA +=                              " AND NX0.NX0_CFTADC = NVV.NVV_COD "+CRLF //Só considera as despesas se forem de uma emissão de FA anterior que possa ser apagada antes da emissao
		If oParams:GetChkApaMP() // Se Apaga/Substituí minutas existentes incluí as situações de minuta nos filtros
			cQueryFA +=                          " AND NX0.NX0_SITUAC IN ('2', '3', '5', '6', '7', '9', 'A', 'B') "+CRLF
		Else
			cQueryFA +=                          " AND NX0.NX0_SITUAC IN ('2', '3') "+CRLF
		EndIf
		cQueryFA +=                             " AND NX0.D_E_L_E_T_ = ' ')) "+CRLF

		If !oParams:GetChkApaMP() // Se apaga minutas existentes = .F. -> Usa só o que não tiver minuta
			cQueryFA +=             " AND NOT EXISTS (SELECT NXA.NXA_COD "+ CRLF
			cQueryFA +=                               " FROM " + RetSqlName("NXA") + " NXA "+ CRLF
			cQueryFA +=                               " WHERE NXA.NXA_FILIAL = '" + xFilial("NXA") +"' "+ CRLF
			cQueryFA +=                               " AND NXA.NXA_CPREFT = NVY.NVY_CPREFT "+ CRLF
			cQueryFA +=                               " AND NXA.NXA_SITUAC = '1' "+ CRLF
			cQueryFA +=                               " AND NXA.NXA_TIPO IN ('MP','MS') "+ CRLF
			cQueryFA +=                               " AND NXA.D_E_L_E_T_ = ' '  "+ CRLF
			cQueryFA +=                             " ) "+ CRLF
		EndIf
	Else //Se apaga pré-fatuas existentes = .F. -> Usa só as pendentes
		cQueryFA +=                " AND NVY.NVY_CPREFT = '"+ Space(TamSx3('NVY_CPREFT')[1]) + "' "+CRLF
	EndIf
Else // Senão usa o que tiver
	cQueryFA +=                    " AND (NVY.NVY_CPREFT = '"+ Space(TamSx3('NVY_CPREFT')[1]) + "' "+CRLF
	cQueryFA +=                     " OR EXISTS (SELECT NX0.R_E_C_N_O_ "+CRLF
	cQueryFA +=                                  " FROM " + RetSqlName("NX0") + " NX0 "+CRLF
	cQueryFA +=                                 " WHERE NX0.NX0_FILIAL = '" +xFilial("NX0") +"' "+CRLF
	cQueryFA +=                                   " AND NX0.NX0_COD = NVY.NVY_CPREFT "+CRLF
	cQueryFA +=                                   " AND NX0.NX0_SITUAC IN ('2', '3', '5', '6', '7', '9', 'A', 'B') "+CRLF
	cQueryFA +=                                   " AND NX0.D_E_L_E_T_ = ' ')) "+CRLF
EndIf
cQueryFA +=                       " AND NVY.D_E_L_E_T_ = ' ' "+CRLF
cQueryFA +=                       " AND NRH.D_E_L_E_T_ = ' ' "+CRLF
cQueryFA +=                       ") > 0 THEN '1' ELSE '2' END) "+CRLF

cQueryFA +=    " END TEMDP, "+CRLF
cQueryFA +=       " '2' TEMFX,"+CRLF
cQueryFA +=       " '1' TEMFA,"+CRLF
cQueryFA +=       " '2' SEPARA "+CRLF
cQueryFA +=     " FROM " + RetSqlName("NT0") + " NT0, "+CRLF
cQueryFA +=          " " + RetSqlName("NVV") + " NVV, "+CRLF
cQueryFA +=          " " + RetSqlName("NVW") + " NVW "+CRLF

/*Bloco de verificação da situação dos sócios conforme filtro na emissão*/
If !Empty(oParams:GetSitSoc())
	cQueryFA +=      " INNER JOIN " + RetSqlName("RD0") + " RD0 ON (RD0.RD0_FILIAL = '" + xFilial("RD0") + "' AND "+CRLF
	cQueryFA +=                                                   " RD0.RD0_CODIGO = NVV.NVV_CPART1 AND "+CRLF
	cQueryFA +=                                                   " RD0.RD0_MSBLQL = '"+ oParams:GetSitSoc() +"' AND "+CRLF
	cQueryFA +=                                                   " RD0.D_E_L_E_T_ = ' ' ) "+CRLF
EndIf
cQueryFA +=     " WHERE NVV.NVV_FILIAL = '" + xFilial("NVV") +"' "+CRLF
cQueryFA +=       " AND NT0.NT0_FILIAL = '" + xFilial("NT0") +"' "+CRLF
cQueryFA +=       " AND NVW.NVW_FILIAL = '" + xFilial("NVW") +"' "+CRLF
cQueryFA +=       " AND NVV.NVV_CCONTR = NT0.NT0_COD "+CRLF
cQueryFA +=       " AND NVV.NVV_COD = NVW.NVW_CODFAD "+CRLF
cQueryFA +=       " AND NVV.NVV_SITUAC = '1' "+CRLF
If  !Empty(oParams:GetContrato())
	/*	If oParams:GetTDContr()
	cQueryFA+= " AND ( NVV.NVV_CCONTR IN ("+  oParams:GetContrato() +") "+CRLF
	cQueryFA+= " OR NVV.NVV_CCONTR IN"
	cQueryFA+=            " ( SELECT NW3B.NW3_CCONTR "+CRLF
	cQueryFA+=                 " FROM " + RetSqlName("NW3") + " NW3B "+CRLF
	cQueryFA+=                 " WHERE NW3B.NW3_FILIAL = '" + xFilial("NW3") +"' "+CRLF
	cQueryFA+=                   " AND NW3B.NW3_CJCONT  IN (SELECT NW3.NW3_CJCONT FROM " + RetSqlName("NW3") +" NW3"+CRLF
	cQueryFA+=                                            " WHERE NW3.NW3_FILIAL = '" + xFilial("NW3") +"'"+CRLF
	cQueryFA+=                                            " AND NW3.NW3_CCONTR IN ("+oParams:GetContrato()+")"+CRLF
	cQueryFA+=                                            " AND NW3.D_E_L_E_T_ = ' ' )"+CRLF
	cQueryFA+=                   " AND NW3B.D_E_L_E_T_ = ' ' "+CRLF
	cQueryFA+=             ") "+CRLF
	cQueryFA+=       ") "+CRLF
Else */ // Inicio da implementação de emissão de FA em junção (Especificar as regras em uma novas Issue)
	cQueryFA+= " AND NVV.NVV_CCONTR IN ("+  oParams:GetContrato() +")  "+CRLF
	//		EndIf
Else
	cQueryFA +=   " AND NVV.NVV_CCONTR > '"+ Space(TamSx3('NVV_CCONTR')[1]) +"' "+CRLF
EndIf

If !Empty(oParams:GetCliente()) .AND. !Empty(oParams:GetLoja()) .AND. Empty(oParams:GetCasos())
	cQueryFA +=   " AND NVV.NVV_CCLIEN = '"+ oParams:GetCliente() +"' "+CRLF // SE O PARÂMETRO POR POR CLIENTE, EXIGE CLIENTE /LOJA
	cQueryFA +=   " AND NVV.NVV_CLOJA = '"+ oParams:GetLoja() +"' "+CRLF
EndIf

If !Empty(oParams:GetExceto())
	cQueryFA +=   " AND NVV.NVV_CCLIEN NOT IN ("+ oParams:GetExceto() +") "+CRLF
EndIf

If !Empty(oParams:GetGrpCli())
	cQueryFA +=   " AND EXISTS ( SELECT SA1a.R_E_C_N_O_ "+CRLF
	cQueryFA +=                 " FROM " + RetSqlName("SA1") + " SA1a "+CRLF
	cQueryFA +=                 " WHERE SA1a.A1_FILIAL = '" + xFilial("SA1") +"' "+CRLF
	cQueryFA +=                   " AND SA1a.A1_GRPVEN = '" + oParams:GetGrpCli() +"' "+CRLF
	cQueryFA +=                   " AND SA1a.D_E_L_E_T_ = ' ' "+CRLF
	cQueryFA +=                   " AND SA1a.A1_COD = NVV.NVV_CCLIEN "+CRLF
	cQueryFA +=                   " AND SA1a.A1_LOJA = NVV.NVV_CLOJA "+CRLF
	cQueryFA +=               " ) "+CRLF
EndIf

If  !Empty(oParams:GetCasos())
	cQueryFA +=   " AND EXISTS ( SELECT NVWa.R_E_C_N_O_ "+CRLF
	cQueryFA +=                 " FROM " + RetSqlName("NVW") + " NVWa "+CRLF
	cQueryFA +=                 " WHERE NVWa.NVW_FILIAL = '" + xFilial("NVW") +"' "+CRLF
	If !Empty(oParams:GetCliente())
		cQueryFA +=               " AND NVWa.NVW_CCLIEN = '"+ oParams:GetCliente() +"' "+CRLF
	EndIf
	If !Empty(oParams:GetLoja())
		cQueryFA +=               " AND NVWa.NVW_CLOJA = '"+ oParams:GetLoja() +"' "+CRLF
	EndIf
	cQueryFA +=                   " AND NVWa.NVW_CCASO IN ("+ oParams:GetCasos() +") "+CRLF
	cQueryFA +=                   " AND NVWa.D_E_L_E_T_ = ' ' "+CRLF
	cQueryFA +=                   " AND NVWa.NVW_CODFAD = NVV.NVV_COD "+CRLF
	cQueryFA +=               " ) "+CRLF
	cQueryFA +=   " AND NVV.D_E_L_E_T_ = ' ' "+CRLF
EndIf

If !Empty(oParams:GetDIniFA()) .AND. !Empty(oParams:GetDFinFA())
	cQueryFA +=   " AND NVV.NVV_DTBASE BETWEEN '" + DtoS(oParams:GetDIniFA()) + "' AND '" + DtoS(oParams:GetDFinFA()) +"' "+CRLF
EndIf

If !Empty(oParams:GetSocio())
	cQueryFA +=   " AND NVV.NVV_CPART1 = '"+  oParams:GetSocio() +"' "+CRLF
EndiF

If !Empty(oParams:GetExcSoc())
	cQueryFA +=   " AND NVV.NVV_CPART1 NOT IN ("+ oParams:GetExcSoc() +") "+CRLF
EndIf

If !Empty(oParams:GetMoeda())
	cQueryFA +=   " AND NVV.NVV_CMOE3 = '"+  oParams:GetMoeda() +"' "+CRLF
EndiF

If !Empty(oParams:GetEscrit())
	cQueryFA +=   " AND NVV.NVV_CESCR = '"+oParams:GetEscrit()+"' "+CRLF
EndIf

If oParams:GetSituac() <> "1" // Se não for conferência
	If oParams:GetChkApaga() // Se apaga pré-fatuas existentes = .T. -> Usa o que tiver
		cQueryFA +=   " AND ( EXISTS ( SELECT NX0a.R_E_C_N_O_ "+CRLF
		cQueryFA +=                   " FROM " + RetSqlName("NX0") + " NX0a "+CRLF
		cQueryFA +=                   " WHERE NX0a.NX0_FILIAL = '" + xFilial("NX0") +"' "+CRLF
		If oParams:GetChkApaMP() // Se Apaga/Substituí minutas existentes incluí as situações de minuta nos filtros
			cQueryFA +=               " AND NX0a.NX0_SITUAC IN ('2', '3', '5', '6', '7', '9', 'A', 'B') "+CRLF
		Else
			cQueryFA +=               " AND NX0a.NX0_SITUAC IN ('2', '3') "+CRLF
		EndIf
		cQueryFA +=                     " AND NX0a.D_E_L_E_T_ = ' ' "+CRLF
		cQueryFA +=                     " AND NX0a.NX0_COD = NVV.NVV_CPREFT "+CRLF
		cQueryFA +=                 " ) "+CRLF
		cQueryFA +=         " OR NVV.NVV_CPREFT = '"+ Space(TamSx3('NVV_CPREFT')[1]) + "' "+CRLF
		cQueryFA +=        " ) "+CRLF
		If !oParams:GetChkApaMP() // Se apaga minutas existentes = .F. -> Usa só o que não tiver minuta
			cQueryFA += " AND NOT EXISTS ( SELECT NXA.NXA_COD "+ CRLF
			cQueryFA +=                   " FROM " + RetSqlName("NXA") + " NXA "+ CRLF
			cQueryFA +=                   " WHERE NXA.NXA_FILIAL = '" + xFilial("NXA") +"' "+ CRLF
			cQueryFA +=                     " AND NXA.NXA_CPREFT = NVV.NVV_CPREFT "+ CRLF
			cQueryFA +=                     " AND NXA.NXA_SITUAC = '1' "+ CRLF
			cQueryFA +=                     " AND NXA.NXA_TIPO IN ('MP','MS') "+ CRLF
			cQueryFA +=                     " AND NXA.D_E_L_E_T_ = ' '  "+ CRLF
			cQueryFA +=                 " ) "+ CRLF
		EndIf
	Else //Se apaga pré-fatuas existentes = .F. -> Usa só as pendentes
		cQueryFA +=  " AND NVV.NVV_CPREFT = '"+ Space(TamSx3('NVV_CPREFT')[1]) + "' "+CRLF
	Endif
Else // Senão usa o que tiver
	cQueryFA +=   " AND ( EXISTS ( SELECT NX0a.R_E_C_N_O_ "+CRLF
	cQueryFA +=                   " FROM " + RetSqlName("NX0") + " NX0a "+CRLF
	cQueryFA +=                   " WHERE NX0a.NX0_FILIAL = '" + xFilial("NX0") +"' "+CRLF
	cQueryFA +=                     " AND NX0a.NX0_SITUAC IN ('2', '3', '5', '6', '7', '9', 'A', 'B') "+CRLF
	cQueryFA +=                     " AND NX0a.D_E_L_E_T_ = ' ' "+CRLF
	cQueryFA +=                     " AND NX0a.NX0_COD = NVV.NVV_CPREFT "+CRLF
	cQueryFA +=                 " ) "+CRLF
	cQueryFA +=         " OR NVV.NVV_CPREFT = '"+ Space(TamSx3('NVV_CPREFT')[1]) + "' "+CRLF
	cQueryFA +=        " ) "+CRLF
EndIF

cQueryFA +=       " AND NOT EXISTS ( SELECT NXG.R_E_C_N_O_ "+CRLF
cQueryFA +=                         " FROM " + RetSqlName("NXG") + " NXG "+CRLF
cQueryFA +=                         " WHERE NXG.NXG_FILIAL = '" + xFilial("NXG") +"' "+CRLF
cQueryFA +=                           " AND NXG.NXG_CPREFT = NVV.NVV_CPREFT "+CRLF
cQueryFA +=                           " AND NXG.NXG_CPREFT > '"+ Space(TamSx3('NXG_CPREFT')[1]) + "' "+CRLF
cQueryFA +=                           " AND NXG.NXG_CFATUR > '"+ Space(TamSx3('NXG_CFATUR')[1]) + "' "+CRLF
cQueryFA +=                           " AND NXG.NXG_CESCR > '"+ Space(TamSx3('NXG_CESCR')[1]) + "' "+CRLF
cQueryFA +=                           " AND NXG.D_E_L_E_T_ = ' ' "+CRLF
cQueryFA +=                       " ) "+CRLF
cQueryFA +=       " AND NVV.D_E_L_E_T_ = ' ' "+CRLF
cQueryFA +=       " AND NT0.D_E_L_E_T_ = ' ' "+CRLF

Return (cQueryFA)

//-------------------------------------------------------------------
/*/{Protheus.doc} GetQryTmpCtr()
Gera a query para tabela temporária com os contratos passíveis de emissão

Return cQueryCT, Query para tabela temporária com os contratos passíveis de emissão

@author Bruno Ritter
@since 12/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetQryTmpCtr() Class TJPREFATPARAM
Local cQueryCT   := ""
Local cMvCaso    := GETMV("MV_JCASO1",,'1')  //1 – Por Cliente; 2 – Independente de cliente
Local cContratos := Self:GetContrato()

	cQueryCT := "SELECT "+CRLF
	cQueryCT +=       " NT0.NT0_COD, "+CRLF
	cQueryCT +=       " NT0.NT0_CRELAT, "+CRLF
	cQueryCT +=       " NT0.NT0_CTPHON, "+CRLF
	cQueryCT +=       " NT0.NT0_DESPES, "+CRLF
	cQueryCT +=       " NT0.NT0_SERTAB, "+CRLF
	cQueryCT +=       " NT0.NT0_ENCD, "+CRLF
	cQueryCT +=       " NT0.NT0_ENCH, "+CRLF
	cQueryCT +=       " NT0.NT0_ENCT, "+CRLF
	cQueryCT +=       " NT0.NT0_CCLIEN, "+CRLF
	cQueryCT +=       " NT0.NT0_CLOJA, "+CRLF
	cQueryCT +=       " NT0.NT0_CESCR, "+CRLF
	cQueryCT +=       " NT0.NT0_CPART1, "+CRLF
	cQueryCT +=       " NT0.NT0_CMOE, "+CRLF
	cQueryCT +=       " NT0.NT0_FIXEXC, "+CRLF
	cQueryCT +=       " NT0.NT0_FXABM, "+CRLF
	cQueryCT +=       " NT0.NT0_FXENCM, "+CRLF
	cQueryCT +=       " NRA.NRA_COD, "+CRLF
	cQueryCT +=       " NRA.NRA_NCOBRA, "+CRLF
	cQueryCT +=       " NRA.NRA_COBRAH, "+CRLF
	cQueryCT +=       " NRA.NRA_COBRAF, "+CRLF
	cQueryCT +=       " CASE WHEN NW2.NW2_COD IS NULL THEN '"+ Space(TamSx3('NW2_COD')[1]) +"' ELSE NW2.NW2_COD END NW2_COD"+CRLF
	cQueryCT += " FROM " + RetSqlName("NT0") + " NT0 "+CRLF
	cQueryCT +=     " INNER JOIN " + RetSqlName("NRA") + " NRA ON (NRA.NRA_FILIAL = '" + xFilial("NRA") + "' AND "+CRLF
	cQueryCT +=                                                  " NRA.NRA_COD = NT0.NT0_CTPHON AND "+CRLF
	cQueryCT +=                                                  " NRA.D_E_L_E_T_ = ' ') "+CRLF
	cQueryCT +=     " LEFT OUTER JOIN " + RetSqlName("NW3") + " NW3 ON (NW3.NW3_FILIAL = '" + xFilial("NW3") + "' AND "+CRLF
	cQueryCT +=                                                       " NT0.NT0_COD = NW3.NW3_CCONTR AND "+CRLF
	cQueryCT +=                                                       " NW3.D_E_L_E_T_ = ' ') "+CRLF
	cQueryCT +=     " LEFT OUTER JOIN " + RetSqlName("NW2") + " NW2 ON (NW2.NW2_FILIAL = '" + xFilial("NW2") + "' AND "+CRLF
	cQueryCT +=                                                       " NW3.NW3_CJCONT = NW2.NW2_COD AND "+CRLF
	cQueryCT +=                                                       " NW2.D_E_L_E_T_ = ' ') "+CRLF
	If !Empty(Self:GetCliente()) .Or. !Empty(Self:GetCasos())
		cQueryCT +=          " INNER JOIN " + RetSqlName("NUT") + " NUT ON (NUT.NUT_FILIAL = '" + xFilial("NUT") + "' AND "+CRLF
		cQueryCT +=                                                       " NUT.NUT_CCONTR = NT0.NT0_COD AND "+CRLF
		cQueryCT +=                                                       " NUT.D_E_L_E_T_ = ' ') "+CRLF
	EndIf
	/*Bloco de verificação da situação dos sócios conforme filtro na emissão*/
	If !Empty(Self:GetSitSoc())
		cQueryCT +=      " INNER JOIN " + RetSqlName("RD0") + " RD0 ON (RD0.RD0_FILIAL = '" + xFilial("RD0") + "' AND "+CRLF
		cQueryCT +=                                                   " RD0.RD0_CODIGO = ( CASE WHEN NW2.NW2_CPART IS NULL THEN NT0.NT0_CPART1 ELSE NW2.NW2_CPART END ) AND "+CRLF
		cQueryCT +=                                                   " RD0.RD0_MSBLQL = '"+ Self:GetSitSoc() +"' AND "+CRLF
		cQueryCT +=                                                   " RD0.D_E_L_E_T_ = ' ' ) "+CRLF
	EndIf

	cQueryCT +=     " WHERE NT0.NT0_FILIAL = '" + xFilial("NT0") +"' "+CRLF
	cQueryCT +=       " AND NT0.NT0_ATIVO = '1' "+CRLF
	cQueryCT +=       " AND NT0.NT0_SIT = '2' "+CRLF

	If !Empty(Self:GetTipoHon())
		cQueryCT +=   " AND NT0.NT0_CTPHON IN ("+ Self:GetTipoHon() +") "+CRLF
	EndIf

	If !Empty(Self:GetExceto())
		cQueryCT +=   " AND NT0.NT0_CCLIEN NOT IN ("+ Self:GetExceto() +") "+CRLF
	EndIf

	If !Empty(Self:GetGrpCli())
		cQueryCT +=   " AND EXISTS ( SELECT SA1A.R_E_C_N_O_ "+CRLF
		cQueryCT +=               " FROM " + RetSqlName("SA1") + " SA1A "+CRLF
		cQueryCT +=               " WHERE SA1A.A1_FILIAL = '" + xFilial("SA1") +"' "+CRLF
		cQueryCT +=                 " AND SA1A.A1_GRPVEN = '" + Self:GetGrpCli() +"' "+CRLF
		cQueryCT +=                 " AND SA1A.D_E_L_E_T_ = ' ' "+CRLF
		cQueryCT +=                 " AND SA1A.A1_COD = NT0.NT0_CCLIEN "+CRLF
		cQueryCT +=                 " AND SA1A.A1_LOJA = NT0.NT0_CLOJA " +CRLF
		cQueryCT +=                " ) "+CRLF
	EndIf

	If !Empty(cContratos)
		If Self:GetTDContr()
			cQueryCT += " AND ( NT0_COD IN ("+ cContratos +") "+CRLF
			cQueryCT +=       " OR NT0_COD IN (SELECT NW3A.NW3_CCONTR "+CRLF
			cQueryCT +=                      " FROM   " + RetSqlName("NW3") + " NW3A "+CRLF
			cQueryCT +=                      " WHERE  NW3A.NW3_FILIAL = '" + xFilial("NW3") +"' "+CRLF
			cQueryCT +=                         " AND NW3A.NW3_CJCONT IN ( SELECT NW3B.NW3_CJCONT "+CRLF
			cQueryCT +=                                                   " FROM  " + RetSqlName("NW3") + " NW3B "+CRLF
			cQueryCT +=                                                   " WHERE NW3B.NW3_FILIAL = '" + xFilial("NW3") +"' "+CRLF
			cQueryCT +=                                                     " AND NW3B.NW3_CCONTR IN ("+ cContratos +") "+CRLF
			cQueryCT +=                                                     " AND NW3B.D_E_L_E_T_ = ' ') "+CRLF
			cQueryCT +=                         " AND NW3A.D_E_L_E_T_ = ' ' "+CRLF
			cQueryCT +=                  " )) "+CRLF
		Else
			cQueryCT += " AND NT0.NT0_COD IN ("+ cContratos +") "+CRLF
		EndIf
	EndiF

	If !Empty(Self:GetCliente()) .AND. Empty(Self:GetCasos())
		If Self:GetTDCasos()
			If cMvCaso == "1"
				cQueryCT += " AND NUT.NUT_CCLIEN||NUT.NUT_CLOJA||NUT.NUT_CCASO IN (" + JA201Casos(Self:GetCasos(),Self:GetCliente(),Self:GetLoja(),.F.,cMvCaso) + ")" + CRLF
			ElseIf cMvCaso == "2"
				cQueryCT += " AND NUT.NUT_CCASO IN (" + JA201Casos(Self:GetCasos(),Self:GetCliente(),Self:GetLoja(),.F.,cMvCaso) + ")" + CRLF
			EndIf
		Else
			cQueryCT += " AND NUT.NUT_CCLIEN = '"+ Self:GetCliente() +"' "+CRLF
			If !Empty(Self:GetLoja())
				cQueryCT += " AND NUT.NUT_CLOJA = '"+ Self:GetLoja() +"' "+CRLF
			EndIf
		EndIf

	ElseIf !Empty(Self:GetCasos())
		If Self:GetTDCasos()
			If cMvCaso == "1"
				cQueryCT += " AND NUT.NUT_CCLIEN||NUT.NUT_CLOJA||NUT.NUT_CCASO IN (" + JA201Casos(Self:GetCasos(),Self:GetCliente(),Self:GetLoja(),.F.,cMvCaso) + ")" + CRLF
			ElseIf cMvCaso == "2"
				cQueryCT += " AND NUT.NUT_CCASO IN (" + JA201Casos(Self:GetCasos(),Self:GetCliente(),Self:GetLoja(),.F.,cMvCaso) + ")" + CRLF
			EndIf
		Else
			cQueryCT += " AND NUT.NUT_CCASO IN (" + Self:GetCasos() + ")" + CRLF
			If !Empty(Self:GetCliente())
				cQueryCT += " AND NUT.NUT_CCLIEN = '"+ Self:GetCliente() +"' "+CRLF
					If !Empty(Self:GetLoja())
					cQueryCT += " AND NUT.NUT_CLOJA = '"+ Self:GetLoja() +"' "+CRLF
				EndIf
			EndIf
		EndIf
	EndIf

	If !Empty(Self:GetEscrit())
		cQueryCT +=   " AND NT0.NT0_CESCR = '"+Self:GetEscrit()+"' "+CRLF
	End If

	If !Empty(Self:GetSocio())
		cQueryCT +=   " AND ( (NW2.NW2_CPART IS NULL AND NT0.NT0_CPART1 = '"+  Self:GetSocio() +"')  "+CRLF
		cQueryCT +=            " OR "+CRLF
		cQueryCT +=            " NW2.NW2_CPART = '"+  Self:GetSocio() +"'  "+CRLF
		cQueryCT +=       " ) "+CRLF
	EndiF

	If !Empty(Self:GetExcSoc())
		cQueryCT +=  " AND ( (NW2.NW2_CPART IS NULL AND NT0.NT0_CPART1 NOT IN ( "+  Self:GetExcSoc() +" ) ) "+CRLF
		cQueryCT +=          " OR "+CRLF
		cQueryCT +=          " NW2.NW2_CPART NOT IN ("+  Self:GetExcSoc() + ") "+CRLF
		cQueryCT +=      " ) "+CRLF
	EndiF

	If !Empty(Self:GetMoeda())
		cQueryCT +=   " AND ( (NW2.NW2_CMOE IS NULL AND NT0.NT0_CMOE = '"+  Self:GetMoeda() +"')  "+CRLF
		cQueryCT +=            " OR "+CRLF
		cQueryCT +=            " NW2.NW2_CMOE = '"+  Self:GetMoeda() +"'  "+CRLF
		cQueryCT +=        " ) "+CRLF
	EndiF

	cQueryCT +=       " AND NT0.D_E_L_E_T_ = ' ' "+CRLF
Return cQueryCT

//-------------------------------------------------------------------
/*/{Protheus.doc} GeraTmpContrato()
Retorna a tabela temporária de contratos passiveis de emissão para gerar a
pré-fatura de lançamentos

@Return oTmpContr, objeto da tabela temporária

@author Bruno Ritter
@since 13/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Method GeraTmpContrato() Class TJPREFATPARAM

If !self:GetFltrFA() .And. Empty(Self:oTmpContr) //Se não for fatura adicional
	Self:oTmpContr := JurCriaTmp(GetNextAlias(), Self:GetQryTmpCtr(), "NT0")[1]
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} DelTmpContrato()
Deleta a tabela temporária de contratos passiveis de emissão para gerar a
pré-fatura de lançamentos

@author Bruno Ritter
@since 13/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Method DelTmpContrato() Class TJPREFATPARAM

If !Empty(Self:oTmpContr) //Se não for fatura adicional
	Self:oTmpContr:Delete()
	Self:oTmpContr := Nil
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JSerialize()
Excluí a tabela temporária de contratos antes de serializar o objeto,
pois ocorre uma exceção devido o Serialize não conseguir executar no
objeto gerado pelo FWTemporaryTable que está como propriedade no TJurPreFat.

@author Bruno Ritter
@since 13/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Method JSerialize() Class TJPREFATPARAM
Local cObj := ""

	Self:DelTmpContrato()
	cObj := Self:Serialize()

Return cObj