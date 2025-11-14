#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TAFR109.CH"  

#DEFINE IMP_SPOOL 2                                
#Define cPicture "@E 999,999,999,999,999.99" 
#Define cPictNcm "@R 9999.99.99"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR109   ºAutor  ³Fabio V. Santana    º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TAFR109()

Local cAliasQry :=  GetNextAlias() 
Local nPrintType := 0
Local nLocal     := 0
Local aDevice    := {} 
Local cTitulo	 := STR0001  //"REGISTRO DE CONTROLE DA PRODUÇÃO E DO ESTOQUE" 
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
Local nFil 		 := 0

Private Nomeprog     := "TAFR109"                   
Private cPerg 		 := "TAFR109" 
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

oSetup := FWPrintSetup():New(nFlags, "P3")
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
	 
	cArq := CriaTRB()
	//Seleciona filiais 
   
	If MV_PAR13 == 1   // CRIAR PERGUNTA FILIAL
		aLisFil  :=	xFunTelaFil(.T.)
		If Empty(aLisFil)
			MsgAlert(OemToAnsi(STR0043))
		EndIf		
	EndIf       
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³Guardo a Filial Corrente para seguir na impressao apos executar as³
       //³querys                                                            ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       cFil := FWGETCODFILIAL
       If Len( aLisFil ) > 0 
           For nFil := 1 To Len( aLisFil )
             If ( aLisFil[nFil,1] ) 
                    
             	SM0->(MsSeek (cEmpAnt+aLisFil[nFil,2], .T.))
                cFilAnt := FWGETCODFILIAL
                R109QryPrn( @cAliasQry, "E" )
                    
                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                //³Carrego tabela Temporaria³
                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                AddTrb( cAliasQry, @cArq )      
                           
             EndIf
           Next nFil 
       Else
           R109QryPrn( @cAliasQry, "E" )
             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³Carrego tabela Temporaria³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           AddTrb( cAliasQry, @cArq )                
       EndIf    
             
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ_¿
       //³Retorno a filial original para impressao do relatorio³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      SM0->(MsSeek (cEmpAnt+cFil, .T.))
      cFilAnt := FWGETCODFILIAL               
      R109Fonte(oSetup,cArq)
Else
	MsgInfo( STR0002 )//"Relatório cancelado pelo usuário."  
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R109Fonte ºAutor  ³Microsiga           º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function R109Fonte(oSetup,cArq)

Private cTitulo     := STR0001 //"REGISTRO DE CONTROLE DA PRODUÇÃO E DO ESTOQUE"
Private oCourN08	:= TFont():New("Courier New",08,08,,.F.,,,,.T.,.F.)
Private oCourN10	:= TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
Private oArial08	:= TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
Private oArial10	:= TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
Private oArial10N	:= TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Private oArial14N	:= TFont():New("Arial",11,11,,.T.,,,,.T.,.F.)
Private oArial12N	:= TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)
Private oArial08N	:= TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
Private nLin        := 60

MsgRun(STR0003 ,"",{|| CursorWait(), R109Imp(cArq,oSetup) ,CursorArrow()}) //"GERANDO RELATÓRIO, AGUARDE."

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R109Imp   ºAutor  ³Microsiga           º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R109Imp( cArq , oSetup )

Local cDia		  := ""
Local aTransp	  := {{0,0,0,""},{0,0,0,""}}
Local aTotDia	  := {{0,0,0,""},{0,0,0,""}}
Local aTotPer	  := {{0,0,0,""},{0,0,0,""}}
Local cProd		  := ""	
Local nLinObs 	  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                                    ³
//³ mv_par01        // Do produto                                           ³
//³ mv_par02        // Ate o produto                                        ³
//³ mv_par03        // Do tipo                                              ³
//³ mv_par04        // Ate o tipo                                           ³
//³ mv_par05        // Da data                                              ³
//³ mv_par06        // Ate a data                                           ³
//³ mv_par07        // Pagina Inicial                                       ³
//³ mv_par08        // Qtd de Paginas                                       ³
//³ mv_par09        // Nr do Livro                                          ³
//³ mv_par10        // Livro / Termos / Livro+Termos                       	³ 
//³ mv_par11        // Totaliza por Dia   Sim / Nao                         ³
//³ mv_par12        // Reiniciar paginas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

PRIVATE nPag		:= 0
PRIVATE lAbortPrint	:=.F.	

PRIVATE dDtIni		:= DTOS(mv_par05)
PRIVATE dDtFim		:= DTOS(mv_par06)
PRIVATE lSemMov		:= (mv_par07==1)
PRIVATE nPagIni		:= mv_par07 
PRIVATE nQtFeixe	:= mv_par08
PRIVATE cLivro		:= mv_par09 
PRIVATE nImpTerm 	:= mv_par10  
PRIVATE nPagAnt	    := IIf(nImpTerm<>2,mv_par07,1)
PRIVATE lTotDia		:= (mv_par11==1)
PRIVATE lReiniPg	:= (mv_par12==1) 

PRIVATE nQuantAtu	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao do objeto grafico  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:lServer := oSetup:GetProperty(PD_DESTINATION)==AMB_SERVER
oPrint:SetResolution(75)
oPrint:SetLandscape() 
oPrint:SetPaperSize(DMPAPER_A4)
oPrint:SetMargin(60,60,60,60)
                      
