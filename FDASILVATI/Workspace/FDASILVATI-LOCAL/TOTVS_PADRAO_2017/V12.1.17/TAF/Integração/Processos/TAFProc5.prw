#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

#DEFINE TAMMAXXML 075000  //Tamanho Maximo do XML
#DEFINE TAMMSIGN  004000  //Tamanho médio da assinatura 

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFProc5 
Chama rotina responsavel por verificar os registros que devem ser 
Consultados
      
@return Nil 

@author Evandro dos Santos Oliveira
@since 07/11/2013 - Alterado 18/05/2015
@version 1.0
@obs - Rotina separada do fonte TAFAINTEG e realizado tratamentos especificos
		para a utilização do Job5 realizando a chamada individualmente e utilizando
		o schedDef para a execução no schedule.
/*/
//----------------------------------------------------------------------------  
Function TAFProc5(lPrepare, cEmp, cFil)

	Local lJob as logical
	Local lEnd as logical
	
	lEnd := .F.
	
	If lPrepare
		RpcSetType(3)
		RpcSetEnv(cEmp, cFil)
	EndIf
	
	lJob := IsBlind()
	If TAFAtualizado(!lJob)
		TafConOut('Rotina de Transmissão de eventos e-Social - Empresa: ' + cEmpAnt + ' Filial: ' + cFilAnt)
	
		If lJob
			TAFProc5TSS(lJob,,,,,@lEnd)
		Else
			Processa( {||TAFProc5TSS(lJob,,,,,@lEnd)}, "Aguarde...", "Executando rotina de Transmissão",  )
		EndIf
	
		If lEnd .And. !lJob
			MsgInfo("Processo finalizado.")
		EndIf
	EndIf
	
	If lPrepare
		RpcClearEnv()
	EndIf
		
Return Nil 

//---------------------------------------------------------------------------
/*/{Protheus.doc} TAFProc5Tss 
Processo responsavel por verificar os registros que devem ser consultados no
TSS.

Alteração: Evandro dos Santos
Data: 05/04/2016 
Descrição: - Alterado a forma de geração dos registros, para a rotina possibilitar
a geração de XMLs em disco, foram incluidos uma série de parâmetros que permitem 
a geração de layouts especificos e filtros por status, recno e Id.
- Alterado a Origem do array dos layouts, antes os mesmos eram baseados no array 
aTafSocial deste fonte, agora os layouts considerados são os especificados no
fonte TAFROTINAS.

@param	lJob - Flag para Identificação da chamada de Função por Job
@param 	aEvtsESoc 	- Array com os Eventos a serem considerados, quando vazio são considerados 
		todos os eventos contidos no TAFROTINAS. 
		Obs: Quando informados os eventos devem seguir a mesma estrutura dos eventos e-Social
		contidos no TAFROTINAS.
@param 	cStatus - Status dos eventos que devem ser transmitidos, quando vazio  o sistema usa o 0 
        para tranmissão e o 2 para consulta; o parâmetro pode conter mais de 1 status par isso
        passar os status separados por virgula ex: "1,3,4"	
@param aIdTrab - Array com o Id dos trabalhadores (para filtro dos eventos que tem relação com o 
	    trabalhador)
@param cRecNos - Filtra os registro pelo RecNo do Evento, pode ser utilizado um range de recnos
		ex;"1,5,40,60"
@param lEnd - Verifica o fim do processamento(variável referenciada) 
@param cMsgRet - Mensagem de retorno do WS (referência)
@param aFiliais - Array de Filiais
@param dDataIni	-> Data Inicial dos eventos
@param dDataFim	-> Data Fim dos dos eventos    
@param lEvtInicial -> Informa se o parâmetro de evento inicial foi marcado. (** Descontinuado)	
@param lCommit -> Indica se será comitado na tabela
@param cIdEnt -> Id da Entidade
@param oProcess -> Objeto FWNewProcess

@return Nil 

