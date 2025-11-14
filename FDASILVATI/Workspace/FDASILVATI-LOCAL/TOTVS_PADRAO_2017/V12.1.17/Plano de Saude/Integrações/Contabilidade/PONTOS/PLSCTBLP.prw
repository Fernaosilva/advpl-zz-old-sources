#INCLUDE 'PROTHEUS.CH'

#DEFINE G_CONSULTA  "01"
#DEFINE G_SADT_ODON "02"
#DEFINE G_SOL_INTER "03"
#DEFINE G_REEMBOLSO "04"
#DEFINE G_RES_INTER "05"
#DEFINE G_HONORARIO "06"
#DEFINE G_ANEX_QUIM "07"
#DEFINE G_ANEX_RADI "08"
#DEFINE G_ANEX_OPME "09"
#DEFINE G_REC_GLOSA "10"
#DEFINE G_PROR_INTE "11"
#DEFINE TP_RDA_OPE "OPE"
 
/*/{Protheus.doc} PLCTB9A1 
Configuração LP de Receita - 9A1 - (Provisao)

Utilizar na CT5 PLCTB9A1('001') (Informe a Sequencia)

LP_PROVISAO		 "9A1" 
LP_BAIXA		 "9AX"
LP_CANCELA_BAIXA "9B6"  

@author  PLS Contabil
@version P12
@since   07.07.17
/*/
user function PLCTB9A1(cSeq)
local xRet := 0

do case

	//Debito
	case cSeq == '001'

		if BM1->BM1_CODTIP $ "116/147/148/149/150/151/152/153/154/155"
			xRet := 0
		else
			xRet := BM1->BM1_VALOR
		endIf
			
	//Credito
	case cSeq == '002'

		if BM1->BM1_CODTIP $ "116/147/148/149/150/151/152/153/154/155"
			xRet := 0
		else
			xRet := BM1->BM1_VALOR
		endIf
		   	
endCase	

return(xRet)

/*/{Protheus.doc} PLCTB9AX
Configuração LP de Receita - 9AX - (Baixa)

Utilizar na CT5 PLCTB9AX('001') (Informe a Sequencia)

LP_PROVISAO		 "9A1" 
LP_BAIXA		 "9AX"
LP_CANCELA_BAIXA "9B6"  

@author  PLS Contabil
@version P12
@since   07.07.17
/*/
user function PLCTB9AX(cSeq)
local xRet := 0

do case

	//Debito
	case cSeq == '001' 

	 	if BM1->BM1_TIPO == '1'
	 	
	 		xRet := PLBM1RAT(BM1->BM1_VALOR,"REC")
	 		
	 	elseIf allTrim(BM1->BM1_CODTIP) $ "180/113/155/145"
	 		xRet := 0
	 	else
	 		xRet := BM1->BM1_VALOR
	 	endIf	      
			
	//Credito
	case cSeq == '002'

	 	if BM1->BM1_TIPO == '1'
	 	
	 		xRet := PLBM1RAT(BM1->BM1_VALOR,"REC")
	 		
	 	elseIf allTrim(BM1->BM1_CODTIP) $ "975/976/977/980/99D"
	 		xRet := 0
	 	else
	 		xRet := BM1->BM1_VALOR
	 	endIf	
		
	//Credito
	case cSeq == '004'

		if !(SE5->E5_MOTBX $ "DAC/DEV/LIQ") .and. allTrim(SE5->E5_PREFIXO) $ "PLS"
			
			xRet := SE5->E5_VLDESCO
			
		else
			
			xRet := 0
			
		endIf	   
		
	//Debito
	case cSeq == '005'

		if !(SE5->E5_MOTBX $ "DAC/DEV/LIQ") .and. allTrim(SE5->E5_PREFIXO) $ "PLS"
			
			xRet := SE5->E5_VLJUROS
			
		else
			
			xRet := 0
			
		endIf
		
	//Credito
	case cSeq == '006'

		if !(SE5->E5_MOTBX $ "DAC/DEV/LIQ") .and. allTrim(SE5->E5_PREFIXO) $ "PLS"
			
			xRet := SE5->E5_VLJUROS
			
		else
			
			xRet := 0
			
		endIf
		
	//Debito
	case cSeq == '007'

		if !(SE5->E5_MOTBX $ "DAC/DEV/LIQ") .and. allTrim(SE5->E5_PREFIXO) $ "PLS"
			
			xRet := SE5->E5_VLMULTA
			
		else
			
			xRet := 0
			
		endIf
		
	//Credito
	case cSeq == '008'

		if !(SE5->E5_MOTBX $ "DAC/DEV/LIQ") .and. allTrim(SE5->E5_PREFIXO) $ "PLS"
			
			xRet := SE5->E5_VLMULTA
			
		else
			
			xRet := 0
			
		endIf
		   	
