
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"

#DEFINE TAMMAXXML 075000  //Tamanho Maximo do XML
#DEFINE TAMMSIGN  004000  //Tamanho médio da assinatura 

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFProc10 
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
Function TAFProc10()
Local lJob as logical
Local lEnd as logical

lJob := .F.
lEnd := .F.

lJob := IsBlind()
If TAFAtualizado(!lJob)
	ConOut('Rotina de Monitoramento de eventos REINF - Empresa: ' + cEmpAnt + ' Filial: ' + cFilAnt)

	If lJob
		TAFProc10TSS(lJob,,,,,@lEnd)
	Else
		Processa( {||TAFProc10TSS(lJob,,,,,@lEnd)}, "Aguarde...", "Executando rotina de Transmissão",  )
	EndIf

	If lEnd .And. !lJob
		MsgInfo("Processo finalizado.")
	EndIf
EndIf
	
Return Nil 

//---------------------------------------------------------------------------
/*/{Protheus.doc} TAFProc10Tss 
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
@param lEvtInicial -> Informa se o parâmetro de evento inicial foi marcado. 	
@param lCommit -> Indica se será comitado na tabela

@return Nil 

@author Evandro dos Santos Oliveira
@since 07/11/2013
@version 1.0
/*/
//---------------------------------------------------------------------------    
Function TAFProc10Tss(lJob, aEvtsReinf, cStatus, aIdTrab, cRecNos, lEnd, cMsgRet,aFiliais,dDataIni,dDataFim,lEvtInicial,lCommit,aRecREINF,cIdEnt)
//Function TAFProc9Tss(lJob , aEvtsReinf, cStatus, cPathXml, aIdTrab, cRecNos, lNoErro, cMsgRet,lForce,aFiliais,dDataIni,dDataFim,lEvtInicial,aRecREINF)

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
Local cAliasEve		as char
Local cIdThread		as char
Local lAllEventos	as logical
Local nQtdPorLote	as numeric
Local aXmlsLote		as array
Local nItem			as numeric
Local aXmls			as array 

Default cStatus 	:= ""
Default aEvtsReinf	:= {}
Default aIdTrab 	:= {}
Default aRecREINF	:= {}
Default cRecNos		:= ""
Default cMsgRet 	:= ""
Default lEnd		:= .T.
Default dDataIni	:= dDataBase
Default dDataFim	:= dDataBase
Default lCommit		:= .T.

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
cAliasEve		:= ""
nByteXML		:= 0
oXml			:= Nil 
cMsgProc   		:= ""
aRetorno		:= {}
cAmbte			:= SuperGetMv('MV_TAFAMBR',.F.,"2")
cBancoDB 		:= Upper(AllTrim(TcGetDB()))
cUrl			:= GetMv("MV_TAFSURL")
cTimeProc		:= Time() 
cIdThread	 	:= StrZero(ThreadID(), 10 )
nQtdPorLote		:= 50
aXmls			:= {}
aXmlsLote		:= {}
nItem 			:= 0

If Empty(AllTrim(cUrl))
	If lJob
		ConOut("O parâmetro MV_TAFSURL não está preenchido")
	Else
		cMsgRet := "O parâmetro MV_TAFSURL não está preenchido"
	EndIf
Else

	If lJob
		cLog := "* Inicio Consulta TAFProc5 TheadId: " + cIdThread + " - Data de Inicio: " + DTOC(dDataBase) + " - " + cTimeProc
		ConOut(cLog)
	EndIf

	If !("TSSWSREINF.APW" $ Upper(cUrl)) 
		cCheckURL := cUrl
		cUrl += "/TSSWSREINF.apw"
	Else
		cCheckURL := Substr(cUrl,1,Rat("/",cUrl)-1)
	EndIf	
	
	If TAFCTSpd(cCheckURL)
	
		cStatus 	:= IIf(Empty(cStatus),'2',cStatus)
		cAliasEve	:= AllTrim( aEvtsReinf[3] )
		lAllEventos	:= Empty(aRecREINF) //Quando não vem eventos selecionados devo considerar todos por que não houve marcação no browse

		If Len(aRecREINF) > 0
			cAliasEve := AllTrim( aEvtsReinf[3] )

			For nX:= 1 to Len(aRecREINF)
				( cAliasEve )->(dbGoTo( aRecREINF[nX] ) )

				cId := AllTrim ( STRTRAN( aEvents[4] , "-" , "" ) ) + &(AllTrim(cAliasEve)+"->"+AllTrim(cAliasEve)+"_ID") + &(AllTrim(cAliasEve)+"->"+AllTrim(cAliasEve)+"_VERSAO")
				aAdd(aXmls,{"",cId, aRecREINF[nX], AllTrim( aEvtsReinf[4] ) , cAliasEve})
				nItem++

				If nItem == nQtdPorLote
					aAdd(aXmlsLote,aClone(aXmls))
					aSize(aXmls,0)
					nItem := 0
				EndIf
			Next

			//Se houver, adiciono o residuo no array de lote
			If Len(aXmls) > 0
				aAdd(aXmlsLote,aClone(aXmls))
				aSize(aXmls,0)
			EndIf
		EndIf

		If Len(aXmlsLote) > 0
		  	aRetorno := TAFConRg(aXmlsLote,cAmbte,,cUrl,lJob,cIdEnt)
		EndIf