@author Evandro dos Santos Oliveira
@since 07/11/2013
@version 1.0
/*/
//---------------------------------------------------------------------------    
Function TAFProc5Tss(lJob, aEvtsESoc, cStatus, aIdTrab, cRecNos, lEnd, cMsgRet,aFiliais,dDataIni,dDataFim,lEvtInicial,lCommit,cIdEnt,oProcess)

Local nTopSlct 		as numeric
Local cQry			as char
Local cMaxRegs 		as char
Local lMultSts 		as logical
Local nX,nY	 		as numeric
Local nQtdRegs		as numeric
Local cFunction		as char
Local cAliasRegs	as char
Local cXml			as char
Local cMsg			as char
Local cAliasTb  	as char
Local cLayout		as char
Local cIdTrab		as char
Local lEvtTrb		as logical
Local cId			as char
Local cTabOpen		as char
Local cRegNode		as char
Local nByteXML		as numeric
Local oXml			as object
Local cMsgProc   	as char
Local aRetorno		as array
Local cAmbte		as char
Local cBancoDB 		as char
Local cUrl			as char
Local cCheckURL		as char
Local cLog			as char
Local cTimeProc		as char
Local cIdThread		as char
Local lAllEventos	as logical
Local nQtdPorLote	as numeric
Local nItem			as numeric
Local aXmls			as array
Local cAlsEvt		as char 
Local lTransFil	 	as logical 
Local lNewProcess   as logical 
Local aRetConsulta  as array
Local nQtdLote		as numeric 
Local nLote			as numeric 

Default cStatus 	:= ""
Default aEvtsESoc	:= {}
Default aIdTrab 	:= {}
Default cRecNos		:= ""
Default cMsgRet 	:= ""
Default lEnd		:= .T.
Default dDataIni	:= dDataBase
Default dDataFim	:= dDataBase
Default lCommit		:= .T.
Default cIdEnt		:= ""
Default oProcess	:= Nil 

nTopSlct 		:= 999999
cQry			:= ""
cMaxRegs 		:= ""
lMultSts 		:= .F.
nX		 		:= 0
nY		 		:= 0
nQtdRegs		:= 0
cFunction		:= ""
cAliasRegs		:= GetNextAlias()
cXml			:= ""
cMsg			:= ""
cAliasTb  		:= ""
cLayout			:= ""
cIdTrab			:= ""
lEvtTrb			:= .F.
cId				:= ""
cTabOpen		:= ""
cRegNode		:= ""
nByteXML		:= 0
oXml			:= Nil 
cMsgProc   		:= ""
aRetorno		:= {}
cAmbte			:= SuperGetMv('MV_TAFAMBE',.F.,"2")
cBancoDB 		:= Upper(AllTrim(TcGetDB()))
cUrl			:= GetMv("MV_TAFSURL")
cTimeProc		:= Time() 
cIdThread	 	:= StrZero(ThreadID(), 10 )
nQtdPorLote		:= 50
aXmls			:= {}
nItem 			:= 0
nQtdLote  		:= 0 
nLote 			:= 0

cAlsEvt			:= ""

lTransFil	 	:= .F.
lNewProcess		:= .F. 
aRetConsulta    := {}

If ValType(oProcess) == "O"
	lNewProcess := .T. // Informa que a barra de processamento é um MsNewProcess
	oProcess:IncRegua1("Consultando registros no Servidor TSS ... ")
EndIf 

If Empty(AllTrim(cUrl))
	If lJob
		If FindFunction("TafConOut")
			TafConOut("O parâmetro MV_TAFSURL não está preenchido")
		Else
			ConOut("O parâmetro MV_TAFSURL não está preenchido")
		EndIf
	Else
		cMsgRet := "O parâmetro MV_TAFSURL não está preenchido"
	EndIf
Else

	If FindFunction("TAFTransFil")
		lTransFil := TAFTransFil(lJob)
	EndIf 

	If Empty(cIdEnt)

		If !("TSSWSSOCIAL.APW" $ Upper(cUrl)) 
			cCheckURL := cUrl
			cUrl += "/TSSWSSOCIAL.apw"
		Else
			cCheckURL := Substr(cUrl,1,Rat("/",cUrl)-1)
		EndIf	

		If TAFCTSpd(cCheckURL,,,@cMsgRet)
			cIdEnt := TAFRIdEnt(lTransFil) 
		Else
			If lJob
				If FindFunction("TafConOut")
					TafConOut("Não foi possivel conectar com o servidor TSS")
					TafConOut(cMsgRet)
				Else
					ConOut("Não foi possivel conectar com o servidor TSS")
					COnOut(cMsgRet)
				EndIf 
			Else
				If Empty(AllTrim(cMsgRet))
					cMsgRet := "Não foi possivel conectar com o servidor TSS"
				EndIf 
			EndIf
		EndIf

	EndIf
	
	If !Empty(cIdEnt)

		If lJob
			cLog := "* Inicio Consulta TAFProc5 TheadId: " + cIdThread + " - Data de Inicio: " + DTOC(dDataBase) + " - " + cTimeProc
			If FindFunction("TafConOut")
				TafConOut(cLog)
			Else
				ConOut(cLog)
			EndIf
		EndIf

		cStatus 	:= IIf(Empty(cStatus),'2',cStatus)
		lAllEventos	:= Empty(aEvtsESoc) //Quando não vem eventos selecionados devo considerar todos por que não houve marcação no browse
		
		// Tratamento para funcionalidade via Job/Schedule 
		If !lJob                        
		//	ProcRegua(Len(aEvtsESoc))	
		EndIf 
		
		cMsgProc := "Verificando itens transmitidos para o RET. "

		If lJob
			cQry := TAFQryXMLeSocial(cBancoDB,nTopSlct,,cStatus,aEvtsESoc,aIdTrab,cRecNos, cMsgProc,,aFiliais,,lJob,,lCommit)
		Else
			cQry := TAFQryMonTSS(cBancoDB,nTopSlct,,cStatus,aEvtsESoc,aIdTrab,cRecNos, cMsgProc,,aFiliais,lAllEventos,dDataIni,dDataFim)
		EndIf
		
		cQry := ChangeQuery(cQry) 

		TcQuery cQry New Alias (cAliasRegs)
		Count To nQtdRegs

		nQtdLote := Ceiling(nQtdRegs/nQtdPorLote)

		If lJob
			If FindFunction("TafConOut")
				TafConOut("Quantidade de Lotes a serem enviados: " + AllTrim(Str(nQtdLote)))
			Else
				ConOut("Quantidade de Lotes a serem enviados: " + AllTrim(Str(nQtdLote)))
			EndIf
		EndIf

		If lNewProcess 
			oProcess:SetRegua2(nQtdLote)
		EndIf 

		If nQtdRegs > 0
			(cAliasRegs)->(dbGoTop())	
			While (cAliasRegs)->(!Eof())
			
				cAlsEvt := Alltrim( ( cAliasRegs )->ALIASEVT )
			
				If TAFAlsInDic( cAlsEvt )
				
					cFunction := AllTrim( (cAliasRegs)->FUNCXML )
					
					If !(cAlsEvt $ cTabOpen)
						dbSelectArea(cAlsEvt)
						cTabOpen += "|" + cAlsEvt
					EndIf
					
					( cAlsEvt )->( dbGoTo( ( cAliasRegs )->RECTAB ) )
					
					cId := AllTrim ( STRTRAN( ( cAliasRegs )->LAYOUT , "-" , "" ) ) + AllTrim( ( cAliasRegs )->ID ) + AllTrim( ( cAliasRegs )->VERSAO )
					aAdd( aXmls , { "" , cId , ( cAliasRegs )->RECTAB , AllTrim( ( cAliasRegs )->LAYOUT ) , cAlsEvt, ( cAliasRegs )->FILIAL } )
					nItem++

					If nItem == nQtdPorLote
						aRetorno := TAFConRg(aXmls,cAmbte,,cUrl,lJob,cIdEnt,lNewProcess,oProcess,nQtdLote,@nLote)
						Aadd( aRetConsulta, aClone(aRetorno))
	
						aSize(aRetorno,0)
						aSize(aXmls,0)
						nItem := 0
					EndIf

				EndIf
				(cAliasRegs)->(dbSkip())
			EndDo

			// Se houver, adiciono o residuo no array de lote
			If Len(aXmls) > 0
				aRetorno := TAFConRg(aXmls,cAmbte,,cUrl,lJob,cIdEnt,lNewProcess,oProcess,nQtdLote,@nLote)
				Aadd( aRetConsulta, aClone(aRetorno))
				aSize(aRetorno,0)
				aSize(aXmls,0)
			EndIf

		Else
			cMsgProc := "0 documento(s)  consultado(s)."
			If FindFunction("TafConOut")
				TafConOut(cMsgProc)
			Else
				ConOut(cMsgProc)
			EndIf
		EndIf
		
		If lNewProcess 
			oProcess:IncRegua1("Finalizado.")
		EndIf 
		
		If lJob
			cTimeProc := Time()
			cLog := "* Fim Consulta TAFProc5 TheadId: " + cIdThread + " - Data de Inicio: " + DTOC(dDataBase) + " - " + Time() + " - Tempo de processamento: " + ElapTime(cTimeProc,Time())  + " - Quantidade de Registros: " + AllTrim(Str(nQtdRegs))
			If FindFunction("TafConOut")
				TafConOut(cLog)
			Else
				ConOut(cLog)
			EndIf
		EndIf

	EndIf
EndIf

Return (aRetConsulta)

//---------------------------------------------------------------------------
/*/{Protheus.doc} TAFConRg  
Realiza consulta dos registros transmitidos.

