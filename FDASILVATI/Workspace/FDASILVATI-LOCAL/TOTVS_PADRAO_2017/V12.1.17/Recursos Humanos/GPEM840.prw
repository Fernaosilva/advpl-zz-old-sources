#Include 'Protheus.ch'
#Include 'GPEM800A.CH'

/*/{Protheus.doc}GPEM840
Função principal da Ferramenta de Diagnóstico de Base
@author Gabriel de Souza Almeida
@since 24/04/2017
@version P12
@return Nil
/*/
Function GPEM840()
	Local aArea       := GetArea()
	Local aStruct     := {}
	Local cValidFil   := fValidFil()

	Private lHstMov   := .T.
	Private lProv     := .T.
	Private lCadFun   := .T.
	Private lDiasDir  := .T.
	Private lCadVerb  := .T.
	Private lCompVerb := .T.
	
	Private cAliasSM0 := GetNextAlias()
	Private oTmpTbl   := FWTemporaryTable():New(cAliasSM0)
	Private cMark     := GetMark()
	Private oMsSelect := Nil
	Private cIniLcto  := SuperGetMv("MV_COMPSRD", NIL, "201701")

	If Empty(cIniLcto) .Or. !( Len(cIniLcto) == 6 )
		cIniLcto := "201701"
	EndIf
	
	DbSelectArea("SM0")
	SM0->(DbGoTop())
	
	aAdd(aStruct, { "EMPRESA" ,"C",Len(SM0->M0_CODIGO) ,0} )
	aAdd(aStruct, { "FILIAL"  ,"C",Len(SM0->M0_CODFIL) ,0} )
	aAdd(aStruct, { "MARK"    ,"C",02                  ,0} )
	aAdd(aStruct, { "NOME"    ,"C",20                  ,0} )
	
	oTmpTbl:SetFields(aStruct)
	oTmpTbl:AddIndex("INDEX1", {"EMPRESA", "FILIAL"})
	oTmpTbl:Create()
	
	If (cAliasSM0)->(Eof())
		nRecSM0 := SM0->(Recno())
		
		While SM0->(!Eof())
			If AllTrim(SM0->M0_CODIGO) == cEmpAnt .And. AllTrim( SM0->M0_CODFIL ) $ cValidFil
				RecLock(cAliasSM0,.T.)
				(cAliasSM0)->EMPRESA := SM0->M0_CODIGO
				(cAliasSM0)->FILIAL  := SM0->M0_CODFIL
				(cAliasSM0)->NOME    := SM0->M0_FILIAL
				(cAliasSM0)->MARK    := cMark
				(cAliasSM0)->(MsUnLock())
			EndIf
			
			SM0->(DbSkip())
		EndDo
	EndIf

	//Painel 1 - Tela inicial do Wizard
	//"Ferramenta de Diagnóstico de Inconsistências de Base"
	//"Validação de inconsistências na base"
	//"Ferramenta de Diagnóstico de Inconsistências"
	//"Essa ferramenta validará algumas inconsistências existentes na base, afim de auxiliar no dignóstico de possíveis erros."
	oWizard := APWizard():New( STR0001, STR0004, STR0002, STR0003, {||.T.}, {||.T.}, .F., Nil, {|| .T.}, Nil, {00,00,450,600} )
	
	//Painel 2 - Seleção das opções de verificação
	oWizard:NewPanel( STR0005               ,; //"Itens a Validar"
						STR0006               ,; //"Selecione o(s) iten(s) que deseja validar"
						{||.T.}               ,; //<bBack>
						{||.T.}               ,; //<bNext>
						{||.F.}               ,; //<bFinish>
						.T.                   ,; //<.lPanel.>
						{|| fGetOpcoes()}   )    //<bExecute>
						
	//Painel 3 - Seleção de Filiais
	oWizard:NewPanel(	STR0060         ,; //"Seleção de Filiais"
						STR0061        ,; //"Selecione as filiais cujos dados serão validados"
						{||.T.}        ,; //<bBack>
						{||.T.}        ,; //<bNext>
						{||.F.}        ,; //<bFinish>
						.T.            ,; //<.lPanel.>
						{|| GetFils() } ) //<bExecute>
						
	
	//Painel 4 - Acompanhamento do Processo
	oWizard:NewPanel(	STR0007                 ,; //"Realizando validação na base"
						STR0008                 ,; //"Aguarde o Final do Processamento"
						{||.F.}                 ,; //<bBack>
						{||.F.}                 ,; //<bNext>
						{||.T.}                 ,; //<bFinish>
						.T.                     ,; //<.lPanel.>
						{| lEnd| fChamaVld(@lEnd)})//<bExecute>
	
	
	oWizard:Activate( .T.,{||.T.},{||.T.},	{||.T.})
	
	If oTmpTbl <> Nil
		oTmpTbl:Delete()
		oTmpTbl := Nil
	EndIf

	RestArea(aArea)
Return

/*/{Protheus.doc}fGetOpcoes
Define as opções de validação da ferramenta
@author Gabriel de Souza Almeida
@since 24/04/2017
@version P12
@return Nil
/*/
Static Function fGetOpcoes()

	Local aRetcoords := {}
	Local oPanel     := oWizard:oMPanel[oWizard:nPanel]
	Local lSel       := .T.
	
	Private oChkTeste
	Private oCheck2
	Private oCheck3
	
	aRetcoords := RetCoords(2,8,150,20,2,,,,{0,0,oPanel:oWnd:nTop*0.92,oPanel:oWnd:nLeft*0.88})
	
	//Marca os itens de validação
	TcheckBox():New(aRetcoords[01][1], aRetcoords[01][2], STR0009,{|| lHstMov   },oPanel, 300,10,,{|| lHstMov:=!lHstMov     },,,,,,.T.,,,) //"Movimentos"
	TcheckBox():New(aRetcoords[02][1], aRetcoords[02][2], STR0010,{|| lProv     },oPanel, 300,10,,{|| lProv:=!lProv         },,,,,,.T.,,,) //"Provisão"
	TcheckBox():New(aRetcoords[03][1], aRetcoords[03][2], STR0011,{|| lCadFun   },oPanel, 300,10,,{|| lCadFun:=!lCadFun     },,,,,,.T.,,,) //"Cadastro de Funcionários"
	TcheckBox():New(aRetcoords[04][1], aRetcoords[04][2], STR0013,{|| lDiasDir  },oPanel, 300,10,,{|| lDiasDir:=!lDiasDir   },,,,,,.T.,,,) //"Dias de Direito"
	TcheckBox():New(aRetcoords[05][1], aRetcoords[05][2], STR0016,{|| lCadVerb  },oPanel, 300,10,,{|| lCadVerb:=!lCadVerb   },,,,,,.T.,,,) //"Cadastro de Verbas"
	TcheckBox():New(aRetcoords[06][1], aRetcoords[06][2], STR0014,{|| lCompVerb },oPanel, 300,10,,{|| lCompVerb:=!lCompVerb },,,,,,.T.,,,) //"Comparação das incidências das verbas"
	
	TcheckBox():New(aRetcoords[10][1], aRetcoords[12][2], STR0015,{|| lSel      },oPanel, 300,10,,{|| fInverte(lSel)        },,,,,,.T.,,,) //"Inverter Seleção"

Return

/*/{Protheus.doc}fInverte
Inverte todas as seleções
@author Gabriel de Souza Almeida
@since 24/04/2017
@version P12
@return Lógico, lRet
/*/
Static Function fInverte(lRet)

	lHstMov   := !lHstMov
	lProv     := !lProv
	lCadFun   := !lCadFun
	lDiasDir  := !lDiasDir
	lCadVerb  := !lCadVerb
	lCompVerb := !lCompVerb
	
	oWizard:RefreshButtons()

Return !lRet

/*/{Protheus.doc}fChamaVld
Chama a função de execução principal
@author Gabriel de Souza Almeida
@since 24/04/2017
@version P12
@return Nil
/*/
Static Function fChamaVld(lEnd)
	
	Private oProcess
	
	// Executa o processamento dos arquivos
	oProcess:=	MsNewProcess():New( {|lEnd| fExecVld(oProcess) } , STR0036 , STR0036 )     //"Efetuando validação de base..."
	oProcess:Activate()

Return

