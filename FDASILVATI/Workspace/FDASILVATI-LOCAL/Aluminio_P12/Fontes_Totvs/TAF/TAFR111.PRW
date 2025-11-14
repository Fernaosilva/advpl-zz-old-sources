#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "FwPrintSetup.Ch" 
#Include "RptDef.Ch"  
#Include  "TAFR111.ch"

#Define Imp_Spool 2 
#define K_TAB VK_TAB                                                    
#Define cPicture  "@E 999,999,999,999,999.99"                           
#Define oArial06  TFont():New( "Arial", 05, 05, , .F., , , , .T., .F. )
#Define oArial06N TFont():New( "Arial", 06, 06, , .T., , , , .T., .F. )

//-------------------------------------------------------------------------------------------------------------------
/*/TAFR111

Realiza a Emissao do Relatorio de Apuracao de ICMS modelo P9      

Por definicao as apuracoes serao filtradas de acordo com os periodos previamente exibidos nos parametros, ou seja,
caso seja gerada uma apuracao do dia 05/Jan ate 12/Jan ela NUNCA sera listada no relatorio, pois nao se enquadra 
nos tipo de apuracao existentes ( Mensal / Quinzenal / Decendial / Semestral / Anual )

@Retorno ( Nil )

@Author Rodrigo Aguilar
@Since 05/12/2012
@Version 1.0

/*/  
//-------------------------------------------------------------------------------------------------------------------
Function TAFR111()

Local cAliasQry 	:=  GetNextAlias() 
Local cAliasRes 	:=  GetNextAlias() 
              
Local cFil          := ""  
Local cMes          := ""
Local cAno          := ""
Local nTpApur       := 0
Local nPeriodo      := 0

Local nPrintType 	:= 0
Local nLocal     	:= 0  
Local nFil          := 0  
Local nz            := 0

Local aDevice    	:= {} 
Local aLisFil       := {}  
Local aDatas        := {} 
Local aRet          := { .T., .T. }                                                   

Local cSession   	:= GetPrinterSession()
Local cDevice    	:= GetProfString( cSession, "PRINTTYPE", "SPOOL", .T. )
Local nFlags     	:= PD_ISTOTVSPRINTER + PD_DISABLEORIENTATION + PD_DISABLEPREVIEW + PD_DISABLEPAPERSIZE

Local oSetup     	:= Nil                  

Private cArq	  	:= "" 
Private cArqRes     := ""

Private cPerg    	:= "TAFR111"  
Private cTitulo  	:= "REGISTRO_APURACAO_ICMS" 
Private oPrint	 	:= FWMSPrinter():New( cTitulo, IMP_PDF , .F., , .T., , oSetup )
Private lAbortPrint	:= .F.
Private lVazio	    := .F.  
Private nFolha      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³As Variaveis Abaixo sao utilizadas para montar o Layout do Relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nLinIni  := 20
Private nLinFin  := 780
Private nColIni  := 20
Private nColFin  := 570    
                    
Private nAuxLIni := nLinIni
Private nAuxLFin := nLinFin
Private nLinImp  := nLinIni
Private nColImp  := nColIni

Private nImprime  := 0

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
oSetup 	   := FWPrintSetup():New( nFlags, STR0001 )  //"Registro de Apuração de ICMS"

oSetup:SetUserParms( {|| Pergunte( cPerg, .T. ) } )  

oSetup:SetPropert( PD_PRINTTYPE, nPrintType )
oSetup:SetPropert( PD_ORIENTATION, 1 )
oSetup:SetPropert( PD_DESTINATION, nLocal )
oSetup:SetPropert( PD_MARGIN, {60,60,60,60} )
oSetup:SetPropert( PD_PAPERSIZE, 2 ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Confirmando a tela de Configuracao eu inicio a Impressao do Relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oSetup:Activate() == PD_OK 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso o Usuario nao tenha acionado o botao de parametros realizo a inicializacao³
	//³das variavies MV_ neste momento                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte( cPerg, .F. )   
			    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega o conteudo dos parametros nas variaveis³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMes      := MV_PAR01
	cAno      := MV_PAR02
	nTpApur   := MV_PAR09
	nPeriodo  := MV_PAR10	
	nImprime  := MV_PAR05  
	
	nFolha    := IIf(Empty( MV_PAR03 ), 1, MV_PAR03 )	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza os tratamentos das datas que serao utilizadas na query³
	//³de acordo com os parametros informados pelo usuario           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDatas := R111TratDat( cMes, cAno, nTpApur, nPeriodo )
   	   	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja selecionado um Periodo de Apuracao que nao condiz com      ³
	//³o tipo de apuracao selecionado a variavel aDatas estara vazio e assim³
	//³deve-se cancelar o processamento                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If Len( aDatas ) > 0  
   	   		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Eh executada duas vezes a emissao do relatorio, a primeira vez ³
		//³para a emissao do ICMS proprio e a segunda para a emissao do   ³
		//³ICMS/ST                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	For nZ := 1 To 2   	            
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto os Valores Iniciais para a Correta Impressao do Relatorio³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nLinIni  := 20
				nLinFin  := 780
				nColIni  := 20
				nColFin  := 570    
				                    
				nAuxLIni := nLinIni
				nAuxLFin := nLinFin
				nLinImp  := nLinIni
				nColImp  := nColIni
		   	   	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste Momento Realizo a Criacao de Dois Arquivos de Trabalho, ³
				//³um para a Impressao da Apuracao e outro para o Resumo         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				 FEstruTrb( 1 )
				 FEstruTrb( 2 )
			   	   				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste Momento Realizo a Chamada das duas Funcoes responsaveis pelo filtro³
				//³das informacoes de Apuracao e Resumo da Apuracao de ICMS                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MsgRun( STR0002, "", {|| CursorWait(), { R111QryPrc( @cAliasQry, aDatas, nZ ), R111QryRes( @cAliasRes, aDatas, nZ ) } ,CursorArrow() } ) //" Montando arquivo de Trabalho... "
			    	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego as tabelas temporarias criadas com os retornos das querys³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FCarrTrb( cAliasQry, cAliasRes, nZ )		    
									    									   	   	           	   	   	   			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a Emissao do Relatorio³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MsgRun( STR0003 , "", {|| CursorWait(), R111Imp(  oSetup,  aDatas, nZ, @aRet ) , CursorArrow() } ) //" Gerando Registro de Apuração de ICMS... "
					
	    Next 
			    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se foram encontradas informacoes de ICMS ou ICMS ST, neste caso³
		//³eu abro a visualizacao do relatorio                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If aRet[1] .Or. aRet[2]
			oPrint:Preview()	          	
		EndIf
		               
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso o Periodo de Apuracao nao esteja de acordo com o Tipo de ³
	//³apuracao Selecionado                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
	
		MsgInfo( STR0004 )	//"O período de apuração escolhido não pode ser utilizado para o tipo de apuração selecionado."
		nZ := 3 
		
	EndIf    
    	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o Processamento seja encerrado pelo Usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else                                                                                                           

	MsgInfo( STR0005 )	//"Relatório cancelado pelo usuário."     
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
	
EndIf

Return ( Nil )                                        

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} R111Imp            

Funcao Principal de Criacao do Relatorio

@Param	 oSetup  -> Objeto de Impressao do FwMsPrinter()
         aDatas  -> Data Inicial e Final de Processamento do Relatorio
         nTipo   -> Tipo de Apuracao ( 1 - ICMS PROPRIO / 2 - ICMS ST )
         aRet    -> Retorno para verificar se foi encontrada informacao no periodo escolhido
         
@Retorno ( Nil )

@Author Rodrigo Aguilar
@Since 05/12/2012
@Version 1.0

