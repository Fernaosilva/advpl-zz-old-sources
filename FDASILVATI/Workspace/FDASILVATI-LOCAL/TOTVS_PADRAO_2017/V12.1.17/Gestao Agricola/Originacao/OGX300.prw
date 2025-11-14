#Include 'tbiconn.ch'
#Include 'protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#include "OGX300.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} OGX300
Função para execução somente via Schedule.
Integração com a M2M para atualizção de Moeda e Indices de Mercado

@author thiago.rover
@since 28/06/2017
@version P12
@type OGX300()
/*/    
//-------------------------------------------------------------------

Function OGX300(aParam)

	Local c_EmpAGro := aParam[1] //empresa
	Local c_FilAgro := aParam[2] //filial

	//ConOut(c_EmpAGro)
	//ConOut(c_FilAgro)

	ConOut(STR0001) //"Iniciando Schedule - Integração M2M"

	RpcSetType ( 3 )
	PREPARE ENVIRONMENT EMPRESA c_empAGRO FILIAL c_filAGRO 

	OGX300A()

	RESET ENVIRONMENT

	ConOut(STR0002) //"Fim Schedule - Integração M2M"

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} OGX300A
Função de Integração com a M2M para atualizção de Moeda e 
Indices de Mercado.

@author thiago.rover
@since 28/06/2017
@version P12
@type OGX300()
@uso OGX300,OGA420
/*/   
//-------------------------------------------------------------------
Function OGX300A(cIndiceM, cData, cTipAtu) 	

	Local nTimeOut := 120   
	Local aHeadOut := {}
	Local cHeadRet := ""
	Local sPostRet := ""
	Local cParam   := ""
	Local cJson
	Local oObjJSON   := JsonObject():New()
	Local lContinua  := .T.
	Local nTent := 0
	Local lMoeda := .F.

	Default cIndiceM 	:= ""
	Default cData 		:= ""
	Default cTipAtu 	:= ""

	Private lRet	 := .F.
	Private oObjJSONTK := Nil
	Private cEmail  		:= SuperGetMv("MV_AGRO201")
	Private cPassw  		:= SuperGetMv("MV_AGRO202")
	Private cUrlAut 		:= SuperGetMv("MV_AGRO200")
	Private cUrlFuturo      := SuperGetMv("MV_AGRO203")
	Private cUrlAtual       := SuperGetMv("MV_AGRO204")

	ConOut(STR0003) //"Atualização de moedas e índices de mercado iniciando..."

	If !Empty(cUrlAut)

		While lContinua 

			If lRet == .F. .and. nTent < 3

				If !Empty(cEmail) .AND. !Empty(cPassw)

					oObjJSON["email"]    := cEmail
					oObjJSON["password"] := cPassw
					cJson := FWJsonSerialize(oObjJSON)
					AAdd( aHeadOut, "Content-Type: application/json" )   

					sPostRet := HttpPost(cUrlAut,cParam,cJson,nTimeOut,aHeadOut,@cHeadRet)

					If cTipAtu == "MOEDA" //"Atualizando Moeda..."
						ConOut(STR0004)
						lRet := VLDMOEDA(sPostRet, cIndiceM) 

					ElseIf cTipAtu == "INDICE"
						ConOut(STR0005) //"Atualizando Indice..."
						lRet := VLDINDIC(sPostRet, cIndiceM, cData)						
					Else
						If !lMoeda 
							ConOut(STR0004) ////"Atualizando Moeda..."
							lRet := VLDMOEDA(sPostRet) 
							lMoeda := lRet

							If lMoeda == .T. 
								//moeda foi atualiza, linpa variaveis para atualizar indices
								nTent := 0
								lRet  := .F.
							EndIf
						Else
							ConOut(STR0005) //"Atualizando Indice..."
							lRet := VLDINDIC(sPostRet)
						EndIf
					EndIf
				Else
					IF IsBlind()		
						ConOut(STR0006) //"Parâmetro referente ao MV de E-mail ou Passworda está vazio"
					Else
						MsgInfo(STR0006,STR0007) //"Parâmetro referente ao MV de E-mail ou Passworda está vazio"##Atenção
					EndIf
					lContinua := .F.				

				EndIf
				nTent++
			Else	
				If nTent >= 3
					IF IsBlind()		
						ConOut(STR0008) //Ocorreu um erro de conexão com o parceiro M2M. Moeda ou Índice não foi atualizado
					EndIf	
				EndIf	
				exit
			EndIf  
		EndDo
	Else

		IF IsBlind()		
			ConOut(STR0009) //Parâmetro de autenticação está vazio, favor preencher com uma url valida.
		Else
			MsgInfo(STR0009,STR0007)
		EndIf
	EndIf

	ConOut(STR0010) //Atualização de moedas e índices finalizado...

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} VLDMOEDA
Função estatica, nela será relizado a validação do Token 
e solicitação da moeda para API M2M

