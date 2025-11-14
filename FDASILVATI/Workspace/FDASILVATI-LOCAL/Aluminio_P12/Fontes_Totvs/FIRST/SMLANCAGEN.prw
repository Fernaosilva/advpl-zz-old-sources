#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQry.CH"

#DEFINE MVCMODEL "SMLANCAGEN"
#DEFINE ENTITY "Z27"
/*/{Protheus.doc} SM1M040MVC
Cadastro de transação programada

@author thiago.santos
@since 05/09/2016
@version 1.0
/*/
Function SMLANCAGEN()
PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI

Return SmMVCBrw(ENTITY, "Lançamentos agendados", menudef())

Static Function modeldef()
Local oModel := SmModelDef(ENTITY, MVCMODEL, {|o| prevalid(o)}, {|o| posvalid(o)}, {|o| commit(o)}, /*bCancel*/, {|o| preactive(o) })

Return oModel

Static Function ViewDef()
Local oView := SmViewDef(ENTITY, FWLoadModel(MVCMODEL))

Return oView

Static Function menudef()
Local aRet := SmMenuDef(MVCMODEL, .F., .T., .F.)

Return aRet

//Função chamada antes do modelo ser ativado, que decidirá se ele pode ou não ser
Static Function preactive(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()

If nOper == MODEL_OPERATION_DELETE .Or. nOper == MODEL_OPERATION_INSERT
	SmHelp(2,"operationNotAllowed", "Operação não permitida", "Apenas a alteração é permitida para esta entidade")
	lRet := .F.
ElseIf Z27->Z27_STATUS != "1"
	SmHelp(2,"operationNotAllowed", "Operação não permitida", "Apenas registros pendentes podem ser editados")
	lRet := .F.
EndIf

Return lRet

//Pré validação do modelo MASTER
Static Function prevalid(oModel)

Return .T.

//Pós validação do modelo MASTER
Static Function posvalid(oModel)
Local lRet       := .T.

Return lRet

//Função de commit
Static function commit(oModel)
Local lRet       := .T.
Local oCab       := oModel:GetModel("Z27MASTER")
Local cFilBkp
Local aArea
Local cAux

If oCab:GetValue("Z27_TIPO") == "2"
	cAux := oCab:GetValue("Z27_STATUS")
	If cAux $ "23"
		//Contas programadas
		If oCab:getValue("Z27_ENTIDA") == "SEP"
			aArea := GetArea()
			dbSelectArea("SEP")
			dbSetOrder(4)
			If SMSeek(xFilial("SEP", oCab:getValue("Z27_FILORI")) + Alltrim(oCab:getValue("Z27_CHAVE")))
				If cFilAnt != oCab:getValue("Z27_FILORI")
					cFilBkp := cFilAnt
					SmChangeFil(oCab:getValue("Z27_FILORI"))
				EndIf
				//Criando título
				SEPInclui(Recno(), (cAux == "3"))
				If !Empty(cFilBkp)
					SmChangeFil(cFilBkp)
				EndIf
			Else
				SmHelp(2,"operationFailed", "Não foi possível concluir a operação", "Não foi possível confirmar a tarefa")
				lRet := .F.
			EndIf
			RestArea(aArea)
		EndIf
	EndIf
EndIf

lRet := lRet .And. FWFormCommit(oModel)

Return lRet

/*/{Protheus.doc} SmJobAgLan
Chamada principal para controle assíncrono de execuções da FIRST API

@author thiago.santos
@since 21/06/2016
/*/
Main Function SmJobAgLan()
Local cData     := DTOS(date())
Local lRet      := .T.
Local nSecs     := Seconds()
Local aAgends
Local nLen
Local nI

RPCSETEnv("01", "01")

//Apenas uma thread por filial processando
If lRet := FWAddSemaphore("SMJOBAGLAN")
	ConOut("[SMJOBAGLAN] Serviço de checagem de schedule iniciado")
	aAgends := GetFuncArray("SMAGLAN???")

	nLen    := Len(aAgends)

	For nI := 1 To nLen
		ConOut("[SMJOBAGLAN] Executando " + aAgends[nI])
		//Executando funções de agendamento
		&(aAgends[nI] + "()")
		Sleep(100)
	Next
	FWDelSemaphore("SMJOBAGLAN")
	ConOut("[SMJOBAGLAN] Serviço de checagem de schedule finalizado em " + cValToChar(FWDeltaSecs(nSecs)) + " segundos")
EndIf

Return lRet

/*/{Protheus.doc} SmEntDesc
Retorna o nome da entidade REST de uma tabela

@author thiago.santos
@since 21/06/2016
/*/
Function SmEntREST(cTab)
Local cRet

If cTab == "SEP"
	cRet := "ScheduledAccount"
Else
	cRet := "Unknown"
EndIf

Return cRet

/*/{Protheus.doc} SmVLDZ27
Validação de campos da Z27

@author thiago.santos
@since 21/06/2016
/*/
Function SmVLDZ27()
Local lRet   := .T.
Local cField := ReadVar()

If cField == "M->Z27_STATUS"
	If M->Z27_TIPO == "1" .And. M->Z27_STATUS == "3"
		SmHelp(2,"valueNotAllowed", "Valor não permitido", "Apenas registros que necessitam de confirmação podem ser cancelados")
		lRet := .F.
	Endif
EndIf

Return lRet

/*/{Protheus.doc} SmSkLancPrg
Busca por um registro no histórico de lançamentos agendados

@param cEntidade, character, entidade do banco
@param cChave, character, chave de busca

@author thiago.santos
@since 21/06/2016
/*/
Function SmSkLancPrg(cEntidade, cFilFilt, cChave, cData)
//Z27_ENV+Z27_FILORI+Z27_ENTIDA+Z27_CHAVE
Local cBusca := Padr(FWEnvServer(), TamSX3("Z27_ENV")[1])

cBusca += Padr(cFilFilt, TamSX3("Z27_FILORI")[1]) + cEntidade
cBusca += Padr(cChave, TamSX3("Z27_CHAVE")[1]) + cData

dbSelectArea("Z27")
dbSetOrder(3)

Return SMSeek(cBusca)

/*/{Protheus.doc} SmExecInFil
Executa a chamada solicitada na filial solicitada. Função feita para ser chamada via startjob ou rpc

@param cEmpExec, character, Empresa
@param cFilExec, character, Filial
@param cExpression, character, Expressão
@param cSignature, character, Assinatura, para não permitir execuções não autorizadas

@author thiago.santos
@since 22/06/2016
/*/
Function SmExecInFil(cEmpExec, cFilExec, cExpression, cSignature)
Local cSignCheck := SignExpr(cExpression)
Local uRet

If cSignCheck != cSignature
	UserException("Assinatura inválida")
EndIf

RPCSETENV(cEmpExec, cFilExec)
uRet := &cExpression

Return uRet

//Assina uma expressão para ser executada
Static Function SignExpr(cExpression, cChave)
Local cRet
Default cChave := "#t_W@G&_[e8#w(7!V(#V$M/J<i/t/'"

cRet := SmRC4Crypt(cExpression, cChave)

cRet := EVPDigest(cRet, 7)

Return cRet