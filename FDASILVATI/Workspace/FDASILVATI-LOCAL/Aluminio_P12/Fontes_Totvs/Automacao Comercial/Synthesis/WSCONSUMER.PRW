#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "WSCONSUMER.CH"

WsStruct StCustomer
	WSData ID_BRANCH				AS String	
	WSData ID_CUSTOMER	           	AS String
	WSData ID_RETAIL_STORE	        AS String
	WSData CUSTOMER_PERSON	       	AS String
	WSData CORPORATE_NAME	        AS String	Optional
	WSData NAME_CUSTOMER	        AS String   Optional
	WSData ADDRESS_CUSTOMER	        AS String
	WSData COMPLEMENTE_ADDRESS	    AS String
	WSData TYPE_CUSTOMER	        AS String
	WSData STATE_CUSTOMER	        AS String
	WSData CITY_CUSTOMER	        AS String
	WSData DISTRICT_CUSTOMER	    AS String	Optional
	WSData ZIP_CODE	                AS String	Optional
	WSData DDI_PHONE	            AS String	Optional
	WSData DDD_PHONE	            AS String	Optional
	WSData PHONE_CUSTOMER	        AS String	Optional
	WSData FAX_CUSTOMER	            AS String	Optional
	WSData COUNTRY_CUSTOMER	        AS String	Optional
	WSData CGC_CUSTOMER	            AS String	Optional
	WSData CUSTOMER_CONTACT		    AS String	Optional
	WSData FOREIGN_ID	            AS String	Optional
	WSData BIRTH_DATE	            AS Date		Optional
	WSData TP_PERSON	            AS String	Optional
	WSData IVA	                    AS String	Optional
	WSData EMAIL_CUSTOMER	        AS String	Optional
	WSData HOMEPAGE_CUSTOMER	    AS String	Optional
	WSData TES	                    AS String	Optional
	WSData IB	                    AS String	Optional
	WSData AGENTE_IVA	            AS String	Optional
	WSData CUSTOMER_TYPE	        AS String	Optional
	WSData RG_1415	                AS String	Optional
	WSData TARE	                    AS String	Optional
	WSData RET_IG	                AS String	Optional
	WSData FINLATTCHMDT	            AS Date		Optional
	WSData INITATTCHMDT	            AS Date		Optional
	WSData FINLDED	                AS Date		Optional
	WSData INITDED	                AS Date		Optional
	WSData INS_TAX	                AS Float	Optional
	WSData N_BRUTOS	                AS String	Optional
	WSData PECENT_TAX_RET  	        AS String	Optional
	WSData ENTRANCE_NUMBER    	    AS String	Optional
	WSData TAXCERTIFICATE	        AS String	Optional 
	WSData USERFIELDS            	As Array of UserField OPTIONAL
	WSData TAXES					As Array of Tax
EndWsStruct 

WsStruct StSCRet
	WSData ID_CUSTOMER		 		As String
	WSData ID_OPERATION       	 	As Integer
	WSData MESSAGE            	 	As String
EndWsStruct

WsStruct StLtCustomer
	WSData ID_BRANCH		   		AS String	
	WSData ID_CUSTOMER	       		AS String
	WSData ID_RETAIL_STORE	   		AS String
EndWsStruct

WsStruct StLtCRet
	WSData STATUS					As StSCRet
	WSData CUSTOMER	        		As StCustomer 	Optional
EndWsStruct 

WsStruct Tax
	WSData registrationNumber	as String Optional
	WsData taxRateClassCode		as String Optional
	WsData percentCertificate	as Float  Optional
	WsData unifiedFactor		as Float  Optional
	WsData certificateIssueDate	as Date Optional
	WsData certificateExpirationDate as Date Optional
	WsData effectiveDate		as Date Optional
	WsData expirationDate		as Date Optional
	WsData taxTypeCode			as String Optional
	WsData jurisdictionCode		as String Optional
	WsData categoryCode			as String Optional
EndWsStruct

//-------------------------------------------------------------------
/*{Protheus.doc} WSCONSUMER
WebService de integracao Protheus x POS - Clientes

@author Carlos.Gorgulho
@since 18/03/2014
@version P11.80
*/
//-------------------------------------------------------------------
WsService WSCONSUMER Description STR0001			//"Integracao Protheus x Pos - Clientes"

