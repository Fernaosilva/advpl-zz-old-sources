#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STPOS.CH"           
#INCLUDE "STBSUPPLYBLEEDING.CH"
#INCLUDE "MSOBJECT.CH"
#INCLUDE "AUTODEF.CH"  
//-------------------------------------------------------------------
/*/{Protheus.doc} STBCrSupMov
Gera o movimentos de recebimentos(SE5) Conforme os Parametros recebidos	

@param   aValues
					01 - TYPEOPERATION        			// 01 - Tipo da rotina: (1) Sangria / Entrada de troco (2) 
					02 - CASHIER_ORIGIN        			// 02 - Codigo do caixa de origem
					03 - CASHIER_DESTINY	        		// 03 - Codigo do caixa de destino
					04 - VALUE_MONEY						// 04 - Valor em dinheiro
					05 - VALUE_CHECK       				// 05 - Valor em cheque
					06 - VALUE_CREDITCARD      			// 06 - Valor em cartao de credito
					07 - VALUE_DEBITCARD					// 07 - Valor em cartao de debito
					08 - VALUE_FINANCED    				// 08 - Valor em financiado
					09 - VALUE_COVENANT        			// 09 - Valor em convenio
					10 - VALUE_COUPONS						// 10 - Valor em vales
					11 - VALUE_OTHERS        			// 11 - Valor em outros					
@param   cCoin 		Moeda corrente
	
@author  Varejo
@version P11.8
@since   23/07/2012
@return  lRet 	Retorna se realizou o suplimento de caixa
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBCrSupMov( aValues , nCoin , lOnlyBleeding )

Local aNumerarios 		:= {}				// Numerarios
Local nX				:= 0 				// Contador
Local nTotal 			:= 0				// Total dos Numerarios
Local cNumCup			:= ""				// Numero do cupom
Local cSimb 			:= ""				// Simbolo
Local lRet				:= .F.				// Retorno da funcao
Local cFormSup			:= "" 				// forma de pagamento do suprimento/sangria
Local nI     			:= 0   				// Contador
Local aFormas 			:= {} 				// Array das formas  
Local nPos				:= 0  				// Posicao da forma
Local aRet				:= {}  				// Retorno de stategy
Local aDados			:= {} 				// Numero do cupom
Local cSerie			:= SuperGetMv("MV_LJSERE5", .F., "SE5") //Serie da Sangria/Suprimento
Local oBPgtos 			:= STBWCPayment():STBWCPayment() 	//Obj de Pagamentos
Local oPgtos 			:= oBPgtos:oPayX5:GetAllData() 		//Obj de Pagamentos
Local oMdlPgtos  		:= oPgtos:GetModel("GridStr") 		//Pega Model dos Pagamentos
Local lEmitNfce			:= Iif(FindFunction("LjEmitNFCe"), LjEmitNFCe(), .F.) // Sinaliza se utiliza NFC-e
Local aNotas			:= {} 				//Array de Notas
    
Default aValues			:= 	{}					// Array de valores para operacao	    
Default nCoin			:= STBGetCurrency()		// Moeda corrente
Default lOnlyBleeding	:= .F.					//Realiza apenas a sangria na impressora

ParamType 0 Var   aValues 		As Array		Default 	{}
ParamType 1 Var 	nCoin 		    As Numeric		Default 	STBGetCurrency()	 
     
// Soma os valores recebidos  
nTotal :=	(	aValues[VALUE_MONEY] 				+ ;
				aValues[VALUE_CHECK] 				+ ;
				aValues[VALUE_CREDITCARD] 		+ ;
				aValues[VALUE_DEBITCARD] 		+ ;
				aValues[VALUE_FINANCED] 		 	+ ;
				aValues[VALUE_COVENANT] 			+ ;
				aValues[VALUE_COUPONS] 			+ ;
				aValues[VALUE_OTHERS] 			)   

									
If nTotal > 0

	cSimb 	:= GetMV("MV_SIMB"+LTrim(Str(nCoin)))
		
	If  aValues[TYPEOPERATION] == 2  //suprimento
	
		aFormas := { {cSimb, "DINHEIRO"},;
		             {"CC", "CARTAO CREDITO"},;
		             {"CD", "CARTAO DEBITO"},;
		             {"FI", "FINANCIADO"},;
		             {"CO", "CONVENIO"},;
		             {"VA", "VALES"},;
		             {"OU", "OUTROS"} }


		//Carrega as formas de pagamento
	 	For nI := 1 To oMdlPgtos:Length()
	
			oMdlPgtos:GoLine(nI)

	        If ( nPos := aScan(aFormas, { |f| AllTrim(oMdlPgtos:GetValue("X5_TYPE")) == f[1]  } ) ) > 0
	        	aFormas[nPos,2] := oMdlPgtos:GetValue("X5_DESC")
	        EndIf
	   
		Next
		
		// Limpa OBJ
		oMdlPgtos 		:= FreeObj(oMdlPgtos)
		oPgtos	  		:= FreeObj(oPgtos)   
		oBPgtos	  	:= FreeObj(oBPgtos) 
		
		
	
		If aValues[VALUE_MONEY]  > 0  
			cFormSup	:= aFormas[VALUE_MONEY,2]  + "|" + STRZERO(aValues[VALUE_MONEY] , 10,2)+"|" //DINHEIRO
		EndIf
		If aValues[VALUE_CHECK]  > 0			     
			cFormSup = cFormSup + aFormas[VALUE_CHECK, 2] + "|" + STRZERO( aValues[VALUE_CHECK], 10,2)+"|" //CHEQUE
		EndIf	
		If aValues[VALUE_CREDITCARD] > 0			     
			cFormSup = cFormSup + aFormas[VALUE_CREDITCARD, 2] + "|" + STRZERO(aValues[VALUE_CREDITCARD], 10,2)+"|" //CARTAO CREDITO
		EndIf	
		If aValues[VALUE_DEBITCARD] > 0			     
			cFormSup = cFormSup + aFormas[VALUE_DEBITCARD, 2] + "|" + STRZERO(aValues[VALUE_DEBITCARD], 10,2)+"|" //CARTAO DEBITO
	 	EndIf	
		If aValues[VALUE_FINANCED] > 0			     
			cFormSup = cFormSup + aFormas[VALUE_FINANCED, 2] + "|" + STRZERO(aValues[VALUE_FINANCED], 10,2)+"|" //FINANCIADO
		EndIf	
		If aValues[VALUE_COVENANT] > 0			     
			cFormSup = cFormSup + aFormas[VALUE_COVENANT, 2] + "|" + STRZERO(aValues[VALUE_COVENANT], 10,2)+"|" //CONVENIO
		EndIf
		If aValues[VALUE_COUPONS] > 0			     
			cFormSup = cFormSup +aFormas[VALUE_COUPONS,2] + "|" + STRZERO(aValues[VALUE_COUPONS], 10,2)+"|" //VALES
		EndIf
		If aValues[VALUE_OTHERS] > 0			     
			cFormSup = cFormSup + aFormas[VALUE_OTHERS,2] + "|" + STRZERO(aValues[VALUE_OTHERS], 10,2)+"|" //OUTROS
		EndIf
		

	EndIf	
	
	If 	lEmitNfce
		lRet := STBImpSupNFCE(aValues[TYPEOPERATION],ntotal)
		If lRet .AND. Empty(cNumCup)
			LjxDNota( cSerie, 3, .F., 1, @aNotas )

			If Len(aNotas) > 0 .AND. Len(aNotas[1]) > 1
				cNumCup := cDoc := aNotas[1][2]
			EndIf
			
			lRet := !Empty(cNumCup)
	
		EndIf
	Else
		cSerie := "" //Serie é padrão (cadastro de estações)
	EndIf
		
	If !STFGetCfg("lUsesNotFiscal")	.AND. !lEmitNfce				
		
		aRet :=   STFFireEvent(ProcName(0), ;
							"STSupply", ;
							{ IIF( aValues[TYPEOPERATION] == 1 , 3 ,aValues[TYPEOPERATION] ) , StrZero(nTotal,14,2) , "" , "" ,;
							  NIL, cFormSup  } 	)  // Suprimento //Sangria

		If ValType(aRet[1]) == "U" .OR. aRet[1] == 0
		    
		   cNumCup := space(STBLenReceipt())						//Numero do Cupom
		   
		   aDados := {cNumCup, Nil} 
			aRet 	:= 	STFFireEvent(	ProcName(0)						,;		// Nome do processo
										"STGetReceipt"					,;		// Nome do evento
										aDados )
			
			If Len(aRet) == 0 .OR. aRet[1] <> 0 .OR. Len(aDados) == 0      
			   	STFShowMessage( STR0001, "STGetReceipt" ) //"Falha na obtenção do cupom"
			Else
				cNumCup 	:= aDados[1]
			EndIf	
			
			lRet := .T.	
			
		Else
		
			lRet := .F.	
			STFMessage("STSupply","STOP",STR0002) //"Atencao, Nao foi possivel registrar Sangria/Troco no ECF. Operacao nao efetuada."
			STFShowMessage("STSupply")
				
		EndIf 
	
	EndIf
	
	
	// Monta o array de numerarios
	aNumerarios := {	{cSimb,aValues[VALUE_MONEY] 			},;
						{"CH",aValues[VALUE_CHECK]			},;
						{"CC",aValues[VALUE_CREDITCARD]		},;
						{"CD",aValues[VALUE_DEBITCARD]		},;
						{"FI",aValues[VALUE_FINANCED]		},;
						{"CO",aValues[VALUE_COVENANT]		},;
						{"VA",aValues[VALUE_COUPONS]		},;
						{"OU",aValues[VALUE_OTHERS]			}}						
					
	If lRet .And. !lOnlyBleeding
		//Gravacao da SE5
		For nX := 1 to If(aValues[TYPEOPERATION]==1, Len(aNumerarios) ,1 )
				
				If aNumerarios[nX, 02] > 0 //Valida para não gravar SE5 vazio
					STDRecSup(	aValues[CASHIER_ORIGIN]	, "P"		, aNumerarios[nX],cNumCup	, ;
								nCoin		, aValues[TYPEOPERATION]	, cSerie	    )
								 	
					STDRecSup(	aValues[CASHIER_DESTINY]	, "R"		, aNumerarios[nX],  cNumCup	,;
								nCoin		, aValues[TYPEOPERATION]	, cSerie		)       	
					// Chama função que faz a subtração dos valores da Sangria na tabela MGX
					If AliasIndic("MGX")
						STDGrvBleedingMGX(aNumerarios[nX]) 
					EndIf
				EndIf
			
		Next nX
		
	EndIf
	
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STBSuppIni
Faz configuracao Inicial do array de valores

@param  	nTypeOpe  Tipo de operacao 1=Sangria | 2= Suprimento/Troco
@param   aValues
					01 - TYPEOPERATION        			// 01 - Tipo da rotina: (1) Sangria / Entrada de troco (2) 
					02 - CASHIER_ORIGIN        			// 02 - Codigo do caixa de origem
					03 - CASHIER_DESTINY	        		// 03 - Codigo do caixa de destino
					04 - VALUE_MONEY						// 04 - Valor em dinheiro
					05 - VALUE_CHECK       				// 05 - Valor em cheque
					06 - VALUE_CREDITCARD      			// 06 - Valor em cartao de credito
					07 - VALUE_DEBITCARD					// 07 - Valor em cartao de debito
					08 - VALUE_FINANCED    				// 08 - Valor em financiado
					09 - VALUE_COVENANT        			// 09 - Valor em convenio
					10 - VALUE_COUPONS						// 10 - Valor em vales
					11 - VALUE_OTHERS        			// 11 - Valor em outros
					 
@author  Varejo
@version P11.8
@since   23/07/2012
@return  aValues	Retorna com valores padrao
					01 - TYPEOPERATION        			// 01 - Tipo da rotina: (1) Sangria / Entrada de troco (2) 
					02 - CASHIER_ORIGIN        			// 02 - Codigo do caixa de origem
					03 - CASHIER_DESTINY	        		// 03 - Codigo do caixa de destino
					04 - VALUE_MONEY						// 04 - Valor em dinheiro
					05 - VALUE_CHECK       				// 05 - Valor em cheque
					06 - VALUE_CREDITCARD      			// 06 - Valor em cartao de credito
					07 - VALUE_DEBITCARD					// 07 - Valor em cartao de debito
					08 - VALUE_FINANCED    				// 08 - Valor em financiado
					09 - VALUE_COVENANT        			// 09 - Valor em convenio
					10 - VALUE_COUPONS						// 10 - Valor em vales
					11 - VALUE_OTHERS        			// 11 - Valor em outros

@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBSuppIni( nTypeOpe , aValues)
Local nTamSA6		:= 0	

Default nTypeOpe := 0				// Tipo de operacao 1=Sangria | 2= Suprimento/Troco
Default aValues 	:= Array(11)		// Array de valores para operacao

ParamType 0 Var 	nTypeOpe 		As Numeric		Default 	0
ParamType 1 Var   aValues 		As Array		Default 	Array(12)

// Se o array nao estiver completo Zera
If ( Len(aValues) < 11 )
	aValues := Array(11)
EndIf

//Guarda o Tipo de operacao 
If Empty(aValues[TYPEOPERATION])
	aValues[TYPEOPERATION] := nTypeOpe
EndIf 

//Carrega Origem e destino padrao caso nao tenha recebido
If Empty(aValues[CASHIER_ORIGIN]) .OR. Empty(aValues[CASHIER_DESTINY])
	If nTypeOpe = 2
		//Se Suplimento/Troco o caixa destino sempre eh o operador atual
		aValues[CASHIER_DESTINY] 	:= xNumCaixa()
		//Se caixa origem for igual ao caixa destino, então houve manipulação do array
		If (aValues[CASHIER_ORIGIN] = aValues[CASHIER_DESTINY]) .OR. Empty(aValues[CASHIER_ORIGIN])
			nTamSA6 :=  At("/", "MV_CXLOJA") -1 
			If nTamSA6 <= 0
				nTamSA6 := SA6->(TamSx3("A6_COD"))[1]
			EndIf
			aValues[CASHIER_ORIGIN] 		:= Substr(GetMv("MV_CXLOJA"),1,nTamSA6)
		EndIf

	Else
		// Se sangria o caixa origem sempre eh o operador atual
		aValues[CASHIER_ORIGIN] 		:= xNumCaixa()
		If  (aValues[CASHIER_DESTINY]  = aValues[CASHIER_ORIGIN]) .OR. Empty(aValues[CASHIER_DESTINY])
			nTamSA6 :=  At("/", "MV_CXLOJA") -1 
			If nTamSA6 <= 0
				nTamSA6 := SA6->(TamSx3("A6_COD"))[1]
			EndIf
			aValues[CASHIER_DESTINY] 	:= Substr(GetMv("MV_CXLOJA"),1,nTamSA6)
		EndIf
	EndIf
EndIf

//Zera os valores do array que estao vazios 
If Empty(aValues[VALUE_MONEY])
	aValues[VALUE_MONEY] := 0
EndIf 

If Empty(aValues[VALUE_CHECK])
	aValues[VALUE_CHECK] := 0
EndIf 

If Empty(aValues[VALUE_CREDITCARD])
	aValues[VALUE_CREDITCARD] := 0
EndIf 

If Empty(aValues[VALUE_DEBITCARD])
	aValues[VALUE_DEBITCARD] := 0
EndIf 

If Empty(aValues[VALUE_FINANCED])
	aValues[VALUE_FINANCED] := 0
EndIf 

If Empty(aValues[VALUE_COVENANT])
	aValues[VALUE_COVENANT] := 0
EndIf 

If Empty(aValues[VALUE_COUPONS])
	aValues[VALUE_COUPONS] := 0
EndIf 

If Empty(aValues[VALUE_OTHERS])
	aValues[VALUE_OTHERS] := 0
EndIf 

Return aValues

//-------------------------------------------------------------------
/*/{Protheus.doc} STBImpSupNFCE
Chamada principal para a tela do POS

