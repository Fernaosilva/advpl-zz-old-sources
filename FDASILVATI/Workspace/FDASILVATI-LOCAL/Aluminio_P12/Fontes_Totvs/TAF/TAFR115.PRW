#Include "Protheus.Ch"
#Include "RwMake.Ch"
#Include "TbiConn.Ch"
//#Include "Colors.Ch"
#Include "RptDef.Ch"  
#Include "FwPrintSetup.Ch" 
#INCLUDE "TAFR115.CH"  

#DEFINE IMP_SPOOL 2                                
#Define cPicture "@E 999,999,999,999,999.99" 
#Define cPictNcm "@R 9999.99.99"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR115   ºAutor  ³Fabio V. Santana    º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TAFR115()

Local cAliasQry :=  GetNextAlias() 
Local nPrintType := 0
Local nLocal     := 0
Local aDevice    := {}
Local aLisFil	 := {}
Local cTitulo	 := STR0001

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

Private Nomeprog     := "TAFR115"                   
Private cPerg 		 := "TAFR115" 
Private oPrint	     := FWMSPrinter():New( cTitulo, IMP_PDF , .F., , .T., , oSetup ) 
						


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
   
	If MV_PAR06 == 1  
		aLisFil  :=	xFunTelaFil(.T.)
		If Empty(aLisFil)
			MsgAlert(OemToAnsi(STR0002)) 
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
              R115QryPrn( @cAliasQry )                    
              //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
              //³Carrego tabela Temporaria³
              //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
              AddTrb( cAliasQry, @cArq )                                 
           EndIf
       Next nFil 
   Else
       R115QryPrn( @cAliasQry )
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
   R115Fonte(oSetup,cArq)
Else
	MsgInfo( STR0003)
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
EndIf	

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R115Fonte ºAutor  ³Microsiga           º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function R115Fonte(oSetup,cArq)

Private cTitulo     := STR0001
Private oCourN08	:= TFont():New("Courier New",08,08,,.F.,,,,.T.,.F.)
Private oCourN10	:= TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
Private oArial08	:= TFont():New("Arial",06,06,,.F.,,,,.T.,.F.) 
Private oArial10	:= TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
Private oArial10N	:= TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Private oArial14N	:= TFont():New("Arial",11,11,,.T.,,,,.T.,.F.)
Private oArial12N	:= TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)
Private oArial08N	:= TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
Private nLin        := 60

MsgRun(STR0004 ,"",{|| CursorWait(), R115Imp(cArq,oSetup) ,CursorArrow()})

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R115Imp   ºAutor  ³Microsiga           º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R115Imp( cArq , oSetup )

Local aTotPag   := {0,0,0}
Local cTpFrt    := ""	
Local cChvNota  := ""
Local cModTra	:= ""

PRIVATE nPag		:= 0
PRIVATE dDtIni		:= DTOS(mv_par01)
PRIVATE dDtFim		:= DTOS(mv_par02)
PRIVATE nPagIni		:= mv_par05 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializacao do objeto grafico  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:lServer := oSetup:GetProperty(PD_DESTINATION)==AMB_SERVER
oPrint:SetResolution(75)

//Formato da impressao -> Retrato
oPrint:SetLandscape() 

oPrint:SetPaperSize(DMPAPER_A4)
oPrint:SetMargin(60,60,60,60)     
                      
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se no período informado houve movimentacoes,³
//³se nao houve, imprime pagina com a mensagem:       ³
//³"NAO HOUVE MOVIMENTO"                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cArq)
IF (cArq)->(EOF())	
	R115Layout(4,@nPag)
	oPrint:Say( 310,400,STR0005,oArial14N)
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