WsData CUSTOMER	   	 		As StCustomer
WsData LISTCUSTOMER	   	 	As StLtCustomer
WsData RET_SCUSTOMER   		As StSCRet
WsData RET_UCUSTOMER   		As StSCRet
WsData RET_LTCUSTOMER  		As StLtCRet

WsMethod SendCustomer 		Description STR0002		//"Envio de cliente para o Protheus."
WsMethod UpdCustomer 		Description STR0003		//"Alteracao de cliente no Protheus."
WsMethod ListCustomer 		Description STR0004		//"Consultar um cliente do Protheus."

EndWsService

//--------------------------------------------------------
/*/{Protheus.doc} SendCustomer
Envio de cliente para o Protheus

@param   CUSTOMER	Lista de estruturas de recebimento

@return  .T.		Informa se o metodo foi executado corretamente

@author  Carlos.Gorgulho
@since   18/03/2014
@version P11.8

/*/
//--------------------------------------------------------
WsMethod SendCustomer WsReceive CUSTOMER WsSend RET_SCUSTOMER WsService WSCONSUMER

Local aArea		:= GetArea()			// Armazena ultima area utilizada
Local cMsgProc	:= ""					// Mensagem caso ocorra erro
Local cXML		:= ""					// String XML da integracao
Local cWSName	:= ""					// Nome do WS
Local cMetodo	:= ""					// Metodo executado
Local cChaveMEY	:= ""					// Chave para gravacao da tab. intermediaria
Local cTienda	:= ""					// Loja 
Local lOk		:= .T.					// Informa se o processamento esta OK

