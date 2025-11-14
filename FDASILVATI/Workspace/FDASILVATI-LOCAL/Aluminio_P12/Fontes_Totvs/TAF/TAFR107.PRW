#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TAFR107.CH"

#DEFINE IMP_SPOOL 	2
#Define cPicture 	"@E 999,999,999,999,999.99"
#Define cCodTICM 	"02/03/04/17"   
#Define cCodTIPI 	"05" 
#Define oArial06	TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
#Define oArial09N	TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR107   ºAutor  ³Danilo L. Zanaga    º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßß ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TAFR107()

Local cAliasQry :=  GetNextAlias()
Local cAlsQryEnt :=  GetNextAlias() 
Local nPrintType := 0
Local nLocal     := 0
Local aDevice    := {} 
Local cAlias	  := ""
Local cIndice	  := "" 
Local cTitulo	 := STR0001 //"LIVRO_SAIDA_P2"
Local cArq2	:=	''
Local nFil		 := 0
Local cFil		 := ""
Local aLisFil	 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis Necessarias quando utilizado o Objeto FwPrintsetup() que define as opcoes³
//³necessarias para a emissao do relatorio                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cSession   := GetPrinterSession()
Local cDevice    := GetProfString( cSession, "PRINTTYPE", "SPOOL", .T. )
Local nFlags     := PD_ISTOTVSPRINTER+PD_DISABLEORIENTATION+PD_DISABLEPAPERSIZE+PD_DISABLEPREVIEW 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel para criacao do Objeto FwPrintsetup()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oSetup     := Nil   

