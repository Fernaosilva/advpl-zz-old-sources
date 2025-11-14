#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"

#DEFINE TAMMAXXML 075000  //Tamanho Maximo do XML
#DEFINE TAMMSIGN  004000  //Tamanho médio da assinatura 

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFProc5 
Chama rotina responsavel por verificar os registros que devem ser 
Consultados.
      
@return Nil 

@author Evandro dos Santos Oliveira
@since 07/11/2013 - Alterado 18/05/2015
@version 1.0
@obs - Rotina separada do fonte TAFAINTEG e realizado tratamentos especificos
		para a utilização do Job5 realizando a chamada individualmente e utilizando
		o schedDef para a execução no schedule.
/*/
//----------------------------------------------------------------------------  
Function TAFProc5()
Local lJob as logical
Local lEnd as logical

lJob := .F.
lEnd := .F.

lJob := IsBlind()

ConOut('Rotina de Transmissão de eventos e-Social - Empresa: ' + cEmpAnt + ' Filial: ' + cFilAnt)

If lJob
	TAFProc5TSS(lJob,,,,,@lEnd)
Else
	Processa( {||TAFProc5TSS(lJob,,,,,@lEnd)}, "Aguarde...", "Executando rotina de Transmissão",  )
EndIf

If lEnd .And. !lJob
	MsgInfo("Processo finalizado.")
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
     	
@return Nil 

@author Evandro dos Santos Oliveira
@since 07/11/2013
@version 1.0
/*/
//---------------------------------------------------------------------------    
Function TAFProc5Tss(lJob, aEvtsESoc, cStatus, aIdTrab, cRecNos, lEnd, cMsgRet)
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
Local aXmls			as array
Local nByteXML		as numeric
Local oXml			as object
Local cMsgProc   	as char
Local aRetorno		as array
Local aRetAux		as array
Local cAmbte		as char
Local cBancoDB 		as char

Default cStatus 	:= ""
Default aEvtsESoc	:= {}
Default aIdTrab 	:= {}
Default cRecNos		:= ""
Default cMsgRet 	:= ""
Default lEnd		:= .T.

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
aXmls			:= {}
nByteXML		:= 0
oXml			:= Nil 
cMsgProc   		:= ""
aRetorno		:= {}
aRetAux			:= {}
cAmbte			:= "2"
cBancoDB 		:= Upper(AllTrim(TcGetDB()))
	
cStatus 	:= IIf(Empty(cStatus),'2',cStatus)
aEvtsESoc 	:= IIf(Empty(aEvtsESoc),TAFRotinas(,,.T.,2),aEvtsESoc)

// Tratamento para funcionalidade via Job/Schedule 
If !lJob                        
	ProcRegua(Len(aEvtsESoc))	
EndIf 

cMsgProc := "Verificando itens transmitidos para o RET. "

cQry := TAFQryXMLeSocial(cBancoDB,nTopSlct,,cStatus,aEvtsESoc,aIdTrab,cRecNos, cMsgProc )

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
			cId := STRTRAN((cAliasRegs)->LAYOUT,"-","") + (cAliasRegs)->ID + (cAliasRegs)->VERSAO
			aAdd(aXmls,{"",cId,(cAliasRegs)->RECTAB,(cAliasRegs)->LAYOUT,(cAliasRegs)->ALIASEVT})

		EndIf
		(cAliasRegs)->(dbSkip())
	EndDo
Else
	cMsgProc := "0 documento(s)  consultado(s)."
	ConOut(cMsgProc)
EndIf

If Len(aXmls) > 0
  	aRetAux := TAFConRg(aXmls,cAmbte)
  	If Len(aRetAux) > 0
  		aAdd(aRetorno,aRetAux)
  	EndIf
EndIf

Return (aRetorno)

//---------------------------------------------------------------------------
/*/{Protheus.doc} TAFConRg  
Realiza consulta dos registros transmitidos.

@param	_aXmls  	- Array com os dados do Xml (não se aplica a essa função)       
		_cAmbte	- Ambiente de Transmissão/Consulta 		  
					  [x][1] - Xml do Evento
					  [x][2] - Id(chave para transmissão)
					  [x][3] - RecNo do Evento na sua respectiva tabela
					  [x][4] - Layout que correspondente ao evento
					  [x][5] - Alias correspondente ao Evento
		_lGrvRet	- Determina se deve ocorrer a gravação dos status    

@return aRetorno	- Retorno completo do método de consulta  

@author Evandro dos Santos Oliveira
@since 19/11/2013
@version 1.0
/*/
//---------------------------------------------------------------------------    
Static Function TAFConRg(_aXmls, _cAmbte, _lGrvRet)
Local oSocial 	as object
Local cUrl		as char
Local cCheckURL	as char
Local nY 		as numeric
Local lRet		as logical
Local cStatus   as char
Local cIdEnt	as char
Local cUserTk	as char
Local cMsgRet	as char
Local oHashXML	as object
Local cIdAux	as char
Local xRetXML	:= Nil
Local aRetorno  as array
Local aAreaC9V	as array
Local lAtuStats as logical
Local cAuxSts	as char
Local aCampos	as array
Local cExclCmp	as char
Local cAliasTb	as char
Local aInfRegs	as array
Local cTabOpen 	as char
Local cLayOut	as char

