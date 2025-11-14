#Include 'Protheus.ch'

Main Function TstWriteOffReceivable(cParm)

local nOp := val(trim(substr(cParm,1,2)))
local cTitulo := trim(substr(cParm,3,8))
Local cJson
Local cError := ""				 

//Prepara teste do Cancelamento da baixa do título
local w_FILIAL := '01  ' //C(4)
local w_NUM := '70000058 '		//N(9,0)
local w_PARCELA := '01'	//c(2)
local w_TIPO := '2' 		// c(1)
local w_PESSOA := '000006'		// c(6)
local w_RECPAG := 'R'		// c(1)
local w_SERIE := '   '		// c(3)

PRIVATE oDados := Nil

DO CASE
CASE nOp = 5 //Baixa do Título
			cJson := '{ 	"bank": "033", ' +;
						   '"agency": "3333 ", ' +;
						   '"checkingAccount": "130033103 ", ' +;
						   '"value": "10", ' +;
						   '"paymentAmount": "10", ' +;
						   '"discount": "0", ' +;
						   '"interest": "0", ' +;
						   '"payday": "29/09/15"  } '

			   
CASE nOp = 7 //Cancelamento da baixa do  Título		
			cJson := '{ "canc": ".T."} ' 	 
	


CASE nOp = 8 //transferencia da baixa do  Título		
			cJson := '{ "bank": "033", ' +;
						 '"agency": "3333 ", ' +;
						 '"checkingAccount": "130033103 ", ' +;
						 '"historic": "Tranf.Cart.Cobr.", ' +;
						 '"movementDate": "09/10/15", ' +; 
						 '"creditValue":"", ' +;
						 '"discountValue":"5" } ' 
						 	 
CASE nOp = 13 //Renegociação de Títulos	

			//teste básico com dois ou mais títulos
	/*		cJson := '{ "accountReceivableIds" : ["NzAwMDAwNDAsMDEsMiwwMDAwMDYsLDAxMDE=", ' +;
	                                            '"NzAwMDAwNDEsMDEsMiwwMDAwMDYsLDAxMDE="], ' +;
	                    '"paymentDate": "28/10/15", ' +; 
	                    '"category": "01", ' +;   
						   '"discount": "0", ' +;
							'"higher": "0", ' +;
							'"rebate": "0", ' +;
							'"description": "TESTE", ' +;
							'"paymentCondition": "001", ' +;
							'"accountReceivableResultant": [] }' */ 
							
		  //teste de um titulo com TIPO ESPECIAI
		  
 /* cJson := '{ "accountReceivableIds" : ["MTIzNDU2LCxNLDAwMDAzNCwsMDEwMQ=="], ' +;
	  		'"paymentDate": "28/10/15", ' +; 
	  		'"category": "010101", ' +;   
	  		'"discount": "0", ' +;
	  		'"higher": "0", ' +;
	  		'"rebate": "0", ' +;
	  		'"description": "TESTE TITULO 123456", ' +;
	  		'"paymentCondition": "001", ' +;
	  		'"accountReceivableResultant": [] }' */
	  		
	  		//teste de Título que já está num bordero
	  		
	/*  cJson := '{ "accountReceivableIds" : ["MTIzNDU3LCwyLDAwMDAzMSwsMDEwMQ=="], ' +;
	  			'"paymentDate": "29/10/15", ' +; 
	  			'"category": "010101", ' +;   
	  			'"discount": "0", ' +;
	  			'"higher": "0", ' +;
	  			'"rebate": "0", ' +;
	  			'"description": "TESTE TITULO 123457", ' +;
	  			'"paymentCondition": "001", ' +;
	  			'"accountReceivableResultant": [] }'  */ 
	  			

	  		//teste de Título que já está num bordero
	  			
/*	     cJson := '{ "accountReceivableIds" : ["NzAwMDAxMzAsMDEsMiwwMDAwMDYsLDAxMDE=", ' +;
	                                          '"NzAwMDAxMzEsMDEsMiwwMDAwMDgsLDAxMDE="], ' +;
	              '"paymentDate": "28/10/15", ' +; 
	              '"category": "01", ' +;   
		           '"discount": "0", ' +;
	       	   '"higher": "0", ' +;
		          '"rebate": "0", ' +;
		          '"description": "TESTE", ' +;
		          '"paymentCondition": "001", ' +;
		          '"accountReceivableResultant": [] }'  */
		          
		   //teste de título que já está baixado
		   
/*		 cJson := '{ "accountReceivableIds" : ["MDAwMDAwMDEwLCw4LDAwMDE2NyxSRU4sMDEwMQ=="], ' +;
	  			   '"paymentDate": "29/10/15", ' +; 
	  			   '"category": "010101", ' +;   
	  			   '"discount": "0", ' +;
	   			   '"higher": "0", ' +;
	  			   '"rebate": "0", ' +;
	  			   '"description": "TESTE TITULO 000000010", ' +;
	  			   '"paymentCondition": "001", ' +;
	  			   '"accountReceivableResultant": [] }' */ 
	  			   
	      //teste de título com baixa parcial renegociado
	      
	     cJson := '{ "accountReceivableIds" : ["MDAwMDAwMDAxLDAxLDIsMDAwMDAxLCwwMTAx"], ' +;
	  				'"paymentDate": "29/10/15", ' +; 
	  				'"category": "010101", ' +;   
	  				'"discount": "0", ' +;
	  				'"higher": "0", ' +;
	  				'"rebate": "0", ' +;
	  				'"description": "TESTE TITULO 000000001", ' +;
	  				'"paymentCondition": "001", ' +;
	  				'"accountReceivableResultant": [] }' 
		
			
OTHERWISE
	help('Nenhuma opção escolhida ou opção inválida !!!')
ENDCASE

				 


If SmJson2Obj(cJSON, @oDados, @cError)
	RpcSetEnv("01", "01")
	
	DO CASE
	
	CASE nOp = 5
		//Baixa do título
		If SE1->(DBSEEK(xfilial("SE1")+cTitulo))
			w_titulo := SE1->E1_NUM
			SM1M010(,5)
		else
			help('Não foi possível ler o registro !')
		endif
	
	
	CASE nOp = 7
		//Cancelamento da baixa // SE5->(DBSEEK(w_FILIAL+w_NUM+w_PARCELA+w_TIPO+w_PESSOA+w_RECPAG+w_SERIE))
		SE5->(dbSetOrder(3))
		If SE5->(DBSEEK(w_FILIAL+w_NUM+w_PARCELA+w_TIPO+w_PESSOA+w_RECPAG+w_SERIE))
			//w_titulo := '123'
			SM1M010(,7)
		else
			help('Não foi possível ler o registro !')
		endif
		
	CASE nOp = 8
		//transferencia da baixa do  Título // SE5->(DBSEEK(w_FILIAL+w_NUM+w_PARCELA+w_TIPO+w_PESSOA+w_RECPAG+w_SERIE))
		If SE1->(DBSEEK(xfilial("SE1")+cTitulo))
			w_titulo := SE1->E1_NUM
			SM1M010(,8)
		else
			help('Não foi possível ler o registro !')
		endif
		
	CASE nOp = 13
		//Renegociação de Títulos 
			SM1M010(,13)
	OTHERWISE
		help('Nenhuma opção escolhida ou opção inválida !!!')
	ENDCASE
Else
	VarInfo("cError", cError)
Endif	

Return 