@param
@author  Varejo
@version P11.8
@since   29/10/2014
@return
@obs
@sample
/*/
//-------------------------------------------------------------------
Static Function STBImpSupNFCE(nOperacao, nTotal)
Local lRet		:= .T.		// Retorno da função
Local cTexto	:= ""		// Texto que será impresso
Local cTotal	:= ""		// Total recebido
Local aID		:= LjInfoCxAt(1,.F.,.T.)	//[1]-CAIXA [2]-ESTACAO [3]-SERIE [4]-PDV
Local cNumMov	:= AllTrim(STDNumMov()) //Numero do movimento 
Local lGuil	:= SuperGetMV("MV_FTTEFGU",, .T.)	// Ativa guilhotina

Default nOperacao	:= 0
Default	nTotal		:= 0

cTotal := AllTrim(Str(nTotal))
If AT(".",cTotal)  == 0
	cTotal += ".00"
ElseIf Len(SubsTr(cTotal, AT(".",cTotal)+1)) == 1
	cTotal += "0"
EndIf     
cTotal := StrTran(cTotal,".", ",")

cTexto +=  SM0->M0_NOMECOM + CHR(10)+CHR(13) + CHR(10)+CHR(13)


If nOperacao == 1 //"SANGRIA"
	cTexto +=  TAG_CENTER_INI+TAG_NEGRITO_INI+STR0020 + " " + STR0044+TAG_NEGRITO_FIM+TAG_CENTER_FIM + CHR(10)+CHR(13) //"SANGRIA DE CAIXA"
ElseIf nOperacao == 2 //"TROCO"
	cTexto += STR0037 + " " + STR0044 + CHR(10)+CHR(13) //"SUPRIMENTO DE CAIXA"
EndIf
cTexto += "- - - - - - - - - - - - - - - - - - - - - -" + CHR(10)+CHR(13)

cTexto += STR0045	+ cTotal 		+ CHR(10)+CHR(13)					//"VALOR        : R$ "
cTexto += STR0046	+ DtoC(Date()) + " - " + Time()	+ CHR(10)+CHR(13)	//"DATA         : "
cTexto += STR0047 	+ aID[1][1]		+ CHR(10)+CHR(13)					//"CAIXA        : "
cTexto += STR0041	+ "      : "	+ aID[2][1] 	+ CHR(10)+CHR(13)	//"ESTACAO"
cTexto += STR0048	+ aID[4][1] 	+ CHR(10)+CHR(13)					//"PDV          : "
cTexto += STR0042 + "     : "	+ cNumMov 		+ CHR(10)+CHR(13)		//"NUM.MOV."
cTexto += "- - - - - - - - - - - - - - - - - - - - - -" + CHR(10)+CHR(13)
cTexto += STR0035 + " ________________________________" + Replic(CHR(10)+CHR(13),2) //"Ass. Caixa   :"
cTexto += STR0036 + " ________________________________" + Replic(CHR(10)+CHR(13),6) //"Ass. Superior:"

lRet := (STWPrintTextNotFiscal(cTexto) == 0)

If lGuil 
	cTexto := TAG_GUIL_INI+TAG_GUIL_FIM
	STWPrintTextNotFiscal(cTexto)
EndIf

Return lRet

