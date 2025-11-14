#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TAFR112.CH"  

#DEFINE IMP_SPOOL 2                                
#Define cPicture "@E 999,999,999,999,999.99" 
#Define cPictNcm "@R 9999.99.99"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR112   ºAutor  ³Fabio V. Santana    º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TAFR112()

Local cAliasQry :=  GetNextAlias() 
Local nPrintType := 0
Local nLocal     := 0
Local aDevice    := {} 
Local cTitulo	 := STR0001  //"LISTA DE CÓDIGOS DE EMITENTES"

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

Private Nomeprog     := "TAFR112"                   
Private cPerg 		 := "TAFR112" 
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
	   
	R112QryPrn( @cAliasQry) //Retorna a query
    R112Fonte(cAliasQry,oSetup) // Inicializa o relatorio mesmo que a query nao retorne nada, pois ainda preciso imprimir as paginas sem movimento			
Else
	MsgInfo( STR0002 ) //"RELATÓRIO CANCELADO PELO USUARIO."   
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R112Fonte ºAutor  ³Microsiga           º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function R112Fonte(cAliasQry,oSetup)

Private cTitulo     := STR0001 //"LISTA DE CÓDIGOS DE EMITENTES"
Private oCourN08	:= TFont():New("Courier New",08,08,,.F.,,,,.T.,.F.)
Private oCourN10	:= TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
Private oArial08	:= TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
Private oArial10	:= TFont():New("Arial",08,08,,.F.,,,,.T.,.F.)
Private oArial10N	:= TFont():New("Arial",08,08,,.T.,,,,.T.,.F.)
Private oArial14N	:= TFont():New("Arial",11,11,,.T.,,,,.T.,.F.)
Private oArial12N	:= TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)
Private oArial08N	:= TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
Private nLin        := 60

MsgRun(STR0003 ,"",{|| CursorWait(), R112Imp(cAliasQry,oSetup) ,CursorArrow()}) //"GERANDO RELATÓRIO, AGUARDE."

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R112Imp   ºAutor  ³Microsiga           º Data ³  09/19/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R112Imp( cAliasQry , oSetup )

Local cChave  := "" 
Local nTamCodPar  := 0
Local nTamDesPar  := 0

PRIVATE nPag		:= 0
PRIVATE lAbortPrint	:=.F.	

PRIVATE dDtIni		:= DTOS(mv_par01)
PRIVATE dDtFim		:= DTOS(mv_par02)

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

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se no período informado houve movimentacoes,³
	//³se nao houve, imprime pagina com a mensagem:       ³
	//³"NAO HOUVE MOVIMENTO"                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAliasQry)
	IF (cAliasQry)->(EOF())	
		R112Layout(4,@nPag)
		
		oPrint:Say( 330,310,"NÃO EXISTEM DADOS A SEREM EXIBIDOS",oArial14N) //"NÃO EXISTEM DADOS A SEREM EXIBIDOS"
					
		(cAliasQry)->(DBCloseArea())
		oPrint:EndPage() 
		oPrint:Preview()
		Return
	ENDIF
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta arquivo temporario  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	DbSelectArea( cAliasQry )
	( cAliasQry )->( DbGoTop( ) )
	
	R112Layout(,@nPag) 
	nLin := 150
	
	While !(cAliasQry)->(eof())
		
		If Interrupcao(@lAbortPrint)
			Exit
		Endif		
  					
		If cChave == AllTrim((cAliasQry)->C1H_CODPAR)
			(cAliasQry)->(DbSkip()) 					 			      		
		Else

	  	    If Len(AllTrim((cAliasQry)->C1H_CODPAR )) > 30
		  	    nTamCodPar := 30
	  	    Else
				nTamCodPar := Len(AllTrim((cAliasQry)->C1H_CODPAR)) 	  	    	
	  	    EndIF
			
	  	    If Len(AllTrim((cAliasQry)->C1H_NOME )) > 100
		  	    nTamDesPar := 100
	  	    Else
				nTamDesPar := Len(AllTrim((cAliasQry)->C1H_NOME)) 	  	    	
	  	    EndIF

			oPrint:SayAlign( nLin,023,Right(AllTrim((cAliasQry)->C1H_CODPAR),nTamCodPar),oArial08,100,100,,0)
			oPrint:SayAlign( nLin,123,Left(AllTrim((cAliasQry)->C1H_NOME),nTamDesPar),oArial08,400,400,,0)
			oPrint:SayAlign( nLin,583,(cAliasQry)->C09_UF,oArial08,100,100,,0)
			oPrint:SayAlign( nLin,732,(cAliasQry)->C1H_IE,oArial08,100,100,,0)
			
		    If !Empty((cAliasQry)->C1H_CNPJ)
				oPrint:SayAlign( nLin,618,TRANSFORM((cAliasQry)->C1H_CNPJ,"@R 99.999.9999/9999-99"),oArial08,100,100,,0)
			Else	
				oPrint:SayAlign( nLin,618,TRANSFORM((cAliasQry)->C1H_CPF,"@R 999.999.999-99"),oArial08,100,100,,0)
	    	EndIF
		
			cChave := AllTrim((cAliasQry)->C1H_CODPAR)
			nLin += 10    
			
			(cAliasQry)->(DbSkip()) 					 			      			
					
			If nLin > 500 				
				nLin := 150
				R112Layout(1,@nPag)			
			EndIf
		EndIf		
	EndDo 
    
	(cAliasQry)->(DBCLOSEAREA())
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza Pagina e abre o Preview³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                    
	oPrint:EndPage()         
	oPrint:Preview() 
		                                                                                                                                                                   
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

