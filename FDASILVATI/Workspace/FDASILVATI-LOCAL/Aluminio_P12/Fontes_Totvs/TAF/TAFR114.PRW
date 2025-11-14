#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TAFR114.CH"  

#DEFINE IMP_SPOOL 2                                
#Define cPicture "@E 999,999,999,999,999.99" 
#Define cPictNcm "@R 9999.99.99"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR114   ºAutor  ³Fabio V. Santana    º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TAFR114()

Local cAliasQry :=  GetNextAlias() 
Local nPrintType := 0
Local nLocal     := 0
Local aDevice    := {}
Local aLisFil	 := {}
Local cTitulo	 := STR0001  //"LISTA DE OPERAÇÕES INTERESTADUAIS"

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

Private Nomeprog     := "TAFR114"                   
Private cPerg 		 := "TAFR114" 
Private oPrint	     := FWMSPrinter():New( cTitulo, IMP_SPOOL , .F., , .T., , oSetup ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na tabela C09 para pegar a descrição da UF por extenso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
XFUNUFID()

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
   
	If MV_PAR08 == 1  
		aLisFil  :=	xFunTelaFil(.T.)
		If Empty(aLisFil)
			MsgAlert(OemToAnsi(STR0002)) //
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
                R114QryPrn( @cAliasQry, "E" )
                    
                //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                //³Carrego tabela Temporaria³
                //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                AddTrb( cAliasQry, @cArq )      
                           
             EndIf
           Next nFil 
       Else
           R114QryPrn( @cAliasQry, "E" )
             //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
             //³Carrego tabela Temporaria³
             //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           AddTrb( cAliasQry, @cArq )                
       EndIf    
             
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³Retorno a filial original para impressao do relatorio³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      SM0->(MsSeek (cEmpAnt+cFil, .T.))
      cFilAnt := FWGETCODFILIAL               
      R114Fonte(oSetup,cArq)
Else
	MsgInfo( STR0003 )//"Relatório cancelado pelo usuário." 
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R114Fonte ºAutor  ³Microsiga           º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function R114Fonte(oSetup,cArq)

Private cTitulo     := STR0001 //"LISTA DE OPERAÇÕES INTERESTADUAIS"
Private oCourN08	:= TFont():New("Courier New",08,08,,.F.,,,,.T.,.F.)
Private oCourN10	:= TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
Private oArial08	:= TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
Private oArial10	:= TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
Private oArial10N	:= TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Private oArial14N	:= TFont():New("Arial",11,11,,.T.,,,,.T.,.F.)
Private oArial12N	:= TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)
Private oArial08N	:= TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
Private nLin        := 60

MsgRun(STR0004 ,"",{|| CursorWait(), R114Imp(cArq,oSetup) ,CursorArrow()}) //"GERANDO RELATÓRIO, AGUARDE."

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R114Imp   ºAutor  ³Microsiga           º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R114Imp( cArq , oSetup )

Local aTotUf  := {0,0,0,0,0,0,0,0,0}
Local aTotPag := {0,0,0,0,0,0,0,0,0}