@author thiago.rover
@since 28/06/2017
@version P12
@type VLDMOEDA(sPostRet)
/*/   
//-------------------------------------------------------------------

Static Function VLDMOEDA(sPostRet, cIndiceM)

	Local lRet  		:= .T. 
	Local aArea 		:= GetArea()

	private cod 

	//Deseralizando o Json no objeto oObjJSONTK
	If !FWJsonDeserialize(sPostRet, @oObjJSONTK)
		Return .F.
	EndIf	

	If oObjJSONTK:status == "Success"

		dbSelectAreA("NJ7")
		dbSetOrder(1)
		NJ7->(DbGoTop())

		//Valida se é chamada pelo OGA420
		If !empty(cIndiceM)


			If dbSeek(xFilial( "NJ7" )+cIndiceM)

				If !Empty(NJ7->NJ7_IDEXT1)
					lRet := .T.
					ticker:= Alltrim(NJ7->NJ7_IDEXT1)

					cod := Alltrim(cIndiceM)

					If !RQSTJSON(oObjJSONTK:response:token, ticker, cod, "PTAX") 
						lRet := .F.
					Endif
				Else				
					Conout(STR0011 + " (" + cIndiceM + ")") //PTAX para moeda solicitada não existente, favor cadastrar o código no De\Para.
				EndIf

				If !Empty(NJ7->NJ7_IDEXT2)
					lRet := .T.
					ticker:= Alltrim(NJ7->NJ7_IDEXT2)

					cod := Alltrim(cIndiceM)

					If !RQSTJSON(oObjJSONTK:response:token, ticker, cod, "FUTURA") 
						lRet := .F.
					Endif
				Else
					Conout(STR0012 + " (" + cIndiceM + ")") //Cotação Futura para moeda solicitada não existente, favor cadastrar o código no De\Para.
				Endif

			EndIf

		Else //Caso seja falso não foi passado cIndiceM então faz atualização de todas as moedas

			If dbSeek(xFilial( "NJ7" )+NJ7->NJ7_CODPRO)

				While !NJ7->( EOF()) .AND. lRet 

					If !Empty(NJ7->NJ7_IDEXT1)
						ticker:= Alltrim(NJ7->NJ7_IDEXT1)

						cod := Alltrim(NJ7->NJ7_CODPRO)

						if !RQSTJSON(oObjJSONTK:response:token, ticker, cod, "PTAX") 
							lRet := .F.
						Endif
					EndIf

					If !Empty(NJ7->NJ7_IDEXT2) .and. !lRet  
						ticker:= Alltrim(NJ7->NJ7_IDEXT2)

						cod := Alltrim(NJ7->NJ7_CODPRO)

						if !RQSTJSON(oObjJSONTK:response:token, ticker, cod, "FUTURA") 
							lRet := .F.
						else
							lRet := .T.
						Endif
					Endif

					RestArea(aArea)

					NJ7->( DbSkip() )

				Enddo 

				If NJ7->( EOF()) 
					lRet := .T. 
				EndIf

			Endif
		EndIf
	Else
		Return .f.
	EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} RQSTJSON
Função estatica, nela será utilizado um url juntamente com o Token valido
para requisitar o json com as cotações de moeda e também a atualização 
da tabela SM2.
@author thiago.rover
@since 28/06/2017
@version P12
@type RQSTJSON
/*/   
//-------------------------------------------------------------------