Private Nomeprog     := "TAFR107"                   
Private cPerg 		 := "TAFR107" 
Private oPrint	     := FWMSPrinter():New( cTitulo, IMP_SPOOL , .F., , .T., , oSetup ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define os Tipos de Impressao validos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aDevice,"DISCO") 
AADD(aDevice,"SPOOL") 
AADD(aDevice,"EMAIL") 
AADD(aDevice,"EXCEL") 
AADD(aDevice,"HTML" ) 
AADD(aDevice,"PDF"  ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza as configuracoes necessarias para a impressao da GNRE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPrintType := aScan(aDevice,{|x| x == cDevice }) 
nLocal     := If(GetProfString(cSession,"LOCAL","SERVER",.T.)=="SERVER",1,2 )                                                                                                                                                                                                                         

oSetup := FWPrintSetup():New(nFlags, "P2")
oSetup:SetUserParms( {|| Pergunte(cPerg, .T.) } ) 
oSetup:SetPropert(PD_PRINTTYPE   , nPrintType)
oSetup:SetPropert(PD_ORIENTATION , 2) 
oSetup:SetPropert(PD_DESTINATION , nLocal)
oSetup:SetPropert(PD_MARGIN      , {60,60,60,60})
oSetup:SetPropert(PD_PAPERSIZE   , 2) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Confirmando a tela de Configuracao eu inicio a Impressao do Relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oSetup:Activate() == PD_OK                		 			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso o Usuario nao tenha acionado o botao de parametros realizo a inicializacao³
	//³das variavies MV_ neste momento                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte( cPerg, .F. )

	cArq := CriaTRB(@cArq2)
	//Seleciona filiais
	If MV_PAR13 == 1   
		aLisFil  :=	xFunTelaFil(.T.)
		If Empty(aLisFil)
			MsgAlert(OemToAnsi(STR0008))	//"Nenhuma filial foi selecionada para o processamento. Será considerada a filial corrente."
		EndIf		
	EndIf       
	cFil := FWGETCODFILIAL
	If Len(aLisFil)>0 .And. !FWModeAccess( 'C20' , 3 ) == 'C'        
		For nFil := 1 To Len(aLisFil)
			If (aLisFil[nFil,1]) // Existe e esta marcada
			   	SM0->(DbSeek (cEmpAnt+aLisFil[nFil,2], .T.))
				cFilAnt := FWGETCODFILIAL
				xFunQryPrn( @cAliasQry, "S", "P2" ) //Retorna a query
		    	AddTrb(@cAliasQry,@cArq)
		    	if MV_PAR15 == 1
		    		xFunQryPrn( @cAlsQryEnt , "E", "P2" ) //Retorna a query
		    		AddTrb( @cAlsQryEnt , @cArq )
		    	endif
		    EndIf
		Next nFil
	Else
		xFunQryPrn( @cAliasQry, "S", "P2" ) //Retorna a query
		AddTrb(@cAliasQry,@cArq)
		if MV_PAR15 == 1
    		xFunQryPrn( @cAlsQryEnt , "E", "P2" ) //Retorna a query
    		AddTrb( @cAlsQryEnt , @cArq )
    	endif
	EndIf
   	SM0->(DbSeek (cEmpAnt+cFil, .T.))
	cFilAnt := FWGETCODFILIAL
   	R107Fonte(cAliasQry,oSetup) // Inicializa o relatorio mesmo que a query nao retorne nada, pois ainda preciso imprimir as paginas sem movimento			
Else
	MsgInfo( STR0002 )//"Relatório cancelado pelo usuário."  
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R107Fonte ºAutor  ³Microsiga           º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function R107Fonte(cAliasQry,oSetup)

Private cTitulo     := STR0003//"LIVRO REGISTRO DE SAIDAS - RS - MODELO P2"						

Private nLin        := 60            

MsgRun(STR0004,"",{|| CursorWait(), R107IMP(oSetup,cArq) ,CursorArrow()}) //"Gerando Relatorio, Aguarde."

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R107IMP   ºAutor  ³Microsiga           º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R107IMP(oSetup,cArq)

Local nX		  := 0
Local nY		  := 0 
Local nTamCodPar  := 0    
Local nTamCodCtb  := 0
Local cCod		  := ""
Local cDia		  := ""
Local cQuery	  := ""
Local aTransp	  := {{0,0,0,0,.F.},{0,0,0,0,.F.},{0,0,0,0,.F.}}	
Local aTotDia	  := {{0,0,0,0,.F.},{0,0,0,0,.F.},{0,0,0,0,.F.}}	
Local aTotPer	  := {{0,0,0,0,.F.},{0,0,0,0,.F.},{0,0,0,0,.F.}}
Local aUF	      := {} 
Local aUFNC    := {}  //incluso por Roberto R. Mezzalira - 18/11/14 - total por estado para nao contribuinte
Local cContrib   := "  "	//incluso por Roberto R. Mezzalira - 18/11/14 - identifica se e contrinuite ou  nao contribuinte
Local aValCFOP	  := {} 
Local aStru		  := {} 
Local cAlias	  := ""
Local cIndice	  := "" 
Local cChvNota	  := ""	 
Local cObs 		  := " " 
Local lFiscal	  := .T.
Local nLinObs     := 0    

PRIVATE nPag		:= 1

PRIVATE dDtIni		:= DTOS(mv_par01)
PRIVATE dDtFim		:= DTOS(mv_par02)
PRIVATE nImpTerm 	:= mv_par03  
PRIVATE cLivro		:= mv_par04 
PRIVATE nPagIni		:= mv_par05 
PRIVATE nPagAnt	    := IIf(nImpTerm<>2,mv_par05,1)
PRIVATE nQtFeixe	:= mv_par06
PRIVATE lReiniPg	:= (mv_par07==1)
PRIVATE lTotDia		:= (mv_par08==1)
PRIVATE lTotMes   	:= (mv_par09==1)
PRIVATE lLacuna 	:= (mv_par10==1)
PRIVATE lLisIsenta  := (mv_par11==1)
PRIVATE lLisEstOri 	:= (mv_par12==1)
PRIVATE nTipoMov 	:= 1
PRIVATE lAbortPrint	:=.F.	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao do objeto grafico  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:lServer := oSetup:GetProperty(PD_DESTINATION)==AMB_SERVER                      
//Formato da impressao -> Retrato
oPrint:SetResolution(75)
oPrint:SetLandscape()       
oPrint:SetPaperSize(DMPAPER_A4)
oPrint:SetMargin(60,60,60,60)

//oPrint:SetLandscape()

// ----------------------------------------------
// Define saida de impressão
// ----------------------------------------------
If oSetup:GetProperty(PD_PRINTTYPE) == IMP_SPOOL
	oPrint:nDevice := IMP_SPOOL
	// ----------------------------------------------
	// Salva impressora selecionada
	// ----------------------------------------------
	WriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)  //fabio
	oPrint:cPrinter := oSetup:aOptions[PD_VALUETYPE]
ElseIf oSetup:GetProperty(PD_PRINTTYPE) == IMP_PDF
	oPrint:nDevice := IMP_PDF
	// ----------------------------------------------
	// Define para salvar o PDF
	// ----------------------------------------------
	oPrint:cPathPDF := oSetup:aOptions[PD_VALUETYPE]
