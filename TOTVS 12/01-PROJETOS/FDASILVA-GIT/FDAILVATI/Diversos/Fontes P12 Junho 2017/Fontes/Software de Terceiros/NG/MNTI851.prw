#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"

#DEFINE _nVERSAO 2 // Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTI851
Funcao de tratamento para o recebimento/envio de mensagem unica de
cadastro de atividades da parte diária.

@param cXML	         Variavel com conteudo xml para envio/recebimento.
@param nTypeTrans	   Tipo de transacao. (Envio/Recebimento)
@param cTypeMessage	Tipo de mensagem. (Business Type, WhoIs, etc)

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return aRet Retorno do processo de consumo dos dados no modelo XML.
             [1] Boolean Indica se processo foi efetuado corretamente (.T.)
             [2] String  Inidca o erro/problema encontrado durante o processo de importacao.
                 Referencia direta ao primeiro parametro booleano.
/*/
//---------------------------------------------------------------------
Function MNTI851(cXML, nTypeTrans, cTypeMessage)

	Local oXmlApp  := Nil
	Local oListApp

	Local aXMLRet  := {}
	Local lRet     := .T.
	Local cXMLRet  := ""

	Local nI := 0

	Local cError   := ""
	Local cWarning := ""

	Local cIDApont
	Local nAppoint
	Local oAppointment

	Local aListAppXML := {}

	Local cInternalID	:= ""
	Local cRefer		:= "RM"
	Local cAliasTV2	:= "TV2"
	Local cField		:= "TV2_CODBEM"

	Private aAppointmentsXML := {}
	Private cRefProduct      := ""
	Private lNGTURNL         := AllTrim(SuperGetMV("MV_NGTURNL",.F.,"2")) == "1" // Se verdadeiro gera inconsistencia

	// Private aPrepTbls  := { {"CTT"}, {"SH7"}, {"SRA"}, {"ST9"}, {"STP"}, {"TPE"}, {"TPP"}, {"TV0"}, {"TV1"}, {"TV2"} }
	If nTypeTrans == TRANS_RECEIVE // Recebimento

		If cTypeMessage == EAI_MESSAGE_BUSINESS // Tipo Business

			// Converte string xml em objeto
			oXmlApp     := XmlParser(cXML, "_", @cError, @cWarning)
			cRefProduct := oXmlApp:_TOTVSMessage:_MessageInformation:_Product:_Name:Text // Recupera nome do produto envolvido

			// Verifica se o xml foi convertido corretamente
			If oXmlApp <> Nil .And. Empty(cError) .And. Empty(cWarning) .And. ;
				ValType(oListApp := XmlChildEx( oXmlApp:_TOTVSMessage:_BusinessMessage:_BusinessContent, Upper("_ListOfAppointment") )) == "O"

				oAppointment := XmlChildEx( oXmlApp:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAppointment, Upper("_Appointment") )

				If ValType( oAppointment ) <> "U"

					// Consiste para que o no' ListOfAppointment seja sempre um array (Apontamentos)
					If ValType( oXmlApp:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAppointment:_Appointment ) == "O"
						XmlNode2Arr( oXmlApp:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAppointment:_Appointment, "_Appointment" )
					EndIf

					// Recupera lista de itens (Apontamentos) do XML
					aListAppXML := aClone( oXmlApp:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAppointment:_Appointment )

					// NGPrepTbl(aPrepTbls, cEmpAnt, cFilAnt) //Prepara as tabelas para a Empresa desejada

					// Verifica se alguns dos InternalId's ja foi recebido em um processo anterior, caso sim, exclui-o
					If	Upper(oXmlApp:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT" .Or. ;
						Upper(oXmlApp:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"

						For nAppoint := 1 To Len(aListAppXML)

							// Evidencia no' de Apontamento
							oAppointment := aListAppXML[nAppoint] // XmlChildEx( aListAppXML[nAppoint], Upper("_Appointment") )
							cIDApont     := oAppointment:_InternalId:Text

							MNTI851EX(cIDApont) // Exclui apontamento requisitado

						Next nAppoint

					Endif

					// Estrutura array de apontamentos, conforme xml recebido
					If Upper(oXmlApp:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"

						aRotSetOpc("TV2",,3) // Define operacao como 'Inclusao'

						aXMLRet := ImportXML(aListAppXML)
						lRet    := aXMLRet[1]
						cXMLRet := aXMLRet[2]

						If !lRet
							cXMLRet := cXMLRet
						EndIf

					Endif

					// NGPrepTbl(aPrepTbls, cEmpOld, cFilOld) //Prepara as tabelas para a Empresa desejada
					// cEmpAnt := cEmpOld

				Else

					cXMLRet := "Nenhum apontamento foi enviado."
					lRet    := .F.

				Endif

         Else

         	cXMLRet := "Erro na estrutura XML recebida."
				lRet    := .F.

         EndIf

		ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE

			cXMLRet := "Teste De Recepcao Response Message"
			lRet    := .T.

		ElseIf cTypeMessage == EAI_MESSAGE_WHOIS

			cXMLRet := "1.000"
			lRet    := .T.

		EndIf

	ElseIf nTypeTrans == TRANS_SEND

		cXMLRet += FWEAIBusEvent("APPOINTMENT", 5, {{"InternalId", cInternalId}})

		cXMLRet += '<BusinessContent>'

		cXMLRet += '<CompanyId>'         + AllTrim(cEmpAnt) + '</CompanyId>'
		cXMLRet += '<BranchId>'          + AllTrim(cFilAnt) + '</BranchId>'
		cXMLRet += '<CompanyInternalId>' + AllTrim(cEmpAnt + "|" + cFilAnt) + '</CompanyInternalId>'

		cXMLRet += '<ListOfAppointment>'

			For nI := 1 To Len(aDados)

				cValExt	:= cEmpAnt + "|" + cFilAnt + "|" + cEmpAnt + "|" + aDados[nI][1] + "|" + DTOS(aDados[nI][2]) + "|" + aDados[nI][3]
				cValInt	:= RTrim(CFGA070Int(cRefer, cAliasTV2, cField, cValExt))

				If !Empty(cValInt)

					cInternalId := cEmpAnt + "|" + cFilAnt + "|" + cEmpAnt + "|" + aDados[nI][1] + "|" + DTOS(aDados[nI][2]) + "|" + aDados[nI][3]

					cXMLRet += '<Appointment>'
					cXMLRet += '<InternalId>' + cInternalID  + '</InternalId>'
					cXMLRet += '</Appointment>'

				EndIf

			Next nI

		cXMLRet += '</ListOfAppointment>'

		cXMLRet += '</BusinessContent>'

		lRet := .T.

	EndIf

	cXMLRet := EncodeUTF8(cXMLRet)

Return { lRet, cXMLRet }

//---------------------------------------------------------------------
/*/{Protheus.doc} ImportXML
Realiza processo de importacao dos dados repassados no XML recebido.

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function ImportXML(aListAppXML)

	Local nAppoint
	Local oAppointment

	Local cXMLRet := ""
	Local lXMLRet := .F.

	Private aRecsTV1    := {}
	Private nListAppXML := Len(aListAppXML)

	For nAppoint := 1 To Len(aListAppXML)

		// Evidencia no' de Apontamento
		oAppointment := aListAppXML[nAppoint] // XmlChildEx( aListAppXML[nAppoint], Upper("_Appointment") )
		If !Empty(cXMLRet := MNTI851EAP(oAppointment)) // Estrutura apontamentos recebidos
			Exit
		Endif

	Next nAppoint

	If Empty(cXMLRet) .And. !Empty(aRecsTV1)
		cXMLRet := MNTI851VAP(aRecsTV1)	// Valida apontamentos
		lXMLRet := .T.
	Endif