/*/  
//--------------------------------------------------------------------------------------------------
Static Function R111Imp(  oSetup,  aDatas, nTipo, aRet )      
 
Local cChvNf      := ""     
Local cDocArr     := ""  
Local cUf         := ""

Local lProcess    := .F.

Local nLin        := 0
Local nlI         := 0  
Local nlY         := 0
Local nSubTot     := 0
Local nValSaiSt   := 0
Local nValEntSt   := 0
                  
Local aDocArrec   := {}
Local aLin 	      := {}   
Local aSubTot     := { {0, 0, 0, 0, 0 }, {0, 0, 0, 0, 0 }, {0, 0, 0, 0, 0 } }
Local aTot        := { {0, 0, 0, 0, 0 } } 
Local aTotRes     := { 0, 0, 0, 0, 0, 0, 0 }

Local cTipMov     := "E"  

Private nCtPg     := 0    
Private lSomLin   := .F.                                
Private nQtdFeix  := Iif(Empty( MV_PAR04 ), 1000, MV_PAR04 )
Private aLinRes   := { 0, 0, 0, 0, 0, 0, 0 }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao do objeto grafico  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:lServer := oSetup:GetProperty( PD_DESTINATION ) == AMB_SERVER                      
oPrint:SetResolution( 75 )
oPrint:SetPortrait()       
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
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( cArq )                                                         
(cArq)->( DbGoTop())	                     	

If (cArq)->(!Eof())
	If nTipo == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso seja solicitada a impressao dos Termos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nImprime == 3
			R111TerAbEn( "A" )		
		EndIf   		    				
	EndIf
Else
	If nTipo == 2
		If nImprime == 3
			R111TerAbEn( "E" )		
		EndIf
	EndIf
EndIf

If nImprime <> 2 
	While (cArq)->( !Eof() ) 
		
		If !lProcess
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao do Cabecalho de Entrada do Relatorio³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			R111QPag( @aLin, @nLin, cTipMov, .F., , aDatas, nTipo )	
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Indica que foram encontrados registros na Consulta³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lProcess := .T.
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza  o processamento quebrando por Entrada / Saida³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While (cArq)->( !Eof() ) .And. (cArq)->TRB_TIPMOV == cTipMov
	    			    														    						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao das Informacoes tanto de Entrada quanto de Saida³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:SayAlign( nLin, aLin[1][2], (cArq)->TRB_CONTAB, oArial06, 100, 100 , , 0 )
			oPrint:SayAlign( nLin, aLin[2][2], (cArq)->TRB_FISCAL, oArial06, 100, 100 , , 0 )
	        
			If nTipo == 1
				oPrint:SayAlign( nLin, aLin[3][2], Transform( (cArq)->TRB_VCONT , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
			Else
				oPrint:SayAlign( nLin, ( aLin[3][2] + 20 ), (cArq)->TRB_ESTADO, oArial06, 100, 100 ,, 0 )										             				                                                   
			EndIf
			
			oPrint:SayAlign( nLin, aLin[4][2], Transform( (cArq)->TRB_BASE  , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
			oPrint:SayAlign( nLin, aLin[5][2], Transform( (cArq)->TRB_IMPCRD, cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
			oPrint:SayAlign( nLin, aLin[6][2], Transform( (cArq)->TRB_ISENTR, cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
			oPrint:SayAlign( nLin, aLin[7][2], Transform( (cArq)->TRB_OUTRAS, cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
			
			If nTipo == 1		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a Totalizacao pelo tipo de Movimento³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Left( AllTrim( (cArq)->TRB_FISCAL ), 1 ) == "1" .Or. Left( AllTrim( (cArq)->TRB_FISCAL ), 1 ) == "5"
				
					aSubTot[1][1] += (cArq)->TRB_VCONT
					aSubTot[1][2] += (cArq)->TRB_BASE
					aSubTot[1][3] += (cArq)->TRB_IMPCRD
					aSubTot[1][4] += (cArq)->TRB_ISENTR
					aSubTot[1][5] += (cArq)->TRB_OUTRAS
										    					
				ElseIf Left( AllTrim( (cArq)->TRB_FISCAL ), 1 ) == "2"  .Or.  Left( AllTrim( (cArq)->TRB_FISCAL ), 1 ) == "6"
				
					aSubTot[2][1] += (cArq)->TRB_VCONT
					aSubTot[2][2] += (cArq)->TRB_BASE
					aSubTot[2][3] += (cArq)->TRB_IMPCRD
					aSubTot[2][4] += (cArq)->TRB_ISENTR
					aSubTot[2][5] += (cArq)->TRB_OUTRAS
					
				ElseIf Left( AllTrim( (cArq)->TRB_FISCAL ), 1 ) == "3" .Or. Left( AllTrim( (cArq)->TRB_FISCAL ), 1 ) == "7"
				
					aSubTot[3][1] += (cArq)->TRB_VCONT
					aSubTot[3][2] += (cArq)->TRB_BASE
					aSubTot[3][3] += (cArq)->TRB_IMPCRD
					aSubTot[3][4] += (cArq)->TRB_ISENTR
					aSubTot[3][5] += (cArq)->TRB_OUTRAS
					
				EndIf
			Else  
				aTot[1][1] := ""
				aTot[1][2] += (cArq)->TRB_BASE
				aTot[1][3] += (cArq)->TRB_IMPCRD	
				aTot[1][4] += (cArq)->TRB_ISENTR
				aTot[1][5] += (cArq)->TRB_OUTRAS		
			EndIf
									
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Avanca para proxima Impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nLin += 10 	  		
			R111QPag( @aLin, @nLin, cTipMov, .F., 2, aDatas, nTipo )
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Avanca para o Proximo registro³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			(cArq)->( DbSkip() )				    						    																
			
		EndDo 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime o Layout onde as informacoes de entrada foram inseridas, ³
		//³seu tamanho eh dinamico pois depende da quantidade de impressoes ³
		//³que foram realizadas                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		R111QPag( @aLin, @nLin, cTipMov, .T., 2, aDatas, nTipo )
				 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a impressao dos Subtotalizadores e o somatorio dos valores³
		//³totais 			                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nLI := 1 To Len( aSubTot )
			
			If nTipo == 1
				aTot[1][1] += aSubTot[nlI][1]
				aTot[1][2] += aSubTot[nlI][2]		
				aTot[1][3] += aSubTot[nlI][3]
				aTot[1][4] += aSubTot[nlI][4]
				aTot[1][5] += aSubTot[nlI][5]		
			EndIf
			
			R111QPag( @aLin, @nLin, cTipMov, .T., Iif( nlI == 1, 3, Iif( nlI == 2, 4 , 5 ) ), aDatas, nTipo )		
			
			For nlY := 1 To Len ( aLin )	   
				If nTipo == 1                       
					oPrint:SayAlign( nLin, aLin[nlY][2], Transform( aSubTot[nlI][nlY], cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                  
				Else
					oPrint:SayAlign( nLin, aLin[nlY][2], "", oArial06, 100, 100 ,, 1 )										             				                                                  
				EndIf
		    Next 	    
		Next                          
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Impressao dos Totalizadores 		   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		R111QPag( @aLin, @nLin, cTipMov, .T., 6, aDatas, nTipo )		
		For nlI := 1 To Len ( aTot )
			For nlY := 1 To Len ( aLin )     
				If ValType( aTot[nlI][nlY] ) == "N"
					oPrint:SayAlign( aLin[nlY][1], aLin[nlY][2], Transform( aTot[nlI][nlY], cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
				Else
					oPrint:SayAlign( aLin[nlY][1], aLin[nlY][2], aTot[nlI][nlY], oArial06, 100, 100 ,, 1 )										             				                                                   	
				EndIf
			Next
		Next              
		
		If cTipMov == "S"
			nValSaiSt   := aTot[1][3]
		Else
			nValEntSt   := aTot[1][3]	                                                                             
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zero as Informacoes para a Impressao das Saidas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTipMov := "S"
		aSubTot := { {0, 0, 0, 0, 0 }, {0, 0, 0, 0, 0 }, {0, 0, 0, 0, 0 } }
		aTot    := { {0, 0, 0, 0, 0 } }		
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Neste momento verifico se existe movimentos de saida, caso exista³
		//³realizo a impressao do cabecalho de saida                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cArq)->( !Eof() )  
			R111QPag( @aLin, @nLin, cTipMov, .T., 1, aDatas, nTipo )	
		EndIf
		
	EndDo                     
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finalizo o TRB criado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cArq)->( DbCloseArea() ) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso Exista Informacoes na Emissao do Relatorio inicio o processamento³
	//³do Resumo da Apuracao                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lProcess
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Neste momento realiza-se a borda do relatorio, como o tamanho do mesmo eh        ³
		//³dinamico de acordo com a quantidade de registros que eh processado, realizo neste³
		//³momento a criacao da borda  utilizando sempre a ultima linha de impressao        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:Line( nAuxLIni, nColIni, nLinFin, nColIni,, "-2" )	 
		oPrint:Line( nAuxLIni, nColFin, nLinFin, nColFin,, "-2" )	 
		oPrint:Line( nLinFin, nColIni,  nLinFin, nColFin,, "-2" )	 
		                                                                                      			  			    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Finaliza a Pagina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:EndPage()      
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a impressao dos termos de Abertura e Encerramento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nCtPg > nQtdFeix   
		   	
			nCtPg := 1
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso seja solicitada a impressao dos Termos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  nImprime == 3 
				R111TerAbEn( "E" ) 
				R111TerAbEn( "A" )
			EndIf			
		EndIf	
		                     	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Impressao do Resumo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLinIni := 20
		nLinFin := 800
		
		nColAux := 0                         
		nLinImp := nLinIni
		nColImp := nColIni
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a Impressao do Resumo da Apuracao de ICMS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea( cArqRes )
		(cArqRes)->( DbGoTop() )
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Guardo a Chave Unica da Apuracao para buscar as GNREs apos ³
		//³a impressao do Resumo                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cChvNf := (cArqRes)->TRB_CHVNF
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicia a Impressao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:StartPage()	
		nCtPg += 1 
							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Somo +1 na Variavel de Controle de Folha³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nFolha += 1
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao do Cabecalho e o Inicio do Layout do Resumo ³
			//³de Apuracao de ICMS                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			R111ImpCab( aDatas, nTipo )
			R111Resumo( 1 )
			
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0006, oArial06, 200, 200 , , 0 )//"001 - POR SAÍDAS / PRESTAÇÕES COM DÉBITO DO IMPOSTO"
			
			If nTipo == 1
				oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( (cArqRes)->TRB_SDIMP , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
				aTotRes[1] += (cArqRes)->TRB_SDIMP
			Else
				oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( nValSaiSt , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
				aTotRes[1] += nValSaiSt
			EndIf		
					
		    aLinRes[1] += 50
			
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0007, oArial06, 200, 200 , , 0 )  //"002 - OUTROS DÉBITOS ( DISCRIMINAR ABAIXO )"
			aLinRes[1] += 20		
			If (cArqRes)->( MsSeek ( "0" ) )                                                                                      		
				While (cArqRes)->(!Eof()) .And. (cArqRes)->TRB_TIPAJU == "0"
									
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se Houve a Quebra da Pagina³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aLinRes[1] >= nAuxLFin 					
						R111Resumo( 2 )
						R111QRes( aLinRes[1], aDatas, nTipo )
						R111Resumo( 1 )					
					EndIf
													
					oPrint:SayAlign( aLinRes[1] , ( aLinRes[2] + 20 ), Alltrim ( (cArqRes)->TRB_CODAJU ) + " - " + Alltrim ( (cArqRes)->TRB_DESAJU ), oArial06, 350, 350 , , 0 )				
					oPrint:SayAlign( aLinRes[1] , aLinRes[3], Transform( (cArqRes)->TRB_VALOR , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
					
					aTotRes[2] += (cArqRes)->TRB_VALOR
					oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( aTotRes[2] , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   				
					
					aLinRes[1] += 50
					(cArqRes)->( DbSkip() )  
									
				EndDo
			EndIf                                                      
	        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Houve a Quebra da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aLinRes[1] >= nAuxLFin 					
				R111Resumo( 2 )
				R111QRes( aLinRes[1],  aDatas , nTipo )
				R111Resumo( 1 )					
			EndIf
						
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0008, oArial06, 200, 200 , , 0 )	//"003 - ESTORNO DE CRÉDITOS ( DISCRIMINAR ABAIXO )"
			aLinRes[1] += 20
			If (cArqRes)->( MsSeek ( "1" ) )                                                                                      
				While (cArqRes)->(!Eof()) .And. (cArqRes)->TRB_TIPAJU == "1"
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se Houve a Quebra da Pagina³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
					If aLinRes[1] >= nAuxLFin 					
						R111Resumo( 2 )
						R111QRes( aLinRes[1], aDatas , nTipo )
						R111Resumo( 1 )					
					EndIf
									
					oPrint:SayAlign( aLinRes[1] , ( aLinRes[2] + 20 ), Alltrim ( (cArqRes)->TRB_CODAJU ) + " - " + Alltrim ( (cArqRes)->TRB_DESAJU ), oArial06, 350, 350 , , 0 )				
					oPrint:SayAlign( aLinRes[1] , aLinRes[3], Transform( (cArqRes)->TRB_VALOR , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
			
					aTotRes[3] += (cArqRes)->TRB_VALOR
					oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( aTotRes[3] , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
			
					aLinRes[1] += 50
					(cArqRes)->( DbSkip() )
					
				EndDo
			EndIf                                                      
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a SubTotalizacao dos valores de Debitos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nSubTot := ( aTotRes[1] + aTotRes[2] + aTotRes[3] )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Houve a Quebra da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If aLinRes[1] >= nAuxLFin 					
				R111Resumo( 2 )
				R111QRes( aLinRes[1], aDatas , nTipo )
				R111Resumo( 1 )					
			EndIf
							
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0009, oArial06, 200, 200 , , 0 ) //"004 - SUB-TOTAL"		                           			
			oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( nSubTot , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
			aLinRes[1] += 20
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Houve a Quebra da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aLinRes[1] >= nAuxLFin 					
				R111Resumo( 2 )
				R111QRes( aLinRes[1],  aDatas , nTipo )
				R111Resumo( 1 )					
			EndIf
									
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime os Layouts³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			R111Resumo( 2 )					
			R111Resumo( 3 ) 
		    
			(cArqRes)->( DbGoTop() )
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0010, oArial06, 200, 200 , , 0 ) //"005 - POR ENTRADAS / AQUISICOES COM CREDITO DO IMPOSTO"
			
			If nTipo == 1
				oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( (cArqRes)->TRB_ECIMP , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
				aTotRes[4] += (cArqRes)->TRB_ECIMP
		    Else
	   			oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( nValEntSt , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
				aTotRes[4] += nValEntSt
		    EndIf
		    
		    aLinRes[1] += 20
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Houve a Quebra da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If aLinRes[1] >= nAuxLFin 					
				R111Resumo( 4 )
				R111QRes( aLinRes[1],  aDatas , nTipo )
				R111Resumo( 3 )					
			EndIf
							
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0011, oArial06, 200, 200 , , 0 )  //"006 - OUTROS CREDITOS ( DISCRIMINAR ABAIXO )"
			aLinRes[1] += 20		
			If (cArqRes)->( MsSeek ( "2" ) )                                                                                      		
				While (cArqRes)->(!Eof()) .And. (cArqRes)->TRB_TIPAJU == "2"
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se Houve a Quebra da Pagina³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				                 
					If aLinRes[1] >= nAuxLFin 					
						R111Resumo( 4 )
						R111QRes( aLinRes[1],  aDatas , nTipo )
						R111Resumo( 3 )					
					EndIf
							
					oPrint:SayAlign( aLinRes[1] , ( aLinRes[2] + 20 ), Alltrim ( (cArqRes)->TRB_CODAJU ) + " - " + Alltrim ( (cArqRes)->TRB_DESAJU ), oArial06, 350, 350 , , 0 )				
					oPrint:SayAlign( aLinRes[1] , aLinRes[3], Transform( (cArqRes)->TRB_VALOR , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
		
					aTotRes[5] += (cArqRes)->TRB_VALOR
					oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( aTotRes[5] , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   				
		
					aLinRes[1] += 50
					(cArqRes)->( DbSkip() )
					
				EndDo
			EndIf                                                      
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Houve a Quebra da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    
			If aLinRes[1] >= nAuxLFin 					
				R111Resumo( 4 )
				R111QRes( aLinRes[1],  aDatas , nTipo )
				R111Resumo( 3 )					
			EndIf
				
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0012, oArial06, 200, 200 , , 0 )		//"007 - ESTORNO DE DEBITOS ( DISCRIMINAR ABAIXO )"
			aLinRes[1] += 20
			If (cArqRes)->( MsSeek ( "3" ) )                                                                                      
				While (cArqRes)->(!Eof()) .And. (cArqRes)->TRB_TIPAJU == "3"
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se Houve a Quebra da Pagina³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				 
					If aLinRes[1] >= nAuxLFin 					
						R111Resumo( 4 )
						R111QRes( aLinRes[1],  aDatas , nTipo )
						R111Resumo( 3 )					
					EndIf				
	
					oPrint:SayAlign( aLinRes[1] , ( aLinRes[2] + 20 ), Alltrim ( (cArqRes)->TRB_CODAJU ) + " - " + Alltrim ( (cArqRes)->TRB_DESAJU ), oArial06, 350, 350 , , 0 )				
					oPrint:SayAlign( aLinRes[1] , aLinRes[3], Transform( (cArqRes)->TRB_VALOR , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
					
					aTotRes[6] += (cArqRes)->TRB_VALOR
					oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( aTotRes[6] , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
		
					aLinRes[1] += 50
					(cArqRes)->( DbSkip() )
					
				EndDo
			EndIf    
			
			nSubTot := ( aTotRes[4] + aTotRes[5] + aTotRes[6] )
	        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Houve a Quebra da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aLinRes[1] >= nAuxLFin 					
				R111Resumo( 4 )
				R111QRes( aLinRes[1],  aDatas , nTipo )
				R111Resumo( 3 )					
			EndIf
							
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0009, oArial06, 200, 200 , , 0 )	//"008 - SUB-TOTAL"	                           			
			oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( nSubTot , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
			aLinRes[1] += 20	                           
			
			(cArqRes)->( DbGoTop() )                                        				
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0013, oArial06, 200, 200 , , 0 )//"009 - SALDO CREDOR DO PERIODO ANTERIOR"
			oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( (cArqRes)->TRB_CRANT , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
		    aLinRes[1] += 20	
		    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Totalizacao dos Valores³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTot := ( nSubTot + (cArqRes)->TRB_CRANT )
			        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Houve a Quebra da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			If aLinRes[1] >= nAuxLFin 					
				R111Resumo( 4 )
				R111QRes( aLinRes[1],  aDatas , nTipo )
				R111Resumo( 3 )					
			EndIf
					
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0014, oArial06, 200, 200 , , 0 )//"010 - TOTAL"
			oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( nTot , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
		    aLinRes[1] += 20		
									
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Impressao dos Layouts³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			R111Resumo( 4 )
			R111Resumo( 5 )  
								                                                      		
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0015, oArial06, 200, 200 , , 0 )//"011 - SALDO DEVEDOR ( DÉBITO MENOS CRÉDITO )"
			oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( (cArqRes)->TRB_SDOAPU, cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
		    aLinRes[1] += 20   
		    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se Houve a Quebra da Pagina³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    
			If aLinRes[1] >= nAuxLFin 					
				R111Resumo( 6 )
				R111QRes( aLinRes[1],  aDatas , nTipo )
				R111Resumo( 5 )					
			EndIf	    
			
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0016, oArial06, 200, 200 , , 0 )  //"012 - DEDUÇÕES ( DISCRIMINAR ABAIXO )"
			aLinRes[1] += 20		
					
			If (cArqRes)->( MsSeek ( "4" ) )                                                                                      		
				While (cArqRes)->(!Eof()) .And. (cArqRes)->TRB_TIPAJU == "4"
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se Houve a Quebra da Pagina³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    
					If aLinRes[1] >= nAuxLFin 					
						R111Resumo( 6 )
						R111QRes( aLinRes[1],  aDatas , nTipo )
						R111Resumo( 5 )					
					EndIf	    
							
					oPrint:SayAlign( aLinRes[1] , ( aLinRes[2] + 20 ), Alltrim ( (cArqRes)->TRB_CODAJU ) + " - " + Alltrim ( (cArqRes)->TRB_DESAJU ), oArial06, 350, 350 , , 0 )				
					oPrint:SayAlign( aLinRes[1] , aLinRes[3], Transform( (cArqRes)->TRB_VALOR , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
	                
					aTotRes[7] += (cArqRes)->TRB_VALOR
					oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( aTotRes[7] , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
					aLinRes[1] += 50
					(cArqRes)->( DbSkip() )
					
				EndDo
			EndIf                                                      
		                     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Houve a Quebra da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    	    
			If aLinRes[1] >= nAuxLFin 					
				R111Resumo( 6 )
				R111QRes( aLinRes[1],  aDatas , nTipo )
				R111Resumo( 5 )					
			EndIf	   
			
			(cArqRes)->( DbGoTop() )			
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0017, oArial06, 200, 200 , , 0 )//"013 - IMPOSTO A RECOLHER"
			oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( (cArqRes)->TRB_TOTREC , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   
		    aLinRes[1] += 20		  
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Houve a Quebra da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    		
			If aLinRes[1] >= nAuxLFin 					
				R111Resumo( 6 )
				R111QRes( aLinRes[1],  aDatas , nTipo )
				R111Resumo( 5 )					
			EndIf	    
					
			oPrint:SayAlign( aLinRes[1] , aLinRes[2], STR0018, oArial06, 350, 350 , , 0 )	//"014 - SALDO CREDOR ( CRÉDITO MENOS DÉBITO ) A TRANSPORTAR PARA O PERÍODO SEGUINTE "	                           			                                                                                                                                          				
			oPrint:SayAlign( aLinRes[1] , aLinRes[4], Transform( (cArqRes)->TRB_CRESEG , cPicture ), oArial06, 100, 100 ,, 1 )										             				                                                   	
			aLinRes[1] += 20	                           
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Houve a Quebra da Pagina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    		
			If aLinRes[1] >= nAuxLFin 					
				R111Resumo( 6 )
				R111QRes( aLinRes[1],  aDatas , nTipo )
				R111Resumo( 5 )					
			Else
				R111Resumo( 6 )
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste Momento realizo a Busca e Impressao das GNREs amarradas³
				//³a apuracao                                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If R111BGNRE( cChvNf, nTipo )
					
					R111Resumo( 7 )            
					
					If nTipo == 1										
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Busco todas as GNREs que foram utilizadas na Apuracao de ICMS³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						While C2U->(!Eof()) .And. cChvNf == C2U->C2U_ID
							   
							cDocArr := C2U->C2U_DOCARR
												
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Realizo a Impressao da GNRE verificando se a mesma ja nao havia³
							//³sido impressa anteriormente                                    ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If C0R->(MsSeek( xFilial("C0R") + cDocArr )) .And. aScan( aDocArrec, { |x| x == cDocArr } ) <= 0
							    
							    If Alltrim( C0R->C0R_NUMDA ) >= AllTrim( MV_PAR07 ) .And. Alltrim( C0R->C0R_NUMDA ) <=  Alltrim( MV_PAR08 )
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Verifica se Houve a Quebra da Pagina³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    		
									If aLinRes[1] >= nAuxLFin 	   
										If lSomLin				
											aLinRes[1] -= 70
										EndIf
										R111QRes( aLinRes[1],  aDatas , nTipo )
										R111Resumo( 7 )
									EndIf			
							        				
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Armazendo o Documento de Arrecadacao para que o mesmo nao seja³
									//³processado  em duplicidade                                    ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									Aadd( aDocArrec, cDocArr )
												
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Busco a UF para Impressao no Relatorio³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									cUf := STR0019 + Posicione( "C09" ,3 , xFilial("C09") + C0R->C0R_UF, "C09_UF" ) //" SEFAZ - "
									
									oPrint:SayAlign( aLinRes[1] , aLinRes[2],C0R->C0R_NUMDA , oArial06, 350, 350 , , 0 )
									oPrint:SayAlign( aLinRes[1] , aLinRes[3],DToC( C0R->C0R_DTVCT ) , oArial06, 350, 350 , , 0 )
									oPrint:SayAlign( aLinRes[1] , aLinRes[4],Transform( C0R->C0R_VLDA, cPicture ) , oArial06, 350, 350 , , 1 )
									oPrint:SayAlign( aLinRes[1] , aLinRes[5],cUf , oArial06, 350, 350 , , 0 )
															
									aLinRes[1] += 10							
								EndIf
							EndIf
							C2U->( DbSkip() ) 
						EndDo  
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Busco todas as GNREs que foram utilizadas na Apuracao de ICMS³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						While C3L->(!Eof()) .And. cChvNf == C3L->C3L_ID
							   
							cDocArr := C3L->C3L_DOCARR
												
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Realizo a Impressao da GNRE verificando se a mesma ja nao havia³
							//³sido impressa anteriormente                                    ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If C0R->(MsSeek( xFilial("C0R") + cDocArr )) .And. aScan( aDocArrec, { |x| x == cDocArr } ) <= 0
							    
							    If Alltrim( C0R->C0R_NUMDA ) >= Alltrim( MV_PAR07 ) .And. Alltrim( C0R->C0R_NUMDA ) <= Alltrim( MV_PAR08 )
							    
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Verifica se Houve a Quebra da Pagina³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	    		
									If aLinRes[1] >= nAuxLFin 	   
										If lSomLin				
											aLinRes[1] -= 70
										EndIf
										R111QRes( aLinRes[1],  aDatas , nTipo )
										R111Resumo( 7 )
									EndIf			         
							        				
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Armazendo o Documento de Arrecadacao para que o mesmo nao seja³
									//³processado  em duplicidade                                    ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									Aadd( aDocArrec, cDocArr )
												
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Busco a UF para Impressao no Relatorio³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									cUf := STR0019 + Posicione( "C09" ,3 , xFilial("C09") + C0R->C0R_UF, "C09_UF" ) //" SEFAZ - "
									
									oPrint:SayAlign( aLinRes[1] , aLinRes[2],C0R->C0R_NUMDA , oArial06, 350, 350 , , 0 )
									oPrint:SayAlign( aLinRes[1] , aLinRes[3],DToC( C0R->C0R_DTVCT ) , oArial06, 350, 350 , , 0 )
									oPrint:SayAlign( aLinRes[1] , aLinRes[4],Transform( C0R->C0R_VLDA, cPicture ) , oArial06, 350, 350 , , 1 )
									oPrint:SayAlign( aLinRes[1] , aLinRes[5],cUf , oArial06, 350, 350 , , 0 )
															
									aLinRes[1] += 10							
								EndIf
							EndIf
							C3L->( DbSkip() ) 
						EndDo  				
					EndIf
				EndIf
				
				oPrint:Line( nAuxLIni , nColIni, aLinRes[1], nColIni,, "-2" )	
				oPrint:Line( nAuxLIni , nColFin, aLinRes[1], nColFin,, "-2" )	
				oPrint:Line( aLinRes[1] , nColIni, aLinRes[1], nColFin,, "-2" )					
			EndIf 
			
			If nTipo == 2
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso seja solicitada a impressao dos Termos³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nImprime == 3		
					R111TerAbEn( "E" )	
				EndIf	        			    
			EndIf
								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Finaliza a Impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:EndPage()  
			
			If nTipo == 1
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Realiza a impressao dos termos de Abertura e Encerramento³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nCtPg > nQtdFeix   
				   	
					nCtPg := 1
								
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso seja solicitada a impressao dos Termos³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nImprime == 3 
						R111TerAbEn( "E" ) 
					EndIf			
				EndIf			 	                 					
			EndIf
	Else                    
		If lVazio
			MsgInfo( STR0020 )		//"Não foram encontradas registros com os parâmetros Informados."
		EndIf                                                                               
		
		lVazio := .T.
	EndIf  
Else     
    
	If nTipo == 1
		              
		R111TerAbEn( "A" )
		R111TerAbEn( "E" )
		
		lProcess := .T. 
	EndIf        
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finalizo o TRB criado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cArq)->( DbCloseArea() ) 	
EndIf

aRet[nTipo] := lProcess

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fecho arquivo Temporario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cArqRes)->( DbCloseArea() )  

nFolha += 1  
	    
Return ( aRet )

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FEstruTrb

Realiza a Criacao dos Arquivos de Trabalho que serao utilizados posteriormente
no desenvolvimento do Relatorio, sao criados 2 arquivos, o primeiro eh utilizado
na emissao do Corpo da Apuracao de ICMS, ja o segundo eh realizado para aglutinar
os valores que serao impressos no Resumo.

@Param 	    nTipo - Tipo de Arquivo que deve ser criado (1 = Movimento, 2 = Resumo )

@Retorno 	cArq  - Variavel com o Nome da tabela Temporaria Efetivamete Criada 

@author Rodrigo Aguilar
@since 10/12/2012
@version 1.0
/*/  
//------------------------------------------------------------------------------------
Static Function FEstruTrb( nTipo  )
                    
