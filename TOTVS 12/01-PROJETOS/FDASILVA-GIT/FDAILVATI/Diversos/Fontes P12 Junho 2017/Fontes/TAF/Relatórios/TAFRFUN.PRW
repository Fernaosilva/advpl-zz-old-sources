//*************************************************************************************************************************************************************

//Este Fonte Contem as Funcoes Genericas Utilizadas para a geracao dos Livros P1 e P1A (Entradas e Saidas), ao alterar uma funcionalidade VERIFICAR O IMPACTO
//em todos os relatorios envolvidos
//*************************************************************************************************************************************************************

#Include "Protheus.ch"
#Include "RwMake.ch" 
#Include "Tafrfun.ch"

#Define cPicture 	"@E 999,999,999,999,999.99"
#Define cCodTICM 	"02/03/04/17"
#Define cCodTIPI 	"05"
#Define oArial06	TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
#Define oArial06N	TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
#Define oArial05	TFont():New("Arial",05,05,,.F.,,,,.T.,.F.)
#Define oArial05N	TFont():New("Arial",05,05,,.T.,,,,.T.,.F.)
#Define oArial09N	TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)

//---------------------------------------------------------------------------
/*/{Protheus.doc} xFunTotDia
Realiza a Impressao dos Totalizadores por Dia para os Registros de Entrada 
e Saida (P1/P1A)

@Param aTotDia - Valor Total Diario a ser impresso
	   cDia    - Dia a Ser Impresso
	   cModelo - Modelo do Relatorio que esta sendo impresso ( P1 / P1A ) 

@Return ( Nil )	     
	   
@Author Fabio Santana / Rodrigo Aguilar
@Since 31/10/2012
@Version 1.0
/*/                                                                                           
//--------------------------------------------------------------------------
Function xFunTotDia( aTotDia , cDia, cModelo )  

Local nlI 		:= 0
Local lPrint    := .F.  

Default cDia    := " " 
Default cModelo	:= "P1A"
Default aTotDia := {} 
                 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do Array aTotDia         ³