/*/{Protheus.doc}fExecVld
Executa a validação da base de acordo com as opções selecionadas
@author Gabriel de Souza Almeida
@since 24/04/2017
@version P12
@return Nil
/*/
Static Function fExecVld()  

	Local aTitleFil := {}
	Local aLogFil   := {}
	Local nX        := 0
	Local nY        := 0
	Local aFil      := fGetFil()
	Local lSRVComp  := Empty(xFilial("SRV"))
	
	Private aCodFol := {}
	Private nP      := 0
	
	oProcess:SetRegua1(Len(aFil))
	
	For nX := 1 To Len(aFil)
		If Empty(aFil[nX])
			Loop
		EndIf
		
		oProcess:IncRegua1(aFil[nX]) //"Empresa: + Filial: "

		aAdd(aLogFil,STR0017 + aFil[nX]) //"Inconsistências da filial: "
		aAdd(aLogFil,"")
		nY++
		
		If lHstMov
			nP := 0
			oProcess:IncRegua2(STR0009) //"Movimentos"
			aAdd(aLogFil,Space(3) + STR0009) //"Movimentos"
			aAdd(aLogFil,"")
			fVldIDSRD(@aLogFil,aFil[nX]) //Valida o ID 0318 na SRD e SRC
			fVldHstSRV(@aLogFil,aFil[nX]) //Valida os tipos de verba
			
			If nP == 0
				aAdd(aLogFil,Space(6) + STR0035) //"Não existem inconsistências na filial"
				aAdd(aLogFil,"")
			EndIf
			aAdd(aLogFil,"")
		EndIf
		
		If lProv
			nP := 0
			oProcess:IncRegua2(STR0010) //"Provisão"
			aAdd(aLogFil,Space(3) + STR0010) //"Provisão"
			aAdd(aLogFil,"")
			fVldProv(@aLogFil,aFil[nX]) //Valida provisão calculada
			
			If nP == 0
				aAdd(aLogFil,Space(6) + STR0035) //"Não existem inconsistências na filial"
				aAdd(aLogFil,"")
			EndIf
			aAdd(aLogFil,"")
		EndIf
		
		If lCadFun
			nP := 0
			oProcess:IncRegua2(STR0011) //"Cadastro de Funcionários"
			aAdd(aLogFil,Space(3) + STR0011) //"Cadastro de Funcionários"
			aAdd(aLogFil,"")
			fVldFunDem(@aLogFil,aFil[nX]) //Valida funcionários demitidos
			fVldFunSR7(@aLogFil,aFil[nX]) //Valida Histórico Salarial
			fVldFunSRE(@aLogFil,aFil[nX]) //Valida dados do cadastro com a última transferência
			
			If nP == 0
				aAdd(aLogFil,Space(6) + STR0035) //"Não existem inconsistências na filial"
				aAdd(aLogFil,"")
			EndIf
			aAdd(aLogFil,"")
		EndIf
		
		If lDiasDir
			nP := 0
			oProcess:IncRegua2(STR0013) //"Dias de Direito"
			aAdd(aLogFil,Space(3) + STR0013) //"Dias de Direito"
			aAdd(aLogFil,"")
			fVldDiaDir(@aLogFil,aFil[nX]) //Valida os dias de direito do funcionário
			
			If nP == 0
				aAdd(aLogFil,Space(6) + STR0035) //"Não existem inconsistências na filial"
				aAdd(aLogFil,"")
			EndIf
			aAdd(aLogFil,"")
		EndIf
		
		If !lSRVComp
			If lCadVerb
				nP := 0
				oProcess:IncRegua2(STR0016) //"Cadastro de Verbas"
				aAdd(aLogFil,Space(3) + STR0016) //"Cadastro de Verbas"
				aAdd(aLogFil,"")
				fp_CodFol( @aCodFol , xFilial("SRV",aFil[nX]), .F., .F. )
				fVldPdMS(@aLogFil,aFil[nX]) //Valida referência de férias em verbas do mês seguinte
				fVldPdIR(@aLogFil,aFil[nX]) //Valida configuração das verbas de IR pra DIRF
				fVldPdMMS(@aLogFil,aFil[nX]) //Valida configuração das verbas mês e mês seguinte
				
				If nP == 0
					aAdd(aLogFil,Space(6) + STR0035) //"Não existem inconsistências na filial"
					aAdd(aLogFil,"")
				EndIf
				aAdd(aLogFil,"")
			EndIf
			
			If lCompVerb
				nP := 0
				oProcess:IncRegua2(STR0014) //"Comparação das incidências das verbas"
				aAdd(aLogFil,Space(3) + STR0014) //"Comparação das incidências das verbas"
				aAdd(aLogFil,Space(3) + STR0062) //"Observação: As divergências apresentadas são apenas uma sugestão para configuração de verbas, já que essa é de inteira responsabilidade do cliente."
				aAdd(aLogFil,"")
				fCompPd(@aLogFil,aFil[nX]) //Valida configuração das verbas mês e mês seguinte
				
				If nP == 0
					aAdd(aLogFil,Space(6) + STR0035) //"Não existem inconsistências na filial"
					aAdd(aLogFil,"")
				EndIf
				aAdd(aLogFil,"")
			EndIf
		Else
			If nP == 0 .And. ( lCadVerb .Or. lCompVerb )
				aAdd(aLogFil,Space(6) + STR0035) //"Não existem inconsistências na filial"
				aAdd(aLogFil,"")
			EndIf
			aAdd(aLogFil,"")
		EndIf
		
		aAdd(aLogFil,"")
		aAdd(aLogFil,"")
	Next nX
	
	aAdd(aLogFil,STR0055) //"Inconsistências gerais: "
	aAdd(aLogFil,"")
	
	If lHstMov
		nP := 0
		aAdd(aLogFil,Space(3) + STR0009) //"Movimentos"
		aAdd(aLogFil,"")
		fVldMovVaz(@aLogFil) //Valida Dados em branco nos movimentos
		
		If nP == 0
			aAdd(aLogFil,Space(6) + STR0056) //"Não existem inconsistências"
			aAdd(aLogFil,"")
		EndIf
		aAdd(aLogFil,"")
	EndIf
	
	If lSRVComp
		If lCadVerb
			nP := 0
			oProcess:IncRegua2(STR0016) //"Cadastro de Verbas"
			aAdd(aLogFil,Space(3) + STR0016) //"Cadastro de Verbas"
			aAdd(aLogFil,"")
			fp_CodFol( @aCodFol , xFilial("SRV"), .F., .F. )
			fVldPdMS(@aLogFil) //Valida referência de férias em verbas do mês seguinte
			fVldPdIR(@aLogFil) //Valida configuração das verbas de IR pra DIRF
			fVldPdMMS(@aLogFil) //Valida configuração das verbas mês e mês seguinte
			
			If nP == 0
				aAdd(aLogFil,Space(6) + STR0056) //"Não existem inconsistências"
				aAdd(aLogFil,"")
			EndIf
			aAdd(aLogFil,"")
		EndIf
	
		If lCompVerb
			nP := 0
			oProcess:IncRegua2(STR0014) //"Comparação das incidências das verbas"
			aAdd(aLogFil,Space(3) + STR0014) //"Comparação das incidências das verbas"
			aAdd(aLogFil,Space(3) + STR0062) //"Observação: As divergências apresentadas são apenas uma sugestão para configuração de verbas, já que essa é de inteira responsabilidade do cliente."
			aAdd(aLogFil,"")
			fCompPd(@aLogFil) //Compara as verbas com cadastro padrão
			
			If nP == 0
				aAdd(aLogFil,Space(6) + STR0056) //"Não existem inconsistências"
				aAdd(aLogFil,"")
			EndIf
			aAdd(aLogFil,"")
		EndIf
	EndIf

	MsAguarde( { || fMakeLog( {aLogFil},{} , FunName() , NIL , FunName() , STR0018,,,,.F. ) } ,  STR0018 ) // "Log de Inconsistências de base"
	
Return

/*/{Protheus.doc} fVldPdMS
Verifica se existem verbas de férias mês seguinte que estão com campo RV_REFFER com "não"
@author Gabriel de Souza Almeida
@since 24/04/2017
@version 1.0
@return Nil
/*/
Static Function fVldPdMS(aLogItens,cFil)
	Local cAliasQry := GetNextAlias()
	
	Default aLogItens := {}
	Default cFil      := Space(FWGETTAMFILIAL)
	
	BeginSql Alias cAliasQry
		SELECT SRV1.RV_COD AS COD1, SRV1.RV_DESC AS DESC1, SRV2.RV_COD AS COD2, SRV2.RV_DESC AS DESC2 
		FROM %table:SRV% SRV1
		INNER JOIN %table:SRV% SRV2 
		ON SRV1.RV_FILIAL = SRV2.RV_FILIAL AND SRV2.RV_COD = SRV1.RV_CODMSEG
		WHERE SRV1.RV_CODMSEG <> '' AND SRV2.RV_REFFER = 'S' AND SRV1.RV_REFFER <> 'S' AND SRV1.%NotDel% AND SRV2.%NotDel% AND SRV1.RV_FILIAL = %Exp:xFilial("SRV",cFil)%
		ORDER BY SRV1.RV_COD
	EndSql
	
	If (cAliasQry)->( !Eof() )
		nP++
		Do While (cAliasQry)->( !Eof() )
			aAdd(aLogItens,Space(6) + STR0019) //"As seguintes verbas estão configuradas como 'Verba de Mês Seguinte' de verbas de férias porém a sua referência para férias (RV_REFFER) está como 'Não'"
			aAdd(aLogItens,"")
			aAdd(aLogItens,Space(9) + Padr(STR0020,TAMSX3("RV_COD")[1]+3+TAMSX3("RV_DESC")[1]+3) + Padr(STR0021,TAMSX3("RV_COD")[1]+3+TAMSX3("RV_DESC")[1]+3)) //"Verba Mês Seguinte" + "Verba Mês" 
			aAdd(aLogItens,Space(9) + (cAliasQry)->(COD1 + " - " + DESC1 + Space(3) + COD2 + Space(3) + DESC2 ))
			
			(cAliasQry)->( DbSkip() )
		EndDo
		aAdd(aLogItens,"")
	EndIf
	
	(cAliasQry)->(DbCloseArea())
