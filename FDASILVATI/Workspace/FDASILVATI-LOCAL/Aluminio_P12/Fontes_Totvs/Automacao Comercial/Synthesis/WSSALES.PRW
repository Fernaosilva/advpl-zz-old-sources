#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "WSSALES.CH" 
#INCLUDE "WSDEFSALE.CH"

WsStruct StSale
	WsData 	Header	   	 			As StHeader
	WsData	Items	   				As Array Of StItems			
	WsData 	Payments   				As Array Of StPayments	    Optional
	WsData	TAX		   	   			As Array Of StTax			Optional
	WsData	NCC		  	   			AS Array Of StNCC			Optional
EndWsStruct              	

WsStruct StNSRet
	WsData 	ID_SALE		   			As String
	WsData	ID_OPERATION			As Integer
	WsData 	MESSAGE					As String
EndWsStruct

WsStruct StHeader	
	WsData ID_BRANCH				AS String		
	WsData ID_CUSTOMER				AS String   	
	WsData RETAIL_STORE_CUSTOMER	AS String   	
	WsData TYPE_CUSTOMER			AS String   	
	WsData ID_RETAIL_STORE			AS String             	Optional	
	WsData CREDIT_VALUE			    AS Float              	Optional
	WsData TOTAL_VALUE			    AS Float              	
	WsData TOTAL_DISCOUNTS			AS Float              	Optional
	WsData NET_VALUE			    AS Float              	
	WsData DATE_VALID			    AS Date               	Optional
	WsData PDV_NUMBER			    AS String             	
	WsData DT_EMIS_NF			    AS Date               	Optional
	WsData VL_GROSS			        AS Float              	
	WsData VL_MERC			        AS Float              	
	WsData ID_OPERATOR			    AS String             	
	WsData PERC_DISCOUNT			AS Float              	Optional
	WsData DT_SALE			        AS Date               	
	WsData ADM_FIN			        AS String             	Optional
	WsData TIME_SALE			    AS String             	
	WsData RATE_CURRENCY			AS Float              	Optional
	WsData CURRENCY			        AS Float              	Optional
	WsData RESERVE			        AS String             	Optional
	WsData ID_RESERVE			    AS String             	Optional
	WsData CHANGE_CURRENCY_1		AS Float 	          	Optional
	WsData CHANGE_CURRENCY_2		AS Float 	          	Optional
	WsData CHANGE_CURRENCY_3		AS Float 	          	Optional
	WsData CHANGE_CURRENCY_4		AS Float 	          	Optional
	WsData CHANGE_CURRENCY_5		AS Float 	          	Optional
	WsData ID_WORKSTATION			AS String             	
	WsData ID_SHIFT			        AS String             	
	WsData ID_SELLER			    AS String             	Optional
	WsData ID_SUPERVISOR			AS String             	Optional
	WsData DESC_FIN			        AS Float              	Optional
	WsData ID_SALE_POS			    AS String             	
	WsData OFFICIAL_BILL           	AS String             	Optional
	WsData SERIE_OFFICIAL_BILL     	AS String             	Optional
	WsData TYPE_SALE			    AS String             	
	WSData USERFIELDS            	As Array of UserField 	Optional
EndWsStruct

WsStruct StItems
	WsData SEQUENCE		   		AS Integer
	WsData ID_PRODUCT				AS String		
	WsData QUANTITY					AS Float		
	WsData VALUE_UNIT				AS Float		
	WsData VALUE_ITEM				AS Float		
	WsData LOCAL					AS String		
	WsData UNIT_OF_MEASURE			AS String		
	WsData TX_DISCOUNT           	AS Float	           		Optional
	WsData VL_DISCOUNT             	AS Float		       		Optional
	WsData TES                     	AS String	           		Optional
	WsData OFFICIAL_BILL           	AS String	           		Optional
	WsData SERIE_OFFICIAL_BILL     	AS String	           		Optional
	WsData PDV_NUMBER              	AS String	           		
	WsData ID_TABLE_PRICE          	AS String	           		Optional
	WsData DT_EMIS_OFFICIAL_BILL   	AS Date		           		Optional
	WsData PRICE_TABLE             	AS Float					Optional
	WsData ID_SELLER               	AS String	           		Optional
	WsData SERIE_NUMBER            	AS String	           		Optional
	WsData CODBAR                  	AS String	           		Optional
	WsData ID_RESERVATION         	AS String	           		Optional
	WsData ID_RESERVATION_STORE    	AS String	           		Optional
	WsData RESERVE_COMPANY         	AS String	           		Optional
	WsData RESERVE_BRANCH          	AS String	           		Optional
	WsData DELIVERY                	AS String	           		Optional
	WsData UNIT2_OF_MEASURE      	AS String	           		Optional
	WsData VALUE_ACCRETION_FIN    	AS Float					Optional
	WsData TYPE_SALE               	AS String	           		
	WsData PROMO					As Array of StItPromo		Optional
	WsData TAX_PRODUCT				As Array of StTxPrd 		Optional
	WSData USERFIELDS            	As Array of UserField  		Optional
EndWsStruct

WsStruct StItPromo
	WsData ID_PROMO                	AS String
EndWsStruct

WsStruct StTxPrd
	WsData SEQUENCE				AS String		
	WsData TAX_TYPE_CODE			AS String
	WsData TAX_TYPE			        AS String
	WsData TAX_AUTHORITY			AS String
	WsData TAX_ABLE_AMOUNT			AS Float
	WsData TAX_AMOUNT			    AS Float
	WsData TAX_PERCENTAGE			AS Float
EndWsStruct

WsStruct StPayments
	WsData SEQUENCE			   	AS String				
	WsData VALUE                  	AS Float		        
	WsData METHOD_PAYMENT          	AS String		        
	WsData CONDITION_PAYMENT       	AS String		         Optional
	WsData ADMIN_FINAN             	AS String               Optional
	WsData NUMBER_CARD             	AS String               Optional
	WsData NOTES                   	AS String               Optional
	WsData TYPE_CARD               	AS String               Optional
	WsData CURRENCY                	AS Float                
	WsData CUIT                    	AS String               Optional
	WsData NAME_CUSTOMER           	AS String               Optional
	WsData CHANGE                	AS Float                Optional
	WsData DISCOUNT                	AS Float                Optional
	WsData VALUE_CURRENCY_1       	AS Float                Optional
	WSData USERFIELDS            	As Array of UserField 	 Optional	
EndWsStruct

WsStruct StTax
	WsData SEQUENCE				AS String
	WsData TAX_TYPE_CODE           	AS String
	WsData TAX_TYPE                	AS String
	WsData TAX_AUTHORITY           	AS String
	WsData TAX_ABLE_AMOUNT         	AS Float
	WsData TAX_AMOUNT              	AS Float
	WsData TAX_PERCENTAGE          	AS Float
EndWsStruct

WsStruct StNCC
	WsData ID_BRANCH				AS String
	WsData NCC_NUMBER              	AS String
	WsData NCC_SERIE               	AS String
	WsData VALUE_TOTAL             	AS Float
	WsData ID_CUSTOMER             	AS String
	WsData RETAIL_STORE_CUSTOMER   	AS String
	WsData DT_VALID_NCC            	AS Date
EndWsStruct

WsStruct StLtSale
	WsData	Status					As StStatus
	WsData SALE						As Array of StSale	Optional
EndWsStruct

WsStruct StStatus
	WsData	ID_OPERATION			As Integer
	WsData 	MESSAGE					As String	Optional
EndWsStruct

WsStruct StListSale
	WsData ID_BRANCH				As String
	WsData ID_RETAIL_STORE	        As String		Optional
	WsData OFFICIAL_BILL	        As String		Optional
	WsData SERIE_OFFICIAL_BILL	    As String		Optional
	WsData ID_SALE_POS	            As String		Optional
	WsData ID_CUSTOMER	            As String		Optional
	WsData RETAIL_STORE_CUSTOMER	As String		Optional
	WsData TYPE_SALE	            As String		Optional
	WsData DT_SALE					AS Date			Optional
EndWsStruct

WsStruct StRetSale
	WsData ID_BRANCH				As String
	WsData ID_RETAIL_STORE          As String
	WsData OFFICIAL_BILL            As String Optional
	WsData SERIE_OFFICIAL_BILL      As String Optional
	WsData SERIE_NCC			    As String
	WsData NUM_NCC			     	As String
	WsData ID_CUSTOMER              As String
	WsData RETAIL_STORE_CUSTOMER    As String
	WsData ID_SALE_POS              As String
	WsData ID_OPERATOR              As String 		
	WsData VALUE_TOTAL              As Float	
	WsData TYPE_RETURN	            As String	 // informa se eh NCC ou nao	
	WsData TYPE_PAYMENT	            As String	 // forma de pagamento da devolucao		
	WsData PRODUCT					As Array of StRetProd		 
EndWsStruct
           
WsStruct StRetProd
	WsData ID_PRODUCT               As String
	WsData QUANTITY                 As Float
	WsData VALUE_UNIT               As Float 
	WsData TAX_RETURN				As Array of StTxDev  Optional		
EndWsStruct

WsStruct StTxDev 
	WsData SEQUENCE				AS String		
	WsData TAX_TYPE_CODE			AS String
	WsData TAX_TYPE			        AS String
	WsData TAX_AUTHORITY			AS String
	WsData TAX_ABLE_AMOUNT			AS Float
	WsData TAX_AMOUNT			    AS Float
	WsData TAX_PERCENTAGE			AS Float
EndWsStruct

WsStruct StRSRet
	WsData NCC_TIENDA				As String	
	WsData NCC_NUMBER				As String
	WsData NCC_SERIE                As String
	WsData VALUE_TOTAL              As Float
	WsData ID_CUSTOMER              As String
	WsData RETAIL_STORE_CUSTOMER    As String
	WsData DT_VALID_NCC             As Date
	WsData MSG_ERROR                As String
EndWsStruct

WsStruct StScNCC
	WsData ID_BRANCH				As String   Optional	
	WsData NCC_NUMBER              	As String   Optional
	WsData NCC_PREFIX              	As String   Optional
	WsData ID_CUSTOMER             	As String
	WsData RETAIL_STORE_CUSTOMER   	As String
EndWsStruct

WsStruct StNCCRet
	WsData NCC_TIENDA				As String	
	WsData NCC_NUMBER				As String	
	WsData NCC_SERIE               	As String   
	WsData VALUE_TOTAL             	As Float    
	WsData ID_CUSTOMER             	As String
	WsData RETAIL_STORE_CUSTOMER   	As String
	WsData DT_VALID_NCC            	As Date     
	WsData MSG_ERROR               	As String
EndWsStruct                                                                

WsStruct StCnSale
	WsData	Status					As StStatus
	WsData SALES					As Array of Sale Optional
EndWsStruct

WsStruct Sale
	WsData ID_BRANCH				AS String		
	WsData ID_CUSTOMER				AS String   	
	WsData RETAIL_STORE_CUSTOMER	AS String   	
	WsData TYPE_CUSTOMER			AS String   	
	WsData ID_RETAIL_STORE			AS String             	
	WsData TOTAL_VALUE			    AS Float              	
	WsData DATE_VALID			    AS Date           
	WsData DT_SALE					AS Date	
	WsData ID_SALE_POS			    AS String             			
EndWsStruct

//-------------------------------------------------------------------
/*{Protheus.doc} WSSALE
WebService de integracao Protheus x POS - Vendas

@author Carlos.Gorgulho
@since 28/02/2014
@version P11.80
*/
//-------------------------------------------------------------------
WsService WSSALES Description STR0001			//"Integracao Protheus x Pos - Vendas"

WsData SALE	   	 			As StSale
WsData LISTSALE				As StListSale
WsData CONSULTSALE			As StListSale
WsData PAYPRESALE			As StSale
WsData RETURNSALE			As StRetSale
WsData SEARCHNCC			As StScNCC

WsData RET_NSALE	   		As StNSRet
WsData RET_LTSALE			As StLtSale
WsData RET_CNSALE			As StCnSale
WsData RET_PAYPSALE			As StNSRet
WsData RET_RSALE			As StRSRet
WsData RET_SCNCC	  		As Array of StNCCRet

WsMethod NewSale	   		Description STR0002			//"Inclusao de vendas ou prИ-vendas no Protheus"
WsMethod ListSale	   		Description STR0003			//"Consultar uma venda ou prИ-venda no Protheus"
WsMethod PayPreSale	   	Description STR0004			//"Confirmar o pagamento de uma prИ-venda no Protheus"
WsMethod ReturnSale	   	Description STR0005			//"Realizar a devoluГЦo de uma venda no Protheus"
WsMethod SearchNCC	   		Description STR0006			//"Consultar uma ou mais NCCs no Protheus"
WsMethod ConsultSale		Description STR0040			//"Consultar uma venda ou prИ-venda no Protheus - Resumida"

EndWsService

//--------------------------------------------------------
/*/{Protheus.doc} NewSale
Inclusao de vendas ou prИ-vendas no Protheus

@param   Sale	Lista de estruturas de recebimento

@return  .T.	Sempre verdadeiro.

@author  Carlos.Gorgulho
@since   28/02/2014
@version P11.8

/*/
//--------------------------------------------------------
WsMethod NewSale WsReceive SALE WsSend RET_NSALE WsService WSSALES