@param	aXmlsLote  	- Array com os dados do Xml    
		cAmbiente	- Ambiente de Transmissão/Consulta 		  
					  [x][1] - Xml do Evento
					  [x][2] - Id(chave para transmissão)
					  [x][3] - RecNo do Evento na sua respectiva tabela
					  [x][4] - Layout que correspondente ao evento
					  [x][5] - Alias correspondente ao Evento
		lGrvRet		- Determina se deve ocorrer a gravação dos status    
		cUrl		- Url - Url do servidor TSS para o Ambiente e-Social
		lJob		- Identifica se a rotina está sendo executada por Job ou tela
		cIdEnt 		- Id da Entidade

@author Evandro dos Santos Oliveira
@since 19/11/2013
@version 1.0
/*/
//---------------------------------------------------------------------------    
Static Function TAFConRg(aXmlsLote, cAmbiente, lGrvRet,cUrl,lJob,cIdEnt,lNewProcess,oProcess,nQtdLote,nLote)

	Local oSocial 		as object
	Local lRet			as logical
	Local cStatus   	as char
	Local cUserTk		as char
	Local cMsgRet		as char
	Local oHashXML		as object
	Local cIdAux		as char
	Local aRetorno  	as array
	Local aAreaC9V		as array
	Local cAuxSts		as char
	Local aCampos		as array
	Local cExclCmp		as char
	Local cAliasTb		as char
	Local aInfRegs		as array
	Local cTabOpen 		as char
	Local cLayOut		as char
	Local cRecibo		as char
	Local cFilErp		as char
	Local nNumLote	    as numeric
	Local nY			as numeric 
	Local nItemLote		as numeric
	Local xRetXML		
	Local cFilEvt		as char
	Local nSizeFil		as numeric
	Local aEvtEsocial   as array
	Local nJ			as numeric
	Local cEvtTab		as char

	Default cAmbiente	 := ""
	Default aXmlsLote    := {}
	Default lGrvRet 	 := .T. 
	Default cIdEnt		 := "" 
	Default nLote		 := 0

	oSocial 	 := Nil
	lRet		 := .F.
	cStatus   	 := ""
	cUserTk		 := ""
	cMsgRet		 := ""
	oHashXML	 := Nil 
	cIdAux		 := ""
	aRetorno  	 := {}
	aAreaC9V	 := {}
	cAuxSts		 := ""
	aCampos		 := {}
	cExclCmp	 := ""
	cAliasTb	 := ""
	aInfRegs	 := {}
	cTabOpen 	 := ""
	cLayOut		 := ""
	cRecibo		 := ""
	cFilErp 	 := ""
	nY			 := 0
	nItemLote	 := 0
	nNumLote     := 0
	nTotEventos  := 0
	xRetXML		 := Nil
	cFilEvt		 := ""	
	nSizeFil	 := 0
	aEvtEsocial  := TAFRotinas(,,.T.,2)
	nJ			 := 0
	cEvtTab		 := ""

	cUserTk := "TOTVS" 

	dbSelectArea("T0X")
	T0X->(dbSetOrder(3))

	dbSelectArea("C1E")
	C1E->(dbSetOrder(3))
	C1E->(MsSeek(xFilial("C1E")+cFilAnt+"1"))
	cFilErp := AllTrim(C1E->C1E_CODFIL) 

	For nJ := 1 to Len(aEvtEsocial)
		If aEvtEsocial[nJ,12] == 'C'
			cEvtTab +=  aEvtEsocial[nJ,3] + "|"
		EndIf
	Next nJ

	nLote++

	If lNewProcess 
		oProcess:IncRegua2("Consultando Eventos no TSS - Lote " + AllTrim(Str(nLote)) + "/" + AllTrim(Str(nQtdLote)) + ". " )
	Else
		ProcRegua(Len(aXmlsLote))
	EndIf 

	oSocial 								:= WSTSSWSSOCIAL():New() 
	oSocial:_Url 							:= cUrl
	oSocial:oWSENTCONSDADOS:cAMBIENTE		:= cAmbiente
	oSocial:oWSENTCONSDADOS:cID_ENT   		:= cIdEnt
	oSocial:oWSENTCONSDADOS:cUSERTOKEN  	:= cUserTk
	
	oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS := WsClassNew("TSSWSSOCIAL_ARRAYOFENTCONSDOC")
	oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC :={} 

	xTAFMsgJob("Processando Lote: " + AllTrim(Str(nLote)) + "/" +  AllTrim(Str(nQtdLote))) 

	For nItemLote := 1 To Len(aXmlsLote)

		aAdd(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC,WsClassNew("TSSWSSOCIAL_ENTCONSDOC"))
		Atail(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC):CCODIGO	:= aXmlsLote[nItemLote][4]
		Atail(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC):CID		:= aXmlsLote[nItemLote][2] 
		
		If AllTrim(aXmlsLote[nItemLote][4]) $ "S-1200|S-1210|S-1299" 
			Atail(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC):lRETORNAXML		:= .T.
		Else
			Atail(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC):lRETORNAXML		:= .F.
		EndIf
		Atail(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC):lHISTPROC		:= .T.

	Next nItemLote 
																															
	lRet := oSocial:consultarDocumentos() 
	If ValType(lRet) == "L"   

		If lRet

			oHashXML	:=	AToHM(aXmlsLote, 2, 3 )
			
			aRetorno := oSocial:oWSCONSULTARDOCUMENTOSRESULT:oWSSAIDACONSDOCS:oWSSAIDACONSDOC
			
			If (lGrvRet)	
				For nY := 1 To Len(aRetorno)
	
					cIdAux := AllTrim(aRetorno[nY]:CID) 
					HMGet( oHashXML , cIdAux ,@xRetXML )	
					
					If ValType(xRetXML[1][3]) == "N"
					
						cAliasTb := xRetXML[1][5]
						If !(cAliasTb $ cTabOpen)
							cTabOpen += "|" + cAliasTb
						EndIf
						
						dbSelectArea(cAliasTb)
						(cAliasTb)->(dbGoTo(xRetXML[1][3]))
						
						BEGIN TRANSACTION
						
						cLayOut := xRetXML[1][4]  
						//dbGoTo(xRetXML[1][3])
						If aRetorno[nY]:LSUCESSO
							
							// |Status de Retorno dos Documentos	 
							// |
							//1 – Recebido
							//2 – Assinado
							//3 – Erro de schema
							//4 – Aguardando transmissão
							//5 – Rejeição
							//6 – Autorizado
					
							cStatus :=  aRetorno[nY]:CSTATUS 
							
							//Retorno do Número do Recibo de Transmissão do TSS.
							cRecibo := 	AllTrim(aRetorno[nY]:CRECIBO)
							
							(cAliasTb)->(dbGoTo(xRetXML[1][3]))	
							If cLayOut == "S-3000"
							
								cFilEvt := AllTrim(AllTrim(xRetXML[1][6]))
								nSizeFil := FWSizeFilial()
								
								cFilEvt := PADR(cFilEvt,nSizeFil)
								
								cMsgRet += gravaStsExclusao(cStatus,cFilEvt)[2]
							EndIf

							If cStatus == "6"
								If cLayout $ "S-1200|S-1210|S-1299" .And. ValType(aRetorno[nY]:CXMLEVENTO) <> "U"
									cMsgRet += GeraEvtTot( aRetorno[nY]:CXMLEVENTO, cLayout,cAliasTb,cFilErp)
									If len(cMsgRet) > 2
										If FindFunction("TafConOut")
											TafConOut("Inconsistência na gravação do Totalizador")
										Else
											ConOut("Inconsistência na gravação do Totalizador")
										EndIf
									EndIf
								EndIf

								limpaRegT0X(cIdAux)

							ElseIf cStatus == "5"
							
								limpaRegT0X(cIdAux)
							EndIf
							
							cAuxSts := TAFStsXTSS(cStatus) 
	
							//Gravo o status do registro de retorno
							If !Empty(cAuxSts)
								RecLock((cAliasTb),.F.)
								(cAliasTb)->&(cAliasTb+"_STATUS") := cAuxSts 
								
								//Gravo o numero do protocolo de transmissão do TSS.
								If !Empty(cRecibo)
									
									(cAliasTb)->&(cAliasTb+"_PROTUL") := cRecibo 
									//Verificar se é um evento de tabela e de exclusão
									//Caso seja, inativo a exclusão transmitida corretamente para que um novo registro igual possa ser incluido
									If cAliasTb $(cEvtTab) .And. (cAliasTb)->&(cAliasTb+"_EVENTO") = 'E'
										(cAliasTb)->&(cAliasTb+"_ATIVO") := '2' 
									EndIf
								
								EndIf
								
								(cAliasTb)->(MsUnlock())	
							EndIf

						Else
							cMsgRet := "Layout " + cLayOut + " - Id " + cIdAux  + " Problemas no Arquivo: " 
							cMsgRet += aRetorno[nY]:CDETSTATUS
							RecLock((cAliasTb),.F.)
							(cAliasTb)->&(cAliasTb+"_STATUS") := '3' 
							(cAliasTb)->(MsUnlock())
							If FindFunction("TafConOut")	
								TafConOut(cMsgRet)
							Else
								ConOut(cMsgRet)
							EndIf
						EndIf
						
						END TRANSACTION
					Else
						cMsgRet := "Id " + cIdAux +" não encontrado no lote de envio. "
					EndIf
				Next nY
			EndIf
		Else
			cMsgRet := IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3)) //SOAPFAULT
		EndIf
	Else
		cMsgRet := "Retorno do WS não é do tipo lógico. "
		cMsgRet += CRLF + IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
	EndIf

	FreeObj(oSocial)
	If ValType("oHashXML") == "O"
		FreeObj(oHashXML)
		oHashXML := Nil 
	EndIf 
	oSocial  := Nil 
	DelClassIntF()

	aSize(aXmlsLote,0)

	If !Empty(cMsgRet)
		If FindFunction("TafConOut")	
			TafConOut(cMsgRet)
		Else
			ConOut(cMsgRet)
		EndIf
	EndIf

Return aRetorno 

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFStsXTSS

De/Para dos Códigos de Retorno do TSS x TAF

@Param  cStatus - Status de retorno do TSS
@return cStatusTAF - Status de retorno do TAF

@Author		Evandro dos Santos O. Teixeira
@Since		13/08/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFStsXTSS(cStatus)

	Local cStatusTAF as char 
	
	cStatusTAF := "9"

	//Aguardando retorno
	If cStatus $ "124"
		cStatusTAF :=  '2'
	Endif
	//Documento recusado
	If cStatus $ "35"
		cStatusTAF := '3'
	Endif
	//Documento autorizado
	If cStatus == "6"
		cStatusTAF := '4'
	Endif
	
Return cStatusTAF

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFStsEXTSS

De/Para dos Códigos de Retorno do TSS x TAF (Eventos Excluidos)
Obs. Quando é enviado um registro S-3000 o evento que está sendo 
vinculado na exclusão é identificado com os status 6 - Aguardando 
Exclusão e 7 - Registro excluido com sucesso.

@Param  cStatus - Status de retorno do TSS
@return cStatusTAF - Status de retorno do TAF

@Author		Evandro dos Santos O. Teixeira
@Since		13/08/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Function TAFStsEXTSS(cStatus)

	Local cRetorno as char 
	
	cRetorno := "9"

	//Aguardando retorno
	If cStatus $ "124"
		cRetorno :=  '6'
	Endif
	//Documento recusado 
	If cStatus $ "35"
		cRetorno := '3'
	Endif
	//Documento autorizado (exclusão)
	If cStatus == "6"
		cRetorno := '7'
	Endif
		
Return cRetorno

//---------------------------------------------------------------------
/*/{Protheus.doc} gravaStsExclusao

