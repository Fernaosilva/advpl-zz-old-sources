#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TAFR106.CH"

#DEFINE IMP_SPOOL 	2
#Define cPicture 	"@E 999,999,999,999,999.99"
#Define cCodTICM 	"02/03/04/09/17"   
#Define cCodTIPI 	"05" 
#Define oArial06	TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
#Define oArial09N	TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR106   ºAutor  ³Fabio V. Santana    º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TAFR106()

Local cAliasQry  := GetNextAlias() 
Local nFil		 := 0
Local nPrintType := 0
Local nLocal     := 0
Local aDevice    := {} 
Local cTitulo	 := STR0001 //"LIVRO_ENTRADA_P1A" 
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

Private Nomeprog     := "TAFR106"                   
Private cPerg 		 := "TAFR106" 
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

oSetup := FWPrintSetup():New(nFlags, "P1/A")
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
			MsgAlert(OemToAnsi(STR0007))	
		EndIf		
	EndIf       
	   
	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ__¿
       //³Guardo a Filial Corrente para seguir na impressao apos executar as³
       //³querys                                                            ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ__Ù
       cFil := FWGETCODFILIAL
       If Len( aLisFil ) > 0 
           For nFil := 1 To Len( aLisFil )
             If ( aLisFil[nFil,1] ) 
                    
             	SM0->(MsSeek (cEmpAnt+aLisFil[nFil,2], .T.))
                cFilAnt := FWGETCODFILIAL
                xFunQryPrn( @cAliasQry, "E" )
                    
                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                //³Carrego tabela Temporaria³
                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                AddTrb( cAliasQry, @cArq )      
                           
             EndIf
           Next nFil 
       Else
           xFunQryPrn( @cAliasQry, "E" )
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
             
       MsgRun( STR0003, "", {|| CursorWait(), R106Imp( cArq, oSetup ) ,CursorArrow() } ) //" Gerando Livro de Entrada P1 "
Else
	MsgInfo( STR0002 )//"Relatório cancelado pelo usuário."
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
EndIf	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R106Imp   ºAutor  ³Microsiga           º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R106Imp( cArq, oSetup )

Local nX		  := 0
Local nY		  := 0 
Local nTamCodPar  := 0
Local nTamCodCtb  := 0
Local cCod		  := ""
Local cDia		  := ""
Local cQuery	  := ""
Local aTransp	  	:= { {0,0,0,0}, {0,0,0,0}, {0,0,0,0} , {0,0,0,0 }}
Local aTotDia	  	:= { {0,0,0,0,.F.}, {0,0,0,0,.F.}, {0,0,0,0,.F.},{0,0,0,0,.F. } }	
Local aTotPer	  	:= { {0,0,0,0,.F.}, {0,0,0,0,.F.}, {0,0,0,0,.F.},{0,0,0,0,.F.} }	
Local aUF	      := {} 
Local aValCFOP	  := {} 
Local aStru		  := {} 
Local cAlias	  := ""
Local cIndice	  := "" 
Local cChvNota	  := ""	 
Local cObs 		  := " " 
Local lCancelada  := .F.       
Local nLinObs	  :=  0