Local aArea		:= GetArea() 		// Armazena Ultima area utilizada
Local aHdSale	:= {}				// Array com os dados do cabecalho da venda
Local aItSale	:= {}				// Array com os dados dos itens da venda
Local aPgtSale	:= {}				// Array com os dados do pagamento da venda
Local aNCCSale	:= {}				// Array com os dados das NCC da venda
Local cMsgProc	:= ""				// Mensagem caso ocorra erro
Local cXML		:= ""				// String XML da integracao
Local cWSName	:= ""				// Nome do WS
Local cMetodo	:= ""				// Nome do metodo executado
Local cChaveMEY	:= ""				// Chave para gravacao da tab. intermediaria
Local cTienda	:= ""				// Loja 
Local nFor		:= 0				// Contador do For

cWSName	:= Pad("WSSALES", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("NEWSALE", TamSX3( "MDY_ECMETO")[1] )

ConOut("[WSSALES] - " + Time() + " " + STR0007 + AllTrim(cMetodo))		//"Execucao do metodo "

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAdiciona as informacoes do cabecalho da venda para validacaoЁ
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aADD(aHdSale,SALE:HEADER:ID_CUSTOMER				)	// [1] Cod. do cliente 
aADD(aHdSale,SALE:HEADER:RETAIL_STORE_CUSTOMER		)	// [2] Loja do Cliente
aADD(aHdSale,SALE:HEADER:ID_SELLER					)	// [3] Cod. do vendedor
aADD(aHdSale,SALE:HEADER:TOTAL_VALUE				)	// [4] Valor total
aADD(aHdSale,SALE:HEADER:TOTAL_DISCOUNTS			)	// [5] Valor de desconto
aADD(aHdSale,SALE:HEADER:NET_VALUE					)	// [6] Valor liquido
aADD(aHdSale,SALE:HEADER:ID_WORKSTATION				)	// [7] Numero da estacao
aADD(aHdSale,SALE:HEADER:ID_SALE_POS				)	// [8] ID da venda no POS
aADD(aHdSale,SALE:HEADER:TYPE_SALE					)	// [9] Tipo de Venda (1=Venda;2=Orcamento)
aADD(aHdSale,SALE:HEADER:OFFICIAL_BILL				)	// [10] Num. Nota Fiscal
aADD(aHdSale,SALE:HEADER:SERIE_OFFICIAL_BILL		)	// [11] Serie Nota Fiscal
aADD(aHdSale,SALE:HEADER:VL_GROSS					)	// [12] Valor bruto
aADD(aHdSale,SALE:HEADER:ID_BRANCH					)	// [13] Filial/Loja da Venda

			
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAdiciona as informacoes dos itens da venda para validacao Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ValType(SALE:ITEMS) == "A"

	For nFor := 1 to Len(SALE:ITEMS)
	
		aADD(aItSale,{	Pad(	SALE:ITEMS[nFor]:ID_PRODUCT, TamSX3( "B1_COD")[1] )	,;
			 					SALE:ITEMS[nFor]:LOCAL      						   	,;
								SALE:ITEMS[nFor]:UNIT_OF_MEASURE						})
		
	Next nFor    

Else

	aADD(aItSale,{	SALE:ITEMS:ID_PRODUCT		,;
					SALE:ITEMS:LOCAL          	,;
					SALE:ITEMS:UNIT_OF_MEASURE	})
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAdiciona as informacoes dos pagamentos para validacao Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ValType(SALE:PAYMENTS) == "A" .AND. !Empty(SALE:PAYMENTS)

	For nFor := 1 to Len(SALE:PAYMENTS)

		AaDD(aPgtSale,{	SALE:PAYMENTS[nFor]:METHOD_PAYMENT		,;
						SALE:PAYMENTS[nFor]:CONDITION_PAYMENT	,;
						SALE:PAYMENTS[nFor]:ADMIN_FINAN			})
	Next nFor
						
ElseIf !Empty(SALE:PAYMENTS)

	AaDD(aPgtSale,{	SALE:PAYMENTS:METHOD_PAYMENT		,;
					SALE:PAYMENTS:CONDITION_PAYMENT		,;
					SALE:PAYMENTS:ADMIN_FINAN			})
EndIf

//зддддддддддддддддддддддддддддддддд©
//ЁAdiciona as informacoes das NCCs Ё
//юддддддддддддддддддддддддддддддддды
If ValType(SALE:NCC) == "A" .AND. !Empty(SALE:NCC)

	For nFor := 1 to Len(SALE:NCC)

			aADD(aNCCSale, {SALE:NCC[nFor]:ID_BRANCH				,;	// Filial
							SALE:NCC[nFor]:NCC_NUMBER				,;	// Numero da NCC
							SALE:NCC[nFor]:NCC_SERIE				,;	// Serie da NCC
							SALE:NCC[nFor]:VALUE_TOTAL		  		,;	// Valor total
							SALE:NCC[nFor]:ID_CUSTOMER				,;	// Cliente
							SALE:NCC[nFor]:RETAIL_STORE_CUSTOMER	,;	// Loja do Cliente
							SALE:NCC[nFor]:DT_VALID_NCC				} )	// Data de Validade

	Next nFor
						
ElseIf !Empty(SALE:NCC)

	aADD(aNCCSale, {SALE:NCC:ID_BRANCH				,;	// Filial
					SALE:NCC:NCC_NUMBER				,;	// Numero da NCC
					SALE:NCC:NCC_SERIE				,;	// Serie da NCC
					SALE:NCC:VALUE_TOTAL 			,;	// Valor total
					SALE:NCC:ID_CUSTOMER			,;	// Cliente
					SALE:NCC:RETAIL_STORE_CUSTOMER	,;	// Loja do Cliente
					SALE:NCC:DT_VALID_NCC			} )	// Data de Validade
					
EndIf

//здддддддддддддддддддддд©
//ЁExecuta pre-validacoesЁ
//юдддддддддддддддддддддды
ConOut("[WSSALES] - " + Time() + " " + STR0024)		//"Realizando pre-validacao..."

cTienda := AllTrim(SALE:HEADER:ID_BRANCH)  

lOk := LjVldSale(aHdSale,aItSale,aPgtSale,aNCCSale,@cMsgProc,cTienda)

If lOK
        
	//зддддддддддддддддддддддддддддддддддддддддддд©
	//ЁRealiza tratamento nas estruturas opcionaisЁ
	//юддддддддддддддддддддддддддддддддддддддддддды

    //Promo
	For nFor := 1 to Len(SALE:ITEMS)
	
		If Empty(SALE:ITEMS[nFor]:PROMO)
			AAdd( SALE:ITEMS[nFor]:PROMO, WSClassNew("StItPromo") )		
		EndIf
				
	Next nFor    

    //Imposto do Produto
	For nFor := 1 to Len(SALE:ITEMS)

		If Empty(SALE:ITEMS[nFor]:TAX_PRODUCT)
			AAdd( SALE:ITEMS[nFor]:TAX_PRODUCT, WSClassNew("StTxPrd") )
		EndIf
				
	Next nFor    

	//Pagamentos
	If Empty(SALE:PAYMENTS)
		AAdd(SALE:PAYMENTS, WSClassNew("StPayments") )
	EndIf
	
	//NCCs
	If Empty(SALE:NCC)
		AAdd( SALE:NCC, WSClassNew("StNCC") )
	EndIf
	
	//Impostos
	If Empty(SALE:TAX)	
		AAdd( SALE:TAX, WSClassNew("StTax") )
	EndIf

	//здддддддддддддддддддддддддддддддд©
	//ЁTratamento no codigo do cliente Ё
	//юдддддддддддддддддддддддддддддддды
	SALE:HEADER:ID_CUSTOMER := Pad(SALE:HEADER:ID_CUSTOMER, TamSX3( "A1_COD")[1] )
	
	ConOut("[WSSALES] - " + Time() + " " + STR0008)			//"Montando string XML..."
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁMonta a String XML com base nos atributos do metodo Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддды
	cXML := LjMtXml(SALE,"SALE")
	
	//здддддддддддддддддддддддддддддддд©
	//ЁMonta chave especifica da venda Ё
	//юдддддддддддддддддддддддддддддддды
	cChaveMEY := AllTrim(SALE:HEADER:ID_SALE_POS)
	         
	cTienda := AllTrim(SALE:HEADER:ID_BRANCH) 
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁGrava tabela intermediaria para posterior processamentoЁ
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ConOut("[WSSALES] - " + Time() + " " + STR0009)		//"Gravando a venda na tabela intermediaria..."
	LJ741Inter(cWSName,cMetodo,cXML,@cMsgProc,cChaveMEY,cTienda) 
	
	If !Empty(cMsgProc)
		ConOut("[WSSALES] - " + Time() + " " + cMsgProc + ".")
		lOk := .F.	
	EndIf
Else

	//зддддддддддддддддддддддддддддддд©
	//ЁGera log de erro na tabela MEZ Ё
	//юддддддддддддддддддддддддддддддды
	LJ741LgEr(.F., AllTrim(cWSName), AllTrim(cMetodo), "", cMsgProc)
	
EndIf

//здддддддддддддддддддддддддд©
//ЁMonta estrutura de retornoЁ
//юдддддддддддддддддддддддддды
RET_NSALE:ID_SALE			:= SALE:HEADER:ID_SALE_POS  
RET_NSALE:ID_OPERATION		:= Iif(lOk,1,2)
RET_NSALE:MESSAGE			:= cMsgProc	
	
RestArea(aArea)				

ConOut("[WSSALES] - " + Time() + " " + STR0010 + AllTrim(cMetodo))			//"Fim da execucao do metodo"
Return .T. 

//--------------------------------------------------------
/*/{Protheus.doc} LjVldSale
Rotina para realizar a pre-validacao da venda enviada pelo POS

@param aHdSale		Array com as informacoes do cabecalho
@param aItSale		Array com as informacoes dos itens
@param aPgtSale		Array com as informacoes dos pagamentos
@param cMsgProc		Mensagem de erro

@return  lRet		Informa se foi validado

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Function LjVldSale(aHdSale,aItSale,aPgtSale,aNCCSale,cMsgProc,cTienda)

Local aArea		:= GetArea()				// Armazena ultima area utilizada
Local aAreaSE1	:= SE1->( GetArea() )		// Armazena ultima area utilizada
Local cFilSE1	:= FWXFilial("SE1")			// Filial da Tabela SE1
Local cSerNCC	:= ""						// Serie da NCC
Local cNumNCC	:= ""						// Numero da NCC
Local lRet		:= .T.						// Variavel de retorno
Local lVldNCC	:= .F.			  			// Verifica se utiliza a validade da NCC
Local nFor		:= 0						// Contador do For

Default aHdSale		:= {}
Default aItSale		:= {}
Default aPgtSale	:= {}
Default aNCCSale	:= {} 
Default cTienda		:= "  "

Begin Sequence

If AllTrim(FWModeAccess("SE1", 3)) ==  "C"  
	cFilSE1	:= FWXFilial("SE1")	
Else
	cFilSE1	:= cTienda
EndIf

	If Len(aHdSale) > 0

		//Valida Cod. do cliente e loja
	
		If !ExistCpo("SA1", Pad(aHdSale[1],TamSX3("A1_COD")[1]) + aHdSale[2])
		 	cMsgProc := "Cliente no cadastrado!" + ": "	+aHdSale[1]+" - "+aHdSale[2]
			Break	
		EndIf
		
				
		//Valida Cod. do vendedor
		If !Empty(aHdSale[3]) .AND. !ExistCpo("SA3",aHdSale[3])
		 	cMsgProc := STR0011			//"Vendedor nao cadastrado!"
			Break	
		EndIf

		//Valida Filial/Loja
		If Empty(aHdSale[13]) 
		 	cMsgProc := STR0054 	//"Sucursal/Tienda no informado"	 
			Break	
		EndIf
		
		//Se for venda, valida se contem Num. de Nota
		If ( AllTrim(aHdSale[9]) == "1" ) .AND. ( Empty(aHdSale[10]) .OR. Empty(aHdSale[11]) )
		 	cMsgProc := STR0041			//"Venda sem serie/ num. da nota fiscal informada"
			Break	
		EndIf

	EndIf

	//зддддддддддддддддддддддддддд©
	//ЁValida se a venda ja existeЁ
	//юддддддддддддддддддддддддддды
	 If LjBuscaSale(aHdSale)
	 	cMsgProc := STR0052 			//"Venda sem serie/ num. da nota fiscal informada"
		Break			
	 EndIf

	//зддддддддддддддддддддд©
	//ЁValida os pagamentos Ё
	//юддддддддддддддддддддды 
	DbSelectArea("SAE")
	DbSetOrder(1)
	For nFor := 1 to Len(aPgtSale)
		
		//Valida a forma de pagamento
		If !ExistCpo("SX5","24"+AllTrim(aPgtSale[nFor][1])) .AND. SAE->(!DbSeek( xFilial("SAE") + aPgtSale[nFor][1]))
		 	cMsgProc := STR0017	 + ": " + aPgtSale[nFor][1]		//"Forma de pagamento nao cadastrada!"	
			Break	
		EndIf
		        	
		//Valida a adm. financeira
		If !Empty(aPgtSale[nFor][3]) .AND. !ExistCpo("SAE",aPgtSale[nFor][3])
		 	cMsgProc := STR0019	 + ": " + aPgtSale[nFor][3]		//"Adm. financeira nao cadastrada!"	
			Break	
		EndIf
		
	Next nFor
	
	//зддддддддддддддд©
	//ЁValida as NCCs Ё
	//юддддддддддддддды
	For nFor := 1 to Len(aNCCSale)
		
		If cFilSE1 <> aNCCSale[nFor][1] 
			cFilSE1 := aNCCSale[nFor][1]
		EndIf
		
		cSerNCC	:= aNCCSale[nFor][3]
		cNumNCC	:= aNCCSale[nFor][2]
	
		//Valida o titulo da NCC  
		dbSelectArea("SE1")
		SE1->( dbSetOrder(1) )		//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		If SE1->( dbSeek( cFilSE1 + cSerNCC + cNumNCC  ) )
		
			//Verifica se a NCC pertence ao cliente informado
			If AllTrim(SE1->E1_CLIENTE)+AllTrim(SE1->E1_LOJA) <> AllTrim(aNCCSale[nFor][5])+AllTrim(aNCCSale[nFor][6])
				cMsgProc := STR0036 + cNumNCC + STR0038 + aNCCSale[nFor][5]  		//"NCC "#"nao pertence ao cliente "	 
				Break
			EndIf
			
			//Verifica a validade da NCC
			If lVldNCC .AND. ( NCCSale[nFor][7] < dDataBase )
				cMsgProc := STR0036 + cNumNCC + STR0039  		//"NCC "#"ultrapassou a data de validade."	
				Break
			EndIf			
		
		Else
			cMsgProc := STR0036 + cNumNCC + STR0037 		//"NCC "#"nao encontrada."	
			Break
		EndIf
		
	Next nFor

Recover

	lRet := .F.	

End Sequence

If !lRet
	ConOut("[WSSALES] - " + Time() + " " + cMsgProc + ".")
EndIf

RestArea(aAreaSE1)
RestArea(aArea)

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc} LjMtXml
Monta a string XML com base no objeto informado

@param   oObj	Objeto contendo os atributos do metodo

@return  cRet	String XML gerada

@author  Carlos.Gorgulho
@since   10/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Function LjMtXml(oObj,cNodPai)

Local aAtribut		:= {}		// Array com os atributos do objeto
Local cRet	  		:= ""		// Variavel de retorno
Local cNmAtrb		:= ""		// Nome do atributo
Local nFor	  		:= 0		// Contador do For
Local nForIt		:= 0		// Contador do For interno
                	
Default cNodPai		:= ""

//зддддддддддддддддддддддддддддддддддд©
//ЁRetorna as propriedades do objeto. Ё
//юддддддддддддддддддддддддддддддддддды
aAtribut := ClassDataArr(oObj)

cRet := "<" + cNodPai + ">"

//здддддддддддддддддддддддддддддддддд©
//ЁMonta String XML com base no arrayЁ
//юдддддддддддддддддддддддддддддддддды
For nFor := 1 to Len(aAtribut)

	cNmAtrb := aAtribut[nFor][1]
	
		//зддддддддддддддддддддддддддддддддддддддд©
		//ЁSe o conteudo for obj. chama recursivo Ё
		//юддддддддддддддддддддддддддддддддддддддды
		If (ValType(aAtribut[nFor][2]) == "O")
			
			cRet +=	LjMtXml(aAtribut[nFor][2],cNmAtrb)
		
		ElseIf (ValType(aAtribut[nFor][2]) == "A")
			
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁSe o conteudo for array chama recursivo para cada posicao Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			For nForIt := 1 to Len(aAtribut[nFor][2])
				cRet += LjMtXml(aAtribut[nFor][2][nForIt],cNmAtrb)
			Next nForIt
			
		Else

			//зддддддддддддддддддддддддддддд©
			//ЁAdiciona conteudo do tributo Ё
			//юддддддддддддддддддддддддддддды
			cRet += "<" + cNmAtrb + ">"
			
			If (ValType(aAtribut[nFor][2]) <> "U")
				cRet += CValToChar(aAtribut[nFor][2])
			EndIf
			
			cRet += "</" + cNmAtrb + ">"
	
		EndIf	

Next nFor 

cRet += "</" + cNodPai + ">"

Return cRet

//--------------------------------------------------------
/*/{Protheus.doc} ListSale
Consultar uma venda ou prИ-venda no Protheus

@param   ListSale	Lista de estruturas de recebimento

@return  .T.	Sempre verdadeiro.

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8

/*/
//--------------------------------------------------------
WsMethod ListSale WsReceive LISTSALE WsSend RET_LTSALE WsService WSSALES

Local aArea		:= GetArea()			// Armazena ultima area utilizada
Local cCodCli	:= ""					// Cod. do cliente
Local cLojCli	:= ""					// Loja do cliente
Local cFilSale	:= ""					// Filial da venda
Local cLojSale	:= ""					// Loja da venda
Local cNumCF	:= ""					// Num. da NF
Local cSerCF	:= ""					// Serie da NF
Local cSalePos	:= ""					// Numero da venda no POS
Local cTpSale	:= ""					// Tipo da venda (Orcamento/Venda)
Local cNumSale	:= ""					// Numero da venda/orcamento
Local cSituL1	:= ""					// Situacao na SL1
Local cCondPg	:= ""					// Cond. de pagamento
Local cMsgErro	:= ""					// Mensagem caso ocorra erro
Local cWSName	:= ""					// Nome do WS
Local cMetodo	:= ""					// Nome do metodo executado
Local nCount	:= 0					// Contador do For

cWSName	:= Pad("WSSALES", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("LISTSALE", TamSX3( "MDY_ECMETO")[1] )

ConOut("[WSSALES] - " + Time() + " " + STR0007 + AllTrim(cMetodo))		//"Execucao do metodo "

//здддддддддддддддддддддддддддддд©
//ЁTratamento na filial da venda Ё
//юдддддддддддддддддддддддддддддды
If ValType( LISTSALE:ID_BRANCH ) <> "U" .AND. !Empty(LISTSALE:ID_BRANCH)
	cFilSale := LJ755Fil(LISTSALE:ID_BRANCH,"SL1")
Else
	cFilSale := FWXFilial("SL1")
EndIf

//зддддддддддддддддддддддддддддддддддд©
//ЁTratamento dos atributos de entradaЁ
//юддддддддддддддддддддддддддддддддддды
cLojSale	:= Iif( ValType( LISTSALE:ID_RETAIL_STORE ) <> "U",LISTSALE:ID_RETAIL_STORE,"")
cNumCF 		:= Iif( ValType( LISTSALE:OFFICIAL_BILL ) <> "U",LISTSALE:OFFICIAL_BILL,"")
cSerCF 		:= Iif( ValType( LISTSALE:SERIE_OFFICIAL_BILL ) <> "U",LISTSALE:SERIE_OFFICIAL_BILL,"")
cSalePos 	:= Iif( ValType( LISTSALE:ID_SALE_POS ) <> "U",LISTSALE:ID_SALE_POS,"")

cCodCli 	:= Iif( ValType( LISTSALE:ID_CUSTOMER ) <> "U",LISTSALE:ID_CUSTOMER,"")
cCodCli		:= Pad(cCodCli,TamSX3("A1_COD")[1])

cLojCli 	:= Iif( ValType( LISTSALE:RETAIL_STORE_CUSTOMER ) <> "U",LISTSALE:RETAIL_STORE_CUSTOMER,"")
cTpSale 	:= Iif( ValType( LISTSALE:TYPE_SALE ) <> "U",LISTSALE:TYPE_SALE,"")

ConOut("[WSSALES] - " + Time() + " " + STR0020)		//"Montando query para buscar as vendas."

//здддддддддддддддддддддддддддддддддддд©
//ЁBusca as vendas conforme parametros Ё
//юдддддддддддддддддддддддддддддддддддды
aSales := LjGetSale(cCodCli,cLojCli,cFilSale,cLojSale,cNumCF,cSerCF,cSalePos,cTpSale,cNumSale,cSituL1,cCondPg,@cMsgErro,cWsName,cMetodo)

ConOut("[WSSALES] - " + Time() + " " + STR0022)		//"Montando estrutura de retorno"
	
//здддддддддддддддддддддддд©
//ЁPopula objeto de retornoЁ
//юдддддддддддддддддддддддды
For nCount := 1 to Len(aSales)

	LjLtSlRet(@RET_LTSALE,aSales[nCount][1],aSales[nCount][2],aSales[nCount][3],aSales[nCount][4],aSales[nCount][5])

Next nCount
	
//зддддддддддддддддддддддддддддддддддддд©
//ЁMonta estrutura de retorno do status Ё
//юддддддддддддддддддддддддддддддддддддды
RET_LTSALE:STATUS:ID_OPERATION	:= Iif(Empty(cMsgErro),1,2)
RET_LTSALE:STATUS:MESSAGE		:= cMsgErro

ConOut("[WSSALES] - " + Time() + " " + STR0010 + AllTrim(cMetodo))		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T.

//--------------------------------------------------------
/*/{Protheus.doc} LjGetSale
Rotina para buscar as vendas no Protheus

@param cCodCli		Cod. do cliente
@param cLojCli		Loja do cliente
@param cFilSale		Filial da venda
@param cLojSale		Loja da venda
@param cNumCF		Num. da NF
@param cSerCF		Serie da NF
@param cSalePos		Numero da venda no POS
@param cTpSale		Tipo da venda (Orcamento/Venda)
@param cNumSale		Numero da venda/orcamento
@param cSituL1		Situacao na SL1
@param cCondPg		Cond. de pagamento
@param cMsgErro		Mensagem caso ocorra erro

@return  aRet		Array com as vendas encontradas

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Function LjGetSale(cCodCli,cLojCli,cFilSale,cLojSale,cNumCF,cSerCF,cSalePos,cTpSale,cNumSale,cSituL1,cCondPg,cMsgErro,cWsName,cMetodo)

Local aArea		:= GetArea()			// Armazena ultima area utilizada
Local aRet		:= {}					// Array de retorno com as vendas
Local aHdSale	:= {}					// Array com os dados do cabecalho da venda
Local aItens	:= {}					// Array com os dados do itens da venda
Local aPgtos	:= {}					// Array com os dados do pagamento da venda
Local aNCCs		:= {}					// Array com os dados das NCCs utilizadas
Local aImpPrd	:= {}					// Array com os impostos do produto
Local aImpSl	:= {}					// Array com os impostos da venda
Local aPromo	:= {}					// Array com as promocoes do produto
Local cQuery	:= ""					// Query para buscar a venda
Local cAlias	:= GetNextAlias()		// Alias da query
Local dDtValNcc	:= CtoD("")				// Data de validade da NCC
Local lAchou	:= .F.					// Informa se achou a venda
Local cFilSE1	:= FWXFilial("SE1")			// Filial da Tabela SE1 

//зддддддддддддддддддддддддддддддддд©
//ЁMonta query para buscar as vendasЁ
//юддддддддддддддддддддддддддддддддды
cQuery := "SELECT "
cQuery += "		SL1.R_E_C_N_O_ AS RECSL1 "
cQuery += "	FROM " + RetSQLName("SL1") + " SL1 "
cQuery += "	WHERE "
cQuery += "			SL1.L1_FILIAL = '" + cFilSale + "' "
cQuery += "  	AND SL1.D_E_L_E_T_ = ' ' "

//Filtra pelo cliente
If !Empty(cCodCli)
	cQuery += "		AND SL1.L1_CLIENTE = '" + cCodCli + "' "

	If !Empty(cLojCli)
		cQuery += "		AND SL1.L1_LOJA    = '" + cLojCli + "' "
	EndIf

EndIf

//Filtra pelo doc. fiscal
If !Empty(cNumCF)
	cQuery += "		AND SL1.L1_DOC    = '" + cNumCF + "' "
EndIf

//Filtra pela serie do doc. fiscal
If !Empty(cSerCF)
	cQuery += "		AND SL1.L1_SERIE    = '" + cSerCF + "' "
EndIf

//Filtra pelo num. da venda no POS
If !Empty(cSalePos)
	cQuery += "		AND SL1.L1_ORCPOS  = '" + cSalePos + "' "
EndIf

//Filtra pelo tipo da venda (Venda/Orcamento)
If !Empty(cTpSale)

	If cTpSale == "1"
		cSituL1 := "RX"  
	Else
		cSituL1 := "AG"   
		cQuery += "		AND SL1.L1_DTLIM >= '" + DtoS(dDataBase) + "' " 
	EndIf

	cQuery += "		AND SL1.L1_SITUA  = '" + cSituL1 + "' "

EndIf

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.F.)