/*
		// Tratamento para funcionalidade via Job/Schedule 
		If !lJob                        
		//	ProcRegua(Len(aEvtsESoc))	
		EndIf 
		
		cMsgProc := "Verificando itens transmitidos para o RET. "

		If lJob
			cQry := TAFQryXMLeSocial(cBancoDB,nTopSlct,,cStatus,aEvtsESoc,aIdTrab,cRecNos, cMsgProc,,aFiliais,,lJob,,lCommit)
		Else
			cQry := TAFQryMonTSS(cBancoDB,nTopSlct,,cStatus,aEvtsESoc,aIdTrab,cRecNos, cMsgProc,,aFiliais,lAllEventos,dDataIni,dDataFim,lEvtInicial)
		EndIf
		
		cQry := ChangeQuery(cQry) 

		TcQuery cQry New Alias (cAliasRegs)
		Count To nQtdRegs
		
		If nQtdRegs > 0
			(cAliasRegs)->(dbGoTop())	
			While (cAliasRegs)->(!Eof())
			
				If AliasInDic((cAliasRegs)->ALIASEVT)
				
					cFunction := (cAliasRegs)->FUNCXML
					
					If !((cAliasRegs)->ALIASEVT $ cTabOpen)
						dbSelectArea((cAliasRegs)->ALIASEVT)
						cTabOpen += "|" + (cAliasRegs)->ALIASEVT 
					EndIf
					
					((cAliasRegs)->ALIASEVT)->(dbGoTo((cAliasRegs)->RECTAB))
					cId := STRTRAN((cAliasRegs)->LAYOUT,"-","") + aLLtRIM((cAliasRegs)->ID) + AllTrim((cAliasRegs)->VERSAO)
					aAdd(aXmls,{"",cId,(cAliasRegs)->RECTAB,(cAliasRegs)->LAYOUT,(cAliasRegs)->ALIASEVT})
					nItem++

					If nItem == nQtdPorLote
						aAdd(aXmlsLote,aClone(aXmls))
						aSize(aXmls,0)
						nItem := 0
					EndIf

				EndIf
				(cAliasRegs)->(dbSkip())
			EndDo

			//Se houver, adiciono o residuo no array de lote
			If Len(aXmls) > 0
				aAdd(aXmlsLote,aClone(aXmls))
				aSize(aXmls,0)
			EndIf

		Else
			cMsgProc := "0 documento(s)  consultado(s)."
			ConOut(cMsgProc)
		EndIf
		
		If Len(aXmlsLote) > 0
		  	aRetorno := TAFConRg(aXmlsLote,cAmbte,,cUrl,lJob)
		EndIf
		
		If lJob
			cTimeProc := Time()
			cLog := "* Fim Consulta TAFProc5 TheadId: " + cIdThread + " - Data de Inicio: " + DTOC(dDataBase) + " - " + Time() + " - Tempo de processamento: " + ElapTime(cTimeProc,Time())  + " - Quantidade de Registros: " + AllTrim(Str(nQtdRegs))
			conOut(cLog)
		EndIf
*/
	Else
		If lJob
			ConOut("Não foi possivel conectar com o servidor TSS")
		Else
			cMsgRet := "Não foi possivel conectar com o servidor TSS"
		EndIf
	EndIf
EndIf

Return (aRetorno)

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