Return

/*/{Protheus.doc} fVldPdIR
Verifica se existem verbas com incidência para IR, mas sem configuração para DIRF
@author Gabriel de Souza Almeida
@since 24/04/2017
@version 1.0
@return Nil
/*/
Static Function fVldPdIR(aLogItens,cFil)
	Local cWhere    := "%"
	Local cAliasTmp := GetNextAlias()
	
	Default cFil    := Space(FWGETTAMFILIAL)
	
	cWhere += " SRV.RV_IR = 'S' "
	cWhere += " AND SRV.RV_DIRF IN ('N','I1','I','', ' ') "
	cWhere += " AND SRV.RV_FILIAL = '" + xFilial("SRV",cFil) + "' "
	cWhere += "%"

	BeginSQL Alias cAliasTmp
		SELECT RV_COD, RV_DESC, RV_IR, RV_DIRF
		FROM
		%Table:SRV% SRV
		WHERE %Exp:cWhere% AND
			SRV.%NotDel%
		ORDER BY RV_FILIAL, RV_COD
	EndSQL
	
	If !(cAliasTmp)->(Eof())
		nP++
		aAdd(aLogItens,Space(6) + STR0022 ) //"Verbas com incidência de IR mas sem configuração para DIRF."
		aAdd(aLogItens,"")
		While (cAliasTmp)->(!Eof())
			aAdd( aLogItens,Space(9) + PadR((cAliasTmp)->RV_COD,6) + PadR((cAliasTmp)->RV_DESC,21))
			(cAliasTmp)->(DbSkip())
		EndDo
		aAdd(aLogItens,"")
	EndIf
	
	(cAliasTmp)->(DbCloseArea())
Return

/*/{Protheus.doc} fVldPdMMS
Verifica se a configuração das verbas de férias mês e mês seguinte está de acordo com o "padrão"
@author Gabriel de Souza Almeida
@since 25/04/2017
@version 1.0
@return Nil
/*/
Static Function fVldPdMMS(aLogItens,cFil)
	Local cAliasQry := GetNextAlias()
	Local aPadIds   := {}
	Local nX        := 0
	Local nY        := 0
	Local aLogTemp  := {}
	Local cVerba    := ""
		
	Default aLogItens := {}
	Default cFil      := Space(FWGETTAMFILIAL)
	
	aAdd(aPadIds, {"0015","0106"}) //BASE IRRF
	aAdd(aPadIds, {"0043","0044"}) //ARREDONDAMENTO
	aAdd(aPadIds, {"0045","0046"}) //INSUFICIENCIA SALDO
	aAdd(aPadIds, {"0066","0107"}) //IRRF
	aAdd(aPadIds, {"0073","0072"}) //FERIAS
	aAdd(aPadIds, {"0076","0075"}) //MED. FERIAS VALOR
	aAdd(aPadIds, {"0078","0077"}) //1/3 SOBRE FERIAS
	aAdd(aPadIds, {"0081","0080"}) //D.S.R. MEDIA FERIAS
	aAdd(aPadIds, {"0083","0082"}) //MEDIA FERIAS HORAS
	aAdd(aPadIds, {"0085","0084"}) //OUTROS ADIC. FERIAS
	aAdd(aPadIds, {"0089","0088"}) //DIF. DE FERIAS
	aAdd(aPadIds, {"0091","0090"}) //DIFERENCA 1/3 FERIAS
	aAdd(aPadIds, {"0093","0092"}) //DIF. DSR DE FERIAS
	aAdd(aPadIds, {"0097","0096"}) //DIF. MEDIA HORAS FER
	aAdd(aPadIds, {"0099","0098"}) //DIF.OUT.ADIC.FERIAS
	aAdd(aPadIds, {"0162","0161"}) //DIF.CONV.COL.FER.
	aAdd(aPadIds, {"0205","0074"}) //ABONO PECUNIARIO
	aAdd(aPadIds, {"0206","0079"}) //1/3 SOBRE AB. PEC.
	aAdd(aPadIds, {"0207","0094"}) //DIF. ABONO PERCUNIAR
	aAdd(aPadIds, {"0208","0095"}) //DIF. 1/3 ABONO PECUN
	aAdd(aPadIds, {"0232","0065"}) //INSS FERIAS
	aAdd(aPadIds, {"0344","0343"}) //MED FER COM MES
	aAdd(aPadIds, {"0346","0345"}) //MEDIA FER TAREFEIRO
	aAdd(aPadIds, {"0633","0622"}) //MED. HOR. SOBRE ABONO
	aAdd(aPadIds, {"0634","0623"}) //MED. VAL. SOBRE ABONO
	aAdd(aPadIds, {"0637","0636"}) //MEDIA FER PROF
	aAdd(aPadIds, {"1297","1296"}) //ATS FERIAS MES
	aAdd(aPadIds, {"1299","1298"}) //ATS FERIAS MES S/VER
	aAdd(aPadIds, {"1301","1300"}) //PERICUL. FERIAS MES
	aAdd(aPadIds, {"1303","1302"}) //PERIC. FER. MES S/VE
	aAdd(aPadIds, {"1305","1304"}) //INSALUBRIDADE FERIAS
	aAdd(aPadIds, {"1307","1306"}) //INSAL. FER. MES. S/V
	aAdd(aPadIds, {"1309","1308"}) //ADIC. CRG. CONF. FER
	aAdd(aPadIds, {"1311","1310"}) //ADIC. TRANS. FER.MES
	aAdd(aPadIds, {"1313","1312"}) //ATS ABONO MES
	aAdd(aPadIds, {"1315","1314"}) //ATS ABONO MES S/ VER
	aAdd(aPadIds, {"1317","1316"}) //PERICULOSIDADE ABONO
	aAdd(aPadIds, {"1319","1318"}) //PERICULOSIDADE ABONO S/ VERBAS
	aAdd(aPadIds, {"1321","1320"}) //INSALUBRIDADE ABONO
	aAdd(aPadIds, {"1323","1322"}) //INSALUBRIDADE ABONO S/ VERBAS
	aAdd(aPadIds, {"1325","1324"}) //ADIC. CARGO CONFIANC
	aAdd(aPadIds, {"1327","1326"}) //ADIC. TRANSFERENCIA
	aAdd(aPadIds, {"1331","1330"}) //DSR SOBRE MEDIAS ABONO
	
	cWhere := " RV_CODFOL IN ("
	
	For nX := 1 To Len(aPadIds)
		cWhere += "'" + aPadIds[nX,1] + "',"
	Next nX
	
	cWhere += "'xxxx') "
	
	cWhere := "%" + cWhere + "%"
	
	BeginSQL Alias cAliasQry
		SELECT
			RV_CODFOL, RV_COD, RV_DESC, RV_CODMSEG
		FROM
			%Table:SRV% SRV
		WHERE
			%Exp:cWhere% AND SRV.%NotDel%
		ORDER BY 1
	EndSQL
	
	For nX := 1 To Len(aPadIds)
		If (cAliasQry)->( !Eof() )
			If (cAliasQry)->RV_CODFOL == aPadIds[nX,1]
				cVerba := aCodFol[Val(aPadIds[nX,2]),1]
				If (cAliasQry)->RV_CODMSEG <> cVerba
					aAdd(aLogTemp,Space(9) + (cAliasQry)->(RV_COD + " - " + RV_DESC + Space(3) + STR0033 + cVerba + STR0034 + aPadIds[nX,2] )) //"No campo RV_CODMSEG (Verba mês seguinte) deveria estar a verba X que possui o ID Y"
					nY++
				EndIf
				(cAliasQry)->( DbSkip() )
			Else
				Loop
			EndIf
		EndIf
	Next nX
	
	If nY > 0
		nP++
	
		aAdd(aLogItens,Space(6) + STR0023) //"As verbas a seguir não estão configuradas de acordo com o padrão sugerido para verbas mês e mês seguinte: "
		aAdd(aLogItens,"")
		aAdd(aLogItens,Space(9) + Padr(STR0020,TAMSX3("RV_COD")[1]+3+TAMSX3("RV_DESC")[1]+3) + STR0037) //"Verba Mês Seguinte" + "Inconsistência"
		
		For nX := 1 To Len(aLogTemp)
			aAdd(aLogItens,aLogTemp[nX])
		Next nX
		aAdd(aLogItens,"")
	EndIf
	
	(cAliasQry)->(DbCloseArea())