Return { lXMLRet, cXMLRet }

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTI851EAP
Estrutura XML para array de apontamentos.

@param oXmlApp

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function MNTI851EAP(oAppointment)

	Local cEmpresaXML, cFilialXML, cIDEmpXML
	Local cCodBarraXML, cIDApont
	Local cCCustoXML, cIDCCustXML
	Local cAtividXML, cIDAtividXML
	Local cTarefaXML, cIDTarefaXML
	Local nHorimXML, cTotHrXML, aTurnoXML

	Local nRecTV1, nPosTV1
	Local nAppointCnt, nAppCount

	Local cXMLRet 	:= ""
	Local nMax		:= 0
	Local cAliasTV1

	Private cTurnoCal

	// Tags XML
	cEmpresaXML  := cEmpAnt // Padr(oAppointment:_BranchId:Text          , TamSX3("TV1_EMPRES")[1] )
	cFilialXML   := cFilAnt // Padr(oAppointment:_BranchId:Text          , TamSX3("TV1_FILIAL")[1] )
	cTarefaXML   := Padr( oAppointment:_TaskProjectId:Text     , TamSX3("TV2_INTTSK")[1]	)
	cCodBarraXML := Padr( oAppointment:_EquipmentBarCode:Text  , TamSX3("T9_BARCODE")[1]	)
	cAtividXML   := Padr( oAppointment:_ActivityCode:Text      , TamSX3("TV2_CODATI")[1]	)
	cCCustoXML   := Padr( oAppointment:_CostCenter:Text        , TamSX3("CTT_CUSTO" )[1]	)
	cAtividXML   := Padr( oAppointment:_ActivityCode:Text      , TamSX3("TV2_CODATI")[1]	)
	nHorimXML    := Val( oAppointment:_Hourmeter:Text )

	// Internal Id's
	cIDEmpXML    := oAppointment:_CompanyInternalId:Text
	cIDApont     := oAppointment:_InternalId:Text
	cIDCCustXML  := oAppointment:_CostCenterInternalId:Text
	cIDAtividXML := oAppointment:_ActivityInternalId:Text
	cIDTarefaXML := oAppointment:_TaskProjectInternalId:Text

	// Recupera data e hora de formato DateTime do XML
	aSDateTimeXML := GetDateXml(oAppointment:_StartDateTimeAppointment:Text)
	aEDateTimeXML := GetDateXml(oAppointment:_EndDateTimeAppointment:Text)
	aEquipXML     := GetByBCode(cCodBarraXML)

	// Efetua validacoes basicas para o prosseguimento do processo
	If Empty(cCodBarraXML)
		cXMLRet := "[EquipmentBarCode] Código de barras inválido."
	ElseIf Empty(aEquipXML) .Or. Empty(aEquipXML[1])
		cXMLRet := "[EquipmentBarCode] Equipamento não encontrado. Verifique o código de barras enviado."
	ElseIf Empty(aSDateTimeXML) .Or. aSDateTimeXML[1] == CToD("") .Or. ( nDowDate := Dow( aSDateTimeXML[1] ) ) == 0
		cXMLRet := "[StartDateTimeAppointment] Data Início inválida."
	ElseIf Empty(aEDateTimeXML) .Or. aEDateTimeXML[1] == CToD("")
		cXMLRet := "[EndDateTimeAppointment] Data Fim inválida."
	ElseIf Empty(cCCustoXML)
		cXMLRet := "[CostCenter] Centro de Custo inválido."
	Else

		// Turno do Equipamento
		aTurnoXML := GetTurnXML(aEquipXML[1], aSDateTimeXML[1])
		If Empty( aTurnoXML )
			cXMLRet := "[Turno] Turno do equipamento inválido. Verifique o turno no cadastro do equipamento."
		Endif

		// Codigo da Atividade
		If Empty(cXMLRet) .And. Empty(cAtividXML)
			If ( MNT850VPAP()[1] )
				cAtividXML := GetNewPar("MV_NGMBATV", "")
			Else
				cXMLRet := "Para envio de apontamentos produtivos para o SIGAMNT é necessário preencher o parâmetro MV_NGMBATV com uma atividade válida."
			Endif
		Endif

	Endif

	If !Empty(cXMLRet)
		aRecsTV1 := {}

		If Type("nListAppXML") == "N" .And. ( nListAppXML > 1 )
			cXMLRet := 	"Código de Barras '" + AllTrim(cCodBarraXML) + "'" + ;
							If( !Empty(aSDateTimeXML), Space(2) + DTOC(aSDateTimeXML[1]) + Space(1) + aSDateTimeXML[2], "" ) + ": " + cXMLRet
		Endif

		Return cXMLRet
	Endif

	cTurnoCal := oAppointment
	If Type("cTurnoCal:_TurnCalendar") <> 'U'
		If Empty(oAppointment:_TurnCalendar:Text) // Verifica se a TAG está vazia
			If lNGTURNL  //Se estiver, verifica se o parâmetro indica que deva gerar inconsistência nesses casos.
				cXMLRet := "Sistema parametrizado para não aceitar a TAG TurnCalendar vazia. Favor alterar o apontamento ou o parâmetro "+;
				           "MV_NGTURNL caso a validação não atenda a necessidade."
				Return cXMLRet
			Else
				cTurnoCal := aTurnoXML[1] // Se parametro for 2 ou não existir, pega o calendário do bem.
				aTurnoXML := GetTurnXML(aEquipXML[1],aSDateTimeXML[1],cTurnoCal)
			EndIf
		Else
			cTurnoCal := Padr(oAppointment:_TurnCalendar:Text,TamSX3("TV1_TURNO")[1])
			aTurnoXML := GetTurnXML(aEquipXML[1],aSDateTimeXML[1],cTurnoCal)
		EndIf
	Else
		cTurnoCal := aTurnoXML[1]
	EndIf

	nAppointCnt := 1

	If aEDateTimeXML[1] > aSDateTimeXML[1]
		nAppointCnt := 2
	Endif

	aXSDateTimeXML := aClone(aSDateTimeXML)
	aXEDateTimeXML := aClone(aEDateTimeXML)

	For nAppCount := 1 To nAppointCnt

		If nAppointCnt == 2
			aSDateTimeXML := aClone(aXSDateTimeXML)
			aEDateTimeXML := aClone(aXEDateTimeXML)

			If nAppCount == 1
				aEDateTimeXML[1] := aSDateTimeXML[1]
				aEDateTimeXML[2] := "23:59"
			Else
				aSDateTimeXML[1] := aEDateTimeXML[1]
				aSDateTimeXML[2] := "00:00"
				aTurnoXML        := GetTurnXML(aEquipXML[1], aSDateTimeXML[1],cTurnoCal)
			Endif

		Endif

		// Calcula tempo de duracao da atividade (Periodo da Apontamento)
		cTotHrXML := NGCALCHCAR(	aSDateTimeXML[1]	,; // Data Inicio
											aSDateTimeXML[2]	,; // Hora Inicio
											aEDateTimeXML[1]	,; // Data Fim
											aEDateTimeXML[2] 	 ; // Hora Fim
										)

		// ------------------------------------------------
		// Exclusao de Apontamento/Atividade equivalente ao recebido
		// ------------------------------------------------

		nRecTV1 := 0

		dbSelectArea("TV1")
		dbSetOrder(1)
		If dbSeek(	xFilial("TV1")				+;	// Filial
						cEmpAnt						+;	// Empresa
						aEquipXML[1]				+;	// Equipamento
						DTOS(aSDateTimeXML[1])	+;	// Data de Inicio
						cTurnoCal  				 ;// Turno (Equipamento)
					)

			nRecTV1 := TV1->( Recno() )

			dbSelectArea("TV2")
			dbSetOrder(1)
			If dbSeek(	xFilial("TV2")				+;	// Filial
							cEmpAnt						+;	// Empresa
							aEquipXML[1]				+;	// Equipamento
							DTOS(aSDateTimeXML[1])	+;	// Data de Inicio
							cTurnoCal				+;	// Turno (Equipamento)
							TV1->TV1_HRINI				+;	// Hora Inicio Real Parte Diaria
							TV1->TV1_HRFIM				+;	// Hora Fim Real Parte Diaria
							aSDateTimeXML[2]			+;	// Hora Inicio da Atividade
							cAtividXML					 ;	// Atividade
						)

				// Exclui apontamento com mesma chave do apontamento recebido
				RecLock("TV2", .F.)
				dbDelete()
				TV2->(MsUnLock())

			Endif

			// Atualiza/Acerta contadores conforme a exclusao da apropriação em questão
			dbSelectArea("TV1")
			MNTI851EXC("TV1", TV1->(Recno()), 5)

		Endif

		// ------------------------------------------------
		// Inclusao do Apontamento recebido como atividade da Parte Diaria
		// ------------------------------------------------

		// Cabecalho Parte Diaria

		dbSelectArea("TV1")
		dbSetOrder(1)

		If nRecTV1 > 0
			dbGoto(nRecTV1)
		Else
			RecLock("TV1", .T.)

			TV1->TV1_FILIAL := xFilial("TV1")
			TV1->TV1_EMPRES := cEmpAnt
			TV1->TV1_CODBEM := aEquipXML[1]
			TV1->TV1_PLACA  := aEquipXML[2]
			TV1->TV1_TURNO  := cTurnoCal
			TV1->TV1_DTSERV := aSDateTimeXML[1]
			TV1->TV1_HRINI  := aSDateTimeXML[2]
			TV1->TV1_HRFIM  := aEDateTimeXML[2]
			TV1->TV1_CONINI := nHorimXML
			TV1->TV1_CONFIM := nHorimXML
			TV1->TV1_HRAEXP := cTotHrXML
			TV1->TV1_HRAMNT := "  :  "
			TV1->TV1_HRATRA := "  :  "
			TV1->TV1_HRACHU := "  :  "
			TV1->TV1_HRAPLA := "  :  "
			TV1->TV1_MSGERR := ""
			TV1->TV1_INDERR := "2"
			TV1->TV1_WEBFLE := "N"
			TV1->TV1_TERCEI := "1"
			TV1->TV1_OPERAD := "TERC"

			If !Empty(aTurnoXML[2])
				TV1->TV1_HREXI  := aTurnoXML[2][1]
				TV1->TV1_HREXF  := aTurnoXML[2][2]
			Endif

			If TV1->TV1_CONINI == 0
				M->TV1_CONINI := 1
			EndIf

			TV1->(MsUnlock())

			nRecTV1 := TV1->( Recno() )

		Endif