Local cNomArq       := " "
Local cIndice	  	:= " "   
Local cInd1         := " "   

Local cAlias	  	:= "TRB"
Local aStru		  	:= {} 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Criacao da Tabela para o Movimento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo == 1
	aAdd( aStru,{ cAlias + "_TIPMOV", "C",	001, 0 } )
	aAdd( aStru,{ cAlias + "_CONTAB", "C",	060, 0 } )
	aAdd( aStru,{ cAlias + "_FISCAL", "C",	060, 0 } )
	aAdd( aStru,{ cAlias + "_ESTADO", "C",	060, 0 } )
	aAdd( aStru,{ cAlias + "_VCONT" , "N",	018, 2 } )
	aAdd( aStru,{ cAlias + "_BASE"  , "N",	018, 4 } )
	aAdd( aStru,{ cAlias + "_IMPCRD", "N",	018, 4 } )       
	aAdd( aStru,{ cAlias + "_ISENTR", "N",	018, 4 } )
	aAdd( aStru,{ cAlias + "_OUTRAS", "N",	018, 4 } )
	
	cArq	:=	'TRB'  
	cNomArq	:=	CriaTrab( aStru )  		
	dbUseArea( .T., __LocalDriver, cNomArq, cArq ) 
								
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criando Indices Necessarios para a utilizacao da tabela temporaria³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIndice := "TRB_TIPMOV+TRB_ESTADO"
	cInd1	:=	CriaTrab( aStru )  		
	IndRegua( cArq, cInd1, cIndice )             									   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Criacao da Tabela para o Resumo da Apuracao de ICMS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else

	aAdd( aStru,{ cAlias + "_CHVNF" , "C",	TamSx3("C2U_ID")[1], 4 } )  
	aAdd( aStru,{ cAlias + "_TIPAJU", "C",	001, 0 } )
	aAdd( aStru,{ cAlias + "_CODAJU", "C",	060, 0 } )
	aAdd( aStru,{ cAlias + "_DESAJU", "C",	300, 0 } )
	aAdd( aStru,{ cAlias + "_VALOR" , "N",	018, 4 } )  
	aAdd( aStru,{ cAlias + "_SDIMP" , "N",	018, 4 } )  	
	aAdd( aStru,{ cAlias + "_ECIMP" , "N",	018, 4 } )  	
	aAdd( aStru,{ cAlias + "_CRANT" , "N",	018, 4 } )  
	aAdd( aStru,{ cAlias + "_SDOAPU", "N",	018, 4 } )  
	aAdd( aStru,{ cAlias + "_TOTREC", "N",	018, 4 } )  
	aAdd( aStru,{ cAlias + "_CRESEG", "N",	018, 4 } )  
			
	cArqRes	:=	'RES'  
	cNomArq	:=	CriaTrab( aStru )  		
	dbUseArea( .T., __LocalDriver, cNomArq, cArqRes ) 
		   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criando Indices Necessarios para a utilizacao da tabela temporaria³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cIndice := "TRB_TIPAJU+TRB_CODAJU"
	cInd1	:=	CriaTrab( aStru )  		
	IndRegua( cArqRes, cInd1, cIndice )             	
													
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} FCarrTrb