Return

/*/{Protheus.doc} fVldFunDem
Verifica se existem funcionários com a situação "D" e sem data de demissão ou com o campo RESCRAI em branco
@author Gabriel de Souza Almeida
@since 25/04/2017
@version 1.0
@return Nil
/*/
Static Function fVldFunDem(aLogItens,cFil)
	Local cAliasTmp  := GetNextAlias()
	Local cAliasTmp2 := GetNextAlias()

	BeginSQL Alias cAliasTmp
		SELECT RA_FILIAL, RA_MAT, RA_NOME, RA_SITFOLH, RA_DEMISSA, RA_RESCRAI
		FROM
			%Table:SRA% SRA
		WHERE
			SRA.%NotDel% AND RA_SITFOLH = 'D' AND RA_DEMISSA = '' AND RA_FILIAL = %Exp:cFil%
		ORDER BY 1
	EndSQL
	
	If !(cAliasTmp)->(Eof())
		nP++
		aAdd( aLogItens,Space(6) + STR0032 ) //"Os funcionários a seguir estão com a situação 'D' (Demitidos) no cadastro de funcionários, porém estão com a data de demissão em branco: "
		aAdd( aLogItens,"")
		aAdd( aLogItens,Space(9) + STR0028 + Space(3) + STR0029) //"Matrícula + Nome"
		While (cAliasTmp)->(!Eof())
			aAdd( aLogItens,Space(9) + PadR((cAliasTmp)->RA_MAT,12) + PadR((cAliasTmp)->RA_NOME,30))
			(cAliasTmp)->(DbSkip())
		EndDo
	EndIf
	
	(cAliasTmp)->(DbCloseArea())
	
	BeginSQL Alias cAliasTmp2
		SELECT RA_FILIAL, RA_MAT, RA_NOME, RA_SITFOLH, RA_DEMISSA, RA_RESCRAI
		FROM
			%Table:SRA% SRA
		WHERE
			SRA.%NotDel% AND RA_SITFOLH = 'D' AND RA_RESCRAI = '' AND RA_FILIAL = %Exp:cFil%
		ORDER BY 1
	EndSQL
	
	If !(cAliasTmp2)->(Eof())
		nP++
		aAdd( aLogItens,"")
		aAdd( aLogItens,Space(6) + STR0031 ) //"Os funcionários a seguir estão com a situação 'D' (Demitidos) no cadastro de funcionários, porém estão com o campo RA_RESCRAI em branco: "
		aAdd( aLogItens,"")
		aAdd( aLogItens,Space(9) + STR0028 + Space(3) + STR0029) //"Matrícula + Nome"
		While (cAliasTmp2)->(!Eof())
			aAdd( aLogItens,Space(9) + PadR((cAliasTmp2)->RA_MAT,12) + PadR((cAliasTmp2)->RA_NOME,30))
			(cAliasTmp2)->(DbSkip())
		EndDo
		aAdd(aLogItens,"")
	EndIf
	
	(cAliasTmp2)->(DbCloseArea())
Return

/*/{Protheus.doc} fVldFunSR7
Verifica se existem funcionários com o salário diferente do último registro da SR7
@author Gabriel de Souza Almeida
@since 25/04/2017
@version 1.0
@return Nil
/*/
Static Function fVldFunSR7(aLogItens,cFil)
	Local cAliasTmp  := GetNextAlias()

	BeginSQL Alias cAliasTmp
		SELECT
			RA_FILIAL, RA_MAT, RA_NOME, RA_SITFOLH, RA_SALARIO, R3_VALOR, R7_DATA, R3_DATA, R3_TIPO, R7_TIPO
		FROM
			%Table:SRA% SRA
			JOIN %Table:SR7% SR7 ON R7_MAT = RA_MAT AND R7_FILIAL = RA_FILIAL
			JOIN %Table:SR3% SR3 ON R3_MAT = RA_MAT AND R3_FILIAL = RA_FILIAL AND R7_TIPO = R3_TIPO AND R7_DATA = R3_DATA
			JOIN
				(SELECT R7_FILIAL AS FILIAL, R7_MAT AS MAT, MAX(R7_DATA) AS DATA
				 FROM
					%Table:SR7% SR7
					JOIN %Table:SR3% SR3 ON R7_FILIAL = R3_FILIAL AND R3_MAT = R7_MAT AND R3_DATA = R7_DATA AND R3_TIPO = R7_TIPO
				 WHERE
					 SR3.%NotDel% AND SR7.%NotDel%
				 GROUP BY R7_FILIAL, R7_MAT) TMP ON TMP.FILIAL = RA_FILIAL AND TMP.MAT = R7_MAT AND TMP.DATA = R7_DATA
		WHERE
			SR3.R3_VALOR <> RA_SALARIO
			AND SRA.RA_FILIAL = %Exp:cFil%
			AND SR3.%NotDel%
			AND SRA.%NotDel%
			AND SR7.%NotDel%
		ORDER BY 1,2
	EndSQL
	
	If !(cAliasTmp)->(Eof())
		nP++
		aAdd( aLogItens,Space(6) + STR0030 ) //"Os funcionários a seguir estão com o salário da SRA diferente do salário do último registro do histórico salarial: "
		aAdd( aLogItens,"")
		aAdd( aLogItens,Space(9) + STR0028 + Space(3) + STR0029) //"Matrícula + Nome"
		While (cAliasTmp)->(!Eof())
			aAdd( aLogItens,Space(9) + PadR((cAliasTmp)->RA_MAT,12) + PadR((cAliasTmp)->RA_NOME,30))
			(cAliasTmp)->(DbSkip())
		EndDo
		aAdd(aLogItens,"")
	EndIf
	
	(cAliasTmp)->(DbCloseArea())
Return

/*/{Protheus.doc} fVldFunSRE
Verifica se os dados da SRA estão de acordo com a última transferência do funcionário
@author Gabriel de Souza Almeida
@since 26/04/2017
@version 1.0
@return Nil
/*/
Static Function fVldFunSRE(aLogItens,cFil)
	Local aTransf    := {}
	Local nUltPos    := 0
	Local lFil       := .F.
	Local lMat       := .F.
	Local lCC        := .F.
	Local lProc      := .F.
	Local lDpto      := .F.
	Local lPosto     := .F.
	Local lItem      := .F.
	Local lClasse    := .F.
	Local lInconsist := .F.

	DbSelectArea("SRA")
	DbSetOrder(1)
	
	If SRA->( DbSeek(cFil) )
		While !Eof() .And. SRA->RA_FILIAL == cFil
			fTransf(@aTransf)
			
			If ( nUltPos := Len(aTransf) ) > 0
				lFil       := AllTrim(aTransf[nUltPos,10]) <> AllTrim(SRA->RA_FILIAL)
				lMat       := AllTrim(aTransf[nUltPos,11]) <> AllTrim(SRA->RA_MAT)
				lCC        := AllTrim(aTransf[nUltPos,06]) <> AllTrim(SRA->RA_CC)
				lProc      := AllTrim(aTransf[nUltPos,15]) <> AllTrim(SRA->RA_PROCES)
				lDpto      := AllTrim(aTransf[nUltPos,17]) <> AllTrim(SRA->RA_DEPTO)
				lPosto     := AllTrim(aTransf[nUltPos,19]) <> AllTrim(SRA->RA_POSTO)
				lItem      := AllTrim(aTransf[nUltPos,21]) <> AllTrim(SRA->RA_ITEM)
				lClasse    := AllTrim(aTransf[nUltPos,23]) <> AllTrim(SRA->RA_CLVL)
				lInconsist := lFil .Or. lMat .Or. lCC .Or. lProc .Or. lDpto .Or. lPosto .Or. lItem .Or. lClasse
				
				If lInconsist
					aAdd( aLogItens,Space(6) + STR0026 + AllTrim(SRA->RA_MAT) + " - " + AllTrim(SRA->RA_NOME) + STR0027 ) //"O funcionário X possui divergência(s) em seu cadastro de acordo com a última transferência realizada: "
				EndIf
				
				If lFil
					aAdd( aLogItens,Space(9) + STR0024 +  "RA_FILIAL" + STR0025) //"Campo RA_FILIAL não está de acordo com a última transferência"
				EndIf
				
				If lMat
					aAdd( aLogItens,Space(9) + STR0024 + "RA_MAT" + STR0025) //"Campo RA_MAT não está de acordo com a última transferência"
				EndIf
				
				If lCC
					aAdd( aLogItens,Space(9) + STR0024 + "RA_CC" + STR0025) //"Campo RA_CC não está de acordo com a última transferência"
				EndIf
				
				If lProc
					aAdd( aLogItens,Space(9) + STR0024 + "RA_PROCES" + STR0025) //"Campo RA_PROCES não está de acordo com a última transferência"
				EndIf
				
				If lDpto
					aAdd( aLogItens,Space(9) + STR0024 + "RA_DEPTO" + STR0025) //"Campo RA_DEPTO não está de acordo com a última transferência"
				EndIf
				
				If lPosto
					aAdd( aLogItens,Space(9) + STR0024 + "RA_POSTO" + STR0025) //"Campo RA_POSTO não está de acordo com a última transferência"
				EndIf
				
				If lItem
					aAdd( aLogItens,Space(9) + STR0024 + "RA_ITEM" + STR0025) //"Campo RA_ITEM não está de acordo com a última transferência"
				EndIf
				
				If lClasse
					aAdd( aLogItens,Space(9) + STR0024 +  "RA_CLVL" + STR0025) //"Campo RA_CLVL não está de acordo com a última transferência"
				EndIf
				
				If lInconsist
					nP++
					aAdd( aLogItens,"")
				EndIf
			EndIf
			
			SRA->( DbSkip() )
			aTransf := {}
		EndDo
	EndIf
	
	SRA->( DbCloseArea() )