//		nContINI := TV1->TV1_CONINI

		// Detalhes/Atividades Parte Diaria

		dbSelectArea("TV2")
		dbSetOrder(1)
		If	!dbSeek(	xFilial("TV2")				+;	// Filial
						TV1->TV1_EMPRES			+;	// Empresa
						TV1->TV1_CODBEM			+;	// Equipamento
						DTOS(TV1->TV1_DTSERV)	+;	// Data de Inicio
						TV1->TV1_TURNO				+;	// Turno (Equipamento)
						TV1->TV1_HRINI				+;	// Hora Inicio Real Parte Diaria
						TV1->TV1_HRFIM				+;	// Hora Fim Real Parte Diaria
						aSDateTimeXML[2]			+;	// Hora Inicio da Atividade
						cAtividXML					 ;	// Atividade
					)

			cAliasQry := GetNextAlias()
			cQuery := " SELECT Max(TV2_SEQREL) NSEQ "
			cQuery += " FROM " + RetSQLName("TV2")
			cQuery += " WHERE TV2_FILIAL = '" +TV1->TV1_FILIAL+ "' AND TV2_EMPRES = '" +TV1->TV1_EMPRES+ "'"
			cQuery += " AND  TV2_CODBEM = '" +TV1->TV1_CODBEM+ "'"
			cQuery += " AND  TV2_DTSERV =  '" + DtoS(TV1->TV1_DTSERV)+"'"

			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
			dbGoTop()
			nSeqTV2 := Val(If(Empty((cAliasQry)->NSEQ),'0',(cAliasQry)->NSEQ))+1
			(cAliasQry)->(dbCloseArea())

			RecLock("TV2", .T.)

			TV2->TV2_FILIAL := TV1->TV1_FILIAL
			TV2->TV2_EMPRES := TV1->TV1_EMPRES
			TV2->TV2_CODBEM := TV1->TV1_CODBEM
			TV2->TV2_DTSERV := TV1->TV1_DTSERV
			TV2->TV2_TURNO  := TV1->TV1_TURNO
			TV2->TV2_PDIHRI := TV1->TV1_HRINI
			TV2->TV2_PDIHRF := TV1->TV1_HRFIM
			TV2->TV2_CODATI := cAtividXML
			TV2->TV2_HRINI  := aSDateTimeXML[2]
			TV2->TV2_HRFIM  := aEDateTimeXML[2]
			TV2->TV2_CODFRE := cCCustoXML
			TV2->TV2_TOTHOR := cTotHrXML
			TV2->TV2_CONTAD := nHorimXML
			TV2->TV2_INTTSK := cTarefaXML
			TV2->TV2_MSGERR := ""
			TV2->TV2_INDERR := "2"
			TV2->TV2_WEBFLE := "N"
			TV2->TV2_SEQREL := StrZero(nSeqTV2,3)
			TV2->(MsUnLock())

		Endif

		// Adiciona recno do registro da parte diaria para processamento posterior
		If Type("aRecsTV1") == "A"

			If ( nPosTV1 := aScan( aRecsTV1, {|x| x[1] == nRecTV1 } ) ) == 0
				aAdd( aRecsTV1, { nRecTV1, {} } )
				nPosTV1 := Len(aRecsTV1)
			Endif

			aAdd( aRecsTV1[nPosTV1][2], { TV2->(Recno()), cIDApont } )

		Endif

	Next nAppCount

