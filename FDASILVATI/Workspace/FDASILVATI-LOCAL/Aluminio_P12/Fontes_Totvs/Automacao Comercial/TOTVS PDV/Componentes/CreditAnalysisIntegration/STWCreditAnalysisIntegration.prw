#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} STWAvalCRDIntegration

Rotina de integracao do POS com o SIGACRD. Chama a CRDxVenda, que avalia o credito e realiza a transacao de venda.
@param 
@author  Varejo
@version P11.8
@since   03/09/2012
@return	lRet - .T. se o credito foi aprovado / .F. se o credito foi reprovado
@obs     
@sample
*/
//-------------------------------------------------------------------
Function STWAvalCRDIntegration(aParcelas,aRecCrd)

Local aArea			:= GetArea()
Local aDadosCrd 		:= {}		// TODO comentar variaveis
Local aParcVda		:= {}
Local aParcCRD		:= {}
Local aProdCrd		:= {}
Local aRetCrd			:= {}
Local cOrcam			:= "" // TO DO: Pegar o valor da cesta
Local cCliente		:= "" // TO DO: Pegar o valor da cesta
Local cLojaCli		:= "" // TO DO: Pegar o valor da cesta
Local cItemCond		:= "" // TO DO: Pegar o valor da cesta
Local cVendLoja		:= "" // TO DO: Pegar o valor da cesta
Local nVlrAcreTot	:= 0
Local nTotAcres 		:= 0
Local nMoedaParc		:= 0
Local nI				:= 0
Local lCpoAcres		:= .F.							// Verifica campo do SE4
Local lCheque			:= .F.
Local lVerEmpres 	:= Lj950Acres(SM0->M0_CGC)
Local lRet			:= .T.
Local cRespForcada	:= ""

Default aParcelas   	:= {}
Default aRecCrd   	 	:= {}

ParamType 0 Var   	aFields 	As Array	Default 	{}
ParamType 1 Var   	aFields 	As Array	Default 	{}

//Verifica se o cliente utiliza o conceito de acrescimo agregado		    
If (lVerEmpres .OR. (SuperGetMV("MV_LJICMJR",,.F.))) .AND. Fieldpos("E4_AGRACRS") > 0  
	DbSelectArea("SE4") 
	DbSetOrder(1) //TODO:  nao pode fazer consulta a base no fonte workflow
	If DbSeek(xFilial("SE4") + cItemCond)
		If SE4->E4_AGRACRS == "1"
			lCpoAcres := .T.
		EndIf
	EndIf
EndIf

//Monta os dados com as a venda para o sistema de credito fazer a
//checagem do credito e a liberacao da venda
aParcVda := {}
For nI := 1 To Len(aParcelas)
   lCheque     := AllTrim(aParcelas[nI][3])=="CH"
   nMoedaParc  := aParcelas[nI][11]
   Aadd(aParcVda,{aParcelas[nI][1],;                								// Data de vencimento
		IIf(!lCpoAcres,aParcelas[nI][2],aParcelas[nI][2]+aParcelas[nI][13]),;	// Valor da parcela
		aParcelas[nI][3],;															// Forma de pagamento
		aParcelas[nI][4],;                											// Codigo da administradora ou numero do banco
		aParcelas[nI][5],;                											// Numero do cartao ou cheque
		IIf(lCheque,aParcelas[nI][6],""),;  										// Agencia do cheque
		IIf(lCheque,aParcelas[nI][7],""),;  										// Conta do cheque
		IIf(lCheque,aParcelas[nI][8],""),;  										// RG do cheque
		IIf(lCheque,aParcelas[nI][9],""),;  										// Telefone do portador do cheque
		.F.,;                             											// (Mantido por compatibilidade)
		nMoedaParc })	                    											// Moeda da parcela		     		  		     		  
	If lCpoAcres
		nTotAcres += aParcelas[nI][13]			
	Endif
Next nI