//Formato da impressao -> Retrato
oPrint:SetLandscape()

// ----------------------------------------------
// Define saida de impressão
// ----------------------------------------------
If oSetup:GetProperty(PD_PRINTTYPE) == IMP_SPOOL
	oPrint:nDevice := IMP_SPOOL
	// ----------------------------------------------
	// Salva impressora selecionada
	// ----------------------------------------------
	WriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.) 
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
	R109TerIni()
	R109TerEnc()
	oPrint:Preview()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se no período informado houve movimentacoes,³
	//³se nao houve, imprime pagina com a mensagem:       ³
	//³"NAO HOUVE MOVIMENTO"                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArq)
	IF (cArq)->(EOF())	
	
		R109TerIni()	
		
		R109Layout(4,@nPag)
		
		oPrint:Say( 330,220,STR0004,oArial14N) //"NÃO HOUVE MOVIMENTO"
					
		(cArq)->(DBCloseArea())
		
		oPrint:EndPage() 
		R109TerEnc()

		oPrint:Preview()
	
		Return
	ENDIF

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Indica se deve imprimir o termo de abertura do relatorio.³
	//³Quebrando pelo numero de paginas por Feixe.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 3   	
		R109TerIni()
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pego o primeiro dia para comecar a quebra total diaria.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

	DbSelectArea(cArq)     
	(cArq)->(DbGoTop())
	
	cDia := SubStr(DTOC(STOD((cArq)->TRB_DTDOC)),1,2) 
	cProd := ""
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia a impressão do relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	While !(cArq)->(eof())
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Define se o relatorio tera quebra de total diario³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ        
		If nLinObs >= nLin  
			nLin 	:= ( nLinObs + 5 )
			nLinObs := 0   
		EndIf

		If lTotDia
			If cDia <> SubStr(DTOC(STOD((cArq)->TRB_DTDOC)),1,2)								
				R109TotDia(aTotDia,cDia)
				cDia := SubStr(DTOC(STOD((cArq)->TRB_DTDOC)),1,2)
			EndIF
		EndIF      

		If cProd <> (cArq)->TRB_PROD  
			
			If !Empty(cProd)
				If len( aTotPer ) > 0
					nLin += 10
					R109TotPer( aTotPer ) 
					nLin += 10
				EndIf
			EndIF							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inicia a montagem da estrutura do relatorio.          ³
			//³1 - Crio a primeira pagina                            ³
			//³2 - Defino o layout atraves da função MontaEst()      ³
			//³3 - Defino o ponto "zero" das linhas a serem impressas³
			//³4 - Printo o numero da primeira pagina.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			

			R109Layout(1,@nPag)

			oPrint:SayAlign( 120,055,(cArq)->TRB_PROD,oArial08,100,100,,0)				
			oPrint:SayAlign( 120,335,(cArq)->TRB_UM,oArial08,100,100,,0)
			oPrint:SayAlign( 120,440,Transform((cArq)->TRB_NCM,cPictNcm),oArial08,100,100,,0)		
		EndIf
		
		If (cArq)->TRB_FLAG == "S" 		
			oPrint:SayAlign( nLin,220,STR0006,oArial08,100,100,,0) //SALDO INICIAL		     
			oPrint:SayAlign( nLin,618,TRANSFORM((cArq)->TRB_ESTOQ,cPicture),oArial08,100, 100 , , 1 )
			nQuantAtu := (cArq)->TRB_ESTOQ
			nLin += 10					    
		EndIf
				  	   	
		oPrint:SayAlign( nLin,033,(cArq)->TRB_ESPECI,oArial08,100,100,,0)
		oPrint:SayAlign( nLin,063,(cArq)->TRB_SERIE,oArial08,100,100,,0)
		oPrint:SayAlign( nLin,110,(cArq)->TRB_NUMERO,oArial08,100,100,,0)
		oPrint:SayAlign( nLin,148,DTOC(STOD((cArq)->TRB_DTDOC)),oArial08,100,100,,0) 
		oPrint:SayAlign( nLin,187,cDia,oArial08,100,100,,0)		
		oPrint:SayAlign( nLin,203,(cArq)->TRB_CONTA,oArial08,100,100,,0)
		oPrint:SayAlign( nLin,299,(cArq)->TRB_FISCAL,oArial08,100,100,,0)		                      
		oPrint:SayAlign( nLin,330,(cArq)->TRB_SAIENT,oArial08,100,100,,0)		                      
		oPrint:SayAlign( nLin,347,(cArq)->TRB_COD,oArial08,100,100,,0)
		oPrint:SayAlign( nLin,343,TRANSFORM((cArq)->TRB_QUANT,cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,433,TRANSFORM((cArq)->TRB_VALOR,cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,525,TRANSFORM((cArq)->TRB_VALIPI,cPicture),oArial08,100, 100 , , 1 )
        
   	    If SubStr((cArq)->TRB_FISCAL,1,1) <= "3"
		 	nQuantAtu := nQuantAtu + (cArq)->TRB_QUANT  
		Else		 	   
		 	nQuantAtu := nQuantAtu - (cArq)->TRB_QUANT  	    
	    EndIf
			
		oPrint:SayAlign( nLin,618,TRANSFORM(nQuantAtu,cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,723,AllTrim((cArq)->TRB_OBS),oArial08,100,100,,0)
       
      	nLinObs := nLin + Int( ( ( Len( Alltrim( (cArq)->TRB_OBS ) ) / 15 ) * 09 ) )
      	
      	cProd := (cArq)->TRB_PROD 
      
		nLin += 10
		
	   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Aglutina Totais ICMS  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (cArq)->TRB_SAIENT == "E"				
			
			aTotDia[1,1] += (cArq)->TRB_QUANT
			aTotDia[1,2] += (cArq)->TRB_VALOR							
			aTotDia[1,3] += (cArq)->TRB_VALIPI							
			aTotDia[1,4] := (cArq)->TRB_SAIENT
			
			aTotPer[1,1] += (cArq)->TRB_QUANT
			aTotPer[1,2] += (cArq)->TRB_VALOR							
			aTotPer[1,3] += (cArq)->TRB_VALIPI							
			aTotPer[1,4] := (cArq)->TRB_SAIENT
			
			aTransp[1,1] += (cArq)->TRB_QUANT
			aTransp[1,2] += (cArq)->TRB_VALOR							
			aTransp[1,3] += (cArq)->TRB_VALIPI							
			aTransp[1,4] := (cArq)->TRB_SAIENT
							
		ElseIf (cArq)->TRB_SAIENT == "S"							
			
			aTotDia[2,1] += (cArq)->TRB_QUANT
			aTotDia[2,2] += (cArq)->TRB_VALOR							
			aTotDia[2,3] += (cArq)->TRB_VALIPI							
			aTotDia[2,4] := (cArq)->TRB_SAIENT	
			
			aTotPer[2,1] += (cArq)->TRB_QUANT
			aTotPer[2,2] += (cArq)->TRB_VALOR							
			aTotPer[2,3] += (cArq)->TRB_VALIPI							
			aTotPer[2,4] := (cArq)->TRB_SAIENT				
			
			aTransp[2,1] += (cArq)->TRB_QUANT
			aTransp[2,2] += (cArq)->TRB_VALOR							
			aTransp[2,3] += (cArq)->TRB_VALIPI							
			aTransp[2,4] := (cArq)->TRB_SAIENT				
						
		EndIf																																													
		  			
		cDia :=	 SubStr(DTOC(STOD((cArq)->TRB_DTDOC)),1,2) 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¸
		//³Quebra a pagina.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 470 				
			If Len(aTransp) > 0				
				R109Transp( aTransp )
				nLin := 210
				nLinObs := 0
				R109Layout(1,@nPag)			
			EndIf		  
        EndIf
        
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quebra por Feixe³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPag > nQtFeixe .And. nImpTerm == 3
			R109TerEnc()	
			R109TerIni()		
		EndIf                                           
		
	(cArq)->(DbSkip()) 		
	EndDo	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime total do ultimo dia.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	
	If lTotDia
		R109TotDia(aTotDia,cDia)
	EndIF	
	
	If len( aTotPer ) > 0
		nLin += 10
		R109TotPer( aTotPer ) 
		nLin += 10
	EndIf
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime termo de encerramento.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 3
		R109TerEnc()
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza Pagina e abre o Preview³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                    
	oPrint:EndPage()         
	oPrint:Preview() 
	
	(cArq)->(DBCLOSEAREA())
EndIf
                                                                                                                                                                    
Return(.T.)  

//-------------------------------------------------------------------
/*/{Protheus.doc} xFunLayout
Realiza a quebra de Pagina do relatorio

@Param	nLayout   - Define o tipo do Layout que deve ser impresso
		nPag	  - Numero da Pagina atual do relatorio
		lCriaPag  - Define se deve inicar uma nova pagina ou
				    finalizar a pagina atual
		lInicFeix - Define se deve somar um na numeracao da pagina
					ou inicar com o valor contido no parametro

@author Fabio Santana / Rodrigo Aguilar
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------

Function R109Layout( nLayout, nPag, lCriaPag, lInicFeix )
                                     	
Default nLayout    :=  1                  
Default nPag       :=  1   
Default lCriaPag   := .T.
Default lInicFeix  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se deve criar uma nova pagina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCriaPag
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa a Pagina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLin := 210
   	oPrint:StartPage()    	   	
   	   	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monto o Layout solicitado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	R109Estru(nLayout) 
		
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
	oPrint:Say( 100,50,Transform(StrZero(nPag,6),"@R 999.999"),oArial08)
Else	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza a Pagina Corrente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	oPrint:EndPage()   
EndIf

Return 

  
//-------------------------------------------------------------------
/*/{Protheus.doc} R109Estru
Monta a estrutura do relatorio de acordo com o modelo     

@Param	nLayout - Layout que deve ser adotado para Impressao
		
@Return ( Nil )		

@author Fabio Santana
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------  
    
Static Function R109Estru( nLayout ) 

Local cFirma 	  := SM0->M0_NOMECOM
Local cInscr	  := InscrEst()  
Local cCGC		  := ""	
Local cMes		  := ""   
Local dDtIni      := DtoS(MV_PAR05)     

Default nLayout := 1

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
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Box Principal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:Box( 010,020,580,825,"-2")  
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro de Entrada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:Box( 010,020,040,630,"-2")  
oPrint:Say( 030,021,STR0001 ,oArial08N)	//"REGISTRO DE CONTROLE DA PRODUÇÃO E DO ESTOQUE"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Codigo de Valores Fiscais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:Box( 040,630,140,825,"-2")  
oPrint:Say( 030,631,STR0007,oArial08N)	//"(*) CÓDIGO DE VALORES FISCAIS"
  
//ÚÄÄÄÄÄ¿
//³Firma³
//ÀÄÄÄÄÄÙ
oPrint:Box( 040,020,140,630,"-2")  
oPrint:Say( 055,021,STR0008,oArial08N)//"FIRMA:"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
oPrint:Say( 055,045,cFirma,oArial08)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inscricao Estadual³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:Say( 075,021,STR0009,oArial08N)//"INSC. EST.:"
oPrint:Say( 075,060,cInscr,oArial08)

//ÚÄÄÄÄÄÄ¿
//³Folha ³
//ÀÄÄÄÄÄÄÙ	
oPrint:Say( 100,021,STR0010,oArial08N )//"FOLHA:"
        	                                            
//ÚÄÄÄÄÄÄÄÄ¿
//³CGC (MF)³
//ÀÄÄÄÄÄÄÄÄÙ
oPrint:Say( 075,291,STR0011,oArial08N)//"CGC (MF):"
oPrint:Say( 075,325,cCGC,oArial08)
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mes ou Periodo / Ano³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:Say( 100,291,STR0012,oArial08N)//"MES OU PERIODO/ANO:"
oPrint:Say( 100,365,cMes+"/"+SubStr(dDtIni,1,4),oArial08)
	
oPrint:Say( 125,021,STR0013,oArial08N ) //"PRODUTO"

oPrint:Say( 125,320,STR0014,oArial08N) //"UM"

oPrint:Say( 125,360,STR0015,oArial08N) //"CLASSIFICAÇÃO FISCAL

//ÚÄÄÄÄÄÄÄÄÄ¿
//³Operacoes³
//ÀÄÄÄÄÄÄÄÄÄÙ
oPrint:Box( 040,630,140,825,"-2")  
oPrint:Say( 055,632,STR0016,oArial08N) //"1 - NO PROPRIO ESTABELECIMENTO"
oPrint:Say( 085,632,STR0017,oArial08N)   //"2 - EM OUTRO ESTABELECIMENTO"
oPrint:Say( 115,632,STR0018,oArial08N)					 //"3 - DIVERSAS"
                                                   
oPrint:Box( 140,020,200,825,"-2")  
oPrint:Box( 140,020,200,720,"-2")  
oPrint:Box( 140,020,200,630,"-2")  

oPrint:Box( 140,020,160,630,"-2")  
oPrint:Box( 140,020,160,320,"-2")  
oPrint:Box( 140,020,160,180,"-2") 

oPrint:Say( 152,440,STR0019,oArial08N) //ENTRADAS E SAIDAS
oPrint:Say( 152,230,STR0020,oArial08N) //LANÇAMENTO
oPrint:Say( 152,080,STR0021,oArial08N) //DOCUMENTO
                                    
oPrint:Box( 160,020,200,630,"-2")
oPrint:Box( 160,020,200,535,"-2")
oPrint:Box( 160,020,200,445,"-2")
oPrint:Box( 160,020,200,360,"-2")
oPrint:Box( 160,020,200,340,"-2")
oPrint:Box( 160,020,200,320,"-2")
oPrint:Box( 160,020,200,290,"-2")
oPrint:Box( 160,020,200,200,"-2")
oPrint:Box( 160,020,200,180,"-2")
oPrint:Box( 160,020,200,145,"-2")
oPrint:Box( 160,020,200,080,"-2")
oPrint:Box( 160,020,200,050,"-2")

oPrint:Say( 172,745,STR0022,oArial08N)
oPrint:Say( 172,660,STR0023,oArial08N)
oPrint:Say( 192,575,STR0024,oArial08N)
oPrint:Say( 192,480,STR0025,oArial08N)
oPrint:Say( 192,380,STR0026,oArial08N)
oPrint:Say( 184,343,STR0027,oArial08N)
oPrint:Say( 192,345,STR0028,oArial08N)
oPrint:Say( 192,325,STR0029,oArial08N)
oPrint:Say( 192,293,STR0030,oArial08N)
oPrint:Say( 192,230,STR0031,oArial08N)
oPrint:Say( 192,183,STR0032,oArial08N)
oPrint:Say( 192,155,STR0033,oArial08N)
oPrint:Say( 192,100,STR0034,oArial08N)
oPrint:Say( 176,055,STR0035,oArial08N) 
oPrint:Say( 184,055,STR0036,oArial08N) 
oPrint:Say( 192,055,STR0035,oArial08N) 
oPrint:Say( 192,022,STR0037,oArial08N)

oPrint:Box( 160,200,180,320,"-2") 
oPrint:Say( 172,240,STR0038,oArial08N) //CODIFICACAO

If nLayout <> 4
	oPrint:Box( 200,020,580,720,"-2") 
	oPrint:Box( 200,020,580,630,"-2")  
	oPrint:Box( 200,020,580,320,"-2")  
	oPrint:Box( 200,020,580,180,"-2") 
	oPrint:Box( 200,020,580,630,"-2")
	oPrint:Box( 200,020,580,535,"-2")
	oPrint:Box( 200,020,580,445,"-2")
	oPrint:Box( 200,020,580,360,"-2")
	oPrint:Box( 200,020,580,340,"-2")
	oPrint:Box( 200,020,580,320,"-2")
	oPrint:Box( 200,020,580,290,"-2")
	oPrint:Box( 200,020,580,200,"-2")
	oPrint:Box( 200,020,580,180,"-2")
	oPrint:Box( 200,020,580,145,"-2")
	oPrint:Box( 200,020,580,080,"-2")
	oPrint:Box( 200,020,580,050,"-2")
EndIF
	
Return()      

//---------------------------------------------------------------------------
/*/{Protheus.doc} R109TotDia
Realiza a Impressao dos Totalizadores por Dia 

@Param aTotDia - Valor Total Diario a ser impresso
	   cDia    - Dia a Ser Impresso

@Return ( Nil )	     
	   
@Author Fabio Santana
@Since 31/10/2012
@Version 1.0
/*/                                                                                           
//--------------------------------------------------------------------------
Function R109TotDia( aTotDia , cDia )  

Local nlI 		:= 0

Default cDia    := " " 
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
		oPrint:SayAlign( nLin, 210, STR0039 + cDia, oArial08N ,100, 100 , , 0 )  //"SUB-TOTAL DO DIA: " 
				
		For nlI := 1 To Len(aTotDia)			
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Existe valores de totalizacao de ICMS para impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( aTotDia[nlI, 1] + aTotDia[nlI, 2] + aTotDia[nlI, 3] ) > 0			
				oPrint:SayAlign( nLin, 343, Transform( aTotDia[nlI, 1], cPicture ), oArial08 ,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 433, Transform( aTotDia[nlI, 2], cPicture ), oArial08 ,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 525, Transform( aTotDia[nlI, 3], cPicture ), oArial08 ,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 234, aTotDia[nlI, 4], oArial08 ,100, 100 , , 1 )
				nLin += 10
			EndIf										
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reinicializo as variaveis para a impressao do total do proximo dia³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aTotDia[nlI, 1] := 0
			aTotDia[nlI, 2] := 0
			aTotDia[nlI, 3] := 0
			aTotDia[nlI, 4] := ""
		Next nlI
	EndIf

	oPrint:SayAlign( nLin, 235, STR0040, oArial08 ,100, 100 , , 1 )
	oPrint:SayAlign( nLin, 618, Transform( nQuantAtu, cPicture ), oArial08 ,100, 100 , , 1 )
	
	nLin += 10
	
Return ( Nil )

//---------------------------------------------------------------------------
/*/{Protheus.doc} R109TotPer
Realiza a Impressao dos Totalizadores por Mes para os Registros de Entrada 
e Saida (P1/P1A)

@Param aTotPer - Valor Total Mensal a ser impresso

@Return ( Nil )	     
	   
@Author Fabio Santana 
@Since 01/11/2012
@Version 1.0
/*/  
//--------------------------------------------------------------------------
Function R109TotPer( aTotPer )   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do Array aTotPer         ³
//³                                   ³
//³Posicao 1 - Base de Calculo de ICMS³
//³Posicao 2 - Valor de ICMS          ³
//³Posicao 3 - Base de Calculo de IPI ³
//³Posicao 4 - Valor do IPI           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nlI := 0          
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem valores a serem impressos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aTotPer) > 0                                           
	         		
		oPrint:SayAlign( nLin, 210, STR0041, oArial08  ,100, 100 , , 0 )
	
		For nlI := 1 To Len(aTotPer)			
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Existe valores de totalizacao de ICMS para impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			If ( aTotPer[nlI, 1] + aTotPer[nlI, 2] + aTotPer[nlI, 3] ) > 0	
				oPrint:SayAlign( nLin, 343, Transform( aTotPer[nlI, 1], cPicture ), oArial08 ,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 433, Transform( aTotPer[nlI, 2], cPicture ), oArial08 ,100, 100 , , 1 )    
				oPrint:SayAlign( nLin, 525, Transform( aTotPer[nlI, 3], cPicture ), oArial08 ,100, 100 , , 1 )
				oPrint:SayAlign( nLin, 234, aTotPer[nlI, 4], oArial08 ,100, 100 , , 1 )
				nLin += 10
			EndIF										
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reinicializo as variaveis para a impressao do total do proximo dia³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								
			aTotPer[nlI, 1] := 0
			aTotPer[nlI, 2] := 0
			aTotPer[nlI, 3] := 0
			aTotPer[nlI, 4] := ""
		
		Next nlI
	EndIf
	
	oPrint:SayAlign( nLin, 235, STR0040, oArial08 ,100, 100 , , 1 )
	oPrint:SayAlign( nLin, 618, Transform( nQuantAtu, cPicture ), oArial08 ,100, 100 , , 1 )

	nLin += 10	 	        
	
Return ( Nil )	

//-------------------------------------------------------------------
/*/{Protheus.doc} R109Transp
Realiza a Impressao dos valores a Transportar dos relatorios

@Param	aTransp - Array com os valores de Transporte
		nPag	- Pagina Atual do Relatorio
		
@Return ( Nil )		

@author Fabio Santana
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function R109Transp( aTransp )   

Local nlI := 0          
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem valores a serem impressos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aTransp) > 0                                           
	         		
		oPrint:SayAlign( nLin, 210, STR0042, oArial08  ,100, 100 , , 0 )
	
		For nlI := 1 To Len(aTransp)			
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se Existe valores de totalizacao de ICMS para impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:SayAlign( nLin, 343, Transform( aTransp[nlI, 1], cPicture ), oArial08 ,100, 100 , , 1 )
			oPrint:SayAlign( nLin, 433, Transform( aTransp[nlI, 2], cPicture ), oArial08 ,100, 100 , , 1 )
			oPrint:SayAlign( nLin, 525, Transform( aTransp[nlI, 3], cPicture ), oArial08 ,100, 100 , , 1 )
			oPrint:SayAlign( nLin, 234, aTransp[nlI, 4], oArial08 ,100, 100 , , 1 )
			nLin += 10
													
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reinicializo as variaveis para a impressao do total do proximo dia³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		Next nlI
	EndIf 
	
	oPrint:SayAlign( nLin, 235, STR0040, oArial08 ,100, 100 , , 1 )
	oPrint:SayAlign( nLin, 618, Transform( nQuantAtu, cPicture ), oArial08 ,100, 100 , , 1 )
	
	nLin += 10		        
	
Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} R109QryPrn
Realiza a Query Principal para a impressao do relatorio P1/P1A

@Param cAliasQry - Variavel para gravacao do Retorno da Query
       cTipoMov  - Define se a movimentacao eh Entrada (E) ou Saida (S)
       
@Return ( Nil )       

@author Fabio Vessoni
@since 31/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function R109QryPrn( cAliasQry, cTipoMov )          

Local cWhere 	 := " " 

Default cTipoMov := "S"       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtro pela Data de Entrada/Saida da NF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cWhere := "%C20.C20_DTES >= '" + DTOS(MV_PAR05) + "' AND C20.C20_DTES <='" + DTOS(MV_PAR06) + "' " 
If !Empty(AllTrim(MV_PAR01)) .Or. !Empty(AllTrim(MV_PAR02))
	cWhere += " AND C1L.C1L_ID >= '" + AllTrim(MV_PAR01) + "' AND C1L.C1L_ID <='" + AllTrim(MV_PAR02) + "' "            
EndIf
If !Empty(AllTrim(MV_PAR03)) .Or. !Empty(AllTrim(MV_PAR04))
	cWhere += " AND C1L.C1L_TIPITE >= '" + AllTrim(MV_PAR03) + "' AND C1L.C1L_TIPITE <='" + AllTrim(MV_PAR04) + "' "            
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³No caso das Notas Fiscais de Entrada considero apenas os tributos de³
//³ICMS e IPI                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cWhere += " AND C3S.C3S_CODIGO IN ('02','03','04','05') "

cWhere += " AND C02.C02_CODIGO <> '02' "

cWhere += " AND C01.C01_CODIGO NOT IN ('07','21','22') " 

cWhere += " AND C20.C20_FILIAL = '" + xFilial( "C20" ) + "' "

cWhere += " AND C20.D_E_L_E_T_ = ''%" 

BeginSql Alias cAliasQry
                
    SELECT
		DISTINCT C2C.R_E_C_N_O_ C2CREC,  C1L.C1L_CODIGO, C1L.C1L_DESCRI, C1L.C1L_ID, C1L.C1L_TIPITE, C1L.C1L_ESTOQ, C01.C01_CODIGO, C3S.C3S_CODIGO, 
		C1O.C1O_CODIGO, C0Y.C0Y_CODIGO, C2C.C2C_CODOBS, C20.C20_SERIE , C20.C20_NUMDOC, C20.C20_DTDOC,
		C20.C20_DTES  , C20.C20_VLDOC,	C20.C20_CODMOD, C35.C35_BASE, C35.C35_VALOR , C35.C35_VLOUTR, C35.C35_VLISEN , C02.C02_CODIGO, C30.C30_QUANT,
		C6Y.C6Y_CODIGO, C6Y.C6Y_QTDEST, C6Y.C6Y_ESTOQ, C0A.C0A_CODIGO, C1J.C1J_CODIGO	
    FROM 
        %Table:C1L% C1L                                                                                                         
   		LEFT JOIN %Table:C6Y% C6Y ON ( C6Y.C6Y_FILIAL = %xFilial:C6Y% AND C6Y.C6Y_CODIGO = C1L.C1L_ID      AND C6Y.%NotDel% ) 
		LEFT JOIN %Table:C30% C30 ON ( C30.C30_FILIAL = %xFilial:C30% AND C30.C30_CODITE = C1L.C1L_ID      AND C30.%NotDel% )                                                                              		
		LEFT JOIN %Table:C20% C20 ON ( C20.C20_FILIAL = %xFilial:C20% AND C20.C20_CHVNF  = C30.C30_CHVNF   AND C20.%NotDel% )                                                  
		LEFT JOIN %Table:C35% C35 ON ( C35.C35_FILIAL = %xFilial:C35% AND C35.C35_CHVNF  = C30.C30_CHVNF   AND C35.C35_NUMITE = C30.C30_NUMITE AND C35.%NotDel% )                      
		LEFT JOIN %Table:C2C% C2C ON ( C2C.C2C_FILIAL = %xFilial:C2C% AND C2C.C2C_CHVNF  = C35.C35_CHVNF   AND C2C.%NotDel% )                                                  
		LEFT JOIN %Table:C01% C01 ON ( C01.C01_FILIAL = %xFilial:C01% AND C01.C01_ID     = C20.C20_CODMOD  AND C01.%NotDel% )
		LEFT JOIN %Table:C3S% C3S ON ( C3S.C3S_FILIAL = %xFilial:C3S% AND C3S.C3S_ID     = C35.C35_CODTRI  AND C3S.%NotDel% )
		LEFT JOIN %Table:C0Y% C0Y ON ( C0Y.C0Y_FILIAL = %xFilial:C0Y% AND C0Y.C0Y_ID     = C30.C30_CFOP    AND C0Y.%NotDel% )
		LEFT JOIN %Table:C1O% C1O ON ( C1O.C1O_FILIAL = %xFilial:C1O% AND C1O.C1O_ID     = C20.C20_CODCTA  AND C1O.%NotDel% )
		LEFT JOIN %Table:C02% C02 ON ( C02.C02_FILIAL = %xFilial:C02% AND C02.C02_ID     = C20.C20_CODSIT  AND C02.%NotDel% )                                                                             		    
		LEFT JOIN %Table:C0A% C0A ON ( C0A.C0A_FILIAL = %xFilial:C0A% AND C0A.C0A_ID     = C1L.C1L_CODNCM  AND C0A.%NotDel% )                                                                             			
		LEFT JOIN %Table:C1J% C1J ON ( C1J.C1J_FILIAL = %xFilial:C1J% AND C1J.C1J_ID     = C1L.C1L_UM      AND C1J.%NotDel% )                                                                             		

	WHERE
		%Exp:cWhere%    
	ORDER BY 
		C1L.C1L_CODIGO, C20.C20_DTES, C20.C20_SERIE, C20.C20_NUMDOC
EndSql                                                     

DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} R109TerIni
Inicializacao da Impressao do Termo de Abertura       

@Return ( Nil )

@author Fabio Santana
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function R109TerIni( )

Local cTermoAb	:= GetNewPar( "MV_TAFP3A", "TAFP3A.TRM" )
Local nLargMax  := 220      
                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi solicitada a impressao dos termos e se realmente se trata de ³
//³uma entrada                                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nImpTerm == 2 .Or. nImpTerm == 3)
	oPrint:StartPage()
		xFunImpTer( cTermoAb, nLargMax, cPerg )
	oPrint:EndPage()		
Endif                                       

Return ( Nil )          

//-------------------------------------------------------------------
/*/{Protheus.doc} R109TerEnc
Inicializacao da Impressao do Termo de Abertura 

@Return ( Nil )

@author Fabio Santana
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function R109TerEnc( )

Local cTermoEn	:= GetNewPar("MV_TAFP3E","TAFP3E.TRM")
Local nLargMax  := 220          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se foi solicitada a impressao dos termos e se realmente se trata de ³
//³uma entrada                                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nImpTerm == 2 .Or. nImpTerm == 3)
	oPrint:StartPage()
		xFunImpTer( cTermoEn, nLargMax, cPerg )
	oPrint:EndPage()  
Endif

Return ( Nil )      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR106   ºAutor  ³Fabio V Santana     º Data ³  26/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria a tabela temporaria para posterior inclusao de dados  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaTRB()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao da tabela temporaria³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAlias := "TRB"
	aStru	:=	{}		

	aAdd( aStru,{ cAlias+"_PROD",	   "C",	060,	0 } )
	aAdd( aStru,{ cAlias+"_ESPECI",   "C",	003,	0 } )
	aAdd( aStru,{ cAlias+"_SERIE",	   "C",	020,	0 } )
	aAdd( aStru,{ cAlias+"_NUMERO",	   "C",	060,	0 } )
	aAdd( aStru,{ cAlias+"_DTDOC",	   "C",	008,	0 } )
	aAdd( aStru,{ cAlias+"_DIA",	   "C",	002,	0 } )	
	aAdd( aStru,{ cAlias+"_CONTA",    "C",	100,	0 } )
	aAdd( aStru,{ cAlias+"_FISCAL",	   "C",	006,	0 } )
	aAdd( aStru,{ cAlias+"_SAIENT",	   "C",	001,	0 } )  
	aAdd( aStru,{ cAlias+"_COD",	   "C",	001,	0 } )	
	aAdd( aStru,{ cAlias+"_QUANT",    "N",	018,	2 } )	
	aAdd( aStru,{ cAlias+"_VALOR",    "N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_VALIPI",   "N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_ESTOQ",    "N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_NCM",	   "C",	008,	0 } )
	aAdd( aStru,{ cAlias+"_UM",		   "C",	010,	0 } )		
	aAdd( aStru,{ cAlias+"_FLAG",	   "C",	001,	0 } )		
	aAdd( aStru,{ cAlias+"_OBS",	   "C",	220,	0 } )
	
	cArq	:=	'TRB'  
	cArq2	:=	CriaTrab(aStru)  
	cIndice :=	"TRB_PROD+TRB_NUMERO+TRB_SERIE+TRB_ESPECI+TRB_FISCAL+TRB_COD"
	dbUseArea(.T.,__localdriver,cArq2,cArq)
	
	IndRegua(cArq,cArq2,cIndice)
	    
Return (carq)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR109   ºAutor  ³Fabio V Santana     º Data ³  23/11/12   º±±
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

Local nTamCodCtb := 0   
Local cObs		 := ""
Local cCod		 := ""  
Local lAbortPrint:=.F.
Local cProd 	 := ""
Local cEsp		 := ""
Local lEntrada	 := .F.	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta arquivo temporario  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	DbSelectArea( cAliasQry )
	( cAliasQry )->( DbGoTop( ) )
	
	While !(cAliasQry)->(eof())
		If Interrupcao(@lAbortPrint)
			Exit
		Endif		
  		
		If !Empty((cAliasQry)->C6Y_ESTOQ)
			If (cAliasQry)->C6Y_ESTOQ == "1"
				cCod := "1"  
			ElseIf(cAliasQry)->C6Y_ESTOQ == "2"
				cCod := "2"  		
			Else
				cCod := "3"  		
			EndIf				
		Else
			If (cAliasQry)->C1L_ESTOQ == "1"
				cCod := "1"  
			ElseIf(cAliasQry)->C1L_ESTOQ == "2"
				cCod := "2"  		
			Else
				cCod := "3"  		
			EndIf	
		EndIF			
   	    
   	    If SubStr((cAliasQry)->C0Y_CODIGO,1,1) <= "3"
			lEntrada := .T.
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza a busca do campo MEMO atraves do retorno do RECNO ³
		//³da tabela C2C na query                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cObs := " "
		cEsp := XFUNMNot((cAliasQry)->C20_CODMOD)
		
		If (cAliasQry)->C2CREC > 0      
			DbSelectArea("C2C")
				C2C->(MsGoto((cAliasQry)->C2CREC))
				cObs  := C2C->C2C_DESCRI
			DbSelectArea(cAliasQry)
		EndIf		 
	    
	    If (cArq)->(DbSeek((cAliasQry)->C1L_CODIGO+(cAliasQry)->C20_NUMDOC+(cAliasQry)->C20_SERIE+cEsp))	    	 	    	 	    	   						
			RecLock(cArq,.F.) 			 			
	  	    (cArq)->TRB_VALOR  += (cAliasQry)->C35_BASE 
 	        (cArq)->TRB_VALIPI += (cAliasQry)->C35_VALOR     
  			(cArq)->TRB_QUANT  += (cAliasQry)->C30_QUANT       
 		Else 			 			
	 		RecLock(cArq,.T.)	  	           	  	       	  	
			(cArq)->TRB_PROD   	:= Right(AllTrim((cAliasQry)->C1L_CODIGO),20) + " - " + Left(AllTrim((cAliasQry)->C1L_DESCRI),100)
	  	    (cArq)->TRB_ESPECI := cEsp	  	    
	  	    (cArq)->TRB_SERIE  := (cAliasQry)->C20_SERIE  	         
	  	    (cArq)->TRB_NUMERO := (cAliasQry)->C20_NUMDOC   	        
	  	    (cArq)->TRB_DTDOC  := (cAliasQry)->C20_DTDOC 	  	     	  	    	  	    
	  	    	 
	  	    If Len(AllTrim((cAliasQry)->C1O_CODIGO )) > 20
		  	    nTamCodCtb := 20
	  	    Else
				nTamCodCtb := Len(AllTrim((cAliasQry)->C1O_CODIGO)) 	  	    	
	  	    EndIF
	  	    
	  	    (cArq)->TRB_CONTA  := Right(AllTrim((cAliasQry)->C1O_CODIGO),nTamCodCtb)		
			(cArq)->TRB_SAIENT := If(lEntrada,"E","S")	  	    
	  	    (cArq)->TRB_FISCAL := (cAliasQry)->C0Y_CODIGO   	        
	  	    (cArq)->TRB_COD    := cCod
			(cArq)->TRB_QUANT  := (cAliasQry)->C30_QUANT
	  	    (cArq)->TRB_VALOR  := (cAliasQry)->C35_BASE
	   	    (cArq)->TRB_VALIPI := (cAliasQry)->C35_VALOR
			(cArq)->TRB_OBS := AllTrim(cObs)
	   	                
            If cProd <> (cAliasQry)->C1L_CODIGO  
				(cArq)->TRB_ESTOQ	:= (cAliasQry)->C6Y_QTDEST 
				(cArq)->TRB_NCM	    := (cAliasQry)->C0A_CODIGO
				(cArq)->TRB_UM		:= (cAliasQry)->C1J_CODIGO		           
				(cArq)->TRB_FLAG := "S"			 
            EndIf                                                                                                                                     
			
			cProd := (cAliasQry)->C1L_CODIGO 
			lEntrada := .F.

 	     EndIf
  	          			      	             	      	        	        	        	      	        	    
		 (cArq)->(MsUnLock())	
		 (cAliasQry)->(DbSkip()) 					 			      
	EndDo 
    
	(cAliasQry)->(DBCLOSEAREA())

Return