Esta Funcao Realiza a carga das Tabelas Temporarias criadas de acordo
com os retornos das Querys

@Param 	cAliasQry  - Alias da Query com informacoes do Corpo da
                     Apuracao de ICMS
		cAliasRes  - Alias da Query com informacoes do Resumo da
					 Apuracao de ICMS
		nTipo      - Tipo da Apuracao (1 = ICMS PROPRIO / 2 = ICMS / ST )

@Retorno ( Nil )

@author Rodrigo Aguilar
@since 10/12/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Static Function FCarrTrb ( cAliasQry, cAliasRes, nTipo )    

Local cTipMov := ""  
Local cCodAju := ""
Local cDesAju := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Primeiro realizo a Gravacao dos Valores do Corpo da Apuracao   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())
While (cAliasQry)->(!Eof())
    		   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cancela execucao do Relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Interrupcao( @lAbortPrint )
		Exit
	Endif		  		
		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se se trata de uma Entrada ou uma Saida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Left( Alltrim( (cAliasQry)->C0Y_CODIGO ), 1 ) $ '5,6,7'     	
		cTipMov  := "S"		
	ElseIf Left( Alltrim( (cAliasQry)->C0Y_CODIGO ), 1 ) $ '1,2,3'  	
		cTipMov := "E"		
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ICMS Proprio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTipo == 1
					        								
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravo as Informacoes na Temporaria³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Reclock( cArq, .T. )   		
			(cArq)->TRB_CONTAB   := (cAliasQry)->C1O_CODIGO 
			(cArq)->TRB_FISCAL   := (cAliasQry)->C0Y_CODIGO
			(cArq)->TRB_VCONT    := (cAliasQry)->C6Z_VLCONT
			(cArq)->TRB_BASE     := (cAliasQry)->C6Z_BASE
			(cArq)->TRB_IMPCRD   := (cAliasQry)->C6Z_IMPCRD
			(cArq)->TRB_ISENTR   := (cAliasQry)->C6Z_ISENNT
			(cArq)->TRB_OUTRAS   := (cAliasQry)->C6Z_OUTROS
			(cArq)->TRB_TIPMOV   := cTipMov
		(cArq)->( MsUnlock() )			 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ICMS ST     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	Else
		
		If (cArq)->(!DbSeek( cTipMov + (cAliasQry)->C09_UF) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gravo as Informacoes na Temporaria³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock( cArq, .T. )   		
				(cArq)->TRB_ESTADO   := (cAliasQry)->C09_UF
				(cArq)->TRB_BASE     := (cAliasQry)->C7A_BASE
				(cArq)->TRB_IMPCRD   := (cAliasQry)->C7A_IMPCRD
				(cArq)->TRB_ISENTR   := (cAliasQry)->C7A_ISENNT
				(cArq)->TRB_OUTRAS   := (cAliasQry)->C7A_OUTROS 
				(cArq)->TRB_TIPMOV   := cTipMov
			(cArq)->( MsUnlock() )			 	
		Else
			Reclock( cArq, .F. )   		
				(cArq)->TRB_BASE     += (cAliasQry)->C7A_BASE
				(cArq)->TRB_IMPCRD   += (cAliasQry)->C7A_IMPCRD
				(cArq)->TRB_ISENTR   += (cAliasQry)->C7A_ISENNT
				(cArq)->TRB_OUTRAS   += (cAliasQry)->C7A_OUTROS 
			(cArq)->( MsUnlock() )			 			
		EndIf
	EndIf
						
	(cAliasQry)->( DbSkip() ) 					 			      
 EndDo          
(cAliasQry)->(DbCloseArea())	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Resumo da Apuracao de ICMS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAliasRes)
(cAliasRes)->(DbGoTop())
While (cAliasRes)->(!Eof())
        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Guardo o Codigo de Ajuste para posterior filtro na minha³
	//³tabela temporaria                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cCodAju := SubStr( (cAliasRes)->C1A_CODIGO, 4, 1 )
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ICMS Proprio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ		    
    If nTipo == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a busca do campo MEMO atraves do retorno do RECNO ³
		//³da tabela C2C na query                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDesAju  := " "
		If (cAliasRes)->REC > 0      
			DbSelectArea("C2T")
			C2T->( MsGoto( (cAliasRes)->REC ) )
			cDesAju  := C2T->C2T_AJUCOM         
			DbSelectArea(cAliasRes)
		EndIf   
		
		If Empty( cDesAju )
			cDesAju := (cAliasRes)->C1A_DESCRI
		EndIf   
					                   	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravo Valores do Resumo da Apuracao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    RecLock( cArqRes, .T. )
			(cArqRes)->TRB_CHVNF  := (cAliasRes)->C2S_ID
			(cArqRes)->TRB_TIPAJU := cCodAju
			(cArqRes)->TRB_CODAJU := (cAliasRes)->C1A_CODIGO
			(cArqRes)->TRB_DESAJU := cDesAju
			(cArqRes)->TRB_VALOR  := (cAliasRes)->C2T_VLRAJU 
			(cArqRes)->TRB_SDIMP  := (cAliasRes)->C2S_TOTDEB
			(cArqRes)->TRB_ECIMP  := (cAliasRes)->C2S_TOTCRE
			(cArqRes)->TRB_CRANT  := (cAliasRes)->C2S_CREANT 
			(cArqRes)->TRB_SDOAPU := (cAliasRes)->C2S_SDOAPU
			(cArqRes)->TRB_TOTREC := (cAliasRes)->C2S_TOTREC
			(cArqRes)->TRB_CRESEG := (cAliasRes)->C2S_CRESEG							
		(cArqRes)->( MsUnlock() )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ICMS ST     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ		
  	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a busca do campo MEMO atraves do retorno do RECNO ³
		//³da tabela C2C na query                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDesAju  := " "
		If (cAliasRes)->REC > 0      
			DbSelectArea("C3K")
			C3K->( MsGoto( (cAliasRes)->REC ) )
			cDesAju  := C3K->C3K_AJUCOM         
			DbSelectArea(cAliasRes)
		EndIf   
		
		If Empty( cDesAju )
			cDesAju := (cAliasRes)->C1A_DESCRI
		EndIf 
			                   	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gravo Valores do Resumo da Apuracao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    RecLock( cArqRes, .T. )
			(cArqRes)->TRB_CHVNF  := (cAliasRes)->C3J_ID
			(cArqRes)->TRB_TIPAJU := cCodAju
			(cArqRes)->TRB_CODAJU := (cAliasRes)->C1A_CODIGO
			(cArqRes)->TRB_DESAJU := cDesAju
			(cArqRes)->TRB_VALOR  := (cAliasRes)->C3K_VLRAJU     
			(cArqRes)->TRB_CRANT  := (cAliasRes)->C3J_CREANT 
			(cArqRes)->TRB_SDOAPU := (cAliasRes)->C3J_SDODEV
			(cArqRes)->TRB_TOTREC := (cAliasRes)->C3J_VLRREC
			(cArqRes)->TRB_CRESEG := (cAliasRes)->C3J_CRDTRA							
		(cArqRes)->( MsUnlock() )     
    EndIf                         
    
    (cAliasRes)->( DbSkip() )

EndDo          
(cAliasRes)->(DbCloseArea())	
		
Return ( Nil )		               

//-------------------------------------------------------------------
/*/{Protheus.doc} R111QPag

Esta Funcao realiza a Quebra de Pagina e Impressao dos Layouts para o 
corpo da Apuracao de ICMS

@Param 		aLin    -> Array das referencias de Impressao do Relatorio
			nLin    -> Variavel de Armazenamento da Linha atual de Impressao
			cTipMov -> Indica se deve ser impresso o Layout de entrada ou o de Saida
			lTotal  -> Variavel de Controle de Totalizadores para que se defina se o
					   mesmo deve ou nao ser impresso 
			nLayout -> Layout para Impressao
			aDatas  -> Data Inicial e Final de Processamento do Relatorio
	         nTipo   -> Tipo de Apuracao ( 1 - ICMS PROPRIO / 2 - ICMS ST )

@Retorno ( Nil )

@author Rodrigo Aguilar
@since 10/12/2012
@version 1.0
/*/  
//-------------------------------------------------------------------              
Static Function R111QPag( aLin, nLin, cTipMov, lTotal, nLayout, aDatas, nTipo )

Local cFunc := "" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deve ser declarada como Private pois ao se executar a Macro Execucao,³
//³variaveis locais nao sao visualizadas pela rotina                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nLay    := 0 
Private nTipoAp := nTipo   

Default nTipo := 1
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Qual Layout Devera ser Impresso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipMov == "E"
	cFunc := "R111LayEnt"
Else
	cFunc := "R111LaySai"
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guardo o Layout que foi solicitado para a Impressao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLay := nLayout
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para seja criada uma nova pagina e impresso o cabecalho³
//³do relatorio                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLin == 0 .Or. ( nLin >= nAuxLFin ) 
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso ja exista linhas de Impressao seignifica que deve-se realizar³
	//³a finalizacao da pagina                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 0	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso nao seja Totalizador e o Layout seja 2 realizo a emissao do layout,      ³
		//³este tratamento eh para o momento onde ira ser impresso o SubCabcalho de Saida³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lTotal .And. nLayout == 2	
				
			nLinFin := ( nLin + 20 )
			aLin := &( cFunc + "( nLay, nTipoAp )" )
			
			If Len( aLin ) > 0
				nLin := aLin[1][1]
			EndIf			
			
		EndIf           
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Neste momento realiza-se a borda do relatorio, como o tamanho do mesmo eh        ³
		//³dinamico de acordo com a quantidade de registros que eh processado, realizo neste³
		//³momento a criacao da borda  utilizando sempre a ultima linha de impressao        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		oPrint:Line( nAuxLIni, nColIni, nLinFin, nColIni,, "-2" )	 
		oPrint:Line( nAuxLIni, nColFin, nLinFin, nColFin,, "-2" )	 
		oPrint:Line( nLinFin , nColIni, nLinFin, nColFin,, "-2" )				
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Finalizo a Pagina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:EndPage() 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a impressao dos termos de Abertura e Encerramento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nCtPg > nQtdFeix   
		   	
			nCtPg := 1
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso seja solicitada a impressao dos Termos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nImprime == 3 
				R111TerAbEn( "E" ) 
				R111TerAbEn( "A" )
			EndIf			
		EndIf			
								
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totalizador de Pagina³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nFolha += 1  
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seto as Variaveis para os valores Iniciais de Impressao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLinIni  := 20
		nLinFin  := 780 
		                    
		nLinImp  := nLinIni
		nColImp  := nColIni  
			
		nLin := 0    		
	EndIf   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia a Pagina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:StartPage()
	nCtPg += 1
				    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta Cabecalho Principal do relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLin := R111ImpCab(  aDatas, nTipo ) 
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a impresso do Layout passado por Parametro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lTotal
	   aLin := &( cFunc + "( 1, nTipoAp )" )
	Else  		
		aLin := &( cFunc + "( nLay, nTipoAp )" )
	EndIf                              
	
	nLin := aLin[1][1]
Else	    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja um totalizador³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTotal                   	    	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe quantidade de linhas disponiveis para impressao dos ³
		//³totalizadores                                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If nLin < ( nAuxLFin - 60 )  	    		                             				    		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aumenta o tamanho da linha final do relatorio³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If nLayout == 2
				nLinFin := ( nLin + 20 )      				
			EndIf
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executo o Layout Solicitado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aLin    := &( cFunc + "( nLay, nTipoAp )" )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se existem valores no array para atualizar a variavel nLin³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Len( aLin ) > 0    			
				nLin := aLin[1][1] 				
			EndIf     					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso nao caiba a impressao dos totalizadores na pagina atual,³
		//³realizo a quebra da pagina                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Else             
		
			nLin := nAuxLFin
			R111QPag( @aLin, @nLin, cTipMov, lTotal, nLayout, aDatas, nTipo )			
			
			If Len( aLin ) > 0   			
				nLin := aLin[1][1]  				
			EndIf	 					
		EndIf     		
	EndIf    	
EndIf                     

Return ( Nil )

//---------------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} R111ImpCab   

Esta Funcao realiza a Impressao do Cabecalho do Relatorio, independente se esta sendo impresso o corpo ou o resumo
da apuracao, EM TODAS AS PAGINAS eh obrigatoria a impressao do cabecalho

@Param		aDatas   -> Data Inicial e Final de Processamento do Relatorio
	        nTipo   -> Tipo de Apuracao ( 1 - ICMS PROPRIO / 2 - ICMS ST )
			         
@Retorno 	aLCRet   -> Retorna a Linha e Coluna onde deverao ser impressas as informacoes 

@Author Rodrigo Aguilar
@Since 13/12/2012
@Version 1.0