@author Evandro dos Santos Oliveira
@since 19/11/2013
@version 1.0
/*/
//---------------------------------------------------------------------------    
Static Function TAFConRg(aXmlsLote,cAmbiente,lGrvRet,cUrl,lJob,cIdEnt,cEvento)

Local oReinf 		as object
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
Local cPerApur		as char
Local nQtdPorLote	as numeric
Local nNumLote	    as numeric
Local nQtdLotes		as numeric 
Local nY			as numeric 
Local nItemLote		as numeric
Local nLote 		as numeric 
Local aLoteRetorno  as array
Local dDateProc		as Date
Local xRetXML		

Default cAmbiente	 := ""
Default aXmlsLote    := {}
Default lGrvRet 	 := .T.  

Private aRetXML  as array

oReinf	 	 := Nil
lRet		 := .F.
cStatus   	 := ""
cIdEnt		 := TAFRIdEnt()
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
cPerApur     := ""
dDateProc    := CtoD("  /  /    ")
nY			 := 0
nItemLote	 := 0
nNumLote     := 0
nTotEventos  := 0
nLote 		 := 0
nQtdPorLote	 := 50
aLoteRetorno := {}
aRetXML		 := {}
xRetXML		 := Nil

cUserTk := "TOTVS" 

nQtdLotes := Len(aXmlsLote)

If lJob
	ConOut("Quantidade de Lotes a serem enviados: " + AllTrim(Str(nQtdLotes)))
Else
	ProcRegua(Len(aXmlsLote))
EndIf

dbSelectArea("T0X")
T0X->(dbSetOrder(3))

dbSelectArea("C1E")
C1E->(dbSetOrder(3))
C1E->(MsSeek(xFilial("C1E")+cFilAnt+"1"))
cFilErp := AllTrim(C1E->C1E_CODFIL) 

For nLote := 1 To nQtdLotes

	oReinf 											:= WSTSSWSREINF():New() 
	oReinf:oWSREINFCONSULTA:oWSCABEC				:= WsClassNew("TSSWSREINF_REINFCABECCONSULTA")
	oReinf:_Url 									:= cUrl
	oReinf:oWSREINFCONSULTA:oWSCABEC:cENTIDADE		:= cIdEnt
	oReinf:oWSREINFCONSULTA:oWSCABEC:cUSERTOKEN		:= cUserTk
	oReinf:oWSREINFCONSULTA:oWSCABEC:cAMBIENTE		:= cAmbiente
//	oReinf:oWSREINFCONSULTA:oWSCABEC:lHISTPROC		:= .T.
	oReinf:oWSREINFCONSULTA:oWSCABEC:lRETORNAXML	:= .T.
	
	oReinf:oWSREINFCONSULTA:oWSEVENTOS	:= WsClassNew("TSSWSREINF_ARRAYOFREINFID")
	oReinf:oWSREINFCONSULTA:oWSEVENTOS:oWSREINFID :={} 

	xTAFMsgJob("Processando Lote: " + AllTrim(Str(nLote)) + "/" +  AllTrim(Str(nQtdLotes))) 

	For nItemLote := 1 To Len(aXmlsLote[nLote])

		aAdd(oReinf:oWSREINFCONSULTA:oWSEVENTOS:oWSREINFID,WsClassNew("TSSWSREINF_REINFID"))
		Atail(oReinf:oWSREINFCONSULTA:oWSEVENTOS:oWSREINFID):CID := aXmlsLote[nLote][nItemLote][2] 

	Next nItemLote 
																															
	lRet := oReinf:CONSULTAREVENTOS() 
	If ValType(lRet) == "L"   

		If lRet

			oHashXML	:=	AToHM(aXmlsLote[nLote], 2, 3 )
			
			aLoteRetorno := oReinf:oWSCONSULTAREVENTOSRESULT:oWSREINFRETCONSULTA
			
			If (lGrvRet)	
				For nY := 1 To Len(aLoteRetorno)
	
					cIdAux := AllTrim(aLoteRetorno[nY]:CID) 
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
//						If aLoteRetorno[nY]:LSUCESSO
							
							// |Status de Retorno dos Documentos	 
							// |
							//1 – Recebido
							//2 – Assinado
							//3 – Erro de schema
							//4 – Aguardando transmissão
							//5 – Rejeição
							//6 – Autorizado
					
							cStatus :=  aLoteRetorno[nY]:CSTATUS 
							
							//Retorno do Número do Recibo de Transmissão do TSS.
							cRecibo		:= AllTrim(aLoteRetorno[nY]:CRECIBO)
							dDateProc	:= aLoteRetorno[nY]:DDTPROC

//							(cAliasTb)->(dbGoTo(xRetXML[1][3]))	
//							If cLayOut == "S-3000"
//								cMsgRet += gravaStsExclusao(cStatus)[2]
//							EndIf
							
							If cStatus == "6"

								limpaRegT0X(cIdAux)

							ElseIf cStatus == "5"
							
								limpaRegT0X(cIdAux)
							EndIf
							
							cAuxSts := TAFStsXTSS(cStatus) 
	
							//Gravo o status do registro de retorno
							If !Empty(cAuxSts) //.And. (cAliasTb)->&(cAliasTb+"_STATUS") <> "4"
								RecLock((cAliasTb),.F.)
								(cAliasTb)->&(cAliasTb+"_STATUS") := cAuxSts 
								
								//Gravo o numero do protocolo de transmissão do TSS.
								If !Empty(cRecibo)
									(cAliasTb)->&(cAliasTb+"_PROTUL") := cRecibo 
								EndIf
								
								(cAliasTb)->(MsUnlock())	

								If TAFColumnPos( cAliasTb+"_PERAPU" )
									cPerApur := (cAliasTb)->&(cAliasTb+"_PERAPU")
								EndIf
								
								//Retorno para tratar tipo
								aRetXML := aLoteRetorno[nY]

								If cLayOut $ "R-2010|R-2020|R-2040|R-2050|R-2060|R-3010|R-2099|R-2098" .And. cStatus == "6" .And. Type("aRetXML:CXMLRETEVEN") <> "U"
									GeraEvtTot(aRetXML:CXMLRETEVEN, cLayOut, cAliasTb, (cAliasTb)->&(cAliasTb+"_FILIAL"), cRecibo)
									IF cLayOut $ "R-2099|R-2098" 
										Taf503Grv(cLayOut, cPerApur, dDateProc, Time(), cRecibo)
									EndIf	
								EndIf
							EndIf
 /*
						Else
							cMsgRet := "Layout " + cLayOut + " - Id " + cIdAux  + " Problemas no Arquivo: " 
							cMsgRet += aLoteRetorno[nY]:CDETSTATUS
							RecLock((cAliasTb),.F.)
							(cAliasTb)->&(cAliasTb+"_STATUS") := '3' 
							(cAliasTb)->(MsUnlock())	
							Conout(cMsgRet)
						EndIf
*/						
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
		cMsgRet := "Retorno do WS não é do tipo lógico."
		cMsgRet += CRLF + IIf(Empty(GetWscError(3)),GetWscError(1),GetWscError(3))
	EndIf

	oSocial  := Nil 
	oHashXML := Nil 
	aAdd(aRetorno,aClone(aLoteRetorno))
	aSize(aLoteRetorno,0)
	
Next nLote

aSize(aXmlsLote,0)

If !Empty(cMsgRet)
	ConOut(cMsgRet)
EndIf

Return aRetorno 