aProdCrd := {}
SL2->( DbSetOrder( 1 ))
SL2->( DbSeek( xFilial("SL2") + cOrcam) )
While SL2->( !Eof() ) .AND. SL2->(xFilial("SL2") + cOrcam == L2_FILIAL+L2_NUM )
	AAdd( aProdCrd, { SL2->L2_ITEM,;      //Item do Produto
	                  SL2->L2_PRODUTO,;   //Codigo do Produto
	                  SL2->L2_DESCRI,;    //Descricao do Produto
	                  SL2->L2_QUANT,;     //Quantidade de pecas vendidas
	                  SL2->L2_VRUNIT,;    //Valor unitario do produto
	                  SL2->L2_VLRITEM} )  //Valor total da venda do item
	SL2->( dbSkip() )
	Loop
End

If Len(aParcVda) > 0


	//Estrutura da array aDadosCrd                                   
	//[1] - Numero do cartao                                         
	//[2] - Numero do CPF                                            
	//[3] - Valor da venda (valor liquido)                           
	//[4] - Juros da venda (%)                                       
	//[5] - Numeros de parcelas                                      
	//[6] - Venda forcada (1-Venda Normal 2-Venda forcada)           
	//[7] - Responsavel pela venda forcada                           
	//[8] - Array com as parcelas para o financiamento               
	//      [1] - Data de vencto                                     
	//      [2] - Valor da parcela                                   
	//      [3] - Forma de pagto                                     
	//      [4] - Administradora financeira                          
	//[9] - Loja que solicitou a transacao                           
	//[10] - Numero do PDV que solicitou a transacao                 
	//[11] - Caixa que solicitou a transacao                         
	//[12] - Numero do Orcamento selecionado                         
	//[13] - Produtos contido na venda atual.                        
	//      [1] - Item do produto                                    
	//      [2] - Codigo do produto                                  
	//      [3] - Descricao do produto                               
	//      [4] - Quantidade de pecas                                
	//      [5] - Valor unitario do produto                          
	//      [6] - Valor total do item do produto                     
	//[14] - Parcelas de uma venda.                                  		
	//      [1] - Data de vencto                                     
	//      [2] - Valor da parcela                                   
	//      [3] - Forma de pagto                                     
	//      [4] - Administradora                                     
	//      [5] - Numero do cartao / cheque                          
	//      [6] - Agencia - Cheque                                   
	//      [7] - Conta - Cheque                                     
	//      [8] - Rg - Cheque                                        
	//      [9] - Telefone - Cheque                                  
	//      [10] - Valor logico                                      
	//      [11] - Moeda da parcela (localizacoes)                   
	//      [12] - ID para identif.da forma de pagto na operação TEF 
	//      [13] - Acrescimo financeiro 							 
	//      [14] - Cpf/Cnpj do Cliente				                 
	//[15] - Filial do Caixa que esta sendo utilizado.               
	//[16] - Codigo do cliente                                       		
	//[17] - Loja do cliente                                         		
	//[18] - Nome do usuario                                         		
	//[19] - Condicao de Pagamento                                   		
	//[20] - Modulo que chamou a avaliacao de credito                		
	//[21] - Codigo do vendedor                                      

	aDadosCrd := {}
	aAdd( aDadosCrd, aCrdCliente[2] )													// 01 Numero do cartao
	aAdd( aDadosCrd, aCrdCliente[1] )													// 02 CNPJ/CPF
	aAdd( aDadosCrd, nVlrTotal+ nTotAcres )												// 03 Valor da venda
	aAdd( aDadosCrd, (nVlrAcreTot * 100 / (nVlrTotal-nVlrAcreTot)) )				// 04 Juros da venda
	aAdd( aDadosCrd, Len(aParcVda) )													// 05 Numero de parcelas
	aAdd( aDadosCrd, 1 )																	// 06 Venda forcada
	aAdd( aDadosCrd, cRespForcada )														// 07 Responsavel pela venda forcada
	aAdd( aDadosCrd, aClone(aParcVda) )													// 08 Dados das parcelas [n,1]=Data vencto [n,2]=Valor da parcela [n,3]=Forma de pagto
	aAdd( aDadosCrd, SM0->M0_CODIGO+"-"+FWGETCODFILIAL+"-"+Alltrim(SM0->M0_NOME) ) // 09 Loja da venda
	aAdd( aDadosCrd, STFGetStation("LG_PDV"))											// 10 PDV
	aAdd( aDadosCrd, xNumCaixa() )														// 11 Caixa
	aAdd( aDadosCrd, cOrcam )															// 12 Num. do orcamento
	aAdd( aDadosCrd, aClone(aProdCrd) )													// 13 Produtos selecionados numa venda
	aAdd( aDadosCrd, aClone(aParcVda) )													// 14 Parcelas de uma venda
	aAdd( aDadosCrd, FWGETCODFILIAL )													// 15 Filial do Caixa que esta sendo utilizado 	
	aAdd( aDadosCrd, cCliente )															// 16 Codigo do cliente
	aAdd( aDadosCrd, cLojaCli )															// 17 Loja do cliente  
	aAdd( aDadosCrd, cUserName )															// 18 Nome do usuario		
	aAdd( aDadosCrd, cItemCond )												  			// 19 Condicao de Pagamento
	aAdd( aDadosCrd, "FRT"     )												  			// 20 Modulo chamador		
	aAdd( aDadosCrd, cVendLoja )												  			// 21 Codigo do vendedor
    
	aRetCrd := aClone(CrdxVenda( "1"   	,@aDadosCrd  	, Nil   , .T.  ,;
	                              Nil   ,"43" 			, Nil	, @aRecCrd))
	
	//Verifica se eh venda financiada
	If Len(aDadosCrd[8]) > 0
		//O array recebe as parcelas que foram financiadas
		aParcCrd:= aClone(aDadosCrd[8])
		If !aRetCrd[5]
			
			//A liberacao do credito foi confirmada  
			lVoltar 	  := .F.
			lTransCrd   := .T.
			
			//Alimenta as variaveis referente aos dados do cliente                  
			// Verifica se a venda foi off-line 
			If aRetCrd[1] == 2 
				lForcada   := .T.
				If HasTemplate("DRO")
					If Empty(cCliente + cLojaCli)
				 		cCliente	:= SuperGetMV("MV_CLIPAD")
				 		cLojaCli	:= SuperGetMV("MV_LOJAPAD")
				 	EndIf
				Else
					cCliente	:= SuperGetMV("MV_CLIPAD")	
					cLojaCli	:= SuperGetMV("MV_LOJAPAD")
				EndIf
			Else
				cCliente	:= aDadosCrd[16]
				cLojaCli	:= aDadosCrd[17]
			EndIf
		Else
			
			//A liberacao do credito nao foi confirmada  
			cCliente	:= aDadosCrd[16]
			cLojaCli	:= aDadosCrd[17]
			lVoltar		:= .T.
			lTransCrd	:= .F.
		EndIf

	   //[1]-CPF [2]-Numero do Cartao Private Label
	   aCrdCliente[1]	:= aDadosCrd[2]  		
	   aCrdCliente[2]	:= aDadosCrd[1]  				
	   cContrato 	   	:= aRetCrd[4]		
	   If !Empty(cContrato) .AND. Ascan(aContratos,{|x| Trim(x) == Trim(cContrato)}) == 0
	      Aadd(aContratos,cContrato)
	   EndIf
	Else
		cContrato    := Space(TamSx3("MAH_CONTRA")[1])		   
	EndIf  
	
	If ValType(aRetCrd[5]) == "L" 
		// aRetCrd[5] recebe .T. caso a venda tenha sido rejeitada. Portanto, lRet recebe o seu inverso.
		lRet := !aRetCrd[5]
	EndIf
	 