/*/  
//----------------------------------------------------------------------------------------------------------------------------
Static Function R111ImpCab( aDatas, nTipo )

Local cPag     := StrZero( nFolha, 6 )
Local nPerc01  := 0.10
     
Local aLCRet  := {}                   
		 	                	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza-se o Calculo Para Montar o Box onde sera impresso ³
//³o cabecalho                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLinFin  := ( nAuxLFin * nPerc01 )
oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )	 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Armazeno os valores esperados pela chamada da Funcao para³
//³continuar a Impressao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aLCRet, { ( nLinFin + 10 ) , ( nColIni + 2 )  } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realizo a Impressao do Cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLinImp += 10
nColImp += 10

If nTipo == 1 
	oPrint:Say( nLinImp, nColImp, STR0021, oArial06N )//"REGISTRO DE APURAÇÃO DO ICMS"
Else
	oPrint:Say( nLinImp, nColImp, STR0022, oArial06N )//"REGISTRO DE APURAÇÃO DO ICMS / SUBSTITUIÇÃO TRIBUTÁRIA"
EndIf

nLinImp += 15
oPrint:Say( nLinImp, nColImp, STR0023, oArial06N )//"FIRMA:"
oPrint:Say( nLinImp, nColImp + 25, SM0->M0_NOMECOM, oArial06 )

nLinImp += 15
oPrint:Say( nLinImp, nColImp, STR0024 , oArial06N )//"INSC.EST.:"
oPrint:Say( nLinImp, nColImp + 35, SM0->M0_INSC, oArial06 )

nColImp += 180
oPrint:Say( nLinImp, nColImp, STR0025, oArial06N ) 	 //"CGC(MF):"
oPrint:Say( nLinImp, nColImp + 35, Transform( SM0->M0_CGC, "@R 99.999.999/9999-99" ) , oArial06 ) 	                                                   

nLinImp += 15
oPrint:Say( nLinImp, ( nColImp - 180 ), STR0026, oArial06N )//"FOLHA:"
oPrint:Say( nLinImp, ( nColImp - 155 ), cPag, oArial06 )

oPrint:Say( nLinImp, nColImp, STR0027, oArial06N ) 	//"MÊS OU PERÍODO/ANO: "
oPrint:Say( nLinImp, nColImp + 70, aDatas[1][3], oArial06 ) 	                                                   
		
Return ( aLCRet )		    	

//---------------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} R111LayEnt   

Esta Funcao Realiza a Impressao do Layout de Entrada, como o Layout eh redimensionado de acordo com a Quantidade de informacoes
que sao impressas nao existem valores fixos nas linhas e colunas 

ATENCAO ->  Nao utilizei laco de repeticao para a criacao das linhas / colunas visando agilizar as futuras
            possiveis Manutencoes na Rotina

@Param		nTipoImp -> O Layout de entrada foi dividido em 6 Grupos, este parametro define qual o grupo de 
					    impressao que deve ser impresso
         	nTipo   -> Tipo de Apuracao ( 1 - ICMS PROPRIO / 2 - ICMS ST )					    
			         
@Retorno 	aLCRet   -> Retorna a Linha e Coluna onde deverao ser impressas as informacoes 

@Author Rodrigo Aguilar
@Since 05/12/2012
@Version 1.0

/*/  
//----------------------------------------------------------------------------------------------------------------------------
Static Function R111LayEnt( nTipoImp, nTipo )

Local nColAux := 0                         
Local nAux    := 0    

Local nPerc02 := 0.02   
Local nPerc03 := 0.04
     
Local aLCRet  := {}         

Local nTamCol := ( nColFin / 6 )           

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a impressao dos Layouts do Relatorio de Entrada de acordo³
//³com o tipo solicitado na chamada da Funcao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipoImp == 1  	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao do Box e das Colunas da primeira parte do ³
	//³Relatorio de Entrada                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc02 )
	oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )	  
	
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" )                                                                                                                          
	
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 ) ), ( nColAux + 2 ), STR0028, oArial06 ) //"ENTRADAS"
	
	nColAux += ( nTamCol / 2 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	
	nColAux += ( ( nTamCol / 2 ) + ( nTamCol * 2 ) )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" )      
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao dos Titulos das Colunas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nAux    := nLinFin
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc02 )
	oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )	  
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColIni + 2 ), STR0029, oArial06 ) 	 //"CODIFICAÇÃO"               
	
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0030, oArial06 ) //"VALORES"
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0031, oArial06 ) //"ICMS - VALORES FISCAIS"	                
	    
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc02 )
	oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )	   
	
	nColAux := ( ( nTamCol / 2 ) + 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	
	nColAux += ( ( nTamCol / 2 ) - 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0032, oArial06 ) //"CONTÁBEIS"	                
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0033, oArial06 ) 	//"OPERAÇÕES COM CRÉDITO DO IMPOSTO"                
	
	nColAux += ( nTamCol * 2 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0034, oArial06 ) //"OPERAÇÕES SEM CRÉDITO DO IMPOSTO"	                
	
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc03 )
	oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )	   	
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColIni + 2 ), STR0035, oArial06 )//"CONTÁBIL"
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( nColIni + 2 )  } )
		
	nColAux := ( ( nTamCol / 2 ) + 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0036, oArial06 ) //"FISCAL"	                
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( nColAux + 2 ) } )
	
	nColAux += ( ( nTamCol / 2 ) - 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( nColAux - 15 ) } )	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                      
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0037, oArial06 ) //"BASE DE CÁLCULO"	                
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( ( nColAux + 2 ) - 15 ) } )
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                               
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0038, oArial06 ) //"IMPOSTO CREDITADO"	                
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( ( nColAux + 2 ) - 15 ) } )
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                                 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0039, oArial06 ) //"ISENTAS OU NÃO - TRIBUTADAS"	                
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( ( nColAux + 2 ) - 15 ) } )
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                                
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0040, oArial06 )//"OUTRAS" 	                
	nLinIni := nLinFin

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( ( nColAux + 2 ) - 15 ) } )	
		
ElseIf nTipoImp == 2  
	                  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao do Box onde as Informacoes foram Impressas,     ³
	//³neste momento ja sabemos quantas linhas foram impressas, assim posso³
	//³realizar a criacao do BOX                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Line( nLinFin, nColIni, nLinFin, nColFin, , "-2" ) 
	             
	nColAux := ( ( nTamCol / 2 ) + 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	
	nColAux += ( ( nTamCol / 2 ) - 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	
ElseIf nTipoImp == 3 
		                                     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento realizo a Impressao dos Subtotais de Entrada ³
	//³para Dentro do Mesmo Estado                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc03 )  
	
	If nTipo == 1
		oPrint:SayAlign( ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) - 3, ( nColIni + 2  ), STR0041, oArial06, 100, 100, , 0 ) //"(1.00)" 	                
		oPrint:SayAlign( ( ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 7 ), ( nColIni + 2 ), STR0042, oArial06, 100, 100, , 0 ) //"SUBTOTAIS ENTRADAS"	                
		oPrint:SayAlign( ( ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 17 ), ( nColIni + 2 ), STR0043, oArial06, 100, 100 , , 0 )//"DO ESTADO"
	EndIf
	
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )	
	
	nColAux += nTamCol
 	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )	
		
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )	
		
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )	
		
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )	
    
	nLinIni := nLinFin
	
	oPrint:Line( nLinFin, nColIni, nLinFin, nColFin, , "-2" )	       
  	           
ElseIf nTipoImp == 4
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento realizo a Impressao dos Subtotais de Entrada ³
	//³para Fora do Estado                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc03 )
	
	If nTipo == 1
		oPrint:SayAlign( ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) - 3, ( nColIni + 2 ), STR0044, oArial06, 100, 100 ,, 0 ) //"(2.00)"	                
		oPrint:SayAlign( ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 7, ( nColIni + 2 ), STR0045, oArial06, 100, 100 ,,0 ) //"DE OUTROS"	                
		oPrint:SayAlign( ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 17, ( nColIni + 2 ), STR0046, oArial06, 100, 100 ,, 0 ) //"ESTADOS" 	                	   	                                                                                                                	                                                                                                                 	                                                                                                               
	EndIf
	
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } ) 
		
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } ) 
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } ) 
	
	nColAux += nTamCol                                                                       
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } ) 
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } ) 
		
	nLinIni := nLinFin
	
	oPrint:Line( nLinFin, nColIni, nLinFin, nColFin, , "-2" )	 
		    
ElseIf nTipoImp == 5	
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento realizo a Impressao dos Subtotais de Entrada ³
	//³para Fora do Pais                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinFin += ( nAuxLFin * nPerc03 )
	
	If nTipo == 1
		oPrint:SayAlign( ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) - 3, ( nColIni + 2 ), STR0047, oArial06, 100, 100 ,, 0 ) //"(3.00)"	                
		oPrint:SayAlign( ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 7, ( nColIni + 2 ), STR0048, oArial06, 100, 100 ,, 0 ) //"DO EXTERIOR"	                
	EndIf
	
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } ) 	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } ) 
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } ) 	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } ) 	
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } ) 	
	
	nLinIni := nLinFin
	    
	oPrint:Line( nLinFin, nColIni, nLinFin, nColFin, , "-2" )	 
    
ElseIf nTipoImp == 6	
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste Momento realizo a Impressao dos Totalizadores Gerais de³
	//³Entrada                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinFin += ( nAuxLFin * nPerc02 )

	oPrint:SayAlign( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColIni + 2 ), STR0049, oArial06, 100, 100 ,, 0 ) //"TOTAIS"	                 	                                                                                                               
	
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux - 15 ) } ) 
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux - 15 ) } ) 
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                       

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux - 15 ) } ) 	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                       

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux - 15 ) } ) 	
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                       

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux - 15 ) } ) 	
	
EndIf

Return ( aLCRet )  

//---------------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} R111LaySai   

Esta Funcao Realiza a Impressao do Layout de Saida, como o Layout eh redimensionado de acordo com a Quantidade de informacoes
que sao impressas nao existem valores fixos nas linhas e colunas 

ATENCAO ->  Nao utilizei laco de repeticao para a criacao das linhas / colunas visando agilizar as futuras
            possiveis Manutencoes na Rotina    

@Param		nTipoImp -> O Layout de entrada foi dividido em 6 Grupos, este parametro define qual o grupo de 
					    impressao que deve ser impresso, onde "0" representa o cabecalho e "6" o totalizador de Saidas
         	nTipo   -> Tipo de Apuracao ( 1 - ICMS PROPRIO / 2 - ICMS ST )					    
			         
@Retorno 	aLCRet   -> Retorna a Linha e Coluna onde deverao ser impressas as informacoes 

@Author Rodrigo Aguilar
@Since 05/12/2012
@Version 1.0