R115Layout(1,@nPag)
nLin := 140
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia a impressão do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While !(cArq)->(eof())
		     
	If cChvNota <> (cArq)->TRB_NUMCON+(cArq)->TRB_SERCON+(cArq)->TRB_MODCON 		
		nLin += 10
		oPrint:SayAlign( nLin,025,(cArq)->TRB_NUMCON,oArial08,100,100,,0)		
		oPrint:SayAlign( nLin,120,DTOC(STOD((cArq)->TRB_DTCON)),oArial08,100,100,,0) 
		oPrint:SayAlign( nLin,153,TRANSFORM((cArq)->TRB_VCCON,cPicture),oArial08,100, 100 , , 1 )		
		oPrint:SayAlign( nLin+10,025,(cArq)->TRB_SERCON,oArial08,100,100,,0)		
		oPrint:SayAlign( nLin+10,120,(cArq)->TRB_MODCON,oArial08,100,100,,0)		
		oPrint:SayAlign( nLin+10,153,TRANSFORM((cArq)->TRB_ICMCON,cPicture),oArial08,100, 100 , , 1 )

		If AllTrim((cArq)->TRB_INDFRT) == "0"
			cTpFrt := "CIF"
		Else
			cTpFrt := "FOB"		
		EndIF
		oPrint:SayAlign( nLin+20,120,cTpFrt,oArial08,100,100,,0)				
		aTotPag[1] += (cArq)->TRB_VCCON        
		aTotPag[2] += (cArq)->TRB_ICMCON
	EndIf
	
	If AllTrim((cArq)->TRB_MODTRA) == "01"
		cModTra := "NF"
	Else
		cModTra := "OU"		
	EndIF
	
	oPrint:SayAlign( nLin,280,cModTra,oArial08,100,100,,0)				
	oPrint:SayAlign( nLin,320,(cArq)->TRB_NUMTRA,oArial08,100,100,,0)		
	oPrint:SayAlign( nLin,386,DTOC(STOD((cArq)->TRB_DTTRA)),oArial08,100,100,,0) 				
	oPrint:SayAlign( nLin,440,(cArq)->TRB_IERE,oArial08,100,100,,0)		
	oPrint:SayAlign( nLin,545,(cArq)->TRB_CNCPRE,oArial08,100,100,,0)		
	oPrint:SayAlign( nLin,645,(cArq)->TRB_NOMERE,oArial08,100,100,,0)
	nLin += 10
	
	oPrint:SayAlign( nLin,320,(cArq)->TRB_SERTRA,oArial08,100,100,,0)		
	oPrint:SayAlign( nLin,314,TRANSFORM((cArq)->TRB_VRTRA,cPicture),oArial08,100, 100 , , 1 )		
	oPrint:SayAlign( nLin,440,(cArq)->TRB_IEDE,oArial08,100,100,,0)		
	oPrint:SayAlign( nLin,545,(cArq)->TRB_CNCPDE,oArial08,100,100,,0)				
	oPrint:SayAlign( nLin,645,(cArq)->TRB_NOMEDE,oArial08,100,100,,0)		        
	nLin += 10

	aTotPag[3] += (cArq)->TRB_VRTRA							
    cChvNota := (cArq)->TRB_NUMCON+(cArq)->TRB_SERCON+(cArq)->TRB_MODCON 
	                				        		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¸
	//³Quebra a pagina.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 450 				
		If Len(aTotPag) > 0 				
			R115TotPag( aTotPag )
			R115Layout(1,@nPag)
			nLin := 120
		EndIf		  
    EndIf
        
(cArq)->(DbSkip()) 		
EndDo	

cChvNota := ""

If Len(aTotPag) > 0 				
	R115TotPag( aTotPag )
EndIf                               

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finaliza Pagina e abre o Preview³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                    
oPrint:EndPage()         
oPrint:Preview() 

(cArq)->(DBCLOSEAREA())
                                                                                                                                                                    
Return(.T.)  

//-------------------------------------------------------------------
/*/{Protheus.doc} R115Layout
Realiza a quebra de Pagina do relatorio

@Param	nLayout   - Define o tipo do Layout que deve ser impresso
		nPag	  - Numero da Pagina atual do relatorio
		lCriaPag  - Define se deve inicar uma nova pagina ou
				    finalizar a pagina atual
		lInicFeix - Define se deve somar um na numeracao da pagina
					ou inicar com o valor contido no parametro

@author Fabio Santana
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------

Function R115Layout( nLayout, nPag, lCriaPag, lInicFeix )
                                     	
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
   	R115Estru(nLayout) 
		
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
	oPrint:Say( 50,785,Transform(StrZero(nPag,6),"@R 999.999"),oArial08)

Else	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza a Pagina Corrente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	oPrint:EndPage()   
EndIf

Return 
  
//-------------------------------------------------------------------
/*/{Protheus.doc} R115Estru
Monta a estrutura do relatorio de acordo com o modelo     

@Param	nLayout - Layout que deve ser adotado para Impressao
		
@Return ( Nil )		

@author Fabio Santana
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------  

