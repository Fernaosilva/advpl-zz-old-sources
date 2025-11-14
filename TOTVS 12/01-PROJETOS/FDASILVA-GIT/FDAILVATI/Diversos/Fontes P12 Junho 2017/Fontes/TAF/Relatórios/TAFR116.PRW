#INCLUDE "PROTHEUS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TAFR116.CH"

#DEFINE IMP_SPOOL 	2
#Define cPicture 	"@E 999,999,999,999,999.99"
#Define cPictNcm 	"@R 9999.99.99"                                
#Define oArial06	TFont():New("Arial",06,06,,.F.,,,,.T.,.F.)
#Define oArial06N	TFont():New("Arial",06,06,,.T.,,,,.T.,.F.)
#Define oArial09N	TFont():New("Arial",09,09,,.T.,,,,.T.,.F.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR116   ºAutor  ³Danilo L. Zanaga    º Data ³  26/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³DADOS DE RECOLHIMENTO - GNR - LP1 - MODELO P14              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TAFR116()

Local cAliasQry :=  GetNextAlias() 
Local nPrintType := 0
Local nLocal     := 0
Local aDevice    := {} 
Local aLisFil	 := {}
Local cFil		 := "" // Filial corrente 
Local nFil		 := 0
Local cArq		 := ""	
Local aStru		 := {} 
Local cAlias	 := ""
Local cIndice	 := "" 
Local cTitulo	 := STR0001 //"DADOS_DE_RECOLHIMENTO_GNR_P14"
Local cFilIn     := "" //Filiais a inserir no IN do Where 
Local cUf		 := XFUNUFID()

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

Private Nomeprog     := "TAFR116"                   
Private cPerg 		 := "TAFR116" 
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

oSetup := FWPrintSetup():New(nFlags, "P14")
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
    
	//Seleciona filiais
	If MV_PAR05 == 1   
		aLisFil  :=	xFunTelaFil(.T.)
		If Empty(aLisFil)
			MsgAlert(OemToAnsi(STR0027))	//"Nenhuma filial foi selecionada para o processamento. Será considerada a filial corrente."
		EndIf		
	EndIf       
	cFil := FWGETCODFILIAL	
    cFilIn := "('" + cFil + "')"	
	If Len(aLisFil) > 0 .And. !FWModeAccess( 'C0R' , 3 ) == 'C'
	  cFilIn := RetornaIn(aLisFil)
	EndIf		
	R116Qry(@cAliasQry,cFilIn) //Retorna a query
   	R116Fonte(cAliasQry,oSetup)     // Inicializa o relatorio mesmo que a query nao retorne nada, pois ainda preciso imprimir as paginas sem movimento			
Else
	MsgInfo( STR0002 )//"Relatório cancelado pelo usuário."   
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR116   ºAutor  ³Danilo L Zanaga     º Data ³  26/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Query do relatorio                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cAliasQry	Alias da query								  º±±
±±º			 ³ cFil			Codigo da filial a selecionar				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa query do relatorio                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R116Qry(cAliasQry,cFilIn)
Local cWhere 	 := " " 
Local cFrom 	 := " "
Local cMes1		 := SubStr(MV_PAR01,1,2)
Local cAno1		 := SubStr(MV_PAR01,3,4)
Local cMes2		 := SubStr(MV_PAR02,1,2)
Local cAno2		 := SubStr(MV_PAR02,3,4)
Local nAnoPos	 := Val(cAno1)+1
Local cAnoPos	 := StrZero(nAnoPos,4)
Local nAnoAnt	 := Val(cAno2)-1
Local cAnoAnt	 := StrZero(nAnoAnt,4)
Local cPerSQL	 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MONTAGEM DO PERIODO ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAno2 > cAno1
	// Se o ano final e menor que o inicial, deve quebrar o primeiro periodo 
	If cMes1 < '12'
		cPerSQL :=	" AND ((Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)>='" + cMes1 + "'" +; 
    				" AND Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)<='12')"
    	cPerSQL += "  AND (Substring(C0R.C0R_PERIOD,3,4)>='" + cAnoPos + "' AND Substring(C0R.C0R_PERIOD,3,4)<='" + cAnoAnt + "'" +;
    				" AND Substring(C0R.C0R_PERIOD,3,4)='" + cAnoAnt + "' AND Substring(C0R.C0R_PERIOD,1,2)<='12')"
	Else
		cPerSQL :=	"  AND ((Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)>='" + cMes1 + "'" +; 
    				"  AND Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)='12')"
    	cPerSQL += "  AND (Substring(C0R.C0R_PERIOD,3,4)>='" + cAnoPos + "' AND Substring(C0R.C0R_PERIOD,3,4)<='" + cAnoAnt + "'" +;
    				" AND Substring(C0R.C0R_PERIOD,3,4)='" + cAnoAnt + "' AND Substring(C0R.C0R_PERIOD,1,2)<='12')"
	EndIf	
	cPerSQL +=	" OR (Substring(C0R.C0R_PERIOD,3,4)='" + cAno2 + "' AND Substring(C0R.C0R_PERIOD,1,2)>='01'" +; 
				" AND Substring(C0R.C0R_PERIOD,3,4)='" + cAno2  + "' AND Substring(C0R.C0R_PERIOD,1,2)<='" + cMes2 + "'))"		