/*/  
//----------------------------------------------------------------------------------------------------------------------------
Static Function R111LaySai( nTipoImp, nTipo )

Local nColAux := 0  
Local nPerc02 := 0.02    
Local nPerc03 := 0.04                   
     
Local aLCRet  := {}         

Local nTamCol := ( nColFin / 6 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a impressao dos Layouts do Relatorio de Saidas de acordo ³
//³com o tipo solicitado na chamada da Funcao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipoImp == 1
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao das linhas e Colunas do Inicio do Layout³
	//³de Saida                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc03 )
	oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )
	
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0092, oArial06 ) 	//"SAÍDAS"                 	                                                                                                               
	
	nColAux += ( nTamCol / 2 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" )          
	
	nColAux += ( ( nTamCol / 2 ) + ( nTamCol * 2 ) )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" )          	   	                                                                                                               
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao dos Titulos das Colunas do Relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc02 )
	oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )	   	  
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColIni + 2 ), STR0029, oArial06 ) 	//"CODIFICAÇÃO"                 	                                                                                                              
	
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0030, oArial06 ) //"VALORES"	                 	                                                                                                               
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" )                          
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0031, oArial06 ) //"ICMS - VALORES FISCAIS" 
	
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc02 )
	oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )	   
	
	nColAux := ( ( nTamCol / 2 ) + 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	
	nColAux += ( ( nTamCol / 2 ) - 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0032, oArial06 ) //"CONTÁBEIS"	                 	                                                                                                               
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0093, oArial06 )//"OPERAÇÕES COM DÉBITO DO IMPOSTO"
	
	nColAux += ( nTamCol * 2 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	  
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0094, oArial06 )  //"OPERAÇÕES SEM DÉBITO DO IMPOSTO"
	
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc03 )
	oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )	   	
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColIni + 2 ), STR0035, oArial06 ) //"CONTÁBIL"	                
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( nColIni + 2 )  } )
	
	nColAux := ( ( nTamCol / 2 ) + 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0036, oArial06 ) 	//"FISCAL"                

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( ( nColAux + 2 ) ) } )
	
	nColAux += ( ( nTamCol / 2 ) - 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( ( nColAux + 2 ) - 15 ) } )
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                      
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0037, oArial06 ) //"BASE DE CÁLCULO"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( ( nColAux + 2 ) - 15 ) } )	                
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                               
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0095, oArial06 )//"IMPOSTO DEBITADO"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( ( nColAux + 2 ) - 15 ) } ) 	                
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                                 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0039, oArial06 ) //"ISENTAS OU NÃO - TRIBUTADAS"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( ( nColAux + 2 ) - 15 ) } )	                
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                                
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 2 ), STR0040, oArial06 ) //"OUTRAS"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinFin + 10 ) , ( ( nColAux + 2 ) - 15 ) } )	                
	
ElseIf nTipoImp == 2
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao do Box onde as Informacoes foram Impressas,     ³
	//³neste momento ja sabemos quantas linhas foram impressas, assim posso³
	//³realizar a criacao do BOX                                           ³        
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	oPrint:Line( nLinFin, nColIni, nLinFin, nColFin,, "-2" ) 
	             
	nColAux := ( ( nTamCol / 2 ) + 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 
	
	nColAux += ( ( nTamCol / 2 ) - 25 )
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	 	
    
	Aadd( aLCRet, { ( nLinFin + 10 ) } ) 
ElseIf nTipoImp == 3 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento realizo a Impressao dos Subtotais de Saida   ³
	//³para Dentro do Mesmo Estado                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc03 )  
	
	If nTipoAp == 1
		oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 3 )) - 3, ( nColIni + 2 ), STR0096, oArial06 ) //	"(5.00)"
		oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 3 )) + 7, ( nColIni + 2 ), STR0097, oArial06 ) //"SUBTOTAIS SAIDAS"	                
		oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 3 )) + 17, ( nColIni + 2 ), STR0098, oArial06 ) //"PARA O ESTADO"	                	   	                                                                                                               
	EndIf
	
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" )  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )	
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )		
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                            
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )	
	
	nLinIni := nLinFin
	
	oPrint:Line( nLinFin, nColIni, nLinFin, nColFin, , "-2" )	
		
ElseIf nTipoImp == 4
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento realizo a Impressao dos Subtotais de Saida   ³
	//³para Fora do Mesmo Estado                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	nLinFin += ( nAuxLFin * nPerc03 )
	
	If nTipo == 1
		oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 3 )) - 3, ( nColIni + 2 ), STR0099, oArial06 ) 	 //"(6.00)"               
		oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 3 )) + 7, ( nColIni + 2 ), STR0100, oArial06 ) 	 //"PARA OUTROS"               
		oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 3 )) + 17, ( nColIni + 2 ), STR0101, oArial06 ) //"ESTADOS"	                	   	                                                                                                                	                                                                                                                 	                                                                                                               
	EndIf
	
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )		
	
	nColAux += nTamCol                                                                         
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                               

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )		
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                                

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )		
	
	nColAux += nTamCol                                                                         
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                               

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )		
	
	nLinIni := nLinFin
			
	oPrint:Line( nLinFin, nColIni, nLinFin, nColFin, , "-2" )	
	
ElseIf nTipoImp == 5     

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste momento realizo a Impressao dos Subtotais de Saida   ³
	//³para Fora do Pais                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	
	nLinFin += ( nAuxLFin * nPerc03 )
	
	If nTipo == 1
		oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 3 )) - 3, ( nColIni + 2 ), STR0102, oArial06 )//"(7.00)" 	                
		oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 3 )) + 7, ( nColIni + 2 ), STR0103, oArial06 )//"PARA O" 	                
		oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 3 )) + 17, ( nColIni + 2 ), STR0104, oArial06 )//"EXTERIOR" 	                
	EndIf
	
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )	
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 7 )) + 10 , ( nColAux - 15 ) } )
	
	nLinIni := nLinFin
    	
	oPrint:Line( nLinFin, nColIni, nLinFin, nColFin, , "-2" )	
    
ElseIf nTipoImp == 6 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Neste Momento realizo a Impressao do Totalizador geral de Saida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinIni := nLinFin
	nLinFin += ( nAuxLFin * nPerc02 ) 
	oPrint:SayAlign( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColIni + 2 ), STR0049, oArial06, 100, 100 ,, 0 ) //"TOTAIS"	                 	                                                                                                               	
		
	nColAux := nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux - 15 ) } ) 
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux - 15 ) } ) 
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	                       

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux - 15 ) } ) 
	
	nColAux += nTamCol
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" ) 	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux - 15 ) } ) 
	
	nColAux += nTamCol 
	oPrint:Line( nLinIni, nColAux, nLinFin, nColAux, , "-2" )     	      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravo Valor da Linha e Coluna para Continuar a Impressao das³
	//³informacoes abaixo do Titulo                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aLCRet, { ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux - 15 ) } ) 
	
EndIf


Return ( aLCRet )


//--------------------------------------------------------------------------------------------------
/*{Protheus.doc} R111Resumo   

Esta Funcao Realiza a Impressao do Layout do Resumo da Apuracao de ICMS
   
@Param	 nTipoImp -> Define Qual o Layout Que deve ser Impresso         

@Retorno ( Nil )

@Author Rodrigo Aguilar
@Since 05/12/2012
@Version 1.0

/*/  
//--------------------------------------------------------------------------------------------------
Static Function R111Resumo( nTipoImp ) 

Local nPerc02 := 0.02    
Local nPerc03 := 0.04                           
Local nPerc05 := 0.05 
Local nPerc06 := 0.65                	

If nTipoImp == 1
    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao dos Boxes e dos titulos das Colunas para³
	//³posteriormente serem impressas as informacoes (DEBITO)      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinIni  := nLinFin
	nLinFin += ( nAuxLFin * nPerc02 )
	oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )	              
	
	nColAux := ( nColIni + ( nColFin * nPerc05 ) ) 
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" ) 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 3 ), STR0050, oArial06 ) //"DÉBITO DO IMPOSTO"
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³No Array aLinRes sao armazenados os valores de Linhas e Coluna³
	//³para posterior impressao das informacoes de Resumo            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLinRes[2] := ( nColAux + 3 ) 
	
	nColAux += ( nColIni + ( nColFin * nPerc06 ) ) 
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" ) 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 3 ), STR0051, oArial06 ) //"VALORES"
    	
	nColAux    := ( nColIni + ( nColFin * nPerc05 ) ) 
		
	nLinIni  := nLinFin
	nLinFin += ( nAuxLFin * nPerc03 )	
	
	nColAux += ( nColIni + ( nColFin * nPerc06 ) ) 
	
	oPrint:Say( ( nLinIni + 7 ), ( nColAux + 3 ), STR0052, oArial06 ) 	 //"COLUNA AUXILIAR"                	                
	oPrint:Line( ( nLinIni + 10 ), nColAux, ( nLinIni + 10 ), nColFin, ,"-2" )	              

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³No Array aLinRes sao armazenados os valores de Linhas e Coluna³
	//³para posterior impressao das informacoes de Resumo            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	aLinRes[3] := ( nColAux - 37 )
			
	nColAux += ( ( nColFin - nColAux ) / 2 )
	oPrint:Say( ( nLinIni + 7 ), ( nColAux + 3 ), STR0053, oArial06 ) //"SOMAS"	                 	                	
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³No Array aLinRes sao armazenados os valores de Linhas e Coluna³
	//³para posterior impressao das informacoes de Resumo            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aLinRes[1] := ( nLinIni + 20 )		                              
	aLinRes[4] := ( nColAux - 37 )
		
ElseIf nTipoImp == 2
    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apos a Impressao dos Valores de Debitos realizamos a cricacao dos ³
	//³Boxes e a impressao da coluna D E B I T O                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinFin :=( nLinIni + ( ( aLinRes[1] - nLinIni ) / 2 ))        		
	nColAux := ( aLinRes[2] - 3 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico se cabe a impressao de "DEBITO" na pagina atual ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If nLinFin < ( nAuxLFin - 60 )
		
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0054, oArial06 )//"D"
		
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0055, oArial06 )//"É"
	
	 	nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0056, oArial06 )//"B"
		
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0057, oArial06 )//"I"
	
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0058, oArial06 )//"T"
		
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0059, oArial06 )	//"O"
				
		nLinFin += 10
		
		If nLinFin < aLinRes[1]
			nLinFin := 	aLinRes[1]
		EndIf
	Else
		nLinFin := aLinRes[1]
	EndIf
		
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" )          
	
	nColAux := ( aLinRes[3] + 37 )
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" )
	
	nColAux := ( aLinRes[4] + 37 )
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" )		
		
	oPrint:Line( nLinFin , nColIni, nLinFin, nColFin, , "-2" )	
			
ElseIf nTipoImp == 3                                               

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao dos Boxes e dos titulos das Colunas para³
	//³posteriormente serem impressas as informacoes (CREDITO)     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinIni  := nLinFin                                                                
	nLinFin += ( nAuxLFin * nPerc02 )
	oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )
	
	nColAux := ( nColIni + ( nColFin * nPerc05 ) )        
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" ) 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 3 ), STR0060, oArial06 )//"CRÉDITO DO IMPOSTO"
   
	aLinRes[1] := ( nLinFin + 20 )		

ElseIf nTipoImp == 4         

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apos a Impressao dos Valores de Debitos realizamos a cricacao dos ³
	//³Boxes e a impressao da coluna C R E D I T O                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	nLinFin :=( nLinIni + ( ( aLinRes[1] - nLinIni ) / 2 ))        		
	nColAux := ( aLinRes[2] - 3 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico se cabe a impressao de "CREDITO" na pagina atual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If nLinFin < ( nAuxLFin - 60 )
		
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0061, oArial06 )//"C"
		
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0062, oArial06 )//"R"
	
	 	nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0063, oArial06 )//"É"
		
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0064, oArial06 )//"D"
	
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0065, oArial06 )//"I"
		
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0066, oArial06 )//"T"
	
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0067, oArial06 )//"O"
					
		nLinFin += 10
		
		If nLinFin < aLinRes[1]
			nLinFin := 	aLinRes[1]
		EndIf
	Else
		nLinFin := aLinRes[1]
	EndIf
		
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" )          
			
	nColAux := ( aLinRes[3] + 37 )
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" )
	
	nColAux := ( aLinRes[4] + 37 )
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" )		
			
	oPrint:Line( nLinFin , nColIni, nLinFin, nColFin, , "-2" )	
	
ElseIf nTipoImp == 5                          
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Impressao dos Boxes e dos titulos das Colunas para³
	//³posteriormente serem impressas as informacoes (SALDO)       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinIni  := nLinFin
	nLinFin += ( nAuxLFin * nPerc02 )
	oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )	              
	
	nColAux := ( nColIni + ( nColFin * nPerc05 ) ) 
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" ) 
	oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), ( nColAux + 3 ), STR0068, oArial06 )//"APURAÇÃO DO SALDO"
	
	aLinRes[1] := ( nLinFin + 20 )
	
ElseIf nTipoImp == 6    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Apos a Impressao dos Valores de Debitos realizamos a cricacao dos ³
	//³Boxes e a impressao da coluna S A L D O                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                          
	nLinFin :=( nLinIni + ( ( aLinRes[1] - nLinIni ) / 2 ))        		
	nColAux := ( aLinRes[2] - 3 )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico se cabe a impressao de "SALDO" na pagina atual³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLinFin < ( nAuxLFin - 60 )
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0069, oArial06 )//"S"
		
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0070, oArial06 )//"A"
	
	 	nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0071, oArial06 )//"L"
		
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0072, oArial06 )//"D"
	
		nLinFin += 10
		oPrint:Say( nLinFin, ( nColIni + ( ( nColAux - nColIni ) / 2 ) ), STR0073, oArial06 )//"O"
						
		nLinFin += 10	
		If nLinFin < aLinRes[1]
			nLinFin := 	aLinRes[1]
		EndIf
	Else	
		nLinFin := aLinRes[1]
	EndIf
		
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" )          
			
	nColAux := ( aLinRes[3] + 37 )
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" )
	
	nColAux := ( aLinRes[4] + 37 )
	oPrint:Line( nLinIni , nColAux, nLinFin, nColAux, , "-2" )		
			
	oPrint:Line( nLinFin , nColIni, nLinFin, nColFin, , "-2" )	
	
ElseIf nTipoImp == 7    
	
	nLinIni  := nLinFin
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico se cabe a impressao de "DEBITO" na pagina atual ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If ( aLinRes[1] + 70 ) < nAuxLFin 

		nLinFin += ( nAuxLFin * nPerc02 )    				
		oPrint:Box( nLinIni, nColIni, nLinFin, nColFin, "-2" )	              
		
		nColAux := ( ( ( nColFin - nColIni ) / 2 ) - 40 ) 
		oPrint:Say( ( nLinIni + ( ( nLinFin - nLinIni ) / 2 )), nColAux , STR0074, oArial06 )//"INFORMAÇÕES COMPLEMENTARES"
		
		nLinFin += 10		
		
		nColAux := ( ( ( nColFin - nColIni ) / 3 ) - 80 ) 
		oPrint:Say( nLinFin, nColAux , STR0075, oArial06 )//"GUIAS DE RECOLHIMENTO"
	
		nColAux := ( nColFin - 160 )
		oPrint:Say( nLinFin, nColAux , STR0076, oArial06 )//"GUIA DE INFORMACAO"
		
		nLinFin += 20				
		
		oPrint:Say( nLinFin, ( nColIni + 5 ) , STR0077, oArial06 )//"NÚMERO"
		aLinRes[2] := ( nColIni + 5 )
		
		oPrint:Say( nLinFin, ( nColIni + 85 ) , STR0078, oArial06 )//"DATA"
		aLinRes[3] := ( nColIni + 85 )
		
		oPrint:Say( nLinFin, ( nColIni + 155 ) , STR0079, oArial06 )//"VALOR"
		aLinRes[4] := ( nColIni - 175 )
		
		oPrint:Say( nLinFin, ( nColIni + 205 ) , STR0080, oArial06 )//"ORGÃO ARRECADADOR"
		aLinRes[5]:= ( nColIni + 205 )
		
		oPrint:Say( nLinFin, ( nColIni + 350 ) , STR0081, oArial06 )//"DATA ENTREGA"
		aLinRes[6]:= ( nColIni + 350 )
		
		oPrint:Say( nLinFin, ( nColIni + 420 ) , STR0082, oArial06 )//"LOCAL DE ENTREGA ( BANCO / REPARTIÇAO )"
		aLinRes[7] := ( nColIni + 420 )
		
		aLinRes[1] := ( nLinFin + 20 )	
	Else
		aLinRes[1] += 70
		lSomLin    := .T.
	EndIf
	