Endif 


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime somente os termos de abertura e encerramento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nImpTerm == 2
	xFunTerIni( "S" )
	xFunTerEnc( "S" )
	oPrint:Preview()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se no período informado houve movimentacoes,³
	//³se nao houve, imprime pagina com a mensagem:       ³
	//³"NAO HOUVE MOVIMENTO"                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArq)
	IF (cArq)->(EOF())
		
		xFunTerIni( "S" )
		nLin := 345
		xFunLayout(1,@nPag,"P2",,,nLin)
		
		oPrint:SayAlign( nLin,250,STR0005,oArial09N,100,100,,0)//"********************************* NÃO HOUVE MOVIMENTO *********************************"
					
		(cArq)->(DBCloseArea())
		
		oPrint:EndPage()
		
		xFunTerEnc("S")
		oPrint:Preview()
	
		Return
	ENDIF

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Indica se deve imprimir o termo de abertura do relatorio.³
	//³Quebrando pelo numero de paginas por Feixe.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 3   	
		xFunTerIni( "S" )
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pego o primeiro dia para comecar a quebra total diaria.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

	DbSelectArea(cArq)     
	(cArq)->(DbGoTop())
	
	cDia := SubStr(DTOC(STOD((cArq)->TRB_ENTRAD)),1,2) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia a montagem da estrutura do relatorio.          ³
	//³1 - Crio a primeira pagina                            ³
	//³2 - Defino o layout atraves da função MontaEst()      ³
	//³3 - Defino o ponto "zero" das linhas a serem impressas³
	//³4 - Printo o numero da primeira pagina.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:StartPage()
	xFunEstru(,"P2")
	nLin:=220     
	//Assume que imprime valores fiscais como .T.
	//Pois caso seja nota de entrada/cancelada e for a primeira da lista, deve pular o tamanho da linha
	lFiscal	:= .T.
	oPrint:SayAlign( 115,60,Transform(StrZero(nPag,6),"@R 999.999"),oArial06,100,100,,0)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia a impressão do relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !(cArq)->(eof())
		If Interrupcao(@lAbortPrint)
			Exit
		Endif		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Define se o relatorio tera quebra de total diario³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTotDia
			If cDia <> SubStr(DTOC(STOD((cArq)->TRB_ENTRAD)),1,2)								
				xFunTotDia(aTotDia,cDia,"P2")			
				//Caso Mude de dia e não for Canc/Entrada tem que pular uma linha
				If !lFiscal
					nLin += 10
				EndIf			
			EndIF
		EndIF      
				
	//	If lFiscal
			//nLin += 10
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¸
			//³Quebra a pagina.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin > 470 				
				If Len(aTransp) > 0				
					xFunTransp( aTransp, "P2", nPag )	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Quebra por Feixe³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nPag == nQtFeixe .And. nImpTerm == 3					
						xFunTerEnc( "S" )	
						xFunTerIni( "S" )                                                  				
						xFunLayout(1,@nPag,"P2")			
					Else
						xFunLayout(1,@nPag,"P2")			
					EndIf
					nLin 	:= 220
					nLinObs := 0 					  				        								    				
					nPag	+= 1
					lFiscal	:= .T.				
				EndIf		  
	        EndIf
	 
	   	
	   	If (AllTrim((cArq)->TRB_OBS) == STR0006) .Or. (AllTrim((cArq)->TRB_OBS) == STR0007) .Or. (Substr((cArq)->TRB_FISCAL,1,1) $ '123567')
            
			lFiscal := .F.
			
			If !Empty((cArq)->TRB_ESPECI)
	 		
	 			If cChvNota <> (cArq)->TRB_NUMERO+(cArq)->TRB_SERIE+(cArq)->TRB_ESPECI
					oPrint:SayAlign( nLin,024,(cArq)->TRB_ESPECI,oArial06,100,100,,0)
					oPrint:SayAlign( nLin,054,(cArq)->TRB_SERIE,oArial06,100,100,,0)
					oPrint:SayAlign( nLin,090,(cArq)->TRB_NUMERO,oArial06,100,100,,0)
					oPrint:SayAlign( nLin,137,Substr(DTOC(STOD((cArq)->TRB_DTDOC)),1,2),oArial06,100,100,,0)
					oPrint:SayAlign( nLin,160,(cArq)->TRB_UF,oArial06,100,100,,0)
					oPrint:SayAlign( nLin,139,TRANSFORM((cArq)->TRB_VCONT,cPicture),oArial06,100, 100 , , 1 )
				/*		If !(Substr((cArq)->TRB_FISCAL,1,1) $ '123456')
						oPrint:SayAlign( nLin,731,(cArq)->TRB_OBS,oArial06,70,100,,0)		   						   		
		   	   		Else
						oPrint:SayAlign( nLin,731,STR0009,oArial06,70,100,,0)		   						   			   	   		
		   	   		EndIf
		   	   		If AllTrim((cArq)->TRB_OBS) == STR0007
						If !( (cArq)->TRB_ICMIPI $ "01/02/16" ) 
	  		    			oPrint:SayAlign( nLin,139,TRANSFORM((cArq)->TRB_VCONT,cPicture),oArial06,100, 100 , , 1 )
	   		   				oPrint:SayAlign( nLin,286,(cArq)->TRB_FISCAL,oArial06,100,100,,0)
			    		EndIf	   	   		
			   		EndIf
			   		nLin += 10*/
	    
			   cChvNota := (cArq)->TRB_NUMERO+(cArq)->TRB_SERIE+(cArq)->TRB_ESPECI 		    
			   cDia := SubStr(DTOC(STOD((cArq)->TRB_ENTRAD)),1,2) 
	 		  // (cArq)->(DbSkip())
	   	      // Loop
	   	       EndIf    
		   	EndIf
				lFiscal := .T.
			If !Empty((cArq)->TRB_ESPECI)   	
			   	If cChvNota <> (cArq)->TRB_NUMERO+(cArq)->TRB_SERIE+(cArq)->TRB_ESPECI
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se neste momento de impressao a ultima nota fiscal tem uma observacao        ³
					//³maior do que a linha que estou processando assumo a ultima linha de impressao³
					//³da observacao  + 10 para que as informacoes nao sejam impressas sobrepostas. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		 				 						
					If nLinObs >= nLin  
					
						nLin 	:= ( nLinObs + 5 )
						nLinObs := 0   
						
					EndIf					
		
			//		oPrint:SayAlign( nLin,024,(cArq)->TRB_ESPECI,oArial06,100,100,,0)
			//		oPrint:SayAlign( nLin,054,(cArq)->TRB_SERIE,oArial06,100,100,,0)
			 //		oPrint:SayAlign( nLin,090,(cArq)->TRB_NUMERO,oArial06,100,100,,0)
			 //		oPrint:SayAlign( nLin,137,Substr(DTOC(STOD((cArq)->TRB_DTDOC)),1,2),oArial06,100,100,,0)
			 //		oPrint:SayAlign( nLin,160,(cArq)->TRB_UF,oArial06,100,100,,0)
			Endif
				oPrint:SayAlign( nLin,246,(cArq)->TRB_CONTA,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,286,(cArq)->TRB_FISCAL,oArial06,100,100,,0)
				
				oPrint:SayAlign( nLin,316,If(AllTrim((cArq)->TRB_ICMIPI)==cCodTIPI,"IPI",iif(AllTrim((cArq)->TRB_ICMIPI)=='04',"ST","ICMS")),oArial06,100,100,,0)
				
				oPrint:SayAlign( nLin,323,TRANSFORM((cArq)->TRB_BASE,cPicture),oArial06,100, 100 , , 1 )
				oPrint:SayAlign( nLin,360,TRANSFORM((cArq)->TRB_ALIQ,cPicture),oArial06,100, 100 , , 1 )
				//Imprime debitado
				oPrint:SayAlign( nLin,460,TRANSFORM((cArq)->TRB_IMP,cPicture),oArial06,100, 100 , , 1 )
				//Imprime isento
				oPrint:SayAlign( nLin,543,TRANSFORM((cArq)->TRB_VLISEN,cPicture),oArial06,100, 100 , , 1 )
				//Imprime outras
				oPrint:SayAlign( nLin,623,TRANSFORM((cArq)->TRB_VLOUTR,cPicture),oArial06,100, 100 , , 1 )
				If !( (cArq)->TRB_ICMIPI $ "03/04" )
					oPrint:SayAlign( nLin,731,(cArq)->TRB_OBS,oArial06,70,100,,0)		   						   		
				ElseIf (cArq)->TRB_ICMIPI == "03" //ICMS COMPL
					oPrint:SayAlign( nLin,731,STR0010,oArial06,70,100,,0)		   						   			   	   							
				ElseIf (cArq)->TRB_ICMIPI == "04" //ICMS ST
					oPrint:SayAlign( nLin,731,STR0011,oArial06,70,100,,0)		   						   			   	   												
				EndIf
				nLin += 10
				
		    EndIf	
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo de acordo com o Tamanho da Observacao quantas linhas         ³
		//³serao ultilizadas para impressao, assim garanto que na continuacao   ³
		//³do relatorio os valores nao serao sobrepostos. Sao impressas em media³
		//³22 caracteres por linha                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLinObs := nLin + Int( ( ( Len( Alltrim( (cArq)->TRB_OBS ) ) / 22 ) * 10 ) )														
   			   	
	   	cChvNota := (cArq)->TRB_NUMERO+(cArq)->TRB_SERIE+(cArq)->TRB_ESPECI
	   			   			   			   			   			   			   			   			   			   			   			   			   			   			   			   			   			   	
		If AllTrim((cArq)->TRB_ICMIPI) == '02' // $ cCodTICM 		   	
		   
		   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aglutina Totais ICMS  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFiscal
				aTotDia[1,1] += (cArq)->TRB_BASE
				aTotDia[1,2] += (cArq)->TRB_IMP
				aTotDia[1,3] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
				aTotDia[1,4] += (cArq)->TRB_VLOUTR									
				aTotPer[1,1] += (cArq)->TRB_BASE
				aTotPer[1,2] += (cArq)->TRB_IMP
				aTotPer[1,3] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
				aTotPer[1,4] += (cArq)->TRB_VLOUTR									
				aTransp[1,1] += (cArq)->TRB_BASE
				aTransp[1,2] += (cArq)->TRB_IMP
				aTransp[1,3] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
				aTransp[1,4] += (cArq)->TRB_VLOUTR									
			Else
				aTotDia[1,5] := .T.                
				aTotPer[1,5] := .T.
				aTransp[1,5] := .T.				
			EndIf         	
		ELSEIF AllTrim((cArq)->TRB_ICMIPI) == '04'		   	
		   
		   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aglutina Totais ST  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFiscal
				aTotDia[3,1] += (cArq)->TRB_BASE
				aTotDia[3,2] += (cArq)->TRB_IMP
				aTotDia[3,3] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
				aTotDia[3,4] += (cArq)->TRB_VLOUTR									
				aTotPer[3,1] += (cArq)->TRB_BASE
				aTotPer[3,2] += (cArq)->TRB_IMP
				aTotPer[3,3] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
				aTotPer[3,4] += (cArq)->TRB_VLOUTR									
				aTransp[3,1] += (cArq)->TRB_BASE
				aTransp[3,2] += (cArq)->TRB_IMP
				aTransp[3,3] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
				aTransp[3,4] += (cArq)->TRB_VLOUTR									
			Else
				aTotDia[3,5] := .T.                
				aTotPer[3,5] := .T.
				aTransp[3,5] := .T.				
			EndIf         	
		ElseIf (cArq)->TRB_ICMIPI == cCodTIPI
			nLin += 10
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¸
			//³Quebra a pagina.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nLin > 470 				
				If Len(aTransp) > 0				
					xFunTransp( aTransp, "P2", nPag )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Quebra por Feixe³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nPag == nQtFeixe .And. nImpTerm == 3					
						xFunTerEnc( "S" )	
						xFunTerIni( "S" )                                                  				
						xFunLayout(1,@nPag,"P2")			
					Else
						xFunLayout(1,@nPag,"P2")			
					EndIf
					nLin 	:= 220
					nLinObs := 0 					  				        								    				
					nPag += 1
					lFiscal	:= .T.				
				EndIf		  
	        EndIf
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aglutina Totais IPI            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFiscal
				aTotDia[2,1] += (cArq)->TRB_BASE
				aTotDia[2,2] += (cArq)->TRB_IMP
				aTotDia[2,3] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
				aTotDia[2,4] += (cArq)->TRB_VLOUTR									
				aTotPer[2,1] += (cArq)->TRB_BASE
				aTotPer[2,2] += (cArq)->TRB_IMP
				aTotPer[2,3] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
				aTotPer[2,4] += (cArq)->TRB_VLOUTR									
				aTransp[2,1] += (cArq)->TRB_BASE
				aTransp[2,2] += (cArq)->TRB_IMP
				aTransp[2,3] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
				aTransp[2,4] += (cArq)->TRB_VLOUTR									
			Else
				aTotDia[2,5] := .T.                
				aTotPer[2,5] := .T.
				aTransp[2,5] := .T.																		
			EndIf
   		EndIf    		
  				
		IF ALLTRIM( (cArq)->TRB_FISCAL) $ "618/619/545/645/553/653/751/563/663 /6107/6108/5258/6258/5307/6307/5357/6357" .OR. "ISENT" $Upper((cArq)->TRB_IE)  //.or. (empty((cArq)->TRB_IE) .and. cTipo != "L")	
				cContrib :='NC'		 	
		ELSE
				cContrib :='CO'
		ENDIF		 	
	  	If lFiscal   
  		
			DO CASE 
				CASE cContrib == 'CO' .AND.  (cArq)->TRB_ICMIPI <> '04
						IF  ((nPos := aScan (aUF, {|aX| aX[1] == (cArq)->TRB_UF .And. aX[2] == (cArq)->TRB_ICMIPI .And. aX[3] == (cArq)->TRB_COD}))==0)
							
								AADD(aUF,{(cArq)->TRB_UF,(cArq)->TRB_ICMIPI,(cArq)->TRB_COD,0,0,0,0,0,0})			
	                			 nPos := Len(aUF)
		    	
				   				IF aUF[nPos][3] == "1 "  
			    					aUF[nPos][4] += (cArq)->TRB_BASE
									aUF[nPos][5] += (cArq)->TRB_IMP
	   		         			ElseIF aUF[nPos][3] == "2 " 
	    							aUF[nPos][6] += (cArq)->TRB_BASE
		    	    			ElseIF aUF[nPos][3] == "3 " 
	    							aUF[nPos][7] += (cArq)->TRB_BASE
								Endif
								aUF[nPos][8] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT		
    							aUF[nPos][9] += (cArq)->TRB_VLOUTR
	       				Else
		   						IF aUF[nPos][3] == "1 " 
	    								aUF[nPos][4] += (cArq)->TRB_BASE
										aUF[nPos][5] += (cArq)->TRB_IMP
	        			    	ElseIf aUF[nPos][3] == "2 "  
				    					aUF[nPos][6] += (cArq)->TRB_BASE
		    			   		ElseIf aUF[nPos][3] == "3 " 
				    					aUF[nPos][7] += (cArq)->TRB_BASE
								Endif
								aUF[nPos][8] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
    							aUF[nPos][9] += (cArq)->TRB_VLOUTR
						
						EndIf 
				CASE cContrib =='NC'.AND.  (cArq)->TRB_ICMIPI <> '04		
					
							IF  ((nPos := aScan (aUFNC, {|aX| aX[1] == (cArq)->TRB_UF .And. aX[2] == (cArq)->TRB_ICMIPI .And. aX[3] == (cArq)->TRB_COD}))==0)
										
										AADD(aUFNC,{(cArq)->TRB_UF,(cArq)->TRB_ICMIPI,(cArq)->TRB_COD,0,0,0,0,0,0})			
	                					 nPos := Len(aUFNC)
		    	
				   						IF aUFNC[nPos][3] == "1 " 
			    							aUFNC[nPos][4] += (cArq)->TRB_BASE
											aUFNC[nPos][5] += (cArq)->TRB_IMP
	   		         					ElseIF aUFNC[nPos][3] == "2 " 
	    									aUFNC[nPos][6] += (cArq)->TRB_BASE
		    	    					ElseIF aUFNC[nPos][3] == "3 " 
	    									aUFNC[nPos][7] += (cArq)->TRB_BASE
										Endif
										aUFNC[nPos][8] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT		
    									aUFNC[nPos][9] += (cArq)->TRB_VLOUTR
	       					Else
		   								IF aUFNC[nPos][3] == "1 " 
	    										aUFNC[nPos][4] += (cArq)->TRB_BASE
												aUFNC[nPos][5] += (cArq)->TRB_IMP
	        			    			ElseIf aUFNC[nPos][3] == "2 "  
				    							aUFNC[nPos][6] += (cArq)->TRB_BASE
		    			   				ElseIf aUFNC[nPos][3] == "3 " 
				    							aUFNC[nPos][7] += (cArq)->TRB_BASE
										Endif
								
										aUFNC[nPos][8] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
    									aUFNC[nPos][9] += (cArq)->TRB_VLOUTR
						
							EndIf 

			ENDCASE
			If ((nPos := aScan (aValCFOP, {|aX| aX[1] == (cArq)->TRB_FISCAL .And. aX[2] $ (cArq)->TRB_ICMIPI}))==0)
				AADD(aValCFOP,{(cArq)->TRB_FISCAL,(cArq)->TRB_ICMIPI,(cArq)->TRB_COD,(cArq)->TRB_VCONT,(cArq)->TRB_BASE,(cArq)->TRB_IMP,SubStr((cArq)->TRB_FISCAL,1,1),(cArq)->TRB_VLISEN+(cArq)->TRB_VLNT,(cArq)->TRB_VLOUTR})
			Else
				aValCFOP[nPos][4] += (cArq)->TRB_VCONT
				aValCFOP[nPos][5] += (cArq)->TRB_BASE
				aValCFOP[nPos][6] += (cArq)->TRB_IMP
				aValCFOP[nPos][8] += (cArq)->TRB_VLISEN+(cArq)->TRB_VLNT
				aValCFOP[nPos][9] += (cArq)->TRB_VLOUTR
			EndIf
		
		EndIf		
		
		cDia	:=	SubStr(DTOC(STOD((cArq)->TRB_ENTRAD)),1,2) 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¸
		//³Ajusta linha para observacoes muito longas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLinObs >= nLin
		//	nLin 	:= ( nLinObs + 5 )
			nLinObs := 0
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¸
		//³Quebra a pagina.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 470 				
			If Len(aTransp) > 0				
				xFunTransp( aTransp, "P2", nPag )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quebra por Feixe³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nPag == nQtFeixe .And. nImpTerm == 3					
					xFunTerEnc( "S" )	
					xFunTerIni( "S" )                                                  				
					xFunLayout(1,@nPag,"P2")			
				Else
					xFunLayout(1,@nPag,"P2")			
				EndIf
				nLin 	:= 220
				nLinObs := 0 					  				        								    				
				nPag 	+= 1
				lFiscal	:= .T.				
			EndIf		  
        EndIf
                                             
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quebra por Feixe³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPag > nQtFeixe .And. nImpTerm == 3 
			xFunTerEnc( "S" )	
			xFunTerIni( "S" )		
		EndIf
		(cArq)->(DbSkip()) 		
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime total do ultimo dia.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	
	If lTotDia 
		xFunTotDia(aTotDia,cDia,"P2")
	EndIF	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Totaliza por Mes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTotMes   
		nLin += 10
		xFunTotPer( aTotPer, "P2" ) 
		nLin += 10
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pagina Totalizadora por CFOP³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aValCFOP) > 0
		
		aValCFOP := aSort(aValCFOP,,, { |x, y| x[1] + x[2] + x[3]  < y[1] + y[2] + y[3]})

		nPos1 := aScan (aValCFOP, {|aX| aX[7] == "5"} )
		nPos2 := aScan (aValCFOP, {|aX| aX[7] == "6"} )
		nPos3 := aScan (aValCFOP, {|aX| aX[7] == "7"} )
		
		xFunTCFOP( aValCFOP, nPos1 , nPos2 , nPos3 ,"P2",@nPag)
        
    EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pagina totalizadora por UF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lLisEstOri	
		xFunTotEst( aUF, "P2", nPag,aUFNC )	
	EndIF	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime termo de encerramento.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 3
		xFunTerEnc("S")
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza Pagina e abre o Preview³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                    
	oPrint:EndPage()         
	oPrint:Preview() 
	
	(cArq)->(DBCLOSEAREA())