Return

/*/{Protheus.doc} fVldProv
Verifica se existem meses anteriores ao da folha em aberto, sem provisão calculada
@author Gabriel de Souza Almeida
@since 26/04/2017
@version 1.0
@return Nil
/*/
Static Function fVldProv(aLogItens,cFil)
	Local cPer     := ""
	Local cSem     := ""
	Local cProc    := ""
	Local cRot     := fGetCalcRot('1')
	Local aProcPer := {}
	Local nPosProc := 0
	Local dDataCal := SToD("")
	Local nX       := 0
	Local aLogTemp := {}
	
	DbSelectArea("RCJ")
	DbSetOrder(1) //Filial + Processo
	
	If 	RCJ->( DbSeek( xFilial("RCJ",cFil) ) )
		While !RCJ->( Eof() ) .And. RCJ->RCJ_FILIAL == xFilial("RCJ", cFil)
			If fGetLastPer( @cPer, @cSem, RCJ->RCJ_CODIGO, cRot,,,, xFilial("RCH",cFil) ) .Or. fGetLastPer( @cPer, @cSem, RCJ->RCJ_CODIGO, fGetCalcRot('9'),,,, xFilial("RCH",cFil) )
				aAdd( aProcPer,{RCJ->RCJ_CODIGO,cPer})
			EndIf
			RCJ->( DbSkip() )
		EndDo
	EndIf
	
	RCJ->( DbCloseArea() )
	
	DbSelectArea("SRA")
	DbSetOrder(1)
	
	If SRA->( DbSeek(cFil) )
		DbSelectArea("SRT")
		SRT->( DbSetOrder(5) ) //Filial + Mat + DataCal
		
		While !SRA->( Eof() ) .And. SRA->RA_FILIAL == cFil
			If ( nPosProc := aScan(aProcPer, {|X| X[1] == SRA->RA_PROCES }) ) > 0
				cPer     := aProcPer[nPosProc,2]
				dDataCal := SToD(cPer + "01") - 1
				For nX := 1 To 3
					If !SRT->( DbSeek( cFil + SRA->RA_MAT + DToS(dDataCal) ) )
						aAdd( aLogTemp,Space(9) + PadR(SRA->RA_MAT,12) + PadR(SRA->RA_NOME,30))
						Exit
					EndIf
					
					dDataCal := dDataCal - f_UltDia(dDataCal)
				Next nX
			EndIf
			SRA->( DbSkip() )
		EndDo
		
		SRT->( DbCloseArea() )
		
		If Len(aLogTemp) > 0
			nP++
			aAdd( aLogItens,Space(6) + STR0038 ) //"Os funcionários a seguir não possuem cálculo de provisão em pelo menos um dos últimos três meses: "
			aAdd( aLogItens,"")
			aAdd( aLogItens,Space(9) + STR0028 + Space(3) + STR0029) //"Matrícula + Nome"
			
			For nX := 1 To Len(aLogTemp)
				aAdd(aLogItens,aLogTemp[nX])
			Next nX
			aAdd( aLogItens,"")
		EndIf
	EndIf
	
	SRA->( DbCloseArea() )

Return

/*/{Protheus.doc} fVldDiaDir
Verifica se os dias de direito do funcionário estão de acordo com os registros de férias
@author Gabriel de Souza Almeida
@since 26/04/2017
@version 1.0
@return Nil
/*/
Static Function fVldDiaDir(aLogItens,cFil)
	Local cAliasTmp := GetNextAlias()
	Local aLogTemp  := {}
	Local nX        := 0
	Local cDataBas  := ""

	BeginSQL Alias cAliasTmp
		SELECT
			RA_FILIAL, RA_MAT, RA_NOME, RH_DATABAS, SUM(RH_DFERIAS) DIASFERIAS
		FROM
			%Table:SRA% SRA
			JOIN %Table:SRH% SRH ON RH_FILIAL = RA_FILIAL AND RH_MAT = RA_MAT
			JOIN %Table:SRF% SRF ON RF_FILIAL = RA_FILIAL AND RF_MAT = RA_MAT AND RF_DATABAS = RH_DATABAS
		WHERE
			SRA.%NotDel%
			AND SRH.%NotDel%
			AND SRF.%NotDel%
			AND RA_FILIAL = %Exp:cFil%
		GROUP BY
			RA_FILIAL, RA_MAT, RA_NOME, RH_DATABAS
	EndSQL
	
	DbSelectArea("SRF")
	DbSetOrder(1) //Filial + Mat + Data Base
	
	While (cAliasTmp)->(!Eof())
		If SRF->( DbSeek( (cAliasTmp)->(RA_FILIAL + RA_MAT + RH_DATABAS) ) )
			If (cAliasTmp)->DIASFERIAS < SRF->RF_DFERANT
				cDataBas := SubStr( (cAliasTmp)->RH_DATABAS,7,2 ) + "/" + SubStr( (cAliasTmp)->RH_DATABAS,5,2 ) + "/" + SubStr( (cAliasTmp)->RH_DATABAS,1,4 )
				aAdd( aLogTemp,Space(6) + STR0026 + AllTrim( (cAliasTmp)->RA_MAT ) + " - " + AllTrim( (cAliasTmp)->RA_NOME ) + STR0039 + cDataBas ) //O funcionário X possui menos dias pagos de férias do que está registrado no controle de dias de direito (SRF) para a data base
			ElseIf (cAliasTmp)->DIASFERIAS > SRF->RF_DFERANT
				cDataBas := SubStr( (cAliasTmp)->RH_DATABAS,7,2 ) + "/" + SubStr( (cAliasTmp)->RH_DATABAS,5,2 ) + "/" + SubStr( (cAliasTmp)->RH_DATABAS,1,4 )
				aAdd( aLogTemp,Space(6) + STR0026 + AllTrim( (cAliasTmp)->RA_MAT ) + " - " + AllTrim( (cAliasTmp)->RA_NOME ) + STR0040 + cDataBas ) //O funcionário X possui mais dias pagos de férias do que está registrado no controle de dias de direito (SRF) para a data base
			EndIf
		EndIf
		(cAliasTmp)->(DbSkip())
	EndDo
	
	SRF->(DbCloseArea())
	
	If Len(aLogTemp) > 0
		nP++
		For nX := 1 To Len(aLogTemp)
			aAdd(aLogItens,aLogTemp[nX])
		Next nX
		aAdd( aLogItens,"")
	EndIf
	
	(cAliasTmp)->(DbCloseArea())
Return