Static Function RQSTJSON(token, ticker, cod, tipo)

	Local nTimeOut := 120   
	Local aHeadOut := {}
	Local cHeadRet := ""
	Local sPostRet := ""
	Local cParam   := ""
	Local cJson
	Local cUrl
	Local oObjJSON   := JsonObject():New()
	Local oObjJSONRQ := Nil
	Local nX		 := 0
	Local nX2		 := 0
	Local aObjJSONRQ := {}  
	Local lContinua  := .T.
	Local ddata
	Local aArea      := GetArea()
	Local dRecebe
	Local cRecebe	 


	While lContinua 

		nX2++

		ddata := DAYSUB(DDATABASE, NX2)

		If !Empty(NJ7->NJ7_IDEXT1) .AND. tipo == "PTAX"	//Código Atual

			cUrl      := cUrlFuturo+Escape(token)

			//Setando no ObjJSON os parâmetros de data inicial e data final
			oObjJSON["ticker"]    := ticker
			oObjJSON["startDate"] := Year2Str(ddata) +"-"+ Month2Str(ddata) +"-"+ Day2Str(ddata) 
			oObjJSON["endDate"]   := Year2Str(dDataBase) +"-"+ Month2Str(dDataBase) +"-"+ Day2Str(dDataBase) 

		ElseIf !Empty(NJ7->NJ7_IDEXT2) .AND. tipo == "FUTURA" //Código Futuro

			cUrl     := cUrlAtual+Escape(token)

			//Setando no ObjJSON os parâmetros de curva e data
			oObjJSON["ticker"]    := ticker
			oObjJSON["curveDate"] := Year2Str(ddata) +"-"+ Month2Str(ddata) +"-"+ Day2Str(ddata) 

		EndIf


		//Serilizando o objeto cJson 
		cJson := FWJsonSerialize(oObjJSON)
		AAdd( aHeadOut, "Content-Type: application/json" )   

		//Resquisição HttpPost contendo todos os parâmetro
		sPostRet := HttpPost(cUrl,cParam,cJson,nTimeOut,aHeadOut,@cHeadRet)

		//Deserilização do json para o objeto oObjJSONRQ
		If !FWJsonDeserialize(sPostRet, @oObjJSONRQ)
			//ConOut(STR0013) //Ocorreu erro no processamento do Json
			Conout(STR0008) //"Ocorreu um erro de conexão com o parceiro M2M. Moeda ou Índice não foi atualizado."
			return .F.
		EndIf	

		//Validação de status do Json
		If oObjJSONRQ:status <> "Success"
			return .F.
		EndIf

		//Moeda2 Dolar
		Aadd(aObjJSONRQ, oObjJSONRQ)

		If !Empty(NJ7->NJ7_IDEXT1) .Or. !Empty(NJ7->NJ7_IDEXT2)	//Código Atual e Código

			If tipo == "PTAX"

				If Len(aObjJSONRQ[nX2]:response:values) > 0 

					lContinua := .F.

				EndIf	
			Else
				IF Len(aObjJSONRQ[nX2]:response:curves) > 0

					lContinua := .F.

				EndIf
			EndIf
		EndIf
	EndDo

	//Estrutura que seta valor nos campos

	dbSelectArea("SM2") //Seleciona o Registro "SM2"
	dbSetOrder(1)	//Seta a Ordenção 1	


	If tipo == "PTAX"	//Código Atual

		For nX := 1 To Len(aObjJSONRQ[nX2]:response:values)

			cRecebe := oObjJSONRQ:response:values[nX]:date

			dRecebe	:= STOD(StrTran(SubSTR(cRecebe,1, 10),'-',''))

			If dbSeek(dRecebe) //Localiza o registro atraves da chave

				RecLock("SM2",.F.)  //Bloqueia o registro para alteração

				If !Empty(cod) 
					&("SM2->M2_MOEDA"+cValToChar(Alltrim(cod))) := oObjJSONRQ:response:values[nX]:value

				Else
					If IsBlind()
						ConOut(STR0014 + " - " + STR0015) //"Moeda não localizada - PTAX
					Else
						MsgInfo(STR0014 + " - " + STR0015,STR0007)
					EndIf
				EndIf	

				SM2->(MsUnlock()) //Libera o registro
				SM2->( DbSkip() )
			Else
				RecLock("SM2",.T.)  //Bloqueia o registro para alteração

				SM2->M2_DATA  := dRecebe

				If !Empty(cod)
					&("SM2->M2_MOEDA"+cValToChar(Alltrim(cod))) := oObjJSONRQ:response:values[nX]:value
				Else
					If IsBlind()
						ConOut(STR0014 + " - " + STR0015) //"Moeda não localizada - PTAX
					Else
						MsgInfo(STR0014 + " - " + STR0015,STR0007) //"Moeda não localizada - PTAX
					EndIf
				EndIf

				SM2->(MsUnlock()) //Libera o registro

			EndIF

		Next nX	


	ElseIf tipo == "FUTURA"	//Código Futuro

		For nX := 1 To Len(aObjJSONRQ[nX2]:response:curves[1]:values)

			cRecebe := oObjJSONRQ:response:curves[1]:values[nX]:date

			dRecebe	:= STOD(StrTran(SubSTR(cRecebe,1, 10),'-',''))

			If dbSeek(dRecebe) //Localiza o registro atraves da chave

				RecLock("SM2",.F.)  //Bloqueia o registro para alteração

				If !Empty(cod) 
					&("SM2->M2_MOEDA"+cValToChar(Alltrim(cod))) := oObjJSONRQ:response:curves[1]:values[nX]:value

				Else
					If IsBlind()
						ConOut(STR0014 + " - " + STR0016)
					Else
						MsgInfo(STR0014 + " - " + STR0016,STR0007) //"Moeda não localizada - FUTURA
					EndIf
				EndIf	

				SM2->(MsUnlock()) //Libera o registro
				SM2->( DbSkip() )
			Else
				RecLock("SM2",.T.)  //Bloqueia o registro para alteração

				SM2->M2_DATA  := dRecebe

				If !Empty(cod)
					&("SM2->M2_MOEDA"+cValToChar(Alltrim(cod))) := oObjJSONRQ:response:curves[1]:values[nX]:value
				Else
					If IsBlind()
						ConOut(STR0014 + " - " + STR0016)
					Else
						MsgInfo(STR0014 + " - " + STR0016,STR0007) //"Moeda não localizada - FUTURA
					EndIf
				EndIf

				SM2->(MsUnlock()) //Libera o registro

			EndIF

		Next nX

	EndIf

	RestArea(aArea)