lAchou := (cAlias)->( !EOF() ) 

While (cAlias)->( !EOF() )

	//здддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁPosiciona na SL1 para buscar os dados da vendaЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SL1")
	SL1->( dbGoTo( (cAlias)->RECSL1 ) )
	
	cNumSale := AllTrim(SL1->L1_NUM)
	
	ConOut("[WSSALES] - " + Time() + " " + STR0021 + cNumSale + "...")		//"Processando a venda"
	
	cCondPg := AllTrim(SL1->L1_COND) 
	
	//зддддддддддддддддддддддддддддддддддддддд©
	//ЁMonta o array com o cabecalho da venda Ё
	//юддддддддддддддддддддддддддддддддддддддды
	aHdSale :={	SL1->L1_FILIAL 					,SL1->L1_CLIENTE               	, SL1->L1_LOJA                   	,;
				SL1->L1_TIPOCLI                 ,SL1->L1_VLRTOT                	, SL1->L1_DESCONT                	,;
				SL1->L1_VLRLIQ                  ,SL1->L1_DTLIM                	, SL1->L1_PDV	                 	,;
				SL1->L1_EMISNF                  ,SL1->L1_VALBRUT              	, SL1->L1_VALMERC                	,;
				SL1->L1_OPERADO                 ,SL1->L1_DESCNF               	, SL1->L1_TXDESC                 	,;
				SL1->L1_EMISSAO                 ,SL1->L1_ADMFIN               	, SL1->L1_HORA                   	,;
				SL1->L1_TXMOEDA                 ,SL1->L1_MOEDA                	, SL1->L1_RESERVA                	,;
				SL1->L1_TROCO1                  ,LjTrtCp("L1_TROCO2","SL1","N")	, LjTrtCp("L1_TROCO3","SL1","N") 	,;
				LjTrtCp("L1_TROCO4","SL1","N")  ,LjTrtCp("L1_TROCO5","SL1","N"), SL1->L1_ESTACAO                	,;
				SL1->L1_NUMMOV                  ,SL1->L1_VEND                  	, SL1->L1_VEND1                  	,;
				SL1->L1_DESCFIN                 ,LjTrtCp("L1_ORCPOS","SL1","C")	, SL1->L1_SITUA                   	,;
				SL1->L1_FILIAL					,LjTrtCp("L1_CREDITO","SL1","N"),	""								,;
				SL1->L1_DOC						,SL1->L1_SERIE					}
						                                                          
	//здддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁPosiciona na SL2 para buscar os itens da vendaЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SL2")
	SL2->( dbSetOrder(1) )
	
	If SL2->( dbSeek(cFilSale + cNumSale) )
	
		//зддддддддддддддддддддддддддддддддддддд©
		//ЁMonta o array com os itens da venda  Ё
		//юддддддддддддддддддддддддддддддддддддды
		While (SL2->( !EOF() )) .AND. ( cFilSale == SL2->L2_FILIAL .AND. SL2->L2_NUM == cNumSale )
			
			aADD(aItens,{	SL2->L2_ITEM 	,SL2->L2_PRODUTO ,SL2->L2_QUANT		,SL2->L2_VRUNIT		,;
							SL2->L2_VLRITEM ,SL2->L2_LOCAL	 ,SL2->L2_UM 		,SL2->L2_DESC		,;
							SL2->L2_VALDESC ,SL2->L2_TES 	 ,SL2->L2_DOC 		,SL2->L2_SERIE 		,;
							SL2->L2_PDV 	,SL2->L2_TABELA  ,SL2->L2_EMISSAO	,SL2->L2_PRCTAB		,;
							SL2->L2_VEND 	,SL2->L2_NSERIE  ,SL2->L2_BCONTA 	,SL2->L2_RESERVA	,;
							SL2->L2_LOJARES ,SL2->L2_EMPRES  ,SL2->L2_FILRES 	,SL2->L2_SEGUM		,;
							SL2->L2_VALACRS ,"" } )
							
			//зддддддддддддддддддддддддддддддддддддддддд©
			//Ё Tratamento para as promocoes do produto Ё
			//юддддддддддддддддддддддддддддддддддддддддды
			aADD(aPromo,LjTrtCp("L2_IDPROMO","SL2","C"))
			aADD(aItens[Len(aItens)],aPromo)
		
			//здддддддддддддддддддддддддддддддддддддддд©
			//Ё Tratamento para os impostos do produto Ё
			//юдддддддддддддддддддддддддддддддддддддддды
			aImpPrd := LJGetImp(SL2->L2_TES,"L2")
			aADD(aItens[Len(aItens)],aImpPrd)
		    
			//зддддддддддддд©
			//Ё Zera arrays Ё
			//юддддддддддддды
			aImpPrd := {}
			aPromo := {}
		
			SL2->( dbSkip() )
		            
		End
		
	EndIf

	//здддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁPosiciona na SL4 para buscar os pagamentos da venda Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SL4")
	SL4->( dbSetOrder(1) )
	
	If SL4->( dbSeek(cFilSale + cNumSale) )
	
		//здддддддддддддддддддддддддддддддд©
		//ЁMonta o array com os pagamentos Ё
		//юдддддддддддддддддддддддддддддддды
		While (SL4->( !EOF() )) .AND. ( cFilSale == SL4->L4_FILIAL .AND. SL4->L4_NUM == cNumSale )
			
			aADD(aPgtos,{	SL4->L4_VALOR	, SL4->L4_FORMA		,cCondPg			, SL4->L4_ADMINIS	,;
							SL4->L4_NUMCART	, SL4->L4_OBS		, SL4->L4_TIPCART	, SL4->L4_MOEDA		,;
							SL4->L4_CGC		, SL4->L4_NOMECLI	, SL4->L4_TROCO		, SL4->L4_ITEM		,;
							SL4->L4_DESPRC	, LjTrtCp("L4_VLMOED1","SL4","N") } )

			SL4->( dbSkip() )
		            
		End
		
	EndIf

	If AllTrim(FWModeAccess("SE1", 3)) ==  "C"  
		cFilSE1	:= FWXFilial("SE1")	
	Else
		cFilSE1	:= cFilSale
	EndIf
	
	//зддддддддддддддддддддддддддддддддддддд©
	//ЁPosiciona na MDJ para buscar as NCCs Ё
	//юддддддддддддддддддддддддддддддддддддды
	dbSelectArea("MDK")
	MDK->( dbSetOrder(2) )
	
	If MDK->( dbSeek(cFilSale + cNumSale) )
	
		//здддддддддддддддддддддддддддддддд©
		//ЁMonta o array com os pagamentos Ё
		//юдддддддддддддддддддддддддддддддды
		While (MDK->( !EOF() )) .AND. ( cFilSale == MDK->MDK_FILIAL .AND. MDK->MDK_NUMORC == cNumSale )
		
			//зддддддддддддддддддддддддддд©
			//ЁPosiciona no titulo da SE1 Ё
			//юддддддддддддддддддддддддддды
			dbSelectArea("SE1")
			SE1->( dbSetOrder(1) )
			If SE1->( dbSeek( cFilSE1 + MDK->MDK_PREFIX + MDK->MDK_TITULO + MDK->MDK_PARCEL + MDK->MDK_TIPO ) )
    			dDtValNcc := SE1->E1_VENCREA
			Else
    			dDtValNcc := CtoD("")
			EndIf
			
			aADD(aNCCs,{	MDK->MDK_FILIAL	, MDK->MDK_TITULO	,;
							MDK->MDK_PREFIX	, MDK->MDK_SALDO	,;
							MDK->MDK_CLIENT	, MDK->MDK_LOJA		,;
							dDtValNcc							})
				
			MDK->( dbSkip() )
		            
		End
		
	EndIf

	//зддддддддддддддддддддддддддддддддддддддддддд©
	//Ё*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-** Ё
	//Ё*-*-* TODO - Implementar os impostos	*-*-* Ё
	//Ё*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-*-** Ё
	//юддддддддддддддддддддддддддддддддддддддддддды
	
	//зддддддддддддддддддддддддддддддддддд©
	//ЁAdiciona venda no array de retorno Ё
	//юддддддддддддддддддддддддддддддддддды
	aADD(aRet,{	aClone(aHdSale)	,;
				aClone(aItens)	,;
				aClone(aPgtos)  ,;
				aClone(aNCCs)   ,;
				aClone(aImpSl)  } )
				
	
	//здддддддддддддд©
	//ЁZera os arraysЁ
	//юдддддддддддддды
	aHdSale	:= {}
	aItens	:= {}
	aImpPrd := {}
	aPgtos	:= {}
	aNCCs	:= {}
	aImpSl	:= {}	

	(cAlias)->( dbSkip() )