ElseIf cAno2 == cAno1
	cPerSQL +=	" AND (Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)>='" + cMes1 + "'" +;
				" AND Substring(C0R.C0R_PERIOD,3,4)='" + cAno1 + "' AND Substring(C0R.C0R_PERIOD,1,2)<='"  + cMes2 + "')"		
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MONTAGEM DO FROM ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFrom	:= "%" + RetSqlName('C0R') + " C0R"
If FWModeAccess( 'C1V' , 3 ) == 'C'
	cFrom	+= " LEFT JOIN " + RetSqlName('C1V') + " C1V ON ( C1V.C1V_FILIAL = '" + xFilial("C1V") + "' AND C1V.C1V_ID = C0R.C0R_CODBAN AND C1V.D_E_L_E_T_ = '')%"
Else
	cFrom	+= " LEFT JOIN " + RetSqlName('C1V') + " C1V ON ( C1V.C1V_FILIAL IN" + cFilIn + " AND C1V.C1V_ID = C0R.C0R_CODBAN AND C1V.D_E_L_E_T_ = '')%"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtro pela Filial ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere := "%C0R.C0R_FILIAL IN" + cFilIn

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtro pelo periodo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere += cPerSQL

cWhere += " AND C0R.D_E_L_E_T_ = ''%" 

BeginSql Alias cAliasQry                
	SELECT 
		C0R.C0R_DTPGT,C0R.C0R_PERIOD,C0R.C0R_CODAUT,C1V.C1V_CODIGO,C0R.C0R_CODAGE,
		C0R.C0R_VLRPRC,C0R.C0R_VLDEV,C0R.C0R_VLRES
    FROM 
        %Exp:cFrom%                                                                                                      
	WHERE
		%Exp:cWhere%    
	ORDER BY 1	
EndSql                                                     

DbSelectArea(cAliasQry)
(cAliasQry)->(DbGoTop())
Return ( Nil )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR116   ºAutor  ³Danilo L Zanaga     º Data ³  11/27/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aListaFil	Array com as filiais do sistema               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta condicao IN para selecao de filiais                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RetornaIn(aListaFil)
Local cIn 	:= ""
Local nLista:= 0

cIn	:= "("
For nLista := 1 To Len(aListaFil)
  	If aListaFil[nLista,1] 
		cIn := cIn + "'" + aListaFil[nLista,2] + "',"
	EndIf
Next nLista	
cIn := Substr(cIn,1,Len(cIn)-1) + ")"
Return cIn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R116Fonte ºAutor  ³Danilo L Zanaga     º Data ³  26/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chamada de impressao do relatorio                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function R116Fonte(cAliasQry,oSetup)

Private cTitulo     := STR0003//"TABELA DE CÓDIGO DE MERCADORIAS - LCP - MODELO P11"						

Private nLin        := 60            

MsgRun(STR0004,"",{|| CursorWait(), R116IMP(cAliasQry,oSetup) ,CursorArrow()}) //"Gerando Relatorio, Aguarde."

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |R116IMP   ºAutor  ³Danilo L Zanaga     º Data ³  26/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Setup do relatorio                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R116IMP( cAliasQry,oSetup)

Local 	cData		:= ""
Local   nTotGNR		:= 0
Local   nTotDEV		:= 0
Local   nTotRES		:= 0
PRIVATE nImpTerm 	:= 0
PRIVATE nPagIni	    := mv_par04 
PRIVATE nPagFim	    := mv_par05 