Return cXMLRet

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTI851VAP
Valida apontamentos.

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function MNTI851VAP(aRecsTV1)

	Local nAtivid
	Local nRecTV1

	Local aInconsTV1 := {}
	Local aInconsTV2 := {}

	Local cXMLRet    := ""
	Local cXMLImpOK  := ""
	Local lInconsAtv := .F.

	Default aRecsTV1 := {}

	Private aHeader := {}
	Private aCols   := {}
	Private n       := 1

	For nRecTV1 := 1 To Len(aRecsTV1)

		If Empty(aRecsTV1[nRecTV1][1])
			Loop
		Endif

		lInconsAtv := .F.
		MNT851PVAR() // Inicializa variaveis Private utilizadas durante o processo de validacao das apropriacoes (MNTA851)

		dbSelectArea("TV1")
		dbSetOrder(1)
		dbGoto( aRecsTV1[nRecTV1][1] )

		RegToMemory("TV1", .F.)

		aHeader := CabecGetD( "TV2",{} )
		aCols   := MakeGetD(	"TV2", TV1->TV1_EMPRES + TV1->TV1_CODBEM + DTOS(TV1->TV1_DTSERV) + TV1->TV1_TURNO + TV1->TV1_HRINI + TV1->TV1_HRFIM, aHEADER,;
            					"TV2->TV2_FILIAL == xFilial('TV2')  .And. TV2->TV2_EMPRES == TV1->TV1_EMPRES .And. TV2->TV2_CODBEM == TV1->TV1_CODBEM .And. " + ;
            					"TV2->TV2_DTSERV == TV1->TV1_DTSERV .And. TV2->TV2_TURNO  == TV1->TV1_TURNO  .And. TV2->TV2_PDIHRI == TV1->TV1_HRINI  .And. TV2->TV2_PDIHRF == TV1->TV1_HRFIM", , .F. )

		SetValuePD(M->TV1_CODBEM, M->TV1_DTSERV, aHeader, aCols, M->TV1_TURNO)

		aInconsTV1 := ValidAppts(.F.) // Verifica Inconsistencias [Cabecalho]
		aInconsTV2 := ValidAppts(.T.) // Verifica Inconsistencias

		// Adiciona erro na posicao de inconsistencia de todos os itens, caso o cabecalho das mesmas tenha alguma inconsistencia
		//If Len(aInconsTV1) > 0
		For nAtivid := 1 To Len(aInconsTV2)
			lInconsAtv := lInconsAtv .Or. Len(aInconsTV2[nAtivid]) > 0 	// Verifica se alguma atividade possui inconsistencia
			If Len(aInconsTV1) > 0
				aAdd( aInconsTV2[nAtivid], "## = Há erros no cabeçalho deste item.")			// Adiciona erro na atividade
			Endif
		Next nAtivid
		//Endif

		If lInconsAtv // Caso alguma atividade possua inconsistencias geradas durante as validacoes
			aAdd(aInconsTV1, "## = Uma ou mais atividades apresentam erros.")
		Endif

		cXMLImpOK += MNTI851ATU( aRecsTV1[nRecTV1], aHeader, aCols, aInconsTV1, aInconsTV2 )	// Efetua processo de inclusao

	Next nRecTV1

	// Retorno do InternalId do apontamento cadastrado | Lista de retorno por internalID
	cXMLRet := "<ListOfInternalId>"
	cXMLRet += If( !Empty(cXMLImpOK), cXMLImpOK, "" )
	cXMLRet += "</ListOfInternalId>"


Return cXMLRet

//---------------------------------------------------------------------
/*/{Protheus.doc} GetCodeByID
Retorna Codigo a partir do InternalId.

@param cInternalId
@param nPosCod

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function GetCodeByID(cInternalId, nPosCod)

	Local cKeyIntID := cInternalId
	Local aKeyIntID := {}

	Default nPosCod := 3

	If At(cInternalId, "|") > 0
		aKeyIntID := StrTokArr(cInternalId, "|")
		If Len(aKeyIntID) >= nPosCod
			cKeyIntID := aKeyIntID[nPosCod]
		Endif
	Endif

Return cKeyIntID

//---------------------------------------------------------------------
/*/{Protheus.doc} GetDateXml
Retorna valor tipo data a partir de uma string (XML).
Exemplo: 2013-07-19T08:30:00

@param cXmlDateTime

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function GetDateXml(cXmlDateTime)

	Local dDateXml := CToD("")
	Local cTimeXml := "00:00"
	Local nPosTime := 0

	Default cXmlDateTime := ""

	If !Empty(cXmlDateTime)
		nPosTime := At( "T", cXmlDateTime ) // Verifica posicao do indicador de tempo no formato DateTime

		If nPosTime > 0
			dDateXml := SToD( StrTran( SubStr(cXmlDateTime, 1, nPosTime - 1), "-", "" ) ) // Recupera Data
			cTimeXml := SubStr( cXmlDateTime, nPosTime + 1, 5 ) // Recupera Hora
		Endif
	Endif

Return { dDateXml, cTimeXml }