EndIf
                                                                                                                                                                    
Return(.T.)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR107   ºAutor  ³Danilo L Zanaga     º Data ³  30/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria a tabela temporaria para posterior inclusao de dados  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaTRB(cArq2)
Local	cAlias 	:= 	"TRB"
Local	cIndice	:=	''
Local	aStru	:=	{}


Default	cArq2	:=	''
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da tabela temporaria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( cArq2 )
	cAlias := "TRB"
	aStru	:=	{}		
	aAdd( aStru,{ cAlias+"_ENTRAD",   "C",	008,	0 } )
	aAdd( aStru,{ cAlias+"_ESPECI",   "C",	003,	0 } )
	aAdd( aStru,{ cAlias+"_SERIE",	   "C",	020,	0 } )
	aAdd( aStru,{ cAlias+"_NUMERO",	   "C",	060,	0 } )
	aAdd( aStru,{ cAlias+"_DTDOC",	   "C",	008,	0 } )
	aAdd( aStru,{ cAlias+"_CODIGO",	   "C",	060,	0 } )	
	aAdd( aStru,{ cAlias+"_UF",		   "C",	002,	0 } )
	aAdd( aStru,{ cAlias+"_VCONT",    "N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_CONTA",    "C",	100,	0 } )
	aAdd( aStru,{ cAlias+"_FISCAL",	   "C",	006,	0 } )
	aAdd( aStru,{ cAlias+"_ICMIPI",   "C",	002,	0 } )            
	aAdd( aStru,{ cAlias+"_COD",	   "C",	002,	0 } )
	aAdd( aStru,{ cAlias+"_BASE",	   "N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_ALIQ",	   "N",	008,	4 } )       
	aAdd( aStru,{ cAlias+"_IMP",	   "N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_VLOUTR",	   "N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_VLISEN",	   "N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_VLNT",	   "N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_OBS",	   "C",	220,	0 } )
	aAdd( aStru,{ cAlias + "_IE", "C",18, 0 } )
	
	cArq	:=	'TRB'  
	cArq2	:=	CriaTrab(aStru)  
	cIndice :=	"TRB_ENTRAD+TRB_SERIE+TRB_NUMERO+TRB_ESPECI+TRB_ICMIPI+TRB_FISCAL+TRB_COD"
	dbUseArea(.T.,__localdriver,cArq2,cArq)
	
	IndRegua(cArq,cArq2,cIndice)