Atualiza registros excluidos de acordo com o retorno do S-3000
Obs. O registro S-3000 deve estar posicionado.

@Param  cStatus - Status de retorno do TSS
@Param  cFilEvt - Filial do Evento de acordo com o Browse
@return x - [1] - Status da gravação (logico)
		    [2] - Descrição efetividade da gravação

@Author		Evandro dos Santos O. Teixeira
@Since		13/08/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function gravaStsExclusao(cStatus,cFilEvt)

	Local cEvtExcluido 	as char
	Local cAliasExclu  	as char
	Local nOrdRecibo   	as numeric 
	Local nRecNo		as numeric 
	Local aEvtExcluido 	as array
	Local lGravaOk		as logical
	Local cMsgRet		as char
	
	lGravaOk := .T.
	cMsgErro := ""
	cMsgRet	 := ""
	cEvtExcluido := Posicione('C8E',1,xFilial("C8E")+CMJ->CMJ_TPEVEN,"C8E_CODIGO")
	aEvtExcluido := TAFRotinas(cEvtExcluido,4,.F.,2)
	
	If Len(aEvtExcluido) > 1
		cAliasExclu  := aEvtExcluido[3]
		nOrdRecibo	 := aEvtExcluido[13]
		
		dbSelectArea(cAliasExclu)
		dbSetOrder(nOrdRecibo)
		If (cAliasExclu)->(MsSeek(cFilEvt+PADR(AllTrim(CMJ->CMJ_NRRECI),GetSx3Cache("CMJ_NRRECI", "X3_TAMANHO"))))
			//Posiciono primeiro para achar o Id, deixando assim a consulta + performatica pois não tenho um indice 
			//para o campo PROTPN
			nRecNo := foundPendExclusao(cAliasExclu,cFilEvt,(cAliasExclu)->&(cAliasExclu+"_ID"),AllTrim(CMJ->CMJ_NRRECI)) 

			If nRecNo > 0

				(cAliasExclu)->(dbGoTo(nRecNo))

				RecLock((cAliasExclu),.F.)
				(cAliasExclu)->&(cAliasExclu+"_STATUS") := TAFStsEXTSS(cStatus)
				(cAliasExclu)->&(cAliasExclu+"_ATIVO") := "2"
				(cAliasExclu)->(MsUnlock())
				cMsgRet := "Atualização do Status de exclusão do evento " + cEvtExcluido + " realizado com sucesso."

			Else
				lGravaOk := .F.
			EndIf
		Else
			lGravaOk := .F.
		EndIf
	Else
		lGravaOk := .F.
	EndIf

	If !lGravaOk
		MsgRet := "Evento não encontrado para atualização do Status de exclusão."
	EndIf

