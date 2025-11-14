#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STWPAYCARD.CH"

static lIsPaf := STBIsPAF()

//--------------------------------------------------------------------
/*/{Protheus.doc} STWTypeTran
Verifica em qual qual o tipo de transação deve ser executada

@param
@author  Varejo
@version P11.8
@since   	20/02/2013
@return  	lRet - Se executou corretamente
@obs
@sample
/*/
//--------------------------------------------------------------------
Function STWTypeTran(oMdlMst, oTEF20, cTypeCard, nParc, lContTef)

Local oDados 		:= Nil		//Dados para a transacao
Local oRetTran		:= Nil		//Retorno da transacao
Local lRet 			:= .F.		//Retorno da funcao
Local cCupom		:= "" 		//Armazena o numero do cupom
Local lUltTran		:= IIF(ValType(oMdlMst) == 'O', STBCalcSald("2", oMdlMst:GetValue("L4_VALOR")), .T.) 	//'E ultima tansacao?
Local oTotal		:= STFGetTot()																			//Objeto total
Local nTotal		:= oTotal:GetValue("L1_VLRTOT")															//Valor total da venda
Local nValor		:= IIF(ValType(oMdlMst) == 'O', oMdlMst:GetValue("L4_VALOR"), nTotal)+STBGetInsArr()	//Valor da transacao
Local dData			:= IIF(ValType(oMdlMst) == 'O', oMdlMst:GetValue("L4_DATA"), dDataBase) 				//DataBase
Local lTefManu		:= SuperGetMv('MV_TEFMANU',,.F.) //Se utiliza POS no lugar do TEF quando ocorrer algum problema
Local lMobile			:= STFGetCFg("lMobile", .F.) //Verifica se esta no PDV Mobile


Default oMdlMst 	:= Nil
Default oTEF20		:= Nil
Default cTypeCard	:= ""
Default nParc		:= 1
Default lContTef	:= .F.

LjGrvLog( "L1_NUM: "+STDGPBasket('SL1','L1_NUM'), "Inicio STWTypeTran. Chamada por: " + ProcName(1) )

lMobile := ValType(lMobile) == "L" .AND. lMobile

//Parcela tem que ser 1 - mesmo se for a vista
If nParc < 1
	nParc := 1
EndIf

If nValor > 0

	If !lContTef .AND. ((STWChkTef("CC") .AND. cTypeCard == "CC") .OR. (STWChkTef("CD") .AND. cTypeCard == "CD"))
	
		If !Empty(cCupom := STBRetCup())
	
			nParc := IIF(ValType(oMdlMst) == 'O', oMdlMst:GetValue("L4_PARC"), nParc)
	
			Do Case
	
				// Cartao de Credito (A vista e Parcelado)
				Case cTypeCard == "CC"
					oDados 	:= LJCDadosTransacaoCredito():New(nValor, Val(cCupom), Date(), Time(), "CC", "", "", .F., Nil, lUltTran)   
					oDados:nParcela := nParc     
					oRetTran 	:= oTEF20:Cartao():Credito(oDados)
	
				// Cartao de debito (A vista, Parcelado, Pre-datado)
				Case cTypeCard == "CD"
					oDados 	:= LJCDadosTransacaoDebito():New(nValor, Val(cCupom), Date(), Time(), "CD", "", "", .F., 1, lUltTran)
					oRetTran 	:= oTEF20:Cartao():Debito(oDados)
	
			EndCase
	
			If oRetTran:oRetorno:nParcs < 1
				oRetTran:oRetorno:nParcs := nParc
			EndIf
				
			If (lRet := STBRetTef(oRetTran, oTEF20))
				nParc := oRetTran:oRetorno:nParcs
				
				//Parcela tem que ser 1 - mesmo se for a vista
				If nParc < 1
					nParc := 1
				EndIf
				STISetCard(.T.)
				STISetTef(oTEF20)
				If lMobile .AND.  !Empty(oRetTran:oRetorno:cFormaPgto)
					cTypeCard := oRetTran:oRetorno:cFormaPgto
				EndIf

				STIAddPay(cTypeCard, oMdlMst, nParc, .T., /*cCodVp*/, nValor)
				STIInsArrTax(cTypeCard)
			Else
				LjGrvLog( "L1_NUM: "+STDGPBasket('SL1','L1_NUM'), "TEF Retornou .F. | Operação não realizada." )
			EndIf
			
			If !lRet .AND. lTefManu 
				If MsgNoYes(STR0007,STR0008) //"Não foi possivel efetuar a transação com TEF, deseja continuar manualmente?" # "Atenção" 
					STISetContTef(.T.)
					LjGrvLog( "L1_NUM: "+STDGPBasket('SL1','L1_NUM'), "TEF MANUAL - SIM." )
				Else
					STISetContTef(.F.)
					LjGrvLog( "L1_NUM: "+STDGPBasket('SL1','L1_NUM'), "TEF MANUAL - NÃO." )
				EndIf				
			Else
				STISetContTef(.F.)				
			EndIf
	
		Else
	
			STFMessage("STWPayCard","STOP",STR0001) //"Falha para obter o número do cupom fiscal!"
			STFShowMessage("STWPayCard")
	
		EndIf
	
	Else
		STIAddPay(cTypeCard, oMdlMst, IIF(ValType(oMdlMst) == 'O', oMdlMst:GetValue("L4_PARC"),nParc))
		
		If !STBIsImpOrc()
			STISetContTef(.F.)
		EndIf
		
		lRet := .T.
	EndIf