PRIVATE nPag		:= 0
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
	xFunTerIni( "E" )
	xFunTerEnc( "E" )
	oPrint:Preview()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se no período informado houve movimentacoes,³
	//³se nao houve, imprime pagina com a mensagem:       ³
	//³"NAO HOUVE MOVIMENTO"                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArq)
	IF (cArq)->(EOF())

		xFunTerIni( "E" )
		nLin := 345
		xFunLayout(4,@nPag,"P1A")
		
		oPrint:Say( nLin,250,STR0005,oArial09N)
					
		(cArq)->(DBCloseArea())
		
		oPrint:EndPage()
		
		xFunTerEnc()
		oPrint:Preview()
	
		Return
	ENDIF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Indica se deve imprimir o termo de abertura do relatorio.³
	//³Quebrando pelo numero de paginas por Feixe.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 3   	
		xFunTerIni( "E" )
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
	xFunEstru(,"P1A")
	nLin:=210                                   
	oPrint:SayAlign( 115,60,Transform(StrZero(nPag,6),"@R 999.999"),oArial06,100,100,,0)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia a impressão do relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	While !(cArq)->(eof())
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Define se o relatorio tera quebra de total diario³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTotDia
			If cDia <> SubStr(DTOC(STOD((cArq)->TRB_ENTRAD)),1,2)								
				xFunTotDia(aTotDia,cDia,"P1A")			
			EndIF
		EndIF      
		
		lCancelada := .F.
			
		nLin += 10
	   	
	   	If AllTrim((cArq)->TRB_OBS) == STR0006 .Or. !(AllTrim((cArq)->TRB_ICMIPI) $ cCodTICM .Or. (cArq)->TRB_ICMIPI == cCodTIPI)
            
			lCancelada := .T.
			
			/*If nLinObs >= nLin  
				nLin 	:= ( nLinObs + 5 )
				nLinObs := 0   
			EndIf
 			*/
 			If cChvNota <> (cArq)->TRB_NUMERO+(cArq)->TRB_SERIE+(cArq)->TRB_ESPECI
	   			oPrint:SayAlign( nLin,021,DTOC(STOD((cArq)->TRB_ENTRAD)),oArial06,100,100,,0)
				oPrint:SayAlign( nLin,070,(cArq)->TRB_ESPECI,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,100,(cArq)->TRB_SERIE,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,150,(cArq)->TRB_NUMERO,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,200,DTOC(STOD((cArq)->TRB_DTDOC)),oArial06,100,100,,0)
				oPrint:SayAlign( nLin,232,(cArq)->TRB_CODIGO,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,305,(cArq)->TRB_UF,oArial06,100,100,,0)
				oPrint:SayAlign( nLin,720,(cArq)->TRB_OBS,oArial06,100,100,,0)		   						   		

				If AllTrim((cArq)->TRB_OBS) <> STR0006
					oPrint:SayAlign( nLin,275,TRANSFORM((cArq)->TRB_VCONT,cPicture),oArial06,100, 100 , , 1 )
	   	        EndIF
		
		   	   	nLinObs := nLin + Int( ( ( Len( Alltrim( (cArq)->TRB_OBS ) ) / 18 ) * 10 ) )

	   	   EndIf
		    
		    cChvNota := (cArq)->TRB_NUMERO+(cArq)->TRB_SERIE+(cArq)->TRB_ESPECI 		    
 		    (cArq)->(DbSkip())
   	        Loop    
	   	EndIf
	   	
	   	If cChvNota <> (cArq)->TRB_NUMERO+(cArq)->TRB_SERIE+(cArq)->TRB_ESPECI
	
			/*If nLinObs >= nLin  
				nLin 	:= ( nLinObs + 5 )
				nLinObs := 0   
			EndIf
		*/
		   	oPrint:SayAlign( nLin,021,DTOC(STOD((cArq)->TRB_ENTRAD)),oArial06,100,100,,0)
			oPrint:SayAlign( nLin,070,(cArq)->TRB_ESPECI,oArial06,100,100,,0)
			oPrint:SayAlign( nLin,100,(cArq)->TRB_SERIE,oArial06,100,100,,0)
			oPrint:SayAlign( nLin,150,(cArq)->TRB_NUMERO,oArial06,100,100,,0)
			oPrint:SayAlign( nLin,200,DTOC(STOD((cArq)->TRB_DTDOC)),oArial06,100,100,,0)
			oPrint:SayAlign( nLin,232,(cArq)->TRB_CODIGO,oArial06,100,100,,0)
			oPrint:SayAlign( nLin,305,(cArq)->TRB_UF,oArial06,100,100,,0)
			oPrint:SayAlign( nLin,275,TRANSFORM((cArq)->TRB_VCONT,cPicture),oArial06,100, 100 , , 1 )
			oPrint:SayAlign( nLin,380,(cArq)->TRB_CONTA,oArial06,100,100,,0)
			oPrint:SayAlign( nLin,431,(cArq)->TRB_FISCAL,oArial06,100,100,,0)
			oPrint:SayAlign( nLin,720,(cArq)->TRB_OBS,oArial06,100,100,,0)
		
			nLinObs := nLin + Int( ( ( Len( Alltrim( (cArq)->TRB_OBS ) ) / 18 ) * 10 ) )														
		
		Endif
		  			   	
		oPrint:SayAlign( nLin,465,If(AllTrim((cArq)->TRB_ICMIPI)==cCodTIPI,"IPI","ICMS"),oArial06,100,100,,0)
		oPrint:SayAlign( nLin,509,(cArq)->TRB_COD,oArial06,100,100,,0)
		oPrint:SayAlign( nLin,495,TRANSFORM((cArq)->TRB_BASE,cPicture),oArial06,100, 100 , , 1 )
		oPrint:SayAlign( nLin,535,TRANSFORM((cArq)->TRB_ALIQ,cPicture),oArial06,100, 100 , , 1 )
		oPrint:SayAlign( nLin,615,TRANSFORM((cArq)->TRB_IMP,cPicture),oArial06,100, 100 , , 1 )
	   	
	   	cChvNota := (cArq)->TRB_NUMERO+(cArq)->TRB_SERIE+(cArq)->TRB_ESPECI
	   			   			   			   			   			   			   			   			   			   			   			   			   			   			   			   			   			   	
		If AllTrim((cArq)->TRB_ICMIPI) $ cCodTICM 		   	
		   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aglutina Totais ICMS  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cArq)->TRB_COD == "1 "
				
				If !lCancelada													
					aTotDia[1,1] += (cArq)->TRB_BASE
					aTotDia[1,2] += (cArq)->TRB_IMP
				
					aTotPer[1,1] += (cArq)->TRB_BASE
					aTotPer[1,2] += (cArq)->TRB_IMP
				
					aTransp[1,1] += (cArq)->TRB_BASE 
					aTransp[1,2] += (cArq)->TRB_IMP 
				Else
					aTotDia[1,5] := .T.                
					aTotPer[1,5] := .T.
					aTransp[1,5] := .T.				
				EndIf         
				
			ElseIf (cArq)->TRB_COD == "2 "
				
				If !lCancelada																	
					aTotDia[2,1] += (cArq)->TRB_BASE			
					aTotPer[2,1] += (cArq)->TRB_BASE				
					aTransp[2,1] += (cArq)->TRB_BASE
				Else
					aTotDia[2,5] := .T.                
					aTotPer[2,5] := .T.
					aTransp[2,5] := .T.								
				EndIf                  
				
			ElseIf (cArq)->TRB_COD == "3 "       
			
				If !lCancelada																				
					aTotDia[3,1] += (cArq)->TRB_BASE			
					aTotPer[3,1] += (cArq)->TRB_BASE				
					aTransp[3,1] += (cArq)->TRB_BASE
				Else
					aTotDia[3,5] := .T.                
					aTotPer[3,5] := .T.
					aTransp[3,5] := .T.													
				EndIf
			ElseIf alltrim((cArq)->TRB_COD) == "ST"  				
				If !lCancelada														
					aTotDia[4,1] += (cArq)->TRB_BASE        														 					
					aTotPer[4,1] += (cArq)->TRB_BASE       														 										
					aTransp[4,1] += (cArq)->TRB_BASE					
				Else
					aTotDia[4,5] := .T.                
					aTotPer[4,5] := .T.	
				EndIf
			
			EndIf																																			
	
		ElseIf (cArq)->TRB_ICMIPI == cCodTIPI
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Aglutina Totais IPI            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cArq)->TRB_COD == "1 "
				If !lCancelada																	
					aTotDia[1,3] += (cArq)->TRB_BASE
					aTotDia[1,4] += (cArq)->TRB_IMP
	
					aTotPer[1,3] += (cArq)->TRB_BASE
					aTotPer[1,4] += (cArq)->TRB_IMP
					
					aTransp[1,3] += (cArq)->TRB_BASE
					aTransp[1,4] += (cArq)->TRB_IMP
				Else
					aTotDia[1,5] := .T.                
					aTotPer[1,5] := .T.
					aTransp[1,5] := .T.																		
				EndIf
			ElseIf (cArq)->TRB_COD == "2 "       
				If !lCancelada																	
					aTotDia[2,3] += (cArq)->TRB_BASE
					aTotPer[2,3] += (cArq)->TRB_BASE				
					aTransp[2,3] += (cArq)->TRB_BASE
				Else
					aTotDia[2,5] := .T.                
					aTotPer[2,5] := .T.
					aTransp[2,5] := .T.																												
				EndIf
			ElseIf (cArq)->TRB_COD == "3 "   				
				If !lCancelada																	
					aTotDia[3,3] += (cArq)->TRB_BASE
					aTotPer[3,3] += (cArq)->TRB_BASE				
					aTransp[3,3] += (cArq)->TRB_BASE
				Else
					aTotDia[3,5] := .T.                
					aTotPer[3,5] := .T.
					aTransp[3,5] := .T.																																	
				EndIf
			ElseIf (cArq)->TRB_COD == "ST"  												 								
				If !lCancelada		
					aTotDia[4,1] += (cArq)->TRB_BASE  		
					aTotPer[4,1] += (cArq)->TRB_BASE  													
					aTransp[4,1] += (cArq)->TRB_BASE  																					
				Else
					aTotDia[4,5] := .T.
					aTotPer[4,5] := .T.		
				EndIf		
			
	        EndIf														
   		EndIf    		
  		
  		If !lCancelada
			If ((nPos := aScan (aUF, {|aX| aX[1] == (cArq)->TRB_UF .And. aX[2] == (cArq)->TRB_ICMIPI .And. aX[3] == (cArq)->TRB_COD}))==0)
				AADD(aUF,{(cArq)->TRB_UF,(cArq)->TRB_ICMIPI,(cArq)->TRB_COD,0,0,0,0})			
	                
	            nPos := Len(aUF)
		    	
			   	If ALLTRIM(aUF[nPos][3]) == "1" 
		    		aUF[nPos][4] += (cArq)->TRB_BASE
					aUF[nPos][5] += (cArq)->TRB_IMP
	            ElseIf ALLTRIM(aUF[nPos][3]) == "2" 
	    			aUF[nPos][6] += (cArq)->TRB_BASE                
		        ElseIf ALLTRIM(aUF[nPos][3]) == "3" 
	    			aUF[nPos][7] += (cArq)->TRB_BASE                
				Endif
	       	Else
		   		If ALLTRIM(aUF[nPos][3]) == "1" 
	    			aUF[nPos][4] += (cArq)->TRB_BASE
					aUF[nPos][5] += (cArq)->TRB_IMP
	            ElseIf ALLTRIM(aUF[nPos][3]) == "2" 
	    			aUF[nPos][6] += (cArq)->TRB_BASE                
		       	ElseIf ALLTRIM(aUF[nPos][3]) == "3" 
	    			aUF[nPos][7] += (cArq)->TRB_BASE                
				Endif
			EndIf 
					
			If ((nPos := aScan (aValCFOP, {|aX| aX[1] == (cArq)->TRB_FISCAL .And. aX[2] == (cArq)->TRB_ICMIPI .And. aX[3] == (cArq)->TRB_COD}))==0)
				AADD(aValCFOP,{(cArq)->TRB_FISCAL,(cArq)->TRB_ICMIPI,(cArq)->TRB_COD,(cArq)->TRB_VCONT,(cArq)->TRB_BASE,(cArq)->TRB_IMP,SubStr((cArq)->TRB_FISCAL,1,1)})
			Else
				aValCFOP[nPos][4] += (cArq)->TRB_VCONT
				aValCFOP[nPos][5] += (cArq)->TRB_BASE
				aValCFOP[nPos][6] += (cArq)->TRB_IMP
			EndIf
		EndIf		
		
		cDia	:=	SubStr(DTOC(STOD((cArq)->TRB_ENTRAD)),1,2) 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¸
		//³Quebra a pagina.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 470 .Or. nLinObs > 470
			
		/*	If nLinObs >= nLin  
				nLin 	:= ( nLinObs + 5 )
				nLinObs := 0   
			EndIf
			*/
			If Len(aTransp) > 0				
				xFunTransp( aTransp, "P1A", nPag )
				nLin := 210
				xFunLayout(1,@nPag,"P1A")			
			EndIf		  
        EndIf
                                             
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quebra por Feixe³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nPag > nQtFeixe .And. nImpTerm == 3
			xFunTerEnc( "E" )	
			xFunTerIni( "E" )		
		EndIf

	(cArq)->(DbSkip()) 		
	EndDo
	
	If nLinObs >= nLin  
		nLin 	:= ( nLinObs + 5 )
		nLinObs := 0   
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime total do ultimo dia.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 	
	If lTotDia
		xFunTotDia(aTotDia,cDia,"P1A")
	EndIF	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Totaliza por Mes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTotMes   
		nLin += 10
		xFunTotPer( aTotPer, "P1A" ) 
		nLin += 10
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pagina Totalizadora por CFOP³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aValCFOP) > 0
		
		aValCFOP := aSort(aValCFOP,,, { |x, y| x[1] + x[2] + x[3]  < y[1] + y[2] + y[3]})

		nPos1 := aScan (aValCFOP, {|aX| aX[7] == "1"} )
		nPos2 := aScan (aValCFOP, {|aX| aX[7] == "2"} )
		nPos3 := aScan (aValCFOP, {|aX| aX[7] == "3"} )
		
		xFunTCFOP( aValCFOP, nPos1 , nPos2 , nPos3 ,"P1A",@nPag)
        
    EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pagina totalizadora por UF³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lLisEstOri	
		xFunTotEst( aUF, "P1A", nPag )	
	EndIF	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime termo de encerramento.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nImpTerm == 3
		xFunTerEnc()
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
	aAdd( aStru,{ cAlias+"_ENTRAD",	"C",	008,	0 } )
	aAdd( aStru,{ cAlias+"_ESPECI",	"C",	003,	0 } )
	aAdd( aStru,{ cAlias+"_SERIE",	"C",	020,	0 } )
	aAdd( aStru,{ cAlias+"_NUMERO",	"C",	060,	0 } )
	aAdd( aStru,{ cAlias+"_DTDOC",	"C",	008,	0 } )
	aAdd( aStru,{ cAlias+"_CODIGO",	"C",	060,	0 } )	
	aAdd( aStru,{ cAlias+"_UF",		"C",	002,	0 } )
	aAdd( aStru,{ cAlias+"_VCONT",	"N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_CONTA", 	"C",	100,	0 } )
	aAdd( aStru,{ cAlias+"_FISCAL",	"C",	006,	0 } )
	aAdd( aStru,{ cAlias+"_ICMIPI",	"C",	002,	0 } )            
	aAdd( aStru,{ cAlias+"_COD",	"C",	002,	0 } )
	aAdd( aStru,{ cAlias+"_BASE",	"N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_ALIQ",	"N",	008,	4 } )       
	aAdd( aStru,{ cAlias+"_IMP",	"N",	018,	2 } )
	aAdd( aStru,{ cAlias+"_OBS",	"C",	220,	0 } )
	
	cArq	:=	'TRB'  
	cArq2	:=	CriaTrab(aStru)  
	cIndice :=	"TRB_ENTRAD+TRB_SERIE+TRB_NUMERO+TRB_ICMIPI+TRB_FISCAL+TRB_COD"
	dbUseArea(.T.,__localdriver,cArq2,cArq)
	
	IndRegua(cArq,cArq2,cIndice)