Return .T.



//-------------------------------------------------------------------
/*/{Protheus.doc} VLDINDIC
Função estatica, nela será relizado a validação do Token 
e solicitação do Indice de mercado para API M2M

@author Janaina Fontana Duarte
@since 28/06/2017
@version P12
@type VLDINDIC(sPostRet)
/*/   
//-------------------------------------------------------------------

Function VLDINDIC(sPostRet, cIndiceM, cData)  //Lê a tabela de índices e chama função que busca o arquivo e insere
	
	dtVencInd := ""

	If !FWJsonDeserialize(sPostRet, @oObjJSONTK)
		//ConOut(STR0013) //Ocorreu erro no processamento do Json
		Conout(STR0008) //"Ocorreu um erro de conexão com o parceiro M2M. Moeda ou Índice não foi atualizado."
		Return .F.
	EndIf	

	if oObjJSONTK:status == "Success"

		dbSelectArea("NK0")
		dbSetOrder(1)


		If !empty(cIndiceM) 

			If dbSeek(xFilial("NK0")+cIndiceM)

				indice := NK0->NK0_INDICE
				ticker := Alltrim(NK0->NK0_CODP2)
				dtVencInd := NK0->NK0_DATVEN
				If ticker <> '' .and. (empty(dtVencInd) .or. dtVencInd >= dDataBase)
					If !GRVINDIC(oObjJSONTK:response:token, ticker, indice, dtVencInd) 
						lRet := .F.
					Endif						
				EndIf

				lRet := .T.

			Else
				Conout(STR0017 + " (" + cIndiceM + ")" ) //Indice solicitado não encontrado no sistema. NK0 - Indices de Mercado.
			Endif

		Else

			If dbSeek(xFilial("NK0"))

				While !NK0->( EOF())

					indice := NK0->NK0_INDICE
					ticker := Alltrim(NK0->NK0_CODP2)
					dtVencInd := NK0->NK0_DATVEN
					If ticker <> '' .and. (empty(dtVencInd) .or. dtVencInd >= dDataBase)
						If !GRVINDIC(oObjJSONTK:response:token, ticker, indice,dtVencInd) 
							lRet := .F.
						Endif
					EndIf

					NK0->( DbSkip() )

				Enddo 

				If NK0->( EOF()) 
					lRet := .T.
				EndIf	

			Endif

		EndIf
	Else
		Conout(STR0008) //"Ocorreu um erro de conexão com o parceiro M2M. Moeda ou Índice não foi atualizado."
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GRVINDIC
Estatica, nela será realizado utilizado o token para capturar os índices
Função estatica, nela será utilizado um url juntamente com o Token valido
para requisitar o json com as cotações do indice de mercado e  
a atualização da tabela NK1.
@author Janaina Fontana Duarte
@since 29/06/2017
@version P12
@type GRVINDIC(token, ticker, indProthe)
/*/   
//-------------------------------------------------------------------

Function GRVINDIC(token, ticker, indProthe, dtVencInd)

	Local nTimeOut := 120   
	Local aHeadOut := {}
	Local cHeadRet := ""
	Local sPostRet := ""
	Local cParam   := ""
	Local cJson
	Local oObjJSON   := JsonObject():New()
	Local oObjJSONRQ := Nil
	Local nX  := 0
	Local nX2 := 0
	Local aObjJSONRQ := {}  
	Local cUrl 
	Local lContinua := .T.  
	Local ddata   
	Local cRecebe
	Local dRecebe
	Local dDataAtual := DDATABASE

	While lContinua 

		nX2++

		cUrl     := cUrlAtual+Escape(token)

		//Setando no ObjJSON os parâmetros de curva e data
		oObjJSON["ticker"]    := ticker
		ddata := DAYSUB(DDATABASE, NX2)
		oObjJSON["curveDate"] := Year2Str(ddata) +"-"+ Month2Str(ddata) +"-"+ Day2Str(ddata) 

		//Serilizando o objeto cJson 
		cJson := FWJsonSerialize(oObjJSON)
		AAdd( aHeadOut, "Content-Type: application/json" )   

		//Resquisição HttpPost contendo todos os parâmetro
		sPostRet := HttpPost(cUrl,cParam,cJson,nTimeOut,aHeadOut,@cHeadRet)

		//Deserilização do json para o objeto oObjJSONRQ
		If !FWJsonDeserialize(sPostRet, @oObjJSONRQ)
			//ConOut(STR0013) //Ocorreu erro no processamento do Json
			Conout(STR0008) //"Ocorreu um erro de conexão com o parceiro M2M. Moeda ou Índice não foi atualizado."
			return .F.
		EndIf	

		//Validação de status do Json
		If oObjJSONRQ:status <> "Success"
			return .F.
		EndIf

		Aadd(aObjJSONRQ, oObjJSONRQ)

		IF Len(aObjJSONRQ[nX2]:response:curves) > 0

			lContinua := .F.

		EndIf
	EndDo

	For nX := 1 To Len(aObjJSONRQ[nX2]:response:curves[1]:values)
		cRecebe := oObjJSONRQ:response:curves[1]:values[nX]:date
		dRecebe	:= STOD(StrTran(SubSTR(cRecebe,1, 10),'-',''))

		dbSelectArea("NK1") 
		dbSetOrder(1)			

		If !empty(dtVencInd)  //se indice tem data de vencimento - DAGROGAP-1104 
			if( dRecebe = dtVencInd) //se a data do indice na M2M for igual a data de vencimento do indice(NK0)
			//atualizar indice para a data atual com o valor do indice da data de vencimento não precisa atualizar para as demais datas DAGROGAP-1104
			 
				If dbSeek(xFilial("NK1") + DTOS(dDataAtual) + indProthe)
					RecLock("NK1",.F.)  //Bloqueia o registro para alteração

					NK1->NK1_VALOR := oObjJSONRQ:response:curves[1]:values[nX]:value
					NK1->(MsUnlock()) //Libera o registro
					NK1->( DbSkip() )
					exit 
				Else
					RecLock("NK1",.T.) 
	
					NK1->NK1_DATA   := dDataAtual
					NK1->NK1_INDICE := indProthe
					NK1->NK1_VALOR  := oObjJSONRQ:response:curves[1]:values[nX]:value
					NK1->(MsUnlock()) //Libera o registro
					exit 
				endif
			EndIf
		ElseIf dbSeek(xFilial("NK1")+DTOS(dRecebe)+indProthe) //Localiza o registro atraves da chave - Se já existe registro na NK1 para o índice, atualiza

			RecLock("NK1",.F.)  //Bloqueia o registro para alteração

			NK1->NK1_VALOR := oObjJSONRQ:response:curves[1]:values[nX]:value
			NK1->(MsUnlock()) //Libera o registro
			NK1->( DbSkip() )
		Else //Se não existe registro na NK1 para o índice, insere
			RecLock("NK1",.T.)  //Bloqueia o registro para alteração

			NK1->NK1_DATA   := dRecebe
			NK1->NK1_INDICE := indProthe
			NK1->NK1_VALOR  := oObjJSONRQ:response:curves[1]:values[nX]:value
			NK1->(MsUnlock()) //Libera o registro

		EndIF
		
	Next nX

Return .T.