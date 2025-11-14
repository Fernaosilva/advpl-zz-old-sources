#Include "Protheus.Ch"
#Include "RwMake.Ch"
#Include "TbiConn.Ch"
#Include "Colors.Ch"
#Include "RptDef.Ch"  
#Include "FwPrintSetup.Ch" 
#Include "Tafr108.ch"     

#Define Imp_Spool 	2
#Define cPicture 	"@E 999,999,999,999,999.99"
#Define oArial06	TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
#Define oArial09N	TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TAFR108
Livro Registro de Saidas - RS - Modelo P2/A         

Esta rotina tem como objetivo realizar a impressao do Modelo P2A, algumas Funcoes genericas 
utilizadas estao no fonte TAFRFUN

@Retorno ( Nil )

@author Rodrigo Aguilar
@since 13/11/2012
@version 1.0
/*/  
//--------------------------------------------------------------------------------------------------
Function TAFR108()

Local cAliasQry 	:=  GetNextAlias() 
              
Local cArq		  	:= " "  

Local nPrintType 	:= 0
Local nLocal     	:= 0  
Local nFil          := 0

Local aDevice    	:= {} 
Local aLisFil       := {}                                                      

Local cSession   	:= GetPrinterSession()
Local cDevice    	:= GetProfString( cSession, "PRINTTYPE", "PDF", .T. )
Local nFlags     	:= PD_ISTOTVSPRINTER + PD_DISABLEORIENTATION + PD_DISABLEPREVIEW + PD_DISABLEPAPERSIZE

Local oSetup     	:= Nil                  

Private nLin        := 210

Private cPerg    	:= "TAFR108"  
Private cTitulo  	:= STR0001 //"LIVRO_SAIDA_P2A" 		
Private oPrint	 	:= FWMSPrinter():New( cTitulo, IMP_PDF , .F., , .T., , oSetup )
Private lAbortPrint	:=.F.	

Private nPag        := 1
Private nPagina     := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realizando as configuracoes necessarias para a impressao do ³
//³relatorio utilizando FWPrintSetup().                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aDevice, "DISCO" ) 
Aadd( aDevice, "SPOOL" ) 
Aadd( aDevice, "EMAIL" ) 
Aadd( aDevice, "EXCEL" ) 
Aadd( aDevice, "HTML"  ) 
Aadd( aDevice, "PDF"   ) 

nPrintType := aScan( aDevice,{ |x| x == cDevice } )  

nLocal     := If( GetProfString( cSession, "LOCAL", "SERVER", .T. ) == "SERVER", 1, 2 )                                                                                                                                                                                                                         
oSetup 	   := FWPrintSetup():New( nFlags, STR0002 )  	//" Livro de Saída P2A "

oSetup:SetUserParms( {|| Pergunte( cPerg, .T. ) } )  

oSetup:SetPropert( PD_PRINTTYPE   , nPrintType )
oSetup:SetPropert( PD_ORIENTATION , 1 )
oSetup:SetPropert( PD_DESTINATION , nLocal )
oSetup:SetPropert( PD_MARGIN      , {60,60,60,60} )
oSetup:SetPropert( PD_PAPERSIZE   , 2 ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Confirmando a tela de Configuracao eu inicio a Impressao do Relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oSetup:Activate() == PD_OK                		 			
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso o Usuario nao tenha acionado o botao de parametros realizo a inicializacao³
	//³das variavies MV_ neste momento                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte( cPerg, .F. )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja impressao apenas dos termos nao ha necessidade de se realizar a query  ³
	//|e nem a criacao do arquivo de Trabalho                                           |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MV_PAR03 <> 2  
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Criacao da tabela temporaria³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    
		cArq := FEstruTrb( cArq )      
				   			   		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica o parametro para saber se vai realizar a query para todas     ³
		//³as filiais selecionadas ou se irao ser exibidas apenas as notas fiscais³
		//³da Filial corrente.                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If MV_PAR13 == 1
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificando se foi selecionada alguma filial para processamento, caso³
			//³contrario realizo a query se baseando na Filial Corrente             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aLisFil  :=	xFunTelaFil(.T.)			
			If Empty(aLisFil)
				MsgAlert( OemToAnsi( STR0003 ) ) //"Nenhuma filial foi selecionada para o processamento. Será considerada a filial corrente."	
			EndIf				
			
		EndIf
		    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Guardo a Filial Corrente para seguir na impressao apos executar as³
		//³querys                                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cFil := FWGETCODFILIAL
	   	If Len( aLisFil ) > 0 
		    For nFil := 1 To Len( aLisFil )
		      	If ( aLisFil[nFil,1] ) 
		     				     		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Posiciono na filial que foi selecionada e executo a Query³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		     		SM0->(MsSeek ( cEmpAnt + aLisFil[nFil,2], .T.))
		       	    cFilAnt := FWGETCODFILIAL
					MsgRun( STR0004 + cFilAnt , "", {|| CursorWait(), xFunQryPrn( @cAliasQry, "S", "P2A" ) ,CursorArrow() } ) //" Executando Query da Filial "
			    	
			    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Carrego tabela Temporaria³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FCarrTrb( cAliasQry, @cArq )	
					
		  		EndIf
		    Next nFil 
		Else
			MsgRun( STR0005, "", {|| CursorWait(), xFunQryPrn( @cAliasQry, "S", "P2A" ) ,CursorArrow() } ) //" Montando arquivo de Trabalho... "
	    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego tabela Temporaria³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FCarrTrb( cAliasQry, @cArq )		    
		EndIf    
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Retorno a filial original para impressao do relatorio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	SM0->(MsSeek (cEmpAnt+cFil, .T.))
		cFilAnt := FWGETCODFILIAL	
	EndIf
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Emissao do Relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsgRun( STR0006 , "", {|| CursorWait(), R108Imp( cArq, oSetup ),CursorArrow() } ) //" Gerando Livro de Saída P2A... "
	
Else                                                                                                           

	MsgInfo( STR0007 )	//"Relatório cancelado pelo usuário."
	oPrint:Deactivate()
EndIf
			     	 			   				
Return ( Nil )   


//-------------------------------------------------------------------
/*/{Protheus.doc} R108Imp
Realiza o processamento das Informacoes retornadas da Query para 
posterior Impressao