Default _cAmbte	 := ""
Default _aXmls   := {}
Default _lGrvRet := .T.  

oSocial 	:= Nil
cUrl		:= GetMv("MV_TAFSURL") 
cCheckURL	:= ""
nY 			:= 1  
lRet		:= .F.
cStatus   	:= ""
cIdEnt		:= ""
cUserTk		:= ""
cMsgRet		:= ""
oHashXML	:= Nil 
cIdAux		:= ""
xRetXML		:= Nil
aRetorno  	:= {}
aAreaC9V	:= {}
lAtuStats 	:= .F.
cAuxSts		:= ""
aCampos		:= {}
cExclCmp	:= ""
cAliasTb	:= ""
aInfRegs	:= {}
cTabOpen 	:= ""
cLayOut		:= ""

cIdEnt  := TAFRIdEnt()
cUserTk := "TOTVS" 

If Empty(AllTrim(cUrl))
	xTAFMsgJob("O parâmetro MV_TAFSURL não está preenchido")
	Return Nil 
EndIf

If !("TSSWSSOCIAL.APW" $ Upper(cUrl)) 
	cCheckURL := cUrl
	cUrl += "/TSSWSSOCIAL.apw"
Else
	cCheckURL := Substr(cUrl,1,Rat("/",cUrl)-1)
EndIf	

If TAFCTSpd(cCheckURL)
	
	oSocial 									:= WSTSSWSSOCIAL():New() 
	oSocial:_Url 								:= cUrl
	oSocial:oWSENTCONSDADOS:cAMBIENTE		:= _cAmbte
	oSocial:oWSENTCONSDADOS:cID_ENT   		:= cIdEnt
	oSocial:oWSENTCONSDADOS:cUSERTOKEN  	:= cUserTk
   
	oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS := WsClassNew("TSSWSSOCIAL_ARRAYOFENTCONSDOC")
	oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC :={}   
	
	For nY := 1 To Len(_aXmls)
		xTAFMsgJob("Iniciando Consulta - Layout " + _aXmls[nY][4] + " - Id " + _aXmls[nY][2]) 
    	aAdd(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC,WsClassNew("TSSWSSOCIAL_ENTCONSDOC"))
		Atail(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC):CCODIGO	:= _aXmls[nY][4]
		Atail(oSocial:oWSENTCONSDADOS:oWSENTCONSDOCS:oWSENTCONSDOC):CID		:= _aXmls[nY][2] 
	Next nY   
	
	lRet := oSocial:consultarDocumentos() 
	If ValType(lRet) == "L"   
	
		oHashXML	:=	AToHM(_aXmls, 2, 3 )
		_aXmls := {}
		aRetorno := oSocial:oWSCONSULTARDOCUMENTOSRESULT:oWSSAIDACONSDOCS:oWSSAIDACONSDOC
		If (_lGrvRet)
			If ValType(oSocial:oWSCONSULTARDOCUMENTOSRESULT:oWSSAIDACONSDOCS) <> "U"
				For nY := 1 To Len(oSocial:oWSCONSULTARDOCUMENTOSRESULT:oWSSAIDACONSDOCS:oWSSAIDACONSDOC)

					cIdAux := AllTrim(oSocial:oWSCONSULTARDOCUMENTOSRESULT:oWSSAIDACONSDOCS:oWSSAIDACONSDOC[nY]:CID)
					HMGet( oHashXML , cIdAux ,@xRetXML )	
					
					If ValType(xRetXML[1][3]) == "N"
					
						cAliasTb := xRetXML[1][5]
						If !(cAliasTb $ cTabOpen)
							cTabOpen += "|" + cAliasTb
							
							If Len(aCampos) == 0 .And. cAliasTb $ "C9V|T1U|T1V|T0F" 
								cExclCmp := cAliasTb + "_FILIAL|"
								cExclCmp += cAliasTb + "_ID|" 
								cExclCmp += cAliasTb + "_VERSAO|" 
								cExclCmp += cAliasTb + "_NOMEVE|" 
								cExclCmp += cAliasTb + "_DTALT|" 
								cExclCmp += cAliasTb + "_STATUS" 
								aCampos := xFunGetSX3(cAliasTb,cExclCmp,.F.)
								dbSelectArea("C9V")
								C9V->(dbSetOrder(16))
							EndIf
						EndIf
						dbSelectArea(cAliasTb)
						(cAliasTb)->(dbGoTo(xRetXML[1][3]))
					
						cLayOut := xRetXML[1][4]  
						dbGoTo(xRetXML[1][3])
						If oSocial:oWSCONSULTARDOCUMENTOSRESULT:oWSSAIDACONSDOCS:oWSSAIDACONSDOC[nY]:LSUCESSO
						    
						  	// |Status de Retorno dos Documentos	 
							// |
						   	// |1 - Documento recebido
					   		// |2 - Documento aguardando transmissão
					   		// |3 - Documento transmitido aguardando retorno
					      	// |4 - Documento com erro de schema
					  		// |5 - Documento rejeitado
					  		// |6 - Documento autorizado 						   
			            	cStatus :=  oSocial:oWSCONSULTARDOCUMENTOSRESULT:oWSSAIDACONSDOCS:oWSSAIDACONSDOC[nY]:CSTATUS 
						   	
						   If cAliasTb $ "C9V|T1U|T1V|T0F"
						  		//Guardo os valores do registro para posteriormente replicar no original
						  		//Quando for evento de admissão (inclusão) nao preciso replicar as informações para o registro original
						  		If cLayOut <> "S-2200" .Or. (cLayOut == "S-2200" .And. C9V->C9V_EVENTO == "A")
									For nY := 1 := 1 To Len(aCampos)
										aAdd(aInfRegs,{("C9V" + AllTrim(Substr(aCampos[nY][2],4))),(cAliasTb)->&(aCampos[nY][2])})
									Next nY
								EndIf
								//procuro o registro original
						   		If C9V->(MsSeek(xFilial("C9V")+(cAliasTb)->&(cAliasTb+"_ID")+PADR("ORIGI",GetSx3Cache("C9V_NOMEVE","X3_TAMANHO"))+ "1"))
						   			cAuxSts := FAtuStsTSS(cStatus,cIdAux,cLayOut)
						   			If !Empty(cAuxSts)
						   				//Gravo as informações do registro de retorno no registro original
						   				RecLock(("C9V"),.F.)
						   				C9V->C9V_STATUS := cAuxSts 
		
						   				If cAuxSts == '4' .And. Len(aInfRegs) > 0
							   				For nY := 1 To Len(aInfRegs)
							   					C9V->&(aInfRegs[nY][1]) := aInfRegs[nY][2]  
							   				Next nY
							   				C9V->C9V_EVENTO := "A"
							   			EndIf
						   				C9V->(MsUnlock())	
						   			EndIf 	
						   		EndIf
						   		dbGoTo(xRetXML[1][3])
						   		lAtuStats := .T.
						   		aInfRegs := {}
						   	Else
						   		dbGoTo(xRetXML[1][3])	
						   	EndIf
						   	
						   	If !lAtuStats
					   			cAuxSts := FAtuStsTSS(cStatus,cIdAux,cLayOut)
					   		EndIf
					   		//Gravo o status do registro de retorno
				   			If !Empty(cAuxSts)
				   				RecLock((cAliasTb),.F.)
				   				(cAliasTb)->&(cAliasTb+"_STATUS") := cAuxSts 
				   				(cAliasTb)->(MsUnlock())	
				   			EndIf
				   			
						Else
							cMsgRet := "Layout " + cLayOut + " - Id " + cIdAux  + " Problemas no Arquivo: " 
							cMsgRet += oSocial:oWSCONSULTARDOCUMENTOSRESULT:oWSSAIDACONSDOCS:oWSSAIDACONSDOC[nY]:CDETSTATUS
							RecLock((cAliasTb),.F.)
				   			(cAliasTb)->&(cAliasTb+"_STATUS") := '3' 
				   			(cAliasTb)->(MsUnlock())	
							Conout(cMsgRet)
						EndIf
					Else
						cMsgRet := "Id " + cIdAux +" não encontrado no lote de envio. "
					EndIf
				Next nY
			Else
				cMsgRet := "Tipo de dado Indefinido no retorno do WS."
			EndIf
		EndIf
	Else
		cMsgRet := "Retorno do WS não é do tipo lógico."
	EndIf