endCase	

return(xRet)

/*/{Protheus.doc} PLCTB9B6
Configuração LP de Receita - 9B6 - (Cancelamento da Baixa)

Utilizar na CT5 PLCTB9B6('001') (Informe a Sequencia)

LP_PROVISAO		 "9A1" 
LP_BAIXA		 "9AX"
LP_CANCELA_BAIXA "9B6"  

@author  PLS Contabil
@version P12
@since   07.07.17
/*/
user function PLCTB9B6(cSeq)
local xRet := 0

do case

	//Debito
	case cSeq == '001'
		
		if BM1->BM1_TIPO == '1'
			xRet := PLBM1RAT(BM1->BM1_VALOR,"REC")
		else	 
			xRet := BM1->BM1_VALOR
		endIf	    
			
	//Credito
	case cSeq == '002'

		if BM1->BM1_TIPO == '1'
			xRet := PLBM1RAT(BM1->BM1_VALOR,"REC")
		else	 
			xRet := BM1->BM1_VALOR
		endIf		
		   	
endCase	

return(xRet)

/*/{Protheus.doc} PLCTB9CN
Configuração LP de Despesa - 9CN - (Provisao)

Utilizar na CT5 PLCTB9CN('001') (Informe a Sequencia)

LP_PROVISAO		 "9CN" 
LP_CUSTO		 "9CT"

LP_INCLUSAO		 "9AG"
LP_BAIXA		 "9BD"
LP_CANCELA_BAIXA "9BL" 

@author  PLS Contabil
@version P12
@since   07.07.17
/*/
user function PLCTB9CN(cSeq)
local xRet := 0

do case

	//Debito
	case cSeq == '001'
				
		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" 
			xRet := 0
		else
			xRet := BD7->(BD7_VLRMAN + BD7_VLRGLO)     
		endIf	    
			
	//Credito
	case cSeq == '002'

		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or.  ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" 
			xRet := 0
		else
			xRet := BD7->(BD7_VLRMAN + BD7_VLRGLO)     
		endIf	    

	//Debito
	case cSeq == '003'
		
		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO
			xRet := BD7->BD7_VLRPAG
		else
			xRet := 0     
		endIf		

	//Credito
	case cSeq == '004'

		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO
			xRet := BD7->BD7_VLRPAG
		else
			xRet := 0     
		endIf		

	//Debito
	case cSeq == '005'
	
		if  ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" )
			xRet := BD7->(BD7_VLRMAN + BD7_VLRGLO)
		else	
			xRet := 0
		endIf
		  
	//Credito
	case cSeq == '006'

		if  ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" )
			xRet := BD7->(BD7_VLRMAN + BD7_VLRGLO)
		else	
			xRet := 0
		endIf

	//Debito
	case cSeq == '007'

		if allTrim(BT5->BT5_INTERC) == "1"
			xRet := BD7->(BD7_VLRMAN + BD7_VLRGLO)
		else	
			xRet := 0
		endIf
			   
	//Credito
	case cSeq == '008'

		if allTrim(BT5->BT5_INTERC) == "1"
			xRet := BD7->(BD7_VLRMAN + BD7_VLRGLO)
		else	
			xRet := 0
		endIf

	//Debito
	case cSeq == '009'

		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO
			xRet := 0
		else	
			xRet := BD7->BD7_VLINPT + BD7->BD7_GLINPT
		endIf
			     
	//Credito
	case cSeq == '010'

		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO
			xRet := 0
		else	
			xRet := BD7->BD7_VLINPT + BD7->BD7_GLINPT
		endIf	

	//Debito
	case cSeq == '011'

		if allTrim(BAU->BAU_TIPPRE) == TP_RDA_OPE
			xRet := 0
		else
			xRet := BD7->BD7_VLTXAP
		endIf	 		

	//Credito
	case cSeq == '012'

		if allTrim(BAU->BAU_TIPPRE) == TP_RDA_OPE
			xRet := 0
		else
			xRet := BD7->BD7_VLTXAP
		endIf	 		

	//Debito
	case cSeq == '013'

		if allTrim(BAU->BAU_TIPPRE) == TP_RDA_OPE
			xRet := BD7->BD7_VLTXAP
		else	
			xRet := 0
		endIf	        	

	//Credito
	case cSeq == '014'

		if allTrim(BAU->BAU_TIPPRE) == TP_RDA_OPE
			xRet := BD7->BD7_VLTXAP
		else	
			xRet := 0
		endIf		

	//Debito
	case cSeq == '015'

		if allTrim(BAU->BAU_TIPPRE) == TP_RDA_OPE
			xRet := BD7->(BD7_VLRMAN + BD7_VLRGLO)
		else	
			xRet := 0
		endIf	   		

	//Credito
	case cSeq == '016'

		if allTrim(BAU->BAU_TIPPRE) == TP_RDA_OPE
			xRet := BD7->(BD7_VLRMAN + BD7_VLRGLO)
		else	
			xRet := 0
		endIf	   		
		   	