//---------------------------------------------------------------------
/*/{Protheus.doc} GetByBCode
Retorna dados do equipamento a partir do codigo de barras.
"T9_BARCODE+T9_FILIAL+T9_CODBEM"

@param cBarCode

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function GetByBCode(cBarCode)

	Local nOrdBarCode := NGRETORDEM("ST9", "T9_BARCODE+T9_FILIAL+T9_CODBEM", .F.)
	Local aEquip      := { Space(TamSx3("T9_CODBEM")[1]), Space(TamSx3("T9_PLACA")[1]) }

	If !Empty(nOrdBarCode) .And. !Empty(cBarCode)
		dbSelectArea("ST9")
		dbSetOrder(nOrdBarCode)
		If dbSeek(cBarCode + xFilial("ST9")) // dbSeek( If(NGSx2Modo("ST9") == "C", xFilial("ST9"), cFilXML) + cBarCode)
			aEquip[1] := ST9->T9_CODBEM
			aEquip[2] := ST9->T9_PLACA
		EndIf
	Endif

Return aEquip

//---------------------------------------------------------------------
/*/{Protheus.doc} GetTurnXML
Retorna turno referente ao periodo repassado.

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function GetTurnXML(cCodBem, dDataIni, cCalend)

	Local cTurnXML := NGSeek("ST9", cCodBem, 1, "T9_CALENDA")
	Local nDowDate := Dow(dDataIni)

	Local aCalend  := {}
	Local cHrExpIni
	Local cHrExpFim

	Local aTurnXML := {}

	Default cCalend := ""

	If !Empty(cCalend)
		cTurnXML := cCalend
	EndIf

	If Empty(cTurnXML) .Or. Empty( aCalend := aClone( NGCALENDAH(cTurnXML) ) ) .Or. nDowDate == 0
		Return {}
	Endif

	If !Empty(aCalend[nDowDate][2])
		cHrExpIni := aCalend[nDowDate][2][1][1]
		cHrExpFim := aCalend[nDowDate][2][Len(aCalend[nDowDate][2])][2]
		aTurnXML  := { cHrExpIni, cHrExpFim }
	EndIf

Return { cTurnXML, aTurnXML }

//---------------------------------------------------------------------
/*/{Protheus.doc} SetValuePD
Dados Parte Diara Atual.

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function SetValuePD(cCodBem, dDataIni, aHeader, aCols, cCalend)

	Local nPosAtv := aScan(aHeader, {|x| Upper(AllTrim(x[2])) == "TV2_CODATI" } )
	Local nPosTHr := aScan(aHeader, {|x| Upper(AllTrim(x[2])) == "TV2_TOTHOR" } )
	Local nPosHrI := aScan(aHeader, {|x| Upper(AllTrim(x[2])) == "TV2_HRINI"  } )
	Local nPosHrF := aScan(aHeader, {|x| Upper(AllTrim(x[2])) == "TV2_HRFIM"  } )
	Local nPosHrm := aScan(aHeader, {|x| Upper(AllTrim(x[2])) == "TV2_CONTAD" } )

	Local aTurno  := GetTurnXML(cCodBem, dDataIni, cCalend)

	Local nAtivid, cAliasQry, aOldArea

	Local aInicio	:= {}
	Local aFim 		:= {}

	Private aTotHoras  := { 0, 0, 0, 0, 0 } // Totalizador de horas das atividades: Manutencao, Trabalhadas, Chuva, Planejamento, Expediente

	If !Empty(aTurno[2])
		M->TV1_HREXI := aTurno[2][1]
		M->TV1_HREXF := aTurno[2][2]
	Else
		M->TV1_HREXI := "00:00"
		M->TV1_HREXF := "00:00"
	Endif

	// Transforma as Horas 00:00 e 24:00 do Expediente
	If M->TV1_HREXI == "24:00"
		M->TV1_HREXI := "00:00"
	EndIf

	If M->TV1_HREXF == "24:00"
			M->TV1_HREXF := "23:59"
	EndIf

	//M->TV1_HRINI  := M->TV1_HREXI // MTOH( Min(HTOM(aCols[1][nPosHrI])         , HTOM(M->TV1_HREXI) ) )
	//M->TV1_HRFIM  := M->TV1_HREXF // MTOH( Max(HTOM(aCols[Len(aCols)][nPosHrF]), HTOM(M->TV1_HREXF) ) )

	// Agrupa hora das atividades conforme tipo da atividade
	For nAtivid := 1 To Len(aCols)
		AddTotal( aCols[nAtivid][nPosAtv], aCols[nAtivid][nPosTHr] )
	Next nAtivid

	// Atualiza total de horas conforme tipo de atividade
	M->TV1_HRATRA := NTOH(aTotHoras[1]) // Trabalhadas
	M->TV1_HRACHU := NTOH(aTotHoras[2]) // Chuva
	M->TV1_HRAMNT := NTOH(aTotHoras[3]) // Manutencao
	M->TV1_HRAPLA := NTOH(aTotHoras[4]) // Planejamento

	// Calcula tempo de expediente baseado no inicio e fim do turno
	M->TV1_HRAEXP := NGCALCHCAR(	M->TV1_DTSERV																,;
											M->TV1_HRINI 																,;
											M->TV1_DTSERV + If( M->TV1_HRFIM < M->TV1_HRINI , 1, 0 )	,;
											M->TV1_HRFIM 															 	 ;
										 )

	If SuperGetMV( "MV_NGPARCO",.F.,"N" ) == "S"

		// Atualizar o contador Fim na Parte diária quanto existir mais de uma atividade no dia.

		aInicio	:= GetTv1(TV1->TV1_FILIAL, TV1->TV1_EMPRES, TV1->TV1_CODBEM,TV1->TV1_DTSERV, 1)
		aFim	:= GetTv1(TV1->TV1_FILIAL, TV1->TV1_EMPRES, TV1->TV1_CODBEM,TV1->TV1_DTSERV, 2)

		M->TV1_HRINI    := aInicio	[1]
		M->TV1_CONINI 	:= aInicio	[2]
		M->TV1_HRFIM	:= aFim		[1]
		M->TV1_CONFIM	:= aFim		[2]

		//Atualiza o registro anterior

		cAliasQry := GetNextAlias()

		cQuery := " SELECT * "
		cQuery += " FROM " + RetSQLName("TV1")
		cQuery += " WHERE TV1_FILIAL = '" +TV1->TV1_FILIAL+ "' AND TV1_EMPRES = '" +TV1->TV1_EMPRES+ "'"
		cQuery += " AND  TV1_CODBEM = '" +TV1->TV1_CODBEM+ "' AND D_E_L_E_T_<>'*' "
		cQuery += " AND  TV1_DTSERV || TV1_HRINI < '" + DtoS(TV1->TV1_DTSERV) + TV1->TV1_HRINI +"'"
		cQuery += " ORDER BY (TV1_DTSERV || TV1_HRINI) DESC "

		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		dbGoTop()

		aOldArea  := TV1->( GetArea() )

		dbSelectArea("TV1")
		dbSetOrder(1) //TV1_FILIAL+TV1_EMPRES+TV1_CODBEM+DTOS( TV1_DTSERV )+TV1_TURNO+TV1_HRINI+TV1_HRFIM
		If dbSeek((cAliasQry)->TV1_FILIAL + (cAliasQry)->TV1_EMPRES + (cAliasQry)->TV1_CODBEM + ;
			(cAliasQry)->TV1_DTSERV + (cAliasQry)->TV1_TURNO + (cAliasQry)->TV1_HRINI + (cAliasQry)->TV1_HRFIM )

			If M->TV1_CONINI != (cAliasQry)->TV1_CONFIM
				Reclock("TV1",.F.)
				TV1->TV1_CONFIM := M->TV1_CONINI
				MsUnLock("TV1")
			EndIf
		EndIf
		(cAliasQry)->(dbCloseArea())
		RestArea( aOldArea )
	EndIf

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} ValidAppts
Consiste apontamento.

@param lAtividades

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function ValidAppts(lAtividades)

	Local aAreaSM0    := {}
	Local aIncons     := {} // Array de inconsistencia (Return)
	Local aInconsAtv  := {}
	Local nAtivid

	Default lAtividades := .F.

	If !lAtividades // Se nao for o processo de validacao das atividades, cabecalho

		// ------------------------------------------------------------
		// Consistindo Parte Diaria
		// ------------------------------------------------------------

		dbSelectArea("SM0")

		// Verifica se empresa e filial sao validas
		If ValidEmp(TV1->TV1_EMPRES + TV1->TV1_FILIAL)

			aIncons := GetPartD()

		Else

			aAreaSM0 := SM0->(GetArea())

			dbSelectArea("SM0")
			dbSetOrder(1)
			If dbSeek(TV1->TV1_EMPRES)
				aAdd(aIncons, "01 = Filial Inválida.") // "01 = Filial Inválida."
			Else
				aAdd(aIncons, "02 = Empresa Inválida.") //"02 = Empresa Inválida."
			EndIf

			RestArea(aAreaSM0)

		Endif

		aIncons := OrdIncons(aIncons)

	ElseIf lAtividades

		// ------------------------------------------------------------
		// Consistindo Atividades da Parte Diaria
		// ------------------------------------------------------------

		aInconsAtv := VrfAtvGD(aCols)

		For nAtivid := 1 To Len(aInconsAtv)
			aInconsAtv[nAtivid] := OrdIncons(aInconsAtv[nAtivid])
		Next nAtivid

	EndIf

Return If(!lAtividades, aIncons, aInconsAtv)

//---------------------------------------------------------------------
/*/{Protheus.doc} OrdIncons
Ordena inconsistencias.

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function OrdIncons(aArrayIncons)
Return aSort( aArrayIncons, , , {|x,y|	SubStr(x, 1, 2) < ;
													SubStr(y, 1, 2) } )