//---------------------------------------------------------------------
/*/{Protheus.doc} gravaStsExclusao

Atualiza registros excluidos de acordo com o retorno do S-3000
Obs. O registro S-3000 deve estar posicionado.

@Param  cStatus - Status de retorno do TSS
@return x - [1] - Status da gravação (logico)
		    [2] - Descrição efetividade da gravação

@Author		Evandro dos Santos O. Teixeira
@Since		13/08/2017
@Version	1.0
/*/
//---------------------------------------------------------------------
Static Function gravaStsExclusao(cStatus)

	Local cEvtExcluido 	as char
	Local cAliasExclu  	as char
	Local nOrdRecibo   	as numeric 
	Local aEvtExcluido 	as array
	Local lGravaOk		as logical
	Local cMsgRet		as char
	
	lGravaOk := .T.
	cMsgErro := ""
	cEvtExcluido := Posicione('C8E',1,xFilial('C8E')+CMJ->CMJ_TPEVEN,"C8E_CODIGO")
	aEvtExcluido := TAFRotinas(cEvtExcluido,4,.F.,2)
	If Len(aEvtExcluido) > 1
		cAliasExclu  := aEvtExcluido[3]
		nOrdRecibo	 := aEvtExcluido[13]
		
		dbSelectArea(cAliasExclu)
		dbSetOrder(nOrdRecibo)
		If (cAliasExclu)->(MsSeek(xFilial(cAliasExclu)+PADR(CMJ->CMJ_NRRECI,GetSx3Cache("CMJ_NRRECI", "X3_TAMANHO"))+"1"))
	   		RecLock((cAliasExclu),.F.)
	   		(cAliasExclu)->&(cAliasExclu+"_STATUS") := TAFStsEXTSS(cStatus)
	   		(cAliasExclu)->(MsUnlock())
	   		cMsgRet := "Atualização do Status de exclusão do evento " + cEvtExcluido + " realizado com sucesso."
		Else
			lGravaOk := .F.
			cMsgRet := "Evento não encontrado para atualização do Status de exclusão."
		EndIf
	Else
		lGravaOk := .F.
		cMsgRet := "Evento não encontrado para atualização do Status de exclusão."
	EndIf

Return {lGravaOk,cMsgRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} GeraEvtTot
Geração dos eventos totalizadores (5001|5011) no retorno do 2010/2020/2030
@Return  Mensagem com status 
@author Victor Andrade
@since  17/05/2016
@version 1.0