endCase	

return(xRet)

/*/{Protheus.doc} PLCTB9CT
Configuração LP de Despesa - 9CT - (Custo)

Utilizar na CT5 PLCTB9CT('001') (Informe a Sequencia)

LP_PROVISAO		 "9CN" 
LP_CUSTO		 "9CT"

LP_INCLUSAO		 "9AG"
LP_BAIXA		 "9BD"
LP_CANCELA_BAIXA "9BL" 

@author  PLS Contabil
@version P12
@since   07.07.17
/*/
user function PLCTB9CT(cSeq)
local xRet := 0

do case

	//Debito
	case cSeq == '001'
		
		if ( allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" )
			xRet := 0
		else	
			xRet := BD7->BD7_VLRGLO
		endIf	      
		
	//Credito
	case cSeq == '002'

		if ( allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" )
			xRet := 0
		else	
			xRet := BD7->BD7_VLRGLO
		endIf
			
	//Debito
	case cSeq == '003'

		if ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" )
			xRet := BD7->BD7_VLRGLO
		else	
			xRet := 0
		endIf	   
		  
	//Credito
	case cSeq == '004'

		if ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" )
			xRet := BD7->BD7_VLRGLO
		else	
			xRet := 0
		endIf	   

	//Debito
	case cSeq == '005'
		
		if allTrim(BT5->BT5_INTERC) == "1"
			xRet := BD7->BD7_VLRGLO
		else
			xRet := 0
		endIf
			   
	//Credito
	case cSeq == '006'

		if allTrim(BT5->BT5_INTERC) == "1"
			xRet := BD7->BD7_VLRGLO
		else
			xRet := 0
		endIf

	//Debito
	case cSeq == '007'

		xRet := BD7->BD7_GLINPT  
			     
	//Credito
	case cSeq == '008'

		xRet := BD7->BD7_GLINPT  

	//Debito
	case cSeq == '009'
		
		if allTrim(BCI->BCI_TIPPRE) == TP_RDA_OPE
			xRet := 0
		else
			xRet := BD7->BD7_VLRGTX
		endIf	 		

	//Credito
	case cSeq == '010'

		if allTrim(BCI->BCI_TIPPRE) == TP_RDA_OPE
			xRet := 0
		else
			xRet := BD7->BD7_VLRGTX
		endIf		 		

	//Debito
	case cSeq == '011'
		
		if allTrim(BCI->BCI_TIPPRE) == TP_RDA_OPE
			xRet := BD7->BD7_VLRGTX
		else	
			xRet := 0
		endIf	     

	//Credito
	case cSeq == '012'

		if allTrim(BCI->BCI_TIPPRE) == TP_RDA_OPE
			xRet := BD7->BD7_VLRGTX
		else	
			xRet := 0
		endIf	

	//Debito
	case cSeq == '013'
		
		if allTrim(BT5->BT5_INTERC) == "1"
			xRet := BD7->BD7_VLRTAD
		else	
			xRet := 0
		endIf	

	//Credito
	case cSeq == '014'

		if allTrim(BT5->BT5_INTERC) == "1"
			xRet := BD7->BD7_VLRTAD
		else	
			xRet := 0
		endIf
			   		
	//Debito
	case cSeq == '015'
		
		if ( allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" .or. empty(BD6->BD6_SEQPF) )
			xRet := 0
		else	
			xRet := BD7->(BD7_VLRTPF - BD7_VLRTAD)
		endIf	  

	//Credito
	case cSeq == '016'
		
		if ( allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" .or. empty(BD6->BD6_SEQPF) )
			xRet := 0
		else	
			xRet := BD7->(BD7_VLRTPF - BD7_VLRTAD)
		endIf	  
		   	
	//Credito
	case cSeq == '017'

		if allTrim(BCI->BCI_TIPPRE) == TP_RDA_OPE
			xRet := BD7->BD7_VLRGLO
		else
			xRet := 0
		endIf    
	
	//Debito
	case cSeq == '018'

		if allTrim(BCI->BCI_TIPPRE) == TP_RDA_OPE
			xRet := BD7->BD7_VLRGLO
		else
			xRet := 0
		endIf    
							   				   	
endCase	

return(xRet)

/*/{Protheus.doc} PLCTB9AG
Configuração LP de Despesa - 9AG - (Inclusao)

Utilizar na CT5 PLCTB9AG('001') (Informe a Sequencia)

LP_PROVISAO		 "9CN" 
LP_CUSTO		 "9CT"

LP_INCLUSAO		 "9AG"
LP_BAIXA		 "9BD"
LP_CANCELA_BAIXA "9BL" 

@author  PLS Contabil
@version P12
@since   07.07.17
/*/
user function PLCTB9AG(cSeq)
local xRet := 0

do case

	//Debito
	case cSeq == '001'

		if ( allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1")
			xRet := 0
		elseIf SE2->E2_IRRF > 0	
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "IRRF", "E2_IRRF",.t.)
		else
			xRet := 0	          
		endIf
		
	//Debito
	case cSeq == '002'

		if allTrim(BT5->BT5_INTERC) == "1" .and. SE2->E2_IRRF > 0 
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "IRRF", "E2_IRRF",.t.)
		else	
			xRet := 0  
		endIf

	//Debito
	case cSeq == '003'
	
		if ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .and. SE2->E2_IRRF > 0 
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "IRRF", "E2_IRRF",.t.)
		else
			xRet := 0     
		endIf

	//Credito
	case cSeq == '004'
		
		if SE2->E2_IRRF > 0
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "IRRF", "E2_IRRF",.t.)
		else
			xRet := 0
		endIf    
		
	//Debito
	case cSeq == '005'

		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" .or. SE2->E2_INSS == 0
			xRet := 0
		elseIf SE2->E2_INSS > 0 
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "INSS", "E2_INSS",.T.)
		else
			xRet := 0
		endIf         
		  
	//Debito
	case cSeq == '006'

		if allTrim(BT5->BT5_INTERC) == "1" .and. SE2->E2_INSS > 0 
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "INSS", "E2_INSS",.t.)
		else	
			xRet := 0
		endIf          

	//Debito
	case cSeq == '007'
		
		if ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .and. SE2->E2_INSS > 0 .and. allTrim(BT5->BT5_INTERC) <> "1"
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "INSS", "E2_INSS",.t.)
		else	
			xRet := 0
		endIf	
			   
			   
	//Credito
	case cSeq == '008'
	
		if SE2->E2_INSS > 0
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "INSS", "E2_INSS",.t.)
		else	
			xRet := 0
		endIf	   

	//Debito
	case cSeq == '009'

		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1"
			xRet := 0
		elseIf SE2->E2_ISS == 0	
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "ISS", "E2_ISS",.t.)
		else 	
			xRet := 0
		endIf	   
			     
	//Debito
	case cSeq == '010'

		if allTrim(BT5->BT5_INTERC) == "1" .and. SE2->E2_ISS > 0 
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "ISS", "E2_ISS",.T.)
		else
			xRet := 0
		endIf      

	//Debito
	case cSeq == '011'
		
		if ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .and. SE2->E2_ISS > 0
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "ISS", "E2_ISS",.t.)
		else	
			xRet := 0
		endIf	      		

	//Credito
	case cSeq == '012'

		if SE2->E2_ISS > 0
			xRet := PLBD7RAT(BD7->BD7_VLRPAG, "ISS", "E2_ISS",.t.)
		else	
			xRet := 0
		endIf	         		 		
    
				   				   	