EndIf	

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/ {Protheus.doc} STWCRDIntegration

Rotina de integracao do POS com o SIGACRD. Chama a CRDxVenda, que confirma ou desfaz a transacao.
@param   aRecCRD	   TODO: coemntar parametros????
@param 	cContrato		
@param 	lTransCRD
@param 	aProdCRD
@param 	aContratos
@param 	aCrdCliente
@param 	lForcada	
@author  Varejo
@version P11.8
@since   03/09/2012
@return	 Nil
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STWCRDIntegration(	aRecCRD	,	cContrato		,	lTransCRD	,	aProdCRD	,;
									aContratos	,	aCrdCliente	,	lForcada					)


Local nI			:= 0   // TODO: comentar variaveis
Local aDadosCrd 	:= {}
Local nVlrTotal	:= 0 // TO DO: Pegar o valor da cesta
Local nTotAcres 	:= 0 // Verificar se o valor deve ser pego da cesta ou do STWAvalCRD.
Local nVlrAcreTot	:= 0 // TO DO: Pegar o valor da cesta
Local cOrcam			:= "" // TO DO: Pegar o valor da cesta
Local cCliente		:= "" // TO DO: Pegar o valor da cesta
Local cLojaCli		:= "" // TO DO: Pegar o valor da cesta