EndIf

Return ( Nil )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} R111TerAbEn   

Prepara a Impressao dos Termos de Abertura e encerramento
         
@Retorno ( Nil )

@Author Rodrigo Aguilar
@Since 14/12/2012
@Version 1.0

/*/  
//--------------------------------------------------------------------------------------------------
Static function R111TerAbEn( cTipoTerm )   

Local cTermo     := ""
Local cParam     := "" 
          
Local aDriver := ReadDriver() 

If cTipoTerm == "A"
	cTermo := "TAFP9AB.TRM"          
	cParam := "MV_TAFP9AB"                   
Else
	cTermo := "TAFP9EN.TRM"
	cParam := "MV_TAFP9EN"	
EndIf
	
oPrint:StartPage()
nCtPg += 1
	
cTermoAbEn := GetNewPar( cParam, cTermo )

If Empty( cTermoAbEn )
	cTermoAbEn := cTermo
EndIf
                                            	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a Funcao que realiza a Impressao do Termo de Abertura e         ³
//³encerramento, o quarto parametro se trata de uma Quebra realizada     ³
//³na impressao do termo, como a impressao eh sempre em formato "retrato"³
//³eu passo sempre o adriver[3], caso contrario passariamos o adriver[4] ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R111GTerm( cTermoAbEn, cPerg, aDriver[3] )

oPrint:EndPage()  

Return ( Nil )   

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} R111GTerm   

Funcao responsavel por buscar as informacoes que serao impressas no Termo de Abertura e 
Encerramento

@Param		cArq    -> Termo de Abertura e Encerramento que deve ser impresso
			cPerg   -> Grupo de Perguntas utilizado na impressao do Relatorio
			cDriver -> Define a Impressao como Paisagem
         
@Retorno ( Nil )

@Author Rodrigo Aguilar
@Since 14/12/2012
@Version 1.0

/*/  
//--------------------------------------------------------------------------------------------------
Static Function R111GTerm( cArq, cPerg, cDriver )

Local cSvAlias:=Alias(), aVariaveis:={},i,uConteudo,cConteudo

aadd(aVariaveis,{"VAR_IXB",If(!(Type('VAR_IXB')=='U'),VAR_IXB,'')})

DbSelectArea("SM0")
For i:=1 to FCount()	
	If FieldName(i)=="M0_NOME"
		Loop
	ElseIf FieldName(i)=="M0_CGC"
		AADD(aVariaveis,{FieldName(i),Transform(FieldGet(i),"@R 99.999.999/9999-99")})
	ElseIf FieldName(i)=="M0_INSC"
		AADD(aVariaveis,{FieldName(i),AllTrim(InscrEst())})		
	ElseIf FieldName(i)=="M0_DTRE"
	   AADD(aVariaveis,{FieldName(i),Dtoc(FieldGet(i))})
	Else
		AADD(aVariaveis,{FieldName(i),AllTrim(FieldGet(i))})
	Endif
Next

DbSelectArea("SX1")
MsSeek( Padr( cPerg , Len( X1_GRUPO ) , ' ' ) + "01" )
While !Eof() .And. SX1->X1_GRUPO  == padr( cPerg , Len( X1_GRUPO ) , ' ' )
	
	uConteudo:=&(X1_VAR01)
	If Valtype(uConteudo)=="N"
		cConteudo:=Alltrim(Str(uConteudo))
	Else
		If Valtype(uConteudo)=="C"
			cConteudo:=Alltrim(uConteudo)
		Else
			cConteudo:=uConteudo
		EndIf
	Endif		
	AADD(aVariaveis,{Rtrim(Upper(X1_VAR01)),cConteudo})
	DbSkip()
	
EndDo

If AliasIndic( "CVB" )
	dbSelectArea( "CVB" )
	CVB->(MsSeek( xFilial( "CVB" ) ))
	For i:=1 to FCount()
		If FieldName(i)=="CVB_CGC"
			AADD(aVariaveis,{FieldName(i),Transform(FieldGet(i),"@R 99.999.999/9999-99")})
		ElseIf FieldName(i)=="CVB_CPF"
			AADD(aVariaveis,{FieldName(i),Transform(FieldGet(i),"@R 999.999.999-99")})
		Else
			AADD(aVariaveis,{FieldName(i),FieldGet(i)})
		Endif
	Next
EndIf               

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao de variaveis especificas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aVariaveis,{"M_DIA",StrZero(Day(dDataBase),2)})
AADD(aVariaveis,{"M_MES",MesExtenso()})
AADD(aVariaveis,{"M_ANO",StrZero(Year(dDataBase),4)})


ImpTerm( cArq, aVariaveis, &cDriver )
	 
    
Return ( Nil )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ImpTerm   

Realiza a Impressao dos Termos de Abertura e Encerramento
         
@Param		cArquivo  -> Termo de Abertura e Encerramento que deve ser impresso
			aVariavel -> Array com dados para Impressao
			cImpCtrl  -> Define a Impressao como Paisagem
         
@Retorno ( Nil )

@Author Rodrigo Aguilar
@Since 14/12/2012
@Version 1.0

/*/  
//--------------------------------------------------------------------------------------------------
Static Function ImpTerm( cArquivo, aVariavel, cImpCtrl )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cTermo:="", aTermo:={""},i:=1, j:=1, nTamTerm:=0, aParametros:={},;
	  nLinTermo:=0, nColTermo:=0

Local cAcentos:="€ú\‡ú\ú\"+chr(65533)+"ú\…ú\†ú\„ú\ ú\"+chr(65533)+"ú\ˆú\Šú\‚ú\¡ú\“ú\”ú\•ú\¢ú\£ú",;
	  cAcSubst:="C,\c,\A~\A'\a`\a~\a~\a'\E'\e^\e`\e'\i'\o^\o~\o`\o'\U'",;
	  nPosAc:=0

Local	cAux	:=	"", cAux2	:=	"", nY := 0
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se arquivo existe                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cArquivo <> Nil .And. ".DOC" $ Upper(cArquivo) .And. File(cArquivo)
	TermoViaWord(cArquivo)	
	Return 
Endif			

If Empty( cArquivo ) .Or. !File( cArquivo )
	Return 
Endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega arquivo                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTermo:= Memoread(cArquivo)

nTamTerm:=Len(cTermo)
i:=1
j:=1

While i<=nTamTerm
    If Substr(cTermo,i,2) # CHR(13)+CHR(10)
        If Substr(cTermo,i,1)#";"
            nPosAc:=AT(Subst(cTermo,i,1),cAcentos)
            If nPosAc>0
                aTermo[j]:=aTermo[j]+Substr(cAcSubst,nPosAc,2)
            Else
                If Substr(cTermo,i,1)==Chr(K_TAB)
                    aTermo[j]:=aTermo[j]+Space(8)
                Else
                    aTermo[j]:=aTermo[j]+Substr(cTermo,i,1)
                Endif
            Endif
        Else
            AADD(aTermo,"")
            j++
        Endif
	Else 	
		AADD(aTermo,"")
        i++
        j++
	Endif
	i++
End
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Substitui variaveis                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nTamTerm:=Len(aTermo)

nNumPar:=0
aEval(aVariavel,{ |x| IIf(!Empty(x[1]),nNumPar:=nNumPar+1,)})

For i:=1 to nTamTerm
	For j:=1 to nNumPar
		cTipo:=Valtype(aVariavel[j,2])
		Do Case
			Case cTipo=="N"
				cValor:=LTrim(Str(aVariavel[j,2]))
			Case cTipo=="D"
				cValor:=DtoC(aVariavel[j,2])
			Case cTipo=="L"
				cValor:=IIF(aVariavel[j,2],"SIM","NAO")
			Case cTipo=="C"
				cValor:=aVariavel[j,2]
		EndCase	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento para substituir exatamente o campo requerido, pois estava     ³
		//³   ocorrendo de existir um campo _CPF e _CPFRES na mesma tabela e        ³
		//³   quando ele iria procurar o _CPF para substituir, alterava onde estava ³
		//³   o _CPFRES.                                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If At(aVariavel[j,1], aTermo[i])>0
			cAux	:=	SubStr(aTermo[i],At(aVariavel[j,1], aTermo[i]))
			cAux2	:=	""
			For nY := 1 To Len(cAux)
				If IsAlpha(SubStr(cAux,nY,1)) .Or. SubStr(cAux,nY,1)$"_1234567890"
					cAux2 += SubStr(cAux,nY,1)
				Else
					Exit
				EndIf
			Next nY
			
			If cAux2==aVariavel[j,1]
				aTermo[i]:=StrTran(aTermo[i],aVariavel[j,1],cValor)
			EndIf
		EndIf
	Next
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime termo                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nLinTermo:=0
nColTermo:=10
                           
//oPrint:SayAlign( nLinTermo, nColTermo, cImpCtrl, oArial06, 100, 100 , , 0 )

For i:=1 to nTamTerm
	j:=1
	While j<=Len(aTermo[i])	
		If j<Len(aTermo[i]) .and. Substr(aTermo[i],j,2)$cAcSubst
			oPrint:SayAlign( nLinTermo, nColTermo, Substr(aTermo[i],j,1), oArial06, 100, 100 , , 0 )
			oPrint:SayAlign( nLinTermo, nColTermo, Substr(aTermo[i],j+1,1), oArial06, 100, 100 , , 0 )
			nColTermo+=4 ; j++
		Else                                                     
			oPrint:SayAlign( nLinTermo, nColTermo, Substr(aTermo[i],j,1), oArial06, 100, 100 , , 0 )
			nColTermo+=4
		Endif
		j++
	End
	nColTermo:=0
	nLinTermo+=15
Next

Return ( Nil )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} R111TratDat   

Realiza o tratamento dos periodos informados nos parametros de emissao do relatorio
         
@Param 	cMes 	 -> Mes de Apuracao a ser Impresso
		cAno 	 -> Ano da Apuracao a ser Impresso
		nTpApur  -> Tipo de Apuracao escolhida pelo usuario
		nPeriodo ->	Periodo da Apuracao    
		
Return aDatas -> Array Com as Datas de Inicio e Fim de processamento do Relatorio

@Author Rodrigo Aguilar
@Since 18/12/2012
@Version 1.0

/*/  
//--------------------------------------------------------------------------------------------------
Static Function R111TratDat( cMes, cAno, nTpApur, nPeriodo )    

Local aDatas    := {}
Local lCont     := .T.    
Local dDataIni  := CToD( "  /  /    ")    
Local dDataFin  := CToD( "  /  /    ")
Local cPeriodo := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realizo Tratamento para verificar se foi informado o Mes e Ano de geracao  ³
//³do relatorio, para as apuracoes do tipo Semestral e Anual nao eh necessario³
//³informar o Mes, apenas o ano de geracao                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( cAno ) .Or. ( Empty( cMes ) .And. !( nTpApur == 4 .Or. nTpApur == 5 ) ) 
	lCont := .F.
EndIf