@Param  cAliasQry - Query Com as Informacoes a Serem Tratadas
		oSetup    - Configuracoes definidas ao Relatorio
		
@Retorno ( Nil )

@author Rodrigo Aguilar
@since 13/11/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Static Function R108Imp( cArq , oSetup )
                                         
Local aTotDia	  	:= {}	             
Local aTotPer	  	:= {}	             
Local aUF	        	:= {}  
Local aUFNC     	:= {} 
Local aTotCfo	  	:= {} 	

Local aTransp	  	:= { {0, 0, 0, 0 } }

Local cDia		  	:= " "
Local cChaveImp     := " "    
Local cCFOPAnt      := " "  

Local nLinObs      := 0    
Local cContrib     := "  "	

Private nImpTerm 	:= MV_PAR03  
Private nPagIni		:= MV_PAR05 
Private nQtFeixe	:= MV_PAR06
Private lReiniPg	:= ( MV_PAR07 == 1 )
Private lTotDia		:= ( MV_PAR08 == 1 )
Private lTotMes   	:= ( MV_PAR09 == 1 )
Private lLisEstOri 	:= ( MV_PAR12 == 1 )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao do objeto grafico  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:lServer := oSetup:GetProperty( PD_DESTINATION ) == AMB_SERVER                      
oPrint:SetResolution( 75 )
oPrint:SetLandscape()       
oPrint:SetPaperSize( DMPAPER_A4 )
oPrint:SetMargin( 60, 60, 60, 60 ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define saida de impressão³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oSetup:GetProperty( PD_PRINTTYPE ) == Imp_Spool  

	oPrint:nDevice := Imp_Spool
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Salva impressora selecionada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	WriteProfString( GetPrinterSession(), "DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T. )  
	oPrint:cPrinter := oSetup:aOptions[PD_VALUETYPE]
	
ElseIf oSetup:GetProperty( PD_PRINTTYPE ) == IMP_PDF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define para salvar o PDF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:nDevice := IMP_PDF	
	oPrint:cPathPDF := oSetup:aOptions[PD_VALUETYPE]
	
EndIf          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso seja solicitada apenas a impressao do Termo de Abertura / Encerramento  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nImpTerm == 2    

	xFunTerIni( "S" )
	xFunTerEnc( "S" )
	
Else				 
    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico se o usuario selecionou a impressao de Termos e Livro, neste ³
	//³caso realizo a emissao do termo de abertura                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 3
		xFunTerIni( "S" )
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia a montagem da estrutura do relatorio.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLin := 210
	xFunLayout( 5, @nPag, "P2A", ,.T. ) 
		    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realizo a Leitura do Arquivo de Trabalho consolidado por todas as³
	//³filiais que foram selecionadas                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArq)                                                         
	(cArq)->(DbGoTop())	
	While (cArq)->(!Eof()) 	                 
	    		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Armazeno o Primeiro dia de processamento que irei realizar, como o relatorio    ³
		//³eh de emissao mensal nao poderao existir movimentos de dois dias iguais em meses³
		//³diferentes                                                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDia := (cArq)->TRB_SAIDA	    
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processo o Primeiro Dia³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    While (cArq)->(!Eof()) .And. cDia == (cArq)->TRB_SAIDA     
	    		    	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifico a chave com as informacoes que nao podem ser duplicadas para ³
			//³a mesma NF, garantindo a impressao dos dados da NF apenas 1 vez       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If cChaveImp <> (cArq)->( cDia + TRB_FILIAL + TRB_ESPECI + TRB_SERIE + TRB_NUMERO + TRB_UF + TRB_CONTA + TRB_FISCAL )
												
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifico se oque mudou foi o CFOP, caso seja, apenas imprimo o novo CFOP e         ³
				//³seus respectivos valores para a nova NF, caso contrario eu realizo a impressao das ³
				//³informacoes da nova NF                                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cChaveImp <> (cArq)->( cDia + TRB_FILIAL + TRB_ESPECI + TRB_SERIE + TRB_NUMERO + TRB_UF + TRB_CONTA ) 
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se neste momento de impressao a ultima nota fiscal tem uma observacao        ³
					//³maior do que a linha que estou processando assumo a ultima linha de impressao³
					//³da observacao  + 10 para que as informacoes nao sejam impressas sobrepostas. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		 				 						
					If nLinObs >= nLin  
					
						nLin 	:= ( nLinObs + 10 )
						nLinObs := 0   
						
					EndIf					
									
					oPrint:SayAlign( nLin, 24,   XFunMNot( (cArq)->TRB_ESPECI ),oArial06,100,100,,0)
					oPrint:SayAlign( nLin, 54,  ( Alltrim( (cArq)->TRB_SERIE ) + " / " + Alltrim( (cArq)->TRB_SUBSER ) ),oArial06,100,100,,0)
					oPrint:SayAlign( nLin, 110,  (cArq)->TRB_NUMERO,oArial06,100,100,,0)
					oPrint:SayAlign( nLin, 157, (cArq)->TRB_SAIDA,oArial06,100,100,,0)
					oPrint:SayAlign( nLin, 180, (cArq)->TRB_UF,oArial06,100,100,,0)		
					oPrint:SayAlign( nLin, 266, (cArq)->TRB_CONTA,oArial06,100,100,,0) 
					oPrint:SayAlign( nLin, 751, Alltrim((cArq)->TRB_OBS),oArial06,60,100,,0 )	 
					
					If Alltrim((cArq)->TRB_OBS) <> STR0008 .And. Alltrim((cArq)->TRB_OBS) <> STR0010 //"NOTA CANCELADA" # "NOTA DE ENTRADA"
						If Alltrim((cArq)->TRB_OBS) == STR0009 //"NOTA SERVICO" 
							If !( (cArq)->TRB_TIPOIP $ "01/16" ) 
								oPrint:SayAlign( nLin, 306, (cArq)->TRB_FISCAL,oArial06,100,100,,0)
								oPrint:SayAlign( nLin, 159,  Transform((cArq)->TRB_VCONT, cPicture),oArial06,100,100,,1)										             				                                                   
						    EndIf
						Else
							oPrint:SayAlign( nLin, 306, (cArq)->TRB_FISCAL,oArial06,100,100,,0)
							oPrint:SayAlign( nLin, 159,  Transform((cArq)->TRB_VCONT, cPicture),oArial06,100,100,,1)										             				                                                   							
						EndIf
					EndIf
					
				Else     
								    					
					oPrint:SayAlign( nLin,306, (cArq)->TRB_FISCAL,oArial06,100,100,,0)		             
					
				EndIf	 
													
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calculo de acordo com o Tamanho da Observacao quantas linhas         ³
				//³serao ultilizadas para impressao, assim garanto que na continuacao   ³
				//³do relatorio os valores nao serao sobrepostos. Sao impressas em media³
				//³22 caracteres por linha                                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nLinObs := nLin + Int( ( ( Len( Alltrim( (cArq)->TRB_OBS ) ) / 11 ) * 10 ) )														
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualizo as chaves para a proxima Nota Fiscal / CFOP³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChaveImp := (cArq)->( cDia + TRB_FILIAL + TRB_ESPECI + TRB_SERIE + TRB_NUMERO + TRB_UF + TRB_CONTA + TRB_FISCAL )
				cCFOPAnt  := (cArq)->TRB_FISCAL	   
																				
		    EndIf       		    
		    
		    If Alltrim((cArq)->TRB_OBS) <> STR0008 .And. Alltrim((cArq)->TRB_OBS) <> STR0010 //"NOTA CANCELADA"	# NOTA DE ENTRADA
		    
		    	If Alltrim((cArq)->TRB_OBS) <> STR0009 //"NOTA SERVICO"  
		    	
					oPrint:SayAlign( nLin, 343, Transform( (cArq)->TRB_BASE  , cPicture), oArial06, 100, 100, , 1 )
					oPrint:SayAlign( nLin, 380, Transform( (cArq)->TRB_ALIQ  , cPicture), oArial06, 100, 100, , 1 )
					oPrint:SayAlign( nLin, 480, Transform( (cArq)->TRB_IMPDEB, cPicture), oArial06, 100, 100, , 1 )
					oPrint:SayAlign( nLin, 563, Transform( (cArq)->TRB_ISENTR, cPicture), oArial06, 100, 100, , 1 )
					oPrint:SayAlign( nLin, 643, Transform( (cArq)->TRB_OUTRAS, cPicture), oArial06, 100, 100, , 1 )
						
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Realiza a Totalizacao dos valores para posterior impressao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					A108Total( cArq, @aTransp , "T" )
					A108Total( cArq, @aTotCfo , "C" )
		
					If lTotDia
						A108Total( cArq, @aTotDia , "D" )								     
					EndIf
					
					If lTotMes
						A108Total( cArq, @aTotPer , "P" )								     
					EndIf   
					
					IF ALLTRIM( (cArq)->TRB_FISCAL) $ "618/619/545/645/553/653/751/563/663 /6107/6108/5258/6258/5307/6307/5357/6357" .OR. "ISENT" $Upper((cArq)->TRB_IE)  //.or. (empty((cArq)->TRB_IE) .and. cTipo != "L")	
						cContrib :='NC'		 	
					ELSE
						cContrib :='CO'
					ENDIF		 	
					
					If lLisEstOri .and. (cArq)->TRB_TIPOIP  <> '04' .AND. cContrib =='CO'					
						A108Total( cArq, @aUF     , "U" )	 							     
					EndIf    		    	
				
					If lLisEstOri .and. (cArq)->TRB_TIPOIP  <> '04' .AND. cContrib =='NC'					
						A108Total( cArq, @aUFNC     , "UNC" )	 							     
					EndIf    		    	
					
		   		ElseIf ! ( (cArq)->TRB_TIPOIP $ "01/16" )	 
		   						    	                                                                        
					oPrint:SayAlign( nLin, 343, Transform( (cArq)->TRB_BASE  , cPicture), oArial06, 100, 100, , 1 )
					oPrint:SayAlign( nLin, 380, Transform( (cArq)->TRB_ALIQ  , cPicture), oArial06, 100, 100, , 1 )
					oPrint:SayAlign( nLin, 480, Transform( (cArq)->TRB_IMPDEB, cPicture), oArial06, 100, 100, , 1 )
					oPrint:SayAlign( nLin, 563, Transform( (cArq)->TRB_ISENTR, cPicture), oArial06, 100, 100, , 1 )
					oPrint:SayAlign( nLin, 643, Transform( (cArq)->TRB_OUTRAS, cPicture), oArial06, 100, 100, , 1 )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Realiza a Totalizacao dos valores para posterior impressao³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					A108Total( cArq, @aTransp , "T" )
					A108Total( cArq, @aTotCfo , "C" )
		
					If lTotDia
						A108Total( cArq, @aTotDia , "D" )								     
					EndIf
					
					If lTotMes
						A108Total( cArq, @aTotPer , "P" )								     
					EndIf
				  
					IF ALLTRIM( (cArq)->TRB_FISCAL) $ "618/619/545/645/553/653/751/563/663 /6107/6108/5258/6258/5307/6307/5357/6357" .OR. "ISENT" $Upper((cArq)->TRB_IE)  //.or. (empty((cArq)->TRB_IE) .and. cTipo != "L")	
						cContrib :='NC'		 	
					ELSE
						cContrib :='CO'
					ENDIF
					
					If lLisEstOri .and. (cArq)->TRB_TIPOIP  <> '04' .AND. cContrib =='CO'
						A108Total( cArq, @aUF     , "U" )	 							     
					EndIf      
					
					If lLisEstOri .and. (cArq)->TRB_TIPOIP  <> '04'.AND. cContrib =='NC'
						A108Total( cArq, @aUFNC     , "UNC" )	 							     
					EndIf    		    	
										
															
				EndIf	             					
			EndIf			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Avanco para o Proximo registro a ser Impresso³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLin += 10
			(cArq)->(DbSkip()) 
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifico se existe processamento ainda, caso contrario nao eh necessario ³
			//³realizar a validacao pelo tamanho da pagina                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cArq)->(!Eof()) 
								                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se neste momento de impressao a ultima nota fiscal tem uma observacao        ³
				//³maior do que a linha que estou processando assumo a ultima linha de impressao³
				//³da observacao  + 10 para que as informacoes nao sejam impressas sobrepostas. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				If nLinObs >= nLin
					nLin 	:= ( nLinObs + 10 )
					nLinObs := 0
				EndIf	
													
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se atingiu o tamanho maximo da pagina, neste caso realizo a ³
				//³emissao dos valores a transportar e crio nova pagina                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nLin > 470    
																												
					xFunTransp( aTransp, "P2A", @nPag )
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Quebra por Feixe³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nPagina == nQtFeixe .And. nImpTerm == 3					
						xFunTerEnc( "S" )	
						xFunTerIni( "S" )                                                  				
						nPagina := 0						  
						
						If lReiniPg
							xFunLayout( 1, @nPag, "P2A", .T., .T., @nLin )				
						Else
							xFunLayout( 1, @nPag, "P2A", .T., .F., @nLin )				
						EndIf
					Else
						xFunLayout( 1, @nPag, "P2A", .T., .F., @nLin )				
					EndIf
					
					nLinObs := 0 					  				        								    				
					nPagina += 1				
				EndIf			
			EndIf												 					              			    		
		EndDo	 
		                                                   						
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Impressao do Total do dia quando solicitado nos parametros ³
		//³iniciais do relatorio                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTotDia
											
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se neste momento de impressao a ultima nota fiscal tem uma observacao        ³
			//³maior do que a linha que estou processando assumo a ultima linha de impressao³
			//³da observacao  + 10 para que as informacoes nao sejam impressas sobrepostas. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLinObs >= nLin
				nLin 	:= ( nLinObs + 10 )
				nLinObs := 0
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se atingiu o tamanho maximo da pagina, neste caso realizo a ³
			//³emissao dos valores a transportar e crio nova pagina                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin > 470  													
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando entra nesta situacao eu seto para que o valor a ser transportado seja impresso na³
				//³ultima linha da pagina e o totalizador por dia seja impresso na proxima pagina          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nLin := 540
				xFunTransp( aTransp, "P2A", @nPag )
	                                    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quebra por Feixe³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nPagina == nQtFeixe .And. nImpTerm == 3					
					xFunTerEnc( "S" )	
					xFunTerIni( "S" )                                                  				
					nPagina := 0						  
					
					If lReiniPg
						xFunLayout( 5, @nPag, "P2A", .T., .T., @nLin )				
					Else
						xFunLayout( 5, @nPag, "P2A", .T., .F., @nLin )				
					EndIf
				Else
					xFunLayout( 5, @nPag, "P2A", .T., .F., @nLin )				
				EndIf
				
				nLinObs := 0 					  				        								    				
				nPagina += 1				
			EndIf	                                    
			xFunTotDia( @aTotDia, cDia, "P2A" )									
		EndIf  				  			 			
	EndDo
	(cArq)->(DbCloseArea())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Totaliza por Mes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTotMes   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se atingiu o tamanho maximo da pagina, neste caso realizo a ³
		//³emissao dos valores a transportar e crio nova pagina                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 470  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando entra nesta situacao eu seto para que o valor a ser transportado seja impresso na³
			//³ultima linha da pagina e o totalizador por dia seja impresso na proxima pagina          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLin := 540
			xFunTransp( aTransp, "P2A", @nPag ) 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quebra por Feixe³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nPagina == nQtFeixe .And. nImpTerm == 3					
				xFunTerEnc( "S" )	
				xFunTerIni( "S" )                                                  				
				nPagina := 0						  
				
				If lReiniPg
					xFunLayout( 5, @nPag, "P2A", .T., .T., @nLin )				
				Else
					xFunLayout( 5, @nPag, "P2A", .T., .F., @nLin )				
				EndIf
			Else
				xFunLayout( 5, @nPag, "P2A", .T., .F., @nLin )				
			EndIf
			
			nLinObs := 0 					  				        								    				
			nPagina += 1			
		EndIf			 	
		xFunTotPer( @aTotPer, "P2A" )									
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao do Total por CFOP³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	xFunTCfop( @aTotCfo, , , ,"P2A", @nPag )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pagina totalizadora por UF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lLisEstOri
		xFunTotEst( aUF, "P2A", @nPag, aUFNC)
	EndIf		
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime o Termo de Encerramento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 3
		xFunTerEnc( "S" )	
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza a montagem da estrutura do relatorio.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	xFunLayout( 5, @nPag, "P2A", .F. )
	
EndIf	

oPrint:Preview()

Return ( Nil )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FEstruTrb
Monta Arquivo Temporario       

Realiza a Criacao do Arquivo Temporario para gravacao das informacoes retornadas 
na Query         

@Param 	cArq  - Arquivo de Trabalho para Criacao

@Retorno cArq - Arquivo de Trabalho Criado

@author Rodrigo Aguilar
@since 13/11/2012
@version 1.0
/*/  
//------------------------------------------------------------------------------------
Static Function FEstruTrb( cArq )
                    
Local cNomArq       := " "
Local cIndice	  	:= " "   
Local cInd1         := " " 

Local cAlias	  	:= "TRB"
Local aStru		  	:= {} 

aAdd( aStru,{ cAlias + "_FILIAL", "C",	030, 0 } )
aAdd( aStru,{ cAlias + "_SAIDA",  "C",	002, 0 } )
aAdd( aStru,{ cAlias + "_ESPECI", "C",	TamSx3("C20_CODMOD")[1], 0 } )
aAdd( aStru,{ cAlias + "_SERIE" , "C",	020, 0 } )
aAdd( aStru,{ cAlias + "_SUBSER" , "C",	020, 0 } )
aAdd( aStru,{ cAlias + "_NUMERO", "C",	060, 0 } )
aAdd( aStru,{ cAlias + "_UF"    , "C",	002, 0 } )
aAdd( aStru,{ cAlias + "_VCONT" , "N",	018, 2 } )
aAdd( aStru,{ cAlias + "_CONTA" , "C",	100, 0 } )
aAdd( aStru,{ cAlias + "_FISCAL", "C",	004, 0 } )
aAdd( aStru,{ cAlias + "_BASE"  , "N",	018, 2 } )
aAdd( aStru,{ cAlias + "_ALIQ"  , "N",	008, 4 } )       
aAdd( aStru,{ cAlias + "_IMPDEB", "N",	018, 2 } )
aAdd( aStru,{ cAlias + "_ISENTR", "N",	018, 2 } )
aAdd( aStru,{ cAlias + "_OUTRAS", "N",	018, 2 } )
aAdd( aStru,{ cAlias + "_OBS"   , "C",	220, 0 } )
aAdd( aStru,{ cAlias + "_TIPOIP", "C",	02, 0 } )
aAdd( aStru,{ cAlias + "_IE", "C",18, 0 } )
cArq	:=	'TRB'  
cNomArq	:=	CriaTrab( aStru )  		
dbUseArea( .T., __LocalDriver, cNomArq, cArq ) 
							
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criando Indices Necessarios para a utilizacao da tabela temporaria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cIndice := "TRB_SAIDA+TRB_FILIAL+TRB_NUMERO+TRB_ESPECI+TRB_SERIE+TRB_UF"//+TRB_CONTA+TRB_FISCAL+STR(TRB_ALIQ,8,4)" 
cIndice := "TRB_SAIDA+TRB_FILIAL+TRB_NUMERO+TRB_ESPECI+TRB_SERIE+TRB_UF+TRB_TIPOIP+TRB_FISCAL" //INCLUSO POR RRM - 12/11/14 - ACERTAR A QUEBRA 
cInd1	:=	CriaTrab( aStru )  		
IndRegua( cArq, cInd1, cIndice )             									   

Return ( cArq )		

//-------------------------------------------------------------------
/*/{Protheus.doc} FCarrTrb
Alimenta a tabela temporaria com as informacoes retornadas na query       

@Param 	cAliasQry  - Retorno da Query
		cArq       - Tabela Temporaria Criada

@Retorno ( Nil )

@author Rodrigo Aguilar
@since 13/11/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Static Function FCarrTrb ( cAliasQry, cArq )    

Local cAliq      :=  " "   
Local cObs  	   :=  " " 
Local cDia       :=  " "    
Local cCFO       := " " //INCLUSO POR RRM - 12/11/14
cFilAnt := PadR( Alltrim( cFilAnt ), 30 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atraves do retorno obtido da query realizo a garavacao da Tabela Temporaria, realizando as ³
//³devidas quebras de acordo com a parametrizacao do usuario                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())
While (cAliasQry)->(!Eof())
    		   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cancela execucao do Relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Interrupcao( @lAbortPrint )
		Exit
	Endif				        							
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a busca do campo MEMO atraves do retorno do RECNO ³
	//³da tabela C2C na query                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cObs  := " "
	If (cAliasQry)->C2CREC > 0      
		DbSelectArea("C2C")
			C2C->(MsGoto((cAliasQry)->C2CREC))
			cObs  := C2C->C2C_DESCRI         
		DbSelectArea(cAliasQry)
	EndIf
	cAliq    := STR((cAliasQry)->C35_ALIQ,8,4)
	cDia     := Substr((cAliasQry)->C20_DTES,7,2)  
	cCFO     := IIF ( ALLTRIM((cAliasQry)->C3S_CODIGO) == '04', "ST", (cAliasQry)->C0Y_CODIGO 	 ) //INCLUSO POR RRM 12/11/14 - TTRATAMENTO PARA ST       
  
	IF ((cArq)->(MsSeek( cDia + cFilAnt + (cAliasQry)->C20_NUMDOC + (cAliasQry)->C20_CODMOD + (cAliasQry)->C20_SERIE +(cAliasQry)->C09_UF+ALLTRIM((cAliasQry)->C3S_CODIGO)+ALLTRIM(cCFO) ))) 	
  	
  		RecLock( cArq, .F. )

			If (cAliasQry)->C35_VLOUTR > 0
				(cArq)->TRB_OUTRAS += IIF((cAliasQry)->C02_CODIGO == "05",0,(cAliasQry)->C35_VLOUTR)    //INCLUSO POR RRM - 12/11/14 NOTA CANCELADA NAO APARECE O VALOR
			EndIf

			If ( (cAliasQry)->C35_VLISEN +(cAliasQry)->C35_VLNT ) > 0
				(cArq)->TRB_ISENTR += ( (cAliasQry)->C35_VLISEN + (cAliasQry)->C35_VLNT )
			EndIf
			
			If (cAliasQry)->C35_VALOR > 0
				(cArq)->TRB_IMPDEB	+= (cAliasQry)->C35_VALOR		
			EndIf			
			IF 	(cArq)->TRB_BASE > 0 
	        	(cArq)->TRB_BASE   += (cAliasQry)->C35_BASE
    	    ENDIF
    	(cArq)->(MsUnlock())    	
   
   ELSE   
  	   
  	    RecLock( cArq, .T. )
  	    	(cArq)->TRB_FILIAL  :=  cFilAnt
	  	    (cArq)->TRB_SAIDA   :=  cDia
	  	    (cArq)->TRB_ESPECI  := (cAliasQry)->C20_CODMOD
	  	    (cArq)->TRB_SERIE   := (cAliasQry)->C20_SERIE   	         
	  	    (cArq)->TRB_SUBSER :=  (cAliasQry)->C20_SUBSER   	         
	  	    (cArq)->TRB_NUMERO  := (cAliasQry)->C20_NUMDOC   	         
	  	    (cArq)->TRB_UF      := (cAliasQry)->C09_UF   	        
	  	    (cArq)->TRB_VCONT   := (cAliasQry)->C20_VLDOC   	        
	  	    (cArq)->TRB_CONTA   := (cAliasQry)->C1O_CODIGO  	         
	  	    (cArq)->TRB_FISCAL  := IIF ( (cAliasQry)->C3S_CODIGO== '04', "ST", (cAliasQry)->C0Y_CODIGO 	 )
	  	    (cArq)->TRB_BASE    := (cAliasQry)->C35_BASE
	  	    (cArq)->TRB_ALIQ    := (cAliasQry)->C35_ALIQ
	  	    (cArq)->TRB_TIPOIP  := (cAliasQry)->C3S_CODIGO
           (cArq)->TRB_IE            := (cAliasQry)->C1H_IE                    
           
			If (cAliasQry)->C35_VLOUTR > 0
				(cArq)->TRB_OUTRAS := IIF((cAliasQry)->C02_CODIGO=="05",0,(cAliasQry)->C35_VLOUTR)    //INCLUSO POR RRM - 12/11/14 NOTA CANCELADA NAO APARECE O VALOR
			EndIf

			If ( (cAliasQry)->C35_VLISEN + (cAliasQry)->C35_VLNT ) > 0
				(cArq)->TRB_ISENTR := ( (cAliasQry)->C35_VLISEN + (cAliasQry)->C35_VLNT )
			EndIf
			
			If (cAliasQry)->C35_VALOR > 0
				(cArq)->TRB_IMPDEB	 := (cAliasQry)->C35_VALOR		
			EndIf
				    	  	    
	  	    If (cAliasQry)->C02_CODIGO == "02"
	  	    	(cArq)->TRB_OBS := STR0008 //"NOTA CANCELADA"     
	  	    ELSEIF (cAliasQry)->C02_CODIGO == "05"
	  	    	(cArq)->TRB_OBS :=  "NOTA INUTILIZADA"     
	  	    ElseIf (cAliasQry)->C01_CODIGO $ "07/21/22" 
		  	    (cArq)->TRB_OBS := STR0009 //"NOTA SERVICO"      		  	    
		 	ElseIf (cAliasQry)->C20_INDOPE == "0" 
		 		(cArq)->TRB_OBS := STR0010 //"NOTA DE ENTRADA" 
	  	    Else
	  	    	(cArq)->TRB_OBS := cObs
	  	    EndIf	  	    
	       	
		(cArq)->(MsUnlock())
	
     EndIf
		     
	(cAliasQry)->(DbSkip()) 					 			      
 EndDo          
(cAliasQry)->(DbCloseArea())	
		
Return ( Nil )		

//-------------------------------------------------------------------
/*/{Protheus.doc} A108Total
Realiza a totalizacao dos valores do relatorio

@Param 	cArq  		- Arquivo Temporario
		aArray      - Array com os valores da NF que esta sendo processada
		cTipoTot    - Tipo do Totalizador que esta sendo processado no momento

@Retorno ( Nil )

@author Rodrigo Aguilar
@since 03/12/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Static Function A108Total( cArq, aArray, cTipoTot )

Local nPos          :=  0
Local 	cCfo        := " "
Default cTipoTot := " "                            
   
If cTipoTot == "T"
	
	aArray[1][1] += (cArq)->TRB_BASE
 	aArray[1][2] += (cArq)->TRB_IMPDEB
 	aArray[1][3] += (cArq)->TRB_ISENTR
 	aArray[1][4] += (cArq)->TRB_OUTRAS
 	
ElseIf cTipoTot $ "D/P" 
	
	
	cCfo:= IIF(Alltrim((cArq)->TRB_FISCAL) =='ST','ST','D')
	If Empty(aArray) .Or. ( nPos := aScan( aArray, { |x| ALLTRIM(x[1]) ==cCfo } ) ) <= 0				
		Aadd( aArray, { cCfo ,; 
						 (cArq)->TRB_BASE,;
						 (cArq)->TRB_IMPDEB,;			 	
						 (cArq)->TRB_ISENTR,;
						 (cArq)->TRB_OUTRAS } )								
	Else                                                                    
		aArray[nPos,2] += (cArq)->TRB_BASE
		aArray[nPos,3] += (cArq)->TRB_IMPDEB			 	
		aArray[nPos,4] += (cArq)->TRB_ISENTR
		aArray[nPos,5] += (cArq)->TRB_OUTRAS			
	EndIf 
	
ElseIf cTipoTot == "C"

	If ((nPos := aScan( aArray, {|aX| alltrim(aX[1]) == Alltrim((cArq)->TRB_FISCAL) } ) ) <= 0 )																	
		Aadd( aArray, { Alltrim((cArq)->TRB_FISCAL),;
		 						   (cArq)->TRB_BASE,;
		 						   (cArq)->TRB_IMPDEB,;
		 						   (cArq)->TRB_ISENTR,;
		 						   (cArq)->TRB_OUTRAS } )
	Else       
		aArray[nPos][2] += (cArq)->TRB_BASE
		aArray[nPos][3] += (cArq)->TRB_IMPDEB
		aArray[nPos][4] += (cArq)->TRB_ISENTR													
		aArray[nPos][5] += (cArq)->TRB_OUTRAS													
	EndIf     

ElseIf cTipoTot == "U"

	If ((nPos := aScan( aArray, {|aX| aX[1] == Alltrim((cArq)->TRB_UF) } ) ) <= 0 )																	
		Aadd( aArray, { Alltrim(  (cArq)->TRB_UF ),;
		 						   (cArq)->TRB_BASE,;
		 						   (cArq)->TRB_IMPDEB,;
		 						   (cArq)->TRB_ISENTR,;
		 						   (cArq)->TRB_OUTRAS } )
	Else       
		aArray[nPos][2] += (cArq)->TRB_BASE
		aArray[nPos][3] += (cArq)->TRB_IMPDEB
		aArray[nPos][4] += (cArq)->TRB_ISENTR													
		aArray[nPos][5] += (cArq)->TRB_OUTRAS													
	EndIf     

ElseIf cTipoTot == "UNC"

	If ((nPos := aScan( aArray, {|aX| aX[1] == Alltrim((cArq)->TRB_UF) } ) ) <= 0 )																	
		Aadd( aArray, { Alltrim(  (cArq)->TRB_UF ),;
		 						   (cArq)->TRB_BASE,;
		 						   (cArq)->TRB_IMPDEB,;
		 						   (cArq)->TRB_ISENTR,;
		 						   (cArq)->TRB_OUTRAS } )
	Else       
		aArray[nPos][2] += (cArq)->TRB_BASE
		aArray[nPos][3] += (cArq)->TRB_IMPDEB
		aArray[nPos][4] += (cArq)->TRB_ISENTR													
		aArray[nPos][5] += (cArq)->TRB_OUTRAS													
	EndIf     
			
EndIf

Return ( Nil )