Else
	dbSelectArea(cAlias)
	dbCloseArea()
	Ferase(cArq2+GetDBExtension())
	Ferase(cArq2+OrdBagExt())
EndIf	
Return cAlias


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR107   ºAutor  ³Danilo L Zanaga     º Data ³  30/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cAliasQry	Alias da query								  º±±
±±º			 ³ cArq			Alias do arquivo temporario					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Adiciona registros na tabela temporaria                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AddTRB(cAliasQry,cArq)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta arquivo temporario  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	DbSelectArea( cAliasQry )
	( cAliasQry )->( DbGoTop( ) )
	While !( cAliasQry )->(eof())

	    If 		(cAliasQry)->C35_VLOUTR > 0
			cCod := "3 "
		Elseif  ((cAliasQry)->C35_VLISEN+(cAliasQry)->C35_VLNT > 0) 
			cCod := "2 " 
		Elseif (cAliasQry)->C35_BASE > 0 .AND.(cAliasQry)->C3S_CODIGO=='04' //ALTERADO POR RRM - 28/10/14INCLUSAO DE DIFERENCIACAO PARA ST
				cCod := "ST" 
		Else
			cCod := "1 " 
		EndIf 
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a busca do campo MEMO atraves do retorno do RECNO ³
		//³da tabela C2C na query                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cObs := " "
		If (cAliasQry)->C2CREC > 0      
			DbSelectArea("C2C")
				C2C->(MsGoto((cAliasQry)->C2CREC))
				cObs  := C2C->C2C_DESCRI         
			DbSelectArea(cAliasQry)
		EndIf		

	    If (cArq)->(MsSeek((cAliasQry)->C20_DTES+(cAliasQry)->C20_SERIE+(cAliasQry)->C20_NUMDOC+PadR(XFUNMNot((cAliasQry)->C20_CODMOD),3)+(cAliasQry)->C3S_CODIGO+(cAliasQry)->C0Y_CODIGO))	    	 	    	 	    	   						
			RecLock(cArq,.F.) 			 			
	  	    If cCod == "1 " .Or. cCod == "ST"
	  	    	(cArq)->TRB_BASE 	+= (cAliasQry)->C35_BASE 
   	        EndIf
   	        If cCod == "1 "
   	        	(cArq)->TRB_IMP 	+= (cAliasQry)->C35_VALOR 
   	        EndIf	
   	        If cCod == "3 "
   	        	(cArq)->TRB_VLOUTR 	+= (cAliasQry)->C35_VLOUTR 
   	        EndIf	
   	        If cCod == "2 "
   	        	(cArq)->TRB_VLISEN 	+= (cAliasQry)->C35_VLISEN + (cAliasQry)->C35_VLNT
   	        EndIf	
 		
 		Else 			 			
	 		RecLock(cArq,.T.)	  	           	  	       
	  	    (cArq)->TRB_ENTRAD := (cAliasQry)->C20_DTES 
	  	    (cArq)->TRB_ESPECI := XFUNMNot((cAliasQry)->C20_CODMOD)
	  	    (cArq)->TRB_SERIE  := (cAliasQry)->C20_SERIE  	         
	  	    (cArq)->TRB_NUMERO := (cAliasQry)->C20_NUMDOC   	        
	  	    (cArq)->TRB_DTDOC  := (cAliasQry)->C20_DTES 
	  	     (cArq)->TRB_IE            := (cAliasQry)->C1H_IE   //INCLUSO POR ROBERTO R.MEZZALIRA 18/11/14 PRA IDENTIFICAR SE E CONTRIBUINTE OU NAO
	  	     
	  	    If Len(AllTrim((cAliasQry)->C1H_CODPAR)) > 19
		  	    nTamCodPar := 19 
	  	    Else
				nTamCodPar := Len(AllTrim((cAliasQry)->C1H_CODPAR)) 	  	    	
	  	    EndIF
	  	    
	  	    (cArq)->TRB_CODIGO := Right(AllTrim((cAliasQry)->C1H_CODPAR),nTamCodPar)	  	    	  	    
	  	    (cArq)->TRB_UF 	   	:= (cAliasQry)->C09_UF   	        
	  	    (cArq)->TRB_VCONT  := (cAliasQry)->C20_VLDOC   	        
	  	    	 
	  	    If Len(AllTrim((cAliasQry)->C1O_CODIGO )) > 12
		  	    nTamCodCtb := 12
	  	    Else
				nTamCodCtb := Len(AllTrim((cAliasQry)->C1O_CODIGO)) 	  	    	
	  	    EndIF
	  	    
	  	    (cArq)->TRB_CONTA  := Right(AllTrim((cAliasQry)->C1O_CODIGO),nTamCodCtb)
	  	    
	  	    (cArq)->TRB_FISCAL := (cAliasQry)->C0Y_CODIGO   	        
	  	    (cArq)->TRB_ICMIPI := (cAliasQry)->C3S_CODIGO	  	        	         	       
	  	    (cArq)->TRB_COD    := cCod   	          	             
	  	    (cArq)->TRB_BASE   := (cAliasQry)->C35_BASE
	  	    (cArq)->TRB_ALIQ   := (cAliasQry)->C35_ALIQ 
	   	    (cArq)->TRB_IMP    := (cAliasQry)->C35_VALOR 
	   	    (cArq)->TRB_VLOUTR := (cAliasQry)->C35_VLOUTR 
	   	    (cArq)->TRB_VLISEN := (cAliasQry)->C35_VLISEN + (cAliasQry)->C35_VLNT

			If ((cAliasQry)->C01_CODIGO == "07") .Or. ((cAliasQry)->C01_CODIGO == "21") .Or. ((cAliasQry)->C01_CODIGO == "22")  
		   	    (cArq)->TRB_OBS := STR0007 //"NOTA DE SERVICO"
	   	    ElseIf (cAliasQry)->C02_CODIGO == "02"
		   	    (cArq)->TRB_OBS := STR0006 //"NOTA CANCELADA"
		   	Else
				(cArq)->TRB_OBS := cObs
  	        EndIf
  	     
  	     EndIf
  	          			      	             	      	        	        	        	      	        	    
		 (cArq)->(MsUnLock())	
		(cAliasQry)->(DbSkip()) 					 			      
	EndDo 

	(cAliasQry)->(DBCLOSEAREA())
Return