Return cArq
             
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR106   ºAutor  ³Fabio V Santana     º Data ³  23/11/12   º±±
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

Local nTamCodPar := 0   
Local nTamCodCtb := 0   
Local cObs		 := ""
Local cCod		 := ""  
Local lAbortPrint	:=.F.	
Local nLaco 		:= 0
Local nTimePLine	:= 0


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta arquivo temporario  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	DbSelectArea( cAliasQry )
	( cAliasQry )->( DbGoTop( ) )
	While !(cAliasQry)->(eof())
		If Interrupcao(@lAbortPrint)
			Exit
		Endif		
         
	    If (cAliasQry)->C35_VLOUTR > 0
			cCod := "3 "
		Elseif (cAliasQry)->C35_VLISEN > 0
			cCod := "2 " 
		Elseif (cAliasQry)->C35_BASE > 0 .AND.(cAliasQry)->C3S_CODIGO=='04' //ALTERADO POR RRM - 28/10/14INCLUSAO DE DIFERENCIACAO PARA ST
			cCod := "ST" 
		Else
			cCod := "1 "
		EndIf 
		
		//Leandro Prado
		//Quando o VLOUTR e VLISEN forem maior que zero, significa que deve ter duas linhas no
		//relatório. Uma com o código 2 e outra com código 3. Por isso prepara o for abaixo
		//usando o valor da variável nTimePLine  
		If ((cAliasQry)->C35_VLOUTR > 0) .And. ((cAliasQry)->C35_VLISEN > 0)
			nTimePLine := 2
		ELSE 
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

	    		If (cArq)->(MsSeek((cAliasQry)->C20_DTES+(cAliasQry)->C20_SERIE+(cAliasQry)->C20_NUMDOC+(cAliasQry)->C3S_CODIGO+PadR((cAliasQry)->C0Y_CODIGO,6)+cCod))	    	 	    	 	    	   						
					RecLock(cArq,.F.) 			 			
	  	    			(cArq)->TRB_BASE 	+= (cAliasQry)->( iif( cCod$"3 " , IIF((cAliasQry)->C02_CODIGO=="05",0, C35_VLOUTR) , iif( cCod$"2 " , C35_VLISEN ,IIF((cAliasQry)->C02_CODIGO=="05",0, C35_BASE  ) )))
   	       			    (cArq)->TRB_IMP 	+= IIF((cAliasQry)->C02_CODIGO=="05",0,(cAliasQry)->C35_VALOR) 
 				Else 			 			
	 				RecLock(cArq,.T.)	  	           	  	       
	  	    			(cArq)->TRB_ENTRAD := (cAliasQry)->C20_DTES 
	  	   				 (cArq)->TRB_ESPECI := XFUNMNot((cAliasQry)->C20_CODMOD)
	  	    			(cArq)->TRB_SERIE  := (cAliasQry)->C20_SERIE  	         
	  	    			(cArq)->TRB_NUMERO := (cAliasQry)->C20_NUMDOC   	        
	  	    			(cArq)->TRB_DTDOC  := (cAliasQry)->C20_DTDOC 
	  	    
	  	    			If Len(AllTrim((cAliasQry)->C1H_CODPAR)) > 19
		  				    nTamCodPar := 19 
	  	  				Else
							nTamCodPar := Len(AllTrim((cAliasQry)->C1H_CODPAR)) 	  	    	
	  	   				 EndIF
	  	    
	  	    			(cArq)->TRB_CODIGO := Right(AllTrim((cAliasQry)->C1H_CODPAR),nTamCodPar)	  	    	  	    
	  	   				 (cArq)->TRB_UF 	   	:= (cAliasQry)->C09_UF   	        
	  	    			(cArq)->TRB_VCONT     := IIF((cAliasQry)->C02_CODIGO=="05",0,(cAliasQry)->C20_VLDOC )  	        
	  	    	 
	  	    			If Len(AllTrim((cAliasQry)->C1O_CODIGO )) > 12
		  	  			 	 nTamCodCtb := 12
	  	    			Else
							nTamCodCtb := Len(AllTrim((cAliasQry)->C1O_CODIGO)) 	  	    	
	  	   				EndIF
	  	    
	  	    			(cArq)->TRB_CONTA  := Right(AllTrim((cAliasQry)->C1O_CODIGO),nTamCodCtb)
	  	    
	  	    			(cArq)->TRB_FISCAL := (cAliasQry)->C0Y_CODIGO   	        
	  	    			(cArq)->TRB_ICMIPI := (cAliasQry)->C3S_CODIGO	  	        	         	       
	  	    			(cArq)->TRB_COD    := cCod   	          	             
	  	    			(cArq)->TRB_BASE   := (cAliasQry)->( iif( cCod$"3 " , IIF((cAliasQry)->C02_CODIGO=="05",0,(cAliasQry)->C35_VLOUTR) , iif( cCod$"2 " , C35_VLISEN ,IIF((cAliasQry)->C02_CODIGO=="05",0, C35_BASE )) ) )
	  	    			(cArq)->TRB_ALIQ   := IIF((cAliasQry)->C02_CODIGO=="05",0,(cAliasQry)->C35_ALIQ) 
	   	    			(cArq)->TRB_IMP    := IIF((cAliasQry)->C02_CODIGO=="05",0,(cAliasQry)->C35_VALOR) 

	   	   				If (cAliasQry)->C02_CODIGO == "02"
		   	 			   (cArq)->TRB_OBS := STR0006 //"NOTA CANCELADA"
		   				Elseif (cAliasQry)->C02_CODIGO=="05"
		   				   (cArq)->TRB_OBS := "NOTA INUTILIZADA"
		   				Else
							(cArq)->TRB_OBS := cObs
						EndIf
  	     
  	     		EndIf
  	          	 (cArq)->(MsUnLock())	
	 	
	 	Next nLaco
		
		(cAliasQry)->(DbSkip()) 					 			      
	
	EndDo 

	(cAliasQry)->(DBCLOSEAREA())

Return
