#Include "Protheus.Ch"
#Include "RwMake.Ch"
#Include "TbiConn.Ch"
#Include "Colors.Ch"
#Include "RptDef.Ch"  
#Include "FwPrintSetup.Ch"      
#Include "Tafr105.ch"

#Define Imp_Spool 	2
#Define cPicture 	"@E 999,999,999,999,999.99"
#Define cCodTICM 	"02/03/04/09/17"
#Define cCodTIPI 	"05"
#Define oArial06	TFont():New("Arial",05,05,,.F.,,,,.T.,.F.)
#Define oArial09N	TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TAFR105
Livro Registro de Entrada - RE - Modelo P1         

Esta rotina tem como objetivo realizar a impressao do Modelo P1, algumas Funcoes genericas 
utilizadas estao no fonte TAFRFUN

@Retorno ( Nil )

@author Rodrigo Aguilar
@since 26/10/2012
@version 1.0
/*/  
//--------------------------------------------------------------------------------------------------
Function TAFR105()

Local cAliasQry 	:=  GetNextAlias() 

Local cFil          := "" 
Local cArq		  	:= " "  
             
Local nPrintType 	:= 0
Local nLocal     	:= 0 
Local nFil          := 0 

Local aDevice    	:= {}    
Local aLisFil	    := {}                                                   

Local cSession   	:= GetPrinterSession()
Local cDevice    	:= GetProfString( cSession, "PRINTTYPE", "SPOOL", .T. )
Local nFlags     	:= PD_ISTOTVSPRINTER + PD_DISABLEORIENTATION + PD_DISABLEPREVIEW + PD_DISABLEPAPERSIZE

Local oSetup     	:= Nil                  

Private nLin        := 210

Private cPerg    	:= "TAFR105"  
Private cTitulo  	:= STR0001 //"LIVRO_ENTRADA_P1" 		
Private oPrint	 	:= FWMSPrinter():New( cTitulo, IMP_PDF , .F., , .T., , oSetup )

Private lAbortPrint	:=.F.	

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁRealizando as configuracoes necessarias para a impressao do Ё
//Ёrelatorio utilizando FWPrintSetup().                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Aadd( aDevice, "DISCO" ) 
Aadd( aDevice, "SPOOL" ) 
Aadd( aDevice, "EMAIL" ) 
Aadd( aDevice, "EXCEL" ) 
Aadd( aDevice, "HTML"  ) 
Aadd( aDevice, "PDF"   ) 

nPrintType := aScan( aDevice,{ |x| x == cDevice } )  

nLocal     := If( GetProfString( cSession, "LOCAL", "SERVER", .T. ) == "SERVER", 1, 2 )                                                                                                                                                                                                                         
oSetup 	   := FWPrintSetup():New( nFlags, STR0002 )//" Livro de Entrada P1 "  	

oSetup:SetUserParms( {|| Pergunte( cPerg, .T. ) } )  

oSetup:SetPropert( PD_PRINTTYPE   , nPrintType )
oSetup:SetPropert( PD_ORIENTATION , 2 )
oSetup:SetPropert( PD_DESTINATION , nLocal )
oSetup:SetPropert( PD_MARGIN      , {60,60,60,60} )
oSetup:SetPropert( PD_PAPERSIZE   , 2 ) 

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁConfirmando a tela de Configuracao eu inicio a Impressao do RelatorioЁ
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If oSetup:Activate() == PD_OK                		 			
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁCaso o Usuario nao tenha acionado o botao de parametros realizo a inicializacaoЁ
	//Ёdas variavies MV_ neste momento                                                Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Pergunte( cPerg, .F. )
		    	  	   	
	//здддддддддддддддддддддддддддд©
	//ЁCriacao da tabela temporariaЁ
	//юдддддддддддддддддддддддддддды	    
	cArq := FEstruTrb( cArq )      
			   			   		
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁVerifica o parametro para saber se vai realizar a query para todas     Ё
	//Ёas filiais selecionadas ou se irao ser exibidas apenas as notas fiscaisЁ
	//Ёda Filial corrente.                                                    Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If MV_PAR13 == 1
		
		aLisFil  :=	xFunTelaFil(.T.)
		
		If Empty(aLisFil)
			MsgAlert( OemToAnsi( "Nenhuma filial foi selecionada para o processamento. SerА considerada a filial corrente." ) )	//"Nenhuma filial foi selecionada para o processamento. SerА considerada a filial corrente."
		EndIf				
		
	EndIf
	    
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁGuardo a Filial Corrente para seguir na impressao apos executar asЁ
	//Ёquerys                                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cFil := FWGETCODFILIAL
   	If Len( aLisFil ) > 0 
	    For nFil := 1 To Len( aLisFil )
	      	If ( aLisFil[nFil,1] ) 
	     		
	     		SM0->(MsSeek (cEmpAnt+aLisFil[nFil,2], .T.))
	       	    cFilAnt := FWGETCODFILIAL
				xFunQryPrn( @cAliasQry, "E", "P1" )
		    	
		    	//зддддддддддддддддддддддддд©
				//ЁCarrego tabela TemporariaЁ
				//юддддддддддддддддддддддддды
				FCarrTrb( cAliasQry, @cArq )	
				
	  		EndIf
	    Next nFil 
	Else
		xFunQryPrn( @cAliasQry, "E", "P1" )
    	//зддддддддддддддддддддддддд©
		//ЁCarrego tabela TemporariaЁ
		//юддддддддддддддддддддддддды
		FCarrTrb( cAliasQry, @cArq )		    
	EndIf    
		
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁRetorno a filial original para impressao do relatorioЁ
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддды
   	SM0->(MsSeek (cEmpAnt+cFil, .T.))
	cFilAnt := FWGETCODFILIAL	
		
	MsgRun( STR0003, "", {|| CursorWait(), R105Imp( cArq, oSetup ) ,CursorArrow() } ) //" Gerando Livro de Entrada P1 "
Else
	MsgInfo( STR0004 )	//"RelatСrio cancelado pelo usuАrio."  
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
EndIf
			     	 			   				
Return ( Nil )                                                         

//-------------------------------------------------------------------
/*/{Protheus.doc} R105Imp
Realiza o processamento das Informacoes retornadas da Query para 
posterior Impressao

@Param  cAliasQry - Query Com as Informacoes a Serem Tratadas
		oSetup    - Configuracoes definidas ao Relatorio
		
@Retorno ( Nil )

@author Rodrigo Aguilar
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function R105Imp( cArq , oSetup )