/*/{Protheus.doc} fVldMovVaz
Valida registro com os campos chave em branco na SRC e SRD
@author Gabriel de Souza Almeida
@since 26/04/2017
@version 1.0
@return Nil
/*/
Static Function fVldMovVaz(aLogItens)
	Local cAliasTmp  := GetNextAlias()
	Local cAliasTmp2 := GetNextAlias()
	Local nSRC       := 0
	Local nSRD       := 0
	Local cWhere     := "% RD_PERIODO >= '" + cIniLcto + "' %"

	BeginSQL Alias cAliasTmp
		SELECT
			RD_FILIAL AS FIL, RD_MAT AS MAT, RD_PD AS PD, RD_PERIODO AS PER, RD_ROTEIR AS ROT, RD_PROCES AS PROCES, RD_SEMANA AS SEM, RD_CC AS CC, R_E_C_N_O_ AS REC
		FROM
			%Table:SRD% SRD
		WHERE
			%Exp:cWhere% AND	
			SRD.%NotDel% AND
			(RD_FILIAL = ''
			OR RD_MAT = ''
			OR RD_PD = ''
			OR RD_PERIODO = ''
			OR RD_ROTEIR = ''
			OR RD_PROCES = ''
			OR RD_SEMANA = ''
			OR RD_CC = '')
	EndSQL
	
	BeginSQL Alias cAliasTmp2
		SELECT
			RC_FILIAL AS FIL, RC_MAT AS MAT, RC_PD AS PD, RC_PERIODO AS PER, RC_ROTEIR AS ROT, RC_PROCES AS PROCES, RC_SEMANA AS SEM, RC_CC AS CC, R_E_C_N_O_ AS REC
		FROM
			%Table:SRC% SRC
		WHERE
			SRC.%NotDel% AND
			(RC_FILIAL = ''
			OR RC_MAT = ''
			OR RC_PD = ''
			OR RC_PERIODO = ''
			OR RC_ROTEIR = ''
			OR RC_PROCES = ''
			OR RC_SEMANA = ''
			OR RC_CC = '')
	EndSQL
	
	DbSelectArea(cAliasTmp2)
	Count To nSRC
	DbSelectArea(cAliasTmp)
	Count To nSRD
	
	If nSRC > 0 .Or. nSRD > 0
		nP++
		aAdd( aLogItens,Space(6) + STR0041) //"Validação de registros em branco - Campos considerados na validação: Filial, Matrícula, Código da verba, Período do cálculo, Roteiro calculado, Processo, Nro. Pagamento e Centro de Custo."
		aAdd( aLogItens,"")
		
		If nSRC > 0
			aAdd( aLogItens,Space(9) + STR0042 + AllTrim( Str(nSRC) ) + STR0043 ) //"Existe(m) x registro(s) na tabela SRC com pelo menos um dos campos citados acima em branco. Seguem os recnos: "
			(cAliasTmp2)->( DbGoTop() )
			While (cAliasTmp2)->( !EOF() )
				aAdd( aLogItens,Space(9) + "- " + AllTrim( Str( (cAliasTmp2)->REC ) ) )
				(cAliasTmp2)->( DbSkip() )
			EndDo
		EndIf
		
		If nSRD > 0
			aAdd( aLogItens,Space(9) + STR0042 + AllTrim( Str(nSRD) ) + STR0044 ) //"Existe(m) x registro(s) na tabela SRC com pelo menos um dos campos citados acima em branco. Seguem os recnos: "
			(cAliasTmp)->( DbGoTop() )
			While (cAliasTmp)->( !EOF() )
				aAdd( aLogItens,Space(9) + "- " + AllTrim( Str( (cAliasTmp)->REC ) ) )
				(cAliasTmp)->( DbSkip() )
			EndDo
		EndIf
		
		aAdd( aLogItens,"")
	EndIf
	
	(cAliasTmp)->(DbCloseArea())
	(cAliasTmp2)->(DbCloseArea())
Return

/*/{Protheus.doc} fVldIDSRD
Valida a existência do ID 0318 na SRD e na SRC
@author Gabriel de Souza Almeida
@since 27/04/2017
@version 1.0
@return Nil
/*/
Static Function fVldIDSRD(aLogItens, cFil)
	Local cAliasTmp := GetNextAlias()
	Local cJoinSRD  := "%" + FWJoinFilial("SRV", "SRD") + "%"
	Local cJoinSRC  := "%" + FWJoinFilial("SRV", "SRC") + "%"
	Local cWhere    := "% RD_PERIODO >= '" + cIniLcto + "' %"
	Local aLogTemp  := {}
	Local nX        := 0
	
	cJoinSRD := Replace(cJoinSRD,"SRD", "SRD2")
	cJoinSRC := Replace(cJoinSRC,"SRC", "SRC2")

	BeginSQL Alias cAliasTmp
		SELECT
			RD_FILIAL FILIAL, RD_MAT MAT, RA_NOME NOME, RA_CATFUNC CAT, RD_PROCES PROCES, RD_PERIODO PER, RD_ROTEIR ROT, RD_SEMANA SEM
			,(
			  SELECT COUNT(*)
			  FROM %Table:SRD% SRD2
			    JOIN %Table:SRV% SRV ON SRD2.RD_PD = SRV.RV_COD AND %Exp:cJoinSRD%
			  WHERE
	  			%Exp:cWhere% AND	
				SRD2.RD_FILIAL = SRD1.RD_FILIAL AND SRD2.RD_MAT = SRD1.RD_MAT AND SRD2.RD_PROCES = SRD1.RD_PROCES
				AND SRD2.RD_PERIODO = SRD1.RD_PERIODO AND SRD2.RD_ROTEIR = SRD1.RD_ROTEIR AND SRD2.RD_SEMANA = SRD1.RD_SEMANA
				AND SRV.RV_CODFOL = '0318'
				AND SRD2.%NotDel%
				AND SRV.%NotDel%
			  )QTD
		FROM
			%Table:SRD% SRD1
			JOIN %Table:SRA% SRA ON SRA.RA_FILIAL = SRD1.RD_FILIAL AND SRA.RA_MAT = SRD1.RD_MAT
		WHERE
  			%Exp:cWhere% AND	
			SRD1.%NotDel%
			AND SRA.%NotDel%
			AND SRD1.RD_FILIAL <> ''
			AND SRD1.RD_MAT <> ''
			AND SRD1.RD_PROCES <> ''
			AND SRD1.RD_PERIODO <> ''
			AND SRD1.RD_SEMANA <> ''
			AND SRD1.RD_ROTEIR = %Exp:fGetCalcRot('1')% //FOL
			AND SRA.RA_CATFUNC NOT IN ('A','P','J','C','T')
			AND SRD1.RD_FILIAL = %Exp:cFil%

		UNION

		SELECT
			RC_FILIAL FILIAL, RC_MAT MAT, RA_NOME NOME, RA_CATFUNC CAT, RC_PROCES PROCES, RC_PERIODO PER, RC_ROTEIR ROT, RC_SEMANA SEM
			,(
			  SELECT COUNT(*)
			  FROM %Table:SRC% SRC2
			    JOIN %Table:SRV% SRV ON SRC2.RC_PD = SRV.RV_COD AND %Exp:cJoinSRC%
			  WHERE
				SRC2.RC_FILIAL = SRC1.RC_FILIAL AND SRC2.RC_MAT = SRC1.RC_MAT AND SRC2.RC_PROCES = SRC1.RC_PROCES
				AND SRC2.RC_PERIODO = SRC1.RC_PERIODO AND SRC2.RC_ROTEIR = SRC1.RC_ROTEIR AND SRC2.RC_SEMANA = SRC1.RC_SEMANA
				AND SRV.RV_CODFOL = '0318'
				AND SRC2.%NotDel%
				AND SRV.%NotDel%
			  )QTD
		FROM
			%Table:SRC% SRC1
			JOIN %Table:SRA% SRA ON SRA.RA_FILIAL = SRC1.RC_FILIAL AND SRA.RA_MAT = SRC1.RC_MAT
		WHERE
			SRC1.%NotDel%
			AND SRA.%NotDel%
			AND SRC1.RC_FILIAL <> ''
			AND SRC1.RC_MAT <> ''
			AND SRC1.RC_PROCES <> ''
			AND SRC1.RC_PERIODO <> ''
			AND SRC1.RC_SEMANA <> ''
			AND SRC1.RC_ROTEIR = %Exp:fGetCalcRot('1')% //FOL
			AND SRA.RA_CATFUNC NOT IN ('A','P','J','C','T')
			AND SRC1.RC_FILIAL = %Exp:cFil%
		GROUP BY RC_FILIAL, RC_MAT, RC_PROCES, RC_PERIODO, RC_ROTEIR, RC_SEMANA, RA_NOME, RA_CATFUNC
		ORDER BY QTD, FILIAL, MAT, PROCES, PER, SEM
	EndSQL
	
	While (cAliasTmp)->(!Eof()) .And. (cAliasTmp)->QTD == 0
		nP++
		aAdd( aLogTemp,Space(9) + STR0046 + (cAliasTmp)->MAT + " - " + (cAliasTmp)->NOME + STR0047 + (cAliasTmp)->PER + STR0048 + (cAliasTmp)->SEM ) //"Funcionário" " Período " " Nro. Pagamento "
		(cAliasTmp)->( DbSkip() )
	EndDo
	
	If Len(aLogTemp) > 0
		aAdd( aLogItens,Space(6) + STR0045) //"O(s) cálculo(s) que segue(m) não possuem a verba de salário base (ID 0318): "
		aAdd( aLogItens,"")
		For nX := 1 To Len(aLogTemp)
			aAdd(aLogItens,aLogTemp[nX])
		Next nX
		aAdd( aLogItens,"")
	EndIf

	(cAliasTmp)->(DbCloseArea())
Return