//³                                   ³
//³Posicao 1 - Base de Calculo de ICMS³
//³Posicao 2 - Valor do ICMS Creditado³
//³Posicao 3 - Base de Calculo do IPI ³
//³Posicao 4 - Valor do IPI Creditado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P1A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cModelo == "P1A"                                  
			
	//ÚÄÄÄÄadminÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se Existe Valores de Totalizacao a ser impresso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aTotDia) > 0
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a impressao dos valores de totalizacao por Dia                 ³
		//³                                                                       ³
		//³No caso do relatorio P1A eh impressa uma linha referente aos valores de³
		//³ICMS e outra kinha referente aos valores de IPI                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLin += 15
		oPrint:SayAlign( nLin, 234, STR0001 + cDia, oArial06N ,100, 100 , , 0 )  //"TOTAL DO DIA "                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
				
		For nlI := 1 To len(aTotDia)		
			
			If ( aTotDia[nlI, 1] + aTotDia[nlI, 2] + aTotDia[nlI, 3] + aTotDia[nlI, 4] ) > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se Existe valores de totalizacao de ICMS para impressao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( aTotDia[nlI, 1] + aTotDia[nlI, 2] ) > 0
					oPrint:SayAlign( nLin, 466, STR0002, oArial06,100, 100 , , 0 ) //"ICMS"
					oPrint:SayAlign( nLin, 511, AllTrim( Str ( nlI ) ), oArial06 ,100, 100 , , 0 )
					oPrint:SayAlign( nLin, 495, Transform( aTotDia[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 )
					oPrint:SayAlign( nLin, 615, Transform( aTotDia[nlI, 2], cPicture ), oArial06 ,100, 100 , , 1 )
					nLin += 10
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se Existe valores de totalizacao de IPI para impressao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( aTotDia[nlI, 3] + aTotDia[nlI, 4] ) > 0
					oPrint:SayAlign( nLin, 466, STR0003, oArial06 ,100, 100 , , 0 ) //"IPI"
					oPrint:SayAlign( nLin, 515, AllTrim( Str ( nlI ) ), oArial06 ,100, 100 , , 0 )
					oPrint:SayAlign( nLin, 495, Transform( aTotDia[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 )
					oPrint:SayAlign( nLin, 615, Transform( aTotDia[nlI, 4], cPicture ), oArial06 ,100, 100 , , 1 )
					nLin += 10
				EndIf
			Else
				If aTotDia[nlI, 5]
					oPrint:SayAlign( nLin, 495, Transform( aTotDia[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 )
					oPrint:SayAlign( nLin, 615, Transform( aTotDia[nlI, 2], cPicture ), oArial06 ,100, 100 , , 1 )				
					oPrint:SayAlign( nLin, 495, Transform( aTotDia[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 )
					oPrint:SayAlign( nLin, 615, Transform( aTotDia[nlI, 4], cPicture ), oArial06 ,100, 100 , , 1 )					
					nLin += 10
				EndIf
			EndIf
									
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reinicializo as variaveis para a impressao do total do proximo dia³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aTotDia[nlI, 1] := 0
			aTotDia[nlI, 2] := 0
			aTotDia[nlI, 3] := 0
			aTotDia[nlI, 4] := 0
		Next nlI
	EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
ElseIf cModelo == "P1" 
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se Existe Valores de Totalizacao a ser impresso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                         
	If Len(aTotDia) > 0                                           
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a impressao dos valores de totalizacao por Dia                 ³
		//³                                                                       ³
		//³No caso do relatorio P1 eh impressa uma linha onde temos as colunas de ³
		//³ICMS e Outra de IPI							                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		oPrint:SayAlign( nLin, 239, STR0001 + cDia, oArial05N, 100, 100, , 0 ) //"TOTAL DO DIA "
	
		For nlI := 1 To len(aTotDia)   
		
			lPrint := .F.                             
                        			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Existe valores de totalizacao de ICMS para impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( aTotDia[nlI, 1] + aTotDia[nlI, 2] + aTotDia[nlI, 3] + aTotDia[nlI, 4] ) > 0
				
				If (aTotDia[nlI, 1] + aTotDia[nlI, 2] ) > 0 
					oPrint:SayAlign( nLin, 460, AllTrim( Str ( nlI ) ), oArial05, 100, 100 , , 0  )  								   					
					oPrint:SayAlign( nLin, 420, Transform( aTotDia[nlI, 1], cPicture ), oArial05, 100, 100, , 1 ) 	
					oPrint:SayAlign( nLin, 492, Transform( aTotDia[nlI, 2], cPicture ), oArial05, 100, 100 , , 1 )  					
				EndIf                                                                                                                  
											                                                                         
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se Existe valores de totalizacao de IPI para impressao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			                                             
				If ( aTotDia[nlI, 3] + aTotDia[nlI, 4] ) > 0 
					oPrint:SayAlign( nLin, 601, AllTrim( Str ( nlI ) ), oArial05, 100, 100, , 0 )                                    
					oPrint:SayAlign( nLin, 562, Transform( aTotDia[nlI, 3], cPicture ), oArial05, 100, 100, , 1 ) 							
					oPrint:SayAlign( nLin, 631, Transform( aTotDia[nlI, 4], cPicture ), oArial05, 100, 100 , , 1 )								
				EndIf     			                                                                                                   
				lPrint := .T.												
			Else
				If aTotDia[nlI,5]
					oPrint:SayAlign( nLin, 420, Transform( aTotDia[nlI, 1], cPicture ), oArial05, 100, 100, , 1 ) 	
					oPrint:SayAlign( nLin, 492, Transform( aTotDia[nlI, 2], cPicture ), oArial05, 100, 100 , , 1 )  				
					oPrint:SayAlign( nLin, 562, Transform( aTotDia[nlI, 3], cPicture ), oArial05, 100, 100, , 1 ) 							
					oPrint:SayAlign( nLin, 631, Transform( aTotDia[nlI, 4], cPicture ), oArial05, 100, 100 , , 1 )									
					lPrint := .T.
				EndIf
			EndIf
												
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso tenha sido realizada a impressao avanco para a proxima ³
			//³linha de impressao                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lPrint
				nLin += 10
			EndIf
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reinicializo as variaveis para a impressao do total do proximo dia³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aTotDia[nlI, 1] := 0
			aTotDia[nlI, 2] := 0	
			aTotDia[nlI, 3] := 0
			aTotDia[nlI, 4] := 0								
		Next nlI
	EndIf  	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModelo == "P2"                                  
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se Existe Valores de Totalizacao a ser impresso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aTotDia) > 0
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a impressao dos valores de totalizacao por Dia                 ³
		//³                                                                       ³
		//³No caso do relatorio P1A eh impressa uma linha referente aos valores de³
		//³ICMS e outra kinha referente aos valores de IPI                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLin += 15
		oPrint:SayAlign( nLin, 186, STR0001 + cDia, oArial06N ,100, 100 , , 0 )  //"TOTAL DO DIA "                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
				
		For nlI := 1 To LEN(aTotDia)						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Existe valores de totalizacao de ICMS para impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If 		(nlI == 1) 
				oPrint:SayAlign( nLin, 316, STR0002, oArial06,100, 100 , , 0 ) //"ICMS"
            ElseIf 	(nlI == 2)
				oPrint:SayAlign( nLin, 316, STR0003, oArial06,100, 100 , , 0 ) //"IPI"      
			ElseIf 	(nlI == 3)
				oPrint:SayAlign( nLin, 316, "ST", oArial06,100, 100 , , 0 ) //"st"      
			EndIf
			oPrint:SayAlign( nLin, 323, Transform( aTotDia[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 )
			IIf(aTotDia[nlI, 2]  >= 0,oPrint:SayAlign( nLin, 460, Transform( aTotDia[nlI, 2], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
			IIf(aTotDia[nlI, 3]  >= 0,oPrint:SayAlign( nLin, 543, Transform( aTotDia[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
			IIf(aTotDia[nlI, 4]  >= 0,oPrint:SayAlign( nLin, 623, Transform( aTotDia[nlI, 4], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
			nLin += 10
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reinicializo as variaveis para a impressao do total do proximo dia³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aTotDia[nlI, 1] := 0
			aTotDia[nlI, 2] := 0
			aTotDia[nlI, 3] := 0
			aTotDia[nlI, 4] := 0
		Next nlI
	EndIf	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P2A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModelo == "P2A"                                  
		
		If Len ( aTotDia ) > 0						
			oPrint:SayAlign( nLin, 202, STR0001 + cDia, oArial05N ,100, 100 , , 0 )  //"TOTAL DO DIA "                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          
					
			For nlI := 1 To Len( aTotDia )						
				
				//oPrint:SayAlign( nLin, 380, Transform( aTotDia[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 )
				Iif(aTotDia[nlI, 2]  > 0, oPrint:SayAlign( nLin, 343, Transform( aTotDia[nlI, 2], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
				Iif(aTotDia[nlI, 3]  > 0, oPrint:SayAlign( nLin, 480, Transform( aTotDia[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
				Iif(aTotDia[nlI, 4]  > 0, oPrint:SayAlign( nLin, 563, Transform( aTotDia[nlI, 4], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
				Iif(aTotDia[nlI, 5]  > 0, oPrint:SayAlign( nLin, 643, Transform( aTotDia[nlI, 5], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
				nLin += 10
							
			Next nlI
		EndIf
		aTotDia := {}									 		
EndIf

Return ( Nil )  

//-----------------------------------------------------------------------------------
/*/{Protheus.doc} xFunTCFOP
Realiza a Impressao dos Totalizadores por CFOP para os Registros de Entrada 
e Saida (P1/P1A)

@Param	aValCFOP - Array com o totalizador por CFOP
		nPos1	 - Posicao do array para impressao dos totalizadores 1.000
		nPos2  	 - Posicao do array para impressao dos totalizadores 2.000
		nPos3	 - Posicao do array para impressao dos totalizadores 3.000
		cModelo  - Modelo do Relatorio que esta sendo impresso ( P1 / P1A ) 
		nPag	 - Pagina atual do relatorio
		
@Return ( Nil )		

@author Fabio Santana / Rodrigo Aguilar
@since 26/10/2012
@version 1.0
/*/  
//-----------------------------------------------------------------------------------
Function xFunTCFOP( aValCFOP, nPos1 , nPos2 , nPos3 , cModelo, nPag )          

Local cCfopAnt := " "
Local cIniCfo  := " "

Local aSubCFOP := {}
Local aTotCFOP := {}

Local nX  := 0 
Local nlI := 0        
Local nPost := 0 

Local lFirst := .T.     
  
Default cModelo	 := "P1A"
Default nPos1 	 := 0
Default nPos2 	 := 0
Default nPos3 	 := 0
Default nPag     := 0   
Default aValCFOP := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do Array aValCFOP (Modelo P1)  ³
//³                                         ³
//³Posicao 1 - CFOP                         ³
//³Posicao 2 - Codigo de Valor Fiscal ICMS  ³
//³Posicao 3 - Base de Calculo de ICMS      ³
//³Posicao 4 - Valor do ICMS                ³
//³Posicao 5 - Codigo de Valor Fiscal IPI   ³
//³Posicao 6 - Base de Calculo de IPI       ³
//³Posicao 7 - Valor do IPI                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P1A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If cModelo == "P1A" 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se Existem Valores de Totalizacao para Impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aValCFOP) > 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe Valor de Impressao para os CFOPs 1.000³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPos1 > 0								
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Criacao de uma nova pagina para a impressao dos ³
			//³totalizadores                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLin := 210
			xFunLayout(2,@nPag,cModelo)    
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Say( nLin,040,STR0004,oArial09N) //"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL"
			nLin += 20			
			oPrint:Say( nLin,040,STR0005,oArial09N) //"1.000 ENTRADAS DE DENTRO DO ESTADO"
		    		    		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao dos CFOPs, o mesmo esta em ordem crescente, ou seja, ao³
			//³se deparar com os CFOPs de inicio 2 ou 3 aborto o loop                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nPos1 := 1 to Len(aValCFOP)											
								
			   	If SubStr(aValCFOP[nPos1][1],1,1) == "2" .Or. SubStr(aValCFOP[nPos1][1],1,1) == "3"	   	
			   		Exit
			   	EndIf 				
				
				nLin += 10		
				oPrint:SayAlign( nLin,431,aValCFOP[nPos1][1],oArial06 ,100, 100 , , 0 )
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo de imopsto que esta sendo processado para impressao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If AllTrim(aValCFOP[nPos1][2]) $ cCodTICM
					oPrint:SayAlign( nLin,466,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
				ElseIf AllTrim(aValCFOP[nPos1][2]) $ cCodTIPI
					oPrint:SayAlign( nLin,466,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIF
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a Base de Calculo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oPrint:SayAlign( nLin,515,aValCFOP[nPos1][3],oArial06 ,100, 100 , , 0 )
				oPrint:SayAlign( nLin,495,Transform(aValCFOP[nPos1][5],cPicture),oArial06,100, 100 , , 1 )
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somente realiza a impressao do valor do imposto quando o codigo for igual a 1 - Operacoes com Credito do Imposto³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aValCFOP[nPos1][3] == "1 "
					oPrint:SayAlign( nLin,615,Transform(aValCFOP[nPos1][6],cPicture),oArial06,100, 100 , , 1 )
				EndIf  
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somo valores para o SUBTOTAL e TOTAL³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ((nPos := aScan (aSubCFOP, {|aX| aX[1] == aValCFOP[nPos1][2] .And. aX[2] == aValCFOP[nPos1][3]}))==0)				
					AADD(aSubCFOP,{aValCFOP[nPos1][2],aValCFOP[nPos1][3],aValCFOP[nPos1][5],aValCFOP[nPos1][6]})			
				Else
					aSubCFOP[nPos][3] += aValCFOP[nPos1][5]
					aSubCFOP[nPos][4] += aValCFOP[nPos1][6]
				EndIf                                                                                   
				
				If ((nPos := aScan (aTotCFOP, {|aX| aX[1] == aValCFOP[nPos1][2] .And. aX[2] == aValCFOP[nPos1][3]}))==0)				
					AADD(aTotCFOP,{aValCFOP[nPos1][2],aValCFOP[nPos1][3],aValCFOP[nPos1][5],aValCFOP[nPos1][6]})			
				Else
					aTotCFOP[nPos][3] += aValCFOP[nPos1][5]
					aTotCFOP[nPos][4] += aValCFOP[nPos1][6]
				EndIf																			
		   	    		   	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para que quando ultrapassada a qtde maxima de³
				///³linhas seja realizada a quebra                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   	If nLin > 470 
		    	   	nLin := 210
		  			xFunLayout(1,@nPag,cModelo)
			   	EndIf 			   				   			
			Next
						 			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao do SUBTOTAL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLin += 15		
			oPrint:SayAlign( nLin,040,STR0006,oArial09N ,100, 100 , , 0 )//"SUBTOTAL"
			
			For nX := 1 to Len(aSubCFOP)
				
				nLin += 05
				
				If aSubCFOP[nX][01] == '02'
					oPrint:SayAlign( nLin,466,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
				ElseIf aSubCFOP[nX][01] == '04'
					oPrint:SayAlign( nLin,466,"ST",oArial06 ,100, 100 , , 0 )//"st"
				ElseIf aSubCFOP[nX][01] $ cCodTIPI
					oPrint:SayAlign( nLin,466,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIf			                                                        
				
				oPrint:SayAlign( nLin,509,aSubCFOP[nX][2],oArial06 ,100, 100 , , 0 )
				oPrint:SayAlign( nLin,495,Transform(aSubCFOP[nX][3],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,615,Transform(aSubCFOP[nX][4],cPicture),oArial06,100, 100 , , 1 )
				nLin += 05
				
			Next
			aSubCFOP := {}
		EndIF    
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe Valor de Impressao para os CFOPs 2.000³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPos2 > 0						
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Criacao de uma nova pagina para a impressao dos ³
			//³totalizadores                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			nLin := 210
			xFunLayout(2,@nPag,cModelo)                                  
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			oPrint:Say( nLin,040,STR0004,oArial09N) //"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL"
			nLin += 20			
			oPrint:Say( nLin,040,STR0007,oArial09N ) //"2.000 ENTRADAS DE FORA DO ESTADO"
		    		                        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao dos CFOPs, o mesmo esta em ordem crescente, ou seja, ao³
			//³se deparar com os CFOPs de inicio 3 aborto o loop	                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		    		    
			For nPos2 := nPos2 to Len(aValCFOP)											
								
			   	If SubStr(aValCFOP[nPos2][1],1,1) == "3"	   	
			   		Exit
			   	EndIf 				
						
				nLin += 10		
				oPrint:SayAlign( nLin,431,aValCFOP[nPos2][1],oArial06 ,100, 100 , , 0 )
		        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo de imopsto que esta sendo processado para impressao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				If AllTrim(aValCFOP[nPos2][2]) $ cCodTICM
					oPrint:SayAlign( nLin,466,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
				ElseIf AllTrim(aValCFOP[nPos2][2]) $ cCodTIPI
					oPrint:SayAlign( nLin,466,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIf
		        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a Base de Calculo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				oPrint:SayAlign( nLin,509,aValCFOP[nPos2][3],oArial06 ,100, 100 , , 0 )
				oPrint:SayAlign( nLin,495,Transform(aValCFOP[nPos2][5],cPicture),oArial06,100, 100 , , 1 )
			    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somente realiza a impressao do valor do imposto quando o codigo for igual a 1 - Operacoes com Credito do Imposto³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				If aValCFOP[nPos2][3] == "1 "
					oPrint:SayAlign( nLin,615,Transform(aValCFOP[nPos2][6],cPicture),oArial06,100, 100 , , 1 )
				EndIf 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somo valores para o SUBTOTAL e TOTAL³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If ((nPos := aScan (aSubCFOP, {|aX| aX[1] == aValCFOP[nPos2][2] .And. aX[2] == aValCFOP[nPos2][3]}))==0)				
					AADD(aSubCFOP,{aValCFOP[nPos2][2],aValCFOP[nPos2][3],aValCFOP[nPos2][5],aValCFOP[nPos2][6]})			
				Else
					aSubCFOP[nPos][3] += aValCFOP[nPos2][5]
					aSubCFOP[nPos][4] += aValCFOP[nPos2][6]
				EndIf
				
				If ((nPos := aScan (aTotCFOP, {|aX| aX[1] == aValCFOP[nPos2][2] .And. aX[2] == aValCFOP[nPos2][3]}))==0)				
					AADD(aTotCFOP,{aValCFOP[nPos2][2],aValCFOP[nPos2][3],aValCFOP[nPos2][5],aValCFOP[nPos2][6]})			
				Else
					aTotCFOP[nPos][3] += aValCFOP[nPos2][5]
					aTotCFOP[nPos][4] += aValCFOP[nPos2][6]
				EndIf																			

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para que quando ultrapassada a qtde maxima de³
				//³linhas seja realizada a quebra                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			   	If nLin > 470 		   
		    	   	nLin := 210
		  			xFunLayout(1,@nPag,cModelo)		    
			   	EndIf 			   				   			
			Next 			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao do SUBTOTAL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			nLin += 15
			oPrint:SayAlign( nLin,040,STR0006,oArial09N ,100, 100 , , 0 ) //"SUBTOTAL"
			
			For nX := 1 to Len(aSubCFOP)
				
				nLin += 05
				
				If aSubCFOP[nX][01] $ cCodTICM
					oPrint:SayAlign( nLin,466,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
				ElseIf aSubCFOP[nX][01] $ cCodTIPI
					oPrint:SayAlign( nLin,466,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIF			
				oPrint:SayAlign( nLin,509,aSubCFOP[nX][2],oArial06 ,100, 100 , , 0 )
				oPrint:SayAlign( nLin,495,Transform(aSubCFOP[nX][3],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,615,Transform(aSubCFOP[nX][4],cPicture),oArial06,100, 100 , , 1 )
				nLin += 05
				
			Next	
			aSubCFOP := {}				            			   				   				
		EndIF    
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe Valor de Impressao para os CFOPs 3.000³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If nPos3 > 0						                    
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Criacao de uma nova pagina para a impressao dos ³
			//³totalizadores                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			nLin := 210
			xFunLayout(2,@nPag,cModelo)    
			                                                    			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			oPrint:Say( nLin,040,STR0004,oArial09N) //"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL"
			nLin += 20			
			oPrint:Say( nLin,040,STR0008,oArial09N) //"3.000 ENTRADAS DO EXTERIOR"

			For nPos3 := nPos3 to Len(aValCFOP)											
								
				nLin += 10		
				oPrint:SayAlign( nLin,431,aValCFOP[nPos3][1],oArial06 ,100, 100 , , 0 )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo de imopsto que esta sendo processado para impressao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If AllTrim(aValCFOP[nPos3][2]) $ cCodTICM
					oPrint:SayAlign( nLin,466,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
				ElseIf AllTrim(aValCFOP[nPos3][2]) $ cCodTIPI  			
					oPrint:SayAlign( nLin,466,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIF
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a Base de Calculo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				oPrint:SayAlign( nLin,509,aValCFOP[nPos3][3],oArial06 ,100, 100 , , 0 )
				oPrint:SayAlign( nLin,495,Transform(aValCFOP[nPos3][5],cPicture),oArial06,100, 100 , , 1 )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somente realiza a impressao do valor do imposto quando o codigo for igual a 1 - Operacoes com Credito do Imposto³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If aValCFOP[nPos3][3] == "1 "			
					oPrint:SayAlign( nLin,615,Transform(aValCFOP[nPos3][6],cPicture),oArial06,100, 100 , , 1 )
				EndIF					
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somo valores para o SUBTOTAL e TOTAL³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If ((nPos := aScan (aSubCFOP, {|aX| aX[1] == aValCFOP[nPos3][2] .And. aX[2] == aValCFOP[nPos3][3]}))==0)				
					AADD(aSubCFOP,{aValCFOP[nPos3][2],aValCFOP[nPos3][3],aValCFOP[nPos3][5],aValCFOP[nPos3][6]})			
				Else
					aSubCFOP[nPos][3] += aValCFOP[nPos3][5]
					aSubCFOP[nPos][4] += aValCFOP[nPos3][6]
				EndIf  
				
				If ((nPos := aScan (aTotCFOP, {|aX| aX[1] == aValCFOP[nPos3][2] .And. aX[2] == aValCFOP[nPos3][3]}))==0)				
					AADD(aTotCFOP,{aValCFOP[nPos3][2],aValCFOP[nPos3][3],aValCFOP[nPos3][5],aValCFOP[nPos3][6]})			
				Else								
					aTotCFOP[nPos][3] += aValCFOP[nPos3][5]
					aTotCFOP[nPos][4] += aValCFOP[nPos3][6]
				EndIf									
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para que quando ultrapassada a qtde maxima de³
				//³linhas seja realizada a quebra                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ																				
			   	If nLin > 470 
		    	   	nLin := 210
		  			xFunLayout(1,@nPag,cModelo)
			   	EndIf 			   				   			
			Next 	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao do SUBTOTAL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
			nLin += 15
			oPrint:SayAlign( nLin,040,STR0006,oArial09N ,100, 100 , , 0 )//"SUBTOTAL"
		
			For nX := 1 to Len(aSubCFOP)
				
				nLin += 05
				
				If aSubCFOP[nX][01] $ cCodTICM
					oPrint:SayAlign( nLin,466,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
				ElseIf aSubCFOP[nX][01] $ cCodTIPI
					oPrint:SayAlign( nLin,466,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIF			
				oPrint:SayAlign( nLin,509,aSubCFOP[nX][2],oArial06 ,100, 100 , , 0 )
				oPrint:SayAlign( nLin,495,Transform(aSubCFOP[nX][3],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,615,Transform(aSubCFOP[nX][4],cPicture),oArial06,100, 100 , , 1 )
				nLin += 05
				
			Next	
			aSubCFOP := {}			            			   				   				
		EndIF 
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Impressao do Total do Relatorio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPos1 > 0 .Or. nPos2 > 0 .Or. nPos3 > 0 
			nLin += 20		 								
			oPrint:SayAlign( nLin,040,STR0009,oArial09N ,100, 100 , , 0 ) //"TOTAL"
			
			For nX := 1 to Len(aTotCFOP)
		
				nLin += 05
				
				If aTotCFOP[nX][01] $ cCodTICM
					oPrint:SayAlign( nLin,466,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
				ElseIf aTotCFOP[nX][01] $ cCodTIPI
					oPrint:SayAlign( nLin,466,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIF
				
				oPrint:SayAlign( nLin,509,aTotCFOP[nX][2],oArial06 ,100, 100 , , 0 )
				oPrint:SayAlign( nLin,495,Transform(aTotCFOP[nX][3],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,615,Transform(aTotCFOP[nX][4],cPicture),oArial06,100, 100 , , 1 )
				nLin += 05
		
			Next	            			   				   				
		EndIf         
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModelo == "P1"    
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa as variaveis de totalizadores locais por tipo de CFOP           ³
	//³e ordena a impressao dos totalizadores por CFOP + CODIGO DE VALORES FISCAIS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aValCFOP := aSort(aValCFOP,,, { |x, y| x[1]+x[2] < y[1]+y[2]  })
	aSubCFOP := {{0,0,0,0},{0,0,0,0},{0,0,0,0}}																
	aTotCFOP := {{0,0,0,0},{0,0,0,0},{0,0,0,0}}															
		
	For nX:=1 To Len(aValCFOP)        	    	
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Trocou o CFOP, neste caso deve-se realizar a totalizacao dos³
		//³valores e exibicao do SUBTOTAL                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cIniCfo <> Left( aValCFOP[nX][1], 1 )
		    		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para que o SUBTOTAL nao seja impresso para o primeiro³
			//³item do CFOP                                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lFirst                   
			
				nLin += 20				  				
				oPrint:Say( nLin, 33, STR0006, oArial09N )//"SUBTOTAL"
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a Impressao dos totalizadores por codigo fiscal³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 3  				
										
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se existem valores de ICMS a serem impressos³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aSubCFOP[ nlI, 1] + aSubCFOP[ nlI, 2] > 0
														
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Imprime o Codigo de Valor Fiscal (SUBTOTAL) ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						oPrint:SayAlign( nLin, 460, Alltrim(Str(nlI)), oArial05 ,100, 100, , 0 )	
			            			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Imprime a Base de Calculo de ICMS (SUBTOTAL)³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If aSubCFOP[ nlI, 1] > 0
							oPrint:SayAlign( nLin, 420, Transform( aSubCFOP[ nlI, 1], cPicture ), oArial05 ,100, 100, , 1 )      
						EndIf
												
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Imprime o Valor de ICMS (SUBTOTAL)³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If aSubCFOP[ nlI, 2] > 0
							oPrint:SayAlign( nLin, 492, Transform( aSubCFOP[ nlI, 2], cPicture ), oArial05 ,100, 100, , 1 )      
						EndIf
			
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se existem valores de IPI a serem impressos ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
					If aSubCFOP[ nlI, 3] + aSubCFOP[ nlI, 4] > 0
												
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Imprime o codigo de valor fiscal (SUBTOTAL)³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						oPrint:SayAlign( nLin, 601, AllTrim(Str(nlI)), oArial05,100, 100, , 0 )                                     
												
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Imprime a Base de Calculo de IPI (SUBTOTAL)³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If aSubCFOP[ nlI, 3] > 0
							oPrint:SayAlign( nLin, 562, Transform( aSubCFOP[ nlI, 3], cPicture ), oArial05 ,100, 100, , 1 )      
						EndIf
												
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Imprime o Valor de IPI (SUBTOTAL)³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If aSubCFOP[ nlI, 4] > 0
							oPrint:SayAlign( nLin, 631, Transform( aSubCFOP[ nlI, 4], cPicture ), oArial05 ,100, 100, , 1 )      
						EndIf						
					EndIf
																									
					nLin += 10
				Next
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Zero a variavel de Totalizacao por tipo de CFOP ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aSubCFOP := {{0,0,0,0},{0,0,0,0},{0,0,0,0}}
			EndIf
								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizo variavel de controle do tipo de CFOP³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cIniCfo := Left( aValCFOP[nX][1], 1 )
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Indico que no proximo Loop estou executando o primeiro registro do proximo³
			//³CFOP, assim nao deve ser realizada a impressao dos totalizadores          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lFirst  := .T.
		EndIf
	    	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando for a primeira impressao realizo a impressao dos titulos conforme abaixo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lFirst
		            		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Crio nova pagina para impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLin := 210
			xFunLayout( 2, @nPag, cModelo )  		
			
			oPrint:Box( 200,20,570,300,"-2")
			If cIniCfo == "1"
				oPrint:Say( nLin,48,STR0004,oArial09N)//"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL"
				nLin += 25			
				oPrint:Say( nLin,75,STR0005,oArial09N)//"1.000 ENTRADAS DE DENTRO DO ESTADO"		            			
			ElseIf cIniCfo == "2"
				oPrint:Say( nLin,48,STR0004,oArial09N)//"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL"
				nLin += 25			
				oPrint:Say( nLin,75,STR0007,oArial09N)//"2.000 ENTRADAS DE FORA DO ESTADO"
			ElseIf cIniCfo == "3"
				oPrint:Say( nLin,48,STR0004,oArial09N)//"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL"
				nLin += 25			
				oPrint:Say( nLin,75,STR0008,oArial09N)//"3.000 ENTRADAS DO EXTERIOR"
			EndIf
						    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Indico que a partir deste momento posso realizar a impressao dos³
			//³totalizadores                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lFirst := .F.			
		EndIf           
		
		nLin += 15    
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Apenas quando trocar o CFOP realizo a impressao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cCfopAnt <> aValCFOP[nX,01]
			oPrint:SayAlign( nLin, 429, aValCFOP[nX,01], oArial05 ,100, 100, , 0 )												
		EndIf
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Impressao do Codigo de Valor Fiscal (ICMS)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:SayAlign( nLin, 460, aValCFOP[nX,02], oArial05 ,100, 100, , 0 )		 					                         
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a impressao da Base de Calculo de ICMS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aValCFOP[nX,03] > 0 
			oPrint:SayAlign( nLin, 420, Transform( aValCFOP[nX,03], cPicture ), oArial05 ,100, 100, , 1 )      
		EndIf
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Impressao do Valor de ICMS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aValCFOP[nX,04] > 0  .And. ALLTRIM(aValCFOP[nX,02]) == "1"
			oPrint:SayAlign( nLin, 492, Transform( aValCFOP[nX,04], cPicture ), oArial05 ,100, 100, , 1 )      
		EndIf           
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Impressao do Codigo de Valor Fiscal (IPI) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		oPrint:SayAlign( nLin, 601, aValCFOP[nX,05], oArial05,100, 100, , 0 )													    
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a impressao da Base de Calculo de IPI³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aValCFOP[nX,06] > 0
			oPrint:SayAlign( nLin, 562, Transform( aValCFOP[nX,06], cPicture ), oArial05 ,100, 100, , 1 )      
		EndIf
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a impressao do valor de IPI³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aValCFOP[nX,07] > 0 .And. ALLTRIM(aValCFOP[nX,05]) == "1"  
			oPrint:SayAlign( nLin, 631, Transform( aValCFOP[nX,07], cPicture ), oArial05 ,100, 100, , 1 )      
		EndIf
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a soma dos valores de Totais e Subtotais (ICMS)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ALLTRIM(aValCFOP[nX,02]) == "1" 									
			aSubCFOP[1,1] += aValCFOP[nX,03]
			aSubCFOP[1,2] += aValCFOP[nX,04]
			aTotCFOP[1,1] += aValCFOP[nX,03]
			aTotCFOP[1,2] += aValCFOP[nX,04]
		ElseIf ALLTRIM(aValCFOP[nX,02]) == "2" 																 				
			aSubCFOP[2,1] += aValCFOP[nX,03]
			aTotCFOP[2,1] += aValCFOP[nX,03]
		ElseIf ALLTRIM(aValCFOP[nX,02]) == "3" 												 								
			aSubCFOP[3,1] += aValCFOP[nX,03]
			aTotCFOP[3,1] += aValCFOP[nX,03]			
		EndIf		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a soma dos valores de Totais e Subtotais (IPI)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ALLTRIM(aValCFOP[nX,05]) == "1" 									
			aSubCFOP[1,3] += aValCFOP[nX,06]
			aSubCFOP[1,4] += aValCFOP[nX,07]
			aTotCFOP[1,3] += aValCFOP[nX,06]
			aTotCFOP[1,4] += aValCFOP[nX,07]			
		ElseIf ALLTRIM(aValCFOP[nX,05]) == "2" 																 				
			aSubCFOP[2,3] += aValCFOP[nX,06]
			aTotCFOP[2,3] += aValCFOP[nX,06]
		ElseIf ALLTRIM(aValCFOP[nX,05]) == "3" 												 								
			aSubCFOP[3,3] += aValCFOP[nX,06]
			aTotCFOP[3,3] += aValCFOP[nX,06]			
		EndIf		
					 			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza CFOP que esta sendo processado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLin 	+= 10                            				      
		cCfopAnt := aValCFOP[nX,01]		
								
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se estourou o tamanho maximo da pagina para realizar ³
		//³a quebra                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	If nLin > 470 
	   		nLin := 210
  			xFunLayout( 1, @nPag, cModelo)
	   	EndIf 	
				
	Next nX       
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a impressao dos Subtotais para o ultimo registro e tambem a³
	//³impressao do total geral                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lFirst  
		
		nLin += 20		            
		oPrint:Say( nLin, 33, STR0006, oArial09N )//"SUBTOTAL"
		
		For nlI := 1 To 3  
							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existem valores de ICMS a serem impressos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aSubCFOP[ nlI, 1] + aSubCFOP[ nlI, 2] > 0
	            				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a impressao do codigo de valor fiscal de ICMS (SUBTOTAL)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oPrint:SayAlign( nLin, 460, Alltrim(Str(nlI)), oArial05 ,100, 100, , 0 )	
	            				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a impressao da Base de Calculo de ICMS (SUBTOTAL) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aSubCFOP[ nlI, 1] > 0
					oPrint:SayAlign( nLin, 420, Transform( aSubCFOP[ nlI, 1], cPicture ), oArial05 ,100, 100, , 1 )      
				EndIf
												
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a Impressao do Valor de ICMS (SUBTOTAL)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aSubCFOP[ nlI, 2] > 0
					oPrint:SayAlign( nLin, 492, Transform( aSubCFOP[ nlI, 2], cPicture ), oArial05 ,100, 100, , 1 )      
				EndIf
	
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existem valores de IPI a serem impressos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If aSubCFOP[ nlI, 3] + aSubCFOP[ nlI, 4] > 0
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a impressao do codigo de valor fiscal de IPI (SUBTOTAL) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				oPrint:SayAlign( nLin, 601, AllTrim(Str(nlI)), oArial05,100, 100, , 0 )                                     
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a impressao da Base de Calculo de IPI (SUBTOTAL)  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If aSubCFOP[ nlI, 3] > 0
					oPrint:SayAlign( nLin, 562, Transform( aSubCFOP[ nlI, 3], cPicture ), oArial05 ,100, 100, , 1 )      
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a Impressao do Valor de IPI (SUBTOTAL) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If aSubCFOP[ nlI, 4] > 0
					oPrint:SayAlign( nLin, 631, Transform( aSubCFOP[ nlI, 4], cPicture ), oArial05 ,100, 100, , 1 )      
				EndIf						
			EndIf                                         
			
			nLin += 10
		Next   
		
		nLin += 10		            
		oPrint:Say( nLin, 33, STR0009, oArial09N )//"TOTAL"
		
		For nlI := 1 To 3  		
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existem valores de ICMS a serem impressos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aTotCfop[ nlI, 1] + aTotCfop[ nlI, 2] > 0
	            				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a impresao do codigo de valor fiscal ICMS (TOTAL)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oPrint:SayAlign( nLin, 460, Alltrim(Str(nlI)), oArial05 ,100, 100, , 0 )	
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a impressao da Base de Calculo de ICMS (TOTAL)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aTotCfop[ nlI, 1] > 0
					oPrint:SayAlign( nLin, 420, Transform( aTotCfop[ nlI, 1], cPicture ), oArial05 ,100, 100, , 1 )      
				EndIf
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a impressao do valor de ICMS (TOTAL)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aTotCfop[ nlI, 2] > 0
					oPrint:SayAlign( nLin, 492, Transform( aTotCfop[ nlI, 2], cPicture ), oArial05 ,100, 100, , 1 )      
				EndIf
	
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existem valores de IPI a serem impressos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If aTotCfop[ nlI, 3] + aTotCfop[ nlI, 4] > 0
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a impresao do codigo de valor fiscal IPI (TOTAL) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				oPrint:SayAlign( nLin, 601, AllTrim(Str(nlI)), oArial05,100, 100, , 0 )                                     
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a impressao da Base de Calculo de IPI (TOTAL) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If aTotCfop[ nlI, 3] > 0
					oPrint:SayAlign( nLin, 562, Transform( aTotCfop[ nlI, 3], cPicture ), oArial05 ,100, 100, , 1 )      
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a impressao do valor de IPI (TOTAL) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If aTotCfop[ nlI, 4] > 0
					oPrint:SayAlign( nLin, 631, Transform( aTotCfop[ nlI, 4], cPicture ), oArial05 ,100, 100, , 1 )      
				EndIf						
			EndIf                                         
			
			nLin += 10
		Next														
	EndIf		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
ElseIf cModelo == "P2" 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se Existem Valores de Totalizacao para Impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aValCFOP) > 0
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe Valor de Impressao para os CFOPs 5.000³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPos1 > 0								
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Criacao de uma nova pagina para a impressao dos ³
			//³totalizadores                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLin := 235
			xFunLayout(2,@nPag,cModelo,,,nLin)    
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Say( nLin,040,STR0004,oArial09N) //"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL"
			nLin += 20			
			oPrint:Say( nLin,040,STR0068,oArial09N) //"5.000 SAIDAS DE DENTRO DO ESTADO"
		    		    		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao dos CFOPs, o mesmo esta em ordem crescente, ou seja, ao³
			//³se deparar com os CFOPs de inicio 6 ou 7 aborto o loop                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nPos1 := 1 to Len(aValCFOP)											
								
			   	If SubStr(aValCFOP[nPos1][1],1,1) == "6" .Or. SubStr(aValCFOP[nPos1][1],1,1) == "7"	   	
			   		Exit
			   	EndIf 				
				
				nLin += 10		
				oPrint:SayAlign( nLin,286,aValCFOP[nPos1][1],oArial06 ,100, 100 , , 0 )
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo de imopsto que esta sendo processado para impressao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If AllTrim(aValCFOP[nPos1][2]) == '02'
					oPrint:SayAlign( nLin,316,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"   
				elseIf AllTrim(aValCFOP[nPos1][2]) == '04'
					oPrint:SayAlign( nLin,316,"ST",oArial06 ,100, 100 , , 0 )//"st"	
				ElseIf AllTrim(aValCFOP[nPos1][2]) $ cCodTIPI
					oPrint:SayAlign( nLin,316,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIF
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a Base de Calculo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oPrint:SayAlign( nLin,323,Transform(aValCFOP[nPos1][5],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 543,Transform(aValCFOP[nPos1][8],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 623,Transform(aValCFOP[nPos1][9],cPicture),oArial06,100, 100 , , 1 )			

				//Imprime Observação caso seja ICMS Complementar ou ICMS ST
				If 	   alltrim(aValCFOP[nPos1][2] ) == "03" //ICMS COMPL
					oPrint:SayAlign( nLin,731,STR0072,oArial06,100,100,,0)		   						   			   	   							
				ElseIf 	alltrim(aValCFOP[nPos1][2]) == "04" //ICMS ST
					oPrint:SayAlign( nLin,731,STR0073,oArial06,100,100,,0)		   						   			   	   												
				EndIf

								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somente realiza a impressao do valor do imposto quando o codigo for igual a 1 - Operacoes com Credito do Imposto³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aValCFOP[nPos1][3] == "1"
					oPrint:SayAlign( nLin,460,Transform(aValCFOP[nPos1][6],cPicture),oArial06,100, 100 , , 1 )
				EndIf  
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somo valores para o SUBTOTAL e TOTAL³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ((nPos := aScan (aSubCFOP, {|aX| aX[1] == aValCFOP[nPos1][2] .And. aX[2] == aValCFOP[nPos1][3]}))==0)				
					AADD(aSubCFOP,{aValCFOP[nPos1][2],aValCFOP[nPos1][3],aValCFOP[nPos1][5],aValCFOP[nPos1][6],aValCFOP[nPos1][8],aValCFOP[nPos1][9]})			
				Else
					aSubCFOP[nPos][3] += aValCFOP[nPos1][5]
					aSubCFOP[nPos][4] += aValCFOP[nPos1][6]
					aSubCFOP[nPos][5] += aValCFOP[nPos1][8]
					aSubCFOP[nPos][6] += aValCFOP[nPos1][9]
				EndIf                                                                                   
				
				If ((nPos := aScan (aTotCFOP, {|aX| aX[1] == aValCFOP[nPos1][2] .And. aX[2] == aValCFOP[nPos1][3]}))==0)				
					AADD(aTotCFOP,{aValCFOP[nPos1][2],aValCFOP[nPos1][3],aValCFOP[nPos1][5],aValCFOP[nPos1][6],aValCFOP[nPos1][8],aValCFOP[nPos1][9]})			
				Else
					aTotCFOP[nPos][3] += aValCFOP[nPos1][5]
					aTotCFOP[nPos][4] += aValCFOP[nPos1][6]
					aSubCFOP[nPos][5] += aValCFOP[nPos1][8]
					aSubCFOP[nPos][6] += aValCFOP[nPos1][9]
				EndIf																			
		   	    		   	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para que quando ultrapassada a qtde maxima de³
				//³linhas seja realizada a quebra                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			   	If nLin > 470 
		    	   	nLin := 210
		  			xFunLayout(1,@nPag,cModelo)
			   	EndIf 			   				   			
			Next
						 			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao do SUBTOTAL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLin += 15		
			oPrint:SayAlign( nLin,040,STR0006,oArial09N ,100, 100 , , 0 )//"SUBTOTAL"
			
			For nX := 1 to Len(aSubCFOP)
				
				nLin += 05
				If aSubCFOP[nX][01] $ '02'
					oPrint:SayAlign( nLin,316,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
				ElseIf aSubCFOP[nX][01] $ '04'
					oPrint:SayAlign( nLin,316,"ST",oArial06 ,100, 100 , , 0 )//"st"		
				ElseIf aSubCFOP[nX][01] $ cCodTIPI
					oPrint:SayAlign( nLin,316,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIf			                                                        
				oPrint:SayAlign( nLin,323,Transform(aSubCFOP[nX][3],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,460,Transform(aSubCFOP[nX][4],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,543, Transform(aSubCFOP[nX][5],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,623, Transform(aSubCFOP[nX][6],cPicture),oArial06,100, 100 , , 1 )

				//Imprime Observação caso seja ICMS Complementar ou ICMS ST
				If 		aSubCFOP[nX][1] == "03" //ICMS COMPL
					oPrint:SayAlign( nLin,731,STR0072,oArial06,100,100,,0)		   						   			   	   							
				ElseIf 	aSubCFOP[nX][1] == "04" //ICMS ST
					oPrint:SayAlign( nLin,731,STR0073,oArial06,100,100,,0)		   						   			   	   												
				EndIf
				
				nLin += 05
				
			Next
			aSubCFOP := {}
		EndIF    
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe Valor de Impressao para os CFOPs 6.000³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPos2 > 0						
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Criacao de uma nova pagina para a impressao dos ³
			//³totalizadores                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			nLin := 235
			xFunLayout(2,@nPag,cModelo,,,nLin)                                  
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			oPrint:Say( nLin,040,STR0004,oArial09N) //"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL"
			nLin += 20			
			oPrint:Say( nLin,040,STR0069,oArial09N ) //"6.000 ENTRADAS DE FORA DO ESTADO"
		    		                        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao dos CFOPs, o mesmo esta em ordem crescente, ou seja, ao³
			//³se deparar com os CFOPs de inicio 3 aborto o loop	                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		    		    
			For nPos2 := nPos2 to Len(aValCFOP)											
								
			   	If SubStr(aValCFOP[nPos2][1],1,1) == "7"	   	
			   		Exit
			   	EndIf 				
				nLin += 10		
				oPrint:SayAlign( nLin,286,aValCFOP[nPos2][1],oArial06 ,100, 100 , , 0 )
		        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo de imopsto que esta sendo processado para impressao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				If AllTrim(aValCFOP[nPos2][2]) $ '02'
					oPrint:SayAlign( nLin,316,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
                ELSEIF AllTrim(aValCFOP[nPos2][2]) $ '04'
					oPrint:SayAlign( nLin,316,"ST",oArial06 ,100, 100 , , 0 )//"ICMS"			   
				ElseIf AllTrim(aValCFOP[nPos2][2]) $ cCodTIPI
					oPrint:SayAlign( nLin,316,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIf
		        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a Base de Calculo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				oPrint:SayAlign( nLin,323,Transform(aValCFOP[nPos2][5],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 543, Transform(aValCFOP[nPos2][8],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 623, Transform(aValCFOP[nPos2][9],cPicture),oArial06,100, 100 , , 1 )

				//Imprime Observação caso seja ICMS Complementar ou ICMS ST
				If 		aValCFOP[nPos2][2] == "03" //ICMS COMPL
					oPrint:SayAlign( nLin,731,STR0072,oArial06,100,100,,0)		   						   			   	   							
				ElseIf 	aValCFOP[nPos2][2] == "04" //ICMS ST
					oPrint:SayAlign( nLin,731,STR0073,oArial06,100,100,,0)		   						   			   	   												
				EndIf

			    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somente realiza a impressao do valor do imposto quando o codigo for igual a 1 - Operacoes com Credito do Imposto³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				If aValCFOP[nPos2][3] == "1"
					oPrint:SayAlign( nLin,460,Transform(aValCFOP[nPos2][6],cPicture),oArial06,100, 100 , , 1 )
				EndIf 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somo valores para o SUBTOTAL e TOTAL³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If ((nPos := aScan (aSubCFOP, {|aX| aX[1] == aValCFOP[nPos2][2] .And. aX[2] == aValCFOP[nPos2][3]}))==0)				
					AADD(aSubCFOP,{aValCFOP[nPos2][2],aValCFOP[nPos2][3],aValCFOP[nPos2][5],aValCFOP[nPos2][6],aValCFOP[nPos2][8],aValCFOP[nPos2][9]})			
				Else
					aSubCFOP[nPos][3] += aValCFOP[nPos2][5]
					aSubCFOP[nPos][4] += aValCFOP[nPos2][6]
					aSubCFOP[nPos][5] += aValCFOP[nPos2][8]
					aSubCFOP[nPos][6] += aValCFOP[nPos2][9]
				EndIf
				
				If ((nPost := aScan (aTotCFOP, {|aX| aX[1] == aValCFOP[nPos2][2] .And. aX[2] == aValCFOP[nPos2][3]}))==0)				
					AADD(aTotCFOP,{aValCFOP[nPos2][2],aValCFOP[nPos2][3],aValCFOP[nPos2][5],aValCFOP[nPos2][6],aValCFOP[nPos2][8],aValCFOP[nPos2][9]})			
				Else
					aTotCFOP[nPost][3] += aValCFOP[nPos2][5]
					aTotCFOP[nPost][4] += aValCFOP[nPos2][6]
					aTotCFOP[nPost][5] += aValCFOP[nPos2][8]
					aTotCFOP[nPost][6] += aValCFOP[nPos2][9]
				EndIf																			

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para que quando ultrapassada a qtde maxima de³
				//³linhas seja realizada a quebra                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			   	If nLin > 470 		   
		    	   	nLin := 210
		  			xFunLayout(1,@nPag,cModelo)		    
			   	EndIf 			   				   			
			Next 			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao do SUBTOTAL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			nLin += 15
			oPrint:SayAlign( nLin,040,STR0006,oArial09N ,100, 100 , , 0 ) //"SUBTOTAL"
			
			For nX := 1 to Len(aSubCFOP)
				
				nLin += 05
				
				If alltrim(aSubCFOP[nX][01]) == '02'
					oPrint:SayAlign( nLin,316,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
			    ELSEIF alltrim(aSubCFOP[nX][01] )== '04'
					oPrint:SayAlign( nLin,316,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
			   	ElseIf aSubCFOP[nX][01] $ cCodTIPI
					oPrint:SayAlign( nLin,316,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIF			
				oPrint:SayAlign( nLin,323,Transform(aSubCFOP[nX][3],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,460,Transform(aSubCFOP[nX][4],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,543, Transform(aSubCFOP[nX][5],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,623, Transform(aSubCFOP[nX][6],cPicture),oArial06,100, 100 , , 1 )

				//Imprime Observação caso seja ICMS Complementar ou ICMS ST
				If 		aSubCFOP[nX][1] == "03" //ICMS COMPL
					oPrint:SayAlign( nLin,731,STR0072,oArial06,100,100,,0)		   						   			   	   							
				ElseIf 	aSubCFOP[nX][1] == "04" //ICMS ST
					oPrint:SayAlign( nLin,731,STR0073,oArial06,100,100,,0)		   						   			   	   												
				EndIf

				nLin += 05
				
			Next	
			aSubCFOP := {}				            			   				   				
		EndIF    
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe Valor de Impressao para os CFOPs 7.000³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If nPos3 > 0						                    
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Criacao de uma nova pagina para a impressao dos ³
			//³totalizadores                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			nLin := 235
			xFunLayout(2,@nPag,cModelo,,,nLin)    
			                                                    			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			oPrint:Say( nLin,040,STR0004,oArial09N) //"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL"
			nLin += 20			
			oPrint:Say( nLin,040,STR0070,oArial09N) //"7.000 SAIDAS DO EXTERIOR"

			For nPos3 := nPos3 to Len(aValCFOP)											
								
				nLin += 10		
				oPrint:SayAlign( nLin,286,aValCFOP[nPos3][1],oArial06 ,100, 100 , , 0 )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo de imopsto que esta sendo processado para impressao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If AllTrim(aValCFOP[nPos3][2]) == '02' 
					oPrint:SayAlign( nLin,316,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
				ELSEIF AllTrim(aValCFOP[nPos3][2]) == '04'
					oPrint:SayAlign( nLin,316,"ST",oArial06 ,100, 100 , , 0 )//"ICMS"
				ElseIf AllTrim(aValCFOP[nPos3][2]) $ cCodTIPI  			
					oPrint:SayAlign( nLin,316,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIF
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a Base de Calculo³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				oPrint:SayAlign( nLin,323,Transform(aValCFOP[nPos3][5],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,543, Transform(aValCFOP[nPos3][8],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,623, Transform(aValCFOP[nPos3][9],cPicture),oArial06,100, 100 , , 1 )

				//Imprime Observação caso seja ICMS Complementar ou ICMS ST
				If 		aValCFOP[nPos3][2] == "03" //ICMS COMPL
					oPrint:SayAlign( nLin,731,STR0072,oArial06,100,100,,0)		   						   			   	   							
				ElseIf 	aValCFOP[nPos3][2] == "04" //ICMS ST
					oPrint:SayAlign( nLin,731,STR0073,oArial06,100,100,,0)		   						   			   	   												
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somente realiza a impressao do valor do imposto quando o codigo for igual a 1 - Operacoes com Credito do Imposto³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If aValCFOP[nPos3][3] == "1"			
					oPrint:SayAlign( nLin,460,Transform(aValCFOP[nPos3][6],cPicture),oArial06,100, 100 , , 1 )
				EndIF					
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somo valores para o SUBTOTAL e TOTAL³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If ((nPos := aScan (aSubCFOP, {|aX| aX[1] == aValCFOP[nPos3][2] .And. aX[2] == aValCFOP[nPos3][3]}))==0)				
					AADD(aSubCFOP,{aValCFOP[nPos3][2],aValCFOP[nPos3][3],aValCFOP[nPos3][5],aValCFOP[nPos3][6],aValCFOP[nPos1][8],aValCFOP[nPos1][9]})			
				Else
					aSubCFOP[nPos][3] += aValCFOP[nPos3][5]
					aSubCFOP[nPos][4] += aValCFOP[nPos3][6]
					aSubCFOP[nPos][5] += aValCFOP[nPos3][8]
					aSubCFOP[nPos][6] += aValCFOP[nPos3][9]
				EndIf  
				
				If ((nPos := aScan (aTotCFOP, {|aX| aX[1] == aValCFOP[nPos3][2] .And. aX[2] == aValCFOP[nPos3][3]}))==0)				
					AADD(aTotCFOP,{aValCFOP[nPos3][2],aValCFOP[nPos3][3],aValCFOP[nPos3][5],aValCFOP[nPos3][6],aValCFOP[nPos1][8],aValCFOP[nPos1][9]})			
				Else								
					aTotCFOP[nPos][3] += aValCFOP[nPos3][5]
					aTotCFOP[nPos][4] += aValCFOP[nPos3][6]
					aTotCFOP[nPos][5] += aValCFOP[nPos3][8]
					aTotCFOP[nPos][6] += aValCFOP[nPos3][9]
				EndIf									
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para que quando ultrapassada a qtde maxima de³
				//³linhas seja realizada a quebra                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ																				
			   	If nLin > 470 
		    	   	nLin := 210
		  			xFunLayout(1,@nPag,cModelo)
			   	EndIf 			   				   			
			Next 	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao do SUBTOTAL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
			nLin += 15
			oPrint:SayAlign( nLin,040,STR0006,oArial09N ,100, 100 , , 0 )//"SUBTOTAL"
		
			For nX := 1 to Len(aSubCFOP)
				
				nLin += 05
				
				If aSubCFOP[nX][01] $ cCodTICM
					oPrint:SayAlign( nLin,316,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
				ElseIf aSubCFOP[nX][01] $ cCodTIPI
					oPrint:SayAlign( nLin,316,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIF			
				oPrint:SayAlign( nLin,323,Transform(aSubCFOP[nX][3],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,460,Transform(aSubCFOP[nX][4],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,543, Transform(aSubCFOP[nX][5],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,623, Transform(aSubCFOP[nX][6],cPicture),oArial06,100, 100 , , 1 )

				//Imprime Observação caso seja ICMS Complementar ou ICMS ST
				If 		aSubCFOP[nX][1] == "03" //ICMS COMPL
					oPrint:SayAlign( nLin,731,STR0072,oArial06,100,100,,0)		   						   			   	   							
				ElseIf 	aSubCFOP[nX][1] == "04" //ICMS ST
					oPrint:SayAlign( nLin,731,STR0073,oArial06,100,100,,0)		   						   			   	   												
				EndIf

				nLin += 05
				
			Next	
			aSubCFOP := {}			            			   				   				
		EndIF 
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Impressao do Total do Relatorio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPos1 > 0 .Or. nPos2 > 0 .Or. nPos3 > 0 
			nLin += 20		 								
			oPrint:SayAlign( nLin,040,STR0009,oArial09N ,100, 100 , , 0 ) //"TOTAL"
			
			For nX := 1 to Len(aTotCFOP)
		
				nLin += 05
				
				If alltrim(aTotCFOP[nX][01]) == '02' 
						oPrint:SayAlign( nLin,316,STR0002,oArial06 ,100, 100 , , 0 )//"ICMS"
			    elseIf alltrim(aTotCFOP[nX][01]) == '04' 
						oPrint:SayAlign( nLin,316,"ST",oArial06 ,100, 100 , , 0 )//"St"
				ElseIf aTotCFOP[nX][01] $ cCodTIPI
					oPrint:SayAlign( nLin,316,STR0003,oArial06 ,100, 100 , , 0 )//"IPI"
				EndIF
				
				oPrint:SayAlign( nLin,323,Transform(aTotCFOP[nX][3],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,460,Transform(aTotCFOP[nX][4],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,543, Transform(aTotCFOP[nX][5],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,623, Transform(aTotCFOP[nX][6],cPicture),oArial06,100, 100 , , 1 )

				//Imprime Observação caso seja ICMS Complementar ou ICMS ST
				If 		aTotCFOP[nX][1] == "03" //ICMS COMPL
					oPrint:SayAlign( nLin,731,STR0072,oArial06,100,100,,0)		   						   			   	   							
				ElseIf 	aTotCFOP[nX][1] == "04" //ICMS ST
					oPrint:SayAlign( nLin,731,STR0073,oArial06,100,100,,0)		   						   			   	   												
				EndIf

				nLin += 05
		
			Next	            			   				   				
		EndIf         
	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P2A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
ElseIf cModelo == "P2A" 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se Existem Valores de Totalizacao para Impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aValCFOP) > 0
		
		cCfop    := "5"																				
		aValCFOP := aSort(aValCFOP,,, { |x, y| x[1] < y[1]  })
		aTotCFOP := { {0, 0, 0, 0 } }
		
		For nlI := 1 To 3                                              
		    
			If Empty( cCfop )
				Exit
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Criacao de uma nova pagina para a impressao dos ³
			//³totalizadores                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLin := 235
			xFunLayout( 2, @nPag, cModelo, , , nLin )    
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Say( nLin,040,STR0004,oArial09N ) //"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL"
			nLin  += 20
		
			If (nPos1 := aScan( aValCFOP, { |x| Substr( x[1], 1, 1 ) == cCfop } )) > 0  
				If cCfop == "5"  
					oPrint:Say( nLin, 040, STR0068, oArial09N ) //"5.000 SAIDAS DE DENTRO DO ESTADO"
				ElseIf cCfop == "6"
					oPrint:Say( nLin,040,STR0069,oArial09N ) //"6.000 ENTRADAS DE FORA DO ESTADO"
				ElseIf cCfop == "7" 
					oPrint:Say( nLin,040,STR0070,oArial09N) //"7.000 SAIDAS DO EXTERIOR"
				EndIf                                    						
			EndIf
			
			If nPos1 > 0  
			 
			    aSubCFOP := { {0, 0, 0, 0 } }
			    cCfopAux := cCfop
			    cCfop    := ""
				For nX := nPos1 To Len( aValCFOP )

				   	If Val (SubStr( aValCFOP [nX][1], 1, 1 )) > Val( cCfopAux )
				   		cCfop := SubStr( aValCFOP [nX][1], 1, 1 )
				   		Exit
				   	EndIf 	
	
					oPrint:SayAlign( nLin, 306, aValCFOP[nX, 1], oArial06 ,100, 100 , , 0 )		             
					Iif(aValCFOP[nX, 2]  > 0, oPrint:SayAlign( nLin, 343, Transform( aValCFOP[nX, 2], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
					Iif(aValCFOP[nX, 3]  > 0, oPrint:SayAlign( nLin, 480, Transform( aValCFOP[nX, 3], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
					Iif(aValCFOP[nX, 4]  > 0, oPrint:SayAlign( nLin, 563, Transform( aValCFOP[nX, 4], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
					Iif(aValCFOP[nX, 5]  > 0, oPrint:SayAlign( nLin, 643, Transform( aValCFOP[nX, 5], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )				   	
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Somo valores para o SUBTOTAL e TOTAL³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aSubCFOP[1][1] += aValCFOP[nX][2]
					aSubCFOP[1][2] += aValCFOP[nX][3]
					aSubCFOP[1][3] += aValCFOP[nX][4]
					aSubCFOP[1][4] += aValCFOP[nX][5]   
					
					aTotCFOP[1][1] += aValCFOP[nX][2]
					aTotCFOP[1][2] += aValCFOP[nX][3]
					aTotCFOP[1][3] += aValCFOP[nX][4]
					aTotCFOP[1][4] += aValCFOP[nX][5]   
															                                             													
					nLin += 10
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tratamento para que quando ultrapassada a qtde maxima de³
					//³linhas seja realizada a quebra                          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ																				
				   	If nLin > 470 
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Realiza a Criacao de uma nova pagina para a impressao dos ³
						//³totalizadores                                             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nLin := 235
						xFunLayout( 2, @nPag, cModelo, , , nLin )    
									
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Realiza a Impressao³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						oPrint:Say( nLin,040,STR0004,oArial09N ) //"RESUMO DAS OPERACOES E PRESTACOES POR CODIGO FISCAL"
						nLin  += 20
					
						If (nPos1 := aScan( aValCFOP, { |x| Substr( x[1], 1, 1 ) == cCfop } )) > 0  
							If cCfop == "5"  
								oPrint:Say( nLin, 040, STR0068, oArial09N ) //"5.000 SAIDAS DE DENTRO DO ESTADO"
							ElseIf cCfop == "6"
								oPrint:Say( nLin,040,STR0069,oArial09N ) //"6.000 ENTRADAS DE FORA DO ESTADO"
							ElseIf cCfop == "7" 
								oPrint:Say( nLin,040,STR0008,oArial09N) //"7.000 SAIDAS DO EXTERIOR"
							EndIf                                    						
						EndIf
				   	EndIf 						
				Next  
				
				nLin += 30 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para que quando ultrapassada a qtde maxima de³
				//³linhas seja realizada a quebra                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ																				
			   	If nLin > 470 				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Realiza a Criacao de uma nova pagina para a impressao dos ³
					//³totalizadores                                             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nLin := 235
					xFunLayout( 2, @nPag, cModelo, , , nLin )    												
				EndIf
								
				oPrint:SayAlign( nLin, 40, STR0006, oArial09N ,100, 100 , , 0 ) //"SUBTOTAL"
				Iif(aSubCFOP[1, 1]  > 0, oPrint:SayAlign( nLin, 343, Transform( aSubCFOP[1, 1], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
				Iif(aSubCFOP[1, 2]  > 0, oPrint:SayAlign( nLin, 480, Transform( aSubCFOP[1, 2], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
				Iif(aSubCFOP[1, 3]  > 0, oPrint:SayAlign( nLin, 563, Transform( aSubCFOP[1, 3], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
				Iif(aSubCFOP[1, 4]  > 0, oPrint:SayAlign( nLin, 643, Transform( aSubCFOP[1, 4], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )				   					
				
			EndIf
		Next
		
		nLin += 30				
		oPrint:SayAlign( nLin,040,STR0009,oArial09N ,100, 100 , , 0 ) //"TOTAL"
		Iif(aTotCFOP[1, 1]  > 0, oPrint:SayAlign( nLin, 343, Transform( aTotCFOP[1, 1], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
		Iif(aTotCFOP[1, 2]  > 0, oPrint:SayAlign( nLin, 480, Transform( aTotCFOP[1, 2], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
		Iif(aTotCFOP[1, 3]  > 0, oPrint:SayAlign( nLin, 563, Transform( aTotCFOP[1, 3], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
		Iif(aTotCFOP[1, 4]  > 0, oPrint:SayAlign( nLin, 643, Transform( aTotCFOP[1, 4], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )				   								   								
										        
	EndIf	
EndIf
                       
Return ( Nil )     

//---------------------------------------------------------------------------
/*/{Protheus.doc} xFunTotPer
Realiza a Impressao dos Totalizadores por Mes para os Registros de Entrada 
e Saida (P1/P1A)

@Param aTotPer - Valor Total Mensal a ser impresso
	   cModelo - Modelo do Relatorio que esta sendo impresso ( P1 / P1A ) 

@Return ( Nil )	     
	   
@Author Fabio Santana / Rodrigo Aguilar
@Since 01/11/2012
@Version 1.0
/*/  
//--------------------------------------------------------------------------
Function xFunTotPer( aTotPer, cModelo )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do Array aTotPer         ³
//³                                   ³
//³Posicao 1 - Base de Calculo de ICMS³
//³Posicao 2 - Valor de ICMS          ³
//³Posicao 3 - Base de Calculo de IPI ³
//³Posicao 4 - Valor do IPI           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nlI := 0          

Default cModelo := "P1A"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cModelo == "P1"  
    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem valores a serem impressos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aTotPer) > 0                                           
	         		
		oPrint:SayAlign( nLin, 239, STR0010, oArial05N, 100, 100, , 0 )//"TOTAL DO PERÍODO "
	
		For nlI := 1 To Len(aTotPer)                                
	        
	        If 	( aTotPer[nlI, 1] + aTotPer[nlI, 2] + aTotPer[nlI, 3] + aTotPer[nlI, 4] ) > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a Impressao dos valores de ICMS³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( aTotPer[nlI, 1] + aTotPer[nlI, 2] ) > 0             
					oPrint:SayAlign( nLin, 460, AllTrim( Str ( nlI ) ), oArial05, 100, 100, , 0 )         							
					oPrint:SayAlign( nLin, 420, Transform( aTotPer[nlI, 1], cPicture ), oArial05 , 100, 100, , 1 ) 
					oPrint:SayAlign( nLin, 492, Transform( aTotPer[nlI, 2], cPicture ), oArial05, 100, 100, , 1 )  
				EndIf                                                                                   
							                                             
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a Impressao dos Valores de IPI³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( aTotPer[nlI, 3] + aTotPer[nlI, 4] ) > 0			
					oPrint:SayAlign( nLin, 601, AllTrim( Str ( nlI ) ), oArial05 , 100, 100, , 0 )                                      
					oPrint:SayAlign( nLin, 562, Transform( aTotPer[nlI, 3], cPicture ), oArial05, 100, 100, , 1 )    
					oPrint:SayAlign( nLin, 631, Transform( aTotPer[nlI, 4], cPicture ), oArial05, 100, 100, , 1 )	 
				EndIf     
	        Else
	        	If aTotPer[nlI, 5]
					oPrint:SayAlign( nLin, 420, Transform( aTotPer[nlI, 1], cPicture ), oArial05 , 100, 100, , 1 ) 
					oPrint:SayAlign( nLin, 492, Transform( aTotPer[nlI, 2], cPicture ), oArial05, 100, 100, , 1 )  
					oPrint:SayAlign( nLin, 562, Transform( aTotPer[nlI, 3], cPicture ), oArial05, 100, 100, , 1 )    
					oPrint:SayAlign( nLin, 631, Transform( aTotPer[nlI, 4], cPicture ), oArial05, 100, 100, , 1 )	 						        	
	        	EndIf
	        EndIf
			nLin += 10											
		Next nlI
	EndIf	                     
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P1A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
ElseIf cModelo == "P1A"
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem valores a serem impressos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aTotPer) > 0                                           
	         		
		oPrint:SayAlign( nLin, 230, STR0010, oArial06  ,100, 100 , , 0 )//"TOTAL DO PERÍODO "
	
		For nlI := 1 To 3                                
	        	            		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao dos valores de ICMS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If ( aTotPer[nlI, 1] + aTotPer[nlI, 2] + aTotPer[nlI, 3] + aTotPer[nlI, 4]) > 0             
				If ( aTotPer[nlI, 1] + aTotPer[nlI, 2] ) > 0             
					nLin += 10
					oPrint:SayAlign( nLin, 466, STR0002, oArial06  ,100, 100 , , 0 )//"ICMS"
					oPrint:SayAlign( nLin, 509, AllTrim( Str ( nlI ) ), oArial06  ,100, 100 , , 0 )         								
					oPrint:SayAlign( nLin, 495, Transform( aTotPer[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 )     
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Apenas eh impresso o valor do Imposto quando o codigo Fiscal for igual    ³
					//³a 1 (Operacores com Direito a Imposto, nos demais casos eh impresso apenas³
					//³a Base de Calculo                                                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nlI == 1						
						oPrint:SayAlign( nLin, 615, Transform( aTotPer[nlI, 2], cPicture ), oArial06 ,100, 100 , , 1 )  
					EndIf
				EndIf                                                                                   
							                                             
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a Impressao dos Valores de IPI³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ( aTotPer[nlI, 3] + aTotPer[nlI, 4] ) > 0
					nLin += 10
					oPrint:SayAlign( nLin, 466, STR0003, oArial06  ,100, 100 , , 0 )//"IPI"			
					oPrint:SayAlign( nLin, 509, AllTrim( Str ( nlI ) ), oArial06  ,100, 100 , , 0 )                                      
					oPrint:SayAlign( nLin, 495, Transform( aTotPer[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 )    
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Apenas eh impresso o valor do Imposto quando o codigo Fiscal for igual    ³
					//³a 1 (Operacores com Direito a Imposto, nos demais casos eh impresso apenas³
					//³a Base de Calculo                                                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nlI == 1										
						oPrint:SayAlign( nLin, 615, Transform( aTotPer[nlI, 4], cPicture ), oArial06 ,100, 100 , , 1 )	 
					EndIf
				EndIf     
	        Else
	        	nLin += 10
				oPrint:SayAlign( nLin, 515, AllTrim( Str ( nlI ) ), oArial06  ,100, 100 , , 0 )         								
				oPrint:SayAlign( nLin, 495, Transform( aTotPer[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 )     	        	
				oPrint:SayAlign( nLin, 515, AllTrim( Str ( nlI ) ), oArial06  ,100, 100 , , 0 )                                      
				oPrint:SayAlign( nLin, 495, Transform( aTotPer[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 )    							
	        EndIf
	        
		Next nlI
	EndIf 	        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
ElseIf cModelo == "P2"
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem valores a serem impressos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aTotPer) > 0                                                    		
		oPrint:SayAlign( nLin, 180, STR0010, oArial06  ,100, 100 , , 0 )//"TOTAL DO PERÍODO "
		For nlI := 1 To LEN(aTotPer)                                
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Existe valores de totalizacao de ICMS para impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If 		(nlI == 1) 
				oPrint:SayAlign( nLin, 316, STR0002, oArial06,100, 100 , , 0 ) //"ICMS"
			ElseIf 	(nlI == 2) 
				oPrint:SayAlign( nLin, 316, STR0003, oArial06,100, 100 , , 0 ) //"IPI"
			ElseIf 	(nlI == 3) 
				oPrint:SayAlign( nLin, 316, "ST", oArial06,100, 100 , , 0 ) //"IPI"
			EndIf
			oPrint:SayAlign( nLin, 323, Transform( aTotPer[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 )
			IIf(aTotPer[nlI, 2]  >= 0,oPrint:SayAlign( nLin, 460, Transform( aTotPer[nlI, 2], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
			IIf(aTotPer[nlI, 3]  >= 0,oPrint:SayAlign( nLin, 543, Transform( aTotPer[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
			IIf(aTotPer[nlI, 4]  >= 0,oPrint:SayAlign( nLin, 623, Transform( aTotPer[nlI, 4], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
			nLin += 10
		Next nlI
	EndIf 	        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P2A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModelo == "P2A"
	
	If Len ( aTotPer ) > 0	
		nLin += 15
		oPrint:SayAlign( nLin, 202, STR0010, oArial05N  ,100, 100 , , 0 ) //"TOTAL DO PERÍODO "
	
		For nlI := 1 To Len( aTotPer )
			//oPrint:SayAlign( nLin, 380, Transform( aTotPer[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 )
			Iif(aTotPer[nlI, 2] > 0, oPrint:SayAlign( nLin, 343, Transform( aTotPer[nlI, 2], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			Iif(aTotPer[nlI, 3] > 0, oPrint:SayAlign( nLin, 480, Transform( aTotPer[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			Iif(aTotPer[nlI, 4] > 0, oPrint:SayAlign( nLin, 563, Transform( aTotPer[nlI, 4], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			Iif(aTotPer[nlI, 5] > 0, oPrint:SayAlign( nLin, 643, Transform( aTotPer[nlI, 5], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			                                          				
			nLin += 10 		
		Next				
	EndIf
		        
EndIf
	
Return ( Nil )	

//---------------------------------------------------------------------------
/*{Protheus.doc} xFunTotEst
Realiza a Impressao dos Totalizadores por Estado para os Registros de Entrada 
e Saida (P1/P1A)

@Param aUF     - Valor Total por Estado a ser impresso  para contribuinte
	   cModelo - Modelo do Relatorio que esta sendo impresso ( P1 / P1A ) 
	   nPag	   - Pagina Atual do Relatorio
@Param aUFNC     - Valor Total por Estado a ser impresso   para nao contribuinte
	   cModelo - Modelo do Relatorio que esta sendo impresso ( P1 / P1A ) 
	   nPag	   - Pagina Atual do Relatorio

@Return ( Nil )	     
	   
@Author Fabio Santana / Rodrigo Aguilar
@Since 01/11/2012
@Version 1.0
*/  
//--------------------------------------------------------------------------
Function xFunTotEst( aUF,cModelo, nPag,aUFNC  )

Local nY 	  := 0
Local cEstAnt := ""
Local aTotUF := {0,0,0,0,0} //alterado por Roberto R.Mezzalira - 03/11/14  - INCLUSO TOTAL POR ESTADO
Default cModelo := "P1A"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a impressao do Modelo P1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cModelo == "P1"
        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem informacaoes de totalizadores de UF a serem³
	//³impressas                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aUF ) > 0  

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para Este Totalizador se inicia uma nova pagina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		nLin := 210	    	
		xFunLayout( 3, @nPag, "P1" )
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ordeno o Array de Impressao por UF + Codigo de Valor Fiscal ICMS + ³
		//³Codigo Valor Fiscal de IPI                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aUF := aSort( aUF, , , { |x,y| x[1] + x[2] + x[5] < y[1] + y[2] + y[5] } )

		oPrint:Box( 200,300,215,733,"-2")
		oPrint:Say( nLin, 334, STR0011, oArial05N) //"DEMONSTRATIVO POR ESTADO DE ORIGEM DA MERCADORIA OU DE INICIO DA PRESTAÇAO DE SERVIÇO"
		
		nLin += 15
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realizo a Impressao para todos os Estados que foram utilizados³
		//³no relatorio                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY := 1 to Len( aUF )     		
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime a UF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cEstAnt <> aUF[nY,01]
				oPrint:SayAlign( nLin, 310, aUF[nY,01], oArial05 ,100, 100, , 0 )												
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime o Codigo de Valor Fiscal (ICMS) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			oPrint:SayAlign( nLin, 460, aUF[nY,02], oArial05 ,100, 100, , 0 )		 					                        

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime a Base de Calculo de ICMS  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If aUF[nY,03] > 0 
				oPrint:SayAlign( nLin, 420, Transform( aUF[nY,03], cPicture ), oArial05 ,100, 100, , 1 )      
				aTotUF[01] += aUF[nY,03]
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime o Valor do ICMS ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			If aUF[nY,04] > 0  .And. aUF[nY,02] == "1 "
				oPrint:SayAlign( nLin, 492, Transform( aUF[nY,04], cPicture ), oArial05 ,100, 100, , 1 )    
				aTotUF[02] += aUF[nY,04]
	
			EndIf           
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime o Codigo de Valor Fiscal (IPI)  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			oPrint:SayAlign( nLin, 601, aUF[nY,05], oArial05,100, 100, , 0 )													 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime a Base de Calculo de IPI   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			If aUF[nY,06] > 0
				oPrint:SayAlign( nLin, 562, Transform( aUF[nY,06], cPicture ), oArial05 ,100, 100, , 1 )    
				aTotUF[03] += aUF[nY,03]
	
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime o Valor do IPI  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If aUF[nY,07] > 0 .And. aUF[nY,02] == "1 "  
				oPrint:SayAlign( nLin, 631, Transform( aUF[nY,07], cPicture ), oArial05 ,100, 100, , 1 )    
			EndIf
			
			nLin += 15      
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Estado para novo processamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cEstAnt := aUF[nY,01]
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Validacao para verificar se atingiu o tamanho Maximo da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 	If nLin > 800
				nLin := 210
				xFunLayout( 1, @nPag, "P1" )
		  	EndIf     																
		Next    
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Impressao do Total do Relatorio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLin += 20		 								
			oPrint:SayAlign( nLin,239,STR0009,oArial09N ,100, 100 , , 0 ) //"TOTAL"
			oPrint:SayAlign( nLin,420,Transform(aTotUF[1],cPicture),oArial05,100, 100 , , 1 )
			oPrint:SayAlign( nLin,492,Transform(aTotUF[2],cPicture),oArial05,100, 100 , , 1 )
			oPrint:SayAlign( nLin,562,Transform(aTotUF[3],cPicture),oArial05,100, 100 , , 1 )
			nLin += 05
		
	EndIf              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a impressao do Modelo P1A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
ElseIf cModelo == "P1A" 
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem valores para impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aUF ) > 0  
	
		nLin := 210
	    	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para Este Totalizador se inicia uma nova pagina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xFunLayout( 3, @nPag, "P1A" )
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ordeno o Array de Impressao por UF + Codigo de Valor Fiscal ICMS + ³
		//³Codigo Valor Fiscal de IPI                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aUF := aSort( aUF, , , { |x,y| x[1] + x[2] + x[3] < y[1] + y[2] + y[3] } )		
		oPrint:Say( nLin, 400, STR0011, oArial09N )//"DEMONSTRATIVO POR ESTADO DE ORIGEM DA MERCADORIA OU DE INICIO DA PRESTACAO DE SERVICO"
		
		nLin += 15
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realizo a Impressao para todos os Estados que foram utilizados³
		//³no relatorio                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY := 1 to Len( aUF )
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifico se trata-se de impressao de ICMS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aUF[nY,02] $ cCodTICM
			
				nLin += 05
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a UF³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If cEstAnt <> aUF[nY,01] 
					oPrint:SayAlign( nLin, 300, aUF[nY,01], oArial06  ,100, 100 , , 0 )				  								
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime o Codigo de Valor Fiscal (ICMS) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
				oPrint:SayAlign( nLin, 466, STR0002, oArial06  ,100, 100 , , 0 )//"ICMS"						                                
				oPrint:SayAlign( nLin, 509, aUF[nY,03], oArial06  ,100, 100 , , 0 )						                            
							
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo do codigo fiscal e realiza a impressao da Base/Aliquota ³
				//³ou apenas da Base para os codigos 2 e 3                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aUF[nY,03] == "1 " 
					oPrint:SayAlign( nLin, 495, Transform( aUF[nY,04], cPicture ), oArial06 ,100, 100 , , 1 )       
					oPrint:SayAlign( nLin, 615, Transform( aUF[nY,05], cPicture ), oArial06 ,100, 100 , , 1 )       
					aTotUF[01] += aUF[nY,04]
					aTotUF[02] += aUF[nY,05]
	
				ElseIF aUF[nY,03] == "2 "
					oPrint:SayAlign( nLin, 495, Transform( aUF[nY,06], cPicture ), oArial06 ,100, 100 , , 1 )      
					aTotUF[01] += aUF[nY,06]
				
				Else
					oPrint:SayAlign( nLin, 495, Transform( aUF[nY,07], cPicture ), oArial06 ,100, 100 , , 1 )      
					aTotUF[01] += aUF[nY,07]
				
				EndIf
			
				nLin += 05
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifico se trata-se de impressao de IPI ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			ElseIf aUF[nY,02] $ cCodTIPI
				
				nLin += 05
                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a UF³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cEstAnt <> aUF[nY,01] 
					oPrint:SayAlign( nLin, 300, aUF[nY,01], oArial06  ,100, 100 , , 0 )												
				EndIF
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime o Codigo de Valor Fiscal (IPI)  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
				oPrint:SayAlign( nLin, 466, STR0003, oArial06  ,100, 100 , , 0 )//"IPI"
				oPrint:SayAlign( nLin, 515, aUF[nY,03], oArial06  ,100, 100 , , 0 )						                      
				 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo do codigo fiscal e realiza a impressao da Base/Aliquota ³
				//³ou apenas da Base para os codigos 2 e 3                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If aUF[nY,03] == "1 " 
					oPrint:SayAlign( nLin, 495, Transform( aUF[nY,04], cPicture ), oArial06 ,100, 100 , , 1 )    
					oPrint:SayAlign( nLin, 615, Transform( aUF[nY,05], cPicture ), oArial06 ,100, 100 , , 1 )     
					aTotUF[01] += aUF[nY,04]
					aTotUF[02] += aUF[nY,05]
				ElseIF aUF[nY,03] == "2 "
					oPrint:SayAlign( nLin, 495, Transform( aUF[nY,06], cPicture ), oArial06 ,100, 100 , , 1 )     
					aTotUF[01] += aUF[nY,06]
			
				Else
					oPrint:SayAlign( nLin, 495, Transform( aUF[nY,07], cPicture ), oArial06 ,100, 100 , , 1 )     
					aTotUF[01] += aUF[nY,07]
			
				EndIf				
				
				nLin += 05 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Validacao para verificar se atingiu o tamanho Maximo da Pagina³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nLin > 470
					nLin := 210
					xFunLayout( 1, @nPag, "P1A" )
				EndIf	
			EndIF
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Estado para novo processamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			cEstAnt := aUF[nY,01]		
		Next	

		nLin += 20		 								
		oPrint:SayAlign( nLin,239,STR0009,oArial09N ,100, 100 , , 0 ) //"TOTAL"
		oPrint:SayAlign( nLin,495,Transform(aTotUF[1],cPicture),oArial05,100, 100 , , 1 )
		oPrint:SayAlign( nLin,615,Transform(aTotUF[2],cPicture),oArial05,100, 100 , , 1 )
		nLin += 05

	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a impressao do Modelo P2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
ElseIf cModelo == "P2" 
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem valores para impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF Len( aUF ) > 0  
	
		nLin := 225
	    	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para Este Totalizador se inicia uma nova pagina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xFunLayout( 3, @nPag, "P2",,,nLin)
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ordeno o Array de Impressao por UF + Codigo de Valor Fiscal ICMS + ³
		//³Codigo Valor Fiscal de IPI                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aUF := aSort( aUF, , , { |x,y| x[1] + x[2] + x[3] < y[1] + y[2] + y[3] } )		

	  	oPrint:Say( nLin, 360, STR0011, oArial05N )//"DEMONSTRATIVO POR ESTADO DE ORIGEM DA MERCADORIA OU DE INICIO DA PRESTACAO DE SERVICO"
 		
	  //incluso por Roberto R. Mezzalira - quebra por contribuinte e nao contribuinte
	     nLin += 15
	    oPrint:Box( 230,345,245,645,"-2")
		oPrint:Say( nLin, 450, "OPERAÇOES REALIZADAS COM CONTRIBUINTE", oArial05N) //"OPERAÇOES REALIZADAS COM CONTRIBUINTE"
     	nLin += 10

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realizo a Impressao para todos os Estados que foram utilizados³
		//³no relatorio                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY := 1 to Len( aUF )
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifico se trata-se de impressao de ICMS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aUF[nY,02] $ cCodTICM
		
				nLin += 05
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a UF³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If cEstAnt <> aUF[nY,01] 
					oPrint:SayAlign( nLin, 160, aUF[nY,01], oArial06  ,100, 100 , , 0 )				  								
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime o Codigo de Valor Fiscal (ICMS) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
				oPrint:SayAlign( nLin, 316, STR0002, oArial06  ,100, 100 , , 0 )//"ICMS"						                                

				//Imprime Observação caso seja ICMS Complementar ou ICMS ST
				If 	ALLTRIM(aUF[nY,02]) == "03" //ICMS COMPL
					oPrint:SayAlign( nLin,731,STR0072,oArial06,100,100,,0)		   						   			   	   							
				ElseIf	ALLTRIM(aUF[nY,02]) == "04" //ICMS ST
					oPrint:SayAlign( nLin,731,STR0073,oArial06,100,100,,0)		   						   			   	   							
				EndIf			

				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo do codigo fiscal e realiza a impressao da Base/Aliquota ³
				//³ou apenas da Base para os codigos 2 e 3                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aUF[nY,03] == "1 " 
					oPrint:SayAlign( nLin, 323, Transform( aUF[nY,04], cPicture ), oArial06 ,100, 100 , , 1 )       
					oPrint:SayAlign( nLin, 460, Transform( aUF[nY,05], cPicture ), oArial06 ,100, 100 , , 1 )       
					aTotUF[1] +=aUF[nY,04]
					aTotUF[2] +=aUF[nY,05]
				
				ElseIF aUF[nY,03] == "2 "
					oPrint:SayAlign( nLin, 323, Transform( aUF[nY,06], cPicture ), oArial06 ,100, 100 , , 1 )      
			         aTotUF[1] +=aUF[nY,06]
				Else
					oPrint:SayAlign( nLin, 323, Transform( aUF[nY,07], cPicture ), oArial06 ,100, 100 , , 1 )      
					aTotUF[1] +=aUF[nY,07]
				EndIf
				oPrint:SayAlign( nLin, 543, Transform(aUF[nY,08],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 623, Transform(aUF[nY,09],cPicture),oArial06,100, 100 , , 1 )
				aTotUF[3] +=aUF[nY,08]
				aTotUF[4] +=aUF[nY,09]
				nLin += 05
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifico se trata-se de impressao de IPI ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			ElseIf aUF[nY,02] $ cCodTIPI
				
				nLin += 05
                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a UF³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cEstAnt <> aUF[nY,01] 
					oPrint:SayAlign( nLin, 160, aUF[nY,01], oArial06  ,100, 100 , , 0 )												
				EndIF
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime o Codigo de Valor Fiscal (IPI)  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
				oPrint:SayAlign( nLin, 316, STR0003, oArial06  ,100, 100 , , 0 )//"IPI"
				 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo do codigo fiscal e realiza a impressao da Base/Aliquota ³
				//³ou apenas da Base para os codigos 2 e 3                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If  ALLTRIM(aUF[nY,03]) == "1" 
					oPrint:SayAlign( nLin, 323, Transform( aUF[nY,04], cPicture ), oArial06 ,100, 100 , , 1 )    
					oPrint:SayAlign( nLin, 460, Transform( aUF[nY,05], cPicture ), oArial06 ,100, 100 , , 1 )     
					aTotUF[1] +=aUF[nY,04]
					aTotUF[2] +=aUF[nY,05]
				ElseIF ALLTRIM(aUF[nY,03]) == "2"
					oPrint:SayAlign( nLin, 323, Transform( aUF[nY,06], cPicture ), oArial06 ,100, 100 , , 1 )     
					aTotUF[1] +=aUF[nY,06]
				Else
					oPrint:SayAlign( nLin, 323, Transform( aUF[nY,07], cPicture ), oArial06 ,100, 100 , , 1 )     
					aTotUF[1] +=aUF[nY,07]
				EndIf				
				oPrint:SayAlign( nLin, 543, Transform(aUF[nY,08],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 623, Transform(aUF[nY,09],cPicture),oArial06,100, 100 , , 1 )
				aTotUF[3] +=aUF[nY,08]
				aTotUF[4] +=aUF[nY,09]
				nLin += 05 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Validacao para verificar se atingiu o tamanho Maximo da Pagina³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nLin > 470
					nLin := 225
					xFunLayout( 1, @nPag, "P2",,,nLin)
				EndIf	
			EndIF
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Estado para novo processamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			cEstAnt := aUF[nY,01]		
		Next		
    ENDIF             
    
    IF Len( aUFNC ) > 0  
	
		nLin := 225
	    	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para Este Totalizador se inicia uma nova pagina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xFunLayout( 3, @nPag, "P2",,,nLin)
	     //incluso por Roberto R. Mezzalira - quebra por contribuinte e nao contribuinte
		oPrint:Say( nLin, 450, "OPERAÇOES REALIZADAS COM NAO CONTRIBUINTE", oArial05N) //"OPERAÇOES REALIZADAS COM CONTRIBUINTE"
     	nLin += 10
    	For nY := 1 to Len( aUFNC )
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifico se trata-se de impressao de ICMS³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aUFNC[nY,02] $ cCodTICM
		
				nLin += 05
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a UF³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If cEstAnt <> aUFNC[nY,01] 
					oPrint:SayAlign( nLin, 160, aUFNC[nY,01], oArial06  ,100, 100 , , 0 )				  								
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime o Codigo de Valor Fiscal (ICMS) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
				oPrint:SayAlign( nLin, 316, STR0002, oArial06  ,100, 100 , , 0 )//"ICMS"						                                

				//Imprime Observação caso seja ICMS Complementar ou ICMS ST
				If 	  ALLTRIM(aUFNC[nY,02]) == "03" //ICMS COMPL
					oPrint:SayAlign( nLin,731,STR0072,oArial06,100,100,,0)		   						   			   	   							
				ElseIf ALLTRIM(aUFNC[nY,02]) == "04" //ICMS ST
					oPrint:SayAlign( nLin,731,STR0073,oArial06,100,100,,0)		   						   			   	   							
				EndIf	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo do codigo fiscal e realiza a impressao da Base/Aliquota ³
				//³ou apenas da Base para os codigos 2 e 3                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ALLTRIM(aUFNC[nY,03]) == "1" 
					oPrint:SayAlign( nLin, 323, Transform( aUFNC[nY,04], cPicture ), oArial06 ,100, 100 , , 1 )       
					oPrint:SayAlign( nLin, 460, Transform( aUFNC[nY,05], cPicture ), oArial06 ,100, 100 , , 1 )       
					aTotUF[1] +=aUFNC[nY,04]
					aTotUF[2] +=aUFNC[nY,05]
				ElseIF ALLTRIM(aUF[nY,03]) == "2"
					oPrint:SayAlign( nLin, 323, Transform( aUFNC[nY,06], cPicture ), oArial06 ,100, 100 , , 1 )      
					aTotUF[1] +=aUFNC[nY,06]
				Else
					oPrint:SayAlign( nLin, 323, Transform( aUFNC[nY,07], cPicture ), oArial06 ,100, 100 , , 1 )      
					aTotUF[1] +=aUFNC[nY,07]
				EndIf
				oPrint:SayAlign( nLin, 543, Transform(aUFNC[nY,08],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 623, Transform(aUFNC[nY,09],cPicture),oArial06,100, 100 , , 1 )
				aTotUF[3] +=aUFNC[nY,08]
				aTotUF[4] +=aUFNC[nY,09]
				nLin += 05
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifico se trata-se de impressao de IPI ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			ElseIf aUFNC[nY,02] $ cCodTIPI
				
				nLin += 05
                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime a UF³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cEstAnt <> aUFNC[nY,01] 
					oPrint:SayAlign( nLin, 160, aUFNC[nY,01], oArial06  ,100, 100 , , 0 )												
				EndIF
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Imprime o Codigo de Valor Fiscal (IPI)  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
				oPrint:SayAlign( nLin, 316, STR0003, oArial06  ,100, 100 , , 0 )//"IPI"
				 
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica o tipo do codigo fiscal e realiza a impressao da Base/Aliquota ³
				//³ou apenas da Base para os codigos 2 e 3                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				If aUFNC[nY,03] == "1" 
					oPrint:SayAlign( nLin, 323, Transform( aUFNC[nY,04], cPicture ), oArial06 ,100, 100 , , 1 )    
					oPrint:SayAlign( nLin, 460, Transform( aUFNC[nY,05], cPicture ), oArial06 ,100, 100 , , 1 )     
					aTotUF[1] +=aUFNC[nY,04]     
					aTotUF[2] +=aUFNC[nY,05]
				ElseIF aUF[nY,03] == "2 "
					oPrint:SayAlign( nLin, 323, Transform( aUFNC[nY,06], cPicture ), oArial06 ,100, 100 , , 1 )     
					aTotUF[1] +=aUFNC[nY,06]
				Else
					oPrint:SayAlign( nLin, 323, Transform( aUFNC[nY,07], cPicture ), oArial06 ,100, 100 , , 1 )     
					aTotUF[1] +=aUFNC[nY,07]
				EndIf				
				oPrint:SayAlign( nLin, 543, Transform(aUFNC[nY,08],cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 623, Transform(aUFNC[nY,09],cPicture),oArial06,100, 100 , , 1 )
				aTotUF[3] +=aUFNC[nY,08]
				aTotUF[4] +=aUFNC[nY,09]
				nLin += 05 
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Validacao para verificar se atingiu o tamanho Maximo da Pagina³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nLin > 470
					nLin := 225
					xFunLayout( 1, @nPag, "P2",,,nLin)
				EndIf	
			EndIF
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Estado para novo processamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			cEstAnt := aUFNC[nY,01]		
		Next		
		nLin += 20		 								
		oPrint:SayAlign( nLin,243,STR0009,oArial09N ,100, 100 , , 0 ) //"TOTAL"
		oPrint:SayAlign( nLin,323,Transform(aTotUF[1],cPicture),oArial05,100, 100 , , 1 )
		oPrint:SayAlign( nLin,460,Transform(aTotUF[2],cPicture),oArial05,100, 100 , , 1 )
		oPrint:SayAlign( nLin,543,Transform(aTotUF[3],cPicture),oArial05,100, 100 , , 1 ) 
		oPrint:SayAlign( nLin,623,Transform(aTotUF[4],cPicture),oArial05,100, 100 , , 1 )
		nLin += 05



	EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a impressao do Modelo P2A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModelo == "P2A"
        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem informacaoes de totalizadores de UF a serem³
	//³impressas                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aUF ) > 0  

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para Este Totalizador se inicia uma nova pagina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		nLin := 210	    	
		xFunLayout( 1, @nPag, "P2A" )
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ordeno o Array de Impressao por UF + Codigo de Valor Fiscal ICMS + ³
		//³Codigo Valor Fiscal de IPI                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aUF := aSort( aUF, , , { |x,y| x[1] < y[1] } )
        
        nLin += 5
		oPrint:Box( 205,330,220,665,"-2")
		oPrint:Say( nLin, 354, STR0011, oArial05N) //"DEMONSTRATIVO POR ESTADO DE ORIGEM DA MERCADORIA OU DE INICIO DA PRESTAÇAO DE SERVIÇO"
		
	    nLin += 15
		oPrint:Box( 220,330,237,665,"-2")
		oPrint:Say( nLin, 450, "OPERAÇOES REALIZADAS COM CONTRIBUINTE", oArial05N) //"OPERAÇOES REALIZADAS COM CONTRIBUINTE"
		nLin += 15
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realizo a Impressao para todos os Estados que foram utilizados³
		//³no relatorio                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY := 1 to Len( aUF )     		
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime a UF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cEstAnt <> aUF[nY,01]
				oPrint:SayAlign( nLin, 180, aUF[nY, 1], oArial06 ,100, 100 , , 0 )
			EndIf                                                                                                     
			
			Iif(aUF[nY, 2]  > 0, oPrint:SayAlign( nLin, 343, Transform( aUF[nY, 2], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			Iif(aUF[nY, 3]  > 0, oPrint:SayAlign( nLin, 480, Transform( aUF[nY, 3], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			Iif(aUF[nY, 4]  > 0, oPrint:SayAlign( nLin, 563, Transform( aUF[nY, 4], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			Iif(aUF[nY, 5]  > 0, oPrint:SayAlign( nLin, 643, Transform( aUF[nY, 5], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			
			aTotUF[01] += aUF[nY,02]   
			aTotUF[02] += aUF[nY,03]
			aTotUF[03] += aUF[nY,05]
			
			nLin += 15      
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Estado para novo processamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cEstAnt := aUF[nY,01]
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Validacao para verificar se atingiu o tamanho Maximo da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin > 800
				nLin := 210
				xFunLayout( 1, @nPag, "P2A" )
			EndIf     																
		Next    

		//nLin += 20		 								
		//oPrint:SayAlign( nLin,239,STR0009,oArial09N ,100, 100 , , 0 ) //"TOTAL"
		//oPrint:SayAlign( nLin,420,Transform(aTotUF[1],cPicture),oArial05,100, 100 , , 1 )
		//oPrint:SayAlign( nLin,492,Transform(aTotUF[2],cPicture),oArial05,100, 100 , , 1 )
		//oPrint:SayAlign( nLin,562,Transform(aTotUF[3],cPicture),oArial05,100, 100 , , 1 )
		//nLin += 05
        
	EndIf              	
	If Len( aUFNC ) > 0  

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Para Este Totalizador se inicia uma nova pagina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		nLin := 210	    	
		xFunLayout( 1, @nPag, "P2A" )
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ordeno o Array de Impressao por UF + Codigo de Valor Fiscal ICMS + ³
		//³Codigo Valor Fiscal de IPI                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aUFNC := aSort( aUFNC, , , { |x,y| x[1] < y[1] } )
        
       
		nLin += 05
		oPrint:Box( 205,330,220,665,"-2")
		oPrint:Say( nLin, 450, "OPERAÇOES REALIZADAS COM NAO CONTRIBUINTE", oArial05N) //"OPERAÇOES REALIZADAS COM CONTRIBUINTE"
	
		nLin += 15
					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realizo a Impressao para todos os Estados que foram utilizados³
		//³no relatorio                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY := 1 to Len( aUFNC )     		
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime a UF³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cEstAnt <> aUFNC[nY,01]
				oPrint:SayAlign( nLin, 180, aUFNC[nY, 1], oArial06 ,100, 100 , , 0 )
			EndIf                                                                                                     
			
			Iif(aUFNC[nY, 2]  > 0, oPrint:SayAlign( nLin, 343, Transform( aUFNC[nY, 2], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			Iif(aUFNC[nY, 3]  > 0, oPrint:SayAlign( nLin, 480, Transform( aUFNC[nY, 3], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			Iif(aUFNC[nY, 4]  > 0, oPrint:SayAlign( nLin, 563, Transform( aUFNC[nY, 4], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			Iif(aUFNC[nY, 5]  > 0, oPrint:SayAlign( nLin, 643, Transform( aUFNC[nY, 5], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
			aTotUF[01] += aUFNC[nY,02]   
			aTotUF[02] += aUFNC[nY,03]
			aTotUF[03] += aUFNC[nY,05]
			
			nLin += 15      
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza Estado para novo processamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cEstAnt := aUFNC[nY,01]
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Validacao para verificar se atingiu o tamanho Maximo da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin > 800
				nLin := 210
				xFunLayout( 1, @nPag, "P2A" )
			EndIf     																
		Next    '

		nLin += 20		 								
		oPrint:SayAlign( nLin,230,STR0009,oArial09N ,100, 100 , , 0 ) //"TOTAL"
		oPrint:SayAlign( nLin,343,Transform(aTotUF[1],cPicture),oArial05,100, 100 , , 1 )
		oPrint:SayAlign( nLin,480,Transform(aTotUF[2],cPicture),oArial05,100, 100 , , 1 )
		oPrint:SayAlign( nLin,643,Transform(aTotUF[3],cPicture),oArial05,100, 100 , , 1 )
		nLin += 05
        

	EndIf              	
	
EndIf

Return ( Nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} xFunTransp
Realiza a Impressao dos valores a Transportar dos relatorios

@Param	aTransp - Array com os valores de Transporte
		cModelo - Modelo do relatorio que esta sendo impresso   
		nPag	- Pagina Atual do Relatorio
		
@Return ( Nil )		

@author Fabio Santana / Rodrigo Aguilar
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function xFunTransp( aTransp, cModelo, nPag )

Local nlI := 1 

Default aTransp := {}
Default cModelo := "P1A"
Default nPag    := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cModelo == "P1"
                    
	oPrint:SayAlign( nLin, 239, STR0012, oArial05N, 100, 100, , 0 )//"A TRANSPORTAR"
	                    
	For nlI := 1 To 3
	    		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existem valores de ICMS a serem impressos e realiza a ³
		//³impressao do codigo de Valor Fiscal ICMS                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( aTransp[nlI, 1] + aTransp[nlI, 2] ) > 0	
			oPrint:SayAlign( nLin,460,AllTrim(Str(nlI)),oArial05,100,100,,0)
	 	EndIf
	 		 						
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Base de Calculo de ICMS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aTransp[nlI, 1] > 0
			oPrint:SayAlign( nLin,420,Transform(aTransp[nlI, 1],cPicture),oArial05,100,100,,1)
		EndIf
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor do ICMS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aTransp[nlI, 2] > 0
			oPrint:SayAlign( nLin,492,Transform(aTransp[nlI, 2],cPicture),oArial05,100,100,,1)
		EndIf
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existem valores de IPI a serem impressos e realiza a  ³
		//³impressao do codigo de Valor Fiscal IPI                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( aTransp[nlI, 3] + aTransp[nlI, 4] ) > 0	
			oPrint:SayAlign( nLin,601,AllTrim(Str(nlI)),oArial05,100,100,,0)
	 	EndIf
	 	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Base de Calculo do IPI³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aTransp[nlI, 3] > 0
			oPrint:SayAlign( nLin,562,Transform(aTransp[nlI, 3],cPicture),oArial05,100,100,,1)
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor do IPI³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If aTransp[nlI, 4] > 0
			oPrint:SayAlign( nLin,631,Transform(aTransp[nlI, 4],cPicture),oArial05,100,100,,1)
		EndIf     
						
		nLin += 10
	Next						

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P1A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModelo == "P1A"
		
	nLin += 15
	oPrint:SayAlign( nLin, 234, STR0012, oArial06N  ,100, 100 , , 0 ) //"A TRANSPORTAR "
	
	For nlI := 1 To 3
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existem valores de ICMS a Imprimir e realiza a Impressao³
		//³das Informacoes                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( aTransp[nlI, 1] + aTransp[nlI, 2] ) > 0
			oPrint:SayAlign( nLin, 466, STR0002, oArial06 ,100, 100 , , 0 ) //"ICMS"
			oPrint:SayAlign( nLin, 509, AllTrim( Str ( nlI ) ), oArial06  ,100, 100 , , 0 )
			oPrint:SayAlign( nLin, 495, Transform( aTransp[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 )
			oPrint:SayAlign( nLin, 615, Transform( aTransp[nlI, 2], cPicture ), oArial06 ,100, 100 , , 1 )
			nLin += 10
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existem valores de IPI a Imprimir e realiza a Impressao ³
		//³das Informacoes                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If ( aTransp[nlI, 3] + aTransp[nlI, 4] ) > 0
			oPrint:SayAlign( nLin, 466, STR0003, oArial06  ,100, 100 , , 0 )//"IPI"
			oPrint:SayAlign( nLin, 509, AllTrim( Str ( nlI ) ), oArial06  ,100, 100 , , 0 )
			oPrint:SayAlign( nLin, 495, Transform( aTransp[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 )
			oPrint:SayAlign( nLin, 615, Transform( aTransp[nlI, 4], cPicture ), oArial06 ,100, 100 , , 1 )
			nLin += 10
		EndIf
		
		aTransp[nlI, 1] := 0
		aTransp[nlI, 2] := 0
		aTransp[nlI, 3] := 0
		aTransp[nlI, 4] := 0
	Next nlI
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModelo == "P2"
		
	nLin += 15
	oPrint:SayAlign( nLin, 230, STR0012, oArial06N  ,100, 100 , , 0 ) //"A TRANSPORTAR "
	
	For nlI := 1 To 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe valores de totalizacao de ICMS para impressao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nlI == 1) .And. ( aTransp[nlI, 1]  > 0 )
			oPrint:SayAlign( nLin, 316, STR0002, oArial06,100, 100 , , 0 ) //"ICMS"
			If nlI == 1
				oPrint:SayAlign( nLin, 323, Transform( aTransp[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 )
				IIf(aTransp[nlI, 2]  > 0,oPrint:SayAlign( nLin, 460, Transform( aTransp[nlI, 2], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
				IIf(aTransp[nlI, 3]  > 0,oPrint:SayAlign( nLin, 543, Transform( aTransp[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
				IIf(aTransp[nlI, 4]  > 0,oPrint:SayAlign( nLin, 623, Transform( aTransp[nlI, 4], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
				nLin += 10
			EndIf
		EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe valores de totalizacao de IPI para impressao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nlI == 2) .And. ( aTransp[nlI, 1]  > 0)
			oPrint:SayAlign( nLin, 316, STR0003, oArial06,100, 100 , , 0 ) //"IPI"
			If nlI == 2
				oPrint:SayAlign( nLin, 323, Transform( aTransp[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 )
				IIf(aTransp[nlI, 2]  > 0,oPrint:SayAlign( nLin, 460, Transform( aTransp[nlI, 2], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
				IIf(aTransp[nlI, 3]  > 0,oPrint:SayAlign( nLin, 543, Transform( aTransp[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
				IIf(aTransp[nlI, 4]  > 0,oPrint:SayAlign( nLin, 623, Transform( aTransp[nlI, 4], cPicture ), oArial06 ,100, 100 , , 1 ),.F.)
				nLin += 10
			EndIf
		EndIf											        
	Next nlI			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P2A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModelo == "P2A"
   
	If Len ( aTransp ) > 0			
		nLin += 15
		
		oPrint:SayAlign( nLin, 202, STR0012, oArial05N  ,100, 100 , , 0 ) //"A TRANSPORTAR "		
		Iif(aTransp[nlI, 1] > 0, oPrint:SayAlign( nLin, 343, Transform( aTransp[nlI, 1], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
		Iif(aTransp[nlI, 2] > 0, oPrint:SayAlign( nLin, 480, Transform( aTransp[nlI, 2], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
		Iif(aTransp[nlI, 3] > 0, oPrint:SayAlign( nLin, 563, Transform( aTransp[nlI, 3], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
		Iif(aTransp[nlI, 4] > 0, oPrint:SayAlign( nLin, 643, Transform( aTransp[nlI, 4], cPicture ), oArial06 ,100, 100 , , 1 ), .F. )
		                                          				
		nLin += 10
	EndIf
				
EndIf

Return ( Nil )		

//-------------------------------------------------------------------
/*/{Protheus.doc} xFunQryPrn
Realiza a Query Principal para a impressao do relatorio P1/P1A

@Param cAliasQry - Variavel para gravacao do Retorno da Query
       cTipoMov  - Define se a movimentacao eh Entrada (E) ou Saida (S)
       cTpRel - Tipo do relatório
       
@Return ( Nil )       

@author Fabio Vessoni / Rodrigo Aguilar 
@since 31/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function xFunQryPrn( cAliasQry, cTipoMov , cTpRel )          

Local cWhere 	 := " " 
Local cOrderby	 := " "

Default cTipoMov := "E"       
Default cTpRel := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtro pela Data de Entrada/Saida da NF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere := "%C20.C20_DTES >= '" + DTOS(MV_PAR01) + "' AND C20.C20_DTES <='" + DTOS(MV_PAR02) + "' "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³No caso das Notas Fiscais de Entrada considero apenas os tributos de³
//³ICMS e IPI                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipoMov == "E"
	cWhere += " AND C3S.C3S_CODIGO IN('02','03','05', '04') AND C20.C20_INDOPE = '0' "
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao considera Notas Fiscais Canceladas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (MV_PAR10 <> 1)
 	cWhere += " AND C02.C02_CODIGO <> '02'  "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao considera Notas Fiscais Isentas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( MV_PAR11 <> 1 )
	cWhere  +=  " AND C35.C35_VLISEN <= 0 "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nos livros P2/P2A Levar NFs de emissao propria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpRel $ "P2|P2A" .Or. cTipoMov == "S" 
	cWhere += " AND C20.C20_INDEMI = '0' "                                   
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao Considera Notas Ficais de Servico nas NFs de Entrada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipoMov == "E" 
	
	cWhere += " AND SUBSTRING(C0Y.C0Y_CODIGO,1,1) IN('1','2','3') "
	
	cWhere += " AND C01.C01_CODIGO NOT IN('07','21','22')  "               
Else
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Considera Notas Ficais de Servico na Saida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( MV_PAR14 == 1 )
	    
	    IF cTpRel $"P1/P1A"                                                                              
				cWhere += " AND C3S.C3S_CODIGO IN('01','16','02','05','06','07') "
	     ELSE
			     cWhere += " AND C3S.C3S_CODIGO IN('01','16','02','04') "
	     ENDIF
	
	Else
		cWhere += " AND C3S.C3S_CODIGO IN('02','05','06','07') "
	EndIf
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao Considera NFs de Entrada na Saida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MV_PAR15 == 2	
		cWhere += " AND SUBSTRING(C0Y.C0Y_CODIGO,1,1) IN('5','6','7') "
		cWhere += " AND C20.C20_INDOPE = '1' "
	EndIf
	
	cWhere += " AND C01.C01_CODIGO NOT IN('07','21','22')  "               
EndIf  

cWhere += " AND C20.C20_FILIAL = '" + xFilial( "C20" ) + "' "
                    
cWhere += " AND C20.D_E_L_E_T_ = '' %" 


If cTpRel == "P1A"
	cOrderby := "C20.C20_DTES, C20.C20_SERIE, C20.C20_NUMDOC, C3S.C3S_CODIGO, C0Y.C0Y_CODIGO "
ElseIf cTpRel == "P2A"
	cOrderby := "C20.C20_DTES, C20.C20_NUMDOC, C20.C20_CODMOD, C20.C20_SERIE, C09.C09_UF "
ElseIf cTpRel == "P1"
	cOrderby := "C20.C20_DTES, C20.C20_SERIE, C20.C20_NUMDOC, C0Y.C0Y_CODIGO "
Else
	cOrderby := "C20.C20_DTES, C20.C20_SERIE, C20.C20_NUMDOC, C3S.C3S_CODIGO, C35.C35_ALIQ "
EndIf

cOrderby    := "%" + cOrderby  + "%"

BeginSql Alias cAliasQry
                
    SELECT
		C2C.R_E_C_N_O_ C2CREC,C1H.C1H_CODPAR,C1H.C1H_IE, C01.C01_CODIGO, C1O.C1O_CODIGO, C3S.C3S_CODIGO, C0Y.C0Y_CODIGO, C09.C09_UF, 
		C2C.C2C_CODOBS, C20.C20_SERIE , C20.C20_SUBSER, C20.C20_NUMDOC, C20.C20_DTDOC , C20.C20_DTES  , C20.C20_VLDOC, C20.C20_CODMOD, C20.C20_TPDOC,
		C20.C20_INDOPE, C35.C35_BASE  , C35.C35_ALIQ  , C35.C35_VALOR , C35.C35_VLOUTR, C35.C35_VLISEN , C02.C02_CODIGO, C35.C35_VLNT
    FROM 
        %Table:C20% C20                                                                                                      
		LEFT JOIN %Table:C30% C30 ON ( C30.C30_FILIAL = %xFilial:C30% AND C30.C30_CHVNF = C20.C20_CHVNF  AND C30.%NotDel% )  
		LEFT JOIN %Table:C35% C35 ON ( C35.C35_FILIAL = %xFilial:C35% AND C35.C35_CHVNF = C30.C30_CHVNF  AND C35.C35_NUMITE = C30.C30_NUMITE AND C35.%NotDel% )                      
		LEFT JOIN %Table:C2C% C2C ON ( C2C.C2C_FILIAL = %xFilial:C2C% AND C2C.C2C_CHVNF = C35.C35_CHVNF  AND C2C.%NotDel% )                                                  
		LEFT JOIN %Table:C01% C01 ON ( C01.C01_FILIAL = %xFilial:C01% AND C01.C01_ID    = C20.C20_CODMOD AND C01.%NotDel% )
		LEFT JOIN %Table:C1O% C1O ON ( C1O.C1O_FILIAL = %xFilial:C1O% AND C1O.C1O_ID    = C20.C20_CODCTA AND C1O.%NotDel% )
		LEFT JOIN %Table:C3S% C3S ON ( C3S.C3S_FILIAL = %xFilial:C3S% AND C3S.C3S_ID    = C35.C35_CODTRI AND C3S.%NotDel% )
		LEFT JOIN %Table:C0Y% C0Y ON ( C0Y.C0Y_FILIAL = %xFilial:C0Y% AND C0Y.C0Y_ID    = C30.C30_CFOP   AND C0Y.%NotDel% )
		LEFT JOIN %Table:C1H% C1H ON ( C1H.C1H_FILIAL = %xFilial:C1H% AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.%NotDel% )
		LEFT JOIN %Table:C09% C09 ON ( C09.C09_FILIAL = %xFilial:C09% AND C09.C09_ID    = C1H.C1H_UF     AND C09.%NotDel% )                                                                             
		LEFT JOIN %Table:C02% C02 ON ( C02.C02_FILIAL = %xFilial:C02% AND C02.C02_ID    = C20.C20_CODSIT AND C02.%NotDel% )                                                                             		
	WHERE
		%Exp:cWhere%    
	ORDER BY 
		%Exp:cOrderby%
EndSql                                                     

DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} xFunTerIni
Inicializacao da Impressao do Termo de Abertura       

@Param	cTipoMov - Define se a movimentacao eh Entrada (E) ou Saida (S)

@Return ( Nil )

@author Fabio Santana / Rodrigo Aguilar
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function xFunTerIni( cTipoMov )

Local cTermoEAb	:= GetNewPar( "MV_TAFEAB", "TAFEAB.TRM" )
Local cTermoSAb	:= GetNewPar( "MV_TAFSAB", "TAFSAB.TRM" )

Local nLargMax  := 220      

Default cTipoMov := "E"
                              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi solicitada a impressao dos termos e se realmente se trata de ³
//³uma entrada                                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nImpTerm == 2 .Or. nImpTerm == 3) .And. cTipoMov == "E"
	oPrint:StartPage()
		xFunImpTer( cTermoEAb, nLargMax, cPerg )
	oPrint:EndPage()		
Endif                                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi solicitada a impressao dos termos e se realmente se trata de ³
//³uma saida                                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nImpTerm == 2 .Or. nImpTerm == 3) .And. cTipoMov == "S"
	oPrint:StartPage()
		xFunImpTer( cTermoSAb, nLargMax, cPerg )
	oPrint:EndPage()		
Endif                                       

Return ( Nil )          

//-------------------------------------------------------------------
/*/{Protheus.doc} xFunTerEnc
Inicializacao da Impressao do Termo de Abertura 

@Param	cTipoMov - Define se a movimentacao eh Entrada (E) ou Saida (S)

@Return ( Nil )

@author Fabio Santana / Rodrigo Aguilar
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function xFunTerEnc( cTipoMov )

Local cTermoEEn	:= GetNewPar("MV_TAFEEN","TAFEEN.TRM")
Local cTermoSEn	:= GetNewPar("MV_TAFSEN","TAFSEN.TRM")

Local nLargMax  := 220          

Default cTipoMov := "E"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi solicitada a impressao dos termos e se realmente se trata de ³
//³uma entrada                                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nImpTerm == 2 .Or. nImpTerm == 3) .And.  cTipoMov == "E"
	oPrint:StartPage()
		xFunImpTer( cTermoEEn, nLargMax, cPerg )
	oPrint:EndPage()  
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi solicitada a impressao dos termos e se realmente se trata de ³
//³uma saida                                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nImpTerm == 2 .Or. nImpTerm == 3) .And.  cTipoMov == "S"
	oPrint:StartPage()
		xFunImpTer( cTermoSEn, nLargMax, cPerg )
	oPrint:EndPage()  
Endif

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} xFunImpTer
Realiza a impressao do Termo de Abertura / Encerramento

@Param	cArqTerm - Nome do Arquivo .TRM contido na Pasta System
                   do Servidor
		nLargMax - Largura Maxima da Linha para Impressao do Termo
		cPerg	 - Grupo de Perguntas SX1 da qual deve-se buscar as
		           informacoes para preenchimento dos termos
		           
@Return ( Nil )		           

@author Fabio Santana / Rodrigo Aguilar
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function xFunImpTer( cArqTerm, nLargMax, cPerg )

Local	cSvAlias	:=	Alias()

Local 	cLinha      := " "
Local 	cTexto      := " " 
Local 	cConteudo   := " "

Local	aVariaveis  := {}

Local	nI          := 0
Local 	nW          := 0

Local 	uConteudo   := Nil 

Aadd( aVariaveis, { "VAR_IXB", VAR_IXB } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca as Informacoes do Termo de Aberura no SIGAMAT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SM0" )
For nI:=1 to FCount()

	If FieldName( nI ) == "M0_CGC"
		AADD( aVariaveis, { FieldName( nI ), Transform( FieldGet( nI ), "@R 99.999.999/9999-99" ) } )
	ElseIf FieldName( nI ) == "M0_INSC"
		AADD( aVariaveis, { FieldName( nI ), AllTrim( InscrEst() ) } )
	ElseIf FieldName( nI ) == "M0_DTRE"
		AADD( aVariaveis, { FieldName( nI ), FieldGet( nI ) } )
	Else
		If FieldName( nI ) == "M0_NOME"
			Loop
		Endif
		AADD( aVariaveis, { FieldName( nI ), Alltrim( FieldGet( nI ) ) } )
	Endif       	
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca as Informacoes do Termo de Abertura no Cadastro de Perguntas (SX1)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX1")
If SX1-> ( MsSeek( Padr( cPerg , Len( X1_GRUPO ) , ' ' ) + "01" ) )
	While SX1->( !Eof() ) .And. SX1->X1_GRUPO  == Padr( cPerg , Len( X1_GRUPO ) , ' ' )
		
		uConteudo	:=	&(X1_VAR01)
		
		If Valtype(uConteudo)=="N"
			cConteudo	:=	Alltrim( Str( uConteudo ) )
		Elseif Valtype( uConteudo ) == "D"
			cConteudo	:=	Alltrim( DToc ( uConteudo ) )
		Else
			cConteudo	:=	Alltrim( uConteudo )
		Endif                
		
		Aadd( aVariaveis, { Rtrim( Upper( X1_VAR01 ) ), cConteudo } )
		
		SX1->( DbSkip() )
		
	EndDo
EndIf
                        
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena os arrays colocando primeiro a variavel de tamanho    ³
//³ maior para que a rotina nao pegue uma variavel menor         ³
//³ primeiro ( Exemplo M0_TEL e M0_TEL_IMP )                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ASort( aVariaveis,,, { |x,y| Len( x[1] ) > Len( y[1] ) } ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao de variaveis especificas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aVariaveis, { "M_DIA", StrZero( Day( dDataBase ), 2 ) } )
AADD( aVariaveis, { "M_MES", MesExtenso() } )
AADD( aVariaveis, { "M_ANO", StrZero( Year( dDataBase ), 4) } )

cTexto := MemoRead( cArqTerm )
For nW := 1 To Len( aVariaveis )
	cTexto	:=	StrTran( cTexto, aVariaveis[nW,1], If( Valtype( aVariaveis[nW,2] ) <> "C" .And. Valtype( aVariaveis[nW,2] ) <> "U", If( Valtype( aVariaveis[nW,2] ) == "D", Dtoc( aVariaveis[nW,2] ), Str( aVariaveis[nW,2] ) ), aVariaveis[nW,2] ) )
Next

nLin := -200

For nI:= 1 to Mlcount(cTexto,nLargMax) 
  
  SysRefresh()

  cLinha := MemoLine(cTexto,nLargMax,nI)
  cLinha := Strtran(cLinha,chr(13)+chr(10))
  
  oPrint:Say( nLin,150,cLinha,oArial09N )
  nLin += 20 

Next nI

DbSelectArea(cSvAlias)

Return (Nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} xFunLayout
Realiza a quebra de Pagina do relatorio

@Param	nLayout   - Define o tipo do Layout que deve ser impresso
		nPag	  - Numero da Pagina atual do relatorio
		cModelo   - Modelo do Relatorio que esta sendo impresso
		lCriaPag  - Define se deve inicar uma nova pagina ou
				    finalizar a pagina atual
		lInicFeix - Define se deve somar um na numeracao da pagina
					ou inicar com o valor contido no parametro

@author Fabio Santana / Rodrigo Aguilar
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function xFunLayout( nLayout, nPag, cModelo, lCriaPag, lInicFeix, nLin )
                                     	
Default nLayout    :=  1                  
Default nPag       :=  1
Default cModelo    := "P1A"         
Default lCriaPag   := .T.
Default lInicFeix  := .F.
Default nLin  	   := 210

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se deve criar uma nova pagina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCriaPag
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa a Pagina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	oPrint:StartPage()    	   	
   	   	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monto o Layout solicitado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLin := 210
   	xFunEstru(nLayout, cModelo) 
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se vai somar mais um na pagina ou vai utilizar a numeracao ³
	//³contida no parametro do relatorio                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lInicFeix
	  	nPag += 1
	Else
		nPag := nPagIni
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a impressao da numeracao da pagina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cModelo == "P1A" .Or. cModelo == "P2"
		oPrint:SayAlign( 115,60,Transform(StrZero(nPag,6),"@R 999.999"),oArial06,100,100,,0)
    Else
		oPrint:Say( 115,60,Transform(StrZero(nPag,6),"@R 999.999"),oArial06)    
	EndIF
Else	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza a Pagina Corrente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	oPrint:EndPage()   
EndIf

Return       

//-------------------------------------------------------------------
/*/{Protheus.doc} xFunEstru
Monta a estrutura do relatorio de acordo com o modelo     

@Param	nLayout - Layout que deve ser adotado para Impressao
		cModelo - Modelo do relatorio que esta sendo impresso
		
@Return ( Nil )		

@author Fabio Santana / Rodrigo Aguilar
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function xFunEstru( nLayout, cModelo ) 

Local cFirma 	  := SM0->M0_NOMECOM
Local cInscr	  := InscrEst()  
Local cCGC		  := ""	
Local cMes		  := ""   
Local dDtIni      := DtoS(MV_PAR01)     

Default nLayout := 1
Default cModelo := "P1A"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o campo "CGC" nao esta sendo utilizado para armazenar outro tipo de informacao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SM0->M0_TPINSC == 2 .Or. SM0->M0_TPINSC == 0
	cCGC  := Transform( SM0->M0_CGC, "@R 99.999.999/9999-99" )
Else
	cCGC  := ""	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca o nome do mes por extenso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMes := MesExtenso(SubStr(dDtIni,5,2))                                                         

If cModelo == "P1A"
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box Principal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 010,020,580,820,"-2")  
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro de Entrada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 010,020,040,610,"-2")  
	oPrint:Say( 030,021,STR0013,oArial06N)	//"REGISTRO DE ENTRADA"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Codigo de Valores Fiscais³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 040,610,140,820,"-2")  
	oPrint:Say( 030,611,STR0014,oArial06N)	//"(ª) CÓDIGO DE VALORES FISCAIS"
  
	//ÚÄÄÄÄÄ¿
	//³Firma³
	//ÀÄÄÄÄÄÙ
	oPrint:Box( 040,020,140,610,"-2")  
	oPrint:Say( 055,021,STR0015,oArial06N)//"FIRMA:"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
	oPrint:Say( 055,048,cFirma,oArial06)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inscricao Estadual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 085,021,STR0016,oArial06N)//"INSC. EST.:"
	oPrint:Say( 085,062,cInscr,oArial06)

	//ÚÄÄÄÄÄÄ¿
	//³Folha ³
	//ÀÄÄÄÄÄÄÙ	
	oPrint:SayAlign( 115,021,STR0017,oArial06N ,100, 100 , , 0 )//"FOLHA:"
	        	                                            
	//ÚÄÄÄÄÄÄÄÄ¿
	//³CGC (MF)³
	//ÀÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 085,291,STR0018,oArial06N)//"CGC (MF):"
	oPrint:Say( 085,328,cCGC,oArial06)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mes ou Periodo / Ano³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 115,291,STR0019,oArial06N)//"MES OU PERIODO/ANO:"
	oPrint:Say( 115,375,cMes+"/"+SubStr(dDtIni,1,4),oArial06)
		
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Operacoes³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 040,610,140,820,"-2")  
 	oPrint:Say( 055,611,STR0020,oArial05N)//"1 - OPERAÇÕES COM CRÉDITO DO IMPOSTO"
	oPrint:Say( 085,611,STR0021,oArial05N)//"2 - OPER. SEM CRÉDITO DO IMPOSTO - ISENTAS OU NÃO-TRIBUTADAS"
	oPrint:Say( 115,611,STR0022,oArial05N)//"3 - OPER. SEM CRÉDITO DE IMPOSTO - OUTRAS"
	                                                   
	oPrint:Box( 140,020,170,820,"-2")  
	oPrint:Box( 140,020,170,720,"-2")  
	oPrint:Box( 140,020,170,450,"-2")  
	oPrint:Box( 140,020,170,380,"-2")  
	oPrint:Box( 140,020,170,320,"-2")  
	oPrint:Box( 140,020,170,050,"-2")  
                                               
    oPrint:Say( 155,451,STR0023,oArial06N)//"VALORES FISCAIS"
	oPrint:Say( 155,381,STR0024,oArial06N)//"CODIFICAÇÃO"
	oPrint:Say( 155,51,STR0025,oArial06N)//"DOCUMENTOS FISCAIS"
	oPrint:Say( 155,21,STR0026,oArial06N)//"DATA DE"  
    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box dos Titulos do relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 170,020,200,820,"-2")  
	oPrint:Box( 170,020,200,720,"-2")   	
	oPrint:Box( 170,020,200,640,"-2")  
	oPrint:Box( 170,020,200,600,"-2")  
	oPrint:Box( 170,020,200,520,"-2")  
	oPrint:Box( 170,020,200,485,"-2")
	oPrint:Box( 170,020,200,450,"-2")  
	oPrint:Box( 170,020,200,420,"-2") 
	oPrint:Box( 170,020,200,380,"-2")  
	oPrint:Box( 170,020,200,320,"-2")  
	oPrint:Box( 170,020,200,290,"-2") 
	oPrint:Box( 170,020,200,230,"-2") 
	oPrint:Box( 170,020,200,180,"-2") 
	oPrint:Box( 170,020,200,130,"-2") 
	oPrint:Box( 170,020,200,085,"-2")   
	oPrint:Box( 170,020,200,050,"-2")  
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box de Impressao dos Conteudos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 200,020,580,820,"-2")  
	oPrint:Box( 200,020,580,720,"-2")   	
	oPrint:Box( 200,020,580,640,"-2")  
	oPrint:Box( 200,020,580,600,"-2")  
	oPrint:Box( 200,020,580,520,"-2")  
	oPrint:Box( 200,020,580,485,"-2")
	oPrint:Box( 200,020,580,450,"-2")  
	oPrint:Box( 200,020,580,420,"-2")
	oPrint:Box( 200,020,580,380,"-2")  
	oPrint:Box( 200,020,580,320,"-2")  
	oPrint:Box( 200,020,580,290,"-2")
	oPrint:Box( 200,020,580,230,"-2") 
	oPrint:Box( 200,020,580,180,"-2") 
	oPrint:Box( 200,020,580,130,"-2") 
	oPrint:Box( 200,020,580,085,"-2") 
	oPrint:Box( 200,020,580,050,"-2")  
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza alinhamento de acordo com o Layout que foi solicitado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLayout == 3   
		oPrint:Box( 200,380,220,820,"-2")		
	ElseIf nLayout == 2
		oPrint:Box( 200,020,580,290,"-2")		
	ElseIf nLayout == 4	
		oPrint:Box( 330,020,360,820,"-2")
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao dos Titulos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 180,021,STR0027,oArial06N)//"ENTRADA"
	oPrint:Say( 180,056,STR0028,oArial06N)//"ESPÉCIE"
	oPrint:Say( 180,106,STR0029,oArial06N)//"SÉRIE"
	oPrint:Say( 195,090,STR0030,oArial06N)//"SUB-SÉRIE"
	oPrint:Say( 180,145,STR0031,oArial06N)//"NÚMERO"
	oPrint:Say( 180,199,STR0032,oArial06N)//"DATA DO"
	oPrint:Say( 195,185,STR0033,oArial06N)//"DOCUMENTO"
	oPrint:Say( 180,255,STR0034,oArial06N)//"CÓDIGO"
	oPrint:Say( 195,250,STR0035,oArial06N)//"EMITENTE"
	oPrint:Say( 180,307,STR0036,oArial06N) //"UF"
	oPrint:Say( 195,293,STR0037,oArial06N)//"ORIGEM"
	oPrint:Say( 180,350,STR0038,oArial06N)//"VALOR"
	oPrint:Say( 195,344,STR0039,oArial06N)//"CONTÁBIL"
	oPrint:Say( 180,385,STR0039,oArial06N)//"CONTÁBIL"
	oPrint:Say( 180,427,STR0040,oArial06N)//"FISCAL"
	oPrint:Say( 180,466,STR0002,oArial06N)//"ICMS"
	oPrint:Say( 195,472,STR0003,oArial06N)//"IPI"
	oPrint:Say( 180,500,STR0041,oArial06N)//"CÓD."
	oPrint:Say( 195,506,STR0042,oArial06N)//"(ª)"
	oPrint:Say( 180,535,STR0043,oArial06N)//"BASE DE CALCULO"
	oPrint:Say( 195,525,STR0044,oArial06N)//"VALOR DA OPERAÇÃO"
	oPrint:Say( 180,618,STR0045,oArial06N)//"ALÍQ."
	oPrint:Say( 180,680,STR0046,oArial06N)//"IMPOSTO"
	oPrint:Say( 195,675,STR0047,oArial06N)//"CREDITADO"
	oPrint:Say( 180,770,STR0048,oArial06N)//"OBSERVAÇÕES"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P1³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModelo == "P1"       

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box Principal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oPrint:Box( 030, 020, 570, 830, "-2" ) 		
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro de Entrada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oPrint:Box( 030, 020, 060, 500, "-2" )  		
	oPrint:Say( 050, 031, STR0049, oArial06N ) 	//"REGISTRO DE ENTRADAS"
                           
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Codigo de Valores Fiscais³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 050, 511, STR0014, oArial06N )	//"(ª) CÓDIGO DE VALORES FISCAIS"
	  
	//ÚÄÄÄÄÄ¿
	//³Firma³
	//ÀÄÄÄÄÄÙ	
	oPrint:Box( 060, 020, 120, 500, "-2" )  				
	oPrint:Say( 075, 031, STR0015, oArial06N )//"FIRMA:"
	oPrint:Say( 075, 060, cFirma, oArial06 )
             
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inscricao Estadual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 095, 031, STR0016, oArial06N )//"INSC. EST.:"           		
	oPrint:Say( 095, 075, cInscr, oArial06 )

	//ÚÄÄÄÄÄÄ¿
	//³Folha ³
	//ÀÄÄÄÄÄÄÙ	
	oPrint:Say( 115, 031, STR0017, oArial06N )//"FOLHA:"

	//ÚÄÄÄÄÄÄÄÄ¿
	//³CGC (MF)³
	//ÀÄÄÄÄÄÄÄÄÙ												
	oPrint:Say( 095, 301, STR0018, oArial06N )//"CGC (MF):"
	oPrint:Say( 095, 345, cCGC, oArial06 )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mes ou Periodo / Ano³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 115, 301, STR0019, oArial06N )//"MÊS OU PERÍODO/ANO:"
	oPrint:Say( 115, 385, cMes + " / " + SubStr( dDtIni, 1, 4 ), oArial06 )
                            
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Operacoes³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 060,500,120,830,"-2") 
	oPrint:Say( 075,511,STR0020,oArial06N)//"1 - OPERAÇÕES COM CRÉDITO DO IMPOSTO"
	oPrint:Say( 095,511,STR0021,oArial06N)//"2 - OPER. SEM CRÉDITO DO IMPOSTO - ISENTAS OU NÃO-TRIBUTADAS"
	oPrint:Say( 115,511,STR0022,oArial06N)//"3 - OPER. SEM CRÉDITO DE IMPOSTO - OUTRAS"
								   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta BOX dos primeiros Titulos do Relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 120,020,140,830,"-2") 
	oPrint:Box( 120,020,140,733,"-2") 
	oPrint:Box( 120,020,140,594,"-2")  
	oPrint:Box( 120,020,140,453,"-2")  
	oPrint:Box( 120,020,140,381,"-2")  
	oPrint:Box( 120,020,140,333,"-2")  
	oPrint:Box( 120,020,140,061,"-2")  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime Os titulos Primarios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 132,21,STR0026,oArial06N)  //"DATA DE"
	oPrint:Say( 132,063,STR0025,oArial06N) //"DOCUMENTOS FISCAIS"
	oPrint:Say( 132,383,STR0024,oArial06N) //"CODIFICAÇÃO"     
	oPrint:Say( 132,455,STR0050,oArial06N) //"ICMS VALORES FISCAIS"
	oPrint:Say( 132,596,STR0051,oArial06N) //"IPI VALORES FISCAIS"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os Boxe(s) dos Titulos Secundarios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 140,020,200,830,"-2") 
	oPrint:Box( 140,020,200,733,"-2") 
	oPrint:Box( 140,020,200,685,"-2") 
	oPrint:Box( 140,020,200,663,"-2") 
	oPrint:Box( 140,020,200,615,"-2") 
	oPrint:Box( 140,020,200,594,"-2") 
	oPrint:Box( 140,020,200,546,"-2") 
	oPrint:Box( 140,020,200,521,"-2") 
	oPrint:Box( 140,020,200,474,"-2") 
	oPrint:Box( 140,020,200,453,"-2")  
	oPrint:Box( 140,020,200,424,"-2") 
	oPrint:Box( 140,020,200,381,"-2") 
	oPrint:Box( 140,020,200,333,"-2")  
	oPrint:Box( 140,020,200,300,"-2") 
	oPrint:Box( 140,020,200,236,"-2") 
	oPrint:Box( 140,020,200,181,"-2") 
	oPrint:Box( 140,020,200,141,"-2") 
	oPrint:Box( 140,020,200,096,"-2")   
	oPrint:Box( 140,020,200,061,"-2")  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a impressao dos Boxe(s) Secundarios³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 152,021,STR0027,oArial06N)//"ENTRADA"
	oPrint:Say( 152,062,STR0028,oArial06N)//"ESPÉCIE"
	oPrint:Say( 152,097,STR0029,oArial06N)//"SÉRIE"
	oPrint:Say( 167,097,STR0030,oArial06N)//"SUB-SÉRIE"
	oPrint:Say( 152,142,STR0031,oArial06N)//"NÚMERO"
	oPrint:Say( 152,182,STR0052,oArial06N)//"DATA"
	oPrint:Say( 167,182,STR0053,oArial06N)//"DO"
	oPrint:Say( 182,182,STR0054,oArial06N)//"DOCUMENTO"
	oPrint:Say( 152,237,STR0034,oArial06N)//"CÓDIGO"
	oPrint:Say( 167,237,STR0035,oArial06N)//"EMITENTE"
	oPrint:Say( 152,301,STR0036,oArial06N)//"UF"
	oPrint:Say( 167,301,STR0037,oArial06N)//"ORIGEM"
	oPrint:Say( 152,334,STR0038,oArial06N)//"VALOR"
	oPrint:Say( 167,334,STR0039,oArial06N)//"CONTÁBIL"
	oPrint:Say( 152,382,STR0039,oArial06N)//"CONTÁBIL"
	oPrint:Say( 152,425,STR0040,oArial06N)//"FISCAL"
	oPrint:Say( 152,454,STR0041,oArial06N)//"CÓD."
	oPrint:Say( 167,454,STR0042,oArial06N)//"(ª)"
	oPrint:Say( 152,475,STR0055,oArial06N)//"BASE DE"
	oPrint:Say( 167,475,STR0056,oArial06N)//"CÁLCULO"
	oPrint:Say( 182,475,STR0057,oArial06N)//"VALOR DA"
	oPrint:Say( 197,475,STR0058,oArial06N)//"OPERAÇÃO"
	oPrint:Say( 152,522,STR0045,oArial06N)//"ALÍQ."
	oPrint:Say( 152,547,STR0046,oArial06N)//"IMPOSTO"
	oPrint:Say( 167,547,STR0047,oArial06N)//"CREDITADO"
	oPrint:Say( 152,595,STR0041,oArial06N)//"CÓD."
	oPrint:Say( 167,595,STR0042,oArial06N)//"(ª)"
	oPrint:Say( 152,616,STR0055,oArial06N)//"BASE DE"
	oPrint:Say( 167,616,STR0056,oArial06N)//"CÁLCULO"
	oPrint:Say( 182,616,STR0057,oArial06N)//"VALOR DA"
	oPrint:Say( 197,616,STR0058,oArial06N)//"OPERAÇÃO"
	oPrint:Say( 152,664,STR0045,oArial06N)//"ALÍQ."
	oPrint:Say( 152,686,STR0046,oArial06N)//"IMPOSTO"
	oPrint:Say( 167,686,STR0047,oArial06N)//"CREDITADO"
	oPrint:Say( 152,734,STR0048,oArial06N)//"OBSERVAÇÕES"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os Boxe(s) para impressao das informacoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 200,020,570,830,"-2")  
	oPrint:Box( 200,020,570,733,"-2")   	
	oPrint:Box( 200,020,570,685,"-2")  
	oPrint:Box( 200,020,570,663,"-2")  
	oPrint:Box( 200,020,570,615,"-2")  
	oPrint:Box( 200,020,570,594,"-2")
	oPrint:Box( 200,020,570,546,"-2")  
	oPrint:Box( 200,020,570,521,"-2")
	oPrint:Box( 200,020,570,474,"-2")  
	oPrint:Box( 200,020,570,453,"-2")  
	oPrint:Box( 200,020,570,424,"-2")
	oPrint:Box( 200,020,570,381,"-2") 
	oPrint:Box( 200,020,570,333,"-2") 
	oPrint:Box( 200,020,570,300,"-2") 
	oPrint:Box( 200,020,570,236,"-2") 
	oPrint:Box( 200,020,570,181,"-2")  
	oPrint:Box( 200,020,570,141,"-2")  
	oPrint:Box( 200,020,570,096,"-2")  
	oPrint:Box( 200,020,570,061,"-2")  
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModelo == "P2"            
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box Principal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 010,020,580,820,"-2")  
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro de SAIDA  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//oPrint:Box( 010,020,040,610,"-2")  
	oPrint:Say( 030,021,STR0059,oArial06N)	//"REGISTRO DE SAIDA"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
	 
	//ÚÄÄÄÄÄ¿
	//³Firma³
	//ÀÄÄÄÄÄÙ
	//oPrint:Box( 040,020,140,610,"-2")  
	oPrint:Say( 055,021,STR0015,oArial06N)//"FIRMA:"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
	oPrint:Say( 055,050,cFirma,oArial06)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inscricao Estadual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 085,021,STR0016,oArial06N)//"INSC. EST.:"
	oPrint:Say( 085,063,cInscr,oArial06)

	//ÚÄÄÄÄÄÄ¿
	//³Folha ³
	//ÀÄÄÄÄÄÄÙ	
	oPrint:SayAlign( 115,021,STR0017,oArial06N ,100, 100 , , 0 )//"FOLHA:"
	        	                                            
	//ÚÄÄÄÄÄÄÄÄ¿
	//³CGC (MF)³
	//ÀÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 085,291,STR0018,oArial06N)//"CGC (MF):"
	oPrint:Say( 085,330,cCGC,oArial06)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mes ou Periodo / Ano³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 115,291,STR0019,oArial06N)//"MES OU PERIODO/ANO:"
	oPrint:Say( 115,3850,cMes+"/"+SubStr(dDtIni,1,4),oArial06)
		                                                   
	oPrint:Box( 140,020,170,820,"-2")  
	oPrint:Box( 140,020,170,310,"-2")  
	oPrint:Box( 140,020,170,240,"-2")  
	oPrint:Box( 140,020,170,180,"-2")  
                                               
    oPrint:Say( 155,313,STR0023,oArial06N)//"VALORES FISCAIS"
	oPrint:Say( 155,243,STR0024,oArial06N)//"CODIFICAÇÃO"
	oPrint:Say( 155,21,STR0025,oArial06N)//"DOCUMENTOS FISCAIS"
    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box dos Titulos do relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 170,020,215,820,"-2") // BOX TODO 
	oPrint:Box( 170,020,215,725,"-2") // OBS 
	oPrint:Box( 170,020,215,565,"-2") // ISENTAS OU NAO TRIB 
	oPrint:Box( 170,020,215,345,"-2") // ICMS IPI
	oPrint:Box( 170,020,215,310,"-2") // Fiscal 
	oPrint:Box( 170,020,215,280,"-2") // Contabil 
	oPrint:Box( 170,020,215,240,"-2") // Valor Contabil
	oPrint:Box( 170,020,215,180,"-2") // UF DEST
	oPrint:Box( 170,020,215,155,"-2") // DIA
	oPrint:Box( 170,020,215,130,"-2") 
	oPrint:Box( 170,020,215,085,"-2")   
	oPrint:Box( 170,020,215,050,"-2")  

	oPrint:Box( 170,020,185,820,"-2") // BOX TODO
	oPrint:Box( 170,020,185,725,"-2") // OBSERVACOS 
	oPrint:Box( 170,020,185,565,"-2") // ISENTAS OU NAO TRIB 
	oPrint:Box( 170,020,185,345,"-2") // ICMS IPI
	oPrint:Box( 170,020,185,310,"-2") // Fiscal 
	oPrint:Box( 170,020,185,280,"-2") // Contabil 
	oPrint:Box( 170,020,185,240,"-2") // Valor Contabil
	oPrint:Box( 170,020,185,180,"-2") // UF DEST
	oPrint:Box( 170,020,185,155,"-2") // DIA
	oPrint:Box( 170,020,185,130,"-2") 
	oPrint:Box( 170,020,185,085,"-2")   
	oPrint:Box( 170,020,185,050,"-2")  

	oPrint:Box( 185,020,215,820,"-2") //BOX TODO
	oPrint:Box( 185,020,215,725,"-2") //OBS 
	oPrint:Box( 185,020,215,645,"-2") // OUTRAS 
	oPrint:Box( 185,020,215,565,"-2") //ISENTAS OU NAO TRIB
	oPrint:Box( 185,020,215,465,"-2") //ALIQ
	oPrint:Box( 185,020,215,425,"-2") //BASE DE CALC
	oPrint:Box( 185,020,215,345,"-2") //ICMS IPI
	oPrint:Box( 185,020,215,310,"-2") //Fiscal 
	oPrint:Box( 185,020,215,280,"-2") //Contabil 
	oPrint:Box( 185,020,215,240,"-2") //Valor Contabil
	oPrint:Box( 185,020,215,180,"-2") //UF DEST
	oPrint:Box( 185,020,215,155,"-2") //DIA
	oPrint:Box( 185,020,215,130,"-2") 
	oPrint:Box( 185,020,215,085,"-2")   
	oPrint:Box( 185,020,215,050,"-2")  
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box de Impressao dos Conteudos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	oPrint:Box( 215,020,580,725,"-2") //OP SEM DEB IMPOSTO 
	oPrint:Box( 215,020,580,645,"-2") //OUTRAS
	oPrint:Box( 215,020,580,565,"-2") //OP COM DEB IMPOSTO 
	oPrint:Box( 215,020,580,465,"-2") //ALIQ
	oPrint:Box( 215,020,580,425,"-2") //BASE DE CALC
	oPrint:Box( 215,020,580,345,"-2") //ICMS IPI
	oPrint:Box( 215,020,580,310,"-2") //Fiscal 
	oPrint:Box( 215,020,580,280,"-2") //Contabil 
	oPrint:Box( 215,020,580,240,"-2") //Valor Contabil
	oPrint:Box( 215,020,580,180,"-2") //UF DEST
	oPrint:Box( 215,020,580,155,"-2") //DIA
	oPrint:Box( 215,020,580,130,"-2") 
	oPrint:Box( 215,020,580,085,"-2") 
	oPrint:Box( 215,020,580,050,"-2")  
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza alinhamento de acordo com o Layout que foi solicitado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLayout == 3   
		oPrint:Box( 215,345,230,645,"-2")		
	ElseIf nLayout == 2
		oPrint:Box( 215,020,580,280,"-2")		
	ElseIf nLayout == 4	
		oPrint:Box( 330,020,360,820,"-2")
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao dos Titulos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 195,021,STR0028,oArial06N)//"ESPÉCIE"
	oPrint:Say( 180,051,STR0029,oArial06N)//"SÉRIE"
	oPrint:Say( 195,051,STR0030,oArial06N)//"SUB-SÉRIE"
	oPrint:Say( 195,087,STR0031,oArial06N)//"NÚMERO"
	oPrint:Say( 195,134,STR0060,oArial06N)//"DIA"
	oPrint:Say( 180,157,STR0036,oArial06N) //"UF"
	oPrint:Say( 195,157,STR0061,oArial06N)//"DEST"
	oPrint:Say( 180,183,STR0038,oArial06N)//"VALOR"
	oPrint:Say( 195,183,STR0039,oArial06N)//"CONTÁBIL"
	oPrint:Say( 195,243,STR0039,oArial06N)//"CONTÁBIL"
	oPrint:Say( 195,283,STR0040,oArial06N)//"FISCAL"
	oPrint:Say( 180,313,STR0002,oArial06N)//"ICMS"
	oPrint:Say( 195,313,STR0003,oArial06N)//"IPI"
	oPrint:Say( 180,347,STR0062,oArial06N)//"OPERACOES COM DEBITO DO IMPOSTO"
	oPrint:Say( 180,568,STR0063,oArial06N)//"OPERACOES S/DEBITO DO IMPOSTO"
	oPrint:Say( 195,347,STR0043,oArial06N)//"BASE DE CALCULO"
	oPrint:Say( 195,428,STR0045,oArial06N)//"ALIQ"
	oPrint:Say( 195,468,STR0064,oArial06N)//"IMPOSTO DEBITADO"
	oPrint:Say( 195,568,STR0065,oArial06N)//"ISENTAS OU"
	oPrint:Say( 210,568,STR0066,oArial06N)//"NAO TRIBUTADAS"
	oPrint:Say( 195,648,STR0067,oArial06N)//"OUTRAS"
    oPrint:Say( 195,728,STR0048,oArial06N)//"OBSERVAÇÕES"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Modelo P2A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf cModelo == "P2A"
          
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box Principal³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 010,020,580,820,"-2")  
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registro de SAIDA  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 030,021,STR0071,oArial06N)	//"REGISTRO DE SAIDA P2A"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
	 
	//ÚÄÄÄÄÄ¿
	//³Firma³
	//ÀÄÄÄÄÄÙ
	oPrint:Say( 055,021,STR0015,oArial06N)//"FIRMA:"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
	oPrint:Say( 055,045,cFirma,oArial06)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inscricao Estadual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 085,021,STR0016,oArial06N)//"INSC. EST.:"
	oPrint:Say( 085,060,cInscr,oArial06)

	//ÚÄÄÄÄÄÄ¿
	//³Folha ³
	//ÀÄÄÄÄÄÄÙ	
	oPrint:Say( 115,021,STR0017,oArial06N ,100, 100 , , 0 )//"FOLHA:"
	        	                                            
	//ÚÄÄÄÄÄÄÄÄ¿
	//³CGC (MF)³
	//ÀÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 085,291,STR0018,oArial06N)//"CGC (MF):"
	oPrint:Say( 085,325,cCGC,oArial06)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mes ou Periodo / Ano³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 115,291,STR0019,oArial06N)//"MES OU PERIODO/ANO:"
	oPrint:Say( 115,365,cMes+"/"+SubStr(dDtIni,1,4),oArial06)
		                                                   
	oPrint:Box( 130,020,170,820,"-2")  
	oPrint:Box( 130,020,170,330,"-2")  
	oPrint:Box( 130,020,170,260,"-2")  
	oPrint:Box( 130,020,170,200,"-2")  
                                               
    oPrint:Say( 145,333,STR0023,oArial06N)//"VALORES FISCAIS"
	oPrint:Say( 145,263,STR0024,oArial06N)//"CODIFICAÇÃO"
	oPrint:Say( 145,21,STR0025,oArial06N)//"DOCUMENTOS FISCAIS"
    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box dos Titulos do relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 160,020,205,820,"-2") // BOX TODO 
	oPrint:Box( 160,020,205,745,"-2") // OBS 
	oPrint:Box( 160,020,205,585,"-2") // ISENTAS OU NAO TRIB 
	oPrint:Box( 160,020,205,330,"-2") // Fiscal 
	oPrint:Box( 160,020,205,300,"-2") // Contabil 
	oPrint:Box( 160,020,205,260,"-2") // Valor Contabil
	oPrint:Box( 160,020,205,200,"-2") // UF DEST
	oPrint:Box( 160,020,205,175,"-2") // DIA
	oPrint:Box( 160,020,205,150,"-2") 
	oPrint:Box( 160,020,205,105,"-2")   
	oPrint:Box( 160,020,205,050,"-2")  

	oPrint:Box( 160,020,185,820,"-2") // BOX TODO
	oPrint:Box( 160,020,185,745,"-2") // OBSERVACOS 
	oPrint:Box( 160,020,185,585,"-2") // ISENTAS OU NAO TRIB 
	oPrint:Box( 160,020,185,330,"-2") // Fiscal 
	oPrint:Box( 160,020,185,300,"-2") // Contabil 
	oPrint:Box( 160,020,185,260,"-2") // Valor Contabil
	oPrint:Box( 160,020,185,200,"-2") // UF DEST
	oPrint:Box( 160,020,185,175,"-2") // DIA
	oPrint:Box( 160,020,185,150,"-2") 
	oPrint:Box( 160,020,185,105,"-2")   
	oPrint:Box( 160,020,185,050,"-2")  
                        
	oPrint:Box( 175,020,205,820,"-2") //BOX TODO
	oPrint:Box( 175,020,205,745,"-2") //OBS 
	oPrint:Box( 175,020,205,665,"-2") // OUTRAS 
	oPrint:Box( 175,020,205,585,"-2") //ISENTAS OU NAO TRIB
	oPrint:Box( 175,020,205,485,"-2") //ALIQ
	oPrint:Box( 175,020,205,445,"-2") //BASE DE CALC
	oPrint:Box( 175,020,205,330,"-2") //Fiscal 
	oPrint:Box( 175,020,205,300,"-2") //Contabil 
	oPrint:Box( 175,020,205,260,"-2") //Valor Contabil
	oPrint:Box( 175,020,205,200,"-2") //UF DEST
	oPrint:Box( 175,020,205,175,"-2") //DIA
	oPrint:Box( 175,020,205,150,"-2") 
	oPrint:Box( 175,020,205,105,"-2")   
	oPrint:Box( 175,020,205,050,"-2")  
                        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Box de Impressao dos Conteudos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box( 205,020,580,745,"-2") //OP SEM DEB IMPOSTO 
	oPrint:Box( 205,020,580,665,"-2") //OUTRAS
	oPrint:Box( 205,020,580,585,"-2") //OP COM DEB IMPOSTO 
	oPrint:Box( 205,020,580,485,"-2") //ALIQ
	oPrint:Box( 205,020,580,445,"-2") //BASE DE CALC
	oPrint:Box( 205,020,580,330,"-2") //Fiscal 
	oPrint:Box( 205,020,580,300,"-2") //Contabil 
	oPrint:Box( 205,020,580,260,"-2") //Valor Contabil
	oPrint:Box( 205,020,580,200,"-2") //UF DEST
	oPrint:Box( 205,020,580,175,"-2") //DIA
	oPrint:Box( 205,020,580,150,"-2") 
	oPrint:Box( 205,020,580,105,"-2") 
	oPrint:Box( 205,020,580,050,"-2")   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza alinhamento de acordo com o Layout que foi solicitado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLayout == 3   
		oPrint:Box( 205,345,230,820,"-2")		
	ElseIf nLayout == 2
		oPrint:Box( 205,020,580,280,"-2")		
	ElseIf nLayout == 4	
		oPrint:Box( 320,020,360,820,"-2")
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao dos Titulos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Say( 185,021,STR0028,oArial06N)//"ESPÉCIE"
	oPrint:Say( 170,051,STR0029,oArial06N)//"SÉRIE"
	oPrint:Say( 185,051,STR0030,oArial06N)//"SUB-SÉRIE"
	oPrint:Say( 185,107,STR0031,oArial06N)//"NÚMERO"
	oPrint:Say( 185,154,STR0060,oArial06N)//"DIA"
	oPrint:Say( 170,177,STR0036,oArial06N) //"UF"
	oPrint:Say( 185,177,STR0061,oArial06N)//"DEST"
	oPrint:Say( 170,203,STR0038,oArial06N)//"VALOR"
	oPrint:Say( 185,203,STR0039,oArial06N)//"CONTÁBIL"
	oPrint:Say( 185,263,STR0039,oArial06N)//"CONTÁBIL"
	oPrint:Say( 185,303,STR0040,oArial06N)//"FISCAL"
	oPrint:Say( 170,333,STR0062,oArial06N)//"OPERACOES COM DEBITO DO IMPOSTO"
	oPrint:Say( 170,588,STR0063,oArial06N)//"OPERACOES S/DEBITO DO IMPOSTO"
	oPrint:Say( 185,333,STR0043,oArial06N)//"BASE DE CALCULO"
	oPrint:Say( 185,448,STR0045,oArial06N)//"ALIQ"
	oPrint:Say( 185,488,STR0064,oArial06N)//"IMPOSTO DEBITADO"
	oPrint:Say( 185,588,STR0065,oArial06N)//"ISENTAS OU"
	oPrint:Say( 200,588,STR0066,oArial06N)//"NAO TRIBUTADAS"
	oPrint:Say( 185,668,STR0067,oArial06N)//"OUTRAS"
    oPrint:Say( 185,748,STR0048,oArial06N)//"OBSERVAÇÕES"
EndIf

Return ( Nil )	