/*///----------------------------------------------------------------
Static Function GeraEvtTot( cXmlTot as character, cLayout as character, cAliasTb as character, cFilErp as character, cRecibo as character )

	Local oXmlTot 		as object
	Local nX	  		as numeric
	Local cErrorXML 	as character
	Local cWarningXML 	as character
	Local cMsgRetorno	as character
	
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

	If Empty(cErrorXML) .And. oXmlTot <> Nil
		If cLayOut $ "R-2099" .And. TAFColumnPos( "V0F_VLRSUS" )
			cMsgRetorno := grvTotFecha(oXmlTot,cFilErp,cLayout,cRecibo) + CRLF
		Else
			cMsgRetorno := gravaTotalizador(oXmlTot:_REINF:_EVTTOTAL,cFilErp,cLayout,cRecibo) + CRLF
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
Static Function gravaTotalizador(oXmlTot,cFilErp,cLayout,cRecibo)

	Local oModel 		as object

	Local cXMLConv		as char
	Local cEvtTot		as char
	Local cErro			as char
	Local cPerApur		as char
	Local dDtProcess	as date
	Local aRetInt		as array
	Local nPosIni		as numeric

	cXMLConv	:= ""
	cEvtTot		:= ""
	cErro		:= ""
	cPerApur	:= ""
	dDtProcess	:= CTOD("  /  /    ")
	aRetInt		:= {}
	nPosIni		:= 0

	Private oXmlInfoTot

	cPerApur	:= SubStr(oXmlTot:_ideEvento:_perApur:TEXT,6,2)+SubStr(oXmlTot:_ideEvento:_perApur:TEXT,1,4)
	dDtProcess	:= StoD(SubStr(oXmlTot:_infoRecEv:_dhProcess:TEXT,1,4)+SubStr(oXmlTot:_infoRecEv:_dhProcess:TEXT,6,2)+SubStr(oXmlTot:_infoRecEv:_dhProcess:TEXT,9,2))

	oModel 		:= FWLoadModel("TAFA501")

//	cXMLConv := XMLSaveStr(xEvtTotalizador)
		
//	cVerReg := xFunGetVer()
	
	//---- Sempre será uma inclusão
	oModel:SetOperation(MODEL_OPERATION_INSERT)
	oModel:Activate()

	oModel:GetModel( 'MODEL_V0W' )
	oModel:LoadValue('MODEL_V0W', "V0W_FILIAL"	, xFilial("V0W"))
//	oModel:LoadValue('MODEL_V0W', "V0W_ID"		, (cAliasQry)->C1G_ID)
//	oModel:LoadValue('MODEL_V0W', "V0W_VERSAO"	, cVerReg )
	oModel:LoadValue('MODEL_V0W', "V0W_PERAPU"	, cPerApur )
	oModel:LoadValue('MODEL_V0W', "V0W_CODRET"	, oXmlTot:_ideRecRetorno:_ideStatus:_cdRetorno:TEXT)
	oModel:LoadValue('MODEL_V0W', "V0W_DSCRET"	, oXmlTot:_ideRecRetorno:_ideStatus:_descRetorno:TEXT)
//	oModel:LoadValue('MODEL_V0W', "V0W_PROTEN"	, (cAliasQry)->C1G_DTFIN)
	oModel:LoadValue('MODEL_V0W', "V0W_DTPROC"	, dDtProcess)
	oModel:LoadValue('MODEL_V0W', "V0W_HRPROC"	, SubStr(Time(),1,2)+SubStr(Time(),4,2))
	oModel:LoadValue('MODEL_V0W', "V0W_TPEVEN"	, oXmlTot:_infoRecEv:_tpEv:TEXT)
	oModel:LoadValue('MODEL_V0W', "V0W_IDEVEN"	, oXmlTot:_infoRecEv:_idEv:TEXT)
	oModel:LoadValue('MODEL_V0W', "V0W_HASH"	, oXmlTot:_infoRecEv:_hash:TEXT)
	oModel:LoadValue('MODEL_V0W', "V0W_NRRECB"	, oXmlTot:_infoTotal:_nrRecArqBase:TEXT)
	oModel:LoadValue('MODEL_V0W', "V0W_ATIVO"	, "1" )
	oModel:LoadValue('MODEL_V0W', "V0W_EVENTO"	, "I" )
	oModel:LoadValue('MODEL_V0W', "V0W_PROTPN"	, oXmlTot:_infoTotal:_nrRecArqBase:TEXT )
//	oModel:LoadValue('MODEL_V0W', "V0W_VERANT"	, AllTrim(cVerAnt) )

	If cLayout == "R-2010"
		oModel:LoadValue('MODEL_V0W', "V0W_CNPJ10"	, oXmlTot:_infoTotal:_RTom:_cnpjPrestador:TEXT)
		oModel:LoadValue('MODEL_V0W', "V0W_VLTTBR"	, Val(StrTran(oXmlTot:_infoTotal:_RTom:_vlrTotalBaseRet:TEXT,",",".")))
	ElseIf cLayout == "R-2020"
		oModel:LoadValue('MODEL_V0W', "V0W_TPINST"	, oXmlTot:_infoTotal:_RPrest:_tpInscTomador:TEXT)
		oModel:LoadValue('MODEL_V0W', "V0W_NRINST"	, oXmlTot:_infoTotal:_RPrest:_nrInscTomador:TEXT)
		oModel:LoadValue('MODEL_V0W', "V0W_VLPTBR"	, Val(StrTran(oXmlTot:_infoTotal:_RPrest:_vlrTotalBaseRet:TEXT,",",".")) )
		oModel:LoadValue('MODEL_V0W', "V0W_VLPTRP"	, Val(StrTran(oXmlTot:_infoTotal:_RPrest:_vlrTotalRetPrinc:TEXT,",",".")) )
		oModel:LoadValue('MODEL_V0W', "V0W_VLPTRA"	, Val(StrTran(oXmlTot:_infoTotal:_RPrest:_vlrTotalRetAdic:TEXT,",",".")) )
		oModel:LoadValue('MODEL_V0W', "V0W_VLPTNP"	, Val(StrTran(oXmlTot:_infoTotal:_RPrest:_vlrTotalNRetPrinc:TEXT,",",".")) )
		oModel:LoadValue('MODEL_V0W', "V0W_VLPTNA"	, Val(StrTran(oXmlTot:_infoTotal:_RPrest:_vlrTotalNRetAdic:TEXT,",",".")) )
	ElseIf cLayout == "R-2050"
		oModel:LoadValue('MODEL_V0W', "V0W_VLCPAP"	, Val(StrTran(oXmlTot:_infoTotal:_RComl:_vlrCRComl:TEXT,",",".")))
		oModel:LoadValue('MODEL_V0W', "V0W_VLRATA"	, Val(StrTran(oXmlTot:_infoTotal:_RComl:_vlrCRComlSusp:TEXT,",",".")))
	ElseIf cLayout == "R-3010"
		oModel:LoadValue('MODEL_V0W', "V0W_VLRCTT"	, Val(StrTran(oXmlTot:_infoTotal:_RRecEspetDesp:_vlrReceitaTotal:TEXT,",",".")) )
		oModel:LoadValue('MODEL_V0W', "V0W_VLCPTT"	, Val(StrTran(oXmlTot:_infoTotal:_RRecEspetDesp:_vlrCRRecEspetDesp:TEXT,",",".")) )
	EndIf
	
	If oModel:VldData() 
		FwFormCommit( oModel )
		oModel:DeActivate()
	Else
		cErro := TafRetEMsg( oModel )
	EndIf

Return (cErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} grvTotFecha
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
Static Function grvTotFecha(oXmlTot,cFilErp,cLayout,cRecibo)

	Local oModel 		as object
	Local nLine			as numeric
	Local nPosIni		as numeric
	Local cXMLConv		as char
	Local cEvtTot		as char
	Local cErro			as char
	Local cNrRecibo		as char
	Local dDtProcess	as date
	Local aRetInt		as Array

	Private oXmlInfoTot	as object

	oXmlInfoTot := oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFOTOTALCONTRIB
	cXMLConv	:= ""
	cEvtTot		:= ""
	cErro		:= ""
	cNrRecibo	:= ""
	dDtProcess	:= CtoD("  /  /    ")
	aRetInt		:= {}
	nPosIni		:= 0
	nLine		:= 0

	oModel		:= FWLoadModel("TAFA497")

//	cXMLConv	:= XMLSaveStr(xEvtTotalizador)
//	cID			:= TAFGERAID("TAF")
//	cVerReg		:= xFunGetVer()

	cPerApur	:= SubStr(oXmlTot:_REINF:_EVTTOTALCONTRIB:_IDEEVENTO:_PERAPUR:TEXT,6,2)+SubStr(oXmlTot:_REINF:_EVTTOTALCONTRIB:_IDEEVENTO:_PERAPUR:TEXT,1,4)

	dDtProcess	:= StoD(SubStr(oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFORECEV:_DHPROCESS:TEXT,1,4)+SubStr(oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFORECEV:_DHPROCESS:TEXT,6,2)+SubStr(oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFORECEV:_DHPROCESS:TEXT,9,2))
	cHrProcess	:= SubStr(oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFORECEV:_DHPROCESS:TEXT,12,2)+SubStr(oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFORECEV:_DHPROCESS:TEXT,15,2)
	cNrRecibo	:= oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFOTOTALCONTRIB:_NRRECARQBASE:TEXT

	//---- Sempre será uma inclusão
	oModel:SetOperation(MODEL_OPERATION_INSERT)
	oModel:Activate()

	oModel:GetModel( 'MODEL_V0C' )
	oModel:LoadValue('MODEL_V0C', "V0C_FILIAL"	, xFilial("V0C")																)
//	oModel:LoadValue('MODEL_V0C', "V0C_ID"		, cID																			)
//	oModel:LoadValue('MODEL_V0C', "V0C_VERSAO"	, cVerReg																		)
	oModel:LoadValue('MODEL_V0C', "V0C_PERAPU"	, cPerApur																		)
	oModel:LoadValue('MODEL_V0C', "V0C_CODRET"	, oXmlTot:_REINF:_EVTTOTALCONTRIB:_IDERECRETORNO:_IDESTATUS:_CDRETORNO:TEXT		)
	oModel:LoadValue('MODEL_V0C', "V0C_DESCRE"	, oXmlTot:_REINF:_EVTTOTALCONTRIB:_IDERECRETORNO:_IDESTATUS:_DESCRETORNO:TEXT	)
//	oModel:LoadValue('MODEL_V0C', "V0C_DSCRET"	, oXmlTot:_REINF:_EVTTOTALCONTRIB:_IDERECRETORNO:_IDESTATUS:_DESCRETORNO:TEXT	)
	oModel:LoadValue('MODEL_V0C', "V0C_PROTEN"	, oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFORECEV:_NRPROTENTR:TEXT					)
	oModel:LoadValue('MODEL_V0C', "V0C_DTPROC"	, dDtProcess																	)
	oModel:LoadValue('MODEL_V0C', "V0C_HRPROC"	, cHrProcess																	)
	oModel:LoadValue('MODEL_V0C', "V0C_TPEVT"	, oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFORECEV:_TPEV:TEXT							)
	oModel:LoadValue('MODEL_V0C', "V0C_IDEVT"	, oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFORECEV:_IDEV:TEXT							)
	oModel:LoadValue('MODEL_V0C', "V0C_HASH"	, oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFORECEV:_HASH:TEXT							)
	//oModel:LoadValue('MODEL_V0C', "V0C_STATUS"	, "4"																			)
	oModel:LoadValue('MODEL_V0C', "V0C_ATIVO"	, "1"																			)
	oModel:LoadValue('MODEL_V0C', "V0C_EVENTO"	, "I"																			)
	oModel:LoadValue('MODEL_V0C', "V0C_PROTUL"	, AllTrim(cRecibo)																)

	oModel:GetModel( 'MODEL_V0E' )
	oModel:LoadValue('MODEL_V0E', "V0E_FILIAL"	, xFilial("V0E")																)
	oModel:LoadValue('MODEL_V0E', "V0E_NRREC"	, cNrRecibo																		)
	oModel:LoadValue('MODEL_V0E', "V0E_INDEXI"	, oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFOTOTALCONTRIB:_INDEXISTINFO:TEXT			)

	oXmlInfoTot := oXmlTot:_REINF:_EVTTOTALCONTRIB:_INFOTOTALCONTRIB

	If Type("oXmlInfoTot:_RTOM") <> "U"
		If ValType(oXmlInfoTot:_RTOM) == "A"
			For nLine := 1 To Len(oXmlInfoTot:_RTOM)
				If nLine > 1
					oModel:GetModel( "MODEL_V0F" ):lValid:= .T.
					oModel:GetModel( "MODEL_V0F" ):AddLine()
				EndIf
				oModel:GetModel( 'MODEL_V0F' )
				oModel:LoadValue('MODEL_V0F', "V0F_FILIAL"	, xFilial("V0F")																)
				oModel:LoadValue('MODEL_V0F', "V0F_CNPJPR"	, oXmlInfoTot:_RTOM[nLine]:_CNPJPRESTADOR:TEXT									)
				oModel:LoadValue('MODEL_V0F', "V0F_VLRBRE"	, Val(StrTran(oXmlInfoTot:_RTOM[nLine]:_VLRTOTALBASERET:TEXT,",","."))			)
				oModel:LoadValue('MODEL_V0F', "V0F_CRTOM"	, oXmlInfoTot:_RTOM[nLine]:_INFOCRTOM:_CRTOM:TEXT								)
				oModel:LoadValue('MODEL_V0F', "V0F_VLRTOM"	, Val(StrTran(oXmlInfoTot:_RTOM[nLine]:_INFOCRTOM:_VLRCRTOM:TEXT,",","."))		)
				oModel:LoadValue('MODEL_V0F', "V0F_VLRSUS"	, Val(StrTran(oXmlInfoTot:_RTOM[nLine]:_INFOCRTOM:_VLRCRTOMSUSP:TEXT,",","."))	)
			Next
		Else
				oModel:GetModel( 'MODEL_V0F' )
				oModel:LoadValue('MODEL_V0F', "V0F_FILIAL"	, xFilial("V0F")																)
				oModel:LoadValue('MODEL_V0F', "V0F_CNPJPR"	, oXmlInfoTot:_RTOM:_CNPJPRESTADOR:TEXT											)
				oModel:LoadValue('MODEL_V0F', "V0F_VLRBRE"	, Val(StrTran(oXmlInfoTot:_RTOM:_VLRTOTALBASERET:TEXT,",","."))					)
				oModel:LoadValue('MODEL_V0F', "V0F_CRTOM"	, oXmlInfoTot:_RTOM:_INFOCRTOM:_CRTOM:TEXT										)
				oModel:LoadValue('MODEL_V0F', "V0F_VLRTOM"	, Val(StrTran(oXmlInfoTot:_RTOM:_INFOCRTOM:_VLRCRTOM:TEXT,",","."))				)
				oModel:LoadValue('MODEL_V0F', "V0F_VLRSUS"	, Val(StrTran(oXmlInfoTot:_RTOM:_INFOCRTOM:_VLRCRTOMSUSP:TEXT,",","."))			)
		EndIf
	EndIf

	If Type("oXmlInfoTot:_RPREST") <> "U"
		If ValType(oXmlInfoTot:_RPREST) == "A"
			For nLine := 1 To Len(oXmlInfoTot:_RPREST)
				If nLine > 1
					oModel:GetModel( "MODEL_V0G" ):lValid:= .T.
					oModel:GetModelvamos ( "MODEL_V0G" ):AddLine()
				EndIf
				oModel:GetModel( 'MODEL_V0G' )
				oModel:LoadValue('MODEL_V0G', "V0G_FILIAL"	, xFilial("V0G")															)
				oModel:LoadValue('MODEL_V0G', "V0G_TPINST"	, oXmlInfoTot:_RPREST[nLine]:_TPINSCTOMADOR:TEXT							)
				oModel:LoadValue('MODEL_V0G', "V0G_NRINST"	, oXmlInfoTot:_RPREST[nLine]:_NRINSCTOMADOR:TEXT							)
				oModel:LoadValue('MODEL_V0G', "V0G_VLRBRE"	, Val(StrTran(oXmlInfoTot:_RPREST[nLine]:_VLRTOTALBASERET:TEXT,",","."))	)
				oModel:LoadValue('MODEL_V0G', "V0G_VLRPRI"	, Val(StrTran(oXmlInfoTot:_RPREST[nLine]:_VLRTOTALRETPRINC:TEXT,",","."))	)
				oModel:LoadValue('MODEL_V0G', "V0G_VLRADI"	, Val(StrTran(oXmlInfoTot:_RPREST[nLine]:_VLRTOTALRETADIC:TEXT,",","."))	)
				oModel:LoadValue('MODEL_V0G', "V0G_VLRNPR"	, Val(StrTran(oXmlInfoTot:_RPREST[nLine]:_VLRTOTALNRETPRINC:TEXT,",","."))	)
				oModel:LoadValue('MODEL_V0G', "V0G_VLRNAD"	, Val(StrTran(oXmlInfoTot:_RPREST[nLine]:_VLRTOTALNRETADIC:TEXT,",","."))	)
			Next
		Else
				oModel:GetModel( 'MODEL_V0G' )
				oModel:LoadValue('MODEL_V0G', "V0G_FILIAL"	, xFilial("V0G")															)
				oModel:LoadValue('MODEL_V0G', "V0G_TPINST"	, oXmlInfoTot:_RPREST:_TPINSCTOMADOR:TEXT									)
				oModel:LoadValue('MODEL_V0G', "V0G_NRINST"	, oXmlInfoTot:_RPREST:_NRINSCTOMADOR:TEXT									)
				oModel:LoadValue('MODEL_V0G', "V0G_VLRBRE"	, Val(StrTran(oXmlInfoTot:_RPREST:_VLRTOTALBASERET:TEXT,",","."))			)
				oModel:LoadValue('MODEL_V0G', "V0G_VLRPRI"	, Val(StrTran(oXmlInfoTot:_RPREST:_VLRTOTALRETPRINC:TEXT,",","."))			)
				oModel:LoadValue('MODEL_V0G', "V0G_VLRADI"	, Val(StrTran(oXmlInfoTot:_RPREST:_VLRTOTALRETADIC:TEXT,",","."))			)
				oModel:LoadValue('MODEL_V0G', "V0G_VLRNPR"	, Val(StrTran(oXmlInfoTot:_RPREST:_VLRTOTALNRETPRINC:TEXT,",","."))			)
				oModel:LoadValue('MODEL_V0G', "V0G_VLRNAD"	, Val(StrTran(oXmlInfoTot:_RPREST:_VLRTOTALNRETADIC:TEXT,",","."))			)
		EndIf
	EndIf

	If Type("oXmlInfoTot:_RRECREPAD") <> "U"
		If ValType(oXmlInfoTot:_RRECREPAD) == "A"
			For nLine := 1 To Len(oXmlInfoTot:_RRECREPAD)
				If nLine > 1
					oModel:GetModel( "MODEL_V0H" ):lValid:= .T.
					oModel:GetModel( "MODEL_V0H" ):AddLine()
				EndIf
				oModel:GetModel( 'MODEL_V0H' )
				oModel:LoadValue('MODEL_V0H', "V0H_FILIAL"	, xFilial("V0H")																)
				oModel:LoadValue('MODEL_V0H', "V0H_CNPJAD"	, oXmlInfoTot:_RRECREPAD[nLine]:_CNPJASSOCDESP:TEXT								)
				oModel:LoadValue('MODEL_V0H', "V0H_VLRREP"	, Val(StrTran(oXmlInfoTot:_RRECREPAD[nLine]:_VLRTOTALREP:TEXT,",","."))			)
				oModel:LoadValue('MODEL_V0H', "V0H_VLRRET"	, Val(StrTran(oXmlInfoTot:_RRECREPAD[nLine]:_VLRCRRECREPAD:TEXT,",","."))		)
				oModel:LoadValue('MODEL_V0H', "V0H_VLRNRE"	, Val(StrTran(oXmlInfoTot:_RRECREPAD[nLine]:_VLRCRRECREPADSUSP:TEXT,",","."))	)
			Next
		Else
				oModel:GetModel( 'MODEL_V0H' )
				oModel:LoadValue('MODEL_V0H', "V0H_FILIAL"	, xFilial("V0H")																)
				oModel:LoadValue('MODEL_V0H', "V0H_CNPJAD"	, oXmlInfoTot:_RRECREPAD:_CNPJASSOCDESP:TEXT									)
				oModel:LoadValue('MODEL_V0H', "V0H_VLRREP"	, Val(StrTran(oXmlInfoTot:_RRECREPAD:_VLRTOTALREP:TEXT,",","."))				)
				oModel:LoadValue('MODEL_V0H', "V0H_VLRRET"	, Val(StrTran(oXmlInfoTot:_RRECREPAD:_VLRCRRECREPAD:TEXT,",","."))				)
				oModel:LoadValue('MODEL_V0H', "V0H_VLRNRE"	, Val(StrTran(oXmlInfoTot:_RRECREPAD:_VLRCRRECREPADSUSP:TEXT,",","."))			)
		EndIf
	EndIf

	If Type("oXmlInfoTot:_RCOML") <> "U"
		If ValType(oXmlInfoTot:_RCOML) == "A"
			For nLine := 1 To Len(oXmlInfoTot:_RCOML)
				If nLine > 1
					oModel:GetModel( "MODEL_V0I" ):lValid:= .T.
					oModel:GetModel( "MODEL_V0I" ):AddLine()
				EndIf
				oModel:GetModel( 'MODEL_V0I' )
				oModel:LoadValue('MODEL_V0I', "V0I_FILIAL"	, xFilial("V0I")														)
				oModel:LoadValue('MODEL_V0I', "V0I_SEQUEN"	, StrZero(nLine,3)														)
				oModel:LoadValue('MODEL_V0I', "V0I_CRCOML"	, oXmlInfoTot:_RCOML[nLine]:_CRCOML:TEXT								)
				oModel:LoadValue('MODEL_V0I', "V0I_VRCOML"	, Val(StrTran(oXmlInfoTot:_RCOML[nLine]:_VLRCRCOML:TEXT,",","."))		)
				oModel:LoadValue('MODEL_V0I', "V0I_VRCOMS"	, Val(StrTran(oXmlInfoTot:_RCOML[nLine]:_VLRCRCOMLSUSP:TEXT,",","."))	)
			Next
		Else
			oModel:GetModel( 'MODEL_V0I' )
			oModel:LoadValue('MODEL_V0I', "V0I_FILIAL"	, xFilial("V0I")															)
			oModel:LoadValue('MODEL_V0I', "V0I_SEQUEN"	, StrZero(nLine,3)															)
			oModel:LoadValue('MODEL_V0I', "V0I_CRCOML"	, oXmlInfoTot:_RCOML:_CRCOML:TEXT											)
			oModel:LoadValue('MODEL_V0I', "V0I_VRCOML"	, Val(StrTran(oXmlInfoTot:_RCOML:_VLRCRCOML:TEXT,",","."))					)
			oModel:LoadValue('MODEL_V0I', "V0I_VRCOMS"	, Val(StrTran(oXmlInfoTot:_RCOML:_VLRCRCOMLSUSP:TEXT,",","."))				)
		EndIf
	EndIf

	If Type("oXmlInfoTot:_RCPRB") <> "U"
		If ValType(oXmlInfoTot:_RCPRB) == "A"
			For nLine := 1 To Len(oXmlInfoTot:_RCPRB)
				If nLine > 1
					oModel:GetModel( "MODEL_V0J" ):lValid:= .T.
					oModel:GetModel( "MODEL_V0J" ):AddLine()
				EndIf
				oModel:GetModel( 'MODEL_V0J' )
				oModel:LoadValue('MODEL_V0J', "V0J_FILIAL"	, xFilial("V0J")														)
				oModel:LoadValue('MODEL_V0J', "V0J_CODREC"	, oXmlInfoTot:_RCPRB[nLine]:_CRCPRB:TEXT								)
				oModel:LoadValue('MODEL_V0J', "V0J_VLRCPT"	, Val(StrTran(oXmlInfoTot:_RCPRB[nLine]:_VLRCRCPRB:TEXT,",","."))		)
				oModel:LoadValue('MODEL_V0J', "V0J_VLRCPS"	, Val(StrTran(oXmlInfoTot:_RCPRB[nLine]:_VLRCRCPRBSUSP:TEXT,",","."))	)
			Next
		Else
				oModel:GetModel( 'MODEL_V0J' )
				oModel:LoadValue('MODEL_V0J', "V0J_FILIAL"	, xFilial("V0J")														)
				oModel:LoadValue('MODEL_V0J', "V0J_CODREC"	, oXmlInfoTot:_RCPRB:_CRCPRB:TEXT										)
				oModel:LoadValue('MODEL_V0J', "V0J_VLRCPT"	, Val(StrTran(oXmlInfoTot:_RCPRB:_VLRCRCPRB:TEXT,",","."))				)
				oModel:LoadValue('MODEL_V0J', "V0J_VLRCPS"	, Val(StrTran(oXmlInfoTot:_RCPRB:_VLRCRCPRBSUSP:TEXT,",","."))			)
		EndIf
	EndIf

	If oModel:VldData() 
		FwFormCommit( oModel )
		oModel:DeActivate()
	Else
		cErro := TafRetEMsg( oModel )
	EndIf

	oModel:DeActivate()

Return (cErro)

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
			ConOut("Erro na limpeza das inconsitências: " + TCSQLError())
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