End

(cAlias)->( dbCloseArea() )

If !lAchou
	cMsgErro := STR0023					//"Venda nao encontrada"
	ConOut("[WSSALES] - " + Time() + " " + STR0023)	//"Venda nao encontrada"
	
	//зддддддддддддддддддддддддддддддд©
	//ЁGera log de erro na tabela MEZ Ё
	//юддддддддддддддддддддддддддддддды
	LJ741LgEr(.F., AllTrim(cWSName), AllTrim(cMetodo), "", cMsgErro)
	
EndIf	

RestArea(aArea)

Return aRet

//--------------------------------------------------------
/*/{Protheus.doc} LjTrtCp
Rotina para tratamento de campos

@param   cCpo		Campo para tratamento
@param	 cAlsCpo	Alias do campo
@param   cTpCont	Tipo do conteudo

@return  .T.	Sempre verdadeiro.

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LjTrtCp(cCpo,cAlsCpo,cTpCont)

Local cMacro	:= ""		// Macro para execucao
Local xCont		:= Nil 		// Conteudo para ser adicionado no campo

//здддддддддддддддддддддддддддддддддддддддд©
//ЁVerifica se o campo existe no dicionarioЁ
//юдддддддддддддддддддддддддддддддддддддддды
If (cAlsCpo)->( FieldPos(cCpo) ) > 0

	cMacro := cAlsCpo + "->" + cCpo
	xCont := &( cMacro )

Else

	//зддддддддддддддддддддддддддддддд©
	//ЁPreenche retorno conforme tipo Ё
	//юддддддддддддддддддддддддддддддды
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
/*/{Protheus.doc} LjLtSlRet
Monta a struct de retorno do metodo List Sale

@param RET_LTSALE	Objeto de retorno do WS
@param aHdSale		Array com o Cabecalho da venda
@param aItens		Array com os itens da venda
@param aPgtos		Array com os pagamentos da venda
@param aNCCs		Array com as NCCs da venda
@param aImpSl		Array com os impostos da venda

@return  .T.	Sempre verdadeiro.

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Function LjLtSlRet(RET_LTSALE,aHdSale,aItens,aPgtos,aNCCs,aImpSl)

Local nFor		:= 0		// Contador do For
Local nCount	:= 0		// Contador do For
Local nLast		:= 0		// Informa a ultima posicao do obj. de retorno

//зддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁTratamento para preencher as estruturas de retorno Ё
//Ёcaso o array esteja vazio.						  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aPgtos) == 0
	Aadd(aPgtos,{"",0,"","","","","","",0,"","",0,0,0})
EndIf

If Len(aNCCs) == 0
	Aadd(aNCCs,{"","","",0,"","",CtoD("")})
EndIf

If Len(aImpSl) == 0
	Aadd(aImpSl,{"","","","",0,0,0})
EndIf


//здддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAdiciona posicao no array de retorno de vendasЁ
//юдддддддддддддддддддддддддддддддддддддддддддддды
AAdd( RET_LTSALE:SALE, WSClassNew("StSale") )  

nLast := Len(RET_LTSALE:SALE)

//здддддддддддддддддд©
//ЁCabecalho da vendaЁ
//юдддддддддддддддддды
RET_LTSALE:SALE[nLast]:HEADER := WSClassNew("StHeader")