Else

	STFMessage("STWPayCard","STOP", STR0002 + AllTrim(Str(nValor,10,2))) //"Valor inválido."
	STFShowMessage("STWPayCard")
	LjGrvLog( "L1_NUM: "+STDGPBasket('SL1','L1_NUM'), "Valor inválido." )
EndIf

If lRet .And. STBCalcSald("1") == 0
	LjGrvLog( "L1_NUM: "+STDGPBasket('SL1','L1_NUM'), "Chama Finalização da venda após TEF" )
	STIConfPay()
EndIf

LjGrvLog( "L1_NUM: "+STDGPBasket('SL1','L1_NUM'), "Retorno: " + IIF(lRet,".T.",".F.") )

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} STWPrintComp
Imprissao do comprovante TEF

@param   	oTEF20 - Objeto do TEF
@author  Varejo
@version P11.8
@since   	21/02/2013
@return  	lRet - Retorna se imprimiu corretamente
@obs
@sample
/*/
//--------------------------------------------------------------------
Function STWPrintComp(oTEF20)

Local lRelGer	:= .F.
Local cContGer	:= ""
Local cContCDC	:= ""
Local cContONF	:= ""
Local aDados	:= {}
Local aRet		:= {}
Local lMobile 		:= STFGetCfg("lMobile", .F.)		//Smart Client Mobile
Local cTransac := "" //Dados da transacao TEF
Local oMdlGrd		:= {}		//Model do grid de pagamentos
Local nX := 0 //Contador do Model
Local oMdl 		:= NIL // model ativo
Local aPagTEF		:= {} //Array de Pagamentos TEF
Local nPos			:= 0
Local lConfPend 		:= !SuperGetMV("MV_LJHMTEF", ,.F.)
Local lRet				:= .T.    						//retorna se imprimiu comprovante

Default oTEF20 := Nil

If ValType(lMobile) <> "L"
	lMobile := .F.
EndIf

ParamType 0 Var     oTEF20        As Object	Default Nil

If ValType(oTEF20) == 'O'

	If oTEF20:Cupom():Imprimir(Nil)
		/*
			Se a impressao for OK, confirma a transacao
		*/
		oTEF20:Confirmar(@lRelGer)

			// Retorna o Contador Geral de Operação Não Fiscal	
		If  lIsPAF
			aDados 	:= {"36", Space(6)}   

			aRet := STFFireEvent(ProcName(0), "STPrinterStatus", aDados)
						
			If Len(aRet) == 0 .OR. aRet[1] <> 0 .OR. Len(aDados) < 1     
				STFMessage("STWPrintComp","STOP",STR0003) //"Falha na obtenção do Contador de Operação Nao Fiscal"
				STFShowMessage("STWPrintComp")    
			Else
				cContONF := aDados[2]
			EndIf
					
			// Retorna o Contador de Comprovante de Credito ou Debito		
			aDados 	:= {"38", Space(6)}   

			aRet := STFFireEvent(ProcName(0), "STPrinterStatus", aDados)
						
			If Len(aRet) == 0 .OR. aRet[1] <> 0 .OR. Len(aDados) < 1     
				STFMessage("STWPrintComp","STOP",STR0004) //"Falha na obtenção do Contador de CDC"
				STFShowMessage("STWPrintComp")    
			Else
				cContCDC := aDados[2]
			EndIf
		
			If lRelGer 
			    // Retorna o Contador Geral de Relatório Gerencial	
				aDados 	:= {"38", Space(6)}   
	
				aRet := STFFireEvent(ProcName(0), "STPrinterStatus", aDados)
							
				If Len(aRet) == 0 .OR. aRet[1] <> 0 .OR. Len(aDados) < 1     
					STFMessage("STWPrintComp","STOP",STR0005) //"Falha na obtenção do Contador de Relatorio Gerencial"
					STFShowMessage("STWPrintComp")    
				Else
					cContGer := aDados[2]
				EndIf
			EndIf
			

			STDSPBasket("SL1", "L1_CONTONF", cContONF  )
			STDSPBasket("SL1", "L1_CONTCDC",  cContCDC )
			STDSPBasket("SL1", "L1_CONTRG",  cContGer)
		EndIf
	Else
		/*
			Se falho a impressao, cancela a transacao
		*/
		
		If !lMobile .OR. (lMobile .and. !lConfPend) 
			oTEF20:Desfazer()
			STFMessage("TEF", "POPUP", STR0006)//"Transação não foi efetuada. Favor reter o cupom."
			STFShowMessage( "TEF")
			lRet := .F.
		Else
		
		
			oMdl 		:= STISetMdlPay() //Retorna o model de pagamentos
		
			oMdlGrd := oMdl:GetModel("APAYMENTS")	
			
			//Busca as transações TEF para reimprimir

			For nX := 1 To oMdlGrd:Length()
			
				oMdlGrd:GoLine(nX)
				
				If AllTrim(STDGPBasket("SL4", "L4_FORMA", nX)) == "CC" .or. AllTrim(STDGPBasket("SL4", "L4_FORMA", nX)) == "CD"
								
					nPos := aScan(aPagTEF, { |a| a[1] = STDGPBasket("SL4", "L4_NSUTEF", nX)})
					
					If nPos = 0
						aAdd(aPagTEF, { STDGPBasket("SL4", "L4_NSUTEF", nX) ,;
									      STDGPBasket("SL4", "L4_AUTORIZ"	,  nX),;
									      STDGPBasket("SL4", "L4_DOCTEF"	,  nX),;
										  STDGPBasket("SL4", "L4_VALOR"	,  nX)	})
					Else// nPos > 0
						aPagTEF[nPos, 04] +=  STDGPBasket("SL4", "L4_VALOR"	,  nX)
					EndIf
				EndIf
				
			Next nX	
			
			For nX := 1 to Len(aPagTEF)
					cTransac += CRLF + STR0009 + aPagTEF[nX, 01] +; // "NSU "
										  STR0010 + aPagTEF[nX, 02]  +; //" Autorização: "
										  STR0011+ aPagTEF[nX, 03] +; //"NSU Host/Compr: " 
										  STR0012 + Transform( aPagTEF[nX, 04] ,PesqPict("SL1","L1_VLRTOT")) //" Valor: "
			
			Next nX		

			oTEF20:Confirmar()
			STFMessage("TEF", "POPUP", STR0013 + cTransac)//"Transação foi confirmada. Favor reimprimir os comprovantes da(s) transação(ões): "
			STFShowMessage("TEF")
		
		EndIf
	EndIf
EndIf

/*
	Seta a variavel lCard e lCheque para .F., além de zerar o ID dos cartões TEF
*/
STISetCard()
STBSetCheck()
If FindFunction("STBSetIDTF")
	STBSetIDTF()
EndIf
	
Return lRet