cWSName	:= Pad("WSCONSUMER", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("SENDCUSTOMER", TamSX3( "MDY_ECMETO")[1] )

ConOut("[WSCONSUMER] - " + STR0005 + AllTrim(cMetodo) + ".")		//"Execucao do metodo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida dados de entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

lOK := LjVldCli(CUSTOMER:ID_CUSTOMER,CUSTOMER:ID_RETAIL_STORE,@cMsgProc,CUSTOMER:STATE_CUSTOMER)

lOk := lOk .AND. LjVldImps(CUSTOMER:ID_CUSTOMER,CUSTOMER:ID_RETAIL_STORE,CUSTOMER:STATE_CUSTOMER,CUSTOMER:TAXES,@cMsgProc)

If lOk
   
	ConOut("[WSCONSUMER] - " + STR0006)		//"Montando string XML..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a String XML com base nos atributos do metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXML := LjMtXml(CUSTOMER,"CUSTOMER")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta chave especifica de cliente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChaveMEY := AllTrim(CUSTOMER:ID_CUSTOMER)+AllTrim(CUSTOMER:ID_RETAIL_STORE)

	cTienda := AllTrim(CUSTOMER:ID_BRANCH)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava tabela intermediaria para posterior processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConOut("[WSCONSUMER] - " + STR0007)		//"Gravando o cliente na tabela intermediaria..."
   
	LJ741Inter(cWSName,cMetodo,cXML,@cMsgProc,cChaveMEY,cTienda)
	
	If !Empty(cMsgProc)
		ConOut("[WSCONSUMER] - " + cMsgProc + ".")
		lOk := .F.	
	EndIf
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro na tabela MEZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741LgEr(.F., cWSName, cMetodo, "", cMsgProc)

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta estrutura de retorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RET_SCUSTOMER:ID_CUSTOMER	:= CUSTOMER:ID_CUSTOMER
RET_SCUSTOMER:ID_OPERATION	:= Iif(lOk,1,2)
RET_SCUSTOMER:MESSAGE		:= cMsgProc

ConOut("[WSCONSUMER] - " + STR0008 + AllTrim(cMetodo) + ".")		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T.

//--------------------------------------------------------
/*/{Protheus.doc} LjVldCli
Envio de cliente para o Protheus

@param   CUSTOMER	Lista de estruturas de recebimento

@return  .T.		Informa se o metodo foi executado corretamente

@author  Carlos.Gorgulho
@since   18/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Static Function LjVldCli(cClient,cLjCli, cMsgProc, cEstado)

Local aArea		:= GetArea()	// Armazena a ultima area utilizada
Local lRet		:= .T.			// Variavel de retorno 

Default cClient  := ""
Default cLjCli	 := ""
Default cMsgProc := ""
Default cEstado	 := ""

cClient := Pad(cClient,TamSX3("A1_COD")[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza as validacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Sequence

	//Valida Cod. do cliente e loja
	If ExistCpo("SA1", cClient + cLjCli)
	 	cMsgProc := STR0009 + AllTrim(cClient) + STR0010 + AllTrim(cLjCli) + STR0011	//"Cliente: "#" loja: "#" existente no Protheus."
		Break	
	EndIf

	//Valida o Cod. do Estado do cliente
	If !ExistCpo("SX5", "12" + cEstado)
	 	cMsgProc := STR0015 + cEstado	//"Estado nao existente no Protheus."
		Break	
	EndIf

Recover
	lRet := .F.	
End Sequence

If !lRet
	ConOut("[WSCONSUMER] - " + cMsgProc + ".")
EndIf

RestArea(aArea)

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc} LjVldImps

Valida os campos para gravação da tabela SFH ( Imposto x Cliente )

@param   CUSTOMER 	Lista de estruturas de recebimento
@return  .T.	 	Informa o resgitro foi validado corretamente

@author  Julio.Nery
@since   01/08/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LjVldImps(cClient,cLjCli,cEstado,oTaxas,cMsgProc)
Local nX		:= 0 
Local cFilSFH	:= ""
Local aArTaxas	:= {} 
Local lRet		:= .T.

cFilSFH := FWxFilial("SFH")

If ValType(oTaxas) == "A"
	For nX:= 1 to Len(oTaxas)
		If !Empty(AllTrim(oTaxas[nX]:taxRateClassCode))
			Aadd( aArTaxas , {	cFilSFH,;
								cClient,;
					  		  	cLjCli,;
					  		  	oTaxas[nX]:taxRateClassCode,;
								cEstado } )
		EndIf
	Next nX
Else
	If !Empty(AllTrim(oTaxas:taxRateClassCode))
		Aadd( aArTaxas , {	cFilSFH,;
							cClient,;
				  		  	cLjCli,;
			  			  	oTaxas:taxRateClassCode,;
							cEstado } )
	EndIf
EndIf

If Len(aArTaxas) > 0
	DbSelectArea("SFH")
	SFH->(DbSetOrder(3)) //FH_FILIAL+FH_CLIENTE+FH_LOJA+FH_IMPOSTO+FH_ZONFIS

	For nX:= 1 to Len(aArTaxas)
		If AllTrim(aArTaxas[nX][4]) == "IVA"
			cMsgProc := STR0016 + aArTaxas[4] + STR0017
			lRet := .F.
			Exit				
		EndIf

		If SFH->(DbSeek(aArTaxas[nX][1]+aArTaxas[nX][2]+aArTaxas[nX][3]+aArTaxas[nX][4]+aArTaxas[nX][5]))
			cMsgProc := "Já existe imposto " + aArTaxas[4] + " cadastrado para este cliente. Verifique!"
			lRet := .F.
			Exit
		EndIf		
	Next nX
EndIf

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc} ListCustomer
Consultar um cliente do Protheus

@param   ListCustomer 	Lista de estruturas de recebimento

@return  .T.	   		Informa se o metodo foi executado corretamente

@author  Carlos.Gorgulho
@since   18/03/2014
@version P11.8

/*/
//--------------------------------------------------------
WsMethod ListCustomer WsReceive LISTCUSTOMER WsSend RET_LTCUSTOMER WsService WSCONSUMER

Local aArea		:= GetArea()  			// Armazena a ultima area utilizada
Local aClient	:= {}					// Array com os dados do cliente		
Local cFilSA1	:= ""					// Filial da tabela SA1
Local cCodCli	:= ""					// Cod. do Cliente
Local cLjCli	:= ""					// Loja do cliente
Local cMsgErro	:= ""					// Mensagem caso ocorra erro
Local cWSName	:= ""					// Nome do WS
Local cMetodo	:= ""					// Nome do metodo executado
Local lAchou	:= .F.					// Informa se encontrou o cliente

cWSName	:= Pad("WSCONSUMER", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("LISTCUSTOMER", TamSX3( "MDY_ECMETO")[1] )

ConOut("[WSCONSUMER] - " + STR0005 + AllTrim(cMetodo) + ".")		//"Execucao do metodo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Trata os atributos de entrada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType( LISTCUSTOMER:ID_BRANCH ) <> "U" .AND. !Empty(LISTCUSTOMER:ID_BRANCH) .AND. ( LISTCUSTOMER:ID_BRANCH <> FWXFilial("SA1") )
	cFilSA1 := LISTCUSTOMER:ID_BRANCH
Else
	cFilSA1 := FWXFilial("SA1")
EndIf

cCodCli 	:= Iif( ValType( LISTCUSTOMER:ID_CUSTOMER ) <> "U",LISTCUSTOMER:ID_CUSTOMER,"")
cCodCli		:= Pad(cCodCli,TamSX3("A1_COD")[1])
cLjCli	 	:= Iif( ValType( LISTCUSTOMER:ID_RETAIL_STORE ) <> "U",LISTCUSTOMER:ID_RETAIL_STORE,"")

ConOut("[WSCONSUMER] - " + STR0012 + cCodCli + "...")		//"Buscando cliente"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA1")
SA1->( dbSetOrder(1) )
lAchou := SA1->( dbSeek( cFilSA1 + cCodCli + cLjCli ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazena no array os dados do cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAchou

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta array com os dados do cliente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aClient := LjMtArCli()
Else

	cMsgErro := STR0009 + cCodCli + STR0013							//"Cliente:"#" nao encontrado."
	ConOut("[WSCONSUMER]- " + STR0009 + cCodCli + STR0013)	 		//"Cliente:"#" nao encontrado."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro na tabela MEZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741LgEr(.F., AllTrim(cWSName), AllTrim(cMetodo), "", cMsgErro)

EndIf

ConOut("[WSCONSUMER] - " + STR0014)		//"Montando estrutura de retorno"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Popula objeto de retorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LjLtCtRet(@RET_LTCUSTOMER,cCodCli,lAchou,aClient,cMsgErro)

ConOut("[WSCONSUMER] - " + STR0008 + AllTrim(cMetodo) + ".")		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T. 

//--------------------------------------------------------
/*/{Protheus.doc} LjMtArCli
Monta array com os dados do cliente

@return  aDados		Array com os dados do cliente

@author  Carlos.Gorgulho 
@since   18/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LjMtArCli()

Local aDados	:= {}		// Array de retorno com os dados do cliente

aADD(aDados, {  "SA1->A1_FILIAL"					, "ID_BRANCH"			})
aADD(aDados, {  "SA1->A1_COD"         				, "ID_CUSTOMER"         })
aADD(aDados, {  "SA1->A1_LOJA"      				, "ID_RETAIL_STORE"     })
aADD(aDados, {  "SA1->A1_PESSOA"  					, "CUSTOMER_PERSON"     })
aADD(aDados, {  "SA1->A1_NOME"      				, "CORPORATE_NAME"      })
aADD(aDados, {  "SA1->A1_NREDUZ"      				, "NAME_CUSTOMER"       })
aADD(aDados, {  "SA1->A1_END"       				, "ADDRESS_CUSTOMER"    })
aADD(aDados, {  "SA1->A1_COMPLEM"  					, "COMPLEMENTE_ADDRESS" })
aADD(aDados, {  "SA1->A1_TIPO"      				, "TYPE_CUSTOMER"       })
aADD(aDados, {  "SA1->A1_EST"         				, "STATE_CUSTOMER"      })
aADD(aDados, {  "SA1->A1_COD_MUN"      				, "CITY_CUSTOMER"       })
aADD(aDados, {  "SA1->A1_BAIRRO"   					, "DISTRICT_CUSTOMER"   })
aADD(aDados, {  "SA1->A1_CEP"       				, "ZIP_CODE"            })
aADD(aDados, {  "SA1->A1_DDI"         				, "DDI_PHONE"           })
aADD(aDados, {  "SA1->A1_DDD"       				, "DDD_PHONE"           })
aADD(aDados, {  "SA1->A1_TEL"      					, "PHONE_CUSTOMER"      })
aADD(aDados, {  "SA1->A1_FAX"       				, "FAX_CUSTOMER"        })
aADD(aDados, {  "SA1->A1_PAIS"        				, "COUNTRY_CUSTOMER"    })
aADD(aDados, {  "SA1->A1_CGC"       				, "CGC_CUSTOMER"        })
aADD(aDados, {  "SA1->A1_CONTATO"					, "CUSTOMER_CONTACT"    })
aADD(aDados, {  "SA1->A1_RG"        				, "FOREIGN_ID"          })
aADD(aDados, {  "SA1->A1_DTNASC"      				, "BIRTH_DATE"          })
aADD(aDados, {  "SA1->A1_TPESSOA"   				, "TP_PERSON"           })
aADD(aDados, {  "LjTrtCpo('A1_PERCIVA','SA1','C')"	, "IVA"                 })
aADD(aDados, {  "SA1->A1_EMAIL"     				, "EMAIL_CUSTOMER"      })
aADD(aDados, {  "SA1->A1_HPAGE"       				, "HOMEPAGE_CUSTOMER"   })
aADD(aDados, {  "LjTrtCpo('A1_TS','SA1','C')"		, "TES"                 })
aADD(aDados, {  "LjTrtCpo('A1_AGENPER','SA1','C')"	, "IB"                  })
aADD(aDados, {  "LjTrtCpo('A1_AGENTE','SA1','C')"	, "AGENTE_IVA"          })
aADD(aDados, {  "SA1->A1_TIPOCLI"     				, "CUSTOMER_TYPE"       })
aADD(aDados, {  "LjTrtCpo('A1_RG1415','SA1','C')"	, "RG_1415"             })
aADD(aDados, {  "SA1->A1_CTARE"    					, "TARE"                })
aADD(aDados, {  "LjTrtCpo('A1_AGREGAN','SA1','C')"  , "RET_IG"              })
aADD(aDados, {  "LjTrtCpo('A1_DTFCALG','SA1','D')"	, "FINLATTCHMDT"        })
aADD(aDados, {  "LjTrtCpo('A1_DTIREDG','SA1','D')"  , "INITATTCHMDT"        })
aADD(aDados, {  "LjTrtCpo('A1_DTFREDG','SA1','D')"  , "FINLDED"             })
aADD(aDados, {  "LjTrtCpo('A1_DTICALG','SA1','D')"	, "INITDED"             })
aADD(aDados, {  "LjTrtCpo('A1_PORGAN','SA1','N')"	, "INS_TAX"             })
aADD(aDados, {  "LjTrtCpo('A1_INSCGAN','SA1','C')"  , "N_BRUTOS"            })
aADD(aDados, {  "LjTrtCpo('A1_NIGB','SA1','C')"		, "PECENT_TAX_RET"      })
aADD(aDados, {  "LjTrtCpo('A1_NROIB','SA1','C')"	, "ENTRANCE_NUMBER"     })
aADD(aDados, {  "LjTrtCpo('A1_TAXCERT','SA1','C')"	, "TAXCERTIFICATE"      })

Return aDados

//--------------------------------------------------------
/*/{Protheus.doc} LjTrtCpo
Rotina para tratamento de campos

@param   cCpo		Campo para tratamento
@param	 cAlsCpo	Alias do campo
@param   cTpCont	Tipo do conteudo

@return  .T.	Sempre verdadeiro.

@author  Carlos.Gorgulho
@since   18/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Function LjTrtCpo(cCpo,cAlsCpo,cTpCont)

Local cMacro	:= ""		// Montagem da macro para execucao
Local xCont		:= Nil		// Conteudo do campo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o campo existe no dicionario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cAlsCpo)->( FieldPos(cCpo) ) > 0

	cMacro := cAlsCpo + "->" + cCpo
	xCont := &( cMacro )

Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenche retorno conforme tipo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpCont == "C" 
    	xCont := ""
	ElseIf cTpCont == "N"
		xCont := 0
	ElseIf cTpCont == "D"
		xCont := CtoD("")
	EndIf

EndIf

Return xCont

//--------------------------------------------------------
/*/{Protheus.doc} LjLtCtRet
Monta a struct de retorno do metodo List Sale

@param   RET_LTCUSTOMER	Lista de estruturas de retorno
@param   lAchou			Informa de encontrou o cliente
@param   aClient		Array com os dados do cliente
@param   cMsgErro		Mensagem de erro

@return  .T.	Sempre verdadeiro.

@author  Carlos.Gorgulho
@since   18/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LjLtCtRet(RET_LTCUSTOMER,cCodCli,lAchou,aClient,cMsgErro)

Local aArea		:= GetArea() 	// Armazena ultima area utilizada
Local bExec		:= Nil			// Bloco para execucao
Local cMacro	:= ""			// Montagem da macro para preencher o retorno
Local nFor		:= 0			// Contador do For

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura de retorno do status ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RET_LTCUSTOMER:STATUS:ID_CUSTOMER	:= cCodCli
RET_LTCUSTOMER:STATUS:ID_OPERATION	:= Iif(lAchou,1,2)
RET_LTCUSTOMER:STATUS:MESSAGE		:= cMsgErro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura de retorno do Cliente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 to Len(aClient)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta Macro: 							  ³
	//³ Variavel de Retorno + Tag + := + Conteudo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMacro := "RET_LTCUSTOMER:CUSTOMER:" + aClient[nFor][2] + " := " + aClient[nFor][1] 
	bExec := &("{|| " + cMacro + " }")
	Eval(bExec)
		
Next nFor

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³UserFiels ³
//ÀÄÄÄÄÄÄÄÄÄÄÙ

UserFields("SA1",RET_LTCUSTOMER:CUSTOMER:USERFIELDS)

RestArea(aArea)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LjWsConTaxes
Monta a struct de retorno do metodo List Sale

@param   cClient		código do cliente
@param	 cLoja			loja do cliente
@param   oTaxes			Objeto contendo 

@return  .T.	Sempre verdadeiro.

@author  Julio.Nery
@since   08/10/2014
@version P11.8
/*/
//--------------------------------------------------------
Function LjWsConTaxes(cClient,cLoja,oTaxes)

Local nI		:= 0		// Variavel Contadora
Local cIndPes	:= ""		// Indice de pesquisa

DbSelectArea("SFH")             
SFH->(dbSetOrder(3)) //FH_FILIAL+FH_CLIENTE+FH_LOJA+FH_IMPOSTO+FH_ZONFIS
cIndPes := xFilial("SFH")+cClient+cLoja

If SFH->(dbSeek(cIndPes))
	While !SFH->(Eof()) .AND. SFH->FH_FILIAL+SFH->FH_CLIENTE+SFH->FH_LOJA == cIndPes
		nI += 1
		Aadd(oTaxes:Tax,WsClassNew("Tax"))
		oTaxes:Tax[nI]:registrationNumber	:= SFH->FH_DECRETO
		oTaxes:Tax[nI]:taxRateClassCode		:= SFH->FH_CODTAX
		oTaxes:Tax[nI]:percentCertificate	:= SFH->FH_PERCENT
		oTaxes:Tax[nI]:unifiedFactor		:= SFH->FH_ALIQ
		oTaxes:Tax[nI]:certificateIssueDate	:= SFH->FH_DTINI
		oTaxes:Tax[nI]:certificateExpirationDate := SFH->FH_DTFIM
		oTaxes:Tax[nI]:effectiveDate		:= SFH->FH_INIVIGE
		oTaxes:Tax[nI]:expirationDate		:= SFH->FH_FIMVIGE
		oTaxes:Tax[nI]:taxTypeCode			:= Iif(Substr(AllTrim(SFH->FH_IMPOSTO),1,3) == 'IIB',"'IB'","'IVA'")
		oTaxes:Tax[nI]:jurisdictionCode		:= SFH->FH_ZONFIS
		oTaxes:Tax[nI]:categoryCode			:= SFH->FH_CATCLI
		
		SFH->(dbSkip())
	EndDo
EndIf


Return

//--------------------------------------------------------
/*/{Protheus.doc} UpdCustomer
Alteracao de cliente no Protheus

@param   CUSTOMER	Lista de estruturas de recebimento

@return  .T.		Informa se o metodo foi executado corretamente

@author  Carlos.Gorgulho
@since   19/03/2014
@version P11.8

/*/
//--------------------------------------------------------
WsMethod UpdCustomer WsReceive CUSTOMER WsSend RET_UCUSTOMER WsService WSCONSUMER

Local aArea		:= GetArea()	 	// Armazena ultima area utilizada
Local cMsgProc	:= ""				// Mensagem caso ocorra erro
Local cFilSA1	:= ""				// Filial da tabela SA1
Local cXML		:= ""				// String XML da integracao
Local cWSName	:= ""				// Nome do WS
Local cMetodo	:= ""				// Metodo executado
Local cCodCli	:= ""				// Cod. do cliente
Local cLojCli	:= ""				// Loja do cliente
Local cChaveMEY	:= ""				// Chave para gravacao da tab. intermediaria
Local cTienda	:= ""				// Loja 

cWSName	:= Pad("WSCONSUMER", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("UPDCUSTOMER", TamSX3( "MDY_ECMETO")[1] )

ConOut("[WSCONSUMER] - " + STR0005 + AllTrim(cMetodo) + ".")		//"Execucao do metodo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento na filial informada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType( CUSTOMER:ID_BRANCH ) <> "U" .AND. !Empty(CUSTOMER:ID_BRANCH) .AND. ( CUSTOMER:ID_BRANCH <> FWXFilial("SA1") )
	cFilSA1 := CUSTOMER:ID_BRANCH
Else
	cFilSA1 := FWXFilial("SA1")
EndIf

cCodCli	:= CUSTOMER:ID_CUSTOMER
cCodCli := Pad(cCodCli,TamSX3("A1_COD")[1])

cLojCli	:= CUSTOMER:ID_RETAIL_STORE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no cliente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA1")
SA1->( dbSetOrder(1) )
lOK := SA1->( dbSeek(cFilSA1+cCodCli+cLojCli) )

If lOk
   
	ConOut("[WSCONSUMER] - " + STR0006)		//"Montando string XML..."

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a String XML com base nos atributos do metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cXML := LjMtXml(CUSTOMER,"CUSTOMER")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava tabela intermediaria para posterior processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ConOut("[WSCONSUMER] - " + STR0007)		//"Gravando o cliente na tabela intermediaria..."
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta chave especifica de cliente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChaveMEY := AllTrim(CUSTOMER:ID_CUSTOMER)+AllTrim(CUSTOMER:ID_RETAIL_STORE)
   
	cTienda := AllTrim(CUSTOMER:ID_BRANCH)
	
	LJ741Inter(cWSName,cMetodo,cXML,@cMsgProc,cChaveMEY,cTienda)
	
	If !Empty(cMsgProc)
		ConOut("[WSCONSUMER] - " + cMsgProc + ".")
		lOk := .F.	
	EndIf

Else
	cMsgProc := STR0009 + cCodCli + STR0013												//"Cliente:"#" nao encontrado."
	ConOut("[WSCONSUMER] - " + STR0009 + cCodCli + STR0010 + cLojCli + STR0013)			//"Cliente:"#" loja: "#" nao encontrado."
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro na tabela MEZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741LgEr(.F., AllTrim(cWSName), AllTrim(cMetodo), "", cMsgProc)
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta estrutura de retorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RET_UCUSTOMER:ID_CUSTOMER	:= CUSTOMER:ID_CUSTOMER
RET_UCUSTOMER:ID_OPERATION	:= Iif(lOk,1,2)
RET_UCUSTOMER:MESSAGE		:= cMsgProc

ConOut("[WSCONSUMER] - " + STR0008 + AllTrim(cMetodo) + ".")		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T.