Else
	cMsgRet := "Não foi possivel conectar com o servidor TSS"
EndIf

If !Empty(cMsgRet)
	ConOut(cMsgRet)
EndIf

Return aRetorno 

/*/{Protheus.doc} FAtuStsTSS
(long_description)
@author evandro.oliveira
@since 08/04/2016
@version 1.0
@param cStatus, character, (Status retornado pelo WS)
@param cIdAux, character, (Id do evento)
@param _cLay, ${param_type}, (Layout do Evento)
@return ${cRet)
/*/
Static Function FAtuStsTSS(cStatus, cIdAux, _cLay)
Local cRet as char

cRet := ""

   	Do Case
	   	Case cStatus == "1"
	   		Conout("Layout " + _cLay + " - Id " + cIdAux + " - Documento recebido")
			cRet := '4' 
	   	Case cStatus == "2"  
	   		Conout("Layout " + _cLay + " - Id " + cIdAux + " - Documento aguardando")	
	   	Case cStatus == "3"  
	   		Conout("Layout " + _cLay + " - Id " + cIdAux + " - Documento aguardando retorno")		   		
	   	Case cStatus == "4"
	   		Conout("Layout " + _cLay + " - Id " + cIdAux + " - Documento com erro de schema ")
			cRet := '3'	
	   	Case cStatus == "5" 
	   		Conout("Layout " + _cLay + " - Id " + cIdAux + " - Documento rejeitado ")
			cRet := '3'
	   	Case cStatus == "6"
	   		Conout("Layout " + _cLay + " - Id " + cIdAux + " - Documento autorizado ")
			cRet := '4'
   	EndCase

Return cRet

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