/*/{Protheus.doc} fVldHstSRV
Valida os tipos de verba na SRC e na SRD
@author Gabriel de Souza Almeida
@since 27/04/2017
@version 1.0
@return Nil
/*/
Static Function fVldHstSRV(aLogItens, cFil)
	Local cAliasTmp := GetNextAlias()
	Local cJoinSRD  := "%" + FWJoinFilial("SRV", "SRD") + "%"
	Local cJoinSRC  := "%" + FWJoinFilial("SRV", "SRC") + "%"
	Local cWhere    := "% RD_PERIODO >= '" + cIniLcto + "' %"
	Local aLogTemp  := {}
	Local nX        := 0

	BeginSQL Alias cAliasTmp
		SELECT
			RD_FILIAL FILIAL, RD_MAT MAT, RA_NOME NOME, RD_PD PD, RV_DESC PDDESC, RD_TIPO1 CTIPO, RV_TIPO RVTIPO, RD_ROTEIR ROT, RD_PROCES PROCES, RD_PERIODO PER, RD_SEMANA SEM
		FROM
			%Table:SRD% SRD
			JOIN %Table:SRV% SRV ON RV_COD = RD_PD AND %Exp:cJoinSRD%
			JOIN %Table:SRA% SRA ON RD_FILIAL = RA_FILIAL AND RD_MAT = RA_MAT
		WHERE
  			%Exp:cWhere% AND
			RD_TIPO1 <> RV_TIPO
			AND SRD.%NotDel%
			AND SRA.%NotDel%
			AND SRV.%NotDel%
			AND RD_FILIAL = %Exp:cFil%
			
		UNION
		
		SELECT
			RC_FILIAL FILIAL, RC_MAT MAT, RA_NOME NOME, RC_PD PD, RV_DESC PDDESC, RC_TIPO1 CTIPO, RV_TIPO RVTIPO, RC_ROTEIR ROT, RC_PROCES PROCES, RC_PERIODO PER, RC_SEMANA SEM
		FROM
			%Table:SRC% SRC
			JOIN %Table:SRV% SRV ON RV_COD = RC_PD AND %Exp:cJoinSRC%
			JOIN %Table:SRA% SRA ON RC_FILIAL = RA_FILIAL AND RC_MAT = RA_MAT
		WHERE
			RC_TIPO1 <> RV_TIPO
			AND SRC.%NotDel%
			AND SRA.%NotDel%
			AND SRV.%NotDel%
			AND RC_FILIAL = %Exp:cFil%
		
		ORDER BY
			FILIAL, MAT, PD
	EndSQL
	
	While (cAliasTmp)->(!Eof())
		aAdd( aLogTemp,Space(9) + (cAliasTmp)->MAT + Space(6) + (cAliasTmp)->NOME + Space(1) + (cAliasTmp)->PD + Space(3) + (cAliasTmp)->PDDESC + Space(1) + (cAliasTmp)->CTIPO + Space(10) + (cAliasTmp)->RVTIPO + Space(8) + (cAliasTmp)->ROT + Space(5) + (cAliasTmp)->PER )
		(cAliasTmp)->NOME
		(cAliasTmp)->PD
		(cAliasTmp)->PDDESC
		
		(cAliasTmp)->( DbSkip() )
	EndDo
	
	If Len(aLogTemp) > 0
		nP++
		aAdd( aLogItens,Space(6) + STR0049) //"Os registros a seguir tem divergência entre o tipo da verba cadastrado na SRV e o tipo da mesma registrado no cálculo: "
		aAdd( aLogItens,"")
		aAdd( aLogItens,Space(9) + STR0028 + Space(3) + Padr(STR0029,TAMSX3("RA_NOME")[1]-Len(STR0029)+5) + STR0050 + Space(1) + Padr(STR0063,TAMSX3("RV_DESC")[1]+1) + STR0051 + Space(1) + STR0052 + Space(1) + STR0053 + Space(1) + STR0054 ) //"Matrícula" "Nome" "Verba" "Descrição" "Tipo Calc." "Tipo SRV" "Roteiro" "Período"
		For nX := 1 To Len(aLogTemp)
			aAdd(aLogItens,aLogTemp[nX])
		Next nX
		aAdd( aLogItens,"")
	EndIf

	(cAliasTmp)->(DbCloseArea())
Return