//---------------------------------------------------------------------
/*/{Protheus.doc} GetPartD
Consiste apontamento.

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function GetPartD()

	Local aOldReadV := ReadVar()

	Local aCampos   := {}
	Local aIncLinGd := {}
	Local aIncons   := {}

	Local cMCampo
	Local nFld

	aCampos := NGCAMPNSX3("TV1", {} , , , .T.)

	// Verifica validacoes de campos
	For nFld := 1 To Len(aCampos)

		cMCampo    	:= "M->" + aCampos[nFld]
		__ReadVar  	:= cMCampo

		aIncLinGd := MNT851VLCP(aCampos[nFld], .F.)

		If !Empty(aIncLinGd)
			aAdd( aIncons, "[" + aIncLinGd[1] + "] = " + aIncLinGd[2] )
		Endif

	Next nFld

	__ReadVar := aOldReadV

Return aIncons

//---------------------------------------------------------------------
/*/{Protheus.doc} VrfAtvGD
Consiste apontamento.

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function VrfAtvGD(aCols)

	Local aIncLinGd := {}
	Local aIncons   := {}
	Local nLine, nFld

	aInconsAtv := Array( Len(aCols) )
	n          := 1

	dbSelectArea("TV2")

	For nLine := 1 To Len(aCols)

		If aTail(aCols[nLine]) // Apenas as nao deletadas
			Loop
		Endif

		aIncons   := {}
		aIncLinGd := {}
		n         := nLine

		RegToMemory("TV2", .T.)

		// Verifica validacoes de campos
		For nFld := 1 To Len(aHeader)

			&("M->" + aHeader[nFld][2]) := aCols[nLine][nFld]

			If !Empty( aIncLinGd := MNT851VLGD(aHeader[nFld][2], .F.) )
				aAdd( aIncons, "[" + aIncLinGd[1] + "] = " + aIncLinGd[2] )
			Endif

		Next nFld

		If !Empty( aIncLinGd := MNT851LIOK(.F.) )
			aAdd( aIncons, "[" + aIncLinGd[1] + "] = " + aIncLinGd[2] )
		EndIf

		aInconsAtv[nLine] := aClone(aIncons)

	Next nLine

Return aInconsAtv

//---------------------------------------------------------------------
/*/{Protheus.doc} ValidEmp
Valida empresa.

@param cVerEmp Empresa a ser validada.

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function ValidEmp(cVerEmp)

	Local lValidOK := .T.
	Local aArea    := GetArea()
	Local aAreaSM0 := SM0->(GetArea())

	dbSelectArea("SM0")
	dbSetOrder(1)
	lValidOK := dbSeek(cVerEmp)

	RestArea(aAreaSM0)
	RestArea(aArea)

Return lValidOK

//---------------------------------------------------------------------
/*/{Protheus.doc} AddTotal
Calcula as Horas das Atividades.

@author Wagner S. de Lacerda
@since 04/08/2011
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function AddTotal(cAtividade, cTotHoras)

	Local nHoraAtv := 0

	dbSelectArea("TV0")
	dbSetOrder(1)
	If dbSeek( xFilial("TV0") + cAtividade )

		nHoraAtv := HTON(cTotHoras)

		If TV0_TIPHOR == "1"     // Trabalhada
			aTotHoras[1] += nHoraAtv

		ElseIf TV0_TIPHOR == "2" // Chuva
			aTotHoras[2] += nHoraAtv

		ElseIf TV0_TIPHOR == "3" // Manutencao
			aTotHoras[3] += nHoraAtv

		ElseIf TV0_TIPHOR == "4" // Planejamento
			aTotHoras[4] += nHoraAtv

		EndIf

	EndIf

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTI851EX
Exclui apropriacao conforme InternalId repassado.