PRIVATE nPag		:= 0
PRIVATE dDtIni		:= DTOS(mv_par01)
PRIVATE dDtFim		:= DTOS(mv_par02)
PRIVATE nPagIni		:= mv_par05 
PRIVATE nQtFeixe	:= mv_par06
PRIVATE nQuebra	    := mv_par07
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

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se no período informado houve movimentacoes,³
	//³se nao houve, imprime pagina com a mensagem:       ³
	//³"NAO HOUVE MOVIMENTO"                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cArq)
	IF (cArq)->(EOF())	
		R114Layout(4,@nPag)
		oPrint:Say( 310,200,STR0005,oArial14N) //"NÃO HOUVE MOVIMENTO"
		(cArq)->(DBCloseArea())
		oPrint:EndPage() 
		oPrint:Preview()
		Return
	ENDIF

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pego o primeiro dia para comecar a quebra total diaria.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

	DbSelectArea(cArq)     
	(cArq)->(DbGoTop())
	
	cUf := (cArq)->TRB_UF
	R114Layout(1,@nPag)
	nLin := 130
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia a impressão do relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	While !(cArq)->(eof())
			
		If cUf <> (cArq)->TRB_UF .And. nQuebra == 1 
			R114TotPag( aTotPag )
			R114TotUF( aTotUF )		
			R114Layout(1,@nPag)
			nLin := 130
		EndIf 
		
		oPrint:SayAlign( nLin,021,(cArq)->TRB_NUMERO,oArial08,100,100,,0)
		oPrint:SayAlign( nLin,070,(cArq)->TRB_SERIE,oArial08,100,100,,0)
		oPrint:SayAlign( nLin,101,DTOC(STOD((cArq)->TRB_DTDOC)),oArial08,100,100,,0) 
		oPrint:SayAlign( nLin,150,(cArq)->TRB_NOMCLI,oArial08,190,190,,0)
		oPrint:SayAlign( nLin,435,(cArq)->TRB_CGCCPF,oArial08,100,100,,0)		
		oPrint:SayAlign( nLin,485,TRANSFORM((cArq)->TRB_VALCON,cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,565,TRANSFORM((cArq)->TRB_BC,cPicture),oArial08,100, 100 , , 1 )		
		oPrint:SayAlign( nLin,640,TRANSFORM((cArq)->TRB_ICM,cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,700,TRANSFORM((cArq)->TRB_IPI,cPicture),oArial08,100, 100 , , 1 )
		nLin += 10
		
		oPrint:SayAlign( nLin,150,(cArq)->TRB_ENDCLI,oArial08,150,150,,0)		                      	
		oPrint:SayAlign( nLin,435,(cArq)->TRB_IE,oArial08,100,100,,0)								
		oPrint:SayAlign( nLin,640,TRANSFORM((cArq)->TRB_ICMSUB,cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,700,TRANSFORM((cArq)->TRB_ISNTRI,cPicture),oArial08,100, 100 , , 1 )		
 		nLin += 10
	
		oPrint:SayAlign( nLin,150,(cArq)->TRB_CIDADE,oArial08,100,100,,0)		                      
		oPrint:SayAlign( nLin,320,(cArq)->TRB_UF,oArial08,100,100,,0)
		oPrint:SayAlign( nLin,344,(cArq)->TRB_CEP,oArial08,100,100,,0)		
		oPrint:SayAlign( nLin,565,TRANSFORM((cArq)->TRB_VLRDA,cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,640,TRANSFORM((cArq)->TRB_VTSUB,cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,700,TRANSFORM((cArq)->TRB_BCSUB,cPicture),oArial08,100, 100 , , 1 )															
		nLin += 13
							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Utilizo as mesmas informacoes nos arrays aTotUF e aTotPag, ³
		//³porem o totalizador aTotPag eh zerado a cada pagina, e o   ³
		//³totalizador aTotUF eh zerado a cada UF impressa            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aTotPag[1] += (cArq)->TRB_VALCON
		aTotPag[2] += (cArq)->TRB_BC							
		aTotPag[3] += (cArq)->TRB_ICM							
		aTotPag[4] += (cArq)->TRB_IPI	
		aTotPag[5] += (cArq)->TRB_ICMSUB
		aTotPag[6] += (cArq)->TRB_ISNTRI							
		aTotPag[7] += (cArq)->TRB_VLRDA							
		aTotPag[8] += (cArq)->TRB_VTSUB				
		aTotPag[9] += (cArq)->TRB_BCSUB
		
		aTotUF[1] += (cArq)->TRB_VALCON
		aTotUF[2] += (cArq)->TRB_BC							
		aTotUF[3] += (cArq)->TRB_ICM							
		aTotUF[4] += (cArq)->TRB_IPI	
		aTotUF[5] += (cArq)->TRB_ICMSUB
		aTotUF[6] += (cArq)->TRB_ISNTRI							
		aTotUF[7] += (cArq)->TRB_VLRDA							
		aTotUF[8] += (cArq)->TRB_VTSUB				
		aTotUF[9] += (cArq)->TRB_BCSUB		
				      
		cUf := (cArq)->TRB_UF 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¸
		//³Quebra a pagina.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 450 				
			If Len(aTotPag) > 0 				
				R114TotPag( aTotPag )
				R114Layout(1,@nPag)
				nLin := 130
			EndIf		  
        EndIf
        
		If nPag > nQtFeixe 
		   nPag := If(nPagIni > 0 , nPagIni, 1)
		EndIF
		
	(cArq)->(DbSkip()) 		
	EndDo	
	
	If Len(aTotPag) > 0 				
		R114TotPag( aTotPag )
	EndIf                               
	
	If Len(aTotUF) > 0 				
		R114TotUF( aTotUF )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza Pagina e abre o Preview³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                    
	oPrint:EndPage()         
	oPrint:Preview() 
	
	(cArq)->(DBCLOSEAREA())
                                                                                                                                                                    
Return(.T.)  

//-------------------------------------------------------------------
/*/{Protheus.doc} R114Layout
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

Function R114Layout( nLayout, nPag, lCriaPag, lInicFeix )
                                     	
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
   	R114Estru(nLayout) 
		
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
	oPrint:Say( 55,780,Transform(StrZero(nPag,6),"@R 999.999"),oArial08)
Else	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza a Pagina Corrente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	oPrint:EndPage()   
EndIf

Return 

  
//-------------------------------------------------------------------
/*/{Protheus.doc} R114Estru
Monta a estrutura do relatorio de acordo com o modelo     

@Param	nLayout - Layout que deve ser adotado para Impressao
		
@Return ( Nil )		

@author Fabio Santana
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------  

Static Function R114Estru( nLayout ) 

Local cInscr	  := InscrEst()  
Local cCGC		  := ""	
Local cMvtafUf    := Alltrim( GetNewPar( "MV_TAFUF", "" ) )
Local dDtIni      := Right(DtoS(dDataBase),2)+"/"+SubStr(DtoS(dDataBase),5,2)+"/"+Left(DtoS(dDataBase),4)
Local cPerIni    := SubStr(DTOC(MV_PAR01),4,8) 
Local cPerFim    := SubStr(DTOC(MV_PAR02),4,8) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o campo "CGC" nao esta sendo utilizado para armazenar outro tipo de informacao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SM0->M0_TPINSC == 2 .Or. SM0->M0_TPINSC == 0
	cCGC  := Transform( SM0->M0_CGC, "@R 99.999.999/9999-99" )
Else
	cCGC  := ""	
Endif

	oPrint:SayAlign( 020,321,"LISTAGEM DE OPERAÇÕES INTERESTADUAIS",oArial08N,300,300,,0)//"DADOS DE RECOLHIMENTO - GNR 

	oPrint:SayAlign( 040,021,"ESTADO DESTINATARIO: ",oArial08N,100,100,,0)
	oPrint:SayAlign( 040,100,C09->C09_DESCRI,oArial08N,100,100,,0)
	
	oPrint:SayAlign( 040,743,"LP1 - MODELO P12  ",oArial08N,100,100,,0)	              
                                                                         
	oPrint:SayAlign( 050,021,"EMITENTE: ",oArial08N,100,100,,0)
	oPrint:SayAlign( 050,56,SM0->M0_NOMECOM,oArial08N,100,100,,0)
		
	oPrint:SayAlign( 050,680,"PAGINA: ",oArial08N,100,100,,1)
                                                                
	oPrint:SayAlign( 060,021,"ENDEREÇO: ",oArial08N,100,100,,0)
	oPrint:SayAlign( 060,059,SM0->M0_ENDCOB,oArial08N,100,100,,0)
	
	oPrint:SayAlign( 060,321,"CGC: ",oArial08N,100,100,,0)
	oPrint:SayAlign( 060,340,cCGC,oArial08N,100,100,,0)
		
	oPrint:SayAlign( 060,652,"PERIODO DE: ",oArial08N,100,100,,1)
	oPrint:SayAlign( 060,700,cPerIni+" A "+ cPerFim,oArial08N,100,100,,1)
	
	oPrint:SayAlign( 070,021,"CIDADE: ",oArial08N,100,100,,0)
	oPrint:SayAlign( 070,048,SM0->M0_CIDCOB,oArial08N,100,100,,0)
		
	oPrint:SayAlign( 070,131,"UF: ",oArial08N,100,100,,0)	
	oPrint:SayAlign( 070,143,cMvtafUf,oArial08N,100,100,,0)

	oPrint:SayAlign( 070,170,"CEP: ",oArial08N,100,100,,0)		
	oPrint:SayAlign( 070,185,SM0->M0_CEPENT,oArial08N,100,100,,0)

	oPrint:SayAlign( 070,321,"INSCRIÇÃO ESTADUAL: ",oArial08N,100,100,,0)		
	oPrint:SayAlign( 070,393,cInscr,oArial08N,100,100,,0)	

	oPrint:SayAlign( 070,672,"EMISSÃO: ",oArial08N,100,100,,1)	
	oPrint:SayAlign( 070,700,dDtIni,oArial08,100,100,,1)	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Linhas dos Titulos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			             
	oPrint:Box( 080,021,080,805,"-2")  

	oPrint:SayAlign( 090,021,"NR.NF",oArial08N,100,100,,0)	
	oPrint:SayAlign( 090,070,"SER",oArial08N,100,100,,0)	
	oPrint:SayAlign( 090,101,"EMISSÃO",oArial08N,100,100,,0)	
	oPrint:SayAlign( 090,150,"RAZÃO SOCIAL",oArial08N,100,100,,0)	
	oPrint:SayAlign( 090,435,"C.N.P.J",oArial08N,100,100,,0)	
	oPrint:SayAlign( 090,535,"VALOR CONTÁBIL",oArial08N,100,100,,0)	
	oPrint:SayAlign( 090,610,"BASE DE CÁLCULO",oArial08N,100,100,,0)	
	oPrint:SayAlign( 090,685,"VALOR DO ICMS",oArial08N,100,100,,0)	
	oPrint:SayAlign( 090,760,"VALOR DO IPI",oArial08N,100,100,,0)	
	
	oPrint:SayAlign( 100,150,"ENDEREÇO",oArial08N,100,100,,0)	 
	oPrint:SayAlign( 100,435,"INSCRIÇÃO ESTADUAL",oArial08N,100,100,,0)		
	oPrint:SayAlign( 100,685,"VALOR ICMS SUBST.",oArial08N,100,100,,0)		
	oPrint:SayAlign( 100,760,"IS/N TRIB",oArial08N,100,100,,0)	
				
	oPrint:SayAlign( 110,150,"CIDADE",oArial08N,100,100,,0)		
	oPrint:SayAlign( 110,320,"UF",oArial08N,100,100,,0)	
	oPrint:SayAlign( 110,344,"CEP",oArial08N,100,100,,0)		
	oPrint:SayAlign( 110,610,"DESP. ACESSÓRIAS",oArial08N,100,100,,0)	
	oPrint:SayAlign( 110,685,"VT SUBST.",oArial08N,100,100,,0)		
	oPrint:SayAlign( 110,760,"B.C. SUBST",oArial08N,100,100,,0)	

	oPrint:Box( 125,021,125,805,"-2")  

Return(.T.) 

//---------------------------------------------------------------------------
/*/{Protheus.doc} R114TotUF
Realiza a Impressao dos Totalizadores por Mes para os Registros de Entrada 
e Saida (P1/P1A)

@Param aTotPer - Valor Total Mensal a ser impresso

@Return ( Nil )	     
	   
@Author Fabio Santana 
@Since 01/11/2012
@Version 1.0
/*/  
//--------------------------------------------------------------------------
Function R114TotUF( aTotUF )   
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem valores a serem impressos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If Len(aTotUF) > 0                                           
	         		
		nLin += 5
		oPrint:SayAlign( nLin, 021,STR0006, oArial08N  ,100, 100 , , 0 )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe valores de totalizacao de ICMS para impressao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:SayAlign( nLin, 485, Transform( aTotUF[1], cPicture ), oArial08 ,100, 100 , , 1 )
		oPrint:SayAlign( nLin, 565, Transform( aTotUF[2], cPicture ), oArial08 ,100, 100 , , 1 )
		oPrint:SayAlign( nLin, 640, Transform( aTotUF[3], cPicture ), oArial08 ,100, 100 , , 1 )
		oPrint:SayAlign( nLin, 700, Transform( aTotUF[4], cPicture ), oArial08 ,100, 100 , , 1 )
		nLin += 10													
		
		oPrint:SayAlign( nLin,640,TRANSFORM(aTotUF[5],cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,700,TRANSFORM(aTotUF[6],cPicture),oArial08,100, 100 , , 1 )
		nLin += 10
		
		oPrint:SayAlign( nLin,565,TRANSFORM(aTotUF[7],cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,640,TRANSFORM(aTotUF[8],cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,700,TRANSFORM(aTotUF[9],cPicture),oArial08,100, 100 , , 1 )		
		nLin += 10
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reinicializo as variaveis para a impressao do total do proximo dia³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		aTotUF := {0,0,0,0,0,0,0,0,0}						
	EndIf 	 	        
	
Return ( Nil )	

//-------------------------------------------------------------------
/*/{Protheus.doc} R114TotPag
Realiza a Impressao dos valores a Transportar dos relatorios

@Param	aTransp - Array com os valores de Transporte
		nPag	- Pagina Atual do Relatorio
		
@Return ( Nil )		

@author Fabio Santana
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function R114TotPag( aTotPag )   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem valores a serem impressos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aTotPag) > 0                                           
	         		
		nLin += 5
		oPrint:SayAlign( nLin, 021,STR0007, oArial08N  ,100, 100 , , 0 )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe valores de totalizacao de ICMS para impressao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:SayAlign( nLin, 485, Transform( aTotPag[1], cPicture ), oArial08 ,100, 100 , , 1 )
		oPrint:SayAlign( nLin, 565, Transform( aTotPag[2], cPicture ), oArial08 ,100, 100 , , 1 )
		oPrint:SayAlign( nLin, 640, Transform( aTotPag[3], cPicture ), oArial08 ,100, 100 , , 1 )
		oPrint:SayAlign( nLin, 700, Transform( aTotPag[4], cPicture ), oArial08 ,100, 100 , , 1 )
		nLin += 10													
		
		oPrint:SayAlign( nLin,640,TRANSFORM(aTotPag[5],cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,700,TRANSFORM(aTotPag[6],cPicture),oArial08,100, 100 , , 1 )
		nLin += 10
		
		oPrint:SayAlign( nLin,565,TRANSFORM(aTotPag[7],cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,640,TRANSFORM(aTotPag[8],cPicture),oArial08,100, 100 , , 1 )
		oPrint:SayAlign( nLin,700,TRANSFORM(aTotPag[9],cPicture),oArial08,100, 100 , , 1 )		
		nLin += 10
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reinicializo as variaveis para a impressao do total do proximo dia³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		aTotPag := {0,0,0,0,0,0,0,0,0}
		
	EndIf 	
Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} R114QryPrn
Realiza a Query Principal para a impressao do relatorio P1/P1A

@Param cAliasQry - Variavel para gravacao do Retorno da Query
       cTipoMov  - Define se a movimentacao eh Entrada (E) ou Saida (S)
       
@Return ( Nil )       

@author Fabio Vessoni / Rodrigo Aguilar 
@since 31/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function R114QryPrn( cAliasQry )          

Local cWhere 	 := " "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtro pela Data de Entrada/Saida da NF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere := "%C20.C20_DTES >= '" + DTOS(MV_PAR01) + "' AND C20.C20_DTES <='" + DTOS(MV_PAR02) + "' "

cWhere += " AND C09.C09_ID >= '" + (MV_PAR03) + "' AND C09.C09_ID <='" + (MV_PAR04) + "' "            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³No caso das Notas Fiscais de Entrada considero apenas os tributos de³
//³ICMS e IPI                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere += " AND C3S.C3S_CODIGO IN ('02','03','04','05','17') "

cWhere += " AND SUBSTRING(C0Y.C0Y_CODIGO,1,1) IN ('2','6') "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao considera Notas Fiscais Canceladas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere += " AND C02.C02_CODIGO <> '02'  "
                                                                                 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Notas de Serviço³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere += " AND C01.C01_CODIGO NOT IN ('07','21','22')  "

cWhere += " AND C20.C20_FILIAL = '" + xFilial( "C20" ) + "' "
                    
cWhere += "  AND C20.D_E_L_E_T_ = ''%" 

BeginSql Alias cAliasQry
                
    SELECT
		DISTINCT C1H.C1H_CODPAR, C1H.C1H_NOME, C1H.C1H_END, C1H.C1H_NUM, C1H.C1H_CEP,  C1H.C1H_CNPJ, C1H.C1H_CPF, C1H.C1H_IE,
		C3S.C3S_CODIGO, C0Y.C0Y_CODIGO, C09.C09_UF, C09.C09_ID, C20.C20_SERIE, C20.C20_NUMDOC, C20.C20_DTDOC, C20.C20_DTES, 
		C20.C20_VLDOC,C20.C20_VLRDA, C35.C35_BASE, C35.C35_VALOR, C35.C35_VLOUTR, C35.C35_VLISEN, C02.C02_CODIGO, 
		C07.C07_DESCRI, C01.C01_CODIGO, C35.C35_ALIQ, C20.C20_CODMOD
    FROM 
        %Table:C20% C20                                                                                                      
		LEFT JOIN %Table:C30% C30 ON ( C30.C30_FILIAL = %xFilial:C30% AND C30.C30_CHVNF = C20.C20_CHVNF  AND C30.%NotDel% )  
		LEFT JOIN %Table:C35% C35 ON ( C35.C35_FILIAL = %xFilial:C35% AND C35.C35_CHVNF = C30.C30_CHVNF  AND C35.C35_NUMITE = C30.C30_NUMITE AND C35.%NotDel% )                      
		LEFT JOIN %Table:C3S% C3S ON ( C3S.C3S_FILIAL = %xFilial:C3S% AND C3S.C3S_ID    = C35.C35_CODTRI AND C3S.%NotDel% )
		LEFT JOIN %Table:C0Y% C0Y ON ( C0Y.C0Y_FILIAL = %xFilial:C0Y% AND C0Y.C0Y_ID    = C30.C30_CFOP    AND C0Y.%NotDel% )		
		LEFT JOIN %Table:C1H% C1H ON ( C1H.C1H_FILIAL = %xFilial:C1H% AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.%NotDel% )
		LEFT JOIN %Table:C01% C01 ON ( C01.C01_FILIAL = %xFilial:C01% AND C01.C01_ID    = C20.C20_CODMOD AND C01.%NotDel% )
		LEFT JOIN %Table:C09% C09 ON ( C09.C09_FILIAL = %xFilial:C09% AND C09.C09_ID    = C1H.C1H_UF     AND C09.%NotDel% )                                                                             
		LEFT JOIN %Table:C07% C07 ON ( C07.C07_FILIAL = %xFilial:C07% AND C07.C07_ID    = C1H.C1H_CODMUN AND C09.%NotDel% )                                                                             		
		LEFT JOIN %Table:C02% C02 ON ( C02.C02_FILIAL = %xFilial:C02% AND C02.C02_ID    = C20.C20_CODSIT AND C02.%NotDel% )                                                                             		
	WHERE
		%Exp:cWhere%    
	ORDER BY 

	    C20.C20_DTES,C20.C20_NUMDOC,C20.C20_SERIE,C1H.C1H_CODPAR,C0Y.C0Y_CODIGO,C35.C35_ALIQ
EndSql                                                     

DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())

Return ( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR114   ºAutor  ³Fabio V Santana     º Data ³  26/11/12   º±±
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
aAdd( aStru,{ cAlias+"_UF"            , "C",	002,	0 } )
aAdd( aStru,{ cAlias+"_NUMERO", "C",	060,	0 } )
aAdd( aStru,{ cAlias+"_SERIE"       ,  "C",020,	0 } )
aAdd( aStru,{ cAlias+"_ESPECI"     , "C",6,	0 } )                                                     
aAdd( aStru,{ cAlias+"_ALIQ"         , "N",5,2 } )                                                     
aAdd( aStru,{ cAlias+"_CFO"         , "C",4,0 } )                                                     
aAdd( aStru,{ cAlias+"_DTDOC",	 "C",	008,	0 } )
aAdd( aStru,{ cAlias+"_NOMCLI",	 "C",	100,	0 } )
aAdd( aStru,{ cAlias+"_ENDCLI",	 "C",	100,	0 } )
aAdd( aStru,{ cAlias+"_CIDADE",	 "C",	100,	0 } )
aAdd( aStru,{ cAlias+"_CEP",	 "C",	008,	0 } )
aAdd( aStru,{ cAlias+"_CGCCPF",	 "C",	014,	0 } )
aAdd( aStru,{ cAlias+"_IE",   	 "C",	020,	0 } )
aAdd( aStru,{ cAlias+"_VALCON",	 "N",	018,	2 } )
aAdd( aStru,{ cAlias+"_BC",    	 "N",	018,	2 } )
aAdd( aStru,{ cAlias+"_VLRDA",	 "N",	018,	2 } )
aAdd( aStru,{ cAlias+"_ICM",   	 "N",	018,	2 } )
aAdd( aStru,{ cAlias+"_ICMSUB",	 "N",	018,	2 } )
aAdd( aStru,{ cAlias+"_VTSUB",	 "N",	018,	2 } )
aAdd( aStru,{ cAlias+"_IPI",   	 "N",	018,	2 } )
aAdd( aStru,{ cAlias+"_ISNTRI",	 "N",	018,	2 } )
aAdd( aStru,{ cAlias+"_BCSUB", 	 "N",	018,	2 } )
cArq	:=	'TRB'  
cArq2	:=	CriaTrab(aStru)  
cIndice :=	"TRB_UF+TRB_NUMERO+TRB_SERIE+TRB_ESPECI+TRB_CFO+STR(TRB_ALIQ,5,2)" 
//cIndice :=	"TRB_UF+TRB_CEP+TRB_NUMERO+TRB_SERIE"
dbUseArea(.T.,__localdriver,cArq2,cArq)

IndRegua(cArq,cArq2,cIndice)
	    
Return (cArq)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR114   ºAutor  ³Fabio V Santana     º Data ³  23/11/12   º±±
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

Local lAbortPrint	:=.F.	
Local nTamNome		:= 0	
Local cEsp			:= ""
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta arquivo temporario  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	DbSelectArea( cAliasQry )
	( cAliasQry )->( DbGoTop( ) )
	
	While !(cAliasQry)->(eof())
		If Interrupcao(@lAbortPrint)
			Exit
		Endif		
  		
	    DBSELECTAREA(cArq)
	    Dbgotop()
	    IF (cArq)->(MSSeek((cAliasQry)->C09_UF+(cAliasQry)->C20_NUMDOC+(cAliasQry)->C20_SERIE+(cAliasQry)->C20_CODMOD+(cAliasQry)->C0Y_CODIGO+STR((cAliasQry)->C35_ALIQ,5,2) ))	    	 	    	 	    	   						
		//IF ((cArq)->(MsSeek((cAliasQry)->C09_UF+(cAliasQry)->C1H_CEP+(cAliasQry)->C20_NUMDOC+(cAliasQry)->C20_SERIE)))	    	 	    	 	    	   				
			
			  
			IF (cAliasQry)->C35_BASE   == 132.98
			A:=(cAliasQry)->C35_BASE
				
		   ENDIF
			RecLock(cArq,.F.) 
						
	 	    If (cAliasQry)->C3S_CODIGO $ "02/03"

				(cArq)->TRB_BC += (cAliasQry)->C35_BASE
				
				(cArq)->TRB_ICM += (cAliasQry)->C35_VALOR 		    		    	 	    

				If (cAliasQry)->C35_VLISEN > 0 
					(cArq)->TRB_ISNTRI += (cAliasQry)->C35_VLISEN
				EndIf
					
				If (cAliasQry)->C35_VLOUTR > 0
					(cArq)->TRB_ISNTRI += (cAliasQry)->C35_VLOUTR  				
				EndIf 				 				 	   	    

	 	    ElseIf (cAliasQry)->C3S_CODIGO == "04" 	     
	 	    
				(cArq)->TRB_ICMSUB += (cAliasQry)->C35_VALOR	
				(cArq)->TRB_VTSUB  += (cAliasQry)->C35_VALOR
				(cArq)->TRB_BCSUB  += (cAliasQry)->C35_BASE

	   	    ElseIf (cAliasQry)->C3S_CODIGO == "05"
				(cArq)->TRB_IPI += (cAliasQry)->C35_VALOR
			EndIf 						 			
        
 		Else 			 				 		
	 	
	 		RecLock(cArq,.T.)	  	           	  	       	  	
		    (cArq)->TRB_UF       := (cAliasQry)->C09_UF   	        
	  	    (cArq)->TRB_NUMERO  := (cAliasQry)->C20_NUMDOC   	        
	  	    (cArq)->TRB_SERIE        := (cAliasQry)->C20_SERIE  	         
	        (cArq)->TRB_ESPECI     :=(cAliasQry)->C20_CODMOD     
            (cArq)->TRB_ALIQ        :=(cAliasQry)->C35_ALIQ
   	   	    (cArq)->TRB_DTDOC     := (cAliasQry)->C20_DTDOC
			 (cArq)->TRB_CFO          :=      (cAliasQry)->C0Y_CODIGO
      	    If Len(AllTrim((cAliasQry)->C1H_NOME )) > 50
		  	    nTamNome := 50
	  	    Else
				nTamNome := Len(AllTrim((cAliasQry)->C1H_NOME)) 	  	    	
	  	    EndIF
	  	    (cArq)->TRB_NOMCLI  := Left(AllTrim((cAliasQry)->C1H_NOME),nTamNome)
      	    (cArq)->TRB_ENDCLI := (cAliasQry)->C1H_END  	        
	 	    (cArq)->TRB_CIDADE := (cAliasQry)->C07_DESCRI   	        
	 	    (cArq)->TRB_CEP    := (cAliasQry)->C1H_CEP   	        
   	  	    (cArq)->TRB_VLRDA  := (cAliasQry)->C20_VLRDA 
			(cArq)->TRB_VALCON := (cAliasQry)->C20_VLDOC 		    		    

		    If !Empty((cAliasQry)->C1H_CNPJ)
			    (cArq)->TRB_CGCCPF := (cAliasQry)->C1H_CNPJ   	        	  	  	    
	  	    Else
			    (cArq)->TRB_CGCCPF := (cAliasQry)->C1H_CPF	  	    
	  	    EndIf
	  	    
	  	    (cArq)->TRB_IE     := (cAliasQry)->C1H_IE   	        
            
	 	    If (cAliasQry)->C3S_CODIGO $ "02/03"

				(cArq)->TRB_BC    := (cAliasQry)->C35_BASE
				
				(cArq)->TRB_ICM := (cAliasQry)->C35_VALOR 		    		    	 	    

				If (cAliasQry)->C35_VLISEN > 0 
					(cArq)->TRB_ISNTRI += (cAliasQry)->C35_VLISEN
				EndIf
					
				If (cAliasQry)->C35_VLOUTR > 0
					(cArq)->TRB_ISNTRI += (cAliasQry)->C35_VLOUTR 				
				EndIf 				 				 	   	    

	 	    ElseIf (cAliasQry)->C3S_CODIGO == "04" 	     
	 	    
				(cArq)->TRB_ICMSUB := (cAliasQry)->C35_VALOR	
				(cArq)->TRB_VTSUB  := (cAliasQry)->C35_VALOR
				(cArq)->TRB_BCSUB  := (cAliasQry)->C35_BASE

	   	    ElseIf (cAliasQry)->C3S_CODIGO == "05"
				(cArq)->TRB_IPI := (cAliasQry)->C35_VALOR
			EndIf 	     
	 	     
 	     EndIf
  	          			      	             	      	        	        	        	      	        	    
		 (cArq)->(MsUnLock())	
		 (cAliasQry)->(DbSkip()) 					 			      
	EndDo 
    
	(cAliasQry)->(DBCLOSEAREA())

Return
     