endCase	

return(xRet)

/*/{Protheus.doc} PLCTB9BD
Configuração LP de Despesa - 9BD - (Baixa)

Utilizar na CT5 PLCTB9BD('001') (Informe a Sequencia)

LP_PROVISAO		 "9CN" 
LP_CUSTO		 "9CT"

LP_INCLUSAO		 "9AG"
LP_BAIXA		 "9BD"
LP_CANCELA_BAIXA "9BL" 

@author  PLS Contabil
@version P12
@since   07.07.17
/*/
user function PLCTB9BD(cSeq)
local xRet := 0

do case

	//Debito
	case cSeq == '001'

		if ( allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" ) 
			xRet := 0
		else	
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PCC","E2_VRETPIS+E2_VRETCOF+E2_VRETCSL")
		endIf	

		
	//Debito
	case cSeq == '002'

		if allTrim(BT5->BT5_INTERC) == "1" .and. SE2->(E2_VRETPIS + E2_VRETCOF + E2_VRETCSL) > 0 
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PCC","E2_VRETPIS+E2_VRETCOF+E2_VRETCSL")
		else	
			xRet := 0
		endIf	  
			
	//Debito
	case cSeq == '003'
	
		if ( ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. BT5->BT5_INTERC <> "1" ) .and. SE2->(E2_VRETPIS + E2_VRETCOF + E2_VRETCSL) > 0
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PCC","E2_VRETPIS+E2_VRETCOF+E2_VRETCSL")
		else
			xRet := 0     
		endIf	        

	//Credito
	case cSeq == '004'

		if (allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" ) .and. SE2->(E2_VRETPIS+E2_VRETCOF+E2_VRETCSL) <= 0
			xRet := 0
		else
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PCC","E2_VRETPIS+E2_VRETCOF+E2_VRETCSL")
		endIf
		
	//Debito
	case cSeq == '005'

		if ( allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1")
			xRet := 0
		else	
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PAG")
		endIf	         
		  
	//Debito
	case cSeq == '006'
		
		if allTrim(BT5->BT5_INTERC) == "1" 
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PAG")
		else
			xRet := 0
		endIf  
		

	//Debito
	case cSeq == '007'
	
		if ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) <> "1"
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PAG")
		else
			xRet := 0
		endIf      
			   
	//Credito
	case cSeq == '008'

		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO
			xRet := 0
		else	
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PAG")
		endIf	                

	//Debito
	case cSeq == '009'
		
		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"REM")
		else	
			xRet := 0
		endIf	   
		
	//Credito
	case cSeq == '010'

		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"REM")
		else	
			xRet := 0
		endIf	   
     

	//Debito
	case cSeq == '011'
		
		if allTrim(FK6->FK6_TPDOC) == "DC"
			xRet := FK6->FK6_VALMOV
		else	
			xRet := 0
		endIf	               		

	//Credito
	case cSeq == '012'

		if allTrim(FK6->FK6_TPDOC) == "DC"
			xRet := FK6->FK6_VALMOV
		else	
			xRet := 0
		endIf	               		
			         		 		
	//Debito
	case cSeq == '013'

		if allTrim(FK6->FK6_TPDOC) == "MT/JR"
			xRet := FK6->FK6_VALMOV
		else	
			xRet := 0
		endIf	               		
		    
	//Credito
	case cSeq == '014'

		if allTrim(FK6->FK6_TPDOC) == "MT/JR"
			xRet := FK6->FK6_VALMOV
		else	
			xRet := 0
		endIf	               		
					   				   	