Static Function R115Estru( nLayout ) 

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca o nome do mes por extenso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMes := MesExtenso(SubStr(dDtIni,5,2))                                                         
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Box Principal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:Box( 010,020,580,825,"-2")  
	
oPrint:Say( 020,321,"LISTAGEM DE PRESTAÇÕES INTERESTADUAIS",oArial08N)//"DADOS DE RECOLHIMENTO - GNR 

oPrint:Say( 040,026,"ESTADO DESTINATARIO: ",oArial08N)
oPrint:Say( 040,105,C09->C09_DESCRI,oArial08)
		
oPrint:Say( 040,753,"LP1 - MODELO P13  ",oArial08N)	              
                                                                         
oPrint:Say( 050,026,"EMITENTE: ",oArial08N)

oPrint:Say( 050,61,SM0->M0_NOMECOM,oArial08)
	                                                        
oPrint:Say( 050,753,"PAGINA: ",oArial08N)
                                                               
oPrint:Say( 060,026,"ENDEREÇO: ",oArial08N)

oPrint:Say( 060,064,SM0->M0_ENDCOB,oArial08)

oPrint:Say( 060,321,"CGC: ",oArial08N)

oPrint:Say( 060,340,cCGC,oArial08)
	
oPrint:Say( 060,718,"PERIODO DE: ",oArial08N)

oPrint:Say( 060,758,cPerIni+" A "+ cPerFim,oArial08)

oPrint:Say( 070,026,"CIDADE: ",oArial08N)

oPrint:Say( 070,053,SM0->M0_CIDCOB,oArial08)
	
oPrint:Say( 070,131,"UF: ",oArial08N)	

oPrint:Say( 070,143,cMvtafUf,oArial08)

oPrint:Say( 070,170,"CEP: ",oArial08N)		

oPrint:Say( 070,185,SM0->M0_CEPENT,oArial08)

oPrint:Say( 070,321,"INSCRIÇÃO ESTADUAL: ",oArial08N)		

oPrint:Say( 070,393,cInscr,oArial08)

oPrint:Say( 070,750,"EMISSÃO: ",oArial08N)	

oPrint:Say( 070,778,dDtIni,oArial08)	

oPrint:Box( 090,020,105,275,"-2")

oPrint:Say( 100,080,"DADOS DO CONHECIMENTO",oArial08N)	

oPrint:Box( 090,275,105,825,"-2")

oPrint:Say( 100,400,"DADOS DA CARGA TRANSPORTADA",oArial08N)	

oPrint:Box( 105,020,145,275,"-2")

oPrint:Say( 115,025,"NÚMERO",oArial08N)	
oPrint:Say( 115,120,"EMISSÃO",oArial08N)	
oPrint:Say( 115,215,"VR CONTÁBIL",oArial08N)	
oPrint:Say( 125,025,"SÉRIE",oArial08N)	
oPrint:Say( 125,120,"MODELO",oArial08N)	
oPrint:Say( 125,230,"VR ICMS",oArial08N)	
oPrint:Say( 135,120,"CIF/FOB",oArial08N)

oPrint:Box( 145,020,580,275,"-2")

oPrint:Box( 105,275,145,825,"-2")

oPrint:Say( 115,280,"TIPO",oArial08N)
oPrint:Say( 115,320,"NÚMERO",oArial08N)
oPrint:Say( 115,375,"EMISSÃO",oArial08N)
oPrint:Say( 115,440,"INSCR. ESTADUAL:",oArial08N)
oPrint:Say( 115,545,"CGC:",oArial08N)
oPrint:Say( 115,645,"RAZÃO SOCIAL",oArial08N) 

oPrint:Say( 125,280,"DOC",oArial08N)
oPrint:Say( 125,320,"SÉRIE",oArial08N)
oPrint:Say( 125,375,"VR CONTABIL",oArial08N)
oPrint:Say( 125,440,"DO REMETENTE",oArial08N)
oPrint:Say( 125,545,"DO REMETENTE",oArial08N)
oPrint:Say( 125,645,"DO REMETENTE",oArial08N)  

oPrint:Say( 135,440,"DO DESTINATÁRIO",oArial08N)
oPrint:Say( 135,545,"DO DESTINATÁRIO",oArial08N)
oPrint:Say( 135,645,"DO DESTINATÁRIO",oArial08N)

oPrint:Box( 550,020,580,550,"-2")