PRIVATE nPag		:= 1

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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se no período informado houve movimentacoes,³
//³se nao houve, imprime pagina com a mensagem:       ³
//³"NAO HOUVE MOVIMENTO"                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAliasQry)
IF (cAliasQry)->(EOF())
	nLin := 200            
	oPrint:StartPage()		
	R116Layout(nPag)		
	oPrint:SayAlign( nLin,350,STR0005,oArial09N,100,100,,0)//"********************************* NÃO HOUVE MOVIMENTO *********************************"						
	oPrint:EndPage()		
	oPrint:Preview()	
	(cAliasQry)->(DBCLOSEAREA())
	Return
ENDIF

			
(cAliasQry)->(DbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia a impressão do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:StartPage()
R116Layout(nPag)
nLin:=098                                   

While !(cAliasQry)->(eof())
	If Interrupcao(@lAbortPrint)
		Exit
	Endif		
		
	nLin += 10
	If (nPag >= MV_PAR03 .And. nPag <= MV_PAR04) 
		cData := DtoC(StoD((cAliasQry)->C0R_DTPGT))
		nTotGNR	:= nTotGNR	+ (cAliasQry)->C0R_VLRPRC
		nTotDEV	:= nTotDEV	+ (cAliasQry)->C0R_VLDEV
		nTotRES	:= nTotRES	+ (cAliasQry)->C0R_VLRES		
		oPrint:SayAlign( nLin,21,cData,oArial06,100,100,,0)
		oPrint:SayAlign( nLin,061,(cAliasQry)->C1V_CODIGO,oArial06,100,100,,0)
		oPrint:SayAlign( nLin,121,(cAliasQry)->C0R_CODAGE,oArial06,100,100,,0)
		oPrint:SayAlign( nLin,181,(cAliasQry)->C0R_CODAUT,oArial06,300,100,,0)
		oPrint:SayAlign( nLin,511,TRANSFORM((cAliasQry)->C0R_VLRPRC,cPicture),oArial06,100,100,,0)
		oPrint:SayAlign( nLin,611,TRANSFORM((cAliasQry)->C0R_VLDEV,cPicture),oArial06,100,100,,0)			
		oPrint:SayAlign( nLin,711,TRANSFORM((cAliasQry)->C0R_VLRES,cPicture),oArial06,100,100,,0)			
	EndIf
	            
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¸
	//³Quebra a pagina.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 450 				
		nLin += 20
		nPag++                             
		If nPag >= MV_PAR03 .And. nPag <= MV_PAR04		
			//TOTAIS DA FOLHA
			oPrint:SayAlign( nLin,21,STR0024,oArial06,700,100,,0)
			oPrint:SayAlign( nLin,511,TRANSFORM(nTotGNR,cPicture),oArial06,100,100,,0)
			oPrint:SayAlign( nLin,611,TRANSFORM(nTotDEV,cPicture),oArial06,100,100,,0)			
			oPrint:SayAlign( nLin,711,TRANSFORM(nTotRES,cPicture),oArial06,100,100,,0)			
			nTotGNR	:= 0
			nTotDEV	:= 0
			nTotRES	:= 0
			oPrint:EndPage()         
			oPrint:StartPage()
			R116Layout(nPag)			
		EndIf	
		nLin:=098
    EndIf
                                             
	(cAliasQry)->(DbSkip()) 		         
EndDo	
                                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime totalizador da ult pag³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                    
If nLin <= 450 				
	nLin += 20
	If nPag >= MV_PAR03 .And. nPag <= MV_PAR04		
		//TOTAIS DA FOLHA
		oPrint:SayAlign( nLin,21,STR0024,oArial06,700,100,,0)
		oPrint:SayAlign( nLin,511,TRANSFORM(nTotGNR,cPicture),oArial06,100,100,,0)
		oPrint:SayAlign( nLin,611,TRANSFORM(nTotDEV,cPicture),oArial06,100,100,,0)			
		oPrint:SayAlign( nLin,711,TRANSFORM(nTotRES,cPicture),oArial06,100,100,,0)			
    EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finaliza Pagina e abre o Preview³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                    
oPrint:EndPage()         
oPrint:Preview() 

(cAliasQry)->(DBCLOSEAREA())
              
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TAFR116   ºAutor  ³Danilo L Zanaga     º Data ³  26/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Lay-Out do relatorio                                       º±±
±±ºÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍº±±
±±ºParametros³ nPag			Pagina a exibir								  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R116Layout(nPag)


Local cFirma	:= SM0->M0_NOMECOM
Local cInscr	:= InscrEst()  
Local cCGC		:= ""	  
Local cEndereco	:= ""
Local cCidade	:= ""
Local cEstado	:= ""
Local cUFEnt	:= ""
Local cCEP		:= ""
Local cPer1		:= Substr(MV_PAR01,1,2)+STR0025+Substr(MV_PAR01,5,2)
Local cPer2		:= Substr(MV_PAR02,1,2)+STR0025+Substr(MV_PAR02,5,2)
Default nPag	:= 1


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o campo "CGC" nao esta sendo utilizado para armazenar outro tipo de informacao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SM0->M0_TPINSC == 2 .Or. SM0->M0_TPINSC == 0
	cCGC  := Transform( SM0->M0_CGC, "@R 99.999.999/9999-99" )
Else
	cCGC  := ""	
Endif

cEndereco	:=	SM0->M0_ENDENT
cCidade		:=	SM0->M0_CIDENT
cEstado		:=	SM0->M0_ESTENT
cUFEnt		:=	SM0->M0_ESTENT
cCep		:=	SM0->M0_CEPENT


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca o nome do mes por extenso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	oPrint:Say( 030,021,STR0003,oArial06N)//"ESTADO DESTINATÁRIO:"
	oPrint:Say( 030,321,STR0006,oArial06N)//"- DADOS DE RECOLHIMENTO - GNR                         LP1 - MODELO P14"
	oPrint:Say( 040,021,STR0007,oArial06N)//"EMITENTE:"
	oPrint:Say( 040,721,STR0008,oArial06N)//"PÁGINA:"
	oPrint:Say( 050,021,STR0010,oArial06N)//"ENDEREÇO:"
	oPrint:Say( 050,600,STR0011,oArial06N)//"C.G.C.:"
	oPrint:Say( 060,061,STR0012,oArial06N)//"PERIODO:  DE MM/AA ATE MM/AA"
	oPrint:Say( 070,021,STR0013,oArial06N)//"CIDADE:"
	oPrint:Say( 070,251,STR0014,oArial06N)//"UF:"
	oPrint:Say( 070,301,STR0015,oArial06N)//"CEP:"
	oPrint:Say( 070,421,STR0009,oArial06N)//"INSCRIÇÃO EST.:"
	oPrint:Say( 070,600,STR0016,oArial06N)//"EMISSÃO:"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Linhas dos Titulos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			             
	oPrint:Box( 080,021,080,800,"-2")  
	oPrint:Box( 095,021,095,800,"-2")  

	//ÚÄÄÄÄÄÄÄ¿
	//³Titulos³
	//ÀÄÄÄÄÄÄÄÙ			             

	oPrint:Say( 090,021,STR0017,oArial06N)//"DATA"
	oPrint:Say( 090,061,STR0018,oArial06N)//"CCD BANCO"
	oPrint:Say( 090,121,STR0019,oArial06N)//"COD AGÊNCIA"
	oPrint:Say( 090,181,STR0020,oArial06N)//"NUM GNR"
	oPrint:Say( 090,511,STR0021,oArial06N)//"VAL GNR"
	oPrint:Say( 090,611,STR0022,oArial06N)//"VAL DEVOL"
	oPrint:Say( 090,711,STR0023,oArial06N)//"VAL RESSARC"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do Cabecalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			             
	oPrint:Say( 030,101,C09->C09_DESCRI,oArial06N)//"ESTADO DESTINATÁRIO:"
	oPrint:Say( 040,061,cFirma,oArial06N)//"EMITENTE:"
	oPrint:Say( 040,755,Transform(StrZero(nPag,6),"@R 999.999"),oArial06,100,100,,0) //Pagina
	oPrint:Say( 050,061,cEndereco,oArial06N)//"ENDEREÇO:"
	oPrint:Say( 050,640,cCGC,oArial06N)//"C.G.C.:"
	oPrint:Say( 060,111,cPer1+STR0026+cPer2,oArial06N)//"PERIODO:  DE MM/AA ATE MM/AA"
	oPrint:Say( 070,050,cCidade,oArial06N)//"CIDADE:"
	oPrint:Say( 070,264,cUFEnt,oArial06N)//"UF:"
	oPrint:Say( 070,317,cCEP,oArial06N)//"CEP:"
	oPrint:Say( 070,478,cInscr,oArial06N)//"INSCRIÇÃO EST.:"
	oPrint:Say( 070,640,DToC(dDataBase),oArial06N)//"EMISSÃO:"


Return(.T.)  