RET_LTSALE:SALE[nLast]:HEADER:ID_BRANCH 				:= aHdSale[HD_BBRANCH]
RET_LTSALE:SALE[nLast]:HEADER:ID_CUSTOMER           	:= aHdSale[HD_CUSTOMER]
RET_LTSALE:SALE[nLast]:HEADER:RETAIL_STORE_CUSTOMER 	:= aHdSale[HD_STORECUST]
RET_LTSALE:SALE[nLast]:HEADER:ID_RETAIL_STORE       	:= aHdSale[HD_RETSTORE]
RET_LTSALE:SALE[nLast]:HEADER:TYPE_CUSTOMER         	:= aHdSale[HD_TPCUST]
RET_LTSALE:SALE[nLast]:HEADER:CREDIT_VALUE          	:= aHdSale[HD_CRDVAL]
RET_LTSALE:SALE[nLast]:HEADER:TOTAL_VALUE           	:= aHdSale[HD_TOTVAL]
RET_LTSALE:SALE[nLast]:HEADER:TOTAL_DISCOUNTS       	:= aHdSale[HD_TOTDISC]
RET_LTSALE:SALE[nLast]:HEADER:NET_VALUE             	:= aHdSale[HD_NETVAL]
RET_LTSALE:SALE[nLast]:HEADER:DATE_VALID            	:= aHdSale[HD_DTVALID]
RET_LTSALE:SALE[nLast]:HEADER:PDV_NUMBER            	:= aHdSale[HD_PDV]
RET_LTSALE:SALE[nLast]:HEADER:DT_EMIS_NF            	:= aHdSale[HD_EMISNF]
RET_LTSALE:SALE[nLast]:HEADER:VL_GROSS              	:= aHdSale[HD_VLGROSS]
RET_LTSALE:SALE[nLast]:HEADER:VL_MERC               	:= aHdSale[HD_VLMERC]
RET_LTSALE:SALE[nLast]:HEADER:ID_OPERATOR           	:= aHdSale[HD_OPERATOR]
RET_LTSALE:SALE[nLast]:HEADER:PERC_DISCOUNT         	:= aHdSale[HD_DISCOUNT]
RET_LTSALE:SALE[nLast]:HEADER:DT_SALE               	:= aHdSale[HD_DTSALE]
RET_LTSALE:SALE[nLast]:HEADER:ADM_FIN               	:= aHdSale[HD_ADMFIN]
RET_LTSALE:SALE[nLast]:HEADER:TIME_SALE             	:= aHdSale[HD_TIMESALE]
RET_LTSALE:SALE[nLast]:HEADER:RATE_CURRENCY         	:= aHdSale[HD_RATECURRENCY]
RET_LTSALE:SALE[nLast]:HEADER:CURRENCY              	:= aHdSale[HD_CURRENCY]
RET_LTSALE:SALE[nLast]:HEADER:RESERVE               	:= aHdSale[HD_RESERVE]
RET_LTSALE:SALE[nLast]:HEADER:ID_RESERVE            	:= aHdSale[HD_IDRESERVE]
RET_LTSALE:SALE[nLast]:HEADER:CHANGE_CURRENCY_1     	:= aHdSale[HD_CHANGE1]
RET_LTSALE:SALE[nLast]:HEADER:CHANGE_CURRENCY_2     	:= aHdSale[HD_CHANGE2]
RET_LTSALE:SALE[nLast]:HEADER:CHANGE_CURRENCY_3     	:= aHdSale[HD_CHANGE3]
RET_LTSALE:SALE[nLast]:HEADER:CHANGE_CURRENCY_4     	:= aHdSale[HD_CHANGE4]
RET_LTSALE:SALE[nLast]:HEADER:CHANGE_CURRENCY_5     	:= aHdSale[HD_CHANGE5]
RET_LTSALE:SALE[nLast]:HEADER:ID_WORKSTATION        	:= aHdSale[HD_WORKST]
RET_LTSALE:SALE[nLast]:HEADER:ID_SHIFT              	:= aHdSale[HD_SHIFT]
RET_LTSALE:SALE[nLast]:HEADER:ID_SELLER             	:= aHdSale[HD_SELLER]
RET_LTSALE:SALE[nLast]:HEADER:ID_SUPERVISOR         	:= aHdSale[HD_SUPERVISOR]
RET_LTSALE:SALE[nLast]:HEADER:DESC_FIN              	:= aHdSale[HD_DESCFIN]
RET_LTSALE:SALE[nLast]:HEADER:ID_SALE_POS           	:= aHdSale[HD_SALEPOS]
RET_LTSALE:SALE[nLast]:HEADER:OFFICIAL_BILL           	:= aHdSale[HD_OFFBILL]
RET_LTSALE:SALE[nLast]:HEADER:SERIE_OFFICIAL_BILL      	:= aHdSale[HD_SEROFFB]
RET_LTSALE:SALE[nLast]:HEADER:TYPE_SALE             	:= Iif(aHdSale[HD_TPSALE] $ "RX|OK", "1","2")  

//UserFiels
RET_LTSALE:SALE[nLast]:HEADER:USERFIELDS := {} 
UserFields("SL1",RET_LTSALE:SALE[nLast]:HEADER:USERFIELDS)

//здддддддддддддд©
//ЁItens da VendaЁ
//юдддддддддддддды
RET_LTSALE:SALE[nLast]:ITEMS := {}

For nFor := 1 to Len(aItens)

	AAdd( RET_LTSALE:SALE[nLast]:ITEMS, WSClassNew("StItems") )
	
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:SEQUENCE 			   := Val(aItens[nFor][IT_SEQUENCE])
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:ID_PRODUCT              := aItens[nFor][IT_PRODUCT]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:QUANTITY                := aItens[nFor][IT_QUANT]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:VALUE_UNIT              := aItens[nFor][IT_VLUNIT]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:VALUE_ITEM              := aItens[nFor][IT_VLITEM]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:LOCAL                   := aItens[nFor][IT_LOCAL]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:UNIT_OF_MEASURE         := aItens[nFor][IT_UNIT]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TX_DISCOUNT             := aItens[nFor][IT_TXDISC]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:VL_DISCOUNT             := aItens[nFor][IT_VLDISC]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TES                     := aItens[nFor][IT_TES]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:OFFICIAL_BILL           := aItens[nFor][IT_NF]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:SERIE_OFFICIAL_BILL     := aItens[nFor][IT_SERNF]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:PDV_NUMBER              := aItens[nFor][IT_PDV]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:ID_TABLE_PRICE          := aItens[nFor][IT_TABPRICE]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:DT_EMIS_OFFICIAL_BILL   := aItens[nFor][IT_DTEMIS]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:PRICE_TABLE             := aItens[nFor][IT_PRICETAB]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:ID_SELLER               := aItens[nFor][IT_SELLER]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:SERIE_NUMBER            := aItens[nFor][IT_SERNUM]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:CODBAR                  := aItens[nFor][IT_CODBAR]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:ID_RESERVATION          := aItens[nFor][IT_RESERVATION]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:ID_RESERVATION_STORE    := aItens[nFor][IT_RESERVSTORE]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:RESERVE_COMPANY         := aItens[nFor][IT_RESERVCOMP]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:RESERVE_BRANCH          := aItens[nFor][IT_RESERVBRANCH]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:DELIVERY                := aItens[nFor][IT_DELIVERY]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:UNIT2_OF_MEASURE        := aItens[nFor][IT_UNIT2]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:VALUE_ACCRETION_FIN     := aItens[nFor][IT_VLACCFIN]
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TYPE_SALE               := Iif(aHdSale[HD_TPSALE] $ "RX|OK", "1","2")
		
	//UserFiels
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:USERFIELDS := {} 
	UserFields("SL2",RET_LTSALE:SALE[nLast]:ITEMS[nFor]:USERFIELDS)

	//здддддд©
	//ЁPromo Ё
	//юдддддды
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:PROMO := {}
	
	For nCount := 1 to Len(aItens[nFor][IT_PROMO])
	
		AAdd( RET_LTSALE:SALE[nLast]:ITEMS[nFor]:PROMO, WSClassNew("StItPromo") )
			
		RET_LTSALE:SALE[nLast]:ITEMS[nFor]:PROMO[nCount]:ID_PROMO	:= aItens[nFor][IT_PROMO][nCount]
		
	Next nCount	
	
	//здддддддддддддддддддддддд©
	//ЁImposto sobre o produto Ё
	//юдддддддддддддддддддддддды
	RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TAX_PRODUCT := {}
	
	For nCount := 1 to Len(aItens[nFor][IT_TAX])
	
		AAdd( RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TAX_PRODUCT, WSClassNew("StTxPrd") )
			
		RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TAX_PRODUCT[nCount]:SEQUENCE 		:= aItens[nFor][IT_TAX][nCount][TXPRD_SEQ]
		RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TAX_PRODUCT[nCount]:TAX_TYPE_CODE 	:= aItens[nFor][IT_TAX][nCount][TXPRD_TPCODE]
		RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TAX_PRODUCT[nCount]:TAX_TYPE 		:= aItens[nFor][IT_TAX][nCount][TXPRD_TP]
		RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TAX_PRODUCT[nCount]:TAX_AUTHORITY 	:= aItens[nFor][IT_TAX][nCount][TXPRD_AUTHO]
		RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TAX_PRODUCT[nCount]:TAX_ABLE_AMOUNT	:= aItens[nFor][IT_TAX][nCount][TXPRD_ABLEAM]
		RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TAX_PRODUCT[nCount]:TAX_AMOUNT 		:= aItens[nFor][IT_TAX][nCount][TXPRD_AMOUNT]
		RET_LTSALE:SALE[nLast]:ITEMS[nFor]:TAX_PRODUCT[nCount]:TAX_PERCENTAGE 	:= aItens[nFor][IT_TAX][nCount][TXPRD_PERCENT]
		
	Next nCount 
			
Next nFor

//зддддддддддддддддддд©
//ЁForma de Pagamento Ё
//юддддддддддддддддддды
RET_LTSALE:SALE[nLast]:PAYMENTS := {}

For nFor := 1 to Len(aPgtos)
	
	AAdd( RET_LTSALE:SALE[nLast]:PAYMENTS, WSClassNew("StPayments") )
	
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:VALUE 				:= aPgtos[nFor][PGT_VALUE]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:METHOD_PAYMENT       := aPgtos[nFor][PGT_METHOD]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:CONDITION_PAYMENT    := aPgtos[nFor][PGT_COND]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:ADMIN_FINAN          := aPgtos[nFor][PGT_ADMIN]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:NUMBER_CARD          := aPgtos[nFor][PGT_NUMCARD]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:NOTES                := aPgtos[nFor][PGT_NOTES]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:TYPE_CARD            := aPgtos[nFor][PGT_TPCARD]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:CURRENCY             := aPgtos[nFor][PGT_CURRENCY]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:CUIT                 := aPgtos[nFor][PGT_CUIT]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:NAME_CUSTOMER        := aPgtos[nFor][PGT_CUSTOMER]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:CHANGE               := aPgtos[nFor][PGT_CHANGE]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:SEQUENCE             := aPgtos[nFor][PGT_SEQUENCE]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:DISCOUNT             := aPgtos[nFor][PGT_DISCOUNT]
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:VALUE_CURRENCY_1     := aPgtos[nFor][PGT_VLCURRENC] 
	
	//UserFiels
	RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:USERFIELDS := {}
	UserFields("SL4",RET_LTSALE:SALE[nLast]:PAYMENTS[nFor]:USERFIELDS)

Next nFor

//зддддд©
//ЁNCCs Ё
//юддддды
RET_LTSALE:SALE[nLast]:NCC := {}
For nFor := 1 to Len(aNCCs)

	AAdd( RET_LTSALE:SALE[nLast]:NCC, WSClassNew("StNCC") )
	
	RET_LTSALE:SALE[nLast]:NCC[nFor]:ID_BRANCH 				:= aNCCs[nFor][NCC_BRANCH]
	RET_LTSALE:SALE[nLast]:NCC[nFor]:NCC_NUMBER            := aNCCs[nFor][NCC_NUM]
	RET_LTSALE:SALE[nLast]:NCC[nFor]:NCC_SERIE             := aNCCs[nFor][NCC_SER]
	RET_LTSALE:SALE[nLast]:NCC[nFor]:VALUE_TOTAL           := aNCCs[nFor][NCC_VLTOT]
	RET_LTSALE:SALE[nLast]:NCC[nFor]:ID_CUSTOMER           := aNCCs[nFor][NCC_CUSTOMER]
	RET_LTSALE:SALE[nLast]:NCC[nFor]:RETAIL_STORE_CUSTOMER := aNCCs[nFor][NCC_RETSTORE]
	RET_LTSALE:SALE[nLast]:NCC[nFor]:DT_VALID_NCC          := aNCCs[nFor][NCC_VALID]

Next nFor

//зддддддддд©
//ЁImpostos Ё
//юддддддддды
RET_LTSALE:SALE[nLast]:TAX := {}

For nFor := 1 to Len(aImpSl)

	AAdd( RET_LTSALE:SALE[nLast]:TAX, WSClassNew("StTax") )
	
	RET_LTSALE:SALE[nLast]:TAX[nFor]:SEQUENCE 			:= aImpSl[nFor][TX_SEQ]
	RET_LTSALE:SALE[nLast]:TAX[nFor]:TAX_TYPE_CODE    	:= aImpSl[nFor][TX_TPCODE]
	RET_LTSALE:SALE[nLast]:TAX[nFor]:TAX_TYPE         	:= aImpSl[nFor][TX_TP]
	RET_LTSALE:SALE[nLast]:TAX[nFor]:TAX_AUTHORITY    	:= aImpSl[nFor][TX_AUTHO]
	RET_LTSALE:SALE[nLast]:TAX[nFor]:TAX_ABLE_AMOUNT  	:= aImpSl[nFor][TX_ABLEAM]
	RET_LTSALE:SALE[nLast]:TAX[nFor]:TAX_AMOUNT     	:= aImpSl[nFor][TX_AMOUNT]
	RET_LTSALE:SALE[nLast]:TAX[nFor]:TAX_PERCENTAGE   	:= aImpSl[nFor][TX_PERCENT]

Next nFor
	
Return

//--------------------------------------------------------
/*/{Protheus.doc} PayPreSale
Confirmar o pagamento de uma prИ-venda no Protheus 

@param   PayPreSale	Lista de estruturas de recebimento

@return  .T.	Sempre verdadeiro.

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8
/*/
//--------------------------------------------------------
WsMethod PayPreSale WsReceive PAYPRESALE WsSend RET_PAYPSALE WsService WSSALES

Local aArea		:= GetArea()		// Armazena ultima area utilizada
Local aHdSale	:= {}    			// Array com os dados do cabecalho da venda
Local aItSale	:= {}				// Array com os dados dos itens da venda
Local aPgtSale	:= {}				// Array com os dados do pagamento da venda
Local cMsgProc	:= ""				// Mensagem caso ocorra erro
Local cXML		:= ""				// String XML da integracao
Local cWSName	:= ""				// Nome do WS
Local cMetodo	:= ""				// Nome do metodo executado
Local cChaveMEY	:= ""				// Chave para gravacao da tab. intermediaria
Local cTienda	:= ""				// Loja 
Local nFor		:= 0				// Contador do For