Return {lGravaOk,cMsgRet}

//---------------------------------------------------------------------
/*/{Protheus.doc} foundPendExclusao

Retorna o RecNo do registro que está pendente de Exclusão

@Param  cAliasEvt  - Alias do Evento pendente de Exclusão
@Param  cFilEvt    - Filial do Evento pendente de Exclusão
@Param  cIdEvt     - Id do Evento pendente de Exclusão
@Param  cReciboEvt - Numero do recibo que se encontra no campo _PROTPN

@Author		Evandro dos Santos O. Teixeira
@Since		18/03/2018
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function foundPendExclusao(cAliasEvt,cFilEvt,cIdEvt,cReciboEvt)

	Local nRecNo as numeric 
	Local cQuery as character 
	Local cAlias as character 
	
	nRecNo := 0
	cQuery := ""
	cAlias := GetNextAlias()

	cQuery := " SELECT R_E_C_N_O_ RECNO "
	cQuery += " FROM " + RetSqlName(cAliasEvt)
	cQuery += " WHERE " + cAliasEvt + "_FILIAL = '" + cFilEvt + "'"
	cQuery += " AND " + cAliasEvt + "_ID = '" + cIdEvt + "'"
	cQuery += " AND " + cAliasEvt + "_PROTPN = '" + cReciboEvt + "'"    
	cQuery += " AND " + cAliasEvt + "_STATUS = '6'
	cQuery += " AND " + cAliasEvt + "_EVENTO = 'E'
	cQuery += " AND D_E_L_E_T_ = ' '
	cQuery := ChangeQuery(cQuery)

	TCQuery cQuery New Alias (cAlias)

		If !Empty((cAlias)->RECNO)
			nRecNo := (cAlias)->RECNO
		EndIf 

	(cAlias)->(dbCloseArea())

Return nRecNo

*/
//-------------------------------------------------------------------
/*/{Protheus.doc} GeraEvtTot
Geração dos eventos totalizadores (5000|5001|5012) no retorno do 1200/1210/1290
@Return  Mensagem com status 
@author Victor Andrade
@since  17/05/2016
@version 1.0

/*///----------------------------------------------------------------
Static Function GeraEvtTot( cXmlTot as character, cLayout as character, cAliasTb as character, cFilErp as character )

	Local oXmlTot 		as object
	Local nX	  		as numeric
	Local cErrorXML 	as character
	Local cWarningXML 	as character
	Local cMsgRetorno	as character
	Local xEvtTotalizador
	
	Default cXmlTot  := ""
	Default cLayout  := ""
	Default cFilErp	 := ""
	Default cAliasTb := "C1E"
	
	nX := 0
	oXmlTot := Nil
	cErrorXML := ""
	cWarningXML := ""
	cMsgRetorno := ""
	
	// --> Faz o "parse" do XML para pegar somente o bloco do eSocial, pois a tag possui o retorno do governo completo
	oXmlTot := XmlParser( cXmlTot,"", @cErrorXML, @cWarningXML )
	
	If Empty(cErrorXML)
		xEvtTotalizador := XmlChildEx(oXmlTot:_EVENTO, '_TOT' ) 
		
		If ValType(xEvtTotalizador) == "O"
		
			cMsgRetorno := gravaTotalizador(xEvtTotalizador,cFilErp)[4] + CRLF
			
		ElseIf ValType(xEvtTotalizador) == "A"
		
			For nX := 1 To Len(xEvtTotalizador)
				cMsgRetorno += gravaTotalizador(xEvtTotalizador[nX],cFilErp)[4] + CRLF
			Next nX
			
		Else
			cMsgRetorno := "Evento " + cLayout + " sem retorno de totalizador."
		EndIf
	Else
		cMsgRetorno := cErrorXML
	EndIf

