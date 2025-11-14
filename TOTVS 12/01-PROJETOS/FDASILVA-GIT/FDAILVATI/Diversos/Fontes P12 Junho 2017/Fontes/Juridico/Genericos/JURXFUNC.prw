#INCLUDE "JURXFUNC.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWEVENTVIEWCONSTS.CH"

Static lVarFiltro := .F.  //Variaveis para o filtro da consulta de cliente da função JURSA1PFL().
Static cXFilial   := ""   //Configurar estas variaveis pela função JURSA1VAR().
Static cXGrupo    := ""
Static cXPerfil   := ""
Static lLogLote   := .F.  //Utilizado para saber se houve gravação de log - Operação em lote

//-------------------------------------------------------------------
/*/{Protheus.doc} JURSA1GRP()
Criação da validação na consulta padrão de cliente para filtrar de acordo com o grupo.

Uso Geral.
@Return nRet	         	Valor numérico de retorno
@sample
@author Fabio Crespo Arruda
@since 01/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSA1GRP()
	Local oModel := FwModelActive()
	Local cRet   := Space( TamSx3( 'ACY_GRPVEN')[1] )
	/*
	If oModel:GetId() == 'JURA096'

		If !Empty( oModel:GetValue("NT0MASTER","NT0_CGRPCL") )
			cRet := oModel:GetValue("NT0MASTER","NT0_CGRPCL")
		EndIf

	EndIf
	*/
	If oModel:GetId() == 'JURA096'
		If !Empty(M->NT0_CGRPCL) .And. !(M->NT0_TPFAT == '1')
			cRet := M->NT0_CGRPCL
		EndIf
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURQRYRD0
Query para mostrar a pesquisa de casos
Uso Geral.

@Return cQuery	 	Query montada

@author Fabio Crespo Arruda
@since 02/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JQRYNVE(cGrupo, cCliente, cLoja)
	Local cQuery   := ""

	cQuery := "SELECT DISTINCT NVE.NVE_CCLIEN, NVE.NVE_LCLIEN, NVE.NVE_NUMCAS, NVE.R_E_C_N_O_ NVERECNO"
	cQuery += " FROM "+RetSqlName("NVE")+" NVE,"+RetSqlName("SA1")+" SA1 "
	cQuery += " WHERE NVE.NVE_FILIAL = '" + xFilial( "NVE" ) + "'"
	cQuery += " AND SA1.A1_FILIAL = '" + xFilial("SA1") + "'"
	cQuery += " AND NVE.NVE_CCLIEN = SA1.A1_COD "
	cQuery += " AND NVE.NVE_LCLIEN = SA1.A1_LOJA "
	If cGrupo != ' '
		cQuery += " AND SA1.A1_GRPVEN = '" + cGrupo + "'"
	EndIf
	If cCliente != ' '
		cQuery += " AND SA1.A1_COD = '" + cCliente + "'"
	EndIf
	If cLoja != ' '
		cQuery += " AND SA1.A1_LOJA = '" + cLoja + "'"
	EndIf
	cQuery += " AND NVE.D_E_L_E_T_ = ' '"
	cQuery += " AND SA1.D_E_L_E_T_ = ' '"

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JURRD0
Filtra os casos de acordo com o grupo de clientes ou o cliente preenchidos

Uso Geral.

@Return lRet	 	.T./.F. As informações são válidas ou não

@sample

@author Fabio Crespo Arruda
@since 02/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JFILNVE()
	Local oModel   := FwModelActive()
	Local cQuery
	Local lRet     := .T.
	Local aArea    := GetArea()

	If oModel:GetId() ==  'JURA096'
		cQuery   := JQRYNVE(oModel:GetValue("NT0MASTER","NT0_CGRPCL"), oModel:GetValue("NUTDETAIL","NUT_CCLIEN"), oModel:GetValue("NUTDETAIL","NUT_CLOJA"))
		cQuery := ChangeQuery(cQuery, .F.)

		uRetorno := ''

		RestArea( aArea )

		If JurF3Qry( cQuery, 'JURNVE', 'NVERECNO', @uRetorno,,{"NVE_NUMCAS","NVE_TITULO"} )
			NVE->( dbGoto( uRetorno ) )
			lRet := .T.
		EndIf

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURNVE
Verifica se a consulta padrão de caso deve ser filtrada por cliente
e loja
Uso Geral.

@param 	cMaster  	Nome do master
@Return cCliente	Nome do campo de cliente
@Return cLoja	    Nome do campo de loja
@Return cRet	 	Comando para filtro

@sample
@#JURNVE('NSZMASTER', 'NSZ_CCLIEN', 'NSZ_LCLIEN')

@author Juliana Iwayama Velho
@since 04/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNVE(cMaster, cCliente, cLoja)
	Local cRet			:= "@#@#"
	Local cMVJcaso1	:= SuperGetMV("MV_JCASO1",, "1")
	Local oModel		:= FWModelActive()
	Local cDivCli
	Local cDivLoj
	Local cQuery		:= ""

	Default cCliente := ""
	Default cLoja	 := ""

	If !Empty(cCliente) .And. !Empty(cLoja)
		cDivCli := M->&(cCliente)
		cDivLoj := M->&(cLoja)
	EndIF

	If IsPesquisa()
		If !(Empty(M->NSZ_CCLIEN) .And. Empty(M->NSZ_LCLIEN)) .And. SuperGetMV("MV_JCASO1",, "1") == "1"
			cRet := "@#NVE->NVE_CCLIEN == '"+M->NSZ_CCLIEN+"' .AND. NVE->NVE_LCLIEN == '"+M->NSZ_LCLIEN+"'@#"
		EndIF
	Else
		Do Case
		Case IsInCallStack( 'JURA201' )
			cRet := "@#@#"

		Case IsInCallStack( 'JA144DIVTS' )
			If !( Empty(cDivCli) .And. Empty(cDivLoj) ) .And. cMVJcaso1 == "1"
				cRet   := "@#NVE->NVE_CCLIEN == '" + cDivCli + "' .AND. NVE->NVE_LCLIEN == '" + cDivLoj + "' .AND. NVE->NVE_SITUAC == '1'@#"
			Else
				cRet   := "@#NVE->NVE_SITUAC == '1'@#"
			EndIf

		Case IsInCallStack('JURA109')
			If !Empty(FWFldGet("NWM_CCLIEN")) .And. !Empty(FWFldGet("NWM_CLOJA"))
				cRet := "@# NVE->NVE_LANTAB == 1 .AND. NVE->NVE_CCLIEN == '" + FWFldGet("NWM_CCLIEN") +"' .AND. NVE->NVE_LCLIEN == '"+ FWFldGet("NWM_CLOJA") + "'@#"
			Else
				cRet := "@#.F.@#"'
			EndIf

		OtherWise
			oModel := FWModelActive()
			If !(Empty(oModel:GetValue(cMaster,cCliente)) .And. Empty(oModel:GetValue(cMaster,cLoja))) .And. SuperGetMV("MV_JCASO1",, "1") == "1"
				cRet   := "@#NVE->NVE_CCLIEN == '"+oModel:GetValue(cMaster,cCliente)+"' .AND. NVE->NVE_SITUAC == '1' .AND. NVE->NVE_LCLIEN == '"+oModel:GetValue(cMaster,cLoja)+"'@#"
			Else
				cRet   := "@#NVE->NVE_SITUAC == '1'@#"
			EndIf
		End Case
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURNT0
Consulta padrão de contratos.

@param 	cMaster  	Nome do master
@param  cGrupo		Nome do campo de cliente
@param  cCliente	Nome do campo de cliente
@param  cLoja	    Nome do campo de loja

@Return cRet	 	Comando para filtro

@sample
@#JURNT0('NUEMASTER','NUE_CCLIEN','NUE_CLOJA')

@author Felipe Bonvicini Conti
@since 14/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNT0(cMaster, cCliente, cLoja)
	Local cRet := "@#@#"

	Default cMaster  := ""
	Default cCliente := ""
	Default cLoja    := ""

	If !IsPesquisa()

		// Para utilizar a consulta padrão em outra tela, inclua um novo Case como o abaixo("JURA109")
		// Para telas que irão utilizar esta consulta em mais de um campo, pode-se validar o campo que chamou a consulta padrão
		// utilizando a variável __ReadVar Exemplo:  __ReadVar $ "NWM_CCONTR"
		Do Case
		Case IsInCallStack('JURA109')
			If !Empty(FWFldGet("NWM_CCLIEN")) .And. !Empty(FWFldGet("NWM_CLOJA"))
				//	cRet := "@#NT0->NT0_CCLIEN + NT0->NT0_CLOJA == '" + FWFldGet("NWM_CCLIEN") + FWFldGet("NWM_CLOJA") + "'@#"  //alterado a pedido do Frame
				cRet := "@#NT0->NT0_CCLIEN == '" + FWFldGet("NWM_CCLIEN") + "' .AND. NT0->NT0_CLOJA == '" +FWFldGet("NWM_CLOJA") + "'@#"
			EndIf
		Case IsInCallStack('J203FilUsr')
			If !Empty(oCliente:GetValue() ) .and. !Empty(oLoja:GetValue())
				cRet := "@#NT0->NT0_CCLIEN == '" + oCliente:GetValue() + "' .AND. NT0->NT0_CLOJA == '" + oLoja:GetValue() + "'@#"
			EndIf
		OtherWise
			If !Empty(FWFldGet(cCliente)) .And. !Empty(FWFldGet(cLoja))
				//	cRet := "@#NT0->NT0_CCLIEN + NT0->NT0_CLOJA == '" + FWFldGet(cCliente) + FWFldGet(cLoja) + "'@#"
				cRet := "@#NT0->NT0_CCLIEN == '" + FWFldGet(cCliente) + "' .AND. NT0->NT0_CLOJA == '" +FWFldGet(cLoja) + "'@#"
			EndIf
		End Case

	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURNTSCons
Consulta padrão do tipo de Serviço tabelado

@Return   cRet     String para o filtro

@author Felipe Bonvicini Conti
@since 18/07/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNTSCons(cClient, cLoja, cCaso, cDataLanc)
	Local cRet    := "@#@#"
	Local aArrRet := {}

	Default cClient		:= ""
	Default cLoja		:= ""
	Default cCaso		:= ""
	Default cDataLanc	:= ""

	Do Case
	Case IsInCallStack('JURA109')
		aArrRet := FBusSrv(FwFldGet('NWM_CCLIEN'), FwFldGet('NWM_CLOJA'), FwFldGet('NWN_CCASO'), Left(DToS(FwFldGet('NWM_DTBASE')), 6))
		If !Empty(aArrRet[1])
			cRet := "@#NTS->NTS_CTAB == '" + aArrRet[2] + "' .AND.  NTS->NTS_CHIST == '" + aArrRet[1] + "'@#"
		Else
			cRet := "@#.F.@#"
		EndIf
	OtherWise
		aArrRet := FBusSrv(FwFldGet(cClient), FwFldGet(cLoja), FwFldGet(cCaso), Left(DToS(FwFldGet(cDataLanc)), 6))
		If !Empty(aArrRet[1])
			cRet := "@#NTS->NTS_CTAB == '" + aArrRet[2] + "' .AND.  NTS->NTS_CHIST == '" + aArrRet[1] + "'@#"
		Else
			cRet := "@#.F.@#"
		EndIf
	End Case

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FBusSrv
Busca Servicos do Caso

@Param    cCodCli  Código do Cliente
@Param		cLojCli  Código da Loja
@Param		cCodCas  Código do Caso
@Param		cAnoMes  Ano Mes

@Return   cRet     String para o filtro

@author Jacques Alves Xavier
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function FBusSrv(cCodCli, cLojCli, cCodCas, cAnoMes)
	Local cCodHis := ''
	Local cCodTab := ''
	Local cMsgErr := ''

	If !Empty(cAnoMes)
		NUU->(dbSetOrder(1))
		NUU->(dbSeek(xFilial('NUU') + cCodCli + cLojCli + cCodCas))

		While !NUU->(Eof()) .And. NUU->(NUU_FILIAL + NUU_CCLIEN + NUU_CLOJA + NUU_CCASO) ==  xFilial('NUU') + cCodCli + cLojCli + cCodCas
			If cAnoMes >= NUU->NUU_AMINI .And. (cAnoMes <= NUU->NUU_AMFIM .OR. Empty(NUU->NUU_AMFIM))
				cCodTab := NUU->NUU_CTABS
				Exit
			EndIf

			NUU->(dbSkip())
		End

		If !Empty(cCodTab)
			NU1->(dbSetOrder(1))
			NU1->(dbSeek(xFilial('NU1') + cCodTab))

			While ! NU1->(Eof()) .And. NU1->(NU1_FILIAL + NU1_CTAB) == xFilial('NUU') + cCodTab

				If cAnoMes >= NU1->NU1_AMINI .And. (cAnoMes <= NU1->NU1_AMFIM .Or. Empty(NU1->NU1_AMFIM))
					cCodHis := NU1->NU1_COD
					Exit
				EndIf

				NU1->(dbSkip())
			EndDo

			If Empty(cCodHis)
				cMsgErr := STR0032 //'Historico das tabelas de nao localizado'
			EndIf
		Else
			cMsgErr := STR0033 //'Historico do caso nao localizado'
		EndIf
	Else
		cMsgErr := STR0034 //'Data de lancamento deve ser preenchida anteriormente'
	EndIf

Return {cCodHis, cCodTab, cMsgErr}

//-------------------------------------------------------------------
/*/{Protheus.doc} JAEXECPLAN
Função para exetucar rotinas ao preencher o cliente, loja ou caso
nos lançamentos (Time-Sheet / Despesa / Tabelado)
- Preenche o Grupo, Cliente e Loja ao digitar o caso quando a numeração única
- Preenche o Grupo, ao digitar Cliente e Loja

@param 	cModel  	Nome do Model que possui os campos
@param 	cGrupo  	Nome do Campo de Gruo de cliente do model
@param 	cCliente  Nome do Campo de cliente do model
@param 	cLoja  		Nome do Campo de Loja do model
@param 	cCaso  		Nome do Campo de Caso do model

@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample JAEXECPLAN('NUEMASTER', 'NUE_C', cCliente, cLoja, cCaso)


@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAEXECPLAN(cModel, cCpGrupo, cCpCliente, cCpLoja, cCpCaso, cCampo)
	Local lRet     := .T.
	Local oModel   := FWModelActive()
	Local cNumCaso := SuperGetMV('MV_JCASO1',,'1')
	Local aArea    := GetArea()
	Local aAreaNVE := NVE->(GetArea())
	Local aAreaSA1 := SA1->(GetArea())
	Local cClien   := ''
	Local cLoja    := ''
	Local cGrupo   := ''
	Local cMsg     := ''
	Local aCliLoj  := {}

	If oModel:GetOperation() == 3 .OR. oModel:GetOperation() == 4

		If cCampo ==cCpCaso .AND. cNumCaso == '2' .AND.  !Empty(oModel:GetValue(cModel,cCpCaso))

			aCliLoj := JCasoAtual(oModel:GetValue(cModel,cCpCaso))

			If	!Empty(aCliLoj)
				cClien := aCliLoj[1][1]
				cLoja  := aCliLoj[1][2]
			Else
				cClien := oModel:GetValue(cModel,cCpCliente)
				cLoja  := oModel:GetValue(cModel,cCpLoja)
			EndIF
			cGrupo := JurGetDados('SA1',1,xFilial('SA1')+cClien+cLoja, 'A1_GRPVEN')

			If cCpGrupo == ""
				lRet := oModel:LoadValue(cModel,cCpCliente, IIF(Empty(cClien), "", cClien) ) .AND.;
					oModel:LoadValue(cModel,cCpLoja,    IIF(Empty(cLoja),  "", cLoja ) )
				If !lRet
					cMsg := STR0048 //"Erro ao preencher o código do Cliente / Loja"
				EndIf
			Else
				lRet := oModel:LoadValue(cModel,cCpGrupo,   IIF(Empty(cGrupo), "", cGrupo) ) .AND.;
					oModel:LoadValue(cModel,cCpCliente, IIF(Empty(cClien), "", cClien) ) .AND.;
					oModel:LoadValue(cModel,cCpLoja,    IIF(Empty(cLoja),  "", cLoja ) )
				If !lRet
					cMsg := STR0001 //"Erro ao preencher o código do Grupo / Cliente / Loja"
				EndIf
			EndIf

		ElseIf cCampo == cCpCliente .OR. cCampo == cCpLoja

			If !Empty(oModel:GetValue(cModel,cCpCliente)) .AND. !Empty(oModel:GetValue(cModel,cCpLoja))
				If cCpGrupo != ""
					cGrupo := JurGetDados('SA1',1,xFilial('SA1')+oModel:GetValue(cModel,cCpCliente)+oModel:GetValue(cModel,cCpLoja) ,'A1_GRPVEN ')
					if !(oModel:LoadValue(cModel,cCpGrupo,cGrupo) )
						lRet := .F.
						cMsg := STR0002 //"Erro ao preencher o código do Grupo"
					EndIf
				EndIf

				If lRet .And. !Empty(cCpCaso)
					If lRet .And. !Empty(oModel:GetValue(cModel,cCpCaso))
						If !ExistCpo('NVE',oModel:GetValue(cModel,cCpCliente)+oModel:GetValue(cModel,cCpLoja)+oModel:GetValue(cModel,cCpCaso),1)
							oModel:LoadValue(cModel,cCpCaso,"")
						EndIf
					EndIf
				EndIf
			EndIf

			If cCampo == cCpCliente .and. Empty(oModel:GetValue(cModel,cCpCliente))
				oModel:LoadValue(cModel,cCpLoja,"")
			EndIf


		ElseIf cCampo == cCpCaso .AND. cNumCaso == '1'

			If !Empty(oModel:GetValue(cModel,cCpCliente)) .AND. !Empty(oModel:GetValue(cModel,cCpLoja))
				lRet := ExistCpo('NVE',oModel:GetValue(cModel,cCpCliente)+oModel:GetValue(cModel,cCpLoja)+oModel:GetValue(cModel,cCpCaso),1)
				If !lRet
					oModel:LoadValue(cModel,cCpCaso,"")
					cMsg := STR0047 //"Preenchimento de Grupo / Cliente / Loja / Caso inválido. Verifique!"
				EndIf
			EndIf

		EndIf

	EndIf
	if !lRet
		JurMsgErro(cMsg)
	EndIf

	RestArea( aAreaNVE )
	RestArea( aAreaSA1 )
	RestArea( aArea )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JAVLDCPLAN
Função para validar os referências dos campos ao preencher o
cliente, loja, caso nos lançamentos (Time-Sheeet, Despesa , Tabelado)

@param 	cCampo  	Nome do campo que será validado
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample

@author David Gonçalves Fernandes
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAVLDCPLAN(cModel, cCpCliente, cCpLoja, cCpCaso, cCampo, cCpoLanc, cCpoPreFt)
	Local lRet		:= .T.
	Local oModel	:= FWModelActive()
	Local aArea		:= GetArea()
	Local aAreaNVE	:= NVE->(GetArea())
	Local aAreaSA1	:= SA1->(GetArea())
	Local cClien	:= oModel:GetValue(cModel,cCpCliente)
	Local cLoja		:= oModel:GetValue(cModel,cCpLoja)
	Local cCaso		:= oModel:GetValue(cModel,cCpCaso)

	if ((oModel:GetOperation() == 3 .OR. oModel:GetOperation() == 4))

		if cCampo ==cCpCaso .AND. ;
				!Empty(cClien) .AND. ;
				!Empty(cLoja)
			//Existe CPO
			lRet := ExistCpo('NVE',cClien+cLoja+cCaso,1)
			//Condições para o lançamento
			if lRet  .AND. !IsInCallStack( 'JURA063' ) .AND. !IsInCallStack( 'J063REMANJ' )
				lRet := JurGetDados ("NVE",1,xFilial("NVE")+cClien+cLoja+cCaso,cCpoLanc) == '1'
				if lRet
					lRet := JurGetDados ("NVE",1,xFilial("NVE")+cClien+cLoja+cCaso,'NVE_SITUAC') == '1'
					if !lRet
						lRet := JRetDtEnc(JurGetDados ("NVE",1,xFilial("NVE")+cClien+cLoja+cCaso,"NVE_DTENCE") , SuperGetMV('MV_JLANC1',,0)) >= Date()
						if !lRet
							lRet := JurGetDados ("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_CASOEN") == '1'
						EndIf
					EndIf
				EndIf
			EndIf
		ElseIf cCampo == cCpLoja .AND. ;
				!Empty(cClien) .AND. ;
				!Empty(cLoja)

			lRet := ExistCpo('SA1',cClien+cLoja,1)

		EndIf


	EndIf
	RestArea( aAreaNVE )
	RestArea( aAreaSA1 )
	RestArea( aArea )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144Quant
Rotina para verificar se há lançamentos vinculados à pré:
@param cPreFt       Código da Pré-fatura.
@param lCobraHora  Informa se cobra Timesheet .T./.F.

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA144Quant(cPreFt, lCobraHora)
	Local nRet 		:= 0
	Local aArea		:= GetArea()
	Local cQuery	:= ""
	Local cQueryRes	:= GetNextAlias()
	Local aOrd := SaveOrd({"NT1"})
	Local nNumRegs := 0

	If !Empty(cPreFt)
		If ValType(lCobraHora) <> "L" // Se estiver vazio, mantem a rotina antiga utilizada por outras rotinas que não fazem parte do WO Fixo.
			cQuery := "	SELECT SUM(A.CONTA) TOTAL FROM ( " + CRLF
			cQuery += "		SELECT	COUNT(1) CONTA " + CRLF
			cQuery += "		FROM	" + RetSqlName("NUE") + " NUE " + CRLF
			cQuery += "		WHERE	NUE.NUE_FILIAL = '" + xFilial("NUE") +"' "+CRLF
			cQuery += "		AND		NUE.NUE_CPREFT = '" + cPreFt + "' " + CRLF
			cQuery += "		AND		NUE.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "		UNION ALL " + CRLF
			cQuery += "		SELECT	COUNT(1) CONTA " + CRLF
			cQuery += "		FROM	" + RetSqlName("NVY") + " NVY " + CRLF
			cQuery += "		WHERE	NVY.NVY_FILIAL = '" + xFilial("NVY") +"' "+CRLF
			cQuery += "		AND		NVY.NVY_CPREFT = '" + cPreFt + "' " + CRLF
			cQuery += "		AND		NVY.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "		UNION ALL " + CRLF
			cQuery += "		SELECT	COUNT(1) CONTA " + CRLF
			cQuery += "		FROM	" + RetSqlName("NV4") + " NV4 " + CRLF
			cQuery += "		WHERE	NV4.NV4_FILIAL ='" + xFilial("NV4") +"' "+CRLF
			cQuery += "		AND		NV4.NV4_CPREFT = '" + cPreFt + "' " + CRLF
			cQuery += "		AND		NV4.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "		UNION ALL " + CRLF
			cQuery += "		SELECT	COUNT(1) CONTA " + CRLF
			cQuery += "		FROM	" + RetSqlName("NT1") + " NT1 " + CRLF
			cQuery += "		WHERE	NT1.NT1_FILIAL = '" + xFilial("NT1") +"' "+CRLF
			cQuery += "		AND		NT1.NT1_CPREFT ='" + cPreFt + "' " + CRLF
			cQuery += "		AND		NT1.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "		UNION ALL " + CRLF
			cQuery += "		SELECT	COUNT(1) CONTA " + CRLF
			cQuery += "		FROM	" + RetSqlName("NVV") + " NVV " + CRLF
			cQuery += "		WHERE	NVV.NVV_FILIAL = '" + xFilial("NVV") +"' "+CRLF
			cQuery += "		AND		NVV.NVV_CPREFT = '" + cPreFt + "' " + CRLF
			cQuery += "		AND		NVV.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "		)A " + CRLF
		Else // Verifica se há lançamentos exclusivo para o WO Fixo.
			cQuery := "	SELECT SUM(A.CONTA) TOTAL FROM ( " + CRLF
			If lCobraHora
				cQuery += "		SELECT	COUNT(1) CONTA " + CRLF
				cQuery += "		FROM	" + RetSqlName("NUE") + " NUE " + CRLF
				cQuery += "		WHERE	NUE.NUE_FILIAL = '" + xFilial("NUE") +"' "+CRLF
				cQuery += "		AND		NUE.NUE_CPREFT = '" + cPreFt + "' " + CRLF
				cQuery += "		AND		NUE.D_E_L_E_T_ = ' ' " + CRLF
				cQuery += "		UNION ALL " + CRLF
			EndIf
			cQuery += "		SELECT	COUNT(1) CONTA " + CRLF
			cQuery += "		FROM	" + RetSqlName("NVY") + " NVY " + CRLF
			cQuery += "		WHERE	NVY.NVY_FILIAL = '" + xFilial("NVY") +"' "+CRLF
			cQuery += "		AND		NVY.NVY_CPREFT = '" + cPreFt + "' " + CRLF
			cQuery += "		AND		NVY.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "		UNION ALL " + CRLF
			cQuery += "		SELECT	COUNT(1) CONTA " + CRLF
			cQuery += "		FROM	" + RetSqlName("NV4") + " NV4 " + CRLF
			cQuery += "		WHERE	NV4.NV4_FILIAL ='" + xFilial("NV4") +"' "+CRLF
			cQuery += "		AND		NV4.NV4_CPREFT = '" + cPreFt + "' " + CRLF
			cQuery += "		AND		NV4.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "		)A " + CRLF
		EndIf

		cQuery := ChangeQuery(cQuery, .F.)
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQueryRes, .T., .F. )

		nRet := (cQueryRes)->TOTAL

		(cQueryRes)->(DbCloseArea())

		If ValType(lCobraHora) == "L" // Verifica se há lançamentos exclusivo para o WO Fixo.
			NT1->(DbSetOrder(3)) // NT1_FILIAL+NT1_CPREFT+NT1_CCONTR
			NT1->(DbSeek(xFilial("NT1")+RTrim(cPreFt)))
			Do While ! NT1->(Eof()) .And. NT1->NT1_FILIAL+RTrim(NT1->NT1_CPREFT) == xFilial("NT1")+RTrim(cPreFt)
				nNumRegs += 1

				NT1->(DbSkip())
			EndDo
			If nNumRegs > 1
				nRet := nRet + nNumRegs
			EndIf
		EndIf
	EndIf

	RestArea( aArea )
	RestOrd(aOrd)

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JAALTCASO
Rotina para cancelar a pré ao mudar o caso do lançamento

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAALTCASO(cCodPre, cModel, cTabela, cCodLanc, cClien, cLoja, cCaso )
Local lRet		:= .F.
Local oModel	:= FWModelActive()
Local aArea		:= GetArea()
Local cQuery	:= ""
Local cQueryRes	:= GetNextAlias()
Local lMesmaPre	:= .F.
Local cTpLanc   := ''

// Verifica se o caso novo também está na mesma pré-fatura, se não estiver, desvincula o lançamento
If 	!Empty(cCodPre)

	//Verifica se o caso está na mesma pré:
	cQuery := " SELECT COUNT(NX1.R_E_C_N_O_) CONTA " + CRLF
	cQuery += "		FROM	" + RetSqlName("NX1") + " NX1" + CRLF
	cQuery += "		WHERE	NX1.NX1_FILIAL 	= '" + xFilial("NX1") +"' "+CRLF
	cQuery += "		AND		NX1.NX1_CPREFT 	= '" + cCodPre + "' " + CRLF
	cQuery += "		AND		NX1.NX1_CCLIEN	= '" + cClien + "' " + CRLF
	cQuery += "		AND		NX1.NX1_CLOJA 	= '" + cLoja + "' " + CRLF
	cQuery += "		AND		NX1.NX1_CCASO 	= '" + cCaso + "' " + CRLF
	cQuery += "		AND		NX1.D_E_L_E_T_ 	= ' '" + CRLF

	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQueryRes, .T., .F. )

	lMesmaPre := (cQueryRes)->CONTA	> 0

	(cQueryRes)->(DbCloseArea())

	If !lMesmaPre //Desvincula do lançamento da pré
		lRet := oModel:ClearField(cModel,cTabela+"_CPREFT")
		If cTabela != "NVV"
			lRet := lRet .And. oModel:ClearField(cModel,cTabela+"_COTAC1")
			lRet := lRet .And. oModel:ClearField(cModel,cTabela+"_COTAC2")
				EndIf

		If cTabela == "NUE"
			lRet := lRet .And. oModel:ClearField(cModel,cTabela+"_VALOR1")
				EndIf
		EndIF

		// Verifica se ainda há mais lançamentos na pré:
		If lRet .AND. (JA144Quant( cCodPre ) <= 1)
			JA202CANPF( cCodPre )
		EndIf

EndIf

Do Case
Case cTabela == "NUE"
	cTpLanc := 'TS'
Case cTabela == "NVY"
	cTpLanc := 'DP'
Case cTabela == "NV4"
	cTpLanc := 'LT'
Case cTabela == "NT1"
	cTpLanc := 'FX'
Case cTabela == "NVV"
	cTpLanc := 'FA'
EndCase

//Verifica e cancela o vinculo do lançamento
JACanVinc(cTpLanc, cCodPre, cCodLanc, !lMesmaPre )

RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JANVELANC
Rotina para consulta padrão de caso , considerando o parâmetro dias de
encerramento do caso e as permissões do participante logado.
Uso Geral.

@param 	cMaster  	Nome do master
@param 	cMaster  	Nome do master
@param  cGrupo		Nome do campo de cliente
@param  cCliente	Nome do campo de cliente
@param  cLoja	    Nome do campo de loja
@param  cCpoLanc	Nome do campo do caso que permite / bloqueia o lançamento
NVE_LANTS / NVE_LANDSP / NVE_LANTAB

@Return cRet	 		Comando para filtro

@sample
@#JANVELANC("NUEMASTER","NUE_CGRPCL","NUE_CCLIEN","NUE_CLOJA","NVE_LANTS") //Não pode ter espaços

@author David Gonçalves Fernandes
@since 07/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JANVELANC(cMaster, cGrupo, cCliente, cLoja, cCpoLanc)
	Local cRet      := "@#@#"
	//Local cLimEnc   := SuperGetMV('MV_JLANC1',,0)
	Local cCasoEnc  := JurGetDados("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_CASOEN")
	Local aArea     := GetArea()
	Local cData     := DtoC(Date())
	Local cCodGrp   := ""
	Local cCodCli   := ""
	Local cFldCli   := ""
	Local cFldLoj   := ""
	Local lSituac   := JurGetDados("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_CASOEN") == "1"
	Local nLanc1    := SuperGetMV('MV_JLANC1',,0)
	Local cTmpAux


	Default cCasoEnc := "2"
	Default cMaster  := "NUEMASTER"
	Default cGrupo   := "NUE_CGRPCL"
	Default cCliente := "NUE_CCLIEN"
	Default cLoja    := "NUE_CLOJA"

	If IsInCallStack("JA144DIVTS")
		cCodGrp := M->&(cGrupo)
		cCodCli := M->&(cCliente)
		cFldCli := M->&(cCliente)
		cFldLoj := M->&(cLoja)

	Else


		oModel := FWModelActive()
		/*
		cRet   := "@#NVE->"+cCpoLanc+" == '1'"
		cRet   += " .AND. NVE->NVE_CCLIEN == '" + oModel:GetValue(cMaster,cCliente) + "'"
		cRet   += " .AND. NVE->NVE_LCLIEN == '" + oModel:GetValue(cMaster,cLoja) + "'@#"
		*/
		cCodGrp := oModel:GetValue(cMaster,cGrupo)
		cCodCli := oModel:GetValue(cMaster,cCliente)
		cFldCli := FwFldGet(cCliente)
		cFldLoj := FwFldGet(cLoja)

	EndIf

	//Filtra casos que permitem lançamento
	cRet   := "@#NVE->"+cCpoLanc+" == '1' "

	Do Case
	Case GetMV('MV_JCASO1') == '1' .And. Empty(cCodCli)
		cRet += ".AND. '1'=='2'  "
	Case GetMV('MV_JCASO1') == '1' .And. !Empty(cCodCli)

		If !Empty(cFldCli) .And. !Empty(cFldLoj)
			cRet += " .AND. NVE->NVE_CCLIEN == '" + cFldCli + "' .AND. NVE->NVE_LCLIEN == '" + cFldLoj + "'"
		ElseIf !Empty(cCodGrp)
			cRet += ".AND. NVE->NVE_CGRPCL == '" + cCodGrp + "'"
		Endif

	Case GetMV('MV_JCASO1') == '2'
		cRet += " .AND. '1'=='1' "
	EndCase

	//Filtra a situação do caso for em andamento ou estiver na permissão

	If !lSituac
		cRet	  += " .AND. ( NVE->NVE_SITUAC == '1' "
		cRet   += " .OR. (NVE->NVE_SITUAC == '2'"
		cRet   += " .AND. NVE->NVE_DTENCE >= '"+ DtoS(JRetDtEnc(Date(),nLanc1,.T.))+"' ))@#"
	Else
		cRet   += "@#"
	EndIf

	RestArea( aArea )

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JQRYNRCNR5
Monta a query de atividades conforme o idioma do caso

@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JQRYNRCNR5(cClien, cLoja, cCaso,cAtiv)
	Local cQuery   := ""
	Local cIdioma  := JurGetDados('NVE',1,xFilial('NVE')+cClien+cLoja+cCaso,'NVE_CIDIO')
	Default cAtiv  := ""

	cQuery := "	SELECT NRC.NRC_COD, NR5.NR5_DESC, NRC.R_E_C_N_O_ NRCRECNO " + CRLF
	cQuery += "   FROM "+RetSqlName("NRC")+" NRC , " + CRLF
	cQuery += "        "+RetSqlName("NR5")+" NR5   " + CRLF
	cQuery += " WHERE NRC.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "   AND NR5.D_E_L_E_T_ = ' ' "+ CRLF
	cQuery += "   AND NRC.NRC_FILIAL = '" + xFilial( "NRC" ) + "'" + CRLF
	cQuery += "   AND NR5.NR5_FILIAL = '" + xFilial( "NR5" ) + "'" + CRLF
	cQuery += "   AND NRC.NRC_COD = NR5.NR5_CTATV " + CRLF
	cQuery += "   AND NR5.NR5_CIDIOM = '"+cIdioma+"' "+ CRLF
	cQuery += "   AND NRC.NRC_COD NOT IN ( "+ CRLF
	cQuery += "   													SELECT NTJ.NTJ_CTPATV "+ CRLF
	cQuery += "   													  FROM "+RetSqlName("NTJ")+" NTJ "+ CRLF
	cQuery += "   													 WHERE NTJ.NTJ_CCONTR IN (  SELECT NUT.NUT_CCONTR "+ CRLF
	cQuery += "   																											  FROM "+RetSqlName("NUT")+" NUT "+ CRLF
	cQuery += "   																											 WHERE NUT.NUT_CCLIEN = '"+cClien+"' "+ CRLF
	cQuery += "   																											   AND NUT.NUT_CLOJA = '"+cLoja+"' "+ CRLF
	cQuery += "   																											   AND NUT.NUT_CCASO = '"+cCaso+"' "+ CRLF
	cQuery += "                                                            AND NUT.D_E_L_E_T_ = ' ' "+ CRLF
	cQuery += "   																										) "+ CRLF
	cQuery += "                                AND NTJ.D_E_L_E_T_ = ' ' "+ CRLF
	cQuery += "   											 ) " + CRLF
	cQuery += "   AND NRC.NRC_ATIVO = '1' " + CRLF

	if cAtiv <> ""
		cQuery += "   AND NRC.NRC_COD = '"+cAtiv+"' "
	EndIf


Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JURNRC
Verifica se o valor do campo de atividade é válido quando o mesmo o
digita no campo

@param 	cMaster  	Fields ou Grid a ser verificado
@Return cCampo	    Campo de participante a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não

@sample
ExistCpo('RD0',M->NTE_CPART,1).AND.JURRD0('NTEDETAIL','NTE_CPART')

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNRC(cMaster, cCpClien, cCpLoja, cCpCaso, cCpAtiv)
	Local lRet     := .F.
	Local aArea    := GetArea()
	Local cAlias   := GetNextAlias()
	Local oModel 	 := FWModelActive()
	Local cClien   := oModel:GetValue(cMaster, cCpClien)
	Local cLoja    := oModel:GetValue(cMaster, cCpLoja)
	Local cCaso    := oModel:GetValue(cMaster, cCpCaso)
	Local cQuery   := JQRYNRCNR5(cClien, cLoja, cCaso)

	cQuery := JQRYNRCNR5(cClien, cLoja, cCaso)
	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	(cAlias)->( dbSelectArea( cAlias ) )
	(cAlias)->( dbGoTop() )

	While !(cAlias)->( EOF() )
		If (cAlias)->NRC_COD == oModel:GetValue(cMaster,cCpAtiv)
			lRet := .T.
			Exit
		EndIf
		(cAlias)->( dbSkip() )
	EndDo

	If !lRet
		JurMsgErro(STR0003)//Não há registro relacionado com este código
	EndIf

	(cAlias)->( dbcloseArea() )
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3NRC
Monta a consulta padrão participantes ativos
Uso Geral.
@param 	cMaster 	Nome da estrutura do modelo de dados
cCpClien 	Nome do campo de cliente do cadastro utilizado
cCpLoja 	Nome do campo de loja
cCpCaso 	Nome do campo de caso

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample
Consulta padrão específica RD0ATV

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURF3NRC(cMaster, cCpClien, cCpLoja, cCpCaso)
	Local lRet     := .F.
	Local aArea    := GetArea()
	Local cQuery   := ""
	Local oModel   := FWModelActive()
	Local cClien   := oModel:GetValue(cMaster, cCpClien)
	Local cLoja    := oModel:GetValue(cMaster, cCpLoja)
	Local cCaso    := oModel:GetValue(cMaster, cCpCaso)
	Local aPesq	   := { "NRC_COD", "NR5_DESC" }

	cQuery := JQRYNRCNR5(cClien, cLoja, cCaso)
	cQuery := ChangeQuery(cQuery, .F.)

	uRetorno := ''

	RestArea( aArea )

	If JurF3Qry( cQuery, 'JURNRC', 'NRCRECNO', @uRetorno, , aPesq )
		NRC->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JURATIV
Retorna a descrição da atividade no idioma do caso
Uso Geral.
@param 	cClien 	Cliente do cadastro utilizado
cLoja 	Código da loja
cCaso 	Código do caso
cAtivi 	Código da Atividade

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURATIV(cClien, cLoja, cCaso, cAtiv)
	Local cRet     := ""
	Local cAlias   := GetNextAlias()
	Local aArea    := GetArea()
	Local cQuery   := ""
	cQuery         := JQRYNRCNR5(cClien, cLoja, cCaso, cAtiv)
	cQuery         := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	(cAlias)->( dbSelectArea( cAlias ) )
	if !Empty( (cAlias)->NR5_DESC )
		cRet := (cAlias)->NR5_DESC
	EndIf
	(cAlias)->( dbcloseArea() )
	RestArea( aArea )

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JAUSAEBILL
Retorna o código do documento, senão, retorna vazio
Uso Geral.
@param 	cClien	Código do cliente
cLoja		Código da loja

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAUSAEBILL(cClien,cLoja)
	Local lRet := ""

	lRet := JurGetDados("NUH",1,xFilial("NUH")+cClien+cLoja,"NUH_UTEBIL") =='1'

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JAEMPEBILL
Retorna o código do documento, senão, retorna vazio
Uso Geral.
@param 	cClien	Código do cliente
cLoja		Código da loja

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAEMPEBILL(cClien,cLoja)
	Local cEmp := ""
	Local cRet := ""

	cEmp := JurGetDados("NUH",1,xFilial("NUH")+cClien+cLoja,"NUH_CEMP")

	If Empty(cEmp) .and. IsInCallStack("JURA148") .and. !IsInCallStack("JA144Ebil")
		cEmp := FwFldGet("NUH_CEMP")
	EndIf

	If !Empty(cEmp)
		cRet := JurGetDados("NRX",1,xFilial("NRX")+cEmp,"NRX_CDOC")
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JAEBILLCPO
Valida se a fase ou tarefa existem para o documento padrão do cliente
Uso Geral.
@param 	cCpClien		Nome do Campo de Cliente
cCpLoja			Nome do Campo de Loja
cCpFase			Nome do Campo de Fase eBilling
cCpTarefa		Nome do Campo de Tarefa eBilling

@Return cRet	 	Re

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAEBILLCPO(cClien, cLoja, cFase, cCodTarefa, cCodAtivEB, lMsg)
Local lret      := .T.
Local aArea     := GetArea()
Local aAreaNRZ  := NRZ->( GetArea() )
Local aAreaNRY  := NRY->( GetArea() )
Local cDocto    := ""
Local cMsg      := ""
Local cSolucao  := ""
Local cCodFaseT := ""
Local cCodFaseF := ""

Default lMsg    := .T.

If !Empty(cClien) .AND. !Empty(cLoja)

	cDocto := JAEMPEBILL(cClien,cLoja)

	If !Empty(cDocto)

		If !Empty(cFase)

			NRY->( dbSetOrder( 1 ) )
			If NRY->( dbSeek( xFilial('NRY') + cDocto ) )

				While !NRY->( EOF() ) .AND. NRY->NRY_CDOC == cDocto
					If AllTrim(NRY->NRY_CFASE) == AllTrim(cFase)
						lRet := .T.
						Exit
					Else
						lRet := .F.
					EndIf
					NRY->( dbSkip() )
				End
			Else
				cSolucao := I18N(STR0138, {RetTitle('NUE_CFASE')}) //"Verifique o valor digitado no campo '#1'."
				lRet:= .F.
			EndIf
		EndIf

		If lRet .And. !Empty(cCodTarefa)

			NRZ->( dbSetOrder( 2 ) )
			If NRZ->( dbSeek( xFilial('NRZ') + cDocto ) )
				cCodFaseF := JAEBILLFAS(cClien, cLoja, cFase)
				While !NRZ->( EOF() ) .AND. NRZ->NRZ_CDOC == cDocto
					If AllTrim(NRZ->NRZ_CTAREF) == AllTrim(cCodTarefa)
						cCodFaseT := JurGetDados("NRY",4,xFilial("NRY")+cDocto+NRZ->NRZ_CFASE, "NRY_COD" )
						lRet := cCodFaseT == cCodFaseF
						If lRet
							Exit
						EndIf
					Else
						cSolucao := I18N(STR0138, {RetTitle('NUE_CTAREF')}) //"Verifique o valor digitado no campo '#1'."
						lRet := .F.
					EndIf
					NRZ->( dbSkip() )
				End
			Else
				lRet:= .F.
			EndIf
		EndIf

		If lRet .And. !Empty(cCodAtivEB)
			NS0->(dbSetOrder(2))
			If !NS0->(MSSeek(xFilial("NS0")+cDocto+cCodAtivEB))
				cSolucao := I18N(STR0138, {RetTitle('NUE_CTAREB')}) //"Verifique o valor digitado no campo '#1'."
				lRet:= .F.
			EndIf
		EndIf

		If !lRet
			cMsg := STR0003 //Não há registro relacionado com este código
		EndIf
	Else
		lRet := .F.
		cMsg := STR0004 //"A Empresa de Ebilling não foi definida no cadastro do cliente
		cSolucao := I18N(STR0139, {RetTitle('NUE_CCLIEN')+" '"+cClien+"'" , RetTitle('NUE_CLOJA')+" '"+cLoja+"'" }) //"Verifique o cadastro de cliente se o #1 e #2 utiliza empresa e-billing."
	EndIf

Else
	lRet := .F.
	cMsg := STR0005 //"Dados do cliente não preenchidos"
	cSolucao := I18N(STR0140, {RetTitle('NUE_CCLIEN'), RetTitle('NUE_CLOJA')})
EndIf

If !lRet .And. lMsg
	JurMsgErro(cMsg, , cSolucao)
EndIf

RestArea(aArea)
RestArea(aAreaNRZ)
RestArea(aAreaNRY)

Return lret



//-------------------------------------------------------------------
/*/{Protheus.doc} JAEBILLFAS
Verifica a fase e-billing
Uso Geral.

@param 	cClien	Código de Cliente
@param  cLoja	Código da loja
@param  cFase	Código da fase

@Return cRet	Código sequencial da fase

@author Juliana Iwayama Velho
@since 27/05/1
@version 1.0
/*/
//-------------------------------------------------------------------
function JAEBILLFAS(cClien, cLoja, cFase)
	Local cRet   	:= ''
	Local aArea     := GetArea()
	Local aAreaNRY  := NRY->( GetArea() )
	Local cDocto 	:= ""

	if !Empty(cClien) .AND. !Empty(cLoja)

		cDocto := JAEMPEBILL(cClien,cLoja)

		if !Empty(cDocto)

			If !Empty(cFase)

				NRY->( dbSetOrder( 1 ) )
				If NRY->( dbSeek( xFilial('NRY') + cDocto ) )

					While !NRY->( EOF() ) .AND. NRY->NRY_CDOC == cDocto
						If AllTrim(NRY->NRY_CFASE) == AllTrim(cFase)
							cRet := NRY->NRY_COD
							Exit
						EndIf
						NRY->( dbSkip() )
					End
				EndIf
			EndIf
		EndIf
	EndIf

	RestArea(aArea)
	RestArea(aAreaNRY)

return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JAEBILLATV
Verifica a atividade do e-billing
Uso Geral.

@param 	cClien	Código de Cliente
@param  cLoja	Código da loja
@param  cAtiv	Código da atividade

@Return cRet	Código sequencial da fase

@author Felipe Bonvicini Conti
@since 14/09/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAEBILLATV(cClien, cLoja, cAtiv)
	Local lRet   := .F.
	Local cDocto := ""

	If !Empty(cClien) .AND. !Empty(cLoja) .And. !Empty(cAtiv)

		cDocto := JAEMPEBILL(cClien, cLoja)
		If !Empty(cDocto)
			lRet := !Empty(JurGetDados('NS0',2,xFilial('NS0') + cDocto + cAtiv, 'NS0_CATIV'))
		EndIf

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JASelOpcao
Cria a tela para definir qual a ação a realizar nos time-sheets
@param 	cCampo	"NUE_DATIVI" ou "NUE_DCASO"
@Return lRet	 	.T./.F. As informações são válidas ou não

@author David G. Fernandes
@since 22/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JASelOpcao(cCampo, aCoord, cTitle, cTitCampo)
	Local cRet  := ''
	Local aInfo	:= nil
	Local aArea := GetArea()
	Local dRet  := ctod('')
	Local cTipoAlt := CriaVar(cCampo)
	Local oDlg, oBtnOk, oBtnCan
	Local oCmbValor
	Local oGetValor
	Local oPnlTop, oPnlBtn, oPnlBtnR, oPnlBtnL
	Local aItems    := {}

	Default cTitle		:=  STR0006

	aInfo := AVSX3(cCampo)
	if !Empty(aInfo[5]) .And. Empty(cTitCampo)
		cTitCampo  := aInfo[5]
	EndIf
	if !Empty(aInfo[12])
		aItems  := StrToArray( aInfo[12], ';' )
	EndIf

	ParamType 1 Var aCoord  As Array Optional Default { 0, 0, 100, 240 }

	Define MsDialog oDlg FROM aCoord[1], aCoord[2] To aCoord[3], aCoord[4] Title cTitle Pixel Of oMainWnd

	oPnlTop       := tPanel():New(0,0,'',oDlg,,,,,,0,25)
	oPnlBtn       := tPanel():New(0,0,'',oDlg,,,,,,0,20)
	oPnlTop:Align := CONTROL_ALIGN_TOP
	oPnlBtn:Align := CONTROL_ALIGN_BOTTOM

	oPnlBtnR      := tPanel():New(0,0,'',oPnlBtn,,,,,,35,0)
	oPnlBtnL      := tPanel():New(0,0,'',oPnlBtn,,,,,,35,0)
	oPnlBtnR:Align:= CONTROL_ALIGN_RIGHT
	oPnlBtnL:Align:= CONTROL_ALIGN_RIGHT

	oSayTipoAlt := tSay():New(01,03,{||cTitCampo},oPnlTop,,,,,,.T.,,,50,10)
	oSayTipoAlt:lWordWrap   := .T.
	oSayTipoAlt:lTransparent:= .T.

	if !Empty(aInfo[12])
		oCmbValor := TComboBox():New(10,03,{|u|IIf(PCount()>0,cTipoAlt:=u,cTipoAlt)},;
			aItems,60,10,oPnlTop,,{||/*Ação*/},,,,.T.,,,,,,,,,'cTipoAlt')
	Else
		if !Empty(aInfo[8])
			oGetValor := TGet():New(10,03,{|u|IIf(PCount()>0,cTipoAlt:=u,cTipoAlt)},oPnlTop,100,010,;
				/*"@!"*/,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,aInfo[8]/*F3*/,'cTipoAlt',,,,.T. )
		else
			oGetValor := TGet():New(10,03,{|u|IIf(PCount()>0,cTipoAlt:=u,cTipoAlt)},oPnlTop,100,010,;
				/*"@!"*/,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,,'cTipoAlt',,,, )
		EndIf
	EndIf

	//	oCmbTipoAlt := TJurPnlCampo():New(01,03,50,22,oPnlTop,cTitCampo,cCampo,{||  },{||  },,,)
	//Action ( IIf( ApMsgYesNo(STR0033) ,( dRet := ctod(''), oDlg:End() ), .F.) )
	//	@ 03,03 Button oBtnOk  Prompt STR0007 Size 30,10 Pixel Of oPnlBtnL Action ( cRet := cTipoAlt , oDlg:End() )
	//	@ 03,03 Button oBtnOk  Prompt STR0007 Size 30,10 Pixel Of oPnlBtnL Action (  IIf(Empty(cTipoAlt),jurmsgerro(cTipoAlt,STR0009), (cRet := cTipoAlt , oDlg:End()) ) )
	@ 03,03 Button oBtnOk  Prompt STR0007 Size 30,10 Pixel Of oPnlBtnL Action (  iif(Empty(cTipoAlt),(jurmsgerro(STR0010,STR0009),cRet := ''), (cRet := cTipoAlt , oDlg:End()) ) )
	@ 03,03 Button oBtnCan Prompt STR0008 Size 30,10 Pixel Of oPnlBtnR Action ( cRet :=          ''       , oDlg:End()  )

	Activate MsDialog oDlg Centered

	RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA144QNT0
Monta a query para relacionar os contratos envolvidos do caso ao efetuar lançamentos

@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAQRYNT0(cClien, cLoja, cCaso)
	Local cQuery   := ""

	cQuery := "		SELECT NT0.NT0_FILIAL, NT0.NT0_COD, NT0.NT0_NOME,                                                                                "  + CRLF
	cQuery += "		       NT0.NT0_CCLIEN, NT0.NT0_CLOJA,                                                                                            "  + CRLF
	cQuery += "	       NT0.R_E_C_N_O_ NT0RECNO                                                                                                     "  + CRLF
	cQuery += "	  FROM "+RetSqlName("NT0")+" NT0                                                                                                   "  + CRLF
	cQuery += "	 WHERE NT0.D_E_L_E_T_ = ' '                                                                                                         "  + CRLF
	cQuery += "	   AND NT0.NT0_FILIAL = '" + xFilial( "NT0" ) + "'                                                                                 "  + CRLF
	cQuery += "	   AND NT0.NT0_COD IN ( SELECT NW3_CCONTR                                                                                          "  + CRLF
	cQuery += "	                          FROM "+RetSqlName("NW3")+" NW3                                                                           "  + CRLF
	cQuery += "	                         WHERE NW3.D_E_L_E_T_ = ' '                                                                                 "  + CRLF
	cQuery += "	                           AND NW3.NW3_FILIAL = '" + xFilial( "NW3" ) + "'                                                         "  + CRLF
	cQuery += "	                           AND NW3.NW3_CJCONT IN (SELECT NW3_CJCONT                                                                "  + CRLF
	cQuery += "	                                                    FROM "+RetSqlName("NW3")+" NW3_2                                               "  + CRLF
	cQuery += "	                                                   WHERE NW3_2.NW3_CCONTR IN ( SELECT NUT.NUT_CCONTR                               "  + CRLF
	cQuery += "	                                                                                 FROM "+RetSqlName("NUT")+" NUT                    "  + CRLF
	cQuery += "	                                                                                WHERE NUT.D_E_L_E_T_ = ' '                          "  + CRLF
	cQuery += "	                                                                                  AND NUT.NUT_FILIAL = '" + xFilial( "NUT" ) + "'  "  + CRLF
	cQuery += "	                                                                                  AND NUT.NUT_CCLIEN = '" + cClien + "'            "  + CRLF
	cQuery += "	                                                                                  AND NUT.NUT_CLOJA  = '" + cLoja  + "'            "  + CRLF
	cQuery += "	                                                                                  AND NUT.NUT_CCASO  = '" + cCaso  + "')           "  + CRLF
	cQuery += "	                                                  )                                                                                "  + CRLF
	cQuery += "	                        )                                                                                                          "  + CRLF

Return cQuery
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144QNT0
Monta a consulta padrão de contratos envolvidos para o lançamento
@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAF3NT0(cClien, cLoja, cCaso)
	Local lRet     := .F.
	Local aArea    := GetArea()
	Local cQuery   := ''

	cQuery := JAQRYNT0( cClien, cLoja, cCaso )

	cQuery := ChangeQuery(cQuery, .F.)

	uRetorno := ''

	RestArea( aArea )

	If JurF3Qry( cQuery, 'JURNT0', 'NT0RECNO', @uRetorno )
		NT0->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA144QNT0
Valida o contrato envolvido ao vincluar o contrato ao lançamento (digitando o código)
@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAVLDNT0(cMaster, cCpClien, cCpLoja, cCpCaso, cCpContr)
	Local lRet     := .F.
	Local aArea    := GetArea()
	Local cQuery   := ''
	Local cAlias   := GetNextAlias()
	Local oModel   := FWModelActive()
	Local cClien   := oModel:GetValue(cMaster, cCpClien)
	Local cLoja    := oModel:GetValue(cMaster, cCpLoja)
	Local cCaso    := oModel:GetValue(cMaster, cCpCaso)

	cQuery := JA144QNT0(cClien, cLoja, cCaso )

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	(cAlias)->( dbSelectArea( cAlias ) )
	(cAlias)->( dbGoTop() )

	While !(cAlias)->( EOF() )
		If (cAlias)->NT0_COD == oModel:GetValue(cMaster,cCpContr)
			lRet := .T.
			Exit
		EndIf
		(cAlias)->( dbSkip() )
	EndDo

	If !lRet
		JurMsgErro(STR0003) //Verificar????
	EndIf

	(cAlias)->( dbcloseArea() )
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurMotWO
Cria a tela para incluir o Motivo de Envio o cancelamento de WO
@param 	cCampo		campo referente a operação "NUF_OBSEMI" ou "NUF_OBSCAN"
@param 	cTitle		titulo da janela
@param	cTitObs		Titulo do campo observação

@Return aRet	 Array com as informações Observação e Codigo do Motivo de WO

@author Luciano Pereira dos Santos
@since 26/09/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurMotWO(cCpoObs, cTitle, cTitObs )
Local lRet      := .F.
Local aRet      := {}
Local cF3       := ""
Local lMot      := .F.
Local lObs      := .F.
Local bTitulo   := { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo)), AllTrim(X3Titulo()) }
Local oLayer    := FWLayer():new()
Local oMainColl := Nil

Local oDlg      := Nil
Local oCod      := Nil
Local cCod      := Criavar( 'NXV_COD', .F. )
Local oObs      := Nil
Local cObs      := Criavar( 'NUF_OBSEMI', .F. )
Local oMot      := Nil
Local cMot      := Criavar( 'NXV_DESC', .F. )

Default cTitle  := STR0045 // "Observação - W0"
Default cCpoObs := "NUF_OBSEMI"
Default cTitObs := Eval(bTitulo, cCpoObs)  //título

If cCpoObs == "NUF_OBSEMI"
	cCodWO  := 'NUF_CMOTEM'
	cMotivo := 'NUF_DMOTEM'
	cF3     := "NXVEMI"

ElseIf cCpoObs == "NUF_OBSCAN"
	cCodWO  := 'NUF_CMOTCA'
	cMotivo := 'NUF_DMOTCA'
	cF3     := "NXVCAN"
EndIf

lMot := X3OBRIGAT( cCodWO )
lObs := X3OBRIGAT( cCpoObs )

DEFINE MSDIALOG oDlg TITLE cTitle FROM 0,0 TO 200, 480 PIXEL // "Observação - W0"

oLayer:init(oDlg,.F.) //Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
oLayer:addCollumn("MainColl",100,.F.) //Cria as colunas do Layer
oMainColl := oLayer:GetColPanel( 'MainColl' )

oCod := TJurPnlCampo():New(005,005, 40, 22, oMainColl, , cCodWO, {|| }, {|| },,,,cF3)
oCod:SetChange({|| (cCod := oCod:Valor, oMot:Valor := JurGetDados("NXV",1,xFilial("NXV")+cCod,"NXV_DESC"), oMot:Refresh()) })
oCod:oCampo:bValid := {|| JurVldMot("1", lMot, lObs, cF3, cCod, cObs) }

oMot := TJurPnlCampo():New(005,055, 170, 22, oMainColl, , cMotivo, {|| }, {|| },,,.F.,)

oObs := TJurPnlCampo():New(035,005, 220, 22, oMainColl, cTitObs, cMotivo, {|| }, {|| },,,,)
oObs:SetChange({|| (cObs := oObs:Valor)})

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,;
															{||Iif(JurVldMot("2", lMot, lObs, cF3, cCod, cObs),(aRet :={cObs, cCod}, oDlg:End()),.F.)},;
															{|| (oDlg:End())}, , /*aButtons*/,/*nRecno*/,/*cAlias*/, .F., .F.,.F.,.T.,.F. )

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurVldMot
Rotina de validação da tela para incluir o Motivo de Envio / Cancelamento de WO
JurMotWO.

@Return lRet

@author Luciano Pereira dos Santos
@since 27/09/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurVldMot( cOrig, lMot, lObs, cF3, cCod, cObs)
Local lRet := .T.

Default cCod := ""
Default cObs := ""

Do Case
Case cOrig = "1"
	If !Empty(cCod)
		If cF3 == "NXVEMI"
			If JurGetDados("NXV", 1 , xFilial("NXV") + cCod , "NXV_TIPO") != '1'
				ApMsgStop(STR0043) //"Por favor, informe um código de motivo válido para emissão de WO."
				lRet := .F.
			EndIf
		Else
			If JurGetDados("NXV", 1 , xFilial("NXV") + cCod , "NXV_TIPO") != '2'
				ApMsgStop(STR0046) //"Por favor, informe um código de motivo válido para cancelamento de WO."
				lRet := .F.
			EndIf
		EndIf
	EndIf

Case cOrig = "2"
	If lMot .and. Empty(cCod)
		If cF3 == "NXVEMI"
			ApMsgStop(STR0043) //"Por favor, informe um código de motivo válido para emissão de WO."
		Else
			ApMsgStop(STR0046) //"Por favor, informe um código de motivo válido para cancelamento de WO."
		EndIf
		lRet := .F.
	EndIf

	If lRet
		If lObs
			If Empty(cObs)
				ApMsgStop(STR0044) //"Por favor, informe o campo de observação antes de confirmar."
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndCase

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JAWOInclui
Cria o registro de WO para utilizar no WO caso e vincular aos lançamentos
Após utilizar a rotina é preciso chamar o ConfirmSX8

@Param aObs	 Array com as informações de Codigo do Motivo e Observação, 
				também com o participante do ajuste caso seja via REST.

@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAWOInclui(aOBS)
	Local aArea    := GetArea()
	Local aAreaNUF := NUF->(GetArea())
	Local cWoCodig := GetSxEnum('NUF', 'NUF_COD')

	RecLock( 'NUF', .T. )
	NUF->NUF_FILIAL := xFilial('NUF')
	NUF->NUF_COD    := cWoCodig
	NUF->NUF_SITUAC :=  '1'
	NUF->NUF_DTEMI  :=  Date()
	NUF->NUF_USREMI :=  Iif(JurIsRest(), aOBS[3], __cUserId)
	NUF->NUF_OBSEMI :=  aOBS[1]
	NUF->NUF_CMOTEM :=  aOBS[2]
	NUF->NUF_PERFAT := 100.00
	NUF->(MsUnlock())

	RestArea( aAreaNUF )
	RestArea( aArea )

Return cWoCodig
//-------------------------------------------------------------------
/*/{Protheus.doc} JAWOCasInc
Inclui um registro no WO caso com os dados informados
Após utilizar a rotina é preciso chamar o ConfirmSX8
@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAWOCasInc(cWoCodig, cClien, cLoja, cCaso, cMoeda, nValorCaso)
	Local aArea     := GetArea()
	Local aAreaNUG  := NUG->(GetArea())
	Local cWoCasCod  := GetSxEnum('NUG', 'NUG_COD')

	RecLock( 'NUG', .T. )
	NUG->NUG_FILIAL  := xFilial('NUG')
	NUG->NUG_COD     := cWoCasCod
	NUG->NUG_CWO     := cWoCodig
	NUG->NUG_CCLIEN  := cClien
	NUG->NUG_CLOJA   := cLoja
	NUG->NUG_CCASO   := cCaso
	NUG->NUG_CMOEDA  := cMoeda
	NUG->NUG_VALOR   := nValorCaso
	NUG->(MsUnlock())

	RestArea( aAreaNUG )
	RestArea( aArea )

Return Nil
//-------------------------------------------------------------------
/*/{Protheus.doc} JAWOLancto
Envia os Lanctos Tabelados Filtradas para WO utilizando a barra de progresso.
@param 	cTipo		Tipo do WO - 1 - Time-Sheet, 2 - Despesas, 3 - Tabelado
aOBS		Array contendo a Observação e o codigo do motivo para o WO
cFiltro     Filtro para envio dos lançamentos
cDefFiltro	Diltro Default da tela que chama a rotina, caso haja
@Return ncountWO	Retorna a quantidade de lançamentos que sofreram WO

@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAWOLancto(nTipo, /*aCampos,*/ aOBS, cFiltro, cDefFiltro, cAliasTmp)
	Local nRet

	Processa( { || nRet := JAWOLancR(nTipo, /*aCampos,*/ aOBS, cFiltro, cDefFiltro, cAliasTmp) } , STR0029, STR0042, .F. )  //'Aguarde'###  "Enviando lançamentos para WO"

Return nRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JAWOLancR
Envia os Lanctos Tabelados Filtradas para WO
@param 	cTipo		Tipo do WO - 1 - Time-Sheet, 2 - Despesas, 3 - Tabelado
aOBS		Array contendo a Observação e o codigo do motivo para o WO
cFiltro     Filtro para envio dos lançamentos
cDefFiltro	Diltro Default da tela que chama a rotina, caso haja
@Return ncountWO	Retorna a quantidade de lançamentos que sofreram WO

@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAWOLancR(nTipo, /*aCampos,*/ aOBS, cFiltro, cDefFiltro, cAliasTmp)
	Local aCampos    := {}
	Local cCaso      := ""
	Local cClien     := ""
	Local cLoja      := ""
	Local cWoCodig   := ""
	Local cCodWOLD   := "" 
	Local cPartWOLD  := ""
	Local cMotWOLD   := ""
	Local cObsWOLD   := "" 
	Local nValorCaso := ""
	Local nCountWO   := 0

	Local aArea      := {}
	Local aAreaWO    := {}
	Local cAliasVinc := ""
	Local cCpCaso    := ""
	Local cCpClien   := ""
	Local cCpCodigo  := ""
	Local cCpLoja    := ""
	Local cCpMoeda   := ""
	Local cCpSituac  := ""
	Local cCpValor   := ""
	Local cCpVinculo := ""
	Local cCpCodLD   := ""
	Local cCpPartLD  := ""
	Local cCpMtWOLD  := ""
	Local cCpObWOLD  := ""
	Local aPrefat	 := {}		 	// Guarda o número da pré-fatura para mudar status.
	Local cAlias	 := ""			// Alias do lançamento (Original)
	Local cAliasFil	 := ""			// Alias da tabela de filtro
	Local lFind		 := .F.
	Local lIsRest    := JurIsRest() //Indica que o processo do WO é a partir do REST / Integração com a tela de Revisão do LD

	Local aIncLanc	 := Array(10)  // Array com os dados adicionais para incluir o vinculo do WO

	Local cTpLanc	 := ""
	Local aPfLog	 := {}
	Local cMsgLog	 := ""
	Local cCpPreFt	 := ""
	local cPrefat	 := ""
	Local aDespesas  := {}
	Local nI         := 0
	Local cMoedaNac  := GetMv('MV_JMOENAC',,"01") // Gravação no caso de valores referentes a despesas.
	Local nRegAtu, lHaRegParaWO

	Default cDefFiltro := ""

/* Contabilização movida da função JAWOLancR() para a função JAWODspNWZ(). */

If lIsRest //Tratamento para os campos novos preenchidos pela Revisão no LD

	AAdd(aCampos, {"NUE_CCLIEN","NUE_CLOJA","NUE_CCASO" ,"NUE_CMOEDA","NUE_VALOR" ,"NUE_SITUAC","NUE_COD", ""   ,;
					""          , ""      , "NUE_DATATS", "NUE_CPART1" , "NUE_CPREFT",;
					"NUE_CDWOLD", "NUE_PARTLD", "NUE_CMOTWO", "NUE_OBSWO"} ) //Time Sheet
	
	AAdd(aCampos, {"NVY_CCLIEN","NVY_CLOJA","NVY_CCASO" ,"NVY_CMOEDA","NVY_VALOR" ,"NVY_SITUAC","NVY_COD", ""   ,;
					""          , ""      , "NVY_DATA"  , ""			  , "NVY_CPREFT",;
					"NVY_CDWOLD", "NVY_PARTLD", "NVY_CMOTWO", "NVY_OBSWO"} ) //Despesas

	AAdd(aCampos, {"NV4_CCLIEN","NV4_CLOJA","NV4_CCASO" ,"NV4_CMOEH" ,"NV4_VLHFAT","NV4_SITUAC","NV4_COD", "NUE",;
					"NUE_CLTAB" ,"NUE_COD", "NV4_DTCONC", "NV4_CPART"  , "NV4_CPREFT",;
					"NV4_CDWOLD", "NV4_PARTLD", "NV4_CMOTWO", "NV4_OBSWO"} ) //Tabelados

Else

	AAdd(aCampos, {"NUE_CCLIEN","NUE_CLOJA","NUE_CCASO" ,"NUE_CMOEDA","NUE_VALOR" ,"NUE_SITUAC","NUE_COD", ""   ,;
		""          , ""      , "NUE_DATATS", "NUE_CPART1" , "NUE_CPREFT"} ) //Time Sheet

	AAdd(aCampos, {"NVY_CCLIEN","NVY_CLOJA","NVY_CCASO" ,"NVY_CMOEDA","NVY_VALOR" ,"NVY_SITUAC","NVY_COD", ""   ,;
		""          , ""      , "NVY_DATA"  , ""			  , "NVY_CPREFT" } ) //Despesas

	AAdd(aCampos, {"NV4_CCLIEN","NV4_CLOJA","NV4_CCASO" ,"NV4_CMOEH" ,"NV4_VLHFAT","NV4_SITUAC","NV4_COD", "NUE",;
		"NUE_CLTAB" ,"NUE_COD", "NV4_DTCONC", "NV4_CPART"  , "NV4_CPREFT"  } ) //Tabelados

EndIf

	cAlias     := SubStr(aCampos[nTipo][1],1,3)

	If Empty(cAliasTmp)
		cAliasFil := cAlias

		cFiltro		:= cFiltro + " .AND. " + cAliasFil + "_FILIAL = '" + xFilial( cAliasFil ) + "'"
		cAux		:= &( '{|| ' + cFiltro + ' }')
		(cAliasFil)->( dbSetFilter( cAux, cFiltro ) )
	Else
		cAliasFil := cAliasTmp
	EndIf

	aArea      := GetArea()
	aAreaWO    := (cAlias)->( GetArea() )         //Tabela original

	cCpClien   := aCampos[nTipo][01] //- Cliente
	cCpLoja    := aCampos[nTipo][02] //- Loja
	cCpCaso    := aCampos[nTipo][03] //- Caso
	cCpMoeda   := aCampos[nTipo][04] //- Moeda
	cCpValor   := aCampos[nTipo][05] //- Valor
	cCpSituac  := aCampos[nTipo][06] //- Situação
	cCpCodigo  := aCampos[nTipo][07] //- Cód do Lançamento
	cAliasVinc := aCampos[nTipo][08] //- Alias
	cCpVinculo := aCampos[nTipo][09] //- Cód do Lançamento
	cCpVincCod := aCampos[nTipo][10] //- Cód do Lançamento
	cCpDtlanc  := aCampos[nTipo][11] //- Data do Lançamento
	cCpPartic  := aCampos[nTipo][12] //- Participante do Lançamento
	cCpPreFt	 := aCampos[nTipo][13] //- Pre Fatura


	(cAliasFil)->( dbSetOrder(2) )// ordena pelo cliente / loja /caso - tem que criar um WO por cliente
	(cAliasFil)->( dbgotop() )

	cClien := (cAliasFil)->&(cCpClien)
	cLoja  := (cAliasFil)->&(cCpLoja)
	cCaso  := (cAliasFil)->&(cCpCaso)
	cMoeda := (cAliasFil)->&(cCpMoeda)

If lIsRest
	cCpCodLD   := aCampos[nTipo][14] //- Código do WO no Legal Desk
	cCpPartLD  := aCampos[nTipo][15] //- Participante do WO no Legal Desk
	cCpMtWOLD  := aCampos[nTipo][16] //- Código do Motivo de WO no Legal Desk
	cCpObWOLD  := aCampos[nTipo][17] //- Observação de WO no Legal Desk

	cCodWOLD   := (cAliasFil)->&(cCpCodLD)
EndIf

	BEGIN TRANSACTION

		If !((cAliasFil)->( EOF() ))
			//Adiciona na NUF
			//Cria o número do WO
			nValorCaso := 0
			Do Case
			Case nTipo == 1
				cTpLanc	:= STR0095 //'TimeSheet'
			Case nTipo == 2
				cTpLanc	:= STR0096 //"Despesas"
			Case nTipo == 3
				cTpLanc	:= STR0097 // "Serviço Tabelado"
			EndCase

			AutoGrLog( I18N(STR0101 +CRLF,{cTpLanc} ) )  //#"Inclusão de WO - #1. "

		EndIf

		While !((cAliasFil)->( EOF() ))
			lFind := .F.
			lWO   := .F.

			cPrefat := (cAlias)->&(cCpPreFt)

			If lIsRest
				aObs     := {(cAliasFil)->&(cCpObWOLD), (cAliasFil)->&(cCpMtWOLD), (cAliasFil)->&(cCpPartLD)}
			EndIf

			If !Empty(cPrefat) //.And. !lIsJ202
		
				If NX0->(dbSeek(xFilial('NX0') + cPreFat) )
					If NX0->NX0_SITUAC $ '2|3'  //Pré-Fatura alterável

						RecLock("NX0",.F.)
						NX0->NX0_SITUAC := '3'
						NX0->NX0_USRALT := JurUsuario(__CUSERID)
						NX0->NX0_DTALT	:= date()
						NX0->(MsUnlock())

						lWO := .T.

					ElseIf NX0->NX0_SITUAC == '4'	// <- 'Definitivo' ->

						AutoGrLog( I18N(STR0100 +CRLF,{(cAliasFil)->&(cCpCodigo), cPrefat, JurSitGet(NX0->NX0_SITUAC)}) ) //<- I18N("Não foi possível efetuar o WO do lançamento #1 esta em pré-fatura #2 com situação #3."

						(cAliasFil)->( dbSkip() )
						LOOP
					ElseIf NX0->NX0_SITUAC $ '5|6|7|9|A|B' //Emitir Minuta | Minuta Emitida | Minuta Cancelada | Minuta Sócio | Minuta Sócio Emitida | Minuta Sócio Cancelada

						AutoGrLog( I18N(STR0099 + CRLF,{(cAliasFil)->&(cCpCodigo), cPrefat, JurSitGet(NX0->NX0_SITUAC)}) ) //<- I18N("Não foi possível efetuar o WO do lançamento #1 esta em minuta #2 com situação #3."

						(cAliasFil)->( dbSkip() )
						LOOP
					ElseIf NX0->NX0_SITUAC $ 'C|D|E|F' .And. lIsRest //Em Revisão|Revisada|Revisada com Restrições|Aguardando Sincronização
						lWO := .T.
					EndIf
				EndIf

				If Empty(cWoCodig) .And. lWO
					cWoCodig   := JAWOInclui(aOBS)
				EndIf
			Else
				If Empty(cWoCodig)
					cWoCodig   := JAWOInclui(aOBS)
				EndIf

			EndIf

			//Se mudar o cliente, adiciona novo WO na NUF
			If (cAliasFil)->&(cCpClien) != cClien .OR. (cAliasFil)->&(cCpLoja) != cLoja
				If nTipo <> 2
					JAWOCasInc(cWoCodig, cClien, cLoja, cCaso, cMoeda, 0) // A especificação diz para demais lançamentos diferentes de desesas o valor deverá estar zerado.
				EndIf
				//Grava a tabela NWZ para Despesas
				If nTipo == 2
					JAWODspNWZ(cWoCodig)
				EndIf

				cWoCodig   := JAWOInclui(aOBS)
				nValorCaso := 0
				cClien     := (cAliasFil)->&(cCpClien)
				cLoja      := (cAliasFil)->&(cCpLoja)
				cCaso      := (cAliasFil)->&(cCpCaso)
				Iif(lIsRest, cCodWOLD   := (cAliasFil)->&(cCpCodLD), )
			EndIf

			If (cAliasFil)->&(cCpClien) != cClien .OR. (cAliasFil)->&(cCpLoja) != cLoja .OR. (cAliasFil)->&(cCpCaso) != cCaso

				//Se mudar o caso, grava o total do caso e zera o valor do WO para o caso
				If nTipo <> 2
					JAWOCasInc(cWoCodig, cClien, cLoja, cCaso, cMoeda, 0) // A especificação diz para demais lançamentos diferentes de desesas o valor deverá estar zerado.
				EndIf
				nValorCaso := 0
				cClien     := (cAliasFil)->&(cCpClien)
				cLoja      := (cAliasFil)->&(cCpLoja)
				cCaso      := (cAliasFil)->&(cCpCaso)
				Iif(lIsRest, cCodWOLD   := (cAliasFil)->&(cCpCodLD), )
			EndIf
	
			If (Iif(lIsRest, (cAliasFil)->&(cCpCodLD) != cCodWOLD, .F.))
				If nTipo <> 2
					JAWOCasInc(cWoCodig, cClien, cLoja, cCaso, cMoeda, 0) // A especificação diz para demais lançamentos diferentes de desesas o valor deverá estar zerado.
				EndIf
				//Grava a tabela NWZ para Despesas
				If nTipo == 2
					JAWODspNWZ(cWoCodig)
				EndIf
				nValorCaso := 0
				cWoCodig   := JAWOInclui(aOBS)
				cCodWOLD   := (cAliasFil)->&(cCpCodLD)
			EndIf

			//Incluir na tabela de utilização do Lançamento:
			aIncLanc[1] := (cAliasFil)->&(cCpClien) //cliente
			aIncLanc[2] := (cAliasFil)->&(cCpLoja)  //loja
			aIncLanc[3] := (cAliasFil)->&(cCpCaso)  // caso
			aIncLanc[4] := (cAliasFil)->&(cCpMoeda) // Moeda do lançamento

			If cAlias $ "NUE"
				aIncLanc[5] := (cAliasFil)->NUE_VALORH  // Valor
			Else
				aIncLanc[5] := (cAliasFil)->&(cCpValor) // Valor
			EndIf

			If cAlias $ "NV4"
				aIncLanc[6] := (cAliasFil)->NV4_DTCONC   //data de conclusão do Tabelado
			Else
				aIncLanc[6] := (cAliasFil)->&(cCpDtlanc) //data de inclusão do Lançamento
			EndIf

			If  cAlias $ "NUE|NV4"
				aIncLanc[7] := (cAliasFil)->&(cCpPartic) // participante
			Else
				aIncLanc[7] := ""
			EndIf
			If cAlias $ "NUE"
				aIncLanc[8] := (cAliasFil)->NUE_TEMPOR // Hora frac revisada
				aIncLanc[9] := (cAliasFil)->NUE_TEMPOL // Hora frac lançada
			Else
				aIncLanc[8] := 0
				aIncLanc[9] := 0
			EndIf
			If cAlias $ "NVY"
				aIncLanc[10] := (cAliasFil)->NVY_CTPDSP // codigo do tipo de despesa
			Else
				aIncLanc[10] := ""
			EndIf

			JAUsaLanc(cAlias, (cAliasFil)->&(cCpCodigo), '3', cWoCodig, __cUserId, aIncLanc)

			If nTipo == 2 // Gravação de valores referentes a despesas agrupados por moeda no campo NUG_VALOR.
				//                           Cliente                   Loja                      Caso                      Moeda
				nI := Ascan(aDespesas,{|x| x[1] == aIncLanc[1] .And. x[2] == aIncLanc[2] .And. x[3] == aIncLanc[3] .And. x[4] == aIncLanc[4]})
				If nI == 0           // Cliente     Loja        Caso        Moeda       Valor
					Aadd(aDespesas,{aIncLanc[1],aIncLanc[2],aIncLanc[3],aIncLanc[4],aIncLanc[5],cWoCodig})
				Else
					aDespesas[nI,5] += aIncLanc[5] // VAlor
				EndIf
			EndIf

			//Inclui os lançamentos vinculados para WO. Por ex Tabelado vinculado em TS
			If !Empty(cAliasVinc) .AND. !Empty(cCpVinculo)
				cFiltro := ""
				cFiltro	+= cAliasVinc + "_CCLIEN == '" + (cAliasFil)->&(cCpClien) + "' .AND. "
				cFiltro	+= cAliasVinc + "_CLOJA   == '" + (cAliasFil)->&(cCpLoja)  + "' .AND. "
				cFiltro	+= cAliasVinc + "_CCASO   == '" + (cAliasFil)->&(cCpCaso)  + "' .AND. "
				cFiltro	+= cCpVinculo + " == '" + (cAliasFil)->&(cCpCodigo) + "'"

				cAux := &( '{|| ' + cFiltro + ' }')

				(cAliasVinc)->( dbSetFilter( cAux, cFiltro ) )
				(cAliasVinc)->( dbSetOrder(1) )// ordena pelo Código do Lancto
				(cAliasVinc)->( dbgotop() )

				While !((cAliasVinc)->( EOF() ))

					aIncLanc[1] := (cAliasVinc)->&(cCpClien) //cliente
					aIncLanc[2] := (cAliasVinc)->&(cCpLoja)  //loja
					aIncLanc[3] := (cAliasVinc)->&(cCpCaso)  // caso
					aIncLanc[4] := (cAliasvinc)->&(cCpMoeda) // Moeda do lançamento
					If cAlias $ "NUE"
						aIncLanc[5] := (cAliasVinc)->NUE_VALORH   // Valor
					Else
						aIncLanc[5] := (cAliasVinc)->&(cCpValor)  // Valor
					EndIf

					If cAlias $ "NV4"
						aIncLanc[6] := (cAliasVinc)->NV4_DTCONC   //data de conclusão do Tabelado
					Else
						aIncLanc[6] := (cAliasVinc)->&(cCpDtlanc) //data de inclusão do Lançamento
					EndIf

					If  cAliasVinc $ "NUE|NV4"
						aIncLanc[7] := (cAliasVinc)->&(cCpPartic) // participante
					Else
						aIncLanc[7] := ""
					EndIf

					If cAliasVinc $ "NUE"
						aIncLanc[8] := (cAliasVinc)->NUE_TEMPOR // Hora frac revisada
						aIncLanc[9] := (cAliasVinc)->NUE_TEMPOL // Hora frac lançada
					Else
						aIncLanc[8] := 0
						aIncLanc[9] := 0
					EndIf

					If cAliasVinc $ "NVY"
						aIncLanc[10] := (cAliasVinc)->NVY_CTPDSP // codigo do tipo de despesa
					Else
						aIncLanc[10] := ""
					EndIf

					JAUsaLanc(cAliasVinc, (cAliasVinc)->&(cCpVincCod), '3', cWoCodig, __cUserId, aIncLanc)

					If nTipo == 2 // Gravação de valores referentes a despesas agrupados por moeda no campo NUG_VALOR.
						//                           Cliente                   Loja                      Caso                      Moeda
						nI := Ascan(aDespesas,{|x| x[1] == aIncLanc[1] .And. x[2] == aIncLanc[2] .And. x[3] == aIncLanc[3] .And. x[4] == aIncLanc[4]}) == 0
						If nI == 0           // Cliente     Loja        Caso        Moeda       Valor
							Aadd(aDespesas,{aIncLanc[1],aIncLanc[2],aIncLanc[3],aIncLanc[4],aIncLanc[5],cWoCodig})
						Else
							aDespesas[nI,5] += aIncLanc[5] // VAlor
						EndIf
					EndIf

					RecLock( cAliasVinc, .F. )
					(cAliasVinc)->&(cCpSituac)	:= "2" //Cancelado
					(cAliasVinc)->&(cCpPreFt)	:= ""  //Cod da Pre fatura
					(cAliasVinc)->(MsUnlock())

					(cAliasVinc)->( dbskip() )
				EndDo
				(cAliasVinc)->( dbClearFilter() )
			EndIf

			IF !Empty( cAliasTmp )

				DbSelectArea(cAlias)
				(cAlias)->(DbSetOrder(1))
				If (cAlias)->( dbSeek( xFilial(cAlias) + (cAliasFil)->&(cCpCodigo) ) )
					lFind := .T.
				EndIF
			Else
				lFind := .T.
			EndIf

			If lFind

				Do Case
				Case nTipo == 1
					cTpLanc	:= 'TS'
				Case nTipo == 2
					cTpLanc	:= 'DP'
				Case nTipo == 3
					cTpLanc	:= 'LT'
				EndCase

				//Ajusta a situação do Lançamento
				RecLock( cAlias, .F. )
				(cAlias)->&(cCpSituac)	:= '2' //<- Insere como WO ->
				(cAlias)->&(cCpPreFt)	:= ''  //<- Cod da Pre fatura ->
				(cAlias)->(DbCommit())
				(cAlias)->(MsUnlock())

				//Grava na fila de sincronização a alteração
				J170GRAVA(cAlias, xFilial(cAlias) + (cAliasFil)->&(cCpCodigo), "4")

				nValorCaso += (cAlias)->&(cCpValor)

				JACanVinc(cTpLanc, cPrefat, (cAliasFil)->&(cCpCodigo))  //Cancela o vinculo do histórico do lançamento caso esteja em pré-fatura

				If !lIsRest .And. ( !Empty(cPrefat)) .And. JA144Quant(cPrefat) < 1 // Não executa o cancelamento da pré quando for via REST
					JA202CANPF(cPrefat)
					J202HIST('5', cPrefat, JurUsuario(__CUSERID))	//Insere o Histórico na pré-fatura
					AutoGrLog( I18N(STR0098+CRLF,{cPrefat}) ) //<- A pré-fatura #1 foi cancelada por não conter mais lançamentos."
				EndIf

				aPfLog := JA202VERPRE((cAliasFil)->&(cCpClien), (cAliasFil)->&(cCpLoja), (cAliasFil)->&(cCpCaso), (cAliasFil)->&(cCpDtlanc), cTpLanc)

				JurLogLanc(aPfLog, cPrefat, 4, .F., .T.)

				nCountWO++
			EndIf

			(cAliasFil)->( dbSkip() )
		EndDo

		If nTipo == 2 // Gravação de valores referentes a despesas agrupados por moeda no campo NUG_VALOR.
			For nI := 1 To Len(aDespesas)
				// Código WO, Cod. Cliente       , Loja Cliente        , Numero do Caso      , Moeda               , Valor na Moeda.
				JAWOCasInc(aDespesas[nI,6] ,aDespesas[nI,1], aDespesas[nI,2], aDespesas[nI,3], aDespesas[nI,4], aDespesas[nI,5])
			Next
			//Grava a tabela NWZ para Despesas
			JAWODspNWZ(cWoCodig)
		Else  // Para os demais tipos de WO deverá ser gravado a moeda padrão do parâmetro MV_JMOENAC, e o valor deverá ser sempre zero.
			JAWOCasInc(cWoCodig, cClien, cLoja, cCaso, cMoedaNac, 0)
		EndIf

		If Empty(cAliasTmp)
			If Empty(cDefFiltro)
				(cAliasFil)->( dbClearFilter() )
			Else
				cAux := &( "{|| "+cDefFiltro+" }") //Filtro padrão - somente lançamentos ativos...
				(cAliasFil)->( dbSetFilter( cAux, cDefFiltro ) )
			EndIf
		EndIf


		While GetSX8Len() > 0
			ConfirmSX8()
		EndDo

	END TRANSACTION

	RestArea( aAreaWO )
	RestArea( aArea )

Return nCountWO

//-------------------------------------------------------------------
/*/{Protheus.doc} JACanVinc(cTpLanc, cPrefat, cCodigo, lCanVinc )
Cancela o vinculo do lançamento na pré-fatura"

@param 	cTpLanc		Tipo do lançamento 'TS' - Time Sheet; 'DP' - Despesas; 'LT' - Lançamento Tabelado
@param 	cPrefat		Numero das pré-fatura
@param 	cCodigo		Código do lançamento
@param 	lCanVinc    Se .T. cancela o vinculo do lançamento na pré-fatura. Padrão é .T.

@Return Nil

@author Luciano Pereira dos Santos
@since 10/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JACanVinc(cTpLanc, cPrefat, cCodigo, lCanVinc)
Local aArea := GetArea()
Local aAreaNW0 := NW0->(GetArea())
Local aAreaNVZ := NVZ->(GetArea())
Local aAreaNW4 := NW4->(GetArea())
Local aAreaNWE := NWE->(GetArea())
Local aAreaNWD := NWD->(GetArea())

Default lCanVinc := .T.

Do Case
Case cTpLanc == 'TS'
	NW0->(dbSetOrder(1)) //NW0_FILIAL, NW0_CTS, NW0_SITUAC, NW0_PRECNF, NW0_CFATUR, NW0_CESCR, NW0_CWO
	If NW0->(dbseek(xFilial('NW0') + cCodigo + '1'))
		While !NW0->(EOF()) .And. NW0->(NW0_FILIAL+NW0_CTS+NW0_SITUAC) == xFilial('NW0') + cCodigo + '1'
			If ((NW0->NW0_PRECNF == cPrefat) .And. lCanVinc).Or.;
					(!Empty(NW0->NW0_PRECNF) .And. JurGetDados("NX0",1,xFilial("NX0")+NW0->NW0_PRECNF,"NX0_SITUAC")=='1')
				RecLock('NW0',.F.)
				NW0->NW0_CANC := "1"
				NW0->(MsUnLock())
				NW0->(DbCommit())
			EndIf
			NW0->(DbSkip())
		EndDo
	EndIf

Case cTpLanc == 'DP'
	NVZ->(dbSetOrder(1)) //NVZ_FILIAL, NVZ_CDESP, NVZ_SITUAC, NVZ_PRECNF, NVZ_CFATUR, NVZ_CESCR, NVZ_CWO
	If NVZ->( dbseek( xFilial('NVZ') + cCodigo + '1'))
		While !NVZ->(EOF()) .And. NVZ->(NVZ_FILIAL+NVZ_CDESP+NVZ_SITUAC) == xFilial('NVZ') + cCodigo + '1'
			If ((NVZ->NVZ_PRECNF == cPrefat) .And. lCanVinc) .Or.;
					(!Empty(NVZ->NVZ_PRECNF) .And. JurGetDados("NX0",1,xFilial("NX0")+NVZ->NVZ_PRECNF,"NX0_SITUAC")=='1')
				RecLock('NVZ',.F.)
				NVZ->NVZ_CANC := "1"
				NVZ->(MsUnLock())
				NVZ->(DbCommit())
			EndIf
			NVZ->(DbSkip())
		EndDo
	EndIf

Case cTpLanc == 'LT'
	NW4->( dbSetOrder(4) ) //NW4_FILIAL, NW4_CLTAB, NW4_SITUAC, NW4_PRECNF
	If NW4->( dbseek( xFilial('NW4')+ cCodigo + '1'))
		While !NW4->(EOF()) .And. NW4->(NW4_FILIAL+NW4_CLTAB+NW4_SITUAC) == xFilial('NW4') + cCodigo + '1'
			If ((NW4->NW4_PRECNF == cPrefat) .And. lCanVinc) .Or.;
					(!Empty(NW4->NW4_PRECNF) .And. JurGetDados("NX0",1,xFilial("NX0")+NW4->NW4_PRECNF,"NX0_SITUAC")=='1')
				RecLock('NW4',.F.)
				NW4->NW4_CANC := "1"
				NW4->(MsUnLock())
				NW4->(DbCommit())
			EndIf
			NW4->(DbSkip())
		EndDo
	EndIf

Case cTpLanc == 'FX'
	NWE->(DbSetOrder(1)) //NWE_FILIAL, NWE_CFIXO, NWE_SITUAC, NWE_PRECNF, NWE_CFATUR, NWE_CESCR, NWE_CWO
	If NWE->(dbSeek( xFilial("NWE") + cCodigo + "1"))
		While !NWE->(EOF()) .And. NWE->(NWE_FILIAL+NWE_CFIXO+NWE_SITUAC) == xFilial('NWE') + cCodigo + '1'
			If ((NWE->NWE_PRECNF == cPrefat) .And. lCanVinc) .Or.;
					(!Empty(NWE->NWE_PRECNF) .And. JurGetDados("NX0",1,xFilial("NX0")+NWE->NWE_PRECNF,"NX0_SITUAC")=='1')
				RecLock("NWE",.F.)
				NWE->NWE_CANC := "1"
				NWE->(MsUnlock())
				NWE->(DbCommit())
			EndIf
			NWE->(DbSkip())
		EndDo
	EndIf

Case cTpLanc == 'FA'
	NWD->(DbSetOrder(1)) //NWD_FILIAL, NWD_CFTADC, NWD_SITUAC, NWD_PRECNF, NWD_CFATUR, NWD_CESCR, NWD_CWO
	If NWD->(DbSeek( xFilial("NWD") + cCodigo + "1" ))
		While !NWD->(EOF()) .And. NWD->(NWD_FILIAL+NWD_CFTADC+NWD_SITUAC) == xFilial('NWD') + cCodigo + '1'
			If ((NWD->NWD_PRECNF == cPrefat) .And. lCanVinc) .Or.;
					(!Empty(NWD->NWD_PRECNF) .And. JurGetDados("NX0",1,xFilial("NX0")+NWD->NWD_PRECNF,"NX0_SITUAC")=='1')
				RecLock("NWD",.F.)
				NWD->NWD_CANC := "1"
				NWD->(MsUnlock())
				NWD->(DbCommit())
			EndIf
			NWD->(DbSkip())
		EndDo
	EndIf
EndCase

RestArea( aAreaNW0 )
RestArea( aAreaNVZ )
RestArea( aAreaNW4 )
RestArea( aAreaNWE )
RestArea( aAreaNWD )
RestArea( aArea )

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} JAWOFATURA
Envia os Lanctos da Fatura para WO
@Return lRet	 		Indica se a opração foi bem sucedida ou não

@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAWOFATURA(cFiltro, cDefFiltro, aOBS)
	Local nRet       := 0
	Local cWOCodig   := ""
	Local cQuery     := ""
	Local cQryRes    := GetNextAlias()
	Local nLanctos   := 0
	Local aArea      := GetArea()
	Local aAreaNXA   := NXA->( GetArea() )
	Local aAreaNUF   := NUF->( GetArea() )
	Local aAreaNW0   := NW0->( GetArea() )
	Local aAreaNVZ   := NVZ->( GetArea() )
	Local aAreaNW4   := NW4->( GetArea() )
	Local aAreaNWC   := NWC->( GetArea() )
	Local aAreaNWD   := NWD->( GetArea() )
	Local aAreaNWE   := NWE->( GetArea() )
	Local aAreaNXG   := NXG->( GetArea() )
	Local aAreaSE1   := SE1->( GetArea() )
	Local lValida    := .T.
	Local lPaga      := .T.
	Local cMSG       := ""
	Local lTitBaixa  := .T.
	Local lWODesp    := .F.
	Local cNumFatura := ""
	Local cCodEscr   := ""
	Local dResult    := stod("  /  /    ")
	Local nPerFat    := 0
	Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,'01')
	Local aResult    := {0, ""}
	Local lRet       := .T.
	Local cClient    := ""
	Local cLoja      := ""
	Local cCaso      := ""
	Local dDtlanc    := stod("  /  /    ")
	Local cPartic    := ""
	Local cTpDes     := ""
	Local nVAlor     := 0
	Local cMoeda     := ""
	Local nTempoR    := 0
	Local nTempoL    := 0
	Local nCotac1    := 0
	Local nCotac2    := 0
	Local cAliasSE1  := GetNextAlias()
	Local cFil       := ""
	Local aLanc      := {}
	Local nRec       := 0
	Local cCodTS     := ""
	Local cCodDP     := ""
	Local cCodLT     := ""
	Local cCodFA     := ""
	Local cCodFX     := ""
	Local aDespesas := {} // Gravação no caso de valores referentes a despesas.
	Local nI         := 0
	Local nCotac3    := 0
	Local nCotac4    := 0
	Local nVAlorD    := 0
	Local nVAlorT    := 0

	//Variaveis para novos campos reais da NWE
	Local nValorB    := 0
	Local nValorA    := 0
	Local dDataIn    := ctod('')
	Local dDataFi	 := ctod('')


	Default cDefFiltro := ''

	cFiltro   := cFiltro + " .AND. (NXA_FILIAL = '" + xFilial( "NXA" ) + "')"

	NXA->( dbSetFilter( &( '{|| ' + cFiltro + ' }'), cFiltro ) )
	NXA->( dbSetOrder(1) )
	NXA->( dbGoTop() )

	While !(NXA->( EOF() ))

		cNumFatura := NXA->NXA_COD
		cCodEscr   := NXA->NXA_CESCR
		nPerFat	   := NXA->NXA_PERFAT

		lPaga    := JAFATPAGA(cNumFatura, cCodEscr)

		If !lPaga
			dResult:= JURA203G( 'FT', Date(), 'FATCAN' )[1]

			If Empty(dResult) .Or. (dResult < NXA->NXA_DTEMI)
				dResult:= Date()
			EndIf
		EndIf

		cFil := JurGetDados( "NS7", 1, xFilial("NS7") + NXA->NXA_CESCR, "NS7_CFILIAL" )

		// Retorna os titulos da fatura
		cQuery   := JA204Query( 'TI', xFilial( 'NXA' ),  NXA->NXA_COD, NXA->NXA_CESCR, cFil )
		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasSE1, .T., .T. )

		Do while !(cAliasSE1)->( eof() )
			If (cAliasSE1)->E1_VALOR != (cAliasSE1)->E1_SALDO
				lTitBaixa := .F.
				Exit
			Endif
			(cAliasSE1)->( dbSkip() )
		EndDo
		(cAliasSE1)->( dbcloseArea() )

		If !lPaga .And. (NXA->NXA_SITUAC=='1') .And. lTitBaixa

			BEGIN TRANSACTION

				//Cancela a Fatura
				RecLock("NXA",.F.)
				NXA->NXA_SITUAC    := '2'
				NXA->NXA_WO        := '1'
				NXA->NXA_DTCANC    := dResult
				NXA->(MsUnlock())

				If JSiscoServ(1)
					If NXA->NXA_TIPO == 'FT' .AND. NXA->NXA_SITUAC == '2' .AND. !Empty(NXA->NXA_DTCANC) .AND. Empty(NXA->NXA_SISCOC)
						JA137Int(1,NXA->NXA_CESCR,NXA->NXA_COD)
					EndIf
				EndIf

				//Cria o Num de WO para a Fatura
				cWoCodig := JAWOInclui(aOBS)

				//////////Time Sheets
				cQuery := " SELECT R_E_C_N_O_ NW0RECNO "
				cQuery += "   FROM " + RetSqlName( 'NW0' )
				cQuery += "  WHERE D_E_L_E_T_ = ' ' "
				cQuery +=	"    AND NW0_FILIAL = '" + xFilial("NW0") + "' "
				cQuery +=	"    AND NW0_CFATUR = '" + cNumFatura + "'"
				cQuery +=	"    AND NW0_CESCR  = '" + cCodEscr + "'"
				cQuery +=	"    AND NW0_CANC   = '2'"

				cQuery := ChangeQuery(cQuery)
				cQryRes := GetNextAlias()
				dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

				(cQryRes)->(DbEval({|| Aadd(aLanc,(cQryRes)->NW0RECNO ) } ))

				(cQryRes)->(dbCloseArea())

				For nRec := 1 to len(aLanc)
					//Cancela o lancto Faturado
					NW0->( dbGoTo( aLanc[nRec] ) )
					RecLock("NW0",.F.)
					NW0->NW0_CANC := '1'
					NW0->(MsUnlock())

					cCodTS   := NW0->NW0_CTS
					cClient  := NW0->NW0_CCLIEN
					cLoja    := NW0->NW0_CLOJA
					cCaso    := NW0->NW0_CCASO
					dDtlanc  := NW0->NW0_DATATS
					cPartic  := NW0->NW0_CPART1
					nVAlor   := NW0->NW0_VALORH
					cMoeda   := NW0->NW0_CMOEDA
					nTempoR  := NW0->NW0_TEMPOR
					nTempoL  := NW0->NW0_TEMPOL
					nCotac1  := NW0->NW0_COTAC1
					nCotac2  := NW0->NW0_COTAC2

					//Adiciona o lancto no WO
					RecLock("NW0",.T.)
					NW0->NW0_FILIAL := xFilial("NW0")
					NW0->NW0_CTS    := cCodTS
					NW0->NW0_CFATUR := cNumFatura
					NW0->NW0_CESCR  := cCodEscr
					NW0->NW0_SITUAC := '3'   //WO
					NW0->NW0_CANC   := '2'
					NW0->NW0_CWO    := cWOCodig
					NW0->NW0_CODUSR := __CUSERID
					NW0->NW0_CCLIEN := cClient
					NW0->NW0_CLOJA  := cLoja
					NW0->NW0_CCASO  := cCaso
					NW0->NW0_DATATS := dDtlanc
					NW0->NW0_CPART1 := cPartic
					NW0->NW0_VALORH := nVAlor
					NW0->NW0_CMOEDA := cMoeda
					NW0->NW0_TEMPOR := nTempoR
					NW0->NW0_TEMPOL := nTempoL
					NW0->NW0_COTAC1 := nCotac1
					NW0->NW0_COTAC2 := nCotac2
					NW0->(MsUnlock())
					nLanctos++

				Next nRec


				//////////Despesas
				cQuery := " SELECT R_E_C_N_O_ NVZRECNO "
				cQuery += "   FROM " + RetSqlName( 'NVZ' )
				cQuery += "  WHERE D_E_L_E_T_ = ' ' "
				cQuery +=	"    AND NVZ_FILIAL = '" + xFilial("NVZ") + "' "
				cQuery +=	"    AND NVZ_CFATUR = '" + cNumFatura + "'"
				cQuery +=	"    AND NVZ_CESCR  = '" + cCodEscr + "'"
				cQuery +=	"    AND NVZ_CANC   = '2'"

				cQuery := ChangeQuery(cQuery)
				cQryRes := GetNextAlias()
				dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

				aLanc := {}

				(cQryRes)->(DbEval({|| Aadd(aLanc,(cQryRes)->NVZRECNO ) } ))

				(cQryRes)->(dbCloseArea())

				For nRec := 1 to len(aLanc)
					//Marca que foram efetuados WOs de Despesas
					lWODesp := .T.

					//Cancela o lancto Faturado
					NVZ->( dbGoTo( aLanc[nRec] ) )
					RecLock("NVZ",.F.)
					NVZ->NVZ_CANC := '1'
					NVZ->(MsUnlock())

					cCodDP		:= NVZ->NVZ_CDESP
					cTpDes		:= NVZ->NVZ_CTPDSP
					cClient	:= NVZ->NVZ_CCLIEN
					cLoja		:= NVZ->NVZ_CLOJA
					cCaso		:= NVZ->NVZ_CCASO
					dDtlanc	:= NVZ->NVZ_DTDESP
					nVAlor		:= NVZ->NVZ_VALORD
					cMoeda		:= NVZ->NVZ_CMOEDA
					nCotac1	:= NVZ->NVZ_COTAC1
					nCotac2	:= NVZ->NVZ_COTAC2

					// Gravação no caso de valores referentes a despesas agrupados por moeda.
					nI := Ascan(aDespesas,{|x| x[1] == cClient .And. x[2] == cLoja .And. x[3] == cCaso .And. x[4] == cMoeda})
					If nI == 0
						Aadd(aDespesas,{cClient,cLoja,cCaso,cMoeda,nVAlor})
					Else
						aDespesas[nI,5] += nVAlor
					EndIf

					//Adiciona o lancto no WO
					RecLock("NVZ",.T.)
					NVZ->NVZ_FILIAL  := xFilial("NVZ")
					NVZ->NVZ_CDESP   := cCodDP
					NVZ->NVZ_CFATUR  := cNumFatura
					NVZ->NVZ_CESCR   := cCodEscr
					NVZ->NVZ_SITUAC  := '3'     //WO
					NVZ->NVZ_CANC    := '2'
					NVZ->NVZ_CWO     := cWOCodig
					NVZ->NVZ_CODUSR  := __CUSERID
					NVZ->NVZ_CTPDSP  := cTpDes
					NVZ->NVZ_CCLIEN  := cClient
					NVZ->NVZ_CLOJA   := cLoja
					NVZ->NVZ_CCASO   := cCaso
					NVZ->NVZ_DTDESP  := dDtlanc
					NVZ->NVZ_VALORD  := nVAlor
					NVZ->NVZ_CMOEDA  := cMoeda
					NVZ->NVZ_COTAC1  := nCotac1
					NVZ->NVZ_COTAC2  := nCotac2
					NVZ->(MsUnlock())
					nLanctos++

				Next nRec

				//////////Tabelados
				cQuery := " SELECT R_E_C_N_O_ NW4RECNO "
				cQuery += "   FROM " + RetSqlName( 'NW4' )
				cQuery += "  WHERE D_E_L_E_T_ = ' ' "
				cQuery +=	"    AND NW4_FILIAL = '" + xFilial("NW4") + "' "
				cQuery +=	"    AND NW4_CFATUR = '" + cNumFatura + "'"
				cQuery +=	"    AND NW4_CESCR  = '" + cCodEscr + "'"
				cQuery +=	"    AND NW4_CANC   = '2'"

				cQuery := ChangeQuery(cQuery)
				cQryRes := GetNextAlias()
				dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

				aLanc := {}

				(cQryRes)->(DbEval({|| Aadd(aLanc,(cQryRes)->NW4RECNO ) } ))

				(cQryRes)->(dbCloseArea())

				For nRec := 1 to len(aLanc)
					//Cancela o lancto Faturado
					NW4->( dbGoTo( aLanc[nRec] ) )
					RecLock("NW4",.F.)
					NW4->NW4_CANC := '1'
					NW4->(MsUnlock())

					cCodLT  	:= NW4->NW4_CLTAB
					cClient 	:= NW4->NW4_CCLIEN
					cLoja   	:= NW4->NW4_CLOJA
					cCaso   	:= NW4->NW4_CCASO
					dDtlanc 	:= NW4->NW4_DTCONC
					cPartic 	:= NW4->NW4_CPART1
					nVAlor  	:= NW4->NW4_VALORH
					cMoeda  	:= NW4->NW4_CMOEDH
					nCotac1	:= NW4->NW4_COTAC1
					nCotac2	:= NW4->NW4_COTAC2

					//Adiciona o lancto no WO
					RecLock("NW4",.T.)
					NW4->NW4_FILIAL  := xFilial("NW4")
					NW4->NW4_CLTAB   := cCodLT
					NW4->NW4_CFATUR  := cNumFatura
					NW4->NW4_CESCR   := cCodEscr
					NW4->NW4_SITUAC  := '3'     //WO
					NW4->NW4_CANC    := '2'
					NW4->NW4_CWO     := cWOCodig
					NW4->NW4_CODUSR  := __CUSERID
					NW4->NW4_CCLIEN  := cClient
					NW4->NW4_CLOJA   := cLoja
					NW4->NW4_CCASO   := cCaso
					NW4->NW4_DTCONC  := dDtlanc
					NW4->NW4_CPART1  := cPartic
					NW4->NW4_VALORH  := nVAlor
					NW4->NW4_CMOEDH  := cMoeda
					NW4->NW4_COTAC1  := nCotac1
					NW4->NW4_COTAC2  := nCotac2
					NW4->(MsUnlock())
					nLanctos++

				Next nRec


				//////////Parc. Fat. Adic
				cQuery := " SELECT R_E_C_N_O_ NWDRECNO, NWD_CFTADC"
				cQuery += "   FROM " + RetSqlName( 'NWD' )
				cQuery += "  WHERE D_E_L_E_T_ = ' ' "
				cQuery +=	"    AND NWD_FILIAL = '" + xFilial("NWD") + "' "
				cQuery +=	"    AND NWD_CFATUR = '" + cNumFatura + "'"
				cQuery +=	"    AND NWD_CESCR  = '" + cCodEscr + "'"
				cQuery +=	"    AND NWD_CANC   = '2'"

				cQuery := ChangeQuery(cQuery)
				cQryRes := GetNextAlias()
				dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

				aLanc := {}

				(cQryRes)->(DbEval({|| Aadd(aLanc,(cQryRes)->NWDRECNO ) } ))

				(cQryRes)->(dbCloseArea())

				For nRec := 1 to len(aLanc)
					//Cancela o lancto Faturado
					NWD->( dbGoTo( aLanc[nRec] ) )
					RecLock("NWD",.F.)
					NWD->NWD_CANC := '1'
					NWD->(MsUnlock())
					cCodFA	 := NWD->NWD_CFTADC
					nCotac1 := NWD->NWD_COTAC1
					nVAlor  := NWD->NWD_VALORH
					nCotac2 := NWD->NWD_COTAC2
					nCotac3 := NWD->NWD_COTAC3
					nVAlorD := NWD->NWD_VALORD
					nCotac4 := NWD->NWD_COTAC4
					nVAlorT := NWD->NWD_VALORT

					//Adiciona o lancto no WO
					RecLock("NWD",.T.)
					NWD->NWD_FILIAL := xFilial("NWD")
					NWD->NWD_CFTADC := cCodFA
					NWD->NWD_CFATUR := cNumFatura
					NWD->NWD_CESCR  := cCodEscr
					NWD->NWD_SITUAC := '3'     //WO
					NWD->NWD_CANC   := '2'
					NWD->NWD_CWO    := cWOCodig
					NWD->NWD_CODUSR := __CUSERID
					NWD->NWD_VALORH := nVAlor //Honorarios
					NWD->NWD_COTAC1 := nCotac1 //Cotação honorarios
					NWD->NWD_COTAC2 := nCotac2 //Cotação Fatura
					NWD->NWD_VALORD := nVAlorD //Despesa
					NWD->NWD_COTAC3 := nCotac3 //Cotação Despesa
					NWD->NWD_VALORT := nVAlorT //Tabelado
					NWD->NWD_COTAC4 := nCotac4 //Cotação Tabelado

					NWD->(MsUnlock())
					nLanctos++

				Next nRec

				//////////Par. Fixo
				cQuery := " SELECT R_E_C_N_O_ NWERECNO "
				cQuery += "   FROM " + RetSqlName( 'NWE' )
				cQuery += "  WHERE D_E_L_E_T_ = ' ' "
				cQuery +=	"    AND NWE_FILIAL = '" + xFilial("NWE") + "' "
				cQuery +=	"    AND NWE_CFATUR = '" + cNumFatura + "'"
				cQuery +=	"    AND NWE_CESCR  = '" + cCodEscr + "'"
				cQuery +=	"    AND NWE_CANC   = '2'"

				cQuery := ChangeQuery(cQuery)
				cQryRes := GetNextAlias()
				dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

				aLanc := {}

				(cQryRes)->(DbEval({|| Aadd(aLanc,(cQryRes)->NWERECNO ) } ))

				(cQryRes)->(dbCloseArea())

				For nRec := 1 to len(aLanc)
					//Cancela o lancto Faturado
					NWE->( dbGoTo( aLanc[nRec] ))
					RecLock("NWE",.F.)
					NWE->NWE_CANC := '1'
					NWE->(MsUnlock())

					cCodFA  := NWE->NWE_CFIXO
					cMoeda  := NWE->NWE_CMOEDA
					nValorB := NWE->NWE_VALORB
					nValorA := NWE->NWE_VALORA
					dDataIn := NWE->NWE_DATAIN
					dDataFi := NWE->NWE_DATAFI
					nCotac1 := NWE->NWE_COTAC1
					nCotac2 := NWE->NWE_COTAC2

					//Adiciona o lancto no WO
					RecLock("NWE",.T.)
					NWE->NWE_FILIAL := xFilial("NWE")
					NWE->NWE_CFIXO  := cCodFA
					NWE->NWE_CFATUR := cNumFatura
					NWE->NWE_CESCR  := cCodEscr
					NWE->NWE_SITUAC := '3' //WO
					NWE->NWE_CANC   := '2'
					NWE->NWE_CMOEDA := cMoeda
					NWE->NWE_CWO    := cWOCodig
					NWE->NWE_CODUSR := __CUSERID
					NWE->NWE_VALORB := nValorB
					NWE->NWE_VALORA := nValorA
					NWE->NWE_DATAIN := dDataIn
					NWE->NWE_DATAFI := dDataFi
					NWE->NWE_COTAC1 := nCotac1
					NWE->NWE_COTAC2 := nCotac2

					NWE->(MsUnlock())
					nLanctos++

				Next nRec

				// Substituição do trecho abaixo para gravação no caso de valores referentes a despesas agrupados por moeda.
				If ! lWODesp
					//////////Casos da Fatura
					cQuery := " SELECT R_E_C_N_O_ NXCRECNO, NXC_CFATUR, NXC_CESCR, NXC_CCLIEN, NXC_CLOJA, NXC_CCASO "
					cQuery += "   FROM " + RetSqlName( 'NXC' )
					cQuery += "  WHERE D_E_L_E_T_ = ' ' "
					cQuery +=	"    AND NXC_FILIAL = '" + xFilial("NXC") + "' "
					cQuery +=	"    AND NXC_CFATUR = '" + cNumFatura + "'"
					cQuery +=	"    AND NXC_CESCR  = '" + cCodEscr + "'"

					cQuery := ChangeQuery(cQuery)
					cQryRes := GetNextAlias()
					dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
					(cQryRes)->( DbGotop() )
					While !(cQryRes)->( EOF() )
						JAWOCasInc(cWOCodig, (cQryRes)->NXC_CCLIEN, (cQryRes)->NXC_CLOJA, (cQryRes)->NXC_CCASO, cMoedaNac, 0) // Quando não possuir despesa, gravar no histórico do WO a moeda nacional e zero no valor da despesa.
						(cQryRes)->( DbSkip() )
					EndDo

					(cQryRes)->(dbCloseArea())
				Else
					For nI := 1 To Len(aDespesas)
						// Código WO, Cod. Cliente       , Loja Cliente        , Numero do Caso      , Moeda               , Valor na Moeda.
						JAWOCasInc(cWOCodig ,aDespesas[nI,1], aDespesas[nI,2], aDespesas[nI,3], aDespesas[nI,4], aDespesas[nI,5])
					Next
				EndIf

				NUF->( dbSetOrder(1) )
				If NUF->(dbSeek(xFilial('NUF') + cWOCodig ) )
					RecLock("NUF",.F.)
					NUF->NUF_CFATU  := cNumFatura
					NUF->NUF_CESCR  := cCodEscr
					NUF->NUF_PERFAT := nPerFat
					NUF->(MsUnlock())
				EndIf

				NXG->(dbSetOrder(5))
				If NXG->(DbSeek(xFilial("NXG") + cCodEscr + cNumFatura ) )
					RecLock("NXG",.F.)
					NXG->NXG_CWO  := cWOCodig
					NXG->(MsUnlock())
				EndIf

				//Grava o resumo de WOs de Despesas
				If lWODesp
					JAWODspNWZ(cWOCodig)
				EndIf

				Processa( { || lRet := JA204CanTit(dResult) } , STR0029, STR0030, .F. )  //'Aguarde'###'Cancelando Financeiro...'

				//Disarma a transação no caso de problemas no cancelamento dos títulos
				If !lRet
					Disarmtransaction()
					Break
				Else
					nRet++
				EndIf

			END TRANSACTION

		Else
			if !lCotac
				cMsg := STR0018+" ("+cCodEscr + "-" + cNumFatura+")" +CRLF+ aResult[1] //"Não é possível enviar Fatura cancelada para WO" ### Ver rotina J204VldTX
			elseif !(NXA->NXA_SITUAC=='1')
				cMsg := STR0018+" ("+cCodEscr + "-" + cNumFatura+")" //"Não é possível enviar Fatura cancelada para WO"
			elseif lPaga
				cMsg := STR0019+" ("+cCodEscr + "-" + cNumFatura+")" //"Não é possível enviar Fatura cancelada para WO, é preciso cancelar o compromisso antes de cancelar a Fatura"
			elseif !lTitBaixa
				cMsg := STR0028+" ("+cCodEscr + "-" + cNumFatura+")" //"Não é possível enviar Fatura cancelada para WO, é preciso cancelar o compromisso antes de cancelar a Fatura"
			EndIf

			ApMsgStop(cMsg)
		EndIf

		NXA->( dbSkip() )
	EndDo

	if Empty(cDefFiltro)
		NXA->( dbClearFilter() )
	Else
		NXA->( dbSetFilter( &( "{|| "+cDefFiltro+" }"), cDefFiltro ) )
	EndIf

	While GetSX8Len() > 0
		ConfirmSX8()
	EndDo

	RestArea( aAreaNXA )
	RestArea( aAreaNUF )
	RestArea( aAreaNW0 )
	RestArea( aAreaNVZ )
	RestArea( aAreaNW4 )
	RestArea( aAreaNWC )
	RestArea( aAreaNWD )
	RestArea( aAreaNWE )
	RestArea( aAreaNXG )
	RestArea( aAreaSE1 )
	RestArea( aArea )

Return {nRet, nLanctos}

//-------------------------------------------------------------------
/*/{Protheus.doc} JAFATPAGA
Marca os lançamentos como WO
/*/
//-------------------------------------------------------------------
Function JAFATPAGA
	Local lRet := .F.
	//Verifica se o compromisso a pagar está pago

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JAUsaLanc

aIncLanc[1] = cliente
aIncLanc[2] = loja
aIncLanc[3] = caso
aIncLanc[4] = Moeda do lançamento
aIncLanc[5] = Valor
aIncLanc[6] = Data do lançamento
aIncLanc[7] = participante
aIncLanc[8] = Hora frac revisada
aIncLanc[9] = Hora frac lançada
aIncLanc[10] = codigo do tipo de despesa

/*/
//-------------------------------------------------------------------
Function JAUsaLanc(cAlias, cCodLanc, cSituac, cCodOper, cUser, 	aIncLanc )
	Local lRet 		:= .T.
	Local aArea     := GetArea()

	Default aIncLanc := Array(10)

	Do Case
	Case cAlias == "NUE"  //Time-Sheet
		RecLock( 'NW0', .T. )
		NW0->NW0_FILIAL := xFilial("NW0")
		NW0->NW0_CTS    := cCodLanc
		NW0->NW0_SITUAC := cSituac
		NW0->NW0_CWO    := cCodOper
		NW0->NW0_CANC   := '2'
		NW0->NW0_CODUSR := cUser
		NW0->NW0_CCLIEN	:= aIncLanc[1]
		NW0->NW0_CLOJA	:= aIncLanc[2]
		NW0->NW0_CCASO	:= aIncLanc[3]
		NW0->NW0_CMOEDA	:= aIncLanc[4]
		NW0->NW0_VALORH	:= aIncLanc[5]
		NW0->NW0_DATATS := aIncLanc[6]
		NW0->NW0_CPART1	:= aIncLanc[7]
		NW0->NW0_TEMPOL	:= aIncLanc[8]
		NW0->NW0_TEMPOR	:= aIncLanc[9]
		NW0->(MsUnlock())

	Case cAlias == "NVY"	 //Despesa
		RecLock( 'NVZ', .T. )
		NVZ->NVZ_FILIAL := xFilial("NVZ")
		NVZ->NVZ_CDESP  := cCodLanc
		NVZ->NVZ_SITUAC := cSituac
		NVZ->NVZ_CWO    := cCodOper
		NVZ->NVZ_CANC   := '2'
		NVZ->NVZ_CODUSR := cUser
		NVZ->NVZ_CCLIEN	:= aIncLanc[1]
		NVZ->NVZ_CLOJA	:= aIncLanc[2]
		NVZ->NVZ_CCASO	:= aIncLanc[3]
		NVZ->NVZ_CMOEDA	:= aIncLanc[4]
		NVZ->NVZ_VALORD	:= aIncLanc[5]
		NVZ->NVZ_DTDESP	:= aIncLanc[6]
		NVZ->NVZ_CTPDSP	:= aIncLanc[10]
		NVZ->(MsUnlock())

	Case cAlias == "NV4"  //Tabelado
		RecLock( 'NW4', .T. )
		NW4->NW4_FILIAL := xFilial("NW4")
		NW4->NW4_CLTAB  := cCodLanc
		NW4->NW4_SITUAC := cSituac
		NW4->NW4_CWO    := cCodOper
		NW4->NW4_CANC   := '2'
		NW4->NW4_CODUSR := cUser
		NW4->NW4_CCLIEN	:= aIncLanc[1]
		NW4->NW4_CLOJA	:= aIncLanc[2]
		NW4->NW4_CCASO	:= aIncLanc[3]
		NW4->NW4_CMOEDH	:= aIncLanc[4]
		NW4->NW4_VALORH	:= aIncLanc[5]
		NW4->NW4_DTCONC	:= aIncLanc[6]
		NW4->NW4_CPART1	:= aIncLanc[7]
		NW4->(MsUnlock())

		/*	Case cAlias == "NUI"  //Exito
		RecLock( "NWC", .T. )
		NWC->NWC_FILIAL := xFilial("NWC")
		NWC->NWC_CEXITO := cCodLanc
		NWC->NWC_SITUAC := cSituac
		NWC->NWC_CWO    := cCodOper
		NWC->NWC_CANC   := "2"
		NWC->NWC_CODUSR := cUser
		MsUnlock()               */

	Case cAlias == "NVV"  //Fat. Adicional
		RecLock( "NWD", .T. )
		NWD->NWD_FILIAL := xFilial("NWD")
		NWD->NWD_CFTADC := cCodLanc
		NWD->NWD_SITUAC := cSituac
		NWD->NWD_CWO    := cCodOper
		NWD->NWD_CANC   := "2"
		NWD->NWD_CODUSR := cUser
		NWD->(MsUnlock())

	Case cAlias == "NT1"  //Fixo
		RecLock( 'NWE', .T. )
		NWE->NWE_FILIAL := xFilial("NWE")
		NWE->NWE_CFIXO  := cCodLanc
		NWE->NWE_SITUAC := cSituac
		NWE->NWE_CWO    := cCodOper
		NWE->NWE_CANC   := '2'
		NWE->NWE_CODUSR := cUser
		NWE->NWE_CMOEDA := aIncLanc[1]  // Código da Moeda

		NWE->(MsUnlock())

	Otherwise
		lRet := .F.
	EndCase

	RestArea( aArea )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JACANCWO
Cancela o WO e volta os lançamentos para Pendente
@param 	cWoCodig			Código do WO que será cancelado
@Return nRet	 				Retorna a quantidade de lançamentos alterados

@author David G. Fernandes
@since 28/12/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JACANCWO(cWoCodig, aObs)
	Local nRet		:= 0
	Local ni		:= 0
	Local nLancWO	:= 0
	Local nLancOK	:= 0
	Local cQuery	:= ""
	Local cQAlias	:= GetNextAlias()
	Local aArea		:= GetArea()
	Local aAreaWO	:= {}
	Local aAreaLan	:= {}
	Local aAreaNUF	:= NUF->(GetArea())
	Local aAreaNXG	:= NXG->(GetArea())
	Local aAreaNX0	:= NX0->(GetArea())

	Local aCampos:= { {"NW0", "NUE", "NW0_CTS"   , 'NW0_CWO', 'NW0_SITUAC', 'NUE_SITUAC', 'NUE_CCLIEN', 'NUE_CLOJA', 'NUE_CCASO', 'NUE_DATATS' },;    //Time-Sheet
	{"NVZ", "NVY", "NVZ_CDESP" , 'NVZ_CWO', 'NVZ_SITUAC', 'NVY_SITUAC', 'NVY_CCLIEN', 'NVY_CLOJA', 'NVY_CCASO', 'NVY_DATA' },;    //Despesas
	{"NW4", "NV4", "NW4_CLTAB" , 'NW4_CWO', 'NW4_SITUAC', 'NV4_SITUAC', 'NV4_CCLIEN', 'NV4_CLOJA', 'NV4_CCASO', 'NV4_DTCONC' },;    //Tabelado
	{"NWD", "NVV", "NWD_CFTADC", 'NWD_CWO', 'NWD_SITUAC', 'NVV_SITUAC', '',           '',          '',          ''},;    //Fatura Adicional
	{"NWE", "NT1", "NWE_CFIXO" , 'NWE_CWO', 'NWE_SITUAC', 'NT1_SITUAC', '',           '',          '',          ''} }    //Fixo

	Local cPadrao	:= "941"     // Lançamento padrão a ser configurado no CT5
	Local cRotina	:= FunName() // Rotina que está gerando o lançamento para ser possivel fazer o posterior rastreamento
	Local cArquivo	:= ""        // Arquivo temporario usado para contabilizacao
	Local nHdlPrv	:= 0         // Handle (numero do arquivo de trabalho) utilizado na contabilizacao
	Local nTotal	:= 0         // Variável totalizadora da contabilizacao
	Local lMostra	:= .T.       // Verifica se mostra ou nao tela de contabilização
	Local lAglutina	:= .T.       // Verifica se aglutina lançamentos com as mesmas entidades contábeis
	Local lGeraCtb	:= .F.
	Local cCodPre	:= ""
	Local lTemFt	:= .F.
	Local cCpClien  := ""
	Local cCpLoja   := ""
	Local cCpCaso   := ""
	Local cTpLanc	:= ""
	Local aOrd := SaveOrd({"NWZ"})

	Private cLote               // Lote Contábil do lançamento, cada módulo tem o seu e está configurado na tabela 09 do SX5
	//LoteCont("PFS")

	BEGIN TRANSACTION

		//Cancela o WO
		RecLock( 'NUF', .F. )
		NUF->NUF_SITUAC := '2'  //Cancelado
		NUF->NUF_DTCAN  := MsDate()
		NUF->NUF_OBSCAN := aObs[1]
		NUF->NUF_CMOTCA := aObs[2]
		NUF->NUF_USRCAN := __CUSERID
		NUF->(MsUnlock())
		NUF->(DbCommit())
		If !Empty( NUF->NUF_CESCR + NUF->NUF_CFATU )
			NXG->(dbSetOrder(5))
			If NXG->(DbSeek(	xFilial("NXG") + NUF->NUF_CESCR + NUF->NUF_CFATU + NUF->NUF_COD ) )
				RecLock("NXG",.F.)
				NXG->NXG_CESCR	:= ""
				NXG->NXG_CFATUR	:= ""
				NXG->NXG_CWO	:= ""
				NXG->(MsUnlock())
				NXG->(DbCommit())

				cCodPre	:= NXG->NXG_CPREFT
			EndIf
		EndIf

		If !Empty(cCodPre)
			lTemFt	:= JA201TemFt(cCodPre)
		EndIf

		for ni := 1 to len(aCampos)

			nLancWO    := 0

			cAliasWO   := aCampos[ni][1]
			cAliasLan  := aCampos[ni][2]
			cCodLanWo  := aCampos[ni][3]
			cCodWo     := aCampos[ni][4]
			cSituacWo  := aCampos[ni][5]
			cSituacLan := aCampos[ni][6]

			cCpClien   := aCampos[ni][7]
			cCpLoja    := aCampos[ni][8]
			cCpCaso    := aCampos[ni][9]
			cCpDtlanc  := aCampos[ni][10]

			Do Case
			Case aCampos[ni][2] == "NUE"
				cTpLanc	:= 'TS'
			Case aCampos[ni][2] == "NVY"
				cTpLanc	:= 'DP'
			Case aCampos[ni][2] == "NV4"
				cTpLanc	:= 'LT'
			OtherWise
				cTpLanc	:= ''
			EndCase

			aAreaWO	:= (cAliasWO)->(GetArea())
			aAreaLan	:= (cAliasLan)->(GetArea())

			// lGeraCtb := (cAliasLan $ "NVY") // Redefinição da contabilização de estorno do WO, conforme especificação funcional.

			cQuery := " SELECT COUNT( WO."+cCodLanWo+") COUNT	  "
			cQuery += "   FROM "+RetSqlName(cAliasWO)+"  WO "
			cQuery += "  WHERE WO.D_E_L_E_T_ = ' '"
			cQuery += "    AND WO."+cAliasWO+"_FILIAL = '" + xFilial( cAliasWO ) + "'"
			cQuery += "    AND WO."+cCodWo+" = '" + cWoCodig + "'"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQAlias,.T.,.T.)

			nLancWO := (cQAlias)->COUNT
			(cQAlias)->( dbcloseArea() )

			if nLancWO > 0
				cFiltro := cCodWo + " == '" + cWOCodig + "'"
				cAux := &( '{|| ' + cFiltro + ' }')

				dBselectArea(cAliasWO)
				(cAliasWO)->( dbSetFilter( cAux, cFiltro ) )
				(cAliasWO)->( dbgotop() )

				/* Redefinição da contabilização de estorno do WO, conforme especificação funcional.
				//Prepara para a contabilizacao
				If lGeraCtb
					cLote	 := LoteCont("PFS")
					cArquivo := ""
					nHdlPrv  := 0
					nTotal   := 0

					// Cabeçalho
					If VerPadrao(cPadrao)
						nHdlPrv := HeadProva(cLote,cRotina,SubStr(cUsername,1,6),@cArquivo)
					EndIf

				EndIf
				*/

				//Ajusta a situação dos lanctos no WO
				nLancOK := 0
				While !( (cAliasWO)->( EOF() ))
					If (cAliasWO)->&(cSituacWo)  == '3' //Cancela se estiver em WO

						//Ajusta a situação do Lancto para pendente
						(cAliasLan)->(dbSetOrder( 1 ) ) 	 //Filial + Cód
						(cAliasLan)->(dbSeek( xFilial(cAliasLan) +  (cAliasWO)->&(cCodLanWo) ) )

						if !( (cAliasLan)->( EOF() ))

							RecLock(cAliasWO, .F. )
							(cAliasWO)->&(cAliasWO+"_CANC") := '1' //WO do Lancto Cancelado
							(cAliasWO)->(MsUnlock())

							RecLock( cAliasLan, .F. )
							(cAliasLan)->&(cSituacLan)      := IIF(lTemFt,  "2", "1") //Lançamento Pendente
							(cAliasLan)->(MsUnlock())

							//Grava na fila de sincronização a alteração
							J170GRAVA(cAliasLan, xFilial(cAliasLan) + (cAliasWO)->&(cCodLanWo), "4")

							/* Redefinição da contabilização de estorno do WO, conforme especificação funcional.
							// Totaliza para Contabilizacao
							If lGeraCtb .And. nHdlPrv > 0
								nTotal += DetProva(nHdlPrv,cPadrao,cRotina,cLote)
							Endif
							*/

							If !Empty(cTpLanc)

								aPfLog := JA202VerPre((cAliasLan)->&(cCpClien), (cAliasLan)->&(cCpLoja), (cAliasLan)->&(cCpCaso), (cAliasLan)->&(cCpDtlanc), cTpLanc)

								If !Empty(aPfLog)
									NX0->(dbSeek(xFilial('NX0') + aPfLog[1][1]))

									If NX0->NX0_SITUAC $ '2|3'  //Pré-Fatura alterével
										RecLock("NX0",.F.)
										NX0->NX0_SITUAC := '3'
										NX0->NX0_USRALT := JurUsuario(__CUSERID)
										NX0->NX0_DTALT  := date()
										NX0->(MsUnlock())
									Endif
								Endif

								JurLogLanc(aPfLog, '', 4, .F., .F.)
							EndIf

							nLancOK ++
						EndIf
					EndIf

					(cAliasWO)->( dbSkip() )
				EndDo

				if (nRet >= 0) .AND. (nLancOK == nLancWO)
					nRet += nLancOK
				Else
					nRet := -1
				EndIf

				/* Redefinição da contabilização de estorno do WO, conforme especificação funcional.
				//Confirma a Contabilizacao
				If lGeraCtb .And. nHdlPrv > 0 .And. nTotal > 0
					RodaProva(nHdlPrv, nTotal)
					cA100Incl(cArquivo,nHdlPrv,3,cLote,lMostra,lAglutina)
				Endif
				*/

				(cAliasWO)->( dbClearFilter( ) )
			EndIf
		Next

		// Redefinição da contabilização de estorno do WO, conforme especificação funcional.
		RestArea( aArea )

		NWZ->(DbSetOrder(1)) // NWZ_FILIAL+NWZ_CODWO+NWZ_CCLIEN+NWZ_CLOJA+NWZ_CCASO+NWZ_CTPDSP+NWZ_CMOEDA
		NWZ->(DbSeek(xFilial("NWZ")+NUF->NUF_COD))
		Do While ! NWZ->(Eof()) .And. NWZ->(NWZ_FILIAL+NWZ_CODWO) == xFilial("NWZ")+NUF->NUF_COD
			//Gera Cabecalho Lancto Contabil
			cLote	 := LoteCont("PFS")
			cArquivo := ""
			nHdlPrv  := 0
			nTotal   := 0

			// Cabeçalho
			If VerPadrao(cPadrao)
				nHdlPrv := HeadProva(cLote,cRotina,SubStr(cUsername,1,6),@cArquivo)
			EndIf

			//Acumula valores para o Lancto Contabil
			If nHdlPrv > 0
				nTotal += DetProva(nHdlPrv,cPadrao,cRotina,cLote)
			EndIf

			//Executa o Lancto Contabil e gera novo Cabecalho
			If nHdlPrv > 0 .And. nTotal > 0
				RodaProva(nHdlPrv, nTotal)
				cA100Incl(cArquivo,nHdlPrv,3,cLote,lMostra,lAglutina)
			EndIf

			NWZ->(DbSkip())
		EndDo

		RestOrd(aOrd)

		if nRet >= 0
			If !Empty( cCodPre )
				JA204RPre(NUF->NUF_CESCR, NUF->NUF_CFATU)
			EndIf
		Else
			RollBackDelTran(STR0016)  // "Problema para cancelar o WO"
		EndIF

	END TRANSACTION

	RestArea( aAreaNX0 )
	RestArea( aAreaNUF )
	RestArea( aAreaNXG )
	RestArea( aAreaWO )
	RestArea( aAreaLan )
	RestArea( aArea )

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JANUFDESC
Descrição dos campos virtuais da tabela NUF

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANUFDESC("NUF_DCLIEN")

@author David Gonçalves Fernandes
@since 04/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANUFDESC(cCampo)
	Local xRet     := Nil
	Local cCFatura := ""
	Local cCEscrit := ""
	Local cMoeda   := ""

	cCodigo  := NUF->NUF_COD
	cCFatura := NUF->NUF_CFATU
	cCEscrit := NUF->NUF_CESCR

	Do Case
	Case cCampo == "NUF_DTEMI"
		xRet := JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DTEMI')
	Case cCampo == "NUF_DTVENF"
		xRet := JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DTVENC')
	Case cCampo == "NUF_CMOEDA"
		xRet := JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_CMOEDA')
	Case cCampo == "NUF_DMOEDA"
		cMoeda := JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_CMOEDA')
		xRet   := JurGetDados('CTO',1,xFilial('CTO')+cMoeda,  'CTO_SIMB')
	Case cCampo == "NUF_VLFATH"
		xRet :=  JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_VLFATH')
	Case cCampo == "NUF_VLFATD"
		xRet :=  JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_VLFATD')
	Case cCampo == "NUF_VLDESC"
		xRet :=  JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_VLDESC')
	Case cCampo == "NUF_DREFIH"
		xRet := JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DREFIH')
	Case cCampo == "NUF_DREFFH"
		xRet := JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DREFFH')
	Case cCampo == "NUF_DREFID"
		xRet := JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DREFID')
	Case cCampo == "NUF_DREFFD"
		xRet := JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DREFFD')
	Case cCampo == "NUF_VLACRE"
		xRet := JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_VLACRE')
	Case cCampo == "NUF_DREFIT"
		xRet := JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DREFIT')
	Case cCampo == "NUF_DREFFT"
		xRet := JurGetDados('NXA',1,xFilial('NXA')+cCEscrit+cCFatura,'NXA_DREFFT')
	Otherwise
		xRet := ""
	EndCase

Return xRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANUGDESC
Descrição dos campos virtuais da tabela NUG

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JA146DESC("NUG_DCLIEN")

@author David Gonçalves Fernandes
@since 04/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANUGDESC(cCampo)
	Local cRet := ""

	Do Case
	Case cCampo == "NUG_DCLIEN"
		cRet := JurGetDados('SA1',1,xFilial('SA1')+NUG->NUG_CCLIEN+NUG->NUG_CLOJA,'A1_NOME')
	Case cCampo == "NUG_DCASO"
		cRet := JurGetDados('NVE',1,xFilial('NVE')+NUG->NUG_CCLIEN+NUG->NUG_CLOJA+NUG->NUG_CCASO,'NVE_TITULO')
	Otherwise
		cRet := ""
	EndCase

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANW0DESC
Retorna a descrição dos campos virtuais da tabela NW0

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANW0DESC("NW0_DATATS")

@author David Gonçalves Fernandes
@since 04/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANW0DESC(cCampo)
	Local cRet    := ""
	Local cCodigo := ""
	Local cClien  := ""
	Local cLoja   := ""
	Local cCaso   := ""
	Local cPart2  := ""

	cCodigo := NW0->NW0_CTS
	cClien  := NW0->NW0_CCLIEN
	cLoja   := NW0->NW0_CLOJA
	cCaso   := NW0->NW0_CCASO

	Do Case
	Case cCampo == "NW0_SIGLA1"
		cRet := JurGetDados("RD0",1,xFilial("RD0")+NW0->NW0_CPART1,"RD0_SIGLA")
	Case cCampo == "NW0_DPART1"
		cRet   := JurGetDados("RD0",1,xFilial("RD0")+NW0->NW0_CPART1,"RD0_NOME")
	Case cCampo == "NW0_CPART2"
		cRet := GetAdvFVal( "NUE", "NUE_CPART2", XFILIAL("NUE") + cCodigo )
	Case cCampo == "NW0_SIGLA2"
		cPart2 := GetAdvFVal( "NUE", "NUE_CPART2", XFILIAL("NUE") + cCodigo )
		cRet := JurGetDados("RD0",1,xFilial("RD0")+cPart2,"RD0_SIGLA")
	Case cCampo == "NW0_DPART2"
		cPart2 := GetAdvFVal( "NUE", "NUE_CPART2", XFILIAL("NUE") + cCodigo )
		cRet   := JurGetDados("RD0",1,xFilial("RD0")+cPart2,"RD0_NOME")
	Case cCampo == "NW0_DCLIEN"
		cRet := JurGetDados("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NOME")
	Case cCampo == "NW0_DCASO"
		cRet := JurGetDados("NVE",1,xFilial("NVE")+cClien+cLoja+cCaso,"NVE_TITULO")
	Case cCampo == "NW0_DMOEDA"
		cRet := JurGetDados("CTO",1,xFilial("CTO")+NW0->NW0_CMOEDA,"CTO_SIMB")
	Otherwise
		cRet := ""
	EndCase

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANVZDESC
Retorna a descrição dos campos virtuais da tabela NVY

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANVZDESC("NVZ_DTDESP")

@author David Gonçalves Fernandes
@since 06/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANVZDESC(cCampo)
	Local cRet    := ""
	Local cCodigo := ""
	Local cClien  := ""
	Local cLoja   := ""
	Local cCaso   := ""
	Local aArea := getArea()

	cCodigo := NVZ->NVZ_CDESP
	cClien  := NVZ->NVZ_CCLIEN
	cLoja   := NVZ->NVZ_CLOJA
	cCaso   := NVZ->NVZ_CCASO

	Do Case
	Case cCampo == "NVZ_DTDESP"
		cRet := JurGetDados("NVY",1,xFilial("NVY")+cCodigo,"NVY_DATA")
	Case cCampo == "NVZ_DCLIEN"
		cRet := JurGetDados("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NOME")
	Case cCampo == "NVZ_DCASO"
		cRet := JurGetDados("NVE",1,xFilial("NVE")+cClien+cLoja+cCaso,"NVE_TITULO")
	Case cCampo == "NVZ_CTPDSP"
		cRet := JurGetDados("NVY",1,xFilial("NVY")+cCodigo,"NVY_CTPDSP")
	Case cCampo == "NVZ_DTPDSP"
		cRet := JurGetDados("NRH",1,xFilial("NRH")+NVZ->NVZ_CTPDSP,"NRH_DESC")
	Case cCampo == "NVZ_DMOEDA"
		cRet := JurGetDados("CTO",1,xFilial("CTO")+NVZ->NVZ_CMOEDA,"CTO_SIMB")
	Otherwise
		cRet := ""
	EndCase

	RestArea(aArea)

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANW4DESC
Retorna a descrição dos campos virtuais da tabela NW4O

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANW4DESC("NW4_DATA")

@author David Gonçalves Fernandes
@since 06/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANW4DESC(cCampo)
	Local xRet      := Nil
	Local cCodigo 	:= ""
	Local cClien  	:= ""
	Local cLoja   	:= ""
	Local cCaso   	:= ""
	Local cTpSrv  	:= ""
	Local cMoeda  	:= ""

	cCodigo 	:= NW4->NW4_CLTAB
	cClien  	:= NW4->NW4_CCLIEN
	cLoja   	:= NW4->NW4_CLOJA
	cCaso   	:= NW4->NW4_CCASO

	Do Case
	Case cCampo == "NW4_DATA"
		xRet := GetAdvFVal("NV4", "NV4_DTLANC", XFILIAL("NV4") + cCodigo )
	Case cCampo == "NW4_SIGLA1"
		xRet := JurGetDados("RD0",1,xFilial("RD0")+NW4->NW4_CPART1,"RD0_SIGLA")
	Case cCampo == "NW4_DPART1"
		xRet   := JurGetDados("RD0",1,xFilial("RD0")+NW4->NW4_CPART1,"RD0_NOME")
	Case cCampo == "NW4_DCLIEN"
		xRet := JurGetDados("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NOME")
	Case cCampo == "NW4_DCASO"
		xRet := JurGetDados("NVE",1,xFilial("NVE")+cClien+cLoja+cCaso,"NVE_TITULO")
	Case cCampo == "NW4_CTPSRV"
		xRet := GetAdvFVal("NV4", "NV4_CTPSRV", XFILIAL("NV4") + cCodigo )
	Case cCampo == "NW4_DTPSRV"
		cTpSrv := GetAdvFVal("NV4", "NV4_CTPSRV", XFILIAL("NV4") + cCodigo )
		xRet := JurGetDados("NRD",1,xFilial("NRD")+cTpSrv,"NRD_DESCH")
	Case cCampo == "NW4_DMOEDH"
		xRet   := JurGetDados("CTO",1,xFilial("CTO")+NW4->NW4_CMOEDH,"CTO_SIMB")
	Case cCampo == "NW4_CMOEDT"
		xRet := GetAdvFVal("NV4", "NV4_CMOED", XFILIAL("NV4") + cCodigo)
	Case cCampo == "NW4_DMOEDT"
		cMoeda := GetAdvFVal("NV4", "NV4_CMOED", XFILIAL("NV4") + cCodigo)
		xRet   := JurGetDados("CTO",1,xFilial("CTO")+cMoeda,"CTO_SIMB")
	Case cCampo == "NW4_VALORT"
		xRet := GetAdvFVal("NV4", "NV4_VLDFAT", XFILIAL("NV4") + cCodigo)
	Otherwise
		xRet := ""
	EndCase

Return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JVldAnoMes
Retorna a validar se uma data no fomato Ano Mes("201001") esta correta.

@param 		cAnoMes		Campo com data no formato de ano mes
@Return 	nRet	 		.T./.F.
@Sample 	JVldAnoMes("201001")

@author Felipe Bonvicini Conti
@since 12/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JVldAnoMes(cAnoMes)
	Local lRet := .T.
	Local nAno, nMes

	ParamType 0 Var cAnoMes As Character Optional Default &__ReadVar

	IF !Empty(cAnoMes)
		nAno := Val(SubStr(cAnoMes, 1, 4))
		nMes := Val(SubStr(cAnoMes, 5, 2))

		if (nAno < 0000 .Or. nAno > 9999) .Or. (nMes < 01 .Or. nMes > 12)
			lRet := .F.
			JurMsgErro(STR0011, ,STR0134) //# "Data informada está inválida!" ## "Informe uma data válida."
		EndIF
	EndIF

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANWCDESC
Retorna a descrição dos campos virtuais da tabela NWWC

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANWCDESC("NWC_CCLIEN")

@author David Gonçalves Fernandes
@since 13/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANWCDESCS()
	Local cRet := ""
	Local cMoeda := ""
	Local cCampo := AllTrim(ReadVar())

	cCodigo := NWC->NWC_CEXITO
	cClien  := JurGetDados("NUI",1,xFilial("NUI")+cCodigo,"NUI_CCLIEN")
	cLoja   := JurGetDados("NUI",1,xFilial("NUI")+cCodigo,"NUI_CLOJA")
	cCaso   := JurGetDados("NUI",1,xFilial("NUI")+cCodigo,"NUI_NUMCAS")

	Do Case
	Case "NWC_CCLIEN" $ cCampo
		cRet := cClien
	Case "NWC_CLOJA"  $ cCampo
		cRet := cLoja
	Case "NWC_DCLIEN" $ cCampo
		cRet := JurGetDados("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NOME")
	Case "NWC_CCASO"  $ cCampo
		cRet := cCaso
	Case "NWC_DCASO"  $ cCampo
		cRet := JurGetDados("NVE",1,xFilial("NVE")+cClien+cLoja+cCaso,"NVE_TITULO")
	Case "NWC_PARC "  $ cCampo
		cRet := JurGetDados("NUI",1,xFilial("NUI")+cCodigo,"NUI_PARC")
	Case "NWC_DTVENC" $ cCampo
		cRet := JurGetDados("NUI",1,xFilial("NUI")+cCodigo,"NUI_DTVENC")
	Case "NWC_CMOEDA" $ cCampo
		cRet := JurGetDados("NUI",1,xFilial("NUI")+cCodigo,"NUI_CMOEDA")
	Case "NWC_DMOEDA" $ cCampo
		cMoeda := JurGetDados("NUI",1,xFilial("NUI")+cCodigo,"NUI_CMOEDA")
		cRet   := JurGetDados("CTO",1,xFilial("CTO")+cMoeda,"CTO_SIMB")
	Case "NWC_VALOR"  $ cCampo
		cRet := AllTrim(Transform( JurGetDados("NUI",1,xFilial("NUI")+cCodigo,"NUI_VALOR"), '@E 99,999,999,999.99'))
	Otherwise
		cRet := ""
	EndCase

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANWDDESC
Retorna a descrição dos campos virtuais da tabela NWD

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANWDDESC("NWD_CCLIEN")

@author David Gonçalves Fernandes
@since 13/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANWDDESCS()
	Local cRet := ""
	Local cMoeda := ""
	Local cCampo := AllTrim(ReadVar())
	Local cFatura	:= NWD->NWD_CFATUR
	Local cEscr		:= NWD->NWD_CESCR
	cCodigo := NWD->NWD_CFTADC

	If !Empty(cEscr+cFatura)
		cClien  := JurGetDados("NXA",1,xFilial("NXA")+cEscr+cFatura,"NXA_CLIPG")
		cLoja   := JurGetDados("NXA",1,xFilial("NXA")+cEscr+cFatura,"NXA_LOJPG")
	Else
		cClien  := JurGetDados("NVV",1,xFilial("NVV")+cCodigo,"NVV_CCLIEN")
		cLoja   := JurGetDados("NVV",1,xFilial("NVV")+cCodigo,"NVV_CLOJA")
	EndIf




	//	cCaso   := JurGetDados("NVV",1,xFilial("NVV")+cCodigo,"NVV_NUMCAS")
	Do Case
	Case "NWD_CCLIEN"  $ cCampo
		cRet := cClien
	Case "NWD_CLOJA"  $ cCampo
		cRet := cLoja
	Case "NWD_DCLIEN" $ cCampo
		cRet := JurGetDados("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_NOME")
	Case "NWD_PARC" $ cCampo
		cRet := JurGetDados("NVV",1,xFilial("NVV")+cCodigo,"NVV_PARC")
	Case "NWD_DTINIH" $ cCampo
		cRet := JurGetDados("NVV",1,xFilial("NVV")+cCodigo,"NVV_DTINIH")
	Case "NWD_DTFIMH" $ cCampo
		cRet := JurGetDados("NVV",1,xFilial("NVV")+cCodigo,"NVV_DTFIMH")
	Case "NWD_CMOE1" $ cCampo
		cRet := JurGetDados("NVV",1,xFilial("NVV")+cCodigo,"NVV_CMOE1")
	Case "NWD_DMOE1" $ cCampo
		cMoeda := JurGetDados("NXA",1,xFilial("NXA")+cEscr+cFatura,"NXA_CMOEDA")
		cRet := JurGetDados("CTO",1,xFilial("CTO")+cMoeda,"CTO_SIMB")
	Case "NWD_VALORH" $ cCampo
		cRet := AllTrim(Transform( JurGetDados("NXA",1,xFilial("NXA")+cEscr+cFatura,"NXA_VLFATH"), '@E 99,999,999,999.99'))
	Case "NWD_DTINID" $ cCampo
		cRet := JurGetDados("NVV",1,xFilial("NVV")+cCodigo,"NVV_DTINID")
	Case "NWD_DTFIMD" $ cCampo
		cRet := JurGetDados("NVV",1,xFilial("NVV")+cCodigo,"NVV_DTFIMD")
	Case "NWD_CMOE2" $ cCampo
		cRet := JurGetDados("NVV",1,xFilial("NVV")+cCodigo,"NVV_CMOE2")
	Case "NWD_DMOE2" $ cCampo
		cMoeda := JurGetDados("NXA",1,xFilial("NXA")+cEscr+cFatura,"NXA_CMOEDA")
		cRet := JurGetDados("CTO",1,xFilial("CTO")+cMoeda,"CTO_SIMB")
	Case "NWD_VALORD" $ cCampo
		cRet := AllTrim(Transform( JurGetDados("NXA",1,xFilial("NXA")+cEscr+cFatura,"NXA_VLFATD"), '@E 99,999,999,999.99'))
	Case "NWD_VALORT" $ cCampo
		cRet := ""
		//cRet := AllTrim(Transform( JurGetDados("NXA",1,xFilial("NXA")+cEscr+cFatura,"NXA_VLFATD"), '@E 99,999,999,999.99'))
	Otherwise
		cRet := ""
	EndCase
Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JANWEDESC
Retorna a descrição dos campos virtuais da tabela NWE

@param 		cCampo		Campo virtual que irá exibir a descrição
@Return 	nRet	 		Descrição a ser exibida no campo
@Sample 	JANWEDESC("NWE_CCLIEN")

@author David Gonçalves Fernandes
@since 13/01/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JANWEDESCS()
	Local cRet   := ""
	Local cContr := ""
	Local cMoeda := ""
	Local cCampo := AllTrim(ReadVar())

	cCodigo := NWE->NWE_CFIXO
	cContr  := JurGetDados("NT1",1,xFilial("NT1")+cCodigo,"NT1_CCONTR")
	Do Case
	Case "NWE_CCONTR" $ cCampo
		cRet := cContr
	Case "NWE_DCONTR" $ cCampo
		cRet := JurGetDados("NT0",1,xFilial("NT0")+cContr,"NT0_NOME")
	Case "NWE_PARC" $ cCampo
		cRet := JurGetDados("NT1",1,xFilial("NT1")+cCodigo,"NT1_PARC")
	Case "NWE_DATAVE" $ cCampo
		cRet := JurGetDados("NT1",1,xFilial("NT1")+cCodigo,"NT1_DATAVE")
	Case "NWE_DATAIN" $ cCampo
		cRet := JurGetDados("NT1",1,xFilial("NT1")+cCodigo,"NT1_DATAIN")
	Case "NWE_DATAFI" $ cCampo
		cRet := JurGetDados("NT1",1,xFilial("NT1")+cCodigo,"NT1_DATAFI")
	Case "NWE_CMOEDA" $ cCampo
		cRet := JurGetDados("NT0",1,xFilial("NT0")+cContr,"NT0_CMOEF")
	Case "NWE_DMOEDA" $ cCampo
		cMoeda := JurGetDados("NT0",1,xFilial("NT0")+cContr,"NT0_CMOEF")
		cRet := JurGetDados("CTO",1,xFilial("CT0")+cMoeda,"CTO_SIMB")
	Case "NWE_VALORB" $ cCampo
		cRet := AllTrim(Transform( JurGetDados("NT1",1,xFilial("NT1")+cCodigo,"NT1_VALORB"), '@E 99,999,999,999.99'))
	Case "NWE_VALORA" $ cCampo
		cRet := AllTrim(Transform( JurGetDados("NT1",1,xFilial("NT1")+cCodigo,"NT1_VALORA"), '@E 99,999,999,999.99'))
	Case "NWE_DATAAT" $ cCampo
		cRet := JurGetDados("NT1",1,xFilial("NT1")+cCodigo,"NT1_DATAAT")
	Otherwise
		cRet := ""
	EndCase
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHIST
Ritina para comparar os campos.

@param 	oModel 		Model
@param 	cMaster 	Nome do grid mastes
@param 	cDetail		Nome do grid hist.
@param 	aCposM		Array com campos do master
@param 	aCposD		Array com campos do Hist.
@param 	cPAnoMes	Caracters com data de ano mes pré definida.
@param 	cCpoCond 	Nome do campo para condição de busca.
@param 	cCondicao Valor a ser encontrado para condição.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURHIST(oModel, cMaster, cDetail, aCposM, aCposD, cPAnoMes, cCpoCondM, cCpoCondD, lForceAdd)
	Local nOperation
	Local nQtLin     := 0
	Local nI         := 0
	Local cAnoMes    := cPAnoMes
	Local lUsaHist   := SuperGetMV( 'MV_JURHS1',, .F. )
	Local lHstMesAnt := SuperGetMV( 'MV_JURHS2',, .F. )
	Local lRet       := .T.
	Local nPosAnoMes, nPos
	Local nPosAMIni	 := 1
	Local nPosAMFim  := 2
	Local nPosCond   := 3
	Local nIdOrig    := 4
	Local oModelM := oModel:GetModel(cMaster)
	Local oModelD := oModel:GetModel(cDetail)
	Local cTableM := oModelM:oFormModelStruct:aTable[1]
	Local cTableD := oModelD:oFormModelStruct:aTable[1]
	Local nLinTblOld, nColDel, nPosValido
	Local cCondicao := ""
	Local aColsOrd := {}
	Local nLines   := 0
	Local nTemp    := 0

	Default cPAnoMes  := ""
	Default cCpoCondD := ""
	Default cCpoCondM := ""
	Default lForceAdd := .T.

	cAnoMes    := cPAnoMes

	nLinTblOld := oModelD:nLine

	nOperation := oModel:GetOperation()

	If !Empty(cCpoCondD)
		cCondicao := FwFldGet(cCpoCondM)
	EndIF

	If nOperation == OP_INCLUIR
		cAnoMes := '190001'
	EndIf

	If Empty(cAnoMes)

		If lUsaHist
			If lHstMesAnt
				cAnoMes := AnoMes(MsSomaMes(MsDate(),-1))
			Else
				cAnoMes := AnoMes(MsDate())
			EndIf
		Else
			cAnoMes := AnoMes(MsDate())

			//Retorna o Menor Ano-Mês que estiver no Grid de histórico
			nQtLin := oModelD:GetQtdLine()
			For nI := 1 To nQtLin
				oModelD:GoLine(nI)
				If !Empty(oModelD:GetValue( cTableD+"_AMINI", nI )  ) .And. (oModelD:GetValue( cTableD+"_AMINI", nI ) < cAnoMes) .And. ;
						JURHSTCOND(oModelD,nI,cCpoCondD,cCondicao) .And. !oModelD:IsDeleted()
					cAnoMes := oModelD:GetValue( cTableD+"_AMINI", nI )
				EndIf
			Next
		EndIf

	EndIf

	If !Empty(cCpoCondD)
		JurHstFix(oModelM, oModelD, cCpoCondD, cCpoCondM, cAnoMes)
	EndIF

	If JMdlNewLine(oModelD)
		lRet := oModelD:DeleteLine(.T.)
	EndIf

	lRet = !( !Empty(cCpoCondD) .And. oModelM:IsDeleted() )

	If nOperation == OP_INCLUIR .OR. nOperation == OP_ALTERAR .And. lRet

		For nI := 1 To oModelD:GetQtdLine()
			If !oModelD:IsDeleted(nI) .And. !oModelD:IsEmpty(nI)
				aAdd(aColsOrd,{oModelD:GetValue(cTableD+"_AMINI",nI),oModelD:GetValue(cTableD+"_AMFIM",nI), Iif(!Empty(cCpoCondD),oModelD:GetValue(cCpoCondD,nI),""), nI})
			Endif
		Next

		nTemp := aScan(aColsOrd, {|x| !Empty(AllTrim(x[nPosAMIni])) .And. Empty(AllTrim(x[nPosAMFim])) .And. ;
			IIf(!Empty(cCpoCondD), x[nPosCond] == cCondicao, .T.) })

		//Preenche a variável nPosValido com a posição original da linha no modelo porque no array só temos linhas válidas.
		If !Empty(nTemp)
			nPosValido := aColsOrd[nTemp][nIdOrig]
		Else
			nPosValido := 0
		Endif

		If !Empty(nPosValido) .And. !cAnoMes == oModelD:GetValue(cTableD+"_AMINI", nPosValido) .And. ;
				!JURHSTCOMP(oModelD, oModelM, aCposM, aCposD, nPosValido)
			cAnoMes := oModelD:GetValue(cTableD+"_AMINI", nPosValido)
		EndIf

		If Empty(cCpoCondD)
			nTemp := aScan(aColsOrd, {|x| AllTrim(x[nPosAMIni]) == cAnoMes})
			nPos := Iif(!Empty(nTemp),aColsOrd[nTemp][nIdOrig],0)
		Else
			nTemp := aScan(aColsOrd, {|x| AllTrim(x[nPosAMIni]) == cAnoMes .And. x[nPosCond] == cCondicao})
			nPos := Iif(!Empty(nTemp),aColsOrd[nTemp][nIdOrig],0)
		EndIF

		If nOperation == OP_INCLUIR .Or. (nPos > 0  .And. ( JURHSTCOMP(oModelD, oModelM, aCposM, aCposD, nPos) ) ) .Or. ;
				(nPos == 0 .Or. ( JURHSTISUPD(oModelM, aCposM) ) ) .Or. oModelD:IsUpdated() .Or. ;
				JURHSTAllDELL(oModelD)
			// Atualiza Ano/Mes final na tabela de Historico
			While (nPosMesAnt := JUHSTAJFIM(oModelD, cAnoMes, cTableD, cCpoCondD, cCondicao)) > 0
				oModelD:GoLine( nPosMesAnt )
				If !oModelD:IsDeleted() .And.;
						!oModelD:SetValue( cTableD+"_AMFIM", IIf(oModelD:GetValue(cTableD+"_AMINI") < cAnoMes, AnoMes(MsSomaMes(StoD(cAnoMes+"01"),-1)), cAnoMes))
					lRet := .F.
					JurMsgErro(STR0012) //"Erro ao gravar a data final do histórico"
					Exit
				Endif
			EndDo

			If nPos > 0
				oModelD:GoLine( nPos )
			Else
				If lForceAdd
					nQtLin := oModelD:GetQtdLine()
					oModelD:AddLine()
					nPos := oModelD:nLine
					If oModelD:nLine <= nQtLin
						lRet := .F.
						JurMsgErro(STR0041) // "Erro ao criar linha do histórico"
					EndIf
				EndIf
			EndIf

			If nPos > 0                                        .And. ;
					lRet                                             .And. ;
					!oModelD:IsDeleted()             							   .And. ;
					!(oModelD:SetValue( cTableD+"_AMINI" , cAnoMes ) .And. ;
					oModelD:ClearField(cTableD+"_AMFIM")             .And. ;
					JURHSTSET(oModelM, oModelD, aCposM, aCposD)  )
				JurMsgErro(STR0013) //"Não foi possível gravar o histórico do caso"
				lRet := .F.
			EndIF

		EndIf

		If lRet
			//Verifica se há registros inconsistentes
			//Hist. das Tabelas
			nQtLin := oModelD:GetQtdLine()
			For nI := 1 To nQtLin
				oModelD:GoLine( nI )
				If ((oModelD:GetValue( cTableD+"_AMINI", nI ) > cAnoMes) .OR. Empty(oModelD:GetValue( cTableD+"_AMINI", nI )) .Or. ;
						(!lUsaHist .And. !Empty(oModelD:GetValue( cTableD+"_AMINI", nI )) .And. !Empty(oModelD:GetValue( cTableD+"_AMFIM", nI ))) ) .And. ;
						JURHSTCOND(oModelD, nI, cCpoCondD, cCondicao)
					oModelD:DeleteLine(.T.)
				EndIf
			Next
		EndIf
		oModelD:GoLine(nLinTblOld)

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JHCorriFim
Rotina para corrigir a existencia de linhas sobrepostas na inclusão

@author Felipe Bonvicini Conti
@since 23/11/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JHCorriFim(oModelD, cTableD, cAnoMes, nI, cCpoCondD, cCondicao)
	Local aRet := {}
	Local lRet := .T.

	If !oModelD:IsDeleted()
		IF !Empty(cCpoCondD) .And. !Empty(cCondicao) .And. !(FwFldGet(cCpoCondD,,,.F.) == NIL)
			aRet := JFindMdlM(oModelD, ;
				"FwFldGet('"+cCpoCondD+"') == '"+cCondicao+"' .And. FwFldGet('"+cTableD+"_AMINI') == '"+oModelD:GetValue(cTableD+"_AMFIM", nI)+"'", ;
				{"POSICAO"})
		Else
			aRet := JFindMdl(oModelD, cTableD+"_AMINI", oModelD:GetValue(cTableD+"_AMFIM", nI), {"POSICAO"})
		EndIf

		If !Empty(aRet)
			oModelD:GoLine(nI)
			//			lRet := oModelD:SetValue(cTableD+"_AMFIM", AnoMes(MsSomaMes(StoD(FwFldGet(cTableD+"_AMFIM")+"01"),-1)))
			lRet := oModelD:SetValue( cTableD+"_AMFIM", IIf(oModelD:GetValue(cTableD+"_AMINI") < cAnoMes, AnoMes(MsSomaMes(StoD(cAnoMes+"01"),-1)), cAnoMes))
		EndIF
	EndIf

	If lRet .And. nI-1 > 0
		lRet := JHCorriFim(oModelD, cTableD, cAnoMes, nI-1, cCpoCondD, cCondicao)
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurHstFix
Rotina para corrigir registros no grid de histórico

@author Felipe Bonvicini Conti
@since 09/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurHstFix(oModelM, oModelD, cCpoCondD, cCpoCondM, cAnoMes)
	Local nQtLinD   := oModelD:GetQtdLine()
	Local nQtLinM   := oModelM:GetQtdLine()
	Local nLinOldD  := oModelD:nLine
	Local nLinOldM  := oModelM:nLine
	Local cTableM   := oModelM:oFormModelStruct:aTable[1]
	Local cTableD   := oModelD:oFormModelStruct:aTable[1]
	Local nCodPosM  := 1
	Local nI        := 0
	Local lUsaHist	:= SuperGetMV('MV_JURHS1',,.T.) //Habilita a gravação dos históricos
	Local aColsM    := {}

	If !JMdlNewLine(oModelD)

		For nI := 1 to nQtLinM
			If !oModelM:IsDeleted(nI) .And. !oModelM:IsEmpty(nI)
				aAdd(aColsM, {oModelM:GetValue(cCpoCondM,nI)})
			EndIf
		Next

		For nI := 1 to nQtLinD
			oModelD:GoLine(nI)
			If !oModelD:IsDeleted() .And. !oModelD:IsEmpty() .And. Empty(oModelD:GetValue(cTableD+"_AMFIM")) .And. ;
					aScan(aColsM, oModelD:GetValue(cCpoCondD)) == 0

				If oModelD:GetValue(cTableD+"_AMINI") == cAnoMes .Or. Empty(oModelD:GetValue(cCpoCondD))
					If !lUsaHist  //Ch 7719 - apagar o histórico conforme parametro MV_JURHS1
						oModelD:DeleteLine(.T.)
					EndIf
				Else
					oModelD:SetValue( cTableD+"_AMFIM", AnoMes(MsSomaMes(SToD(cAnoMes+"01"),-1)) )
				EndIf

			EndIf
		Next

	EndIf

	oModelD:GoLine(nLinOldD)
	oModelM:GoLine(nLinOldM)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHSTCOMP
Rotina para comparar os campos.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHSTCOMP(oModelD, oModelM, aCposM, aCposD, nPos)
	Local lRet := .F.
	Local nI, nQtd := Len(aCposM)

	For nI := 1 to nQtd
		//		If oModelD:GetValue(aCposD[nI] , nPos) <> oModelM:GetValue(aCposM[nI])
		If oModelD:GetValue(aCposD[nI] , nPos) <> FwFldGet(aCposM[nI])
			lRet := .T.
		EndIf
	Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHSTISUPD
Ritina para verificar se o field foi alterado.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHSTISUPD(oModelM, aCposM)
	Local lRet 			:= .F.
	Local nI 				:= 0
	Local nAt 				:= 0
	Local nQtd 			:= Len(aCposM)
	Local aStruct  	:= oModelM:oFormModelStruct:GetFields()

	For nI := 1 to nQtd
		//		If oModelM:IsFieldUpdated(aCposM[nI])
		nAt := aScan( aStruct, { |e| e[MODEL_FIELD_IDFIELD] ==  aCposM[nI]  } )

		lRet := nAt > 0

		If lRet .And. (aStruct[nAt][MODEL_FIELD_VIRTUAL]) == .F. // se não é campo virtual
			If &(SubString(aCposM[nI],1,At("_",aCposM[nI])-1)+"->"+aCposM[nI]) <> FwFldGet(aCposM[nI])
				lRet := .T.
			EndIF
		EndIF

	Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHSTCOND
Ritina para verificar a condição de master/detail

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHSTCOND(oModel, nI, cCpoCondD, cCondicao)
	Local lRet := .T.

	IF !Empty(cCpoCondD) .And. !Empty(cCondicao)
		lRet := oModel:GetValue(cCpoCondD, nI) == cCondicao
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHSTAllDELL
Ritina para verificar todas as linhas estao deletadas.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 12/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHSTAllDELL(oModelD)
	Local lRet := .F.
	Local nI, nQtd  := oModelD:GetQtdLine()
	Local nDeleteds := 0
	Local nLnOld    := oModelD:nLine

	For nI := 1 to nQtd
		oModelD:GoLine(nI)
		If oModelD:IsDeleted()
			nDeleteds += 1
		EndIF
	Next
	oModelD:GoLine(nLnOld)

	lRet := nDeleteds == nQtd

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHSTSET
Ritina para setar os valores dos campos.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHSTSET(oModelM, oModelD, aCposM, aCposD)
	Local lRet := .F.
	Local nI, nQtd := Len(aCposM)
	Local nSucesso := 0

	For nI := 1 to nQtd
		If oModelD:LoadValue( aCposD[nI] , FwFldGet(aCposM[nI]) )
			//		If oModelD:SetValue( aCposD[nI], FwFldGet(aCposM[nI]) )
			nSucesso += 1
		EndIf
	Next

	lRet := nQtd == nSucesso

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Jur070VMIni
Validação da data inicial no cadastro de histórico

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 10/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JHISTVMIni(cAlias)
	Local lRet := .T.
	Local lHstMesAnt := SuperGetMV( 'MV_JURHS2',, .T. ) // Considerar a alteração dos cadatros ajustando o históricos no mês anterior
	Local lUsaHist   := SuperGetMV( 'MV_JURHS1',, .F. )
	Local dData := MsDate()

	IF JVldAnoMes(FwFldGet(cAlias+"_AMINI"))

		If lHstMesAnt .And. lUsaHist
			dData := MsSomaMes(dData,-1)
		Endif

		If FwFldGet(cAlias+"_AMINI") > MesAno(dData)
			lRet := .F.
			JurMsgErro(STR0014) //"Não é permitido histórico futuro"
		Endif

	Else
		lRet := .F.
	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JHistValid
Validação da data inicial no cadastro de histórico

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 10/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JHistValid(oGrid, aCpoCond)
	Local lHstMesAnt := SuperGetMV( 'MV_JURHS2',, .T. ) // Considerar a alteração dos cadatros ajustando o históricos no mês anterior
	Local lUsaHist   := SuperGetMV( 'MV_JURHS1',, .F. )
	Local dData      := MsDate()
	Local lRet 			 := .T.
	Local cStruct    := oGrid:GetID()
	Local oStruct    := oGrid:GetModel():GetModel( cStruct )
	Local cAlias     := oStruct:oFormModelStruct:aTable[1]
	Local nOperation := oGrid:GetModel():GetOperation()
	Local nPosSobre  := 0
	Local nposBranco := 0
	Local cMsg       := ""
	Local aColsOrd   := {}
	Local nLinha     := 0
	Local nPosAMIni  := 1
	Local nPosAMFim  := 2
	Local nI			:= 0

	Default aCpoCond := ""

	If JVldAnoMes(oGrid:GetValue(cAlias+"_AMINI"))

		If lHstMesAnt .And. lUsaHist
			dData := MsSomaMes(dData,-1)
		Endif

		If oGrid:GetValue(cAlias+"_AMINI") > MesAno(dData) .Or. (!Empty(oGrid:GetValue(cAlias+"_AMFIM")) .AND. oGrid:GetValue(cAlias+"_AMFIM") > MesAno(dData))
			lRet := .F.
			cMsg := STR0014 //"Não é permitido histórico futuro"
		Endif

		If oStruct <> NIL .And. nOperation == OP_INCLUIR .OR. nOperation == OP_ALTERAR //Inclusão (3) ou Alteração (4)

			nLinha := oStruct:nLine

			For nI := 1 to oGrid:GetQtdLine()
				If !oGrid:IsDeleted(nI) .And. !oGrid:IsEmpty(nI)
					aAdd(aColsOrd, {oGrid:GetValue(cAlias+"_AMINI",nI), oGrid:GetValue(cAlias+"_AMFIM",nI)})
				EndIf
			Next

			//Não permitir inclusão de mais de 1 hist com ano-mês final em branco para o mesmo participante e mesma tabela
			If lRet
				If Empty(oStruct:GetValue(cAlias+"_AMFIM"))

					nposBranco :=	ascan(aColsOrd, {|x| Empty( x[ nPosAMFim ] ) .AND. ;
						!Empty( x[ nPosAMIni ] )																	      .AND. ;
						x[ nPosAMIni ] <> oStruct:GetValue(cAlias+"_AMINI") 			   .AND. ;
						IIf(!Empty(aCpoCond), JHstVldCpo(aCpoCond,oStruct,x), .T.) } )

					If nposBranco > 0
						cMsg := STR0025 // "É preciso preencher o ano-nês final deste histórico"
						lRet := .F.
					Endif

				EndIf

				//Não permitir períodos sobrepostos
				// Ordena os dados em uma copia, para nao prejudicar a referencia do aCols
				aSort( aColsOrd,,, { |aX,aY| aX[nPosAmIni] > aY[nPosAmIni] } )

				//Verifica se o ano-mês inicial é menor ou igual a algum ano-mês final de período anterior
				if !Empty(oStruct:GetValue(cAlias+"_AMFIM"))
					nPosSobre :=		ascan(aColsOrd, {|x| x[ nPosAMIni ]  <  oStruct:GetValue(cAlias+"_AMINI") 			 .AND. ; //períodos anteriores
					x[ nPosAMFim ]  >= oStruct:GetValue(cAlias+"_AMINI")        .AND. ;
						x[ nPosAMIni ]  <> x[ nPosAMFim ]									 			   .AND. ;
						IIf(!Empty(aCpoCond), JHstVldCpo(aCpoCond,oStruct,x), .T.) } )
				EndIf
				//Verifica se o ano-mês final é maior ou igual a algum ano-mês inicial de período posterior
				if nPosSobre == 0 .AND. !Empty(oStruct:GetValue(cAlias+"_AMFIM"))
					nPosSobre :=		ascan(aColsOrd, {|x| x[ nPosAMIni ]  >  oStruct:GetValue(cAlias+"_AMINI") 			 .AND. ; //períodos posteriores
					x[ nPosAMIni ]  <= oStruct:GetValue(cAlias+"_AMFIM") 			 .AND. ;
						x[ nPosAMIni ]  <> x[ nPosAMFim ]				            			 .AND. ;
						IIf(!Empty(aCpoCond), JHstVldCpo(aCpoCond,oStruct,x), .T.) } )
				EndIf
				//Verifica se o ano-mês inicial do período aberto é menor ou igual a algum ano-mês final
				if nPosSobre == 0 .AND. Empty(oStruct:GetValue(cAlias+"_AMFIM"))
					nPosSobre :=		ascan(aColsOrd, {|x| x[ nPosAMFim ] >= oStruct:GetValue(cAlias+"_AMINI") 				.AND. ;
						!Empty( x[ nPosAMFim ] ) 							             				.AND. ; //Períodos fechados
					IIf(!Empty(aCpoCond), JHstVldCpo(aCpoCond,oStruct,x), .T.) } )
				EndIf
				//Verifica se o ano-mês inicial é maior que algum ano-mês inicial em aberto
				if nPosSobre == 0 .AND. !Empty(oStruct:GetValue(cAlias+"_AMFIM"))
					nPosSobre :=		ascan(aColsOrd, {|x| x[ nPosAMIni ] <= oStruct:GetValue(cAlias+"_AMINI") 				.AND. ;
						Empty( x[ nPosAMFim ] )  													 				.AND. ; //Período aberto
					IIf(!Empty(aCpoCond), JHstVldCpo(aCpoCond,oStruct,x), .T.) } )
				EndIf

				If nPosSobre > 0
					lRet := .F.
					cMsg := STR0026 // "Períodos sobrepostos no histórico"
				EndIf

				oStruct:GoLine(nLinha)
			EndIf

			If !lRet
				JurMsgErro(cMsg)
			EndIf

		EndIf

	Else
		lRet := .F.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JHstVldCpo
Validação da dos campos de condição

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 11/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JHstVldCpo(aCpoCond, oStruct, aColsOrd)
	Local lRet      := .T.
	Local nQtd      := Len(aCpoCond)
	Local nPosCond, cCondicao
	Local nSucesso  := 0
	Local nI

	For nI := 1 to nQtd
		nPosCond  := GdFieldPos(aCpoCond[nI], oStruct:aHeader)
		cCondicao := FwFldGet(aCpoCond[nI])
		If aColsOrd[nPosCond] == cCondicao
			nSucesso++
		EndIF
	Next

	lRet := nQtd == nSucesso

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JHISTVMFim
Validação da data final no cadastro de histórico

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 10/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JHISTVMFim(cAlias)
	Local lRet := .F.

	If JVldAnoMes(FwFldGet(cAlias+"_AMFIM"))

		lRet := Vazio(M->&(cAlias+"_AMFIM")) .Or. FwFldGet(cAlias+"_AMFIM") >= FwFldGet(cAlias+"_AMINI")

		IF !lRet
			JurMsgErro(STR0015) //"Ano-Mes final deve ser maior que Ano-Mes inicial"
		EndIF
		/*
		If lRet
			JHISTVMIni(cAlias)
		EndIF
		*/
	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUHSTAJFIM
Função utilizada para o while do historico

@author Felipe Bonvicini Conti
@since 04/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JUHSTAJFIM(oModel, cAnoMes, cTableD, cCpoCondD, cCondicao)
	Local nI, nPosMesAnt := 0
	Local nQtd := oModel:GetQtdLine()

	For nI := 1 to nQtd

		IF JModelGoLn(oModel, nI) .And. !oModel:IsDeleted()

			If oModel:GetValue(cTableD+"_AMINI", nI) <= cAnoMes .And. ;
					Empty(oModel:GetValue(cTableD+"_AMFIM", nI)) .And. !Empty(oModel:GetValue(cTableD+"_AMINI", nI))

				If JURHSTCOND(oModel,nI,cCpoCondD,cCondicao)
					nPosMesAnt := nI
					Exit
				EndIF

			EndIF

		EndIF

	Next

Return nPosMesAnt

//-------------------------------------------------------------------
/*/{Protheus.doc} JLoadGrid
Faz a carga dos dados da grid e ordena decrescente pelo campo informado

@author Felipe Bonvicini Conti
@since 05/11/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function JLoadGrid( oGrid, cCampo, oModel)
	Local nOperacao := oGrid:GetModel():GetOperation()
	Local aStruct   := oGrid:oFormModelStruct:GetFields()
	Local nAt       := 0
	Local aRet      := {}

	If nOperacao <> OP_INCLUIR

		aRet := FormLoadGrid(oGrid)

		// Ordena decrescente pelo campo informado
		If ( nAt := aScan( aStruct, { |e| e[MODEL_FIELD_IDFIELD] == cCampo } ) ) > 0
			aSort( aRet,,, { |aX,aY| aX[2][nAt] > aY[2][nAt] } )
		EndIf

	EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JValidDts
Função utilizada para validar se a data inicial é menor do que a final.

@author Felipe Bonvicini Conti
@since 14/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JValidDts(cCpoDataIni, cCpoDataFim)
	Local lRet := .T.

	if !Empty(FWFLDGET(cCpoDataIni)) .AND. !Empty(FWFLDGET(cCpoDataFim)) .And. ;
			FWFLDGET(cCpoDataIni) > FWFLDGET(cCpoDataFim)
		lRet := .F.
		JurMsgErro(STR0020) // "A Data Final deve ser maior do que a Data Inicial"
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JVldFaixas
Função utilizada para validar sobreposição de faixas.

@Params 	  cCpoIni 	 Campo de Inicio da Faixa
cCpoFim   Campo de Final da Faixa
cCpoCod   Código da Faixa

@Return		nPos 			 Linha do grid onde há sobreposição

@author David G. Fernandes
@since 18/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JVldFaixas(oGrid, cCpoIni, cCpoFim, cCpoCod)
	Local nOperation := oGrid:GetModel():GetOperation()
	Local nPosIni    := 1
	Local nPosFim    := 2
	Local nPosCod    := 3
	Local nPosSobre  := 0
	Local aColsOrd   := {}
	Local nI			:= 0

	If nOperation == OP_INCLUIR .OR. nOperation == OP_ALTERAR

		//Não permitir Faixas sobrepostas
		For nI := 1 to oGrid:GetQtdLine()
			If !oGrid:IsDeleted(nI) .And. !oGrid:IsEmpty(nI)
				aAdd(aColsOrd, {oGrid:GetValue(cCpoIni,nI), oGrid:GetValue(cCpoFim,nI), oGrid:GetValue(cCpoCod,nI)})
			EndIf
		Next

		//Ordena os dados em uma copia, para nao prejudicar a referencia do aCols
		aSort( aColsOrd,,, { |aX,aY| aX[nPosIni] > aY[nPosIni] } )

		//Verifica se existe valores intercalados entre as faixas
		If nPosSobre == 0 .AND. !Empty(oGrid:GetValue(cCpoFim))
			nPosSobre := ascan(aColsOrd, {|x| (((x[nPosIni] >= oGrid:GetValue(cCpoIni) .AND. x[nPosIni] <= oGrid:GetValue(cCpoFim))  .Or.   ;
				(x[nPosFim] >= oGrid:GetValue(cCpoIni) .AND. x[nPosFim] <= oGrid:GetValue(cCpoFim))  .Or.   ;
				(oGrid:GetValue(cCpoIni) >= x[nPosIni] .And. oGrid:GetValue(cCpoIni) <= x[nPosFim] .And. 	 ;
				oGrid:GetValue(cCpoFim) >= x[nPosIni] .And. oGrid:GetValue(cCpoFim) <= x[nPosFim]))) .And. ;
				x[ nPosCod ] <> oGrid:GetValue(cCpoCod) 																								   .And. ;
				x[ nPosIni ]  <> x[ nPosFim ]	} )
		Else
			nPosSobre := 1
		EndIf

	EndIf

Return nPosSobre

//-------------------------------------------------------------------
/*/{Protheus.doc} JMdlNewLine
Função utilizada para verificar se a única linha do model é valida.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Felipe Bonvicini Conti
@since 26/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JMdlNewLine(oModel)
	Local lRet := .F.

	If oModel:GetQtdLine() == 1

		oModel:GoLine(1)
		aDados := oModel:GetData()
		If aDados[1][MODEL_GRID_ID] == 0 .And. !oModel:IsUpdated()
			lRet := .T.
		EndIf

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JRetDtEnc
Calcula Quantidade de Dias Uteis entre duas datas
Uso Geral.

@param 	dData1  Primeira Data
@param 	nQtde   Qtde de dias

@sample

Data := JRetDtEnc( CToD( '01/10/09' ), 10 )

@author Jacques Alves Xavier
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JRetDtEnc( dData1, nQtde, lDecr )
	Local dData  := dData1
	Local nQtTot := nQtde

	ParamType 0 Var dData1       As Date Optional Default Date()

	While nQtTot > 0
		If (dData == DataValida( dData ))
			nQtTot -= 1
		EndIf

		Iif (!lDecr, dData++, dData--)
	EndDo

Return dData

Function JurConvVal(cMoedaNac, cMoedaFat, cMoedaCond, nValor, cDtCotacao)
	Local aRet     := {,,,}
	Local aSQL		 := {}
	Local nTaxa1   := 0
	Local nTaxa2   := 0
	Local cSemTaxa := '2'
	Local cSQL     := ""
	Local cErro		 := ""

	/*
	Parâmetros
	1 - Moeda Nacional (MOENAC)
	2 - Moeda Fatura (@IN_MOEFAT )
	3 - Moeda da Condição (MOECOND)
	4 - @VALOR a ser convertido (@VALOR)
	5 - @IN_TIPOCALC (@IN_TIPOCALC = 1 - Pré-Fatura / 2 - Regerar Pré / 3 - Minuta de Pré /
	4 - Minuta da Fatura / 5 - Fatura / 6 - Regerar Fatura /
	7 - Conferência Fatura)
	6 - Data da Cotação (DTCOT = AAAAMMDD)
Return @OUT_RESULT, @OUT_TAXA1, @OUT_TAXA2 (NUMBER)
*/

cSQL := "SELECT CTP_TAXA FROM "+RetSqlname('CTP')
cSQL += "  WHERE CTP_FILIAL = '"+xFilial("CTP")+"' AND D_E_L_E_T_ = ' ' "
cSQL += "    AND CTP_DATA  = '"+cDtCotacao+"'"
cSQL += "    AND CTP_MOEDA = '"+cMoedaCond+"'"
aSQL := JurSQL(cSQL, {"CTP_TAXA"})
if !Empty( aSQL )
	nTaxa1 := aSQL[1][1]
Else
	nTaxa1 := 1
EndIf

cSQL := "SELECT CTP_TAXA FROM "+RetSqlname('CTP')
cSQL += "  WHERE CTP_FILIAL = '"+xFilial("CTP")+"' AND D_E_L_E_T_ = ' ' "
cSQL += "    AND CTP_DATA  = '"+cDtCotacao+"'"
cSQL += "    AND CTP_MOEDA = '"+cMoedaFat+"'"
aSQL := JurSQL(cSQL, {"CTP_TAXA"})
if !Empty( aSQL )
	nTaxa2 := aSQL[1][1]
Else
	nTaxa2 := 1
EndIf

//	IF JurIN(cTpCalc, {'1','2','3','4','5','6','7'})
If (cMoedaFat == cMoedaCond .And. cMoedaFat == cMoedaNac) .Or. (cMoedaFat == cMoedaCond)
	aRet[1] := nValor
	aRet[2] := nTaxa1
	aRet[3] := nTaxa2
Else
	IF cMoedaFat == cMoedaNac
		IF nTaxa1 > 0 .Or. !Empty(nTaxa1)
			aRet[1] := ROUND((nValor / nTaxa1),2)   //FAZER O ROUND DO RESULTADO PARA DUAS CASAS DECIMAIS
			aRet[2] := nTaxa1
			aRet[3] := 1
		Else
			cSemTaxa := '1'
			cErro    := STR0021 + cMoedaCond + STR0022 + cDtCotacao // "É necessário informar a cotação da moeda " e " na data "
		EndIF
	Else
		IF cMoedaCond == cMoedaNac
			IF nTaxa1 > 0 .Or. !Empty(nTaxa2)
				aRet[1] := ROUND((nValor * nTaxa2),2)   //FAZER O ROUND DO RESULTADO PARA DUAS CASAS DECIMAIS
				aRet[2] := nTaxa2
				aRet[3] := 1
			Else
				cSemTaxa := '1'
				cErro    := STR0021 + cMoedaCond + STR0022 + cDtCotacao // "É necessário informar a cotação da moeda " e " na data "
			EndIF
		Else
			IF (nTaxa1 > 0 .Or. !Empty(nTaxa1)) .And. (nTaxa2 > 0 .Or. !Empty(nTaxa1))
				aRet[1] := ROUND(((nValor * nTaxa1)/nTaxa2),2)   //FAZER O ROUND DO RESULTADO PARA DUAS CASAS DECIMAIS
				aRet[2] := nTaxa1
				aRet[3] := nTaxa2
			Else
				cSemTaxa := '1'
				cErro    := STR0021 + cMoedaCond + STR0022 + cDtCotacao // "É necessário informar a cotação da moeda " e " na data "
			EndIF
		EndIF
	EndIF
EndIF
//	Else
//		cSemTaxa := '1'
//	EndIF

IF cSemTaxa == '1'
	aRet[1] := nValor
	aRet[2] := 1
	aRet[3] := 1
EndIF

aRet[4] := cErro

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JCorrIndic
Função utilizada para corrigir um determinado valor quanto a tabela de indices.

@Param 	nValorBase	Valor a ser calculado, podendo ser nulo
@Param 	cDataBase		Data base do valor
@Param 	cDataVenc		Data de vencimento
@Param 	nPeriodic		Periodiciade que será calculado o valor
@Param 	nIndice			Código do indice(NW5)
@Param 	cTpRetorno	Tipo de retorno, sendo o valor calculado, ou a taxa do indice ("V", "I")

@Return Valor calculado, ou a taxa do indice

@author Felipe Bonvicini Conti
@since 12/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCorrIndic(nValorBase, cDataBase, cDataVenc, nPeriodic, cIndice, cTpRetorno, lShowErro, cCompl)
	Local nRet 			  := 0
	Local fRet            := DEC_CREATE("0",12,11)
	Local cErro           := ""
	//Local nTaxa           := 0
	Local fTaxa			  := DEC_CREATE("1",12,11)
	//Local nTaxaIndice     := 0
	Local fTaxaIndice     := DEC_CREATE("1",12,11)
	Local cDataAux
	Local cProxDtCor
	Local aSql 			  := {}
	//Local nTaxaCadas      := 0
	Local fTaxaCadas      := DEC_CREATE("0",12,11)

	Default nValorBase := 0
	Default cDataBase  := Date()
	Default cDataVenc  := Date()
	Default nPeriodic  := 0
	Default cIndice    := ""
	Default cTpRetorno := "V"
	Default lShowErro	:= .T. // para não exibir a msg durante a geração do lançamentos em lote
	Default cCompl		:= ""

	cDataAux   := JurDtAdd( cDataBase, "M", 1 )
	cProxDtCor := JurDtAdd( cDataBase, "M", nPeriodic )
	cDataVenc  := JSToFormat(cDataVenc, "YYYYMM") + "01"

	While JSToFormat(cDataAux,'YYYYMM') <= JSToFormat(cDataVenc,'YYYYMM')

		//	cQuery := "SELECT NW6_VALOR VALOR "
		cQuery := "SELECT NW6_PVALOR VALOR "
		cQuery += "  FROM "+RetSqlName("NW6")+" NW6 "+ CRLF
		cQuery += " WHERE NW6_FILIAL = '"+xFilial("NW6")+"' AND NW6.D_E_L_E_T_ = ' '"+ CRLF
		cQuery += "   AND NW6_CINDIC ='"+cIndice+"' "+ CRLF
		cQuery += "   AND NW6_DTINDI ='"+JSToFormat(JurDtAdd(cDataAux,"M", -1), "YYYYMM")+"01'"
		cQuery += "   AND NW6_VALOR IS NOT NULL"

		aSql := JurSQL(cQuery, "VALOR")
		If Empty(aSql)
			//  nTaxaCadas := 0
			fTaxaCadas := DEC_CREATE("0",12,11)
			If (JSToFormat(JurDtAdd(cDataAux,"M",-1),'yyyy-mm') < JSToFormat(JurDtAdd(Date(),"M",-1),'YYYY-MM'))
				cErro := STR0023 + JurGetDados('NW5',1,xFilial('NW5')+cIndice,'NW5_DESC')+ STR0024 + JSToFormat(JurDtAdd(cDataAux,"M",-1),'YYYY-MM')
				//"Não existe valor do índice " + cIndice + " cadastrado no Ano-Mês " + cDataAux
			EndIf
		Else
			// nTaxaCadas := aSql[1][1]
			fTaxaCadas := DEC_CREATE((StrTran((aSql[1][1]), ',', '.')),12,11)
		EndIF

		If JSToFormat(cDataAux,'YYYY-MM') == JSToFormat(cProxDtCor,'YYYY-MM')

			//  nTaxaIndice := nTaxa * (1 + (nTaxaCadas/100))
			fTaxaIndice := DEC_MUL((fTaxa),(DEC_ADD(DEC_CREATE("1",12,11),(DEC_DIV(fTaxaCadas,DEC_CREATE("100",12,11))))))
			cProxDtCor := JurDtAdd(cProxDtCor, "M", nPeriodic)

		Endif

		// nTaxa := nTaxa * (1 + (nTaxaCadas/100))
		fTaxa := DEC_MUL((fTaxa),(DEC_ADD(DEC_CREATE("1",12,11),(DEC_DIV(fTaxaCadas,DEC_CREATE("100",12,11))))))
		cDataAux := JurDtAdd(cDataAux,"M",1)

	EndDo

	Do Case
	Case cTpRetorno == "V"
		//	  nRet := nValorBase * nTaxaIndice
		fRet := DEC_RESCALE(DEC_MUL(DEC_CREATE(nValorBase,12,11),fTaxaIndice),8,0)
		nRet := Val(cValToChar(fRet))
	Case cTpRetorno == "I"
		//    nRet := nTaxa
		fRet := DEC_RESCALE(fTaxa,8,0)
		nRet := Val(cValToChar(fRet))
	EndCase


	If !Empty(cErro)
		if lShowErro
			JurMsgErro(cErro)
		Else
			AutoGrLog(cCompl + cErro + CRLF) // "Log de geração: "
		EndIF
	EndIF


Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JCorrMoeda
Função utilizada para corrigir um determinado valor quanto a cotação da moeda 1 e moeda 2.

@Param 	nValorBase	Valor a ser calculado, podendo ser nulo
@Param 	cDataBase		Data base do valor
@Param 	cDataVenc		Data de vencimento
@Param 	cMoeda1			Código da Moeda 1
@Param 	cMoeda1			Código da Moeda 2

@Return Valor calculado, ou a taxa do indice

@author Felipe Bonvicini Conti
@since 14/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
/*Function JCorrMoeda(nValorBase, cDataBase, cDataVenc, cMoeda1, cMoeda2)
Local nValorCorr := 0
Local nIndiceB := 0
Local nIndiceV := 0
Local nPerc := 0

nValorCorr := nValorBase;
	If vpdData_Venc <= Date()

cQuery := 'select valor'
cQuery += '  into nIndiceB'
cQuery += '  from rcr.tabval_d'
cQuery += ' where cod_conv = vpcTabConv'
cQuery += '   and data = cDataBase-1'
aSql := JurSQL(cQuery, "VALOR")
If Empty(aSql)
	nIndiceB := -1;
		cErro := STR0023 + " na tabela " +vpcTabConv+ " na data de " + cDataBase
	//"Não existe valor do índice " + Indice + " cadastrado no Ano-Mês " + CDataAux
EndIf
Else
	nIndiceB := aSql[1][1]
EndIF

cQuery := ' select valor'
cQuery += '   into nIndiceV'
cQuery += '   from rcr.tabval_d'
cQuery += '  where cod_conv = vpcTabConv'
cQuery += '    and data = vpdData_Venc-1'
aSql := JurSQL(cQuery, "VALOR")
If Empty(aSql)
	nIndiceV := -1;
		cErro := STR0023 + " na tabela " +vpcTabConv+ " na data de " + cDataBase
	//"Não existe valor do índice " + Indice + " cadastrado no Ano-Mês " + CDataAux
EndIf
Else
	nIndiceV := aSql[1][1]
EndIF

If (nIndiceV <> -1) And (nIndiceB <> -1) Then
	nPerc := (nIndiceV/nIndiceB);
		nValorCorr := nPerc * nValorCorr;
		If nValorCorr < 0 Then
	nValorCorr := nValorBase;
		EndIf;
		EndIf;

EndIf;

Return nValorCorr
*/

//-------------------------------------------------------------------
/*/{Protheus.doc} JurSA6
Retorna a informação do banco, agência e conta para
o inicializador do browse

@Param 	cBanco		Código do banco
@Param 	cAgencia	Código da agencia
@Param 	cConta		Código da conta
@Param 	cRet		Campo de retorno

@author Juliana Iwayama Velho
@since 18/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSA6(cBanco,cAgencia,cConta,cRet)
Return JurGetDados("SA6",1,xFilial("SA6")+cBanco+cAgencia+cConta,cRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} JURINSIDIO
Função utilizada para incluir todos os idiomas nas telas de Tipo de
Despesas, Tipo de Atividade e Categoria de Participantes.

@author Felipe Bonvicini Conti
@since 22/09/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURADDIDIO(oGrid, cTable,nTab)
	Local lRet      := .T.
	Local aArea     := GetArea()
	Local nQtdLnNR1 := JurQtdReg("NR1")
	Local aSaveLines := FWSaveRows()

	Default nTab    := 0

	IF oGrid:GetModel():GetOperation() == OP_INCLUIR

		NR1->(dbSetOrder(1))

		NR1->(dbgotop())
		While !NR1->(EOF())
			If  cTable == "NR3" .or. nTab == 1
				lRet := oGrid:SetValue(cTable + "_CIDIOM", NR1->NR1_COD ) .And. oGrid:SetValue(cTable + "_DESCHO", "" )
			Else
				lRet := oGrid:SetValue(cTable+"_CIDIOM", NR1->NR1_COD ) .And. oGrid:SetValue(cTable+"_DESC", "" )
			EndIf

			If lRet
				nQtdLnNR1--
			Else
				Exit
			EndIf

			If nQtdLnNR1 > 0
				oGrid:AddLine()
			EndIf
			NR1->(dbSkip())
		EndDo

	EndIf
	RestArea(aArea)
	FWRestRows( aSaveLines )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurVldDesc
Função utilizada para validar camos de descrição.

@param 	oGrid	Objeto Model
@param 	aCampos	Array com os campos a validar

@Return Valor lógico: .T. -> Todas as descrições estão OK    .F. -> Uma das descrições não está OK

@sample

lRet := JurVldDesc( oModelNR3, { "NR3_DESCHO", "NR3_DESCDE", "NR3_NARRAP" )

@author Felipe Bonvicini Conti
@since 25/09/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurVldDesc( oGrid, aCampos )

	Local lRet      := .T.					//retorno da função
	Local nLineOld	:= oGrid:nLine			//linha atual que a grid esta posicionada
	Local nQtdLn    := oGrid:GetQtdLine()	//quantidade de linhas da grid
	Local nLoop1							//contador do numero de linhas da grid
	Local nLoop2							//contador do numero de campos passados
	Local nQtdCp							//quantidade de campos passados
	Local aCpoVal	:= {}					//array com os campos que não estao preenchidos
	Local cStrCpos 	:= ""					//String com todos os campos que não foram preenchidos
	Local cCampo  	:= ""					//String com o nome do campo posicionado no array

	DEFAULT aCampos := {}

	nQtdCp := len( aCampos )

	if ! nQtdCp == 0 //Verifica se não foram passados campos para validação

		for nLoop1 := 1 to nQtdLn

			oGrid:GoLine( nLoop1 )

			for nLoop2 := 1 to nQtdCp

				//Carrega o nome do campo para validação
				cCampo := aCampos[ nLoop2 ]

				if ! oGrid:IsDeleted() .and. empty( FwFldGet( cCampo ) )

					//Verifica se ja existe o campo no array para não duplicar as descrições da mensagem
					//Guarda a descrição do campo para uso fora dos loops
					nAux := aScan( aCpoVal, { | _x| _x[ 1 ] == cCampo } )

					IIf( nAux == 0, aadd( aCpoVal, { cCampo, AvSX3( cCampo )[ 5 ] } ), NIL )

				EndIf

			next nLoop2

		next nLoop1

		//Verifica se foram encontrados campos sem preenchimento
		if ! empty( aCpoVal )

			lRet := .F.

			//Monta string com todos os campos não preenchidos
			for nLoop1 := 1 to len( aCpoVal )

				cStrCpos += aCpoVal[ nLoop1 ][ 2 ] + CRLF

			next nLoop1

			JurMsgErro( STR0027 + CRLF + cStrCpos ) // "É preciso incluir todas as descrições!"

		endif

	else

		//Avisa o usuário em caso de erro na passagem de parametros
		//Retorna falso para a rotina chamadora caso o array de campos esteja vazio
		ApMsgInfo( STR0031 ) //"Erro nos parametros. Comunique a TOTVS."

		lRet := .F.

	endif

	//Retorna para a linha original da grid
	oGrid:GoLine(nLineOld)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURSA1PG
Verifica se a consulta padrão de cliente filtrando pelo grupo ou
pelo cliente/loja pagador
Uso Geral.

@Return cRet	 		Comando para filtro

@sample
@#JURSA1PG()

@author Jacques Alves Xavier
@since 05/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSA1PG()
	Local cRet := "@#@#"

	If IsPesquisa()
		// Verificar se no processo usará o Grupo de vendas
		//	If !(Empty(M->NSZ_CCLIEN) .And. Empty(M->NSZ_LCLIEN))
		//		cRet := "@#SA1->A1_GRPVEN  == '"+M->NSZ_CCLIEN+"' .AND. NVE->NVE_LCLIEN == '"+M->NSZ_LCLIEN+"'@#"
		//	EndIF

	Else
		If !(Empty(FWFldGet("NW2_CGRUPO")))
			cRet   := "@#SA1->A1_GRPVEN == '" + FWFldGet("NW2_CGRUPO") + "'@#"
		Else
			cRet   := "@#SA1->A1_COD == '" + FWFldGet("NW2_CCLIEN") + "' .AND. SA1->A1_LOJA == '" + FWFldGet("NW2_CLOJA") + "'@#"
		EndIf
	EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURSUGCLI
Função utilizada no inicializador dos campos para sugestão de cliente
e loja
Uso Geral.

@Return cRet	 		Cliente ou Loja

@author Juliana Iwayama Velho
@since 21/12/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSGNUT()
	Local cRet   := ''
	Local cCampo := AllTrim(ReadVar())


	Do Case
	Case "NUT_CCLIEN" $ cCampo

		If !INCLUI
			If IsInCallStack('JURA070')
				cRet := NVE->NVE_CCLIEN  //FwFldGet("NVE_CCLIEN")
			ElseIf IsInCallStack('JURA096') .And. !Empty(M->NT0_CCLIEN)
				cRet :=	M->NT0_CCLIEN //FwFldGet("NT0_CCLIEN")
			Else
				cRet := ''
			EndIf
		Else
			If IsInCallStack('JURA096') .And. !Empty(M->NT0_CCLIEN)
				cRet :=	M->NT0_CCLIEN //FwFldGet("NT0_CCLIEN")
			Else
				cRet := ''
			EndIf
		EndIf

	Case "NUT_CLOJA" $ cCampo

		If !INCLUI
			If IsInCallStack('JURA070')
				cRet :=	NVE->NVE_LCLIEN //FwFldGet("NVE_LCLIEN")
			ElseIf IsInCallStack('JURA096').And. !Empty(M->NT0_CLOJA)
				cRet :=	M->NT0_CLOJA //FwFldGet("NT0_CLOJA")
			Else
				cRet := ''
			EndIf
		Else
			If IsInCallStack('JURA096') .And. !Empty(M->NT0_CLOJA)
				cRet := M->NT0_CLOJA //FwFldGet("NT0_CLOJA")
			Else
				cRet := ''
			EndIf
		EndIf

	Case "NUT_DCLIEN" $ cCampo

		If IsInCallStack('JURA096')
			cRet := JURGETDADOS("SA1",1,xFilial("SA1")+NUT->NUT_CCLIEN+NUT->NUT_CLOJA,"A1_NOME")

			IF Empty(cRet)
				cRet := JURGETDADOS("SA1",1,xFilial("SA1")+M->NT0_CCLIEN+M->NT0_CLOJA,"A1_NOME")
			EndIf

		Else
			cRet := JURGETDADOS( 'SA1', 1, xFilial( 'SA1') + NUT->( NUT_CCLIEN+NUT_CLOJA ), 'A1_NOME' )
		EndIf

	End Case

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurMarkALL
Marca Todos

@author Felipe Bonvicini Conti
@since 28/04/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurMarkALL(oBrowse, cTabela, cCampo, lMarcar )
	Local aArea   := GetArea()
	Local cFiltro := ''
	Local bFiltro := { || }
	Local cFilOld := ''
	Local bFilOld := { || }
	Local cMarca  := oBrowse:Mark()

	If oBrowse:oBrowse:oFWFilter <> NIL
		cFiltro := oBrowse:oBrowse:oFWFilter:GetExprADVPL()
	EndIf

	If !Empty( cFiltro )

		cFiltOld := (cTabela)->( dbFilter() )
		bFiltOld := IIf( !Empty( cFiltOld ) , &( ' { || ' + AllTrim( cFiltOld ) + ' } ' ) , '' )

		bFiltro  := &( ' { || ' + cFiltro + ' } ' )

		(cTabela)->( dbSetFilter( bFiltro, cFiltro ) )

	EndIf

	(cTabela)->( dbGoTop() )

	While !( (cTabela)->( EOF() ) )
		RecLock( cTabela, .F. )
		(cTabela)->&cCampo := IIf( lMarcar, cMarca, '  ' )
		MsUnLock()
		(cTabela)->( dbSkip() )
	EndDo

	If !Empty( cFiltro )

		(cTabela)->( dbClearFilter() )

		If !Empty( cFiltOld )
			(cTabela)->( dbSetFilter( bFiltOld, cFiltOld ) )
		EndIf

	EndIf

	RestArea( aArea )

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JurUserEmi
Inclusão do usuário de emissão da fatura

@author Clóvis Eduardo Teixeira
@since 12/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurUserEmi()
	Local lRet  := .T.
	Local cUser := JurUsuario(__cUSERID)

	RD0->(dbSetOrder(1))
	If !RD0->(dbSeek(xFilial("RD0")+ cUser))
		lRet := .F.
	Else
		If RD0->RD0_MSBLQL != "2" //"Código de participante inativo"
			lRet := .F.
		EndIf

		If !Empty(RD0->RD0_DTADEM) //Verificando se o participante tem data de demissão cadastrada
			lRet := .F.
		EndIf
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURNS0()
Filtro da Consulta padrão de Atividade Ebilling (NS0).

@param  cCliente	Nome do campo de cliente
@param  cLoja	    Nome do campo de loja

@Return cRet	 	Comando para filtro

@author Luciano Pereira dos Santos
@since 20/12/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNS0()
	Local cRet := "@#@#"

	Do Case
	Case IsInCallStack('JURA145')
		cRet := "@#NS0->NS0_CDOC == '" +JAEMPEBILL(cCliOr,cLojaOr) + "'@#"
	OtherWise
		cRet := "@#@#"
	EndCase

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURSA1VAR
Altera as variaveis da consulta padrão de cliente filtrando pelo grupo e perfil Cliente/Pagador
Uso Geral.

@param  cFil	Código da filial a ser filtrada! Nulo ou Branco não utilizada.
@param  cGrp	Código do grupo a ser filtrado! Nulo ou Branco não utilizado.
@param  cPerf  Valor do perfil a ser filtrado! Nulo ou Branco não utilizado.

@Return lRet	 	.T./.F. As informações são válidas ou não

@sample
JURSA1VAR("","001","1")

@author Antonio Carlos Ferreira
@since 08/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSA1VAR(cFil, cGrp, cPerf)

	Default cFil  := ""
	Default cGrp  := ""
	Default cPerf := ""

	cXFilial := If(ValType(cFil)=="C" , cFil , "")
	cXGrupo  := If(ValType(cGrp)=="C" , cGrp , "")
	cXPerfil := If(ValType(cPerf)=="C", cPerf, "")

	lVarFiltro := !( Empty(cXFilial) ) .Or. !( Empty(cXGrupo) ) .Or. !( Empty(cXPerfil) )

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURSA1PFL
Consulta padrão de cliente filtrando pelo grupo e perfil Cliente/Pagador
Uso Geral.

@Return lRet	 	.T./.F. As informações são válidas ou não

@sample
JURSA1PFL()

@author Juliana Iwayama Velho
@since 19/01/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSA1PFL()
	Local aArea    := GetArea()
	Local lRet     := .F.
	Local cCampo   := AllTrim(ReadVar())
	Local cFilFilt := ""
	Local lFilFilt := .F.
	Local cGrupo   := ''
	Local cPerfil  := ''
	Local aSearch  := {{'A1_COD',1},{'A1_NOME',2}}
	Local aCampos  := IIf( !Empty(FWxFilial("SA1")), {'A1_FILIAL','A1_COD','A1_LOJA','A1_NOME'} , {'A1_COD','A1_LOJA','A1_NOME'} )
	Local aFiltro  := {}
	Local lLote    := .F.

	// Colocar todas as condições com "IsInCallStack()" no começo do Do Case - Felipe Conti
	Do Case
	Case lVarFiltro   //Favor utilizar estas variaveis para realizar a filtragem. Altere as variaveis atraves da função JURSA1VAR().

		cFilFilt := If(!Empty(cXFilial), cXFilial, cFilFilt)
		cGrupo   := If(!Empty(cXGrupo) , cXGrupo , cGrupo)
		cPerfil  := If(!Empty(cXPerfil), cXPerfil, cPerfil)

	Case IsInCallStack('JURA201') .Or. IsInCallStack('JA144DIVTS')
		If !Empty(cGetGrup)
			cGrupo := cGetGrup
		EndIF
		cPerfil := '1'
	Case IsInCallStack('JURA063')
		cPerfil := '1'
	Case IsInCallStack('JURA109')
		If !Empty(FWFldGet("NWM_CGRUPO"))
			cGrupo := FWFldGet("NWM_CGRUPO")
		EndIf
		cPerfil := '1'
	Case IsInCallStack('JA144DIVTS') .Or. IsInCallStack('JA145DLG') .Or.;
			IsInCallStack('JA143DLG') .Or. IsInCallStack('JA142DLG')
		lLote := .T.
		cPerfil := '1'
	Case IsInCallStack('JURA027') .and. !lLote  //alterado pois a tela de lote e chamada pela JURA027
		If !Empty(FwFldGet("NV4_CGRUPO"))
			cGrupo := FwFldGet("NV4_CGRUPO")
		EndIf
		cPerfil := '1'

	Case "NT0_CCLIEN" $ cCampo
		If !Empty(FwFldGet("NT0_CGRPCL"))
			cGrupo := FwFldGet("NT0_CGRPCL")
		EndIF
		cPerfil := '1'
	Case "NVE_CCLIEN" $ cCampo
		If !Empty(FwFldGet("NVE_CGRPCL"))
			cGrupo := FwFldGet("NVE_CGRPCL")
		EndIF
		cPerfil := '1'
		lFilFilt := .T.
		//verifica se a tabela Caso é exclusiva
		If FWModeAccess("NVE",1) == "E"
			cFilFilt := FWxFilial("SA1")
		EndIf
	Case "NVV_CCLIEN" $ cCampo
		If !Empty(FwFldGet("NVV_CGRUPO"))
			cGrupo := FwFldGet("NVV_CGRUPO")
		Endif
		If "NVV_CCLIEN" $ cCampo
			cPerfil := '1'
		EndIF

	Case "NVW_CCLIEN" $ cCampo

		If IsInCallStack('JURA033') .And. !Empty(FwFldGet("NVV_CGRUPO"))
			cGrupo := FwFldGet("NVV_CGRUPO")
		Endif

		cPerfil := '1'

	Case "NW2_CCLIEN" $ cCampo
		If !Empty(FwFldGet("NW2_CGRUPO"))
			cGrupo := FwFldGet("NW2_CGRUPO")
		Endif
		cPerfil := '1'
	Case "NUE_CCLIEN" $ cCampo
		If !Empty(FwFldGet("NUE_CGRPCL"))
			cGrupo := FwFldGet("NUE_CGRPCL")
		EndIF
		cPerfil := '1'
	Case "NVY_CCLIEN" $ cCampo
		If !Empty(FwFldGet("NVY_CGRUPO"))
			cGrupo := FwFldGet("NVY_CGRUPO")
		EndIF
		cPerfil := '1'
	Case "NV4_CCLIEN" $ cCampo
		If !Empty(FwFldGet("NV4_CGRUPO"))
			cGrupo := FwFldGet("NV4_CGRUPO")
		EndIf
		cPerfil := '1'
	Case "NWF_CCLIEN" $ cCampo
		If !Empty(FwFldGet("NWF_CGRPCL"))
			cGrupo := FwFldGet("NWF_CGRPCL")
		EndIf
		cPerfil := '1'
	Case "NXP_CLIPG" $ cCampo
		lFilFilt := .T.
		cFilFilt := FWxFilial("SA1")
		cGrupo  := ""
		cPerfil := '1#2'
	Case "NXG_CLIPG" $ cCampo
		lFilFilt := .T.
		cFilFilt := FWxFilial("SA1")
		cGrupo  := ""
		cPerfil := '1#2'
	Case "NUT_CCLIEN" $ cCampo
		lFilFilt := .T.
		cFilFilt := FWxFilial("SA1")
		cGrupo  := ""
		cPerfil := '1'
	Case "NUH_COD" $ cCampo .Or. IsInCallStack("JURAPAD026")
		lFilFilt := .T.
		cFilFilt := FWxFilial("SA1")
		cGrupo  := ""
		cPerfil := '1'
	End Case

	/* Filtro
	[1] Condição para adicionar o filtro ou não
	[2] Tipo = A(Comando ADVPL) / S(Comando SQL)
	[3] Titulo do filtro
	[4] Comando
	[5] Tabela para filtro relacional (apenas para comando SQL)
	*/
	if !empty(cFilFilt)
		aAdd( aFiltro, {lFilFilt	    , 'A', STR0087, "A1_FILIAL == '" + cFilFilt + "'"} ) //"Filial"
	EndIf
	aAdd( aFiltro, {!Empty(cGrupo)  , 'A', STR0036, "A1_GRPVEN == '" + cGrupo  + "'"} )
	aAdd( aFiltro, {!Empty(cPerfil) , 'S', STR0037, "NUH_PERFIL IN " + FormatIn(cPerfil,"#") , 'NUH'} )

	RestArea( aArea )

	If JurF3Tab( aSearch, 'SA1', aFiltro, aCampos, 'JURA148', STR0035 ) //"Consulta Especifica - Clientes"
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JDelImgPre(cPreFat, cPastaDest, cMsgLog)
Função para remover os arquivos de imagem da pré-fatura.

@Param cPreFat     Código da Pré-fatura
@Param cPastaDest  Pasta da imagem do relatório a
@Param  cMsgLog     Mensagem de log da rotina, passada por referência

@author Luciano Pereira dos Santos
@since 30/11/15
@version 1.0
/*/
//-------------------------------------------------------------------
Function JDelImgPre(cPreFat, cPastaDest, cMsgLog)
	Local lRet       := .T.
	Local aArquivo   := {}
	Local nI         := 0

	Default cMsgLog    := ''
	Default cPastaDest := JurImgPre(cPreFat ,.T.,.F.)

	aArquivo   := Directory(cPastaDest+"prefatura_"+cPreFat+"*.*")

	For nI := 1 to Len(aArquivo)
		If File(cPastaDest + aArquivo[nI][1])
			If FErase(cPastaDest + aArquivo[nI][1]) != 0
				cMsgLog += "JDelImgPre..: " + I18N(STR0119, {Lower(cPastaDest + aArquivo[nI][1])}) + CRLF  //Não foi possível remover o arquivo '#1'. Verifique se o arquivo está aberto.
				lRet := lRet .and. .F.
			EndIf
		EndIf
	Next nI

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurImgPre(cPref, lfullPath)
Rotina para recupera o caminho da Imagem da Pré-Fatura

@Param  cPref      Código da Pré-fatura
@Param  lfullPath  Se .T. concatena o caminho do MV_JIMGFT com a pastas
destino dos paramentros MV_JPASPRE e MV_JPASGRP.
@Param  lAbsRoot   Fornece o caminho absoluto do rootpath (nessario para a função CpyS2TEx)
@Param  cMsgLog   Log da rotina, passada por referência

@author Luciano Pereira dos Santos

@since 30/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurImgPre(cPref, lfullPath, lAbsRoot, cMsgLog)
	Local cRetDir    := ""
	Local cCrysPas   := SuperGetMV("MV_JCRYPAS",Nil, "") //Se o paramentro esta preenchido o servidor esta em Cloud
	Local cImgPref   := Iif(Empty(cCrysPas), SuperGetMV("MV_JIMGFT", Nil, ""), "") //Se o servidor esta em Cloud o caminho deve ser obrigatoriamente apartir do rootpath
	Local cAbsRoot   := JurFixPath(GetSrvProfString("RootPath",""), 0, 1)
	Local cMsgRet    := ''

	Default lfullPath := .F.
	Default lAbsRoot  := .F.
	Default cMsgLog   := ''

	If lfullPath
		If Empty(cImgPref)
			cRetDir := Iif(lAbsRoot, cAbsRoot,'\') + J201GetPFat(cPref, @cMsgRet) //Caminho relativo ou absoluto do servidor + MV_JPASPRE e MV_JPASGRP
		Else
			cRetDir := JurFixPath(cImgPref, 0, 1) + J201GetPFat(cPref, @cMsgRet) //Caminho absoluto especificado no paramentro MV_JIMGFT + MV_JPASPRE e MV_JPASGRP.
		EndIf

		If !Empty(cMsgRet)
			cMsgLog += CRLF + "JurImgPre---> " +cMsgRet
		EndIf

	Else
		If Empty(cImgPref)
			cRetDir := Iif(lAbsRoot, cAbsRoot, '\') //Caminho relativo ou absoluto do servidor
		Else
			cRetDir := JurFixPath(cImgPref, 0, 1) //Caminho absoluto especificado no paramentro MV_JIMGFT
		EndIf
	EndIf

	If !ExistDir(cRetDir)
		cMsgLog += CRLF + "JurImgPre...: " + I18N(STR0120, {cRetDir}) //#"Não foi possível localizar o diretório '#1'."
	EndIf


Return cRetDir


//-------------------------------------------------------------------
/*/{Protheus.doc} JurImgFat(cEscrit, cFatura, lfullPath, lAbsRoot, cMsgLog)
Rotina para recupera o caminho da Imagem da Fatura verificando a estrutura do servidor

@Param  cEscrit   Código do escritório Fatura
@Param  cFatura   Código da Fatura
@Param  lDestPath  Se .T. concatena  o caminho com a pastas destino dos paramentros MV_JPASFAT e MV_JPASGRF
@Param  cMsgLog   Log da rotina, passada por referência

@author Luciano Pereira dos Santos

@Obs Se o servidor estiver em Cloud configurar o paramentro MV_JCRYPAS com caminho do item EXPORT do
crysini.ini relativo ao rootpath servidor do rootpath Ex: ''


@since 30/11/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurImgFat(cEscrit, cFatura, lfullPath, lAbsRoot, cMsgLog)
	Local cRetDir    := ""
	Local cCrysPas   := SuperGetMV("MV_JCRYPAS",Nil, "") //Se o paramentro esta preenchido o servidor esta em Cloud
	Local cImgFat    := Iif(Empty(cCrysPas), SuperGetMV("MV_JIMGFT", Nil, ""), "") //Se o servidor esta em Cloud o caminho deve ser obrigatoriamente apartir do rootpath
	Local cAbsRoot   := JurFixPath(GetSrvProfString("RootPath",""), 0, 1)
	Local cMsgRet    := ''

	Default lfullPath := .F.
	Default lAbsRoot  := .F.
	Default cMsgLog   := ''

	If lfullPath
		If Empty(cImgFat)
			cRetDir := Iif(lAbsRoot, cAbsRoot,'\') + J203GetPFat(cEscrit, cFatura, @cMsgRet) //Caminho relativo ou absoluto do servidor + MV_JPASFAT e MV_JPASGRF
		Else
			cRetDir := JurFixPath(cImgFat, 0, 1) + J203GetPFat(cEscrit, cFatura, @cMsgRet) //Caminho absoluto especificado no paramentro MV_JIMGFT + MV_JPASFAT e MV_JPASGRF.
		EndIf

		If !Empty(cMsgRet)
			cMsgLog += CRLF + "JurImgFat--> " +cMsgRet
		EndIf

	Else
		If Empty(cImgFat)
			cRetDir := Iif(lAbsRoot, cAbsRoot, '\') //Caminho relativo ou absoluto do servidor
		Else
			cRetDir := JurFixPath(cImgFat, 0, 1) //Caminho absoluto especificado no paramentro MV_JIMGFT
		EndIf
	EndIf

	If !ExistDir(cRetDir)
		cMsgLog += CRLF + "JurImgFat..: " + I18N(STR0120, {cRetDir}) //#"Não foi possível localizar o diretório '#1'."
	EndIf

Return cRetDir


//-------------------------------------------------------------------
/*/{Protheus.doc} JAWODspNWZ
Grava a tabela NWZ para WO de Despesas

@author Daniel Magalhaes
@since 20/03/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAWODspNWZ(cWoCodig)
	Local aArea     := GetArea()
	Local cAliasQry := GetNextAlias()
	Local cQuery    := ""
	Local cChave    := ""
	Local lSeek     := .F.
	Local aValorConv, cMoedaNac := GetMv("MV_JMOENAC",,"01") // Ajustar esta rotina para que a moeda gravada seja sempre igual a moeda nacional. O valor deverá ser convertido.

	// Mover a contabilização da função JAWOLancR() para a função JAWODspNWZ().
	Local cPadrao   	:= "940"     // Lançamento padrão a ser configurado no CT5
	Local cRotina   	:= FunName() // Rotina que está gerando o lançamento para ser possivel fazer o posterior rastreamento
	Local cArquivo  	:= ""        // Arquivo temporario usado para contabilizacao
	Local nHdlPrv   	:= 0         // Handle (numero do arquivo de trabalho) utilizado na contabilizacao
	Local nTotal    	:= 0         // Variável totalizadora da contabilizacao
	Local lMostra   	:= .T.       // Verifica se mostra ou nao tela de contabilização
	Local lAglutina 	:= .T.       // Verifica se aglutina lançamentos com as mesmas entidades contábeis
	Local nValGrpDesp := 0        // Valor de agrupamento de despesas
	Local cCodWO, cCClien, cCLoja, cCCaso, cCTpDsp
	Local cGrupo

	Private cLote                // Lote Contábil do lançamento, cada módulo tem o seu e está configurado na tabela 09 do SX5

	cQuery += " select" + CRLF
	cQuery += "    NUF.NUF_COD," + CRLF
	cQuery += "    NVY.NVY_CCLIEN," + CRLF
	cQuery += "    NVY.NVY_CLOJA," + CRLF
	cQuery += "    NVY.NVY_CCASO," + CRLF
	cQuery += "    NVY.NVY_CTPDSP," + CRLF
	cQuery += "    NVY.NVY_CMOEDA," + CRLF
	cQuery += "    NVY.NVY_DATA," + CRLF
	cQuery += "    sum(NVY.NVY_VALOR) as SUM_VALOR" + CRLF
	cQuery += " from" + CRLF
	cQuery += "    " + RetSQLName("NUF") + " NUF (nolock)" + CRLF
	cQuery += "    inner join " + RetSQLName("NVZ") + " NVZ (nolock)" + CRLF
	cQuery += "       on(NVZ.NVZ_FILIAL     = '" + xFilial("NVZ") + "'" + CRLF
	cQuery += "          and NVZ.NVZ_CWO    = NUF.NUF_COD" + CRLF
	cQuery += "          and NVZ.D_E_L_E_T_ = ' ')" + CRLF
	cQuery += "    inner join " + RetSQLName("NVY") + " NVY (nolock)" + CRLF
	cQuery += "       on(NVY.NVY_FILIAL     = '" + xFilial("NVY") + "'" + CRLF
	cQuery += "          and NVY.NVY_COD    = NVZ.NVZ_CDESP" + CRLF
	cQuery += "          and NVY.D_E_L_E_T_ = ' ')" + CRLF
	cQuery += " where" + CRLF
	cQuery += "    NUF.NUF_FILIAL     = '" + xFilial("NUF") + "'" + CRLF
	cQuery += "    and NUF.NUF_COD    = '" + cWoCodig + "'" + CRLF
	cQuery += "    and NUF.D_E_L_E_T_ = ' '" + CRLF
	cQuery += " group by" + CRLF
	cQuery += "    NUF.NUF_COD," + CRLF
	cQuery += "    NVY.NVY_CCLIEN," + CRLF
	cQuery += "    NVY.NVY_CLOJA," + CRLF
	cQuery += "    NVY.NVY_CCASO," + CRLF
	cQuery += "    NVY.NVY_CTPDSP," + CRLF
	cQuery += "    NVY.NVY_CMOEDA," + CRLF
	cQuery += "    NVY.NVY_DATA" + CRLF
	cQuery += " order by" + CRLF    // Mover a contabilização da função JAWOLancR() para a função JAWODspNWZ().
	cQuery += "    NUF.NUF_COD," + CRLF
	cQuery += "    NVY.NVY_CCLIEN," + CRLF
	cQuery += "    NVY.NVY_CLOJA," + CRLF
	cQuery += "    NVY.NVY_CCASO," + CRLF
	cQuery += "    NVY.NVY_CTPDSP," + CRLF
	cQuery += "    NVY.NVY_CMOEDA," + CRLF
	cQuery += "    NVY.NVY_DATA " + CRLF

	cQuery := ChangeQuery(cQuery, .F.)

	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cAliasQry, .T., .F. )
	TcSetField(cAliasQry,"NVY_DATA","D",8,0)

	NWZ->(DbSetOrder(1)) //NWZ_FILIAL+NWZ_CODWO+NWZ_CCLIEN+NWZ_CLOJA+NWZ_CCASO+NWZ_CTPDSP+NWZ_CMOEDA

	nValGrpDesp := 0        // Valor de agrupamento de despesas
	cGrupo  :=  (cAliasQry)->(NUF_COD+NVY_CCLIEN+NVY_CLOJA+NVY_CCASO+NVY_CTPDSP)

	While !(cAliasQry)->(Eof())
		cChave := xFilial("NWZ")
		cChave += (cAliasQry)->NUF_COD
		cChave += (cAliasQry)->NVY_CCLIEN
		cChave += (cAliasQry)->NVY_CLOJA
		cChave += (cAliasQry)->NVY_CCASO
		cChave += (cAliasQry)->NVY_CTPDSP
		//cChave += (cAliasQry)->NVY_CMOEDA // Mover a contabilização da função JAWOLancR() para a função JAWODspNWZ().

		aValorConv := JA201FConv(cMoedaNac,(cAliasQry)->NVY_CMOEDA,(cAliasQry)->SUM_VALOR, "1", (cAliasQry)->NVY_DATA )

		// Mover a contabilização da função JAWOLancR() para a função JAWODspNWZ().
		// O agrupamento deve ser por Código WO, Cliente, loja, caso e tipo de despesa.
		cCodWO  := (cAliasQry)->NUF_COD
		cCClien := (cAliasQry)->NVY_CCLIEN
		cCLoja  := (cAliasQry)->NVY_CLOJA
		cCCaso  := (cAliasQry)->NVY_CCASO
		cCTpDsp := (cAliasQry)->NVY_CTPDSP

		nValGrpDesp += aValorConv[1]

		(cAliasQry)->(DbSkip())

		If (cGrupo <> (cAliasQry)->(NUF_COD+NVY_CCLIEN+NVY_CLOJA+NVY_CCASO+NVY_CTPDSP)) .Or. (cAliasQry)->(Eof())
			If ! (cAliasQry)->(Eof())
				cGrupo := (cAliasQry)->(NUF_COD+NVY_CCLIEN+NVY_CLOJA+NVY_CCASO+NVY_CTPDSP)
			EndIf

			lSeek := NWZ->( DbSeek(cChave) )
			RecLock("NWZ",!lSeek)

			NWZ->NWZ_FILIAL := xFilial("NWZ")
			NWZ->NWZ_CODWO  := cCodWO
			NWZ->NWZ_CCLIEN := cCClien
			NWZ->NWZ_CLOJA  := cCLoja
			NWZ->NWZ_CCASO  := cCCaso
			NWZ->NWZ_CTPDSP := cCTpDsp
			NWZ->NWZ_CMOEDA := cMoedaNac       // (cAliasQry)->NVY_CMOEDA
			NWZ->NWZ_VALOR  := nValGrpDesp // aValorConv[1] 	// (cAliasQry)->SUM_VALOR
			NWZ->(MsUnlock())

			nValGrpDesp := 0

			// Mover a contabilização da função JAWOLancR() para a função JAWODspNWZ().
			//Gera Cabecalho Lancto Contabil
			cLote	 := LoteCont("PFS")
			cArquivo := ""
			nHdlPrv  := 0
			nTotal   := 0

			If VerPadrao(cPadrao)
				nHdlPrv := HeadProva(cLote,cRotina,Substr(cUsername,1,6),@cArquivo)
			EndIf

			//Acumula valores para o Lancto Contabil
			If nHdlPrv > 0
				nTotal += DetProva(nHdlPrv,cPadrao,cRotina,cLote)
			EndIf

			//Executa o Lancto Contabil e gera novo Cabecalho
			If nHdlPrv > 0 .And. ( nTotal > 0 )
				RodaProva(nHdlPrv, nTotal)
				cA100Incl(cArquivo,nHdlPrv,3,cLote,lMostra,lAglutina)
			EndIf

		EndIf
		//(cAliasQry)->(DbSkip())
	EndDo

	(cAliasQry)->(DbCloseArea())

	RestArea(aArea)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} JurX2Nome(cAlias)
Rotina que retorna o nome da tabela

@Params		cAlias 	Tabela que se deseja obter o nome

@Returns	cRet	A descrição da tabela

@author Luciano Pereira dos Santos
@since 18/10/12
@version 1.0
/*/
//-------------------------------------------------------------------

Function JurX2Nome(cAlias)
	Local cRet 	:= ""
	Local aArea	:= GetArea()

	dbSelectArea("SX2")
	dbSetOrder(1)

	If dbSeek( cAlias )
		cRet := allTrim(X2Nome())
	EndIf

	RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JGetTitCaso
Função para buscar o titulo do caso.

@author Felipe Bonvicini Conti
@since 10/11/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JGetTitCaso(cClien, cLoja, cCaso)
	Local cRet    := ""

	Default cClien  := ""
	Default cLoja   := ""
	Default cCaso   := ""

	If !Empty(cClien) .And. !Empty(cLoja) .And. !Empty(cCaso)
		cRet := JurGetDados("NVE",1,xFilial("NVE")+cClien+cLoja+cCaso,"NVE_TITULO")
	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JCasoAtual
Função para buscar o cliente/loja/caso atual tratando a questão de casos em andamento/remanejados
quando o parametro "MV_JCASO1" for igual a 2 (Sequencia de caso independente do cliente).

@author Jacques Alves Xavier
@since 02/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCasoAtual(cCaso)
	Local aRet    := {}
	Local cQuery  := ""
	Local aCasos  := {}
	Local nI      := 0
	Local cQuery1 := ""
	Local aNY1    := {}
	Local cClien  := ""
	Local cLoja   := ""

	cQuery := "SELECT NVE.NVE_CCLIEN, NVE.NVE_LCLIEN, NVE.NVE_NUMCAS, NVE.NVE_SITUAC, NVE.R_E_C_N_O_ NVERECNO"
	cQuery += " FROM "+RetSqlName("NVE")+" NVE "
	cQuery += " WHERE NVE.NVE_FILIAL = '" + xFilial( "NVE" ) + "'"
	cQuery += " AND NVE.NVE_NUMCAS = '" + cCaso + "'"
	cQuery += " AND D_E_L_E_T_ = ' ' "

	aCasos := JurSQL(cQuery, {"NVE_CCLIEN", "NVE_LCLIEN", "NVE_NUMCAS", "NVE_SITUAC", "NVERECNO"})

	If Len(aCasos) == 1
		aAdd(aRet,{aCasos[1][1], aCasos[1][2]})
	ElseIf Len(aCasos) > 1
		For nI := 1 to len(aCasos)
			If aCasos[nI][4] == "1"
				aAdd(aRet,{aCasos[nI][1], aCasos[nI][2]})
				Exit
			EndIf
		Next nI

		If Empty(aRet)
			cQuery1 := "SELECT NY1_CCLIEN, NY1_CLOJA, NY1_SEQ"
			cQuery1 += " FROM "+RetSqlName("NY1")+" NY1 "
			cQuery1 += " WHERE NY1.NY1_FILIAL = '" + xFilial( "NY1" ) + "'"
			cQuery1 += " AND NY1.NY1_CCASO = '" + cCaso + "'"
			cQuery1 += " AND D_E_L_E_T_ = ' ' "
			cQuery1 += " ORDER BY NY1_SEQ "

			aNY1 := JurSQL(cQuery1, {"NY1_CCLIEN", "NY1_CLOJA", "NY1_SEQ"})

			If !Empty(aNY1)
				For nI := 1 to len(aNY1)
					cClien := aNY1[nI][1]
					cLoja  := aNY1[nI][2]
				Next nI

				aAdd(aRet, JurGetDados("NVE",1,xFilial("NVE")+cClien+cLoja+cCaso,{"NVE_CCLINV", "NVE_CLJNV"}))

			EndIf

		EndIf
	EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURPerHist
Rotina para validar lacunas de periodo e linhas duplicadas nas tabelas de histórico.

@Params		oGrid   - Modelo de dados da tabela de histórico a ser validada.
@Params		lValLac - Verifica lacunas de periodo.
@Params		aCampos - Array com os campos para validação adicional.

@Return		lRet  - .T. se não haver lacunas de periodo no grid do histórico.

@author Luciano Pereira dos Santos
@since 28/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURPerHist(oGrid, lValLac, aCampos )
	Local lRet 		   := .T.
	Local cStruct    := oGrid:GetID()
	Local oStruct    := oGrid:GetModel():GetModel( cStruct )
	Local cAlias     := oStruct:oFormModelStruct:GetTable()[1]
	Local cAliasDesc := oStruct:oFormModelStruct:GetTable()[3]
	Local nOperation := oGrid:GetModel():GetOperation()
	Local nI 		     := 0
	Local nY 		     := 0
	Local aColsAux   := {}
	Local aColsOrd   := {}
	Local cMsg		     := ""
	Local cSolucao   := ""
	Local lUsaHist   := SuperGetMV( 'MV_JURHS1',, .F. )  //Habilita a gravação dos históricos
	Local lHstMesAnt := SuperGetMV( 'MV_JURHS2',, .F. )  //Valida a patir do mês anterior
	Local cAMRecTS   := StrTran(SuperGetMV( "MV_JRECTS",, "0000-00" ),'-','') //'0000-00' sempre calcula;  '9999-99' - nunca calcula; Ex: '2011-10' - calcula apartir de outubro de 2011
	Local lAMRecTS   := .F.
	Local cNumDel	   := ""
	Local cNumAlt	   := ""
	Local cAnoMes	   := ""
	Local nPosAMIni  := 1
	Local nPosAMFim  := 2

	Default lValLac  := .F.
	Default aCampos  := {}

	If lUsaHist .And. oStruct <> NIL .And. nOperation == OP_INCLUIR .OR. nOperation == OP_ALTERAR //Inclusão (3) ou Alteração (4)

		For nI := 1 to oGrid:GetQtdLine()
			aAdd(aColsAux, {oGrid:GetValue(cAlias+"_AMINI",nI), oGrid:GetValue(cAlias+"_AMFIM",nI), nI})
		Next

		For nI := 1 to Len(aColsAux)

			//Verifica linhas duplicadas no grid (considera também linha as deletadas para validar a violação de integridade)
			For nY:= 1 to Len(aColsAux)
				If nY != nI .and.; // não é a mesma linha
					JURHisOrd(oGrid, aColsAux, nPosAMIni,	nPosAMFim, nI, nY) .and.; // Validação de integridade
					Iif(!Empty(aCampos),JURHisComp(oGrid,aCampos,nI,nY),.T.) // Valida campos adicionais

					cNumDel := cValtochar(Iif(oGrid:IsDeleted(nI),nI, Iif(oGrid:IsDeleted(nY),nY,)))
					cNumAlt := cValtochar(Iif(oGrid:IsUpdated(nI),nI, Iif(oGrid:IsUpdated(nY),nY,)))

					cMsg     += STR0052 + Alltrim(str(nY))+ STR0050 + Alltrim(str(nI)) + STR0053 +CRLF //#"As Linhas " ## " e " ###" posuem informações em duplicidade."
					cSolucao += STR0054 +cNumAlt+ STR0055 + cNumDel+"." //#"Reverta as alterações da linha " ## " e/ou utilize a linha "

					lRet := .F.
					Exit
				EndIf
			Next nY

			If lRet
				If !oGrid:IsDeleted(nI) //Remove as linhas deletadas para a verificação de lacunas de período
					aAdd(aColsOrd,aColsAux[nI])
				EndIf
			Else
				Exit
			EndIf

		Next nI

		If !lRet
			JurMsgErro(STR0051 +cAliasDesc +":"+CRLF+cMsg, cAliasDesc, cSolucao) //#"Existem inconsistências no preenchimento do "
		EndIf

		aColsAux := {}

		If lRet .And. lValLac // Verifica se existe lacunas de período no Histórico
			If cAMRecTS >= '190001'
				lAMRecTS := .T.
			Else
				lAMRecTS := .F.
				cAMRecTS := '190001'
			Endif

			aSort( aColsOrd,,, { |aX,aY| aX[nPosAmIni] > aY[nPosAmIni] } )  //Ordena o arry para verificar

			For nI := 1 to Len(aColsOrd)

				If nI == 1 .And. !Empty(aColsOrd[nI][nPosAMFim]) // Se o último mes estiver encerrado, verifica o mês de encerramento conforme o paramentro MV_JURHS2

					If lHstMesAnt
						cAnoMes := AnoMes(MsSomaMes(MsDate(),-2))
					Else
						cAnoMes := AnoMes(MsSomaMes(MsDate(),-1))
					EndIf

					If aColsOrd[nI][nPosAMFim] != cAnoMes
						lRet := .F.
						cAnoMes := Transform(cAnoMes,'@R 9999-99')
						cMsg :=  STR0056 + AllTrim(RetTitle(cAlias+"_AMFIM"))+ STR0057 + cAnoMes +"." //#"O último " ##" válido para o histórico é "

						If (aColsOrd[nI][nPosAmIni] <= cAnoMes)
							cSolucao := I18N(STR0130 , {Transform(aColsOrd[nI][nPosAmIni],'@R 9999-99'), cAnoMes, AllTrim(RetTitle(cAlias+"_AMFIM")), cAnoMes }) //"Insira um período de '#1' até '#2', ou encerre o período com o #3 '#4'."
						Else
							cSolucao := I18N(STR0141 , {AllTrim(RetTitle(cAlias+"_AMFIM")), Transform('','@R 9999-99') }) //"Para o período corrente, o #1 deve ser em aberto '#2'."
						EndIf

						JurMsgErro(STR0051 +cAliasDesc +":"+CRLF+cMsg, cAliasDesc, cSolucao) //#"Existem inconsistências no preenchimento do "
						Exit
					Endif

				EndIf

				If nI + 1 <= Len(aColsOrd)

					nAnoIcor := Val(substr(aColsOrd[nI][nPosAMIni],1,4))   // ano da periodo da linha posicionda
					nAnoFant := Val(substr(aColsOrd[nI+1][nPosAMFim],1,4)) // ano do periodo anterior.

					nMesIcor := Val(substr(aColsOrd[nI][nPosAMIni],5,2))   // ano da periodo da linha posicionda
					nMesFant := Val(substr(aColsOrd[nI+1][nPosAMFim],5,2)) // ano do periodo anterior.

					If (((nMesIcor + 12*(nAnoIcor-nAnoFant)) - nMesFant) > 1) // diferença de no máximo um mês
						lRet := .F.
						cMsg := STR0049 +"'"+ Transform(aColsOrd[nI+1][nPosAMFim],'@R 9999-99')+"'"   //#"Não pode haver lacunas de tempo entre "
						cMsg += STR0050 +"'"+ Transform(aColsOrd[nI][nPosAMIni],'@R 9999-99')+"'." //#" e "
						cSolucao := I18N(STR0131, {AllTrim(RetTitle(cAlias+"_AMINI")), AllTrim(RetTitle(cAlias+"_AMFIM"))})   //"Efetue o ajuste nas lacunas do histórico. O #1 do próximo período deve ser imediatamente posterior ao #2 do periodo anterior."
						JurMsgErro(STR0051 +cAliasDesc +":"+CRLF+cMsg, cAliasDesc, cSolucao) //#"Existem inconsistências no preenchimento do "
						Exit
					EndIf

				EndIf

				If nI == Len(aColsOrd) //Verifica se o menor anomes do histórico é maior que o ano-mes do paramentro para recalculo do TS

					If aColsOrd[nI][nPosAMIni] > cAMRecTS
						lRet := .F.
						If lAMRecTS
							cMsg := I18N(STR0121, {Transform(cAMRecTS,'@R 9999-99')}) //#"O início do histórico deve ser '#1', inicio da revalorição do Timesheet (parâmentro MV_JRECTS)."
							cSolucao := I18N(STR0132, {Transform(cAMRecTS,'@R 9999-99')}) //"Efetue o ajuste no início do histórico para #1, ou altere a configuração do parâmetro MV_JRECTS."
						Else
							cMsg := STR0122 //#"O início do histórico deve ser '1900-01'."
							cSolucao := STR0133 //#"Efetue o ajuste no início do histórico para '1900-01'."
						EndIf

						JurMsgErro(STR0051 + cAliasDesc +":"+CRLF+cMsg, cAliasDesc, cSolucao)
						Exit
					EndIf
				EndIf

			Next nI

		EndIf

	EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURHisComp(oGrid,aCampos,nA,nB)
Rotina para comparar informação de um determinado campo em diferentes
linhas de um mesmo grid.

@Params		oGrid   - Modelo de dados com o grid.
@Params		aCampos - Array com os campos do modelo a serem verificados
@Params		nA      - Linha do grid com a informação de referência
@Params		nB      - Linha do grid com a informação de comparação

@Return		lRet  - .T. se as informações de todos os campos forem iguais

@author Luciano Pereira dos Santos
@since 03/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHisComp(oGrid, aCampos, nA, nB)
	Local lRet	:= .T.
	Local nI	:= 0

	For nI := 1 to Len(aCampos)
		lRet := oGrid:GetValue(aCampos[nI], nA) == oGrid:GetValue(aCampos[nI], nB)
		If !lRet
			Exit
		EndIf
	Next nI

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURHisOrd()
Rotina para validar a integridade do grid de histórico.

@Params		oGrid     - Modelo de dados com o grid.
@Params		aColsAux  - Array com o conteudo do grid
@Params		nPosAMIni - posição da data inicial no array aColsAux
@Params		nPosAMFim - posição da data final no array aColsAux
@Params		nA        - Linha do grid com a informação de referência
@Params		nB        - Linha do grid com a informação de comparação

@Return		lRet  - .T. se violar a integridade no commit do grid

@author Luciano Pereira dos Santos
@since 03/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURHisOrd(oGrid, aColsAux, nPosAMIni,	nPosAMFim, nA, nB)
	Local lRet	:= .T.

	If  aColsAux[nB][ nPosAMIni ]  != aColsAux[nA][ nPosAMIni ] .and.; //ano-mes inicial diferentes
		aColsAux[nB][ nPosAMFim ]  != aColsAux[nA][ nPosAMFim ]    //ano-mes final diferentes
		lRet	:= .F.
	EndIf

	If lRet
		If oGrid:IsDeleted(nA) .and. oGrid:IsDeleted(nB)  //Se os dois forem deletados não causa violação de integridade
			lRet	:= .F.
		Elseif oGrid:IsDeleted(nA) .and. !oGrid:IsDeleted(nB) .and.	nA < nB //se o registro deletado for o primeiro a ser deletado não causa violação de integridade
			lRet	:= .F.
		Elseif !oGrid:IsDeleted(nA) .and. oGrid:IsDeleted(nB) .and.	nA > nB //se o registro deletado não for o primeiro a ser deletado não causa violação de integridade
			lRet	:= .F.
		EndIF
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JSISCOSERV
Verifica se integração SiscoServ está habilitada

@Params		nTipo		1 - OnLine
2 - OffLine

@author Jorge Luis Branco Martins Junior
@since 13/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JSiscoServ(nTipo)
	Local lRet	 	:= SuperGetMV( 'MV_JSISSRV',, .F. )
	Local lIntOn	:= SuperGetMV( 'MV_JSONOFF',, 2 ) == 1

	Default nTipo := 2

	If lRet
		If lIntOn .And. nTipo == 2
			lRet := .F.
		ElseIf !lIntOn .And. nTipo == 1
			lRet := .F.
		EndIf
	EndIf

	If lRet
		lRet := AvFlags("CONTROLE_SERVICOS_VENDA")
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JEBILLMOE()
Rotina de validação e preenchimento da Moeda E-billing nas telas de geração do E-billing 1998B e 2000

@Param   oEscri  - Escritório da Fatura
@Param   oFatura - Número da Fatura
@Param   oMoeda  - Moeda da Fatura

@Return  lRet

@author Cristina Cintra Santos
@since 05/07/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JEBillMoe(oEscri, oFatura, oMoeda)

	Local lRet   := .T.
	Local aArea := GetArea()

	If !Empty( oEscri:GetValue() ) .And. !Empty( oFatura:GetValue() ) .And. Empty( oMoeda:GetValue() ) .Or. ;
			!Empty( oMoeda:GetValue() ) .And. ( oEscri:IsChanged() .Or. oFatura:IsChanged() )

		NXA->( DbSetOrder(1) ) //NXA_FILIAL+NXA_CESCR+NXA_COD
		If NXA->( DbSeek( xFilial('NXA')+oEscri:GetValue()+oFatura:GetValue() ) )
			oMoeda:SetValue( JurGetDados('NXA',1,xFilial('NXA')+ oEscri:GetValue() + oFatura:GetValue(),'NXA_CMOEDA') )
			oMoeda:Refresh()
		Else
			lRet := .F.
			Alert(STR0059) //"Fatura não encontrada."
		EndIf

	Else

		If !Empty( oMoeda:GetValue() ) .And. ( Empty( oEscri:GetValue() ) .Or. Empty( oFatura:GetValue() ) )
			oMoeda:Limpar()
		EndIf

	EndIf

	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JEBillFatCanc
Valida se a fatura foi cancelada

@param 	oFatura		Número da fatura
@Return lRet		.T. - Fatura válida; .F. - Fatura cancelada

@author Luciano Pereira dos Santos
@since 06/06/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JEBillFatCanc(oEscri,oFatura)

	Local lRet 	:= .T.
	Local aArea := GetArea()

	IF Empty(POSICIONE('NXA',1,XFILIAL('NXA')+oEscri:Valor+oFatura:Valor,'NXA_DTCANC'))
		lRet := .T.
	Else
		lRet := .F.
		Alert(STR0058) //"Não é possivel gerar arquivo de uma fatura cancelada!"
	EndIF

	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JDescriMemo
Rotina que trata campo tipo MEMO

@author Jorge Luis Branco Martins Junior
@since 19/06/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function JDescriMemo(nRecno, cCampo)
	Local aArea	    := GetArea()
	Local cVlrCampo	:= ""
	Local cTab		:= LEFT(cCampo,3)

	If  nRecno > 0
		&(cTab)->( dbGoTo( nRecno ))
		cVlrCampo := &(cTab)->(&(cCampo))
	EndIf

	RestArea(aArea)

Return cVlrCampo

//-------------------------------------------------------------------
/*/{Protheus.doc} JFiltraCaso
Tela de parâmetros para fazer filtro por caso.

@oBrowse	Browser que sofre alteração do filtro

@author Luciano Pereira dos Santos
@since 12/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------

Function JFiltraCaso(oBrowse)
Local nOldArea    := Select()
Local aAreaAlias  := {}
Local aAreaCaso   := {}
Local oGetGrup    := Nil
Local oGetClie    := Nil
Local oGetLoja    := Nil
Local oGetCaso    := Nil
Local oCanSub     := Nil
Local oFatCan     := Nil
Local oMinuta     := Nil
Local oDlg        := Nil
Local lCancSub    := .F.
Local lFatCan     := .F.
Local lMinuta     := .F.
Local lRet        := .T.
Local cAliasMast  := ""
Local cAliascaso  := ""
Local cFiltro     := ""
Local nData       := 0
Local nCpo        := 0
Local dDtIni      := Date() - 30
Local dDtFim      := Date()
Local cFilDt      := STR0105 //"Emissão"
Local oFilDt      := Nil
Local oDtIni      := Nil
Local oDtFim      := Nil
Local nDialog     := 0
Local oLayer      := FWLayer():new()
Local oMainColl   := Nil
Local aButtons    := {}
Local cCpoGrp     := ""
Local cCpoClie    := ""
Local cCpoLoja    := ""
Local cCpoCaso    := ""
Local cCpoDtEm    := ""

Local bTitulo     := { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo)), AllTrim(X3Titulo()) }
Local cTitGrup    := ""
Local cTitClie    := ""
Local cTitLoja    := ""
Local cTitCaso    := ""

Private cGetGrup  := ""
Private cGetClie  := ""
Private cGetLoja  := ""
Private cGetCaso  := ""

If IsInCallStack('JURA202')
	cAliasMast := "NX0"
	cAliasCaso := "NX1"
	cFiltro    := "NX0_SITUAC!='1'"
	nDialog    := 90
ElseIf IsInCallStack('JURA204')
	cAliasMast := "NXA"
	cAliasCaso := "NXC"
	cFiltro    := "NXA_TIPO!='MF'"
	nDialog    := 90
	nData      := 80
ElseIf IsInCallStack('JURA096')
	cAliasMast := "NT0"
	cAliasCaso := "NUT"
	cFiltro    := ""
	nCpo       :=  5
EndIf

If cAliasMast == "NX0"
	cCpoGrp  := cAliasMast+"_CGRUPO"
	cGetGrup := Criavar(cCpoGrp, .F.)
Else
	cCpoGrp  := cAliasMast+"_CGRPCL"
	cGetGrup := Criavar(cCpoGrp, .F.)
EndIf

cCpoClie  := /*cAliasMast*/ cAliasCaso+"_CCLIEN"
cCpoLoja  := /*cAliasMast*/ cAliasCaso+"_CLOJA"
cCpoCaso  := cAliasCaso+"_CCASO"
cCpoDtEm  := cAliasMast+"_DTEMI"

cTitGrup  := Eval(bTitulo, cCpoGrp)
cTitClie  := Eval(bTitulo, cCpoClie)
cTitLoja  := Eval(bTitulo, cCpoLoja)
cTitCaso  := Eval(bTitulo, cCpoCaso)

cGetClie := Criavar(cCpoClie, .F.)
cGetLoja := Criavar(cCpoLoja, .F.)
cGetCaso := Criavar(cCpoCaso, .F.)


AADD(aButtons, {"" , {|| (oBrowse:DeleteFilter(cAliasMast))}, STR0064, STR0064, {|| .T.}}) //"Remover Filtro"

DEFINE MSDIALOG oDlg TITLE STR0070 FROM 0,0 TO 160+nDialog ,480 PIXEL // "Filtrar por caso"

oLayer:init(oDlg,.F.) //Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botao de fechar
oLayer:addCollumn("MainColl",100,.F.) //Cria as colunas do Layer
oMainColl := oLayer:GetColPanel('MainColl' )

oGetGrup := TJurPnlCampo():New(05+nCpo,05,50,22,oMainColl, cTitGrup, cCpoGrp, {|| },,,,,'ACY') //"Grupo"
oGetGrup:SetChange({|| cGetGrup := oGetGrup:Valor})
oGetGrup:oCampo:bValid := {|| JA202VLTRA('1', oGetGrup, oGetClie, oGetLoja, oGetCaso) }

oGetClie := TJurPnlCampo():New(05+nCpo,65,50,22,oMainColl,cTitClie, cCpoClie, {|| },,,,,'SA1NVE') //"Cliente"
oGetClie:SetChange({|| cGetClie := oGetClie:Valor})

oGetLoja := TJurPnlCampo():New(05+nCpo,125,25,22,oMainColl,cTitLoja, cCpoLoja, {|| },,,,,) //"Loja"
oGetLoja:SetChange({|| cGetLoja := oGetLoja:Valor})
oGetLoja:oCampo:bValid  := {|| JA202VLTRA('2', oGetGrup, oGetClie, oGetLoja, oGetCaso) }

oGetCaso := TJurPnlCampo():New(05+nCpo,165,60,22,oMainColl,cTitCaso, cCpoCaso, {|| },,,,,'NVENX0') //"Caso"
oGetCaso:SetChange({|| cGetCaso := oGetCaso:Valor})
oGetCaso:oCampo:bValid  := {|| JA202VLTRA('3', oGetGrup, oGetClie, oGetLoja, oGetCaso) }
oGetCaso:oCampo:bWhen := {|| JWhenCaso(oGetClie, oGetLoja, oGetCaso) }

If cAliasMast == "NX0"
	oCanSub := TJurCheckBox():New( 45, 05, STR0063,  {|| }, oMainColl, 180, 008, ,{|| } , , , , , , .T., , , )
	oCanSub:SetCheck(lCancSub)
	oCanSub:bChange := {|| lCancSub := oCanSub:Checked() }
EndIf

If cAliasMast == "NXA"
	oFatCan := TJurCheckBox():New( 35, 05, STR0071, {|| }, oMainColl, 180, 008, ,{||} , , , , , , .T., , , ) //"Apresenta faturas canceladas?"
	oFatCan:SetCheck(lFatCan)
	oFatCan:bChange := {|| (Iif(lFatCan := oFatCan:Checked(), oFilDt:Enable(),(cFilDt := STR0105, oFilDt:SetValue(STR0105),oFilDt:Disable())), oFilDt:Refresh()) } //"Emissão"

	oMinuta := TJurCheckBox():New( 50, 05, STR0072,  {|| }, oMainColl, 180, 008, ,{|| } , , , , , , .T., , , ) //"Apresenta minutas?"
	oMinuta:SetCheck(lMinuta)
	oMinuta:bChange := {|| lMinuta := oMinuta:Checked() }

	oFilDt := TJurPnlCampo():New(65,05,60,25,oMainColl, STR0106, '',{|| },, STR0105,,lFatCan,,,(STR0105+";"+STR0107) ) //"Filtrar data por: " ## "Emissão" ### "Cancelamento"
	oFilDt:SetChange({|| cFilDt:= Alltrim(oFilDt:Valor) })
EndIf

If cAliasMast $ "NXA|NX0"
	oDtIni := TJurPnlCampo():New(65,005+nData, 60, 22,oMainColl, STR0108, cCpoDtEm,{|| },,DtoC(dDtIni),,,) //"Data início: "
	oDtIni:SetChange({|| dDtIni := oDtIni:Valor })

	oDtFim := TJurPnlCampo():New(65,085+nData, 60, 22,oMainColl, STR0109, cCpoDtEm,{|| },,DtoC(dDtFim),,,) //"Data fim: "
	oDtFim:SetChange({|| dDtFim := oDtFim:Valor })
EndIf

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| lRet := (JGetFltCaso(oBrowse, cGetClie, cGetLoja, cGetCaso,lCancSub,lFatCan,lMinuta,cFiltro,dDtIni,dDtFim,cFilDt)), IIf(lRet, oDlg:End(), .F.) },;
																	{||(oDlg:End())}, ,aButtons,/*nRecno*/,/*cAlias*/, .F., .F.,.F.,.T.,.F. )

DbSelectArea(nOldArea)

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} JGetFltCaso()
Função que devolve o browse filtrado para a dialog de pesquisa por casos.

@Param oBrowse   Estrutura da tela que sofre ação do filtro
@Param cGetClie	 Código do cliente
@Param cGetLoja	 Código da loja
@Param cGetCaso	 Código do Caso
@Param lCanSub   Filtro de situação de pré-fatura
@Param lFatCan   Filtro de faturas canceladas
@Param lMinuta   Filtro de minutas
@Param cFiltro   Filtro padrão das rotinas
@Param cDtIni    Filtro de data inicial
@Param cDtFim    Filtro de data final
@Param cFilDt    Filtro do tipo de data

@Return    @lret retorno com exito ou fracasso ao realizar o filtro.

@author Luciano Pereira dos Santos
@since 13/07/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JGetFltCaso(oBrowse,cGetClie, cGetLoja, cGetCaso,lCancSub,lFatCan,lMinuta,cFiltro,dDtIni,dDtFim,cFilDt)
Local cCaso      := SuperGetMV("MV_JCASO1",, "1")
Local nOldArea   := Select()
Local cQuery     := " "
Local cQryRes    := GetNextAlias()
Local lRet       := .T.
Local aSequen    := {}
Local cFilQry    := ''
Local cFilFat    := ''
Local aFiltro    := Iif( Valtype(oBrowse:FWFilter():GetFilter()) == "A", oBrowse:FWFilter():GetFilter(), {} )
Local nI         := 0
Local nY         := 0
Local nQtdFat    := 0
Local nQtdEsc    := 0
Local cEscrit    := ''
Local aFatura    := {}
Local cFilCon    := ''
Local cFilPre    := ''
Local nTamFil    := 1400 //A tecnologia promete 2000 bytes para o tamanho do filtro, mas o binario só esta aceitando por volta de 1400

Default lCancSub := .F.
Default lFatCan  := .F.
Default lMinuta  := .F.


If cCaso == "1" .and. (Empty(cGetClie) .And. Empty(cGetLoja))
	JurMsgErro(STR0127,,STR0066) //#"O código do cliente e/ou da loja não são válidos."   ##"Por favor, preencha corretamente as informações."
	lRet := .F.
EndIf

If lRet .and. Empty(cGetCaso)
	JurMsgErro(STR0128,,STR0066) //#"O código do caso não é válido."  ##"Por favor, preencha corretamente as informações."
	lRet := .F.
EndIf

If lRet .and. IsInCallStack('JURA204')
	If Empty(cFilDt)
		JurMsgErro(STR0143,,STR0110) //#"O filtro por tipo de data não foi informado."  ##"Por favor, selecione uma opção no filtro por data."
		lRet := .F.
	EndIf
EndIf

If lRet .And. IsInCallStack( 'JURA202' )

	cQuery := " SELECT NX0.NX0_COD FROM " + RetSqlName("NX0") + " NX0, "+CRLF
	cQuery += " "+ RetSqlName("NX1") + " NX1  "+CRLF
	cQuery += " WHERE NX0_FILIAL = '" + xFilial("NX0") + "' "+CRLF
	cQuery += " AND NX1_FILIAL = '" + xFilial("NX0") + "' "+CRLF
	cQuery += " AND NX0.NX0_COD=NX1.NX1_CPREFT "+CRLF
	if !(lCancSub)
		cQuery += " AND NX0.NX0_SITUAC IN ('2','3','4','5','6','7','9','A','B','C','D','E','F') "+CRLF
	Else
		cQuery += " AND NX0.NX0_SITUAC IN ('7','8', 'B') "+CRLF
	EndIf

	If !Empty(dDtIni) .and. !Empty(dDtFim)
		cQuery += " AND NX0.NX0_DTEMI >= '" + DtoS(dDtIni) + "' "+CRLF
		cQuery += " AND NX0.NX0_DTEMI <= '" + DtoS(dDtFim) + "' "+CRLF
	EndIf

	If !Empty(cGetClie) .And. !Empty(cGetLoja)
		cQuery += " AND NX1.NX1_CCLIEN = '"+cGetClie+ "' "+CRLF
		cQuery += " AND NX1.NX1_CLOJA = '"+cGetLoja+ "' "+CRLF
	EndIf
	cQuery += " AND NX1.NX1_CCASO = '"+cGetCaso+"' "+CRLF
	cQuery += " AND NX1.D_E_L_E_T_ = ' ' "+CRLF
	cQuery += " AND NX0.D_E_L_E_T_ = ' ' "+CRLF
	cQuery += " ORDER BY NX0.NX0_COD "+CRLF

	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

	While !(cQryRes)->( EOF() )
		aAdd(aSequen, (cQryRes)->NX0_COD)
		(cQryRes)->( dbSkip() )
	EndDo

	(cQryRes)->( DbCloseArea() )

	If Len(aSequen) > 0
		If aScan( aFiltro, { |aX| aX[1] == STR0067 } ) > 0
			oBrowse:DeleteFilter("NX0")
		EndIf

		nQtdFat := Len(aSequen)
		For nI  := 1 to nQtdFat

			cFilPre += "NX0_COD=='"+ aSequen[nI]+"'"
			If nI != nQtdFat
				cFilPre += ".Or."
			EndIf

		Next nI

		If Len(cFiltro+cFilPre) <= nTamFil
			oBrowse:AddFilter(STR0067,cFiltro+".And.(" + cFilPre + ")", .F., .T., , , ,"NX0") // "Pesq. por Caso"
			oBrowse:Refresh(.T.)
		ELse
			JurMsgErro(STR0125,,STR0126) //"O intervalo de tempo informado excedeu o retorno máximo de registros!" ## "Por favor, selecione um intervalo de tempo menor."
			lRet := .F.
		EndIf

	ELse
		JurMsgErro(STR0068,,STR0142) //#"Não foram encontradas pré-faturas para o caso informado!" ## "Verifique as informações contidas no filtro."
		lRet := .F.
	EndIf

ElseIf lRet .And. IsInCallStack( 'JURA204' )

	cQuery := " SELECT NXA.NXA_CESCR, NXA.NXA_COD FROM " + RetSqlName("NXA") + " NXA, "+CRLF
	cQuery += " "+ RetSqlName("NXC") + " NXC  "+CRLF
	cQuery +=  " WHERE NXA_FILIAL = '" + xFilial("NXA") + "' "+CRLF
	cQuery +=    " AND NXC_FILIAL = '" + xFilial("NXC") + "' "+CRLF
	cQuery +=    " AND NXA.NXA_CESCR = NXC.NXC_CESCR "+CRLF
	cQuery +=    " AND NXA.NXA_COD=NXC.NXC_CFATUR "+CRLF
	If !Empty(dDtIni) .and. !Empty(dDtFim)
		If cFilDt == Alltrim(STR0105) //"Emissão"
			cQuery += " AND NXA.NXA_DTEMI >= '" + DtoS(dDtIni) + "' "+CRLF
			cQuery += " AND NXA.NXA_DTEMI <= '" + DtoS(dDtFim) + "' "+CRLF
		ElseIf cFilDt == Alltrim(STR0107) //"Cancelamento"
			cQuery += " AND NXA.NXA_DTCANC >= '" + DtoS(dDtIni) + "' "+CRLF
			cQuery += " AND NXA.NXA_DTCANC <= '" + DtoS(dDtFim) + "' "+CRLF
		End
	EndIf

	If !(lFatCan)
		cQuery += " AND NXA.NXA_SITUAC ='1' "+CRLF
	EndIf
	If !(lMinuta)
		cQuery += " AND NXA.NXA_TIPO ='FT' "+CRLF
	EndIf
	If !Empty(cGetClie) .And. !Empty(cGetLoja)
		cQuery += " AND NXC.NXC_CCLIEN = '"+cGetClie+ "' "+CRLF
		cQuery += " AND NXC.NXC_CLOJA = '"+cGetLoja+ "' "+CRLF
	EndIf
	cQuery += " AND NXC.NXC_CCASO = '"+cGetCaso+"' "+CRLF
	cQuery += " AND NXA.D_E_L_E_T_ = ' ' "+CRLF
	cQuery += " AND NXC.D_E_L_E_T_ = ' ' "+CRLF
	cQuery += " ORDER BY NXA.NXA_CESCR, NXA.NXA_COD "+CRLF

	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

	If !(cQryRes)->( EOF() )
		cEscrit := (cQryRes)->NXA_CESCR

		While !(cQryRes)->( EOF() )
			If (cQryRes)->NXA_CESCR == cEscrit
				aAdd(aFatura,(cQryRes)->NXA_COD) //grava N faturas
			Else
				aAdd(aSequen, {cEscrit, aFatura}) //grava o escritório com N faturas
				cEscrit := (cQryRes)->NXA_CESCR
				aFatura := {}
				aAdd(aFatura,(cQryRes)->NXA_COD) //Grava o primeiro registro do próximo escritorio
			EndIf
			(cQryRes)->( dbSkip() )
		EndDo
		aAdd(aSequen, {cEscrit, aFatura}) //Grava o último registro de escritorio com N faturas
	EndIf

	(cQryRes)->( DbCloseArea() )

	If Len(aSequen) > 0

		If aScan( aFiltro, { |aX| aX[1] == STR0067 } ) > 0
			oBrowse:DeleteFilter("NXA")
		EndIf

		nQtdEsc := Len(aSequen)
		For nI := 1 to nQtdEsc
			cFilFat += "(NXA_CESCR=='"+ aSequen[nI][1]+"'.And.("
			aFatura := Aclone(aSequen[nI][2])
			nQtdFat := Len(aFatura)

			For nY  := 1 to nQtdFat
				cFilFat += "NXA_COD=='"+ aFatura[nY]+"'"
				If nY != nQtdFat
					cFilFat += ".Or."
				Else
					cFilFat += ")"
				EndIf
			Next nY

			If nI != nQtdEsc
				cFilFat += ").Or."
			Else
				cFilFat += ")"
			EndIf
		Next nI

		If Len(cFiltro+cFilFat) <= nTamFil
			oBrowse:AddFilter(STR0067,cFiltro+".And.(" + cFilFat + ")", .F., .T., , , ,"NXA") // "Pesq. por Caso"
			oBrowse:Refresh(.T.)
		Else
			JurMsgErro(STR0125,,STR0126) //"O intervalo de tempo informado excedeu o retorno máximo de registros!" ## "Por favor, selecione um intervalo de tempo menor."
			lRet := .F.
		EndIf
	Else
		JurMsgErro(STR0069,, STR0142) //#"Não foram encontradas faturas para o caso informado!" ## "Verifique as informações contidas no filtro."
		lRet := .F.
	EndIf

ElseIf lRet .And. IsInCallStack( 'JURA096' )

	cQuery := " SELECT NT0.NT0_COD FROM " + RetSqlName("NT0") + " NT0, "+CRLF
	cQuery += " "+ RetSqlName("NUT") + " NUT  "+CRLF
	cQuery +=   " WHERE NT0_FILIAL = '" + xFilial("NT0") + "' "+CRLF
	cQuery +=     " AND NUT_FILIAL = '" + xFilial("NUT") + "' "+CRLF
	cQuery +=     " AND NT0.NT0_COD=NUT.NUT_CCONTR "+CRLF
	If !Empty(cGetClie) .And. !Empty(cGetLoja)
		cQuery += " AND NUT.NUT_CCLIEN = '"+cGetClie+ "' "+CRLF
		cQuery += " AND NUT.NUT_CLOJA = '"+cGetLoja+ "' "+CRLF
	EndIf
	cQuery +=     " AND NUT.NUT_CCASO = '"+cGetCaso+"' "+CRLF
	cQuery +=     " AND NT0.D_E_L_E_T_ = ' ' "+CRLF
	cQuery +=     " AND NUT.D_E_L_E_T_ = ' ' "+CRLF
	cQuery +=     " ORDER BY NT0.NT0_COD "+CRLF

	cQuery := ChangeQuery(cQuery, .F.)
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )

	While !(cQryRes)->( EOF() )
		aAdd(aSequen, (cQryRes)->NT0_COD)
		(cQryRes)->( dbSkip() )
	EndDo

	(cQryRes)->( DbCloseArea() )

	If Len(aSequen) > 0
		If aScan( aFiltro, { |aX| aX[1] == STR0067 } ) > 0
			oBrowse:DeleteFilter("NT0")
		EndIf

		nQtdFat := Len(aSequen)
		For nI  := 1 to nQtdFat

			cFilCon += "NT0_COD=='"+ aSequen[nI]+"'"
			If nI != nQtdFat
				If Len(cFiltro+cFilCon) >= nTamFil
					Exit
				Else
					cFilCon += ".Or."
				EndIf
			EndIf

		Next nI

		oBrowse:AddFilter(STR0067, cFilCon , .F., .T., , , ,"NT0") // "Pesq. por Caso"
		oBrowse:Refresh(.T.)
	Else
		JurMsgErro(STR0082,,STR0142) // "Não foram encontrados contratos para o caso informado." ## "Verifique as informações contidas no filtro."
		lRet := .F.
	EndIf

EndIf

DbSelectArea(nOldArea)

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc}  JurLogLanc()
Rotina para gerar o log dos lançamento x situção da pré-fatura para
operações em lote.

@param 	aPreFat  Array de pré-faturas e situação em que o caso do Lanc esta associado.
@param 	cPrefat  Pré-faturas em que o lançamento esta associado.
@param 	nOper    Tipo de operação Ex: 3=Inclusão, 4=alteração
@param  lText    Se retorna o log em forma de texto
@param  lRetira  informa que o lançamento foi retirado da pré-fatura

@author Luciano Pereira dos Santos
@since 05/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurLogLanc(aPreFat, cPrefat, nOper, lText, lRetira)
	Local cRet	   := ""
	Local cMsgLog  := ""
	Local nI       := 0
	Local lCalLot   := (IsInCallStack('JURA142') .Or. IsInCallStack('JURA143') .Or. IsInCallStack('JURA145') .Or. IsInCallStack('JURA146') .Or. (IsInCallStack('JURA202') ))
	Local cFileLog := ""
	Local cMemoLog := ""
	Local aDirLog   := {}
	Local cMsgVinc  := ""
	Local cMsgTp    := ""
	Local lVinc     := .F.

	Default nOper   := 4
	Default lText   := .F.
	Default lRetira := .F.

	If !Empty(aPreFat)

		For nI := 1 to len(aPreFat)
			lVinc := aPreFat[nI][1] == cPrefat

			If lVinc
				cMsgVinc := STR0074 //# "O lançamento"
			Else
				cMsgVinc := STR0075 //# "O caso"
			EndIf

			If IsInCallStack('JURA146')
				cMsgTp := STR0104 //# "Pelo menos um dos casos do WO"
			Else
				cMsgTp := STR0073 //# "O caso destino"
			EndIf

			If (nOper == 3 .Or. nOper == 4) .And. !lRetira
				If aPreFat[nI][3] //Verifica se o caso esta ou pode ser adicionado na pré.
					cMsgLog += I18N(STR0081,{Iif(lCalLot, cMsgTp, cMsgVinc), aPreFat[nI][1], JurSitGet(aPreFat[nI][2]) }) //# "#1 está vinculado na pré-fatura #2 com situação '#3"
				Else
					cMsgLog += I18N(STR0111,{Iif(lCalLot, cMsgTp, cMsgVinc), aPreFat[nI][1], JurSitGet(aPreFat[nI][2]) }) //# "#1 pode ser vinculado à pré-fatura #2 com situação '#3"
				EndIf

				cMsglog +=  Iif(aPreFat[nI][2] $ '2|D|E', I18N(STR0092, {JurSitGet('3')}),"'." )+CRLF+CRLF //"', a pré-fatura terá o status atualizado para '#1'."

				If !lVinc
					If lCalLot
						cMsgLog += STR0076+CRLF //"Obs.: Os lançamentos não foram associados automaticamente à pré-fatura correspondente e estão disponíveis na opção 'Novos' em operações de pré-fatura."
					Else
						If (nI == Len(aPreFat))
							cMsgLog += STR0077 //"Obs.: O lançamento não foi associado automaticamente à pré-fatura correspondente e está disponível na opção 'Novos' em operações de pré-fatura."
						EndIf
					EndIf
				EndIf

			ElseIf nOper == 5 .Or. lRetira
				If lVinc
					cMsglog += I18N(Iif(lCalLot, STR0094, STR0093), {aPreFat[nI][1], JurSitGet(aPreFat[nI][2]) })  // "O lançamento estava vinculado à pré-fatura #1 com situação '#2" ##"Pelo menos um dos lançamentos selecionados estava vinculado à pré-fatura #1 com situação '#2"
					cMsglog += Iif(aPreFat[nI][2] == '2', I18N(STR0092, {JurSitGet('3')}),"'." )+CRLF //"', a pré-fatura terá o status atualizado para '#1'."   ##  "O lançamento está vinculado à pré-fatura #2 com situação '#3"
				EndIf
			EndIf

			If lCalLot .and. !Empty(cMsgLog)
				If !Empty(cFileLog := NomeAutoLog())
					aDirLog := Directory("\"+CurDir()+cFileLog,"D")

					If !Empty(aDirLog) .and. aDirLog[1][2] < 1024000
						cMemoLog := MemoRead(cFileLog)
						If (AT(aPreFat[nI][1], cMemoLog) == 0)
							AutoGrLog(cMsgLog)
						EndIf
					Else
						AutoGrLog(cMsgLog)
					EndIf
				Else
					AutoGrLog(cMsgLog)
				EndIf
				cMsgLog := ""
				JurSetLog(.T.)
			EndIf

		Next nI

		If !lCalLot
			If !Empty(cMsgLog)
				If lText
					cRet := cMsgLog
				Else
					ApMsgInfo(cMsgLog)
				EndIf
			EndIf
		EndIf

	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc}  JurSetLog(lSet)
Rotina alterar o valor da variável lLogLote.
@author Luciano Pereira dos Santos
@since 15/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurSetLog(lSet)
	lLogLote := lSet
Return lLogLote


//-------------------------------------------------------------------
/*/{Protheus.doc}  JurGetLog()
Rotina trazer o valor da variável lLogLote.
@author Luciano Pereira dos Santos
@since 15/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurGetLog()
Return lLogLote


//-------------------------------------------------------------------
/*/{Protheus.doc}  JurLogLote()
Rotina para exibir o log da tela de operações em lote.
operações em lote.

@author Luciano Pereira dos Santos
@since 05/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function  JurLogLote(lShow)
	Local cFileLog := NomeAutoLog()
	Local cRet     := ""
	Local aDir	   := {}
	Default lShow := .T.

	If JurGetLog() .And. !Empty(cFileLog)

		aDir := Directory("\"+CurDir()+cFileLog,"D")

		If !Empty(aDir) .and. aDir[1][2] < 1024000
			Iif(lShow, MostraErro(), cRet := MemoRead(cFileLog))
		Else
			cRet  := STR0078 //#"Ocorreram críticas no processo de alteração dos lançamentos que ultrapassaram o limite de exibição.
			cRet  += STR0080 + "\"+CurDir()+cFileLog +CRLF // ##Para maiores informações, verifique o arquivo "
			If lShow
				ApMsgAlert(cRet)
				MostraErro()
			Else
				cRet  += Replicate( "-", 65 ) + CRLF
				cRet  += MemoRead(cFileLog)
			EndIf
		EndIf

		JurSetLog(.F.)

	ElseIf !Empty(cFileLog)

		FClose(cFileLog)
		FErase(cFileLog)

	EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurDesCli()
Função para carregar a descrição do cliente.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Function JurDesCli(cAlias)
	Local lRet     := .T.
	Local aArea    := GetArea()
	Local aAreaSA1 := SA1->(GetArea())
	Local aAreaNVE := NVE->(GetArea())

	If !Empty(cCliOr) .and. !Empty(cLojaOr)
		SA1->(DbSetOrder(1))
		If SA1->(Dbseek(xFilial('SA1') + cCliOr + cLojaOr))
			oDesCli:Enable()
			cDesCli := SA1->A1_NOME
			cCliGrp := SA1->A1_GRPVEN
			oDesCli:Refresh()

			If !Empty(cCasoOr)
				NVE->(DbSetOrder(1))
				If !NVE->(Dbseek(xFilial('NVE') + cCliOr + clojaOr + cCasoOr ))
					cCasoOr := CriaVar(cAlias+'_CCASO',.F.)
					oCasoOr:Refresh()
					JurDesCaso()
				EndIf
			EndIf
		Else
			cLojaOr := CriaVar(cAlias+'_CLOJA',.F.)
			oLojaOr:Refresh()
			cCasoOr := CriaVar(cAlias+'_CCASO',.F.)
			oCasoOr:Refresh()
			cDesCli := ""
			oDesCli:Refresh()
			ApMsgStop(STR0127) //"Cliente/Loja inválido."
		EndIf

	Else
		cDesCli := ""
		oDesCli:Disable()
		oDesCli:Refresh()
		If Empty(cCliOr)
			cLojaOr  := CriaVar(cAlias+'_CLOJA',.F.)
			oLojaOr:Refresh()
			cCasoOr := CriaVar(cAlias+'_CCASO',.F.)
			oCasoOr:Refresh()
			JurDesCaso()
		EndIf

		If Empty(cLojaOr)
			cCasoOr := CriaVar(cAlias+'_CCASO',.F.)
			oCasoOr:Refresh()
			JurDesCaso()
		EndIf
	EndIf

	RestArea(aAreaSA1)
	RestArea(aAreaNVE)
	RestArea(aArea)

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} JurDesCaso()
Função para carregar a descrição do caso.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Function JurDesCaso()
	Local lRet := .T.
	If !Empty(cCliOr) .and. !Empty(cLojaOr) .and.  !Empty(cCasoOr)
		oDesCas:Enable()
		oDesCas:Refresh()
		cDesCas := JurGetDados('NVE',1,xFilial('NVE')+ cCliOr + cLojaOr + cCasoOr,'NVE_TITULO')
	Else
		cDesCas := ""
		oDesCas:Disable()
		oDesCas:Refresh()
	EndIf
Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} JurValCli()
Função habilitar/ Desabilitar o Cliente da alteração em lote

@Param cCampo Campo a ser validado

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------

Function JurValCli(cAlias)
	Local lRet := .T.
	If lChkCli
		oCliOr:Enable()
		oDesCli:Enable()
		oLojaOr:Enable()
		oCasoOr:Enable()
		oDesCas:Enable()
		oCliOr:Refresh()
		oDesCli:Refresh()
		oLojaOr:Refresh()
		oCasoOr:Refresh()
		oDesCas:Refresh()
	Else
		cCliOr    := CriaVar(cAlias+'_CCLIEN')
		cDesCli   := ""
		cLojaOr   := CriaVar(cAlias+'_CLOJA')
		oCliOr:Disable()
		oDesCli:Disable()
		oLojaOr:Disable()
		cCasoOr   := CriaVar(cAlias+'_CCASO')
		cDesCas   := ""
		oCasoOr:Disable()
		oDesCas:Disable()
		oCliOr:Refresh()
		oDesCli:Refresh()
		oLojaOr:Refresh()
		oCasoOr:Refresh()
		oDesCas:Refresh()
	EndIf
Return (lRet)

//-------------------------------------------------------------------
/*/ { Protheus.doc } JurVlTra
Rotina de validação e preenchimento dos campos Grupo,Cliente,Loja e Caso na tela de transferência

@Param    cTipo   Tipo da Ação: 1 = Grupo / 2 = Cliente/Loja / 3 = Caso

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurVlTra(cAlias)
	Local lRet     := .T.
	Local cCaso    := GETMV('MV_JCASO1')
	Local aAreaNVE := NVE->(GetArea())
	Local aArea    := GetArea()

	If !Empty(cCasoOr)
		If cCaso == '1' .And. !Empty(cCliOr) .And. !Empty(clojaOr)
			NVE->(DbSetOrder(1))
			If !NVE->(Dbseek(xFilial('NVE') + cCliOr + clojaOr + cCasoOr ))
				cCasoOr := CriaVar(cAlias+'_CCASO',.F.)
				oCasoOr:Refresh()
				cDesCas := ""
				oDesCas:Refresh()
				ApMsgStop(STR0128) //"Caso inválido."
			EndIf
		ElseIf cCaso != '2'
			JurMsgErro(STR0079) //"Informe cliente, loja e caso!"
		EndIf

		If cCaso == '2'
			NVE->(DbSetOrder(3))
			If NVE->(Dbseek(xFilial('NVE') + cCasoOr ))
				cCliOr  := NVE->NVE_CCLIEN
				cLojaOr := NVE->NVE_LCLIEN
			Else
				cCasoOr  := CriaVar(cAlias+'_CCASO',.F.)
				oCasoOr:Refresh()
				cCliOr   := CriaVar(cAlias+'_CCLIEN',.F.)
				oCliOr:Refresh()
				cLojaOr  := CriaVar(cAlias+'_CLOJA',.F.)
				oLojaOr:Refresh()
				cDesCas := ""
				oDesCas:Refresh()
				ApMsgStop(STR0128) //"Caso inválido."
			EndIf
		EndIf
	EndIf

	JurDesCaso()
	JurDesCli(cAlias)

	RestArea(aAreaNVE)
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurDesAdv()
Função para carregar a descrição do Participante.

@author Luciano Pereira dos Santos
@since 13/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Function JurDesAdv()
	Local lRet     := .T.
	Local aArea    := GetArea()
	Local aAreaRD0 := RD0->(GetArea())

	If !Empty(cSigla)
		RD0->(dbSetOrder(9))
		If RD0->(dbSeek(xFilial("RD0")+ cSigla))
			oDesAdv:Enable()
			oDesAdv:Refresh()
			cDesAdv := Posicione('RD0',9,xFilial('RD0')+Alltrim(cSigla),'RD0_NOME')
		Else
			cSigla := CriaVar('RD0_SIGLA',.F.)
			oAdv:Refresh()
			cDesAdv := ""
			oDesAdv:Disable()
			oDesAdv:Refresh()
			ApMsgStop(STR0129) //"Sigla do advogado inválida."
		EndIf
	Else
		cDesAdv := ""
		oDesAdv:Disable()
		oDesAdv:Refresh()
	EndIf

	RestArea(aAreaRD0)
	RestArea(aArea)

Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} JurValAdv()
Função habilitar/ Desabilitar o participante da alteração em lote

@Return lRet  - Sempre retornará .T.

@author Luciano Pereira dos Santos
@since 09/08/11
@version 1.0

/*/
//-------------------------------------------------------------------
Function JurValAdv(cAlias)
	Local lRet := .T.

	If lChkAdv
		oAdv:Enable()
		oAdv:Refresh()
		oDesAdv:Enable()
		oDesAdv:Refresh()
	Else
		cSigla	  := CriaVar(cAlias+'_SIGLA1', .F.)
		cDesAdv   := ""
		oAdv:Disable()
		oDesAdv:Disable()
	EndIf
Return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} JurVldPart
Função para validar os campos de Participante dos lançamentos.
Usado nos campos NUE_SIGLA1, NUE_SIGLA2, NVY_SIGLA, NV4_SIGLA e nos
campos de data dos lançamentos.

@Param    cCampo   Campo a ser validado

@author Cristina Cintra
@since 06/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurVldPart(cCampo)
	Local lRet				:= .T.
	Local aArea			:= GetArea()
	Local dDtDemis		// Data de demissão do Participante
	Local dDtLanc			//Data do lançamento

	Default cCampo := ""

	//Colocado o 6º parametro no Existcpo como .F. para que na alteração da data dos lançamentos não sejam verificados os participantes inativos
	If !(IsInCallStack("JURA175IMP")) .And. !Empty(cCampo)
		If cCampo == "NUE_SIGLA1"
			lRet := (ExistCpo("RD0",FWFLDGET("NUE_SIGLA1"),9).AND.JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NUE_SIGLA1"),'RD0_TPJUR')=="1")
			If lRet
				dDtDemis := JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NUE_SIGLA1"),'RD0_DTADEM')
				If !Empty(dDtDemis)
					dDtLanc := FWFLDGET("NUE_DATATS")
					If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
						lRet := .T.
					Else
						JurMsgErro(STR0088) //A data do lançamento é posterior a data de demissão do participante lançado.
						lRet := .F.
					EndIf
				EndIf
			EndIf
		ElseIf cCampo == "NUE_CPART1"
			lRet := (ExistCpo("RD0",FWFLDGET("NUE_CPART1"),1) .And. JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NUE_CPART1"),'RD0_TPJUR')=="1")
			If lRet
				dDtDemis := JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NUE_CPART1"),'RD0_DTADEM')
				If !Empty(dDtDemis)
					dDtLanc := FWFLDGET("NUE_DATATS")
					If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
						lRet := .T.
					Else
						ApMsgInfo(STR0088) //A data do lançamento é posterior a data de demissão do participante lançado.
						lRet := .F.
					EndIf
				EndIf
			EndIf
		ElseIf cCampo == "NUE_SIGLA2"
			lRet := (ExistCpo("RD0",FWFLDGET("NUE_SIGLA2"),9).AND.JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NUE_SIGLA2"),'RD0_TPJUR')=="1")
			If lRet
				dDtDemis := JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NUE_SIGLA2"),'RD0_DTADEM')
				If !Empty(dDtDemis)
					dDtLanc := FWFLDGET("NUE_DATATS")
					If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
						lRet := .T.
					Else
						JurMsgErro(STR0089) //A data do lançamento é posterior a data de demissão do participante revisado.
						lRet := .F.
					EndIf
				EndIf
			EndIf
		ElseIf cCampo == "NUE_CPART2"
			lRet := (ExistCpo("RD0",FWFLDGET("NUE_CPART2"),1).AND.JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NUE_CPART2"),'RD0_TPJUR')=="1")
			If lRet
				dDtDemis := JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NUE_CPART2"),'RD0_DTADEM')
				If !Empty(dDtDemis)
					dDtLanc := FWFLDGET("NUE_DATATS")
					If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
						lRet := .T.
					Else
						JurMsgErro(STR0089) //A data do lançamento é posterior a data de demissão do participante revisado.
						lRet := .F.
					EndIf
				EndIf
			EndIf
		ElseIf cCampo == "NUE_DATATS"
			If !Empty(FWFLDGET("NUE_SIGLA1"))
				lRet := (ExistCpo("RD0",FWFLDGET("NUE_SIGLA1"),9,,,.F.).AND.JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NUE_SIGLA1"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NUE_SIGLA1"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NUE_DATATS")
						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							JurMsgErro(STR0088) //A data do lançamento é posterior a data de demissão do participante lançado.
							lRet := .F.
						EndIf
					EndIf
				EndIf
			ElseIf !Empty(FWFLDGET("NUE_CPART1"))
				lRet := (ExistCpo("RD0",FWFLDGET("NUE_CPART1"),1,,,.F.).AND.JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NUE_CPART1"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NUE_CPART1"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NUE_DATATS")
						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							JurMsgErro(STR0088) //A data do lançamento é posterior a data de demissão do participante lançado.
							lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIf
			If lRet .And. !Empty(FWFLDGET("NUE_SIGLA2"))
				lRet := (ExistCpo("RD0",FWFLDGET("NUE_SIGLA2"),9,,,.F.).AND.JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NUE_SIGLA2"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NUE_SIGLA2"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NUE_DATATS")
						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							JurMsgErro(STR0089) //A data do lançamento é posterior a data de demissão do participante revisado.
							lRet := .F.
						EndIf
					EndIf
				EndIf
			ElseIf lRet .And. !Empty(FWFLDGET("NUE_CPART2"))
				lRet := (ExistCpo("RD0",FWFLDGET("NUE_CPART2"),1,,,.F.).AND.JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NUE_CPART2"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NUE_CPART2"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NUE_DATATS")
						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							JurMsgErro(STR0089) //A data do lançamento é posterior a data de demissão do participante revisado.
							lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIf
		ElseIf cCampo == "NVY_SIGLA"
			If !Empty(FWFLDGET("NVY_SIGLA"))
				lRet := (ExistCpo("RD0",FWFLDGET("NVY_SIGLA"),9).AND.JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NVY_SIGLA"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NVY_SIGLA"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NVY_DATA")

						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							lRet := .F.
							JurMsgErro(STR0090) //A data do lançamento é posterior a data de demissão do participante.
						EndIf
					EndIf
				EndIf
			EndIf
		ElseIf cCampo == "NVY_CPART" .And. lRest
			If !Empty(FWFLDGET("NVY_CPART"))
				lRet := (ExistCpo("RD0",FWFLDGET("NVY_CPART"),1).AND.JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NVY_CPART"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NVY_CPART"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NVY_DATA")
						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							lRet := .F.
							JurMsgErro(STR0090) //A data do lançamento é posterior a data de demissão do participante.
						EndIf
					EndIf
				EndIf
			EndIf
		ElseIf cCampo == "NVY_DATA"
			If !Empty(FWFLDGET("NVY_SIGLA"))
				lRet := (ExistCpo("RD0",FWFLDGET("NVY_SIGLA"),9,,,.F.).AND.JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NVY_SIGLA"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NVY_SIGLA"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NVY_DATA")

						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							lRet := .F.
							JurMsgErro(STR0090) //A data do lançamento é posterior a data de demissão do participante.
						EndIf
					EndIf
				EndIf
			ElseIf !Empty(FWFLDGET("NVY_CPART"))
				lRet := (ExistCpo("RD0",FWFLDGET("NVY_CPART"),1,,,.F.).AND.JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NVY_CPART"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NVY_CPART"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NVY_DATA")

						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							lRet := .F.
							JurMsgErro(STR0090) //A data do lançamento é posterior a data de demissão do participante.
						EndIf
					EndIf
				EndIf
			EndIf
		ElseIf cCampo == "NV4_SIGLA"
			If !Empty(FWFLDGET("NV4_SIGLA"))
				lRet := (ExistCpo("RD0",FWFLDGET("NV4_SIGLA"),9).AND.JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NV4_SIGLA"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NV4_SIGLA"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NV4_DTCONC")

						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							JurMsgErro(STR0090) //A data do lançamento é posterior a data de demissão do participante.
							lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIf
		ElseIf cCampo == "NV4_CPART" .And. lRest
			If !Empty(FWFLDGET("NV4_CPART"))
				lRet := (ExistCpo("RD0",FWFLDGET("NV4_CPART"),1).AND.JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NV4_CPART"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NV4_CPART"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NV4_DTCONC")

						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							JurMsgErro(STR0090) //A data do lançamento é posterior a data de demissão do participante.
							lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIf
		ElseIf cCampo == "NV4_DTCONC"
			If !Empty(FWFLDGET("NV4_SIGLA"))
				lRet := (ExistCpo("RD0",FWFLDGET("NV4_SIGLA"),9,,,.F.).AND.JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NV4_SIGLA"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NV4_SIGLA"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NV4_DTCONC")

						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							JurMsgErro(STR0090) //A data do lançamento é posterior a data de demissão do participante.
							lRet := .F.
						EndIf
					EndIf
				EndIf
			ElseIf !Empty(FWFLDGET("NV4_CPART"))
				lRet := (ExistCpo("RD0",FWFLDGET("NV4_CPART"),1,,,.F.).AND.JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NV4_CPART"),'RD0_TPJUR')=="1")
				If lRet
					dDtDemis := JurGetDados('RD0',1,xFilial('RD0')+FWFLDGET("NV4_CPART"),'RD0_DTADEM')
					If !Empty(dDtDemis)
						dDtLanc := FWFLDGET("NV4_DTCONC")

						If Empty(dDtLanc) .Or. dDtDemis >= dDtLanc
							lRet := .T.
						Else
							JurMsgErro(STR0090) //A data do lançamento é posterior a data de demissão do participante.
							lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIf

		EndIf
	ElseIf cCampo == "NSD_CPART"
		lRet := Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NSD_SIGLA'),1).And.JURRD0('NSDDETAIL','NSD_SIGLA','1').And.JA042CHAV('NSD')),JA042CHAV('NSD'))
	ElseIf cCampo == "NTT_CPART"
		lRet := Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NTT_CPART'),1).And.JURRD0('NTTDETAIL','NTT_CPART','1').And.JA042VLDCP('NTT_CPART')),JA042VLDCP('NTT_CPART'))
	ElseIf cCampo == "NU9_CPART"
		lRet := Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NU9_CPART'),1).And.JURRD0('NU9DETAIL','NU9_CPART',JA148TPORI()).And.JA148CHAV('NU9')), JA148CHAV('NU9'))
	ElseIf cCampo == "NUD_CPART"
		lRet := Vazio().Or.Iif(JurIsRest(),(ExistCpo('RD0',FWFLDGET('NUD_CPART'),1).And.JURRD0('NUDDETAIL','NUD_CPART','1').And.JA148CHAV('NUD')), JA148CHAV('NUD'))
	EndIf

	RestArea( aArea )
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurTSCob
Função para verificar se o TS é cobrável ou não, considerando o tipo de
atividade e o contrato relacionados ao TS.

@Param    cCodTS   Código do TS a ser verificado se é cobrável ou não
@Param    cCliente Cliente do TS
@Param    cLoja    Loja do cliente do TS
@Param    cCaso    Caso do TS
@Param    cAtiv    Código do Tipo de Atividade do TS

@author Cristina Cintra
@since 08/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurTSCob(cCodTS, cCliente, cLoja, cCaso, cAtiv)
	Local lCob	   := .T.
	Local aArea	   := GetArea()
	Local cCobra   := ""
	Local cAtNCCli := ""

	cCobra   := JurGetDados("NRC", 1, xFilial("NRC") + cAtiv, "NRC_TEMPOZ") //Verifica se o tipo de atividade do TS é cobrável
	cAtNCCli := J144AtvNC(cCliente, cLoja, cCaso, cAtiv)                    //Verifica se o tipo de atividade do TS está como não cobrável no contrato

	If cCobra == "2" .Or. cAtNCCli == "2"
		lCob := .F.
	EndIf

	RestArea( aArea )
Return lCob

//-------------------------------------------------------------------
/*/{Protheus.doc} JURConsCli
Consulta padrão de cliente filtrando pelo grupo e perfil Cliente/Pagador
Uso Geral.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Cristina Cintra
@since 02/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURConsCli()
	Local aArea    := GetArea()
	Local lRet     := .F.
	Local cGrupo   := ''
	Local cPerfil  := '1'
	Local aSearch  := {{'A1_COD',1},{'A1_NOME',2}}
	Local aCampos  := {'A1_COD','A1_LOJA','A1_NOME'}
	Local aFiltro  := {}

	If !Empty(cGetGrup)
		cGrupo := cGetGrup
	EndIf

	/* Filtro
	[1] Condição para adicionar o filtro ou não
	[2] Tipo = A(Comando ADVPL) / S(Comando SQL)
	[3] Titulo do filtro
	[4] Comando
	[5] Tabela para filtro relacional (apenas para comando SQL)
	*/
	aAdd( aFiltro, {!Empty(cGrupo) , 'A', STR0036, "A1_GRPVEN == '"+ cGrupo +"'"} )
	aAdd( aFiltro, {!Empty(cPerfil), 'S', STR0037, "NUH_PERFIL = '"+ cPerfil +"'", 'NUH'} )

	RestArea( aArea )

	If JurF3Tab( aSearch, 'SA1', aFiltro, aCampos, 'JURA148')
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MySeek
Adiciona internamente a filial da tabela para realizar a pesquisa.
Uso Geral.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Cristina Cintra
@since 02/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function MySeek(oSeek,oBrowse)
	Local xValue  := ""
	Local cIndex  := Indexkey()
	Local nPosFil := AT("_FILIAL" ,CINDEX)
	Local cAlias
	Local cSaveSeek := oSeek:cSeek
	If nPosFil > 0
		cAlias := SubStr(cIndex,1,nPosFil-1)
		oSeek:cSeek := xFilial(cAlias) + oSeek:cSeek
	Endif
	xValue := oBrowse:oData:Seek(oSeek,oBrowse)
	oSeek:cSeek := cSaveSeek
Return xValue

//-------------------------------------------------------------------
/*/{Protheus.doc} JWhenCaso
Função usada para carregar a propriedade WHEN de campos de caso.
Uso Geral.

@Param oGetClie		Objeto contendo o método "valor" com Código do cliente
@Param oGetLoja		Objeto contendo o método "valor" com Código da loja
@Param oGetCaso		Objeto contendo o método "valor" com Código do Caso
@Return lRet	 	.T./.F. O campo ficará disponível ou não

@author André Spirigoni Pinto
@since 11/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JWhenCaso (oGetClie, oGetLoja, oGetCaso)
	Local lRet := .T.

	If SuperGetMV('MV_JCASO1',,'1') == '1' .And. (Empty(oGetClie:Valor) .Or. Empty(oGetLoja:Valor))
		lRet := .F.
		oGetCaso:Refresh()
	Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JVldPerFx
Função utilizada para validar se existem faixas iniciadas em 0 e
terminadas em 999999.

@author Cristina Cintra
@since 13/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JVldPerFx(oGrid, cCpoIni, cCpoFim, lQtdCas)
	Local nOperation := oGrid:GetModel():GetOperation()
	Local lRet       := .T.
	Local lIni       := .F.
	Local lFim       := .F.
	Local nI

	Default lQtdCas  := .F.

	If nOperation == OP_INCLUIR .OR. nOperation == OP_ALTERAR

		For nI := 1 To oGrid:GetQtdLine()
			If (!oGrid:IsEmpty(nI) .And. !oGrid:IsDeleted(nI))
				If oGrid:GetValue(cCpoIni, nI) == 0 .And. !lIni
					lIni := .T.
				Endif
				If lQtdCas //Se for Quantidade de Casos, não deve comparar casas decimais, vide alteração de picture em J96PICTPFX()
					If AllTrim(Str(oGrid:GetValue(cCpoFim, nI))) == REPLICATE("9", (TamSX3(cCpoFim)[1]-3)) .And. !lFim
						lFim := .T.
					EndIf
				Else
					If AllTrim(Str(oGrid:GetValue(cCpoFim, nI))) == REPLICATE("9", (TamSX3(cCpoFim)[1]-3))+"."+REPLICATE("9", (TamSX3(cCpoFim)[2])) .And. !lFim
						lFim := .T.
					EndIf
				EndIf
			Endif
		Next

		If !lIni .Or. !lFim
			lRet := .F.
			JurMsgErro(STR0102) //"Ao menos uma das faixas de faturamento deve ter Valor Inicial = 0 e outra com Valor Final = ao valor máximo do campo (Ex.: 9.999.999.999.999,99)".
		EndIf

	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JVldLacFx
Função utilizada para validar se existem lacunas entre as faixas de
faturamento.

@author Cristina Cintra
@since 14/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JVldLacFx(oGrid, cCpoIni, cCpoFim, lQtdCas)
	Local nOperation := oGrid:GetModel():GetOperation()
	Local nPosIni    := 1
	Local nPosFim    := 2
	Local nFimAnt    := 0
	Local nI         := 0
	Local nDif       := 0
	Local aColsOrd   := {}
	Local lRet       := .T.

	Default lQtdCas  := .F.

	If nOperation == OP_INCLUIR .OR. nOperation == OP_ALTERAR

		Iif(lQtdCas, nDif := 1, nDif := 0.01 ) //Trata a diferença entre as faixas para Quantidade de Casos, pois é número inteiro.

		For nI := 1 to oGrid:GetQtdLine()
			If !oGrid:IsDeleted(nI) .And. !oGrid:IsEmpty(nI)
				aAdd(aColsOrd, {oGrid:GetValue(cCpoIni,nI), oGrid:GetValue(cCpoFim,nI)})
			EndIf
		Next

		aSort( aColsOrd,,, { |aX,aY| aX[nPosIni] < aY[nPosIni] } )

		For nI := 1 To Len(aColsOrd)
			If nI > 1 .And. nFimAnt > 0 .And. !( aColsOrd[nI][nPosIni] - nFimAnt == nDif )
				lRet := .F.
				JurMsgErro(STR0103) //"Não são permitidas lacunas entre os valores das faixas de faturamento."
				Exit
			EndIf
			nFimAnt := aColsOrd[nI][nPosFim]
		Next

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JFxHrVr
Rotina para apuração do valor por faixa nas situações onde há necessidade
de varrer os TSs, tais como Tab Estática >> Hora >> Tabela de Honorários,
Tab Progressiva >> Hora >> % Cobrar e Tabela de Honorários.
Alimenta o array aNTRExc com os valores das faixas onde há esta necessidade
e a função JClcFxHrVr utiliza estes valores somando com as demais faixas do
contrato para chegar no valor total do contrato.

@Param    cCodPre  Código da Pré-fatura
@Param    cTpFx    Tipo da Faixa, onde "1"=Estática e "2"=Progressiva
@Param    cCalFx   Tipo de Cálculo de Faixa, onde "1"=Valor e "2"=Hora
@Param    cContr   Código do Contrato para cálculo de valor
@Param    nVTS     Soma do Valor de TS do contrato para cálculo considerando as faixas por Hora
@Param    nTempo   Soma das Horas de TS do contrato para cálculo considerando as faixas por Valor
@Param    cTpExec  Tipo de execução proveniente da JURA201E, pois caso seja emissão os dados da NX0 ainda não estão gravados

@Return   nValor   Valor total de honorários do contrato, baseado nas faixas

@author Cristina Cintra
@since 24/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JFxHrVr(cCodPre, cTpFx, cCalFx, cContr, nVTS, nTempo, cTpExec)
	Local aArea    := GetArea()

	Local nI       := 0
	Local nJ       := 0
	Local nValor   := 0
	Local nFaixa   := 0
	Local nHrTSs   := 0
	Local nQtd     := 0
	Local nDif     := 0

	Local cSQLNUE  := ''
	Local cMoePre  := Iif(cTpExec == "1" /*Emissão de Pré*/, JurGetDados('NT0',1,xFilial('NT0')+cContr, 'NT0_CMOE'), JurGetDados('NX0',1,xFilial('NX0')+cCodPre, 'NX0_CMOEDA') )

	Local aNTR     := {}
	Local aNTRExc  := {}
	Local aRet     := {}
	Local aNUE     := ''

	Default cCodPre:= ""
	Default cTpFx  := ""
	Default cCalFx := ""
	Default cContr := ""
	Default nVTS   := 0
	Default nTempo := 0

	If !Empty(cCodPre) .And. !Empty(cTpFx) .And. !Empty(cCalFx) .And. !Empty(cContr) .And. ( nVTS > 0 .Or. nTempo > 0 )

		aNTR := JSeekFxFt(cContr) //Retorna as faixas de faturamento do contrato

		For nI := 1 to Len(aNTR)
			// Tipo Faixa = "Progressiva" e Calc Faixa = "Hora" e Tipo Valor = % Cobrar ou Tab Hon ou
			// Tipo Faixa = "Estática" e Calc Faixa = "Hora" e Tipo Valor Tab Hon
			If ( cTpFx == "2" .And. cCalFx == "2" .And. (aNTR[nI][3] == '3' .Or. aNTR[nI][3] == '4') ) .Or.;
					( cTpFx == "1" .And. cCalFx == "2" .And. aNTR[nI][3] == '4' )
				aAdd(aNTRExc, aNTR[nI])
			EndIf
		Next nI

		If !Empty(aNTRExc)

			cSQLNUE	:= " SELECT	NUE_COD, NUE_CPART2, NUE_CCLIEN, NUE_CLOJA, NUE_CCASO, NUE_ANOMES, NUE_TEMPOR, NUE_VALOR1 "+CRLF
			cSQLNUE	+=   " FROM " + RetSqlName("NUE") + " NUE, " + RetSqlName("NX1") + " NX1 "+ CRLF
			cSQLNUE	+=  " WHERE NUE.NUE_FILIAL = '" + xFilial("NUE") +"' "+CRLF
			cSQLNUE	+=    " AND NX1.NX1_FILIAL = '" + xFilial("NX1") +"' "+CRLF
			cSQLNUE	+=    " AND NUE.NUE_CPREFT = '" + cCodPre +"' "+CRLF
			cSQLNUE	+=    " AND NX1.NX1_CCONTR = '" + cContr  +"' "+CRLF
			cSQLNUE	+=    " AND NX1.NX1_CPREFT = '" + cCodPre +"' "+CRLF
			cSQLNUE	+=    " AND NX1.NX1_CCLIEN = NUE.NUE_CCLIEN "
			cSQLNUE	+=    " AND NX1.NX1_CLOJA  = NUE.NUE_CLOJA  "
			cSQLNUE	+=    " AND NX1.NX1_CCASO  = NUE.NUE_CCASO  "
			cSQLNUE	+=    " AND NUE.D_E_L_E_T_ = ' ' "+CRLF
			cSQLNUE	+=    " AND NX1.D_E_L_E_T_ = ' ' "+CRLF
			cSQLNUE	+=  " ORDER BY NUE.NUE_DATATS, NUE.NUE_CPART2 "

			aNUE := JurSQL(cSQLNUE, {"NUE_COD", "NUE_CPART2", "NUE_CCLIEN", "NUE_CLOJA", "NUE_CCASO", "NUE_ANOMES", "NUE_TEMPOR", "NUE_VALOR1" })

			If !Empty(aNUE)

				For nJ := 1 To Len(aNTRExc)

					nDif := Iif(aNTRExc[nJ][2] == aNTR[1][2], 0.00, 0.01) //Para considerar a diferença a partir da segunda faixa

					For nI := 1 To Len(aNUE)

						//Cálculo da situação com tabela Estática e por Hora >> Tab Honorários
						//Varre todos os TSs verificando o valor na tabela de honorários da faixa e acumulando os valores. Efetua a conversão caso a moeda
						//da tabela seja diferente da moeda da pré-fatura
						If cTpFx == "1" .And. !Empty(aNTRExc[nJ][5])
							aRet := JURA200(aNUE[nI][1], aNUE[nI][2], aNUE[nI][3], aNUE[nI][4], aNUE[nI][5], aNUE[nI][6], aNTRExc[nJ][5] )
							Iif( aRet[1] == cMoePre, nFaixa += aRet[2] * aNUE[nI][7], nFaixa += ( JA201FConv(cMoePre, aRet[1], aRet[2], "1", JurGetDados('NX0',1,xFilial('NX0')+cCodPre, 'NX0_DTEMI') )[1] ) * aNUE[nI][7] )

							//Cálculo da situação com tabela Progressiva e por Hora >> % a Cobrar
						ElseIf cTpFx == "2" .And. aNTRExc[nJ][3] == "3"
							If ( nHrTSs + aNUE[nI][7] ) >= aNTRExc[nJ][1] //Considera apenas os TSs que entram na faixa
								//Caso o TS exceda o valor da faixa, pega apenas a qtdade de horas para completar a faixa e se nHrTSs for menor do que o início da faixa, pega apenas o novo a partir do início
								Iif ( nHrTSs + aNUE[nI][7] > aNTRExc[nJ][2], nQtd := Iif(nHrTSs > aNTRExc[nJ][1], aNTRExc[nJ][2] - nHrTSs, aNTRExc[nJ][2] - aNTRExc[nJ][1] + nDif), nQtd := Iif( nHrTSs < aNTRExc[nJ][1], (( aNUE[nI][7] + nHrTSs ) - aNTRExc[nJ][1] + nDif), aNUE[nI][7] ) )
								nFaixa += ( (nQtd * (aNUE[nI][8] / aNUE[nI][7])) * aNTRExc[nJ][4] ) / 100
							EndIf
							nHrTSs += aNUE[nI][7]
							If nHrTSs >= aNTRExc[nJ][2]
								Exit
							EndIf

							//Cálculo da situação com tabela Progressiva e por Hora >> Tab Honorários
						ElseIf cTpFx == "2" .And. aNTRExc[nJ][3] == "4"
							If ( nHrTSs + aNUE[nI][7] ) >= aNTRExc[nJ][1] //Considera apenas os TSs que entram na faixa
								//Caso o TS exceda o valor da faixa, pega apenas a qtdade de horas para completar a faixa e se nHrTSs for menor do que o início da faixa, pega apenas o novo a partir do início
								Iif ( nHrTSs + aNUE[nI][7] > aNTRExc[nJ][2], nQtd := Iif(nHrTSs > aNTRExc[nJ][1], aNTRExc[nJ][2] - nHrTSs, aNTRExc[nJ][2] - aNTRExc[nJ][1] + nDif), nQtd := Iif( nHrTSs < aNTRExc[nJ][1], (( aNUE[nI][7] + nHrTSs ) - aNTRExc[nJ][1] + nDif), aNUE[nI][7] ) )
								aRet := JURA200(aNUE[nI][1], aNUE[nI][2], aNUE[nI][3], aNUE[nI][4], aNUE[nI][5], aNUE[nI][6], aNTRExc[nJ][5] )
								Iif( aRet[1] == cMoePre, nFaixa += aRet[2] * nQtd, nFaixa += ( JA201FConv(cMoePre, aRet[1], aRet[2], "1", JurGetDados('NX0',1,xFilial('NX0')+cCodPre,'NX0_DTEMI') )[1] ) * nQtd )
							EndIf
							nHrTSs += aNUE[nI][7]
							If nHrTSs >= aNTRExc[nJ][2]
								Exit
							EndIf
						EndIf

					Next nI

					aAdd(aNTRExc[nJ], nFaixa)
					nFaixa := 0
					nHrTSs := 0
					aRet   := {}

				Next nJ

			Else
				For nI := 1 To Len (aNTRExc)
					aAdd(aNTRExc[nI], 0)
				Next nI
			EndIf

		EndIf

		nValor := JClcFxHrVr(cTpFx, cCalFx, nVTS, nTempo, aNTR, aNTRExc) //Rotina que faz a somatória das faixas de faturamento simples com as
		//calculadas aqui (exceções), retornando a somatória total do contrato.

		RestArea(aArea)

	EndIf

Return nValor


//-------------------------------------------------------------------
/*/{Protheus.doc} JClcFxHrVr
Rotina para cálculo do valor do contrato da pré-fatura considerando
as faixas de faturamento do tipo Hora e Valor.

@Param    cTpFx    Tipo da Faixa, onde "1"=Estática e "2"=Progressiva
@Param    cCalFx   Tipo de Cálculo de Faixa, onde "1"=Valor e "2"=Hora
@Param    nVTS     Soma do Valor de TS do contrato para cálculo considerando as faixas por Hora
@Param    nTempo   Soma das Horas de TS do contrato para cálculo considerando as faixas por Valor
@Param    aNTR     Array com as faixas de faturamento do Contrato
@Param    aNTRExc  Array com as faixas consideradas exceção de cálculo

@Return   nValor   Valor total de honorários do contrato, baseado nas faixas

@author Cristina Cintra
@since 19/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JClcFxHrVr(cTpFx, cCalFx, nVTS, nTempo, aNTR, aNTRExc)
	Local aArea    := GetArea()
	Local nValor   := 0
	Local nI       := 0

	Default cCalFx := ""
	Default nVTS   := 0
	Default nTempo := 0

	If !Empty(aNTR) // {"NTR_VLINI, NTR_VLFIM, NTR_TPVL, NTR_VALOR, NTR_CTABH"}

		For nI := 1 To Len(aNTR)

			Do Case
			Case cTpFx == "1" // Estática

				If cCalFx == "1" //1-Valor
					If aNTR[nI][1] <= nVTS .And. aNTR[nI][2] >= nVTS
						If aNTR[nI][3] == "1"  //1-Valor Fixo
							nValor += aNTR[nI][4]
						Else                    //3-% a Cobrar
							nValor += (nVTS * aNTR[nI][4]) / 100
						EndIf
						Exit
					EndIf

				Else             //2-Hora

					If aNTR[nI][1] <= nTempo .And. aNTR[nI][2] >= nTempo
						If aNTR[nI][3] == "1"        //1-Valor Fixo
							nValor += aNTR[nI][4]
						ElseIf aNTR[nI][3] == "3"    //3-% a Cobrar
							nValor += (nVTS * aNTR[nI][4]) / 100
						Else                           //4-Tab Honorários
							nValor += aNTRExc[aScan(aNTRExc,{|x| x[1] == aNTR[nI][1] .And. x[2] == aNTR[nI][2] .And. x[3] == aNTR[nI][3] .And. x[4] == aNTR[nI][4] })][6]
						EndIf
						Exit
					EndIf

				EndIf

			Case cTpFx == "2" // Progressiva

				If cCalFx == "1" //1-Valor
					If aNTR[nI][3] == "1"         //1-Valor Fixo
						If nVTS >= aNTR[nI][1]
							nValor += aNTR[nI][4]
						EndIf
					Else                            //3-% a Cobrar
						If nVTS >= aNTR[nI][1]
							If nVTS <= aNTR[nI][2]
								nValor += ( ( nVTS - aNTR[nI][1] ) * aNTR[nI][4] ) / 100
							Else
								nValor += ( ( aNTR[nI][2] - aNTR[nI][1] ) * aNTR[nI][4] ) / 100
							EndIf
						EndIf
					EndIf

				Else             //2-Hora
					If aNTR[nI][3] == "1"        //1-Valor Fixo
						If nTempo >= aNTR[nI][1]
							nValor += aNTR[nI][4]
						EndIf
					ElseIf aNTR[nI][3] == "3"    //3-% a Cobrar
						nValor += aNTRExc[aScan(aNTRExc,{|x| x[1] == aNTR[nI][1] .And. x[2] == aNTR[nI][2] .And. x[3] == aNTR[nI][3] .And. x[4] == aNTR[nI][4] })][6]
					Else                           //4-Tab Honorários
						nValor += aNTRExc[aScan(aNTRExc,{|x| x[1] == aNTR[nI][1] .And. x[2] == aNTR[nI][2] .And. x[3] == aNTR[nI][3] .And. x[4] == aNTR[nI][4] })][6]
					EndIf

				EndIf

			End Case

		Next nI

	EndIf

	RestArea(aArea)

Return nValor


//-------------------------------------------------------------------
/*/{Protheus.doc} JSeekFxFt
Busca e retorna as faixas de faturamento do contrato passado como parâmetro.

@Param    cContr   Contrato para busca das Faixas de Faturamento

@Return   aFaixas  Array com as faixas de faturamento do contrato:
"NTR_VLINI", "NTR_VLFIM", "NTR_TPVL", "NTR_VALOR", "NTR_CTABH"

@author Cristina Cintra
@since 26/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JSeekFxFt(cContr)
	Local aFaixas  := {}
	Local cSQLNTR  := ''

	Default cContr := ""

	If !Empty(cContr)
		cSQLNTR := "SELECT NTR_VLINI, NTR_VLFIM, NTR_TPVL, NTR_VALOR, NTR_CTABH "+CRLF
		cSQLNTR +=  " FROM "+RetSqlName("NTR")+" NTR "+CRLF
		cSQLNTR += " WHERE NTR.NTR_FILIAL = '" + xFilial( "NTR" ) + "'"+CRLF
		cSQLNTR +=   " AND NTR.NTR_CCONTR = '" + cContr + "'"+CRLF
		cSQLNTR +=   " AND NTR.D_E_L_E_T_ = ' ' "

		aFaixas := JurSQL(cSQLNTR, {"NTR_VLINI", "NTR_VLFIM", "NTR_TPVL", "NTR_VALOR", "NTR_CTABH"})
	EndIf

Return aFaixas

//-------------------------------------------------------------------
/*/{Protheus.doc} JRecQtdCas
Busca e retorna as faixas de faturamento do contrato, calculando com base nos casos
da pré-fatura ou fatura passada como parâmetro - Tipo de faixa Quantidade de Casos.
Semelhante a J96CalcCDF(), mas esta considera os casos do contrato para atualização
do valor da parcela (NT1) posicionada.

@Param    cFatura   Código da fatura (quando se tratar de recálculo no momento da emissão de fatura)
@Param    cCodPre   Código da pré-fatura a qual o contrato está vinculado
@Param    cNT0TPFX  Tipo de Faixa onde 1=Tabela Estática e 2=Tabela Progressiva
@Param    cContr    Contrato para busca das Faixas de Faturamento
@Param    cDtIni    Data inicial da parcela da pré-fatura
@Param    cDtFin    Data final da parcela da pré-fatura

@Return   nValor    Valor base atualizado do Fixo com base nas faixas por Quantidade
de Casos

@author Cristina Cintra
@since 26/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JRecQtdCas(cFatura, cCodPre, cNT0TPFX, cContr, cDtIni, cDtFin)
	Local aArea      := GetArea()
	Local cAlQry     := GetNextAlias()
	Local cSQL       := ""
	Local aFaixas    := {}
	Local nQtdCasos  := 0
	Local nValor     := 0
	Local nI         := 0
	Local nDif       := 0
	Local lRet       := .T.

	Default cCodPre  := ""
	Default cNT0TPFX := ""
	Default cCONTR   := ""
	Default cDtIni   := ""
	Default cDtFin   := ""

	If ( !Empty(cCodPre) .Or. !Empty(cFatura) ) .And. !Empty(cNT0TPFX) .And. !Empty(cContr)

		If Empty(cFatura)

			cSQL := "SELECT NVE.NVE_DTENTR DTENTR, NVE.NVE_DTENCE DTENCE, NVE.NVE_SITUAC SITUAC "+CRLF
			cSQL +=  " FROM "+RetSqlName("NX1")+" NX1 "+CRLF
			cSQL += 		"	INNER JOIN "+RetSqlName("NVE")+" NVE " + CRLF
			cSQL += 		" ON	NVE.NVE_FILIAL = '" + xFilial("NX1") + "'" + CRLF
			cSQL += 		" AND NVE.NVE_CCLIEN = NX1.NX1_CCLIEN " + CRLF
			cSQL += 		" AND NVE.NVE_LCLIEN = NX1.NX1_CLOJA " + CRLF
			cSQL += 		" AND NVE.NVE_NUMCAS = NX1.NX1_CCASO " + CRLF
			cSQL += 		" AND NVE.NVE_ENCHON = '2' " + CRLF
			cSQL +=   " AND NVE.D_E_L_E_T_ = ' ' "+CRLF
			cSQL += " WHERE " + CRLF
			cSQL += "		NX1.NX1_FILIAL = '" + xFilial("NX1") + "'" + CRLF
			cSQL +=   " AND NX1.NX1_CCONTR = '" + cContr  + "'"+CRLF
			cSQL +=   " AND NX1.NX1_CPREFT = '" + cCodPre + "'"+CRLF
			cSQL +=   " AND NX1.D_E_L_E_T_ = ' ' "
		Else
			cSQL := "SELECT COUNT(*) QTDCASOS "+CRLF
			cSQL +=  " FROM "+RetSqlName("NXC")+" NXC "+CRLF
			cSQL += " WHERE NXC.NXC_FILIAL = '" + xFilial( "NXC" ) + "'"+CRLF
			cSQL +=   " AND NXC.NXC_CFATUR = '" + cFatura + "'"+CRLF
			cSQL +=   " AND NXC.NXC_CCONTR = '" + cContr  + "'"+CRLF
			cSQL +=   " AND NXC.D_E_L_E_T_ = ' ' "

		EndIf

		If !(Empty(cFatura))
			nQtdCasos := JurSQL(cSQL, "QTDCASOS")[1][1]
		Else
			cSQL := ChangeQuery(cSQL, .F.)
			DbCommitAll() //Para efetivar a alteração no banco de dados (não impacta no rollback da transação)
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cSQL ), cAlQry, .T., .F. )

			lFxAber	:= JurGetDados("NT0",1,xFilial("NT0")+cContr, "NT0_FXABM") == '1'   //Considera casos abertos no mês de referência
			lFxEnce	:= JurGetDados("NT0",1,xFilial("NT0")+cContr, "NT0_FXENCM") == '1'	 //Considera casos encerrados no mês de referência

			While !(cAlQry)->(Eof())

				If Empty(cDtIni) .Or. Empty(cDtIni)
					lRet := .F.
				EndIf

				If lRet
					If (cAlQry)->SITUAC == "1" //Andamento
						If lFxAber
							lCasoAtiv := (cAlQry)->DTENTR <= cDtFin
						Else
							lCasoAtiv := (cAlQry)->DTENTR < cDtIni
						EndIf
					Else   //Encerrado
						If lFxAber
							If lFxEnce
								lCasoAtiv := (cAlQry)->DTENTR <= cDtFin .AND. (cAlQry)->DTENCE >= cDtIni
							Else
								lCasoAtiv := (cAlQry)->DTENTR <= cDtFin .AND. (cAlQry)->DTENCE > cDtFin
							EndIf
						Else
							If lFxEnce
								lCasoAtiv := (cAlQry)->DTENTR < cDtIni .AND. (cAlQry)->DTENCE >= cDtIni
							Else
								lCasoAtiv := (cAlQry)->DTENTR < cDtIni .AND. (cAlQry)->DTENCE > cDtFin
							EndIf
						EndIf
					EndIf
				EndIf

				If lCasoAtiv
					nQtdCasos := nQtdCasos + 1
				EndIf

				(cAlQry)->(DbSkip())
			EndDo
			(cAlQry)->(DbCloseArea())
		EndIf

		If nQtdCasos > 0 .And. lRet

			aFaixas := JSeekFxFt(cContr)

			If !Empty(aFaixas) // {"NTR_VLINI, NTR_VLFIM, NTR_TPVL, NTR_VALOR, NTR_CTABH"}

				For nI := 1 To Len(aFaixas)

					Do Case
					Case cNT0TPFX == "1" // Estática

						If aFaixas[nI][1] <= nQtdCasos .And. aFaixas[nI][2] >= nQtdCasos
							If aFaixas[nI][3] == "1"  //1-Valor Fixo
								nValor += aFaixas[nI][4]
							Else                     //2-Valor Unitário
								nValor += nQtdCasos * aFaixas[nI][4]
							EndIf
							Exit
						EndIf

					Case cNT0TPFX == "2" // Progressiva

						If nQtdCasos >= aFaixas[nI][1]
							If aFaixas[nI][3] == "1"         //1-Valor Fixo
								nValor += aFaixas[nI][4]
							Else                            //2-Valor Unitário
								Iif(nI > 1, nDif := 1, nDif := 0)
								If nQtdCasos <= aFaixas[nI][2]
									nValor += ((nQtdCasos - (aFaixas[nI][1] - nDif)) * aFaixas[nI][4]) //Considera o intervalo apenas até o valor final dentro da faixa
								Else
									nValor += ((aFaixas[nI][2] - (aFaixas[nI][1] - nDif)) * aFaixas[nI][4]) //Considera todo o intervalo da faixa
								EndIf
							EndIf
						EndIf

					End Case

				Next nI

			EndIf

		EndIf

	EndIf

	RestArea(aArea)

Return nValor


//------------------------------------------------------------------------
/*/{Protheus.doc} JTransData

Transforma a cadeia de caracteres em uma data considerando o formato informado.

@Param  cData       Cadeia de caracteres para transformação em data
@Param  cFormato   Formato da cadeia de caracteres a ser convertida para data

@Return dData       Data no formato padrão retornado pelo CtoD = "14/10/2014"

@author Cristina Cintra
@since 14/10/2014
/*/
//------------------------------------------------------------------------
Function JTransData(cData, cFormato)
	Local cDia       := ""
	Local cMes       := ""
	Local cAno       := ""
	Local nPosIniDia := 0
	Local nPosFimDia := 0
	Local nPosIniMes := 0
	Local nPosFimMes := 0
	Local nPosIniAno := 0
	Local nPosFimAno := 0
	Local dData      := CtoD("")

	Default cData    := ""
	Default cFormato := ""

	If !Empty(cData) .And. !Empty(cFormato)

		cFormato := Strtran(cFormato, "-", "/")
		cData    := Strtran(cData, "-", "/")

		cFormato := Upper(Alltrim(cFormato))

		If cFormato == "AAAAMMDD" .Or. cFormato == "YYYYMMDD"
			dData := StoD(cData)
		ElseIf cFormato == "DD/MM/AAAA" .Or. cFormato == "DD/MM/YYYY"
			dData := CtoD(cData)
		Else
			nPosIniDia := At("D", cFormato)
			nPosFimDia := Rat("D", cFormato)
			nPosIniMes := At("M", cFormato)
			nPosFimMes := Rat("M", cFormato)
			nPosIniAno := Iif(At("Y", cFormato) > 0, At("Y", cFormato), At("A", cFormato))
			nPosFimAno := Iif(At("Y", cFormato) > 0, Rat("Y", cFormato), Rat("A", cFormato))

			cDia  := Alltrim(Substr(cData, nPosIniDia, (nPosFimDia - nPosIniDia) + 1))
			cMes  := Alltrim(Substr(cData, nPosIniMes, (nPosFimMes - nPosIniMes) + 1))
			cAno  := Alltrim(Substr(cData, nPosIniAno, (nPosFimAno - nPosIniAno) + 1))

			dData := CtoD(cDia + "/" + cMes + "/" + cAno)

		EndIf

	EndIf

Return dData

//------------------------------------------------------------------------
/*/{Protheus.doc} JExistCpo

Função para buscar registro na tabela, com a chave e índice informado.
Usado no lugar do ExistCpo para que não dê mensagem de Help na tela.
Usado na integração Equitrac.

@Param  cTabela     Tabela onde deverá ser feita a busca
@Param  cChave      Conteúdo a ser procurado na tabela
@Param  nIndice     Índice de busca na tabela indicada

@Return lRet        Retorna se encontrou (.T.) ou não (.F.)

@author Cristina Cintra
@since 15/10/2014
/*/
//------------------------------------------------------------------------
Function JExistCpo(cTabela, cChave, nIndice)
	Local aArea     := GetArea()
	Local lRet      := .T.

	Default cTabela := ""
	Default cChave  := ""
	Default nIndice := 1

	If !Empty(cTabela) .And. !Empty(cChave)

		dbSelectArea(cTabela)
		dbSetOrder(nIndice)
		If !DbSeek(xFilial(cTabela) + cChave)
			lRet := .F.
		EndIf

	EndIf

	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JFILASINC
Rotina genérica utilizada no Commit de diversas rotinas para efetuar a
inclusão do registro manipulado na fila de sincronização (Legal Desk).

@author Cristina Cintra
@since 21/01/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function JFILASINC(oModel, cTabela, cModelo, cCampo1, cCampo2)
	Local lRet      := .F.

	Default oModel  := Nil
	Default cTabela := ""
	Default cModelo := ""
	Default cCampo1 := ""
	Default cCampo2 := ""

	If oModel <> NIL .And. !Empty(cTabela) .And. !Empty(cCampo1)

		lRet := FWFormCommit(oModel)

		If lRet
			J170GRAVA(oModel, xFilial(cTabela) + oModel:GetValue(cModelo, cCampo1) + Iif(!Empty(cCampo2), oModel:GetValue(cModelo, cCampo2),"") )
		EndIf

	EndIf

Return lRet


//------------------------------------------------------------------------
/*/{Protheus.doc} JBlqTSheet

Determinar se um TimeSheet deve ou não ser bloqueado para manutenção,
Inclusão, Alteração e Exclusão.

@Param  dDtTimeSheet Data de criação do Timesheet

@Return aRet  Retorna Array lógico com as liberações do TimeSheet: {lLiberado, lLiberaInclusao, lLiberaAlteracao, lLiberaExclusao}

@author Julio de Paula Paz
@since 13/01/2015
/*/
//------------------------------------------------------------------------
Function JBlqTSheet(dDtTimeSheet)
	Local aRet := {.T., .T., .T., .T.} // {lLiberado, lLiberaInclusao, lLiberaAlteracao, lLiberaExclusao}
	Local cPerCorte := GetMv("MV_JCORTE",,"") // Define o critério para corte de lançamento dos time sheets, onde M=Mensal e Q=Quinzenal.
	Local nNrDiasUteis := GetMv("MV_JCORDIA",,0) // Define a quantidade de dias úteis para digitação dos time sheets após o corte.
	Local cHoraLimLanc := GetMv("MV_JCORHRA",,"23:59") // Horário de corte dos lançamentos dos time sheets.
	Local cCodUser  := __CUSERID  // Código de usuário de logon do SIGAPFS.
	Local nOldArea  := Select()
	Local aOrd := SaveOrd({"NUR","NW9"})
	Local cCodPart := ""
	Local cPerManip := '1' // Permite manipulação após corte
	Local cPerIncl  := '1' // Permite inclusão após corte
	Local cPerAlter := '1' // Permite alteração após corte
	Local cPerExcl  := '1' // Permite exclusão após corte
	Local dDtCorte  // Data de Corte
	Local cDataCorte
	Local lLiberaInc := .T.
	Local lLiberaAlt := .T.
	Local lLiberaExc := .T.
	Local nHoraDtBase, nMinDtBase, nHoraCorte, nMinCorte
	Local dDtMesSeguinte, nDiaTs

	Begin Sequence
		If Empty(cPerCorte) // Senão existir período de corte, não validar período de lançamento no TimeSheet.
			Break
		ElseIf ! AllTrim(cPerCorte) $ "Q/M"
			MsgInfo(STR0112,STR0113)  // "Critério para corte de lançamento dos times sheets inválido. O critéiro deve ser igual a 'M' ou 'Q': M=Mensal ou Q=Quinzenal." ### "Atenção"
			aRet := {.F., .F., .F., .F.} // {lLiberado, lLiberaInclusao, lLiberaAlteracao, lLiberaExclusao}
			Break
		EndIf

		If Empty(dDtTimeSheet)
			MsgInfo(STR0114,STR0113)  //  "Data do Time Sheet não informada." ### "Atenção"
			aRet := {.F., .F., .F., .F.} // {lLiberado, lLiberaInclusao, lLiberaAlteracao, lLiberaExclusao}
			Break
		EndIf

		cQry := "SELECT RD0_CODIGO FROM "+RETSQLNAME('RD0')+" RD0 "
		cQry += " WHERE RD0.D_E_L_E_T_ = ' ' AND RD0.RD0_FILIAL = '"+xFilial('RD0')+"' AND RD0.RD0_USER = '"+cCodUser+"' "

		cQry := ChangeQuery(cQry, .F.)
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQry ), "QRYRD0", .T., .F. )

		If QRYRD0->(Eof())
			MsgInfo(STR0115,STR0113)  //   "Código de usuário do SIGAPFS não localizado no cadastro de participantes." ### "Atenção"
			aRet := {.F., .F., .F., .F.} // {lLiberado, lLiberaInclusao, lLiberaAlteracao, lLiberaExclusao}

			QRYRD0->(DbCloseArea())
			Break
		EndIf
		cCodPart := QRYRD0->RD0_CODIGO

		QRYRD0->(DbCloseArea())

		NUR->(DbSetOrder(1)) // NUR_FILIAL+NUR_CPART
		If ! NUR->(DbSeek(xFilial("NUR")+cCodPart))
			MsgInfo(STR0116,STR0113)  //  "Código de usuário do SIGAPFS não localizado no cadastro de participantes." ### "Atenção"
			aRet := {.F., .F., .F., .F.} // {lLiberado, lLiberaInclusao, lLiberaAlteracao, lLiberaExclusao}
			Break
		EndIf

		cPerManip := NUR->NUR_PERIOD  // Permite a manipulação (inclusão, alteração e exclusão) de time sheets após o corte.
		cPerIncl  := NUR->NUR_PERINC  // Permite a inclusão de time sheets após o corte.
		cPerAlter := NUR->NUR_PERALT  // Permite a alteração de time sheets após o corte.
		cPerExcl  := NUR->NUR_PEREXC  // Permite a exclusão de time sheets após o corte.

		If cPerManip == '1' // Sim
			aRet := {.T., .T., .T., .T.} // {lLiberado, lLiberaInclusao, lLiberaAlteracao, lLiberaExclusao}
			Break
		EndIf
		nDiaTs := Day(dDtTimeSheet)
		If nDiaTs > 25 // Isso se faz necessário por que o mes do Timesheet pode terminar nos dias 28,29,30 e 31. No nosso caso, o mês seguinte pode terminar no dia 31.
			nDiaTs -= 5  // Só precisamos posicionar no mês seguinte para calcular o ultimo dia do mês do Timesheet.
		EndIf
		If (Month(dDtTimeSheet) + 1) <= 12 // Retorna a data do Timesheet no mes seguinte
			dDtMesSeguinte := CtoD( StrZero(nDiaTs,2)+"/"+StrZero(Month(dDtTimeSheet)+1,2)+"/"+StrZero(Year(dDtTimeSheet),4))
		Else
			dDtMesSeguinte := CtoD( StrZero(nDiaTs,2)+"/01/"+StrZero(Year(dDtTimeSheet)+1,4))
		EndIf

		Do Case
		Case AllTrim(cPerCorte) == 'Q' // Critério para Corte Quinzenal
			If Day(dDtTimeSheet) <= 15  // Pega a primeira quinzena da data do Timesheet
				cDataCorte := '15/'+ StrZero(Month(dDtTimeSheet),2)+'/'+SubStr(StrZero(Year(dDtTimeSheet),4),3,2)
				dDtCorte := CtoD(cDataCorte) // Dia 15 do mês do Timesheet.
			Else   // Pega a segunda quinzena da data do timesheet.
				cDataCorte := '01/'+ StrZero(Month(dDtMesSeguinte),2)+'/'+SubStr(StrZero(Year(dDtMesSeguinte),4),3,2)
				dDtCorte := CtoD(cDataCorte) - 1 // Ultimo dia do mes do Timesheet.
			EndIf

		Case AllTrim(cPerCorte) == 'M' // Critério para Corte Mensal
			cDataCorte := '01/'+ StrZero(Month(dDtMesSeguinte),2)+'/'+SubStr(StrZero(Year(dDtMesSeguinte),4),3,2)
			dDtCorte := CtoD(cDataCorte) - 1 // Ultimo dia do mes do Timesheet.
		EndCase

		dDtCorte := dDtCorte + nNrDiasUteis // Acrescenta numero de dias úteis para a data de corte.

		NW9->(DbSetOrder(2)) // NW9_FILIAL+DTOS(NW9_DATA)+NW9_CESCR // Cadastro de feriados do SIGAPFS
		Do While .T.
			If DoW(dDtCorte) == 7 // é sábado ?
				dDtCorte := dDtCorte + 2 // posiciona a data na segunda-feira
			ElseIf DoW(dDtCorte) == 1 // é domingo ?
				dDtCorte := dDtCorte + 1 // posiciona a data na segunda-feira
			EndIf
			If NW9->(DbSeek(xFilial("NW9")+Dtos(dDtCorte))) // é feriado ?
				dDtCorte += 1 // posiciona a data de corte no dia seguinte
			ElseIf DoW(dDtCorte) < 7 // É de segunda a sexta-feira e Não é feriado ?
				Exit
			EndIf
		EndDo

		If dDataBase < dDtCorte
			aRet := {.T., .T., .T., .T.} // {lLiberado, lLiberaInclusao, lLiberaAlteracao, lLiberaExclusao}
			Break
		ElseIf dDataBase == dDtCorte // Data de corte e data da manutenção no timesheet iguais.
			nHoraDtBase := Val(SubStr(Time(),1,2)) // Hora no momento da manutenção
			nMinDtBase  := Val(SubStr(Time(),4,2)) // Minuto no momento da manutenção
			nHoraCorte  := Val(SubStr(cHoraLimLanc,1,2))  // Hora de corte definida no parâmetro
			nMinCorte   := Val(SubStr(cHoraLimLanc,4,2) ) // Minuto de corte definido no parâmetro

			If nHoraDtBase < nHoraCorte // Hora no momento da manutenção menor que a hora de corte.
				aRet := {.T., .T., .T., .T.} // {lLiberado, lLiberaInclusao, lLiberaAlteracao, lLiberaExclusao}
				Break
			EndIf

			If nHoraDtBase == nHoraCorte // Hora no momento da manutenção igual a hora de corte
				If nMinDtBase < nMinCorte .Or. nMinDtBase == nMinCorte  // Minuto no momento da manutenção menor ou igual ao minuto de corte.
					aRet := {.T., .T., .T., .T.} // {lLiberado, lLiberaInclusao, lLiberaAlteracao, lLiberaExclusao}
					Break
				EndIf
			EndIf

			lLiberaInc := If(cPerIncl  == '1',.T.,.F.)
			lLiberaAlt := If(cPerAlter == '1',.T.,.F.)
			lLiberaExc := If(cPerExcl  == '1',.T.,.F.)
		Else  // A data no momento ou hora e minuto de manutenção estão acima do limite de corte.
			lLiberaInc := If(cPerIncl  == '1',.T.,.F.)
			lLiberaAlt := If(cPerAlter == '1',.T.,.F.)
			lLiberaExc := If(cPerExcl  == '1',.T.,.F.)
		EndIf

		// Neste caso a liberação será dada com base nas permições dadas ao usuário.
		If lLiberaInc .And. lLiberaAlt .And. lLiberaExc // Inlcusão, Alteração e Exclusão liberado. O usuário pode realizar todas as manutenções.
			aRet := {.T., .T., .T., .T.}
		Else
			aRet := {.F., lLiberaInc, lLiberaAlt, lLiberaExc} // {lLiberado, lLiberaInclusao, lLiberaAlteracao, lLiberaExclusao}
		EndIf

	End Sequence

	DbSelectArea(nOldArea)
	RestOrd(aOrd)

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JGetPerFT(cFatura, cEscri)
Rotina para trazer o periodo real dos lançamentos (TS,DP,LT) na fatura.

@param	cEscri		Cod Escritorio
@param	cFatura		Cod Fatura
@Return aRet		[1] Inicio do Periodo de faturamento da fatura;
	[2] Final do periodo de faturamento da fatura;

@author Luciano Pereira dos Santos
@since 02/07/2015

@version 1.0
/*/
//-------------------------------------------------------------------
Function JGetPerFT(cFatura, cEscr )
	Local aArea   := GetArea()
	Local cQuery  := ''
	Local dDtIni  := Date()
	Local dDtFim  := CtoD("")
	Local dDtAux  := CtoD("")
	Local aRet    := {dDtAux,dDtAux}
	Local nI      := 0

	cQuery := " SELECT MIN(NUE.NUE_DATATS) AS DTINI, MAX(NUE.NUE_DATATS) AS DTFIM " + CRLF
	cQuery +=   " FROM " +RetSqlName( 'NUE' )+ " NUE " + CRLF
	cQuery +=   " INNER JOIN " + RetSqlName("NW0") + " NW0 " + CRLF
	cQuery +=         " ON( NW0.NW0_FILIAL     = '" + xFilial("NW0") + "'" + CRLF
	cQuery +=             " AND NW0.NW0_CTS    = NUE.NUE_COD " + CRLF
	cQuery +=             " AND NW0.NW0_CESCR  = '" + cEscr +"' "+CRLF
	cQuery +=             " AND NW0.NW0_CFATUR = '" + cFatura +"' "+CRLF
	cQuery +=             " AND NW0.D_E_L_E_T_ = ' ' )" + CRLF
	cQuery +=  " WHERE NUE.NUE_FILIAL = '" + xFilial("NUE") + "'" + CRLF
	cQuery +=    " AND NUE.D_E_L_E_T_ = ' ' " + CRLF

	cQuery += " UNION ALL " + CRLF
	cQuery += " SELECT MIN(NVY.NVY_DATA) AS DTINI, MAX(NVY.NVY_DATA) AS DTFIM " + CRLF
	cQuery +=   " FROM " +RetSqlName( 'NVY' )+ " NVY " + CRLF
	cQuery +=   " INNER JOIN " + RetSqlName("NVZ") + " NVZ " + CRLF
	cQuery +=         " ON( NVZ.NVZ_FILIAL     = '" + xFilial("NVZ") + "'" + CRLF
	cQuery +=             " AND NVZ.NVZ_CDESP = NVY.NVY_COD " + CRLF
	cQuery +=             " AND NVZ.NVZ_CESCR  = '" + cEscr +"' "+CRLF
	cQuery +=             " AND NVZ.NVZ_CFATUR = '" + cFatura +"' "+CRLF
	cQuery +=             " AND NVZ.D_E_L_E_T_ = ' ' )" + CRLF
	cQuery +=  " WHERE NVY.NVY_FILIAL = '" + xFilial("NVY") + "'" + CRLF
	cQuery +=    " AND NVY.D_E_L_E_T_ = ' ' " + CRLF

	cQuery += " UNION ALL " + CRLF
	cQuery += " SELECT MIN(NV4.NV4_DTCONC) AS DTINI, MAX(NV4.NV4_DTCONC) AS DTFIM " + CRLF
	cQuery +=   " FROM " +RetSqlName( 'NV4' )+ " NV4 " + CRLF
	cQuery +=   " INNER JOIN " + RetSqlName("NW4") + " NW4 " + CRLF
	cQuery +=         " ON( NW4.NW4_FILIAL     = '" + xFilial("NW4") + "'" + CRLF
	cQuery +=             " AND NW4.NW4_CLTAB  =  NV4.NV4_COD " + CRLF
	cQuery +=             " AND NW4.NW4_CESCR  = '" + cEscr +"' "+CRLF
	cQuery +=             " AND NW4.NW4_CFATUR = '" + cFatura +"' "+CRLF
	cQuery +=             " AND NW4.D_E_L_E_T_ = ' ' )" + CRLF
	cQuery +=  " WHERE NV4.NV4_FILIAL = '" + xFilial("NV4") + "'" + CRLF
	cQuery +=    " AND NV4.D_E_L_E_T_ = ' ' " + CRLF

	aSQL := JurSQL(cQuery, {"DTINI", "DTFIM"})

	If Len(aSQL) > 0
		For nI:= 1 to Len(aSQL)

			If (dDtAux := StoD(aSQL[nI][1])) < dDtIni
				dDtIni := dDtAux
			EndIf

			If (dDtAux := StoD(aSQL[nI][2])) > dDtFim
				dDtFim := dDtAux
			EndIf

		Next nI
		aRet := {dDtIni,dDtFim}
	EndIf

	RestArea( aArea )

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurShowPf(cAliasTb, cTipoLanc, nOperacao, aCampos, cTpDesp)
Informa se o lançamento esta sendo retirado ou adicionado em um caso que possui pré-fatura

@Param  cAliasTb    Alias da tabela
@Param  cTipoLanc   Tipo do lançamento (TS = Time Sheet / DP = Despesa / LT = Lançamento Tabelado)
@Param  nOperacao   Código de operação do modelo (3: Inclusão, 4: Alteração e 5: Exclusão)
@Param  aCampos     Array com as informações:.
[1,1] codigo do cliente do banco
[1,2] codigo do cliente do modelo (alterado)
[2,1] codigo da loja do banco
[2,2] codigo da loja do modelo (alterado)
[3,1] codigo do caso do banco
[3,2] codigo do caso do modelo (alterado)
[4,1] data do lançamento do banco
[4,2] data do lançamento do modelo (alterado)
[5,1] número da pré-fatura do banco
[5,2] número da pré-fatura do modelo (alterado)
@Param  cTpDesp     Código do tipo de despesa

@obs Usar antes do commit do modelo.

@author Ricardo Ferreira Neves
@since 29/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurShowPf(cAliasTb, cTipoLanc, nOperacao, aCampos, cTpDesp, lCobravel)
	Local aArea       := GetArea()
	Local aAreaNX0    := NX0->(GetArea())
	Local nI          := 0
	Local aPreFatIn   := {}
	Local aPreFatOut  := {}
	Local cMsgLanc    := ''
	Local lMesmaPre   := .F.
	Local cTitulo     := ''

	Default cTpDesp   := ''
	Default lCobravel := .T.

	If !Empty(aCampos)
		If lCobravel //Se ele não é cobravel não pode ir pra nenhuma pré-fatura
			//Verifica se o lançamento esta indo para algum caso com pré-fatura
			aPreFatIn := JA202VERPRE(aCampos[1][2], aCampos[2][2], aCampos[3][2], aCampos[4][2], cTipoLanc, cTpDesp)
			For nI := 1 To Len(aPreFatIn)
			If aPreFatIn[nI][2] $ '2|3|D|E'
					NX0->(dbSeek(xFilial('NX0') + aPreFatIn[nI][1]))
					RecLock('NX0',.F.)
					NX0->NX0_SITUAC := '3'
					NX0->NX0_USRALT := JurUsuario(__CUSERID)
					NX0->NX0_DTALT  := date()
					NX0->(MsUnlock())
					NX0->(DbCommit())
					NX0->(DbSkip())
				EndIf
			Next nI
			cMsgLanc += JurLogLanc(aPreFatIn, aCampos[5][2], nOperacao, .T.)
		EndIf

		//Verifica se o lançamento saiu de algum caso com pré-fatura
		If !Empty(aCampos[5][1]) .and. nOperacao != 3
			aPreFatOut := JA202VERPRE(aCampos[1][1], aCampos[2][1], aCampos[3][1], aCampos[4][1], cTipoLanc, cTpDesp)

			lMesmaPre := (Ascan(aPreFatIn, {|x| x[1] == aCampos[5][1]}) != 0) //verifica se o caso de destino esta na mesma pré-fatura
			If !lMesmaPre
				For nI :=1 To Len(aPreFatOut)
					If (aPreFatOut[nI][1] ==  aCampos[5][1]) .And. (aPreFatOut[nI][2] $ '2|3|D|E') //Só altera a pré-fatura que o lançamento saiu.
						NX0->(dbSeek(xFilial('NX0') + aPreFatOut[nI][1]))
						RecLock('NX0',.F.)
						NX0->NX0_SITUAC := '3'
						NX0->NX0_USRALT := JurUsuario(__CUSERID)
						NX0->NX0_DTALT  := date()
						NX0->(MsUnlock())
						NX0->(DbCommit())
						NX0->(DbSkip())
					EndIf
				Next nI

				cMsgLanc += JurLogLanc(aPreFatOut, aCampos[5][1], nOperacao, .T., .T.)
			EndIf
		EndIf

		Do Case
		case cTipoLanc == 'TS'
			cTitulo := STR0095  //"TimeSheet"
		case cTipoLanc == 'DP'
			cTitulo := STR0096 //"Despesas"
		Otherwise
			cTitulo := STR0097 //"Serviço Tabelado"
		EndCase

		If !Empty(cMsgLanc)
			ApMsgInfo(cMsgLanc, cTitulo)
		EndIf

	EndIf

	RestArea( aAreaNX0 )
	RestArea( aArea )

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JMsgVerPre(cTipo)
Rotina para retornar a mesagem de solução para a alteração de lançamento em pré-fatura
considerando as situções e o paramentos do legaldesk; se participante esta sem permissão de
alteração em pré-fatura; e se o usuario logado nao esta associado a um participante.

@Param   cTipo '1' - Mensagem de solução para alteração de lançamento em pré-fatura;
				'2' - Solução para participante esta sem permissão de alteração em pré-fatura;
				'3' - Mensagem de solução para usuario logado sem estar associado a um participante

@Return   cRet  Mensagem de solução

@obs Usada na JA027VERPRE, JA049VERPRE e JA144VERPRE

@author Luciano Pereira dos  Santos
@since 20/07/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JMsgVerPre(cTipo)
Local aSituac := {}
Local cSituac := ''
Local cUltima := ''
Local cPart   := ''
Local cSigla  := ''
Local cRet    := ''
Local nI      := 0

Default cTipo := ''

Do Case
Case cTipo == '1'

	If (SuperGetMV("MV_JFSINC",.F.,'2') == '1')
		aSituac := {'2','3','D','E'}
	Else
		aSituac := {'2','3'}
	EndIf

	For nI := 1 to Len(aSituac)
		If nI == Len(aSituac)
			cUltima := Alltrim(JurSitGet(aSituac[nI]))
		Else
			cSituac += IIf(nI != 1 .and. Len(aSituac) > 2 , ', ', '') + Alltrim(JurSitGet(aSituac[nI]))
		Endif
	Next nI

	cRet   := I18N(STR0135, {cSituac, cUltima}) //"É possivel alterar lançamentos em pré-fatura somente nas situações #1 e #2."

Case cTipo == '2'

	cPart  := JurUsuario(__CUSERID)
	cSigla := JurGetDados("RD0",1,xFilial("RD0")+cPart,"RD0_SIGLA")
	cRet   := I18N(STR0136, {cSigla}) //"No casdatro de participantes, verifique se o participante de sigla '#1' possui permissão para alteração de lançamentos em pré-fatura."

Case cTipo == '3'

	cRet   := I18N(STR0137, {__CUSERID}) //"No casdatro de participantes, verifique se existe algum participante associado ao usuário '#1'."

OtherWise

	cRet  := ""

EndCase

Return cRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JNzoVldTrf(cTipoRF)
Valida se o tipo de relatorio de pre-fatura (NZO) esta ativo

@param	cTipoRF		Tipo de Relatorio de Pre-Fatura

@return lRet   .T. - validacao OK, libera o campo
.F. - validacao falhou, nao libera o campo

@author Mauricio Canalle
@since 03/03/2016

@version 1.0
/*/
//-------------------------------------------------------------------
Function JNzoVldTrf(cTipoRF)
	Local lRet		:= .T.
	Local aArea     := GetArea()

	NZO->( dbSetOrder( 1 ) ) //NZO_FILIAL+NZO_COD
	If NZO->( dbSeek( xFilial('NZO') + cTipoRF, .F. ) )
		If !NZO->NZO_ATIVO == '1'
			JurMsgErro( STR0123 ) //'Este tipo de relatório não pode ser utilizado pois está inativo'
			lRet := .F.
		EndIf
	Else
		JurMsgErro( STR0124 ) //'Tipo de Relatório Não Cadastrado...'
		lRet := .F.
	EndIf

	RestArea(aArea)

Return( lRet )


//-------------------------------------------------------------------
/*/{Protheus.doc} JurRound(nValor, nDecimal, nModo)
Rotina de arredondamento segundo a Norma ABNT 5891:2014

@Param    nValor   Valor a ser arrendondado
@Param    nDecimal Numero de casas decimais. Default := 2
@Param    nModo    Modo de Arredondamento: 1-ABNT; 2-Padrão; 3-Trunca. Default := 1

@Return   nRet Valor arredondado

@author Luciano Pereira dos  Santos
@since 22/04/16
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurRound(nValor, nDecimal, nModo)
	Local nRet     := 0
	Local cValor   := ''
	Local cInteiro := ''
	Local cFracao  := ''
	Local nConserv := 0
	Local nSeguido := 0
	Local nRestant := 0

	Default nDecimal := 2
	Default nModo    := 1

	If nModo == 1

		cValor   := Alltrim(Str(nValor))
		cInteiro := Alltrim(Str(Int(nValor))) //String da parte inteira
		cFracao  := Substr(cValor, At('.', cValor)+1) //String da parte fracionada
		nConserv := Val(substr(cFracao, nDecimal, 1)) //Algarismo a ser conservado
		nSeguido := Val(substr(cFracao, nDecimal+1, 1)) //Algarismo seguinte ao algarismo conservado
		nRestant := Val(substr(cFracao, nDecimal+2)) //Restante dos algarismos da fração

		Do Case
		Case nConserv < 5 //ABNT 5891:2014 2.1
			nRet := Val(cInteiro + '.' + Substr(cFracao,1,nDecimal))
		Case nConserv >= 5 .and. nRestant != 0 //ABNT 5891:2014 2.2
			nRet := Val(cInteiro + '.' + Substr(cFracao,1,nDecimal)) + (1/(10^nDecimal))
		Case Mod(nConserv,2) != 0 .and. nSeguido == 5 .And. nRestant == 0 //ABNT 5891:2014 2.3
			nRet := Val(cInteiro + '.' + Substr(cFracao,1,nDecimal)) + (1/(10^nDecimal))
		Case Mod(nConserv,2) == 0 .and. nSeguido == 5 .And. nRestant == 0 //ABNT 5891:2014 2.4
			nRet := Val(cInteiro + '.' + Substr(cFracao,1,nDecimal))
		OtherWise
			nRet := Round(nValor, nDecimal)
		EndCase

	ElseIf nModo == 2
		nRet := Round(nValor, nDecimal)

	ElseIf nModo == 3
		nRet := NoRound(nValor, nDecimal)

	EndIf

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCotacD(cMoeda, dData)
Verifica e retorna a cotação diária da moeda (CTP) e data passada no 
parâmetro.
Usado no JURA201TestCase.

@Param    cMoeda   Moeda que se deseja saber a cotação
@Param    dData    Data da cotação desejada

@Return   nCotacD   Valor da taxa da moeda no dia informado

@author Cristina Cintra
@since 02/06/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function GetCotacD(cMoeda, dData)
Local aArea    := GetArea()
Local nCotacD  := 0

Default cMoeda := "" 
Default dData  := cToD("")

If !Empty(cMoeda) .And. !Empty(dData)
	DbSelectArea("CTP")
	CTP->(DbSetorder(1))
	If CTP->(DbSeek(xFilial('CTP') + Dtos(dData) + cMoeda)) //CTP_FILIAL+DTOS(CTP_DATA)+CTP_MOEDA
		nCotacD := CTP->CTP_TAXA
	EndIf
EndIf

RestArea( aArea )

Return nCotacD

//-------------------------------------------------------------------
/*/{Protheus.doc} SetCotacD(cMoeda, dData, nValor)
Seta a cotação diária da moeda (CTP) na data e com o valor passados no 
parâmetro.
Usado no JURA201TestCase.

@Param    cMoeda   Moeda que se deseja saber a cotação
@Param    dData    Data da cotação desejada
@Param    nValor   Valor a ser setado para a moeda e data

@Return   lRet     .T. se foi possível o set

@author Cristina Cintra
@since 02/06/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function SetCotacD(cMoeda, dData, nValor)
Local aArea    := GetArea()
Local lRet     := .F.

Default cMoeda := "" 
Default dData  := cToD("")
Default nValor := 0

If !Empty(cMoeda) .And. !Empty(dData)
	DbSelectArea("CTP")
	CTP->(DbSetorder(1))
	If CTP->(DbSeek(xFilial('CTP') + Dtos(dData) + cMoeda))  //CTP_FILIAL+DTOS(CTP_DATA)+CTP_MOEDA
		Reclock('CTP',.F.)
     Else
        Reclock('CTP',.T.)
		CTP->CTP_FILIAL := xFilial('CTP')
		CTP->CTP_DATA   := dData
		CTP->CTP_MOEDA  := cMoeda
	EndIf
	CTP->CTP_TAXA  := nValor
	CTP->CTP_BLOQ  := "2"
	CTP->(MsUnlock())
	CTP->(DbCommit()) 
	lRet := .T.
EndIf

RestArea( aArea )

Return lRet