cWSName	:= Pad("WSSALES", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("PAYPRESALE", TamSX3( "MDY_ECMETO")[1] )

ConOut("[WSSALES] - " + Time() + " " + STR0007 + AllTrim(cMetodo))	//"Execucao do metodo "

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAdiciona as informacoes do cabecalho da venda para validacaoЁ
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aADD(aHdSale,PAYPRESALE:HEADER:ID_CUSTOMER				)	// [1] Cod. do cliente 
aADD(aHdSale,PAYPRESALE:HEADER:RETAIL_STORE_CUSTOMER	)	// [2] Loja do Cliente
aADD(aHdSale,PAYPRESALE:HEADER:ID_SELLER				)	// [3] Cod. do vendedor
aADD(aHdSale,PAYPRESALE:HEADER:TOTAL_VALUE				)	// [4] Valor total
aADD(aHdSale,PAYPRESALE:HEADER:TOTAL_DISCOUNTS			)	// [5] Valor de desconto
aADD(aHdSale,PAYPRESALE:HEADER:NET_VALUE				)	// [6] Valor liquido
aADD(aHdSale,PAYPRESALE:HEADER:ID_WORKSTATION			)	// [7] Numero da estacao
aADD(aHdSale,PAYPRESALE:HEADER:ID_SALE_POS				)	// [8] ID da venda no POS
aADD(aHdSale,PAYPRESALE:HEADER:TYPE_SALE				)	// [9] Tipo de Venda (1=Venda;2=Orcamento)
aADD(aHdSale,PAYPRESALE:HEADER:OFFICIAL_BILL			)	// [10] Num. Nota Fiscal
aADD(aHdSale,PAYPRESALE:HEADER:SERIE_OFFICIAL_BILL		)	// [11] Serie Nota Fiscal
aADD(aHdSale,PAYPRESALE:HEADER:VL_GROSS					)	// [12] Valor bruto
aADD(aHdSale,PAYPRESALE:HEADER:ID_BRANCH				)	// [13] Filial/Loja
				
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAdiciona as informacoes dos itens da venda para validacao Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ValType(PAYPRESALE:ITEMS) == "A"

	For nFor := 1 to Len(PAYPRESALE:ITEMS)
	
		aADD(aItSale,{	PAYPRESALE:ITEMS[nFor]:ID_PRODUCT		,;
			 			PAYPRESALE:ITEMS[nFor]:LOCAL          	,;
						PAYPRESALE:ITEMS[nFor]:UNIT_OF_MEASURE	})
		
	Next nFor    

Else

	aADD(aItSale,{	PAYPRESALE:ITEMS:ID_PRODUCT		,;
					PAYPRESALE:ITEMS:LOCAL          	,;
					PAYPRESALE:ITEMS:UNIT_OF_MEASURE	})
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAdiciona as informacoes dos pagamentos para validacao Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ValType(PAYPRESALE:PAYMENTS) == "A" .AND. !Empty(PAYPRESALE:PAYMENTS)

	For nFor := 1 to Len(PAYPRESALE:ITEMS)

		AaDD(aPgtSale,{	PAYPRESALE:PAYMENTS[nFor]:METHOD_PAYMENT		,;
						PAYPRESALE:PAYMENTS[nFor]:CONDITION_PAYMENT		,;
						PAYPRESALE:PAYMENTS[nFor]:ADMIN_FINAN			})
	Next nFor
						
ElseIf !Empty(PAYPRESALE:PAYMENTS)

	AaDD(aPgtSale,{	PAYPRESALE:PAYMENTS:METHOD_PAYMENT		,;
					PAYPRESALE:PAYMENTS:CONDITION_PAYMENT	,;
					PAYPRESALE:PAYMENTS:ADMIN_FINAN			})
EndIf

//здддддддддддддддддддддд©
//ЁExecuta pre-validacoesЁ
//юдддддддддддддддддддддды
ConOut("[WSSALES] - " + Time() + " " + STR0024)		//"Realizando pre-validacao..."
lOk := LjVldSale(aHdSale,aItSale,aPgtSale,,@cMsgProc,cTienda)

If lOK
	
	ConOut("[WSSALES] - " + Time() + " " + STR0008)		//"Montando string XML..."

	//здддддддддддддддддддддддддддддддд©
	//ЁTratamento no codigo do cliente Ё
	//юдддддддддддддддддддддддддддддддды
	PAYPRESALE:HEADER:ID_CUSTOMER := Pad(PAYPRESALE:HEADER:ID_CUSTOMER, TamSX3( "A1_COD")[1] )
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁMonta a String XML com base nos atributos do metodo Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддды
	cXML := LjMtXml(PAYPRESALE,"PAYPRESALE")
	
	//здддддддддддддддддддддддддддддддд©
	//ЁMonta chave especifica da venda Ё
	//юдддддддддддддддддддддддддддддддды
	cChaveMEY := AllTrim(PAYPRESALE:HEADER:ID_SALE_POS)
	
	cTienda := AllTrim(PAYPRESALE:HEADER:ID_BRANCH) 

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁGrava tabela intermediaria para posterior processamentoЁ
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	ConOut("[WSSALES] - " + Time() + " " + STR0025)		//"Gravando a Pre Venda na tabela intermediaria..."
	LJ741Inter(cWSName,cMetodo,cXML,@cMsgProc,cChaveMEY,cTienda) 
	
	If !Empty(cMsgProc)
		ConOut("[WSSALES] - " + Time() + " " + cMsgProc + ".")
		lOk := .F.	
	EndIf
Else

	//зддддддддддддддддддддддддддддддд©
	//ЁGera log de erro na tabela MEZ Ё
	//юддддддддддддддддддддддддддддддды
	LJ741LgEr(.F., AllTrim(cWSName), AllTrim(cMetodo), "", cMsgProc)

EndIf                         

//здддддддддддддддддддддддддд©
//ЁMonta estrutura de retornoЁ
//юдддддддддддддддддддддддддды
RET_PAYPSALE:ID_SALE			:= PAYPRESALE:HEADER:ID_SALE_POS  
RET_PAYPSALE:ID_OPERATION		:= Iif(lOk,1,2)
RET_PAYPSALE:MESSAGE			:= cMsgProc	
	
RestArea(aArea)				

ConOut("[WSSALES] - " + Time() + " " + STR0010 + AllTrim(cMetodo))		//"Fim da execucao do metodo"

Return .T.

//--------------------------------------------------------
/*/{Protheus.doc} ReturnSale
Realizar a devoluГЦo de uma venda no Protheus

@param   ReturnSale	Lista de estruturas de recebimento

@return  .T.	Sempre verdadeiro.

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8
/*/
//--------------------------------------------------------
WsMethod ReturnSale WsReceive RETURNSALE WsSend RET_RSALE WsService WSSALES

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local aRet			:= {}
Local aItDev		:= {}
Local cNumVend		:= ""				// Numero da NF da venda
Local cSerVend		:= ""				// Serie da NF da venda
Local cNumNCC		:= ""				// Numero da NCC gerada
Local cClient		:= ""				// Codigo do Cliente
Local cLjCli		:= ""				// Loja do Cliente
Local cProd			:= ""				// Produto devolvido
Local cMsgErro		:= "" 				// Mensagem caso ocorra erro
Local cWSName 		:= ""				// Nome do WS
Local cMetodo 		:= ""				// Nome do metodo executado
Local cSerNota		:= ""				// SИrie para geraГЦo da NCC
Local lTemDoc		:= .F.				// Valida se И a devoluГЦo com ou sem doc de entrada
Local lContinua		:= .T.				// Valida se continua ou nЦo o processamento
Local nQtdDev		:= 0				// Quantidade devolvida
Local nVlrUnit		:= 0				// Valor unitario do produto
Local nVlrTotal		:= 0				// Valor total da devolucao
Local nVlrTotNcc	:= 0				// Valor total da devolucao
Local nVlrTotSyn    := 0				// Valor total gerado Synthesis
Local nFor			:= 0  
Local cXML			:= ""                      
Local cCodCX		:= ""
Local cTpDev		:= ""
Local cTpPag		:= ""
Local cTienda		:= ""                    
Local cFilSA6 		:= ""                    
Local cFilSF1 		:= ""                    
Local cFilSE1 		:= ""                    
Local cFilSA1 		:= ""                    
Local cFilSD2 		:= ""                    
Local cFilSB1 		:= ""                                                                   

cWSName 	:= PadR("WSSALES", TamSX3( "MDY_ECWS")[1] )
cMetodo 	:= PadR("RETURNSALE", TamSX3( "MDY_ECMETO")[1] )

ConOut("[WSSALES] - " + Time() + " " + STR0007 + AllTrim(cMetodo))		//"Execucao do metodo "

//зддддддддддддддддддддддддддддддддддд©
//ЁTratamento dos atributos de entradaЁ
//юддддддддддддддддддддддддддддддддддды
cNumVend	:= Iif( ValType( RETURNSALE:OFFICIAL_BILL ) <> "U",RETURNSALE:OFFICIAL_BILL,"")
cNumVend	:= PadR( cNumVend , TamSX3("D2_DOC")[1] )

cSerVend	:= Iif( ValType( RETURNSALE:SERIE_OFFICIAL_BILL ) <> "U",RETURNSALE:SERIE_OFFICIAL_BILL,"")
cSerVend	:= PadR( cSerVend , TamSX3("D2_SERIE")[1] )

cNumNCC		:= Iif( ValType( RETURNSALE:NUM_NCC ) <> "U",RETURNSALE:NUM_NCC,"")
cNumNCC		:= PadR( cNumNCC , TamSX3("E1_NUM")[1] )

cSerNota	:= Iif( ValType( RETURNSALE:SERIE_NCC ) <> "U",RETURNSALE:SERIE_NCC,"")
cSerNota	:= PadR( cSerNota , TamSX3("E1_PREFIXO")[1] )

cClient		:= Iif( ValType( RETURNSALE:ID_CUSTOMER ) <> "U",RETURNSALE:ID_CUSTOMER,"")
cClient		:= PadR(cClient,TamSX3("A1_COD")[1])

cLjCli		:= Iif( ValType( RETURNSALE:RETAIL_STORE_CUSTOMER ) <> "U",RETURNSALE:RETAIL_STORE_CUSTOMER,"")

cCodCX		:= Iif( ValType( RETURNSALE:ID_OPERATOR ) <> "U",RETURNSALE:ID_OPERATOR,"")                    

nVlrTotSyn	:= Iif( ValType( RETURNSALE:VALUE_TOTAL ) <> "U",RETURNSALE:VALUE_TOTAL,"")

cTpDev		:= Iif( ValType( RETURNSALE:TYPE_RETURN ) <> "U",RETURNSALE:TYPE_RETURN,"")                    

cTpPag		:= Iif( ValType( RETURNSALE:TYPE_PAYMENT ) <> "U",RETURNSALE:TYPE_PAYMENT,"")                    

cTienda		:= Iif( ValType( RETURNSALE:ID_BRANCH ) <> "U",RETURNSALE:ID_BRANCH,"")                    

lTemDoc		:=	!Empty(cNumVend) .AND. !Empty(cSerVend)

lContinua	:=	!lTemDoc


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAdiciona informacoes dos itens da devolucao para validacao Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If ValType(RETURNSALE:PRODUCT) == "A" 

	For nFor := 1 to Len(RETURNSALE:PRODUCT)
	
		aADD(aItDev,{	Pad(	RETURNSALE:PRODUCT[nFor]:ID_PRODUCT, TamSX3( "B1_COD")[1] )	,;
			 					RETURNSALE:PRODUCT[nFor]:QUANTITY       					   	,;
								RETURNSALE:PRODUCT[nFor]:VALUE_UNIT						})
		
	Next nFor    

Else

	aADD(aItDev,{	RETURNSALE:PRODUCT[nFor]:ID_PRODUCT		,;
					RETURNSALE:PRODUCT[nFor]:QUANTITY      	,;
					RETURNSALE:PRODUCT[nFor]:VALUE_UNIT		})
EndIf

For nFor := 1 to Len(aItDev)        

	cProd		:= aItDev[nFor][1]
	cProd		:= PadR(cProd, TamSX3("B1_COD")[1])
	
	nQtdDev		:= aItDev[nFor][2]
	nVlrUnit	:= aItDev[nFor][3]

	nVlrTotal	:= nVlrUnit * nQtdDev
	nVlrTotNcc  += nVlrTotal                 

	If AllTrim(FWModeAccess("SB1", 3)) ==  "C" 
	    cFilSB1 := FWxFilial("SB1")
	Else
		cFilSB1 := cTienda		
	EndIf		          
	
	If AllTrim(FWModeAccess("SD2", 3)) ==  "C" 
	    cFilSD2 := FWxFilial("SD2")
	Else
		cFilSD2 := cTienda		
	EndIf		          

	If AllTrim(FWModeAccess("SA1", 3)) ==  "C" 
	    cFilSA1 := FWxFilial("SA1")
	Else
		cFilSA1 := cTienda		
	EndIf		          

	If AllTrim(FWModeAccess("SE1", 3)) ==  "C" 
	    cFilSE1 := FWxFilial("SE1")
	Else
		cFilSE1 := cTienda		
	EndIf		          

	If AllTrim(FWModeAccess("SF1", 3)) ==  "C" 
	    cFilSF1 := FWxFilial("SF1")
	Else
		cFilSF1 := cTienda		
	EndIf		          

	If AllTrim(FWModeAccess("SA6", 3)) ==  "C" 
	    cFilSA6 := FWxFilial("SA6")
	Else
		cFilSA6 := cTienda		
	EndIf	
	
	//Valida se o produto existe
	dbSelectArea("SB1")
	SB1->(DbSetOrder(1)) //
	If !SB1->(DbSeek(cFilSB1+cProd))
		cMsgErro += CHR(13) + STR0043 //"-> Produto nЦo encontrado."
	EndIf
	
	//Valida as quantidades
	If nVlrTotal == 0
		cMsgErro += CHR(13) + STR0044 //"-> Quantidade ou Valor UnitАrio Zerado. Verifique!"
	EndIf
	
	//Busca os produtos da venda na SD2
	If lTemDoc
		dbSelectArea("SD2")
		SD2->( dbSetOrder(3) ) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
		If !SD2->( dbSeek( cFilSD2 + cNumVend + cSerVend + cClient + cLjCli + cProd ) )
			cMsgErro += CHR(13) + STR0045 //"-> Venda nao encontrada."
		EndIf
	EndIf

Next nFor    

ConOut("[WSSALES] - " + Time() + " " + STR0031)		//"Buscando NF..."

//Valida se o cliente existe
dbSelectArea("SA1")
SA1->(DbSetOrder(1))
If !SA1->(DbSeek(cFilSA1+cClient+cLjCli))
	cMsgErro := STR0042 //"-> Cliente nЦo encontrado."
EndIf

dbSelectArea("SE1")
SE1->(DbSetOrder(1)) //E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO
If SE1->(DbSeek(cFilSE1+cSerNota+cNumNCC))
	cMsgErro +=	CHR(13) + STR0046 + AllTrim(cNumNCC) +; //"-> Nota de CrИdito com o NЗmero : "
				STR0047 + cSerNota + STR0048 //" e Serie : " #### " jА foi gerada (SE1). Verifique a numeraГЦo enviada."
EndIf

dbSelectArea("SF1")
SF1->(DbSetOrder(1)) //F1_FILIAL + F1_DOC + F1_SERIE + F1_FORNECE + F1_LOJA + F1_TIPO
If SF1->(DbSeek(cFilSF1 + cNumNCC + cSerNota + cClient + cLjCli))
	cMsgErro += CHR(13) + STR0049 //"-> Esta documento de entrada jА foi gerado (SF1). Verifique a numeraГЦo!"
EndIf

//Valida se o caixa existe na tabela SA6
dbSelectArea("SA6")
SA6->(DbSetOrder(1))
If !SA6->(DbSeek(cFilSA6+cCodCX))
	cMsgErro := STR0053 //"-> Cajero no existe en Protheus"
EndIf

lContinua := Empty(AllTrim(cMsgErro)) //Valida no final se deve prosseguir ou nЦo com o processamento, baseado em cMsgErro

If lContinua

	nFor := 0
   //Imposto do Produto Devolucao
	For nFor := 1 to Len(RETURNSALE:PRODUCT)

		If Empty(RETURNSALE:PRODUCT[nFor]:TAX_RETURN)
			AAdd(RETURNSALE:PRODUCT[nFor]:TAX_RETURN, WSClassNew("StTxDev") )
		EndIf
				
	Next nFor      

	//Monta a String XML com base nos atributos do metodo
	cXML := LjMtXml(RETURNSALE,"RETURNSALE")

	//Monta chave especifica da NCC ( geraГЦo de SE1 )	
	//Indice 1 - E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO
	cChaveMEY := cSerNota+cNumNCC

	//Grava tabela intermediaria para posterior processamento
	ConOut("[WSSALES] - " + STR0050)		//"Gravando a NCC na tabela intermediaria..."
	LJ741Inter(cWSName,cMetodo,cXML,@cMsgErro,cChaveMEY,cTienda) 

EndIf

If Empty(AllTrim(cMsgErro))
	aRet := {cSerNota,cNumNCC,nVlrTotSyn,cClient,cLjCli,Date(),"",cFilSE1} //"Nota de Credito, OK!"	
Else
	//зддддддддддддддддддддддддддддддд©
	//ЁGera log de erro na tabela MEZ Ё                         
	//юддддддддддддддддддддддддддддддды
	ConOut("[WSSALES] - RETURNSALE - " + Time() + " " + cMsgErro)
	LJ741LgEr(.F., AllTrim(cWSName), AllTrim(cMetodo), "", cMsgErro)
	aRet := {cSerNota,cNumNCC,nVlrTotSyn,cClient,cLjCli,Date(),cMsgErro,cFilSE1}	
EndIf

RET_RSALE:NCC_TIENDA                := aRet[8]
RET_RSALE:NCC_SERIE                 := aRet[1]
RET_RSALE:NCC_NUMBER				:= aRet[2]
RET_RSALE:VALUE_TOTAL               := aRet[3]
RET_RSALE:ID_CUSTOMER               := aRet[4]
RET_RSALE:RETAIL_STORE_CUSTOMER     := aRet[5]
RET_RSALE:DT_VALID_NCC              := aRet[6]
RET_RSALE:MSG_ERROR                 := aRet[7]

RestArea(aArea)

ConOut("[WSSALES] - RETURNSALE -" + Time() + " " + STR0010 + AllTrim(cMetodo))		//"Fim da execucao do metodo"

Return .T.

//--------------------------------------------------------
/*/{Protheus.doc} SearchNCC
Consultar uma ou mais NCCs no Protheus

@param   SearchNCC	Lista de estruturas de recebimento

@return  .T.	Sempre verdadeiro.

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8

/*/
//--------------------------------------------------------
WsMethod SearchNCC WsReceive SEARCHNCC WsSend RET_SCNCC WsService WSSALES 

Local aNCCs			:= {}			// Array com as NCCs encontradas
Local cCliente		:= ""			// Cliente da NCC
Local cLojaCli		:= ""			// Loja do Cliente
Local cNumNCC		:= ""			// Numero da NCC
Local cSerNCC		:= ""			// Serie da NCC
Local cMsgErro		:= ""			// Mensagem caso ocorra erro
Local cWSName 		:= ""			// WebService
Local cMetodo  		:= ""			// Metodo executado
Local lOK			:= .T.			// Informa se o processamento esta OK
Local nFor			:= 0			// Contador do For

//зддддддддддддддддддддд©
//ЁPreenche WS e Metodo Ё
//юддддддддддддддддддддды
cWSName	:= Pad("WSSALES", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("SEARCHNCC", TamSX3( "MDY_ECMETO")[1] )

ConOut("[WSSALES] - " + Time() + " " + STR0007 + AllTrim(cMetodo))		//"Execucao do metodo "

//здддддддддддддддддддддддддддддддддддддддд©
//ЁCarrega as variaveis com as informacoes Ё
//юдддддддддддддддддддддддддддддддддддддддды
cCliente	:= Iif( ValType(SEARCHNCC:ID_CUSTOMER)== "U"			,"", SEARCHNCC:ID_CUSTOMER)
cCliente	:= PadR(cCliente,TamSX3("A1_COD")[1])

cLojaCli    := Iif( ValType(SEARCHNCC:RETAIL_STORE_CUSTOMER)== "U"	,"", SEARCHNCC:RETAIL_STORE_CUSTOMER)
cNumNCC		:= Iif( ValType(SEARCHNCC:NCC_NUMBER)== "U"			,"", SEARCHNCC:NCC_NUMBER)
cSerNCC		:= Iif( ValType(SEARCHNCC:NCC_PREFIX)== "U"			,"", SEARCHNCC:NCC_PREFIX)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁVerifica se pelo o cliente ou numero foram informados Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Empty(cCliente) .AND. Empty(cNumNCC)
	lOK := .F.
	cMsgErro := STR0028		//"Deve ser informado um cliente ou um numero de NCC para pesquisa."
Else

	//зддддддддддддддддддддд©
	//ЁBusca NCCs em aberto Ё
	//юддддддддддддддддддддды
	ConOut("[WSSALES] - " + Time() + " " + STR0029)		//"Buscando NCC."
	aNCCs := LjGtNCCs(cCliente,cLojaCli,cNumNCC,cSerNCC)
EndIf

If Empty(aNCCs)
	cMsgErro := STR0030		//"Nao foi localizada nenhuma NCC"
EndIf

//зддддддддддддддддддддддддддддд©
//ЁPreenche variavel de retorno Ё
//юддддддддддддддддддддддддддддды
For nFor := 1 To Len(aNCCs)    

	AAdd( RET_SCNCC, WSClassNew("StNCCRet") )	
	
	RET_SCNCC[nFor]:NCC_TIENDA					:= aNCCs[nFor][8]
	RET_SCNCC[nFor]:NCC_NUMBER					:= aNCCs[nFor][1]
	RET_SCNCC[nFor]:NCC_SERIE					:= aNCCs[nFor][2]
	RET_SCNCC[nFor]:VALUE_TOTAL          		:= aNCCs[nFor][3]
	RET_SCNCC[nFor]:ID_CUSTOMER          		:= aNCCs[nFor][4]
	RET_SCNCC[nFor]:RETAIL_STORE_CUSTOMER		:= aNCCs[nFor][5]
	RET_SCNCC[nFor]:DT_VALID_NCC         		:= aNCCs[nFor][6]
	RET_SCNCC[nFor]:MSG_ERROR            		:= aNCCs[nFor][7]
			
Next nFor

If !lOK .OR. !Empty(cMsgErro)
	
	ConOut("[WSSALES] - " + Time() + " " + cMsgErro )

	//зддддддддддддддддддддддддддддддд©
	//ЁGera log de erro na tabela MEZ Ё
	//юддддддддддддддддддддддддддддддды
	LJ741LgEr(.F., AllTrim(cWSName), AllTrim(cMetodo), "", cMsgErro)
EndIf

ConOut("[WSSALES] - " + Time() + " " + STR0010 + AllTrim(cMetodo))			//"Fim da execucao do metodo"

Return .T.

//--------------------------------------------------------
/*/{Protheus.doc} GetNCCs
Rotiana para buscar as NCCs

@param cCliente		Codigo do cliente vinculado a NCC.
@param cLojaCli		Codigo da loja cliente
@param cNumNCC		Numero da NCC.
@param cSerNCC		Prefixo da NCC.		

@return  aNCCItens	Array com as NCCs encontradas

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Function LjGtNCCs(cCliente,cLojaCli,cNumNCC,cSerNCC)

Local aArea			:= GetArea()		// Armazena ultima area utilizada
Local aAuxIN		:= {}				// Informa os tipos de doc de devolucao
Local aNCCItens		:= {}				// Array com os dados das NCCs
Local bValBlock		:= Nil				// Bloco para verificar a validade da NCC
Local cAuxIn  		:= ""				// Auxiliar do IN
Local cQuery  	 	:= ""				// Query para buscar as NCCs
Local cAliasSE1  	:= GetNextAlias()	// Alias da Query
Local lVldNCC	 	:= .F.				// Verifica se utiliza a validade da NCC
Local nTamTIPO	 	:= 0				// Tamanho do campo E1_TIPO

aAuxIN		:= StrToArray(AllTrim(MV_CRNEG), ",")
lVldNCC	 	:= SuperGetMV("MV_LJVLNCC",,.F.)
nTamTIPO	:= TamSx3("E1_TIPO")[1]

aEval(aAuxIN, { |x| cAuxIn += "'"+PadR(x,nTamTIPO)+"'," })
cAuxIn := Left( cAuxIn, Len(cAuxIn)-1 )

If Empty(cAuxIn)
	cAuxIn := "' '"
EndIf

//здддддддддддддддддддддддддд©
//ЁPesquisa as NCCs em abertoЁ
//юдддддддддддддддддддддддддды
DbSelectArea("SE1")
SE1->(DbSetOrder(8)) //E1_FILIAL, E1_CLIENTE, E1_LOJA, E1_STATUS, E1_VENCREA

//здддддддддддддддддддддддддддддддддддддд©
//ЁMontagem da query para buscar as NCCs Ё
//юдддддддддддддддддддддддддддддддддддддды
cQuery := "SELECT "
cQuery += " SE1.R_E_C_N_O_ RECSE1 "
cQuery += " FROM " + RetSQLName("SE1") + " SE1 "
cQuery += " WHERE "
//cQuery += " 	SE1.E1_FILIAL  = '" + FWxFilial("SE1") + "' "
//cQuery += " AND SE1.E1_CLIENTE = '"+cCliente+"'"
cQuery += " SE1.E1_CLIENTE = '"+cCliente+"'"
cQuery += " AND SE1.E1_LOJA    = '"+cLojaCli+"'"
cQuery += " AND SE1.E1_STATUS  = 'A'" //A=Em Aberto

If Len(aAuxIN) > 1
	cQuery += "   AND SE1.E1_TIPO IN ("+cAuxIn+")"	
Else
	cQuery += "   AND SE1.E1_TIPO = " + cAuxIn
EndIf

If !Empty(cNumNCC)
	cQuery += "   AND SE1.E1_NUM = " + cNumNCC
EndIf

If !Empty(cSerNCC)
	cQuery += "   AND SE1.E1_PREFIXO = '" + cSerNCC	+ "'"
EndIf
	
cQuery += "   AND SE1.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSE1,.F.,.F.)

While (cAliasSE1)->( !EoF() )
	
	dbSelectArea("SE1")
	SE1->(DbGoTo((cAliasSE1)->RECSE1))
	
	If SE1->E1_TIPO $ MV_CRNEG   
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё	Verifica se usa validade na NCC. Se usar Valida	 Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддды  
		bValBlock := IIf(lVldNCC, {||SE1->E1_VENCREA >= dDataBase}, {||.T.} ) 
		If Eval(bValBlock)			
	        
			//зддддддддддддддддддддддддддддддддддд©
			//Ё	Adiciona NCC no array de retorno  Ё
			//юддддддддддддддддддддддддддддддддддды  
		  	AAdd(aNCCItens, { SE1->E1_NUM		,;
		  			 		 SE1->E1_PREFIXO	,;
		  					 SE1->E1_SALDO		,;
		  					 SE1->E1_CLIENTE	,;
		  					 SE1->E1_LOJA		,;
		  					 SE1->E1_VENCREA 	,;
		  					 ""					,;
		  					 SE1->E1_FILIAL 	})
		EndIf

	EndIf

	(cAliasSE1)->(DbSkip())

End

(cAliasSE1)->( dbCloseArea() )

RestArea(aArea)

Return (aNCCItens)

//--------------------------------------------------------
/*/{Protheus.doc} LJGetImp
Rotina para montagem do array de impostos

@param   cTES		TES utilizada
@param   cAlias		Alias para buscar os dados

@return  aImpost	Array com os impostos

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Static Function LJGetImp(cTES,cAlias)

Local aArea		:= GetArea()			// Armazena ultima area utilizada
Local aImpost	:= {}					// Array com os impostos
Local aTES		:= {}					// Array com os dados da TES
Local nFor		:= 0					// Contador do for
Local cBaseImp	:= ""					// Base do imposto
Local cValImp  	:= ""					// Valor do imposto
Local cAliqImp 	:= ""					// Aliquota do imposto
Local cIndTx   	:= ""					// Indice do imposto
Local cSeqImp  	:= ""					// Sequencia do imposto

//зддддддддддддддддддддддддддддддддддддддддд©
//ЁBusca os dados conforme a TES do produto Ё
//юддддддддддддддддддддддддддддддддддддддддды
aTES := TesImpInf(cTES)

For nFor := 1 to Len(aTES)

	//здддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica os campos para cada imposto Ё
	//юдддддддддддддддддддддддддддддддддддддды
	cIndTx := Substr(aTES[nFor][2],10,1) 
    
	cBaseImp := cAlias + "_BASIMP" + cIndTx
	cValImp  := cAlias + "_VALIMP" + cIndTx
	cAliqImp := cAlias + "_ALQIMP" + cIndTx
	
	If !Empty( &cValImp )
                	
		//зддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Adiciona as informacoes no array de retorno Ё
		//юддддддддддддддддддддддддддддддддддддддддддддды
		cSeqImp := CValToChar(Len(aImpost)+1)
                	
        Aadd(aImpost,{	cSeqImp	   		,;	//Sequencia
						""				,;	// Cod. do tipo (Sale ou Refund)
						aTES[nFor][1]	,;	// Tipo do imposto
						""				,;	// Identificacao do imposto
						&cBaseImp		,;	// Base de calculo do imposto
						&cValImp		,;	// Valor do imposto
						&cAliqImp		})	// Aliquota do imposto
	EndIf

Next nFor

//здддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Caso nao tenha imposto, cria estrutura vazia Ё
//юдддддддддддддддддддддддддддддддддддддддддддддды
If Empty(aImpost)
	Aadd(aImpost,{"","","","",0,0,0})
EndIf

RestArea(aArea)

Return aImpost

//--------------------------------------------------------
/*/{Protheus.doc} ConsultSale
Consultar uma venda ou prИ-venda no Protheus - Resumida

@param   CONSULTSALE	Lista de estruturas de recebimento

@return  .T.	Sempre verdadeiro.

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8

/*/
//--------------------------------------------------------
WsMethod ConsultSale WsReceive CONSULTSALE WsSend RET_CNSALE WsService WSSALES

Local aArea		:= GetArea()			// Armazena ultima area utilizada
Local cCodCli	:= ""					// Cod. do cliente
Local cLojCli	:= ""					// Loja do cliente
Local cFilSale	:= ""					// Filial da venda
Local cLojSale	:= ""					// Loja da venda
Local cNumCF	:= ""					// Num. da NF
Local cSerCF	:= ""					// Serie da NF
Local cSalePos	:= ""					// Numero da venda no POS
Local cTpSale	:= ""					// Tipo da venda (Orcamento/Venda)
Local cNumSale	:= ""					// Numero da venda/orcamento
Local cSituL1	:= ""					// Situacao na SL1
Local cCondPg	:= ""					// Cond. de pagamento
Local cMsgErro	:= ""					// Mensagem caso ocorra erro
Local cWSName	:= ""					// Nome do WS
Local cMetodo	:= ""					// Nome do metodo executado
Local nCount	:= 0					// Contador do For

cWSName	:= Pad("WSSALES", TamSX3( "MDY_ECWS")[1] )
cMetodo	:= Pad("CONSULTSALE", TamSX3( "MDY_ECMETO")[1] )

ConOut("[WSSALES] - " + Time() + " " + STR0007 + AllTrim(cMetodo))		//"Execucao do metodo "

//здддддддддддддддддддддддддддддд©
//ЁTratamento na filial da venda Ё
//юдддддддддддддддддддддддддддддды
If ValType( CONSULTSALE:ID_BRANCH ) <> "U" .AND. !Empty(CONSULTSALE:ID_BRANCH)
	cFilSale := LJ755Fil(CONSULTSALE:ID_BRANCH,"SL1")
Else
	cFilSale := FWXFilial("SL1")
EndIf

//зддддддддддддддддддддддддддддддддддд©
//ЁTratamento dos atributos de entradaЁ
//юддддддддддддддддддддддддддддддддддды
cLojSale	:= Iif( ValType( CONSULTSALE:ID_RETAIL_STORE ) <> "U",CONSULTSALE:ID_RETAIL_STORE,"")
cNumCF 		:= Iif( ValType( CONSULTSALE:OFFICIAL_BILL ) <> "U",CONSULTSALE:OFFICIAL_BILL,"")
cSerCF 		:= Iif( ValType( CONSULTSALE:SERIE_OFFICIAL_BILL ) <> "U",CONSULTSALE:SERIE_OFFICIAL_BILL,"")
cSalePos 	:= Iif( ValType( CONSULTSALE:ID_SALE_POS ) <> "U",CONSULTSALE:ID_SALE_POS,"")

cCodCli 	:= Iif( ValType( CONSULTSALE:ID_CUSTOMER ) <> "U",CONSULTSALE:ID_CUSTOMER,"")
cCodCli		:= Pad(cCodCli,TamSX3("A1_COD")[1])

cLojCli 	:= Iif( ValType( CONSULTSALE:RETAIL_STORE_CUSTOMER ) <> "U",CONSULTSALE:RETAIL_STORE_CUSTOMER,"")
cTpSale 	:= Iif( ValType( CONSULTSALE:TYPE_SALE ) <> "U",CONSULTSALE:TYPE_SALE,"")

ConOut("[WSSALES] - " + Time() + " " + STR0020)		//"Montando query para buscar as vendas."

//здддддддддддддддддддддддддддддддддддд©
//ЁBusca as vendas conforme parametros Ё
//юдддддддддддддддддддддддддддддддддддды
aSales := LjGetSale(cCodCli,cLojCli,cFilSale,cLojSale,cNumCF,cSerCF,cSalePos,cTpSale,cNumSale,cSituL1,cCondPg,@cMsgErro,cWSName,cMetodo)

ConOut("[WSSALES] - " + Time() + " " + STR0022)		//"Montando estrutura de retorno"
	
//здддддддддддддддддддддддд©
//ЁPopula objeto de retornoЁ
//юдддддддддддддддддддддддды
For nCount := 1 to Len(aSales)

	LjCnSlRet(@RET_CNSALE,aSales[nCount][1])

Next nCount
	
//зддддддддддддддддддддддддддддддддддддд©
//ЁMonta estrutura de retorno do status Ё
//юддддддддддддддддддддддддддддддддддддды
RET_CNSALE:STATUS:ID_OPERATION	:= Iif(Empty(cMsgErro),1,2)
RET_CNSALE:STATUS:MESSAGE		:= cMsgErro

ConOut("[WSSALES] - " + Time() + " " + STR0010 + AllTrim(cMetodo))		//"Fim da execucao do metodo"

RestArea(aArea)

Return .T.

//--------------------------------------------------------
/*/{Protheus.doc} LjCnSlRet
Monta a struct de retorno do metodo ConsultSale

@param RET_LTSALE	Objeto de retorno do WS
@param aHdSale		Array com o Cabecalho da venda

@return  .T.	Sempre verdadeiro.

@author  Carlos.Gorgulho
@since   06/03/2014
@version P11.8
/*/
//--------------------------------------------------------
Function LjCnSlRet(RET_CNSALE,aHdSale)

Local nLast		:= 0		// Informa a ultima posicao do obj. de retorno

//здддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAdiciona posicao no array de retorno de vendasЁ
//юдддддддддддддддддддддддддддддддддддддддддддддды
AAdd( RET_CNSALE:SALES, WSClassNew("Sale") )  

nLast := Len(RET_CNSALE:SALES)

//здддддддддддддддддд©
//ЁCabecalho da vendaЁ
//юдддддддддддддддддды
RET_CNSALE:SALES[nLast]:ID_BRANCH 				:= aHdSale[HD_BBRANCH]
RET_CNSALE:SALES[nLast]:ID_CUSTOMER           	:= aHdSale[HD_CUSTOMER]
RET_CNSALE:SALES[nLast]:RETAIL_STORE_CUSTOMER 	:= aHdSale[HD_STORECUST]
RET_CNSALE:SALES[nLast]:TYPE_CUSTOMER         	:= aHdSale[HD_TPCUST]
RET_CNSALE:SALES[nLast]:ID_RETAIL_STORE       	:= aHdSale[HD_RETSTORE]
RET_CNSALE:SALES[nLast]:TOTAL_VALUE           	:= aHdSale[HD_TOTVAL]
RET_CNSALE:SALES[nLast]:DATE_VALID            	:= aHdSale[HD_DTVALID]
RET_CNSALE:SALES[nLast]:DT_SALE	            	:= aHdSale[HD_DTSALE]
RET_CNSALE:SALES[nLast]:ID_SALE_POS           	:= aHdSale[HD_SALEPOS]
                    
Return


//--------------------------------------------------------
/*/{Protheus.doc} LjBuscaSale
Valida se a venda ja existe

@param aHdSale		Array com o Cabecalho da venda

@author  Carlos.Gorgulho
@since   27/02/2015
@version P11.8
/*/
//--------------------------------------------------------

Function LjBuscaSale(aHdSale)

Local aArea		:= GetArea()			// Armazena ultima area utilizada
Local aRet		:= {}					// Array de retorno com as vendas
Local cQuery	:= ""					// Query para buscar a venda
Local cAlias	:= GetNextAlias()		// Alias da query
Local lAchou	:= .F.					// Informa se achou a venda   
Local cCodCli   := ""
Local cLojCli   := ""
Local cSerCF	:= ""
Local cNumCF   	:= ""
Local cTpSale   := ""  
Local cSalePos	:= ""

Default aHdSale	:= {}					// Array com os dados do cabecalho da venda

cCodCli	 := AllTrim(aHdSale[1])
cLojCli	 := AllTrim(aHdSale[2])
cSerCF	 := AllTrim(aHdSale[11])
cNumCF	 := AllTrim(aHdSale[10])
cTpSale	 := AllTrim(aHdSale[9])
cSalePos := AllTrim(aHdSale[8])
cTienda	 := AllTrim(aHdSale[13])  	              
              
//зддддддддддддддддддддддддддддддддд©
//ЁMonta query para buscar as vendasЁ
//юддддддддддддддддддддддддддддддддды
cQuery := "SELECT "
cQuery += "		SL1.R_E_C_N_O_ AS RECSL1 "
cQuery += "	FROM " + RetSQLName("SL1") + " SL1 "
cQuery += "	WHERE "
cQuery += "			SL1.L1_FILIAL = '" + cTienda + "' "  
cQuery += "  	AND SL1.D_E_L_E_T_ = ' ' "

//Filtra pelo cliente
If !Empty(cCodCli)
	cQuery += "		AND SL1.L1_CLIENTE = '" + cCodCli + "' "

	If !Empty(cLojCli)
		cQuery += "		AND SL1.L1_LOJA    = '" + cLojCli + "' "
	EndIf

EndIf

//Filtra pelo doc. fiscal
If !Empty(cNumCF)
	cQuery += "		AND SL1.L1_DOC    = '" + cNumCF + "' "
EndIf

//Filtra pela serie do doc. fiscal
If !Empty(cSerCF)
	cQuery += "		AND SL1.L1_SERIE    = '" + cSerCF + "' "
EndIf

//Filtra pelo num. da venda no POS
If !Empty(cSalePos) //.AND. cTpSale == "2"
	cQuery += "		AND SL1.L1_ORCPOS  = '" + cSalePos + "' "
EndIf

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.F.)

lAchou := (cAlias)->( !EOF() ) 

Return(lAchou)