/*/{Protheus.doc} fCompPd
Compara as verbas com um cadastro padrão
@author Gabriel de Souza Almeida
@since 28/04/2017
@version 1.0
@return Nil
/*/
Static Function fCompPd(aLogItens, cFil)
	Local cAliasTmp  := GetNextAlias()
	Local aLogTemp   := {}
	Local nX         := 0
	Local aCabVer    := {}
	Local aVerbas    := fCargPadPD(@aCabVer)
	Local aVerbasTmp := {}
	Local cWhere     := ""
	Local cP         := " | "
	Local nCodFol    := aScan(aCabVer, {|X| X == "RV_CODFOL" })
	Local nINSS      := aScan(aCabVer, {|X| X == "RV_INSS" })
	Local nIR        := aScan(aCabVer, {|X| X == "RV_IR" })
	Local nINSSFER   := aScan(aCabVer, {|X| X == "RV_INSSFER" })
	Local nFGTS      := aScan(aCabVer, {|X| X == "RV_FGTS" })
	Local nINCORP    := aScan(aCabVer, {|X| X == "RV_INCORP" })
	Local nREF13     := aScan(aCabVer, {|X| X == "RV_REF13" })
	Local nREFFER    := aScan(aCabVer, {|X| X == "RV_REFFER" })
	Local nADIANTA   := aScan(aCabVer, {|X| X == "RV_ADIANTA" })
	Local nPERICUL   := aScan(aCabVer, {|X| X == "RV_PERICUL" })
	Local nINSALUB   := aScan(aCabVer, {|X| X == "RV_INSALUB" })
	Local nPENSAO    := aScan(aCabVer, {|X| X == "RV_PENSAO" })
	Local nDSRHE     := aScan(aCabVer, {|X| X == "RV_DSRHE" })
	Local nHE        := aScan(aCabVer, {|X| X == "RV_HE" })
	Local nADICTS    := aScan(aCabVer, {|X| X == "RV_ADICTS" })
	Local nSINDICA   := aScan(aCabVer, {|X| X == "RV_SINDICA" })
	Local nSALFAMI   := aScan(aCabVer, {|X| X == "RV_SALFAMI" })
	Local nSEGVIDA   := aScan(aCabVer, {|X| X == "RV_SEGVIDA" })
	Local nDEDINSS   := aScan(aCabVer, {|X| X == "RV_DEDINSS" })
	Local nPIS       := aScan(aCabVer, {|X| X == "RV_PIS" })
	Local nDSRPROF   := aScan(aCabVer, {|X| X == "RV_DSRPROF" })
	Local nHRSATIV   := aScan(aCabVer, {|X| X == "RV_HRSATIV" })
	Local nCUSTEMP   := aScan(aCabVer, {|X| X == "RV_CUSTEMP" })
	Local nRRA       := aScan(aCabVer, {|X| X == "RV_RRA" })
	Local nBASCAL    := aScan(aCabVer, {|X| X == "RV_BASCAL" })
	
	Default cFil     := Space(FWGETTAMFILIAL)
	
	aSort(aVerbas, , , { | x,y | x[nCodFol] < y[nCodFol] } )
	
	cWhere := "RV_CODFOL IN ("
	
	For nX := 1 To Len(aVerbas)
		If !( Empty(aVerbas[nX,nCodFol]) )
			cWhere += "'" + aVerbas[nX,nCodFol] + "',"
			aAdd(aVerbasTmp, aVerbas[nX])
		EndIf
	Next nX
	
	cWhere += "'xxxx')"
	cWhere := "%" + cWhere + "%"

	BeginSQL Alias cAliasTmp
		SELECT *
		FROM
			%Table:SRV% SRV
		WHERE
			%Exp:cWhere%
			AND SRV.%NotDel%
			AND SRV.RV_FILIAL = %Exp:xFilial("SRV",cFil)%
		ORDER BY
			RV_CODFOL
	EndSQL
	
	nX      := 1
	aVerbas := {}
	While (cAliasTmp)->(!Eof())
		If aScan(aVerbasTmp,{ |X| (cAliasTmp)->RV_CODFOL == X[nCodFol] } ) > 0
			aAdd(aVerbas, aVerbasTmp[nX])
		EndIf
		nX++
		(cAliasTmp)->( DbSkip() )
	EndDo
	
	(cAliasTmp)->( DbGoTop() )
	
	nX := 1
	
	While (cAliasTmp)->(!Eof())
		If (cAliasTmp)->RV_INSS <> aVerbas[nX,nINSS]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nINSS],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nINSS]) + Space(5) + cP + Space(5) + aVerbas[nX,nINSS] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_IR <> aVerbas[nX,nIR]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nIR],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nIR]) + Space(5) + cP + Space(5) + aVerbas[nX,nIR] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_INSSFER <> aVerbas[nX,nINSSFER]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nINSSFER],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nINSSFER]) + Space(5) + cP + Space(5) + aVerbas[nX,nINSSFER] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_FGTS <> aVerbas[nX,nFGTS]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nFGTS],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nFGTS]) + Space(5) + cP + Space(5) + aVerbas[nX,nFGTS] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_INCORP <> aVerbas[nX,nINCORP]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nINCORP],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nINCORP]) + Space(5) + cP + Space(5) + aVerbas[nX,nINCORP] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_REF13 <> aVerbas[nX,nREF13]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nREF13],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nREF13]) + Space(5) + cP + Space(5) + aVerbas[nX,nREF13] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_REFFER <> aVerbas[nX,nREFFER]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nREFFER],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nREFFER]) + Space(5) + cP + Space(5) + aVerbas[nX,nREFFER] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_ADIANTA <> aVerbas[nX,nADIANTA]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nADIANTA],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nADIANTA]) + Space(5) + cP + Space(5) + aVerbas[nX,nADIANTA] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_PERICUL <> aVerbas[nX,nPERICUL]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nPERICUL],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nPERICUL]) + Space(5) + cP + Space(5) + aVerbas[nX,nPERICUL] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_INSALUB <> aVerbas[nX,nINSALUB]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nINSALUB],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nINSALUB]) + Space(5) + cP + Space(5) + aVerbas[nX,nINSALUB] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_PENSAO <> aVerbas[nX,nPENSAO]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nPENSAO],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nPENSAO]) + Space(5) + cP + Space(5) + aVerbas[nX,nPENSAO] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_DSRHE <> aVerbas[nX,nDSRHE]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nDSRHE],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nDSRHE]) + Space(5) + cP + Space(5) + aVerbas[nX,nDSRHE] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_HE <> aVerbas[nX,nHE]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nHE],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nHE]) + Space(5) + cP + Space(5) + aVerbas[nX,nHE] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_ADICTS <> aVerbas[nX,nADICTS]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nADICTS],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nADICTS]) + Space(5) + cP + Space(5) + aVerbas[nX,nADICTS] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_SINDICA <> aVerbas[nX,nSINDICA]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nSINDICA],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nSINDICA]) + Space(5) + cP + Space(5) + aVerbas[nX,nSINDICA] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_SALFAMI <> aVerbas[nX,nSALFAMI]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nSALFAMI],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nSALFAMI]) + Space(5) + cP + Space(5) + aVerbas[nX,nSALFAMI] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_SEGVIDA <> aVerbas[nX,nSEGVIDA]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nSEGVIDA],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nSEGVIDA]) + Space(5) + cP + Space(5) + aVerbas[nX,nSEGVIDA] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_DEDINSS <> aVerbas[nX,nDEDINSS]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nDEDINSS],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nDEDINSS]) + Space(5) + cP + Space(5) + aVerbas[nX,nDEDINSS] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_PIS <> aVerbas[nX,nPIS]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nPIS],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nPIS]) + Space(5) + cP + Space(5) + aVerbas[nX,nPIS] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_DSRPROF <> aVerbas[nX,nDSRPROF]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nDSRPROF],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nDSRPROF]) + Space(5) + cP + Space(5) + aVerbas[nX,nDSRPROF] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_HRSATIV <> aVerbas[nX,nHRSATIV]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nHRSATIV],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nHRSATIV]) + Space(5) + cP + Space(5) + aVerbas[nX,nHRSATIV] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_CUSTEMP <> aVerbas[nX,nCUSTEMP]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nCUSTEMP],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nCUSTEMP]) + Space(5) + cP + Space(5) + aVerbas[nX,nCUSTEMP] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_RRA <> aVerbas[nX,nRRA]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nRRA],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nRRA]) + Space(5) + cP + Space(5) + aVerbas[nX,nRRA] + Space(6) + cP)
		EndIf
		If (cAliasTmp)->RV_BASCAL <> aVerbas[nX,nBASCAL]
			aAdd( aLogTemp,Space(6) + cP + (cAliasTmp)->RV_COD + Space(2) + cP + (cAliasTmp)->RV_DESC + cP + (cAliasTmp)->RV_CODFOL + cP + Padr(aCabVer[nBASCAL],10) + cP + Space(4) + (cAliasTmp)->&(aCabVer[nBASCAL]) + Space(5) + cP + Space(5) + aVerbas[nX,nBASCAL] + Space(6) + cP)
		EndIf
		
		nX++
		(cAliasTmp)->( DbSkip() )
	EndDo
	
	If Len(aLogTemp) > 0
		nP++
		aAdd( aLogItens,Space(7) + Replicate("-",80) )
		aAdd( aLogItens,Space(6) + cP + STR0050 + cP + Padr(STR0063,TAMSX3("RV_DESC")[1]) + cP + "ID" + Space(2) + cP + STR0064 + Space(5) + cP + STR0065 + cP + STR0066 + cP ) //"Verba" "Descrição" "ID" "Campo" "Valor Base" "Valor Padrão"
		aAdd( aLogItens,Space(7) + Replicate("-",80) )
		For nX := 1 To Len(aLogTemp)
			aAdd(aLogItens,aLogTemp[nX])
		Next nX
		aAdd( aLogItens,Space(7) + Replicate("-",80) )
		aAdd( aLogItens,"")
	EndIf

	(cAliasTmp)->(DbCloseArea())
Return

/*/{Protheus.doc} GetFils
Monta tela para seleção de filiais
@author Gabriel de Souza Almeida
@since 03/05/2017
@version 1.0
@return Nil
/*/
Static Function GetFils()
	Local aColumns    := {}
	Local bMarkAll    := { || RhMkAll( cAliasSM0 , .F., .T. , 'MARK', @cMarkAll ,cMark ) }
	Local cMarkAll    := cMark
	Local oPanel      := oWizard:oMPanel[oWizard:nPanel]
		
	(cAliasSM0)->(DbGoTop())
	
	While (cAliasSM0)->(!Eof())
		If Empty((cAliasSM0)->MARK)
			cFilOk += AllTrim((cAliasSM0)->(EMPRESA)) + AllTrim((cAliasSM0)->(FILIAL)) + "*"
		Else
			cMark := (cAliasSM0)->MARK
		EndIf
		(cAliasSM0)->(DbSkip())
	EndDo
	
	(cAliasSM0)->(DbGoTop())
	
	If oMsSelect == Nil
		aAdd( aColumns, { "MARK"    ,,''        ,"@!"})
		aAdd( aColumns, { "EMPRESA" ,,"Empresa" ,"@!"})
		aAdd( aColumns, { "FILIAL"  ,,"Filial"  ,"@!"})
		aAdd( aColumns, { "NOME"    ,,"Nome"    ,"@!"})
		
		oMsSelect := MsSelect():New( cAliasSM0      ,; //Alias do Arquivo de Filtro
										 "MARK"         ,; //Campo para controle do mark
										 NIL            ,; //Condicao para o Mark
										 aColumns       ,; //Array com os Campos para o Browse
										 NIL            ,; //
										 cMark          ,; //Conteudo a Ser Gravado no campo de controle do Mark
										 {10,12,150 ,285} ,; //Coordenadas do Objeto
										 NIL            ,; //
										 NIL            ,; //
										 oPanel          ; //Objeto Dialog
										 )
		oMsSelect:oBrowse:lAllMark := .T.
		oMsSelect:oBrowse:bAllMark := bMarkAll
	EndIf
Return

/*/{Protheus.doc} RhMkAll
Marca todas as filiais
@author Gabriel de Souza Almeida
@since 03/05/2017
@version 1.0
@return Nil
/*/
Static Function RhMkAll( cAlias, lInverte, lTodos, cCpoCtrl, cMark, cMarkAux )
	Local nRecno := (cAlias)->(Recno())
	
	(cAlias)->( DbGoTop() )
	While (cAlias)->( !Eof() )  
		RhMkMrk( cAlias , lInverte , lTodos, cCpoCtrl, cMark, {})
		(cAlias)->( DbSkip() )
	End While
	(cAlias)->( MsGoto( nRecno ) )
	
	If cMark == cMarkAux
		cMark := ""
	Else
		cMark := cMarkAux
	EndIf
Return

/*/{Protheus.doc} fGetFil
Pega filiais selecionadas
@author Gabriel de Souza Almeida
@since 03/05/2017
@version 1.0
@return Nil
/*/
Static Function fGetFil()
	Local aRet  := {}
	
	DbSelectArea(cAliasSM0)
	(cAliasSM0)->( DbGotop() )
	
	While (cAliasSM0)->(!Eof())
		If !( Empty((cAliasSM0)->MARK) )
			aAdd( aRet , AllTrim( (cAliasSM0)->FILIAL ) )
		EndIf
		
		(cAliasSM0)->(DbSkip())
	EndDo
Return aRet