//TODO: Colocar defaults

//TODO: Colocar paramtypes


//Faz a confirmacao ou desfazimento da transacao de credito (SIGACRD) 
If !Empty(cContrato)
	If lTransCrd
		aDadosCRD := {}
		aAdd( aDadosCRD, aCrdCliente[2] )     // Numero do cartao
		aAdd( aDadosCRD, aCrdCliente[1] )		// CPF
		aAdd( aDadosCRD, nVlrTotal+ nTotAcres )			// Valor da venda			
		aAdd( aDadosCRD, (nVlrAcreTot * 100 / (nVlrTotal-nVlrAcreTot)) )	// Juros da venda
		aAdd( aDadosCRD, Len(aRecCRD) )		// Numero de parcelas
		aAdd( aDadosCRD, 1 )					// Venda forcada
		aAdd( aDadosCRD, "" )					// Responsavel pela venda forcada
		aAdd( aDadosCRD, aClone(aRecCRD) )		// Dados das parcelas [n,1]=Data vencto [n,2]=Valor da parcela [n,3]=Forma de pagto
		aAdd( aDadosCRD, SM0->M0_CODIGO+"-"+FWGETCODFILIAL+"-"+Alltrim(SM0->M0_NOME)  )		// Loja da venda
		aAdd( aDadosCRD, STFGetStation("LG_PDV") )			// PDV
		aAdd( aDadosCRD, xNumCaixa() )			// Caixa
		aAdd( aDadosCRD, cOrcam )              // Num. do orcamento
		aAdd( aDadosCRD, aClone(aProdCrd))     // Produtos selecionados numa venda
		aAdd( aDadosCRD, aClone(aRecCRD)  )     // Parcelas de uma venda
		aAdd( aDadosCRD, FWGETCODFILIAL  )     // Filial do Caixa que esta sendo utilizado
		aAdd( aDadosCRD, cCliente )     // Cliente
		aAdd( aDadosCRD, cLojaCli )     // Loja			
	
		If !( lRet ) .OR. ((lUsaTef .AND. lCartao .AND. !lTefOk) .AND. aScan(aPgtos,{|x| Alltrim(x[3])$"CD,CC" })>0 )
	    	// Faz o desfazimento da transacao de credito
	    	aRetCrd := CrdxVenda( "3"   ,aDadosCRD   ,cContrato   ,.T.   ,;
	    		                           NIL  ,NIL )		
	 	Else
	    	// Confirma a transacao de credito
	    	aRetCrd := CrdxVenda( "2" 	 ,aDadosCRD   	,cContrato  ,.T.   ,;
	                          Nil  	 ,Nil			,Nil		,aRecCrd)
		EndIf
	Else
		
		aAdd( aDadosCrd, aCrdCliente[2] ) 		// Numero do cartao
		aAdd( aDadosCrd, aCrdCliente[1] )		// CPF	
		// Faz o desfazimento da transacao de credito		     
		aRetCrd := CrdxVenda( "3"   ,aDadosCrd   ,cContrato   ,.T.   ,;
		                            NIL  ,NIL )
	EndIf			
ElseIf lForcada
	CrdCpvFin()   
EndIf   


//Se tiver algum contrato pendente gerado na venda atual, cancela  
If Len(aContratos) > 0
	aDadosCrd := {}
  	aAdd( aDadosCrd, aCrdCliente[2] ) 		// Numero do cartao
  	aAdd( aDadosCrd, aCrdCliente[1] )		    // CPF	
	For nI := 1 to Len(aContratos)	   
		If aContratos[nI] == cContrato        //Ignora se for o contrato da propria venda
			Loop   
		EndIf
     	aRetCrd := CrdxVenda( "3"   ,aDadosCrd   ,aContratos[nI]   ,.T.   ,;
                            NIL   ,NIL )		
	Next nI
EndIf   

Return Nil


