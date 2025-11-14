#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TafxSpdC

Realiza a Geracao do Bloco C do Sped Fiscal

@param	aWizard	 ->	Wizard de geracao do Arquivo
		cFilSel	 ->	Variavel com as Filiais escolhidas pelo Usuario
		lConv115    -> Informa se a empresa se Enquadra no Convenio
		cPerfilSPD  -> Indica qual o perfil do contribuinte
		cJobAux     -> Nome da variavel responsavel pelo controle de termino do Bloco - Mult Thread
		
@return aTotRegC

@author Rodrigo Aguilar
@since 14/02/2013
@version 1.0
/*/
//------------------------------------------------------------------
Function TafxSpdC( aWizard, cFilSel, lConv115, cPerfilSPD, cTabSped, cJobAux ) 

Local cStrTxt	:=	""

Local nlI     := 1    
Local nTotReg := 1

//Bakup da filial antes do inicio do processamento
Local cFilBkp :=	cFilAnt	

Local lSave	 :=	.F.  
Local lGerC001 := .F. 

Local lFound := .T.
Local oError := ErrorBlock( { |Obj| Conout( "Mensagem de Erro: " + Chr(10)+ Obj:Description + Chr(10)+ Obj:ErrorStack ) } )

Private aTotRegC := {}
Private aInfoGrv := {}

//Deve ser private para geracao dos registros do bloco 0 gerados durante
//o processamento dos movimentos
Private aWizardBc  := aWizard
Private cFilSelBc  := cFilSel
Private cTabSpd    := cTabSped

Default cJobAux := ""

//Tratamento para que caso ocorra Erro durante o processamento não estoure na tela
//é exibida uma mensagem tratada do erro para o usuário final
Begin Sequence
	
	//No caso do Sped Fiscal apenas pode ser gerada uma filial por processamento, sendo assim, antes de iniciar a execução dos blocos
	//eu seto a filial onde ocorrera o processamento
	//cFilAnt := Substr( cFilSelBc, 2, 2 )
	
	//Array com as informações a serem geradas na tabela compartilhada
	//Filial + Data Inicio + Data Final + Bloco + Sequencializador
	aInfoGrv := { cFilAnt , DToS( aWizardBc[1,1] ), DToS( aWizardBc[1,2] ), "C", 0 }
	
	
	//Registro C100
	cStrTxt := ""
	BlocoC( aWizardBc, cFilSelBc, @cStrTxt, "C100", @lGerC001 )

	//Registro C300
	cStrTxt := ""   
	BlocoC( aWizardBc, cFilSelBc, @cStrTxt, "C300", @lGerC001 )
	
	//Registro C400
	cStrTxt := ""   
	BlocoC( aWizardBc, cFilSelBc, @cStrTxt, "C400", @lGerC001 )   

	//Caso Não seja do Convenio 9515 ICMS
	If !lConv115
		
		//Registro C500	
		cStrTxt := ""
		BlocoC( aWizardBc, cFilSelBc, @cStrTxt, "C500", @lGerC001 )	   
		
		//Registro C600
		cStrTxt := ""
		BlocoC( aWizardBc, cFilSelBc, @cStrTxt, "C600", @lGerC001 )
		 
	Else	
		//Registro C700
		cStrTxt := ""
		BlocoC( aWizardBc, cFilSelBc, @cStrTxt, "C700", @lGerC001 )
			 
	EndIf
	
	//Registro C800
	cStrTxt := ""
	BlocoC( aWizardBc, cFilSelBc, @cStrTxt, "C800", @lGerC001 ) 
	
	//Tratamento para quando nao existirem informacoes para o Bloco C
	If !lGerC001
		cStrTxt := ""
		RegC001( cStrTxt, "1" ) 
	EndIf
	
	//Totalizacao dos Registros 
	For nlI := 1 To Len( aTotRegC )
		nTotReg += aTotRegC[nlI][2]
	Next           
	
	//Registro C990
	Reg990Spd( "C", cTabSped, cFilSel, aWizard )                   
	
	//Restauro a Filial salva no inicio do processamento
	cFilAnt	:=	cFilBkp 

Recover
	lFound := .F. 
		
End Sequence

//Tratamento para quando ocorrer erros durante o processamento
ErrorBlock( oError )

If !lFound
	//Status 9 - Indico Que ocorreu Erro no processamento
	PutGlbValue( cJobAux , "9" )
	GlbUnlock()
	
Else
	//Status 1 - Indico que o bloco foi encerrado corretamente para processamento Mult Thread
	PutGlbValue( cJobAux , "1" )
	GlbUnlock()

	//Altera o Status da tabela de controle para 2, indicando que o bloco foi processado
	xTafCtlObr( "2", "C", aWizardBc, cFilSelBc, , "TAFGERCTL", "SPEDFIS" )	
	
EndIf
			
Return ( Nil )              

//-------------------------------------------------------------------
/*{Protheus.doc} BlocoC

Realiza a Geracao do Bloco C

@Param	aWizardBc     -> Wizard de Geracao
		cFilSelBc     -> Filiais para geração
		cStrTxt     -> String para gravacao do Registro 				
		cBlocGer    -> Bloco de Geracao que sera Emitido      
		lGerC001    -> Flag para verificar se ja foi gerado o registro C001
		lConv115    -> Informa se a empresa se Enquadra no Convenio  
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 10/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BlocoC( aWizardBc, cFilSelBc, cStrTxt, cBlocGer, lGerC001, lConv115 )  

Local cStrTxt02   := ""   
Local cStrTxt03   := ""       
Local cStrTxt04   := ""

Local cFilBkp     := ""
Local cDtEmiss    := ""
Local cDtEntSai   := "" 
Local cDesComp    := ""  
Local cCodEqp     := "" 
Local cDtMovto    := ""  
Local cCodTot     := "" 
Local cCodClass   := "" 
Local cIndRec     := ""
Local cCodPar     := ""  
Local cCodInf     := ""
Local cCodObs     := ""  
Local cIndFrt     := ""

Local cChvNf      := "" 
Local cChvIte     := ""

Local cChvC495    := ""
Local cChvC600    := "" 
Local cChvC700    := ""
Local cChvC790    := "" 
Local cChvC800    := ""
Local cChvC850    := ""  
Local cChvC860    := ""
Local cChvC890    := ""

Local cNumIni	  := ""
Local cNumFin     := ""  
Local cDtIni      := ""
Local cDtFin      := "" 
Local cCstIcms    := ""
Local cSerie      := ""

Local lC490Cons   := .F.   
Local lC495Cons   := .F.
Local lC700Cons   := .F.
Local lC800Cons   := .F.

Local cMvUF :=  Alltrim( GetNewPar( "MV_TAFUF", "SP" ) )

Local nPosC490  := 0
Local nPosC495  := 0
Local nPosC590  := 0
Local nPosC610  := 0  
Local nPosC690  := 0
Local nPosC790  := 0   
Local nPosC791  := 0   
Local nPosC190  := 0


Local nContNFN  := 0
Local nContNFC  := 0
Local nVlOperIt := 0
Local nVLPIS		:= 0
Local nVLCOF		:= 0
Local nVLICMS 	:= 0
local nVLPISST 	:= 0
Local nVLCOFST 	:= 0

Local nX			:=	0
Local nPos			:=	0

Local aNF         := {} 
Local aItensNF    := {}   
Local aAux        := {}
Local aTrib       := { 0, 0, 0, 0, 0, 0, 0, 0, 0, "", "", 0, 0, 0, 0, "", 0, 0, 0, 0, 0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0 }                                              	    
Local aTribNF     := { 0, 0, 0, 0, 0, 0, 0, 0, 0, "", "", 0, 0, 0, 0, "", 0, 0, 0, 0, 0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0 }                                              	    
                      
Local aTotRegC300 := {} 
Local aRegC190    := {}
Local aRegC390    := {}
Local aRegC320    := {}
Local aRegC321    := {}  
Local aRegC460    := {}
Local aRegC470    := {}   
Local aRegC490    := {}  
Local aRegC495    := {}  
Local aRegC500    := {}
Local aRegC510    := {}  
Local aRegC590    := {}     
Local aRegC610    := {}  
Local aRegC690    := {}
Local aRegC700    := {}
Local aRegC790    := {}        
Local aRegC791    := {}  
Local aRegC800    := {}     
Local aRegC850    := {}     
Local aRegC860    := {}

Local aParam      := Array( 3 )

Local lNfCanc     := .F.

Local cAliasC32   := "C32"   
Local cAliasC0K   := "C0K"   
Local cAliasC1H   := "C1H"
Local cAliasC3Q   := "C3Q"  
Local cAliasC21   := "C21"    
Local cAliasC2C   := "C2C"
Local cAliasC3R   := "C3R"

Local cAliasC100  := GetNextAlias()    
Local cAliasC300  := GetNextAlias()  
Local cAliasC401  := GetNextAlias()  
Local cAliasC402  := GetNextAlias()  
Local cAliasC403  := GetNextAlias()  
Local cAliasC500  := GetNextAlias()  
Local cAliasC600  := GetNextAlias()  
Local cAliasC700  := GetNextAlias()  
Local cAliasC800  := GetNextAlias()  
Local cDtFinPer   := Dtos(aWizardBc[1][2])   
		        
//Realiza a Geracao do Registro C100 e Filhos
If cBlocGer == "C100"	
        								
	//Executa a Query para geracao dos registros
	A117QrySpC( cAliasC100, aWizardBc, "C100", cFilSelBc )     
    
    cFilBkp := cFilAnt

    While !(cAliasC100)->( Eof() )                                         
        	          
	    cFilAnt := (cAliasC100)->C20_FILIAL        	                  	    	    		
	    
	    If !lGerC001
			RegC001( cStrTxt, "0" ) 
			
			lGerC001 := .T.
		EndIf
		
		//Verifica se as Notas sao do Tipo Notas Fiscais Canceladas/   
		//Cancelada Extemporaneo/ NFe Denegada Inutilizada Nao Devem   
		//ser gerados Filhos                                           	    	
	    lNfCanc := (cAliasC100)->C02_CODIGO == "02" .Or. (cAliasC100)->C02_CODIGO == "03" .Or. ;
				   (cAliasC100)->C02_CODIGO == "04" .Or. (cAliasC100)->C02_CODIGO == "05"		     							   
		    			
		    			
		//Trato Campos de Data para Geracao dos Registros
		cDtEmiss  := Right( (cAliasC100)->C20_DTDOC, 2 ) + SubStr( (cAliasC100)->C20_DTDOC, 5, 2 ) + Left( (cAliasC100)->C20_DTDOC, 4 )
		cDtEntSai := Right( (cAliasC100)->C20_DTES, 2 ) + SubStr( (cAliasC100)->C20_DTES, 5, 2 ) + Left( (cAliasC100)->C20_DTES, 4 )				   
		
		cCodObs := ""
		
		If (cAliasC2C)->( MsSeek( xFilial(cAliasC2C) + (cAliasC100)->C20_CHVNF ) )
			If (cAliasC3R)->( MsSeek( xFilial(cAliasC3R) + (cAliasC2C)->C2C_CODOBS ) )
				cCodObs := 	(cAliasC3R)->(C3R_CODIGO )			
			EndIf					
		EndIf	
							
		//Neste momento gravo as informacoes da NF que esta sendo processada para
		//abaixo realizar a emissao dos registros do bloco C100 e filhos
		
		If (cAliasC100)->C01_CODIGO == '55'			 
			cSerie := StrZero( val( (cAliasC100)->C20_SERIE),3)			
		Else
			cSerie := (cAliasC100)->C20_SERIE
		EndIf		
		         
		aNF := {}
		Aadd ( aNF, {})				
		aAdd ( aNF[1], (cAliasC100)->C20_CHVNF  )   //01 - Chave da NF
		aAdd ( aNF[1], (cAliasC100)->C30_NUMITE )   //02 - Numero do Item
		aAdd ( aNF[1], (cAliasC100)->C20_INDOPE )   //03 - Indicador de Operacao
		aAdd ( aNF[1], (cAliasC100)->C20_INDEMI )   //04 - Indicador de Emissao
		aAdd ( aNF[1], (cAliasC100)->C01_CODIGO )   //05 - Modelo da NF
		aAdd ( aNF[1], (cAliasC100)->C02_CODIGO )   //06 - Situacao da NF
		aAdd ( aNF[1], cSerie  )  					 //07 - Serie da NF
		aAdd ( aNF[1], (cAliasC100)->C20_NUMDOC )   //08 - Numero da NF
		aAdd ( aNF[1], allTrim( (cAliasC100)->C20_CHVELE ) )   //09 - Chave Eletronica da NF		
		aAdd ( aNF[1], (cAliasC100)->( C1H_CODPAR ) ) //10 - Codigo do PArticipante
		aAdd ( aNF[1], cDtEmiss  )					 //11 - Data de Emissao               	 
		aAdd ( aNF[1], cDtEntSai )					 //12 - Data de Entrada/Saida               	 
		aAdd ( aNF[1], (cAliasC100)->C20_VLDOC  )   //13 - Valor do Documento

		 //Tratamento para geracao do Indicador de pagamento
		 //conforme layout do Sped Fiscal		 
		 If DToS( aWizardBc[01][01] ) >= "20120701"
		 	If AllTrim((cAliasC100)->C20_INDPAG ) $ ( "2|9" )
		 			aAdd ( aNF[1], "2" )   									  //14 - Indicador de Pgto
		 	Else
		 		aAdd ( aNF[1], AllTrim((cAliasC100)->C20_INDPAG ) )   //14 - Indicador de Pgto
		 	EndIf	  		 		 
		 Else
		 	If AllTrim((cAliasC100)->C20_INDPAG ) $ ( "2|9" )
		 			aAdd ( aNF[1], "9" )   									  //14 - Indicador de Pgto
		 	Else
		 		aAdd ( aNF[1], AllTrim((cAliasC100)->C20_INDPAG ) )   //14 - Indicador de Pgto
		 	EndIf		 
		 EndIf
		 
		aAdd ( aNF[1], (cAliasC100)->C20_VLDESC )   //15 - Valor do Desconto
		aAdd ( aNF[1], (cAliasC100)->C20_VLABNT )   //16 - Valor Abatimento/Nao tributado       
		aAdd ( aNF[1], (cAliasC100)->C20_VLMERC )   //17 - Valor Total de Mercadorias
		
		If DToS( aWizardBc[01][01] ) >= "20120101"
			Do Case
				Case Alltrim((cAliasC100)->C0X_CODIGO) == "0" //Por conta de terceiros
				    cIndFrt := "2"
				Case Alltrim((cAliasC100)->C0X_CODIGO) == "1" //Por conta do emitente
					cIndFrt := "0"
				Case Alltrim((cAliasC100)->C0X_CODIGO) == "2" //Por conta do destinatário
					cIndFrt := "1"
				Case Alltrim((cAliasC100)->C0X_CODIGO) == "9" //Sem cobrança de frete.
					cIndFrt := "9"
			EndCase
			aAdd ( aNF[1], cIndFrt )
		Else
			aAdd ( aNF[1], (cAliasC100)->C0X_CODIGO )   //18 - Indicador do Frete
		EndIF
		
		aAdd ( aNF[1], (cAliasC100)->C20_VLRFRT )   //19 - Valor do Frete
		aAdd ( aNF[1], (cAliasC100)->C20_VLRSEG )   //20 - Valor do Seguro
		aAdd ( aNF[1], (cAliasC100)->C20_VLOUDE )	  //21 - Valor de Outras Despesas	    
		aAdd ( aNF[1], (cAliasC100)->C20_FILIAL )	  //22 - Filial

		aTribNF := { 0, 0, 0, 0, 0, 0, 0, 0, 0, "", "", 0, 0, 0, 0, "", 0, 0, 0, 0, 0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0 }                                              	    
				    		                		
		//Neste momento realizo o While pela Chave da NF
		While !(cAliasC100)->( Eof() )	.And. aNf[1][1] == (cAliasC100)->C20_CHVNF 	    	    										   		                                                                                              		   				
            	            		      
			//Zero Array com Informacoes dos tributos referentes ao item da NF
			aTrib     := { 0, 0, 0, 0, 0, 0, 0, 0, 0, "", "", 0, 0, 0, 0, "", 0, 0, 0, 0, 0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0 }                                              	    
							
			//Por se tratar de um campo Memo, deve-se retornar na query o RECNO e atraves
			//do Goto posicionar na tabela fisica para obter a informacao                
			cDesComp  := " "
			If (cAliasC100)->C30REC > 0      
				DbSelectArea("C30")
				C30->(MsGoto((cAliasC100)->C30REC))
				cDesComp := STRTRAN(C30->C30_DESCRI, CRLF, "")         
				DbSelectArea(cAliasC100)
			EndIf
	        
	       if empty( cDesComp )
	       	cDesComp := alltrim( (cAliasC100)->C1L_DESCRI )
	       endif
	        
			//Neste momento gravo as informacoes dos itens da NF que sera processada para
			//abaixo realizar a emissao dos registros filhos                             		            
			aItensNF := {}
			
			Aadd ( aItensNF, {})				
			aAdd ( aItensNF[1],  (cAliasC100)->C30_NUMITE ) //01 - Numero do Item
			aAdd ( aItensNF[1],  (cAliasC100)->( C1L_CODIGO ) ) //02 - Codigo do Item
			aAdd ( aItensNF[1],  cDesComp )                  //03 - Descricao Complementar do Item
			aAdd ( aItensNF[1],  (cAliasC100)->C30_QUANT  ) //04 - Quantidade do Item						
			aAdd ( aItensNF[1],  Right( Alltrim( (cAliasC100)->C1J_CODIGO),6) ) //05 - Codigo da Unidade de Medida
			aAdd ( aItensNF[1],  (cAliasC100)->C30_VLOPER )  //06 - Valor da Operacao
			aAdd ( aItensNF[1],  (cAliasC100)->C30_VLDESC ) //07 - Valor do Desconto						
			aAdd ( aItensNF[1],  (cAliasC100)->C30_INDMOV ) //08 - Indicador de Movimento
			aAdd ( aItensNF[1],  (cAliasC100)->C0Y_CODIGO ) //09 - CFOP
			aAdd ( aItensNF[1],  Alltrim( (cAliasC100)->C1N_CODNAT ) ) //10 - Codigo da Natureza da Operacao	 											
			aAdd ( aItensNF[1],  (cAliasC100)->C30_INDAPU ) //11 - Indicador de Apuracao
			aAdd ( aItensNF[1],  (cAliasC100)->( C1O_CODIGO ) ) //12 - Codigo da Conta Contabil								
			aAdd ( aItensNF[1],  (cAliasC100)->C3U_CODIGO ) //13 - Codigo Selo IPI								
			aAdd ( aItensNF[1],  (cAliasC100)->C30_QTDSEL ) //14 - Quantidade Selo IPI														
			aAdd ( aItensNF[1],  (cAliasC100)->C30_QTDPAD ) //15 - Quant Pad																	
			aAdd ( aItensNF[1],  (cAliasC100)->C30_VLUNID ) //16 - Valor Unitario																	
			aAdd ( aItensNF[1],  (cAliasC100)->C3T_CODIGO ) //17 - Cod. Classe Enq IPI       	 
			aAdd ( aItensNF[1],  (cAliasC100)->C30_BSTORI ) //18 - BC ICMS/ST Origem         			
			aAdd ( aItensNF[1],  (cAliasC100)->C30_VSTREP ) //19 - Vlr ICMSST Origem        	 			
			aAdd ( aItensNF[1],  (cAliasC100)->C30_VSTCOM ) //20 - Vlr ICMSST Complementar  	 			
			aAdd ( aItensNF[1],  (cAliasC100)->C30_BCRETQ ) //21 - BC ICMS/ST Retido        	 			
			aAdd ( aItensNF[1],  (cAliasC100)->C30_VLRET  ) //22 - Vlr ICMSST Retido
			aAdd ( aItensNF[1],  (cAliasC100)->C30_VLRET  ) //23 - Vlr ICMSST Retido
			aAdd ( aItensNF[1],  (cAliasC100)->C30_TOTAL  ) //24 - Vlr Total Item
					   		
			//Preencher somente se o campo CST NF COMP esta preenchido
			If !Empty((cAliasC100)->(C14_CODIGO))    	 															
				aAdd ( aItensNF[1],  (cAliasC100)->( C03_CODIGO + C14_CODIGO )  )//23 - CST ICMS Para Notas Fiscais de Complemento
			Else
				aAdd ( aItensNF[1],  ''  )
			EndIf
																																																				
			//O retorno da Query Traz as informacoes a Nivel de tributos de Item, sendo assim     
			//tenho que realizar o While Abaixo para Concatenar os valores de tributos para o Item
			//da NF, estas informacaoes serao necessarias para a geracao dos blocos abaixo        
			While !(cAliasC100)->( Eof() )	.And. aNf[1][1] == (cAliasC100)->C20_CHVNF .And. aItensNf[1][1] == (cAliasC100)->C30_NUMITE
					
				//Funcao que realiza a Soma dos tributos por item
				A117GetTrib( cAliasC100, @aTrib )			    
				A117GetTrib( cAliasC100, @aTribNF )
				
				(cAliasC100)->(DbSkip())					
			EndDo 	 
            			
			//Neste primeiro momento realizarei a emissao dos itens da Nota Fiscal (C170)
			//e seus respectivos Filhos.                                          		  
			                                                     
			//Devem ser gerados apenas para NF que nao estiverem como Canceladas/        
			//Denegadas/Inutilizadas			                                                     
			If !lNfCanc					    				    								    			            			
				
				if Alltrim(aNF[1][5]) <> "65"
					RegC170( @cStrTxt02, aItensNF, aNf, aTrib )
				EndIF
				
				//Se o campo referente ao CST de ICMS para Notas Fiscais de Complemento              
				//nao estiver vazio, utilizo o mesmo para geracao do registro, caso contrario utilizo
				//o CST amarrado natabela C35 ( Tributo do Item )                                    			    
				If Empty( aTrib[10] ) 
					cCstIcms :=  Alltrim( aItensNF[1][25] )
				Else
					cCstIcms :=  Alltrim( aTrib[10] )  		
				EndIf			    
			    
				If Len( aRegC190 ) <= 0 .Or. ( nPosC190 := aScan( aRegC190, { |x| x[2] == cCstIcms .And. x[3] == aItensNF[1][9] .And. ;
																				    x[4] == aTrib[12] } ) ) <= 0 								
				   	
					aAdd ( aRegC190, {} )																		
					nPosC190 := Len( aRegC190 )
					
					aAdd ( aRegC190[nPosC190], "C190"    )       	//01 - REG
					aAdd ( aRegC190[nPosC190], cCstIcms )  		   //02 - CST_ICMS	 		
					aAdd ( aRegC190[nPosC190], aItensNF[1][9] )   //03 - CFOP
					aAdd ( aRegC190[nPosC190], aTrib[12] )         //04 - ALIQ_ICMS
					aAdd ( aRegC190[nPosC190], 0 )    				//05 - VL_OPR
					aAdd ( aRegC190[nPosC190], 0 )                 //06 - VL_BC_ICMS
					aAdd ( aRegC190[nPosC190], 0 )                 //07 - VL_ICMS
					aAdd ( aRegC190[nPosC190], 0 )		            //08 - VL_BC_ICMS_ST																						
					aAdd ( aRegC190[nPosC190], 0 )		            //09 - VL_ICMS_ST
					aAdd ( aRegC190[nPosC190], 0 )         			//10 - VL_RED_BC
					aAdd ( aRegC190[nPosC190], 0 )         			//11 - VL_IPI
					aAdd ( aRegC190[nPosC190], "" )						//12 - COD_OBS												
				
				EndIf      
				
				aRegC190[nPosC190][5]  += aItensNF[1][6]      		//05 - VL_OPR
				aRegC190[nPosC190][6]  += aTrib[1]            		//06 - VL_BC_ICMS   	
				aRegC190[nPosC190][7]  += aTrib[2]            		//07 - VL_ICMS
				aRegC190[nPosC190][8]  += aTrib[3]  		   		//08 - VL_BC_ICMS_ST																						
				aRegC190[nPosC190][9]  += aTrib[4]            		//09 - VL_ICMS_ST
				aRegC190[nPosC190][10] += aTrib[31]           		//10 - VL_RED_BC			    
				aRegC190[nPosC190][11] += aTrib[5]           		//10 - VL_RED_BC			    
							    
			EndIf        
													
	    EndDo  //Final Item da NF                                                                     
    		    	           				
    		    	           							    
		RegC100( aWizardBc, @cStrTxt, @cStrTxt02, @cStrTxt03, aNF, aTribNF, lNfCanc )
		RegC190( @cStrTxt02, aRegC190 )				 
	    	    
		//Neste momento agrupo os complementos da NF com os dados do   
		//item da NF para que sejam gerados na ordem correta no arquivo
	    cStrTxt := ( cStrTxt + cStrTxt02 + cStrTxt03 )  
	    
	    aInfoGrv[5]++	    
	    If !Empty( cStrTxt )
	    	WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv )
	    EndIf							                                                       
	    	    
	    cStrTxt   := ""
	    cStrTxt02 := ""     
	    cStrTxt03 := ""     
	    
	    aRegC190 := {}
	    	    														  
	EndDo // Final da Nota Fiscal
    (cAliasC100)->(DbCloseArea())    
    
    cFilAnt := cFilBkp

//Realiza a Geracao do Registro C300 e Filhos   
ElseIf cBlocGer == "C300"	
                        
	//Executa a Query para geracao dos registros
	A117QrySpC( cAliasC300, aWizardBc, "C300", cFilSelBc )     
	
    cFilBkp := cFilAnt    	

    While !(cAliasC300)->( Eof() )                                         
    
	    cFilAnt := (cAliasC300)->C20_FILIAL    	                  	    	    										   	

		If !lGerC001
			RegC001( cStrTxt, "0" ) 
			lGerC001 := .T.
		EndIf
			
		//Trato Campos de Data para Geracao dos Registros
		//Em formato de período MMAAAA
		cDtEmiss  := Right( (cAliasC300)->C20_DTDOC, 2 ) + SubStr( (cAliasC300)->C20_DTDOC, 5, 2 ) + SubStr( (cAliasC300)->C20_DTDOC, 3, 2 ) 
		
		//Em formato de data DDMMAAAA
		dDtEmiss  := Right( (cAliasC300)->C20_DTDOC, 2 ) + SubStr( (cAliasC300)->C20_DTDOC, 5, 2 ) + SubStr( (cAliasC300)->C20_DTDOC, 1, 4 ) 
		
		//Neste momento populo o array aTotRegC300 com os valores do periodo
		//para a geracao do registro C300                                   
		aTotRegC300 := {}
		Aadd ( aTotRegC300, {})	

		aAdd ( aTotRegC300[1], (cAliasC300)->C20_SERIE  )   //01 - Serie da NF 
		aAdd ( aTotRegC300[1], (cAliasC300)->C20_SUBSER )   //02 - SubSerie da NF
		aAdd ( aTotRegC300[1], cDtEmiss  )					 //03 - Data de Emissao              			 	 
		aAdd ( aTotRegC300[1], 0  ) 					     //04 - Valor do Documento          
		aAdd ( aTotRegC300[1], 0  ) 					     //05 - Valor do Pis por Registro C300          
		aAdd ( aTotRegC300[1], 0  ) 					     //06 - Valor do Cofins por registro C300
		aAdd ( aTotRegC300[1], (cAliasC300)->( C1O_CODIGO ) )   //07 - Codigo da Conta Contabil   
		aAdd ( aTotRegC300[1], 0 )  						 //08 - Valor Total das Mercadorias
		aAdd ( aTotRegC300[1], 0 )  						 //09 - Valor Total dos Descontos
		aAdd ( aTotRegC300[1], (cAliasC300)->C20_NUMDOC )   //10 - Numero da NF Inicial 
		aAdd ( aTotRegC300[1], (cAliasC300)->C20_CHVNF  )   //11 - Chave da NF
		aAdd ( aTotRegC300[1], ""  ) 						 //12 - Nota Fiscal Inicial
		aAdd ( aTotRegC300[1], ""  )   						 //13 - Nota Fiscal Final
														
		//Atualizo a Variavel de Doc Inicial e Final com o numero da primeira
		//nota fiscal modelo 02 encontrada                                   
		cNumIni := (cAliasC300)->C20_NUMDOC
		cNumFin := (cAliasC300)->C20_NUMDOC  
		
		//Monta Chave para geracao do Registro C300 considerando as 
		//quebras solicitadas pelo Layout                           
		While !(cAliasC300)->( Eof() )	.And. ( aTotRegC300[1][3] + aTotRegC300[1][1] + aTotRegC300[1][2] + aTotRegC300[1][7] ) ==  ;				
												( Right( (cAliasC300)->C20_DTDOC, 2 ) + SubStr( (cAliasC300)->C20_DTDOC, 5, 2 ) + SubStr( (cAliasC300)->C20_DTDOC, 3, 2 ) + C20_SERIE + C20_SUBSER + C1O_CODIGO ) 
		
																				
			//Atualiza a Chave do Array aNF de acordo com a NF que esta sendo executada
			aTotRegC300[1][10] := (cAliasC300)->C20_NUMDOC
			aTotRegC300[1][11] := (cAliasC300)->C20_CHVNF							
												
			//Tratamento para se verificar a Numeracao da Nota Fiscal Inicial so periodo
            If (cAliasC300)->C20_NUMDOC < cNumIni  
				cNumIni := (cAliasC300)->C20_NUMDOC
			EndIf 
							
			//Tratamento para se verificar a Numeracao da Nota Fiscal Final do Periodo
			If (cAliasC300)->C20_NUMDOC	 > cNumFin 
				cNumFin := (cAliasC300)->C20_NUMDOC
			EndIf 
														
			//Somente deve-se considerar o valor dos Documentos Fiscais com
			//situacao diferente de Cancelado                              
		    If (cAliasC300)->C02_CODIGO == "02" .And. 	SubStr( aWizardBc[2][2], 1, 1 ) == "B"	    		    	            		    		    											    													
			    RegC310( @cStrTxt02, aTotRegC300 )		   			    
			Else
			   aTotRegC300[1][4] += (cAliasC300)->C20_VLDOC							
			EndIf  	
			
			//Neste momento gravo as informacoes da NF que esta sendo processada para
			//abaixo realizar a emissao dos registros do bloco C350 e filhos         				
			aNF := {}
			Aadd ( aNF, {})				
			aAdd ( aNF[1], (cAliasC300)->C20_CHVNF  )   //01 - Chave da NF
			aAdd ( aNF[1], (cAliasC300)->C01_CODIGO )   //02 - Modelo da NF
			aAdd ( aNF[1], (cAliasC300)->C20_SERIE  )   //03 - Serie da NF 
			aAdd ( aNF[1], (cAliasC300)->C20_SUBSER )   //04 - SubSerie da NF
			aAdd ( aNF[1], (cAliasC300)->C20_NUMDOC )   //05 - Numero da NF Inicial 
			aAdd ( aNF[1], "" )    						 //06 - Numero da NF Final 			
			aAdd ( aNF[1], dDtEmiss  )					//07 - Data de Emissao              			 	 
			aAdd ( aNF[1], (cAliasC300)->C20_VLDOC  )   //08 - Valor do Documento          
			aAdd ( aNF[1], 0  ) 					     //09 - Valor do Pis por Registro C300          
			aAdd ( aNF[1], 0  ) 					     //10 - Valor do Cofins por registro C300
			aAdd ( aNF[1], (cAliasC300)->C1O_CODIGO )   //11 - Codigo da Conta Contabil   
			aAdd ( aNF[1], (cAliasC300)->C02_CODIGO )   //12 - Situacao do Documento Fiscal   			
			aAdd ( aNF[1], (cAliasC300)->C1H_CNPJ   )   //13 - CNPJ do Destinatario
			aAdd ( aNF[1], (cAliasC300)->C1H_CPF    )   //14 - CPF do Destinatario
			aAdd ( aNF[1], 0 )  						 //15 - Valor Total das Mercadorias
			aAdd ( aNF[1], 0 )  						 //16 - Valor Total dos Descontos
			aAdd ( aNF[1], 0  ) 					     //17 - Valor do Pis por NF
			aAdd ( aNF[1], 0  ) 					     //18 - Valor do Cofins por NF
			
			nContItNf := 1
																						
			//Neste momento zero a variavel responsavel por aglutinar os Valores
			//dos Itens da NF                                                   
			aTrib     := { 0, 0, 0, 0, 0, 0, 0, 0, 0, "", "", 0, 0, 0, 0, "", 0, 0, 0, 0, 0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0 }
			
			While !(cAliasC300)->( Eof() )	.And. ( aTotRegC300[1][3] + aTotRegC300[1][1] + aTotRegC300[1][2] + aTotRegC300[1][7] + aTotRegC300[1][11] ) ==  ;				
  	   											  ( Right( (cAliasC300)->C20_DTDOC, 2 ) + SubStr( (cAliasC300)->C20_DTDOC, 5, 2 ) + SubStr( (cAliasC300)->C20_DTDOC, 3, 2 )+ C20_SERIE + C20_SUBSER + C1O_CODIGO + C20_CHVNF  ) 																		
				
                                              	    								
				//Neste momento eu populo o array de Itens da Nota Fiscal 
				//com o item que sera processado no while abaixo          																
				aItensNF := {}
				Aadd ( aItensNF, {})				
				aAdd ( aItensNF[1], (cAliasC300)->C30_NUMITE ) //01 - Numero do Item				
				aAdd ( aItensNF[1], (cAliasC300)->C0Y_CODIGO ) //02 - CFOP
				aAdd ( aItensNF[1], (cAliasC300)->C30_VLOPER  ) //03 - Valor Total da Operacao
				aAdd ( aItensNF[1], (cAliasC300)->( C1L_CODIGO ) ) //04 - Codigo do Produto
				aAdd ( aItensNF[1], Right( Alltrim( (cAliasC300)->C1J_CODIGO ), 6 )) //05 - Codigo da Unidade de Medida
				aAdd ( aItensNF[1], (cAliasC300)->C30_QUANT  ) //06 - Quantidade
				aAdd ( aItensNF[1], (cAliasC300)->C30_VLRITE ) //07 - Valor Unitario do Item
				aAdd ( aItensNF[1], (cAliasC300)->C30_VLDESC ) //08 - Valor do Desconto
				aAdd ( aItensNF[1], (cAliasC300)->C30_TOTAL ) //08 - Valor do Desconto				 											
									
				//Atualizo o Total de Itens da NF com o total do Item em processamento
				aNf[1][15] += aItensNF[1][3]
				
				//Atualizo o Total de Desconto da NF 
				aNf[1][16] += aItensNF[1][8]					
							
				While !(cAliasC300)->( Eof() )	.And. ( aTotRegC300[1][3] + aTotRegC300[1][1] + aTotRegC300[1][2] + aTotRegC300[1][7] + aTotRegC300[1][11] + aItensNF[1][1] ) ==  ;				
														( Right( (cAliasC300)->C20_DTDOC, 2 ) + SubStr( (cAliasC300)->C20_DTDOC, 5, 2 ) + SubStr( (cAliasC300)->C20_DTDOC, 3, 2 )+ C20_SERIE + C20_SUBSER + C1O_CODIGO + C20_CHVNF + C30_NUMITE ) 				
				                     					    
					//Funcao que realiza a Soma dos tributos por item
					A117GetTrib( cAliasC300, @aTrib )			    
																
					(cAliasC300)->(DbSkip())									
											
				EndDo //Item da Nota Fiscal	  	 
				
				//Verifica se a Nota Fiscal nao eh cancelada
				If aNF[1][12] <> "02"				                                                                                                                   												
					
					If SubStr( aWizardBc[2][2], 1, 1 ) == "A"
						
						//Geracao do Registro C370						
						RegC370( @cStrTxt04, aItensNf )		   
					EndIf
					
					If Len( aRegC390 ) <= 0 .Or. ( nPosC390 := aScan( aRegC390, { |x| x[2] == aTrib[10] .And. x[3] == aItensNf[1][2] .And. ;
					                                                                    x[4] == aTrib[12] } ) ) <= 0 								
                        						
						aAdd (aRegC390, {})
						nPosC390 := Len( aRegC390 ) 
 					   
 						aAdd (aRegC390[nPosC390], "C390" ) 			//01 - REG  	 																			
 						aAdd (aRegC390[nPosC390], aTrib[10] ) 	    //02 - CST_ICMS
 						aAdd (aRegC390[nPosC390], aItensNf[1][2] ) //03 - CFOP
 						aAdd (aRegC390[nPosC390], aTrib[12] ) 	    //04 - ALIQ_ICMS
 						aAdd (aRegC390[nPosC390], 0 ) 		        //05 - VL_OPR
 						aAdd (aRegC390[nPosC390], 0 ) 		        //06 - VL_BC_ICMS
 						aAdd (aRegC390[nPosC390], 0 ) 		        //07 - VL_ICMS
 						aAdd (aRegC390[nPosC390], 0 ) 		        //08 - VL_RED_BC
 						aAdd (aRegC390[nPosC390], "" ) 		        //09 - COD_OBS 							 							 							 							 							 							 							 							
					EndIf                                                    
					
					aRegC390[nPosC390][5] += aItensNf[1][3]	   		//05 - VL_OPR
					aRegC390[nPosC390][6] := aTrib[1] 					//06 - VL_BC_ICMS
					aRegC390[nPosC390][7] := aTrib[2]  				//07 - VL_ICMS
					aRegC390[nPosC390][8] := aTrib[31] 		   		//08 - VL_RED_BC						
												
				EndIf  					
																																											
									
				//ATENCAO                                                                                                                                                     
				//Para geracao dos registros C320 e C321 foi necessaria a utilizacao            
				//de arrays pois deve-se aglutinar os valores por registro C300 e posteriormente
				//gerar os registros no Banco de dados.                                         
				//Sendo assim, para este caso foi criada a Relacao Pai/Filho pelo primeiro campo
				//do registro C321                                                              
														
				//Neste momento verifico se existe calculo de ICMS e o CFOP no item
				//que foi processado                                               
				If !Empty( aTrib[10] ) .And. !Empty( aItensNf[1][2] )				
																								
					//Neste Momento eu verifico se a Chave do registro CST_ICM + CFOP + ALQ_ICMS              
					//ja existe no array, se sim populo os valores, caso contrario realizo a inclusao do novo 
					//registro                                                                                
					If Len( aRegC320 ) <= 0 .Or. ( nPosC320 := aScan( aRegC320, { |x| x[2] == aTrib[10] .And. x[3] == aItensNf[1][2] .And.;
					                                                                    x[4] == aTrib[12] } ) ) <= 0 								
						aAdd (aRegC320, {})
						nPosC320 := Len( aRegC320 ) 
						
 						aAdd (aRegC320[nPosC320], "C320" ) 			//01 - REG  	 														
						aAdd (aRegC320[nPosC320], aTrib[10] ) 		//02 - CST_ICMS	 
						aAdd (aRegC320[nPosC320], aItensNf[1][2] ) //03 - CFOP
						aAdd (aRegC320[nPosC320], aTrib[12] )      //04 - ALIQ_ICMS
						aAdd (aRegC320[nPosC320], 0  )             //05 - VL_OPR
						aAdd (aRegC320[nPosC320], 0  )             //06 - VL_BC_ICMS
						aAdd (aRegC320[nPosC320], 0  )             //07 - VL_ICMS
						aAdd (aRegC320[nPosC320], 0  )             //08 - VL_RED_BC
						aAdd (aRegC320[nPosC320], "" ) 	            //09 - COD_OBS
					EndIf     
					
					If aNF[1][12] <> "02"						                  
						aRegC320[nPosC320][5] += aItensNf[1][3]	//05 - VL_OPR
						aRegC320[nPosC320][6] += aTrib[1] 			//06 - VL_BC_ICMS
						aRegC320[nPosC320][7] += aTrib[2]  		//07 - VL_ICMS
						aRegC320[nPosC320][8] += aTrib[31] 		//08 - VL_RED_BC
					EndIf
											    																		
					//Verifico se ja existe a chave COD_ITEM para o registro C321 
					If Len( aRegC321 ) <= 0 .Or. ( nPosC321 := aScan( aRegC321, { |x| x[1] == nPosC320 .And. x[3] == aItensNF[1][4] .And. ;
																						x[5] == aItensNF[1][5] } ) ) <= 0 								
													
						aAdd (aRegC321, {})
						nPosC321 := Len( aRegC321 ) 
						
				   		aAdd (aRegC321[nPosC321], nPosC320 ) 	    //01 - Chave de Relacionamento com o PAI
						aAdd (aRegC321[nPosC321], "C321" ) 		    //02 - REG  	 																											
						aAdd (aRegC321[nPosC321], aItensNF[1][4] ) //03 - COD_ITEM
						aAdd (aRegC321[nPosC321], 0 )     			//04 - QTD
						aAdd (aRegC321[nPosC321], aItensNF[1][5] ) //05 - UNID
						aAdd (aRegC321[nPosC321], 0 )     			//06 - VL_ITEM
						aAdd (aRegC321[nPosC321], 0 )     			//07 - VL_DESC
						aAdd (aRegC321[nPosC321], 0 )           	//08 - VL_BC_ICMS
						aAdd (aRegC321[nPosC321], 0 )           	//09 - VL_ICMS
						aAdd (aRegC321[nPosC321], 0 )           	//10 - VL_PIS
						aAdd (aRegC321[nPosC321], 0 )           	//11 - VL_COFINS      							 			 	 									 							 							 							 							 							 							
					EndIf                                                               

					If aNF[1][12] <> "02"												    
						aRegC321[nPosC321][4]  += aItensNF[1][6]  //04 - QTD
 						aRegC321[nPosC321][6]  += aItensNF[1][9]  //06 - VL_ITEM 						
 						aRegC321[nPosC321][7]  += aItensNF[1][8]  //07 - VL_DESC
 						aRegC321[nPosC321][8]  += aTrib[1]        //08 - VL_BC_ICMS
 						aRegC321[nPosC321][9]  += aTrib[2]        //09 - VL_ICMS
 						aRegC321[nPosC321][10] += aTrib[6]        //10 - VL_PIS
 						aRegC321[nPosC321][11] += aTrib[7]        //11 - VL_COFINS      							 			 	 									 							 							 							 							 							 							
 					EndIf	 																																						                   							
				EndIf			
										    				    					
			EndDo // Nota Fiscal									

			If aNF[1][12] <> "02"								
				//Atualizo o valor de Pis e Cofins do Registro para geracao do registro C300
				aTotRegC300[1][5] += aTrib[6]
				aTotRegC300[1][6] += aTrib[7]																																		    
            EndIf
                                         
			//Atualiza o Valor de Pis e Cofins para a NF
			aNF[1][17] += aTrib[6]
			aNF[1][18] += aTrib[7]						     				 
			
			//Verifica se a Nota Fiscal nao eh cancelada
			If aNF[1][12] <> "02" 			
				If SubStr( aWizardBc[2][2], 1, 1 ) == "A"	    		    	            		    		    											    				                                                                                                                    
					
					//Geracao do Registro C350
					RegC350( @cStrTxt03, @cStrTxt04, aNF, aRegC390 ) 
				EndIf								
			EndIf  				  
			
			//Zero Array Para Gravacao do Registro da Proxima Nota Fiscal
			aRegC390 := {} 				  					  								
			
	    EndDo // Chave do Registro C300 
	    		    
		//Atualiza o Array com as Informacoes de Nota Fiscal Inicial e Final 
		//para o periodo                                                     
	    aTotRegC300[1][12] := cNumIni
	    aTotRegC300[1][13] := cNumFin
	    
	    If SubStr( aWizardBc[2][2], 1, 1 ) == "B"	    		    	            		    		    											    
			
			//Geracao do Registro C300
		    RegC300( @cStrTxt, aTotRegC300, aItensNf, aTrib, aRegC320, aRegC321, cStrTxt02, lNfCanc )		   
	    EndIf
	    
		//Neste momento ordeno a String com os dados do registro C300 e os
		//dados do registro C310 gravados previamente                     
		If SubStr( aWizardBc[2][2], 1, 1 ) == "A"
	   		cStrTxt   := ( cStrTxt + cStrTxt02 + cStrTxt03 ) 
	 	Else 
	 		If SubStr( aWizardBc[2][2], 1, 1 ) == "C"  
	   			cStrTxt   := ( cStrTxt + cStrTxt02 )
	   		EndIf	    
	   	EndIf
	    
	    aInfoGrv[5]++
	    WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv )	                           
	    
   		cStrTxt   := ""
		cStrTxt02 := ""
		cStrTxt03 := ""
		cStrTxt04 := ""	
		    	    	    		    		    
		//Zero o Array de geracao do registro C320/C321 
	    aRegC320 := {}
	    aRegC321 := {}
	    					    	    		    			    		    		    		    
	EndDo	
	(cAliasC300)->(DbCloseArea())  
	
	cFilAnt := cFilBkp    	

//Realiza a Geracao do Registro C400 e Filhos	    
ElseIf cBlocGer == "C400"	 

	//Executa a Query para geracao dos registros
	A117QrySpC( cAliasC401, aWizardBc, "C400_1", cFilSelBc )                                        

    cFilBkp := cFilAnt    	
    	                  	    	    										   		
    While !(cAliasC401)->( Eof() )                                         
    
        cFilAnt := (cAliasC401)->C6F_FILIAL
         
		If !lGerC001
			RegC001( cStrTxt, "0" ) 
			lGerC001 := .T.
		EndIf
		
	    RegC400( @cStrTxt, cAliasC401 )
	    	
		//Guardo o Codigo do Equipamento ECF
		cCodEqp := (cAliasC401)->( C0W_CODIGO )                                         
    	
    	While !(cAliasC401)->( Eof() ) .And. cCodEqp == (cAliasC401)->( C0W_CODIGO )                                         
    		
    		RegC405( @cStrTxt, cAliasC401 )
    	        	    
			//Guardo a Data de Movimento da Reducao Z
    	    cDtMovto := (cAliasC401)->C6G_DTMOV
    	        	    
			//Somente gera-se os registros filhos se o valor Bruto for maior do que 0
    	    If (cAliasC401)->C6G_VLBRU > 0 
	      	     While !(cAliasC401)->( Eof() ) .And. cCodEqp == (cAliasC401)->( C0W_CODIGO ) .And. cDtMovto ==  (cAliasC401)->C6G_DTMOV                                            	     
                    
					//Neste Momento Alimento o Array aParam com as informacoes da                                  
					//filial, codigo do ECF e data do Movimento que esta sendo processado,                         
					//assim sera realizada uma nova query para buscar as informacoes de "Totalizadores Parciais" e 
					//"Itens do Resumo Movimento Diario" / "Nota Fiscal e Respectivos Filhos                       
					aParam[1] := (cAliasC401)->C6F_FILIAL
					aParam[2] := (cAliasC401)->C6F_ID
				    aParam[3] := (cAliasC401)->C6G_DTMOV

					 //Executa a Query para geracao dos registros do Bloco C410 
					 A117QrySpC( cAliasC402, aWizardBc, "C400_4", cFilSelBc, aParam )                                        		      	 	    
					 
					 If (cAliasC402)->(!Eof())
					 
				 		 RegC410( @cStrTxt, cAliasC402 )
						 
						 (cAliasC402)->(DbSkip())
					 EndIf					 					 
					 (cAliasC402)->(DbCloseArea())
					 						
					 //Executa a Query para geracao dos registros do Bloco C420 / C425 
					 A117QrySpC( cAliasC402, aWizardBc, "C400_2", cFilSelBc, aParam )                                        		      	 	    
			 					 					 
					 While (cAliasC402)->(!Eof()) 

						RegC420( @cStrTxt, cAliasC402 )
												
						//Guardo o Codigo do Totalizador
						cCodTot := (cAliasC402)->( C6D_CODIGO )
						    
					    //Mesmo que nao seja gerado o registro C425 o laco deve ser processado para nao repetir a geracao
					    //do C425 				    		    	            		    		    											    													
						While (cAliasC402)->(!Eof()) .And. cCodTot == (cAliasC402)->( C6D_CODIGO )
                            
							If SubStr( aWizardBc[2][2], 1, 1 ) == "B"	                            
                            RegC425( @cStrTxt, cAliasC402 )
                         EndIf															
  							(cAliasC402)->(DbSkip())
						EndDo  //Laco do Resumo de Itens do Movimento Diario												
																	 	 
					 EndDo //Laco dos Totalizadores Parciais Reducao Z              
					 (cAliasC402)->(DbCloseArea())
					 
					//Executa a Query para geracao dos registros do Bloco C490 
					A117QrySpC( cAliasC403, aWizardBc, "C400_7", cFilSelBc, aParam )                                        		      	 	    								 
																		
					//Caso na Reducao Z (Consolidada) exista o cadastro                    
					//do REGC490 buscamos as informacoes de lah ( Tabela C7E), caso       
			       //contrario realizamos a geracao do registro manualmente.             
					If  (cAliasC403)->(!Eof())
						
						lC490Cons := .T.            

						While (cAliasC403)->(!Eof())						

							aAdd ( aRegC490, {})																		
							nPosC490 := Len( aRegC490 )
							 
	                     aAdd ( aRegC490[nPosC490], "C490" )					   				     //01 - REG
	                     aAdd ( aRegC490[nPosC490], '0'+(cAliasC403)->C14_CODIGO )				 //02 - CST_ICMS
							aAdd ( aRegC490[nPosC490], (cAliasC403)->C0Y_CODIGO )	  				 //03 - CFOP
							aAdd ( aRegC490[nPosC490], (cAliasC403)->C7E_ALIQ )  					 //04 - ALIQ_ICMS
							aAdd ( aRegC490[nPosC490], (cAliasC403)->C7E_VLOPR )               	 //05 - VL_OPR
							aAdd ( aRegC490[nPosC490], (cAliasC403)->C7E_VLBC )	                 	 //06 - VL_BC_ICMS
							aAdd ( aRegC490[nPosC490], (cAliasC403)->C7E_VL ) 	                   //07 - VL_ICMS
							aAdd ( aRegC490[nPosC490], StrTran( (cAliasC403)->( C3R_CODIGO ), CRLF, "" ) )  //08 - COD_OBS																		
																		 																
							(cAliasC403)->(DbSkip())
						EndDo               						
                     EndIf                  
					(cAliasC403)->(DbCloseArea())					             
					
					//Executa a Query para geracao dos registros do Bloco C490 
					A117QrySpC( cAliasC403, aWizardBc, "C400_5", cFilSelBc, aParam )                                        		      	 	    								 
																		
					//Caso na Reducao Z exista o cadastro do REGC490 buscamos as           
					//informacoes de lah ( Tabela C7G), caso contrario realizamos a geracao
					//do registro manualmente.                                             
					If  (cAliasC403)->(!Eof()) .And. !lC490Cons
						
						lC490Cons := .T.            
						
						While (cAliasC403)->(!Eof())						

							aAdd ( aRegC490, {})																		
							nPosC490 := Len( aRegC490 )
							 
	                        aAdd ( aRegC490[nPosC490], "C490" )					   				 //01 - REG
	                        aAdd ( aRegC490[nPosC490], '0'+(cAliasC403)->C14_CODIGO )  		 //02 - CST_ICMS
							aAdd ( aRegC490[nPosC490], (cAliasC403)->C0Y_CODIGO )  				 //03 - CFOP
							aAdd ( aRegC490[nPosC490], (cAliasC403)->C7G_ALQICM )  				 //04 - ALIQ_ICMS
							aAdd ( aRegC490[nPosC490], (cAliasC403)->C7G_VLOPR )                //05 - VL_OPR
							aAdd ( aRegC490[nPosC490], (cAliasC403)->C7G_BCICMS )               //06 - VL_BC_ICMS
							aAdd ( aRegC490[nPosC490], (cAliasC403)->C7G_VLICMS )               //07 - VL_ICMS
							aAdd ( aRegC490[nPosC490], StrTran( (cAliasC403)->( C3R_CODIGO ), CRLF, "" ) ) //08 - COD_OBS																		
																		 																
							(cAliasC403)->(DbSkip())
						Enddo               						
                    EndIf                  
					(cAliasC403)->(DbCloseArea())					                      
                     		
					 //Executa a Query para geracao dos registros do Bloco C460 / C470 / C490 
					 A117QrySpC( cAliasC402, aWizardBc, "C400_3", cFilSelBc, aParam )                                        		      	 	    					
		      	         
		      	                   
					While (cAliasC402)->(!Eof())
					  						 					 
					     cChvNf := (cAliasC402)->( C6I_CMOD + C6I_CODSIT + C6I_NUMDOC + C6I_DTEMIS ) 
						 
						 cDtEmiss  := Right( (cAliasC402)->C6I_DTEMIS , 2 ) + SubStr( (cAliasC402)->C6I_DTEMIS , 5, 2 ) + Left( (cAliasC402)->C6I_DTEMIS , 4 )
	                            
                         aRegC460 := {}
						 aAdd (aRegC460, {})
                            
                         aAdd ( aRegC460[1], "C460" ) 					 //01 - Reg
               			 aAdd ( aRegC460[1], (cAliasC402)->C01_CODIGO ) //02 - Modelo da NF
               			 aAdd ( aRegC460[1], (cAliasC402)->C02_CODIGO ) //03 - Situacao da NF
               			 aAdd ( aRegC460[1], (cAliasC402)->C6I_NUMDOC ) //04 - Numero do Documento Fiscal
               			 aAdd ( aRegC460[1], cDtEmiss                  )//05 - Data de Emissao do Documento Fiscal
               			 aAdd ( aRegC460[1], (cAliasC402)->C6I_VLDOC  ) //06 - Valor do Documento Fiscal
               			 aAdd ( aRegC460[1], 0 )                        //07 - Valor do PIS
               			 aAdd ( aRegC460[1], 0 )						 //08 - Valor do Cofins
               			 aAdd ( aRegC460[1], (cAliasC402)->C6I_CNPJ )   //09 - CPF/CNPJ
               			 aAdd ( aRegC460[1], StrTran( (cAliasC402)->C6I_NOME, CRLF, "" ) )   //10 - Nome do Adquirente               			               			
                   			
                   									 
						 While (cAliasC402)->(!Eof()) .And. cChvNf == (cAliasC402)->( C6I_CMOD + C6I_CODSIT + C6I_NUMDOC + C6I_DTEMIS )  
                                                        
							cChvIte := (cAliasC402)->( C1L_CODIGO ) 
							
	                        aRegC470 := {}
							aAdd (aRegC470, {})
	                            
	                        aAdd ( aRegC470[1], "C470" ) 											//01 - Reg    
	                        aAdd ( aRegC470[1], (cAliasC402)->( C1L_CODIGO ) )   		//02 - COD_ITEM
	                        aAdd ( aRegC470[1], (cAliasC402)->C6J_QTDE )                           //03 - QTD
	                        aAdd ( aRegC470[1], (cAliasC402)->C6J_QTDCAN )                         //04 - QTD_CANC
	                        aAdd ( aRegC470[1], Right( Alltrim( (cAliasC402)->( C1J_CODIGO ) ),6))        //05 - UNID
	                        aAdd ( aRegC470[1], (cAliasC402)->C6J_VLRITE )                         //06 - VL_ITEM
	                        aAdd ( aRegC470[1], "" )                                                //07 - CST_ICMS
	                        aAdd ( aRegC470[1], (cAliasC402)->C0Y_CODIGO )                          //08 - CFOP
	                        aAdd ( aRegC470[1], "" )    						                     //09 - ALIQ_ICMS
	                        aAdd ( aRegC470[1], 0 )                                                 //10 - VL_PIS
	                        aAdd ( aRegC470[1], 0 )  	      		                                 //11 - VL_COFINS                    
							
							
							While (cAliasC402)->(!Eof()) .And. cChvNf == (cAliasC402)->( C6I_CMOD + C6I_CODSIT + C6I_NUMDOC + C6I_DTEMIS )  .And. ;
							       cChvIte == (cAliasC402)->( C1L_CODIGO ) 								
																					                                                 		        					                           	
								//Valores de ICMS    	
								If (cAliasC402)->C3S_CODIGO == "02"	   		  
																											
									//Caso na Reducao Z exista o cadastro de Registro Analitico do Movimento buscamos as   
									//informacoes de lah ( Tabela C7G), caso contrario realizamos a geracao                
									//do registro manualmente.                                                             
									If  !lC490Cons			
			                     	If Len ( aRegC490 ) <= 0 .Or. ( nPosC490 := aScan( aRegC490, { |x| x[2] == (cAliasC402)->( C03_CODIGO + C14_CODIGO ) .And. x[3] == (cAliasC402)->C0Y_CODIGO .And. ;
			                            												     x[4] == (cAliasC402)->C6K_ALQPRD .And. x[8] == (cAliasC402)->( C3R_FILIAL + C3R_CODIGO )} ) ) <= 0 
				                        
											aAdd ( aRegC490, {})																		
											nPosC490 := Len( aRegC490 )
											 
					                     aAdd ( aRegC490[nPosC490], "C490" )					   				     //01 - REG
					                     aAdd ( aRegC490[nPosC490], (cAliasC402)->( C03_CODIGO + C14_CODIGO ) ) //02 - CST_ICMS
											aAdd ( aRegC490[nPosC490], (cAliasC402)->C0Y_CODIGO )  				 //03 - CFOP
											aAdd ( aRegC490[nPosC490], (cAliasC402)->C6K_ALQPRD )  				 //04 - ALIQ_ICMS
											aAdd ( aRegC490[nPosC490], 0 )                         					 //05 - VL_OPR
											aAdd ( aRegC490[nPosC490], 0 )                         					 //06 - VL_BC_ICMS
											aAdd ( aRegC490[nPosC490], 0 )                         					 //07 - VL_ICMS
											aAdd ( aRegC490[nPosC490], StrTran( (cAliasC402)->( C3R_CODIGO ), CRLF, "" ) ) //08 - COD_OBS																		
			                         EndIf                                                                
										
				                      aRegC490[nPosC490][5] += (cAliasC402)->C6J_VLRITE 
			                          aRegC490[nPosC490][6] += (cAliasC402)->C6K_VLRBC
	       	                      aRegC490[nPosC490][7] += (cAliasC402)->C6K_VLRTRB
									EndIf
       	                            	        				   																																																											
									aRegC470[1][7] := (cAliasC402)->( C03_CODIGO + C14_CODIGO )
									aRegC470[1][9] := (cAliasC402)->C6K_ALQPRD      
																		
								//Valor de PIS								
								ElseIf (cAliasC402)->C3S_CODIGO == "06"																									
									aRegC470[1][10] += (cAliasC402)->C6K_VLRTRB   
																	
								//Valor do Cofins
								ElseIf (cAliasC402)->C3S_CODIGO == "07"								    								
									aRegC470[1][11] += (cAliasC402)->C6K_VLRTRB   
																										
								EndIf								
								(cAliasC402)->(DbSkip()) 
							EndDo  							    
							
							If SubStr( aWizardBc[2][2], 1, 1 ) == "A" .And. cMvUF <> "BA"
								RegC470( @cStrTxt02, aRegC470 )    
							EndIf
														
							//Somo valor de Pis e Cofins para a NF
							aRegC460[1][7] += aRegC470[1][10]
							aRegC460[1][8] += aRegC470[1][11]
							
						 EndDo     
						 
						 If SubStr( aWizardBc[2][2], 1, 1 ) == "A" .And. cMvUF <> "BA"						 						 						 
							 RegC460( @cStrTxt, aRegC460 )						 						 
						EndIf
						 						 						 						 						 						 						 						                  
						//Concateno a Informacao do Registro Gerados ate o C460 com 
						//os Itens da NF C470                                       
						cStrTxt := ( cStrTxt + cStrTxt02 )
						 			
						aInfoGrv[5]++
			    	    WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv )	     	    					 
			    	     
						cStrTxt   := ""
						cStrTxt02 := "" 
						 
						aRegC460 := {}
						 			    	    						 						 			    	     
					EndDo                         
					(cAliasC402)->(DbCloseArea())
					     	
					RegC490( @cStrTxt, aRegC490 )
					     
					aInfoGrv[5]++					     
					WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv )
					
					cStrTxt   := ""
					
					lC490Cons := .F.
					
					aRegC490  := {}							      	                                     
							      	     
		      	    (cAliasC401)->(DbSkip())
	      	     
	      	     //Laco da Reducao Z
	      	     EndDo 
    	     Else
   		   	    (cAliasC401)->(DbSkip())
    	     EndIf
    	      
		//Laco do Equipamento ECF    	                		
  		EndDo 
    EndDo                                   
	(cAliasC401)->(DbCloseArea()) 
	
	//Para o Estado da Bahia deve-se gerar o registro C495
	If cMvUF == "BA"
	
		 //Registro C495 Será Válido Até 31/12/2013	
		 If cDtFinPer < "20140101"  
		    
			 //Executa a Query para geracao dos registros do Bloco C495 (CONSOLIDADO) 
			 A117QrySpC( cAliasC403, aWizardBc, "C400_8", cFilSelBc )                                        		      	 	    										 	
			
    	     If  (cAliasC403)->(!Eof())

			 	lC495Cons := .T.		 		 
	       
	    	    While (cAliasC403)->(!Eof())                                                                                                                          
		    
					cChvC495 := (cAliasC403)->( C1L_FILIAL + C1L_CODIGO + Alltrim( Str( C7H_ALIQ ) ) + C1J_FILIAL + C1J_CODIGO ) 				 

					aAdd ( aRegC495, {})																		
					nPosC495 := Len( aRegC495 )
   		    
    		        aAdd ( aRegC495[nPosC495], "C495" )             							   	//01 - REG
        		     aAdd ( aRegC495[nPosC495], (cAliasC403)->C7H_ALIQ )                     	 	//02 - ALIQ_ICMS
	 		 		 aAdd ( aRegC495[nPosC495], (cAliasC403)->( C1L_CODIGO ) )       	//03 - COD_ITEM
	            	 aAdd ( aRegC495[nPosC495], 0 )                                                	//04 - QTD
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                	//05 - QTD_CANC
	           	 aAdd ( aRegC495[nPosC495], Right( Alltrim( (cAliasC403)->( C1J_CODIGO )), 6 ) )        //06 - UNID                        
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //07 - VL_ITEM
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //08 - VL_DESC
	         		 aAdd ( aRegC495[nPosC495], 0 )                                                 //09 - VL_CANC
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //10 - VL_ACMO
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //11 - VL_BC_ICMS
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //12 - VL_ICMS
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //13 - VL_ISEN
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //14 - VL_NT
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //15 - VL_ICMS_ST
                		
                			  
					While (cAliasC403)->(!Eof()) .And. cChvC495 == (cAliasC403)->( C1L_FILIAL + C1L_CODIGO + Alltrim( Str( C7H_ALIQ ) ) + C1J_FILIAL + C1J_CODIGO ) 				 
            
		           	 aRegC495[nPosC495][4]  +=  (cAliasC403)->C7H_QTD 			//04 - QTD
						aRegC495[nPosC495][5]  +=  (cAliasC403)->C7H_QTDCAN      	//05 - QTD_CANC                            			
		    	        aRegC495[nPosC495][7]  +=  (cAliasC403)->C7H_VLITEM 		//07 - VL_ITEM                           
		    	        aRegC495[nPosC495][8]  +=  (cAliasC403)->C7H_VLDESC      	//08 - VL_DESC                           
		       	     aRegC495[nPosC495][9]  +=  (cAliasC403)->C7H_VLCANC      	//09 - VL_CANC                         
		       	     aRegC495[nPosC495][10] +=  (cAliasC403)->C7H_VLACMO		//10 - VL_ACMO                          
		       	     aRegC495[nPosC495][11] +=  (cAliasC403)->C7H_VBCICM      	//11 - VL_BC_ICMS                         
   	        			aRegC495[nPosC495][12] +=  (cAliasC403)->C7H_VLICMS   	//12 - VL_ICMS                             
   	        		    aRegC495[nPosC495][15] +=  (cAliasC403)->C7H_VICMST   	//15 - VL_ICMS_ST		     
    		    	    aRegC495[nPosC495][13] +=  (cAliasC403)->C7H_VLISEN      	//13 - VL_ISEN                          
		           	 aRegC495[nPosC495][14] +=  (cAliasC403)->C7H_VLNT       	//14 - VL_NT                          
	                                                                                                                                                                
		   		  		(cAliasC403)->(DbSkip())
					EndDo 
				EndDo
		 	EndIf	

			 //se nao encontrar na tabela de consolidados (C7H), entao deve procurar na C6G
 		 	If !lC495Cons
				 //Executa a Query para geracao dos registros do Bloco C495 
				 A117QrySpC( cAliasC403, aWizardBc, "C400_6", cFilSelBc )                                        		      	 	    										 	
		 		 
				 While (cAliasC403)->(!Eof())                                                                                                                          
		 
					cChvC495 := (cAliasC403)->( C1L_FILIAL + C1L_CODIGO + Alltrim( Str( C6K_ALQPRD ) ) + C1J_FILIAL + C1J_CODIGO ) 				 

					aAdd ( aRegC495, {})																		
					nPosC495 := Len( aRegC495 )
   		    
    	    	    aAdd ( aRegC495[nPosC495], "C495" )             							   	//01 - REG
	        	    aAdd ( aRegC495[nPosC495], (cAliasC403)->C6K_ALQPRD )                         //02 - ALIQ_ICMS
    	       	 aAdd ( aRegC495[nPosC495], (cAliasC403)->( C1L_CODIGO ) )        //03 - COD_ITEM
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //04 - QTD
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //05 - QTD_CANC
	           	 aAdd ( aRegC495[nPosC495], Right( Alltrim( (cAliasC403)->( C1J_CODIGO )), 6 ) )        //06 - UNID                        
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //07 - VL_ITEM
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //08 - VL_DESC
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //09 - VL_CANC
    	        	aAdd ( aRegC495[nPosC495], 0 )                                                 //10 - VL_ACMO
        	    	aAdd ( aRegC495[nPosC495], 0 )                                                 //11 - VL_BC_ICMS
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //12 - VL_ICMS
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //13 - VL_ISEN
    	       	 aAdd ( aRegC495[nPosC495], 0 )                                                 //14 - VL_NT
	           	 aAdd ( aRegC495[nPosC495], 0 )                                                 //15 - VL_ICMS_ST
                		
                			  
					While (cAliasC403)->(!Eof()) .And. cChvC495 == (cAliasC403)->( C1L_FILIAL + C1L_CODIGO + Alltrim( Str( C6K_ALQPRD ) ) + C1J_FILIAL + C1J_CODIGO ) 				 
            
		           	 aRegC495[nPosC495][4]  +=  (cAliasC403)->C6J_QTDE 		  //04 - QTD
						 aRegC495[nPosC495][5]  +=  (cAliasC403)->C6J_QTDCAN      //05 - QTD_CANC                            			
		               aRegC495[nPosC495][7]  +=  (cAliasC403)->C6J_VLRITE      //07 - VL_ITEM                           
		            	 aRegC495[nPosC495][8]  +=  (cAliasC403)->C6J_VLDESC      //08 - VL_DESC                           
		            	 aRegC495[nPosC495][9]  +=  (cAliasC403)->C6J_VLCAN       //09 - VL_CANC                         
		               aRegC495[nPosC495][10] +=  (cAliasC403)->C6J_VLRACR      //10 - VL_ACMO                          
		               aRegC495[nPosC495][11] +=  (cAliasC403)->C6K_VLRBC       //11 - VL_BC_ICMS                         
            
			        	If (cAliasC403)->C3S_CODIGO == "02"
	            	    	aRegC495[nPosC495][12] +=  (cAliasC403)->C6K_VLRTRB   //12 - VL_ICMS                             
    	        	    Else
    	          	     aRegC495[nPosC495][15] +=  (cAliasC403)->C6K_VLRTRB   //15 - VL_ICMS_ST		     
	        	   		EndIf

	    	       	 aRegC495[nPosC495][13] +=  (cAliasC403)->C6K_VLISEN      //13 - VL_ISEN                          
		           	 aRegC495[nPosC495][14] +=  (cAliasC403)->C6K_VLOUT       //14 - VL_NT                          
	                                                                                                                                                                
	   			  		(cAliasC403)->(DbSkip())
					EndDo 
			 	EndDo		 
		 	EndIf
		 	(cAliasC403)->(DbCloseArea())
		 
			 RegC495( @cStrTxt, aRegC495 )
			 
			 aInfoGrv[5]++
			 WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv )							 

		Endif

	EndIf                               
	
	cFilAnt := cFilBkp
	
//Realiza a Geracao do Registro C500 e Filhos
ElseIf cBlocGer == "C500"	
        
	//Posiciono nas tabelas em que serao necessarios os seeks
	DbSelectArea(cAliasC0K)
	(cAliasC0K)->(DbSetOrder(4))  
	
	DbSelectArea( cAliasC1H )
	(cAliasC1H)->(DbSetOrder(5))	
	
	DbSelectArea(cAliasC32)		    
	(cAliasC32)->(DbSetOrder(1))  
		
	DbSelectArea( cAliasC3Q )
	(cAliasC3Q)->(DbSetOrder(3)) 
	
	DbSelectArea(cAliasC21)
	(cAliasC21)->(DbSetOrder(1))	
	
	DbSelectArea(cAliasC2C)
	(cAliasC2C)->(DbSetOrder(1))
	
	DbSelectArea(cAliasC3R)
	(cAliasC3R)->(DbSetOrder(3)) 
						
	//Executa a Query para geracao dos registros
	A117QrySpC( cAliasC500, aWizardBc, "C500", cFilSelBc )                                        

    cFilBkp := cFilAnt    	
        	                  	    	    										   		
    While !(cAliasC500)->( Eof() )                                         
    
        cFilAnt := (cAliasC500)->C20_FILIAL
              
		If !lGerC001
			RegC001( cStrTxt, "0" ) 
			lGerC001 := .T.
		EndIf
		                                                
		//Verifica se a Nota Fiscal eh Cancelada
	    lNfCanc := (cAliasC500)->C02_CODIGO == "02" .Or. (cAliasC500)->C02_CODIGO == "03"		
		
		cCodInf    := "" 
	    cCodObs   := ""
				    			
		//Trato Campos de Data para Geracao dos Registros
		cDtEmiss  := Right( (cAliasC500)->C20_DTDOC, 2 ) + SubStr( (cAliasC500)->C20_DTDOC, 5, 2 ) + Left( (cAliasC500)->C20_DTDOC, 4 )
		cDtEntSai := Right( (cAliasC500)->C20_DTES, 2 ) + SubStr( (cAliasC500)->C20_DTES, 5, 2 ) + Left( (cAliasC500)->C20_DTES, 4 )				   
                		             		
		If (cAliasC21)->( MsSeek( xFilial(cAliasC21) +  (cAliasC500)->C20_CHVNF ) )
			If (cAliasC3Q)->( MsSeek( xFilial(cAliasC3Q) + (cAliasC21)->C21_CODINF ) )
				cCodInf := (cAliasC3Q)->( C3Q_CODINF )	
			EndIf
		EndIf  
		
		If (cAliasC2C)->( MsSeek( xFilial(cAliasC2C) + (cAliasC500)->C20_CHVNF ) )
			If (cAliasC3R)->( MsSeek( xFilial(cAliasC3R) + (cAliasC2C)->C2C_CODOBS ) )
				cCodObs := 	(cAliasC3R)->( C3R_CODIGO )			
			EndIf					
		EndIf			
				
		aRegC500 := {}		        		
		aAdd ( aRegC500, {} )																		
		
		aAdd ( aRegC500[1], "C500" )        					//01 - REG
		aAdd ( aRegC500[1], (cAliasC500)->C20_INDOPE )	    	//02 - IND_OPER
		aAdd ( aRegC500[1], (cAliasC500)->C20_INDEMI )	    	//03 - IND_EMIT 						
		aAdd ( aRegC500[1], (cAliasC500)->( C1H_CODPAR ) )			//04 - COD_PART					
		aAdd ( aRegC500[1], (cAliasC500)->C01_CODIGO )	    	//05 - COD_MOD
		aAdd ( aRegC500[1], (cAliasC500)->C02_CODIGO )	    	//06 - COD_SIT
		aAdd ( aRegC500[1], (cAliasC500)->C20_SERIE )	   		//07 - SER
		aAdd ( aRegC500[1], (cAliasC500)->C20_SUBSER )	    	//08 - SUB

		If ((cAliasC500)->C01_CODIGO $ "06,55") 
		
			aAdd ( aRegC500[1], (cAliasC500)->C0L_CODIGO ) //09 - COD_CONS
		
		ElseIf ((cAliasC500)->C01_CODIGO $ "28,29")
		
			aAdd ( aRegC500[1], (cAliasC500)->C0O_CODIGO ) //09 - COD_CONS
		
		EndIf
		
		aAdd ( aRegC500[1], (cAliasC500)->C20_NUMDOC )			//10 - NUM_DOC
		aAdd ( aRegC500[1], cDtEmiss )		    				//11 - DT_DOC
		aAdd ( aRegC500[1], cDtEntSai )		    				//12 - DT_ES
		aAdd ( aRegC500[1], (cAliasC500)->C20_VLDOC )		   	//13 - VL_DOC
		aAdd ( aRegC500[1], (cAliasC500)->C20_VLDESC )		    //14 - VL_DESC
		aAdd ( aRegC500[1], (cAliasC500)->C2E_VLFORN )		   	//15 - VL_FORN
		aAdd ( aRegC500[1], (cAliasC500)->C2E_VSERNT )			//16 - VL_SERV_NT
		aAdd ( aRegC500[1], (cAliasC500)->C2E_VLTERC )			//17 - VL_TERC
		aAdd ( aRegC500[1], (cAliasC500)->C20_VLRDA )		   	//18 - VL_DA
		aAdd ( aRegC500[1], 0 )		    						//19 - VL_BC_ICMS
		aAdd ( aRegC500[1], 0 ) 		    					//20 - VL_ICMS
		aAdd ( aRegC500[1], 0 ) 		    					//21 - VL_BC_ICMS_ST
		aAdd ( aRegC500[1], 0 )		    						//22 - VL_ICMS_ST
		aAdd ( aRegC500[1], cCodInf )	    					//23 - COD_INF
		aAdd ( aRegC500[1], 0 )		    						//24 - VL_PIS
		aAdd ( aRegC500[1], 0 )		    						//25 - VL_COFINS
		aAdd ( aRegC500[1], (cAliasC500)->C2E_TPLIG )			//26 - TP_LIGACAO																																					
		aAdd ( aRegC500[1], (cAliasC500)->C0N_CODIGO )			//27 - COD_GRUPO_TENSAO	
			                        				
		//Monta Chave da NF para geracao do Registro C500
		cChvNf := (cAliasC500)->( C20_INDOPE + C20_INDEMI + C1H_FILIAL + C1H_CODPAR + C20_SERIE + C20_SUBSER + C20_NUMDOC + cDtEmiss )

		//Somente gero FIlhos para Nota Fiscais com Situacao Normal
		If !lNfCanc
		
														 
			While (cAliasC500)->( !Eof() ) .And. cChvNf == (cAliasC500)->( C20_INDOPE + C20_INDEMI + C1H_FILIAL + C1H_CODPAR + C20_SERIE + C20_SUBSER + C20_NUMDOC + cDtEmiss )
			    
			    cCodClass := ""
			    cIndRec   := ""  
			    cCodPar   := "" 
			    		    
				//Busca as Informacoes da Tabela C32 que nao eh retornada 
				//na query                                                
				If (cAliasC32)->(MsSeek( xFilial(cAliasC32) + ( (cAliasC500)->( C20_CHVNF + C30_NUMITE + C30_CODITE ) ) ) )
					
					If (cAliasC0K)->(MsSeek( xFilial(cAliasC0K) + (cAliasC32)->C32_CCLASS ) )
						cCodClass := (cAliasC0K)->C0K_CODIGO
					EndIf                                   
	
					If (cAliasC1H)->(MsSeek( xFilial(cAliasC1H) + (cAliasC32)->C32_CODPAR ) )
						cCodPar := (cAliasC1H)->( C1H_CODPAR )
					EndIf
					
					cIndRec := (cAliasC32)->C32_INDREC 
					
				EndIf
				
				aRegC510 := {}		    		    		   
				aAdd ( aRegC510, {} )																		
				
				aAdd ( aRegC510[1], "C510" )      						        //01 - REG  
				aAdd ( aRegC510[1], (cAliasC500)->C30_NUMITE  )               //02 - NUM_ITEM  
				aAdd ( aRegC510[1], (cAliasC500)->( C1L_CODIGO ) )                //03 - COD_ITEM
				aAdd ( aRegC510[1], cCodClass )                 			   //04 - COD_CLASS
				aAdd ( aRegC510[1], (cAliasC500)->C30_QUANT )                 //05 - QTD
				aAdd ( aRegC510[1], Right( Alltrim( (cAliasC500)->C1J_CODIGO ), 6 ) )                //06 - UNID
				aAdd ( aRegC510[1], (cAliasC500)->C30_TOTAL )                 //07 - VL_ITEM
				aAdd ( aRegC510[1], (cAliasC500)->C30_VLDESC )                //08 - VL_DESC
				aAdd ( aRegC510[1], "" )                 					   //09 - CST_ICMS
				aAdd ( aRegC510[1], (cAliasC500)->C0Y_CODIGO )                //10 - CFOP
				aAdd ( aRegC510[1], 0  )                 						//11 - VL_BC_ICMS
				aAdd ( aRegC510[1], 0  )                 						//12 - ALQ_ICMS
				aAdd ( aRegC510[1], 0  )                 						//13 - VL_ICMS
				aAdd ( aRegC510[1], 0  )                 						//14 - VL_BC_ICMS_ST
				aAdd ( aRegC510[1], 0  )                 						//15 - ALIQ_ST
				aAdd ( aRegC510[1], 0  )                 						//16 - VL_ICMS_ST
				aAdd ( aRegC510[1], cIndRec )             						//17 - IND_REC	
				aAdd ( aRegC510[1], cCodPar )             						//18 - COD_PART
				aAdd ( aRegC510[1], 0  )                 						//19 - VL_PIS
				aAdd ( aRegC510[1], 0  )                 						//20 - VL_COFINS
				aAdd ( aRegC510[1], StrTran( (cAliasC500)->( C1O_CODIGO ), CRLF, "" ) )   			    //21 - COD_CTA																																																					
				
				nVlOperIt := (cAliasC500)->C30_VLOPER 
										    													        
				//Busco Numero do Item para geracao do Registro C510
				cChvIte := (cAliasC500)->C30_NUMITE
													
				//Zero Array com Informacoes dos tributos referentes ao item da NF
				aTrib     := { 0, 0, 0, 0, 0, 0, 0, 0, 0, "", "", 0, 0, 0, 0, "", 0, 0, 0, 0, 0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0 }                                              	    			

				While (cAliasC500)->( !Eof() ) .And. cChvNf == (cAliasC500)->( C20_INDOPE + C20_INDEMI + C1H_FILIAL + C1H_CODPAR + C20_SERIE + C20_SUBSER + C20_NUMDOC + cDtEmiss ) .And. ;
				       cChvIte == (cAliasC500)->C30_NUMITE
				    
					A117GetTrib( cAliasC500, @aTrib )
		
					(cAliasC500)->(DbSkip())			
				EndDo //Laco do Tributo do Item	
				
				If Len( aRegC590 ) <= 0 .Or. ( nPosC590 := aScan( aRegC590, { |x| x[2] == aTrib[10] .And. x[3] == aRegC510[1][10] .And. x[4] == aTrib[12] } ) ) <= 0 								
				    
					aAdd ( aRegC590, {} )																		
					nPosC590 := Len( aRegC590 )
					
					aAdd ( aRegC590[nPosC590], "C590"    )       	//01 - REG
					aAdd ( aRegC590[nPosC590], aTrib[10] )         //02 - CST_ICMS
					aAdd ( aRegC590[nPosC590], aRegC510[1][10] )   //03 - CFOP
					aAdd ( aRegC590[nPosC590], aTrib[12] )         //04 - ALIQ_ICMS
					aAdd ( aRegC590[nPosC590], 0 )    				//05 - VL_OPR
					aAdd ( aRegC590[nPosC590], 0 )                 //06 - VL_BC_ICMS
					aAdd ( aRegC590[nPosC590], 0 )                 //07 - VL_ICMS
					aAdd ( aRegC590[nPosC590], 0 )		            //08 - VL_BC_ICMS_ST																						
					aAdd ( aRegC590[nPosC590], 0 )		            //09 - VL_ICMS_ST
					aAdd ( aRegC590[nPosC590], 0 )         			//10 - VL_RED_BC
					aAdd ( aRegC590[nPosC590], StrTran( cCodObs, CRLF, "" ) )			//11 - COD_OBS												
				
				EndIf      
				
				aRegC590[nPosC590][5]  += nVlOperIt		      		//05 - VL_OPR
				aRegC590[nPosC590][6]  += aTrib[1]            		//06 - VL_BC_ICMS
				aRegC590[nPosC590][7]  += aTrib[2]            		//07 - VL_ICMS
				aRegC590[nPosC590][8]  += aTrib[3]  			   		//08 - VL_BC_ICMS_ST																						
				aRegC590[nPosC590][9]  += aTrib[4]            		//09 - VL_ICMS_ST
				aRegC590[nPosC590][10] += aTrib[31]           		//10 - VL_RED_BC
																							
				aRegC510[1][9]  := aTrib[10]        				//09 - CST_ICMS
				aRegC510[1][11] += aTrib[1]         				//11 - VL_BC_ICMS
				aRegC510[1][12] := aTrib[12]        				//12 - ALQ_ICMS
				aRegC510[1][13] += aTrib[2]         				//13 - VL_ICMS
				aRegC510[1][14] += aTrib[3]         				//14 - VL_BC_ICMS_ST
				aRegC510[1][15] := aTrib[13]        				//15 - ALIQ_ST
				aRegC510[1][16] += aTrib[4]         				//16 - VL_ICMS_ST			
				aRegC510[1][19] += aTrib[6]         				//19 - VL_PIS
				aRegC510[1][20] += aTrib[7]         				//20 - VL_COFINS			
				
				aRegC500[1][19] += aRegC510[1][11]	 				//19 - VL_BC_ICMS
				aRegC500[1][20] += aRegC510[1][13]	 				//20 - VL_ICMS
				aRegC500[1][21] += aRegC510[1][14]	 				//21 - VL_BC_ICMS_ST
				aRegC500[1][22] += aRegC510[1][16]	 				//22 - VL_ICMS_ST
				aRegC500[1][24] += aRegC510[1][19]	 				//24 - VL_PIS
				aRegC500[1][25] += aRegC510[1][20]	 				//25 - VL_COFINS
			           			
				//Somente gera o C510 para operacoes de Saida
				If aRegC500[1][2] == "1" .And. SubStr( aWizardBc[2][2], 1, 1 ) == "A" 
					RegC510( @cStrTxt02,  aRegC510 ) 														
				EndIf
				
			EndDo //Laco do Item     
		
			If !( aRegC500[1][2] == "1" .And. SubStr( aWizardBc[2][2], 1, 1 ) == "B" )	
				RegC590( @cStrTxt03,  aRegC590 )
			EndIf
		Else                                                                                                                                                         
				
			//Quando a Nota Fiscal eh cancelada nao se pode gerar os registros
			//filhos, sendo assim ando com o While ate a proxima NF valida			
			    
			While (cAliasC500)->( !Eof() ) .And. cChvNf == (cAliasC500)->( C20_INDOPE + C20_INDEMI + C1H_FILIAL + C1H_CODPAR + C20_SERIE + C20_SUBSER + C20_NUMDOC + cDtEmiss )				
				(cAliasC500)->(DbSkip())			
			EndDo
		EndIf		                           
		
		If !(aRegC500[1][2] == "1" .And. SubStr( aWizardBc[2][2], 1, 1 ) == "B")
			RegC500( @cStrTxt,  aRegC500, lNfCanc ) 																		
		EndIf
		                 
		cStrTxt := ( cStrTxt + cStrTxt02 + cStrTxt03 )                                                                         				 																		
		
		aInfoGrv[5]++
		WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv )

		aRegC590  := {}
		
		cStrTxt   := ""
		cStrTxt02 := ""
		cStrTxt03 := ""	        		
		
    EndDo //Laco da NF
	(cAliasC500)->(DbCloseArea())    

    cFilAnt := cFilBkp

//Realiza a Geracao do Registro C600 e Filhos
ElseIf cBlocGer == "C600"

	//Posiciono nas tabelas em que serao necessarios os seeks
	DbSelectArea(cAliasC0K)
	(cAliasC0K)->(DbSetOrder(4))  
		
	DbSelectArea(cAliasC32)		    
	(cAliasC32)->(DbSetOrder(1)) 
	
	DbSelectArea(cAliasC2C)
	(cAliasC2C)->(DbSetOrder(1))
	
	DbSelectArea(cAliasC3R)
	(cAliasC3R)->(DbSetOrder(3)) 	 
	
	//Executa a Query para geracao dos registros
	A117QrySpC( cAliasC600, aWizardBc, "C600", cFilSelBc )                                        

    cFilBkp := cFilAnt    	
        	                  	    	    										   		
    While !(cAliasC600)->(Eof())                                         
                		                                                             
        cFilAnt := (cAliasC600)->C20_FILIAL

		If !lGerC001
			RegC001( cStrTxt, "0" ) 
			lGerC001 := .T.
		EndIf    
				        
		//Trato Campos de Data para Geracao dos Registros
		cDtEmiss  := Right( (cAliasC600)->C20_DTDOC, 2 ) + SubStr( (cAliasC600)->C20_DTDOC, 5, 2 ) + Left( (cAliasC600)->C20_DTDOC, 4 )
			        						            
		aRegC600 := {}
		aAdd ( aRegC600, {} )																		

		aAdd ( aRegC600[1], "C600" )  							//01 - REG
		aAdd ( aRegC600[1], (cAliasC600)->C01_CODIGO )		    //02 - COD_MOD
		aAdd ( aRegC600[1], (cAliasC600)->( C09_CODIGO + C07_CODIGO ) )         //03 - COD_MUN
		aAdd ( aRegC600[1], (cAliasC600)->C20_SERIE  )         //04 - SER
		aAdd ( aRegC600[1], (cAliasC600)->C20_SUBSER )         //05 - SUB
		aAdd ( aRegC600[1], (cAliasC600)->C0L_CODIGO )         //06 - COD_CONS
		aAdd ( aRegC600[1], 0  )		   						//07 - QTD_CONS	 					
		aAdd ( aRegC600[1], 0  )       					  	    //08 - QTD_CANC
		aAdd ( aRegC600[1], cDtEmiss )	       				    //09 - DT_DOC
		aAdd ( aRegC600[1], 0  )							    //10 - VL_DOC
		aAdd ( aRegC600[1], 0  )		   						//11 - VL_DESC		
		aAdd ( aRegC600[1], 0  )        						//12 - CONS  
		aAdd ( aRegC600[1], 0  )        						//13 - VL_FORN
		aAdd ( aRegC600[1], 0  )        						//14 - VL_SERV_NT
		aAdd ( aRegC600[1], 0  )        						//15 - VL_TERC
		aAdd ( aRegC600[1], 0  )        						//16 - VL_DA
		aAdd ( aRegC600[1], 0  )  						        //17 - VL_BC_ICMS
		aAdd ( aRegC600[1], 0  )        						//18 - VL_ICMS
		aAdd ( aRegC600[1], 0  )        					  	//19 - VL_BC_ICMS_ST
		aAdd ( aRegC600[1], 0  )        					  	//20 - VL_ICMS_ST
		aAdd ( aRegC600[1], 0  )        						//21 - VL_PIS
		aAdd ( aRegC600[1], 0  )		   						//22 - VL_COFINS																
		
		//Monta Chave do Registro para geracao do Registro C600
		cChvC600 := (cAliasC600)->( C01_CODIGO + C07_CODIGO + C20_SERIE + C20_SUBSER + C0L_CODIGO + C20_DTDOC ) 				
			
					
		While (cAliasC600)->( !Eof() ) .And. cChvC600 == (cAliasC600)->( C01_CODIGO + C07_CODIGO + C20_SERIE + C20_SUBSER + C0L_CODIGO + C20_DTDOC ) 		
			
			cCodObs := ""
								           
			//Verifica se a Nota Fiscal eh Cancelada
		    lNfCanc := (cAliasC600)->C02_CODIGO == "02" 	    					        
		    
		    nContNFN++ 
		    
			If lNfCanc	
				nContNFC++    		
				
				If SubStr( aWizardBc[2][2], 1, 1 ) == "B" 						
					RegC601( @cStrTxt02, cAliasC600 )
				EndIf
				
			EndIf               
			
			aRegC600[1][10] += (cAliasC600)->C20_VLDOC    	      //10 - VL_DOC
			aRegC600[1][11] += (cAliasC600)->C20_VLDESC 		  //11 - VL_DESC		
			aRegC600[1][12] += (cAliasC600)->C2E_CONS           //12 - CONS  
			aRegC600[1][13] += (cAliasC600)->C2E_VLFORN         //13 - VL_FORN
			aRegC600[1][14] += (cAliasC600)->C2E_VSERNT         //14 - VL_SERV_NT
			aRegC600[1][15] += (cAliasC600)->C2E_VLTERC         //15 - VL_TERC
			aRegC600[1][16] += (cAliasC600)->C20_VLRDA          //16 - VL_DA			
			
			If (cAliasC2C)->( MsSeek( xFilial(cAliasC2C) + (cAliasC600)->C20_CHVNF ) )
				If (cAliasC3R)->( MsSeek( xFilial(cAliasC3R) + (cAliasC2C)->C2C_CODOBS ) )
					cCodObs := 	(cAliasC3R)->( C3R_CODIGO )			
				EndIf					
			EndIf						
		            		            
			cChvNF := (cAliasC600)->( C20_FILIAL + C20_CHVNF )
				
				     			
			While (cAliasC600)->( !Eof() ) .And. cChvC600 == (cAliasC600)->( C01_CODIGO + C07_CODIGO + C20_SERIE + C20_SUBSER + C0L_CODIGO + C20_DTDOC ) .And. ;
											cChvNF == (cAliasC600)->( C20_FILIAL + C20_CHVNF )
                		
				cCodClass := ""
	
				//Busca as Informacoes da Tabela C32 que nao eh retornada 
				//na query                                                
				If (cAliasC32)->(MsSeek( xFilial(cAliasC32) + ( (cAliasC600)->( C20_CHVNF + C30_NUMITE + C30_CODITE ) ) ) )				
					If (cAliasC0K)->(MsSeek( xFilial(cAliasC0K) + (cAliasC32)->C32_CCLASS ) )
						cCodClass := (cAliasC0K)->C0K_CODIGO
					EndIf                     
				EndIf
						                    																										
				//Zero Array com Informacoes dos tributos referentes ao item da NF
				aTrib := { 0, 0, 0, 0, 0, 0, 0, 0, 0, "", "", 0, 0, 0, 0, "", 0, 0, 0, 0, 0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0 }                                              	    			
	                        
				//Neste Momento tenho que gravar as informacoes do Item da NF           
				//para posteriormente utilizar no Ascan do Registro C610 e sua posterior
				//geracao                                                               
	            aAux := Array(8)
	            	            
	            aAux[1] := (cAliasC600)->( C1L_CODIGO )
	            aAux[2] := Right(Alltrim(C1J_CODIGO), 6)
	            aAux[3] := (cAliasC600)->C0Y_CODIGO
	            aAux[4] := (cAliasC600)->( C1O_CODIGO )
	            aAux[5] := (cAliasC600)->C30_QUANT
	            aAux[6] := (cAliasC600)->C30_TOTAL
	            aAux[7] := (cAliasC600)->C30_VLDESC
	            aAux[8] := (cAliasC600)->C30_VLOPER
				 
				//Busco Numero do Item para geracao do Registro C610
				cChvIte := (cAliasC600)->C30_NUMITE 
								            																																																						            			
				//Neste momento para cada Item da NF eu realizo a Busca pelos 
				//valores dos Tributos                                        
				
				While (cAliasC600)->( !Eof() ) .And. cChvC600 == (cAliasC600)->( C01_CODIGO + C07_CODIGO + C20_SERIE + C20_SUBSER + C0L_CODIGO + C20_DTDOC ) .And. ;		
				       							cChvNF == (cAliasC600)->( C20_FILIAL + C20_CHVNF ) .And. cChvIte == (cAliasC600)->C30_NUMITE 
				    
					 A117GetTrib( cAliasC600, @aTrib )
		
					(cAliasC600)->(DbSkip())			
				EndDo //Laco do Tributo do Item	
							
				//Neste momento Armazeno os valores do Registro C610 com as
				//quebras necessarias                                      
				If Len( aRegC610 ) <= 0 .Or. ( nPosC610 := aScan( aRegC610, { |x| x[2] == cCodClass .And. x[3] == aAux[1] .And. ;
				                                                                    x[5] == aAux[2] .And. x[8] == aTrib[10] .And. ;
				                                                                    x[9] == aAux[3] .And. x[10] == aTrib[12].And. ;
				                                                                    x[17] == aAux[4] } ) ) <= 0 								            
				
					aAdd ( aRegC610, {} )																		
					nPosC610 := Len( aRegC610 )
		
					aAdd ( aRegC610[nPosC610], "C610"    )  						//01 - REG
					aAdd ( aRegC610[nPosC610], cCodClass )	  						//02 - COD_CLASS		
					aAdd ( aRegC610[nPosC610], aAux[1]  )							//03 - COD_ITEM
					aAdd ( aRegC610[nPosC610], 0 )			  						//04 - QTD
					aAdd ( aRegC610[nPosC610], aAux[2] )							//05 - UNID	
					aAdd ( aRegC610[nPosC610], 0 )			  						//06 - VL_ITEM
					aAdd ( aRegC610[nPosC610], 0 )			  						//07 - VL_DESC
					aAdd ( aRegC610[nPosC610], aTrib[10] )			  				//08 - CST_ICMS
					aAdd ( aRegC610[nPosC610], aAux[3] )							//09 - CFOP
					aAdd ( aRegC610[nPosC610], aTrib[12] )			  				//10 - ALIQ_ICMS
					aAdd ( aRegC610[nPosC610], 0 )			  						//11 - VL_BC_ICMS
					aAdd ( aRegC610[nPosC610], 0 )			  						//12 - VL_ICMS
					aAdd ( aRegC610[nPosC610], 0 )			  						//13 - VL_BC_ICMS_ST
					aAdd ( aRegC610[nPosC610], 0 )			  						//14 - VL_ICMS_ST
					aAdd ( aRegC610[nPosC610], 0 )			  						//15 - VL_PIS
					aAdd ( aRegC610[nPosC610], 0 )			  						//16 - VL_COFINS
					aAdd ( aRegC610[nPosC610], aAux[4] )		    				//17 - COD_CTA	
									                                                                            	
				EndIf
			
				aRegC610[nPosC610][4]  +=  aAux[5] 								//04 - QTD
				aRegC610[nPosC610][6]  +=  aAux[6]				  					//06 - VL_ITEM
				aRegC610[nPosC610][7]  +=  aAux[7]									//07 - VL_DESC	  			
							
				aRegC610[nPosC610][11] += aTrib[1]         						//11 - VL_BC_ICMS
				aRegC610[nPosC610][12] += aTrib[2]         						//12 - VL_ICMS
				aRegC610[nPosC610][13] += aTrib[3]         						//13 - VL_BC_ICMS_ST
				aRegC610[nPosC610][14] += aTrib[4]         						//14 - VL_ICMS_ST			
				aRegC610[nPosC610][15] += aTrib[6]         						//15 - VL_PIS
				aRegC610[nPosC610][16] += aTrib[7]         						//16 - VL_COFINS						
				
				aRegC600[1][17] +=  aRegC610[nPosC610][11] 				        //17 - VL_BC_ICMS
				aRegC600[1][18] +=  aRegC610[nPosC610][12]         				//18 - VL_ICMS
				aRegC600[1][19] +=  aRegC610[nPosC610][13]        				  	//19 - VL_BC_ICMS_ST
				aRegC600[1][20] +=  aRegC610[nPosC610][14]        				  	//20 - VL_ICMS_ST
				aRegC600[1][21] +=  aRegC610[nPosC610][15]         				//21 - VL_PIS
				aRegC600[1][22] +=  aRegC610[nPosC610][16]  		   				//22 - VL_COFINS																					    
				
				If Len( aRegC690 ) <= 0 .Or. ( nPosC690 := aScan( aRegC690, { |x| x[2] == aTrib[10] .And. x[3] == aAux[3] .And. ;
                                                                                    x[4] == aTrib[12] .And. x[11] == cCodObs } ) ) <= 0
					aAdd ( aRegC690, {} )																		
					nPosC690 := Len( aRegC690 )
		
					aAdd ( aRegC690[nPosC690], "C690"    ) //01 - REG
					aAdd ( aRegC690[nPosC690], aTrib[10] ) //02 - CST_ICMS
					aAdd ( aRegC690[nPosC690], aAux[3]   ) //03 - CFOP
					aAdd ( aRegC690[nPosC690], aTrib[12] ) //04 - ALIQ_ICMS
					aAdd ( aRegC690[nPosC690], 0 )   		//05 - VL_OPR
					aAdd ( aRegC690[nPosC690], 0 )         //06 - VL_BC_ICMS
					aAdd ( aRegC690[nPosC690], 0 )         //07 - VL_ICMS
					aAdd ( aRegC690[nPosC690], 0 )			//08 - VL_RED_BC																												
					aAdd ( aRegC690[nPosC690], 0 )         //09 - VL_BC_ICMS_ST
					aAdd ( aRegC690[nPosC690], 0 )         //10 - VL_ICMS_ST
					aAdd ( aRegC690[nPosC690], StrTran( cCodObs, CRLF, "" )  )	//11 - COD_OBS												
					
				EndIf								
				
				aRegC690[nPosC690][5]   +=  aAux[8]      //05 - VL_OPR
				aRegC690[nPosC690][6]   +=  aTrib[1]      //06 - VL_BC_ICMS
				aRegC690[nPosC690][7]   +=  aTrib[2]      //07 - VL_ICMS
				aRegC690[nPosC690][8]   +=  aTrib[31]	   //08 - VL_RED_BC																												
				aRegC690[nPosC690][9]   +=  aTrib[3]      //09 - VL_BC_ICMS_ST
				aRegC690[nPosC690][10]  +=  aTrib[4]      //10 - VL_ICMS_ST				
			EndDo 									
		EndDo 
    	          
     	aRegC600[1][7]  += nContNFN    	      				//07 - QTD_CONS
	    aRegC600[1][8]  += nContNFC    	      				//08 - QTD_CANC
		        	  
		If SubStr( aWizardBc[2][2], 1, 1 ) == "B" 
	    	RegC600( @cStrTxt, aRegC600 )
	 	EndIf
    	
		cStrTxt := ( cStrTxt + cStrTxt02 )   	

		If SubStr( aWizardBc[2][2], 1, 1 ) == "B"     	
	    	RegC610( @cStrTxt, aRegC610 )
			RegC690( @cStrTxt, aRegC690 )	    	
	 	EndIf		
		
		aInfoGrv[5]++
    	WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv )
    	    	
    	cStrTxt   := ""
    	cStrTxt02 := ""
    	
		nContNFN  := 0 
		nContNFC  := 0
    	
    	aRegC600  := {}
    	aRegC610  := {}    
    	aRegC690  := {}	    	
    EndDo  
	(cAliasC600)->(DbCloseArea())    

    cFilAnt := cFilBkp   	

//Realiza a Geracao do Registro C700 e Filhos
ElseIf cBlocGer == "C700" 
    
	//Posiciono nas tabelas em que serao necessarios os seeks
	DbSelectArea(cAliasC2C)
	(cAliasC2C)->(DbSetOrder(1))
	
	DbSelectArea(cAliasC3R)
	(cAliasC3R)->(DbSetOrder(3))
                 
	//Executa a Query para geracao dos registros    
    
    A117QrySpC( cAliasC700, aWizardBc, "C700_1", cFilSelBc )                                        

    cFilBkp := cFilAnt    	
        
        	                  	    	    										   		
    While !(cAliasC700)->(Eof())                                         
                        		                                                             
        cFilAnt := (cAliasC700)->C7M_FILIAL
        
        lC700Cons := .T.
        
		If !lGerC001
			RegC001( cStrTxt, "0" ) 
			lGerC001 := .T.
		EndIf
        		
		aRegC700 := {}
		aAdd ( aRegC700, {} )
		
		aAdd ( aRegC700[1], "C700" )   						//01 - REG
		aAdd ( aRegC700[1], (cAliasC700)->C01_CODIGO )		//02 - COD_MOD	
		aAdd ( aRegC700[1], (cAliasC700)->C7M_NSER)		//03 - SER
		aAdd ( aRegC700[1], (cAliasC700)->C7M_NORDIN )		//04 - NRO_ORD_INI
		aAdd ( aRegC700[1], (cAliasC700)->C7M_NORDFI )		//05 - NRO_ORD_FIN
		aAdd ( aRegC700[1], Dt2Caract((cAliasC700)->C7M_DTDOCI))		//06 - DT_DOC_INI
		aAdd ( aRegC700[1], Dt2Caract((cAliasC700)->C7M_DTDOCF))		//07 - DT_DOC_FIN
		aAdd ( aRegC700[1], (cAliasC700)->C7M_NODCFI )		//08 - NOM_MEST
		aAdd ( aRegC700[1], (cAliasC700)->C7M_CHVDIG )		//09 - CHV_COD_DIG

	    cChvC700 := (cAliasC700)->( C01_CODIGO + C7M_NSER + C7M_NODCFI + C7M_CHVDIG )


		While !(cAliasC700)->(Eof()) .And. cChvC700 == (cAliasC700)->( C01_CODIGO + C7M_NSER + C7M_NODCFI + C7M_CHVDIG )

			cChvNF := (cAliasC700)->( C7M_FILIAL + C7M_ID )

			While !(cAliasC700)->(Eof()) .And. cChvC700 == (cAliasC700)->( C01_CODIGO + C7M_NSER + C7M_NODCFI + C7M_CHVDIG ) .And. ;
			 								cChvNF == (cAliasC700)->( C7M_FILIAL + C7M_ID )

				aAdd ( aRegC790, {} )
				nPosC790 := Len( aRegC790 )

				aAdd ( aRegC790[nPosC790],  "C790" )  				 		//01 - REG
				aAdd ( aRegC790[nPosC790],  '0'+(cAliasC700)->C14_CODIGO )		//02 - CST_ICMS
				aAdd ( aRegC790[nPosC790],  (cAliasC700)->C0Y_CODIGO ) 	//03 - CFOP
				aAdd ( aRegC790[nPosC790],  (cAliasC700)->C7N_ALQICM ) 	//04 - ALIQ_ICMS
				aAdd ( aRegC790[nPosC790],  (cAliasC700)->C7N_VLOPR  )	 	//05 - VL_OPR
				aAdd ( aRegC790[nPosC790],  (cAliasC700)->C7N_VLBCIC )	 	//06 - VL_BC_ICMS
				aAdd ( aRegC790[nPosC790],  (cAliasC700)->C7N_VLICMS )		//07 - VL_ICMS
				aAdd ( aRegC790[nPosC790],  (cAliasC700)->C7N_VBCSTI )		//08 - VL_BC_ICMS_ST
				aAdd ( aRegC790[nPosC790],  (cAliasC700)->C7N_VLSTIC )		//09 - VL_ICMS_ST
				aAdd ( aRegC790[nPosC790],  (cAliasC700)->C7N_VLREBC )		//10 - VL_RED_BC
				aAdd ( aRegC790[nPosC790],  StrTran( (cAliasC700)->(C3R_CODIGO ), CRLF, "" ) )		//11 - COD_OBS
				
				
				
				If (cAliasC700)->C01_CODIGO = "06"
					aAdd ( aRegC791, {} )																		
					nPosC791 := Len( aRegC791 )

					aAdd ( aRegC791[nPosC791], nPosC790 )    				 //01 - RELACAO COM O PAI
					aAdd ( aRegC791[nPosC791], "C791"   )     				 //02 - REG                  
					aAdd ( aRegC791[nPosC791], (cAliasC700)->C09_UF  )	     //03 - UF     
					aAdd ( aRegC791[nPosC791], (cAliasC700)->C7O_VLBCIC )	 //04 - VL_BC_ICMS_ST				
					aAdd ( aRegC791[nPosC791], (cAliasC700)->C7O_VLSTIC )	 //05 - VL_ICMS_ST	          
				End If                   
				
				(cAliasC700)->(DbSkip())
				
			EndDo
		EndDo    
		RegC700( @cStrTxt, aRegC700 )
		RegC790( @cStrTxt, aRegC790, aRegC791 )
	
	
		aInfoGrv[5]++
    	WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, 'C790' )
	    	
    	aRegC790 := {}
    	aRegC791 := {}
    EndDo
           
	//Executa a Query para geracao dos registros

	//Verifica se ja processou pela tabela dos consolidados.		
	If !lC700Cons

		DbSelectArea(cAliasC2C)
		(cAliasC2C)->(DbSetOrder(1))

		DbSelectArea(cAliasC3R)
		(cAliasC3R)->(DbSetOrder(3))
       
        cAliasC700  := GetNextAlias() 
		A117QrySpC( cAliasC700, aWizardBc, "C700", cFilSelBc )

	    cFilBkp := cFilAnt

	    While !(cAliasC700)->(Eof())

	        cFilAnt := (cAliasC700)->C20_FILIAL

			If !lGerC001
				RegC001( cStrTxt, "0" )
				lGerC001 := .T.
			EndIf

			aRegC700 := {}
			aAdd ( aRegC700, {} )

			aAdd ( aRegC700[1], "C700" )   						//01 - REG
			aAdd ( aRegC700[1], (cAliasC700)->C01_CODIGO )		//02 - COD_MOD
		aAdd ( aRegC700[1], (cAliasC700)->C20_SERIE )		//03 - SER
		aAdd ( aRegC700[1], "" )		   					//04 - NRO_ORD_INI
		aAdd ( aRegC700[1], "" )							//05 - NRO_ORD_FIN
		aAdd ( aRegC700[1], "" )							//06 - DT_DOC_INI
		aAdd ( aRegC700[1], "" )							//07 - DT_DOC_FIN
		aAdd ( aRegC700[1], (cAliasC700)->C20_MESTRE )		//08 - NOM_MEST	
		aAdd ( aRegC700[1], (cAliasC700)->C20_CHVCOD )		//09 - CHV_COD_DIG																					
		
		cNumIni := (cAliasC700)->C20_NUMDOC
		cNumFin := (cAliasC700)->C20_NUMDOC		

		cDtIni  := (cAliasC700)->C20_DTDOC
		cDtFin  := (cAliasC700)->C20_DTDOC
	    
	    cChvC700 := (cAliasC700)->( C01_CODIGO + C20_SERIE + C20_MESTRE + C20_CHVCOD )
	        
		While !(cAliasC700)->(Eof()) .And. cChvC700 == (cAliasC700)->( C01_CODIGO + C20_SERIE + C20_MESTRE + C20_CHVCOD )
		    
			 cCodObs := ""
 	
			//Tratamento para se verificar a Numeracao da Nota Fiscal Inicial so periodo
            If (cAliasC700)->C20_NUMDOC < cNumIni  
				cNumIni := (cAliasC700)->C20_NUMDOC
			EndIf 
							
			//Tratamento para se verificar a Numeracao da Nota Fiscal Final do Periodo
			If (cAliasC700)->C20_NUMDOC	 > cNumFin 
				cNumFin := (cAliasC700)->C20_NUMDOC
			EndIf    
            		
			//Tratamento para se verificar a Emissao da Nota Fiscal Inicial so periodo  			
			If (cAliasC700)->C20_DTDOC < cDtIni
               	cDtIni  := (cAliasC700)->C20_DTDOC
			EndIf
 
			//Tratamento para se verificar a Emissao da Nota Fiscal Final do Periodo  
			If (cAliasC700)->C20_DTDOC > cDtFin
				cDtFin  := (cAliasC700)->C20_DTDOC
			EndIf 
			
			If (cAliasC2C)->( MsSeek( xFilial(cAliasC2C) + (cAliasC700)->C20_CHVNF ) )
				If (cAliasC3R)->( MsSeek( xFilial(cAliasC3R) + (cAliasC2C)->C2C_CODOBS ) )
					cCodObs := 	(cAliasC3R)->( C3R_CODIGO )			
				EndIf					
			EndIf												
			 
			cChvNF := (cAliasC700)->( C20_FILIAL + C20_CHVNF )
			     
                                                                                                           
			While !(cAliasC700)->(Eof()) .And. cChvC700 == (cAliasC700)->( C01_CODIGO + C20_SERIE + C20_MESTRE + C20_CHVCOD ) .And. ;
			 								cChvNF == (cAliasC700)->( C20_FILIAL + C20_CHVNF )
			 								

				//Zero Array com Informacoes dos tributos referentes ao item da NF
				aTrib := { 0, 0, 0, 0, 0, 0, 0, 0, 0, "", "", 0, 0, 0, 0, "", 0, 0, 0, 0, 0, "", 0, 0, 0, 0, 0, 0, 0, 0, 0 }                                              	    			

				//Neste Momento tenho que gravar as informacoes do Item da NF           
				//para posteriormente utilizar no Ascan do Registro C790 e sua posterior
				//geracao                                                               
	           aAux := Array(4)
	            	            
	           aAux[1] := (cAliasC700)->C0Y_CODIGO
	           aAux[2] := (cAliasC700)->C30_TOTAL
				 aAux[3] := (cAliasC700)->C09_UF 
				 aAux[4] := (cAliasC700)->C01_CODIGO 

				//Busco Numero do Item para geracao do Registro C610
				cChvIte := (cAliasC700)->C30_NUMITE            								
								            																																																						            			
				//Neste momento para cada Item da NF eu realizo a Busca pelos 
				//valores dos Tributos                                        
				While (cAliasC700)->( !Eof() ) .And. cChvC700 == (cAliasC700)->( C01_CODIGO + C20_SERIE + C20_MESTRE + C20_CHVCOD ) .And. ;		
				       							cChvNF == (cAliasC700)->( C20_FILIAL + C20_CHVNF ) .And. cChvIte == (cAliasC700)->C30_NUMITE 
				       																       															 								
					A117GetTrib( cAliasC700, @aTrib )	 					

					(cAliasC700)->(DbSkip())
				EndDo   
				
				//Neste momento Armazeno os valores do Registro C790 com as
				//quebras necessarias                                      
				If Len( aRegC790 ) <= 0 .Or. ( nPosC790 := aScan( aRegC790, { |x| x[2] == aTrib[10] .And. x[3] == aAux[1] .And. ;
																					x[4] == aTrib[12] .And. x[11] == cCodObs } ) ) <= 0 	
				
					aAdd ( aRegC790, {} )																		
					nPosC790 := Len( aRegC790 )
		
					aAdd ( aRegC790[nPosC790],  "C790" )  	 //01 - REG 					
					aAdd ( aRegC790[nPosC790],  aTrib[10] ) //02 - CST_ICMS			
					aAdd ( aRegC790[nPosC790],  aAux[1]   ) //03 - CFOP			
					aAdd ( aRegC790[nPosC790],  aTrib[12] ) //04 - ALIQ_ICMS			
					aAdd ( aRegC790[nPosC790],  0  )		 //05 - VL_OPR			
					aAdd ( aRegC790[nPosC790],  0  )		 //06 - VL_BC_ICMS			
					aAdd ( aRegC790[nPosC790],  0  )		 //07 - VL_ICMS			
					aAdd ( aRegC790[nPosC790],  0  )		 //08 - VL_BC_ICMS_ST			
					aAdd ( aRegC790[nPosC790],  0  )		 //09 - VL_ICMS_ST			
					aAdd ( aRegC790[nPosC790],  0  )		 //10 - VL_RED_BC			
					aAdd ( aRegC790[nPosC790],  StrTran( cCodObs, CRLF, "" ) )	 //11 - COD_OBS																																																
									
				EndIf
				
				aRegC790[nPosC790][5]    +=	 aAux[2]		//05 - VL_OPR			
				aRegC790[nPosC790][6]    +=	 aTrib[1]		//06 - VL_BC_ICMS			
				aRegC790[nPosC790][7]    +=	 aTrib[2]		//07 - VL_ICMS			
				aRegC790[nPosC790][8]    +=	 aTrib[3]		//08 - VL_BC_ICMS_ST			
				aRegC790[nPosC790][9]    +=	 aTrib[4]		//09 - VL_ICMS_ST			
				aRegC790[nPosC790][10]   +=	 aTrib[31]		//10 - VL_RED_BC							
								
				//Somente se gera o Registro C791 para Notas Fiscais modelo 06
				If aAux[4] == "06"
					
					//Neste momento Armazeno os valores do Registro C790 com as
					//quebras necessarias                                      
					If Len( aRegC791 ) <= 0 .Or. ( nPosC791 := aScan( aRegC791, { |x| x[3] == aAux[3] } ) ) <= 0
																						
	
						aAdd ( aRegC791, {} )																		
						nPosC791 := Len( aRegC791 )
			                                                                 
						aAdd ( aRegC791[nPosC791], nPosC790 )      //01 - RELACAO COM O PAI
						aAdd ( aRegC791[nPosC791], "C791"   )      //02 - REG
						aAdd ( aRegC791[nPosC791], aAux[3]  )	    //03 - UF
						aAdd ( aRegC791[nPosC791], 0 )				//04 - VL_BC_ICMS_ST					
						aAdd ( aRegC791[nPosC791], 0 )				//05 - VL_ICMS_ST																																				
																						
					EndIf				                                                                
					
					aRegC791[nPosC791][4] += aTrib[3] 				//04 - VL_BC_ICMS_ST					
					aRegC791[nPosC791][5] += aTrib[4] 				//05 - VL_ICMS_ST									
					
				EndIf
			EndDo
		EndDo          
		    
		//Trato Campos de Data para Geracao dos Registros
		cDtIni  := Right( cDtIni, 2 ) + SubStr( cDtIni, 5, 2 ) + Left( cDtIni, 4 )
		cDtFin  := Right( cDtFin, 2 ) + SubStr( cDtFin, 5, 2 ) + Left( cDtFin, 4 )		 

		aRegC700[1][4]	:= 	cNumIni   							//04 - NRO_ORD_INI
		aRegC700[1][5]	:=  cNumFin								//05 - NRO_ORD_FIN
		aRegC700[1][6]	:=	cDtIni								//06 - DT_DOC_INI
		aRegC700[1][7]	:= 	cDtFin								//07 - DT_DOC_FIN		
	
		RegC700( @cStrTxt, aRegC700 )
		RegC790( @cStrTxt, aRegC790, aRegC791 )

		aInfoGrv[5]++
    	WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv,  'C790' )
    	
    	aRegC790 := {}
    	aRegC791 := {}
    	    	    			
   	EndDo
   	
   	(cAliasC700)->(DbCloseArea())     

    cFilAnt := cFilBkp    	    
	EndIf    
	
//Realiza a Geracao do Registro C800 e Filhos
ElseIf cBlocGer == "C800"     
    	
	//Nesta Primeira Query realizo a geracao dos registros C800 e C850
	//por se tratar de Cupom Fiscal e sua respectiva Consolidacao     
	
	//Executa a Query para geracao dos registros
	A117QrySpC( cAliasC800, aWizardBc, "C800_1", cFilSelBc )                                        

	cFilBkp := cFilAnt
	
	While !(cAliasC800)->(Eof())                                         
                        		                                                             
		cFilAnt := (cAliasC800)->C5S_FILIAL
		aRegC800 := {}
		aRegC850 := {}
		nVLPIS := 0
		nVLCOF := 0
		nVLICMS := 0
		nVLPISST := 0
		nVLCOFST := 0
		
		If !lGerC001
			RegC001( cStrTxt, "0" ) 
			lGerC001 := .T.
		EndIf
	  
		aAdd ( aRegC800, {} )
		aAdd ( aRegC800[1], "C800" )//01 - REGADMIN
		aAdd ( aRegC800[1], "59" ) //02 - COD_MOD      	      	
		aAdd ( aRegC800[1], Alltrim( (cAliasC800)->C02_CODIGO ) )//03 - COD_SIT
		aAdd ( aRegC800[1], Alltrim( (cAliasC800)->C5R_NUMCFE ) )//04 - NUM_CFE
		aAdd ( aRegC800[1], '' ) //05 - DT_DOC  
		aAdd ( aRegC800[1], '' ) //06 - VL_CFE
		aAdd ( aRegC800[1], '' ) //07 - VL_PIS
		aAdd ( aRegC800[1], '' ) //08 - VL_COFINS
		aAdd ( aRegC800[1], '' )	//09 - CNPJ_CPF  																
		aAdd ( aRegC800[1], Alltrim( (cAliasC800)->C0W_ECFFAB ) )//10 - NR_SAT
		aAdd ( aRegC800[1], Alltrim( (cAliasC800)->C5R_CHVCFE ) )//11 - CHV_NFE
		aAdd ( aRegC800[1], '' )//12 - VL_DESC
		aAdd ( aRegC800[1], '' )//13 - VL_MERC
		aAdd ( aRegC800[1], '' )//14 - VL_OUT_DA
		aAdd ( aRegC800[1], '' )//15 - VL_ICMS
		aAdd ( aRegC800[1], '' )//16 - VL_PIS_ST
		aAdd ( aRegC800[1], '' )//17 - VL_COFINS_ST
	  
	  	cChvC800 := (cAliasC800)->( C02_CODIGO + C5R_NUMCFE + C5R_DTDOC + C5R_CNPJ + C5R_CPF + C5R_CHVCFE  )
        
		While !(cAliasC800)->(Eof()) .And. cChvC800 == (cAliasC800)->( C02_CODIGO + C5R_NUMCFE + C5R_DTDOC + C5R_CNPJ + C5R_CPF + C5R_CHVCFE  )       
       
			If (cAliasC800)->C02_CODIGO <> "02" .And. (cAliasC800)->C02_CODIGO <> "03"
		  
				aRegC800[ 1 , 5 ] := Alltrim(  Right( (cAliasC800)->C5R_DTDOC, 2 ) + SubStr( (cAliasC800)->C5R_DTDOC, 5, 2 ) + Left( (cAliasC800)->C5R_DTDOC, 4 ) )  //05 - DT_DOC  
				aRegC800[ 1 , 6 ] := Val2Str( (cAliasC800)->C5R_VLCFE, 16, 2 ) //06 - VL_CFE  
			
				If !Empty( (cAliasC800)->C5R_CNPJ )
					aRegC800[ 1 , 9 ] :=	Alltrim( (cAliasC800)->C5R_CNPJ)  //09 - CNPJ_CPF
				Else                                                       
					aRegC800[ 1 , 9 ] :=	Alltrim( (cAliasC800)->C5R_CPF ) //09 - CNPJ_CPF	
				EndIf						  																
			
				aRegC800[ 1 , 12 ] := Val2Str( (cAliasC800)->C5R_VLDESC, 16, 2 )	 //12 - VL_DESC
				aRegC800[ 1 , 13 ] := Val2Str( (cAliasC800)->C5R_VLMERC, 16, 2 )   //13 - VL_MERC
				aRegC800[ 1 , 14 ] := Val2Str( (cAliasC800)->C5R_VLOUTD, 16, 2 )   //14 - VL_OUT_DA
				
			
				cChvC850 := (cAliasC800)->( CSTICMS + C0Y_CODIGO + Str( C5T_ALIQ ) + C3R_FILIAL + C3R_CODIGO )
		                                                                        
			   	nVLPIS		+= (cAliasC800)->VLPIS
				nVLCOF		+= (cAliasC800)->VLCOF
				nVLICMS	+= (cAliasC800)->VLICMS							
				nVLPISST	+= (cAliasC800)->VLPISST										
				nVLCOFST	+= (cAliasC800)->VLCOFST
					
				//Eh Obrigatorio que exista sempre o calculo de ICMS no Cupom Fiscal, quando isso nao ocorrer o registro C850 nao sera gerado             
				If !Empty( (cAliasC800)->CSTICMS )
			      
				aAdd ( aRegC850, {} )
				nPos := Len( aRegC850 )																	
			                                                                 
				aAdd ( aRegC850[nPos], "C850" )      													//01 - REG
				aAdd ( aRegC850[nPos], (cAliasC800)->ORIGEM + (cAliasC800)->CSTICMS )    		//02 - CST_ICMS
				aAdd ( aRegC850[nPos], (cAliasC800)->C0Y_CODIGO )									//03 - CFOP								
				aAdd ( aRegC850[nPos], (cAliasC800)->C5T_ALIQ )    									//04 - ALIQ_ICMS
				aAdd ( aRegC850[nPos], 0 )                   										//05 - VL_OPR
				aAdd ( aRegC850[nPos], 0 )                   										//06 - VL_BC_ICMS
				aAdd ( aRegC850[nPos], 0 )                   										//07 - VL_ICMS
				aAdd ( aRegC850[nPos], StrTran( (cAliasC800)->( C3R_CODIGO ), CRLF, "" ) )	    //08 - COD_OBS															
	       	        
				While !(cAliasC800)->(Eof()) .And. cChvC800 == (cAliasC800)->( C02_CODIGO + C5R_NUMCFE + C5R_DTDOC + C5R_CNPJ + C5R_CPF + C5R_CHVCFE  ) .And. ;
											       cChvC850 == (cAliasC800)->( CSTICMS + C0Y_CODIGO + Str( C5T_ALIQ ) + C3R_FILIAL + C3R_CODIGO )                                                                		                
					aRegC850[nPos][5] += (cAliasC800)->C5S_VLOPR  						//05 - VL_OPR
					aRegC850[nPos][6] += (cAliasC800)->BCICMS     						//06 - VL_BC_ICMS
					aRegC850[nPos][7] += (cAliasC800)->VLICMS     						//07 - VL_ICMS								
			   			         							   
					(cAliasC800)->(DbSkip() )      			  		  
				EndDo
				 			 	 	
				Endif
	
				aRegC800[ 1 , 7 ] := Val2Str( nVLPIS,   16, 2 ) 
				aRegC800[ 1 , 8 ] := Val2Str( nVLCOF,   16, 2 )	
				aRegC800[ 1 , 15 ] := Val2Str( nVLICMS,  16, 2 )	
				aRegC800[ 1 , 16 ] := Val2Str( nVLPISST, 16, 2 )	
				aRegC800[ 1 , 17 ] := Val2Str( nVLCOFST, 16, 2 )	
			
			   (cAliasC800)->(DbSkip() )   					
			
			Else
			 
				(cAliasC800)->(DbSkip() ) 
				
			Endif
		
		EndDo
		
		If SubStr( aWizardBc[2][2], 1, 1 ) == "A"	
			RegC800( @cStrTxt, aRegC800  )
		EndIf  
	  
		For nX := 1 To len ( aRegC850 )
			If SubStr( aWizardBc[2][2], 1, 1 ) == "A"                                      
				RegC850( @cStrTxt, aRegC850, nX )
			EndIf
		Next nX
					 		
	Enddo
	(cAliasC800)->(DbCloseArea())


	aInfoGrv[5]++    	
	WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv, 'C800' )
	
    	
	//Neste segundo momento realiza-se a query para geracao dos Registros
	//C860 e C890 que se trata de um consolidado por Identificacao       
	//do Equipamento SAT CF-E                                            
   	
	//Executa a Query para geracao dos registros
	A117QrySpC( cAliasC800, aWizardBc, "C800_3", cFilSelBc )                                        
        	                     
    if !(cAliasC800)->(Eof())
	    
	    While !(cAliasC800)->(Eof())
	
		    aRegC860 := {}
			aAdd ( aRegC860, {} )
			lC800Cons := .T.

			aAdd ( aRegC860[1], "C860" ) 						//01 - REG
			aAdd ( aRegC860[1], (cAliasC800)->C01_CODIGO )   	//02 - COD_MOD
			aAdd ( aRegC860[1], (cAliasC800)->C7P_NRSAT )     	//03 - NR_SAT
			aAdd ( aRegC860[1], Dt2Caract((cAliasC800)->C7P_DTDOC ))		//04 - DT_DOC                           
			aAdd ( aRegC860[1], (cAliasC800)->C7P_DOCINI )  	//05 - DOC_INI
			aAdd ( aRegC860[1], (cAliasC800)->C7P_DOCFIM )	 	//06 - DOC      
			
	        cChvC860 := (cAliasC800)->( C7P_NRSAT + C7P_DTDOC )
		
		
			While !(cAliasC800)->(Eof()) .And.  cChvC860 == (cAliasC800)->( C7P_NRSAT + C7P_DTDOC )
			
				cChvC890 := (cAliasC800)->( CSTICMS + CFOP + Str( C7T_ALQICM ) + CODOBS )
	
				If SubStr( aWizardBc[2][2], 1, 1 ) == "B"
					
					While !(cAliasC800)->(Eof()) .And.  cChvC860 == (cAliasC800)->( C7P_NRSAT + C7P_DTDOC ) .And. ;
											              cChvC890 == (cAliasC800)->( CSTICMS + CFOP + Str( C7T_ALQICM ) + CODOBS)
											              
						//Somente gero o Registro C890 quando existir calculo de ICMS        
						//no Cupom Fiscal (Obrigatorio), caso contrario o registro eh omitido
			           If !Empty( (cAliasC800)->C03_CODIGO )
						     RegC890_2( @cStrTxt02, cAliasC800 )
						 EndIf
						(cAliasC800)->(DbSkip())
					EndDo
				Else
					(cAliasC800)->(DbSkip())
				EndIf
            EndDo
			If SubStr( aWizardBc[2][2], 1, 1 ) == "B"		
				RegC860( @cStrTxt, aRegC860 ) 
			EndIf

			cStrTxt := ( cStrTxt + cStrTxt02 )

			aInfoGrv[5]++
			WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv )

			cStrTxt   := ""
			cStrTxt02 := ""
	    EndDo

	EndIf
    If select(cAliasC800) > 0
    	(cAliasC800)->(DbCloseArea())
    Endif

	cFilAnt := cFilBkp
	If !lC800Cons
	
	//Executa a Query para geracao dos registros
	A117QrySpC( cAliasC800, aWizardBc, "C800_2", cFilSelBc )                                        
        	                         	                        	                  	    	    										   		
    
    While !(cAliasC800)->(Eof())                                         
         
		//Trato Campos de Data para Geracao dos Registros
		cDtEmiss  := Right( (cAliasC800)->C5R_DTDOC, 2 ) + SubStr( (cAliasC800)->C5R_DTDOC, 5, 2 ) + Left( (cAliasC800)->C5R_DTDOC, 4 )
		
        aRegC860 := {}	       	 
		aAdd ( aRegC860, {} )																		
                                                                 
		aAdd ( aRegC860[1], "C860" ) 						  //01 - REG
		aAdd ( aRegC860[1], "59"   )       //02 - COD_MOD FISCAL - "chumbado" 59 por ser unico valor valido conforme guia pratico
		aAdd ( aRegC860[1], (cAliasC800)->C0W_ECFFAB )       //03 - NR_SAT
		aAdd ( aRegC860[1], cDtEmiss )					      //04 - DT_DOC
		aAdd ( aRegC860[1], (cAliasC800)->C5T_NUMCFE )  	  //05 - DOC_INI
		aAdd ( aRegC860[1], (cAliasC800)->C5T_NUMCFE )	 	  //06 - DOC_FIM										
        
        cChvC860 := (cAliasC800)->( C0W_ECFFAB + C5R_DTDOC )
        
        
        While !(cAliasC800)->(Eof()) .And.  cChvC860 == (cAliasC800)->( C0W_ECFFAB + C5R_DTDOC )
                         
			//Tratamento para se verificar a Numeracao da Nota Fiscal Inicial so periodo
            If (cAliasC800)->C5T_NUMCFE < aRegC860[1][5]  
				aRegC860[1][5] := (cAliasC800)->C5T_NUMCFE
			EndIf 
							
			//Tratamento para se verificar a Numeracao da Nota Fiscal Final do Periodo
			If (cAliasC800)->C5T_NUMCFE	 > aRegC860[1][6] 
				aRegC860[1][6] := (cAliasC800)->C5T_NUMCFE
			EndIf    			 
            
            cChvC890 := (cAliasC800)->( C14_CODIGO + C0Y_CODIGO + Str( C5T_ALIQ ) + C3R_FILIAL + C3R_CODIGO )              
                                                        
			If SubStr( aWizardBc[2][2], 1, 1 ) == "B"		
				
				While !(cAliasC800)->(Eof()) .And.  cChvC860 == (cAliasC800)->( C0W_ECFFAB + C5R_DTDOC ) .And. ;
										              cChvC890 == (cAliasC800)->( C14_CODIGO + C0Y_CODIGO + Str( C5T_ALIQ ) + C3R_FILIAL + C3R_CODIGO )              			
				
					//Somente gero o Registro C890 quando existir calculo de ICMS        
					//no Cupom Fiscal (Obrigatorio), caso contrario o registro eh omitido
		           If !Empty( (cAliasC800)->C3S_CODIGO )                                                                                         
					 	RegC890( @cStrTxt02, cAliasC800 )
					 EndIf 
				 									              
					(cAliasC800)->(DbSkip())			
				EndDo
			Else
				(cAliasC800)->(DbSkip())			
			EndIf									 	    	
		EndDo     
		        
		If SubStr( aWizardBc[2][2], 1, 1 ) == "B"		
			RegC860( @cStrTxt, aRegC860 ) 
		EndIf
		
		cStrTxt := ( cStrTxt + cStrTxt02 )
		
		aInfoGrv[5]++
		WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv )
		
		cStrTxt   := ""
		cStrTxt02 := ""
		
    EndDo    
    (cAliasC800)->(DbCloseArea())
    	
	cFilAnt := cFilBkp   	    
    EndIf 	
EndIf

Return  ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC001

Abertura do Bloco C

@Param	cStrTxt -> String para gravacao dos Registros 
		cIndMov -> Indicador de Movimento
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 10/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC001( cStrTxt, cIndMov )                                    
    
Local cDelimit  := "|"
				
cStrTxt += cDelimit
cStrTxt += "C001" + cDelimit         //01 - REG  		
cStrTxt += cIndMov + cDelimit  		 //02 - IND_MOV
cStrTxt	+= CRLF	   

//Conta os registros para totalizar no bloco 9
TaFContBlc("C001",aTotRegC)	
			
aInfoGrv[5]++			
WrtStrTxt(  , @cStrTxt, .T., @aInfoGrv )	

Return  ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC100

Realiza a Emissao do Registro C100 (Nota Fiscal (Codigo 01), Nota Fiscal
Avulsa (Codigo 1B), Nota Fiscal de Produtor (Codigo 04) e NFe(Codigo 55) 
e seus respectivos filhos

@Param		aWizardBc    -> Wizard com as Parametrizacoes do Usuario
			cStrTxt    -> String para gravacao dos Registros 
			cStrTxt02  -> String Para Gravacao dos Registros
			cStrTxt03  -> String Para Gravacao dos Registros
			aNF         -> Informacoes da Nota Fiscal
			aTrib       -> Valores de Impostos da NF
			lNfCanc     -> Indica se a NF a ser gerada eh Cancelada                        
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 10/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC100( aWizardBc, cStrTxt, cStrTxt02, cStrTxt03,  aNF, aTrib, lNfCanc )

Local cDelimit := "|"

Local nlI := 1 

cStrTxt += cDelimit				
cStrTxt += "C100" + cDelimit 					//01 - REG  	 
cStrTxt += Alltrim( aNf[1][3] ) + cDelimit    //02 - IND_OPER
cStrTxt += Alltrim( aNf[1][4] ) + cDelimit    //03 - IND_EMIT
                
//Notas Fiscais Canceladas/Cancelada Extemporaneo/ NFe Denegada
//Inutilizada deve-se preencher apenas os campos acima         
If !lNfCanc                    

	//Geração do Registro 0150/0175	
	If (Alltrim( aNf[1][5] ) != "65") //Caso modelo 65 não gerar o registro 0150 nem o código do participante no registor C100
		xGerBlc0( "0150",  aNf[1][10], cFilSelBc, aWizardBc, cTabSpd )	
		cStrTxt += Alltrim( aNf[1][10] ) + cDelimit    //04 - COD_PART
	Else
		cStrTxt += cDelimit
	End
	  					
	cStrTxt += Alltrim( aNf[1][5] ) + cDelimit     //05 - COD_MOD  	
	cStrTxt += Alltrim( aNf[1][6] ) + cDelimit     //06 - COD_SIT  	
	cStrTxt += Alltrim( aNf[1][7] ) + cDelimit     //07 - SER  	
	cStrTxt += Alltrim( aNf[1][8] ) + cDelimit     //08 - NUM_DOC  		

	If aNf[1][6] <> "05"		
		cStrTxt += Alltrim( aNf[1][9] ) + cDelimit  //09 - CHV_NFE  						
	Else
		cStrTxt += "" + cDelimit                     //09 - CHV_NFE  			
	EndIf

	cStrTxt += Alltrim( aNf[1][11] ) + cDelimit		        //10 - DT_DOC  	
	cStrTxt += Alltrim( aNf[1][12] ) + cDelimit         		//11 - DT_E_S  	
	cStrTxt += Val2Str( aNf[1][13], 16, 2 ) + cDelimit         //12 - VL_DOC  	
	cStrTxt += Alltrim( aNf[1][14] ) + cDelimit         		//13 - IND_PGTO  	
	cStrTxt += Val2Str( aNf[1][15], 16, 2 ) + cDelimit         //14 - VL_DESC  			
	cStrTxt += Val2Str( aNf[1][16], 16, 2 ) + cDelimit         //15 - VL_ABAT_NT
	cStrTxt += Val2Str( aNf[1][17], 16, 2 ) + cDelimit         //16 - VL_MERC
	cStrTxt += Alltrim( aNf[1][18] ) + cDelimit        		//17 - IND_FRT
	cStrTxt += Val2Str(  aNf[1][19], 16, 2 ) + cDelimit        //18 - VL_FRT
	cStrTxt += Val2Str(  aNf[1][20], 16, 2 ) + cDelimit        //19 - VL_SEG
	cStrTxt += Val2Str(  aNf[1][21], 16, 2 ) + cDelimit        //20 - VL_OUT_DA	        
	cStrTxt += Val2Str(  aTrib[1], 16, 2 ) + cDelimit  	     //21 - VL_BC_ICMS
	cStrTxt += Val2Str(  aTrib[2], 16, 2 ) + cDelimit           //22 - VL_ICMS
	
	//Caso modelo 65 não gerar os valores no registor C100
	If (Alltrim( aNf[1][5] ) != "65")
		cStrTxt += Val2Str(  aTrib[3], 16, 2 ) + cDelimit           //23 - VL_BC_ICMS_ST
		cStrTxt += Val2Str(  aTrib[4], 16, 2 ) + cDelimit           //24 - VL_ICMS_ST
		cStrTxt += Val2Str(  aTrib[5], 16, 2 ) + cDelimit           //25 - VL_IPI
		cStrTxt += Val2Str(  aTrib[6], 16, 2 ) + cDelimit           //26 - VL_PIS
		cStrTxt += Val2Str(  aTrib[7], 16, 2 ) + cDelimit           //27 - VL_COFINS
		cStrTxt += Val2Str(  aTrib[8], 16, 2 ) + cDelimit           //28 - VL_PIS_ST
		cStrTxt += Val2Str(  aTrib[9], 16, 2 ) + cDelimit           //29 - VL_COFINS_ST
	Else
		cStrTxt += Replicate(cDelimit, 7)
	EndIf
Else                                                        

	cStrTxt += "" + cDelimit		    	       //04 - COD_PART
	cStrTxt += Alltrim( aNf[1][5] ) + cDelimit    //05 - COD_MOD  	
	cStrTxt += Alltrim( aNf[1][6] ) + cDelimit    //06 - COD_SIT  	
	cStrTxt += Alltrim( aNf[1][7] ) + cDelimit    //07 - SER  	
	cStrTxt += Alltrim( aNf[1][8] ) + cDelimit    //08 - NUM_DOC  		

	If aNf[1][6] <> "05"		
		cStrTxt += Alltrim( aNf[1][9] ) + cDelimit //09 - CHV_NFE  						
	Else
		cStrTxt += "" + cDelimit                	//09 - CHV_NFE  			
	EndIf
			
	//Tratamento para levar os demais campos em Branco para notas
	//fiscais canceladas                                         
    For nlI := 1 To 20
 	  	cStrTxt += "" + cDelimit
    Next nlI	                                        
   
EndIf                           

cStrTxt	+=	CRLF

//Conta os registros para totalizar no bloco 9
TaFContBlc("C100",aTotRegC)	
	                   
//Deve-se apenas realizar a emissao dos registros filhos quando a 
//NF nao for Cancelada/Inutilizada/Denegada                       
If !lNfCanc								
        
    cChvNF  := aNF[1][1]           				
	
	//Deve-se Gerar apenas para modelo 55 de Emissao Propria
	If aNf[1][5] == "55" .And. aNf[1][4] == "0"									
		RegC101( @cStrTxt, cChvNF )
		RegC105( @cStrTxt, cChvNF )
	EndIf
	
	RegC110( @cStrTxt, aNF, cChvNF )
	
	//Grava Registro C120				
	RegC120( @cStrTxt, cChvNF )	


	//Verifica se eh operacao de Saida
	If aNF[1][3] == "1"	 			
		RegC130( @cStrTxt, cChvNF )				
	EndIf                   
		
	//Verifica se o modelo da NF 01
	If aNf[1][5] == "01"					
		RegC140( @cStrTxt, cChvNF )
	EndIf			

	//Verifica se eh operacao de Saida
	If aNF[1][3] == "1"	 				

		//Verifica se o Modelo da NF eh 01|04
		If aNf[1][5] $ "01|04"
  			If SubStr( aWizardBc[2][5], 1, 1 ) == "1"
				RegC160( @cStrTxt, cChvNF )
			Else						
	  			If aNf[1][5] == "01"
					RegC165( @cStrTxt, cChvNF )
				EndIf
		  	EndIf
		EndIf							                                          	
	EndIf

	//Verifica se o modelo da NF eh 01|1B|55
	If aNf[1][5] $ "01|1B|55"

		//Gera-se na String cStrTxt02 pois no arquivo esta informacao eh
		//impressa apos os registros dos itens da nota fiscal           
		RegC195( @cStrTxt03, cChvNF )
	EndIf  
	
EndIf		 
 						 											 				                				       						 										                  										
Return ( Nil )     

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC101

Realiza a Emissao do Registro C101 - Informação Complementar dos Documentos
Fiscais Quando das Operações Interestaduais Destinadas a Consumidor Final
não Contribuinte EC 87/15 (Código 55)

@Param		cStrTxt     -> String para gravacao do Registro 
			cChvNF      -> Chave da NF que sera gerada
			
@Return ( Nil )

@author Paulo Santana
@since 10/08/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC101( cStrTxt, cChvNF )

Local cDelimit  := "|"
Local cAliasC2F := "C2F"
Local cIdOrig   := "000020" //ID. do Tributo de ICMS Complementar (DIFAL) - UF ORIGEM   
Local cIdDest   := "000021" //ID. do Tributo de ICMS Complementar (DIFAL) - UF DESTINO
Local cIdFecp   := "000022" //ID. do Tributo de FECP UF DE DESTINO
Local nDifalOri := 0

DbSelectArea( cAliasC2F )
C2F->(DbSetOrder(1))
If C2F->( MsSeek( xFilial( "C2F" ) + cChvNF + cIdOrig ) ) 
	nDifalOri := C2F->C2F_VALOR
	cStrTxt += cDelimit		
	cStrTxt += "C101" + cDelimit																							//01 - REG  	 
	cStrTxt += Val2Str( IIF(C2F->(MsSeek(xFilial( "C2F" )+cChvNF+cIdFecp)),C2F->C2F_VALOR,0), 16, 2 ) + cDelimit																//02 - VL_FCP_UF_DEST
	cStrTxt += Val2Str( IIF(C2F->(MsSeek(xFilial( "C2F" )+cChvNF+cIdDest)),C2F->C2F_VALOR,0), 16, 2 ) + cDelimit	//03 - VL_ICMS_UF_DEST
	cStrTxt += Val2Str( nDifalOri, 16, 2 )+ cDelimit	//04 - VL_ICMS_UF_REM
	cStrTxt += CRLF	   
		
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C101",aTotRegC)	

EndIf                                            
		
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC105

Realiza a Emissao do Registro C105 - Operacoes com ICMS/ST Recolhido para
UF Diversa do Destinatario do Documento Fiscal (Codigo 55)

@Param		cStrTxt     -> String para gravacao do Registro 
			cChvNF      -> Chave da NF que sera gerada
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 10/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC105( cStrTxt, cChvNF )

Local cDelimit  := "|"

Local cAliasC2H := "C2H"    
Local cAliasC09 := "C09"  

DbSelectArea( cAliasC09 )
(cAliasC09)->(DbSetOrder(3))   

DbSelectArea( cAliasC2H )
(cAliasC2H)->(DbSetOrder(1))
If (cAliasC2H)->( MsSeek( xFilial( "C2H" ) + cChvNF ) )    
	If (cAliasC09)->( MsSeek( xFilial( "C09" ) + (cAliasC2H)->	C2H_UF ) )	    		
		cStrTxt += cDelimit		
		cStrTxt += "C105" + cDelimit 			     			      //01 - REG  	 
		cStrTxt += Alltrim( (cAliasC2H)->C2H_OPER ) + cDelimit      //02 - OPER     
		cStrTxt += Alltrim( (cAliasC09)->C09_UF   ) + cDelimit      //03 - UF   
		cStrTxt	+= CRLF	   
		
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C105",aTotRegC)	
							            	
	EndIf
EndIf                                            
		
Return ( Nil )     

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC110

Realiza a Emissao do Registro C110 - Informacao Complementar da Nota Fiscal 
(Codigo 01, 1B, 04 e 55 )

@Param		cStrTxt     -> String para gravacao do Registro  
			aNF         -> Informacoes da Nota Fiscal
			cChvNF      -> Chave da NF que sera gerada
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 10/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC110( cStrTxt, aNF, cChvNF )

Local cChvC21   := ""
Local cDelimit  := "|"                   

Local cAliasC21 := "C21"    
Local cAliasC3Q := "C3Q"      
                                                                                                     
DbSelectArea( cAliasC3Q )
(cAliasC3Q)->(DbSetOrder(3))

DbSelectArea( cAliasC21 )
(cAliasC21)->(DbSetOrder(1))
If (cAliasC21)->( MsSeek( xFilial( "C21" ) + cChvNF ) )    
	While (cAliasC21)->(!Eof()) .And. (cAliasC21)->C21_CHVNF ==  cChvNF
		If (cAliasC3Q)->( MsSeek( xFilial( "C3Q" ) + (cAliasC21)->	C21_CODINF ) )	    		
			
			cStrTxt += cDelimit			                                                			
			cStrTxt += "C110" + cDelimit			           						   //01 - REG  	 		
			
			xGerBlc0( "0450",  Alltrim( (cAliasC3Q)->(C3Q_CODINF) ), cFilSelBc, aWizardBc, cTabSpd )			
			cStrTxt += Alltrim( (cAliasC3Q)->(C3Q_CODINF) ) + cDelimit  //02 - COD_INF
			   
			cStrTxt += Left( Alltrim( StrTran( (cAliasC21)->C21_DESCRI, CRLF, "" ) ), 255 ) + cDelimit                 //03 - TXT_COMPL
			cStrTxt	+= CRLF				
			
			//Conta os registros para totalizar no bloco 9
			TaFContBlc("C110",aTotRegC)			
							
			//Monta a Chave do Registro C110, para geracao dos Registros Filhos
			cChvC21 := cChvNF + (cAliasC21)->C21_CODINF
			       
			//Grava Registro C111				
			RegC111( @cStrTxt, cChvC21 )
            
			//Grava Registro C112				
			RegC112( @cStrTxt, cChvC21 )

			//Grava Registro C113				
			RegC113( @cStrTxt, cChvC21 )
			
			//Grava Registro C114				
			RegC114( @cStrTxt, cChvC21 )
									            
			//Somente deve-se gerar o Registro C115 para os modelos 01|1B|04
			//e Operacoes de Saida                                          
		   	If aNf[1][5] $ "01|1B|04" .And. aNF[1][3] == "1"
				
				//Grava Registro C115				
				RegC115( @cStrTxt, cChvC21 )
			EndIf                                                                                                                                                   
			
			//Grava Registro C116				
			RegC116( @cStrTxt, cChvC21 )
						
		EndIf          
		(cAliasC21)->(DbSkip())
	EndDo
EndIf    

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC111

Realiza a Emissao do Registro C111 - Processo Referenciado

@Param		cStrTxt     -> String para gravacao do Registro 
			cChvC21     -> Chave da Tabela PAI C21
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 10/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC111( cStrTxt, cChvC21 )

Local cDelimit  := "|"

Local cAliasC22 := "C22"    
Local cAliasC1G := "C1G"  

DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC22 )
(cAliasC22)->(DbSetOrder(1))
If (cAliasC22)->( MsSeek( xFilial( "C22" ) + cChvC21 ) )    
	While (cAliasC22)->(!Eof()) .And. (cAliasC22)->(C22_CHVNF + C22_CODINF ) == cChvC21
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC22)->	C22_NUMERO) )	    					
			cStrTxt += cDelimit
			cStrTxt += "C111" + cDelimit 			           		  //01 - REG  	 		
			cStrTxt += Alltrim( (cAliasC1G)->C1G_NUMPRO ) + cDelimit //02 - NUM_PROC   
			cStrTxt += Alltrim( (cAliasC1G)->C1G_INDPRO ) + cDelimit //03 - IND_PROC
			cStrTxt	+= CRLF			  
			
			//Conta os registros para totalizar no bloco 9
			TaFContBlc("C111",aTotRegC)			
						
		EndIf   
		(cAliasC22)->(DbSkip())
	EndDo         
EndIf    

Return ( Nil )                 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC112

Realiza a Emissao do Registro C112 - Documento de Arrecadacao Referenciado

@Param		cStrTxt     -> String para gravacao do Registro 
			cChvC21     -> Chave da Tabela PAI C21
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 11/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC112( cStrTxt, cChvC21 )

Local cDelimit  := "|"
                    
Local cAliasC25 := "C25"    
Local cAliasC0R := "C0R"                             
Local cAliasC09 := "C09"

DbSelectArea( cAliasC0R )
(cAliasC0R)->(DbSetOrder(6))

DbSelectArea( cAliasC09 )
(cAliasC09)->(DbSetOrder(3))

DbSelectArea( cAliasC25 )
(cAliasC25)->(DbSetOrder(1))
If (cAliasC25)->( MsSeek( xFilial( "C25" ) + cChvC21 ) )    
	While (cAliasC25)->(!Eof()) .And. (cAliasC25)->(C25_CHVNF + C25_CODINF ) == cChvC21
		If (cAliasC0R)->( MsSeek( xFilial( "C0R" ) + (cAliasC25)->	C25_IDENTI ) )	    		
			If (cAliasC09)->( MsSeek( xFilial("C09") + (cAliasC0R)->C0R_UF ) )							
				cStrTxt += cDelimit								
				cStrTxt += "C112" + cDelimit		       			 											//01 - REG  	 		
				cStrTxt += Alltrim( (cAliasC0R)->C0R_CODDA ) + cDelimit     									//02 - COD_DA  	 		
				cStrTxt += Alltrim( (cAliasC09)->C09_UF     ) + cDelimit	 									//03 - UF  	 		
				cStrTxt += Alltrim( (cAliasC0R)->C0R_NUMDA  ) + cDelimit    									//04 - NUM_DA  	 		
				cStrTxt += Alltrim( (cAliasC0R)->C0R_CODAUT ) + cDelimit	 									//05 - COD_AUT  	 		
				cStrTxt += Val2Str( (cAliasC0R)->C0R_VLDA, 16, 2  ) + cDelimit									//06 - VL_DA  	 		
				cStrTxt += Alltrim( StrTran( DToC( (cAliasC0R)->C0R_DTVCT  ), "/", "" ) ) + cDelimit  		    //07 - DT_VCTO  	 		
				cStrTxt += Alltrim( StrTran( DToC( (cAliasC0R)->C0R_DTPGT  ), "/", "" ) ) + cDelimit  			//08 - DT_PGTO  	 					
				cStrTxt	+= CRLF	 
				
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("C112",aTotRegC)			
														
			EndIf			
		EndIf   
		(cAliasC25)->(DbSkip())
	EndDo         
EndIf    

Return ( Nil )         

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC113

Realiza a Emissao do Registro C113 - Documento Fiscal Referenciado

@Param		cStrTxt     -> String para gravacao do Registro 
			cChvC21     -> Chave da Tabela PAI C21
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 11/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC113( cStrTxt, cChvC21 )

Local cDelimit  := "|"
                    
Local cAliasC26 := "C26"    
Local cAliasC1H := "C1H"                             
Local cAliasC01 := "C01"

DbSelectArea( cAliasC1H )
(cAliasC1H)->(DbSetOrder(5))

DbSelectArea( cAliasC01 )
(cAliasC01)->(DbSetOrder(3))

DbSelectArea( cAliasC26 )
(cAliasC26)->(DbSetOrder(1))
If (cAliasC26)->( MsSeek( xFilial( "C26" ) + cChvC21 ) )    
	While (cAliasC26)->(!Eof()) .And. (cAliasC26)->(C26_CHVNF + C26_CODINF ) == cChvC21
		If (cAliasC1H)->( MsSeek( xFilial( "C1H" ) + (cAliasC26)->	C26_CODPAR ) )	    		
			If (cAliasC01)->( MsSeek( xFilial("C01") + (cAliasC26)->C26_CODMOD ) )											
				cStrTxt += cDelimit
				cStrTxt += "C113" + cDelimit                        						//01 - REG
				cStrTxt += Alltrim( (cAliasC26)->C26_INDOPE ) + cDelimit                   //02 - IND_OPER
				cStrTxt += Alltrim( (cAliasC26)->C26_INDEMI ) + cDelimit		            //03 - IND_EMIT

				//Geração do Registro 0150/0175
				xGerBlc0( "0150",  (cAliasC1H)->( C1H_CODPAR ), cFilSelBc, aWizardBc, cTabSpd )			
				cStrTxt += Alltrim( (cAliasC1H)->( C1H_CODPAR ) ) + cDelimit  //04 - COD_PART  
				
				cStrTxt += Alltrim( (cAliasC01)->C01_CODIGO ) + cDelimit	                //05 - COD_MOD
				cStrTxt += Alltrim( (cAliasC26)->C26_SERIE  ) + cDelimit	                //06 - SER
				cStrTxt += Alltrim( (cAliasC26)->C26_SUBSER ) + cDelimit	                //07 - SUB
				cStrTxt += Alltrim( (cAliasC26)->C26_NUMDOC ) + cDelimit	                //08 - NUM_DOC
				cStrTxt += StrTran(Dtoc( (cAliasC26)->C26_DTDOC  ), "/", "") + cDelimit   //09 - DT_DOC
				If TAFColumnPos( "C26_CHVELE" )				
					cStrTxt += Alltrim( (cAliasC26)->C26_CHVELE ) + cDelimit   				//10 - CHV_DOCe
				EndIf
				cStrTxt	+= CRLF	
				
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("C113",aTotRegC)		
														                                                                   
			EndIf			
		EndIf   
		(cAliasC26)->(DbSkip())
	EndDo         
EndIf    

Return ( Nil )                  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC114

Realiza a Emissao do Registro C114 - Cupom Fiscal Referenciado

@Param		cStrTxt     -> String para gravacao do Registro 
			cChvC21     -> Chave da Tabela PAI C21
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 11/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC114( cStrTxt, cChvC21 )

Local cDelimit  := "|"
                    
Local cAliasC27 := "C27"    
Local cAliasC01 := "C01"    
Local cAliasC0W := "C0W"                             

DbSelectArea( cAliasC01 )
(cAliasC01)->(DbSetOrder(3))

DbSelectArea( cAliasC0W )
(cAliasC0W)->(DbSetOrder(4))

DbSelectArea( cAliasC27 )
(cAliasC27)->(DbSetOrder(1))
If (cAliasC27)->( MsSeek( xFilial( "C27" ) + cChvC21 ) )    
	While (cAliasC27)->(!Eof()) .And. (cAliasC27)->(C27_CHVNF + C27_CODINF ) == cChvC21      
		If (cAliasC01)->( MsSeek( xFilial("C01") + (cAliasC27)->C27_CODMOD ) )
							    		
			//Apenas deve gerar o registro C114 quando o modelo da NF for 02|2D|2E
			If (cAliasC01)->C01_CODIGO $ "02|2D|2E"
				If (cAliasC0W)->( MsSeek( xFilial( "C0W" ) + (cAliasC27)->	C27_CODECF ) )	    		
										
					cStrTxt += cDelimit
					cStrTxt += "C114" + cDelimit                         							//01 - REG
					cStrTxt += Alltrim( (cAliasC01)->C01_CODIGO ) + cDelimit     				    //02 - COD_MOD
					cStrTxt += Alltrim( (cAliasC0W)->C0W_ECFFAB ) + cDelimit      				    //03 - ECF_FAB
					cStrTxt += Alltrim( (cAliasC0W)->C0W_ECFCX  ) + cDelimit      				    //04 - ECF_CX
					cStrTxt += Alltrim( (cAliasC27)->C27_NUMDOC ) + cDelimit      					//05 - NUM_DOC
					cStrTxt += StrTran( DToC( (cAliasC27)->C27_DTDOC ), "/", "" ) + cDelimit      //06 - DT_DOC
					cStrTxt	+= CRLF	 
					
					//Conta os registros para totalizar no bloco 9
					TaFContBlc("C114",aTotRegC)			
										
				EndIf			
			EndIf
		EndIf   
		(cAliasC27)->(DbSkip())
	EndDo         
EndIf    

Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC115

Realiza a Emissao do Registro C115 - Local da Coleta e/ou Entrega
(Codigo 01, 1B e 04)

@Param		cStrTxt     -> String para gravacao do Registro 
			cChvC21     -> Chave da Tabela PAI C21
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 11/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC115( cStrTxt, cChvC21 )
                    
Local cDelimit  := "|"

Local cAliasC28 := "C28"    
Local cAliasC16 := "C16"    
Local cAliasC1H := "C1H"   
Local cAliasC07 := "C07"                          
Local cAliasC09 := "C09"                          

Local aPartCol := { "", "", "", "" }  
Local aPartEnt := { "", "", "", "" }  

DbSelectArea( cAliasC16 )
(cAliasC16)->(DbSetOrder(3))

DbSelectArea( cAliasC1H )
(cAliasC1H)->(DbSetOrder(5))

DbSelectArea( cAliasC07 )
(cAliasC07)->(DbSetOrder(4))

DbSelectArea( cAliasC09 )
(cAliasC09)->(DbSetOrder(3))
DbSelectArea( cAliasC28 )
(cAliasC28)->(DbSetOrder(1))
If (cAliasC28)->( MsSeek( xFilial( "C28" ) + cChvC21 ) )    
	While (cAliasC28)->(!Eof()) .And. (cAliasC28)->(C28_CHVNF + C28_CODINF ) == cChvC21          
	    
		aPartCol := { "", "", "", "" }  
		aPartEnt := { "", "", "", "" }  
	
		If (cAliasC16)->( MsSeek( xFilial("C16") + (cAliasC28)->C28_INDCAR ) )			
	
			If (cAliasC1H)->( MsSeek( xFilial( "C1H" ) + (cAliasC28)->	C28_PARCOL ) )	    					
				If (cAliasC07)->( MsSeek( xFilial("C07") + (cAliasC1H)->C1H_UF + (cAliasC1H)->C1H_CODMUN ) ) .And.  ;
					(cAliasC09)->( MsSeek( xFilial("C09") + (cAliasC1H)->C1H_UF ) )
					aPartCol[4] := (cAliasC09)->C09_CODIGO + (cAliasC07)->C07_CODIGO          						
				EndIf
				aPartCol[1] := (cAliasC1H)->C1H_CNPJ
				aPartCol[2] := (cAliasC1H)->C1H_IE
				aPartCol[3] := (cAliasC1H)->C1H_CPF          
			EndIf
				
			If (cAliasC1H)->( MsSeek( xFilial( "C1H" ) + (cAliasC28)->	C28_PARENT ) )	    		
				If (cAliasC07)->( MsSeek( xFilial("C07") + (cAliasC1H)->C1H_UF + (cAliasC1H)->C1H_CODMUN ) ) .And. ;
  				   (cAliasC09)->( MsSeek( xFilial("C09") + (cAliasC1H)->C1H_UF ) )
					aPartEnt[4] := (cAliasC09)->C09_CODIGO + (cAliasC07)->C07_CODIGO          						
				EndIf
				aPartEnt[1] := (cAliasC1H)->C1H_CNPJ
				aPartEnt[2] := (cAliasC1H)->C1H_IE
				aPartEnt[3] := (cAliasC1H)->C1H_CPF          						
			EndIf
			
			//****************************************************************************
			//retirando caracteres como “.”, “/”, “-” dos campos IE_COL, IE_ENTG, CNPJ_COL, CPF_COL, CNPJ_ENTG e CPF_ENTG.			
			//IE_COL
			If aPartCol[2] $ "."
				aPartCol[2] := StrTran( aPartCol[2], ".", "")
			ElseIf aPartCol[2] $ "-"
				aPartCol[2] := StrTran( aPartCol[2], "-", "")
			ElseIf aPartCol[2] $ "/"
				aPartCol[2] := StrTran( aPartCol[2], "/", "")
			ElseIf aPartCol[2] $ "\"
				aPartCol[2] := StrTran( aPartCol[2], "\", "")
			EndIf
			
			//IE_ENTG
			If aPartEnt[2] $ "."
				aPartEnt[2] := StrTran( aPartEnt[2], ".", "")
			ElseIf aPartEnt[2] $ "-"
				aPartEnt[2] := StrTran( aPartEnt[2], "-", "")
			ElseIf aPartEnt[2] $ "/"
				aPartEnt[2] := StrTran( aPartEnt[2], "/", "")
			ElseIf aPartEnt[2] $ "\"
				aPartEnt[2] := StrTran( aPartEnt[2], "\", "")
			EndIf
			
			//CNPJ_COL
			If aPartCol[1] $ "."
				aPartCol[1] := StrTran( aPartCol[1], ".", "")
			ElseIf aPartCol[1] $ "-"
				aPartCol[1] := StrTran( aPartCol[1], "-", "")
			ElseIf aPartCol[1] $ "/"
				aPartCol[1] := StrTran( aPartCol[1], "/", "")
			ElseIf aPartCol[1] $ "\"
				aPartCol[1] := StrTran( aPartCol[1], "\", "")
			EndIf
			
			//CPF_COL
			If aPartCol[3] $ "."
				aPartCol[3] := StrTran( aPartCol[3], ".", "")
			ElseIf aPartCol[3] $ "-"
				aPartCol[3] := StrTran( aPartCol[3], "-", "")
			EndIf
			
			//CNPJ_ENTG
			If aPartEnt[1] $ "."
				aPartEnt[1] := StrTran( aPartEnt[1], ".", "")
			ElseIf aPartEnt[1] $ "-"
				aPartEnt[1] := StrTran( aPartEnt[1], "-", "")
			ElseIf aPartEnt[1] $ "/"
				aPartEnt[1] := StrTran( aPartEnt[1], "/", "")
			ElseIf aPartEnt[1] $ "\"
				aPartEnt[1] := StrTran( aPartEnt[1], "\", "")
			EndIf
				
			//CPF_ENTG
			If aPartEnt[3] $ "."
				aPartEnt[3] := StrTran( aPartEnt[3], ".", "")
			ElseIf aPartEnt[3] $ "-"
				aPartEnt[3] := StrTran( aPartEnt[3], "-", "")
			EndIf
			//############################################################################
			
			cStrTxt += cDelimit
			cStrTxt += "C115" + cDelimit                     			//01 - REG
			cStrTxt += Alltrim( (cAliasC16)->C16_CODIGO ) + cDelimit  	//02 - IND_CARGA
			cStrTxt += Alltrim( aPartCol[1] ) + cDelimit              	//03 - CNPJ_COL
			cStrTxt += Alltrim( aPartCol[2] ) + cDelimit              	//04 - IE_COL
			cStrTxt += Alltrim( aPartCol[3] ) + cDelimit			  		//05 - CPF_COL									                        
			cStrTxt += Alltrim( aPartCol[4] ) + cDelimit              	//06 - COD_MUN_COL
			cStrTxt += Alltrim( aPartEnt[1] ) + cDelimit              	//07 - CNPJ_ENTG
			cStrTxt += Alltrim( aPartEnt[2] ) + cDelimit              	//08 - IE_ENTG
			cStrTxt += Alltrim( aPartEnt[3] ) + cDelimit			   		//09 - CPF_ENTG									                        
			cStrTxt += Alltrim( aPartEnt[4] ) + cDelimit			   		//10 - COD_MUN_ENTG
			cStrTxt	+= CRLF	   
			
			//Conta os registros para totalizar no bloco 9
			TaFContBlc("C115",aTotRegC)								
								                                                                                                
		EndIf
		(cAliasC28)->(DbSkip())
	EndDo         
EndIf    

Return ( Nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC116

Realiza a Emissao do Registro C116 - Cupom Fiscal Eletronico Referenciado

@Param		cStrTxt     -> String para gravacao do Registro 
			cChvC21     -> Chave da Tabela PAI C21
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 14/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC116( cStrTxt, cChvC21 )

Local cDelimit  := "|"
                    
Local cAliasC27 := "C27"    
Local cAliasC01 := "C01"    
Local cAliasC0W := "C0W"                             

DbSelectArea( cAliasC01 )
(cAliasC01)->(DbSetOrder(3))

DbSelectArea( cAliasC0W )
(cAliasC0W)->(DbSetOrder(4))

DbSelectArea( cAliasC27 )
(cAliasC27)->(DbSetOrder(1))
If (cAliasC27)->( MsSeek( xFilial( "C27" ) + cChvC21 ) )    
	While (cAliasC27)->(!Eof()) .And. (cAliasC27)->(C27_CHVNF + C27_CODINF ) == cChvC21      
		If (cAliasC01)->( MsSeek( xFilial("C01") + (cAliasC27)->C27_CODMOD ) )
											
			//Apenas devemos gerar o registro C116 para NFs modelo 59 
			If (cAliasC01)->C01_CODIGO == "58"
				If (cAliasC0W)->( MsSeek( xFilial( "C0W" ) + (cAliasC27)->	C27_CODECF ) )	    							
					cStrTxt += cDelimit										
					cStrTxt += "C116" + cDelimit                        						//01 - REG
					cStrTxt += Alltrim( (cAliasC01)->C01_CODIGO ) + cDelimit      				//02 - COD_MOD
					cStrTxt += Alltrim( (cAliasC0W)->C0W_ECFFAB ) + cDelimit     				//03 - NR_SAT
					cStrTxt += Alltrim( (cAliasC27)->C27_CHVCFE ) + cDelimit      				//04 - CHV_CFE
					cStrTxt += Alltrim( (cAliasC27)->C27_NUMDOC ) + cDelimit      				//05 - NUM_CFE
					cStrTxt += StrTran( DToC( (cAliasC27)->C27_DTDOC ), "/", "" ) + cDelimit  //06 - DT_DOC
					cStrTxt	+= CRLF	  
					
					//Conta os registros para totalizar no bloco 9
					TaFContBlc("C116",aTotRegC)		
													
				EndIf			
			EndIf
		EndIf   
		(cAliasC27)->(DbSkip())
	EndDo         
EndIf                               

Return ( Nil )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC120

Complemento de Documento - Operacoes de Importacao ( Codigo 01 e 55 )

@Param		cStrTxt     -> String para gravacao do Registro 
			cChvNF      -> Chave da Tabela PAI 
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 14/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC120( cStrTxt, cChvNF )	

Local cDelimit  := "|"
                    
Local cAliasC23 := "C23"          

DbSelectArea( cAliasC23 )
(cAliasC23)->(DbSetOrder(1))
If (cAliasC23)->( MsSeek( xFilial( "C23" ) + cChvNF ) )    
	While (cAliasC23)->(!Eof()) .And. (cAliasC23)->(C23_FILIAL + C23_CHVNF) == xFilial("C23") + cChvNF      
		
		cStrTxt += cDelimit										
		cStrTxt += "C120" + cDelimit                        						
		cStrTxt += Alltrim( (cAliasC23)->C23_TIPO   ) + cDelimit      				
		cStrTxt += Alltrim( (cAliasC23)->C23_NUMDOC ) + cDelimit     				
		cStrTxt += Val2Str( (cAliasC23)->C23_VLRPIS, 16, 2 ) + cDelimit      				
		cStrTxt += Val2Str( (cAliasC23)->C23_VLRCOF, 16, 2 ) + cDelimit      				
		cStrTxt += Alltrim( (cAliasC23)->C23_NDRAW  ) + cDelimit      				
		cStrTxt	+= CRLF	  
		
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C120",aTotRegC)			
													
		(cAliasC23)->(DbSkip())
	EndDo         
EndIf                               

Return ( Nil )      
         
//-------------------------------------------------------------------
/*/{Protheus.doc} RegC130

Realiza a Emissao do Registro C130 - ISSQN, IRRF e Previdencia Social

@Param		cStrTxt     -> String para gravacao do Registro  
			cChvNF      -> Chave da NF que sera gerada
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 14/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC130( cStrTxt, cChvNF )  

Local cChvC130  := ""
Local cDelimit  := "|"

Local cAliasC2F := "C2F"
Local cAliasC3S := "C3S" 

Local nlI 		:= 0

Local lGeraC130 := .F.
                                                                                  
Local aTotImp   := { { 0, 0, 0 }, { 0, 0, 0 }, { 0, 0, 0 } }  

//ISSQN|IRRF|PREVIDENCIA
Local aCodImp   := { "01", "12", "13" } 

DbSelectArea( cAliasC3S )
(cAliasC3S)->(DbSetOrder(1))

DbSelectArea( cAliasC2F )
(cAliasC2F)->(DbSetOrder(1))   

//Realizo uma Buca pelos Codigos de Tributos que sao necessarios                   
//para a geracao do Arquivo, para nao executar o While na C2F para todos           
//os tipos de impostos possiveis!                                                                                                                                   
//Como eh possivel se ter o mesmo tributo duas vezes para a mesma NF o laco        
//se torna necessario para aglutinar os valores e posteriormente realizar a geracao
//do Registro C130                                                                 
For nlI := 1 To Len( aCodImp )
	If (cAliasC3S)->( MsSeek( xFilial( "C3S" ) + aCodImp[nlI] ) )    
		If (cAliasC2F)->( MsSeek( xFilial( "C2F" ) + cChvNF + (cAliasC3S)->C3S_ID ) )    
			
			cChvC130  := (cAliasC2F)->(C2F_CHVNF + C2F_CODTRI)
			lGeraC130 := .T.
			
			While (cAliasC2F)->(!Eof()) .And. (cAliasC2F)->(C2F_CHVNF + C2F_CODTRI) == cChvC130
                 
				 aTotImp[nlI,1] += Iif( nlI == 1, (cAliasC2F)->C2F_VLNT, 0 )
				 aTotImp[nlI,2] += (cAliasC2F)->C2F_BASE
				 aTotImp[nlI,3] += (cAliasC2F)->C2F_VALOR
				 				
				(cAliasC2F)->(DbSkip())
			EndDo               					
		EndIf
	EndIf
Next nlI

If lGeraC130                                               	
	cStrTxt += cDelimit
	cStrTxt += "C130" + cDelimit	           				  //01 - REG
	cStrTxt += Val2Str(  aTotImp[1,1],16, 2 ) + cDelimit      //02 - VL_SERV_NT
	cStrTxt += Val2Str(  aTotImp[1,2],16, 2 ) + cDelimit      //03 - VL_BC_ISSQN
	cStrTxt += Val2Str(  aTotImp[1,3],16, 2 ) + cDelimit      //04 - VL_ISSQN
	cStrTxt += Val2Str(  aTotImp[2,2],16, 2 ) + cDelimit      //05 - VL_BC_IRRF
	cStrTxt += Val2Str(  aTotImp[2,3],16, 2 ) + cDelimit      //06 - VL_IRRF
	cStrTxt += Val2Str(  aTotImp[3,2],16, 2 ) + cDelimit      //07 - VL_BC_PREV
	cStrTxt += Val2Str(  aTotImp[3,3],16, 2 ) + cDelimit      //08 - VL_PREV        
	cStrTxt	+= CRLF                     
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C130",aTotRegC)			
				
EndIf

Return ( Nil )           

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC140

Realiza a Emissao do Registro C140 - Fatura ( Codigo 01 )

@Param		cStrTxt     -> String para gravacao do Registro  
			cChvNF      -> Chave da NF que sera gerada
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 14/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC140( cStrTxt, cChvNF )  

Local cChvC29   := ""                          
Local cDelimit  := "|" 

Local cAliasC29 := "C29"
                                                                            
DbSelectArea( cAliasC29 )
(cAliasC29)->(DbSetOrder(1))   
If (cAliasC29)->( MsSeek( xFilial( "C29" ) + cChvNF ) )    
                       
	cStrTxt += cDelimit                                                	
	cStrTxt +=  "C140" + cDelimit	        														//01 - REG
	cStrTxt += Alltrim( (cAliasC29)->C29_INDEMI ) + cDelimit   									//02 - IND_EMIT
	cStrTxt += Alltrim( (cAliasC29)->C29_INDTIT ) + cDelimit   									//03 - IND_TIT
	cStrTxt += Alltrim( (cAliasC29)->C29_DESCRI ) + cDelimit										//04 - DESC_TIT
	cStrTxt += Alltrim( (cAliasC29)->C29_NUMTIT ) + cDelimit										//05 - NUM_TIT
	cStrTxt += Val2Str(  (cAliasC29)->C29_QTDPAR, 16, 0 ) + cDelimit		//06 - QTD_PARC
	cStrTxt += Val2Str(  (cAliasC29)->C29_VLRTOT, 16, 2 ) + cDelimit	//07 - VL_TIT
	cStrTxt	+= CRLF	    
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C140",aTotRegC)			
							                                                         	
	cChvC29   := cChvNF + (cAliasC29)->( C29_INDEMI + C29_INDTIT + C29_NUMTIT )
	
	//Grava Registro C141				
	RegC141( @cStrTxt, cChvC29 )  
	
	(cAliasC29)->(DbSkip())					
EndIf

Return ( Nil )        

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC141

Realiza a Emissao do Registro C141 - Vencimento da Fatura ( Codigo 01 )

@Param		cStrTxt     -> String para gravacao do Registro  
			cChvC29     -> Chave do Registro C140
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 14/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC141( cStrTxt, cChvC29 )  

Local cDelimit  := "|"
Local cAliasC2A := "C2A"    

DbSelectArea( cAliasC2A )
(cAliasC2A)->(DbSetOrder(1))
If (cAliasC2A)->( MsSeek( xFilial( "C2A" ) + cChvC29 ) )    
	While (cAliasC2A)->(!Eof()) .And. (cAliasC2A)->(C2A_CHVNF + C2A_INDEMI + C2A_INDTIT + C2A_NUMTIT ) == cChvC29
					
		cStrTxt	+= cDelimit			
		cStrTxt	+= "C141" + cDelimit										            				  //01 - REG
		cStrTxt	+= Right( Alltrim( (cAliasC2A)->C2A_NUMPAR ), 2 ) + cDelimit 							  //02 - NUM_PARC
		cStrTxt	+= Alltrim( StrTran( DToC( (cAliasC2A)->C2A_VECTO ), "/", "" ) ) + cDelimit 			  //03 - DT_VCTO
		cStrTxt	+= Val2Str(  (cAliasC2A)->C2A_VLRPAR, 16, 2 ) + cDelimit   //04 - VL_PARC		
		cStrTxt	+= CRLF	 
		
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C141",aTotRegC)			
							
		(cAliasC2A)->(DbSkip())
	EndDo         
EndIf    

Return ( Nil )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC160

Realiza a Emissao do Registro C160 - Volumes Transportados ( Codigo 01 e 04 ) 
Exceto Combustiveis

@Param		cStrTxt     -> String para gravacao do Registro  
			cChvNF      -> Chave da NF que sera gerada
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 15/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC160( cStrTxt, cChvNF )  

Local cCodPar   := "" 
Local cCodVei   := ""    
Local cUF       := ""                                                                           

Local cDelimit  := "|"

Local cAliasC2B := "C2B"
Local cAliasC1H := "C1H"
Local cAliasC0Q := "C0Q"
Local cAliasC09 := "C09"

DbSelectArea( cAliasC1H )
(cAliasC1H)->(DbSetOrder(5))   

DbSelectArea( cAliasC0Q )
(cAliasC0Q)->(DbSetOrder(4))   

DbSelectArea( cAliasC09 )
(cAliasC09)->(DbSetOrder(3))

DbSelectArea( cAliasC2B )
(cAliasC2B)->(DbSetOrder(1))   
If (cAliasC2B)->( MsSeek( xFilial( "C2B" ) + cChvNF ) )    

	If (cAliasC1H)->(MsSeek( xFilial("C1H") + (cAliasC2B)->C2B_CODPAR ) )

		//Geração do Registro 0150/0175
		xGerBlc0( "0150",  (cAliasC1H)->( C1H_CODPAR ), cFilSelBc, aWizardBc, cTabSpd )						    
	    cCodPar := (cAliasC1H)->( C1H_CODPAR )
	    
	EndIf
	
	If (cAliasC0Q)->(MsSeek( xFilial("C0Q") + (cAliasC2B)->C2B_CODVEI ) )
		cCodVei := (cAliasC0Q)->C0Q_PLACA
		
		If (cAliasC09)->(MsSeek( xFilial("C09") + (cAliasC0Q)->C0Q_UF ) )
			cUF := (cAliasC09)->C09_UF
		EndIf
	EndIf

	cStrTxt += cDelimit		
	cStrTxt += "C160" + cDelimit	  																//01 - REG
	cStrTxt += Alltrim( cCodPar ) + cDelimit                   										//02 - COD_PART
	cStrTxt += Alltrim( cCodVei ) + cDelimit                   										//03 - VEIC_ID
	cStrTxt += Val2Str(  (cAliasC2B)->C2B_QTDVOL, 16 ,0 ) + cDelimit										//04 - QTD_VOL	
	cStrTxt += Val2Str(  (cAliasC2B)->C2B_PESBRT, 16, 2 ) + cDelimit	//05 - PESO_BRT	
	cStrTxt += Val2Str(  (cAliasC2B)->C2B_PESLIQ, 16, 2 ) + cDelimit	//06 - PESO_LIQ	
	cStrTxt += Alltrim( cUF ) + cDelimit					    									//07 - UF_ID
	cStrTxt	+= CRLF	   
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C160",aTotRegC)				
			                                                         			
EndIf

Return ( Nil )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC165

Realiza a Emissao do Registro C165 - Operacoes com Combustiveis ( Codigo 01 )

@Param		cStrTxt     -> String para gravacao do Registro  
			cChvNF      -> Chave da NF que sera gerada
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 15/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC165( cStrTxt, cChvNF )  

Local cCodPar   := "" 
Local cCodVei   := ""    
Local cUF       := ""

Local cDelimit  := "|"

Local cAliasC2B := "C2B"
Local cAliasC1H := "C1H"
Local cAliasC0Q := "C0Q"
Local cAliasC09 := "C09"
                                                                           
DbSelectArea( cAliasC1H )
(cAliasC1H)->(DbSetOrder(5))   

DbSelectArea( cAliasC0Q )
(cAliasC0Q)->(DbSetOrder(4))   

DbSelectArea( cAliasC09 )
(cAliasC09)->(DbSetOrder(3))

DbSelectArea( cAliasC2B )
(cAliasC2B)->(DbSetOrder(1))   
If (cAliasC2B)->( MsSeek( xFilial( "C2B" ) + cChvNF ) )    
    
	While (cAliasC2B)->(!Eof()) .And. cChvNF == (cAliasC2B)->C2B_CHVNF
		
		If (cAliasC1H)->(MsSeek( xFilial("C1H") + (cAliasC2B)->C2B_CODPAR ) )
		    
			//Geração do Registro 0150/0175
			xGerBlc0( "0150",  (cAliasC1H)->( C1H_CODPAR ), cFilSelBc, aWizardBc, cTabSpd )				    
		    cCodPar := (cAliasC1H)->( C1H_CODPAR )
		    
		EndIf
		
		If (cAliasC0Q)->(MsSeek( xFilial("C0Q") + (cAliasC2B)->C2B_CODVEI ) )
			cCodVei := (cAliasC0Q)->C0Q_PLACA
			
			If (cAliasC09)->(MsSeek( xFilial("C09") + (cAliasC0Q)->C0Q_UF ) )
				cUF := (cAliasC09)->C09_UF
			EndIf
		EndIf
		                                              
		cStrTxt += cDelimit
		cStrTxt += "C165" + cDelimit	  																//01 - REG
		cStrTxt += Alltrim( cCodPar )+ cDelimit                              							//02 - COD_PART
		cStrTxt += Alltrim( cCodVei )+ cDelimit                                       					//03 - VEIC_ID
		cStrTxt += Alltrim( (cAliasC2B)->C2B_CODAUT )+ cDelimit                      					//04 - COD_AUT
		cStrTxt += Alltrim( (cAliasC2B)->C2B_PASSE  )+ cDelimit                      				    //05 - NR_PASSE
		cStrTxt += Alltrim( StrTran( (cAliasC2B)-> C2B_HORA, ":", "" )  )+ cDelimit 				    //06 - HORA	
		cStrTxt += Val2Str(  (cAliasC2B)->C2B_TEMPER, 16, 1 )+ cDelimit   //07 - TEMPER
		cStrTxt += Val2Str( (cAliasC2B)->C2B_QTDVOL, 16, 0 ) + cDelimit                      				    			//08 - QTD_VOL
		cStrTxt += Val2Str(  (cAliasC2B)->C2B_PESBRT, 16, 2 )+ cDelimit   //09 - PESO_BRT
		cStrTxt += Val2Str(  (cAliasC2B)->C2B_PESLIQ, 16, 2 )+ cDelimit   //10 - PESO_LIQ
		cStrTxt += Alltrim( (cAliasC2B)->C2B_NOMMOT )+ cDelimit                      					//11 - NOM_MOT
		cStrTxt += Alltrim( (cAliasC2B)->C2B_CPF )+ cDelimit		                   					//12 - CPF
		cStrTxt += Alltrim( cUF )+ cDelimit					                       						//13 - UF_ID
		cStrTxt	+= CRLF			    
		
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C165",aTotRegC)					
				                                                         
		(cAliasC2B)->(DbSkip())
	EndDo		
EndIf     

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC170

Realiza a Emissao do Registro C170 - Itens do Documento ( Codigo 01, 1B, 04 e 55 )
e seus respectivos filhos

@Param		cStrTxt02   -> String para gravacao do Registro 
			aItensNF	-> Array com dados do Item da NF   
			aNF         -> Array Com dados da Nota Fiscal
			aTrib		-> Array com os tributos do item
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 16/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC170( cStrTxt02, aItensNF, aNf, aTrib )

Local cChvPai  := ""  
Local lGerC170 := .F.                   

Local nQtde := Iif( aItensNF[1][4] == 0, 1, aItensNF[1][4] )

Local cDelimit := "|"

Local cDescrComp := STRTRAN(aItensNF[1][3], CRLF, "") //04 - DESCR_COMPL
DbSelectArea("C37")
C37->(DbSetOrder(1))

//Atualizo a Chave de geracao dos registros filhos para Numero da 
//Chave da NF + Numero do Item                                    
cChvPai := ( aNf[1][1] + aItensNf[1][1] )
                      
//Verifico se Existe Item a ser Gravado
If !Empty( aItensNF[1][1] ) .And. !Empty( aItensNF[1][2] ) 
	
	//Para Notas Fiscais modelo 55 ( Nota Fiscal Eletronica ) a informacao do C170 apenas deve ser gerada
	//caso o registro C176 seja gerado tambem, sendo assim verifico se o mesmo sera gerado mais abaixo
	If aNf[1][5] == "55" 
		If aNF[1][4] == "1" //Verifica se o Indicador do emitente do documento fiscal é igual a terceiros
			//If C37->(MsSeek( xFilial("C37") + cChvPai ) )
				lGerC170 := .T.
			//EndIf	
		EndIf
	Else
		lGerC170 := .T.
	EndIf
	
	If lGerC170
		cStrTxt02 += cDelimit			    							
		cStrTxt02 += "C170" + cDelimit 			 	 												  //01 - REG
		cStrTxt02 += Alltrim( aItensNF[1][1] ) + cDelimit	 										  //02 - NUM_ITEM				 	 
		
		//Geração do Registro 0200
		xGerBlc0( "0200",  Alltrim( aItensNF[1][2] ), cFilSelBc, aWizardBc, cTabSpd, Alltrim( aItensNF[1][5] ) )						
		cStrTxt02 += Alltrim( aItensNF[1][2] ) + cDelimit	 										  //03 - COD_ITEM
						 	 
		cStrTxt02 += Alltrim( cDescrComp ) + cDelimit	 									      //04 - DESCR_COMPL				 	 
		cStrTxt02 += Val2Str( nQtde, 16, 5 ) + cDelimit											  //05 - QTD				 	 
		
		//Geração do Registro 0190
		xGerBlc0( "0190",  Alltrim( aItensNF[1][5] ), cFilSelBc, aWizardBc, cTabSpd )
		cStrTxt02 += Alltrim( aItensNF[1][5] ) + cDelimit	 										  //06 - UNID				 	 
		
		cStrTxt02 += Val2Str( aItensNF[1][24], 16, 2 ) + cDelimit 								      //07 - VL_ITEM					 	 
		cStrTxt02 += Val2Str( aItensNF[1][7], 16, 2 ) + cDelimit      								  //08 - VL_DESC					 	 
		cStrTxt02 += Alltrim( aItensNF[1][8] ) + cDelimit	 										  //09 - IND_MOV				 	 	
	    	
		//Se o campo referente ao CST de ICMS para Notas Fiscais de Complemento              
		//nao estiver vazio, utilizo o mesmo para geracao do registro, caso contrario utilizo
		//o CST amarrado natabela C35 ( Tributo do Item )                                    
		If Empty( aTrib[10]  ) 
			cStrTxt02 += Alltrim( aItensNF[1][25]  ) + cDelimit       									  //10 - CST_ICMS	 	
		Else
			cStrTxt02 += Alltrim( aTrib[10] ) + cDelimit       									  //10 - CST_ICMS	 	
		EndIf
		
		cStrTxt02 += Alltrim( aItensNF[1][9] ) + cDelimit   	 									  //11 - CFOP					 	 
		
		//Geração do Registro 0400
		xGerBlc0( "0400",  Alltrim( aItensNF[1][10] ), cFilSelBc, aWizardBc, cTabSpd )
		cStrTxt02 += Alltrim( aItensNF[1][10]) + cDelimit	     									  //12 - COD_NAT
						 	 
		cStrTxt02 += Val2Str(  aTrib[1], 16, 2 ) + cDelimit			  //13 - VL_BC_ICMS	 
		cStrTxt02 += Val2Str(  aTrib[12], 16, 2 ) + cDelimit			  //14 - ALIQ_ICMS	 
		cStrTxt02 += Val2Str(  aTrib[2], 16, 2 ) + cDelimit			  //15 - VL_ICMS	 
		cStrTxt02 += Val2Str(  aTrib[3], 16, 2 ) + cDelimit			  //16 - VL_BC_ICMS_ST	 
		cStrTxt02 += Val2Str(  aTrib[13], 16, 2 ) + cDelimit			  //17 - ALIQ_ST	 
		cStrTxt02 += Val2Str(  aTrib[4], 16, 2 ) + cDelimit			  //18 - VL_ICMS_ST	 
		cStrTxt02 += Alltrim( aItensNF[1][11] ) + cDelimit	 	 									  //19 - IND_APUR
		cStrTxt02 += Alltrim( aTrib[11] ) + cDelimit	 		 									  //20 - CST_IPI						 	 	
		cStrTxt02 += "" + cDelimit   		    	 	 											  //21 - COD_ENQ					 	 
		cStrTxt02 += Val2Str(  aTrib[14], 16, 2 ) + cDelimit			  //22 - VL_BC_IPI
		cStrTxt02 += Val2Str(  aTrib[15], 16, 2 ) + cDelimit			  //23 - ALIQ_IPI
		cStrTxt02 += Val2Str(  aTrib[5], 16, 2  ) + cDelimit			  //24 - VL_IPI	                   	                                                                     
		cStrTxt02 += Alltrim( aTrib[16] ) + cDelimit		  	 									  //25 - CST_PIS
		
		If aTrib[17] > 0				 	 
			cStrTxt02 += Val2Str(  aTrib[17], 16, 2 ) + cDelimit			//26 - VL_BC_PIS
		Else
			cStrTxt02 += "" + cDelimit										//26 - VL_BC_PIS
		EndIf
		
		If aTrib[18] > 0
			cStrTxt02 += Val2Str(  aTrib[18], 16, 4 ) + cDelimit		  //27 - ALIQ_PIS
		Else
			cStrTxt02 += "" + cDelimit										//27 - ALIQ_PIS
		EndIf
		
		If aTrib[19] > 0
			cStrTxt02 += Val2Str(  aTrib[19], 16, 3 ) + cDelimit		 	  //28 - QUANT_BC_PIS
		Else
			cStrTxt02 += "" + cDelimit										//28 - QUANT_BC_PIS
		EndIf
		
		If aTrib[20] > 0
			cStrTxt02 += Val2Str(  aTrib[20], 16, 4 ) + cDelimit		  //29 - ALIQ_PIS
		Else
			cStrTxt02 += "" + cDelimit										//29 - ALIQ_PIS
		EndIf
		
		cStrTxt02 += Val2Str(  aTrib[6], 16, 2 ) + cDelimit			  //30 - VL_PIS	                    	
		cStrTxt02 += Alltrim( aTrib[22] ) + cDelimit		 	 									  //31 - CST_COFINS	
		
		If aTrib[23] > 0
			cStrTxt02 += Val2Str(  aTrib[23], 16, 2 ) + cDelimit			  //32 - VL_BC_COFINS
		Else
			cStrTxt02 += "" + cDelimit										//32 - VL_BC_COFINS
		EndIf
		
		If aTrib[24] > 0
			cStrTxt02 += Val2Str(  aTrib[24], 16, 4 ) + cDelimit		  //33 - ALIQ_COFINS
		Else
			cStrTxt02 += "" + cDelimit									   //33 - ALIQ_COFINS
		EndIf
		
		If aTrib[25] > 0
			cStrTxt02 += Val2Str(  aTrib[25], 16, 3 ) + cDelimit	   		  //34 - QUANT_BC_COFINS
		Else
			cStrTxt02 += "" + cDelimit									   //34 - QUANT_BC_COFINS
		EndIf
		
		If aTrib[26] > 0
			cStrTxt02 += Val2Str(  aTrib[26], 16, 4 ) + cDelimit		  //35 - ALIQ_COFINS
		Else
			cStrTxt02 += "" + cDelimit									   //35 - ALIQ_COFINS
		EndIf
		
		cStrTxt02 += Val2Str(  aTrib[7], 16, 2 ) + cDelimit			  //36 - VL_COFINS
		
		xGerBlc0( "0500",  Alltrim( aItensNF[1][12] ), cFilSelBc, aWizardBc, cTabSpd)		
		cStrTxt02 += Alltrim( aItensNF[1][12] ) + cDelimit 	 									  //37 - COD_CTA  
		
		cStrTxt02 += CRLF			 
		
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C170",aTotRegC)		
	EndIf		
									     	
	//Verifica se o Modelo da NF eh 01|55
	If aNf[1][5] $ "01|55" .And. lGerC170												
													
		//Operacao de Entrada
		If aNF[1][3] == "0"   														
			RegC171( @cStrTxt02, cChvPai )  
		EndIf                                                                   
										
		//Operacao de Saidas 				
		If aNF[1][3] == "1"   																			
			
			//Verifica se o modelo da NF eh 01
			If aNf[1][5] == "01"																				
				RegC172( @cStrTxt02, aTrib )  
			EndIf				                    		
		EndIf                                                                   
		
		RegC173( @cStrTxt02, cChvPai )  
            
		//Operacao de Saidas 					
		If aNF[1][3] == "1"  
		 																			
			//Verifica se o modelo da NF eh 01
			If aNf[1][5] == "01"																				
				RegC174( @cStrTxt02, cChvPai )  
			EndIf
		EndIf

		RegC175( @cStrTxt02, cChvPai )  
		
		//Operacao de Saidas 					
		If aNF[1][3] == "1" 				
			RegC176( @cStrTxt02, cChvPai )  
		EndIf	
																	
	EndIf

	//Operacao de Saida  
	If aNF[1][3] == "1" .And. lGerC170		
								
		RegC177( @cStrTxt02, aItensNf )  
								
		RegC178( @cStrTxt02, aItensNf )  
								
		//Verifica se o Modelo da NF eh 01
		If aNf[1][5] == "01"     											
			RegC179( @cStrTxt02, aItensNf )  
		EndIf
	EndIf															
	
EndIf
										
Return ( Nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC171

Realiza a Emissao do Registro C171 - Armazenamento de Combustiveis( Codigo 01 e 55 )

@Param		cStrTxt02   -> String para gravacao do Registro  
			cChvNF      -> Chave do Registro C170
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 16/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC171( cStrTxt02, cChvNF )  

Local cDelimit  := "|"

Local cAliasC36 := "C36"

DbSelectArea(cAliasC36)
(cAliasC36)->(DbSetOrder(1))
If (cAliasC36)->(MsSeek( xFilial("C36") + cChvNF ) )
	While (cAliasC36)->(!Eof()) .And. cChvNF == (cAliasC36)->( C36_CHVNF + C36_NUMITE )
		
		cStrTxt02 += cDelimit		
		cStrTxt02 += "C171" + cDelimit	        													  		//01 - REG
		cStrTxt02 += Alltrim( (cAliasC36)->C36_NUMTAN ) + cDelimit									   		//02 - NUM_TANQUE
		cStrTxt02 += Val2Str(  (cAliasC36)->C36_QUANT, 16, 3 ) + cDelimit	//03 - QTDE				
		cStrTxt02 += CRLF	          
		
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C171",aTotRegC)			
					
		(cAliasC36)->(DbSkip())
	EndDo
EndIf

Return ( Nil )    

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC172

Realiza a Emissao do Registro C172 - Operacoes com ISSQN ( Codigo 01 )

@Param		cStrTxt02   -> String para gravacao do Registro  
			aTrib       -> Valores de Impostos do Item
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 16/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC172( cStrTxt02, aTrib )  

Local cDelimit := "|"

//Verifico se Existem valores de ISS para geracao do Registro C172
If ( aTrib[28] + aTrib[29] + aTrib[30] ) > 0  
	                              
	cStrTxt02 += cDelimit	
	cStrTxt02 += "C172" + cDelimit     												    //01 - REG	     
	cStrTxt02 += Val2Str(  aTrib[28], 16, 2 ) + cDelimit	//02 - VL_BC_ISSQN     
	cStrTxt02 += Val2Str(  aTrib[29], 16, 2 ) + cDelimit	//03 - ALIQ_ISSQN     
	cStrTxt02 += Val2Str(  aTrib[30], 16, 2 ) + cDelimit  //04 - VL_ISSQN  
	cStrTxt02 += CRLF	
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C172",aTotRegC)				
		
EndIf

Return ( Nil )                              

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC173

Realiza a Emissao do Registro C173 - Operacoes com Medicamentos ( Codigo 01 e 55 )

@Param		cStrTxt02   -> String para gravacao do Registro  
			cChvNF      -> Chave do Registro C170
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 17/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC173( cStrTxt02, cChvNF )  

Local cDelimit := "|"

Local cAliasC31 := "C31"
 
DbSelectArea(cAliasC31)
(cAliasC31)->(DbSetOrder(1))
If (cAliasC31)->(MsSeek( xFilial("C31") + cChvNF ) )
	While (cAliasC31)->(!Eof()) .And. cChvNF == (cAliasC31)->( C31_CHVNF + C31_NUMITE ) 
		
		cStrTxt02 += cDelimit
		cStrTxt02 += "C173" + cDelimit     				  		  										  //01 - REG	     
		cStrTxt02 += Alltrim( (cAliasC31)->C31_LOTE    ) + cDelimit 									  //02 - LOTE_MED
		cStrTxt02 += Val2Str(  (cAliasC31)->C31_QUANT, 16, 3 ) + cDelimit //03 - QTD_ITEM
		cStrTxt02 += Alltrim( StrTran( DToC( (cAliasC31)->C31_DTFAB ), "/", "" )) + cDelimit 	      //04 - DT_FAB
		cStrTxt02 += Alltrim( StrTran( DToC( (cAliasC31)->C31_DTVAL ), "/", "" )) + cDelimit 		  //05 - DT_VAL
		cStrTxt02 += Alltrim( (cAliasC31)->C31_INDMED  ) + cDelimit 									  //06 - IND_MED
  		cStrTxt02 += Alltrim( (cAliasC31)->C31_TPPROD  ) + cDelimit 									  //07 - TP_PROD
		cStrTxt02 += Val2Str(  (cAliasC31)->C31_VLTBMX, 16, 2 ) + cDelimit //08 - VL_TAB_MAX
		cStrTxt02 += CRLF	 
		
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C173",aTotRegC)						
		
		(cAliasC31)->(DbSkip())	
	EndDo

EndIf
	
Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC174

Realiza a Emissao do Registro C174 -Operacoes Com Armas de Fogo ( Codigo 01 )

@Param		cStrTxt02   -> String para gravacao do Registro  
			cChvNF      -> Chave do Registro C170
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 17/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC174( cStrTxt02, cChvNF )  

Local cDelimit  := "|"

Local cAliasC33 := "C33"

DbSelectArea(cAliasC33)
(cAliasC33)->(DbSetOrder(1))
If (cAliasC33)->(MsSeek( xFilial("C33") + cChvNF ) )
	While (cAliasC33)->(!Eof()) .And. cChvNF == (cAliasC33)->( C33_CHVNF + C33_NUMITE ) 
	   
		cStrTxt02 += cDelimit		    		
		cStrTxt02 += "C174" + cDelimit     	 							//01 - REG	     
   		cStrTxt02 += Alltrim( (cAliasC33)->C33_INDARM ) + cDelimit 	//02 - IND_ARM		
		cStrTxt02 += Alltrim( (cAliasC33)->C33_NUMARM ) + cDelimit 	//03 - NUM_ARM				
		cStrTxt02 += Alltrim( StrTran( (cAliasC33)->C33_DESCRI, CRLF, "" ) ) + cDelimit 	//04 - DESCR_COMPL				
		cStrTxt02 += CRLF    
		
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C174",aTotRegC)					
																				
		(cAliasC33)->(DbSkip())	
	EndDo

EndIf
	
Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC175

Realiza a Emissao do Registro C175 - Operacoes com Veiculos Novos ( Codigo 01 e 55 )

@Param		cStrTxt02   -> String para gravacao do Registro  
			cChvNF      -> Chave do Registro C170
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 17/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC175( cStrTxt02, cChvNF )  

Local cUf       := ""
Local cDelimit  := "|"

Local cAliasC34 := "C34"                        
Local cAliasC09 := "C09"

DbSelectArea( cAliasC09 )
(cAliasC09)->(DbSetOrder(3))

DbSelectArea(cAliasC34)
(cAliasC34)->(DbSetOrder(1))
If (cAliasC34)->(MsSeek( xFilial("C34") + cChvNF ) )
	While (cAliasC34)->(!Eof()) .And. cChvNF == (cAliasC34)->( C34_CHVNF + C34_NUMITE ) 
			
		If (cAliasC09)->(MsSeek( xFilial("C09") + (cAliasC34)->C34_UF ) )
			cUf := (cAliasC09)->C09_UF
		Else
			cUf := " "	
		EndIf
		
		cStrTxt02 += cDelimit	    		
		cStrTxt02 += "C175" + cDelimit 	 		  							//01 - REG	     
		cStrTxt02 += Alltrim( (cAliasC34)->C34_INDVEI ) + cDelimit 		//02 - IND_VEIC_OPER 			
		cStrTxt02 += Alltrim( (cAliasC34)->C34_CNPJ   ) + cDelimit 		//03 - CNPJ 			
		cStrTxt02 += Alltrim( cUf ) + cDelimit  						   	//04 - UF 			
		cStrTxt02 += Alltrim ( (cAliasC34)->C34_CHASSI  ) + cDelimit 	 	//05 - CHASSI_VEIC		
		cStrTxt02 += CRLF		
		
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C175",aTotRegC)					
																				
		(cAliasC34)->(DbSkip())	
	EndDo

EndIf
	
Return ( Nil )         

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC176

Realiza a Emissao do Registro C176 - Ressarcimento de ICMS em Operacoes com 
Substituicao Tributaria ( Codigo 01 e 55 )

@Param		cStrTxt02   -> String para gravacao do Registro  
			cChvNF      -> Chave do Registro C170
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 17/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC176( cStrTxt02, cChvNF )  

Local cDelimit  := "|"

Local cAliasC37 := "C37"                        
Local cAliasC01 := "C01"
Local cAliasC1H := "C1H"

DbSelectArea( cAliasC01 )
(cAliasC01)->(DbSetOrder(3))

DbSelectArea( cAliasC1H )
(cAliasC1H)->(DbSetOrder(5))

DbSelectArea(cAliasC37)
(cAliasC37)->(DbSetOrder(1))
If (cAliasC37)->(MsSeek( xFilial("C37") + cChvNF ) )
	While (cAliasC37)->(!Eof()) .And. cChvNF == (cAliasC37)->( C37_CHVNF + C37_NUMITE ) 			
		If (cAliasC01)->(MsSeek( xFilial("C01") + (cAliasC37)->C37_CODMOD ) )
			If (cAliasC1H)->(MsSeek( xFilial("C1H") + (cAliasC37)->C37_CODPAR ) )
			    
				cStrTxt02 += cDelimit
				cStrTxt02 += "C176" + cDelimit  	 				   				   					//01 - REG	     
				cStrTxt02 += Alltrim( (cAliasC01)->C01_CODIGO  ) + cDelimit    							//02 - COD_MOD_ULT_E
				cStrTxt02 += Alltrim( (cAliasC37)->C37_NUMDOC  ) + cDelimit    				   			//03 - NUM_DOC_UTL_E
				cStrTxt02 += Alltrim( (cAliasC37)->C37_SERIE   ) + cDelimit    							//04 - SER_UTL_E
				cStrTxt02 += Alltrim( StrTran( DToC( (cAliasC37)->C37_DTDOC ), "/", "" ) ) + cDelimit	//05 - DT_UTL_E
				
				//Geração do Registro 0150/0175
				xGerBlc0( "0150",  (cAliasC1H)->( C1H_CODPAR ), cFilSelBc, aWizardBc, cTabSpd )						
				cStrTxt02 += Alltrim( (cAliasC1H)->( C1H_CODPAR )  ) + cDelimit    						//06 - COD_PART_ULT_E
				
				cStrTxt02 += Val2Str(  (cAliasC37)->C37_QUANT, 16, 3 ) + cDelimit    					//07 - QUANT_ULT_E
				cStrTxt02 += Val2Str(  (cAliasC37)->C37_VLITEM, 16, 3  ) + cDelimit    					//08 - VL_UNIT_UTL_E
				cStrTxt02 += Val2Str(  (cAliasC37)->C37_VLBCST, 16, 3  ) + cDelimit    					//09 - VL_UNIT_BC_ST
				cStrTxt02 += Alltrim(  (cAliasC37)->C37_CHVULT  ) + cDelimit    						//10 - CHAVE_NFE_ULT_E																																
				cStrTxt02 += Alltrim(  (cAliasC37)->C37_NUMULT  ) + cDelimit    						//11 - NUM_ITEM_ULT_E
				cStrTxt02 += Val2Str(  (cAliasC37)->C37_VLBICM, 16, 2  ) + cDelimit    					//12 - VL_UNIT_BC_ICMS_ULT_E
				cStrTxt02 += Val2Str(  (cAliasC37)->C37_ALIQIC, 16, 2  ) + cDelimit    					//13 - ALIQ_ICMS_ULT_E
				cStrTxt02 += Val2Str(  (cAliasC37)->C37_VLLIMI, 16, 2  ) + cDelimit    					//14 - VL_UNIT_LIMITE_BC_ICMS_ULT_E
				cStrTxt02 += Val2Str(  (cAliasC37)->C37_VLUICM, 16, 3  ) + cDelimit    					//15 - VL_UNIT_ICMS_ULT_E
				cStrTxt02 += Val2Str(  (cAliasC37)->C37_ALIQST, 16, 2  ) + cDelimit    					//16 - ALIQ_ST_ULT_E
				cStrTxt02 += Val2Str(  (cAliasC37)->C37_VLURES, 16, 3  ) + cDelimit    					//17 - VL_UNIT_RES
				cStrTxt02 += Alltrim(  (cAliasC37)->C37_CODRES ) + cDelimit    							//18 - COD_RESP_RET
				cStrTxt02 += Alltrim(  (cAliasC37)->C37_CODMOT ) + cDelimit    							//19 - COD_MOT_RES
				cStrTxt02 += Alltrim(  (cAliasC37)->C37_CHVRET ) + cDelimit    							//20 - CHAVE_NFE_RET
				cStrTxt02 += Alltrim(  Posicione("C1H",5,xFilial("C1H")+(cAliasC37)->C37_CODPRE,"C1H_CODPAR") ) + cDelimit  //21 - COD_PART_NFE_RET
				cStrTxt02 += Alltrim(  (cAliasC37)->C37_SERNFE ) + cDelimit    							//22 - SER_NFE_RET 
				cStrTxt02 += Alltrim(  (cAliasC37)->C37_NUMNFE ) + cDelimit    							//23 - NUM_NFE_RET
				cStrTxt02 += Alltrim(  (cAliasC37)->C37_NITEMR ) + cDelimit    							//24 - ITEM_NFE_RET
				cStrTxt02 += Alltrim(  (cAliasC37)->C37_CODMDA ) + cDelimit    							//25 - COD_DA
				cStrTxt02 += Alltrim(  (cAliasC37)->C37_NUMDA  ) + cDelimit    							//26 - NUM_DA								
				cStrTxt02 += CRLF	
				
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("C176",aTotRegC)											
																										
            EndIf
    	EndIf	
		(cAliasC37)->(DbSkip())	
	EndDo
EndIf
	
Return ( Nil )       

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC177

Realiza a Emissao do Registro C177 - Operacoes com Produtos Sujeitos a Selo de 
controle de IPI

@Param		cStrTxt02   -> String para gravacao do Registro  
			aItensNf    -> Dados do Item da NF
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 17/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC177( cStrTxt02, aItensNf )  

Local cDelimit := "|"

If !Empty( aItensNF[1][13] )		
	cStrTxt02 += cDelimit
	cStrTxt02 +=  "C177" + cDelimit   						//01 - REG	     
	cStrTxt02 +=  Alltrim( aItensNF[1][13] ) + cDelimit  	//02 - COD_SELO_IPI
	cStrTxt02 +=  Alltrim( Val2Str(aItensNF[1][14], 6 , 0) ) + cDelimit    //03 - QT_SELO_IPI		
	cStrTxt02 += CRLF	 
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C177",aTotRegC)			
									
EndIf

Return ( Nil )                                                    

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC178

Realiza a Emissao do Registro C178 - Operacoes com produtos sujeitos a tributacao
de IPI por unidade ou Quantidade de Produto

@Param		cStrTxt02   -> String para gravacao do Registro  
			aItensNf    -> Dados do Item da NF
						
@Return ( Nil )

@author Rodrigo Aguilar
@since 17/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC178( cStrTxt02, aItensNf )  
                     
Local cDelimit := "|"

If !Empty( aItensNF[1][17] )	
	cStrTxt02 += cDelimit	
	cStrTxt02 += "C178" + cDelimit   	  														//01 - REG	     
	cStrTxt02 += Alltrim( aItensNF[1][17] ) + cDelimit									    	//02 - CL_ENQ	
	cStrTxt02 += Val2Str(  aItensNF[1][16], 16, 2 ) + cDelimit  	//03 - VL_UNID
	cStrTxt02 += Val2Str(  aItensNF[1][15], 16, 3 ) + cDelimit	//04 - QUANT_PAD
	cStrTxt02 += CRLF			
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C178",aTotRegC)			
					
EndIf

Return ( Nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC179

Realiza a Emissao do Registro C179 - Informacoes Complementares ST ( Codigo 01 )

@Param		cStrTxt02   -> String para gravacao do Registro  
			aItensNf    -> Dados do Item da NF
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 18/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC179( cStrTxt02, aItensNf )  

Local cDelimit := "|"

If ( aItensNF[1][18] + aItensNF[1][19] ) > 0
	
	cStrTxt02 += cDelimit
	cStrTxt02 += "C179" + cDelimit  															//01 - REG	     
	cStrTxt02 += Val2Str(  aItensNF[1][18], 16, 2 ) + cDelimit   //02 - BC_ST_ORIG_DEST
	cStrTxt02 += Val2Str(  aItensNF[1][19], 16, 2 ) + cDelimit   //03 - ICMS_ST_REP
	cStrTxt02 += Val2Str(  aItensNF[1][20], 16, 2 ) + cDelimit   //04 - ICMS_ST_COMPL
	cStrTxt02 += Val2Str(  aItensNF[1][21], 16, 2 ) + cDelimit   //05 - BC_RET
	cStrTxt02 += Val2Str(  aItensNF[1][22], 16, 2 ) + cDelimit   //06 - ICMS_RET
	cStrTxt02 += CRLF		 
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C179",aTotRegC)					
																				
EndIf  
	
Return ( Nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC195

Realiza a Emissao do Registro C195 - Observacoes do Lancamento Fiscal (Codigo 01, 1B e 55 )

@Param		cStrTxt02   -> String para gravacao do Registro 
			cChvNF      -> Chave da NF que sera gerada
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 18/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC195( cStrTxt03, cChvNF )  

Local cDelimit  := "|"
          
Local cAliasC2C := "C2C"                                         
Local cAliasC3R := "C3R"                                         

Local cChvC195  := ""

DbSelectArea(cAliasC2C)
(cAliasC2C)->(DbSetOrder(1))

DbSelectArea(cAliasC3R)
(cAliasC3R)->(DbSetOrder(3))

If (cAliasC2C)->(MsSeek( xFilial("C2C") + cChvNF ) )                     
	While (cAliasC2C)->(!Eof()) .And. cChvNF == (cAliasC2C)->C2C_CHVNF 
		If (cAliasC3R)->(MsSeek( xFilial("C3R") + 	(cAliasC2C)->C2C_CODOBS ) )
		    
			cStrTxt03 += cDelimit				
			cStrTxt03 += "C195" + cDelimit 	 						 				       //01 - REG
			
			xGerBlc0( "0460",  Alltrim( (cAliasC3R)->( C3R_CODIGO ) ), cFilSelBc, aWizardBc, cTabSpd )			
			cStrTxt03 += Alltrim( (cAliasC3R)->( C3R_CODIGO ) ) + cDelimit  //02 - COD_OBS
			
			cStrTxt03 += Alltrim( StrTran( (cAliasC2C)->C2C_DESCRI, CRLF, "" ) ) + cDelimit 				   //03 - TXT_COMPL													     
			cStrTxt03 += CRLF	
			
			//Conta os registros para totalizar no bloco 9
			TaFContBlc("C195",aTotRegC)						

			cChvC195 := cChvNF + (cAliasC2C)->C2C_CODOBS
			
			RegC197( @cStrTxt03, cChvC195 )  
		    
	    EndIf
		(cAliasC2C)->(DbSkip())                                  
	EndDo
EndIf				    		
										
Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC197

Realiza a Emissao do Registro C197 - Outras Obrigacoes Tributarias, Ajustes e
informacoes de valores provenientes de Documento Fiscal

@Param		cStrTxt02   -> String para gravacao do Registro 
			cChvC195    -> Chave do Registro C195
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 18/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC197( cStrTxt03, cChvC195 )  

Local cDelimit  := "|"

Local cAliasC2D := "C2D"
Local cAliasC0J := "C0J"
Local cAliasC1L := "C1L"

DbSelectArea(cAliasC0J)
(cAliasC0J)->(DbSetOrder(3))

DbSelectArea(cAliasC1L)
(cAliasC1L)->(DbSetOrder(3))
      
DbSelectArea(cAliasC2D)
(cAliasC2D)->(DbSetOrder(1))
If (cAliasC2D)->(MsSeek( xFilial("C2D") + cChvC195 ) )
	While (cAliasC2D)->(!Eof()) .And. cChvC195 == (cAliasC2D)->(C2D_CHVNF + C2D_CODOBS)
		If (cAliasC0J)->(MsSeek( xFilial("C0J") + 	(cAliasC2D)->C2D_CODAJ ) )
			
			cStrTxt03 += cDelimit				
			cStrTxt03 += "C197" + cDelimit																			//01 - REG
			cStrTxt03 += Alltrim( (cAliasC0J)->C0J_CODIGO ) + cDelimit										  		//02 - COD_AJ		
			cStrTxt03 += Alltrim( (cAliasC2D)->C2D_DESCRI ) + cDelimit								   		  		//03 - DESCR_COMPL_AJ					
			
			If (cAliasC1L)->(MsSeek( xFilial("C1L") + (cAliasC2D)->C2D_CODITE ) )
				
				//Geração do Registro 0200
				xGerBlc0( "0200",  Alltrim( (cAliasC1L)->(C1L_CODIGO ) ), cFilSelBc, aWizardBc, cTabSpd )				
				cStrTxt03 += Alltrim( (cAliasC1L)->(C1L_CODIGO ) ) + cDelimit					   		//04 - COD_ITEM
						                   
			Else
				cStrTxt03 += "" + cDelimit  																		//04 - COD_ITEM		                   
            EndIf                                                          
            
			cStrTxt03 += Val2Str(  (cAliasC2D)->C2D_BSICM,16, 2 ) + cDelimit		//05 - VL_BC_ICMS		
			cStrTxt03 += Val2Str(  (cAliasC2D)->C2D_ALQICM, 16, 2 ) + cDelimit		//06 - ALIQ_ICMS
			cStrTxt03 += Val2Str(  (cAliasC2D)->C2D_VLICM,16, 2 ) + cDelimit		//07 - VL_ICMS		
			cStrTxt03 += Val2Str(  (cAliasC2D)->C2D_VLOUTR, 16, 2 ) + cDelimit		//08 - VL_OUTROS																			
			cStrTxt03 += CRLF	     
			
			//Conta os registros para totalizar no bloco 9
			TaFContBlc("C197",aTotRegC)						
			
		EndIf			
		(cAliasC2D)->(DbSkip())
	EndDo
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC300

Realiza a Emissao do Registro C300 - Resumo Diario Das Notas Fiscais de Venda
a Consumidor ( Codigo 02 ) e Filhos

@Param		cStrTxt     -> String para gravacao do Registro 
			aTotRegC300 -> Array Com Dados da Registro C300
			aItensNf    -> Array com Itens da NF
			aTrib       -> Informacoes de Tributos da NF                                              
			aRegC320    -> Array com os valores garavados para geracao do Registro C320
			aRegC321    -> Array com os valores garavados para geracao do Registro C321
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 21/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC300( cStrTxt, aTotRegC300, aItensNf, aTrib, aRegC320, aRegC321, cStrTxt02 )		   

Local cDelimit  := "|"
				    		
cStrTxt += cDelimit				
cStrTxt += "C300" + cDelimit 				   												//01 - REG  	 
cStrTxt += "02" + cDelimit  		    	   												//02 - COD_MOD  	  	
cStrTxt += Alltrim( aTotRegC300[1][1]  ) + cDelimit     									//03 - SER  	    
cStrTxt += Alltrim( aTotRegC300[1][2]  ) + cDelimit     									//04 - SUB  	    
cStrTxt += Alltrim( aTotRegC300[1][12] ) + cDelimit     									//05 - NUM_DOC_INI  	
cStrTxt += Alltrim( aTotRegC300[1][13] ) + cDelimit     									//06 - NUM_DOC_FIN  	    
cStrTxt += Alltrim( aTotRegC300[1][3]  ) + cDelimit	  								  	//07 - DT_DOC  	
cStrTxt += Val2Str(  aTotRegC300[1][4], 16, 2 ) + cDelimit   //08 - VL_DOC  	
cStrTxt += Val2Str(  aTotRegC300[1][5], 16, 2 ) + cDelimit   //09 - VL_PIS
cStrTxt += Val2Str(  aTotRegC300[1][6], 16, 2 ) + cDelimit   //10 - VL_COFINS

xGerBlc0( "0500",  Alltrim( aTotRegC300[1][7] ), cFilSelBc, aWizardBc, cTabSpd)
cStrTxt += Alltrim( aTotRegC300[1][7] ) + cDelimit									    	//11 - COD_CTA
  
cStrTxt += CRLF               
cStrTxt += cStrTxt02    

//Conta os registros para totalizar no bloco 9
TaFContBlc("C300",aTotRegC)			
	
//Geracao do Registro C320
RegC320( @cStrTxt, aRegC320, aRegC321 )
					
Return ( Nil )     

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC310

Realiza a Emissao do Registro C310 - Documentos Cancelados de Notas Fiscais
de Venda a Consumidor ( Codigo 02 )

@Param		cStrTxt02   -> String para gravacao do Registro 
			aTotRegC300 -> Array Com Totais do Registro C300
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 22/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC310( cStrTxt02, aTotRegC300 )		   			    

Local cDelimit := "|"

cStrTxt02 += cDelimit				
cStrTxt02 +=  "C310" + cDelimit 		 				//01 - REG  	 
cStrTxt02 += Alltrim( aTotRegC300[1][10] ) + cDelimit  //02 - NUM_DOC_CANC
cStrTxt02 += CRLF	         

//Conta os registros para totalizar no bloco 9
TaFContBlc("C310",aTotRegC)			
                   									
Return ( Nil )    

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC320

Realiza a Emissao do Registro C320 - Registro Analitico do Resumo Diario
das Notas Fiscais de Venda a Consumidor ( Codigo 02 ) e seus respectivos
filhos

@Param		cStrTxt     -> String para gravacao do Registro 
			aRegC320    -> Dados com informacoes do Registro C320
			aRegC321    -> Dados com informacoes do Registro C321
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 22/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------                                          
Static Function RegC320( cStrTxt, aRegC320, aRegC321 )
      
Local cDelimit := "|"         
Local nly := 1                

For nly := 1 To Len( aRegC320 )

	cStrTxt += cDelimit 
	cStrTxt += aRegC320[nlY][1] + cDelimit 													//01 - REG
	cStrTxt += Alltrim( aRegC320[nlY][2] ) + cDelimit 										//02 - CST_ICMS
	cStrTxt += Alltrim( aRegC320[nlY][3] ) + cDelimit 										//03 - CFOP
	cStrTxt += Val2Str(  aRegC320[nlY][4], 16, 2 ) + cDelimit //04 - ALIQ_ICMS
	cStrTxt += Val2Str(  aRegC320[nlY][5], 16, 2 ) + cDelimit //05 - VL_OPR
	cStrTxt += Val2Str(  aRegC320[nlY][6], 16, 2 ) + cDelimit //06 - VL_BC_ICMS
	cStrTxt += Val2Str(  aRegC320[nlY][7], 16, 2 ) + cDelimit //07 - VL_ICMS
	cStrTxt += Val2Str(  aRegC320[nlY][8], 16, 2 ) + cDelimit //08 - VL_RED_BC

	xGerBlc0( "0460",  Alltrim( StrTran( aRegC320[nlY][9], CRLF, "" ) ), cFilSelBc, aWizardBc, cTabSpd )	
	cStrTxt += Alltrim( StrTran( aRegC320[nlY][9], CRLF, "" ) )+ cDelimit 										//09 - COD_OBS
	
	cStrTxt += CRLF      
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C320",aTotRegC)				
	
	//Geracao do Registro C321
	RegC321( @cStrTxt, aRegC321, nly )		               

Next
								
Return ( Nil )    

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC321

Itens do Resumo Diario dos Documentos ( Codigo 02 )

@Param		cStrTxt     -> String para gravacao do Registro 
			aRegC321    -> Dados com informacoes do Registro C321
			nPosC320    -> Relacao com o Registro Pai C320
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 22/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC321( cStrTxt, aRegC321, nPosC320 )

Local cDelimit := "|"

Local nlz  := 1

For nlz := 1 To Len( aRegC321 )    
	If aRegC321[nlz][1] == nPosC320
		cStrTxt += cDelimit 
		cStrTxt += aRegC321[nlz][2] + cDelimit 													  			  //01 - REG
		
		//Geração do Registro 0200
		xGerBlc0( "0200",  Alltrim( aRegC321[nlz][3]  ), cFilSelBc, aWizardBc, cTabSpd, Alltrim( aRegC321[nlz][5]  ) )		
		cStrTxt += Alltrim( aRegC321[nlz][3]  ) + cDelimit	 										  			  //02 - COD_ITEM
		
		cStrTxt += Val2Str(  aRegC321[nlz][4], 16, 3 ) + cDelimit	  			  //03 - QTD

		//Geração do Registro 0190
		xGerBlc0( "0190",  Alltrim( aRegC321[nlz][5]  ), cFilSelBc, aWizardBc, cTabSpd )		
		cStrTxt += Alltrim( aRegC321[nlz][5]  ) + cDelimit	  										  			  //04 - UNID
	
		cStrTxt += Val2Str(  aRegC321[nlz][6], 16, 2 ) + cDelimit	  			  //05 - VL_ITEM
		cStrTxt += Val2Str(  aRegC321[nlz][7], 16, 2 ) + cDelimit	  			  //06 - VL_DESC
		cStrTxt += Val2Str(  aRegC321[nlz][8], 16, 2 ) + cDelimit	  			  //07 - VL_BC_ICMS
		cStrTxt += Val2Str(  aRegC321[nlz][9], 16, 2 ) + cDelimit	  			  //08 - VL_ICMS
		cStrTxt += Val2Str(  aRegC321[nlz][10],16, 2 ) + cDelimit 				  //09 - VL_PIS	
		cStrTxt += Val2Str(  aRegC321[nlz][11],16, 2 ) + cDelimit 				  //10 - VL_COFINS	
	 	cStrTxt += CRLF  
	 	
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C321",aTotRegC)			
				 	
    EndIf    									
Next				
								
Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC350

Nota Fiscal de Venda a Consumidor ( Codigo 02 )

@Param		cStrTxt03   -> String para gravacao do Registro 
			cStrTxt04   -> String para gravacao do Registro 
			aNF 	    -> Dados com informacoes da Nota Fiscal
			aRegC390    -> Dados com informacoes do Registro C390
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 21/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC350( cStrTxt03, cStrTxt04, aNF, aRegC390 ) 

Local cDelimit := "|"

cStrTxt03 += cDelimit				
cStrTxt03 += "C350" + cDelimit 				   											//01 - REG  	 
cStrTxt03 += Alltrim( aNf[1][3] ) + cDelimit			    							//02 - SER
cStrTxt03 += Alltrim( aNf[1][4] ) + cDelimit			    							//03 - SUB_SER
cStrTxt03 += Alltrim( aNf[1][5] ) + cDelimit			    							//04 - NUM_DOC
cStrTxt03 += Alltrim( aNf[1][7] ) + cDelimit			    //05 - DT_DOC

If !Empty( aNf[1][13] )
	cStrTxt03 += Alltrim( aNf[1][13] ) + cDelimit	    								//06 - CNPJ_CPF
Else
	cStrTxt03 += Alltrim( aNf[1][14] ) + cDelimit	    								//06 - CNPJ_CPF
EndIf                                     

cStrTxt03 += Val2Str(  aNf[1][15], 16, 2) + cDelimit		//07 - VL_MERC
cStrTxt03 += Val2Str(  aNf[1][8] ,16, 2) + cDelimit		//08 - VL_DOC
cStrTxt03 += Val2Str(  aNf[1][16], 16, 2) + cDelimit 		//09 - VL_DESC
cStrTxt03 += Val2Str(  aNF[1][17], 16, 2) + cDelimit		//10 - VL_PIS
cStrTxt03 += Val2Str(  aNF[1][18], 16, 2)	 + cDelimit		//11 - VL_COFINS

xGerBlc0( "0500",  Alltrim( aNF[1][11] ), cFilSelBc, aWizardBc, cTabSpd)
cStrTxt03 += Alltrim( aNF[1][11] ) + cDelimit											//12 - COD_CTA
 
cStrTxt03 += CRLF          

//Conta os registros para totalizar no bloco 9
TaFContBlc("C350",aTotRegC)			

//Concateno as Informacoes dos Registros C350 e C370
cStrTxt03 := ( cStrTxt03 + cStrTxt04 )

cStrTxt04 := ""
	 	                   
//Geracao do Registro C390
RegC390( @cStrTxt03, aRegC390 )
		
Return ( Nil )                        

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC370

Itens do Documento ( Codigo 02 )

@Param		cStrTxt04   -> String para gravacao do Registro 
			aItensNf    -> Array com os dados do Item da NF
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 24/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC370( cStrTxt04, aItensNf )		   

Local cDelimit := "|"				    		                                                                       				    		

cStrTxt04 += cDelimit				
cStrTxt04 +=  "C370" + cDelimit 														  //01 - REG  	  
cStrTxt04 += Alltrim( aItensNF[1][1] ) + cDelimit 									      //02 - NUM_ITEM		  	  

//Geração do Registro 0200
xGerBlc0( "0200",  Alltrim( aItensNF[1][4] ), cFilSelBc, aWizardBc, cTabSpd, Alltrim( aItensNF[1][5] ) )
cStrTxt04 += Alltrim( aItensNF[1][4] ) + cDelimit	 									  //03 - COD_ITEM  

cStrTxt04 += Val2Str(  aItensNF[1][6], 16, 3 ) + cDelimit  //04 - QTD  

//Geração do Registro 0190
xGerBlc0( "0190",  Alltrim( aItensNF[1][5] ), cFilSelBc, aWizardBc, cTabSpd )
cStrTxt04 += Alltrim( aItensNF[1][5] ) + cDelimit	  									  //05 - UNID  

cStrTxt04 += Val2Str(  aItensNF[1][3], 16, 2 ) + cDelimit	  //06 - VL_ITEM  
cStrTxt04 += Val2Str(  aItensNF[1][8], 16, 2 ) + cDelimit	  //07 - VL_DESC
cStrTxt04 += CRLF        

//Conta os registros para totalizar no bloco 9
TaFContBlc("C370",aTotRegC)			
                   		
Return ( Nil )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC390

Registro Analitico das Notas Fiscais de Venda a Consumidor ( Codigo 02 )

@Param		cStrTxt03   -> String para gravacao do Registro 
			aRegC390    -> Dados com informacoes do Registro C390
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 24/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC390( cStrTxt03, aRegC390 )

Local cDelimit := "|"

Local nlY := 1

For nlY := 1 To Len( aRegC390 )
	cStrTxt03 += cDelimit 
	cStrTxt03 += aRegC390[nlY][1] + cDelimit 													  //01 - REG
	cStrTxt03 += Alltrim( aRegC390[nlY][2]  ) + cDelimit	 									  //02 - CST_ICMS
	cStrTxt03 += Alltrim( aRegC390[nlY][3]  ) + cDelimit	  									  //03 - CFOP
	cStrTxt03 += Val2Str( aRegC390[nlY][4], 16, 2 ) + cDelimit	  //04 - ALIQ_ICMS
	cStrTxt03 += Val2Str( aRegC390[nlY][5], 16, 2 ) + cDelimit	  //05 - VL_OPR
	cStrTxt03 += Val2Str( aRegC390[nlY][6], 16, 2 ) + cDelimit	  //06 - VL_BC_ICMS
	cStrTxt03 += Val2Str( aRegC390[nlY][7], 16, 2 ) + cDelimit	  //07 - VL_ICMS
	cStrTxt03 += Val2Str( aRegC390[nlY][8], 16, 2 ) + cDelimit	  //08 - VL_RED_BC
	
	xGerBlc0( "0460",  Alltrim( StrTran( aRegC390[nlY][9], CRLF, "" ) ), cFilSelBc, aWizardBc, cTabSpd )	
	cStrTxt03 += Alltrim( StrTran( aRegC390[nlY][9], CRLF, "" ) ) + cDelimit 								    	  //09 - COD_OBS
	
 	cStrTxt03 += CRLF        
 	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C390",aTotRegC)				 	
	
Next				
								
Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC400

Equipamento ECF ( Codigo 02 / 2D )

@Param		cStrTxt 	-> String para gravacao do Registro  
			cAliasC401  -> Retorno da Query para Geracao do Registro C400
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 31/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC400( cStrTxt, cAliasC401 ) 

Local cDelimit := "|"
Local cModelo  := ""

C6I->(DbSetOrder(1))
C01->(DbSetOrder(3))

/*----------------------------------------------------------------------
Conforme Alinhado com o Gustavo, um ECF pode somente ter um modelo
de Nota Fiscal ( 02 ou 2D ), sendo assim, busco o modelo da primeira 
nota fiscal e assumo para todas as demais
-----------------------------------------------------------------------*/
If C6I->(MsSeek( xFilial("C6I") + (cAliasC401)->( 	C6F_ID + C6G_DTMOV ) ))
	If C01->(MsSeek(xFilial("C01") + C6I->C6I_CMOD ) )
		cModelo := C01->C01_CODIGO
	EndIf
EndIf

cStrTxt += cDelimit
cStrTxt += "C400" + cDelimit      							   		//01 - REG
cStrTxt += Alltrim( cModelo ) + cDelimit							//02 - COD_MOD
cStrTxt += Alltrim( (cAliasC401)->C0W_ECFMOD ) + cDelimit 			//03 - ECF_MOD
cStrTxt += Alltrim( (cAliasC401)->C0W_ECFFAB ) + cDelimit 		    //04 - ECF_FAB
cStrTxt += Alltrim( (cAliasC401)->C0W_ECFCX  ) + cDelimit  	    //05 - ECF_CX
cStrTxt += CRLF                

//Conta os registros para totalizar no bloco 9
TaFContBlc("C400",aTotRegC)			
 	
Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC405

Reducao Z ( Codigo 02 e 2D )

@Param		cStrTxt 	-> String para gravacao do Registro  
			cAliasC401  -> Retorno da Query para Geracao do Registro C405
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 31/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC405( cStrTxt, cAliasC401 ) 

Local cDtMov   := ""
Local cDelimit := "|"

If !Empty( (cAliasC401)->C6G_DTMOV )     
	cDtMov  := Right( (cAliasC401)->C6G_DTMOV, 2 ) + SubStr( (cAliasC401)->C6G_DTMOV, 5, 2 ) + Left( (cAliasC401)->C6G_DTMOV, 4 )
EndIf
	
cStrTxt += cDelimit            
cStrTxt += "C405" + cDelimit  																	  //01 - REG
cStrTxt += cDtMov + cDelimit                                               						  //02 - DT_DOC
cStrTxt += Alltrim( (cAliasC401)->C6G_PCREOP ) + cDelimit                 						  //03 - CRO
cStrTxt += Alltrim( (cAliasC401)->C6G_PCREDZ ) + cDelimit                 						  //04 - CRZ
cStrTxt += Alltrim( (cAliasC401)->C6G_NRCOPF ) + cDelimit                 						  //05 - NUM_COO_FIN
cStrTxt += Val2Str(  (cAliasC401)->C6G_VLGRTF, 16, 2 ) + cDelimit  //06 - GT_FIN
cStrTxt += Val2Str(  (cAliasC401)->C6G_VLBRU,16, 2 ) + cDelimit  //07 - VL_BRT
cStrTxt += CRLF           

//Conta os registros para totalizar no bloco 9
TaFContBlc("C405",aTotRegC)			
 	
Return ( Nil )            

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC410

Pis e Cofins Totalizados no Dia ( Codigo 02 / 2D )

@Param		cStrTxt 	-> String para gravacao do Registro  
			cAliasC402  -> Retorno da Query para Geracao do Registro C410
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 31/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC410( cStrTxt, cAliasC402 ) 

Local cDelimit := "|"

If (cAliasC402)->( PIS + COFINS ) > 0
	cStrTxt += cDelimit            
	cStrTxt += "C410" + cDelimit  		  										 				   //01 - REG
	cStrTxt += Val2Str(  (cAliasC402)->PIS, 16, 2 ) + cDelimit      //02 - VL_PIS
	cStrTxt += Val2Str(  (cAliasC402)->COFINS, 16, 2 ) + cDelimit   //03 - VL_COFINS
	cStrTxt += CRLF      
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C410",aTotRegC)			
				
EndIf
 	
Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC420

Registro dos Totalizadores Parciais da Reducao Z ( Cod 02/ 2D )

@Param		cStrTxt 	-> String para gravacao do Registro  
			cAliasC402  -> Retorno da Query para Geracao do Registro C420
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC420( cStrTxt, cAliasC402 ) 

Local cDelimit := "|"

cStrTxt += cDelimit            
cStrTxt += "C420" + cDelimit                   											  	      //01 - REG
cStrTxt += Alltrim( (cAliasC402)->( C6D_CODIGO ) ) + cDelimit                      //02 - COD_TOT_PAR
cStrTxt += Val2Str(  (cAliasC402)->C6H_VLRTOT, 16, 2 ) + cDelimit  //03 - VLR_ACUM_TOT
cStrTxt += Alltrim( (cAliasC402)->C6H_NRTOT ) + cDelimit                                        //04 - NR_TOT
cStrTxt += Alltrim( StrTran( (cAliasC402)->C6H_DESST, CRLF, "" ) ) + cDelimit                                        //05 - DESCR_NR_TOT
cStrTxt += CRLF      

//Conta os registros para totalizar no bloco 9
TaFContBlc("C420",aTotRegC)			
 	
Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC425

Resumo de Itens do Movimento Diario ( Codigo 02 / 2D ) 

@Param		cStrTxt 	-> String para gravacao do Registro  
			cAliasC402  -> Retorno da Query para Geracao do Registro C420
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC425( cStrTxt, cAliasC402 ) 

Local cDelimit := "|"

If !Empty( (cAliasC402)->( C1L_FILIAL + C1L_CODIGO ) )
	cStrTxt += cDelimit            
	cStrTxt += "C425" + cDelimit                                    									   //01 - REG
	
	//Geração do Registro 0200
	xGerBlc0( "0200",  Alltrim( (cAliasC402)->( C1L_CODIGO ) ), cFilSelBc, aWizardBc, cTabSpd, Right( Alltrim( (cAliasC402)->( C1J_CODIGO ) ), 6 ) )	
	cStrTxt += Alltrim( (cAliasC402)->( C1L_CODIGO ) ) + cDelimit  						   //02 - COD_ITEM
	
	cStrTxt += Val2Str(  (cAliasC402)->C3O_QTD, 16, 3 ) + cDelimit         //03 - QTD

	//Geração do Registro 0190
	xGerBlc0( "0190",  Alltrim(Right( Alltrim( (cAliasC402)->( C1J_CODIGO ) ), 6 )), cFilSelBc, aWizardBc, cTabSpd )	
	cStrTxt += Right( Alltrim( (cAliasC402)->( C1J_CODIGO ) ), 6 ) + cDelimit  						   //04 - UNID

	cStrTxt += Val2Str(  (cAliasC402)->C3O_VLITEM, 16, 2 ) + cDelimit       //05 - VL_ITEM
	cStrTxt += Val2Str(  (cAliasC402)->C3O_VLPIS, 16, 2 ) + cDelimit        //06 - VL_PIS
	cStrTxt += Val2Str(  (cAliasC402)->C3O_VLCOF, 16, 2 ) + cDelimit        //07 - VL_COFINS
	cStrTxt += CRLF              
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C425",aTotRegC)			
				
EndIf
 	
Return ( Nil )                

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC460

Documento Fiscal Emitido por ECF ( Codigo 02 / 2D )

@Param		cStrTxt 	-> String para gravacao do Registro  
			aRegC460    -> Informacoes para geracao do Registro C460
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC460( cStrTxt, aRegC460 )				 

Local cDelimit := "|"

Local nlY      := 0

For nlY := 1 To Len( aRegC460 )           
	cStrTxt += cDelimit 
	cStrTxt += Alltrim( aRegC460[nlY][1] ) + cDelimit     									//01 - REG
	cStrTxt += Alltrim( aRegC460[nlY][2] ) + cDelimit     									//02 - COD_MOD
	cStrTxt += Alltrim( aRegC460[nlY][3] ) + cDelimit     									//03 - COD_SIT
	cStrTxt += Alltrim( aRegC460[nlY][4] ) + cDelimit     									//04 - NUM_DOC
	cStrTxt += Alltrim( aRegC460[nlY][5] ) + cDelimit     									//05 - DT_DOC
	cStrTxt += Val2Str(  aRegC460[nlY][6], 16, 2 ) + cDelimit //06 - VL_DOC
	cStrTxt += Val2Str(  aRegC460[nlY][7], 16, 2 ) + cDelimit //07 - VL_PIS
	cStrTxt += Val2Str(  aRegC460[nlY][8], 16, 2 ) + cDelimit //08 - VL_COFINS
	cStrTxt += Alltrim( aRegC460[nlY][9]  ) + cDelimit 									//09 - CPF_CNPJ
	cStrTxt += Alltrim( aRegC460[nlY][10] ) + cDelimit 									//10 - NOM_ADQ
	cStrTxt += CRLF	              
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C460",aTotRegC)			
				
Next

Return ( Nil )		     

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC470

Itens do Documento Fiscal Emitido por ECF ( Codigo 02 / 2D )

@Param		cStrTxt02 	-> String para gravacao do Registro  
			aRegC470    -> Informacoes para geracao do Registro C470
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC470( cStrTxt02, aRegC470 )				 

Local cDelimit := "|"

Local nlY      := 0

For nlY := 1 To Len( aRegC470 )           
	cStrTxt02 += cDelimit 
	cStrTxt02 += Alltrim( aRegC470[nlY][1] ) + cDelimit  											//01 - REG
	
	//Geração do Registro 0200
	xGerBlc0( "0200",  Alltrim( aRegC470[nlY][2] ), cFilSelBc, aWizardBc, cTabSpd, Alltrim( aRegC470[nlY][5] ) )	
	cStrTxt02 += Alltrim( aRegC470[nlY][2] ) + cDelimit                                            //02 - COD_ITEM
	
	cStrTxt02 += Val2Str(  aRegC470[nlY][3], 16, 3 ) + cDelimit     //03 - QTD
	cStrTxt02 += Val2Str(  aRegC470[nlY][4], 16, 3 ) + cDelimit     //04 - QTD_CANC
	
	//Geração do Registro 0190
	xGerBlc0( "0190",  Alltrim( aRegC470[nlY][5] ), cFilSelBc, aWizardBc, cTabSpd )
	cStrTxt02 += Alltrim( aRegC470[nlY][5] ) + cDelimit                                           //05 - UNID
	
	cStrTxt02 += Val2Str(  aRegC470[nlY][6], 16, 2 ) + cDelimit      //06 - VL_ITEM
	cStrTxt02 += Alltrim( aRegC470[nlY][7] ) + cDelimit                                           //07 - CST_ICMS
	cStrTxt02 += Alltrim( aRegC470[nlY][8] ) + cDelimit                                           //08 - CFOP
	cStrTxt02 += Val2Str(  aRegC470[nlY][9] ,16, 2 ) + cDelimit    //09 - ALIQ_ICMS
	cStrTxt02 += Val2Str(  aRegC470[nlY][10], 16, 2 )  + cDelimit    //10 - VL_PIS
	cStrTxt02 += Val2Str(  aRegC470[nlY][11], 16, 2 )  + cDelimit    //11 - VL_COFINS
	cStrTxt02 += CRLF	      
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C470",aTotRegC)			
				
Next

Return ( Nil )    

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC490

Registro Analitico do Movimento Diario (Codigo 02 e 2D )

@Param		cStrTxt02 	-> String para gravacao do Registro  
			aRegC490    -> Informacoes para geracao do Registro C490
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC490( cStrTxt02, aRegC490 )				 

Local cDelimit := "|"

Local nlY      := 0

For nlY := 1 To Len( aRegC490 )           
	cStrTxt02 += cDelimit 
	cStrTxt02 += aRegC490[nlY][1] + cDelimit   												//01 - REG
	cStrTxt02 += Alltrim( aRegC490[nlY][2] ) + cDelimit   										//02 - CST_ICMS
	cStrTxt02 += Alltrim( aRegC490[nlY][3] ) + cDelimit   										//03 - CFOP
	cStrTxt02 += Val2Str(  aRegC490[nlY][4], 16, 2 ) + cDelimit  //04 - ALIQ_ICMS
	cStrTxt02 += Val2Str(  aRegC490[nlY][5], 16, 2 ) + cDelimit  //05 - VL_OPR
	cStrTxt02 += Val2Str(  aRegC490[nlY][6], 16, 2 ) + cDelimit  //06 - VL_BC_ICMS
	cStrTxt02 += Val2Str(  aRegC490[nlY][7], 16, 2 ) + cDelimit  //07 - VL_ICMS
	
	xGerBlc0( "0460",  Alltrim( StrTran( aRegC490[nlY][8], CRLF, "" ) ), cFilSelBc, aWizardBc, cTabSpd )	
	cStrTxt02 += Alltrim( StrTran( aRegC490[nlY][8], CRLF, "" ) ) + cDelimit   										//08 - COD_OBS
	
	cStrTxt02 += CRLF	  
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C490",aTotRegC)			
				
Next

Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC495

Resumo Mensal de Itens do ECF por Estabelecimento ( Codigo 02 e 2D )

@Param		cStrTxt 	-> String para gravacao do Registro  
			aRegC495    -> Informacoes para geracao do Registro C495
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC495( cStrTxt, aRegC495 )				 

Local cDelimit := "|"

Local nlY      := 0

For nlY := 1 To Len( aRegC495 )           
	cStrTxt += cDelimit 
	cStrTxt += Alltrim( aRegC495[nlY][1] ) + cDelimit 										  //01 - REG
	cStrTxt += Val2Str(  aRegC495[nlY][2], 16, 2 ) + cDelimit  //02 - ALIQ_ICMS 
	
	//Geração do Registro 0200
	xGerBlc0( "0200",  Alltrim( aRegC495[nlY][3] ), cFilSelBc, aWizardBc, cTabSpd, Alltrim( aRegC495[nlY][6] ) )	
	cStrTxt += Alltrim( aRegC495[nlY][3] ) + cDelimit 										  //03 - COD_ITEM
	
	cStrTxt += Val2Str(  aRegC495[nlY][4], 16, 3 ) + cDelimit //04 - QTD
	cStrTxt += Val2Str(  aRegC495[nlY][5], 16, 3 ) + cDelimit //05 - QTD_CANC				
	
	//Geração do Registro 0190
	xGerBlc0( "0190",  Alltrim( aRegC495[nlY][6] ), cFilSelBc, aWizardBc, cTabSpd )	
	cStrTxt += Alltrim( aRegC495[nlY][6] ) + cDelimit 										  //06 - UNID
	
	cStrTxt += Val2Str(  aRegC495[nlY][7], 16, 2 )  + cDelimit //07 - VL_ITEM
	cStrTxt += Val2Str(  aRegC495[nlY][8], 16, 2 )  + cDelimit //08 - VL_DESC
	cStrTxt += Val2Str(  aRegC495[nlY][9], 16, 2 )  + cDelimit //09 - VL_CANC
	cStrTxt += Val2Str(  aRegC495[nlY][10], 16, 2 ) + cDelimit //10 - VL_ACMO
	cStrTxt += Val2Str(  aRegC495[nlY][11], 16, 2 ) + cDelimit //11 - VL_BC_ICMS
	cStrTxt += Val2Str(  aRegC495[nlY][12], 16, 2 ) + cDelimit //12 - VL_ICMS
	cStrTxt += Val2Str(  aRegC495[nlY][13], 16, 2 ) + cDelimit //13 - VL_ISEN
	cStrTxt += Val2Str(  aRegC495[nlY][14], 16, 2 ) + cDelimit //14 - VL_NT
	cStrTxt += Val2Str(  aRegC495[nlY][15], 16, 2 ) + cDelimit //15 - VL_ICMS_ST	
	cStrTxt += CRLF	       
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C495",aTotRegC)			
				
Next

Return ( Nil )     

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC500

Nota Fiscal/Conta de Energia Eletrica ( Codigo 06 ), Nota Fiscal/Conta de 
Fornecimento Dagua Canalizada ( Codigo 29 ) e Nota Fiscal Consumo Fornecimento de Gas
(Codigo 28 )

@Param		cStrTxt 	-> String para gravacao do Registro  
			aRegC500    -> Informacoes para geracao do Registro C500
			lNfCanc     -> Indica se a NF Que sera gerada eh cancelada
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC500( cStrTxt, aRegC500, lNfCanc )				 

Local cDelimit := "|"                

Local nlY := 1
       
cStrTxt += cDelimit 
cStrTxt += Alltrim( aRegC500[1][1] ) + cDelimit   										//01- REG	 										
cStrTxt += Alltrim( aRegC500[1][2] ) + cDelimit   										//02 - IND_OPER 										
cStrTxt += Alltrim( aRegC500[1][3] ) + cDelimit   										//03 - IND_EMIT 										

If lNfCanc
	cStrTxt += "" + cDelimit 																//04 - COD_PART
Else

	//Geração do Registro 0150/0175
	xGerBlc0( "0150",  Alltrim( aRegC500[1][4] ), cFilSelBc, aWizardBc, cTabSpd )					
	cStrTxt += Alltrim( aRegC500[1][4] ) + cDelimit					 					//04 - COD_PART
	
EndIf
 										
cStrTxt += Alltrim( aRegC500[1][5] ) + cDelimit   										//05 - COD_MOD 										
cStrTxt += Alltrim( aRegC500[1][6] ) + cDelimit   										//06 - COD_SIT 										
cStrTxt += Alltrim( aRegC500[1][7] ) + cDelimit 										//07 - SER 										
cStrTxt += Alltrim( Iif( lNfCanc, "", aRegC500[1][8] ) ) + cDelimit 					//08 - SUB 										
cStrTxt += Alltrim( Iif( lNfCanc, "", aRegC500[1][9] ) ) + cDelimit 					//09 - COD_CONS 										
cStrTxt += Alltrim( aRegC500[1][10] ) + cDelimit 										//10 - NUM_DOC 										
cStrTxt += Alltrim( aRegC500[1][11] ) + cDelimit  										//11 - DT_DOC

If !lNfCanc  										
	cStrTxt += Alltrim( aRegC500[1][12] ) + cDelimit 										//12 - DT_ES 										
	cStrTxt += Val2Str(  aRegC500[1][13], 16, 2 ) + cDelimit 	//13 - VL_DOC 										
	cStrTxt += Val2Str(  aRegC500[1][14], 16, 2 ) + cDelimit 	//14 - VL_DESC 										
	cStrTxt += Val2Str(  aRegC500[1][15], 16, 2 ) + cDelimit 	//15 - VL_FORN 										
	cStrTxt += Val2Str(  aRegC500[1][16], 16, 2 ) + cDelimit 	//16 - VL_SERV_NT 										
	cStrTxt += Val2Str(  aRegC500[1][17], 16, 2 ) + cDelimit 	//17 - VL_TERC 										
	cStrTxt += Val2Str(  aRegC500[1][18], 16, 2 ) + cDelimit 	//18 - VL_DA 										
	cStrTxt += Val2Str(  aRegC500[1][19], 16, 2 ) + cDelimit 	//19 - VL_BC_ICMS 										
	cStrTxt += Val2Str(  aRegC500[1][20], 16, 2 ) + cDelimit 	//20 - VL_ICMS 										
	cStrTxt += Val2Str(  aRegC500[1][21], 16, 2 ) + cDelimit 	//21 - VL_BC_ICMS_ST 										
	cStrTxt += Val2Str(  aRegC500[1][22], 16, 2 ) + cDelimit 	//22 - VL_ICMS_ST 										
	
	xGerBlc0( "0450",  Alltrim( aRegC500[1][23] ), cFilSelBc, aWizardBc, cTabSpd )	
	cStrTxt += Alltrim( aRegC500[1][23] ) + cDelimit 										//23 - COD_INF
	 										
	cStrTxt += Val2Str(  aRegC500[1][24], 16, 2 ) + cDelimit 	//24 - VL_PIS 										
	cStrTxt += Val2Str(  aRegC500[1][25], 16, 2 ) + cDelimit 	//25 - VL_COFINS 										
	cStrTxt += Alltrim( aRegC500[1][26] ) + cDelimit 										//26 - TP_LIGACAO 										
	cStrTxt += Alltrim( aRegC500[1][27] ) + cDelimit 										//27 - COD_GRUPO_TENSAO 										
Else 
	For nlY := 1 To 16
		cStrTxt += "" + cDelimit 		
	Next
EndIf                    

cStrTxt += CRLF	

//Conta os registros para totalizar no bloco 9
TaFContBlc("C500",aTotRegC)			 

Return ( Nil )          

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC510

Itens do Documento Nota Fiscal  / Conta Energia Eletrica ( Codigo 06 ), Nota Fiscal/
Conta de Fornecimento Dgua Canalizada ( Codigo 29 ) e Nota Fiscal/Conta de Fornecimento
de Gas ( Codigo 28 )

@Param		cStrTxt02 	-> String para gravacao do Registro  
			aRegC510    -> Informacoes para geracao do Registro C510
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC510( cStrTxt02, aRegC510 )				 

Local cDelimit := "|"
       
cStrTxt02 += cDelimit 
cStrTxt02 += Alltrim( aRegC510[1][1] ) + cDelimit 	 										//01 - REG									
cStrTxt02 += Alltrim( aRegC510[1][2] ) + cDelimit 	 										//02 - NUM_ITEM									

//Geração do Registro 0200
xGerBlc0( "0200",  Alltrim( aRegC510[1][3] ), cFilSelBc, aWizardBc, cTabSpd, Alltrim( aRegC510[1][6] ) )
cStrTxt02 += Alltrim( aRegC510[1][3] ) + cDelimit 	 										//03 - COD_ITEM	
								
cStrTxt02 += Alltrim( aRegC510[1][4] ) + cDelimit 	 										//04 - COD_CLASS									
cStrTxt02 += Val2Str(  aRegC510[1][5], 16, 3 ) + cDelimit   //05 - QTD										

//Geração do Registro 0190
xGerBlc0( "0190",  Alltrim( aRegC510[1][6] ), cFilSelBc, aWizardBc, cTabSpd )
cStrTxt02 += Alltrim( aRegC510[1][6] ) + cDelimit 	 										//06 - UNID									

cStrTxt02 += Val2Str(  aRegC510[1][7], 16, 2 ) + cDelimit    //07 - VL_ITEM									
cStrTxt02 += Val2Str(  aRegC510[1][8], 16, 2 ) + cDelimit    //08 - VL_DESC										
cStrTxt02 += Alltrim( aRegC510[1][9] ) + cDelimit 	 										//09 - CST_ICMS									
cStrTxt02 += Alltrim( aRegC510[1][10] ) + cDelimit  										//10 - CFOP										
cStrTxt02 += Val2Str(  aRegC510[1][11], 16, 2 ) + cDelimit   //11 - VL_BC_ICMS 										
cStrTxt02 += Val2Str(  aRegC510[1][12], 16, 2 ) + cDelimit   //12 - ALIQ_ICMS 										
cStrTxt02 += Val2Str(  aRegC510[1][13], 16, 2 ) + cDelimit   //13 - VL_ICMS 										
cStrTxt02 += Val2Str(  aRegC510[1][14], 16, 2 ) + cDelimit   //14 - VL_BC_ICMS_ST										
cStrTxt02 += Val2Str(  aRegC510[1][15], 16, 2 ) + cDelimit   //15 - ALIQ_ST 										
cStrTxt02 += Val2Str(  aRegC510[1][16], 16, 2 ) + cDelimit   //16 - VL_ICMS_ST										
cStrTxt02 += Alltrim( aRegC510[1][17] ) + cDelimit  										//17 - IND_REC										

//Geração do Registro 0150/0175
xGerBlc0( "0150",  Alltrim( aRegC510[1][18] ), cFilSelBc, aWizardBc, cTabSpd )	
cStrTxt02 += Alltrim( aRegC510[1][18] ) + cDelimit  										//18 - COD_PART
										
cStrTxt02 += Val2Str(  aRegC510[1][19], 16, 2 ) + cDelimit   //19 - VL_PIS										
cStrTxt02 += Val2Str(  aRegC510[1][20], 16, 2 ) + cDelimit   //20 - VL_COFINS										

xGerBlc0( "0500",  Alltrim( aRegC510[1][21] ), cFilSelBc, aWizardBc, cTabSpd)
cStrTxt02 += Alltrim( aRegC510[1][21] ) + cDelimit  										//21 - COD_CTA
																								
cStrTxt02 += CRLF	    

//Conta os registros para totalizar no bloco 9
TaFContBlc("C510",aTotRegC)			

Return ( Nil )    

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC590

Registro Analitico do Documento - Nota Fiscal / Conta de Energia Eletrica
( Codigo 06 ), Nota Fiscal/Conta de fornecimento Dagua Canalizada ( Codigo 29 )
e Nota Fiscal Consumo Fornecimento de Gas ( Codigo 28 )

@Param		cStrTxt03 	-> String para gravacao do Registro  
			aRegC590    -> Informacoes para geracao do Registro C590
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC590( cStrTxt03, aRegC590 )				 

Local cDelimit := "|"
       
cStrTxt03 += cDelimit 
cStrTxt03 += Alltrim( aRegC590[1][1]  )  + cDelimit   												//01 - REG
cStrTxt03 += Alltrim( aRegC590[1][2]  )  + cDelimit   												//02 - CST_ICMS						
cStrTxt03 += Alltrim( aRegC590[1][3]  )  + cDelimit   												//03 - CFOP						
cStrTxt03 += Val2Str(  aRegC590[1][4],16, 2 )  + cDelimit   		//04 - ALIQ_ICMS						
cStrTxt03 += Val2Str(  aRegC590[1][5],16, 2 )  + cDelimit   		//05 - VL_OPR						
cStrTxt03 += Val2Str(  aRegC590[1][6],16, 2 )  + cDelimit   		//06 - VL_BC_ICMS						
cStrTxt03 += Val2Str(  aRegC590[1][7],16, 2 )  + cDelimit   		//07 - VL_ICMS						
cStrTxt03 += Val2Str(  aRegC590[1][8],16, 2 )  + cDelimit   		//08 - VL_BC_ICMS_ST						
cStrTxt03 += Val2Str(  aRegC590[1][9],16, 2 )  + cDelimit   		//09 - VL_ICMS_ST						
cStrTxt03 += Val2Str(  aRegC590[1][10], 16, 2 )  + cDelimit			//10 - VL_RED_BC							

xGerBlc0( "0460",  Alltrim( StrTran( aRegC590[1][11], CRLF, "" ) ), cFilSelBc, aWizardBc, cTabSpd )
cStrTxt03 += Alltrim( StrTran( aRegC590[1][11], CRLF, "" ) )  + cDelimit   												//11 - COD_OBS
							
cStrTxt03 += CRLF	     

//Conta os registros para totalizar no bloco 9
TaFContBlc("C590",aTotRegC)			

Return ( Nil )        

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC190

Registro Analitico do Documento ( Codigo 01, 1B, 04 e 55 )

@Param		cStrTxt02 	-> String para gravacao do Registro  
			aRegC190    -> Informacoes para geracao do Registro C190
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC190( cStrTxt02, aRegC190 )				 

Local cDelimit := "|"            

Local nY := 1

For nY := 1 To Len( aRegC190 )    
	cStrTxt02 += cDelimit 								
	cStrTxt02 += Alltrim( aRegC190[nY][1]  )  + cDelimit				//01 - REG
	cStrTxt02 += Alltrim( aRegC190[nY][2]  )  + cDelimit				//02 - CST_ICMS						
	cStrTxt02 += Alltrim( aRegC190[nY][3]  )  + cDelimit				//03 - CFOP						
	cStrTxt02 += Val2Str(  aRegC190[nY][4],16, 2 )  + cDelimit   		//04 - ALIQ_ICMS						
	cStrTxt02 += Val2Str(  aRegC190[nY][5],16, 2 )  + cDelimit   		//05 - VL_OPR						
	cStrTxt02 += Val2Str(  aRegC190[nY][6],16, 2 )  + cDelimit   		//06 - VL_BC_ICMS						
	cStrTxt02 += Val2Str(  aRegC190[nY][7],16, 2 )  + cDelimit   		//07 - VL_ICMS						
	cStrTxt02 += Val2Str(  aRegC190[nY][8],16, 2 )  + cDelimit   		//08 - VL_BC_ICMS_ST						
	cStrTxt02 += Val2Str(  aRegC190[nY][9],16, 2 )  + cDelimit   		//09 - VL_ICMS_ST						
	cStrTxt02 += Val2Str(  aRegC190[nY][10], 16, 2 )  + cDelimit		//10 - VL_RED_BC							
	cStrTxt02 += Val2Str(  aRegC190[nY][11], 16, 2 )  + cDelimit		//10 - VL_IPI							
	
	xGerBlc0( "0460",  Alltrim( StrTran( aRegC190[nY][12], CRLF, "" ) ), cFilSelBc, aWizardBc, cTabSpd )
	cStrTxt02 += Alltrim( StrTran( aRegC190[nY][12], CRLF, "" ) )  + cDelimit   				//11 - COD_OBS
								
	cStrTxt02 += CRLF	     
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C190",aTotRegC)			
Next

Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC600

Consolidacao Diaria de Notas Fiscais / Conta de Energia Eletrica ( Codigo 06 ), 
Nota Fiscal / Conta de Fornecimento Dagua Canalizada ( Codigo 29 ) e Nota Fiscal / 
Conta de Fornecimento de Gas ( Codigo 28 ) ( Empresas nao obrigadas ao Convenio
ICMS 115/03 )

@Param		cStrTxt 	-> String para gravacao do Registro  
			aRegC600    -> Informacoes para geracao do Registro C600
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC600( cStrTxt, aRegC600 )				 

Local cDelimit := "|"
 
cStrTxt += cDelimit 
cStrTxt += Alltrim( aRegC600[1][1] ) + cDelimit   										//01 - REG										  
cStrTxt += Alltrim( aRegC600[1][2] ) + cDelimit 										//02 - COD_MOD									  
cStrTxt += Alltrim( aRegC600[1][3] ) + cDelimit 										//03 - COD_MUN									  
cStrTxt += Alltrim( aRegC600[1][4] ) + cDelimit 										//04 - SER									  
cStrTxt += Alltrim( aRegC600[1][5] ) + cDelimit   										//05 - SUB									  
cStrTxt += Alltrim( aRegC600[1][6] ) + cDelimit   										//06 - COD_CONS									  
cStrTxt += Val2Str(  aRegC600[1][7], 16, 0 ) + cDelimit		//07 - QTD_CONS									  
cStrTxt += Val2Str(  aRegC600[1][8], 16, 0 ) + cDelimit		//08 - QTD_CANC									  						
cStrTxt += Alltrim( aRegC600[1][9] ) + cDelimit 										//09 - DT_DOC									  
cStrTxt += Val2Str(  aRegC600[1][10], 16, 2) + cDelimit 	//10 - VL_DOC									  
cStrTxt += Val2Str(  aRegC600[1][11], 16, 2) + cDelimit 	//11 - VL_DESC									  
cStrTxt += Val2Str(  aRegC600[1][12], 16, 0) + cDelimit	//12 - CONS									  				
cStrTxt += Val2Str(  aRegC600[1][13], 16, 2) + cDelimit 	//13 - VL_FORN									  
cStrTxt += Val2Str(  aRegC600[1][14], 16, 2) + cDelimit 	//14 - VL_SERV_NT									  
cStrTxt += Val2Str(  aRegC600[1][15], 16, 2) + cDelimit 	//15 - VL_TERC										  
cStrTxt += Val2Str(  aRegC600[1][16], 16, 2) + cDelimit 	//16 - VL_DA									  
cStrTxt += Val2Str(  aRegC600[1][17], 16, 2) + cDelimit 	//17 - VL_BC_ICMS									  
cStrTxt += Val2Str(  aRegC600[1][18], 16, 2) + cDelimit 	//18 - VL_ICMS									  
cStrTxt += Val2Str(  aRegC600[1][19], 16, 2) + cDelimit 	//19 - VL_BC_ICMS_ST									  
cStrTxt += Val2Str(  aRegC600[1][20], 16, 2) + cDelimit 	//20 - VL_ICMS_ST									  
cStrTxt += Val2Str(  aRegC600[1][21], 16, 2) + cDelimit 	//21 - VL_PIS									  
cStrTxt += Val2Str(  aRegC600[1][22], 16, 2) + cDelimit 	//22 - VL_COFINS									  								
cStrTxt += CRLF	           

//Conta os registros para totalizar no bloco 9
TaFContBlc("C600",aTotRegC)			

Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC601

Documentos Cancelados - Consolidacao Diaria de Notas Fiscais / Conta de Energia Eletrica
( Codigo 06 ), Nota Fiscal / Conta de Fornecimento Dagua Canalizada ( Codigo 29 ) e Nota
Fiscal / Conta de Fornecimento de Gas ( Codigo 28 )


@Param		cStrTxt02 	-> String para gravacao do Registro  
			cAliasC600  -> Informacoes para geracao do Registro C601
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC601( cStrTxt02, cAliasC600 )				 

Local cDelimit := "|"

cStrTxt02 += cDelimit            
cStrTxt02 += "C601" + cDelimit                                    									   
cStrTxt02 += Alltrim( (cAliasC600)->C20_NUMDOC ) + cDelimit                                    									   
cStrTxt02 += CRLF        

//Conta os registros para totalizar no bloco 9
TaFContBlc("C601",aTotRegC)			

Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC610

Itens do Documento Consolidado ( Codigo 06 ), Nota Fiscal / Conta de Fornecimento Dagua 
Canalizada ( Codigo 29 )e Nota Fiscal / Conta de Fornecimento de Gas ( Codigo 28 ) 
(Empresas Nao Obrigadas ao Convenio ICMS 115/03 )

@Param		cStrTxt 	-> String para gravacao do Registro  
			aRegC610    -> Informacoes para geracao do Registro C610
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC610( cStrTxt, aRegC610 )				 

Local cDelimit := "|"                                                  

Local nlY := 1

For nlY := 1 To Len( aRegC610 ) 
	cStrTxt += cDelimit 
	cStrTxt += Alltrim( aRegC610[nlY][1] )  + cDelimit   											//01 - REG				
	cStrTxt += Alltrim( aRegC610[nlY][2] )  + cDelimit   											//02 - COD_CLASS				
	
	//Geração do Registro 0200
	xGerBlc0( "0200",  Alltrim( aRegC610[nlY][3] ), cFilSelBc, aWizardBc, cTabSpd, Alltrim( aRegC610[nlY][5] ) )	
	cStrTxt += Alltrim( aRegC610[nlY][3] )  + cDelimit   											//03 - COD_ITEM
					
	cStrTxt += Val2Str(  aRegC610[nlY][4], 16, 3  )  + cDelimit   	//04 - QTD				
	
	//Geração do Registro 0190
	xGerBlc0( "0190",  Alltrim( aRegC610[nlY][5] ), cFilSelBc, aWizardBc, cTabSpd )	
	cStrTxt += Alltrim( aRegC610[nlY][5] )  + cDelimit   											//05 - UNID				
	
	cStrTxt += Val2Str(  aRegC610[nlY][6], 16, 2 )  + cDelimit   		//06 - VL_ITEM				
	cStrTxt += Val2Str(  aRegC610[nlY][7], 16, 2 )  + cDelimit   		//07 - VL_DESC				
	cStrTxt += Alltrim( aRegC610[nlY][8] )  + cDelimit   											//08 - CST_ICMS				
	cStrTxt += Alltrim( aRegC610[nlY][9] )  + cDelimit   											//09 - CFOP				
	cStrTxt += Val2Str(  aRegC610[nlY][10], 16, 2 ) + cDelimit   		//10 - ALQ_ICMS				
	cStrTxt += Val2Str(  aRegC610[nlY][11], 16, 2 ) + cDelimit   		//11 - VL_BC_ICMS				
	cStrTxt += Val2Str(  aRegC610[nlY][12], 16, 2 ) + cDelimit   		//12 - VL_ICMS				
	cStrTxt += Val2Str(  aRegC610[nlY][13], 16, 2 ) + cDelimit   		//13 - VL_BC_ICMS_ST				
	cStrTxt += Val2Str(  aRegC610[nlY][14], 16, 2 ) + cDelimit   		//14 - VL_ICMS_ST																
	cStrTxt += Val2Str(  aRegC610[nlY][15], 16, 2 ) + cDelimit   		//15 - VL_PIS					
	cStrTxt += Val2Str(  aRegC610[nlY][16], 16, 2 ) + cDelimit   		//16 - VL_COFINS				
	
	xGerBlc0( "0500",  Alltrim( aRegC610[nlY][17] ), cFilSelBc, aWizardBc, cTabSpd)
	cStrTxt += Alltrim( aRegC610[nlY][17] ) + cDelimit   	   										//17 - COD_CTA
					
	cStrTxt += CRLF	      
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C610",aTotRegC)			
				
Next

Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC690

Registro Analitico dos Documentos ( Notas Fiscais / Conta de Energia Eletrica 
( Codigo 06 ), Nota Fiscal / Conta de Fornecimento Dagua Canalizada ( Codigo 29 ) 
e Nota Fiscal / Conta de Fornecimento de Gas ( Codigo 28 )

@Param		cStrTxt 	-> String para gravacao do Registro  
			aRegC690    -> Informacoes para geracao do Registro C690
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC690( cStrTxt, aRegC690 )				 

Local cDelimit := "|"                                                  

Local nlY := 1

For nlY := 1 To Len( aRegC690 ) 
	cStrTxt += cDelimit 
	cStrTxt += Alltrim( aRegC690[nlY][1] )  + cDelimit   											//01 - REG									
	cStrTxt += Alltrim( aRegC690[nlY][2] )  + cDelimit   											//02 - CST_ICMS									
	cStrTxt += Alltrim( aRegC690[nlY][3] )  + cDelimit   											//03 - CFOP									
	cStrTxt += Val2Str(  aRegC690[nlY][4], 16, 2 )  + cDelimit   		//04 - ALIQ_ICMS									
	cStrTxt += Val2Str(  aRegC690[nlY][5], 16, 2 )  + cDelimit   		//05 - VL_OPR									
	cStrTxt += Val2Str(  aRegC690[nlY][6], 16, 2 )  + cDelimit   		//06 - VL_BC_ICMS									
	cStrTxt += Val2Str(  aRegC690[nlY][7], 16, 2 )  + cDelimit   		//07 - VL_ICMS									
	cStrTxt += Val2Str(  aRegC690[nlY][8], 16, 2 )  + cDelimit   		//08 - VL_RED_BC									
	cStrTxt += Val2Str(  aRegC690[nlY][9], 16, 2 )  + cDelimit   		//09 - VL_BC_ICMS_ST									
	cStrTxt += Val2Str(  aRegC690[nlY][10], 16, 2 )  + cDelimit   	//10 - VL_ICMS_ST									
	
	xGerBlc0( "0460",  Alltrim( StrTran( aRegC690[nlY][11], CRLF, "" ) ), cFilSelBc, aWizardBc, cTabSpd )	
	cStrTxt += Alltrim( StrTran( aRegC690[nlY][11], CRLF, "" ) )  + cDelimit   											//11 - COD_OBS
																				
	cStrTxt += CRLF	 
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C690",aTotRegC)			
				
Next

Return ( Nil )          

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC700

Consolidacao dos Documentos NF/Conta Energia Eletrica ( Cod 06 ), Emitidas
em Via Unica ( Empresas Obrigadas a Entrega do Arquivo Previsto no Convenio ICMS 115 / 03 )
e Nota Fiscal / Conta de Fornecimento de Gas Canalizado ( Codigo 28 )

@Param		cStrTxt 	-> String para gravacao do Registro  
			aRegC700    -> Informacoes para geracao do Registro C700
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC700( cStrTxt, aRegC700 )				 

Local cDelimit := "|"                                                  

cStrTxt += cDelimit 
cStrTxt += Alltrim( aRegC700[1][1] )  + cDelimit 		//01 - REG  										
cStrTxt += Alltrim( aRegC700[1][2] )  + cDelimit   	//02 - COD_MOD									
cStrTxt += Alltrim( aRegC700[1][3] )  + cDelimit   	//03 - SER									
cStrTxt += Alltrim( aRegC700[1][4] )  + cDelimit   	//04 - NRO_ORD_INI									
cStrTxt += Alltrim( aRegC700[1][5] )  + cDelimit   	//05 - NRO_ORD_FIN									
cStrTxt += Alltrim( aRegC700[1][6] )  + cDelimit   	//06 - DT_DOC_INI									
cStrTxt += Alltrim( aRegC700[1][7] )  + cDelimit   	//07 - DT_DOC_FIN									
cStrTxt += Alltrim( aRegC700[1][8] )  + cDelimit   	//08 - NOM_MEST									
cStrTxt += Alltrim( aRegC700[1][9] )  + cDelimit   	//09 - CHV_COD_DIG									
cStrTxt += CRLF	     

//Conta os registros para totalizar no bloco 9
TaFContBlc("C700",aTotRegC)			

Return ( Nil )           

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC790

Registro Analitico dos Documentos ( Codigo 06 e 28 )

@Param		cStrTxt 	-> String para gravacao do Registro  
			aRegC790    -> Informacoes para geracao do Registro C790
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 01/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC790( cStrTxt, aRegC790, aRegC791 )				 

Local cDelimit := "|"  

Local nlY := 1

For nlY := 1 To Len( aRegC790 )                                                

	cStrTxt += cDelimit 
	cStrTxt += Alltrim( aRegC790[nlY][1] )   + cDelimit 											//01 - REG
	cStrTxt += Alltrim( aRegC790[nlY][2] )   + cDelimit 											//02 - CST_ICMS
	cStrTxt += Alltrim( aRegC790[nlY][3] )   + cDelimit 											//03 - CFOP
	cStrTxt += Val2Str(  aRegC790[nlY][4], 16, 2 )   + cDelimit 		//04 - ALIQ_ICMS
	cStrTxt += Val2Str(  aRegC790[nlY][5], 16, 2 )   + cDelimit 		//05 - VL_OPR
	cStrTxt += Val2Str(  aRegC790[nlY][6], 16, 2 )   + cDelimit 		//06 - VL_BC_ICMS
	cStrTxt += Val2Str(  aRegC790[nlY][7], 16, 2 )   + cDelimit 		//07 - VL_ICMS
	cStrTxt += Val2Str(  aRegC790[nlY][8], 16, 2 )   + cDelimit 		//08 - VL_BC_ICMS_ST
	cStrTxt += Val2Str(  aRegC790[nlY][9], 16, 2 )   + cDelimit 		//09 - VL_ICMS_ST
	cStrTxt += Val2Str(  aRegC790[nlY][10], 16, 2 )  + cDelimit 		//10 - VL_RED_BC	
	
	xGerBlc0( "0460",  Alltrim(  StrTran( aRegC790[nlY][11], CRLF, "" ) ), cFilSelBc, aWizardBc, cTabSpd )	
	cStrTxt += Alltrim(  StrTran( aRegC790[nlY][11], CRLF, "" ) )  + cDelimit 											//11 - COD_OBS
								
	cStrTxt += CRLF	
	
	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C790",aTotRegC)				 
	
	//Geracao do Registro C791
	RegC791( @cStrTxt, aRegC791, nly )		               
	
Next

Return ( Nil )     

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC791

Registro de Informacoes de ST por UF ( Cod 06 )

@Param		cStrTxt     -> String para gravacao do Registro 
			aRegC791    -> Dados com informacoes do Registro C791
			nPosC790    -> Relacao com o Registro Pai C790
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 22/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC791( cStrTxt, aRegC791, nPosC790 )

Local cDelimit := "|"

Local nlz  := 1

For nlz := 1 To Len( aRegC791 )    
	If aRegC791[nlz][1] == nPosC790
		cStrTxt += cDelimit 
		cStrTxt += aRegC791[nlz][2] + cDelimit 													//01 - REG												 
		cStrTxt += Alltrim( aRegC791[nlz][3] ) + cDelimit 											//02 - UF												 		
		cStrTxt += Val2Str(  aRegC791[nlz][4], 16, 2 ) + cDelimit 	//03 - VL_BC_ICMS_ST												 
		cStrTxt += Val2Str(  aRegC791[nlz][5], 16, 2 ) + cDelimit 	//04 - VL_ICMS_ST		
	 	cStrTxt += CRLF  
	 	
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C791",aTotRegC)			
				 	
    EndIf    									
Next				
								
Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC800

Cupom Fiscal Eletronico ( Codigo 59 )

@Param		cStrTxt     -> String para gravacao do Registro 
			aRegC800   -> Informacoes para geracao do Registro C800
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 07/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC800( cStrTxt, aRegC800  )

Local cDelimit 	:= "|" 

cStrTxt +=   cDelimit
cStrTxt +=   aRegC800[1 , 1]    + cDelimit	 //01 - REG 
cStrTxt +=   aRegC800[1 , 2]    + cDelimit	 //02 - COD_MOD 
cStrTxt +=   aRegC800[1 , 3]    + cDelimit	 //03 - COD_SIT 
cStrTxt +=   aRegC800[1 , 4]    + cDelimit	 //04 - NUM_CFE 
cStrTxt +=   aRegC800[1 , 5]    + cDelimit	 //05 - DT_DOC 
cStrTxt +=   aRegC800[1 , 6]    + cDelimit	 //06 - VL_CFE 
cStrTxt +=   aRegC800[1 , 7]    + cDelimit	 //07 - VL_PIS 
cStrTxt +=   aRegC800[1 , 8]    + cDelimit	 //08 - VL_COFINS 
cStrTxt +=   aRegC800[1 , 9]    + cDelimit	 //09 - CNPJ_CPF 
cStrTxt +=   aRegC800[1 , 10]   + cDelimit	 //10 - NR_SAT 
cStrTxt +=   aRegC800[1 , 11]   + cDelimit	 //11 - CHV_CFE 
cStrTxt +=   aRegC800[1 , 12]   + cDelimit	 //12 - VL_DESC 
cStrTxt +=   aRegC800[1 , 13]   + cDelimit	 //13 - VL_MERC 
cStrTxt +=   aRegC800[1 , 14]   + cDelimit	 //14 - VL_OUT_DA 
cStrTxt +=   aRegC800[1 , 15]   + cDelimit	 //15 - VL_ICMS 
cStrTxt +=   aRegC800[1 , 16]   + cDelimit	 //16 - VL_PIS_ST 
cStrTxt +=   aRegC800[1 , 17]   + cDelimit	 //17 - VL_COFINS_S
			 
cStrTxt += CRLF       

//Conta os registros para totalizar no bloco 9
TaFContBlc("C800",aTotRegC)			

Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC850

Registro Analitico do CF-E( Codigo 59 )

@Param		cStrTxt     -> String para gravacao do Registro 
			aRegC850    -> Informacoes para geracao do Registro C850
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 07/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC850( cStrTxt, aRegC850, nX )

Local cDelimit := "|" 

cStrTxt += cDelimit
cStrTxt += Alltrim( aRegC850[nX][1] ) + cDelimit 										//01 - REG
cStrTxt += Alltrim( aRegC850[nX][2] ) + cDelimit 										//02 - CST_ICMS
cStrTxt += Alltrim( aRegC850[nX][3] ) + cDelimit 										//03 - CFOP
cStrTxt += Val2Str(  aRegC850[nX][4], 16, 2 ) + cDelimit  //04 - ALIQ_ICMS
cStrTxt += Val2Str(  aRegC850[nX][5], 16, 2 ) + cDelimit  //05 - VL_OPR
cStrTxt += Val2Str(  aRegC850[nX][6], 16, 2 ) + cDelimit  //06 - VL_BC_ICMS
cStrTxt += Val2Str(  aRegC850[nX][7], 16, 2 ) + cDelimit  //07 - VL_ICMS

xGerBlc0( "0460",  Alltrim( StrTran( aRegC850[nX][8], CRLF, "" ) ), cFilSelBc, aWizardBc, cTabSpd )
cStrTxt += Alltrim( StrTran( aRegC850[nX][8], CRLF, "" ) ) + cDelimit 										//08 - COD_OBS

cStrTxt += CRLF      

//Conta os registros para totalizar no bloco 9
TaFContBlc("C850",aTotRegC)			

Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC860

Identificacao do Equipamento SAT-CF-E

@Param		cStrTxt     -> String para gravacao do Registro 
			aRegC860    -> Array para geracao do Registro C860
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 07/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC860( cStrTxt, aRegC860 )

Local cDelimit := "|" 

cStrTxt += cDelimit
cStrTxt += Alltrim( aRegC860[1][1] ) + cDelimit		//01 - REG 								
cStrTxt += Alltrim( aRegC860[1][2] ) + cDelimit 		//02 - COD_MOD						
cStrTxt += Alltrim( aRegC860[1][3] ) + cDelimit 		//03 - NR_SAT						
cStrTxt += Alltrim( aRegC860[1][4] ) + cDelimit 		//04 - DT_DOC						
cStrTxt += Alltrim( aRegC860[1][5] ) + cDelimit 		//05 - DOC_INI						
cStrTxt += Alltrim( aRegC860[1][6] ) + cDelimit 		//06 - DOC_FIM						
cStrTxt += CRLF    

//Conta os registros para totalizar no bloco 9
TaFContBlc("C860",aTotRegC)			

Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC890

Resumo Diario do CF-E ( Codigo 59 ) por equipamento SAT-CF-E

@Param		cStrTxt02   -> String para gravacao do Registro 
			cAliasC800  -> Alias para geracao do Registro C890
			
@Return ( Nil )

@author Rodrigo Aguilar
@since 07/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC890( cStrTxt02, cAliasC800 )

Local cDelimit := "|" 

cStrTxt02 += cDelimit
cStrTxt02 += "C890" + cDelimit																	   		//01 - REG 								
cStrTxt02 += Alltrim( (cAliasC800)->C03_CODIGO + (cAliasC800)->C14_CODIGO ) + cDelimit             								//02 - CST_ICMS
cStrTxt02 += Alltrim( (cAliasC800)->C0Y_CODIGO ) + cDelimit             								//03 - CFOP
cStrTxt02 += Val2Str(  (cAliasC800)->C5T_ALIQ, 16, 2) + cDelimit         //04 - ALIQ_ICMS
cStrTxt02 += Val2Str(  (cAliasC800)->C5S_VLOPR, 16, 2) + cDelimit        //05 - VL_OPR
cStrTxt02 += Val2Str(  (cAliasC800)->C5T_BASE, 16, 2) + cDelimit         //06 - VL_BC_ICMS
cStrTxt02 += Val2Str(  (cAliasC800)->C5T_VALOR, 16, 2) + cDelimit        //07 - VL_ICMS

xGerBlc0( "0460",  Alltrim( StrTran( (cAliasC800)->( C3R_CODIGO ), CRLF, "" ) ), cFilSelBc, aWizardBc, cTabSpd )
cStrTxt02 += Alltrim( StrTran( (cAliasC800)->( C3R_CODIGO ), CRLF, "" ) ) + cDelimit             	 			//08 - COD_OBS

cStrTxt02 += CRLF   

//Conta os registros para totalizar no bloco 9
TaFContBlc("C890",aTotRegC)			

Return ( Nil )    

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC890_2

Resumo Diario do CF-E ( Codigo 59 ) por equipamento SAT-CF-E

@Param		cStrTxt02   -> String para gravacao do Registro 
			cAliasC890  -> Alias para geracao do Registro C890
			
@Return ( Nil )

@author Gustavo Baptista
@since 04/03/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function RegC890_2( cStrTxt02, cAliasC800 )

Local cDelimit := "|" 
         
cStrTxt02 += cDelimit
cStrTxt02 += "C890" + cDelimit																	//01 - REG 								
cStrTxt02 += Alltrim( (cAliasC800)->C03_CODIGO + (cAliasC800)->CSTICMS) + cDelimit 		//02 - CST_ICMS
cStrTxt02 += Alltrim( (cAliasC800)->CFOP ) + cDelimit          							//03 - CFOP
cStrTxt02 += Val2Str( (cAliasC800)->C7T_ALQICM, 16, 2) + cDelimit  						//04 - ALIQ_ICMS
cStrTxt02 += Val2Str( (cAliasC800)->C7T_VLOPR, 16, 2) + cDelimit   						//05 - VL_OPR
cStrTxt02 += Val2Str( (cAliasC800)->C7T_VLBCIC, 16, 2) + cDelimit  						//06 - VL_BC_ICMS
cStrTxt02 += Val2Str( (cAliasC800)->C7T_VLICMS, 16, 2) + cDelimit  						//07 - VL_ICMS
cStrTxt02 += Alltrim( StrTran( (cAliasC800)->CODOBS, CRLF, "" ) ) + cDelimit				//08 - COD_OBS
cStrTxt02 += CRLF

//Conta os registros para totalizar no bloco 9
TaFContBlc("C890",aTotRegC)			

Return ( Nil )   
    
//-------------------------------------------------------------------
/*/{Protheus.doc} A117GetTrib

Esta Funcao realiza a gravacao dos valores de tributos no array aTrib por
NF, assim teremos os valores totalizados para geracao do registro C100

@Param	cAlias    -> Alias da Query do Registro C100
		aTrib 	  -> Array para receber o valor totalizado por NF
					
@Return ( Nil )

@author Rodrigo Aguilar
@since 10/01/2013
@version 1.0
/*/
//-------------------------------------------------------------------		
Static Function A117GetTrib( cAlias, aTrib )  

Local cAliasC14 := "C14"
Local cAliasC15 := "C15"
Local cAliasC17 := "C17" 
Local cAliasC03 := "C03"

DbSelectArea(cAliasC14)
(cAliasC14)->(DbSetOrder(3))

DbSelectArea(cAliasC15)
(cAliasC15)->(DbSetOrder(3))

DbSelectArea(cAliasC17)
(cAliasC17)->(DbSetOrder(3))

DbSelectArea(cAliasC03)
(cAliasC03)->(DbSetOrder(3))

If !Empty( (cAlias)->C3S_CODIGO )
	 
	//Valores Referentes a ISSQN		
	If (cAlias)->C3S_CODIGO == "01"		
		aTrib[28] += (cAlias)->C35_BASE
		aTrib[29] += (cAlias)->C35_ALIQ
		aTrib[30] += (cAlias)->C35_VALOR	
			
	//Valores Referentes a ICMS Proprio
	ElseIf (cAlias)->C3S_CODIGO == "02"
		aTrib[1]  += (cAlias)->C35_BASE
		aTrib[2]  += (cAlias)->C35_VALOR
		aTrib[12] := (cAlias)->C35_ALIQ
	    aTrib[31] += (cAlias)->C35_VLNT
	    
		If (cAliasC14)->( MsSeek( xFilial("C14") + (cAlias)->C35_CST ) )
			If (cAliasC03)->( MsSeek( xFilial("C03") + (cAlias)->C30_ORIGEM ) )			
				aTrib[10] := ( (cAliasC03)->C03_CODIGO + (cAliasC14)->C14_CODIGO )
			EndIf
		Else
			aTrib[10] := "" 
		EndIf									    
	    	
	//Valores Referentes a ICMS ST     	
	ElseIf (cAlias)->C3S_CODIGO == "04"	
		aTrib[3]  += (cAlias)->C35_BASE
		aTrib[4]  += (cAlias)->C35_VALOR		
		aTrib[13] := (cAlias)->C35_ALIQ	

		If (cAliasC14)->( MsSeek( xFilial("C14") + (cAlias)->C35_CST ) )
			If (cAliasC03)->( MsSeek( xFilial("C03") + (cAlias)->C30_ORIGEM ) )			
				aTrib[10] := ( (cAliasC03)->C03_CODIGO + (cAliasC14)->C14_CODIGO )
			EndIf
		EndIf									    
	    			
	//Valores Referentes a IPI
	ElseIf (cAlias)->C3S_CODIGO == "05"	
		aTrib[5]  += (cAlias)->C35_VALOR
		aTrib[14] += (cAlias)->C35_BASE
		aTrib[15] := (cAlias)->C35_ALIQ	
		
		If (cAliasC15)->( MsSeek( xFilial("C15") + (cAlias)->C35_CST ) )
			aTrib[11] := (cAliasC15)->C15_CODIGO 
		Else
			aTrib[11] := "" 
		EndIf		
	
	//Valores Referentes a PIS
	ElseIf (cAlias)->C3S_CODIGO == "06"	
		aTrib[6]  += (cAlias)->C35_VALOR												
		aTrib[17] += (cAlias)->C35_BASE
		aTrib[18] := (cAlias)->C35_ALIQ	
		aTrib[19] += (cAlias)->C35_BASEQT	
		aTrib[20] := (cAlias)->C35_ALIQQT	
		aTrib[21] += (cAlias)->C35_VLRPAU    
		
		If (cAliasC17)->( MsSeek( xFilial("C17") + (cAlias)->C35_CST ) )
			aTrib[16] := (cAliasC17)->C17_CODIGO  		 
		Else
			aTrib[16] := ""
		EndIf		
	
	//Valores Referentes a COFINS
	ElseIf (cAlias)->C3S_CODIGO == "07"	
		aTrib[7]  += (cAlias)->C35_VALOR							
		aTrib[23] += (cAlias)->C35_BASE
		aTrib[24] := (cAlias)->C35_ALIQ	
		aTrib[25] += (cAlias)->C35_BASEQT	
		aTrib[26] := (cAlias)->C35_ALIQQT	
		aTrib[27] += (cAlias)->C35_VLRPAU    
		
		If (cAliasC17)->( MsSeek( xFilial("C17") + (cAlias)->C35_CST ) )
			aTrib[22] := (cAliasC17)->C17_CODIGO 
		Else
			aTrib[22] := "" 		
		EndIf        		
	
	//Valores Referentes a PIS ST
	ElseIf (cAlias)->C3S_CODIGO == "08"	
		aTrib[8] += (cAlias)->C35_VALOR							
	
	//Valores Referentes a COFINS ST
	ElseIf (cAlias)->C3S_CODIGO == "09"	
		aTrib[9] += (cAlias)->C35_VALOR							
	EndIf
	
EndIf		

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} A117QrySpC
Realiza a Query Principal para a impressao do Bloco C do Sped Fiscal

@Param cAliasQry -> Alias da Query
       aWizardBc   -> Parametros do Sped
       cAlias    -> Define Qual sera a Query que devera ser realizada 
       cFilSelBc   -> Filiais Selecionadas pelo Usuasrio para processamento
       
@Return ( Nil )

@author Rodrigo Aguilar
@since  02/01/2013
@version 1.0
/*/  
//-------------------------------------------------------------------
Static Function A117QrySpC( cAliasQry, aWizardBc, cAlias, cFilSelBc, aParam )                                      	   
                                      	
Local   cWhere 	   := "" 
Local   cWhere02   := ""
Local   cWhere03   := ""
Local   cWhere04   := ""
Local   cWhere05   := ""
Local   cWhere06   := ""
Local   cSelect	   := ""
Local   cJoin      := ""
Local 	cOrderBy   := ""   
Local   cUnion     := "" 
Local   cUnion02   := ""
Local   cUnion03   := ""   
Local   cUnion04   := ""   
Local   cUnion05   := ""   
Local   cGroupBy   := ""

Local   nRet	   := 0 
Local   dDataIni   := aWizardBc[1][1]
Local   dDataFim   := aWizardBc[1][2]   

//Movimentacao de Bloco C100
If cAlias == "C100"                                                      
			
	cSelect := " C20.C20_FILIAL, C20.C20_CHVNF, C20.C20_INDOPE, C20.C20_INDEMI, C20.C20_SERIE, C20.C20_NUMDOC, C20.C20_CHVELE, C20.C20_DTDOC, C20.C20_DTES, "
	cSelect += " C20.C20_VLDOC, C20.C20_INDPAG, C20.C20_VLDESC, C20.C20_VLABNT, C20.C20_VLMERC, C20.C20_VLRFRT, C20.C20_VLRSEG, C20.C20_VLOUDE, "
	cSelect += " C30.C30_VLOPER, C30.C30_NUMITE, C30.R_E_C_N_O_ C30REC, C30.C30_DESCRI, C30.C30_QUANT, C30.C30_TOTAL, C30.C30_VLDESC, C30.C30_INDMOV, C30.C30_INDAPU, "
	cSelect += " C30.C30_QTDSEL, C30.C30_QTDPAD, C30.C30_VLUNID, C30.C30_BSTORI, C30.C30_VSTREP, C30.C30_VSTCOM, C30.C30_BCRETQ, C30.C30_VLRET, C14.C14_CODIGO, C35.C35_CST, "
	cSelect += " C35.C35_ALIQ, C35.C35_BASEQT, C35.C35_ALIQQT, C35.C35_VLRPAU, C35.C35_CODTRI, C35.C35_BASE, C35.C35_VALOR, C35_VLNT,  "
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO, C1L.C1L_DESCRI, C0Y.C0Y_CODIGO, C1N.C1N_FILIAL, C1N.C1N_CODNAT, C3T.C3T_CODIGO, " 
	cSelect += " C1O.C1O_FILIAL, C1O.C1O_CODIGO, C1H.C1H_FILIAL, C1H.C1H_CODPAR, C01.C01_CODIGO , C02.C02_CODIGO, C0X.C0X_CODIGO, "
	cSelect += " C3S2.C3S_CODIGO, C1J.C1J_FILIAL, C1J.C1J_CODIGO, C3U.C3U_CODIGO, C30.C30_ORIGEM, C03.C03_CODIGO "
		
	cJoin := RetSqlName("C20") + " C20 " 
	cJoin += " LEFT JOIN " + RetSqlName("C30") + " C30 ON ( C30.C30_FILIAL = " + Iif( FWModeAccess( "C30" , 3 ) == "C" , "'" + xFilial( "C30" ) + "'" , "C20.C20_FILIAL" ) + " AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_  = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C3U") + " C3U ON ( C3U.C3U_FILIAL = " + Iif( FWModeAccess( "C3U" , 3 ) == "C" , "'" + xFilial( "C3U" ) + "'" , "C30.C30_FILIAL" ) + " AND C3U.C3U_ID = C30.C30_SELO AND C3U.D_E_L_E_T_ = '' )	"
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL = " + Iif( FWModeAccess( "C1O" , 3 ) == "C" , "'" + xFilial( "C1O" ) + "'" , "C30.C30_FILIAL" ) + " AND C1O.C1O_ID = C30.C30_CTACTB AND C1O.D_E_L_E_T_ = '' )  "
	cJoin += " LEFT JOIN " + RetSqlName("C03") + " C03 ON ( C03.C03_FILIAL = " + Iif( FWModeAccess( "C03" , 3 ) == "C" , "'" + xFilial( "C03" ) + "'" , "C30.C30_FILIAL" ) + " AND C03.C03_ID = C30.C30_ORIGEM AND C03.D_E_L_E_T_ = '' )  "	
	cJoin += " LEFT JOIN " + RetSqlName("C3T") + " C3T ON ( C3T.C3T_FILIAL = " + Iif( FWModeAccess( "C3T" , 3 ) == "C" , "'" + xFilial( "C3T" ) + "'" , "C30.C30_FILIAL" ) + " AND C3T.C3T_ID  = C30.C30_CLENQ   AND C3T.D_E_L_E_T_ = '' ) "				
	cJoin += " LEFT JOIN " + RetSqlName("C1N") + " C1N ON ( C1N.C1N_FILIAL = " + Iif( FWModeAccess( "C1N" , 3 ) == "C" , "'" + xFilial( "C1N" ) + "'" , "C30.C30_FILIAL" ) + " AND C1N.C1N_ID  = C30.C30_NATOPE AND C1N.D_E_L_E_T_ = '' ) "			
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C30.C30_FILIAL" ) + " AND C0Y.C0Y_ID  = C30.C30_CFOP AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "C30.C30_FILIAL" ) + " AND C1L.C1L_ID  = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C1J") + " C1J ON ( C1J.C1J_FILIAL = " + Iif( FWModeAccess( "C1J" , 3 ) == "C" , "'" + xFilial( "C1J" ) + "'" , "C30.C30_FILIAL" ) + " AND C1J.C1J_ID  = C30.C30_UM AND C1J.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C14") + " C14 ON ( C14.C14_FILIAL = " + Iif( FWModeAccess( "C14" , 3 ) == "C" , "'" + xFilial( "C14" ) + "'" , "C30.C30_FILIAL" ) + " AND C14.C14_ID  = C30.C30_CSTCOM AND C14.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C35") + " C35 ON ( C35.C35_FILIAL = " + Iif( FWModeAccess( "C35" , 3 ) == "C" , "'" + xFilial( "C35" ) + "'" , "C20.C20_FILIAL" ) + " AND C35.C35_CHVNF = C20.C20_CHVNF AND C35.C35_NUMITE = C30.C30_NUMITE AND "
	cJoin += " 												 C35.C35_CODTRI IN ( '000001', '000002', '000004', '000005', '000006', '000007', '000008', '000009' )  AND C35.D_E_L_E_T_ = ' ' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C35.C35_FILIAL" ) + " AND C3S2.C3S_ID = C35.C35_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName("C1H") + " C1H ON ( C1H.C1H_FILIAL = " + Iif( FWModeAccess( "C1H" , 3 ) == "C" , "'" + xFilial( "C1H" ) + "'" , "C20.C20_FILIAL" ) + " AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = " + Iif( FWModeAccess( "C01" , 3 ) == "C" , "'" + xFilial( "C01" ) + "'" , "C20.C20_FILIAL" ) + " AND C01.C01_ID    = C20.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = " + Iif( FWModeAccess( "C02" , 3 ) == "C" , "'" + xFilial( "C02" ) + "'" , "C20.C20_FILIAL" ) + " AND C02.C02_ID    = C20.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C0X") + " C0X ON ( C0X.C0X_FILIAL = " + Iif( FWModeAccess( "C0X" , 3 ) == "C" , "'" + xFilial( "C0X" ) + "'" , "C20.C20_FILIAL" ) + " AND C0X.C0X_ID    = C20.C20_INDFRT AND C0X.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C0U") + " C0U ON ( C0U.C0U_FILIAL = " + Iif( FWModeAccess( "C0U" , 3 ) == "C" , "'" + xFilial( "C0U" ) + "'" , "C20.C20_FILIAL" ) + " AND C0U.C0U_ID    = C20.C20_TPDOC AND C0U.D_E_L_E_T_ = '' ) "
	
	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" 		 + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	cWhere += " AND C20.C20_FILIAL IN (" + cFilSelBc + ") "
	
	//Tratamento para que somente sejam geradas notas nos modelos abaixo e nao seja considerada a NF de Servico
	cWhere += " AND C01.C01_CODIGO IN ( '01', '1B', '04', '55', '65' ) AND C0U.C0U_CODIGO <> '06' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     	
    	
	cOrderBy := " C20_INDOPE, C20_DTDOC, C20_CHVNF, C20_NUMDOC, C30_NUMITE, C35_CODTRI "  

//Movimentacao do Bloco C300
ElseIf cAlias == "C300"                          

	cSelect := " C20.C20_CHVNF, C20.C20_SERIE, C20.C20_SUBSER, C20.C20_NUMDOC, C20.C20_NDOCF, C20.C20_DTDOC, C20.C20_VLDOC, C20.C20_FILIAL,  " 
	cSelect += " C30.C30_VLOPER, C30.C30_NUMITE, C30.C30_TOTAL, C30.C30_QUANT, C30.C30_VLRITE, C30.C30_VLDESC,  "                                                                                                                           
	cSelect += " C35.C35_ALIQ, C35.C35_BASEQT, C35.C35_ALIQQT, C35.C35_VLRPAU, C35.C35_CODTRI, C35.C35_BASE, C35.C35_VALOR, C35.C35_CST, C35.C35_VLNT, "
	cSelect += " C01.C01_CODIGO, C1O.C1O_FILIAL, C1O.C1O_CODIGO, C3S2.C3S_CODIGO, C02.C02_CODIGO, C0Y.C0Y_CODIGO, "
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO, C1J.C1J_FILIAL, C1J.C1J_CODIGO, C1H.C1H_CNPJ, C1H.C1H_CPF, C30.C30_ORIGEM "  
			
	cJoin := RetSqlName("C20") + " C20 " 
	cJoin += " LEFT JOIN " + RetSqlName( "C30" ) + " C30 ON ( C30.C30_FILIAL = " + Iif( FWModeAccess( "C30" , 3 ) == "C" , "'" + xFilial( "C30" ) + "'" , "C20.C20_FILIAL" ) + " AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_  = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName( "C1O" ) + " C1O ON ( C1O.C1O_FILIAL = " + Iif( FWModeAccess( "C1O" , 3 ) == "C" , "'" + xFilial( "C1O" ) + "'" , "C20.C20_FILIAL" ) + " AND C1O.C1O_ID = C20.C20_CODCTA AND C1O.D_E_L_E_T_ = '' )  "
	cJoin += " LEFT JOIN " + RetSqlName( "C0Y" ) + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C30.C30_FILIAL" ) + " AND C0Y.C0Y_ID  = C30.C30_CFOP AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "C30.C30_FILIAL" ) + " AND C1L.C1L_ID  = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = " + Iif( FWModeAccess( "C1J" , 3 ) == "C" , "'" + xFilial( "C1J" ) + "'" , "C30.C30_FILIAL" ) + " AND C1J.C1J_ID  = C30.C30_UM AND C1J.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C35" ) + " C35 ON ( C35.C35_FILIAL = " + Iif( FWModeAccess( "C35" , 3 ) == "C" , "'" + xFilial( "C35" ) + "'" , "C20.C20_FILIAL" ) + " AND C35.C35_CHVNF = C20.C20_CHVNF AND C35.C35_NUMITE = C30.C30_NUMITE AND "
	cJoin += " 												 C35.C35_CODTRI IN ( '000002', '000006', '000007' ) AND C35.D_E_L_E_T_ = ' ' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C3S" ) + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C35.C35_FILIAL" ) + " AND C3S2.C3S_ID = C35.C35_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName( "C1H" ) + " C1H ON ( C1H.C1H_FILIAL = " + Iif( FWModeAccess( "C1H" , 3 ) == "C" , "'" + xFilial( "C1H" ) + "'" , "C20.C20_FILIAL" ) + " AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C01" ) + " C01 ON ( C01.C01_FILIAL = " + Iif( FWModeAccess( "C01" , 3 ) == "C" , "'" + xFilial( "C01" ) + "'" , "C20.C20_FILIAL" ) + " AND C01.C01_ID    = C20.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName( "C02" ) + " C02 ON ( C02.C02_FILIAL = " + Iif( FWModeAccess( "C02" , 3 ) == "C" , "'" + xFilial( "C02" ) + "'" , "C20.C20_FILIAL" ) + " AND C02.C02_ID    = C20.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "
	
	cWhere := " C20.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "' AND "
	cWhere += " C20.C20_FILIAL IN (" + cFilSelBc + ") "
	cWhere += " AND C01.C01_CODIGO = '02' "
	cWhere += " AND C20.C20_INDOPE = '1' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     	
    	
	cOrderBy := " C20_INDOPE, C20_DTDOC, C20_SERIE, C20_SUBSER, C1O_CODIGO, C20_CHVNF, C30_NUMITE "	

//Movimentacao de Bloco C400 ( C400 / C405 )
ElseIf cAlias == "C400_1"                          

	cSelect := " C6F.C6F_FILIAL, C6F.C6F_ID, C6F.C6F_CODECF, C0W.C0W_FILIAL, C0W.C0W_CODIGO, C0W.C0W_ECFMOD, C0W.C0W_ECFFAB, C0W.C0W_ECFCX,  " 
	cSelect += " C6G.C6G_DTMOV, C6G.C6G_PCREOP, C6G.C6G_PCREDZ, C6G.C6G_NRCOPF, C6G.C6G_VLGRTF, C6G.C6G_VLBRU "
	 
	cJoin := RetSqlName( "C6F" ) + " C6F "
	cJoin += " JOIN " + RetSqlName( "C6G" ) + " C6G ON ( C6G.C6G_FILIAL = " + Iif( FWModeAccess( "C6G" , 3 ) == "C" , "'" + xFilial( "C6G" ) + "'" , "C6F.C6F_FILIAL" ) + " AND C6F.C6F_ID = C6G.C6G_ID AND C6G.D_E_L_E_T_ = '' )  "
	cJoin += " JOIN " + RetSqlName( "C6I" ) + " C6I ON ( C6I.C6I_FILIAL = " + Iif( FWModeAccess( "C6I" , 3 ) == "C" , "'" + xFilial( "C6I" ) + "'" , "C6G.C6G_FILIAL" ) + " AND C6G.C6G_ID = C6I.C6I_ID AND C6G.C6G_DTMOV = C6I.C6I_DTMOV AND C6I.D_E_L_E_T_ = '' )   "
	cJoin += " LEFT JOIN " + RetSqlName( "C01" ) + " C01 ON ( C01.C01_FILIAL = " + Iif( FWModeAccess( "C01" , 3 ) == "C" , "'" + xFilial( "C01" ) + "'" , "C6I.C6I_FILIAL" ) + " AND C01.C01_ID = C6I.C6I_CMOD AND C01.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C0W" ) + " C0W ON ( C0W.C0W_FILIAL = " + Iif( FWModeAccess( "C0W" , 3 ) == "C" , "'" + xFilial( "C0W" ) + "'" , "C6F.C6F_FILIAL" ) + " AND C0W.C0W_ID = C6F.C6F_CODECF AND C0W.D_E_L_E_T_ = '' ) "	    

	cWhere := " C6G.C6G_DTMOV >= '" + DTOS( dDataIni ) + "' AND C6G.C6G_DTMOV <='" + DTOS( dDataFim ) + "' AND "
	cWhere += " C6F.C6F_FILIAL IN (" + cFilSelBc + ") "
	cWhere += " AND C6F.D_E_L_E_T_ = '' AND C01.C01_CODIGO IN ( '02', '2D', '60' ) "     	
	
	cOrderBy := " C6F_FILIAL, C6F_CODECF, C6G_DTMOV " 

//Movimentacao de Bloco C400 ( C420 / C425 )
ElseIf cAlias == "C400_2"                 

	cSelect := " C6D.C6D_FILIAL, C6D.C6D_CODIGO, C6H.C6H_VLRTOT, C6H.C6H_NRTOT, C6H.C6H_DESST,  " 
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO, C3O.C3O_QTD, C1J.C1J_FILIAL, C1J.C1J_CODIGO, C3O.C3O_VLITEM, C3O.C3O_VLPIS, C3O.C3O_VLCOF "
 
	cJoin := RetSqlName( "C6H" ) + " C6H "
	cJoin += " LEFT JOIN " + RetSqlName( "C3O" ) + " C3O ON ( C3O.C3O_FILIAL = " + Iif( FWModeAccess( "C3O" , 3 ) == "C" , "'" + xFilial( "C3O" ) + "'" , "C6H.C6H_FILIAL" ) + " AND C6H.C6H_ID = C3O.C3O_ID AND C6H.C6H_DTMOV = C3O.C3O_DTMOV AND C6H.C6H_CDTOT = C3O.C3O_CDTOT AND C3O.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName( "C6D" ) + " C6D ON ( C6D.C6D_FILIAL = " + Iif( FWModeAccess( "C6D" , 3 ) == "C" , "'" + xFilial( "C6D" ) + "'" , "C6H.C6H_FILIAL" ) + " AND C6D.C6D_ID = C6H.C6H_CDTOT AND C6D.D_E_L_E_T_ = '' ) "	    
	cJoin += " LEFT JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "C3O.C3O_FILIAL" ) + " AND C1L.C1L_ID  = C3O.C3O_CODITE  AND C1L.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = " + Iif( FWModeAccess( "C1J" , 3 ) == "C" , "'" + xFilial( "C1J" ) + "'" , "C3O.C3O_FILIAL" ) + " AND C1J.C1J_ID  = C3O.C3O_UNID AND C1J.D_E_L_E_T_ = '' ) "	

	cWhere += " C6H.C6H_FILIAL = '" + aParam[1] + "' AND C6H.C6H_ID = '" + aParam[2] + "' AND C6H.C6H_DTMOV = '" + aParam[3] + "' AND "
	cWhere += " C6H.D_E_L_E_T_ = '' "     	
	
	cOrderBy := " C6H_CDTOT, C3O_CODITE "

//Movimentacao de Bloco C400 ( C460 / C470 / C490 )
ElseIf cAlias == "C400_3"                 

	cSelect := " C01.C01_CODIGO, C02.C02_CODIGO, C6I.C6I_NUMDOC, C6I.C6I_DTEMIS, C6I_CMOD, C6I_CODSIT , C6I.C6I_VLDOC, C6I.C6I_CNPJ, C6I.C6I_NOME,  " 
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO, C3S.C3S_CODIGO, C6K.C6K_VLRTRB, C6J.C6J_QTDE, C6J.C6J_QTDCAN, C1J.C1J_FILIAL, C1J.C1J_CODIGO,    "
	cSelect += " C6J.C6J_VLRITE, C14.C14_CODIGO, C0Y.C0Y_CODIGO, C6K.C6K_ALQPRD, C6K.C6K_VLRBC, C3R.C3R_FILIAL, C3R.C3R_CODIGO, C03.C03_CODIGO "   
 
	cJoin := RetSqlName( "C6I" ) + " C6I "
	cJoin += " LEFT JOIN " + RetSqlName( "C6J" ) + " C6J ON ( C6J.C6J_FILIAL = " + Iif( FWModeAccess( "C6J" , 3 ) == "C" , "'" + xFilial( "C6J" ) + "'" , "C6I.C6I_FILIAL" ) + " AND C6I.C6I_ID = C6J.C6J_ID AND C6I.C6I_DTMOV = C6J.C6J_DTMOV AND C6I.C6I_CMOD = C6J.C6J_CMOD AND C6I.C6I_CODSIT = C6J.C6J_CODSIT AND C6I.C6I_NUMDOC = C6J.C6J_NUMDOC AND C6I.C6I_DTEMIS = C6J.C6J_DTEMIS AND C6J.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C6K" ) + " C6K ON ( C6K.C6K_FILIAL = " + Iif( FWModeAccess( "C6K" , 3 ) == "C" , "'" + xFilial( "C6K" ) + "'" , "C6J.C6J_FILIAL" ) + " AND C6J.C6J_ID = C6K.C6K_ID AND C6J.C6J_DTMOV = C6K.C6K_DTMOV AND C6J.C6J_CMOD = C6K.C6K_CMOD AND C6J.C6J_CODSIT = C6K.C6K_CODSIT AND C6J.C6J_NUMDOC = C6K.C6K_NUMDOC AND C6J.C6J_DTEMIS = C6K.C6K_DTEMIS AND C6J.C6J_IT = C6K.C6K_IT AND C6K.D_E_L_E_T_ = '' )	             	
	cJoin += " LEFT JOIN " + RetSqlName( "C01" ) + " C01 ON ( C01.C01_FILIAL = " + Iif( FWModeAccess( "C01" , 3 ) == "C" , "'" + xFilial( "C01" ) + "'" , "C6I.C6I_FILIAL" )   + " AND C01.C01_ID = C6I.C6I_CMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName( "C02" ) + " C02 ON ( C02.C02_FILIAL = " + Iif( FWModeAccess( "C02" , 3 ) == "C" , "'" + xFilial( "C02" ) + "'" , "C6I.C6I_FILIAL" ) + " AND C02.C02_ID = C6I.C6I_CODSIT AND C02.D_E_L_E_T_ = '' ) "	
    cJoin += " LEFT JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "C6J.C6J_FILIAL" ) + " AND C1L.C1L_ID = C6J.C6J_IT  AND C1L.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName( "C3S" ) + " C3S ON ( C3S.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C6K.C6K_FILIAL" ) + " AND C3S.C3S_ID = C6K.C6K_CODTRI AND C3S.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = " + Iif( FWModeAccess( "C1J" , 3 ) == "C" , "'" + xFilial( "C1J" ) + "'" , "C6J.C6J_FILIAL" ) + " AND C1J.C1J_ID = C6J.C6J_UNDITE AND C1J.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName( "C0Y" ) + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C6J.C6J_FILIAL" ) + " AND C0Y.C0Y_ID = C6J.C6J_CFOP AND C0Y.D_E_L_E_T_ = '' ) "			
	cJoin += " LEFT JOIN " + RetSqlName( "C14" ) + " C14 ON ( C14.C14_FILIAL = " + Iif( FWModeAccess( "C14" , 3 ) == "C" , "'" + xFilial( "C14" ) + "'" , "C6K.C6K_FILIAL" ) + " AND C14.C14_ID = C6K.C6K_CST AND C14.D_E_L_E_T_ = '' ) "				
	cJoin += " LEFT JOIN " + RetSqlName( "C3R" ) + " C3R ON ( C3R.C3R_FILIAL = " + Iif( FWModeAccess( "C3R" , 3 ) == "C" , "'" + xFilial( "C3R" ) + "'" , "C6I.C6I_FILIAL" ) + " AND C3R.C3R_ID = C6I.C6I_CODOBS AND C3R.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName( "C03" ) + " C03 ON ( C03.C03_FILIAL = " + Iif( FWModeAccess( "C03" , 3 ) == "C" , "'" + xFilial( "C03" ) + "'" , "C6J.C6J_FILIAL" ) + " AND C03.C03_ID = C6J.C6J_ORIGEM AND C03.D_E_L_E_T_ = '' ) "					
		
	cWhere += " C6I.C6I_FILIAL = '" + aParam[1] + "' AND C6I.C6I_ID = '" + aParam[2] + "' AND C6I.C6I_DTMOV = '" + aParam[3] + "' AND "
	cWhere += " C6I.D_E_L_E_T_ = '' "     	
	
	cOrderBy := " C6I_CMOD, C6I_CODSIT, C6I_NUMDOC, C6I_DTEMIS "

//Movimentacao de Bloco C410 
ElseIf cAlias == "C400_4"   

 	cSelect += "	( SELECT "
 	cSelect += " 		SUM( C7C.C7C_VL ) "
 	cSelect += "	  FROM " + RetSqlName( "C7C" ) + " C7C WHERE C7C.C7C_FILIAL = '" + aParam[1] + "' AND C7C.C7C_ID = '" + aParam[2] + "' AND C7C.C7C_DTMOV = '" + aParam[3] + "' AND C7C.D_E_L_E_T_ = '' " 
 	cSelect += "    ) PIS,
 	cSelect += "	( SELECT "
 	cSelect += " 		SUM( C7D.C7D_VL ) "
 	cSelect += "	  FROM " + RetSqlName( "C7D" ) + " C7D WHERE C7D.C7D_FILIAL = '" + aParam[1] + "' AND C7D.C7D_ID = '" + aParam[2] + "' AND C7D.C7D_DTMOV = '" + aParam[3] + "' AND C7D.D_E_L_E_T_ = '' " 
 	cSelect += "    ) COFINS 	
 	
	cJoin := RetSqlName( "C6F" ) + " C6F "
	
//Movimentacao de Bloco C490 ( Consolidado pelo Cadastro ) 
ElseIf cAlias == "C400_5"   	
	
	cSelect := " C14.C14_CODIGO, C0Y.C0Y_CODIGO, C7G.C7G_ALQICM, C7G.C7G_VLOPR, C7G.C7G_BCICMS, C7G.C7G_VLICMS, C3R.C3R_FILIAL, C3R.C3R_CODIGO " 
 
	cJoin := RetSqlName( "C7G" ) + " C7G "
	cJoin += " LEFT JOIN " + RetSqlName( "C0Y" ) + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C7G.C7G_FILIAL" ) + " AND C0Y.C0Y_ID = C7G.C7G_CFOP AND C0Y.D_E_L_E_T_ = '' ) "			
	cJoin += " LEFT JOIN " + RetSqlName( "C14" ) + " C14 ON ( C14.C14_FILIAL = " + Iif( FWModeAccess( "C14" , 3 ) == "C" , "'" + xFilial( "C14" ) + "'" , "C7G.C7G_FILIAL" ) + " AND C14.C14_ID = C7G.C7G_CSTICM AND C14.D_E_L_E_T_ = '' ) "				
	cJoin += " LEFT JOIN " + RetSqlName( "C3R" ) + " C3R ON ( C3R.C3R_FILIAL = " + Iif( FWModeAccess( "C3R" , 3 ) == "C" , "'" + xFilial( "C3R" ) + "'" , "C7G.C7G_FILIAL" ) + " AND C3R.C3R_ID = C7G.C7G_CODOBS AND C3R.D_E_L_E_T_ = '' ) "					
	
	cWhere += " C7G.C7G_FILIAL = '" + aParam[1] + "' AND C7G.C7G_ID = '" + aParam[2] + "' AND C7G.C7G_DTMOV = '" + aParam[3] + "' AND "
	cWhere += " C7G.D_E_L_E_T_ = '' "     	
	
	cOrderBy := " C14_CODIGO, C0Y_CODIGO, C7G_ALQICM "

//Movimentacao de Bloco C495  
ElseIf cAlias == "C400_6"

	cSelect := " C6G.C6G_FILIAL, C6G.C6G_DTMOV,  C6I.C6I_CMOD, C6I.C6I_CODSIT, C6I.C6I_NUMDOC, C6I.C6I_DTEMIS, C6J.C6J_IT, C3S.C3S_CODIGO, "
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO, C6K.C6K_ALQPRD, C1J.C1J_FILIAL, C1J.C1J_CODIGO, SUM(C6J.C6J_QTDE) C6J_QTDE, SUM(C6J.C6J_QTDCAN) C6J_QTDCAN, "
	cSelect += " SUM( C6J.C6J_VLRITE ) C6J_VLRITE, SUM( C6J.C6J_VLDESC ) C6J_VLDESC,  SUM( C6J.C6J_VLCAN ) C6J_VLCAN, SUM ( C6J.C6J_VLRACR ) C6J_VLRACR, "
	cSelect += " SUM( C6K.C6K_VLRBC ) C6K_VLRBC, SUM( C6K.C6K_VLRTRB ) C6K_VLRTRB, SUM( C6K.C6K_VLISEN) C6K_VLISEN, SUM( C6K.C6K_VLOUT ) C6K_VLOUT	"	

	cJoin := RetSqlName( "C6G" ) + " C6G "
	cJoin += " LEFT JOIN " + RetSqlName( "C6I" ) + " C6I ON ( C6I.C6I_FILIAL = " + Iif( FWModeAccess( "C6I" , 3 ) == "C" , "'" + xFilial( "C6I" ) + "'" , "C6G.C6G_FILIAL" ) + " AND C6G.C6G_ID = C6I.C6I_ID AND C6G.C6G_DTMOV = C6I.C6I_DTMOV AND C6I.D_E_L_E_T_ = '' )   "
	cJoin += " LEFT JOIN " + RetSqlName( "C6J" ) + " C6J ON ( C6J.C6J_FILIAL = " + Iif( FWModeAccess( "C6J" , 3 ) == "C" , "'" + xFilial( "C6J" ) + "'" , "C6I.C6I_FILIAL" ) + " AND C6I.C6I_ID = C6J.C6J_ID AND C6I.C6I_DTMOV = C6J.C6J_DTMOV AND C6I.C6I_CMOD = C6J.C6J_CMOD AND C6I.C6I_CODSIT = C6J.C6J_CODSIT AND C6I.C6I_NUMDOC = C6J.C6J_NUMDOC AND C6I.C6I_DTEMIS = C6J.C6J_DTEMIS AND C6J.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C6K" ) + " C6K ON ( C6K.C6K_FILIAL = " + Iif( FWModeAccess( "C6K" , 3 ) == "C" , "'" + xFilial( "C6K" ) + "'" , "C6J.C6J_FILIAL" ) + " AND C6J.C6J_ID = C6K.C6K_ID AND C6J.C6J_DTMOV = C6K.C6K_DTMOV AND C6J.C6J_CMOD = C6K.C6K_CMOD AND C6J.C6J_CODSIT = C6K.C6K_CODSIT AND C6J.C6J_NUMDOC = C6K.C6K_NUMDOC AND C6J.C6J_DTEMIS = C6K.C6K_DTEMIS AND C6J.C6J_IT = C6K.C6K_IT AND C6K.D_E_L_E_T_ = '' )	     "        	
	cJoin += " LEFT JOIN " + RetSqlName( "C3S" ) + " C3S ON ( C3S.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C6K.C6K_FILIAL" ) + " AND C3S.C3S_ID = C6K.C6K_CODTRI AND C3S.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "C6J.C6J_FILIAL" ) + " AND C1L.C1L_ID = C6J.C6J_IT  AND C1L.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = " + Iif( FWModeAccess( "C1J" , 3 ) == "C" , "'" + xFilial( "C1J" ) + "'" , "C6J.C6J_FILIAL" ) + " AND C1J.C1J_ID  = C6J.C6J_UNDITE AND C1J.D_E_L_E_T_ = '' ) "

	cWhere := " C6G.C6G_DTMOV >= '" + DTOS( dDataIni ) + "' AND C6G.C6G_DTMOV <='" + DTOS( dDataFim ) + "' AND "
	cWhere += " C6G.C6G_FILIAL IN (" + cFilSelBc + ") "
	cWhere += " AND C6G.D_E_L_E_T_ = '' AND C3S.C3S_CODIGO IN ( '02', '04' ) "    
	
	cGroupBy := " C6G.C6G_FILIAL, C6G.C6G_DTMOV,  C6I.C6I_CMOD, C6I.C6I_CODSIT, C6I.C6I_NUMDOC, C6I.C6I_DTEMIS, C6J.C6J_IT, C3S.C3S_CODIGO, "
	cGroupBy += " C1L.C1L_FILIAL, C1L.C1L_CODIGO, C6K.C6K_ALQPRD, C1J.C1J_FILIAL, C1J.C1J_CODIGO "

	cOrderBy := " C1L_FILIAL, C1L_CODIGO, C6K_ALQPRD, C1J_FILIAL, C1J_CODIGO  " 	

//Movimentacao de Bloco C490 ( Consolidado) 				
ElseIf cAlias == "C400_7"   	

	cSelect := " C14.C14_CODIGO, C0Y.C0Y_CODIGO, C7E.C7E_ALIQ, C7E.C7E_VLOPR, C7E.C7E_VLBC, C7E.C7E_VL, C3R.C3R_FILIAL, C3R.C3R_CODIGO " 
 
	cJoin := RetSqlName( "C7E" ) + " C7E "
	cJoin += " LEFT JOIN " + RetSqlName( "C0Y" ) + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C7E.C7E_FILIAL" ) + " AND C0Y.C0Y_ID = C7E.C7E_CFOP 	AND C0Y.D_E_L_E_T_ = '' ) "			
	cJoin += " LEFT JOIN " + RetSqlName( "C14" ) + " C14 ON ( C14.C14_FILIAL = " + Iif( FWModeAccess( "C14" , 3 ) == "C" , "'" + xFilial( "C14" ) + "'" , "C7E.C7E_FILIAL" ) + " AND C14.C14_ID = C7E.C7E_CST 	AND C14.D_E_L_E_T_ = '' ) "				
	cJoin += " LEFT JOIN " + RetSqlName( "C3R" ) + " C3R ON ( C3R.C3R_FILIAL = " + Iif( FWModeAccess( "C3R" , 3 ) == "C" , "'" + xFilial( "C3R" ) + "'" , "C7E.C7E_FILIAL" ) + " AND C3R.C3R_ID = C7E.C7E_CODOBS AND C3R.D_E_L_E_T_ = '' ) "			

	cWhere += " C7E.C7E_FILIAL = '" + aParam[1] + "' AND C7E.C7E_ID = '" + aParam[2] + "' AND C7E.C7E_DTMOV = '" + aParam[3] + "' AND "
	cWhere += " C7E.D_E_L_E_T_ = '' "

	cOrderBy := " C7E.C7E_ID"
	
	cOrderBy := " C14.C14_CODIGO, C0Y.C0Y_CODIGO, C7E.C7E_ALIQ "

//Movimentacao de Bloco C495(Consolidado) 	
ElseIf cAlias == "C400_8"

	cSelect := " C7H.C7H_FILIAL, C7H.C7H_DTMOVI, C1L.C1L_FILIAL, C1L.C1L_CODIGO, C7H.C7H_QTD, C7H.C7H_QTDCAN, C1J.C1J_FILIAL, C1J.C1J_CODIGO, " 
    cSelect += " C7H.C7H_ALIQ, C7H.C7H_VLITEM, C7H.C7H_VLDESC, C7H.C7H_VLCANC, C7H.C7H_VLACMO, C7H.C7H_VBCICM, C7H.C7H_VLICMS, C7H.C7H_VLISEN, "
	cSelect += " C7H.C7H_VLNT, C7H.C7H_VICMST, C7H.C7H_ITEM, C7H.C7H_UNID "

	cJoin := RetSqlName( "C7H" ) + " C7H "
	cJoin += " LEFT JOIN " + RetSqlName( "C1L" ) + " C1L ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "C7H.C7H_FILIAL" ) + " AND C1L.C1L_ID = C7H.C7H_ITEM AND C1L.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName( "C1J" ) + " C1J ON ( C1J.C1J_FILIAL = " + Iif( FWModeAccess( "C1J" , 3 ) == "C" , "'" + xFilial( "C1J" ) + "'" , "C7H.C7H_FILIAL" ) + " AND C1J.C1J_ID = C7H.C7H_UNID AND C1J.D_E_L_E_T_ = '' ) "

	cWhere := " C7H.C7H_DTMOVI >= '" + DTOS( dDataIni ) + "' AND C7H.C7H_DTMOVI <='" + DTOS( dDataFim ) + "' AND "
	cWhere += " C7H.C7H_FILIAL IN (" + cFilSelBc + ") "
	cWhere += " AND C7H.D_E_L_E_T_ = ''

	cOrderBy := " C1L.C1L_FILIAL, C1L.C1L_CODIGO, C7H.C7H_ALIQ, C1J.C1J_FILIAL, C1J.C1J_CODIGO "
	 	
//Movimentacao de Bloco C500	
ElseIf cAlias == "C500"
			
	cSelect := " C20.C20_FILIAL, C20.C20_CHVNF,  C20.C20_INDOPE, C20.C20_INDEMI, C20.C20_SERIE, C20.C20_SUBSER, C20.C20_NUMDOC, C20.C20_DTDOC, C20.C20_DTES, "
	cSelect += " C20.C20_VLDOC,  C20.C20_VLDESC, C20.C20_VLMERC, C20_VLRDA, C3S2.C3S_CODIGO, "
	cSelect += " C30.C30_VLOPER, C30.C30_NUMITE, C30.C30_QUANT, C30.C30_VLRITE, C30.C30_VLDESC, C30.C30_CODITE, C30.C30_TOTAL, "
	cSelect += " C35.C35_ALIQ, C35.C35_BASEQT, C35.C35_ALIQQT, C35.C35_VLRPAU, C35.C35_CODTRI, C35.C35_BASE, C35.C35_VALOR, C35_VLNT, C35_CST,   "
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO, C0Y.C0Y_CODIGO, " 
	cSelect += " C1O.C1O_FILIAL, C1O.C1O_CODIGO, C1H.C1H_FILIAL, C1H.C1H_CODPAR, C01.C01_CODIGO , C02.C02_CODIGO, "
	cSelect += " C1J.C1J_FILIAL, C1J.C1J_CODIGO, "
	cSelect += " C0L.C0L_CODIGO, C0N.C0N_CODIGO, C2E.C2E_TPLIG, C2E.C2E_VLTERC, C2E.C2E_VSERNT, C2E.C2E_VLFORN, C30.C30_ORIGEM, C0O.C0O_CODIGO "
		
	cJoin := RetSqlName("C20") + " C20 " 
	cJoin += " LEFT JOIN " + RetSqlName("C30") + " C30 ON ( C30.C30_FILIAL = " + Iif( FWModeAccess( "C30" , 3 ) == "C" , "'" + xFilial( "C30" ) + "'" , "C20.C20_FILIAL" ) + " AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_  = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL = " + Iif( FWModeAccess( "C1O" , 3 ) == "C" , "'" + xFilial( "C30" ) + "'" , "C30.C30_FILIAL" ) + " AND C1O.C1O_ID = C30.C30_CTACTB AND C1O.D_E_L_E_T_ = '' )  "
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C30.C30_FILIAL" ) + " AND C0Y.C0Y_ID  = C30.C30_CFOP AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "C30.C30_FILIAL" ) + " AND C1L.C1L_ID  = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C1J") + " C1J ON ( C1J.C1J_FILIAL = " + Iif( FWModeAccess( "C1J" , 3 ) == "C" , "'" + xFilial( "C1J" ) + "'" , "C30.C30_FILIAL" ) + " AND C1J.C1J_ID  = C30.C30_UM AND C1J.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C35") + " C35 ON ( C35.C35_FILIAL = " + Iif( FWModeAccess( "C35" , 3 ) == "C" , "'" + xFilial( "C35" ) + "'" , "C20.C20_FILIAL" ) + " AND C35.C35_CHVNF = C20.C20_CHVNF AND C35.C35_NUMITE = C30.C30_NUMITE AND "
	cJoin += " 												 C35.C35_CODTRI IN ( '000002','000004','000006','000007') AND C35.D_E_L_E_T_ = ' ' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C35.C35_FILIAL" ) + " AND C3S2.C3S_ID = C35.C35_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName("C1H") + " C1H ON ( C1H.C1H_FILIAL = " + Iif( FWModeAccess( "C1H" , 3 ) == "C" , "'" + xFilial( "C1H" ) + "'" , "C20.C20_FILIAL" ) + " AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = " + Iif( FWModeAccess( "C01" , 3 ) == "C" , "'" + xFilial( "C01" ) + "'" , "C20.C20_FILIAL" ) + " AND C01.C01_ID    = C20.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = " + Iif( FWModeAccess( "C02" , 3 ) == "C" , "'" + xFilial( "C02" ) + "'" , "C20.C20_FILIAL" ) + " AND C02.C02_ID    = C20.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C2E") + " C2E ON ( C2E.C2E_FILIAL = " + Iif( FWModeAccess( "C2E" , 3 ) == "C" , "'" + xFilial( "C2E" ) + "'" , "C20.C20_FILIAL" ) +	" AND C2E.C2E_CHVNF = C20.C20_CHVNF AND C2E.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0L") + " C0L ON ( C0L.C0L_FILIAL = " + Iif( FWModeAccess( "C0L" , 3 ) == "C" , "'" + xFilial( "C0L" ) + "'" , "C2E.C2E_FILIAL" ) +	" AND C0L.C0L_ID    = C2E.C2E_CODCON AND C0L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0N") + " C0N ON ( C0N.C0N_FILIAL = " + Iif( FWModeAccess( "C0N" , 3 ) == "C" , "'" + xFilial( "C0N" ) + "'" , "C2E.C2E_FILIAL" ) +	" AND C0N.C0N_ID    = C2E.C2E_GRPTEN AND C0N.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C0O") + " C0O ON ( C0O.C0O_FILIAL = " + Iif( FWModeAccess( "C0O" , 3 ) == "C" , "'" + xFilial( "C0O" ) + "'" , "C2E.C2E_FILIAL" ) + " AND C0O.C0O_ID = C2E.C2E_CODCON AND C0O.D_E_L_E_T_ = '' ) " 
	
	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	cWhere += " AND C20.C20_FILIAL IN (" + cFilSelBc + ") "
	cWhere += " AND C01.C01_CODIGO IN ( '06', '28', '29' )
	cWhere += " AND C20.D_E_L_E_T_ = '' "     	
    	
	cOrderBy := " C20_INDOPE, C20_INDEMI, C1H_CODPAR,  C20_SERIE, C20_SUBSER, C20_NUMDOC, C20_DTDOC, C30_NUMITE "
	
//Movimentacao de Bloco C600
ElseIf cAlias == "C600"
			
	cSelect := " C20.C20_FILIAL, C20.C20_CHVNF,  C20.C20_INDOPE, C20.C20_INDEMI, C20.C20_SERIE, C20.C20_SUBSER, C20.C20_NUMDOC, C20.C20_DTDOC, C20.C20_DTES, "
	cSelect += " C20.C20_VLDOC,  C20.C20_VLDESC, C20.C20_VLMERC, C20_VLRDA, C3S2.C3S_CODIGO, "
	cSelect += " C30.C30_VLOPER, C30.C30_NUMITE, C30.C30_QUANT, C30.C30_VLRITE, C30.C30_VLDESC, C30.C30_CODITE, C30.C30_TOTAL, "
	cSelect += " C35.C35_ALIQ, C35.C35_BASEQT, C35.C35_ALIQQT, C35.C35_VLRPAU, C35.C35_CODTRI, C35.C35_BASE, C35.C35_VALOR, C35_VLNT, C35_CST,   "
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO, C0Y.C0Y_CODIGO, " 
	cSelect += " C1O.C1O_FILIAL, C1O.C1O_CODIGO, C1H.C1H_FILIAL, C1H.C1H_CODPAR , C01.C01_CODIGO , C02.C02_CODIGO, C07.C07_CODIGO, "
	cSelect += " C1J.C1J_FILIAL, C1J.C1J_CODIGO, "
	cSelect += " C0L.C0L_CODIGO, C0N.C0N_CODIGO, C2E.C2E_TPLIG, C2E.C2E_VLTERC, C2E.C2E_VSERNT, C2E.C2E_VLFORN, C2E.C2E_CONS, C30.C30_ORIGEM, C09.C09_CODIGO "
		
	cJoin := RetSqlName("C20") + " C20 " 
	cJoin += " LEFT JOIN " + RetSqlName("C30") + " C30 ON ( C30.C30_FILIAL = " + Iif( FWModeAccess( "C30" , 3 ) == "C" , "'" + xFilial( "C30" ) + "'" , "C20.C20_FILIAL" ) + " AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_  = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL = " + Iif( FWModeAccess( "C1O" , 3 ) == "C" , "'" + xFilial( "C30" ) + "'" , "C30.C30_FILIAL" ) + " AND C1O.C1O_ID = C30.C30_CTACTB AND C1O.D_E_L_E_T_ = '' )  "
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C30.C30_FILIAL" ) + " AND C0Y.C0Y_ID  = C30.C30_CFOP AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "C30.C30_FILIAL" ) + " AND C1L.C1L_ID  = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C1J") + " C1J ON ( C1J.C1J_FILIAL = " + Iif( FWModeAccess( "C1J" , 3 ) == "C" , "'" + xFilial( "C1J" ) + "'" , "C30.C30_FILIAL" ) + " AND C1J.C1J_ID  = C30.C30_UM AND C1J.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C35") + " C35 ON ( C35.C35_FILIAL = " + Iif( FWModeAccess( "C35" , 3 ) == "C" , "'" + xFilial( "C35" ) + "'" , "C20.C20_FILIAL" ) + " AND C35.C35_CHVNF = C20.C20_CHVNF AND C35.C35_NUMITE = C30.C30_NUMITE AND "
	cJoin += " 												 C35.C35_CODTRI IN ( '000002', '000004', '000006', '000007' ) AND C35.D_E_L_E_T_ = ' ' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C35.C35_FILIAL" ) + " AND C3S2.C3S_ID = C35.C35_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName("C1H") + " C1H ON ( C1H.C1H_FILIAL = " + Iif( FWModeAccess( "C1H" , 3 ) == "C" , "'" + xFilial( "C1H" ) + "'" , "C20.C20_FILIAL" ) + " AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C09") + " C09 ON ( C09.C09_FILIAL = " + Iif( FWModeAccess( "C09" , 3 ) == "C" , "'" + xFilial( "C09" ) + "'" , "C1H.C1H_FILIAL" ) + " AND C09.C09_ID    = C1H.C1H_UF AND C09.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C07") + " C07 ON ( C07.C07_FILIAL = " + Iif( FWModeAccess( "C07" , 3 ) == "C" , "'" + xFilial( "C07" ) + "'" , "C1H.C1H_FILIAL" ) + " AND C07.C07_UF    = C1H.C1H_UF AND C07.C07_ID = C1H.C1H_CODMUN AND C07.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = " + Iif( FWModeAccess( "C01" , 3 ) == "C" , "'" + xFilial( "C01" ) + "'" , "C20.C20_FILIAL" ) + " AND C01.C01_ID    = C20.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = " + Iif( FWModeAccess( "C02" , 3 ) == "C" , "'" + xFilial( "C02" ) + "'" , "C20.C20_FILIAL" ) + " AND C02.C02_ID    = C20.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C2E") + " C2E ON ( C2E.C2E_FILIAL = " + Iif( FWModeAccess( "C2E" , 3 ) == "C" , "'" + xFilial( "C2E" ) + "'" , "C20.C20_FILIAL" ) +	" AND C2E.C2E_CHVNF = C20.C20_CHVNF AND C2E.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0L") + " C0L ON ( C0L.C0L_FILIAL = " + Iif( FWModeAccess( "C0L" , 3 ) == "C" , "'" + xFilial( "C0L" ) + "'" , "C2E.C2E_FILIAL" ) +	" AND C0L.C0L_ID    = C2E.C2E_CODCON AND C0L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0N") + " C0N ON ( C0N.C0N_FILIAL = " + Iif( FWModeAccess( "C0N" , 3 ) == "C" , "'" + xFilial( "C0N" ) + "'" , "C2E.C2E_FILIAL" ) +	" AND C0N.C0N_ID    = C2E.C2E_GRPTEN AND C0N.D_E_L_E_T_ = '' ) "	
		
	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" 		 + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) AND "
	cWhere += " C20.C20_FILIAL IN (" + cFilSelBc + ") "
	cWhere += " AND C01.C01_CODIGO IN ( '06', '28', '29' ) "
	cWhere += " AND C20.C20_INDOPE = '1' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     	
    	
	cOrderBy := " C01_CODIGO, C07_CODIGO, C20_SERIE, C20_SUBSER, C0L_CODIGO, C20_DTDOC, C20_FILIAL, C20_CHVNF, C30_NUMITE "
	
//Movimentacao de Bloco C700
ElseIf cAlias == "C700"	  
    
	cSelect := " C20.C20_FILIAL, C20.C20_CHVNF,  C20.C20_INDOPE, C20.C20_INDEMI, C20.C20_SERIE, C20.C20_SUBSER, C20.C20_NUMDOC, C20.C20_DTDOC, C20.C20_DTES, C20.C20_MESTRE, C20.C20_CHVCOD, " "
	cSelect += " C20.C20_VLDOC,  C20.C20_VLDESC, C20.C20_VLMERC, C20_VLRDA, C3S2.C3S_CODIGO, "
	cSelect += " C30.C30_NUMITE, C30.C30_QUANT, C30.C30_VLRITE, C30.C30_VLDESC, C30.C30_CODITE, C30.C30_TOTAL, "
	cSelect += " C35.C35_ALIQ, C35.C35_BASEQT, C35.C35_ALIQQT, C35.C35_VLRPAU, C35.C35_CODTRI, C35.C35_BASE, C35.C35_VALOR, C35_VLNT, C35_CST,   "
	cSelect += " C1L.C1L_FILIAL, C1L.C1L_CODIGO, C0Y.C0Y_CODIGO, " 
	cSelect += " C1O.C1O_FILIAL, C1O.C1O_CODIGO, C1H.C1H_FILIAL, C1H.C1H_CODPAR, C01.C01_CODIGO , C02.C02_CODIGO, C07.C07_CODIGO, "
	cSelect += " C1J.C1J_FILIAL, C1J.C1J_CODIGO, "
	cSelect += " C0L.C0L_CODIGO, C0N.C0N_CODIGO, C2E.C2E_TPLIG, C2E.C2E_VLTERC, C2E.C2E_VSERNT, C2E.C2E_VLFORN, C2E.C2E_CONS, C09.C09_UF, C30.C30_ORIGEM "
		
	cJoin := RetSqlName("C20") + " C20 " 
	cJoin += " LEFT JOIN " + RetSqlName("C30") + " C30 ON ( C30.C30_FILIAL = " + Iif( FWModeAccess( "C30" , 3 ) == "C" , "'" + xFilial( "C30" ) + "'" , "C20.C20_FILIAL" ) + " AND C30.C30_CHVNF = C20.C20_CHVNF AND C30.D_E_L_E_T_  = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1O") + " C1O ON ( C1O.C1O_FILIAL = " + Iif( FWModeAccess( "C1O" , 3 ) == "C" , "'" + xFilial( "C30" ) + "'" , "C30.C30_FILIAL" ) + " AND C1O.C1O_ID = C30.C30_CTACTB AND C1O.D_E_L_E_T_ = '' )  "
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C30.C30_FILIAL" ) + " AND C0Y.C0Y_ID  = C30.C30_CFOP AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C1L") + " C1L ON ( C1L.C1L_FILIAL = " + Iif( FWModeAccess( "C1L" , 3 ) == "C" , "'" + xFilial( "C1L" ) + "'" , "C30.C30_FILIAL" ) + " AND C1L.C1L_ID  = C30.C30_CODITE  AND C1L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C1J") + " C1J ON ( C1J.C1J_FILIAL = " + Iif( FWModeAccess( "C1J" , 3 ) == "C" , "'" + xFilial( "C1J" ) + "'" , "C30.C30_FILIAL" ) + " AND C1J.C1J_ID  = C30.C30_UM AND C1J.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C35") + " C35 ON ( C35.C35_FILIAL = " + Iif( FWModeAccess( "C35" , 3 ) == "C" , "'" + xFilial( "C35" ) + "'" , "C20.C20_FILIAL" ) + " AND C35.C35_CHVNF = C20.C20_CHVNF AND C35.C35_NUMITE = C30.C30_NUMITE AND "
	cJoin += " 												 C35.C35_CODTRI IN ( '000002', '000004', '000006', '000007' )AND C35.D_E_L_E_T_ = ' ' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C3S") + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C35.C35_FILIAL" ) + " AND C3S2.C3S_ID = C35.C35_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "					
	cJoin += " LEFT JOIN " + RetSqlName("C1H") + " C1H ON ( C1H.C1H_FILIAL = " + Iif( FWModeAccess( "C1H" , 3 ) == "C" , "'" + xFilial( "C1H" ) + "'" , "C20.C20_FILIAL" ) + " AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C09") + " C09 ON ( C09.C09_FILIAL = " + Iif( FWModeAccess( "C09" , 3 ) == "C" , "'" + xFilial( "C09" ) + "'" , "C1H.C1H_FILIAL" ) + " AND C09.C09_ID    = C1H.C1H_UF AND C09.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C07") + " C07 ON ( C07.C07_FILIAL = " + Iif( FWModeAccess( "C07" , 3 ) == "C" , "'" + xFilial( "C07" ) + "'" , "C1H.C1H_FILIAL" ) + " AND C07.C07_UF    = C1H.C1H_UF AND C07.C07_ID = C1H.C1H_CODMUN AND C07.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = " + Iif( FWModeAccess( "C01" , 3 ) == "C" , "'" + xFilial( "C01" ) + "'" , "C20.C20_FILIAL" ) + " AND C01.C01_ID    = C20.C20_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C02") + " C02 ON ( C02.C02_FILIAL = " + Iif( FWModeAccess( "C02" , 3 ) == "C" , "'" + xFilial( "C02" ) + "'" , "C20.C20_FILIAL" ) + " AND C02.C02_ID    = C20.C20_CODSIT AND C02.D_E_L_E_T_ = '' ) "
	cJoin += " LEFT JOIN " + RetSqlName("C2E") + " C2E ON ( C2E.C2E_FILIAL = " + Iif( FWModeAccess( "C2E" , 3 ) == "C" , "'" + xFilial( "C2E" ) + "'" , "C20.C20_FILIAL" ) +	" AND C2E.C2E_CHVNF = C20.C20_CHVNF AND C2E.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0L") + " C0L ON ( C0L.C0L_FILIAL = " + Iif( FWModeAccess( "C0L" , 3 ) == "C" , "'" + xFilial( "C0L" ) + "'" , "C2E.C2E_FILIAL" ) +	" AND C0L.C0L_ID    = C2E.C2E_CODCON AND C0L.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C0N") + " C0N ON ( C0N.C0N_FILIAL = " + Iif( FWModeAccess( "C0N" , 3 ) == "C" , "'" + xFilial( "C0N" ) + "'" , "C2E.C2E_FILIAL" ) +	" AND C0N.C0N_ID    = C2E.C2E_GRPTEN AND C0N.D_E_L_E_T_ = '' ) "	
		
	cWhere := " ((C20.C20_INDOPE = '0' AND C20.C20_DTES >= '" + DTOS(dDataIni) + "' AND C20.C20_DTES <='"  + DTOS(dDataFim) + "') OR "
	cWhere += " (C20.C20_INDOPE = '1' AND C20.C20_DTDOC >= '" 		 + DTOS(dDataIni) + "' AND C20.C20_DTDOC <='" + DTOS(dDataFim) + "')) "
	cWhere += " AND C20.C20_FILIAL IN (" + cFilSelBc + ") "
	cWhere += " AND C01.C01_CODIGO IN ( '06', '28' ) "
	cWhere += " AND C20.C20_INDOPE = '1' "
	cWhere += " AND C20.D_E_L_E_T_ = '' "     	
    	
	cOrderBy := " C01_CODIGO, C20_SERIE, C20_MESTRE, C20_CHVCOD, C20_FILIAL, C20_CHVNF, C30_NUMITE  "
	
//Movimentacao de Bloco C700 (Consolidado) 	
ElseIf cAlias == "C700_1"

    cSelect := " C7M.C7M_FILIAL, C7M.C7M_ID, C7M.C7M_CODMOD, C7M.C7M_NSER, C7M.C7M_NORDIN, C7M.C7M_NORDFI, C7M.C7M_DTDOCI, C7M.C7M_DTDOCF, C7M.C7M_NODCFI, C7M.C7M_CHVDIG, "
	cSelect += " C14.C14_CODIGO, C7N.C7N_CFOP, C7N.C7N_ALQICM, C7N.C7N_VLOPR, C7N.C7N_VLBCIC, C7N.C7N_VLICMS, C7N.C7N_VBCSTI,  C7N.C7N_VLSTIC, C7N.C7N_VLREBC, C7N.C7N_CODOBS, "
	cSelect += " C7O.C7O_UF, C7O.C7O_CFOP, C7O.C7O_CSTICM, C7O.C7O_ALQICM, C7O.C7O_VLBCIC, C7O.C7O_VLSTIC, "
	cSelect += " C0Y.C0Y_CODIGO, C01.C01_CODIGO, C09.C09_UF, C3R.C3R_FILIAL, C3R.C3R_CODIGO"
	

	cJoin := RetSqlName("C7M") + " C7M "
	cJoin += " LEFT JOIN " + RetSqlName("C7N") + " C7N ON ( C7N.C7N_FILIAL = " + Iif( FWModeAccess( "C7N" , 3 ) == "C" , "'" + xFilial( "C7N" ) + "'" , "C7M.C7M_FILIAL" ) + " AND C7N.C7N_ID  = C7M.C7M_ID AND C7N.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C7O") + " C7O ON ( C7O.C7O_FILIAL = " + Iif( FWModeAccess( "C7O" , 3 ) == "C" , "'" + xFilial( "C7O" ) + "'" , "C7M.C7M_FILIAL" ) + " AND C7O.C7O_ID  = C7N.C7N_ID AND C7O.C7O_ID = C7N.C7N_ID AND C7O.C7O_ID = C7M.C7M_ID AND C7O.C7O_CSTICM = C7N.C7N_CFOP AND C7O.C7O_CFOP = C7N.C7N_CFOP AND C7O.C7O_ALQICM = C7N.C7N_ALQICM AND C7O.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C0Y") + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C7M.C7M_FILIAL" ) + " AND C0Y.C0Y_ID  = C7N.C7N_CFOP AND C0Y.D_E_L_E_T_ = '' ) "		
	cJoin += " LEFT JOIN " + RetSqlName("C01") + " C01 ON ( C01.C01_FILIAL = " + Iif( FWModeAccess( "C01" , 3 ) == "C" , "'" + xFilial( "C01" ) + "'" , "C7M.C7M_FILIAL" ) + " AND C01.C01_ID  = C7M.C7M_CODMOD AND C01.D_E_L_E_T_ = '' ) "	
	cJoin += " LEFT JOIN " + RetSqlName("C09") + " C09 ON ( C09.C09_FILIAL = " + Iif( FWModeAccess( "C09" , 3 ) == "C" , "'" + xFilial( "C09" ) + "'" , "C7O.C7O_FILIAL" ) + " AND C09.C09_ID    = C7O.C7O_UF AND C09.D_E_L_E_T_ = '' ) "    
	cJoin += " LEFT JOIN " + RetSqlName("C14") + " C14 ON ( C14.C14_FILIAL = " + Iif( FWModeAccess( "C14" , 3 ) == "C" , "'" + xFilial( "C14" ) + "'" , "C7N.C7N_FILIAL" ) + " AND C14.C14_ID    = C7N.C7N_CSTICM AND C14.D_E_L_E_T_ = '' ) "    
	cJoin += " LEFT JOIN " + RetSqlName("C3R") + " C3R ON ( C3R.C3R_FILIAL = " + Iif( FWModeAccess( "C3R" , 3 ) == "C" , "'" + xFilial( "C3R" ) + "'" , "C7N.C7N_FILIAL" ) + " AND C3R.C3R_ID    = C7N.C7N_CODOBS AND C3R.D_E_L_E_T_ = '' ) "    

	cWhere := " C7M.C7M_DTMOV >= '" + DTOS(dDataIni) + "' AND C7M.C7M_DTMOV <='" + DTOS(dDataFim) + "' AND "
	cWhere += " C7M.C7M_FILIAL IN (" + cFilSelBc + ") "
	cWhere += " AND C01.C01_CODIGO IN ( '06', '28' ) "
	cWhere += " AND C7M.D_E_L_E_T_ = '' "
	
	cOrderBy := " C01.C01_CODIGO, C7M.C7M_NSER, C7M.C7M_NORDIN, C7M.C7M_FILIAL, C7M.C7M_CHVDIG "
	
//Movimentacao de Bloco C800		
ElseIf cAlias == "C800_1"     


	cSelect := "	C5S.C5S_FILIAL, C5T.C5T_ID, C0W.C0W_ECFFAB,	C02.C02_CODIGO, C5R.C5R_CODSIT, C5R.C5R_NUMCFE, C5R.C5R_DTDOC, SUM( C5R.C5R_VLCFE ) C5R_VLCFE, C5R.C5R_CNPJ, "
	cSelect += "	C5R.C5R_CPF, C5R.C5R_CHVCFE, SUM( C5R.C5R_VLDESC ) C5R_VLDESC, SUM( C5R.C5R_VLMERC ) C5R_VLMERC, "
	cSelect += "	SUM( C5R.C5R_VLOUTD ) C5R_VLOUTD , C0Y.C0Y_CODIGO, C5T.C5T_CODTRI,C5T.C5T_ALIQ, SUM( C5S.C5S_VLOPR ) C5S_VLOPR, C5S.C5S_CODIGO, C3R.C3R_FILIAL, C3R.C3R_CODIGO, "


	cSelect += "		(	SELECT                                                                                "
	cSelect += "				C03.C03_CODIGO                                                                     "
	cSelect += "				FROM                                                                               "
	cSelect += 						RetSqlName( "C5S" ) + " C5S2 " 
	
	cSelect += "				LEFT JOIN " + RetSqlName( "C5T" ) + " C5T2 ON ( C5T2.C5T_FILIAL = " + Iif( FWModeAccess( "C5T" , 3 ) == "C" , "'" + xFilial( "C5T" ) + "'" , "C5S2.C5S_FILIAL" ) + " AND C5T2.C5T_ID = C5S2.C5S_ID AND "
	cSelect += "																C5T2.C5T_DTDOC = C5S2.C5S_DTDOC AND "
	cSelect += "										   						C5T2.C5T_CODSIT = C5S2.C5S_CODSIT AND C5T2.C5T_NUMCFE = C5S2.C5S_NUMCFE AND "
	cSelect += "										   						C5T2.C5T_CODIGO = C5S2.C5S_CODIGO AND C5T2.D_E_L_E_T_ = '' )  				"					   
	
	cSelect += "			LEFT JOIN " + RetSqlName( "C03" ) + " C03  ON ( C03.C03_FILIAL = " + Iif( FWModeAccess( "C03" , 3 ) == "C" , "'" + xFilial( "C03" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C03.C03_ID = C5T2.C5T_ORIGEM AND "
	cSelect += "									   						C03.D_E_L_E_T_ = '' ) "
	
	cSelect += "			LEFT JOIN " + RetSqlName( "C3S" ) + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C3S2.C3S_ID = C5T2.C5T_CODTRI AND "
	cSelect += "									   						 C3S2.D_E_L_E_T_ = '' ) "

	cSelect += "			WHERE			                                                         "
	cSelect += "				C5S2.C5S_FILIAL = C5S.C5S_FILIAL AND C5S2.C5S_ID = C5S.C5S_ID AND C5S2.C5S_DTDOC = C5S.C5S_DTDOC AND "
	cSelect += "				C5S2.C5S_CODSIT = C5S.C5S_CODSIT AND C5S2.C5S_NUMCFE = C5S.C5S_NUMCFE AND C5T2.C5T_CODIGO = C5T.C5T_CODIGO AND "
	cSelect += "				C5T2.C5T_CFOP = C5T.C5T_CFOP AND C5T2.C5T_ORIGEM = C5T.C5T_ORIGEM AND C3S2.C3S_CODIGO = '02' AND                "
	cSelect += "				C5T2.C5T_CODTRI = C5T.C5T_CODTRI AND C5S2.C5S_CODIGO = C5S.C5S_CODIGO AND C5S2.C5S_CFOP = C5S.C5S_CFOP AND C5S2.C5S_ORIGEM = C5S.C5S_ORIGEM AND C5T2.C5T_CST = C5T.C5T_CST AND C5S2.D_E_L_E_T_ = ''                  "
	cSelect += "		) ORIGEM,	      
	cSelect += "		(	SELECT                                                                                "
	cSelect += "				C14.C14_CODIGO                                                                     "
	cSelect += "				FROM                                                                                "
	cSelect += 						RetSqlName( "C5S" ) + " C5S2 " 
	
	cSelect += "				LEFT JOIN " + RetSqlName( "C5T" ) + " C5T2 ON ( C5T2.C5T_FILIAL = " + Iif( FWModeAccess( "C5T" , 3 ) == "C" , "'" + xFilial( "C5T" ) + "'" , "C5S2.C5S_FILIAL" ) + " AND C5T2.C5T_ID = C5S2.C5S_ID AND "
	cSelect += "																C5T2.C5T_DTDOC = C5S2.C5S_DTDOC AND "
	cSelect += "										   						C5T2.C5T_CODSIT = C5S2.C5S_CODSIT AND C5T2.C5T_NUMCFE = C5S2.C5S_NUMCFE AND "
	cSelect += "										   						C5T2.C5T_CODIGO = C5S2.C5S_CODIGO AND C5T2.D_E_L_E_T_ = '' )  				"					   
	
	cSelect += "			LEFT JOIN " + RetSqlName( "C14" ) + " C14  ON ( C14.C14_FILIAL = " + Iif( FWModeAccess( "C14" , 3 ) == "C" , "'" + xFilial( "C14" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C14.C14_ID = C5T2.C5T_CST AND "
	cSelect += "									   						C14.D_E_L_E_T_ = '' ) "
	
	cSelect += "			LEFT JOIN " + RetSqlName( "C3S" ) + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C3S2.C3S_ID = C5T2.C5T_CODTRI AND "
	cSelect += "									   						 C3S2.D_E_L_E_T_ = '' ) "

	cSelect += "			WHERE			                                                         "
	cSelect += "				C5S2.C5S_FILIAL = C5S.C5S_FILIAL AND C5S2.C5S_ID = C5S.C5S_ID AND C5S2.C5S_DTDOC = C5S.C5S_DTDOC AND "
	cSelect += "				C5S2.C5S_CODSIT = C5S.C5S_CODSIT AND C5S2.C5S_NUMCFE = C5S.C5S_NUMCFE AND C5T2.C5T_CODIGO = C5T.C5T_CODIGO AND "
	cSelect += "				C5T2.C5T_CFOP = C5T.C5T_CFOP AND C5T2.C5T_ORIGEM = C5T.C5T_ORIGEM AND C3S2.C3S_CODIGO = '02' AND                "
	cSelect += "				C5T2.C5T_CODTRI = C5T.C5T_CODTRI AND C5S2.C5S_CODIGO = C5S.C5S_CODIGO  AND C5S2.C5S_CFOP = C5S.C5S_CFOP AND C5S2.C5S_ORIGEM = C5S.C5S_ORIGEM AND C5T2.C5T_CST = C5T.C5T_CST AND C5S2.D_E_L_E_T_ = ''                  "
	cSelect += "		) CSTICMS,	                                                                                                             "
		                                                                                                                                          
	cSelect += "		(	SELECT                                                                                                               "
	cSelect += "			SUM( C5T2.C5T_VALOR )                                                                                                "
	cSelect += "		FROM                                                                                                                     "
	cSelect += 				RetSqlName( "C5S" ) + " C5S2 "
	cSelect += "		LEFT JOIN " + RetSqlName( "C5T" ) + " C5T2 ON ( C5T2.C5T_FILIAL = " + Iif( FWModeAccess( "C5T" , 3 ) == "C" , "'" + xFilial( "C5T" ) + "'" , "C5S2.C5S_FILIAL" ) + " AND C5T2.C5T_ID = C5S2.C5S_ID AND "
	cSelect += "														 C5T2.C5T_DTDOC = C5S2.C5S_DTDOC AND "
	cSelect += "								   						 C5T2.C5T_CODSIT = C5S2.C5S_CODSIT AND C5T2.C5T_NUMCFE = C5S2.C5S_NUMCFE AND "
	cSelect += "								   						 C5T2.C5T_CODIGO = C5S2.C5S_CODIGO AND C5T2.D_E_L_E_T_ = '' )  "									   
	
	cSelect += "		LEFT JOIN " + RetSqlName( "C3S" ) + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C3S2.C3S_ID = C5T2.C5T_CODTRI AND "
	cSelect += "								   						 C3S2.D_E_L_E_T_ = '' ) "
	
	cSelect += "		WHERE			                                                         "
	cSelect += "			C5S2.C5S_FILIAL = C5S.C5S_FILIAL AND C5S2.C5S_ID = C5S.C5S_ID AND C5S2.C5S_DTDOC = C5S.C5S_DTDOC AND "
	cSelect += "			C5S2.C5S_CODSIT = C5S.C5S_CODSIT AND C5S2.C5S_NUMCFE = C5S.C5S_NUMCFE AND C5T2.C5T_CODIGO = C5T.C5T_CODIGO AND "
	cSelect += "			C5T2.C5T_CFOP = C5T.C5T_CFOP AND C5T2.C5T_ORIGEM = C5T.C5T_ORIGEM AND C3S2.C3S_CODIGO = '06' AND                "
	cSelect += "			C5T2.C5T_CODTRI = C5T.C5T_CODTRI AND C5S2.C5S_CODIGO = C5S.C5S_CODIGO AND C5S2.C5S_CFOP = C5S.C5S_CFOP AND C5S2.C5S_ORIGEM = C5S.C5S_ORIGEM AND C5T2.C5T_CST = C5T.C5T_CST AND C5S2.D_E_L_E_T_ = ''                  "
	cSelect += "		) VLPIS,	                                                                                                       "
	
	cSelect += "		(	SELECT                                                                                                          "
	cSelect += "				SUM( C5T2.C5T_VALOR )                                                                                       "
	cSelect += "			FROM                                                                                                            "
	cSelect += 					RetSqlName( "C5S" ) + " C5S2 "

	cSelect += "			LEFT JOIN " + RetSqlName( "C5T" ) + " C5T2 ON ( C5T2.C5T_FILIAL = " + Iif( FWModeAccess( "C5T" , 3 ) == "C" , "'" + xFilial( "C5T" ) + "'" , "C5S2.C5S_FILIAL" ) + " AND C5T2.C5T_ID = C5S2.C5S_ID AND "
	cSelect += "															 C5T2.C5T_DTDOC = C5S2.C5S_DTDOC AND "
	cSelect += "									   						 C5T2.C5T_CODSIT = C5S2.C5S_CODSIT AND C5T2.C5T_NUMCFE = C5S2.C5S_NUMCFE AND "
	cSelect += "									   						 C5T2.C5T_CODIGO = C5S2.C5S_CODIGO AND C5T2.D_E_L_E_T_ = '' )  				"				   

	cSelect += "			LEFT JOIN " + RetSqlName( "C3S" ) + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C3S2.C3S_ID = C5T2.C5T_CODTRI AND "
	cSelect += "			 					   						     C3S2.D_E_L_E_T_ = '' ) "
	
	cSelect += "			WHERE			
	cSelect += "				C5S2.C5S_FILIAL = C5S.C5S_FILIAL AND C5S2.C5S_ID = C5S.C5S_ID AND C5S2.C5S_DTDOC = C5S.C5S_DTDOC AND "
	cSelect += "				C5S2.C5S_CODSIT = C5S.C5S_CODSIT AND C5S2.C5S_NUMCFE = C5S.C5S_NUMCFE AND C5T2.C5T_CODIGO = C5T.C5T_CODIGO AND "
	cSelect += "				C5T2.C5T_CFOP = C5T.C5T_CFOP AND C5T2.C5T_ORIGEM = C5T.C5T_ORIGEM AND C3S2.C3S_CODIGO = '07'	AND          "
	cSelect += "				C5T2.C5T_CODTRI = C5T.C5T_CODTRI AND C5S2.C5S_CODIGO = C5S.C5S_CODIGO AND C5S2.C5S_CFOP = C5S.C5S_CFOP AND C5S2.C5S_ORIGEM = C5S.C5S_ORIGEM AND C5T2.C5T_CST = C5T.C5T_CST AND C5S2.D_E_L_E_T_ = ''               "
	cSelect += "		) VLCOF,	"
		
	cSelect += "		(	SELECT   "
	cSelect += "				SUM( C5T2.C5T_VALOR ) "
	cSelect += "			FROM                      "
	cSelect += 					RetSqlName( "C5S" ) + " C5S2 "
	cSelect += "				LEFT JOIN " + RetSqlName( "C5T" ) + " C5T2 ON ( C5T2.C5T_FILIAL = " + Iif( FWModeAccess( "C5T" , 3 ) == "C" , "'" + xFilial( "C5T" ) + "'" , "C5S2.C5S_FILIAL" ) + " AND C5T2.C5T_ID = C5S2.C5S_ID AND "
	cSelect += "																 C5T2.C5T_DTDOC = C5S2.C5S_DTDOC AND "
	cSelect += "									   	   						 C5T2.C5T_CODSIT = C5S2.C5S_CODSIT AND C5T2.C5T_NUMCFE = C5S2.C5S_NUMCFE AND " 
	cSelect += "									       						 C5T2.C5T_CODIGO = C5S2.C5S_CODIGO AND C5T2.D_E_L_E_T_ = '' )  			"						   
	
	cSelect += "			LEFT JOIN " + RetSqlName( "C3S" ) + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C3S2.C3S_ID = C5T2.C5T_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "

	cSelect += "			WHERE			"
	cSelect += "				C5S2.C5S_FILIAL = C5S.C5S_FILIAL AND C5S2.C5S_ID = C5S.C5S_ID AND C5S2.C5S_DTDOC = C5S.C5S_DTDOC AND "
	cSelect += "				C5S2.C5S_CODSIT = C5S.C5S_CODSIT AND C5S2.C5S_NUMCFE = C5S.C5S_NUMCFE AND C5T2.C5T_CODIGO = C5T.C5T_CODIGO AND "
	cSelect += "				C5T2.C5T_CFOP = C5T.C5T_CFOP AND C5T2.C5T_ORIGEM = C5T.C5T_ORIGEM AND C3S2.C3S_CODIGO = '02' AND           "
	cSelect += "				C5T2.C5T_CODTRI = C5T.C5T_CODTRI AND C5S2.C5S_CODIGO = C5S.C5S_CODIGO AND C5S2.C5S_CFOP = C5S.C5S_CFOP AND C5S2.C5S_ORIGEM = C5S.C5S_ORIGEM AND C5T2.C5T_CST = C5T.C5T_CST AND C5S2.D_E_L_E_T_ = ''             "
	cSelect += "		) VLICMS,	

	cSelect += "		(	SELECT   "
	cSelect += "				SUM( C5T2.C5T_BASE ) "
	cSelect += "			FROM                      "
	cSelect += 					RetSqlName( "C5S" ) + " C5S2 "
	cSelect += "				LEFT JOIN " + RetSqlName( "C5T" ) + " C5T2 ON ( C5T2.C5T_FILIAL = " + Iif( FWModeAccess( "C5T" , 3 ) == "C" , "'" + xFilial( "C5T" ) + "'" , "C5S2.C5S_FILIAL" ) + " AND C5T2.C5T_ID = C5S2.C5S_ID AND "
	cSelect += "																 C5T2.C5T_DTDOC = C5S2.C5S_DTDOC AND "
	cSelect += "									   	   						 C5T2.C5T_CODSIT = C5S2.C5S_CODSIT AND C5T2.C5T_NUMCFE = C5S2.C5S_NUMCFE AND " 
	cSelect += "									       						 C5T2.C5T_CODIGO = C5S2.C5S_CODIGO AND C5T2.D_E_L_E_T_ = '' )  			"						   
	
	cSelect += "			LEFT JOIN " + RetSqlName( "C3S" ) + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C3S2.C3S_ID = C5T2.C5T_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "

	cSelect += "			WHERE			"
	cSelect += "				C5S2.C5S_FILIAL = C5S.C5S_FILIAL AND C5S2.C5S_ID = C5S.C5S_ID AND C5S2.C5S_DTDOC = C5S.C5S_DTDOC AND "
	cSelect += "				C5S2.C5S_CODSIT = C5S.C5S_CODSIT AND C5S2.C5S_NUMCFE = C5S.C5S_NUMCFE AND C5T2.C5T_CODIGO = C5T.C5T_CODIGO AND "
	cSelect += "				C5T2.C5T_CFOP = C5T.C5T_CFOP AND C5T2.C5T_ORIGEM = C5T.C5T_ORIGEM AND C3S2.C3S_CODIGO = '02' AND           "
	cSelect += "				C5T2.C5T_CODTRI = C5T.C5T_CODTRI AND C5S2.C5S_CODIGO = C5S.C5S_CODIGO AND C5S2.C5S_CFOP = C5S.C5S_CFOP AND C5S2.C5S_ORIGEM = C5S.C5S_ORIGEM AND C5T2.C5T_CST = C5T.C5T_CST AND C5S2.D_E_L_E_T_ = ''             "
	cSelect += "		) BCICMS,			
	
	cSelect += "		(	SELECT "
	cSelect += "				SUM( C5T2.C5T_VALOR ) "
	cSelect += "			FROM                      "
	cSelect += 					RetSqlName( "C5S" ) + " C5S2 "

	cSelect += "			LEFT JOIN " + RetSqlName( "C5T" ) + " C5T2 ON ( C5T2.C5T_FILIAL = " + Iif( FWModeAccess( "C5T" , 3 ) == "C" , "'" + xFilial( "C5T" ) + "'" , "C5S2.C5S_FILIAL" ) + " AND C5T2.C5T_ID = C5S2.C5S_ID AND "
	cSelect += "															 C5T2.C5T_DTDOC = C5S2.C5S_DTDOC AND "
	cSelect += "									   						 C5T2.C5T_CODSIT = C5S2.C5S_CODSIT AND C5T2.C5T_NUMCFE = C5S2.C5S_NUMCFE AND "
	cSelect += "									   						 C5T2.C5T_CODIGO = C5S2.C5S_CODIGO AND C5T2.D_E_L_E_T_ = '' )  				 "					   

	cSelect += "			LEFT JOIN " + RetSqlName( "C3S" ) + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C3S2.C3S_ID = C5T2.C5T_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "
   
	cSelect += "			WHERE	 "		
	cSelect += "				C5S2.C5S_FILIAL = C5S.C5S_FILIAL AND C5S2.C5S_ID = C5S.C5S_ID AND C5S2.C5S_DTDOC = C5S.C5S_DTDOC AND "
	cSelect += "				C5S2.C5S_CODSIT = C5S.C5S_CODSIT AND C5S2.C5S_NUMCFE = C5S.C5S_NUMCFE AND C5T2.C5T_CODIGO = C5T.C5T_CODIGO AND "
	cSelect += "				C5T2.C5T_CFOP = C5T.C5T_CFOP AND C5T2.C5T_ORIGEM = C5T.C5T_ORIGEM AND                                        "
	cSelect += "				C3S2.C3S_CODIGO = '08'	AND C5T2.C5T_CODTRI = C5T.C5T_CODTRI AND C5S2.C5S_CODIGO = C5S.C5S_CODIGO AND C5S2.C5S_CFOP = C5S.C5S_CFOP AND C5S2.C5S_ORIGEM = C5S.C5S_ORIGEM AND C5T2.C5T_CST = C5T.C5T_CST AND C5S2.D_E_L_E_T_ = '' "
	cSelect += "			) VLPISST,	"
		
	cSelect += "		(	SELECT       "
	cSelect += "				SUM( C5T2.C5T_VALOR ) "
	cSelect += "				FROM                  "
	cSelect += 						RetSqlName( "C5S" ) + " C5S2 "

	cSelect += "			LEFT JOIN " + RetSqlName( "C5T" ) + " C5T2 ON ( C5T2.C5T_FILIAL = " + Iif( FWModeAccess( "C5T" , 3 ) == "C" , "'" + xFilial( "C5T" ) + "'" , "C5S2.C5S_FILIAL" ) + " AND C5T2.C5T_ID = C5S2.C5S_ID AND "
	cSelect += "															 C5T2.C5T_DTDOC = C5S2.C5S_DTDOC AND "
	cSelect += "									   						 C5T2.C5T_CODSIT = C5S2.C5S_CODSIT AND C5T2.C5T_NUMCFE = C5S2.C5S_NUMCFE AND "
	cSelect += "									   						 C5T2.C5T_CODIGO = C5S2.C5S_CODIGO AND C5T2.D_E_L_E_T_ = '' )  "
	cSelect += "										   

	cSelect += "			LEFT JOIN " + RetSqlName( "C3S" ) + " C3S2 ON ( C3S2.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C3S2.C3S_ID = C5T2.C5T_CODTRI AND C3S2.D_E_L_E_T_ = '' ) "
   
	cSelect += "			WHERE			"
	cSelect += "				C5S2.C5S_FILIAL = C5S.C5S_FILIAL AND C5S2.C5S_ID = C5S.C5S_ID AND C5S2.C5S_DTDOC = C5S.C5S_DTDOC AND C5S2.C5S_CODSIT = C5S.C5S_CODSIT AND "
	cSelect += "				C5S2.C5S_NUMCFE = C5S.C5S_NUMCFE AND C5T2.C5T_CODIGO = C5T.C5T_CODIGO AND C5T2.C5T_CFOP = C5T.C5T_CFOP AND C5T2.C5T_ORIGEM = C5T.C5T_ORIGEM AND "
	cSelect += "				C3S2.C3S_CODIGO = '09'	AND C5T2.C5T_CODTRI = C5T.C5T_CODTRI AND C5S2.C5S_CODIGO = C5S.C5S_CODIGO AND C5S2.C5S_CFOP = C5S.C5S_CFOP AND C5S2.C5S_ORIGEM = C5S.C5S_ORIGEM AND C5T2.C5T_CST = C5T.C5T_CST AND C5S2.D_E_L_E_T_ = '' "
	cSelect += "		) VLCOFST			"	
			
	
	cJoin := RetSqlName( "C5Q" ) + " C5Q "

	cJoin += " LEFT JOIN " + RetSqlName( "C5R" ) + " C5R ON ( C5R.C5R_FILIAL = " + Iif( FWModeAccess( "C5R" , 3 ) == "C" , "'" + xFilial( "C5R" ) + "'" , "C5Q.C5Q_FILIAL" ) + " AND C5R.C5R_ID = C5Q.C5Q_ID AND C5R.D_E_L_E_T_  = '' ) 	
	cJoin += " LEFT JOIN " + RetSqlName( "C5S" ) + " C5S ON ( C5S.C5S_FILIAL = " + Iif( FWModeAccess( "C5S" , 3 ) == "C" , "'" + xFilial( "C5S" ) + "'" , "C5R.C5R_FILIAL" ) + " AND C5S.C5S_ID = C5R.C5R_ID AND C5S.C5S_DTDOC = C5R.C5R_DTDOC AND "
	cJoin += " 							  					   C5S.C5S_CODSIT = C5R.C5R_CODSIT AND C5S.C5S_NUMCFE = C5R.C5R_NUMCFE AND "
	cJoin += " 							  					   C5S.D_E_L_E_T_ = '' )                                                 "
								  
	cJoin += " LEFT JOIN " + RetSqlName( "C5T" ) + " C5T ON ( C5T.C5T_FILIAL = " + Iif( FWModeAccess( "C5T" , 3 ) == "C" , "'" + xFilial( "C5T" ) + "'" , "C5S.C5S_FILIAL" ) + " AND C5T.C5T_ID = C5S.C5S_ID AND C5T.C5T_DTDOC = C5S.C5S_DTDOC AND "
	cJoin += "												   C5T.C5T_CODSIT = C5S.C5S_CODSIT AND C5T.C5T_NUMCFE = C5S.C5S_NUMCFE AND "
	cJoin += "												   C5T.C5T_CODIGO = C5S.C5S_CODIGO AND C5T.D_E_L_E_T_ = '' )               "

	cJoin += " LEFT JOIN " + RetSqlName( "C02" ) + " C02 ON ( C02.C02_FILIAL = " + Iif( FWModeAccess( "C02" , 3 ) == "C" , "'" + xFilial( "C02" ) + "'" , "C5R.C5R_FILIAL" ) + " AND C02.C02_ID = C5R.C5R_CODSIT AND C02.D_E_L_E_T_ = '' )   "
	cJoin += " LEFT JOIN " + RetSqlName( "C0Y" ) + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C5S.C5S_FILIAL" ) + " AND C0Y.C0Y_ID = C5S.C5S_CFOP AND C0Y.D_E_L_E_T_ = '' )     "                 	
	cJoin += " LEFT JOIN " + RetSqlName( "C0W" ) + " C0W ON ( C0W.C0W_FILIAL = " + Iif( FWModeAccess( "C0W" , 3 ) == "C" , "'" + xFilial( "C0W" ) + "'" , "C5Q.C5Q_FILIAL" ) + " AND C0W.C0W_ID = C5Q.C5Q_MODSAT AND C0W.D_E_L_E_T_ = '' ) 	
	cJoin += " LEFT JOIN " + RetSqlName( "C3R" ) + " C3R ON ( C3R.C3R_FILIAL = " + Iif( FWModeAccess( "C3R" , 3 ) == "C" , "'" + xFilial( "C3R" ) + "'" , "C5S.C5S_FILIAL" ) + " AND C3R.C3R_ID = C5S.C5S_CODOBS AND C3R.D_E_L_E_T_ = '' ) "						

	cWhere := " C5R.C5R_DTDOC >= '" + DTOS( dDataIni ) + "' AND C5R.C5R_DTDOC <='" + DTOS( dDataFim ) + "' AND "
	cWhere += " C5Q.C5Q_FILIAL IN (" + cFilSelBc + ") AND "	
	cWhere += " C5Q.D_E_L_E_T_  = ''   "  
		        
	cGroupBy :=	" C0W.C0W_ECFFAB, C02.C02_CODIGO, C5R.C5R_CODSIT, C5R.C5R_NUMCFE, C5R.C5R_DTDOC, C5R.C5R_CNPJ, C5R.C5R_CPF, C5R.C5R_CHVCFE,    "
	cGroupBy +=	" C5S.C5S_FILIAL, C5S.C5S_ID, C5S.C5S_DTDOC, C5S.C5S_CODSIT, C5S.C5S_CODIGO, C5S.C5S_NUMCFE,   "
	cGroupBy +=	" C5T.C5T_ID, C5T.C5T_CODTRI, C5T.C5T_DTDOC, C5T.C5T_CODSIT, C5T.C5T_NUMCFE, C5T.C5T_CODIGO, C5T.C5T_CFOP, C5T.C5T_ORIGEM, "
	cGroupBy +=	" C5T.C5T_CODTRI, C5T.C5T_ALIQ, C0Y.C0Y_CODIGO, C3R.C3R_FILIAL, C3R.C3R_CODIGO, C5S.C5S_CFOP,C5S.C5S_ORIGEM,C5T.C5T_CST "
	
	cOrderBy := " C5T_ID, C5T_CODTRI, C02_CODIGO, C5R_NUMCFE, C5R_DTDOC, C5R_CNPJ, C5R_CPF, C5R_CHVCFE, CSTICMS, C0Y_CODIGO, C5T_ALIQ, C3R_FILIAL, C3R_CODIGO "
	
ElseIf cAlias == "C800_2"

	cSelect := "	C0W.C0W_ECFMOD, C0W.C0W_ECFFAB, C5R.C5R_DTDOC, C14.C14_CODIGO, C0Y.C0Y_CODIGO, C5T.C5T_ALIQ, C3S.C3S_CODIGO, C3R.C3R_FILIAL, C3R.C3R_CODIGO, C5T_NUMCFE, "
	cSelect += "	SUM( C5S.C5S_VLOPR ) C5S_VLOPR, SUM( C5T.C5T_BASE ) C5T_BASE, SUM( C5T.C5T_VALOR) C5T_VALOR, C03.C03_CODIGO  

	cJoin  := 	RetSqlName( "C5Q" ) + " C5Q "
	cJoin  += "	LEFT JOIN " + RetSqlName( "C5R" ) + " C5R ON ( C5R.C5R_FILIAL = " + Iif( FWModeAccess( "C5R" , 3 ) == "C" , "'" + xFilial( "C5R" ) + "'" , "C5Q.C5Q_FILIAL" ) + " AND C5R.C5R_ID = C5Q.C5Q_ID AND C5R.D_E_L_E_T_  = '' ) 	"

	cJoin  += " LEFT JOIN " + RetSqlName( "C5S" ) + " C5S ON ( C5S.C5S_FILIAL = " + Iif( FWModeAccess( "C5S" , 3 ) == "C" , "'" + xFilial( "C5S" ) + "'" , "C5R.C5R_FILIAL" ) + " AND C5S.C5S_ID = C5R.C5R_ID AND C5S.C5S_DTDOC = C5R.C5R_DTDOC AND "
	cJoin  += "					  								C5S.C5S_CODSIT = C5R.C5R_CODSIT AND C5S.C5S_NUMCFE = C5R.C5R_NUMCFE AND "
	cJoin  += "							 					    C5S.D_E_L_E_T_ = '' )               "
								  
	cJoin  += " LEFT JOIN " + RetSqlName( "C5T" ) + " C5T ON ( C5T.C5T_FILIAL = " + Iif( FWModeAccess( "C5T" , 3 ) == "C" , "'" + xFilial( "C5T" ) + "'" , "C5S.C5S_FILIAL" ) + " AND C5T.C5T_ID = C5S.C5S_ID AND C5T.C5T_DTDOC = C5S.C5S_DTDOC AND "
	cJoin  += "													C5T.C5T_CODSIT = C5S.C5S_CODSIT AND C5T.C5T_NUMCFE = C5S.C5S_NUMCFE AND "
	cJoin  += "													C5T.C5T_CODIGO = C5S.C5S_CODIGO AND C5T.D_E_L_E_T_ = '' ) " 
	
	cJoin  += " LEFT JOIN " + RetSqlName( "C3S" ) + " C3S ON ( C3S.C3S_FILIAL = " + Iif( FWModeAccess( "C3S" , 3 ) == "C" , "'" + xFilial( "C3S" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C3S.C3S_ID = C5T.C5T_CODTRI AND  C3S.C3S_CODIGO = '02' AND C3S.D_E_L_E_T_ = '' ) 						  "

	cJoin  += " LEFT JOIN " + RetSqlName( "C0W" ) + " C0W ON ( C0W.C0W_FILIAL = " + Iif( FWModeAccess( "C0W" , 3 ) == "C" , "'" + xFilial( "C0W" ) + "'" , "C5Q.C5Q_FILIAL" ) + " AND C0W.C0W_ID = C5Q.C5Q_MODSAT AND C0W.D_E_L_E_T_ = '' )      "

	cJoin  += " LEFT JOIN " + RetSqlName( "C14" ) + " C14 ON ( C14.C14_FILIAL = " + Iif( FWModeAccess( "C14" , 3 ) == "C" , "'" + xFilial( "C14" ) + "'" , "C5T.C5T_FILIAL" ) + " AND C14.C14_ID = C5T.C5T_CST AND C14.D_E_L_E_T_ = '' )    "

	cJoin  += " LEFT JOIN " + RetSqlName( "C03" ) + " C03 ON ( C03.C03_FILIAL = " + Iif( FWModeAccess( "C03" , 3 ) == "C" , "'" + xFilial( "C03" ) + "'" , "C5S.C5S_FILIAL" ) + " AND C03.C03_ID = C5S.C5S_ORIGEM AND C03.D_E_L_E_T_ = '' )    "

	cJoin  += " LEFT JOIN " + RetSqlName( "C0Y" ) + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C5S.C5S_FILIAL" ) + " AND C0Y.C0Y_ID = C5S.C5S_CFOP AND C0Y.D_E_L_E_T_ = '' )    "                   

	cJoin  += " LEFT JOIN " + RetSqlName( "C3R" ) + " C3R ON ( C3R.C3R_FILIAL = " + Iif( FWModeAccess( "C3R" , 3 ) == "C" , "'" + xFilial( "C3R" ) + "'" , "C5S.C5S_FILIAL" ) + " AND C3R.C3R_ID = C5S.C5S_CODOBS AND C3R.D_E_L_E_T_ = '' )  "
	
	cWhere := " C5R.C5R_DTDOC >= '" + DTOS( dDataIni ) + "' AND C5R.C5R_DTDOC <='" + DTOS( dDataFim ) + "' AND "
	cWhere += " C5Q.C5Q_FILIAL IN (" + cFilSelBc + ") AND "	
	cWhere += " C5Q.D_E_L_E_T_  = ''   "
	
	cGroupBy := " C0W.C0W_ECFMOD, C0W.C0W_ECFFAB, C5R.C5R_DTDOC, C14.C14_CODIGO, C0Y.C0Y_CODIGO, C5T.C5T_ALIQ, C3S.C3S_CODIGO, C3R.C3R_FILIAL, C3R.C3R_CODIGO, C5T_NUMCFE, C03.C03_CODIGO	"
	
	cOrderBy := " C0W_ECFMOD, C0W_ECFFAB, C5R_DTDOC, C14_CODIGO, C0Y_CODIGO, C5T_ALIQ, C3R_FILIAL, C3R_CODIGO "
	
ElseIf cAlias == "C800_3"

	cSelect := " C01.C01_CODIGO, C7P.C7P_NRSAT, C7P.C7P_DTDOC, C7P.C7P_DOCINI, C7P.C7P_DOCFIM,  "
	cSelect += " C7T.C7T_ALQICM, C7T.C7T_VLOPR, C7T.C7T_VLBCIC, C7T.C7T_VLICMS, C3R.C3R_CODIGO CODOBS, C0Y.C0Y_CODIGO CFOP, C14.C14_CODIGO CSTICMS, C03.C03_CODIGO  "

	cJoin  := 	RetSqlName( "C7P" ) + " C7P "
	cJoin  += " LEFT JOIN " + RetSqlName( "C7T" ) + " C7T ON ( C7T.C7T_FILIAL = " + Iif( FWModeAccess( "C7T" , 3 ) == "C" , "'" + xFilial( "C7T" ) + "'" , "C7P.C7P_FILIAL" ) + " AND C7T.C7T_ID = C7P.C7P_ID AND C7T.D_E_L_E_T_ = '' ) 						  "
	cJoin  += " LEFT JOIN " + RetSqlName( "C14" ) + " C14 ON ( C14.C14_FILIAL = " + Iif( FWModeAccess( "C14" , 3 ) == "C" , "'" + xFilial( "C14" ) + "'" , "C7T.C7T_FILIAL" ) + " AND C14.C14_ID = C7T.C7T_CSTICM AND C14.D_E_L_E_T_ = '' )    "
	cJoin  += " LEFT JOIN " + RetSqlName( "C0Y" ) + " C0Y ON ( C0Y.C0Y_FILIAL = " + Iif( FWModeAccess( "C0Y" , 3 ) == "C" , "'" + xFilial( "C0Y" ) + "'" , "C7T.C7T_FILIAL" ) + " AND C0Y.C0Y_ID = C7T.C7T_CFOP AND C0Y.D_E_L_E_T_ = '' )    "                   	
	cJoin  += " LEFT JOIN " + RetSqlName( "C03" ) + " C03 ON ( C03.C03_FILIAL = " + Iif( FWModeAccess( "C03" , 3 ) == "C" , "'" + xFilial( "C03" ) + "'" , "C7T.C7T_FILIAL" ) + " AND C03.C03_ID = C7T.C7T_ORIMER AND C03.D_E_L_E_T_ = '' )    "                   	
	cJoin  += " LEFT JOIN " + RetSqlName( "C01" ) + " C01 ON ( C01.C01_FILIAL = " + Iif( FWModeAccess( "C01" , 3 ) == "C" , "'" + xFilial( "C01" ) + "'" , "C7P.C7P_FILIAL" ) + " AND C01.C01_ID = C7P.C7P_CODMOD AND C01.D_E_L_E_T_ = '' )    "                   	
	cJoin  += " LEFT JOIN " + RetSqlName( "C3R" ) + " C3R ON ( C3R.C3R_FILIAL = " + Iif( FWModeAccess( "C3R" , 3 ) == "C" , "'" + xFilial( "C3R" ) + "'" , "C7T.C7T_FILIAL" ) + " AND C3R.C3R_ID = C7T.C7T_CODOBS AND C3R.D_E_L_E_T_ = '' )    "                   	
	
	cWhere := " C7P.C7P_DTDOC >= '" + DTOS( dDataIni ) + "' AND C7P.C7P_DTDOC <='" + DTOS( dDataFim ) + "' AND "
	cWhere += " C7P.C7P_FILIAL IN (" + cFilSelBc + ") AND "	
	cWhere += " C7P.D_E_L_E_T_  = ''   "
                                                                                
	cGroupBy := " C01.C01_CODIGO, C7P.C7P_NRSAT, C7P.C7P_DTDOC, C7P.C7P_DOCINI, C7P.C7P_DOCFIM, " 
	cGroupBy += " C7T.C7T_ALQICM, C7T.C7T_VLOPR, C7T.C7T_VLBCIC, C7T.C7T_VLICMS, C3R.C3R_CODIGO, C0Y.C0Y_CODIGO, C14.C14_CODIGO, C03.C03_CODIGO  "

	cOrderBy := " C01.C01_CODIGO, C7P.C7P_NRSAT, C7P.C7P_DTDOC, C14.C14_CODIGO, C0Y.C0Y_CODIGO, C7T.C7T_ALQICM "
EndIf

//Execucao da Query
cSelect  := "%" + cSelect  + "%" 
cWhere   := "%" + cWhere   + "%"
cWhere02 := "%" + cWhere02 + "%"
cWhere03 := "%" + cWhere03 + "%"
cWhere04 := "%" + cWhere04 + "%"
cWhere05 := "%" + cWhere05 + "%"
cWhere06 := "%" + cWhere06 + "%"
cJoin    := "%" + cJoin    + "%"
cUnion   := "%" + cUnion   + "%"
cUnion02 := "%" + cUnion02 + "%"
cUnion03 := "%" + cUnion03 + "%"
cUnion04 := "%" + cUnion04 + "%"
cUnion05 := "%" + cUnion05 + "%"
cOrderBy := "%" + cOrderBy + "%" 
cGroupBy := "%" + cGroupBy + "%"

If cUnion == "%%"
	If cWhere == "%%"  
		BeginSql Alias cAliasQry                						
		    SELECT 
			    %Exp:cSelect%	
		    FROM  
			    %Exp:cJoin%
		EndSql                                                     			    
	ElseIf cGroupBy == "%%"	
		BeginSql Alias cAliasQry                
		    SELECT							
			    %Exp:cSelect%
		    FROM 
		        %Exp:cJoin%
			WHERE
				%Exp:cWhere%    
			ORDER BY
				%Exp:cOrderBy%		
		EndSql             
	Else
		BeginSql Alias cAliasQry                
		    SELECT							
			    %Exp:cSelect%
		    FROM 
		        %Exp:cJoin%
			WHERE
				%Exp:cWhere% 
			GROUP BY
				%Exp:cGroupBy%   
			ORDER BY
				%Exp:cOrderBy%		
		EndSql             	                                        
	EndIf
Else 
	If cUnion02 == "%%"      
	   	BeginSql Alias cAliasQry                
		    SELECT							
			    %Exp:cSelect%
		    FROM              	
		        %Exp:cJoin%
			WHERE
				%EXP:cWhere% 
			UNION
			SELECT
				%Exp:cSelect%	 
			FROM
				%Exp:cUnion%
			WHERE
				%EXP:cWhere02%    
			ORDER BY
				%Exp:cOrderBy%	
		EndSql
	Else    
		
		If cUnion03 == "%%"
			BeginSql Alias cAliasQry     
			    SELECT							
				    %Exp:cSelect%
			    FROM              	
			        %Exp:cJoin%
				WHERE
					%EXP:cWhere% 
				UNION
				SELECT
					%Exp:cSelect%	 
				FROM
					%Exp:cUnion%
				WHERE
					%EXP:cWhere02%  		           
				UNION
			    SELECT							
				    %Exp:cSelect%
			    FROM              	
			        %Exp:cUnion02%
				WHERE
					%EXP:cWhere03% 				
				ORDER BY
					%Exp:cOrderBy%					
			EndSql                                                  
		Else
			If cUnion04 == "%%"
				BeginSql Alias cAliasQry     
				    SELECT							
					    %Exp:cSelect%
				    FROM              	
				        %Exp:cJoin%
					WHERE
						%EXP:cWhere% 
					UNION
					SELECT
						%Exp:cSelect%	 
					FROM
						%Exp:cUnion%
					WHERE
						%EXP:cWhere02%  		           
					UNION
				    SELECT							
					    %Exp:cSelect%
				    FROM              	
				        %Exp:cUnion02%
					WHERE
						%EXP:cWhere03% 				
					UNION
				    SELECT							
					    %Exp:cSelect%
				    FROM              	
				        %Exp:cUnion03%
					WHERE
						%EXP:cWhere04% 							
					ORDER BY
						%Exp:cOrderBy%					
				EndSql                                                  		
			Else
				If cUnion05 == "%%"
					BeginSql Alias cAliasQry     
					    SELECT							
						    %Exp:cSelect%
					    FROM              	
					        %Exp:cJoin%
						WHERE
							%EXP:cWhere% 
						UNION
						SELECT
							%Exp:cSelect%	 
						FROM
							%Exp:cUnion%
						WHERE
							%EXP:cWhere02%  		           
						UNION
					    SELECT							
						    %Exp:cSelect%
					    FROM              	
					        %Exp:cUnion02%
						WHERE
							%EXP:cWhere03% 				
						UNION
					    SELECT							
						    %Exp:cSelect%
					    FROM              	
					        %Exp:cUnion03%
						WHERE
							%EXP:cWhere04% 							
						UNION
					    SELECT							
						    %Exp:cSelect%
					    FROM              	
					        %Exp:cUnion04%
						WHERE
							%EXP:cWhere05% 								
						ORDER BY
							%Exp:cOrderBy%					
					EndSql                                                  					
				Else
					BeginSql Alias cAliasQry     
					    SELECT							
						    %Exp:cSelect%
					    FROM              	
					        %Exp:cJoin%
						WHERE
							%EXP:cWhere% 
						UNION
						SELECT
							%Exp:cSelect%	 
						FROM
							%Exp:cUnion%
						WHERE
							%EXP:cWhere02%  		           
						UNION
					    SELECT							
						    %Exp:cSelect%
					    FROM              	
					        %Exp:cUnion02%
						WHERE
							%EXP:cWhere03% 				
						UNION
					    SELECT							
						    %Exp:cSelect%
					    FROM              	
					        %Exp:cUnion03%
						WHERE
							%EXP:cWhere04% 							
						UNION
					    SELECT							
						    %Exp:cSelect%
					    FROM              	
					        %Exp:cUnion04%
						WHERE
							%EXP:cWhere05% 								
						UNION
					    SELECT							
						    %Exp:cSelect%
					    FROM              	
					        %Exp:cUnion05%
						WHERE
							%EXP:cWhere06% 															
						ORDER BY
							%Exp:cOrderBy%					
					EndSql     				
				EndIf
			EndIf			
		EndIf
	EndIf
EndIf

//Caso seja solicitado apenas o totalizador eu retorno a quantidade 
//de registros encontrados e em seguida fecho o alias utilizado     
DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())    

Return ( nRet )  

//======================================================================================================================================================================
//																		SPED CONTRIBUICOES
//======================================================================================================================================================================

//-------------------------------------------------------------------
/*/{Protheus.doc} BlocoCPC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function BlocoCPC( aWizard, aFilSel, nHdlTxt, lGerBlocI )

Local nFil		  := 0
Local lConsolid	  := AllTrim(SubStr (aWizard[1][7], 1, 1)) == '1'
Local cString 	  := ""
Local cDelimit 	  := "|"
Local aTribIte   := {"",;  // 01 -CST_ICMS 
					  0,;  // 02 - VL_BC_ICMS
					  0,;  // 03 - ALIQ_ICMS
					  0,;  // 04 - VL_ICMS
					  0,;  // 05 - VL_BC_ICMS_ST
					  0,;  // 06 - ALIQ_ST
					  0,;  // 07 - VL_ICMS_ST
					  "",; // 08 - CST_IPI
					  0,;  // 09 - VL_BC_IPI
					  0,;  // 10 - ALIQ_IPI
					  0,;  // 11 - VL_IPI
					  "",; // 12 - CST_PIS
					  0,;  // 13 - VL_BC_PIS
					  0,;  // 14 - ALIQ_PIS
					  0,;  // 15 - QUANT_BC_PIS
					  0,;  // 16 - ALIQ_PIS_QUANT
					  0,;  // 17 - VL_PIS
					  "",; // 18 - CST_COFINS
					  0,;  // 19 - VL_BC_COFINS
					  0,;  // 20 - ALIQ_COFINS
					  0,;  // 21 - QUANT_BC_COFINS
					  0,;  // 22 - ALIQ_COFINS_QUANT
					  0,;  // 23 - VL_COFINS   
					  0,;  // 24 - VL_ISS
					  0,;  // 25 - VL_RET_PIS
					  0,;  // 26 - VL_RET_COF
					  0,;  // 27 - VL_PIS_ST
					  0,;  // 28 - VL_COF_ST  
					  0,;  // 29 - VALOR TOTAL DOS ITEN
				     0,;  // 30 - VALOR DO DESCONTO
				     0,;  // 31 - VALOR DO ITEM DOC. ECF - PIS/PASEP			
					  0}   // 32 - VALOR DO ITEM DOC. ECF - COFINS
					  
Local aTribNF   := {0,0,0,0,0,0}  

Local lGerC001  := .F.   
Local lAbreFil := .F.

Default lGerBlocI := .F.

If !lGerBlocI

	For nFil := 1 To Len( aFilSel )	
		
		DbSelectArea("C14")
		C14->(DbSetOrder(3))
		
		DbSelectArea("C15")
		C15->(DbSetOrder(3))
		
		DbSelectArea("C17")
		C17->(DbSetOrder(3))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Armazena Filial a ser processada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cFilAnt := aFilSel[nFil][1]      
		cFilCNPJ := aFilSel[nFil][2]       
		
		lAbreFil := .F.
	   	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro C100 e Filhos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		RegC100PC( aWizard, aFilSel, nHdlTxt, aTribIte,@lGerC001,@lAbreFil,cFilCNPJ,lConsolid)
		
		If lConsolid	    
			
		 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro C180 e Filhos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		   	RegC180PC( aWizard, aFilSel, nHdlTxt, aTribIte,@lGerC001,@lAbreFil,cFilCNPJ)		
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro C190 e Filhos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			RegC190PC( aWizard, aFilSel, nHdlTxt, aTribIte,@lGerC001,@lAbreFil,cFilCNPJ)		
		                   
			//Independente se a selecao na wizard eh consolidado ou nao deve-se gerar
			//o registro C380 pois não existe bloco para geracao do modelo 02 individualizado
			RegC380PC( aWizard, aFilSel, nHdlTxt , aTribIte,@lGerC001,@lAbreFil,cFilCNPJ)		
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro C490 e Filhos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			RegC490PC( aWizard, aFilSel, nHdlTxt, aTribIte,@lGerC001,@lAbreFil,cFilCNPJ)		
				
			//Independente se a selecao na wizard eh consolidado ou nao deve-se gerar
			//o registro C600 pois não existe bloco para geracao do modelo 06 / Saida - individualizado	
			RegC600PC( aWizard, aFilSel, nHdlTxt, aTribIte,aTribNF,@lGerC001,@lAbreFil,cFilCNPJ)	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro C860 e Filhos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			RegC860PC( aWizard, aFilSel, nHdlTxt, aTribIte,@lGerC001,@lAbreFil,cFilCNPJ)		
		
		Else
			
			//Independente se a selecao na wizard eh consolidado ou nao deve-se gerar
			//o registro C380 pois não existe bloco para geracao do modelo 02 individualizado
			RegC380PC( aWizard, aFilSel, nHdlTxt , aTribIte,@lGerC001,@lAbreFil,cFilCNPJ)
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro C395 e Filhos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			RegC395PC( aWizard, aFilSel, nHdlTxt, aTribIte,@lGerC001,@lAbreFil,cFilCNPJ)		   
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro C400 e Filhos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RegC400PC( aWizard, aFilSel, nHdlTxt, aTribIte,@lGerC001,@lAbreFil,cFilCNPJ)		
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro C500 e Filhos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	  		RegC500PC( aWizard, aFilSel, nHdlTxt, aTribIte,@lGerC001,@lAbreFil,cFilCNPJ)		

						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro C800 e Filhos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			RegC800PC( aWizard, aFilSel, nHdlTxt, aTribIte,@lGerC001,@lAbreFil,cFilCNPJ)		        
	
		EndIf 
		
	Next nFil
EndIf

//Tratamento para quando nao existirem informacoes para o Bloco C
If !lGerC001		

	cString += cDelimit
	cString += "C001" 	+ cDelimit		
	cString += "1" 		+ cDelimit		
	cString += CRLF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("C001",aTotRegC) 
			
	WrtStrTxt( nHdlTxt , @cString ) 
	
EndIf

Return  ( aTotRegC )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC100PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC100PC( aWizard,aFilSel,nHdlTxt,aTribIte,lGerC001,lAbreFil,cFilCNPJ,lConsolid)		

Local cChvNF      := "" 
Local cDtEmiss    := ""
Local cDtEntSai   := "" 

Local nlI		  := 0   
Local nQtde       := 0

Local lNfCanc     := .F.

Local cAliasC100  := GetNextAlias() 

Local cCfop   	  := ""
Local cCodNat 	  := ""
Local cIndApu 	  := ""
Local cLenq   	  := ""
Local cConta  	  := ""
Local cItem		  := ""
Local cString	  := ""
Local cStringNF	  := ""
Local cStringIT   := ""
Local cDelimit    := "|" 
Local cOrigem 	  := ""	
Local cFilCta     := ""
Local nC100 := 0
Local nC170 := 0
Local lNFe		:= .F.
Local aRegC175	:=	{} //necessario utilizacao de array auxiliar pois a quebra eh diferente do registro C170
Local nPosC175	:=	0
Local cNumItem	:=	''

T118Qry(cAliasC100,0,aWizard,"C100",,lConsolid)

While !(cAliasC100)->( Eof() )	

	If !lGerC001
		
		cString += cDelimit
		cString += "C001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C001",aTotRegC)

		WrtStrTxt( nHdlTxt , @cString )
		
		lGerC001 := .T.
		
	EndIf  
	
	If !lAbreFil
	   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf	    
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizo a Chave da NF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChvNF := (cAliasC100)->C20_CHVNF  
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se as Notas sao do Tipo Notas Fiscais Canceladas/   |
	//³Cancelada Extemporaneo/ NFe Denegada Inutilizada Nao Devem   ³
	//|ser gerados Filhos                                           |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    	
    lNfCanc := (cAliasC100)->C02_CODIGO == "02" .Or. (cAliasC100)->C02_CODIGO == "03" .Or. ;
			   (cAliasC100)->C02_CODIGO == "04"
	
	lNfInut	:= (cAliasC100)->C02_CODIGO == "05"
		     			
	//Verifica se é nota fiscal eletrônica
	lNFe := (cAliasC100)->C01_CODIGO == "55"
			   	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Trato Campos de Data para Geracao dos Registros³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cDtEmiss  := Right( (cAliasC100)->C20_DTDOC, 2 ) + SubStr( (cAliasC100)->C20_DTDOC, 5, 2 ) + Left( (cAliasC100)->C20_DTDOC, 4 )
	cDtEntSai := Right( (cAliasC100)->C20_DTES, 2 ) + SubStr( (cAliasC100)->C20_DTES, 5, 2 ) + Left( (cAliasC100)->C20_DTES, 4 )				   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Populo Array com os Dados da NF que sera processada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     
	 cStringNF += cDelimit
	 cStringNF += "C100" + cDelimit
	 cStringNF += AllTrim((cAliasC100)->C20_INDOPE ) + cDelimit
	 cStringNF += AllTrim((cAliasC100)->C20_INDEMI ) + cDelimit
	 cStringNF += Iif( !lNfCanc .And. !lNfInut , AllTrim((cAliasC100)->C1H_CODPAR ) , "" ) + cDelimit
	 cStringNF += AllTrim((cAliasC100)->C01_CODIGO ) + cDelimit
	 cStringNF += AllTrim((cAliasC100)->C02_CODIGO ) + cDelimit
	 cStringNF += AllTrim((cAliasC100)->C20_SERIE  ) + cDelimit
	 cStringNF += AllTrim((cAliasC100)->C20_NUMDOC ) + cDelimit
	 cStringNF += Iif( !lNfInut , AllTrim((cAliasC100)->C20_CHVELE ) , "" ) + cDelimit
	 
	 If !lNfCanc .And. !lNfInut
		 cStringNF += AllTrim(cDtEmiss)  + cDelimit
		 cStringNF += AllTrim(cDtEntSai) + cDelimit
		 cStringNF += Val2Str( (cAliasC100)->C20_VLDOC, 16, 2 ) + cDelimit         //12 - VL_DOC  	
		
		 //Tratamento para geracao do Indicador de pagamento
		 //conforme layout do Sped Contribuicoes		 
		 If DToS( aWizard[01][01] ) >= "20120701"
		 	If AllTrim((cAliasC100)->C20_INDPAG ) $ ( "2|9" )
	 			cStringNF += "2"  + cDelimit
		 	Else
		 		cStringNF += AllTrim((cAliasC100)->C20_INDPAG )   + cDelimit
		 	EndIf	  		 		 
		 Else
		 	If AllTrim((cAliasC100)->C20_INDPAG ) $ ( "2|9" )
	 			cStringNF += "9"  + cDelimit
		 	Else
		 		cStringNF += AllTrim((cAliasC100)->C20_INDPAG )   + cDelimit
		 	EndIf		 
		 EndIf
		 cStringNF += Val2Str( (cAliasC100)->C20_VLDESC, 16, 2 ) + cDelimit
		 cStringNF += Val2Str( (cAliasC100)->C20_VLABNT, 16, 2 ) + cDelimit
		 cStringNF += Val2Str( (cAliasC100)->C20_VLMERC, 16, 2 ) + cDelimit		 		   		 
		 cStringNF += AllTrim((cAliasC100)->C0X_CODIGO )   + cDelimit
		 cStringNF += Val2Str( (cAliasC100)->C20_VLRFRT, 16, 2 ) + cDelimit		 
		 cStringNF += Val2Str( (cAliasC100)->C20_VLRSEG, 16, 2 ) + cDelimit		 
		 cStringNF += Val2Str( (cAliasC100)->C20_VLOUDE, 16, 2 ) + cDelimit		 
		 cStringNF += Val2Str( (cAliasC100)->C20_BICM, 16, 2 ) + cDelimit		 
		 cStringNF += Val2Str( (cAliasC100)->C20_VLICM, 16, 2 ) + cDelimit		 
		 cStringNF += Val2Str( (cAliasC100)->C20_BICMST, 16, 2 ) + cDelimit		 
		 cStringNF += Val2Str( (cAliasC100)->C20_VLICMST, 16, 2 ) + cDelimit		 
	 	 cStringNF += Val2Str( (cAliasC100)->C20_VLIPI, 16, 2 ) + cDelimit		 
	 	 cStringNF += Val2Str( (cAliasC100)->C20_VLPIS, 16, 2 ) + cDelimit		 
		 cStringNF += Val2Str( (cAliasC100)->C20_VLCOF, 16, 2 ) + cDelimit		 
		 cStringNF += Val2Str( (cAliasC100)->C20_PISST, 16, 2 ) + cDelimit		 
		 cStringNF += Val2Str( (cAliasC100)->C20_COFST, 16, 2 ) + cDelimit		 
		 cStringNF += CRLF
	Else
		For nlI := 1 To 20
 				cStringNF += cDelimit
	    Next nlI		 			
		
		cStringNF += CRLF 		
	EndIf        

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("C100",aTotRegC)
	nC100 := nC100 + 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava Registro C100³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		 	
	WrtStrTxt( nHdlTxt , @cStringNF )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realizo a Emissao do Registros Filhos para NFs que nao sejam ³
	//³"Canceladas"                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lNfCanc .And. !lNfInut						
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava Registro C110³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RegC110PC( aWizard, aFilSel, nHdlTxt, cChvNF )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava Registro C111³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
		RegC111PC( aWizard, aFilSel, nHdlTxt, cChvNF )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava Registro C120³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		RegC120PC( aWizard, aFilSel, nHdlTxt, cChvNF )
	EndIf
	
	While !(cAliasC100)->( Eof() )	.And. cChvNF == (cAliasC100)->C20_CHVNF .And. ( lNfCanc .Or. lNfInut ) 
		//Caso seja cancelada  percorre até a próxima nota, ignorando os itens (while abaixo)        		    		
		(cAliasC100)->(DbSkip())
	EndDo	
	
	While !(cAliasC100)->( Eof() )	.And. cChvNF == (cAliasC100)->C20_CHVNF 	    	    										   		                                                                                              		   				

		nQtde := Iif( (cAliasC100)->C30_QUANT == 0, 1, (cAliasC100)->C30_QUANT )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Por se tratar de um campo Memo, deve-se retornar na query o RECNO e atraves³
		//³do Goto posicionar na tabela fisica para obter a informacao                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDesComp  := " "
		If (cAliasC100)->C30REC > 0      
			DbSelectArea("C30")
			C30->(MsGoto((cAliasC100)->C30REC))
			cDesComp := STRTRAN(C30->C30_DESCRI, CRLF, "")
			DbSelectArea(cAliasC100)
		EndIf		
	
		cCfop 	 := (cAliasC100)->C0Y_CODIGO 
		cCodNat := Alltrim((cAliasC100)->C1N_CODNAT ) 
		cIndApu := (cAliasC100)->C30_INDAPU 
		cLenq   := (cAliasC100)->C3T_CODIGO 
		cConta  := (cAliasC100)->C1O_CODIGO 
		cItem	 := (cAliasC100)->C30_NUMITE
		cOrigem := (cAliasC100)->C03_CODIGO  
		cFilCta := (cAliasC100)->C1O_FILIAL	
		cCST	 := (cAliasC100)->C35_CST
		cAliq	 := (cAliasC100)->C35_ALIQ	
		cCFOP   := (cAliasC100)->C0Y_CODIGO
			
		If (cAliasC100)->C01_CODIGO $ ('65')
		
			aRegC175	:=	{}
			cItem		:=	''
		
			While !(cAliasC100)->( Eof() )	.And. cChvNF == (cAliasC100)->C20_CHVNF
				
				cCFOP   :=	( cAliasC100 )->C0Y_CODIGO
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Funcao que busca as informacoes de tributos por CST e Alicota    ³
				//³                                                                 ³
				//³aTribIte - Retorna os valores aglutinado por CST e Alicota       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A118GetTrib(@aTribIte, cAliasC100,"C175" )
				
				if (cAliasC100)->C3S_CODIGO $ "07|06"
					cCST	 := (cAliasC100)->C35_CST
				endif
				
				if ( nPosC175 := aScan( aRegC175, { |x| x[2] + x[5] == cCFOP + cCST } ) ) == 0
					aAdd( aRegC175, Array( 18 ) )			
					aRegC175[ Len( aRegC175 ) ][ 1 ]	:=	"C175"
					aRegC175[ Len( aRegC175 ) ][ 2 ]	:=	cCFOP
					aRegC175[ Len( aRegC175 ) ][ 3 ]	:=	aTribIte[ 29 ]
					aRegC175[ Len( aRegC175 ) ][ 4 ]	:=	aTribIte[ 30 ]
					aRegC175[ Len( aRegC175 ) ][ 5 ]	:=	cCST
					aRegC175[ Len( aRegC175 ) ][ 6 ]	:=	aTribIte[ 13 ]
					aRegC175[ Len( aRegC175 ) ][ 7 ]	:=	aTribIte[ 14 ]
					aRegC175[ Len( aRegC175 ) ][ 8 ]	:=	aTribIte[ 15 ]
					aRegC175[ Len( aRegC175 ) ][ 9 ]	:=	aTribIte[ 16 ]
					aRegC175[ Len( aRegC175 ) ][ 10 ]	:=	aTribIte[ 17 ]
					aRegC175[ Len( aRegC175 ) ][ 11 ]	:=	cCST
					aRegC175[ Len( aRegC175 ) ][ 12 ]	:=	aTribIte[ 19 ]
					aRegC175[ Len( aRegC175 ) ][ 13 ]	:=	aTribIte[ 20 ]
					aRegC175[ Len( aRegC175 ) ][ 14 ]	:=	aTribIte[ 21 ]
					aRegC175[ Len( aRegC175 ) ][ 15 ]	:=	aTribIte[ 22 ]
					aRegC175[ Len( aRegC175 ) ][ 16 ]	:=	aTribIte[ 23 ]
					aRegC175[ Len( aRegC175 ) ][ 17 ]	:=	Alltrim( cConta )
					aRegC175[ Len( aRegC175 ) ][ 18 ]	:=	Alltrim( cDesComp )
				else
					
					if cItem <> ( cAliasC100 )->C30_NUMITE
						aRegC175[ nPosC175 ][ 3 ]	+=	aTribIte[ 29 ]
						aRegC175[ nPosC175 ][ 4 ]	+=	aTribIte[ 30 ]
					endif
					
					aRegC175[ nPosC175 ][ 6 ]	+=	aTribIte[ 13 ]
					aRegC175[ nPosC175 ][ 8 ]	+=	aTribIte[ 15 ]
					aRegC175[ nPosC175 ][ 10 ]	+=	aTribIte[ 17 ]
					aRegC175[ nPosC175 ][ 12 ]	+=	aTribIte[ 19 ]
					aRegC175[ nPosC175 ][ 14 ]	+=	aTribIte[ 21 ]
					aRegC175[ nPosC175 ][ 16 ]	+=	aTribIte[ 23 ]
					
					if (cAliasC100)->C3S_CODIGO $ "06"
						aRegC175[ Len( aRegC175 ) ][ 7 ]	:=	aTribIte[ 14 ]
						aRegC175[ Len( aRegC175 ) ][ 9 ]	:=	aTribIte[ 16 ]
					elseif (cAliasC100)->C3S_CODIGO $ "07"
						aRegC175[ Len( aRegC175 ) ][ 13 ]	:=	aTribIte[ 20 ]
						aRegC175[ Len( aRegC175 ) ][ 15 ]	:=	aTribIte[ 22 ]
					endif
					
				endif
				
				aTribIte   := {"",0,0,0,0,0,0,"",0,0,0,"",0,0,0,0,0,"",0,0,0,0,0,0,0,0,0,0,0,0,0,0}
				
				cItem	:=	( cAliasC100 )->C30_NUMITE
			
				(cAliasC100)->(DbSkip())
			
			EndDo
				
			/*//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Populo Array com dados do Item da NF que sera processado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			While !(cAliasC100)->( Eof() )	.And. cChvNF == (cAliasC100)->C20_CHVNF .And. cCFOP == (cAliasC100)->C0Y_CODIGO .And. ;
				cCST == (cAliasC100)->C35_CST //.And. cAliq	== (cAliasC100)->C35_ALIQ
				
					(cAliasC100)->(DbSkip())
			EndDo
			*/
			
			for nPosC175 := 1 to len( aRegC175 )
			
				cStringIT	+=	cDelimit
				
				cStringIT	+=	aRegC175[ nPosC175 ][ 1 ] + cDelimit					//01 - REG
				
				cStringIT	+=	aRegC175[ nPosC175 ][ 2 ] + cDelimit		//02 - CFOP
			
				If aRegC175[ nPosC175 ][ 3 ] > 0
					cStringIT += Val2Str( aRegC175[ nPosC175 ][ 3 ] , 16, 2 )  	+ cDelimit			//03 - VL_OPR
				Else
					cStringIT += ""	+ cDelimit		 		//VL_OPR
				Endif
				
				If aRegC175[ nPosC175 ][ 4 ] > 0
					cStringIT += Val2Str( aRegC175[ nPosC175 ][ 2 ] , 16, 2 )  	+ cDelimit		 		//04 - VL_DESC
				Else
					cStringIT += ""  	+ cDelimit		 		//VL_DESC
				Endif
				
				If !Empty( aRegC175[ nPosC175 ][ 5 ] ) .And. C17->(MsSeek(xFilial("C17") + aRegC175[ nPosC175 ][ 5 ] ))
					cStringIT += AllTrim( C17->C17_CODIGO )	 + cDelimit	// 05 - CST_PIS	
				Else
					cStringIT += "" + cDelimit     						// 05 - CST_PIS	
				EndIf
		 	
				cStringIT += Val2Str( aRegC175[ nPosC175 ][ 6 ] , 16 , 2 )   + cDelimit			//06 -VL_BC_PIS	
				
				cStringIT += Val2Str( aRegC175[ nPosC175 ][ 7 ] , 8 , 4 )   + cDelimit			   //07 -ALIQ_PIS
							
				If aRegC175[ nPosC175 ][ 8 ] > 0
					cStringIT += Val2Str( aRegC175[ nPosC175 ][ 8 ] , 16 , 4 )   + cDelimit		   //08 - QUANT_BC_PIS
				Else 
					cStringIT += ""   + cDelimit		   //09 - QUANT_BC_PIS
				Endif
			
				If aRegC175[ nPosC175 ][ 9 ] > 0
					cStringIT += Val2Str( aRegC175[ nPosC175 ][ 9 ], 16, 4 )   + cDelimit		   //09 - ALIQ_PIS_QUANT
				Else
					cStringIT += ""  + cDelimit		   //ALIQ_PIS_QUANT
				Endif
			
				If aRegC175[ nPosC175 ][ 10 ] > 0
					cStringIT += Val2Str( aRegC175[ nPosC175 ][ 10 ], 16, 2 )   + cDelimit		   //10 - VL_PIS
				Else
					cStringIT += ""   + cDelimit		   //VL_PIS
				Endif
				
				If !Empty( aRegC175[ nPosC175 ][ 11 ] ) .And. C17->(MsSeek(xFilial("C17")+aRegC175[ nPosC175 ][ 11 ]))
					cStringIT += Alltrim( C17->C17_CODIGO )   + cDelimit				   //11 - CST_COFINS
				Else
					cStringIT += ""  + cDelimit				   //CST_COFINS
				Endif
				
				If aRegC175[ nPosC175 ][ 12 ] > 0
					cStringIT += Val2Str( aRegC175[ nPosC175 ][ 12 ], 16, 2 )   + cDelimit		   //12 - VL_BC_COFINS
				Else
					cStringIT += ""   + cDelimit		   //VL_BC_COFINS
				Endif
				
				If aRegC175[ nPosC175 ][ 13 ] > 0
					cStringIT += Val2Str( aRegC175[ nPosC175 ][ 13 ], 8 , 4 )   + cDelimit		   //13 - ALIQ_COFINS
				Else
					cStringIT += "" + cDelimit		   //ALIQ_COFINS
				Endif
				
				If aRegC175[ nPosC175 ][ 14 ] > 0
					cStringIT += Val2Str( aRegC175[ nPosC175 ][ 14 ], 16, 3 )   + cDelimit		   //14 - QUANT_BC_COFINS
				Else			
					cStringIT += ""  + cDelimit		   //QUANT_BC_COFINS
				Endif
				
				If aRegC175[ nPosC175 ][ 15 ] > 0
					cStringIT += Val2Str( aRegC175[ nPosC175 ][ 15 ], 16, 4 )   + cDelimit		   //15 - ALIQ_COFINS_QUANT
				Else
					cStringIT += ""  + cDelimit		   //ALIQ_COFINS_QUANT
				Endif
				
				If aRegC175[ nPosC175 ][ 16 ] > 0
					cStringIT += Val2Str( aRegC175[ nPosC175 ][ 16 ], 16, 2 )   + cDelimit		   //16 - VL_COFINS
				Else
					cStringIT += ""  + cDelimit		   //VL_COFINS
				Endif
				cStringIT += aRegC175[ nPosC175 ][ 17 ]   + cDelimit		   //17 - COD_CTA
				cStringIT += aRegC175[ nPosC175 ][ 18 ]   + cDelimit		   //18 - INFO_COMPL
			
				cStringIT += CRLF
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava Registro C175³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		 
				If !lNfCanc .And. !lNfInut		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Conta os registros para totalizar no bloco 9³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TaFContBlc("C175",aTotRegC)
			
					WrtStrTxt( nHdlTxt , @cStringIT )							
				EndIf
			
			next nPosC175
			
		Else
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Populo Array com dados do Item da NF que sera processado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			cStringIT += cDelimit
			cStringIT += "C170" + cDelimit
			cStringIT += AllTrim((cAliasC100)->C30_NUMITE    )  	+ cDelimit		 
			cStringIT += AllTrim((cAliasC100)->C1L_CODIGO    )  	+ cDelimit	
			cStringIT += AllTrim( cDesComp )  	+ cDelimit		
		 	cStringIT += Val2Str( nQtde, 16, 5 ) + cDelimit		 
			cStringIT += Alltrim( Right( Alltrim( (cAliasC100)->( C1J_CODIGO) ), 6 ))   + cDelimit		
			cStringIT += Val2Str((cAliasC100)->C30_TOTAL, 16, 2 ) + cDelimit		 
			cStringIT += Val2Str((cAliasC100)->C30_VLDESC, 16, 2 ) + cDelimit		 
			cStringIT += AllTrim((cAliasC100)->C30_INDMOV    )  	+ cDelimit		
	
			While !(cAliasC100)->( Eof() )	.And. cChvNF == (cAliasC100)->C20_CHVNF .And. cItem == (cAliasC100)->C30_NUMITE
			        		    		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Funcao que busca as informacoes de tributos por item             ³
				//³da NF                                                            ³
				//³                                                                 ³
				//³aTribIte - Retorna os valores por Item - zero o array a cada item³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A118GetTrib(@aTribIte, cAliasC100,"C100" )			    
				
				(cAliasC100)->(DbSkip())
			EndDo	 
		
			If !Empty( aTribIte[1] ) .And. C14->(MsSeek(xFilial("C14")+aTribIte[1]))			
				cStringIT += AllTrim(cOrigem+C14->C14_CODIGO) + cDelimit	//CST_ICMS
			Else
				cStringIT += "" + cDelimit 							 						//CST_ICMS
			EndIf
			
			cStringIT += AllTrim(cCfop)   + cDelimit
			cStringIT += AllTrim(cCodNat) + cDelimit
				
			cStringIT += Val2Str( aTribIte[2], 16, 2 ) + cDelimit
			cStringIT += Val2Str( aTribIte[3],  6, 2 ) + cDelimit
			cStringIT += Val2Str( aTribIte[4], 16, 2 ) + cDelimit		
			cStringIT += Val2Str( aTribIte[5], 16, 2 ) + cDelimit
			cStringIT += Val2Str( aTribIte[6],  6, 2 ) + cDelimit
			cStringIT += Val2Str( aTribIte[7], 16, 2 ) + cDelimit
															
			cStringIT += AllTrim(cIndApu) + cDelimit
			
			If !Empty( aTribIte[08] ) .And. C15->( MsSeek(xFilial("C15")+aTribIte[08] ))
				cStringIT += AllTrim(C15->C15_CODIGO ) + cDelimit	// CST_IPI	
			Else
				cStringIT += "" + cDelimit							//  CST_IPI	
			EndIf
	
			cStringIT += AllTrim(cLenq) + cDelimit			                                 
			
			cStringIT += Val2Str( aTribIte[9],  16, 2 ) + cDelimit							 
			cStringIT += Val2Str( aTribIte[10],  6, 2 ) + cDelimit							 
			cStringIT += Val2Str( aTribIte[11], 16, 2 ) + cDelimit							 
		
			If !Empty( aTribIte[12] ) .And. C17->(MsSeek(xFilial("C17")+aTribIte[12] ))
				cStringIT += AllTrim( C17->C17_CODIGO )	 + cDelimit	// CST_PIS	
			Else
				cStringIT += "" + cDelimit     						// CST_PIS	
			EndIf
			
			If aTribIte[13] > 0
				cStringIT += Val2Str( aTribIte[13], 16, 2 ) + cDelimit
			Else
				cStringIT += "" + cDelimit
			EndIf
								
			If aTribIte[14] > 0		 
				cStringIT += Val2Str( aTribIte[14], 8, 4 ) + cDelimit
			Else
				cStringIT += "" + cDelimit
			EndIf							 

			If	aTribIte[15] > 0
				cStringIT += Val2Str( aTribIte[15], 16, 3 ) + cDelimit // 15 - QUANT_BC_PIS								 
			Else
				cStringIT += ""	+ cDelimit    	// 15 - QUANT_BC_PIS			
			EndIf
			
			If aTribIte[16] > 0
				cStringIT += Val2Str( aTribIte[16], 16, 4 ) + cDelimit // 16 - ALIQ_PIS_QUANT				
			Else
				cStringIT += "" + cDelimit   	// 16 - ALIQ_PIS_QUANT			
			EndIf
			
			cStringIT += Val2Str( aTribIte[17], 16, 2 ) + cDelimit    	// 17 - VL_PIS	
			
			If !Empty( aTribIte[18] ) .And. C17->(MsSeek(xFilial("C17")+aTribIte[18]))
				cStringIT += AllTrim(C17->C17_CODIGO ) + cDelimit	// 18 - CST_COFINS
			Else
				cStringIT += "" + cDelimit   						// 18 - CST_COFINS
			EndIf
			
			If aTribIte[19] > 0
				cStringIT += Val2Str( aTribIte[19], 16, 2 ) + cDelimit // 19 - VL_BC_COFINS
			Else
				cStringIT += "" + cDelimit
			EndIf
			
			If aTribIte[20] > 0
				cStringIT += Val2Str( aTribIte[20], 8, 4 ) + cDelimit // 20 - ALIQ_COFINS
			Else
				cStringIT += "" + cDelimit
			EndIf	
	
			If aTribIte[21] > 0
				cStringIT += Val2Str( aTribIte[21], 16, 3 ) + cDelimit // 21 - QUANT_BC_COFINS				
			Else
				cStringIT += "" + cDelimit    // 21 - QUANT_BC_COFINS			
			EndIf
			
			If aTribIte[22] > 0	
				cStringIT += Val2Str( aTribIte[22], 16, 4 ) + cDelimit // 22 - ALIQ_COFINS_QUANT	
			Else
				cStringIT += "" + cDelimit    // 22 - ALIQ_COFINS_QUANT	        
			EndIF
		
			cStringIT += Val2Str( aTribIte[23], 16, 2 ) + cDelimit // 23 - VL_COFINS 
			                                              
			cStringIT += AllTrim(cConta) + cDelimit			
			cStringIT += CRLF
		   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava Registro C170³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		 
			If !lNfCanc .And. !lNfInut
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C170",aTotRegC)
			
				WrtStrTxt( nHdlTxt , @cStringIT )							
			EndIf 
			
		Endif	
		
		ZeraTrib(aTribIte)
															
	EndDo
		
EndDo                

(cAliasC100)->(DbCloseArea())    

Return  ( aTotRegC )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC180PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC180PC( aWizard, aFilSel, nHdlTxt, aTribIte, lGerC001,lAbreFil,cFilCNPJ)		

Local cAliasC180 := GetNextAlias()
Local cStringNF	 := ""	
Local cStringIT	 := ""
Local cString	 := ""	
Local cDelimit 	 := "|"
Local cItem 	 := ""

Local cDataIni	 := ""
Local cDataFim   := ""

Local aRegC180 	 := {}
Local aRegC181 	 := {}
Local aProcRef	 := {}  
Local aTotItem	 := {}
Local nPos1		 := 0
Local nPos2		 := 0
Local nX		 := 0
Local nY		 := 0  
Local nW		 := 0  
Local nTotItem 	 := 0

T118Qry(cAliasC180,0,aWizard,"C180")

While !(cAliasC180)->( Eof() )

	If !lGerC001
		
		cString += cDelimit
		cString += "C001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C001",aTotRegC)
		
		WrtStrTxt( nHdlTxt , @cString )
			
		lGerC001 := .T.  
		
	EndIf
	
	If !lAbreFil
	   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf	             
    
	cItem := (cAliasC180)->( C1L_CODIGO )
    
	While !(cAliasC180)->( Eof() )	.And. cItem == (cAliasC180)->( C1L_CODIGO )
				
	    //GUARDAR INFORMACOES DO ITEM
	    aAdd (aRegC180,{})
		nPos1 :=	Len(aRegC180)
		aAdd (aRegC180[nPos1], cItem	)
		aAdd (aRegC180[nPos1], (cAliasC180)->C0A_CODIGO)
		aAdd (aRegC180[nPos1], (cAliasC180)->C0A_EXNCM)		
		 		
		While !(cAliasC180)->( Eof() ) .And. aRegC180[nPos1][1] == (cAliasC180)->( C1L_CODIGO ); 
										.And. aRegC180[nPos1][2] == (cAliasC180)->C0A_CODIGO;
										.And. aRegC180[nPos1][3] == (cAliasC180)->C0A_EXNCM
		  
		    aAdd (aRegC181,{})
			nPos2 := Len(aRegC181)
			aAdd (aRegC181[nPos2], cItem)  						// 01
			aAdd (aRegC181[nPos2], (cAliasC180)->C35_CST) 		// 02
			aAdd (aRegC181[nPos2], (cAliasC180)->C0Y_CODIGO)	// 03
			aAdd (aRegC181[nPos2], (cAliasC180)->C35_ALIQ)		// 04
			aAdd (aRegC181[nPos2], (cAliasC180)->C1O_CODIGO)	// 05			
			aAdd (aRegC181[nPos2], (cAliasC180)->C35_CODTRI)	// 06
			aAdd (aRegC181[nPos2], (cAliasC180)->C30_VLDESC)	// 07
			aAdd (aRegC181[nPos2], (cAliasC180)->C30_VLRITE)  	// 08
			aAdd (aRegC181[nPos2], "")			                // 09
			aAdd (aRegC181[nPos2], "")							// 10		
			aAdd (aRegC181[nPos2], "")						    // 11         
			aAdd (aRegC181[nPos2], "")                         	// 12
			aAdd (aRegC181[nPos2], "")                         	// 13 
		   
			If ((aScan (aProcRef, {|aX| aX[1] == (cAliasC180)->C20_CHVNF }))==0)
				AADD(aProcRef,{(cAliasC180)->C20_CHVNF})
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Numero do documento inicial³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
           	If Val(cDataIni) > Val((cAliasC180)->C20_DTDOC) .Or. cDataIni == "" 
				cDataIni := Dt2Caract((cAliasC180)->C20_DTDOC)
			EndIf			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Numero do documento final³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        If Val(cDataFim) < Val((cAliasC180)->C20_NUMDOC) .Or. cDataFim == ""
				cDataFim := Dt2Caract((cAliasC180)->C20_DTDOC)
			EndIf            			
				
			While !(cAliasC180)->( Eof() )	.And. 	aRegC181[nPos2][01]  == (cAliasC180)->( C1L_CODIGO ) 	.And.;
												  	aRegC181[nPos2][02]  == (cAliasC180)->C35_CST 		.And.;
													aRegC181[nPos2][03]  == (cAliasC180)->C0Y_CODIGO 	.And.;
													aRegC181[nPos2][04]  == (cAliasC180)->C35_ALIQ 	.And.;
  													aRegC181[nPos2][05]  == (cAliasC180)->C1O_CODIGO 	.And.; 
													aRegC181[nPos2][06]  == (cAliasC180)->C35_CODTRI
			    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Funcao que busca as informacoes de tributos por item             ³
				//³da NF                                                            ³
				//³                                                                 ³
				//³aTribIte - Retorna os valores por Item - zero o array a cada item³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A118GetTrib(@aTribIte,cAliasC180,"C100")			    
				
				If ((aScan (aTotItem, {|aX| aX[1] == (cAliasC180)->C20_CHVNF .And. aX[2] == (cAliasC180)->( C1L_FILIAL + C1L_CODIGO ) }))==0)
					AADD(aTotItem,{(cAliasC180)->C20_CHVNF,(cAliasC180)->(C1L_FILIAL + C1L_CODIGO),(cAliasC180)->C30_TOTAL})
				EndIf
						
				(cAliasC180)->(DbSkip())
				
			EndDo	 					    
			
			If aRegC181[nPos2][06] == "000006"			
				aRegC181[nPos2][09] :=  aTribIte[13]
				aRegC181[nPos2][10] :=  aTribIte[14]
				aRegC181[nPos2][11] :=  aTribIte[15]
				aRegC181[nPos2][12] :=  aTribIte[16]
				aRegC181[nPos2][13] :=  aTribIte[17]
				ZeraTrib(aTribIte)
			Else
				aRegC181[nPos2][09] :=  aTribIte[19]
				aRegC181[nPos2][10] :=  aTribIte[20]
				aRegC181[nPos2][11] :=  aTribIte[21]
				aRegC181[nPos2][12] :=  aTribIte[22]
				aRegC181[nPos2][13] :=  aTribIte[23]            
				ZeraTrib(aTribIte)
			EndIf
			
		EndDo
			
		cStringNF += cDelimit 
		cStringNF += "C180" + cDelimit	  
		cStringNF += "55" + cDelimit 		
		cStringNF += AllTrim(cDataIni) + cDelimit	  
		cStringNF += AllTrim(cDataFim) + cDelimit	  
		cStringNF += AllTrim(aRegC180[nPos1][01]) + cDelimit	  
		cStringNF += AllTrim(aRegC180[nPos1][02]) + cDelimit	  
		cStringNF += AllTrim(aRegC180[nPos1][03]) + cDelimit	  
		
		For nW := 1 to Len(aTotItem)
			nTotItem +=	aTotItem[nW][03]	
		Next nW
		
		cStringNF += Val2Str( nTotItem, 16, 2 ) + cDelimit
		
		cStringNF += CRLF				

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C180",aTotRegC)

		WrtStrTxt( nHdlTxt , @cStringNF ) 
		
		nTotItem := 0 
		aTotItem := {}	  						

		For nX := 1 to Len(aRegC181) 		
        
			cStringIT += cDelimit
			
			If aRegC181[nX][06] == "000006"
				
				cStringIT += "C181" + cDelimit			
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C181",aTotRegC)
						
			ElseIf aRegC181[nX][06] == "000007"
				cStringIT += "C185" + cDelimit
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C185",aTotRegC)
							
			EndIf
			
			cStringIT += Alltrim( Posicione("C17",3,xFilial("C17")+aRegC181[nX][02],"C17_CODIGO") ) + cDelimit
			cStringIT += AllTrim(aRegC181[nX][03]) + cDelimit 
			
			cStringIT += Val2Str( aRegC181[nX][08], 16, 2 ) + cDelimit
			cStringIT += Val2Str( aRegC181[nX][07], 16, 2 ) + cDelimit
			cStringIT += Val2Str( aRegC181[nX][09], 16, 2 ) + cDelimit
			cStringIT += Val2Str( aRegC181[nX][10],  8, 4 ) + cDelimit
		    
			If aRegC181[nX][11] > 0
				cStringIT += Val2Str( aRegC181[nX][11], 16, 3 ) + cDelimit
			Else
				cStringIT += "" + cDelimit			
			EndIf
			
			If aRegC181[nX][12] > 0 
				cStringIT += Val2Str( aRegC181[nX][12], 16, 2 ) + cDelimit
			Else
				cStringIT += "" + cDelimit						
			EndIf
			
			cStringIT += Val2Str( aRegC181[nX][13], 16, 2 ) + cDelimit
			cStringIT += AllTrim(aRegC181[nX][05]) + cDelimit
			cStringIT += CRLF
                                          
			WrtStrTxt( nHdlTxt , @cStringIT ) 

		Next nX			     
	   	   
		For nY := 1 to Len(aProcRef) 
			RegC188PC( aWizard, aFilSel, nHdlTxt, aProcRef[nY][01] )
		Next nY
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpo as variaveis para o proximo item³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPos1 := 0   
		nPos2 := 0   
		aRegC180 := {}
   		aRegC181 := {}
		aProcRef := {}
		
	EndDo	
EndDo

Return  ( aTotRegC )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC188PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC188PC( aWizard, aFilSel, nHdlTxt, cChvNF )		

Local cAliasC6W := "C6W"    
Local cAliasC1G := "C1G" 
Local cString	:= ""
Local cDelimit  := "|"  
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC6W )
(cAliasC6W)->(DbSetOrder(1))
If (cAliasC6W)->( MsSeek( xFilial( "C6W" ) + cChvNF ) )    
	While (cAliasC6W)->(!Eof()) .And. (cAliasC6W)->C6W_CHVNF ==  cChvNF
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC6W)->	C6W_NUMERO) )	    					

			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim((cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")
				
				//Registro C188
				cString += cDelimit
				cString += "C188" + cDelimit 			           			//REG  	 		
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO ) + cDelimit  //NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO ) + cDelimit  //IND_PROC
				cString += CRLF	
		
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf	
				
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("C188",aTotRegC)
	
				WrtStrTxt( nHdlTxt , @cString )			
			EndIf
			
		EndIf          
		(cAliasC6W)->(DbSkip())
	EndDo
EndIf    

Return  ( aTotRegC )  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} RegC190PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC190PC( aWizard, aFilSel, nHdlTxt, aTribIte, lGerC001,lAbreFil,cFilCNPJ)		

Local cAliasC190 := GetNextAlias()
Local cStringNF	 := ""	
Local cStringIT	 := ""
Local cString	 := ""	
Local cDelimit 	 := "|"
Local cItem 	 := ""

Local cDataIni	 := ""
Local cDataFim   := ""

Local aRegC190 	 := {}
Local aRegC191 	 := {}
Local aProcRef	 := {}
Local aTotItem	 := {}
Local nTotItem	 := 0
Local nPos1		 := 0
Local nPos2		 := 0
Local nX		 := 0
Local nY		 := 0 
Local nW		 := 0 

T118Qry(cAliasC190,0,aWizard,"C190")

While !(cAliasC190)->( Eof() )	 

	If !lGerC001
		
		cString += cDelimit
		cString += "C001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C001",aTotRegC)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerC001 := .T.   
		
	EndIf 
	
	If !lAbreFil
	   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf	           
    
	cItem := (cAliasC190)->( C1L_CODIGO )
    
	While !(cAliasC190)->( Eof() )	.And. cItem == (cAliasC190)->( C1L_CODIGO )
				
	    //GUARDAR INFORMACOES DO ITEM
	    aAdd (aRegC190,{})
		nPos1 :=	Len(aRegC190)
		aAdd (aRegC190[nPos1], cItem	)
		aAdd (aRegC190[nPos1], (cAliasC190)->C0A_CODIGO)
		aAdd (aRegC190[nPos1], (cAliasC190)->C0A_EXNCM)		
		 		
		While !(cAliasC190)->( Eof() ) .And. aRegC190[nPos1][1] == (cAliasC190)->( C1L_CODIGO ); 
										.And. aRegC190[nPos1][2] == (cAliasC190)->C0A_CODIGO;
										.And. aRegC190[nPos1][3] == (cAliasC190)->C0A_EXNCM
		  
		    aAdd (aRegC191,{})
			nPos2 := Len(aRegC191)
			aAdd (aRegC191[nPos2], cItem)  						// 01
			aAdd (aRegC191[nPos2], (cAliasC190)->C35_CST) 		// 02
			aAdd (aRegC191[nPos2], (cAliasC190)->C0Y_CODIGO)	// 03
			aAdd (aRegC191[nPos2], (cAliasC190)->C35_ALIQ)		// 04
			aAdd (aRegC191[nPos2], (cAliasC190)->C1O_CODIGO)	// 05			
			aAdd (aRegC191[nPos2], (cAliasC190)->C35_CODTRI)	// 06
			aAdd (aRegC191[nPos2], (cAliasC190)->C30_VLDESC)	// 07
			aAdd (aRegC191[nPos2], (cAliasC190)->C30_VLRITE)  	// 08
			aAdd (aRegC191[nPos2], "")			                // 09
			aAdd (aRegC191[nPos2], "")							// 10		
			aAdd (aRegC191[nPos2], "")						    // 11         
			aAdd (aRegC191[nPos2], "")                         	// 12
			aAdd (aRegC191[nPos2], "")                         	// 13 
			
			If !Empty((cAliasC190)->C1H_CPF)
				aAdd (aRegC191[nPos2], (cAliasC190)->C1H_CPF )   	// 14 CNPJ / CPF				
			Else
				aAdd (aRegC191[nPos2], (cAliasC190)->C1H_CNPJ)   	// 14 CNPJ / CPF
			EndIf				
		   			
			If ((aScan (aProcRef, {|aX| aX[1] == (cAliasC190)->C20_CHVNF }))==0)
				AADD(aProcRef,{(cAliasC190)->C20_CHVNF})
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Numero do documento inicial³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
           	If Val(cDataIni) > Val(Dt2Caract((cAliasC190)->C20_DTDOC)) .Or. cDataIni == "" 
				cDataIni := Dt2Caract((cAliasC190)->C20_DTDOC)
			EndIf			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Numero do documento final³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	        If Val(cDataFim) < Val(Dt2Caract((cAliasC190)->C20_NUMDOC)) .Or. cDataFim == ""
				cDataFim := Dt2Caract((cAliasC190)->C20_DTDOC)
			EndIf            			
				
			While !(cAliasC190)->( Eof() )	.And. 	aRegC191[nPos2][01]  == (cAliasC190)->( C1L_CODIGO ) 	.And.;
												  	aRegC191[nPos2][02]  == (cAliasC190)->C35_CST 		.And.;
													aRegC191[nPos2][03]  == (cAliasC190)->C0Y_CODIGO 	.And.;
													aRegC191[nPos2][04]  == (cAliasC190)->C35_ALIQ 	.And.;
  													aRegC191[nPos2][05]  == (cAliasC190)->C1O_CODIGO 	.And.; 
													aRegC191[nPos2][06]  == (cAliasC190)->C35_CODTRI
			    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Funcao que busca as informacoes de tributos por item             ³
				//³da NF                                                            ³
				//³                                                                 ³
				//³aTribIte - Retorna os valores por Item - zero o array a cada item³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A118GetTrib(@aTribIte,cAliasC190,"C100")			    
				
				If ((aScan (aTotItem, {|aX| aX[1] == (cAliasC190)->C20_CHVNF .And. aX[2] == (cAliasC190)->( C1L_CODIGO ) }))==0)
					AADD(aTotItem,{(cAliasC190)->C20_CHVNF,(cAliasC190)->(C1L_FILIAL + C1L_CODIGO ),(cAliasC190)->C30_TOTAL})
				EndIf
				
				(cAliasC190)->(DbSkip())
				
			EndDo	 					    
			
			If aRegC191[nPos2][06] == "000006"			
				aRegC191[nPos2][09] :=  aTribIte[13]
				aRegC191[nPos2][10] :=  aTribIte[14]
				aRegC191[nPos2][11] :=  aTribIte[15]
				aRegC191[nPos2][12] :=  aTribIte[16]
				aRegC191[nPos2][13] :=  aTribIte[17]
				ZeraTrib(aTribIte)
			Else
				aRegC191[nPos2][09] :=  aTribIte[19]
				aRegC191[nPos2][10] :=  aTribIte[20]
				aRegC191[nPos2][11] :=  aTribIte[21]
				aRegC191[nPos2][12] :=  aTribIte[22]
				aRegC191[nPos2][13] :=  aTribIte[23]            
				ZeraTrib(aTribIte)
			EndIf
			
		EndDo
			
		cStringNF += cDelimit 
		cStringNF += "C190" + cDelimit	  
		cStringNF += "55" + cDelimit 		
		cStringNF += AllTrim(cDataIni) + cDelimit	  
		cStringNF += AllTrim(cDataFim) + cDelimit	  
		cStringNF += AllTrim(aRegC190[nPos1][01]) + cDelimit	  
		cStringNF += AllTrim(aRegC190[nPos1][02]) + cDelimit	  
		cStringNF += AllTrim(aRegC190[nPos1][03]) + cDelimit	  

		For nW := 1 to Len(aTotItem)
			nTotItem +=	aTotItem[nW][03]	
		Next nW
		
		cStringNF += Val2Str( nTotItem, 16, 2 ) + cDelimit
		cStringNF += CRLF				

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C190",aTotRegC)

		WrtStrTxt( nHdlTxt , @cStringNF ) 
		
		nTotItem := 0 
		aTotItem := {}	 

		For nX := 1 to Len(aRegC191) 		
        
			cStringIT += cDelimit
			
			If aRegC191[nX][06] == "000006"
				
				cStringIT += "C191" + cDelimit
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C191",aTotRegC)
				
			ElseIF aRegC191[nX][06] == "000007"
			
				cStringIT += "C195" + cDelimit			
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C195",aTotRegC)
			
			EndIf
			cStringIT += AllTrim( aRegC191[nX][14]			) + cDelimit			
			cStringIT += AllTrim( Posicione("C17",3,xFilial("C17")+aRegC191[nX][02],"C17_CODIGO")) + cDelimit
			cStringIT += AllTrim( aRegC191[nX][03]			) + cDelimit
			cStringIT += Val2Str( aRegC191[nX][08], 16, 2	) + cDelimit
			cStringIT += Val2Str( aRegC191[nX][07], 16, 2	) + cDelimit
			cStringIT += Val2Str( aRegC191[nX][09], 16, 2	) + cDelimit
			cStringIT += Val2Str( aRegC191[nX][10], 8, 4 	) + cDelimit
			
			If aRegC191[nX][11] > 0	
				cStringIT += Val2Str( aRegC191[nX][11], 16, 3 ) + cDelimit
			Else
				cStringIT += "" + cDelimit			
			EndIF
			
			If aRegC191[nX][12] > 0
				cStringIT += Val2Str( aRegC191[nX][12], 16, 2 ) + cDelimit
			Else
				cStringIT += "" + cDelimit						
			EndIF
			
			cStringIT += Val2Str( aRegC191[nX][13], 16, 2 ) + cDelimit																		
			cStringIT += AllTrim(aRegC191[nX][05]) + cDelimit
			cStringIT += CRLF
                                          
			WrtStrTxt( nHdlTxt , @cStringIT ) 

		Next nX			     
	   	   
		For nY := 1 to Len(aProcRef) 
			RegC198PC( aWizard, aFilSel, nHdlTxt, aProcRef[nY][01] )
		Next nY
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Limpo as variaveis para o proximo item³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPos1 := 0   
		nPos2 := 0   
		aRegC190 := {}
   		aRegC191 := {}
		aProcRef := {}
		
	EndDo	
EndDo

Return  ( aTotRegC )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC198PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC198PC( aWizard, aFilSel, nHdlTxt, cChvNF )		

Local cAliasC6W := "C6W"    
Local cAliasC1G := "C1G" 
Local cString	:= ""
Local cDelimit  := "|"  
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC6W )
(cAliasC6W)->(DbSetOrder(1))
If (cAliasC6W)->( MsSeek( xFilial( "C6W" ) + cChvNF ) )    
	While (cAliasC6W)->(!Eof()) .And. (cAliasC6W)->C6W_CHVNF ==  cChvNF
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC6W)->	C6W_NUMERO) )	    					
			
			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim((cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")
			
				cString += cDelimit
				cString += "C198" + cDelimit 			           			//REG  	 		
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO ) + cDelimit  //NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO ) + cDelimit  //IND_PROC
				cString += CRLF	
			
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf										
				
				TaFContBlc("C198",aTotRegC)
	
				WrtStrTxt( nHdlTxt , @cString )			
			EndIf
		EndIf          
		(cAliasC6W)->(DbSkip())
	EndDo
EndIf    

Return  ( aTotRegC )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC400PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC400PC( aWizard, aFilSel, nHdlTxt, aTribIte, lGerC001,lAbreFil,cFilCNPJ)		

Local cAliasC400 := GetNextAlias()  
Local cAliasC481 :=  GetNextAlias()
Local cAliasC485 :=  GetNextAlias()

Local cQueryCons := ""  
Local cDtDoc	   := ""
Local cDataZ	   := ""  
Local cData481	:= "" 
Local cData485	:= ""      
Local cItem		:= ""
Local cString 	:= ""
Local cConta 	   := ""

Local cDelimit 	:= "|"  

Local lTemC7C   := .F.
Local lTemC7D   := .F.

T118Qry(cAliasC400,0,aWizard,"C400")

While !(cAliasC400)->( Eof() )	 

	If !lGerC001
		
		cString += cDelimit
		cString += "C001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C001",aTotRegC)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerC001 := .T.
		
	EndIf
	
	If !lAbreFil
	   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf	   
         
	//Registro C400
	cString += cDelimit
	cString += "C400" + cDelimit
	cString += AllTrim((cAliasC400)->C01_CODIGO) + cDelimit    
	cString += AllTrim((cAliasC400)->C0W_ECFMOD) + cDelimit
	cString += AllTrim((cAliasC400)->C0W_ECFFAB) + cDelimit
	cString += AllTrim((cAliasC400)->C0W_ECFCX)  + cDelimit
	cString += CRLF 

	//Conta os registros para totalizar no bloco 9
	TaFContBlc("C400",aTotRegC)

	WrtStrTxt( nHdlTxt , @cString ) 

	cIdC6F := (cAliasC400)->C6F_ID	
	
	//Enquanto se tratar do Mesmo Equipamento ECF 
	While !(cAliasC400)->( Eof() ) .And. cIdC6F == (cAliasC400)->C6F_ID	

		cDataZ := (cAliasC400)->C6G_DTMOV	 
				
		cDtDoc  := Right( (cAliasC400)->C6G_DTMOV, 2 ) + SubStr( (cAliasC400)->C6G_DTMOV,5,2) + Left( (cAliasC400)->C6G_DTMOV, 4 )
		
		cString += cDelimit
		cString += "C405" + cDelimit
		cString += AllTrim(cDtDoc) + cDelimit
		cString += AllTrim((cAliasC400)->C6G_PCREOP) + cDelimit
		cString += AllTrim((cAliasC400)->C6G_PCREDZ) + cDelimit
		cString += AllTrim((cAliasC400)->C6G_NRCOPF) + cDelimit
		cString += Val2Str( (cAliasC400)->C6G_VLGRTF, 16, 2 ) + cDelimit																		
		cString += Val2Str( (cAliasC400)->C6G_VLBRU, 16, 2 ) + cDelimit																		
		cString += CRLF
	
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C405",aTotRegC)
		WrtStrTxt( nHdlTxt , @cString )
				
		//Enquanto se Tratar da Mesma Reducao Z
		While !(cAliasC400)->( Eof() )	.And. cDataZ == (cAliasC400)->C6G_DTMOV
														
			//Neste Momento realizo a totalizacao por item para geracao do C481/C485																				
			cItem := (cAliasC400)->C1L_CODIGO
					
			//Enquanto se tratar da mesma Reducao Z e do Mesmo Item
			While !(cAliasC400)->( Eof() ) .And. cDataZ == (cAliasC400)->C6G_DTMOV .And. cItem == (cAliasC400)->C1L_CODIGO 
			   
				cConta     := (cAliasC400)->C1O_CODIGO				
				cTrib      := (cAliasC400)->C3S_CODIGO
				cCst       := (cAliasC400)->C17_CODIGO
				nAliqPis   := (cAliasC400)->C6K_ALQPRD 
				nAliqPisQt := (cAliasC400)->C6K_ALQQTD				  
				cID        := (cAliasC400)->C6F_ID

				//Geracao dos Filhos quando enviados de maneira consolidada
				C7C-> ( DbSetOrder( 1 ) )
				If (C7C-> ( DbSeek ( xFilial("C7C") + cID ) )  .And.  (cData481 != (cAliasC400)->C6G_DTMOV )) 
    				cAliasC481 :=  GetNextAlias()
 					cData481 := (cAliasC400)->C6G_DTMOV 
 					
					cQueryCons	:=	"SELECT C17.C17_CODIGO, C7C.C7C_VLITEM, C7C.C7C_VLRBC, C7C.C7C_ALIQ, C7C.C7C_QTDBC, C7C.C7C_ALQQTD, "
					cQueryCons	+=	" C7C.C7C_VL, C1L.C1L_CODIGO, C1O.C1O_CODIGO, C1O.C1O_FILIAL, C1L.C1L_FILIAL "
					
					cQueryCons	+=	"FROM " + RetSqlName( 'C7C' ) + " C7C " 
					cQueryCons	+=	"LEFT JOIN " + RetSqlName( 'C6G' ) + " C6G  ON ( C6G.C6G_FILIAL = '" + xFilial('C1O') + "' AND C6G.C6G_ID = C7C.C7C_ID AND C6G.C6G_DTMOV = C7C.C7C_DTMOV	AND C6G.D_E_L_E_T_ = '' )  
					cQueryCons  += " LEFT JOIN " + RetSqlName( 'C1O' ) + " C1O  ON ( C1O.C1O_FILIAL = '" + xFilial('C1O') + "' AND C1O.C1O_ID = C7C.C7C_CTA AND C1O.D_E_L_E_T_ = ' ' ) "
					cQueryCons  += " LEFT JOIN " + RetSqlName( 'C17' ) + " C17  ON ( C17.C17_FILIAL = '" + xFilial("C17") + "' AND C17.C17_ID = C7C.C7C_CST  AND C17.D_E_L_E_T_ = '' ) "
					cQueryCons  += " LEFT JOIN " + RetSqlName( 'C1L' ) + " C1L  ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID = C7C.C7C_IT  AND C1L.D_E_L_E_T_ = '' ) "
					
					cQueryCons	+=	"WHERE " 	
					cQueryCons	+=	" C7C.C7C_FILIAL ='" + xFilial('C7C') + "' AND " 
					cQueryCons	+=	" C7C.C7C_DTMOV ='" + cDataZ + "' AND " 
					cQueryCons	+=	" C7C.C7C_ID ='" + cID + "' AND " 
					cQueryCons	+=	" C7C.D_E_L_E_T_=' ' " 
					cQueryCons	+=	" ORDER BY "
					cQueryCons  +=  "	C17.C17_CODIGO "                                                      
					
					
					cQueryCons	:=	ChangeQuery( cQueryCons )
					dbUseArea( .T. , "TOPCONN" , TcGenQry( , , cQueryCons ) , cAliasC481 )
					  
					DbSelectArea( cAliasC481 )
				                     
					While !(cAliasC481)->( Eof() )	 
				 
				 		//Registro C481
						cStringNF := cDelimit                                 		
						cStringNF += "C481" + cDelimit		  	 	
						cStringNF += AllTrim((cAliasC481)->C17_CODIGO) + cDelimit						
						cStringNF += Val2Str( (cAliasC481)->C7C_VLITEM, 16, 2 ) + cDelimit
						
						If (cAliasC481)->C7C_VLRBC > 0
							cStringNF += Val2Str( (cAliasC481)->C7C_VLRBC, 16, 2 ) + cDelimit
						Else
							cStringNF += "" + cDelimit
						EndIf
						
						If (cAliasC481)->C7C_ALIQ > 0
							cStringNF += Val2Str( (cAliasC481)->C7C_ALIQ, 8, 4 ) + cDelimit
						Else
							cStringNF += "" + cDelimit
						EndIf
						
						If (cAliasC481)->C7C_QTDBC > 0
							cStringNF += Val2Str( (cAliasC481)->C7C_QTDBC, 16, 3 ) + cDelimit
						Else
							cStringNF += "" + cDelimit	
						EndIF
						
						If (cAliasC481)->C7C_ALQQTD > 0
							cStringNF += Val2Str( (cAliasC481)->C7C_ALQQTD, 16, 4 ) + cDelimit 
						Else
							cStringNF += "" + cDelimit	
						EndIF
						
						cStringNF += Val2Str( (cAliasC481)->C7C_VL, 16, 2 ) + cDelimit	
						cStringNF += AllTrim((cAliasC481)->C1L_CODIGO) + cDelimit
						cStringNF += AllTrim((cAliasC481)->C1O_CODIGO) + cDelimit

				        cStringNF += CRLF  
							 
						//Conta os registros para totalizar no bloco 9
						TaFContBlc("C481",aTotRegC)				
				
						WrtStrTxt( nHdlTxt , @cStringNF )   
						
  						(cAliasC481)->(DbSkip())                              

                    EndDo
				 	lTemC7C := .T.
				EndIf
            
				//Geracao dos Filhos quando enviados de maneira consolidada
				C7D-> ( DbSetOrder( 1 ) )
				If (C7D-> ( DbSeek ( xFilial("C7D") + cID ) ) .And.  (cData485 != (cAliasC400)->C6G_DTMOV )) 
                 	cAliasC485 :=  GetNextAlias()    
 					cData485 := (cAliasC400)->C6G_DTMOV 
 					
					cQueryCons	:=	"SELECT C17.C17_CODIGO, C7D.C7D_VLITEM, C7D.C7D_VLRBC, C7D.C7D_ALIQ, C7D.C7D_QTDBC, C7D.C7D_ALQQTD, "
					cQueryCons	+=	" C7D.C7D_VL, C1L.C1L_CODIGO, C1O.C1O_CODIGO, C1O.C1O_FILIAL, C1L.C1L_FILIAL "
					
					cQueryCons	+=	"FROM " + RetSqlName( 'C7D' ) + " C7D " 
					cQueryCons  += " LEFT JOIN " + RetSqlName( 'C1O' ) + " C1O  ON ( C1O.C1O_FILIAL = '" + xFilial('C1O') + "' AND C1O.C1O_ID = C7D.C7D_CTA AND C1O.D_E_L_E_T_ = ' ' ) "
					cQueryCons  += " LEFT JOIN " + RetSqlName( 'C17' ) + " C17  ON ( C17.C17_FILIAL = '" + xFilial("C17") + "' AND C17.C17_ID = C7D.C7D_CST  AND C17.D_E_L_E_T_ = '' ) "
					cQueryCons  += " LEFT JOIN " + RetSqlName( 'C1L' ) + " C1L  ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID = C7D.C7D_IT  AND C1L.D_E_L_E_T_ = '' ) "
					
					cQueryCons	+=	"WHERE " 	
					cQueryCons	+=	" C7D.C7D_FILIAL ='" + xFilial('C7D') + "' AND " 
					cQueryCons	+=	" C7D.C7D_DTMOV ='" + cDataZ + "' AND " 
					cQueryCons	+=	" C7D.C7D_ID ='" + cID + "' AND " 
					cQueryCons	+=	" C7D.D_E_L_E_T_=' ' " 
					cQueryCons	+=	" ORDER BY "
					cQueryCons  +=  "	C17.C17_CODIGO "
					
					cQueryCons	:=	ChangeQuery( cQueryCons )
					dbUseArea( .T. , "TOPCONN" , TcGenQry( , , cQueryCons ) , cAliasC485 )
					  
					DbSelectArea( cAliasC485 )
				                     
					While !(cAliasC485)->( Eof() )	 
					
				 		//Registro C485
						cStringNF := cDelimit                                 		
						cStringNF += "C485" + cDelimit		  	 	
						cStringNF += AllTrim((cAliasC485)->C17_CODIGO) + cDelimit
						
						cStringNF += Val2Str( (cAliasC485)->C7D_VLITEM, 16, 2 ) + cDelimit 
						
						If (cAliasC485)->C7D_VLRBC > 0
							cStringNF += Val2Str( (cAliasC485)->C7D_VLRBC, 16, 2 ) + cDelimit
						Else
							cStringNF += "" + cDelimit
						EndIf
						
						If  (cAliasC485)->C7D_ALIQ > 0
							cStringNF += Val2Str( (cAliasC485)->C7D_ALIQ, 16, 4 ) + cDelimit
						Else
							cStringNF += "" + cDelimit
						EndIf 
                        
						If (cAliasC485)->C7D_QTDBC > 0
							cStringNF += Val2Str( (cAliasC485)->C7D_QTDBC, 16, 3 ) + cDelimit 
						Else
							cStringNF += "" + cDelimit
						EndIf	
						
						If (cAliasC485)->C7D_ALQQTD > 0
							cStringNF += Val2Str( (cAliasC485)->C7D_ALQQTD, 16, 2 ) + cDelimit 
						Else
							cStringNF += "" + cDelimit					
						EndIf	

						cStringNF += Val2Str( (cAliasC485)->C7D_VL, 16, 2 ) + cDelimit 																								

						cStringNF += AllTrim((cAliasC485)->C1L_CODIGO) + cDelimit
						cStringNF += AllTrim((cAliasC485)->C1O_CODIGO) + cDelimit

				        cStringNF += CRLF  
							 
						//Conta os registros para totalizar no bloco 9
						TaFContBlc("C485",aTotRegC)				
				
						WrtStrTxt( nHdlTxt , @cStringNF )   
						
  						(cAliasC485)->(DbSkip())                              

                    EndDo
				 	lTemC7D := .T.
				EndIf
								
				//Gero os valores quando nao se tratar do consolidado					 												 
				While !(cAliasC400)->( Eof() )	.And. cDataZ == (cAliasC400)->C6G_DTMOV .And. cItem == (cAliasC400)->C1L_CODIGO .And. cTrib  == (cAliasC400)->C3S_CODIGO .And. ; 
					cCst == (cAliasC400)->C17_CODIGO .And. nAliqPis == (cAliasC400)->C6K_ALQPRD .And. nAliqPisQt == (cAliasC400)->C6K_ALQQTD .And. ;
				 	cConta == (cAliasC400)->C1O_CODIGO 
					 	   				    
					A118GetTrib(@aTribIte, cAliasC400, "C400" )			    
				
					(cAliasC400)->(DbSkip())										
				EndDo	 			
		     
			    //Gera C481 por aqui se nao tiver dados na C7C
		    	If (cTrib == "06" .And. !lTemC7C)
                                                  
					cString += cDelimit
					cString += "C481" +cDelimit
								
					If C17->(MsSeek(xFilial()+aTribIte[12], .T.))
						cString += AllTrim(C17->C17_CODIGO) + cDelimit 	// 12 - CST_PIS	
					Else
						cString += "" + cDelimit		 					// 12 - CST_PIS	
					EndIf
										
					cString += Val2Str( aTribIte[31], 16, 2 ) + cDelimit // 03 - VL_ITEM					
					cString += Val2Str( aTribIte[13], 16, 2 ) + cDelimit // 04 - VL_BC_PIS
					cString += Val2Str( aTribIte[14], 8, 4 ) + cDelimit // 05 - ALIQ_PIS
                    
					If aTribIte[15] > 0
						cString += Val2Str( aTribIte[15], 16, 3 ) + cDelimit // 06 - QUANT_BC_PIS
					Else
						cString += "" + cDelimit // 06 - QUANT_BC_PIS					
					EndIf
					
					If aTribIte[16] > 0
						cString += Val2Str( aTribIte[16], 16, 4 ) + cDelimit // 07 - ALIQ_PIS_QUANT
                  Else
						cString += "" + cDelimit // 07 - ALIQ_PIS_QUANT                    
                  EndIf
                    
					cString += Val2Str( aTribIte[17], 16, 2 ) + cDelimit // 08 - VL_PIS
					cString += AllTrim(cItem) + cDelimit					// 09 - COD_ITEM
					cString += AllTrim(cConta) + cDelimit					// 10 - COD_CTA
					cString += CRLF
										
					//Conta os registros para totalizar no bloco 9
					TaFContBlc("C481",aTotRegC)

					WrtStrTxt( nHdlTxt , @cString ) 

					ZeraTrib(aTribIte)  				
	    	    Else

			    	//Gera C485 por aqui se nao tiver dados na C7D
			        If (!lTemC7D)
			                                          										
						cString += cDelimit
						cString += "C485" +cDelimit //01
						
						If C17->(MsSeek(xFilial()+aTribIte[18], .T.))
							cString += AllTrim(C17->C17_CODIGO) + cDelimit 	// 02 - CST_COFINS 
						Else
							cString += "" + cDelimit		 						// 18 - CST_COFINS 
						EndIf
							
						cString += Val2Str( aTribIte[32], 16, 2 ) + cDelimit // 03 - VL_ITEM
						cString += Val2Str( aTribIte[19], 16, 2 ) + cDelimit // 04 - VL_BC_COFINS	
						cString += Val2Str( aTribIte[20], 8, 4 ) + cDelimit //  05 - ALIQ_COFINS				
	                    
						If aTribIte[21] > 0
							cString += Val2Str( aTribIte[21], 16, 3 ) + cDelimit // 06 - QUANT_BC_COFINS
						Else
							cString += "" + cDelimit // 06 - QUANT_BC_COFINS
						EndIf
						
						If aTribIte[22] > 0
							cString += Val2Str( aTribIte[22], 16, 4 ) + cDelimit // 07 - ALIQ_COFINS_QUANT
	                    Else
							cString += "" + cDelimit // 07 - ALIQ_COFINS_QUANT
	                    EndIf
	                    
						cString += Val2Str( aTribIte[23], 16, 2 ) + cDelimit // 08 - VL_COFINS		
						
						cString += AllTrim(cItem) + cDelimit   // 09 - COD_ITEM
						cString += AllTrim(cConta) + cDelimit	//	10 - COD_CTA			
						cString += CRLF 
						
						//Conta os registros para totalizar no bloco 9
						TaFContBlc("C485",aTotRegC)
	
						WrtStrTxt( nHdlTxt , @cString ) 
	
						ZeraTrib(aTribIte)
					EndIf		
			    EndIf	  
			EndDo	     
	    	cData481 := ""
	    	cData485 := ""
	    EndDo	    	
	EndDo

	//Executo a gravacao dos processos referenciados.
	//RegC489PC                                      
	RegC489PC( aWizard, aFilSel, nHdlTxt, cIdC6F)

EndDo                
(cAliasC400)->(DbCloseArea())

Return  ( aTotRegC )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC490PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC490PC( aWizard, aFilSel, nHdlTxt, aTribIte , lGerC001,lAbreFil,cFilCNPJ)		

Local cAliasC490 := GetNextAlias()
Local cAliasC491 := GetNextAlias()
Local cAliasC495 := GetNextAlias()
Local cItem		 := "" 
Local cString 	 := ""
Local cDelimit 	 := "|" 
Local cDtIni     := ""
Local cDtFim	 := ""      
Local cId491     := ""
Local cId495     := ""
Local lTemC7C    := .F.
Local lTemC7D    := .F.

T118Qry(cAliasC490,0,aWizard,"C490")

While !(cAliasC490)->( Eof() )	 

	If !lGerC001
		
		cString += cDelimit
		cString += "C001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C001",aTotRegC)

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerC001 := .T.
		
	EndIf
	
	If !lAbreFil
	   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf	            

	cIdC6F  := (cAliasC490)->C6F_ID	
	cCodMod := (cAliasC490)->C01_CODIGO
	
	If cCodMod == "02"
		cString += cDelimit
		cString += "C490" + cDelimit	
		cString += AllTrim(Dt2Caract((cAliasC490)->C6I_DCINI02)) + cDelimit
		cString += AllTrim(Dt2Caract((cAliasC490)->C6I_DCFIM02)) + cDelimit
		cString += AllTrim(cCodMod) + cDelimit	
		cString += CRLF                     
		cDtIni   := (cAliasC490)->C6I_DCINI02
		cDtFim	 := (cAliasC490)->C6I_DCFIM02
    ElseIf cCodMod == "2D"
		cString += cDelimit
		cString += "C490" + cDelimit	
		cString += AllTrim(Dt2Caract((cAliasC490)->C6I_DCINI2D)) + cDelimit
		cString += AllTrim(Dt2Caract((cAliasC490)->C6I_DCFIM2D)) + cDelimit
		cString += AllTrim(cCodMod) + cDelimit	
		cString += CRLF    
		cDtIni   := (cAliasC490)->C6I_DCINI2D
		cDtFim	 := (cAliasC490)->C6I_DCFIM2D
    ElseIf cCodMod == "59"
		cString += cDelimit
		cString += "C490" + cDelimit	
		cString += AllTrim(Dt2Caract((cAliasC490)->C6I_DCINI59)) + cDelimit
		cString += AllTrim(Dt2Caract((cAliasC490)->C6I_DCFIM59)) + cDelimit
		cString += AllTrim(cCodMod) + cDelimit	
		cString += CRLF        
		cDtIni   := (cAliasC490)->C6I_DCINI59
		cDtFim	 := (cAliasC490)->C6I_DCFIM59
    EndIf 
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("C490",aTotRegC)

	WrtStrTxt( nHdlTxt , @cString ) 
    
	While !(cAliasC490)->( Eof() ) .And. cIdC6F == (cAliasC490)->C6F_ID .And. cCodMod == (cAliasC490)->C01_CODIGO
				
		cItem := (cAliasC490)->C6J_IT
		
		While !(cAliasC490)->( Eof() ) .And. cItem == (cAliasC490)->C6J_IT 
		   
			cTrib  := (cAliasC490)->C6K_CODTRI
			cCst   := (cAliasC490)->C6K_CST 
		    cConta := (cAliasC490)->C1O_CODIGO
		    cCFOP  := (cAliasC490)->C0Y_CODIGO
		    nAliq  := (cAliasC490)->C6K_ALQPRD		 

		//Caso tenha registros na C7C  gero o C491
	   		C7C-> ( DbSetOrder( 1 ) )
			If (C7C-> ( DbSeek ( xFilial("C7C") + cIdC6F ) ) .And. (cIdC6F != cId491))
    			cAliasC491 :=  GetNextAlias()
 			    		
		  //		cQueryCons	:=	"SELECT C17.C17_CODIGO, C7C.C7C_VLITEM, C7C.C7C_VLRBC, C7C.C7C_ALIQ, C7C.C7C_QTDBC, C7C.C7C_ALQQTD, "
		//		cQueryCons	+=	" C7C.C7C_VL, C7C.C7C_IT, C1O.C1O_CODIGO, C7C.C7C_ID "
		  
				cQueryCons	:=	"SELECT C17.C17_CODIGO, SUM(C7C.C7C_VLITEM) C7C_VLITEM, SUM(C7C.C7C_VLRBC) C7C_VLRBC, C7C.C7C_ALIQ, "
				cQueryCons	+=	" SUM(C7C.C7C_QTDBC) C7C_QTDBC, SUM(C7C.C7C_ALQQTD) C7C_ALQQTD, SUM(C7C.C7C_VL) C7C_VL, "
				cQueryCons	+=	" C1L.C1L_CODIGO,C1O.C1O_CODIGO, C7C.C7C_ID, C0Y.C0Y_CODIGO, C1O.C1O_FILIAL, C1L.C1L_FILIAL "		
				cQueryCons	+=	"FROM " + RetSqlName( 'C7C' ) + " C7C " 
				cQueryCons	+=	"LEFT JOIN " + RetSqlName( 'C6G' ) + " C6G  ON ( C6G.C6G_FILIAL = '" + xFilial('C1O') + "' AND C6G.C6G_ID = C7C.C7C_ID AND C6G.C6G_DTMOV = C7C.C7C_DTMOV	AND C6G.D_E_L_E_T_ = '' )  
				cQueryCons  += " LEFT JOIN " + RetSqlName( 'C1O' ) + " C1O  ON ( C1O.C1O_FILIAL = '" + xFilial('C1O') + "' AND C1O.C1O_ID = C7C.C7C_CTA AND C1O.D_E_L_E_T_ = ' ' ) "
				cQueryCons  += " LEFT JOIN " + RetSqlName( 'C17' ) + " C17  ON ( C17.C17_FILIAL = '" + xFilial("C17") + "' AND C17.C17_ID = C7C.C7C_CST  AND C17.D_E_L_E_T_ = '' ) "
				cQueryCons  += " LEFT JOIN " + RetSqlName( 'C0Y' ) + " C0Y  ON ( C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID  = C7C.C7C_CFOP AND C0Y.D_E_L_E_T_ = '' ) "		
				cQueryCons  += " LEFT JOIN " + RetSqlName( 'C1L' ) + " C1L  ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID  = C7C.C7C_IT AND C0Y.D_E_L_E_T_ = '' ) "		
				
				cQueryCons	+=	"WHERE " 	
				cQueryCons	+=	" C7C.C7C_FILIAL ='" + xFilial('C7C') + "' AND " 
				cQueryCons	+=	" C7C.C7C_DTMOV >='" + cDtIni + "' AND  C7C.C7C_DTMOV <='" + cDtFim + "' AND "
				cQueryCons	+=	" C7C.C7C_ID ='" + cIdC6F + "' AND " 
				cQueryCons	+=	" C7C.D_E_L_E_T_=' ' " 
				cQueryCons	+=	" GROUP BY C17.C17_CODIGO, C7C.C7C_ALIQ, C1L.C1L_CODIGO, C1O.C1O_CODIGO, C7C.C7C_ID, C0Y.C0Y_CODIGO, C1O.C1O_FILIAL, C1L.C1L_FILIAL "
				cQueryCons  +=  " ORDER BY 	C17.C17_CODIGO "                                                      
				
				
				cQueryCons	:=	ChangeQuery( cQueryCons )
				dbUseArea( .T. , "TOPCONN" , TcGenQry( , , cQueryCons ) , cAliasC491 )
				  
				DbSelectArea( cAliasC491 )
			                     
				While !(cAliasC491)->( Eof() )	 
			 
			 		//Registro C491
					cStringNF := cDelimit                                 		
					cStringNF += "C491" + cDelimit		  	 	
					cStringNF += AllTrim(C1L_CODIGO) + cDelimit
					cStringNF += AllTrim((cAliasC491)->C17_CODIGO) + cDelimit
					cStringNF += AllTrim((cAliasC491)->C0Y_CODIGO) + cDelimit 										
					cStringNF += Val2Str( (cAliasC491)->C7C_VLITEM, 16, 2 ) + cDelimit 
					cStringNF += Val2Str( (cAliasC491)->C7C_VLRBC, 16, 2 ) + cDelimit 
					cStringNF += Val2Str( (cAliasC491)->C7C_ALIQ, 8, 4 ) + cDelimit 
					
					If (cAliasC491)->C7C_QTDBC > 0				
						cStringNF += Val2Str( (cAliasC491)->C7C_QTDBC, 16, 3 ) + cDelimit 
					Else
						cStringNF += "" + cDelimit 						
					EndIF
					
					If (cAliasC491)->C7C_ALQQTD > 0
						cStringNF += Val2Str( (cAliasC491)->C7C_ALQQTD, 16, 4 ) + cDelimit 
					Else
						cStringNF += "" + cDelimit 											
					EndIf	
											
					cStringNF += Val2Str( (cAliasC491)->C7C_VL, 16, 2 ) + cDelimit 
					cStringNF += AllTrim(C1O_CODIGO) + cDelimit
			        cStringNF += CRLF  
						 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Conta os registros para totalizar no bloco 9³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TaFContBlc("C491",aTotRegC)				
			
					WrtStrTxt( nHdlTxt , @cStringNF )   
					
					cId491 := (cAliasC491)->C7C_ID					
  					(cAliasC491)->(DbSkip())                              
                   

				EndDo
			 	lTemC7C := .T.
			EndIf
             
			//Caso tenha registros na C7D  gero o C495
  			C7D-> ( DbSetOrder( 1 ) )
			If (C7D-> ( DbSeek ( xFilial("C7D") + cIdC6F ) )  .And. (cIdC6F != cId495)) 
   				cAliasC495 :=  GetNextAlias()    
 					
			 //	cQueryCons	:=	"SELECT C17.C17_CODIGO, C7D.C7D_VLITEM, C7D.C7D_VLRBC, C7D.C7D_ALIQ, C7D.C7D_QTDBC, C7D.C7D_ALQQTD, "
			 //	cQueryCons	+=	" C7D.C7D_VL, C7D.C7D_IT, C1O.C1O_CODIGO, C7D.C7D_ID " 
				cQueryCons	:=	"SELECT C17.C17_CODIGO, SUM(C7D.C7D_VLITEM) C7D_VLITEM, SUM(C7D.C7D_VLRBC) C7D_VLRBC, C7D.C7D_ALIQ, "
				cQueryCons	+=	" SUM(C7D.C7D_QTDBC) C7D_QTDBC, SUM(C7D.C7D_ALQQTD) C7D_ALQQTD, SUM(C7D.C7D_VL) C7D_VL,"
				cQueryCons	+=	" C1L.C1L_CODIGO,C1O.C1O_CODIGO, C7D.C7D_ID, C0Y.C0Y_CODIGO, C1O.C1O_FILIAL, C1L.C1L_FILIAL "		
				
				cQueryCons	+=	"FROM " + RetSqlName( 'C7D' ) + " C7D " 
				cQueryCons  += " LEFT JOIN " + RetSqlName( 'C1O' ) + " C1O  ON ( C1O.C1O_FILIAL = '" + xFilial('C1O') + "' AND C1O.C1O_ID = C7D.C7D_CTA AND C1O.D_E_L_E_T_ = ' ' ) "
				cQueryCons  += " LEFT JOIN " + RetSqlName( 'C17' ) + " C17  ON ( C17.C17_FILIAL = '" + xFilial("C17") + "' AND C17.C17_ID = C7D.C7D_CST  AND C17.D_E_L_E_T_ = '' ) "
				cQueryCons  += " LEFT JOIN " + RetSqlName( 'C0Y' ) + " C0Y  ON ( C0Y.C0Y_FILIAL = '" + xFilial("C0Y") + "' AND C0Y.C0Y_ID  = C7D.C7D_CFOP AND C0Y.D_E_L_E_T_ = '' ) "		
				cQueryCons  += " LEFT JOIN " + RetSqlName( 'C1L' ) + " C1L  ON ( C1L.C1L_FILIAL = '" + xFilial("C1L") + "' AND C1L.C1L_ID  = C7D.C7D_IT AND C0Y.D_E_L_E_T_ = '' ) "		
				
				cQueryCons	+=	"WHERE " 	
				cQueryCons	+=	" C7D.C7D_FILIAL ='" + xFilial('C7D') + "' AND " 
				cQueryCons	+=	" C7D.C7D_DTMOV >='" + cDtIni + "' AND  C7D.C7D_DTMOV <='" + cDtFim + "' AND " 
				cQueryCons	+=	" C7D.C7D_ID ='" + cIdC6F + "' AND " 
				cQueryCons	+=	" C7D.D_E_L_E_T_=' ' " 
				cQueryCons	+=	" GROUP BY C17.C17_CODIGO, C7D.C7D_ALIQ, C1L.C1L_CODIGO, C1O.C1O_CODIGO, C7D.C7D_ID, C0Y.C0Y_CODIGO, C1O.C1O_FILIAL, C1L.C1L_FILIAL "
				cQueryCons  +=  " ORDER BY 	C17.C17_CODIGO "                                                      
				
				cQueryCons	:=	ChangeQuery( cQueryCons )
				dbUseArea( .T. , "TOPCONN" , TcGenQry( , , cQueryCons ) , cAliasC495 )
				  
				DbSelectArea( cAliasC495 )
			                     
				While !(cAliasC495)->( Eof() )	 
				
			 		//Registro C495
					cStringNF := cDelimit                                 		
					cStringNF += "C495" + cDelimit		  	 	
					cStringNF += AllTrim(C1L_CODIGO) + cDelimit
					cStringNF += AllTrim((cAliasC495)->C17_CODIGO) + cDelimit
					cStringNF += AllTrim((cAliasC495)->C0Y_CODIGO) + cDelimit
										
					cStringNF += Val2Str( (cAliasC495)->C7D_VLITEM, 16, 2 ) + cDelimit 
					cStringNF += Val2Str( (cAliasC495)->C7D_VLRBC, 16, 2 ) + cDelimit 
					cStringNF += Val2Str( (cAliasC495)->C7D_ALIQ, 8, 4 ) + cDelimit 

					If (cAliasC495)->C7D_QTDBC > 0
						cStringNF += Val2Str( (cAliasC495)->C7D_QTDBC, 16, 3 ) + cDelimit 										
					Else
						cStringNF += "" + cDelimit 															
					EndIf
					
					If (cAliasC495)->C7D_ALQQTD > 0
						cStringNF += Val2Str( (cAliasC495)->C7D_ALQQTD, 16, 4 ) + cDelimit 
					Else
						cStringNF += "" + cDelimit 																				
					EndIf                    

					cStringNF += Val2Str( (cAliasC495)->C7D_VL, 16, 2 ) + cDelimit 										
					
					cStringNF += AllTrim(C1O_CODIGO) + cDelimit

			        cStringNF += CRLF  
						 
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Conta os registros para totalizar no bloco 9³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TaFContBlc("C495",aTotRegC)				
			
					WrtStrTxt( nHdlTxt , @cStringNF )   
					
					cId495 := (cAliasC495)->C7D_ID
  					(cAliasC495)->(DbSkip())                              

                    EndDo
			 	lTemC7D := .T.
			EndIf
                        
                   
		
			//VALOR TOTAL DOS ITENS
			aTribIte[29] += (cAliasC490)->C6J_VLRITE              
					
			While !(cAliasC490)->( Eof() )	.And. cItem  == (cAliasC490)->C6J_IT 	  .And.;
												  cTrib  == (cAliasC490)->C6K_CODTRI 	  .And.;
												  cCst   == (cAliasC490)->C6K_CST 	  .And.;
												  cConta == (cAliasC490)->C1O_CODIGO .And.;
												  cCFOP  == (cAliasC490)->C0Y_CODIGO .And.;     
												  nAliq	 == (cAliasC490)->C6K_ALQPRD 												   		
			    			    
			    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Funcao que busca as informacoes de tributos por item             ³
				//³da NF                                                            ³
				//³                                                                 ³
				//³aTribIte - Retorna os valores por Item - zero o array a cada item³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				A118GetTrib(@aTribIte, cAliasC490, "C400" )			    
				
				(cAliasC490)->(DbSkip())
				
			EndDo	 			
		    
	    	If ((cTrib == "000006") .And. 	(!lTemC7C))
				
				cString += cDelimit
				cString += "C491" + cDelimit
				cString += Alltrim(Posicione("C1L",3,xFilial("C1L")+AllTrim(cItem),"C1L_CODIGO")) + cDelimit
    			
    			If C17->(MsSeek(xFilial()+cCst, .T.))
					cString += AllTrim(C17->C17_CODIGO) + cDelimit 		// 12 - CST_PIS	
				Else
					cString += "" + cDelimit 					// 12 - CST_PIS	
				EndIf
    			
				cString += AllTrim(cCFOP) + cDelimit 
				
				cString += Val2Str( aTribIte[29], 16, 2 ) + cDelimit 
				cString += Val2Str( aTribIte[13], 16, 2 ) + cDelimit 
				cString += Val2Str( aTribIte[14], 8, 4 ) + cDelimit 

				If aTribIte[15] > 0
					cString += Val2Str( aTribIte[15], 16, 3 ) + cDelimit 
				Else
					cString += "" + cDelimit 				
				EndIf
				
				If aTribIte[16] > 0
					cString += Val2Str( aTribIte[16], 16, 4 ) + cDelimit 
                Else
					cString += "" + cDelimit 				                
                EndIf
                
				cString += Val2Str( aTribIte[17], 16, 2 ) + cDelimit 																
				cString += AllTrim(cConta) + cDelimit								
				cString += CRLF
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C491",aTotRegC)	

				WrtStrTxt( nHdlTxt , @cString )
				
				ZeraTrib(aTribIte)

    	    Else
    	    	If (!lTemC7D)
					cString += cDelimit
					cString += "C495" + cDelimit
					cString += Alltrim(Posicione("C1L",3,xFilial("C1L")+AllTrim(cItem),"C1L_CODIGO")) + cDelimit
	    			
	    			If C17->(MsSeek(xFilial()+cCst, .T.))
						cString += AllTrim(C17->C17_CODIGO) + cDelimit 	// 18 - CST_COFINS
					Else
						cString += "" + cDelimit        					// 18 - CST_COFINS
					EndIf
	    			
					cString += AllTrim(cCFOP) + cDelimit
					cString += Val2Str( aTribIte[29], 16, 2 ) + cDelimit 
					cString += Val2Str( aTribIte[19], 16, 2 ) + cDelimit 
					cString += Val2Str( aTribIte[20], 8, 4 ) + cDelimit 
	
					If aTribIte[21] > 0
						cString += Val2Str( aTribIte[21], 16, 3 ) + cDelimit 
					Else
						cString += "" + cDelimit 				
					EndIf
					
					If aTribIte[22] > 0
						cString += Val2Str( aTribIte[22], 16, 4 ) + cDelimit 
	                Else
						cString += "" + cDelimit 				                
	                EndIf
                
					cString += Val2Str( aTribIte[23], 16, 2 ) + cDelimit 																
					cString += AllTrim(cConta) + cDelimit								
					cString += CRLF  
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Conta os registros para totalizar no bloco 9³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TaFContBlc("C495",aTotRegC)				
					
					WrtStrTxt( nHdlTxt , @cString )
	
					ZeraTrib(aTribIte)	
			    EndIf 
			EndIf		    
		EndDo	     
	EndDo	   		    		

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executo a gravacao dos processos referenciados.³
	//³RegC499PC                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegC499PC( aWizard, aFilSel, nHdlTxt, cIdC6F )
    
EndDo                
(cAliasC490)->(DbCloseArea())

Return  ( aTotRegC )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC380PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC380PC( aWizard, aFilSel, nHdlTxt , aTribIte , lGerC001,lAbreFil,cFilCNPJ)		

Local cAliasC380 := GetNextAlias()
Local cItem		:= ""
Local cTrib		:= ""
Local nAliq		:= 0
Local cCst 		:= ""  
Local cStringNF := ""
Local cStringIT := "" 
Local cDelimit  := "|"
Local cString	:= ""
Local nY,nX 	:= 0
Local aC381   := {}
Local aC385   := {}
Local nTamDoc	:= 0

Local lGrava 	:= .F.
Local cItemC380 := "" 

T118Qry(cAliasC380,0,aWizard,"C380")

If !(cAliasC380)->( Eof() )    

	If !lGerC001
		
		cString += cDelimit
		cString += "C001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C001",aTotRegC)				

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerC001 := .T.
		
	EndIf 
	
	If !lAbreFil
	   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf	
	
	nTamDoc := Len( AllTrim( ( cAliasC380 )->DOCINI ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro C380³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
	cStringNF += cDelimit
	cStringNF += "C380" + cDelimit 
	cStringNF += "02" + cDelimit     
	cStringNF += AllTrim(Dt2Caract((cAliasC380)->DTINI))    + cDelimit  					//DT_DOC_INI
	cStringNF += AllTrim(Dt2Caract((cAliasC380)->DTFIM))    + cDelimit  					//DT_DOC_FIN
	cStringNF += SubStr( AllTrim( ( cAliasC380 )->DOCINI ) , nTamDoc - 5 , 6 )   + cDelimit	//NUM_DOC_INI
	cStringNF += SubStr( AllTrim( ( cAliasC380 )->DOCFIM ) , nTamDoc - 5 , 6 )   + cDelimit	//NUM_DOC_FIN
	cStringNF += Val2Str( (cAliasC380)->VALTOT, 16, 2 ) + cDelimit 																
	cStringNF += Val2Str( (cAliasC380)->VALCANC, 16, 2 ) + cDelimit 																
	cStringNF += CRLF
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("C380",aTotRegC)				

	WrtStrTxt( nHdlTxt , @cStringNF )	

EndIf

While !(cAliasC380)->( Eof() )
	
	lGrava := .T.	    
    	     
	cTrib := (cAliasC380)->C20_CHVNF	 
	
	While !(cAliasC380)->( Eof() )	.And. cTrib == (cAliasC380)->C20_CHVNF	 	
		
		//Verifica se as Notas sao do Tipo Notas Fiscais Canceladas/   
		//Cancelada Extemporaneo/ NFe Denegada Inutilizada Nao Devem   
		//ser gerados Filhos                                           	    	
	    lNfCanc := (cAliasC380)->C02_CODIGO == "02" .Or. (cAliasC380)->C02_CODIGO == "03" .Or. ;
				   (cAliasC380)->C02_CODIGO == "04" .Or. (cAliasC380)->C02_CODIGO == "05"
		
		cCst := (cAliasC380)->C35_CST
		nAliq := (cAliasC380)->C35_ALIQ	
		cItem := (cAliasC380)->C30_CODITE 	 

		While !(cAliasC380)->( Eof() )	.And. cItem == (cAliasC380)->C30_CODITE
		        	
			If !lNfCanc
			
				//Populo Array com dados do Item da NF que sera processado			
			cItemC380 := (cAliasC380)->(C1L_CODIGO) 
			cConta    := (cAliasC380)->C1O_CODIGO 
			
			EndIf
			
			cCst := (cAliasC380)->C35_CST
			nAliq := (cAliasC380)->C35_ALIQ	
			cItem := (cAliasC380)->C30_CODITE					
				        		    			            		
			If !lNfCanc	
				//Funcao que busca as informacoes de tributos por item             
				//da NF                                                                                                                             
				//aTribIte - Retorna os valores por Item - zero o array a cada item
				A118GetTrib(@aTribIte, cAliasC380, "C100" )			    
								
				aTribIte[29] := (cAliasC380)->C30_TOTAL   

			EndIf						    					 
			
			//PIS	
			If (cAliasC380)->C3S_CODIGO == "06"
					
				If !Empty( aTribIte[12] ) .And. C17->(MsSeek(xFilial("C17")+aTribIte[12]))
					cCstC381 := AllTrim(C17->C17_CODIGO) 
				Else
					cCstC381 := "" 			 				
				EndIf 			
					
				nPosC381 := aScan( aC381, { |x| x[2] + x[3] + x[6] + x[8] == cCstC381 +  AllTrim(cItemC380) + Val2Str( aTribIte[14], 8, 4 ) + Val2Str( aTribIte[16], 16, 4 ) } ) 
				
				If  nPosC381 <= 0								
					Aadd( aC381, Array( 10 ) )			
					aC381[Len(aC381)][1] := "C381" 								//REG						
					aC381[Len(aC381)][2] := cCstC381							//CST_PIS											
					aC381[Len(aC381)][3] := AllTrim(cItemC380)				//COD_ITEM 						
					aC381[Len(aC381)][6] := Val2Str( aTribIte[14], 8, 4 )   //ALIQ_PIS
					aC381[Len(aC381)][8] := Val2Str( aTribIte[16], 16, 4 )  //ALIQ_PIS_QUANT
					aC381[Len(aC381)][10] := AllTrim(cConta) 				    //COD_CTA
					
					aC381[Len(aC381)][4] := aTribIte[29]	//VL_ITEM																
					aC381[Len(aC381)][5] := aTribIte[13]	//VL_BC_PIS
						aC381[Len(aC381)][7] := Iif(aTribIte[21]==0,"",aTribIte[15])	//QUANT_BC_PIS
				 	aC381[Len(aC381)][9] := aTribIte[17] //VL_PIS					
				Else			
					aC381[nPosC381][4] += aTribIte[29]	//VL_ITEM																
					aC381[nPosC381][5] += aTribIte[13]	//VL_BC_PIS																
					aC381[nPosC381][7] += Iif(aTribIte[21]==0,"",aTribIte[15])	//QUANT_BC_PIS  																							
				 	aC381[nPosC381][9] += aTribIte[17] //VL_PIS	
				EndIf																			
			
			//COFINS				
			ElseIf (cAliasC380)->C3S_CODIGO == "07"				

				If !Empty( aTribIte[18] ) .And. C17->(MsSeek(xFilial("C17")+aTribIte[18]))
					cCstC385 := AllTrim(C17->C17_CODIGO)  //CST_COFINS
				Else
					cCstC385 := "" 			 				//CST COFINS
				EndIf 	
				
				nPosC385 := aScan( aC385, { |x| x[2] + x[3] + x[6] + x[8] == cCstC385 +  AllTrim(cItemC380) + Val2Str( aTribIte[20], 8, 4 ) + Val2Str( aTribIte[22], 16, 4 ) } )				
	                                                             
				If 	nPosC385 <= 0
				
					Aadd( aC385, Array( 10 ) )			
					aC385[Len(aC385)][1] := "C385" 								//REG				
					aC385[Len(aC385)][2] := cCstC385							//CST_COFINS				                                                             			
					aC385[Len(aC385)][3] := AllTrim(cItemC380)    				//COD_ITEM					
					aC385[Len(aC385)][6] := Val2Str( aTribIte[20], 8, 4 )		//ALIQ_COFINS
					aC385[Len(aC385)][8] := Val2Str( aTribIte[22], 16, 4 )		//ALIQ_COFINS_QUANT
					aC385[Len(aC385)][10] := AllTrim(cConta)					//COD_CTAS
										 
					aC385[Len(aC385)][4] := aTribIte[29]						//VL_ITEM 																
					aC385[Len(aC385)][5] := aTribIte[19] 						//VL_BC_COFINS
					aC385[Len(aC385)][7] := Iif(aTribIte[21]==0,"",aTribIte[21])//QUANT_BC_COFINS
					aC385[Len(aC385)][9] := aTribIte[23]						//VL_COFINS 
				Else
					aC385[nPosC385][4] += aTribIte[29]							//VL_ITEM 																
					aC385[nPosC385][5] += aTribIte[19] 							//VL_BC_COFINS
					aC385[nPosC385][7] += Iif(aTribIte[21]==0,"",aTribIte[21]) 	//QUANT_BC_COFINS						
					aC385[nPosC385][9] += aTribIte[23]							//VL_COFINS				
				EndIf									
			EndIf
			
			ZeraTrib(aTribIte)
			(cAliasC380)->(DbSkip())	
		EndDo
    EndDo
	
	/*If Len( aC381 ) > 0
		cStringIT := cDelimit
		For nY := 1 To Len( aC381 )       
			For nx := 1 To Len( aC381[nY] )
				If nX == 4 .Or. nX == 5 .Or. nX == 9
					cStringIT += Val2Str( aC381[nY][nx], 16, 2 ) + cDelimit  
				ElseIf nX == 7
					cStringIT += Val2Str( aC381[nY][nx], 16, 3 ) + cDelimit
				Else			
					cStringIT += Alltrim( aC381[nY][nx] ) + cDelimit
				EndIf								
			Next							
			cStringIT += CRLF	
			
			//REGISTRO C381: DETALHAMENTO DA CONSOLIDACAO / PIS/PASEP
			WrtStrTxt( nHdlTxt , @cStringIT )
	
			//Conta os registros para totalizar no bloco 9
			TaFContBlc("C381",aTotRegC)
		
			cStringIT := cDelimit     			
		Next
	EndIf
	
	If Len( aC385 ) > 0
		cStringIT := cDelimit
		For nY := 1 To Len( aC385 )       
			For nx := 1 To Len( aC385[nY] )
				If nX == 4 .Or. nX == 5 .Or. nX == 9
					cStringIT += Val2Str( aC385[nY][nx], 16, 2 ) + cDelimit  
				ElseIf nX == 7
					cStringIT += Val2Str( aC385[nY][nx], 16, 3 ) + cDelimit
				Else			
					cStringIT += Alltrim( aC385[nY][nx] ) + cDelimit
				EndIf								
			Next							
			cStringIT += CRLF	
			
			//REGISTRO C381: DETALHAMENTO DA CONSOLIDACAO / PIS/PASEP
			WrtStrTxt( nHdlTxt , @cStringIT )
	
			//Conta os registros para totalizar no bloco 9
			TaFContBlc("C385",aTotRegC)
		
			cStringIT := cDelimit     			
		Next
	EndIf*/
	
	//aC381 := {}
				    
EndDo

If Len( aC381 ) > 0
	cStringIT := cDelimit
	For nY := 1 To Len( aC381 )       
		For nx := 1 To Len( aC381[nY] )
			If nX == 4 .Or. nX == 5 .Or. nX == 9
				cStringIT += Val2Str( aC381[nY][nx], 16, 2 ) + cDelimit  
			ElseIf nX == 7
				cStringIT += Val2Str( aC381[nY][nx], 16, 3 ) + cDelimit
			Elseif nX == 8
				cStringIT += IIF( aC381[nY][nx]=="0,0000" , "" , aC381[nY][nx] ) + cDelimit
			Else			
				cStringIT += Alltrim( aC381[nY][nx] ) + cDelimit
			EndIf								
		Next							
		cStringIT += CRLF	
		
		//REGISTRO C381: DETALHAMENTO DA CONSOLIDACAO / PIS/PASEP
		WrtStrTxt( nHdlTxt , @cStringIT )

		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C381",aTotRegC)
	
		cStringIT := cDelimit
	Next
EndIf

If Len( aC385 ) > 0
	cStringIT := cDelimit
	For nY := 1 To Len( aC385 )       
		For nx := 1 To Len( aC385[nY] )
			If nX == 4 .Or. nX == 5 .Or. nX == 9
				cStringIT += Val2Str( aC385[nY][nx], 16, 2 ) + cDelimit  
			ElseIf nX == 7
				cStringIT += Val2Str( aC385[nY][nx], 16, 3 ) + cDelimit
			Elseif nX == 8
				cStringIT += IIF( aC385[nY][nx]=="0,0000" , "" , aC385[nY][nx] ) + cDelimit
			Else			
				cStringIT += Alltrim( aC385[nY][nx] ) + cDelimit
			EndIf								
		Next							
		cStringIT += CRLF	
		
		//REGISTRO C381: DETALHAMENTO DA CONSOLIDACAO / PIS/PASEP
		WrtStrTxt( nHdlTxt , @cStringIT )

		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C385",aTotRegC)
	
		cStringIT := cDelimit
	Next
EndIf

Return  ( aTotRegC )  
 
//-------------------------------------------------------------------
/*/{Protheus.doc} RegC395PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC395PC( aWizard, aFilSel, nHdlTxt, aTribIte, lGerC001,lAbreFil,cFilCNPJ)		

Local cChvNF      := "" 
Local cAliasC395  := GetNextAlias() 
Local cConta  	  := ""
Local cItem		  := ""
Local cString	  := ""
Local cDelimit    := "|"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registros C395 e C396³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
T118Qry(cAliasC395,0,aWizard,"C395")

While !(cAliasC395)->( Eof() )	

	If !lGerC001
		
		cString += cDelimit
		cString += "C001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C001",aTotRegC)				

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerC001 := .T.
		
	EndIf
	
	If !lAbreFil
	   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf	    

	cChvNf := (cAliasC395)->C20_CHVNF
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava Registro C395³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    GrvC395( aWizard, aFilSel, nHdlTxt, cAliasC395 )
	
	While !(cAliasC395)->( Eof() )	.And. cChvNf == (cAliasC395)->C20_CHVNF 	    	    										   		                                                                                              		   				
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Populo Array com dados do Item da NF que sera processado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		cString += cDelimit
		cString += "C396" + cDelimit
		cString += AllTrim((cAliasC395)->( C1L_CODIGO ) 	  )	+ cDelimit
		
		cString += Val2Str( (cAliasC395)->C30_VLRITE, 16, 2 ) + cDelimit 			
		cString += Val2Str( (cAliasC395)->C30_VLDESC, 16, 2 ) + cDelimit 			
			
		cString += Alltrim( (cAliasC395)->C1N_CODNAT )	+ cDelimit
		
		cConta  := AllTrim( (cAliasC395)->C1O_CODIGO )
		cItem   := (cAliasC395)->C30_NUMITE 	
																			
		While !(cAliasC395)->( Eof() )	.And. cChvNf == (cAliasC395)->C20_CHVNF .And. cItem == (cAliasC395)->C30_NUMITE
		        		    		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Funcao que busca as informacoes de tributos por item             ³
			//³da NF                                                            ³
			//³                                                                 ³
			//³aTribIte - Retorna os valores por Item - zero o array a cada item³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			A118GetTrib(@aTribIte, cAliasC395, "C100" )			    
			
			(cAliasC395)->(DbSkip())
		EndDo	 
		
		If C17->(MsSeek(xFilial()+aTribIte[12], .T.))
			cString += AllTrim(C17->C17_CODIGO) + cDelimit			// 12 - CST_PIS	
		Else
			cString += "" + cDelimit					// 12 - CST_PIS	
		EndIf
		
		cString += Val2Str( aTribIte[13], 16, 2 ) + cDelimit 			
		cString += Val2Str( aTribIte[14], 8, 4 ) + cDelimit 			
		cString += Val2Str( aTribIte[17], 16, 2 ) + cDelimit 							
		
		If C17->(MsSeek(xFilial()+aTribIte[18], .T.))
			cString += AllTrim(C17->C17_CODIGO) + cDelimit			// 18 - CST_COFINS	
		Else
			cString += "" + cDelimit							// 18 - CST_COFINS	
		EndIf

		cString += Val2Str( aTribIte[19], 16, 2 ) + cDelimit 			
		cString += Val2Str( aTribIte[20], 8, 4 ) + cDelimit 			
		cString += Val2Str( aTribIte[23], 16, 2 ) + cDelimit 

		cString += AllTrim(cConta) + cDelimit
		cString += CRLF			
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C396",aTotRegC)				

		WrtStrTxt( nHdlTxt , @cString ) 
		
		ZeraTrib(aTribIte)
    
    EndDo	    
EndDo                
(cAliasC395)->(DbCloseArea())

Return  ( aTotRegC )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC500PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC500PC( aWizard, aFilSel, nHdlTxt, aTribIte, lGerC001,lAbreFil,cFilCNPJ)		

Local cAliasC500 := GetNextAlias()
Local cDtEmiss	:= ""
Local cDtEntSai	:= ""
Local cChvNf	:= ""
Local lNfCanc	:= .F.

Local cStringNF := ""
Local cStringIT := ""
Local cString	:= "" 
Local cDelimit  := "|" 

Local cCodIte 	:= ""
Local cConta 	:= ""
Local cCst 		:= ""
Local nAliq 	:= 0 
Local cTrib 	:= "" 
Local nValIte 	:= 0
Local cNatBC  	:= "" 
Local nTotItem	:= 0

T118Qry(cAliasC500,0,aWizard,"C500")

While !(cAliasC500)->( Eof() )	 

	If !lGerC001
		
		cString += cDelimit
		cString += "C001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C001",aTotRegC)				

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerC001 := .T.
		
	EndIf
	
	If !lAbreFil
	   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizo a Chave da NF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChvNF := (cAliasC500)->C20_CHVNF  
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se as Notas sao do Tipo Notas Fiscais Canceladas/   |
	//³Cancelada Extemporaneo/ NFe Denegada Inutilizada Nao Devem   ³
	//|ser gerados Filhos                                           |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    	
    lNfCanc := (cAliasC500)->C02_CODIGO == "02" .Or. (cAliasC500)->C02_CODIGO == "03" .Or. ;
			   (cAliasC500)->C02_CODIGO == "04" .Or. (cAliasC500)->C02_CODIGO == "05"		     			
			   	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Trato Campos de Data para Geracao dos Registros³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cDtEmiss  := Right( (cAliasC500)->C20_DTDOC, 2 ) + SubStr( (cAliasC500)->C20_DTDOC, 5, 2 ) + Left( (cAliasC500)->C20_DTDOC, 4 )
	cDtEntSai := Right( (cAliasC500)->C20_DTES, 2 ) + SubStr( (cAliasC500)->C20_DTES, 5, 2 ) + Left( (cAliasC500)->C20_DTES, 4 )				   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Populo Array com os Dados da NF que sera processada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStringNf += cDelimit
	cStringNF += "C500" + cDelimit
	cStringNf += AllTrim((cAliasC500)->C1H_CODPAR ) + cDelimit
	cStringNf += AllTrim((cAliasC500)->C01_CODIGO ) + cDelimit
	cStringNf += AllTrim((cAliasC500)->C02_CODIGO ) + cDelimit
	cStringNf += AllTrim((cAliasC500)->C20_SERIE  ) + cDelimit
	cStringNf += AllTrim((cAliasC500)->C20_SUBSER ) + cDelimit
	cStringNf += AllTrim((cAliasC500)->C20_NUMDOC ) + cDelimit
	cStringNf += AllTrim(cDtEmiss  ) + cDelimit
	cStringNf += AllTrim(cDtEntSai ) + cDelimit
	cStringNF += Val2Str( (cAliasC500)->C20_VLDOC, 16, 2 ) + cDelimit 			
	cStringNF += Val2Str( (cAliasC500)->C20_VLICM, 16, 2 ) + cDelimit 				
	cStringNf += AllTrim((cAliasC500)->C3Q_CODINF) + cDelimit	
	cStringNF += Val2Str( (cAliasC500)->C20_VLPIS, 16, 2 ) + cDelimit 			
	cStringNF += Val2Str( (cAliasC500)->C20_VLCOF, 16, 2 ) + cDelimit 				
	cStringNF += CRLF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Conta os registros para totalizar no bloco 9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TaFContBlc("C500",aTotRegC)				

	WrtStrTxt( nHdlTxt , @cStringNF ) 
	
	While !(cAliasC500)->( Eof() )	.And. cChvNF == (cAliasC500)->C20_CHVNF 	    	    										   		                                                                                              		   				
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Populo Array com dados do Item da NF que sera processado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCodIte := AllTrim((cAliasC500)->( C1L_CODIGO ) )
		cConta  := AllTrim((cAliasC500)->C1O_CODIGO)
		cCst 	:= AllTrim((cAliasC500)->C35_CST)
		cNatBC  := AllTrim((cAliasC500)->C11_CODIGO) 
		cTrib   := AllTrim((cAliasC500)->C3S_CODIGO) 
				
		nValIte := (cAliasC500)->C30_VLRITE 
		nAliq   := (cAliasC500)->C35_ALIQ
																			
		While !(cAliasC500)->( Eof() )	.And. cChvNF	 ==  AllTrim((cAliasC500)->C20_CHVNF)  .And.;
											  cCst 		 ==  AllTrim((cAliasC500)->C35_CST)    .And.;
                     		                  cConta	 ==  AllTrim((cAliasC500)->C1O_CODIGO) .And.;
		                                      nAliq		 == (cAliasC500)->C35_ALIQ 		
		        		    		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Funcao que busca as informacoes de tributos por item             ³
			//³da NF                                                            ³
			//³                                                                 ³
			//³aTribIte - Retorna os valores por Item - zero o array a cada item³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			A118GetTrib(@aTribIte, cAliasC500,"C100" )			    
			
			nTotItem := (cAliasC500)->C30_TOTAL
			
			(cAliasC500)->(DbSkip())
		EndDo	 

		If cTrib == "06"
		
			cStringIT += cDelimit
			cStringIT += "C501" + cDelimit
			
			If C17->(MsSeek(xFilial()+aTribIte[12], .T.))
				cStringIT += AllTrim(C17->C17_CODIGO) + cDelimit 		// 12 - CST_PIS
			Else
				cStringIT += "" + cDelimit 								// 12 - CST_PIS
			EndIf  

			cStringIT += Val2Str( nTotItem, 16, 2 ) + cDelimit 				
   			cStringIT += AllTrim(cNatBC) + cDelimit	
			cStringIT += Val2Str( aTribIte[13], 16, 2 ) + cDelimit 				
			cStringIT += Val2Str( aTribIte[14], 8, 4 ) + cDelimit 				
			cStringIT += Val2Str( aTribIte[17], 16, 2 ) + cDelimit 				
   			cStringIT += AllTrim(cConta) + cDelimit	
			cStringIT += CRLF
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("C501",aTotRegC)				

			WrtStrTxt( nHdlTxt , @cStringIT )
			
			ZeraTrib(aTribIte)

		Else   
			
			cStringIT += cDelimit
			cStringIT += "C505" + cDelimit
			
			If C17->(MsSeek(xFilial()+aTribIte[18], .T.))
				cStringIT += AllTrim(C17->C17_CODIGO) + cDelimit 		// 18 - CST_COFINS
			Else
				cStringIT += "" + cDelimit 								// 18 - CST_COFINS
			EndIf  
			
			cStringIT += Val2Str( nTotItem, 16, 2 ) + cDelimit 				
   			cStringIT += AllTrim(cNatBC) + cDelimit	
			cStringIT += Val2Str( aTribIte[19], 16, 2 ) + cDelimit 				
			cStringIT += Val2Str( aTribIte[20], 8, 4 ) + cDelimit 				
			cStringIT += Val2Str( aTribIte[23], 16, 2 ) + cDelimit 				
  			cStringIT += AllTrim(cConta) + cDelimit	
			cStringIT += CRLF
		      
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("C505",aTotRegC)				
		
			WrtStrTxt( nHdlTxt , @cStringIT ) 
			
			ZeraTrib(aTribIte)
			
    	EndIf

    EndDo
    
	RegC509PC( aWizard, aFilSel, nHdlTxt, cChvNF)

EndDo                
(cAliasC500)->(DbCloseArea())

Return  ( aTotRegC )  
   
//-------------------------------------------------------------------
/*/{Protheus.doc} RegC600PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC600PC( aWizard, aFilSel, nHdlTxt, aTribIte,aTribNF, lGerC001,lAbreFil,cFilCNPJ)		
        

Local cAliasC600 := GetNextAlias()
Local cAlC600C   := GetNextAlias()
Local cStringNF	 := ""	
Local cStringIT	 := ""	
Local cString	 := ""
Local cDelimit 	 := "|"

Local cDtEmiss 	:= ""
Local cSerie 	:= ""   	
Local cSubSerie := ""	
Local cCodCons 	:= "" 	
Local cCst 		:= ""  	
Local nAliq 	:= 0  	
Local cConta 	:= ""  
Local cTrib 	:= ""
Local cCodMod	:= ""  	
Local cCodMun	:= ""  	

Local aRegC600 	 := {}
Local aRegC601 	 := {}

Local aTotNf 	 := {}
Local aTotIte 	 := {}

Local nPos1		 := 0 
Local nPos2		 := 0
Local nPosIT	 := 0 
Local nPosNF	 := 0
Local nX		 := 0
Local nY		 := 0
Local nJ		 := 0
Local nZ		 := 0
Local nTotNF	 := 0
Local nTotNFC	 := 0  

Local nPosC601  := 0
Local cCodClass := ""

T118Qry(cAlC600C,0,aWizard,"C600Cons")

nTotReg := Contar(cAlC600C,"!Eof()")
DbSelectArea( cAlC600C )
( cAlC600C )->( DbGoTop( ) )

If (nTotReg > 0)    
	While !(cAlC600C)->( Eof() )	 
	
		If !lGerC001
			
			cString += cDelimit
			cString += "C001" 	+ cDelimit		
			cString += "0" 		+ cDelimit		
			cString += CRLF
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("C001",aTotRegC)				
	
			WrtStrTxt( nHdlTxt , @cString )
				
			lGerC001 := .T.
			
		EndIf   
		
	   	If !lAbreFil
		   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
		   	lAbreFil := .T.
	    EndIf		
 
 		//Registro C600
		cDtEmiss  := Right( (cAlC600C)->C7I_DTDOC, 2 ) + SubStr( (cAlC600C)->C7I_DTDOC, 5, 2 ) + Left( (cAlC600C)->C7I_DTDOC, 4 )

		cStringNF += cDelimit                                 		
		cStringNF += "C600" + cDelimit		  	 	
		cStringNF += AllTrim((cAlC600C)->C01_CODIGO) + cDelimit
		cStringNF += AllTrim((cAlC600C)->C09_CODIGO + (cAlC600C)->C07_CODIGO) + cDelimit  
		cStringNF += AllTrim((cAlC600C)->C7I_SER) + cDelimit  
		cStringNF += AllTrim((cAlC600C)->C7I_SUB ) + cDelimit  
		cStringNF += AllTrim((cAlC600C)->C0L_CODIGO ) + cDelimit  
		cStringNF += AllTrim((cAlC600C)->C7I_QTDCON ) + cDelimit  
		cStringNF += AllTrim((cAlC600C)->C7I_QTDCAN ) + cDelimit  
		cStringNF += AllTrim(cDtEmiss) + cDelimit
		cStringNF += Val2Str( (cAlC600C)->C7I_VLDOC, 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7I_VLDESC, 16, 2 ) + cDelimit 				
		cStringNF += AllTrim((cAlC600C)->C7I_CONS ) + cDelimit  

		cStringNF += Val2Str( (cAlC600C)->C7I_VLFORN , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7I_VLSERV , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7I_VLTERC , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7I_VLDA   , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7I_BCICM  , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7I_VLICM  , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7I_BCICST , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7I_VLICST , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7I_VLPIS  , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7I_VLCOFI , 16, 2 ) + cDelimit 				
        cStringNF += CRLF  
			 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C600",aTotRegC)				

		WrtStrTxt( nHdlTxt , @cStringNF ) 

		//Registro C601
		cStringNF += cDelimit                                 		
		cStringNF += "C601" + cDelimit		  	 	
		cStringNF += AllTrim((cAlC600C)->CSTPIS) + cDelimit 
		cStringNF += Val2Str( (cAlC600C)->C7J_VLRITE , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7J_VLRBC , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7J_ALIQ , 8, 4 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7J_VL , 16, 2 ) + cDelimit 						
		cStringNF += AllTrim((cAlC600C)->CTAPIS) + cDelimit
        cStringNF += CRLF  
			 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C601",aTotRegC)				

		WrtStrTxt( nHdlTxt , @cStringNF ) 
		                
        //Registro C605
		cStringNF += cDelimit                                 		
		cStringNF += "C605" + cDelimit		  	 	
		cStringNF += AllTrim((cAlC600C)->CSTCOF) + cDelimit
		
		cStringNF += Val2Str( (cAlC600C)->C7K_VLRITE , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7K_VLBC , 16, 2 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7K_ALIQ , 8, 4 ) + cDelimit 				
		cStringNF += Val2Str( (cAlC600C)->C7K_VL , 16, 2 ) + cDelimit 	
		cStringNF += AllTrim((cAlC600C)->CTACOF) + cDelimit
        cStringNF += CRLF  
			 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C605",aTotRegC)				

		WrtStrTxt( nHdlTxt , @cStringNF )        

		//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
		//no sped contribuicoes
		If AllTrim((cAlC600C)->C1G_INDPRO ) $ ("1|3|9")
			        
	        //Registro C609
	 		cStringNF += cDelimit                                 		
			cStringNF += "C609" + cDelimit		  	 	
			cStringNF += AllTrim((cAlC600C)->C1G_NUMPRO) + cDelimit
			cStringNF += AllTrim((cAlC600C)->C1G_INDPRO) + cDelimit  
	       cStringNF += CRLF  
				 
			//Conta os registros para totalizar no bloco 9
			TaFContBlc("C609",aTotRegC)				
	
			WrtStrTxt( nHdlTxt , @cStringNF ) 
       EndIf
       
		(cAlC600C)->(DbSkip()) 				
	EndDo
Else
	T118Qry(cAliasC600,0,aWizard,"C600")
	
	While !(cAliasC600)->( Eof() )	 
	
		If !lGerC001
			
			cString += cDelimit
			cString += "C001" 	+ cDelimit		
			cString += "0" 		+ cDelimit		
			cString += CRLF
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("C001",aTotRegC)				
	
			WrtStrTxt( nHdlTxt , @cString )
				
			lGerC001 := .T.
			
		EndIf            
	           
	   	If !lAbreFil
		   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
		   	lAbreFil := .T.
	    EndIf
	    
		cDtEmiss  := Right( (cAliasC600)->C20_DTDOC, 2 ) + SubStr( (cAliasC600)->C20_DTDOC, 5, 2 ) + Left( (cAliasC600)->C20_DTDOC, 4 )
	   	cSerie    := (cAliasC600)->C20_SERIE	
	   	cSubSerie := (cAliasC600)->C20_SUBSER
	   	cCodCons  := (cAliasC600)->C0L_CODIGO
	   	cCodMod	  := (cAliasC600)->C01_CODIGO
	   	cCodMun	  := (cAliasC600)->C09_CODIGO + C07_CODIGO 		
	  
		While !(cAliasC600)->( Eof() )	.And. cDtEmiss 	== Right( (cAliasC600)->C20_DTDOC, 2 ) + SubStr( (cAliasC600)->C20_DTDOC, 5, 2 ) + Left( (cAliasC600)->C20_DTDOC, 4 );
									 	.And. cSerie   	== (cAliasC600)->C20_SERIE	;
									   	.And. cSubSerie	== (cAliasC600)->C20_SUBSER;
									   	.And. cCodCons 	== (cAliasC600)->C0L_CODIGO;
									   	.And. cCodMod	== (cAliasC600)->C01_CODIGO;
									   	.And. cCodMun	== (cAliasC600)->C09_CODIGO + C07_CODIGO 			
		    
		    aAdd (aRegC600,{})
			nPos1 :=	Len(aRegC600)
			aAdd (aRegC600[nPos1], cCodMod 	)
			aAdd (aRegC600[nPos1], cCodMun 	)		
			aAdd (aRegC600[nPos1], cSerie 	)                                   
			aAdd (aRegC600[nPos1], cSubSerie)
			aAdd (aRegC600[nPos1], cCodCons )
			aAdd (aRegC600[nPos1], cDtEmiss )
			aAdd (aRegC600[nPos1], 0 )		
			aAdd (aRegC600[nPos1], 0 )		
			aAdd (aRegC600[nPos1], 0 )
			aAdd (aRegC600[nPos1], 0 )
			aAdd (aRegC600[nPos1], 0 )		
			aAdd (aRegC600[nPos1], 0 )		
			aAdd (aRegC600[nPos1], 0 )		
			aAdd (aRegC600[nPos1], 0 )
			aAdd (aRegC600[nPos1], 0 )		
			aAdd (aRegC600[nPos1], 0 )		
			aAdd (aRegC600[nPos1], 0 )		
			aAdd (aRegC600[nPos1], 0 )		
			aAdd (aRegC600[nPos1], 0 )										
			
			While !(cAliasC600)->( Eof() ) .And. cDtEmiss 	== Right( (cAliasC600)->C20_DTDOC, 2 ) + SubStr( (cAliasC600)->C20_DTDOC, 5, 2 ) + Left( (cAliasC600)->C20_DTDOC, 4 );
									 		.And. cSerie   	== (cAliasC600)->C20_SERIE	;
									   		.And. cSubSerie	== (cAliasC600)->C20_SUBSER;
									   		.And. cCodCons 	== (cAliasC600)->C0L_CODIGO; 
										   	.And. cCodMod	== (cAliasC600)->C01_CODIGO;
										   	.And. cCodMun	== (cAliasC600)->C09_CODIGO + C07_CODIGO 												   												
			  
			  	If (cAliasC600)->C3S_CODIGO == "06" .Or. (cAliasC600)->C3S_CODIGO == "07"
				    aAdd (aRegC601,{})
					nPos2 := Len(aRegC601)
					aAdd (aRegC601[nPos2], (cAliasC600)->C35_CODTRI)
					aAdd (aRegC601[nPos2], (cAliasC600)->C35_CST	)
					aAdd (aRegC601[nPos2], 0) 
					aAdd (aRegC601[nPos2], 0) 
					aAdd (aRegC601[nPos2], (cAliasC600)->C35_ALIQ	)
					aAdd (aRegC601[nPos2], 0) 
					aAdd (aRegC601[nPos2], (cAliasC600)->C1O_CODIGO) 
				EndIf
											
				cCst 	:= (cAliasC600)->C3S_CODIGO
				nAliq 	:= (cAliasC600)->C35_ALIQ
				cConta 	:= (cAliasC600)->C1O_CODIGO
				cTrib 	:= (cAliasC600)->C35_CODTRI
					
				While !(cAliasC600)->( Eof() )	.And. cDtEmiss 	== Right( (cAliasC600)->C20_DTDOC, 2 ) + SubStr( (cAliasC600)->C20_DTDOC, 5, 2 ) + Left( (cAliasC600)->C20_DTDOC, 4 );
												.And. cSerie   	== (cAliasC600)->C20_SERIE	;
												.And. cSubSerie	== (cAliasC600)->C20_SUBSER;
									   			.And. cCodCons 	== (cAliasC600)->C0L_CODIGO;
											   	.And. cCodMod	== (cAliasC600)->C01_CODIGO	;
			    								.And. cCst  	== (cAliasC600)->C3S_CODIGO; 
												.And. nAliq  	== (cAliasC600)->C35_ALIQ;
	  											.And. cConta  	== (cAliasC600)->C1O_CODIGO;
												.And. cTrib  	== (cAliasC600)->C35_CODTRI;
											   	.And. cCodMun	== (cAliasC600)->C09_CODIGO + C07_CODIGO
											   	 			
				    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao que busca as informacoes de tributos por item             ³
					//³da NF                                                            ³
					//³                                                                 ³
					//³aTribIte - Retorna os valores por Item - zero o array a cada item³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					A118GetTrib(@aTribIte,cAliasC600,"C100",@aTribNF) 
										
					If nPosNf := (aScan (aTotNf, {|aX| aX[1] == (cAliasC600)->C20_CHVNF }))==0
	
		    		    lNfCanc := (cAliasC600)->C02_CODIGO == "02" 	    					        
					    
					    aAdd (aTotNf,{})
						nPosNf :=	Len(aTotNf)
						aAdd (aTotNf[nPosNf], (cAliasC600)->C20_CHVNF )
							
	 				    If !lNfCanc				    						
							aAdd (aTotNf[nPosNf], (cAliasC600)->C20_VLDOC )
							aAdd (aTotNf[nPosNf], (cAliasC600)->C20_VLDESC)
							aAdd (aTotNf[nPosNf], (cAliasC600)->C20_VLRDA ) 						
						Else						
							aAdd (aTotNf[nPosNf], 0 ) 
							aAdd (aTotNf[nPosNf], 0 ) 
							aAdd (aTotNf[nPosNf], 0 )                           					
							nTotNFC++
						EndIf                                                
						
						nTotNF++
						
						aAdd (aTotNf[nPosNf], 0 ) 
						aAdd (aTotNf[nPosNf], 0 ) 
						aAdd (aTotNf[nPosNf], 0 ) 
						aAdd (aTotNf[nPosNf], 0 ) 						
							
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Funcao que aglutina os valores dos complementos para a geracao do registro C600³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						CompC600(aTotNF,nPosNf) 					
	
					EndIf
					
					If nPosIT := (aScan (aTotIte, {|aX| aX[1] == (cAliasC600)->C20_CHVNF .AND. aX[2] == (cAliasC600)->C30_CODITE }))==0                   
						If (cAliasC600)->C35_CODTRI $ "000006/000007"	
						    aAdd (aTotIte,{})
							nPosIT :=	Len(aTotIte)
							aAdd (aTotIte[nPosIT], (cAliasC600)->C20_CHVNF )
							aAdd (aTotIte[nPosIT], (cAliasC600)->C30_CODITE )
							aAdd (aTotIte[nPosIT], (cAliasC600)->C30_TOTAL )					
						EndIf					
					EndIf														    
					
					(cAliasC600)->(DbSkip())
					
				EndDo	 					    
			   
			   If Len( aRegC601 ) > 0
		           If aRegC601[nPos2][01] == "000006"   	
			            For nX := 1 to Len (aTotIte)
							aRegC601[nPos2][03]	+= 	aTotIte[nX][03]
						Next nX
										
						aRegC601[nPos2][04]	+=	aTribIte[13]	
						aRegC601[nPos2][06]	+=	aTribIte[17]
					ElseIf aRegC601[nPos2][01] == "000007"
			            For ny := 1 to Len (aTotIte)
							aRegC601[nPos2][03]	+= 	aTotIte[nY][03]
						Next nY
						aRegC601[nPos2][04]	+=	aTribIte[19]	
						aRegC601[nPos2][06]	+=	aTribIte[23]			
					EndIf
				EndIf
						
			EndDo
			
			For nJ := 1 to Len(aTotNf)	
				aRegC600[nPos1][07] += aTotNF[nJ][02] 
				aRegC600[nPos1][08] += aTotNF[nJ][03]  
				aRegC600[nPos1][09] += aTotNF[nJ][04] //valor DA
	
				//Complementos			
				aRegC600[nPos1][10] += aTotNF[nJ][05] 
				aRegC600[nPos1][11] += aTotNF[nJ][06] 			
				aRegC600[nPos1][12] += aTotNF[nJ][07] 			 				
				aRegC600[nPos1][13] += aTotNF[nJ][08] 		
			Next NJ
	                                                        
			//Totais NF
			aRegC600[nPos1][14] += aTribNF[1]
			aRegC600[nPos1][15] += aTribNF[2]
			aRegC600[nPos1][16] += aTribNF[3]
			aRegC600[nPos1][17] += aTribNF[4]
			aRegC600[nPos1][18] += aTribNF[5]
			aRegC600[nPos1][19] += aTribNF[6]
	
			cStringNF += cDelimit 
			cStringNF += "C600" + cDelimit
			cStringNF += AllTrim(aRegC600[nPos1][01]) + cDelimit  	//cCodMod
			cStringNF += AllTrim(aRegC600[nPos1][02]) + cDelimit	//cCodMun	
			cStringNF += AllTrim(aRegC600[nPos1][03]) + cDelimit	//cSerie
			cStringNF += AllTrim(aRegC600[nPos1][04]) + cDelimit	//cSubSerie
			cStringNF += AllTrim(aRegC600[nPos1][05]) + cDelimit	//cCodCons		
			cStringNF += AllTrim(STR(nTotNF)) + cDelimit			//Quantidade de Notas
			cStringNF += AllTrim(STR(nTotNFC))+ cDelimit			//Quantidade de Notas Canceladas
			cStringNF += AllTrim(aRegC600[nPos1][06]) + cDelimit  	//cDtEmiss                		


			cStringNF += Val2Str( aRegC600[nPos1][07] , 16, 2 ) + cDelimit 				
			cStringNF += Val2Str( aRegC600[nPos1][08] , 16, 2 ) + cDelimit 				

			//Complemento
			cStringNF += Val2Str( aRegC600[nPos1][10] , 16, 0 ) + cDelimit 				
			cStringNF += Val2Str( aRegC600[nPos1][11] , 16, 2 ) + cDelimit 				
			cStringNF += Val2Str( aRegC600[nPos1][12] , 16, 2 ) + cDelimit 							
			cStringNF += Val2Str( aRegC600[nPos1][13] , 16, 2 ) + cDelimit 							
			cStringNF += Val2Str( aRegC600[nPos1][09] , 16, 2 ) + cDelimit 							

			//Totais NF
			cStringNF += Val2Str( aRegC600[nPos1][14] , 16, 2 ) + cDelimit 							
			cStringNF += Val2Str( aRegC600[nPos1][15] , 16, 2 ) + cDelimit 							
			cStringNF += Val2Str( aRegC600[nPos1][16] , 16, 2 ) + cDelimit 							                                                                                                        
			cStringNF += Val2Str( aRegC600[nPos1][17] , 16, 2 ) + cDelimit 							                                                                                                        
			cStringNF += Val2Str( aRegC600[nPos1][18] , 16, 2 ) + cDelimit 							
			cStringNF += Val2Str( aRegC600[nPos1][19] , 16, 2 ) + cDelimit 							
			cStringNF += CRLF  
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("C600",aTotRegC)				
	
			WrtStrTxt( nHdlTxt , @cStringNF ) 		
			
			//Zera Arrays		
			For nZ := 1 to Len(aRegC601)
			   
				cStringIT += cDelimit
				
				If aRegC601[nZ][01] == "000006" 			
	            	cStringIT += "C601" + cDelimit
	            	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Conta os registros para totalizar no bloco 9³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TaFContBlc("C601",aTotRegC)				
	            	
				Else
	            	cStringIT += "C605" + cDelimit
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Conta os registros para totalizar no bloco 9³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TaFContBlc("C605",aTotRegC)				
				
				EndIF
	
				cStringIT += Alltrim(Posicione("C17",3,xFilial("C17")+aRegC601[nZ][02],"C17_CODIGO")) + cDelimit
				cStringIT += Val2Str( aRegC601[nZ][03] , 16, 2 ) + cDelimit 							
				cStringIT += Val2Str( aRegC601[nZ][04] , 16, 2 ) + cDelimit 							
				cStringIT += Val2Str( aRegC601[nZ][05] , 8, 4 ) + cDelimit 							
				cStringIT += Val2Str( aRegC601[nZ][06] , 16, 2 ) + cDelimit 																			
				cStringIT += AllTrim(aRegC601[nZ][07]) + cDelimit				
				cStringIT += CRLF     
				
				WrtStrTxt( nHdlTxt , @cStringIT ) 					
			
			Next nZ
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Zera Arrays para o proximo C600³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ZeraTrib(aTribIte)
					
			aRegC600 := {}
			aRegC601 := {}
			aTotNf 	 := {}
			aTotIte  := {}
			aTribNF  := {0,0,0,0,0,0}
			
			nTotNF	 := 0
			nTotNFC	 := 0 	
						
		EndDo	
	EndDo
EndIf	
Return  ( aTotRegC )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC800PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC800PC( aWizard, aFilSel, nHdlTxt, aTribIte, lGerC001,lAbreFil,cFilCNPJ)		

Local cAliasC800 := GetNextAlias()
Local cStringNF	 := ""	
Local cStringIT	 := ""
Local cString	 := ""	
Local cDelimit 	 := "|"
Local cCst 		 := ""
Local cNumIte 	 := ""
Local cConta 	 := ""
Local cFilItem	 := ""
Local cFilCta 	 := ""
Local cDtEmiss	 := ""
Local lNfCanc    := .F.
Local cNumCfe	 := ""
Local cIDCFE	 := "" 
Local nTotItem	 := 0
 
T118Qry(cAliasC800,0,aWizard,"C800")

While !(cAliasC800)->( Eof() )	

	If !lGerC001
		
		cString += cDelimit
		cString += "C001" 	+ cDelimit		
		cString += "0" 		+ cDelimit		
		cString += CRLF
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C001",aTotRegC)				

		WrtStrTxt( nHdlTxt , @cString )
			
		lGerC001 := .T.
		
	EndIf    
    	  
	If !lAbreFil
	   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
	   	lAbreFil := .T.
    EndIf    	     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualizo o ID do CFE³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIdCFE := (cAliasC800)->C5Q_ID  

	While !(cAliasC800)->( Eof() )	.And. cIdCFE == (cAliasC800)->C5Q_ID
            
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se as Notas sao do Tipo Notas Fiscais Canceladas/   |
		//³Cancelada Extemporaneo/ NFe Denegada Inutilizada Nao Devem   ³
		//|ser gerados Filhos                                           |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    	
	    
	    cNumCfe := (cAliasC800)->C5R_NUMCFE
	    
    	While !(cAliasC800)->( Eof() )	.And. cIdCFE == (cAliasC800)->C5Q_ID .And. cNumCfe == (cAliasC800)->C5R_NUMCFE
	    
		    lNfCanc := (cAliasC800)->C02_CODIGO == "02" .Or. (cAliasC800)->C02_CODIGO == "03" .Or. ;
					   (cAliasC800)->C02_CODIGO == "04" .Or. (cAliasC800)->C02_CODIGO == "05"		     			
					   	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Trato Campos de Data para Geracao dos Registros³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cDtEmiss  := Right( (cAliasC800)->C5R_DTDOC, 2 ) + SubStr( (cAliasC800)->C5R_DTDOC, 5, 2 ) + Left( (cAliasC800)->C5R_DTDOC, 4 )

			cStringNF += cDelimit                                 		
			cStringNF += "C800" + cDelimit		  	 	
			cStringNF += "59" + cDelimit
			cStringNF += AllTrim((cAliasC800)->C02_CODIGO) + cDelimit
			cStringNF += AllTrim((cAliasC800)->C5R_NUMCFE) + cDelimit  
            
            If !lNfCanc
				cStringNF += AllTrim(cDtEmiss) 	+ cDelimit

				cStringNF += Val2Str( (cAliasC800)->C5R_VLCFE , 16, 2 ) + cDelimit 							
				cStringNF += Val2Str( (cAliasC800)->TOTPIS , 16, 2 ) + cDelimit 							
				cStringNF += Val2Str( (cAliasC800)->TOTCOF , 16, 2 ) + cDelimit 															

				If !Empty((cAliasC800)->C5R_CNPJ)
					cStringNF += AllTrim((cAliasC800)->C5R_CNPJ) + cDelimit
				Else	
					cStringNF += AllTrim((cAliasC800)->C5R_CPF) + cDelimit
				EndIf
				
				cStringNF += AllTrim((cAliasC800)->C0W_ECFFAB) + cDelimit
				cStringNF += AllTrim((cAliasC800)->C5R_CHVCFE) + cDelimit
				cStringNF += Val2Str( (cAliasC800)->C5R_VLDESC , 16, 2 ) + cDelimit 							
				cStringNF += Val2Str( (cAliasC800)->C5R_VLMERC , 16, 2 ) + cDelimit 											
				cStringNF += Val2Str( (cAliasC800)->C5R_VLOUTD , 16, 2 ) + cDelimit 							
				cStringNF += Val2Str( (cAliasC800)->TOTICMS , 16, 2 ) + cDelimit 											
				cStringNF += Val2Str( (cAliasC800)->TOTPISST , 16, 2 ) + cDelimit 							
				cStringNF += Val2Str( (cAliasC800)->TOTCOFST , 16, 2 ) + cDelimit 															
				cStringNF += CRLF  
		    Else
				cStringNF += ""  + cDelimit 
				cStringNF += "0" + cDelimit
				cStringNF += "0" + cDelimit
				cStringNF += "0" + cDelimit
				cStringNF += ""  + cDelimit 
				cStringNF += AllTrim((cAliasC800)->C0W_ECFFAB) + cDelimit
				cStringNF += AllTrim((cAliasC800)->C5R_CHVCFE) + cDelimit   
				cStringNF += "0" + cDelimit
				cStringNF += "0" + cDelimit
				cStringNF += "0" + cDelimit
				cStringNF += "0" + cDelimit
				cStringNF += "0" + cDelimit
				cStringNF += "0" + cDelimit
				cStringNF += CRLF  		    
		    EndIf
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("C800",aTotRegC)				

			WrtStrTxt( nHdlTxt , @cStringNF ) 
			  			
			While !(cAliasC800)->( Eof() )	.And. cIdCFE  == (cAliasC800)->C5Q_ID;
											.And. cNumCfe == (cAliasC800)->C5R_NUMCFE 

				cConta	:= (cAliasC800)->C1O_CODIGO
				cCst	:= (cAliasC800)->C5T_CST
				cCFOP	:= (cAliasC800)->C0Y_CODIGO
				cNumIte := (cAliasC800)->C1L_CODIGO				
				cFilItem:=(cAliasC800)->C1L_FILIAL 
				cFilCta := (cAliasC800)->C1L_FILIAL     
				
				nTotItem := (cAliasC800)->C5S_VLOPR
						
				While !(cAliasC800)->( Eof() )	.And. cIdCFE 	== (cAliasC800)->C5Q_ID;
												.And. cNumCfe 	== (cAliasC800)->C5R_NUMCFE ;
												.And. cNumIte 	== (cAliasC800)->C1L_CODIGO ;
												.And. cConta 	== (cAliasC800)->C1O_CODIGO ;
												.And. cCst 		== (cAliasC800)->C5T_CST ;
												.And. cCFOP		== (cAliasC800)->C0Y_CODIGO

						A118GetTrib(@aTribIte, cAliasC800,"C800" )			    

					(cAliasC800)->(DbSkip())			   		
		   		EndDo						
		    EndDo
		    
		    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³C810 - Aliquota em porcentagem³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		    
			cStringIT += cDelimit
			cStringIT += "C810" + cDelimit
			cStringIT += AllTrim(cCFOP) + cDelimit    			
			cStringIT += Val2Str( nTotItem , 16, 2 ) + cDelimit 																		
			cStringIT += AllTrim(cFilItem + cNumIte) + cDelimit 
			
			If C17->(MsSeek(xFilial()+aTribIte[12], .T.))
				cStringIT += AllTrim(C17->C17_CODIGO) + cDelimit 	// 12 - CST_PIS	
			Else
				cStringIT += "" + cDelimit						  	// 12 - CST_PIS	
			EndIf
			
			cStringIT += Val2Str( aTribIte[13] , 16, 2 ) + cDelimit 																		
			cStringIT += Val2Str( aTribIte[14] , 8, 4 ) + cDelimit 																		
			cStringIT += Val2Str( aTribIte[17] , 16, 2 ) + cDelimit 																					
						
			If C17->(MsSeek(xFilial()+aTribIte[18], .T.))
				cStringIT += AllTrim(C17->C17_CODIGO) + cDelimit	// 18 - CST_COFINS
			Else
				cStringIT += "" + cDelimit							// 18 - CST_COFINS
			EndIf		
			
			cStringIT += Val2Str( aTribIte[19] , 16, 2 ) + cDelimit 																		
			cStringIT += Val2Str( aTribIte[20] , 8, 4 ) + cDelimit 																		
			cStringIT += Val2Str( aTribIte[23] , 16, 2 ) + cDelimit 			
			
			cStringIT += AllTrim(cFilCta + cConta) + cDelimit						
			cStringIT += CRLF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("C810",aTotRegC)				

			WrtStrTxt( nHdlTxt , @cStringIT ) 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³C820 - Aliquota em quantidade³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			cStringIT += cDelimit
			cStringIT += "C820" + cDelimit
			cStringIT += AllTrim(cCFOP) + cDelimit
			cStringIT += Val2Str( nTotItem , 16, 2 ) + cDelimit 																					
			cStringIT += AllTrim(cFilItem + cNumIte) + cDelimit 
			
			If C17->(MsSeek(xFilial()+aTribIte[12], .T.))
				cStringIT += AllTrim(C17->C17_CODIGO) + cDelimit 	// 12 - CST_PIS	
			Else
				cStringIT += "" + cDelimit						  	// 12 - CST_PIS	
			EndIf
			
			If aTribIte[15] > 0
				cStringIT += Val2Str( aTribIte[15] , 16, 3 ) + cDelimit 																		
            Else
				cStringIT += "" + cDelimit 																		            
            EndIf
                        
			If aTribIte[16] > 0
				cStringIT += Val2Str( aTribIte[16] , 16, 4 ) + cDelimit 																		
            Else
				cStringIT += "" + cDelimit 																		                        
            EndIf

			cStringIT += Val2Str( aTribIte[02] , 16, 2 ) + cDelimit 																					
		
			If C17->(MsSeek(xFilial()+aTribIte[18], .T.))
				cStringIT += AllTrim(C17->C17_CODIGO) + cDelimit	// 18 - CST_COFINS
			Else
				cStringIT += "" + cDelimit							// 18 - CST_COFINS
			EndIf		
			
			If aTribIte[21] > 0
				cStringIT += Val2Str( aTribIte[21] , 16, 3 ) + cDelimit 																		
            Else
				cStringIT += "" + cDelimit 																		            
            EndIf
                        
			If aTribIte[22] > 0
				cStringIT += Val2Str( aTribIte[22] , 16, 2 ) + cDelimit 																		
            Else
				cStringIT += "" + cDelimit 																		                        
            EndIf

			cStringIT += Val2Str( aTribIte[02] , 16, 2 ) + cDelimit 																								
			cStringIT += AllTrim(cConta) + cDelimit						
			cStringIT += CRLF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("C820",aTotRegC)				

			WrtStrTxt( nHdlTxt , @cStringIT ) 
			
			ZeraTrib(aTribIte)
			
		EndDo	 
    EndDo
    
    RegC830PC( aWizard, aFilSel, nHdlTxt, cIdCFE  )  
    
    RegC850PC( aWizard, aFilSel, nHdlTxt, cIdCFE  )
        
EndDo                
(cAliasC800)->(DbCloseArea())

Return  ( aTotRegC )  

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC860PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/                                 
//-------------------------------------------------------------------
Static Function RegC860PC( aWizard, aFilSel, nHdlTxt, aTribIte, lGerC001,lAbreFil,cFilCNPJ)		

Local cAliasC860 := GetNextAlias()
Local cAlC860C   := GetNextAlias()
Local cStringNF	 := ""	
Local cStringIT	 := ""	
Local cString	 := ""	
Local cDelimit 	 := "|"
Local cConta 	 := ""
Local cDtEmiss	 := ""
Local cCodMod	 := ""
Local cCstPis	 := ""
Local cCstCof	 := ""
Local cChvAtu	 := ""
Local cChvAnt	 := ""
Local nAliqPis   := 0
Local nAliqCof   := 0  
Local nAliqPisQt := 0
Local nAliqCofQt := 0
Local nPosC860	 := 0
Local nPosC870	 := 0  
Local nX		 := 0  
Local cDataIni	 := ""
Local cDataFim	 := ""

Local aRegC860   := {}
Local aRegC870 	 := {} 
Local aProcRef   := {}
Local lIsFirst   := .T.
Local cID_PAIAnt := ""
                      
T118Qry(cAlC860C,0,aWizard,"C860Cons")

nTotReg := Contar(cAlC860C,"!Eof()")
DbSelectArea( cAlC860C )
( cAlC860C )->( DbGoTop( ) )

If (nTotReg > 0)    
	While !(cAlC860C)->( Eof() )	 
		If !lGerC001
			
			cString += cDelimit
			cString += "C001" 	+ cDelimit		
			cString += "0" 		+ cDelimit		
			cString += CRLF
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("C001",aTotRegC)				
	
			WrtStrTxt( nHdlTxt , @cString )
				
			lGerC001 := .T.
			
		EndIf 
		
		If !lAbreFil
		   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
		   	lAbreFil := .T.
	    EndIf  
		
		cModelo := POSICIONE("C01",3, xFilial("C01")+(cAlC860C)->MODELO ,"C01_CODIGO")
		
		//CONFORME LEIAUTE, DEVE GERAR OS BLOCOS SE A DATA FOR APARTIR DE 01/05/2015 E SE O MODELO FOR 59 
		If aWizard[1][1] >= Ctod("01/05/2015") .AND. cModelo == '59' 
			If (cAlC860C)-> ID_PAI <> cID_PAIAnt .OR. lIsFirst == .T. 				
	 			
				cDtEmiss  := Right( (cAlC860C)->C7P_DTMOV, 2 ) + SubStr( (cAlC860C)->C7P_DTMOV, 5, 2 ) + Left( (cAlC860C)->C7P_DTMOV, 4 )
				
				//Registro C860
				cStringNF += cDelimit                                 		
				cStringNF += "C860" + cDelimit		  	 	
				cStringNF += AllTrim( (cAlC860C)->C01_CODIGO)  + cDelimit
				cStringNF += AllTrim( (cAlC860C)->C7P_NRSAT)   + cDelimit  
				cStringNF += AllTrim( cDtEmiss) + cDelimit  
				cStringNF += AllTrim( (cAlC860C)->C7P_DOCINI ) + cDelimit  
				cStringNF += AllTrim( (cAlC860C)->C7P_DOCFIM ) + cDelimit  
		        cStringNF += CRLF  
					 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C860",aTotRegC)				
		
				WrtStrTxt( nHdlTxt , @cStringNF )
				
				cID_PAIAnt	:= (cAlC860C)-> ID_PAI
				
				If lIsFirst
					lIsFirst := .F.
				EndIf
			EndIf
		
		
			If (cAlC860C)->FILHO == 'C870'
			
				//Registro C870
				cStringNF += cDelimit                                 		
				cStringNF += "C870" + cDelimit		  
				cStringNF += AllTrim( (cAlC860C)->ITEM) + cDelimit	 	
				cStringNF += AllTrim( (cAlC860C)->CFOP) + cDelimit
				cStringNF += Val2Str( (cAlC860C)->VLRITE , 16, 2 ) + cDelimit 	
				
				/*----------------------------------------------------------------------
					O DbselectArea abaixo é utilizado para proteção de dicionario.
					Ao remove-lo deve-se remover o TAFColumnPos.
				-----------------------------------------------------------------------*/
				//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)DbSelectArea("C7Q")
  				If TAFColumnPos( 'C7Q_VLDESC' )
					cStringNF += Val2Str( (cAlC860C)->VLDESC , 16, 2 ) + cDelimit																		
				EndIf
				C7Q->(DbCloseArea())
				
				cStringNF += AllTrim( (cAlC860C)->CSTPIS) + cDelimit
				cStringNF += Val2Str( (cAlC860C)->BCPIS , 16, 2 ) + cDelimit 																		
				cStringNF += Val2Str( (cAlC860C)->ALQPIS , 8, 4 ) + cDelimit 																		
				cStringNF += Val2Str( (cAlC860C)->VLPIS , 16, 2 ) + cDelimit 																		
				cStringNF += AllTrim( (cAlC860C)->CSTCOF) + cDelimit		
				cStringNF += Val2Str( (cAlC860C)->BCCOF , 16, 2 ) + cDelimit 																		
				cStringNF += Val2Str( (cAlC860C)->ALQCOF , 8, 4 ) + cDelimit 																		
				cStringNF += Val2Str( (cAlC860C)->VLCOF , 16, 2 ) + cDelimit 																						
				cStringNF += AllTrim( (cAlC860C)->CTA) + cDelimit
		        cStringNF += CRLF  
					 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C870",aTotRegC)				
		
				WrtStrTxt( nHdlTxt , @cStringNF ) 
				
			ElseIf (cAlC860C)->FILHO == 'C880'
			
				//Registro C880
				cStringNF += cDelimit                                 		
				cStringNF += "C880" + cDelimit		  	 	
				cStringNF += AllTrim( (cAlC860C)->ITEM) + cDelimit
				cStringNF += AllTrim( (cAlC860C)->CFOP) + cDelimit
				cStringNF += Val2Str( (cAlC860C)->VLRITE , 16, 2 ) + cDelimit 
				
				/*----------------------------------------------------------------------
					O DbselectArea abaixo é utilizado para proteção de dicionario.
					Ao remove-lo deve-se remover o TAFColumnPos.
				-----------------------------------------------------------------------*/
			  	//TRATAMENTO PARA DICIONARIO DESATUALIZADO(12.1.8)DbSelectArea("C7R")
  				If TAFColumnPos( 'C7R_VLDESC' )
					cStringNF += Val2Str( (cAlC860C)->VLDESC , 16, 2 ) + cDelimit																		
				EndIf
				C7R->(DbCloseArea())
																					
				cStringNF += AllTrim( (cAlC860C)->CSTPIS) + cDelimit
				cStringNF += Val2Str( (cAlC860C)->BCPIS , 16, 2 ) + cDelimit 																		
				cStringNF += Val2Str( (cAlC860C)->ALQPIS , 8, 4 ) + cDelimit 																		
				cStringNF += Val2Str( (cAlC860C)->VLPIS , 16, 2 ) + cDelimit 																				
				cStringNF += AllTrim( (cAlC860C)->CSTCOF) + cDelimit
				cStringNF += Val2Str( (cAlC860C)->BCCOF , 16, 2 ) + cDelimit 																						
				cStringNF += Val2Str( (cAlC860C)->ALQCOF , 8, 4 ) + cDelimit 																				
				cStringNF += Val2Str( (cAlC860C)->VLCOF , 16, 2 ) + cDelimit
				cStringNF += AllTrim( (cAlC860C)->CTA) + cDelimit
		        cStringNF += CRLF  
					 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C880",aTotRegC)				
		
				WrtStrTxt( nHdlTxt , @cStringNF ) 
				
				
			ElseIf (cAlC860C)->FILHO == 'C890'
			
				//Registro C890
		 		cStringNF += cDelimit                                 		
				cStringNF += "C890" + cDelimit		  	 	
				cStringNF += AllTrim( (cAlC860C)->NUM_PROC) + cDelimit
				cStringNF += AllTrim( (cAlC860C)->IND_PROC) + cDelimit  
		        cStringNF += CRLF  
					 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C890",aTotRegC)				
		
				WrtStrTxt( nHdlTxt , @cStringNF ) 
				
			EndIf
		EndIf
                  
		(cAlC860C)->(DbSkip()) 
	EndDo
Else    
	T118Qry(cAliasC860,0,aWizard,"C860")
	
	While !(cAliasC860)->( Eof() )	 
	
		If !lGerC001
			
			cString += cDelimit
			cString += "C001" 	+ cDelimit		
			cString += "0" 		+ cDelimit		
			cString += CRLF
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("C001",aTotRegC)				
	
			WrtStrTxt( nHdlTxt , @cString )
				
			lGerC001 := .T.
			
		EndIf 
		
		If !lAbreFil
		   	RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
		   	lAbreFil := .T.
	    EndIf  
	    	     
		cDtEmiss  := Right( (cAliasC860)->C5R_DTDOC, 2 ) + SubStr( (cAliasC860)->C5R_DTDOC, 5, 2 ) + Left( (cAliasC860)->C5R_DTDOC, 4 )
		cCodMod	  := (cAliasC860)->C0W_ECFFAB	
	
	    aAdd (aRegC860,{})
		nPosC860 :=	Len(aRegC860)
		aAdd (aRegC860[nPosC860],"59"		)		
		aAdd (aRegC860[nPosC860],(cAliasC860)->C0W_ECFFAB )
		aAdd (aRegC860[nPosC860],cDtEmiss 	)			
		aAdd (aRegC860[nPosC860],""	)			
		aAdd (aRegC860[nPosC860],""	)			
			
		While !(cAliasC860)->( Eof() )	.And. cDtEmiss 	== Right( (cAliasC860)->C5R_DTDOC, 2 ) + SubStr( (cAliasC860)->C5R_DTDOC, 5, 2 ) + Left( (cAliasC860)->C5R_DTDOC, 4 ) ;
										.And. cCodMod	== (cAliasC860)->C0W_ECFFAB									
			
		    aAdd (aRegC870,{})
			nPosC870 :=	Len(aRegC870)
			aAdd (aRegC870[nPosC870], (cAliasC860)->C0Y_CODIGO	)		
			aAdd (aRegC870[nPosC870], (cAliasC860)->C5S_VLOPR	)
			aAdd (aRegC870[nPosC870], (cAliasC860)->C1L_CODIGO )
			aAdd (aRegC870[nPosC870], "" 	  	  )
			aAdd (aRegC870[nPosC870], 0 		  )
			aAdd (aRegC870[nPosC870], 0 		  )
			aAdd (aRegC870[nPosC870], 0 		  )
			aAdd (aRegC870[nPosC870], "" 	      )
			aAdd (aRegC870[nPosC870], 0 		  )
			aAdd (aRegC870[nPosC870], 0 		  )
			aAdd (aRegC870[nPosC870], 0 		  )
			aAdd (aRegC870[nPosC870], (cAliasC860)->C1O_CODIGO )
			aAdd (aRegC870[nPosC870], "" )
			
			cItem   := (cAliasC860)->C1L_CODIGO
			cConta  := (cAliasC860)->C1O_CODIGO
			cCfop	:= (cAliasC860)->C0Y_CODIGO
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Função auxiliar do registro C860³
			//³- Totaliza os impostos por item ³
			//³- Atualiza o CST de Pis e Cofins³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AuxC860(/*aTribIte*/,@cCstPis,@cCstCof,@nAliqPis,@nAliqPisQt,@nAliqCof,@nAliqCofQt,cAliasC860,1)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Como nao ha controle de aliquota e CST, crio 2 chaves,³
			//³atualizo a chave cChvAtu apos processar cada item     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChvAnt := (cCstPis+cCstCof+Str(nAliqPis)+Str(nAliqPisQt)+Str(nAliqCof)+Str(nAliqCofQt))
			cChvAtu := (cCstPis+cCstCof+Str(nAliqPis)+Str(nAliqPisQt)+Str(nAliqCof)+Str(nAliqCofQt))
	
			While !(cAliasC860)->( Eof() )	.And. cDtEmiss 	==  Right( (cAliasC860)->C5R_DTDOC, 2 ) + SubStr( (cAliasC860)->C5R_DTDOC, 5, 2 ) + Left( (cAliasC860)->C5R_DTDOC, 4 );
											.And. cCodMod	==  (cAliasC860)->C0W_ECFFAB	;
											.And. cItem		==  (cAliasC860)->C1L_CODIGO	;
											.And. cConta	==  (cAliasC860)->C1O_CODIGO	;	
											.And. cCFOP		==	(cAliasC860)->C0Y_CODIGO	;									
											.And. cChvAnt	==  cChvAtu 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Numero do documento inicial³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            
	           	If Val(cDataIni) > Val((cAliasC860)->C5R_DTDOC) .Or. cDataIni == "" 
					cDataIni := (cAliasC860)->C5R_DTDOC             
				EndIf			
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Numero do documento final³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		        If Val(cDataFim) < Val((cAliasC860)->C5R_DTDOC) .Or. cDataFim == ""
					cDataFim := (cAliasC860)->C5R_DTDOC            
				EndIf  						                                                                                         
				
	    		If ((aScan (aProcRef, {|aX| aX[1] == (cAliasC860)->C5S_ID .And. aX[2] == (cAliasC860)->C5S_CODSIT .And. aX[3] == (cAliasC860)->C5S_NUMCFE .And. aX[4] == (cAliasC860)->C5S_DTDOC}))==0)
				 	AADD(aProcRef,{(cAliasC860)->C5S_ID,(cAliasC860)->C5S_CODSIT,(cAliasC860)->C5S_NUMCFE,(cAliasC860)->C5S_DTDOC})
				EndIf	 
				
				AuxC860(aTribIte,/*@cCstPis*/,/*@cCstCof*/,/*@nAliqPis*/,/*@nAliqPisQt*/,/*@nAliqCof*/,/*@nAliqCofQt*/,cAliasC860,2)		
	
				(cAliasC860)->( DbSkip() ) 
				
				If !(cAliasC860)->(Eof())
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Chamo a funcao AuxC860 para atualizar o CST do proximo item³
					//³Atualizo a chave atual                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					AuxC860(/*aTribIte*/,@cCstPis,@cCstCof,@nAliqPis,@nAliqPisQt,@nAliqCof,@nAliqCofQt,cAliasC860,1)				
					
					cChvAtu := (cCstPis + cCstCof + Str(nAliqPis)+Str(nAliqPisQt) + Str(nAliqCof)+Str(nAliqCofQt))
				EndIf             
			EndDo
			
			 If aTribIte[15] > 0 .Or. aTribIte[16] > 0 ;
			 	.Or. aTribIte[21] > 0 .Or. aTribIte[22] > 0
			 
		 		 //Aglutina aRegC880
				 aRegC870[nPosC870][04] := aTribIte[12]	  	//4 - CST PIS
				 aRegC870[nPosC870][05] += aTribIte[15]
				 aRegC870[nPosC870][06] += aTribIte[16]
				 aRegC870[nPosC870][07] += aTribIte[17]
				 aRegC870[nPosC870][08] := aTribIte[18]	 	// 8 - CST COFINS
				 aRegC870[nPosC870][09] += aTribIte[21]
				 aRegC870[nPosC870][10] += aTribIte[22]
				 aRegC870[nPosC870][11] += aTribIte[23]
	 			 aRegC870[nPosC870][13] := "C880"			 
			 
			 Else
			 
				 //Aglutina aRegC870 
				 aRegC870[nPosC870][04] += aTribIte[12]	  	//4 - CST PIS
				 aRegC870[nPosC870][05] += aTribIte[13]
				 aRegC870[nPosC870][06] += aTribIte[14]
				 aRegC870[nPosC870][07] += aTribIte[17]
				 aRegC870[nPosC870][08] += aTribIte[18]	 	// 8 - CST COFINS
				 aRegC870[nPosC870][09] += aTribIte[19]
				 aRegC870[nPosC870][10] += aTribIte[20]
				 aRegC870[nPosC870][11] += aTribIte[23]
	  			 aRegC870[nPosC870][13] := "C870"
			 EndIf
						                                                    
	     EndDo
	    
		 aRegC860[nPosC860][04] := cDataIni
	     aRegC860[nPosC860][05] := cDataFim
	     
	     //Grava Nota     
	     cStringNF += cDelimit
	  	 cStringNF += "C860" + cDelimit
	     cStringNF += AllTrim(aRegC860[nPosC860][01]) + cDelimit
	     cStringNF += AllTrim(aRegC860[nPosC860][02]) + cDelimit      
	     cStringNF += AllTrim(aRegC860[nPosC860][03]) + cDelimit
	     cStringNF += AllTrim(Dt2Caract(aRegC860[nPosC860][04])) + cDelimit                                                     
	     cStringNF += AllTrim(Dt2Caract(aRegC860[nPosC860][05])) + cDelimit
	     cStringNF += CRLF                                      
	      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C860",aTotRegC)				
	
	     WrtStrTxt( nHdlTxt , @cStringNF )   	 	                      
	                                     
		 aRegC870 := aSort(aRegC870,,, { |x, y| x[13] < y[13] })          
	          
		 For nX := 1 to Len(aRegC870)
	
	 	 	cStringIT += cDelimit
	    	cStringIT += AllTrim(aRegC870[nX][13]) + cDelimit
		    		     
		    If aRegC870[nX][13] == "C870"
			    cStringIT += AllTrim(aRegC870[nX][01]) + cDelimit 			  //CFOP 		  		    		
				cStringIT += Val2Str( aRegC870[nX][02] , 16, 2 ) + cDelimit // Valor do item
		    	cStringIT += AllTrim(aRegC870[nX][03]) + cDelimit 			  //Codigo do Item		    
		    
		    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C870",aTotRegC)						    
		    Else
		    	cStringIT += AllTrim(aRegC870[nX][03]) + cDelimit 			  //Codigo do Item		    		    
			    cStringIT += AllTrim(aRegC870[nX][01]) + cDelimit 			  //CFOP 		  		    		
				cStringIT += Val2Str( aRegC870[nX][02] , 16, 2 ) + cDelimit // Valor do item
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Conta os registros para totalizar no bloco 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TaFContBlc("C880",aTotRegC)										    
		    EndIf
		    		  	    	
	    	cStringIT += AllTrim(aRegC870[nX][04]) + cDelimit          
			cStringIT += Val2Str( aRegC870[nX][05] , 16, 2 ) + cDelimit
			cStringIT += Val2Str( aRegC870[nX][06] , 8, 4 ) + cDelimit	    	
			cStringIT += Val2Str( aRegC870[nX][07] , 16, 2 ) + cDelimit
		    cStringIT += AllTrim(aRegC870[nX][08]) + cDelimit          
			cStringIT += Val2Str( aRegC870[nX][09] , 16, 2 ) + cDelimit
			cStringIT += Val2Str( aRegC870[nX][10] , 8, 4 ) + cDelimit	    	
			cStringIT += Val2Str( aRegC870[nX][11] , 16, 2 ) + cDelimit		    
		    cStringIT += AllTrim(aRegC870[nX][12]) + cDelimit 			// cConta
		    cStringIT += CRLF

	        WrtStrTxt( nHdlTxt , @cStringIT )   	 	                      
	     
		 Next nX
		 
	EndDo     
EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processos Referenciados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegC890PC( aWizard, aFilSel, nHdlTxt, aProcRef)

Return  ( aTotRegC )        

//-------------------------------------------------------------------
/*/{Protheus.doc} AuxC860

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//------------------------------------------------------------------- 
Static Function AuxC860(aTribIte,cCstPis,cCstCof,nAliqPis,nAliqPisQt,nAliqCof,nAliqCofQt,cAliasC860,nOpc)

Local cChvC5S		:= ""           
Local cCst          := ""

Default cCstPis 	:= ""
Default cCstCof 	:= ""
Default nAliqPis 	:= 0
Default nAliqCof 	:= 0
Default nOpc 		:= 1

cChvC5S := ((cAliasC860)->C5S_ID + (cAliasC860)->C5S_DTDOC + (cAliasC860)->C5S_CODSIT + (cAliasC860)->C5S_NUMCFE + (cAliasC860)->C5S_CODIGO)
dbSelectArea("C5T")
C5T->(dBSetOrder(1))	

If nOpc == 1
    
	If C5T->(MsSeek(xFilial()+cChvC5S, .T.))

		While !C5T->(EOF()) .And. cChvC5S == (C5T->C5T_ID + DTOS(C5T->C5T_DTDOC) + C5T->C5T_CODSIT + C5T->C5T_NUMCFE + C5T->C5T_CODIGO)
			
			cCst := ""
			C17-> ( DbSetOrder( 3 ) )
			If (C17-> ( DbSeek ( xFilial("C17") + C5T->C5T_CST ) ) )
			    cCst := C17->C17_CODIGO
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valores Referentes a PIS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If C5T->C5T_CODTRI == "000006"	
			
				cCstPis  := cCst            	// 12 - CST_PIS 
				nAliqPis := C5T->C5T_ALIQ 		// 14 - ALIQ_PIS
				nAliqPisQt := C5T->C5T_ALIQQT	        	
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valores Referentes a COFINS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf C5T->C5T_CODTRI == "000007"	
		
				cCstCof  := cCst            	// 18 - CST_COFINS
				nAliqCof := C5T->C5T_ALIQ 		// 20 - ALIQ_COFINS
				nAliqCofQt := C5T->C5T_ALIQQT	        	
											
			EndIf
	
        C5T->(DbSkip())

        EndDo
    EndIf    

ElseIf nOpc == 2

	If C5T->(MsSeek(xFilial()+cChvC5S, .T.))

		While !C5T->(EOF()) .And. cChvC5S == (C5T->C5T_ID + DTOS(C5T->C5T_DTDOC) + C5T->C5T_CODSIT + C5T->C5T_NUMCFE + C5T->C5T_CODIGO)

			cCst := ""
			C17-> ( DbSetOrder( 3 ) )
			If (C17-> ( DbSeek ( xFilial("C17") + C5T->C5T_CST ) ) )
			    cCst := C17->C17_CODIGO
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valores Referentes a PIS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If C5T->C5T_CODTRI == "000006"	
			
				aTribIte[02] := C5T->C5T_VLRPAU   	// 12 - CST_PIS 
				aTribIte[12] := cCst			   	// 12 - CST_PIS 
				aTribIte[13] += C5T->C5T_BASE  		// 13 - VL_BC_PIS							
				aTribIte[14] := C5T->C5T_ALIQ 		// 14 - ALIQ_PIS	        	
				aTribIte[15] += C5T->C5T_BASEQT  	// 15 - QUANT_BC_PIS
				aTribIte[16] += C5T->C5T_ALIQQT 	// 16 - ALIQ_PIS_QUANT
				aTribIte[17] += C5T->C5T_VALOR 		// 17 - VL_PIS		
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valores Referentes a COFINS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf C5T->C5T_CODTRI == "000007"	
		
				aTribIte[03] := C5T->C5T_VLRPAU   	// 12 - CST_PIS 	
				aTribIte[18] := cCst			   	// 18 - CST_COFINS
				aTribIte[19] += C5T->C5T_BASE  		// 19 - VL_BC_COFINS
				aTribIte[20] := C5T->C5T_ALIQ 		// 20 - ALIQ_COFINS
				aTribIte[21] += C5T->C5T_BASEQT  	// 21 - QUANT_BC_COFINS
				aTribIte[22] += C5T->C5T_ALIQQT 	// 22 - ALIQ_COFINS_QUANT
				aTribIte[23] += C5T->C5T_VALOR 		// 23 - VL_COFINS
											
			EndIf
	
        C5T->(DbSkip())

        EndDo

	EndIf

EndIf

Return (aTotRegC)  
//-------------------------------------------------------------------
/*/{Protheus.doc} CompC600

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function CompC600(aTotNF,nPosNf) 					

Local cAliasC2E := "C2E"    

DbSelectArea( cAliasC2E )
(cAliasC2E)->(DbSetOrder(1))
If (cAliasC2E)->( MsSeek( xFilial( "C2E" ) + aTotNF[nPosNF][01] ) )    
	While (cAliasC2E)->(!Eof()) .And. (cAliasC2E)->C2E_CHVNF ==  aTotNF[nPosNF][01]
		
     aTotNF[nPosNF][05]  += (cAliasC2E)->C2E_CONS
     aTotNF[nPosNF][06]  += (cAliasC2E)->C2E_VLFORN
     aTotNF[nPosNF][07]  += (cAliasC2E)->C2E_VSERNT
	 aTotNF[nPOSNF][08]  += (cAliasC2E)->C2E_VLTERC  
	 
	(cAliasC2E)->(DbSkip())
	EndDo
EndIf    

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC010PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/                                 
//-------------------------------------------------------------------
Static Function RegC010PC( aWizard, aFilSel, nHdlTxt, cFilCNPJ)		
				
Local 	cString		:= ""
Local 	cDelimit 	:= "|"   
Local 	lConsolid 	:= AllTrim(SubStr (aWizard[1][7], 1, 1)) == '1'
        
cString += cDelimit		    	
cString += "C010" + cDelimit
cString += cFilCNPJ + cDelimit

If lConsolid
	cString += "1" + cDelimit
Else
	cString += "2" + cDelimit
EndIf

cString += CRLF		    	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("C010",aTotRegC)

WrtStrTxt( nHdlTxt , @cString )   	 	                      
			
Return ( aTotRegC )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC110PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0   

/*/
//-------------------------------------------------------------------
Static Function RegC110PC( aWizard, aFilSel, nHdlTxt, cChvNF )

Local cAliasC21 := "C21"    
Local cAliasC3Q := "C3Q" 
Local cString	:= ""
Local cDelimit  := "|"  

DbSelectArea( cAliasC3Q )
(cAliasC3Q)->(DbSetOrder(3))

DbSelectArea( cAliasC21 )
(cAliasC21)->(DbSetOrder(1))
If (cAliasC21)->( MsSeek( xFilial( "C21" ) + cChvNF ) )    
	While (cAliasC21)->(!Eof()) .And. (cAliasC21)->C21_CHVNF ==  cChvNF
		If (cAliasC3Q)->( MsSeek( xFilial( "C3Q" ) + (cAliasC21)->	C21_CODINF ) )	    		
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Registro C110³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			cString += cDelimit
			cString += "C110" + cDelimit //REG
			cString += AllTrim((cAliasC3Q)->(C3Q_CODINF)) + cDelimit //COD_INF
			cString += Left( AllTrim((cAliasC21)->C21_DESCRI), 255 ) + cDelimit //TXT_COMPL 
			cString += CRLF
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Conta os registros para totalizar no bloco 9³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TaFContBlc("C110",aTotRegC)

			WrtStrTxt( nHdlTxt , @cString )

		EndIf          
		(cAliasC21)->(DbSkip())
	EndDo
EndIf    

Return ( aTotRegC )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC111PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC111PC( aWizard, aFilSel, nHdlTxt, cChvNF )

Local cAliasC6W := "C6W"    
Local cAliasC1G := "C1G" 
Local cString	:= ""
Local cDelimit  := "|"   
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC6W )
(cAliasC6W)->(DbSetOrder(1))
If (cAliasC6W)->( MsSeek( xFilial( "C6W" ) + cChvNF ) )    
	While (cAliasC6W)->(!Eof()) .And. (cAliasC6W)->C6W_CHVNF ==  cChvNF
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC6W)->	C6W_NUMERO) )	    		
			
			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim((cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")
			
				//Registro C111
				cString += cDelimit
				cString += "C111" + cDelimit 			            	 //REG  	 		
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO) + cDelimit  //NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO) + cDelimit  //IND_PROC  
				cString += CRLF  
				
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf								
				
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("C111",aTotRegC)
	
				WrtStrTxt( nHdlTxt , @cString )
			EndIf
			
		EndIf          
		(cAliasC6W)->(DbSkip())
	EndDo
EndIf    

Return ( aTotRegC )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC120PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC120PC( aWizard, aFilSel, nHdlTxt, cChvNF )

Local cAliasC23 := "C23"    
Local cDataPIS	:= ""
Local cDataCOF	:= ""
Local cString	:= ""
Local cDelimit  := "|"  

DbSelectArea( cAliasC23 )
(cAliasC23)->(DbSetOrder(1))
If (cAliasC23)->( MsSeek( xFilial( "C23" ) + cChvNF ) )    
	While (cAliasC23)->(!Eof()) .And. (cAliasC23)->C23_CHVNF ==  cChvNF
			
		//Registro C120	
		cString += cDelimit										
		cString += "C120" + cDelimit                        						
		cString += Alltrim( (cAliasC23)->C23_TIPO   ) + cDelimit      				
		cString += Alltrim( (cAliasC23)->C23_NUMDOC ) + cDelimit     				
		cString += Val2Str( (cAliasC23)->C23_VLRPIS, 16, 2 ) + cDelimit      				
		cString += Val2Str( (cAliasC23)->C23_VLRCOF, 16, 2 ) + cDelimit      				
		cString += Alltrim( (cAliasC23)->C23_NDRAW  ) + cDelimit      				
		cString	+= CRLF		
		
		//Conta os registros para totalizar no bloco 9
		TaFContBlc("C120",aTotRegC)

		WrtStrTxt( nHdlTxt , @cString )

	(cAliasC23)->(DbSkip())
	EndDo
EndIf    

Return ( aTotRegC )

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvC395

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function GrvC395( aWizard, aFilSel, nHdlTxt, cAliasQry )

Local cString	:= ""
Local cDelimit	:= "|"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro C395³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cString += cDelimit
cString += "C395" + cDelimit	//REG  	 
cString += AllTrim((cAliasQry)->C01_CODIGO    ) + cDelimit    	//COD_MOD
cString += AllTrim((cAliasQry)->C1H_CODPAR    ) + cDelimit	    //COD_PART
cString += AllTrim((cAliasQry)->C20_SERIE     ) + cDelimit 	//SER
cString += AllTrim((cAliasQry)->C20_SUBSER    ) + cDelimit    	//SUB_SER
cString += AllTrim((cAliasQry)->C20_NUMDOC    ) + cDelimit  	//NUM_DOC  	      
cString += AllTrim(Dt2Caract((cAliasQry)->C20_DTDOC)) + cDelimit		//DT_DOC  
cString += Val2Str( (cAliasQry)->C20_VLDOC , 16, 2 ) + cDelimit				
cString += CRLF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conta os registros para totalizar no bloco 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TaFContBlc("C395",aTotRegC)

WrtStrTxt( nHdlTxt , @cString )
										
Return ( aTotRegC )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC489PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC489PC( aWizard, aFilSel, nHdlTxt, cIDEcf)

Local cAliasC6L := "C6L"    
Local cAliasC1G := "C1G" 
Local cDelimit 	:= "|"
Local cString 	:= ""
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC6L )
(cAliasC6L)->(DbSetOrder(1))
If (cAliasC6L)->( MsSeek( xFilial( "C6L" ) + cIdEcf ) )    
	While (cAliasC6L)->(!Eof()) .And. (cAliasC6L)->C6L_ID ==  cIdEcf
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC6L)->C6L_IDPROC) )	    		

			
			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim((cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")
						
				//Registro C489
				cString += cDelimit
				cString += "C489" + cDelimit 				            //REG
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO) + cDelimit	//NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO) + cDelimit	//IND_PROC 
				cString += CRLF   
				
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf								
				
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("C489",aTotRegC)
	
				WrtStrTxt( nHdlTxt , @cString )	            	
			EndIf
			
		EndIf          
	(cAliasC6L)->(DbSkip())
	EndDo
EndIf    

Return ( aTotRegC )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC499PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC499PC( aWizard, aFilSel, nHdlTxt, cIdEcf )

Local cAliasC6L := "C6L"    
Local cAliasC1G := "C1G" 
Local cDelimit 	:= "|"
Local cString 	:= ""
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC6L )
(cAliasC6L)->(DbSetOrder(1))
If (cAliasC6L)->( MsSeek( xFilial( "C6L" ) + cIdEcf ) )    
	While (cAliasC6L)->(!Eof()) .And. (cAliasC6L)->C6L_ID ==  cIdEcf
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC6L)->	C6L_ID) )	    		
			
			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim((cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")			
				//Registro C499
				cString += cDelimit			
				cString += "C499" + cDelimit 			         		    //REG  	 		
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO ) + cDelimit  	//NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO ) + cDelimit   	//IND_PROC
				cString += CRLF	   
				
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf										
	
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("C499",aTotRegC)
	
				WrtStrTxt( nHdlTxt , @cString )			
			EndIf
		EndIf          
		(cAliasC6L)->(DbSkip())
	EndDo
EndIf    

Return ( aTotRegC )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC509PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC509PC( aWizard, aFilSel, nHdlTxt, cChvNF )		

Local cAliasC6W := "C6W"    
Local cAliasC1G := "C1G" 
Local cString	:= ""
Local cDelimit  := "|"  
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC6W )
(cAliasC6W)->(DbSetOrder(1))
If (cAliasC6W)->( MsSeek( xFilial( "C6W" ) + cChvNF ) )    
	While (cAliasC6W)->(!Eof()) .And. (cAliasC6W)->C6W_CHVNF ==  cChvNF
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC6W)->	C6W_NUMERO) )	    					
			
			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim((cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")
						
				//Registro C509
				cString += cDelimit
				cString += "C509" + cDelimit 			           			//REG  	 		
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO ) + cDelimit  //NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO ) + cDelimit  //IND_PROC
				cString += CRLF	
				
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf									
				
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("C509",aTotRegC)
	
				WrtStrTxt( nHdlTxt , @cString )
			EndIf
						
		EndIf          
		(cAliasC6W)->(DbSkip())
	EndDo
EndIf    

Return ( aTotRegC )

//-------------------------------------------------------------------
/*/{Protheus.doc} RegC830PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC830PC( aWizard, aFilSel, nHdlTxt, cIDCfe)

Local cAliasC5U := "C5U"    
Local cAliasC1G := "C1G" 
Local cDelimit 	:= "|"
Local cString 	:= ""
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC5U )
(cAliasC5U)->(DbSetOrder(1))
If (cAliasC5U)->( MsSeek( xFilial( "C5U" ) + cIDCfe ) )    
	While (cAliasC5U)->(!Eof()) .And. (cAliasC5U)->C5U_ID ==  cIDCfe
		If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC5U)->	C5U_ID) )	    		

			//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
			//no sped contribuicoes
			If AllTrim((cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")
					
				cString += cDelimit
				cString += "C830" + cDelimit 				            //REG
				cString += AllTrim((cAliasC1G)->C1G_NUMPRO) + cDelimit	//NUM_PROC   
				cString += AllTrim((cAliasC1G)->C1G_INDPRO) + cDelimit	//IND_PROC
				cString += CRLF 
				
				If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
					AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
				EndIf							
				
				//Conta os registros para totalizar no bloco 9
				TaFContBlc("C830",aTotRegC)
	
				WrtStrTxt( nHdlTxt , @cString )
			EndIf	            	

		EndIf          
	(cAliasC5U)->(DbSkip())
	EndDo
EndIf    

Return ( aTotRegC ) 
 
//-------------------------------------------------------------------
/*/{Protheus.doc} RegC850PC

@author Fabio V. Santana
@since	11/03/2014
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC850PC( aWizard, aFilSel, nHdlTxt, cIDCfe)

Local cAliasCAB := "CAB"    
Local cDelimit 	:= "|"
Local cString 	:= ""

DbSelectArea( cAliasCAB )
(cAliasCAB)->(DbSetOrder(1))
If (cAliasCAB)->( MsSeek( xFilial( "CAB" ) + cIDCfe ) )    
	While (cAliasCAB)->(!Eof()) .And. (cAliasCAB)->CAB_ID ==  cIDCfe
	    		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Registro C850³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cString += cDelimit
		cString += "C850" + cDelimit 
		cString += AllTrim(POSICIONE("C0Y",3, xFilial("C0Y")+CAB->CAB_CFOP ,"C0Y_CODIGO")) + cDelimit 
		cString += Val2Str( (cAliasCAB)->CAB_VLOPR , 16, 2 ) + cDelimit
		cString += Val2Str( (cAliasCAB)->CAB_VLDESC , 16, 2 ) + cDelimit
		cString += AllTrim(POSICIONE("C17",3, xFilial("C17")+CAB->CAB_CSTPIS ,"C17_CODIGO")) + cDelimit 
		cString += Val2Str( (cAliasCAB)->CAB_VLBCPI , 16, 2 ) + cDelimit
		cString += Val2Str( (cAliasCAB)->CAB_ALQPIS , 8, 4 ) + cDelimit
		cString += Val2Str( (cAliasCAB)->CAB_QTBCPI , 16, 3 ) + cDelimit
		cString += Val2Str( (cAliasCAB)->CAB_ALPIQT , 8, 4 ) + cDelimit
		cString += Val2Str( (cAliasCAB)->CAB_VLPIS , 16, 2 ) + cDelimit
		cString += AllTrim(POSICIONE("C17",3, xFilial("C17")+CAB->CAB_CSTCOF ,"C17_CODIGO")) + cDelimit
		cString += Val2Str( (cAliasCAB)->CAB_ALQCOF , 8, 4 ) + cDelimit
		cString += Val2Str( (cAliasCAB)->CAB_QTBCCO , 16, 3 ) + cDelimit
		cString += Val2Str( (cAliasCAB)->CAB_ALCOQT , 8, 4 ) + cDelimit
		cString += Val2Str( (cAliasCAB)->CAB_VLCOFI , 16, 2 ) + cDelimit
		cString += AllTrim((cAliasCAB)->CAB_INFCOM) + cDelimit   

		cString += CRLF 							
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Conta os registros para totalizar no bloco 9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TaFContBlc("C850",aTotRegC)

		WrtStrTxt( nHdlTxt , @cString )	            	
       
	(cAliasCAB)->(DbSkip())
	EndDo
EndIf    

Return ( aTotRegC ) 
  
//-------------------------------------------------------------------
/*/{Protheus.doc} RegC890PC

@author Fabio V. Santana
@since	22/02/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function RegC890PC( aWizard, aFilSel, nHdlTxt, aProcRef)

Local cAliasC5U := "C5U"    
Local cAliasC1G := "C1G" 
Local cDelimit 	:= "|"
Local cString 	:= ""      
Local nX 		:= 0
                                                                                                      
DbSelectArea( cAliasC1G )
(cAliasC1G)->(DbSetOrder(3))

DbSelectArea( cAliasC5U )
(cAliasC5U)->(DbSetOrder(1))

For nX := 1 to Len(aProcRef)
	If (cAliasC5U)->( MsSeek( xFilial( "C5U" ) + aProcRef[nX][01] ) )    		
		
		While (cAliasC5U)->(!Eof()) .And. (cAliasC5U)->C5U_ID ==  aProcRef[nX][01];
									 .And. (cAliasC5U)->C5U_CODSIT ==  aProcRef[nX][02];
									 .And. (cAliasC5U)->C5U_NUMCFE ==  aProcRef[nX][03];
									 .And. DTOS((cAliasC5U)->C5U_DTDOC) == aProcRef[nX][04]
									 
			If (cAliasC1G)->( MsSeek( xFilial( "C1G" ) + (cAliasC5U)->	C5U_ID) )	    		
				
				//Para os codigos 0 e 2 nao devem ser gerados os registros de processo referenciado
				//no sped contribuicoes
				If AllTrim((cAliasC1G)->C1G_INDPRO ) $ ("1|3|9")				
					cString += cDelimit
					cString += "C890" + cDelimit 				            //REG
					cString += AllTrim((cAliasC1G)->C1G_NUMPRO) + cDelimit	//NUM_PROC   
					cString += AllTrim((cAliasC1G)->C1G_INDPRO) + cDelimit	//IND_PROC
					cString += CRLF
					
					If ((aScan (aReg1010, {|aX| aX[1] == (cAliasC1G)->C1G_ID .And. aX[2] == (cAliasC1G)->C1G_FILIAL }))==0)
						AADD(aReg1010,{(cAliasC1G)->C1G_ID,(cAliasC1G)->C1G_FILIAL})
					EndIf									
					
					//Conta os registros para totalizar no bloco 9
					TaFContBlc("C890",aTotRegC)
	
					WrtStrTxt( nHdlTxt , @cString )	            	
				EndIf
	
			EndIf          
		(cAliasC5U)->(DbSkip())
		EndDo
	EndIf    
Next nX

Return ( aTotRegC ) 