Function R112Layout( nLayout, nPag, lCriaPag, lInicFeix )
                                     	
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
	nLin := 150
   	oPrint:StartPage()    	   	
   	   	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monto o Layout solicitado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	R112Estru(nLayout) 
		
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
/*/{Protheus.doc} R112Estru
Monta a estrutura do relatorio de acordo com o modelo     

@Param	nLayout - Layout que deve ser adotado para Impressao
		
@Return ( Nil )		

@author Fabio Santana
@since 26/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------  
    
Static Function R112Estru( nLayout ) 

Local cFirma 	  := SM0->M0_NOMECOM
Local cInscr	  := InscrEst()  
Local cCGC		  := ""	
Local cMes		  := ""   
Local dDtIni      := DtoS(MV_PAR01)     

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
oPrint:Box( 010,020,040,825,"-2")  
oPrint:Say( 030,021,STR0001 ,oArial08N)	//"LISTA DE CÓDIGOS DE EMITENTES"

//ÚÄÄÄÄÄ¿
//³Firma³
//ÀÄÄÄÄÄÙ
oPrint:Box( 040,020,120,825,"-2")  
oPrint:Say( 055,021,STR0004,oArial08N)//"FIRMA:"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
oPrint:Say( 055,045,cFirma,oArial08)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inscricao Estadual³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:Say( 075,021,STR0005,oArial08N)//"INSC. EST.:"
oPrint:Say( 075,060,cInscr,oArial08)

//ÚÄÄÄÄÄÄ¿
//³Folha ³
//ÀÄÄÄÄÄÄÙ	
oPrint:Say( 100,021,STR0006,oArial08N )//"FOLHA:"
        	                                            
//ÚÄÄÄÄÄÄÄÄ¿
//³CGC (MF)³
//ÀÄÄÄÄÄÄÄÄÙ
oPrint:Say( 075,291,STR0007,oArial08N)//"CGC (MF):"
oPrint:Say( 075,325,cCGC,oArial08)
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mes ou Periodo / Ano³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:Say( 100,291,STR0008,oArial08N)//"MES OU PERIODO/ANO:"
oPrint:Say( 100,365,cMes+"/"+SubStr(dDtIni,1,4),oArial08)
	                                            
oPrint:Box( 120,020,140,825,"-2")
oPrint:Box( 120,020,140,730,"-2")
oPrint:Box( 120,020,140,615,"-2")
oPrint:Box( 120,020,140,580,"-2")
oPrint:Box( 120,020,140,120,"-2")

oPrint:Say( 133,23,"CÓDIGO DO EMITENTE",oArial08N)
oPrint:Say( 133,123,"EMITENTE DO DOCUMENTO FISCAL",oArial08N)
oPrint:Say( 133,583,"UF",oArial08N)
oPrint:Say( 133,618,"INSCRIÇÃO NO CGC",oArial08N)
oPrint:Say( 133,733,"INSCRIÇÃO ESTADUAL",oArial08N)

If nLayout <> 4
	oPrint:Box( 140,020,580,825,"-2")
	oPrint:Box( 140,020,580,730,"-2")
	oPrint:Box( 140,020,580,615,"-2")
	oPrint:Box( 140,020,580,580,"-2")
	oPrint:Box( 140,020,580,120,"-2")
EndIf                               

Return()      

//-------------------------------------------------------------------
/*/{Protheus.doc} R112QryPrn
Realiza a Query Principal para a impressao do relatorio P1/P1A

@Param cAliasQry - Variavel para gravacao do Retorno da Query
       
@Return ( Nil )       

@author Fabio Vessoni
@since 31/10/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function R112QryPrn( cAliasQry )          

Local cWhere 	 := " "
Local cOrder	 := " " 
Local cSelect 	 := " "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtro pela Data de Entrada/Saida da NF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR03 == 1
	cOrder :=  "%C1H.C1H_NOME%"
Else
	cOrder :=  "%C1H.C1H_CODPAR%"
EndIf

cSelect := "DISTINCT C1H.C1H_CODPAR  , C1H.C1H_NOME, C1H.C1H_IE, C1H.C1H_CNPJ, C1H.C1H_CPF, C09.C09_UF, C20.C20_DTES"

cWhere := "%C20.C20_DTES >= '" + DTOS(MV_PAR01) + "' AND C20.C20_DTES <='" + DTOS(MV_PAR02) + "' " 

cWhere += " AND C20.C20_FILIAL = '" + xFilial( "C20" ) + "' "                                                                                             

cWhere += " AND C20.D_E_L_E_T_ = ''%"                                                                 

cSelect  := "%" + cSelect + "%"

BeginSql Alias cAliasQry
                
    SELECT
		%Exp:cSelect%    		
    FROM 
        %Table:C20% C20                                                                                                      
		LEFT JOIN %Table:C1H% C1H ON ( C1H.C1H_FILIAL = %xFilial:C1H% AND  C1H.C1H_ID = C20.C20_CODPAR   AND C1H.%NotDel% )                                                  				
		LEFT JOIN %Table:C09% C09 ON ( C09.C09_FILIAL = %xFilial:C09% AND C09.C09_ID  = C1H.C1H_UF   	   AND C09.%NotDel% ) 
	WHERE
		%Exp:cWhere%    
	ORDER BY
		%Exp:cOrder%	 
EndSql                                                     

DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())

Return ( Nil )