@param cIDApont InternalId do Apontamento/Apropriacao.

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function MNTI851EX(cInternalIdApp)

	Local cIDApont := AllTrim( CFGA070Int( cRefProduct, "TV2", "TV2_CODBEM" , cInternalIdApp  ) )
	Local cPKeyTV1 := ""
	Local cSeekID  := ""

	If Empty(cIDApont)
		Return
	Endif

	cSeekID := &( StrTran( cIDApont, "|", "+" ) )

	dbSelectArea("TV2")
	dbSetOrder(1)
	If dbSeek( cSeekID )

		cPKeyTV1 := &( "TV2_FILIAL+TV2_EMPRES+TV2_CODBEM+DTOS(TV2_DTSERV)+TV2_TURNO+TV2_PDIHRI+TV2_PDIHRF" )

		RecLock("TV2", .F.)
		dbDelete()
		TV2->(MsUnLock())

	Endif

	dbSelectArea("TV2")
	dbSetOrder(1)
	If !dbSeek( cPKeyTV1 )

		// Apropriacao Diaria
		dbSelectArea("TV1")
		dbSetOrder(1)
		If dbSeek( cPKeyTV1 )

			// Atualiza/Acerta contadores conforme a exclusao da apropriação em questão
			MNTI851EXC("TV1", TV1->(Recno()), 5)

			dbSelectArea("TV1")
			RecLock("TV1", .F.)
			dbDelete()
			TV1->(MsUnLock())

		Endif

	Endif

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTI851EXC
Programa de exclusão de Atividade Diária.

@author Evaldo Cevinscki Jr.
@since 11/05/2010
@version P11
@return true ou false conforme validação
/*/
//---------------------------------------------------------------------
Static Function MNTI851EXC(cAlias, nRecno, nOpc)

	Local i, nRet := 1
	Local vVDadoE := { TV1->TV1_CODBEM, TV1->TV1_DTSERV, TV1->TV1_HRINI, TV1->TV1_HRFIM }

	Local aRetTPN := NgFilTPN( TV1->TV1_CODBEM, TV1->TV1_DTSERV, TV1->TV1_HRINI )
	Local cFilTPN := aRetTPN[1]
	Local aAreaTV1 := {}

	dbSelectArea( "TV1" )
	aAreaTV1 := GetArea()

	If cFilTPN = " "
		cFilTPN := TV1->TV1_FILIAL
	EndIf

	// Referentes ao primeiro contador
	aARALTC :=  {	'STP','STP->TP_FILIAL','STP->TP_CODBEM',;
   	            'STP->TP_DTLEITU','STP->TP_HORA','STP->TP_POSCONT',;
						'STP->TP_ACUMCON','STP->TP_VARDIA','STP->TP_VIRACON' }

	aARABEM := { 	'ST9','ST9->T9_POSCONT','ST9->T9_CONTACU', ;
   	          	'ST9->T9_DTULTAC','ST9->T9_VARDIA' }

	For i := 1 To 2

	    dbSelectArea( aARALTC[1] )
	    dbSetOrder( 5 )
	    If dbSeek( xFilial( aARALTC[1],cFilTPN ) + vVDadoE[1] + DTOS( vVDadoE[2] ) + If( i == 1,vVDadoE[3],vVDadoE[4] ) )

		    nRECNSTP := Recno()
	      	lULTIMOP := .T.
	      	nACUMFIP := 0
	      	nCONTAFP := 0
	      	nVARDIFP := 0
	      	dDTACUFP := CTOD( "  /  /  " )
	      	cHRACU   := "  :  "
	      	dbSkip( -1 )
		   If !EoF() .And. !BoF() .And. &( aARALTC[2]) = xFilial(aARALTC[1],cFilTPN ) .And. ;
		    	&( aARALTC[3] ) == vVDadoE[1]

				nACUMFIP := &( aARALTC[7] )
				dDTACUFP := &( aARALTC[4] )
				nCONTAFP := &( aARALTC[6] )
				nVARDIFP := &( aARALTC[8] )
				cHRACU   := &( aARALTC[5] )

			EndIf

			DbGoTo( nRECNSTP )

			nACUMDEL := STP->TP_ACUMCON

			dbSelectArea( aARALTC[1] )
			RecLock( aARALTC[1],.F. )
			DbDelete()
			MsUnLock( aARALTC[1] )

			MNTA875ADEL( vVDadoE[1],vVDadoE[2],If( i == 1,vVDadoE[3],vVDadoE[4]),1,cFilTPN,cFilTPN )

		EndIf
	Next i

	RestArea( aAreaTV1 )

Return

//---------------------------------------------------------------------
/*/{Protheus.doc} MNTI851ATU
Inclui apropriação conforme dados recebidos.
PK TV1 : 'TV1_FILIAL+TV1_EMPRES+TV1_CODBEM+DTOS(TV1_DTSERV)+TV1_TURNO+TV1_HRINI+TV1_HRFIM'
PK TV2 : 'TV2_FILIAL+TV2_EMPRES+TV2_CODBEM+DTOS(TV2_DTSERV)+TV2_TURNO+TV2_PDIHRI+TV2_PDIHRF+TV2_HRINI+TV2_CODATI'

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function MNTI851ATU( aRecTV1, aHeader, aCols, aInconsTV1, aInconsTV2 )

	Local cXMLRet := ""
	Local cValueExt
	Local nAtivid
	Local cHorIniTV1
	Local cHorFimTV1

	Local nColumn
	Local cValCol

	Local nPosTV2

	Local aActivity := {}

	//-------------------------------------
	// Grava Parte Diaria
	//-------------------------------------

	dbSelectArea("TV1")
	dbSetOrder(1)
	dbGoTo( aRecTV1[1] )

	cHorIniTV1 	:= TV1->TV1_HRINI
	cHorFimTV1 	:= TV1->TV1_HRFIM

	RecLock("TV1", .F.)

	For nColumn := 1 To FCount()
		cValCol := "M->" + FieldName(nColumn)
//		If cValCol != "M->TV1_CONINI"
			FieldPut( nColumn, &(cValCol) )