Local aTransp	  	:= { {0,0,0,0}, {0,0,0,0}, {0,0,0,0} , {0,0,0,0 }}
Local aTotDia	  	:= { {0,0,0,0,.F.}, {0,0,0,0,.F.}, {0,0,0,0,.F.},{0,0,0,0,.F. } }	
Local aTotPer	  	:= { {0,0,0,0,.F.}, {0,0,0,0,.F.}, {0,0,0,0,.F.},{0,0,0,0,.F.} }	 

Local aUF	      	:= {} 
Local aValCFOP	  	:= {} 	

Local cDia		  	:= " "
Local cChaveImp     := " "    
Local cCFOPAnt      := " "  

Local nLinObs       := 0

Local lEnd       	:= .F.  

Private nPag        := 1
Private nPagina     := 1

Private nImpTerm 	:= MV_PAR03  
Private nPagIni		:= MV_PAR05 
Private nQtFeixe	:= MV_PAR06
Private lReiniPg	:= ( MV_PAR07 == 1 )
Private lTotDia		:= ( MV_PAR08 == 1 )
Private lTotMes   	:= ( MV_PAR09 == 1 )
Private lLisEstOri 	:= ( MV_PAR12 == 1 )   

//зддддддддддддддддддддддддддддддддд©
//ЁInicializacao do objeto grafico  Ё
//юддддддддддддддддддддддддддддддддды
oPrint:lServer := oSetup:GetProperty( PD_DESTINATION ) == AMB_SERVER                      
oPrint:SetResolution(75)
oPrint:SetLandscape()       
oPrint:SetPaperSize(DMPAPER_A4)
oPrint:SetMargin(60,60,60,60)