oPrint:Say( 560,025,"MODELO: 8 = CONHECIMENTO DE TRANSP. RODOVIÁRIO DE CARGAS;      10 = CONHECIMENTO AÉREO",oArial08N) 
oPrint:Say( 570,054,"9 = CONHECIMENTO DE TRANSP. AQUAVIÁRIO DE CARGAS;",oArial08N) 

oPrint:Box( 550,550,580,825,"-2")

oPrint:Say( 560,560,"TIPO DOCUMENTO: NF = NOTA FISCAL",oArial08N) 
oPrint:Say( 570,610,"OU = OUTROS",oArial08N)

Return(.T.)                                                                                                                        

//-------------------------------------------------------------------
/*/{Protheus.doc} R115TotPag
Realiza a Impressao dos valores a Transportar dos relatorios

@Param	aTransp - Array com os valores de Transporte
		nPag	- Pagina Atual do Relatorio
		
@Return ( Nil )		

@author Fabio Santana
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function R115TotPag( aTotPag )   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem valores a serem impressos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aTotPag) > 0                                           
	         		
		nLin += 10
		oPrint:SayAlign( nLin, 025,STR0006, oArial08N  ,100, 100 , , 0 )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se Existe valores de totalizacao de ICMS para impressao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oPrint:SayAlign( nLin, 153, Transform( aTotPag[1], cPicture ), oArial08 ,100, 100 , , 1 )
		oPrint:SayAlign( nLin, 314,TRANSFORM(aTotPag[3],cPicture),oArial08,100, 100 , , 1 )
		nLin += 10													
		oPrint:SayAlign( nLin, 153, Transform( aTotPag[2], cPicture ), oArial08 ,100, 100 , , 1 )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Reinicializo as variaveis para a impressao do total do proximo dia³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		aTotPag := {0,0,0}
		
	EndIf 	
Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} R115QryPrn
Realiza a Query Principal para a impressao do relatorio P1/P1A

@Param cAliasQry - Variavel para gravacao do Retorno da Query
       cTipoMov  - Define se a movimentacao eh Entrada (E) ou Saida (S)
       
@Return ( Nil )       

@author Fabio Vessoni
@since 31/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function R115QryPrn( cAliasQry )          

Local cWhere 	 := " " 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtro pela Data de Entrada/Saida da NF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere := "%C20.C20_DTES >= '" + DTOS(MV_PAR01) + "' AND C20.C20_DTES <='" + DTOS(MV_PAR02) + "' "
cWhere += " AND C20.C20_NUMDOC >= '" + (MV_PAR03) + "' AND C20.C20_NUMDOC <='" + (MV_PAR04) + "' "            
cWhere += " AND C20.C20_INDOPE = '1' "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao considera Notas Fiscais Canceladas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere += " AND C02.C02_CODIGO <> '02'  "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Notas de Serviço³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere += " AND C0102.C01_CODIGO IN ('08','09','10') "
cWhere += " AND C20.C20_FILIAL = '" + xFilial( "C20" ) + "' "
cWhere += "  AND C20.D_E_L_E_T_ = ''%" 

BeginSql Alias cAliasQry
                
    SELECT		
		(SELECT SUM(C2F.C2F_VALOR) 
			FROM %Table:C2F% C2F     
		
			LEFT JOIN %Table:C3S% C3S   ON ( C3S.C3S_FILIAL   = %xFilial:C3S% AND C3S.C3S_ID    = C2F.C2F_CODTRI AND C3S.%NotDel% )
			LEFT JOIN %Table:C0Y% C0Y   ON ( C0Y.C0Y_FILIAL   = %xFilial:C0Y% AND C0Y.C0Y_ID    = C2F.C2F_CFOP   AND C0Y.%NotDel% )
			WHERE C2F.C2F_CHVNF = C20.C20_CHVNF AND C3S.C3S_CODIGO IN ('02','03','04','17') AND SUBSTRING(C0Y.C0Y_CODIGO,1,1) IN ('6') 
			GROUP BY C2F.C2F_CHVNF ) AS C2F_TOTAL,
	
		C1H.C1H_CODPAR,
		
		C1H01.C1H_NOME AS C1H_NOMEDE, C1H01.C1H_CNPJ AS C1H_CNPJDE, C1H01.C1H_CPF AS C1H_CPFDE, C1H01.C1H_IE AS C1H_IEDE,
		C1H02.C1H_NOME AS C1H_NOMERE, C1H02.C1H_CNPJ AS C1H_CNPJRE, C1H02.C1H_CPF AS C1H_CPFRE, C1H02.C1H_IE AS C1H_IERE,
		
		C3I.C3I_NUMDOC,C3I.C3I_SERIE,C3I.C3I_DTDOC,C3I.C3I_VLDOC,
		C20.C20_SERIE, C20.C20_NUMDOC, C20.C20_DTDOC,
		C20.C20_VLDOC , C02.C02_CODIGO,C20.C20_INDFRT, 
		
		C0101.C01_CODIGO AS C01_CODTRA,
		C0102.C01_CODIGO AS C01_CODCON
				
    FROM 
        %Table:C20% C20

		LEFT JOIN %Table:C3A% C3A   ON ( C3A.C3A_FILIAL   = %xFilial:C3A% AND C3A.C3A_CHVNF = C20.C20_CHVNF  AND C3A.%NotDel% )
		LEFT JOIN %Table:C3I% C3I   ON ( C3I.C3I_FILIAL   = %xFilial:C3I% AND C3I.C3I_CHVNF = C3A.C3A_CHVNF  AND C3I.C3I_DESPAC = C3A.C3A_DESPAC 	AND C3I.C3I_CPARRE = C3A.C3A_CPARRE AND C3I.C3I_CPARDE = C3A.C3A_CPARDE AND C3I.%NotDel% )
		LEFT JOIN %Table:C1H% C1H   ON ( C1H.C1H_FILIAL   = %xFilial:C1H% AND C1H.C1H_ID    = C20.C20_CODPAR AND C1H.%NotDel% )
		LEFT JOIN %Table:C1H% C1H01 ON ( C1H01.C1H_FILIAL = %xFilial:C1H% AND C1H01.C1H_ID  = C3A.C3A_CPARDE AND C1H01.%NotDel% )
		LEFT JOIN %Table:C1H% C1H02 ON ( C1H02.C1H_FILIAL = %xFilial:C1H% AND C1H02.C1H_ID  = C3A.C3A_CPARRE AND C1H02.%NotDel% )
		LEFT JOIN %Table:C01% C0101 ON ( C0101.C01_FILIAL = %xFilial:C01% AND C0101.C01_ID  = C3I.C3I_CODMOD AND C0101.%NotDel% )
		LEFT JOIN %Table:C01% C0102 ON ( C0102.C01_FILIAL = %xFilial:C01% AND C0102.C01_ID  = C20.C20_CODMOD AND C0102.%NotDel% )
		LEFT JOIN %Table:C02% C02   ON ( C02.C02_FILIAL   = %xFilial:C02% AND C02.C02_ID    = C20.C20_CODSIT AND C02.%NotDel% )
	WHERE
		%Exp:cWhere%    
	ORDER BY
		C20.C20_NUMDOC,C20.C20_SERIE,C20.C20_DTES
EndSql                                                     
                  
DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())

Return ( Nil )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR115   ºAutor  ³Fabio V Santana     º Data ³  26/11/12   º±±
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CAMPOS DO PRIMEIRO QUADRO - DADOS DO CONHECIMENTO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aStru,{ cAlias+"_NUMCON",		"C",	060,	0 } )
aAdd( aStru,{ cAlias+"_SERCON",	 	"C",	020,	0 } )
aAdd( aStru,{ cAlias+"_DTCON",		"C",	008,	0 } )
aAdd( aStru,{ cAlias+"_VCCON", 		"N",	018,	2 } )
aAdd( aStru,{ cAlias+"_MODCON", 	"C",	020,	0 } )
aAdd( aStru,{ cAlias+"_ICMCON",   	"N",	018,	2 } )
aAdd( aStru,{ cAlias+"_INDFRT",	  	"C",	001,	0 } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CAMPOS DO SEGUNDO QUADRO - DADOS DA CARGA TRANSPORTADA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aStru,{ cAlias+"_MODTRA", 	"C",	002,	0 } )
aAdd( aStru,{ cAlias+"_NUMTRA", 	"C",	060,	0 } )
aAdd( aStru,{ cAlias+"_SERTRA",	 	"C",	020,	0 } )
aAdd( aStru,{ cAlias+"_DTTRA",	 	"C",	008,	0 } )
aAdd( aStru,{ cAlias+"_VRTRA", 		"N",	018,	2 } )
aAdd( aStru,{ cAlias+"_IEDE",    	"C",	020,	0 } )
aAdd( aStru,{ cAlias+"_IERE",    	"C",	020,	0 } )
aAdd( aStru,{ cAlias+"_CNCPDE",		"C",	014,	0 } )
aAdd( aStru,{ cAlias+"_CNCPRE",		"C",	014,	0 } )
aAdd( aStru,{ cAlias+"_NOMEDE",	 	"C",	100,	0 } )
aAdd( aStru,{ cAlias+"_NOMERE",	 	"C",	100,	0 } )

cArq	:=	'TRB'  
cArq2	:=	CriaTrab(aStru)  
cIndice :=	"TRB_NUMCON+TRB_SERCON+TRB_MODCON+TRB_NUMTRA+TRB_SERTRA+TRB_MODTRA"
dbUseArea(.T.,__localdriver,cArq2,cArq)

IndRegua(cArq,cArq2,cIndice)
	    
Return (cArq)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR115   ºAutor  ³Fabio V Santana     º Data ³  23/11/12   º±±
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
Local nTamNomDe		:= 0	
Local nTamNomRe		:= 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta arquivo temporario  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	DbSelectArea( cAliasQry )
	( cAliasQry )->( DbGoTop( ) )
	
	While !(cAliasQry)->(eof())
		If Interrupcao(@lAbortPrint)
			Exit
		Endif		    	

		RecLock(cArq,.T.)
		(cArq)->TRB_NUMCON	:= (cAliasQry)->C20_NUMDOC
		(cArq)->TRB_SERCON	:= (cAliasQry)->C20_SERIE
		(cArq)->TRB_DTCON	:= (cAliasQry)->C20_DTDOC
		(cArq)->TRB_VCCON	:= (cAliasQry)->C20_VLDOC
		(cArq)->TRB_MODCON	:= (cAliasQry)->C01_CODCON
		(cArq)->TRB_ICMCON	:= (cAliasQry)->C2F_TOTAL
		(cArq)->TRB_INDFRT	:= (cAliasQry)->C20_INDFRT
		(cArq)->TRB_MODTRA	:= (cAliasQry)->C01_CODTRA
		(cArq)->TRB_NUMTRA	:= (cAliasQry)->C3I_NUMDOC
		(cArq)->TRB_SERTRA	:= (cAliasQry)->C3I_SERIE
		(cArq)->TRB_DTTRA	:= (cAliasQry)->C3I_DTDOC
		(cArq)->TRB_VRTRA	:= (cAliasQry)->C3I_VLDOC
		(cArq)->TRB_IEDE	:= (cAliasQry)->C1H_IEDE
		(cArq)->TRB_IERE	:= (cAliasQry)->C1H_IERE
		
		If !Empty((cAliasQry)->C1H_CNPJDE)
			(cArq)->TRB_CNCPDE	:= (cAliasQry)->C1H_CNPJDE
		Else
			(cArq)->TRB_CNCPDE	:= (cAliasQry)->C1H_CPFDE
		EndIf
		
		If !Empty((cAliasQry)->C1H_CNPJRE)
			(cArq)->TRB_CNCPRE	:= (cAliasQry)->C1H_CNPJRE
		Else
			(cArq)->TRB_CNCPRE	:= (cAliasQry)->C1H_CPFRE
		EndIf
		
		If Len(AllTrim((cAliasQry)->C1H_NOMEDE )) > 50
			nTamNomDe := 50
		Else
			nTamNomDe := Len(AllTrim((cAliasQry)->C1H_NOMEDE))
		EndIF
		(cArq)->TRB_NOMEDE := Left(AllTrim((cAliasQry)->C1H_NOMEDE),nTamNomDe)
		
		If Len(AllTrim((cAliasQry)->C1H_NOMERE )) > 50
			nTamNomRe := 50
		Else
			nTamNomRe := Len(AllTrim((cAliasQry)->C1H_NOMERE))
		EndIF
		(cArq)->TRB_NOMERE := Left(AllTrim((cAliasQry)->C1H_NOMERE),nTamNomRe)
		
		(cArq)->(MsUnLock())
		(cAliasQry)->(DbSkip()) 						      
	EndDo 
    
	(cAliasQry)->(DBCLOSEAREA())

Return
