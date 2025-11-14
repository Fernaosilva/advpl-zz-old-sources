#Include 'Protheus.ch'
#Include 'SM1M040.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQry.CH"

#DEFINE MVCMODEL "SM1M040MVC"
#DEFINE ENTITY "SEP"

/*/{Protheus.doc} SM1M040MVC
Cadastro de transação programada

@author thiago.santos
@since 05/09/2016
@version 1.0
/*/
Function SM1M040MVC()
PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
CarTpTit()

Return SmMVCBrw(ENTITY, STR0001, menudef())

Static Function modeldef()
Local oModel := SmModelDef(ENTITY, MVCMODEL, {|o| prevalid(o)}, {|o| posvalid(o)}, /*{|o| commit(o)}*/, /*bCancel*/, {|o| preactive(o) })

Return oModel

Static Function ViewDef()
Local oView := SmViewDef(ENTITY, FWLoadModel(MVCMODEL))

Return oView

//menu do Sistema
Static Function menudef()
Local aRet := SmMenuDef(MVCMODEL)

ADD OPTION aRet TITLE STR0023    ACTION "AxPrint"  OPERATION 7 ACCESS 0 //"Importar extrato"
ADD OPTION aRet TITLE STR0031    ACTION "M1M040Video(.T.)"  OPERATION 7 ACCESS 0 //"Importar extrato"

Return aRet

//Função chamada antes do modelo ser ativado, que decidirá se ele pode ou não ser
Static Function preactive(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()

If nOper == MODEL_OPERATION_DELETE
	lRet := SmFKCanDel(ENTITY)
EndIf

Return lRet

//Pré validação do modelo MASTER
Static Function prevalid(oModel)
Local nOper := oModel:GetOperation()

Return .T.

//Pós validação do modelo MASTER
Static Function posvalid(oModel)
Local lRet       := .T.
Local nOper      := oModel:GetOperation()
Local oFW        := oModel:GetModel("SEPMASTER")

If Empty(oFW:GetValue("EP_DESCRI"))
	SmHelp(2, "operationDenied", "O campo descrição é obrigatório", "Preencha o campo descrição", "EP_DESCRI")
EndIf

Return lRet

/*/{Protheus.doc} SmAgLanSEP
Lança as transações programadas de títulos

@author thiago.santos
@since 20/09/2016
@version 1.0
/*/
Function SmAgLanSEP(lFilAtu)
Default lFilAtu := .F.

If lFilAtu
	_aglanSEP(cFilAnt)
Else
	_aglanSEP()
EndIf

Return

//Função auxiliar para SmAgLanSEP
Static Function _aglanSEP(cFilFilt)
#IFDEF TOP
Local nSelect := Select()
Local dData := Date()
Local cSQL  := "SELECT * FROM SEP WHERE EP_DATALAN <= " + Any2dbStr(dData)
Local dDtGrv
Local cTmp

If Empty(cFilFilt)
	cSQL += " and D_E_L_E_T_ = ''"
Else
	cSQL += " and " + SmSubRegFil("SEP", cFilFilt)
EndIf

ChkFile("SEP")
cTmp := SmSQLExec(cSQL)
While !Eof()
	cFilFilt := Alltrim(EP_FILIAL)
	If !SmSkLancPrg("SEP", cFilFilt, EP_SEQUEN, EP_DATALAN)
		If Len(cFilFilt) == 2
			cFilFilt += "01"
		EndIf
		SmChangeFil(cFilFilt)
		//Para garantir que não haverá gravação duplicada quando houver múltiplas threads
		//Fazer softlock no registro da SEP
		SEP->(dbGoto((cTmp)->R_E_C_N_O_))
		While SEP->EP_DATALAN <= dData .And. (SEP->EP_INCLUI != "1" .Or. SoftLock("SEP"))
			dDtGrv := SEP->EP_DATALAN
			If SEP->EP_INCLUI == "1"
		   		SEPInclui(SEP->(Recno()))
			EndIf
			RecLock("Z27", .T.)
			Z27_CODIGO := StrZero(Z27->(Recno()), TamSX3("Z27_CODIGO")[1]) 
			Z27_ENTIDA := "SEP"
			Z27_CHAVE  := SEP->EP_SEQUEN
			Z27_TIPO   := SEP->EP_INCLUI
			Z27_FILORI := SEP->EP_FILIAL
			Z27_DESCRI := IIF(SEP->EP_TPCART == "1", "RECEBIMENTO: ", "PAGAMENTO: ") ;
					+ Alltrim(SEP->EP_DESCRI) + " (" + cValtoChar(SEP->EP_VALOR) + ")"
			Z27_DATA   := dDtGrv
			Z27_ENV    := FWEnvServer()
			Z27_STATUS := "1"
			MSUnlock()
			ConfirmSX8()
			If SEP->EP_INCLUI != "1" //Se não for de inclusão manual, tem que incluir só uma vez
				Exit
			EndIf
		EndDo
		Sleep(1) //Para não sobrecarregar
	EndIf
	dbSelectArea(cTmp)
	dbSkip()
Enddo

dbCloseArea()
dbSelectArea(nSelect)
#ENDIF

Return