Return (cMsgRetorno)

//-------------------------------------------------------------------
/*/{Protheus.doc} gravaTotalizador
Grava evento totalizador utilizado a API de integraçao TafPrepInt
@Return  aRetInt - Retorno da gravação do totalizador
			[1] - logico - determina se a mensagem é de uma integração bem sucedida
			[2] - caracter - status do registro (codigo utilizado na TAFXERP)
				1 - Incluido
				2 - Alterado
				3 - Excluido
				4 - Aguardando na Fila
				8 - Filhos Duplicado
				9 - Erro
			[3] - Codigo do Erro
			[4] - Descrição da Mensagem de Integração
@author Evandro dos Santos Oliveira	
@since  19/08/2017
@version 1.0
/*///----------------------------------------------------------------
Static Function gravaTotalizador(xEvtTotalizador,cFilErp)

	Local cXMLConv := ""
	Local cEvtTot := ""
	Local aRetInt := {}
	Local nPosIni := 0
	
	cXMLConv := XMLSaveStr(xEvtTotalizador)
		
	nPosIni := (At("eSocial", cXMLConv) - 1)
	cXmlConv := SubStr( cXMLConv, nPosIni )

	cEvtTot := xEvtTotalizador:_TIPO:TEXT
	
	TafPrepInt(cEmpAnt,cFilErp, cXmlConv, , "4", cEvtTot,,,,@aRetInt,.F.)