endCase	

return(xRet)

/*/{Protheus.doc} PLCTB9BL
Configuração LP de Despesa - 9BL (Cancelamento da Baixa)

Utilizar na CT5 PLCTB9BL('001') (Informe a Sequencia)

LP_PROVISAO		 "9CN" 
LP_CUSTO		 "9CT"

LP_INCLUSAO		 "9AG"
LP_BAIXA		 "9BD"
LP_CANCELA_BAIXA "9BL" 

@author  PLS Contabil
@version P12
@since   07.07.17
/*/
user function PLCTB9BL(cSeq)
local xRet := 0

do case

	//Credito
	case cSeq == '001'

		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" .and. SE2->(E2_VRETPIS+E2_VRETCOF+E2_VRETCSL) <= 0
			xRet := 0
		else
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PCC","E2_VRETPIS_PIS+E2_VRETCOF+E2_VRETCSL")		
		endIf	
		
	//Credito
	case cSeq == '002'
	
		if allTrim(BT5->BT5_INTERC) == "1" .and. SE2->(E2_VRETPIS+E2_VRETCOF+E2_VRETCSL) > 0 
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PCC","E2_VRETPIS_PIS+E2_VRETCOF+E2_VRETCSL")
		else	
			xRet := 0
		endIf	   

	//Credito
	case cSeq == '003'
	
		if ( ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. BT5->BT5_INTERC <> "1" ) .and. SE2->(E2_VRETPIS+E2_VRETCOF+E2_VRETCSL) > 0
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PCC","E2_VRETPIS_PIS+E2_VRETCOF+E2_VRETCSL")
		else
			xRet := 0
		endIf                                                               

	//Debito
	case cSeq == '004'
	
		if ( allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" ) .and. SE2->(E2_VRETPIS+E2_VRETCOF+E2_VRETCSL) <= 0
			xRet := 0
		else
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PCC","E2_VRETPIS_PIS+E2_VRETCOF+E2_VRETCSL")
		endIf	 
		
	//Credito
	case cSeq == '005'
		
		if allTrim(BD7->BD7_TIPGUI) == G_REEMBOLSO .or. ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) == "1" 
			xRet := 0
		else	
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PAG")
		endIf	    
		  
	//Credito
	case cSeq == '006'

		if allTrim(BT5->BT5_INTERC) == "1"
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PAG")
		else	
			xRet := 0   
		endIf

	//Credito
	case cSeq == '007'
		
		if ( !( BD7->BD7_TIPGUI $ G_SOL_INTER + "|" + G_RES_INTER ) .and. allTrim(BD5->BD5_TIPATE) > "13" ) .or. allTrim(BT5->BT5_INTERC) <> "1"
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PAG")
		else	
			xRet := 0
		endIf	  
		
	//Debito
	case cSeq == '008'
	
		if BD6->BD6_TIPGUI == G_REEMBOLSO
			xRet := 0
		else	
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"PAG")
		endIf	                

	//Debito
	case cSeq == '009'

		if BD6->BD6_TIPGUI == G_REEMBOLSO
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"REM")
		else	
			xRet := 0
		endIf	   
		
	//Credito
	case cSeq == '010'

		if BD6->BD6_TIPGUI == G_REEMBOLSO
			xRet := PLBD7RAT(BD7->BD7_VLRPAG,"REM")
		else	
			xRet := 0
		endIf	   
     

	//Debito
	case cSeq == '011'
		
		if allTrim(FK6->FK6_TPDOC) == "DC"
			xRet := FK6->FK6_VALMOV
		else	
			xRet := 0
		endIf	               		

	//Credito
	case cSeq == '012'

		if allTrim(FK6->FK6_TPDOC) == "DC"
			xRet := FK6->FK6_VALMOV
		else	
			xRet := 0
		endIf	               		
			         		 		
	//Debito
	case cSeq == '013'

		if allTrim(FK6->FK6_TPDOC) == "MT/JR"
			xRet := FK6->FK6_VALMOV
		else	
			xRet := 0
		endIf	               		
		    
	//Credito
	case cSeq == '014'

		if allTrim(FK6->FK6_TPDOC) == "MT/JR"
			xRet := FK6->FK6_VALMOV
		else	
			xRet := 0
		endIf	               		
					   				   	