//		EndIf
	Next nColumn

	TV1->TV1_FILIAL := xFilial("TV1")
	TV1->TV1_EMPRES := cEmpAnt
	TV1->TV1_MSGERR := GetIncons(aInconsTV1)
	TV1->TV1_INDERR := If( !Empty(TV1->TV1_MSGERR), "1", "2" )

	TV1->(MsUnlock())

  	// Grava Contadores - mesma funcinoalidade do OAS1A003
  	If TV1->TV1_INDERR == "2"
		NGTRETCON(TV1->TV1_CODBEM,TV1->TV1_DTSERV,TV1->TV1_CONINI,TV1->TV1_HRINI,1,,,"C")
		If TV1->TV1_DTSERV < dDataBase
			NGTRETCON(TV1->TV1_CODBEM,TV1->TV1_DTSERV,TV1->TV1_CONFIM,TV1->TV1_HRFIM,1,,,"C")
		ElseIf TV1->TV1_DTSERV == dDataBase .And. TV1->TV1_HRFIM <= Time()
			NGTRETCON(TV1->TV1_CODBEM,TV1->TV1_DTSERV,TV1->TV1_CONFIM,TV1->TV1_HRFIM,1,,,"C")
		EndIf
	Endif

	//-------------------------------------
	// Grava Atividades
	//-------------------------------------

	nPosAtv  := aScan(aHeader, {|x| Upper(AllTrim(x[2])) == "TV2_CODATI"} )
	nPosHIni := aScan(aHeader, {|x| Upper(AllTrim(x[2])) == "TV2_HRINI" } )

	For nAtivid := 1 To Len(aCols)

	  	dbSelectArea("TV2")
		dbSetOrder(1)
		If dbSeek(	xFilial("TV2")					+;
						TV1->TV1_EMPRES				+;
						TV1->TV1_CODBEM				+;
						DTOS(TV1->TV1_DTSERV)		+;
						TV1->TV1_TURNO					+;
						cHorIniTV1						+;
						cHorFimTV1						+;
						aCols[nAtivid][nPosHIni]	+;
						aCols[nAtivid][nPosAtv] 	 ;
					 )

			RecLock("TV2",.F.)

			For nColumn := 1 To FCount()
				nPosCpo := aScan(aHeader, {|x| Upper(AllTrim(x[2])) == Upper(AllTrim(FieldName(nColumn))) } )
				If nPosCpo > 0
					FieldPut( nColumn, aCols[nAtivid][nPosCpo] )
				Endif
			Next nColumn

			TV2->TV2_FILIAL := TV1->TV1_FILIAL
			TV2->TV2_EMPRES := TV1->TV1_EMPRES
			TV2->TV2_CODBEM := TV1->TV1_CODBEM
			TV2->TV2_DTSERV := TV1->TV1_DTSERV
			TV2->TV2_TURNO  := TV1->TV1_TURNO
			TV2->TV2_PDIHRI := TV1->TV1_HRINI
			TV2->TV2_PDIHRF := TV1->TV1_HRFIM
			TV2->TV2_MSGERR := GetIncons(aInconsTV2[nAtivid])
			TV2->TV2_INDERR := If( !Empty(TV2->TV2_MSGERR), "1", "2" )

			TV2->(MsUnlock())

			If ( nPosTV2 := aScan( aRecTV1[2], {|x| x[1] == TV2->( Recno() ) } ) ) > 0

				cValueExt :=	TV2->TV2_EMPRES + "|" + TV2->TV2_FILIAL + "|" + TV2->TV2_EMPRES + "|" + TV2->TV2_CODBEM + "|" + DTOS(TV2->TV2_DTSERV)	+ "|" +  TV2->TV2_SEQREL
									//TV2->TV2_TURNO  + "|" + TV2->TV2_PDIHRI + "|" + TV2->TV2_PDIHRF + "|" + TV2->TV2_HRINI

				CFGA070Mnt( cRefProduct, "TV2", "TV2_CODBEM", cValueExt, aRecTV1[2][nPosTV2][2], .F., 1 )


				cXMLRet += "   <InternalId>"																		// Tipo de retorno de InternalID
				cXMLRet += "      <Name>"        + "Appointment" 				+ "</Name>"				// Nome da Entidade detentora dos internalIDs
				cXMLRet += "      <Origin>"      + aRecTV1[2][nPosTV2][2]	+ "</Origin>"			// Valor do internalID no sistema de origem
				cXMLRet += "      <Destination>" + cValueExt						+ "</Destination>"	// Valor do internalID no sistema de destino
				cXMLRet += "   </InternalId>"

			Endif

		Endif

	Next nAtivid

Return cXMLRet

//---------------------------------------------------------------------
/*/{Protheus.doc} GetIncons
Estrutura inconsistencias encontradas para uma string.

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function GetIncons(aIncons)

	Local cInconsXML := ""
	Local nIncons

	Default aIncons := {}

	For nIncons := 1 To Len(aIncons)
		cInconsXML += If( nIncons <> 1, CRLF, "" )

		cInconsXML += Replicate("#", 15) + CRLF
		cInconsXML += aIncons[nIncons]   + CRLF
		cInconsXML += Replicate("#", 15) + CRLF
	Next nIncons

Return cInconsXML

//---------------------------------------------------------------------
/*/{Protheus.doc} GetEmpDePara

@author Hugo R. Pereira
@since 12/06/13
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function GetEmpDePara(cEmp, cFil)

	Local aEmpFil := {}
	Local cRefer  := "RM"

	dbSelectArea("XXD")
	dbSetOrder(1)
	If dbSeek( Padr( cRefer, Len(XXD->XXD_REFER) ) + Padr(cEmp, Len(XXD->XXD_COMPA)) + Padr(cFil, Len(XXD->XXD_BRANCH)) )
		aAdd(aEmpFil, XXD->XXD_EMPPRO)
		aAdd(aEmpFil, XXD->XXD_FILPRO)
	Endif

Return aEmpFil
//---------------------------------------------------------------------
/*/{Protheus.doc} GetTv1

@author Hamilton Pereira Soldati
@since 11/11/14
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Function GetTv1( cFil, cEmpresa, cCodbem, dData, ntipo )

Local cAliasQry
Local aValTV1 :={}

	cAliasQry := GetNextAlias()

	cQueryTV1 := " SELECT TV2_FILIAL, TV2_EMPRES, TV2_CODBEM, TV2_DTSERV,  TV2_HRINI, TV2_HRFIM, TV2_CONTAD"
	cQueryTV1 += " FROM " + RetSQLName("TV2")
	cQueryTV1 += " WHERE TV2_FILIAL = '" + cFil + "' AND TV2_EMPRES = '" +cEmpresa+ "'"
	cQueryTV1 += " AND  TV2_CODBEM = '" +cCodbem+ "' AND D_E_L_E_T_<>'*' "
	cQueryTV1 += " AND  TV2_DTSERV  = '" + DtoS(dData) +" '"
	cQueryTV1 += " ORDER BY TV2_HRINI "
	If nTipo == 2
		cQueryTV1 += " DESC"
	EndIf
	cQueryTV1 := ChangeQuery(cQueryTV1)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQueryTV1),cAliasQry, .F., .T.)

	dbSelectArea(cAliasQry)

	If nTipo == 2
		aAdd(aValTV1, (cAliasQry)->TV2_HRFIM)
		aAdd(aValTV1, (cAliasQry)->TV2_CONTAD)
	Else
		aAdd(aValTV1, (cAliasQry)->TV2_HRINI)
		aAdd(aValTV1, (cAliasQry)->TV2_CONTAD)
	EndIf

	(cAliasQry)->(dbCloseArea())

Return aValTV1