//зддддддддддддддддддддддддд©
//ЁDefine saida de impressЦoЁ
//юддддддддддддддддддддддддды
If oSetup:GetProperty( PD_PRINTTYPE ) == Imp_Spool  

	oPrint:nDevice := Imp_Spool
	
	//здддддддддддддддддддддддддддд©
	//ЁSalva impressora selecionadaЁ
	//юдддддддддддддддддддддддддддды
	WriteProfString( GetPrinterSession(), "DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T. )  
	oPrint:cPrinter := oSetup:aOptions[PD_VALUETYPE]
	
ElseIf oSetup:GetProperty( PD_PRINTTYPE ) == IMP_PDF
	
	//здддддддддддддддддддддддд©
	//ЁDefine para salvar o PDFЁ
	//юдддддддддддддддддддддддды
	oPrint:nDevice := IMP_PDF	
	oPrint:cPathPDF := oSetup:aOptions[PD_VALUETYPE]
	
EndIf          

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCaso seja solicitada apenas a impressao do Termo de Abertura / Encerramento  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nImpTerm == 2
	xFunTerIni( "E" )
	xFunTerEnc( "E" )
	oPrint:Preview()
Else
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁCaso nao exista Movimento realizo a impressao da Informacao conforme Ё
	//Ёtrecho abaixo                                                        Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	DbSelectArea( cArq )
	If (cArq)->( Eof() )
							
		//здддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁApenas Imprime o Termo de Abertura quando solicitadoЁ
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nImpTerm == 3
			xFunTerIni( "E" )
		EndIf
						
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁInicia a montagem da estrutura do relatorio.          Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды
		xFunLayout( 4, @nPag, "P1", , , @nLin )
			
			oPrint:Box( 200, 020, 570, 830, "-2" ) 		
			oPrint:Say( 300, 237, STR0005, oArial09N )	//"******************************************* NцO HOUVE MOVIMENTO *******************************************"
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁFinaliza a montagem da estrutura do relatorio.        Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды		
		xFunLayout( 5, @nPag, "P1", .F., , @nLin )
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁApenas Imprime o Termo de encerramento quando solicitadoЁ
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддды		
		If nImpTerm == 3		
			xFunTerEnc( "E" )
		EndIf
		
		oPrint:Preview()
				
		//зддддддддддддддддддддддддддддддддддддддддд©
		//ЁIndica que pode finalizar o ProcessamentoЁ
		//юддддддддддддддддддддддддддддддддддддддддды
		lEnd := .T.
				
		//здддддддддддддддддддддддддд©
		//ЁFinaliza a Query ExecutadaЁ
		//юдддддддддддддддддддддддддды
		(cArq)->( DbCloseArea() )	
	EndIf
	
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁCaso encontre Informacao realizo a Impressao do RelatorioЁ
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If !lEnd                           
				
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁIndica se deve imprimir o termo de abertura do relatorio.Ё
		//ЁQuebrando pelo numero de paginas por Feixe.              Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nImpTerm == 3   	
			xFunTerIni( "E" )
		EndIf		
		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁInicia a montagem da estrutura do relatorio.          Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддды		
		xFunLayout( 1, @nPag, "P1", .T., .T., @nLin )								
										    		                                			
		//зддддддддддддддддддддддддддддддд©
		//ЁInicia a impressЦo do relatorioЁ
		//юддддддддддддддддддддддддддддддды		  
		DbSelectArea(cArq)                                                         '
		(cArq)->(DbGoTop())

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁRealizo a Quebra do Relatorio por Dia ( A emissao do Livro eh Mensal ) Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cDia := SubStr( DToc( STod( (cArq)->TRB_ENTRAD ) ), 1, 2 ) 				

		While !(cArq)->( Eof() )  
		   										
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁRealiza a Impressao do Total do dia quando solicitado nos parametros Ё
			//Ёiniciais do relatorio                                                Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If lTotDia
				If cDia <> SubStr( DToc( STod( (cArq)->TRB_ENTRAD ) ), 1, 2 )								
										
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁSe neste momento de impressao a ultima nota fiscal tem uma observacao        Ё
					//Ёmaior do que a linha que estou processando assumo a ultima linha de impressaoЁ
					//Ёda observacao  + 10 para que as informacoes nao sejam impressas sobrepostas. Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If nLinObs > nLin
						nLin 	:= ( nLinObs + 10 )
						nLinObs := 0
					EndIf
					
					//здддддддддддддддд╦
					//ЁQuebra a pagina.Ё
					//юдддддддддддддддды
					If nLin > 470  													
												
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁQuando entra nesta situacao eu seto para que o valor a ser transportado seja impresso naЁ
						//Ёultima linha da pagina                                                                  Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						nLin := 560
						xFunTransp( aTransp, "P1", @nPag )
			
						//здддддддддддддддд©
						//ЁQuebra por FeixeЁ
						//юдддддддддддддддды
						If nPagina == nQtFeixe .And. nImpTerm == 3					
							xFunTerEnc( "E" )	
							xFunTerIni( "E" )                                                  				
							nPagina := 0						  
							
							If lReiniPg
								xFunLayout( 1, @nPag, "P1", .T., .T., @nLin )				
							Else
								xFunLayout( 1, @nPag, "P1", .T., .F., @nLin )				
							EndIf
						Else
							xFunLayout( 1, @nPag, "P1", .T., .F., @nLin )				
						EndIf
						 					  				        								    				
						nPagina += 1
						nLin := 210				
					EndIf	                                    

					nLin += 5
					xFunTotDia( @aTotDia, cDia, "P1" )						
					nLin += 5
				EndIf
			EndIf   
			
			//здддддддддддддддд╦
			//ЁQuebra a pagina.Ё
			//юдддддддддддддддды
			If nLin > 470  
				nLin += 15					
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁSe neste momento de impressao a ultima nota fiscal tem uma observacao        Ё
				//Ёmaior do que a linha que estou processando assumo a ultima linha de impressaoЁ
				//Ёda observacao  + 10 para que as informacoes nao sejam impressas sobrepostas. Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды	
				If nLinObs > nLin
					nLin 	:= ( nLinObs + 10 )
					nLinObs := 0
				EndIf									
				
				xFunTransp( aTransp, "P1", @nPag )
	
				//здддддддддддддддд©
				//ЁQuebra por FeixeЁ
				//юдддддддддддддддды
				If nPagina == nQtFeixe .And. nImpTerm == 3					
					xFunTerEnc( "E" )	
					xFunTerIni( "E" )                                                  				
					nPagina := 0						  
					
					If lReiniPg
						xFunLayout( 1, @nPag, "P1", .T., .T., @nLin )				
					Else
						xFunLayout( 1, @nPag, "P1", .T., .F., @nLin )				
					EndIf
				Else
					xFunLayout( 1, @nPag, "P1", .T., .F., @nLin )				
				EndIf
				 					  				        								    				
				nPagina += 1	
				nLin := 210	
				nLinObs := 0		
			EndIf	  
						
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁRealizo a Quebra do Relatorio por Dia ( A emissao do Livro eh Mensal ) Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			cDia := SubStr( DToc( STod( (cArq)->TRB_ENTRAD ) ), 1, 2 ) 				
																
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁApenas exibo as informacoes da NF uma vez, para os casos onde haja a Ё
			//Ёnecessidade de impressao de mais de uma linha para a mesma NF devido Ё
			//Ёas quebras nao eh impressa as informacoes abaixo novamente.          Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		  	If cChaveImp <> (cArq)->TRB_ENTRAD  + (cArq)->TRB_ESPECI + (cArq)->TRB_SERIE + (cArq)->TRB_NUMERO +  (cArq)->TRB_DTDOC  +;
		   				 	(cArq)->TRB_CODIGO  + (cArq)->TRB_UF + Str ( (cArq)->TRB_VCONT )
		 		
		 		
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁSe neste momento de impressao a ultima nota fiscal tem uma observacao        Ё
				//Ёmaior do que a linha que estou processando assumo a ultima linha de impressaoЁ
				//Ёda observacao  + 10 para que as informacoes nao sejam impressas sobrepostas. Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		 				 	
				If nLinObs > nLin
					nLin 	:= ( nLinObs + 10 )
					nLinObs := 0
				EndIf
				
				oPrint:SayAlign( nLin,025,DToc(STod((cArq)->TRB_ENTRAD)),oArial06,100,100,,0)
				oPrint:SayAlign( nLin,064,(cArq)->TRB_ESPECI,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,099,(cArq)->TRB_SERIE,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,144,(cArq)->TRB_NUMERO,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,186,DTOC(STOD((cArq)->TRB_DTDOC)),oArial06,100,100,,0)
				oPrint:SayAlign( nLin,239,(cArq)->TRB_CODIGO,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,310,(cArq)->TRB_UF,oArial06,100,100,,0)
                
				If Alltrim((cArq)->TRB_OBS) <> "NOTA CANCELADA" .And. Alltrim((cArq)->TRB_OBS) <> "NOTA INUTILIZADA"          				                                                 							 						   				 	
					oPrint:SayAlign( nLin,280, Iif( (cArq)->TRB_VCONT <= 0 , "", Transform((cArq)->TRB_VCONT, cPicture ) ), oArial06,100,10, ,1)
				EndIf
				
				oPrint:SayAlign( nLin,384,Alltrim((cArq)->TRB_CONTA),oArial06,100,100,,0)
				oPrint:SayAlign( nLin,734,Alltrim((cArq)->TRB_OBS),oArial06,80,100,,0)			
								 				
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁCalculo de acordo com o Tamanho da Observacao quantas linhas         Ё
				//Ёserao ultilizadas para impressao, assim garanto que na continuacao   Ё
				//Ёdo relatorio os valores nao serao sobrepostos. Sao impressas em mediaЁ
				//Ё22 caracteres por linha                                              Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				nLinObs := nLin + Int(((Len(Alltrim((cArq)->TRB_OBS)) / 22) * 10 ))														
				cCFOPAnt := " "                                                      								 				 								
		 	EndIf

		 	If Alltrim((cArq)->TRB_OBS)  <> "NOTA CANCELADA" .And. Alltrim((cArq)->TRB_OBS) <> "NOTA INUTILIZADA"         				                                                 							 						   				 	
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁRealiza a impressao do CFOP apenas quando mudar, caso contrarioЁ
				//Ёeh impresso " "                                                Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			 	If cCFOPAnt <> (cArq)->TRB_FISCAL                                                  			 	
				 	oPrint:SayAlign( nLin,429,(cArq)->TRB_FISCAL,oArial06,100,100,,0)
			 	EndIf
			 				 	
				oPrint:SayAlign( nLin,460,(cArq)->TRB_CODICM,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,420,Iif((cArq)->TRB_BASEIC <= 0 , "", Transform((cArq)->TRB_BASEIC, cPicture )),oArial06,100,100,,1)
	                                
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁApenas Imprimo a Aliquota e o Valor do Imposto para Notas FiscaisЁ
				//Ёcom codigo 1 (Operacao com Credito do Imposto)                   Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If (cArq)->TRB_CODICM == "1 "
					oPrint:SayAlign( nLin,445,Iif((cArq)->TRB_ALIQIC <= 0 , "", Transform((cArq)->TRB_ALIQIC, cPicture )),oArial06,100,100,,1)
					oPrint:SayAlign( nLin,492,Iif((cArq)->TRB_IMPICM <= 0 , "", Transform((cArq)->TRB_IMPICM, cPicture )),oArial06,100,100,,1)
				EndIf
				If (cArq)->TRB_CODICM =="ST"
					oPrint:SayAlign( nLin,492,Iif((cArq)->TRB_IMPICM <= 0 , "", Transform((cArq)->TRB_IMPICM, cPicture )),oArial06,100,100,,1)
				EndIf
				
				oPrint:SayAlign( nLin,601,(cArq)->TRB_CODIPI,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,562,Iif((cArq)->TRB_BASEIP <= 0 , "", Transform((cArq)->TRB_BASEIP, cPicture )),oArial06,100,100,,1)
	
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁApenas Imprimo a Aliquota e o Valor do Imposto para Notas FiscaisЁ
				//Ёcom codigo 1 (Operacao com Credito do Imposto)                   Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды				
				If (cArq)->TRB_CODIPI == "1"
					oPrint:SayAlign( nLin,584,Iif((cArq)->TRB_ALIQIP <= 0 , "", Transform((cArq)->TRB_ALIQIP,cPicture )),oArial06,100,100,,1)
					oPrint:SayAlign( nLin,631,Iif((cArq)->TRB_IMPIPI <= 0 , "", Transform((cArq)->TRB_IMPIPI,cPicture )),oArial06,100,100,,1)				
				EndIf
										
				//здддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁRealiza o armazenamento dos valores de totalizacaoЁ
				//юдддддддддддддддддддддддддддддддддддддддддддддддддды
				FTotaliza( cArq, @aTotDia, @aTotPer, @aTransp, @aUf, @aValCFOP, .F. )										 				 														 																																										
									          										 				    														                                             				 								
				//здддддддддддддддд©
				//ЁGuardo novo CFOPЁ
				//юдддддддддддддддды
				cCFOPAnt := (cArq)->TRB_FISCAL
			Else
				FTotaliza( cArq, @aTotDia, @aTotPer, @aTransp, @aUf, @aValCFOP, .T. )										 				 														 																																										
			EndIf				

			//здддддддддддддддддддддддддд©
			//ЁAtualizo a Chave de QuebraЁ
			//юдддддддддддддддддддддддддды
			cChaveImp := (cArq)->TRB_ENTRAD  + (cArq)->TRB_ESPECI + (cArq)->TRB_SERIE + (cArq)->TRB_NUMERO + (cArq)->TRB_DTDOC  +;
		 				 (cArq)->TRB_CODIGO + (cArq)->TRB_UF + Str ( (cArq)->TRB_VCONT )
							 				 				
			//здддддддддддддддддддддддддддддддддддддддд©
			//ЁAvanco para a Proxima Linha de ImpressaoЁ
			//юдддддддддддддддддддддддддддддддддддддддды
			 nLin += 10				   					    				
		   	(cArq)->(DbSkip())   				
		EndDo		
	      
		//здддддддддддддддддддддддддддд©
		//ЁImprime total do ultimo dia.Ё
		//юдддддддддддддддддддддддддддды 	
		If lTotDia    
			nLin += 5 
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁSe neste momento de impressao a ultima nota fiscal tem uma observacao        Ё
			//Ёmaior do que a linha que estou processando assumo a ultima linha de impressaoЁ
			//Ёda observacao  + 10 para que as informacoes nao sejam impressas sobrepostas. Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды						
			If nLinObs > nLin
				nLin 	:= ( nLinObs + 10 )
				nLinObs := 0
			EndIf			
			xFunTotDia( @aTotDia, cDia, "P1" )
			nLin += 5
		EndIf
		
		//здддддддддддддддд©
		//ЁTotaliza por MesЁ
		//юдддддддддддддддды
		If lTotMes    
			nLin += 10 
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁSe neste momento de impressao a ultima nota fiscal tem uma observacao        Ё
			//Ёmaior do que a linha que estou processando assumo a ultima linha de impressaoЁ
			//Ёda observacao  + 10 para que as informacoes nao sejam impressas sobrepostas. Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды			
			If nLinObs > nLin
				nLin 	:= ( nLinObs + 10 )
				nLinObs := 0
			EndIf			
			xFunTotPer( @aTotPer, "P1" )
			nLin += 5
		EndIf  
				 
		//зддддддддддддддддддддддддддддддддддддд©
		//ЁRealiza a Impressao do Total por CFOPЁ
		//юддддддддддддддддддддддддддддддддддддды
		xFunTCfop( @aValCFOP, , , ,"P1", @nPag )
				
		//здддддддддддддддддддддддддд©
		//ЁPagina totalizadora por UFЁ
		//юдддддддддддддддддддддддддды
		If lLisEstOri
			xFunTotEst( aUf, "P1", @nPag )
		EndIf	

		//зддддддддддддддд©
		//ЁFinaliza PaginaЁ
		//юддддддддддддддды
		xFunLayout( 5, @nPag, "P1", .F., , @nLin)         
				
		//здддддддддддддддддддддддддддддд©
		//ЁImprime termo de encerramento.Ё
		//юдддддддддддддддддддддддддддддды
		If nImpTerm == 3
			xFunTerEnc( "E" )
		EndIF                    
				
		//зддддддддддддддддддддд©
		//ЁVisualiza o RelatorioЁ
		//юддддддддддддддддддддды
		oPrint:Preview()
				 		
		//зддддддддддддддддддддддддддддд©
		//ЁFinaliza o arquivo TemporarioЁ
		//юддддддддддддддддддддддддддддды
		(cArq)->(DbCloseArea())	
	EndIf	
EndIf        

Return ( Nil )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FEstruTrb
Monta Arquivo Temporario       

Realiza a Criacao do Arquivo Temporario para gravacao das informacoes retornadas 
na Query         

@Param 	cArq  - Arquivo de Trabalho para Criacao

@Retorno cArq - Arquivo de Trabalho Criado

@author Rodrigo Aguilar
@since 06/11/2012
@version 1.0
/*/  
//------------------------------------------------------------------------------------
Static Function FEstruTrb( cArq )
                    
Local cNomArq       := " "
Local cIndice	  	:= " "    

Local cAlias	  	:= "TRB"

Local aStru		  	:= {} 

aAdd( aStru,{ cAlias + "_ENTRAD", "C",	008, 0 } )
aAdd( aStru,{ cAlias + "_ESPECI", "C",	003, 0 } )
aAdd( aStru,{ cAlias + "_SERIE" , "C",	020, 0 } )
aAdd( aStru,{ cAlias + "_NUMERO", "C",	060, 0 } )
aAdd( aStru,{ cAlias + "_DTDOC" , "C",	008, 0 } )
aAdd( aStru,{ cAlias + "_CODIGO", "C",	060, 0 } )	
aAdd( aStru,{ cAlias + "_UF"    , "C",	002, 0 } )
aAdd( aStru,{ cAlias + "_VCONT" , "N",	018, 2 } )
aAdd( aStru,{ cAlias + "_CONTA" , "C",	100, 0 } )
aAdd( aStru,{ cAlias + "_FISCAL", "C",	004, 0 } )
aAdd( aStru,{ cAlias + "_ICMIPI", "C",	002, 0 } )            
aAdd( aStru,{ cAlias + "_CODICM", "C",	002, 0 } )
aAdd( aStru,{ cAlias + "_CODIPI", "C",	002, 0 } )
aAdd( aStru,{ cAlias + "_BASEIC", "N",	018, 2 } )
aAdd( aStru,{ cAlias + "_BASEIP", "N",	018, 2 } )
aAdd( aStru,{ cAlias + "_ALIQIC", "N",	008, 4 } )       
aAdd( aStru,{ cAlias + "_ALIQIP", "N",	008, 4 } )       
aAdd( aStru,{ cAlias + "_IMPIPI", "N",	018, 2 } )
aAdd( aStru,{ cAlias + "_IMPICM", "N",	018, 2 } )
aAdd( aStru,{ cAlias + "_OBS"   , "C",	400, 0 } )

cArq	:=	'TRB'  
cNomArq	:=	CriaTrab( aStru )  		
dbUseArea( .T., __LocalDriver, cNomArq, cArq ) 
							
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCriando Indices Necessarios para a utilizacao da tabela temporariaЁ
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cIndice := "TRB_ENTRAD+TRB_ESPECI+TRB_SERIE+TRB_NUMERO+TRB_FISCAL+TRB_CODICM+STR(TRB_ALIQIC,8,4)"
cInd1	:=	CriaTrab( aStru )  		
IndRegua( cArq, cInd1, cIndice )             	

cIndice :=	"TRB_ENTRAD+TRB_ESPECI+TRB_SERIE+TRB_NUMERO+TRB_FISCAL+TRB_CODIPI+STR(TRB_ALIQIP,8,4)"
cInd2  := CriaTrab( aStru )	
IndRegua( cArq, cInd2, cIndice ) 

dbClearIndex()					   

DbSetIndex(cInd1 + OrdBagExt() )			
DbSetIndex(cInd2 + OrdBagExt() )			

Return ( cArq )		

//-------------------------------------------------------------------
/*/{Protheus.doc} FCarrTrb
Alimenta a tabela temporaria com as informacoes retornadas na query       

@Param 	cAliasQry  - Retorno da Query
		cArq       - Tabela Temporaria Criada

@Retorno ( Nil )

@author Rodrigo Aguilar
@since 06/11/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Static Function FCarrTrb ( cAliasQry, cArq )    

Local cChaveArq	:=  " "    
Local cCod		  	:=  " "  
Local cAliq		:=  " "   
Local cObs  		:=  " "  
Local nLaco 		:= 0
Local nTimePLine	:= 0

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAtraves do retorno obtido da query realizo a garavacao da Tabela Temporaria, realizando as Ё
//Ёdevidas quebras de acordo com a parametrizacao do usuario                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea(cAliasQry)
(cAliasQry)->( DbGoTop())	
While (cAliasQry)->(!Eof())
    		   
	//зддддддддддддддддддддддддддддд©
	//ЁCancela execucao do RelatorioЁ
	//юддддддддддддддддддддддддддддды
	If Interrupcao( @lAbortPrint )
		Exit
	Endif		
			        				
	//здддддддддддддддддддддддддддддддддддддддддддддддддд©
	//ЁDefine a Chave que sera utilizada no processamentoЁ
	//юдддддддддддддддддддддддддддддддддддддддддддддддддды
    cChaveArq := ( cAliasQry )->C20_DTES + (cAliasQry)->C01_CODIGO + (cAliasQry)->C20_SERIE + (cAliasQry)->C20_NUMDOC + (cAliasQry)->C0Y_CODIGO 
	
	While (cAliasQry)->(!Eof()) .And.  cChaveArq ==  (cAliasQry)->C20_DTES + (cAliasQry)->C01_CODIGO + (cAliasQry)->C20_SERIE + (cAliasQry)->C20_NUMDOC + (cAliasQry)->C0Y_CODIGO 
		
		//Conhecimento de Frete e ST, juntos, nЦo devem ser considerados.
		If !((cAliasQry)->C3S_CODIGO == "04" .AND. (cAliasQry)->C20_TPDOC == "000005")
		
			//зддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//ЁDefine o Tipo de Operacao que esta sendo processadaЁ
			//юддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If (cAliasQry)->C35_VLOUTR > 0
				cCod := "3 "
			Elseif (cAliasQry)->C35_VLISEN > 0
				cCod := "2 " 
			Elseif (cAliasQry)->C35_BASE > 0 .AND.(cAliasQry)->C3S_CODIGO=='04' //ALTERADO POR RRM - 28/10/14INCLUSAO DE DIFERENCIACAO PARA ST
				cCod := "ST" 
			Else 
				cCod := "1 "			
			EndIf				
			
			
			If ((cAliasQry)->C35_VLOUTR > 0) .And. ((cAliasQry)->C35_VLISEN > 0)
				nTimePLine := 2
			Else
				nTimePLine := 1
			EndIf
			
			For nLaco := 1 to nTimePLine
			
				If ((cAliasQry)->C35_VLOUTR > 0) .And. ((cAliasQry)->C35_VLISEN > 0) 
					If nLaco == 1
						cCod := "3 "		
					Else
						cCod := "2 "
					EndIf				
				EndIf
				
				cAliq := Str((cAliasQry)->C35_ALIQ,8,4)
						
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//ЁRealiza a busca do campo MEMO atraves do retorno do RECNO Ё
				//Ёda tabela C2C na query                                    Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cObs  := " "
				If (cAliasQry)->C2CREC > 0      
					DbSelectArea("C2C")
						C2C->(MsGoto((cAliasQry)->C2CREC))
						cObs  := C2C->C2C_DESCRI         
					DbSelectArea(cAliasQry)
				EndIf
												
				//здддддддддддддддддддддддддддддддддддддддддддд©
				//ЁCaso esteja processando um registro de ICMS Ё
				//юдддддддддддддддддддддддддддддддддддддддддддды
				If (cAliasQry)->C3S_CODIGO $ cCodTICM 
										
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁVou para Inicio do Arquivo Temporario e Seto o Indice 1 para busca do registro,        Ё
					//Ёcaso encontre eu apenas atualizo os valores de Base e Valor do Imposto, caso contrario Ё
					//Ёcrio o registro na tabela temporaria                                                   Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					(cArq)->(DbGoTop())
					(cArq)->(DbSetOrder(1))
					If !((cArq)->(MsSeek((cAliasQry)->C20_DTES + PadR((cAliasQry)->C01_CODIGO,3) + (cAliasQry)->C20_SERIE + (cAliasQry)->C20_NUMDOC + (cAliasQry)->C0Y_CODIGO + cCod + cAliq )))
						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//ЁNeste momento  verifico se ja existe a NF no arquivo temporario, se sim, eu          Ё
						//Ёatualizo os valores de ICMS, caso contrario eh necessario criar um novo registro     Ё
						//Ёna tabela ( Tratamento realizado para os casos onde o IPI ja foi armazenado na tabelaЁ
						//Ёe precisamos apenas "admin	acrescentar os valores de ICMS" para a mesma linha      Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If !((cArq)->(MsSeek((cAliasQry)->C20_DTES + PadR((cAliasQry)->C01_CODIGO,3) + (cAliasQry)->C20_SERIE + (cAliasQry)->C20_NUMDOC + (cAliasQry)->C0Y_CODIGO + " ")))							        				 		
					 		RecLock( cArq, .T. )	  	           	  	       
						  	    (cArq)->TRB_ENTRAD  := (cAliasQry)->C20_DTES 
						  	    (cArq)->TRB_ESPECI  := (cAliasQry)->C01_CODIGO
						  	    (cArq)->TRB_SERIE   := Alltrim( (cAliasQry)->C20_SERIE ) //+ "/" + Alltrim( (cAliasQry)->C20_SUBSER )  	          
						  	    (cArq)->TRB_NUMERO  := (cAliasQry)->C20_NUMDOC   	        
						  	    (cArq)->TRB_DTDOC   := (cAliasQry)->C20_DTDOC 
						  	    (cArq)->TRB_CODIGO  := (cAliasQry)->C1H_CODPAR   	        
						  	    (cArq)->TRB_UF      := (cAliasQry)->C09_UF   	        
						  	    (cArq)->TRB_VCONT   := (cAliasQry)->C20_VLDOC   	        
						  	    (cArq)->TRB_CONTA   := (cAliasQry)->C1O_CODIGO  	         
						  	    (cArq)->TRB_FISCAL  := (cAliasQry)->C0Y_CODIGO   	        
						  	    (cArq)->TRB_ICMIPI  := (cAliasQry)->C3S_CODIGO			  	    		  	    
			    		  	    (cArq)->TRB_CODICM  := cCod   	          	             		   	    
			    		  	    (cArq)->TRB_BASEIC  := (cAliasQry)->( iif( cCod$"3 " , C35_VLOUTR , iif( cCod$"2 " , C35_VLISEN , C35_BASE ) ) )
						  	    (cArq)->TRB_ALIQIC  := (cAliasQry)->C35_ALIQ
				   	        	(cArq)->TRB_IMPICM  := (cAliasQry)->C35_VALOR 					  	    				  	    
						  	    
						  	    If (cAliasQry)->C02_CODIGO == "02"
						  	    	(cArq)->TRB_OBS := "NOTA CANCELADA"
						  	    ElseIf (cAliasQry)->C02_CODIGO == "05"
						  	    	(cArq)->TRB_OBS := "NOTA INUTILIZADA"
						  	    Else
						  	    	(cArq)->TRB_OBS := cObs
						  	    EndIf
							(cArq)->(MsUnlock())       
						Else
							RecLock( cArq, .F. ) 			 					  	          			
								(cArq)->TRB_CODICM := cCod   	          	             		   	    					  	       		   	    		   	   
		   						(cArq)->TRB_ALIQIC := (cAliasQry)->C35_ALIQ                                                                                     
								(cArq)->TRB_BASEIC += (cAliasQry)->( iif( cCod$"3 " , C35_VLOUTR , iif( cCod$"2 " , C35_VLISEN , C35_BASE ) ) )
				   	        	(cArq)->TRB_IMPICM += (cAliasQry)->C35_VALOR 
					   	    (cArq)->(MsUnlock())								
						EndIf
				    Else
						RecLock( cArq, .F. ) 			 					  	          								  	       		   	    		   	   
						(cArq)->TRB_BASEIC  += (cAliasQry)->( iif( cCod$"3 " , C35_VLOUTR , iif( cCod$"2 " , C35_VLISEN , C35_BASE ) ) )
						(cArq)->TRB_IMPICM  += (cAliasQry)->C35_VALOR 
						(cArq)->(MsUnlock())					    	
				    EndIf
				
				//здддддддддддддддддддддддддддддддддддддддддд©
				//ЁCaso Esteja processando um registro de IPIЁ
				//юдддддддддддддддддддддддддддддддддддддддддды
				ElseIf (cAliasQry)->C3S_CODIGO == cCodTIPI
		    		  	    
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//ЁSeto o indice 2 da tabela e busco se ja existe registro referente a NF na Tabela Temporaria,  Ё
					//Ёcaso exista apenas incluo as informacoes de IPI, caso Contrario eu realizo a gravacao do novo Ё
					//Ёregistro na tabela temporaria                                                                 Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 		  	        		  	    
		   			(cArq)->(DbGoTop())                                                                             
					(cArq)->(DbSetOrder(2))			
					If !((cArq)->(MsSeek((cAliasQry)->C20_DTES + PadR((cAliasQry)->C01_CODIGO,3) + (cAliasQry)->C20_SERIE + (cAliasQry)->C20_NUMDOC + (cAliasQry)->C0Y_CODIGO + cCod + cAliq )))			    		  	    
			    		If !((cArq)->(MsSeek((cAliasQry)->C20_DTES + PadR((cAliasQry)->C01_CODIGO,3) + (cAliasQry)->C20_SERIE + (cAliasQry)->C20_NUMDOC + (cAliasQry)->C0Y_CODIGO + " ")))        		  	    
					 		RecLock( cArq, .T. )	  	           	  	       
						  	    (cArq)->TRB_ENTRAD  := (cAliasQry)->C20_DTES 
						  	    (cArq)->TRB_ESPECI  := (cAliasQry)->C01_CODIGO
						  	    (cArq)->TRB_SERIE   := Alltrim( (cAliasQry)->C20_SERIE )// + "/" + Alltrim( (cAliasQry)->C20_SUBSER )  	          
						  	    (cArq)->TRB_NUMERO  := (cAliasQry)->C20_NUMDOC   	        
						  	    (cArq)->TRB_DTDOC   := (cAliasQry)->C20_DTDOC 
						  	    (cArq)->TRB_CODIGO  := (cAliasQry)->C1H_CODPAR   	        
						  	    (cArq)->TRB_UF      := (cAliasQry)->C09_UF   	        
						  	    (cArq)->TRB_VCONT   := (cAliasQry)->C20_VLDOC   	        
						  	    (cArq)->TRB_CONTA   := (cAliasQry)->C1O_CODIGO  	         
						  	    (cArq)->TRB_FISCAL  := (cAliasQry)->C0Y_CODIGO   	        
						  	    (cArq)->TRB_ICMIPI  := (cAliasQry)->C3S_CODIGO			  	    		  	    
			    		  	    (cArq)->TRB_CODIPI  := cCod   	          	             		   	    
			    		  	    (cArq)->TRB_BASEIP  := (cAliasQry)->C35_BASE
						  	    (cArq)->TRB_ALIQIP  := (cAliasQry)->C35_ALIQ
				   	        	(cArq)->TRB_IMPIPI  := (cAliasQry)->C35_VALOR 						  	    
						  	    (cArq)->TRB_OBS     := cObs		
							(cArq)->(MsUnlock())       
				    	Else
							RecLock( cArq, .F. ) 			 					  	          			
								(cArq)->TRB_CODIPI  := cCod   	          	             		   	    					  	       		   	    		   	   
			   					(cArq)->TRB_ALIQIP  := (cAliasQry)->C35_ALIQ                                                                                     
			    		  	    (cArq)->TRB_BASEIP  += (cAliasQry)->C35_BASE    						  	    
				   	        	(cArq)->TRB_IMPIPI  += (cAliasQry)->C35_VALOR 
					   	    (cArq)->(MsUnlock())					    	
					    EndIf	    	 
				    Else
						RecLock( cArq, .F. ) 			 					  	          								  	       		   	    		   	   
						(cArq)->TRB_BASEIP  += (cAliasQry)->C35_BASE
						(cArq)->TRB_IMPIPI 	 += (cAliasQry)->C35_VALOR 
						(cArq)->(MsUnlock())
				   	EndIf
				   				    	  	    
				EndIf
			Next nLaco
		EndIf     
		(cAliasQry)->( DbSkip() ) 					 			      
	EndDo 		
 EndDo          
(cAliasQry)->( DbCloseArea() )	
		
Return ( Nil )		

//-------------------------------------------------------------------
/*/{Protheus.doc} FTotaliza
Realiza o armazenamento dos valores de totalizadores

@Param 	cArq	   - tabela Temporaria jah populada
		aTotDia    - Array de Totalizacao por Dia
		aTotPer    - Array de Totalizacao por Periodo
		aTransp    - Array de Totalizacao por valor a ser Transportado
		aUf		   - Array de Totalizacao por UF  
		aValCFOP   - Array de Totalizacao por CFOP							

@Retorno ( Nil )

@author Rodrigo Aguilar
@since 06/11/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Static Function FTotaliza( cArq, aTotDia, aTotPer, aTransp, aUf, aValCFOP, lCancelada )										 				 														 													

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAglutina o Total de ICMS por Dia/Periodo/Valor a TransportarЁ
//|Quebrando pelo codigo de valor fiscal da NF                 |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If (cArq)->TRB_CODICM == "1 " 	 
	If !lCancelada									
		aTotDia[1,1] += (cArq)->TRB_BASEIC      
		aTotDia[1,2] += (cArq)->TRB_IMPICM       									    
		aTotPer[1,1] += (cArq)->TRB_BASEIC 
		aTotPer[1,2] += (cArq)->TRB_IMPICM   					
		aTransp[1,1] += (cArq)->TRB_BASEIC 
		aTransp[1,2] += (cArq)->TRB_IMPICM    										
	Else
		aTotDia[1,5] := .T.                
		aTotPer[1,5] := .T.
	EndIf
ElseIf (cArq)->TRB_CODICM == "2 " 		 			
	If !lCancelada													
		aTotDia[2,1] += (cArq)->TRB_BASEIC
		aTotPer[2,1] += (cArq)->TRB_BASEIC 										
		aTransp[2,1] += (cArq)->TRB_BASEIC					
	Else
		aTotDia[2,5] := .T.                
		aTotPer[2,5] := .T.
	EndIf		
ElseIf (cArq)->TRB_CODICM == "3 " 				
	If !lCancelada														
		aTotDia[3,1] += (cArq)->TRB_BASEIC        														 					
		aTotPer[3,1] += (cArq)->TRB_BASEIC       														 										
		aTransp[3,1] += (cArq)->TRB_BASEIC					
	Else
		aTotDia[3,5] := .T.                
		aTotPer[3,5] := .T.	
	EndIf
ElseIf alltrim((cArq)->TRB_CODICM) == "ST"  				
	If !lCancelada														
		aTotDia[4,1] += (cArq)->TRB_BASEIC      
		aTotDia[4,2] += (cArq)->TRB_IMPICM       									    
		aTotPer[4,1] += (cArq)->TRB_BASEIC 
		aTotPer[4,2] += (cArq)->TRB_IMPICM   					
		aTransp[4,1] += (cArq)->TRB_BASEIC 
		aTransp[4,2] += (cArq)->TRB_IMPICM    										
		Else
		aTotDia[4,5] := .T.                
		aTotPer[4,5] := .T.	
	EndIf

EndIf                                                                        

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁAglutina o Total de IPI por Dia/Periodo/Valor a Transportar Ё
//|Quebrando pelo codigo de valor fiscal da NF                 |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды						 				 				
If (cArq)->TRB_CODIPI == "1 " 									
	If !lCancelada									
		aTotDia[1,3] += (cArq)->TRB_BASEIP  
		aTotDia[1,4] += (cArq)->TRB_IMPIPI  					
		aTotPer[1,3] += (cArq)->TRB_BASEIP  
		aTotPer[1,4] += (cArq)->TRB_IMPIPI  									
		aTransp[1,3] += (cArq)->TRB_BASEIP   
		aTransp[1,4] += (cArq)->TRB_IMPIPI						
	Else
		aTotDia[1,5] := .T.
		aTotPer[1,5] := .T.				
	EndIf				
ElseIf (cArq)->TRB_CODIPI == "2 " 																 				
	If !lCancelada	
		aTotDia[2,3] += (cArq)->TRB_BASEIP  							
		aTotPer[2,3] += (cArq)->TRB_BASEIP  												
		aTransp[2,3] += (cArq)->TRB_BASEIP   														
	Else
		aTotDia[3,5] := .T.
		aTotPer[3,5] := .T.		
	EndIf
ElseIf (cArq)->TRB_CODIPI == "3 "  												 								
	If !lCancelada		
		aTotDia[3,3] += (cArq)->TRB_BASEIP  		
		aTotPer[3,3] += (cArq)->TRB_BASEIP  													
		aTransp[3,3] += (cArq)->TRB_BASEIP  																					
	Else
		aTotDia[3,5] := .T.
		aTotPer[3,5] := .T.		
	EndIf		
ElseIf (cArq)->TRB_CODIPI == "ST"  												 								
	If !lCancelada		
		aTotDia[4,3] += (cArq)->TRB_BASEIP  
		aTotDia[4,4] += (cArq)->TRB_IMPIPI  					
		aTotPer[4,3] += (cArq)->TRB_BASEIP  
		aTotPer[4,4] += (cArq)->TRB_IMPIPI  									
		aTransp[4,3] += (cArq)->TRB_BASEIP   
		aTransp[4,4] += (cArq)->TRB_IMPIPI						
	Else
		aTotDia[4,5] := .T.
		aTotPer[4,5] := .T.		
	EndIf		

EndIf	 

//здддддддддддддддддддддддддддддддд©
//ЁAglutina Totais por Estado ICMS Ё
//юдддддддддддддддддддддддддддддддды
If !lCancelada .And. (cArq)->TRB_CODIPI <> "ST"  .and. alltrim((cArq)->TRB_CODICM) <> "ST"									
	If (cArq)->TRB_BASEIC > 0  
		If ((nPos := aScan (aUF, {|aX| aX[1] == Alltrim((cArq)->TRB_UF) .And. aX[2] == (cArq)->TRB_CODICM } ) ) == 0 )
			If ((nPos := aScan (aUF, {|aX| aX[1] == Alltrim((cArq)->TRB_UF) .And. aX[2] == " " } ) ) == 0 )																	
				Aadd( aUF, { Alltrim((cArq)->TRB_UF), (cArq)->TRB_CODICM, (cArq)->TRB_BASEIC, (cArq)->TRB_IMPICM," ",0,0 } )
			Else       
				aUF[nPos][2] := (cArq)->TRB_CODICM							
				aUF[nPos][3] += (cArq)->TRB_BASEIC
				aUF[nPos][4] += (cArq)->TRB_IMPICM													
			EndIf
		Else
			aUF[nPos][3] += (cArq)->TRB_BASEIC
			aUF[nPos][4] += (cArq)->TRB_IMPICM						
		EndIf
	EndIf                    
EndIf	
                       
//здддддддддддддддддддддддддддддддд©
//ЁAglutina Totais por Estado IPI  Ё
//юдддддддддддддддддддддддддддддддды				
If !lCancelada .and.(cArq)->TRB_CODIPI <> "ST".and. alltrim((cArq)->TRB_CODICM) <> "ST"									
	If (cArq)->TRB_BASEIP > 0  
		If ((nPos := aScan (aUF, {|aX| aX[1] == Alltrim((cArq)->TRB_UF) .And. aX[5] == (cArq)->TRB_CODIPI } ) ) == 0 )        
			If ((nPos := aScan (aUF, {|aX| aX[1] == Alltrim((cArq)->TRB_UF) .And. aX[5] == " " } ) ) == 0 )																	
				Aadd( aUF, { Alltrim((cArq)->TRB_UF), " ", 0, 0,(cArq)->TRB_CODIPI,(cArq)->TRB_BASEIP, (cArq)->TRB_IMPIPI } )
			Else
				aUF[nPos][5] := (cArq)->TRB_CODIPI							
				aUF[nPos][6] += (cArq)->TRB_BASEIP
				aUF[nPos][7] += (cArq)->TRB_IMPIPI							
			EndIf
		Else
			aUF[nPos][6] += (cArq)->TRB_BASEIP
			aUF[nPos][7] += (cArq)->TRB_IMPIPI	
		EndIf
	EndIf			  
EndIf

//зддддддддддддддддддддддддддддддд©
//ЁAglutina Totais por CFOP (ICMS)Ё
//юддддддддддддддддддддддддддддддды
If !lCancelada																	
	If (cArq)->TRB_BASEIC > 0 
		If ((nPos := aScan (aValCFOP, {|aX| aX[1] == Alltrim((cArq)->TRB_FISCAL) .And. aX[2] == (cArq)->TRB_CODICM } ) ) == 0 )
			If ((nPos := aScan (aValCFOP, {|aX| aX[1] == Alltrim((cArq)->TRB_FISCAL) .And. aX[2] == " " } ) ) == 0 )																	
				Aadd( aValCFOP, { Alltrim((cArq)->TRB_FISCAL), (cArq)->TRB_CODICM, (cArq)->TRB_BASEIC, (cArq)->TRB_IMPICM," ",0,0 } )
			Else       
				aValCFOP[nPos][2] := (cArq)->TRB_CODICM							
				aValCFOP[nPos][3] += (cArq)->TRB_BASEIC
				aValCFOP[nPos][4] += (cArq)->TRB_IMPICM													
			EndIf
		Else
			aValCFOP[nPos][3] += (cArq)->TRB_BASEIC
			aValCFOP[nPos][4] += (cArq)->TRB_IMPICM						
		EndIf
	EndIf
EndIf

//зддддддддддддддддддддддддддддддд©
//ЁAglutina Totais por CFOP (IPI) Ё
//юддддддддддддддддддддддддддддддды
If !lCancelada																
	If (cArq)->TRB_BASEIP > 0 
		If ((nPos := aScan (aValCFOP, {|aX| aX[1] == Alltrim((cArq)->TRB_FISCAL) .And. aX[5] == (cArq)->TRB_CODIPI } ) ) == 0 )        
			If ((nPos := aScan (aValCFOP, {|aX| aX[1] == Alltrim((cArq)->TRB_FISCAL) .And. aX[5] == " " } ) ) == 0 )																	
				Aadd( aValCFOP, { Alltrim((cArq)->TRB_FISCAL), " ", 0, 0,(cArq)->TRB_CODIPI,(cArq)->TRB_BASEIP, (cArq)->TRB_IMPIPI } )
			Else
				aValCFOP[nPos][5] := (cArq)->TRB_CODIPI							
				aValCFOP[nPos][6] += (cArq)->TRB_BASEIP
				aValCFOP[nPos][7] += (cArq)->TRB_IMPIPI							
			EndIf
		Else
			aValCFOP[nPos][6] += (cArq)->TRB_BASEIP
			aValCFOP[nPos][7] += (cArq)->TRB_IMPIPI	
		EndIf
	EndIf			  
EndIf

Return ( Nil )				