Return (aRetInt)

//-------------------------------------------------------------------
/*/{Protheus.doc} limpaRegT0X
Limpa inconsistênca da tabela T0X.

@Return cIdAux - Chave da inconsistência a ser excluida 

@author Evandro dos Santos Oliveira	
@since  15/01/2018
@version 1.0

/*///----------------------------------------------------------------
Static Function limpaRegT0X(cIdAux)

	If TcSqlExec("DELETE FROM " + RetSqlName("T0X") + " WHERE T0X_IDCHVE = '" + cIdAux + "' AND (T0X_USER = '" + cUserName + "' OR T0X_USER = '__Schedule')") < 0
		If lJob
			If FindFunction("TafConOut")
				TafConOut("Erro na limpeza das inconsitências: " + TCSQLError())
			Else
				ConOut("Erro na limpeza das inconsitências: " + TCSQLError())
			EndIf
		Else
			MsgStop(TCSQLError(),"Erro na limpeza das inconsitências")
		EndIf
	EndIf

Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} SchedDef
Informacoes de definicao dos parametros do schedule
@Return  Array com as informacoes de definicao dos parametros do schedule
		 Array[x,1] -> Caracter, Tipo: "P" - para Processo, "R" - para Relatorios
		 Array[x,2] -> Caracter, Nome do Pergunte
		 Array[x,3] -> Caracter, Alias(para Relatorio)
		 Array[x,4] -> Array, Ordem(para Relatorio)
		 Array[x,5] -> Caracter, Titulo(para Relatorio)

@author Evandro dos Santos Oliveira	
@since  17/05/2016
@version 1.0

/*///----------------------------------------------------------------
Static Function SchedDef()
Local aParam as array

aParam  := {}

aParam := { "P",;			//Tipo R para relatorio P para processo
            "TAFESXTSS",;	//Pergunte do relatorio, caso nao use passar ParamDef
            ,"SM0";			//Alias
            ,;			//Array de ordens
            }				//Titulo

Return ( aParam )