endCase	

return(xRet)

/*/{Protheus.doc} FICTB370
Lancamentos do financeiro FINA370
@author  Contabilidade
@version P12
@since   07.07.17
/*/

user function PCTBCT5(cSeq)
local xRet := 0

do case

	case cSeq == '510001'
		xRet := iIf(allTrim(SE2->E2_ORIGEM) == "FINA050" .and. allTrim(SE2->E2_PREFIXO) <> "RMB/CRB/RMD" .and. allTrim(SE2->E2_TIPO) <> "RC" .and. allTrim(SE2->E2_MULTNAT) <> "1",SE2->(E2_VALOR+E2_ISS+E2_IRRF+E2_INSS),0)
	case cSeq == '510002A'
		xRet := iIf(allTrim(SE2->E2_NATUREZ) == "291001","2111190340001",iIf(allTrim(SE2->E2_NATUREZ) == "291002","2131190110001",iIf(allTrim(SE2->E2_NATUREZ) == "291003","2138190810001",iIf(allTrim(SE2->E2_NATUREZ)=="291004","1241290110002",SA2->A2_CONTA))))
	case cSeq == '510002B'
		xRet := iIf(allTrim(SE2->E2_ORIGEM) == "FINA050" .and. allTrim(SE2->E2_PREFIXO) <> "RMB/RMD/CRB" .and. allTrim(SE2->E2_TIPO)<>"RC" .and. allTrim(SE2->E2_MULTNAT) <> "1",SE2->(E2_VALOR+E2_ISS+E2_IRRF+E2_INSS),0)		
	case cSeq = '510004'
		xRet := iIf(allTrim(SE2->E2_NATUREZ) == "291001","2111190340001",iIf(allTrim(SE2->E2_NATUREZ) == "291002","2131190110001",iIf(allTrim(SE2->E2_NATUREZ)=="291003","2138190810001",iIf(allTrim(SE2->E2_NATUREZ)=="291004","1241290110002",SA2->A2_CONTA))))
	case cSeq == '515002'
		xRet := iIf(allTrim(SE2->E2_NATUREZ) == "291001","2111190340001",iIf(allTrim(SE2->E2_NATUREZ) == "291002","2131190110001",iIf(allTrim(SE2->E2_NATUREZ)=="291003","2138190810001",iIf(allTrim(SE2->E2_NATUREZ)=="291004","1241290110002",SA2->A2_CONTA))))
	case cSeq =='515004'
		xRet := iIf(allTrim(SE2->E2_NATUREZ) == "291001","2111190340001",iIf(allTrim(SE2->E2_NATUREZ) == "291002","2131190110001",iIf(allTrim(SE2->E2_NATUREZ)=="291003","2138190810001",iIf(allTrim(SE2->E2_NATUREZ)=="291004","1241290110002",SA2->A2_CONTA))))
	case cSeq == '530001'
		xRet := iIf(!allTrim(SE5->E5_PREFIXO) $ "PLS/PSP/ADV/RMB/RMD/CRB" .and. SE5->E5_TIPO <> "PA" .and. empty(SE5->E5_AGLIMP) .and. !(allTrim(SE5->E5_MOTBX) $ "DAC/CMP/LIQ/PCC/IRF/FAT/DEV"),SE5->(E5_VALOR+E5_VLDESCO-E5_VLMULTA-E5_VLJUROS),0)
	case cSeq == '530002'
		xRet := iIf(!allTrim(SE5->E5_PREFIXO) $ "PLS/PSP/ADV/RMB/RMD/CRB" .and. SE5->E5_TIPO <> "PA" .and. empty(SE5->E5_AGLIMP) .and. !(allTrim(SE5->E5_MOTBX) $ "DAC/CMP/LIQ/PCC/IRF/FAT/DEV"),SE5->(E5_VALOR+E5_VLDESCO-E5_VLMULTA-E5_VLJUROS),0)
	case cSeq == '531001'
		xRet := iIf(!allTrim(SE5->E5_PREFIXO) $ "PLS/PSP/ADV/RMB/RMD/CRB" .and. SE5->E5_TIPO <> "PA" .and. empty(SE5->E5_AGLIMP) .and. !(allTrim(SE5->E5_MOTBX) $ "DAC/CMP/LIQ/PCC/IRF/FAT/DEV"),SE5->(E5_VALOR+E5_VLDESCO-E5_VLMULTA-E5_VLJUROS),0)
	case cSeq == '531002'
		xRet := iIf(!allTrim(SE5->E5_PREFIXO) $ "PLS/PSP/ADV/RMB/RMD/CRB" .and. SE5->E5_TIPO <> "PA" .and. empty(SE5->E5_AGLIMP) .and. !(allTrim(SE5->E5_MOTBX) $ "DAC/CMP/LIQ/PCC/IRF/FAT/DEV"),SE5->(E5_VALOR+E5_VLDESCO-E5_VLMULTA-E5_VLJUROS),0)
	case cSeq == '531015'
		xRet := iIf(allTrim(SE2->E2_ORIGEM) == "FINA050" .and. allTrim(SE5->E5_RECPAG) $ "P",SE5->(E5_VALOR+E5_VLDESCO-E5_VLMULTA-E5_VLJUROS),0)
	case cSeq == '531016'
		xRet := iIf(allTrim(SE2->E2_ORIGEM) == "FINA050" .and. allTrim(SE5->E5_RECPAG) $ "P",SE5->(E5_VALOR+E5_VLDESCO-E5_VLMULTA-E5_VLJUROS),0)
	case cSeq == '532001'
		xRet := iIf(!allTrim(SE5->E5_PREFIXO) $ "PLS/PSP/ADV/RMB/RMD/CRB" .and. SE5->E5_TIPO <> "PA".and. empty(SE5->E5_AGLIMP) .and. !(allTrim(SE5->E5_MOTBX)$"DAC/CMP/LIQ/PCC/IRF/FAT/DEV"),SE5->(E5_VALOR+E5_VLDESCO-E5_VLMULTA-E5_VLJUROS),0)
	case cSeq == '532002'
		xRet := iIf(!allTrim(SE5->E5_PREFIXO) $ "PLS/PSP/ADV/RMB/RMD/CRB" .and. SE5->E5_TIPO<>"PA".and. empty(SE5->E5_AGLIMP) .and. !(allTrim(SE5->E5_MOTBX)$"DAC/CMP/LIQ/PCC/IRF/FAT/DEV"),SE5->(E5_VALOR+E5_VLDESCO-E5_VLMULTA-E5_VLJUROS),0)
	case cSeq == '660002'
		xRet := iIf(RIGHT(allTrim(SD1->D1_CF),3) $ ("933/949") .and. allTrim(SB1->B1_ZPLS) <> "S" .and. POSICIONE("SED",1,xFilial("SED")+POSICIONE("SE2",6,XFILIAL("SE2")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_PREFIXO+SF1->F1_DOC,"E2_NATUREZ"),"ED_CALCISS")=="S",SE2->E2_ISS,0)
	case cSeq == '665002'
		xRet := iIf(RIGHT(allTrim(SD1->D1_CF),3) $ ("933/949") .and. allTrim(SB1->B1_ZPLS) <> "S" .and. POSICIONE("SED",1,xFilial("SED")+POSICIONE("SE2",6,XFILIAL("SE2")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_PREFIXO+SF1->F1_DOC,"E2_NATUREZ"),"ED_CALCISS")=="S",SE2->E2_ISS,0)					
	endCase
	
return(xRet)