If lCont       
	
	//ÚÄÄÄÄÄÄ¿
	//³Mensal³
	//ÀÄÄÄÄÄÄÙ
	If nTpApur == 1                        
			
		dDataini := CToD( "01" + "/" + cMes + "/" + cAno )
		dDataFin := LastDay( dDataIni, 0 )
		cPeriodo := MesExtenso( Month( dDataini ), 2 ) + " / " + StrZero( Year( dDataini ), 4 )	 
		
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Quinzenal³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	ElseIf nTpApur == 2		                                        
	        
		If nPeriodo == 1
			dDataIni := CToD( "01" + "/" + cMes + "/" + cAno )
			dDataFin := CToD( "15" + "/" + cMes + "/" + cAno )
			cPeriodo := STR0083 + MesExtenso( Month( dDataini ), 2 ) + " / " + StrZero( Year( dDataini ), 4 )		//"1° Quinzena - "
		ElseIf nPeriodo == 2 
			dDataIni := CToD( "16" + "/" + cMes + "/" + cAno )
			dDataFin := LastDay( dDataIni, 0 )
			cPeriodo := STR0084 + MesExtenso( Month( dDataini ), 2 ) + " / " + StrZero( Year( dDataini ), 4 )		//"2° Quinzena - "
		Else
			lCont := .F.	
		EndIf         
		
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Decendial³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	ElseIf nTpApur == 3		

		If nPeriodo == 1
			dDataIni := CToD( "01" + "/" + cMes + "/" + cAno )
			dDataFin := CToD( "10" + "/" + cMes + "/" + cAno )	
			cPeriodo := STR0085 + MesExtenso( Month( dDataini ), 2 ) + " / " + StrZero( Year( dDataini ), 4 )		//"1° Decêndio - "
		ElseIf nPeriodo == 2 
			dDataIni := CToD( "11" + "/" + cMes + "/" + cAno )
			dDataFin := CToD( "20" + "/" + cMes + "/" + cAno )
			cPeriodo := STR0086 + MesExtenso( Month( dDataini ), 2 ) + " / " + StrZero( Year( dDataini ), 4 )		//"2° Decêndio - "
		ElseIf nPeriodo == 3
			dDataIni := CToD( "21" + "/" + cMes + "/" + cAno )
			dDataFin := LastDay( dDataIni, 0 )        
			cPeriodo := STR0087 + MesExtenso( Month( dDataini ), 2 ) + " / " + StrZero( Year( dDataini ), 4 )		//"3° Decêndio - "
		ElseIf nPeriodo == 4
			dDataIni := CToD( "01" + "/" + cMes + "/" + cAno )
			dDataFin := CToD( "20" + "/" + cMes + "/" + cAno )
			cPeriodo := STR0088 + MesExtenso( Month( dDataini ), 2 ) + " / " + StrZero( Year( dDataini ), 4 )		//"20 Primeiros Dias - "
		Else		
			lCont := .F.	
		EndIf              
		
	//ÚÄÄÄÄÄÄÄÄÄ¿
	//³Semestral³
	//ÀÄÄÄÄÄÄÄÄÄÙ
	ElseIf nTpApur == 4					                       
		
		If nPeriodo == 1
			dDataIni := CToD( "01/01/" + cAno )
			dDataFin := LastDay( CToD( "01/06/" + cAno ), 0 ) 
			cPeriodo := STR0089 + StrZero( Year( dDataini ), 4 )		//"1° Semestre / "
		ElseIf nPeriodo == 2
			dDataIni := CToD( "01/07/" + cAno )
			dDataFin := LastDay( CToD( "01/12/" + cAno ), 0 ) 
			cPeriodo := STR0090 + StrZero( Year( dDataini ), 4 )		//"2° Semestre / "
		Else
			lCont := .F.	
		EndIf               
			
	//ÚÄÄÄÄÄ¿
	//³Anual³
	//ÀÄÄÄÄÄÙ                                              
	ElseIf nTpApur == 5                                   
	
		dDataIni := CToD( "01/01/" + cAno )
		dDataFin := LastDay( CToD( "01/12/" + cAno ), 0 )
		cPeriodo := STR0091 + StrZero( Year( dDataini ), 4 )		 //"Anual / "
												
    EndIf               
    
    If lCont
		aAdd( aDatas, { dDataIni, dDataFin, cPeriodo } )
	EndIf
    
EndIf               

Return ( aDatas )

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} R111QRes   

Esta Funcao realiza a Quebra do Resumo da Apuracao de ICMS
         
@Param 	nLinAtu	 -> Linha Atual de Impressao
		aDatas   -> Data Inicial e Final de Processamento do Relatorio
		
Return ( Nil )

@Author Rodrigo Aguilar
@Since 18/12/2012
@Version 1.0

/*/  
//--------------------------------------------------------------------------------------------------
Static Function R111QRes( nLinAtu,  aDatas, nTipo )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Box para a Pagina corrente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:Line( nAuxLIni , nColIni, nLinAtu, nColIni,, "-2" )	
oPrint:Line( nAuxLIni , nColFin, nLinAtu, nColFin,, "-2" )	
oPrint:Line( nLinAtu  , nColIni, nLinAtu, nColFin,, "-2" )		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finaliza a Pagina Atual³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:EndPage()    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a impressao dos termos de Abertura e Encerramento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCtPg > nQtdFeix   
   	
	nCtPg := 1
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja solicitada a impressao dos Termos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImprime == 3 
		R111TerAbEn( "E" ) 
		R111TerAbEn( "A" )
	EndIf			
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somo 1 na Variavel de Controle de Folha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nFolha += 1
		 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia Uma Nova Pagina de Impressao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:StartPage() 
nCtPg += 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zero a Linha de Impressao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aLinRes[1] := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zero os valores para a impressao de uma nova pagina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLinIni  := 20
nLinFin  := 780
                    
nLinImp  := nLinIni
nColImp  := nColIni  
	
nLin := 0  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Impressao do Cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
R111ImpCab( aDatas, nTipo )

Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} R111BGNRE

Funcao Posiciona na tabela C2U para verificar se existe docuemnto de arrecadacao
para a apuracao que esta sendo processada

@Param cChave -> ID da Apuracao para busca na tabela C2U
       
@Return lRet  -> Informa se encontrou GNREs para a Apuracao

@author Rodrigo Aguilar 
@since 17/12/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Static Function R111BGNRE( cChave, nTipo )        

Local lRet := .F.

DbSelectArea("C0R")
C0R->(DbSetOrder(6))

If nTipo == 1
	DbSelectArea("C2U")
	C2U->(DbSetOrder(1))
	If C2U->( MsSeek( xFilial("C2U") + cChave ) )
		lRet := .T.
	EndIf
Else
	DbSelectArea("C3L")
	C3L->(DbSetOrder(1))
	If C3L->( MsSeek( xFilial("C3L") + cChave ) )
		lRet := .T.
	EndIf
EndIf

Return ( lRet )    

//-------------------------------------------------------------------
/*/{Protheus.doc} R111QryPrc

Realiza a Query Principal do Relatorio de Apuracao de ICMS

@Param cAliasQry - Alias da Query  
       aDatas    - Datas de Filtro da Query
       nTipo     - Tipo de Apuracao ( 1 - ICMS PROPRIO / 2 - ICMS/ST ) 
       
@Return ( Nil )       

@author Rodrigo Aguilar 
@since 07/12/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Static Function R111QryPrc( cAliasQry, aDatas, nTipo )      

Local cWhere  := ""                          
Local dDtIni  := DToS( aDatas[1][1] )
Local dDtFin  := DToS( aDatas[1][2] )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ICMS Proprio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo == 1	
	cWhere += "%C2S.C2S_DTINI = '" + dDtIni  + "' AND C2S.C2S_DTFIN = '" + dDtFin + "' "
	cWhere += " AND C2S.C2S_TIPAPU = '0' %"    
	
	
	BeginSql Alias cAliasQry   
	
		SELECT 
			C1O.C1O_CODIGO, C0Y.C0Y_CODIGO, C6Z.C6Z_VLCONT,
			C6Z.C6Z_BASE, C6Z.C6Z_IMPCRD, C6Z.C6Z_ISENNT, C6Z.C6Z_OUTROS 
		FROM 
			%Table:C6Z% C6Z
			LEFT JOIN %Table:C2S% C2S ON ( C2S.C2S_FILIAL = %xFilial:C2S% AND C2S.C2S_ID = C6Z.C6Z_ID AND C2S.%NotDel% )
			LEFT JOIN %Table:C0Y% C0Y ON ( C0Y.C0Y_FILIAL = %xFilial:C0Y% AND C0Y.C0Y_ID = C6Z.C6Z_CFOP AND C0Y.%NotDel% )	
			LEFT JOIN %Table:C1O% C1O ON ( C1O.C1O_FILIAL = %xFilial:C1O% AND C1O_ID = C6Z.C6Z_CODCTA AND C1O.%NotDel% )
		WHERE                                  
			%Exp:cWhere%
			AND C6Z.C6Z_FILIAL = %xFilial:C6Z%	
			AND C6Z.%NotDel% 		
	  	ORDER BY
	  		C1O.C1O_CODIGO, C0Y.C0Y_CODIGO  		
	EndSql	                                     
//ÚÄÄÄÄÄÄÄ¿
//³ICMS ST³
//ÀÄÄÄÄÄÄÄÙ
Else
	cWhere += "%C3J.C3J_DTINI = '" + dDtIni  + "' AND C3J.C3J_DTFIN = '" + dDtFin + "' %"  	
	
	BeginSql Alias cAliasQry   
	
		SELECT 
			C09.C09_UF, C0Y.C0Y_CODIGO, SUM(C7A.C7A_BASE) C7A_BASE, SUM(C7A.C7A_IMPCRD) C7A_IMPCRD, MAX(C7A.C7A_ISENNT) C7A_ISENNT, MAX(C7A.C7A_OUTROS) C7A_OUTROS 
		FROM 
			%Table:C7A% C7A
			LEFT JOIN %Table:C3J% C3J ON ( C3J.C3J_FILIAL = %xFilial:C3J% AND C3J.C3J_ID = C7A.C7A_ID AND C3J.%NotDel% )
			LEFT JOIN %Table:C09% C09 ON ( C09.C09_FILIAL = %xFilial:C09% AND C09.C09_ID = C7A.C7A_ESTADO AND C09.%NotDel% )	
			LEFT JOIN %Table:C0Y% C0Y ON ( C0Y.C0Y_FILIAL = %xFilial:C0Y% AND C0Y.C0Y_ID = C7A.C7A_CFOP AND C0Y.%NotDel% )	
		WHERE                                  
			%Exp:cWhere%
			AND C7A.C7A_FILIAL = %xFilial:C7A%	
			AND C7A.%NotDel%
		GROUP BY
			C09_UF, C0Y.C0Y_CODIGO  		
	  	ORDER BY
			C09.C09_UF
	EndSql	   
EndIf
                
DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())

Return ( Nil )    

//-------------------------------------------------------------------
/*/{Protheus.doc} R111QryRes

Realiza a Query referente ao Resumo da Apuracao de ICMS

@Param cAliasQry - Alias da Query 
       aDatas    - Datas de Filtro da Query  
       nTipo     - Tipo de Apuracao ( 1 - ICMS PROPRIO / 2 - ICMS/ST ) 
       
@Return ( Nil )       

@author Rodrigo Aguilar 
@since 17/12/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Static Function R111QryRes( cAliasRes, aDatas, nTipo )      

Local cWhere  := ""  
Local dDtIni  := DToS( aDatas[1][1] )
Local dDtFin  := DToS( aDatas[1][2] )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ICMS Proprio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nTipo == 1	
	cWhere += "%C2S.C2S_DTINI = '" + dDtIni + "' AND C2S.C2S_DTFIN = '" + dDtFin + "' "
	cWhere += " AND C2S.C2S_TIPAPU = '0' %"    
	
	BeginSql Alias cAliasRes   
	
		SELECT 
			C1A.C1A_CODIGO, C1A.C1A_DESCRI, C2T.C2T_VLRAJU, C2T.R_E_C_N_O_ REC, C2S.C2S_ID, C2S.C2S_TOTCRE, 
			C2S.C2S_CREANT, C2S.C2S_TOTDEB, C2S.C2S_SDOAPU, C2S.C2S_TOTREC, C2S.C2S_CRESEG 
		FROM 
			%Table:C2S% C2S
			LEFT JOIN %Table:C2T% C2T ON ( C2T.C2T_FILIAL =  %xFilial:C2T%  AND C2T.C2T_ID = C2S.C2S_ID AND C2T.%NotDel%   ) 
			LEFT JOIN %Table:C1A% C1A ON ( C1A.C1A_FILIAL =  %xFilial:C1A%  AND C1A.C1A_ID = C2T.C2T_CODAJU AND C1A.%NotDel% )		
		WHERE
			%Exp:cWhere%
			AND C2S.C2S_FILIAL = %xFilial:C2S%		 
			AND C2S.%NotDel% 		                       
		ORDER BY
			C2T.C2T_CODAJU, C2T.C2T_VLRAJU
	 		
	EndSql  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ICMS ST     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ	 
Else
	cWhere += "%C3J.C3J_DTINI = '" + dDtIni  + "' AND C3J.C3J_DTFIN = '" + dDtFin + "' %"  	
	
	BeginSql Alias cAliasRes   
	
		SELECT 
			C1A.C1A_CODIGO, C1A.C1A_DESCRI, C3K.C3K_VLRAJU, C3K.R_E_C_N_O_ REC, C3J.C3J_ID, C3J_CREANT, C3J_SDODEV, C3J_VLRREC, C3J_CRDTRA						
		FROM 
			%Table:C3J% C3J
			LEFT JOIN %Table:C3K% C3K ON ( C3K.C3K_FILIAL =  %xFilial:C3K%  AND C3K.C3K_ID = C3J.C3J_ID AND C3K.%NotDel%   ) 
			LEFT JOIN %Table:C1A% C1A ON ( C1A.C1A_FILIAL =  %xFilial:C1A%  AND C1A.C1A_ID = C3K.C3K_CODAJU AND C1A.%NotDel% )		
		WHERE
			%Exp:cWhere%
			AND C3J.C3J_FILIAL = %xFilial:C3J%		 
			AND C3J.%NotDel% 		                       
		ORDER BY
			C3K.C3K_CODAJU
	EndSql   	
EndIf
                
DbSelectArea(cAliasRes)
(cAliasRes)->(DbGoTop())

Return ( Nil )