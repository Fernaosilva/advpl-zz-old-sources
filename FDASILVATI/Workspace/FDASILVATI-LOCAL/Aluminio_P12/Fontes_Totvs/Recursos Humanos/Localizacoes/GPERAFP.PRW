#Include "PROTHEUS.CH"
#INCLUDE "GPERAFP.CH" 
#DEFINE   nColMax	2350
#DEFINE   nLinMax  2900
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPERAFP  ³ Autor ³ Erika Kanamori          ³ Data   ³ 03.03.08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao do Formulario de Pago de Contribuciones.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPERAFP()                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS      ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Luciana     |28/07/09|18177/2009 |Ajuste na mascara dos valores a serem     |±± 
±±|            |        |           |impressos no relatorio.                   |±± 
±±|Luciana     |13/08/09|19835/2009 |Ajuste no relatorio para considerar na    |±± 
±±|            |        |           |geracao apenas o mes solicitado nos       |±±
±±|            |        |           |parametros.                               |±± 
±±|Luciana     |14/10/09|23040/2009 |Ajuste das colunas para adequacao ao novo |±± 
±±|            |        |           |modelo do Relatorio.                      |±± 
±±|Luciana     |06/11/09|26892/2009 |Tratamento para as Colunas Interes por    |±± 
±±|            |        |           |Mora e Interes Incremental. Criacao de    |±± 
±±|            |        |           |Query para filtrar as informacoes do SRC e|±± 
±±|            |        |           |SRD E ajuste nas condicoes do relatorio.  |±± 
±±|Luciana     |04/12/09|28462/2009 |Tratamento para considerar os dias propor-|±± 
±±|            |        |           |cionais baseados no campo R9_Desc da tabe-|±± 
±±|            |        |           |la SR9 nos casos de admissao e demissao.  |±± 
±±|L.Trombini  |20/06/11|06123/2011 |Inclusao e ajustes de colunas de acordo   |±± 
±±|            |        |           |com o novo layout do relatorio            |±±
±±|Fabio G.    |26/03/12|     TESJBO|Ajuste p/ tratamento da query QSRC->RC_PD |±± 
±±|            |        |           |e CPERIODOS em QSRD para filtrar informa- |±±
±±|			   |		|		    |coes. 									   |±± 
±±|R.Berti     |26/04/12|     TEWBQF|Correcao estouro layout e error log:	   |±± 
±±|            |        |           |"variable does not exist CPERIODOS" 	   |±±
±±|M.Silveira  |08/04/13|     TGXIM2|Ajuste nas impressao das colunas 21 a 24  |±±
±±|            |        |           |para seguir as validacoes conforme leiaute|±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function GPERAFP()

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Locais (Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local cDesc1 		:= STR0001		//"Formulário de Pago de Contribuciones"
Local cDesc2 		:= STR0002		//"Se imprimira de acuerdo con los parametros solicitados por el usuario."
Local cDesc3 		:= STR0003		//""Obs.: Debe imprimirse un Formulario Mensual para cada Filial.""
Local cString		:= "SRA"        // alias do arquivo principal (Base)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Private(Basicas)                            ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private nomeprog	:= "GPERAFP"
Private aReturn 	:= { , 1,, 2, 2, 1,"",1 }	
Private nLastKey 	:= 0
Private cPerg   	:= "GPRAFP"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis Utilizadas na funcao de Impressao                  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private Titulo		:= STR0001		//"Formulário de Pago de Contribuciones" - titulo da janela de pergunte
Private nTamanho	:= "G" 
Private nOrdem         
Private nTipo
Private cFilialDe   := ""
Private cFilialAte  := "" 
Private cMes		:= ""
Private cAno		:= ""
Private cMatDe      := ""
Private cMatAte     := ""
Private cCustoDe    := ""
Private cCustoAte   := ""
Private cNomeDe     := ""
Private cNomeAte    := "" 
Private cSit		:= ""
Private cCat		:= "" 
Private lEnd 
Private nInteres	
Private nIncrement	
Private nIntViv		
Private nIncViv		
Private nIntSol		
Private nIncSol		

Private oPrint
Private oFont06, oFont07, oFont08, oFont09, oFont12, oFont10, oFont10n, oFont14n
    
    oFont06  := TFont():New("Courier New",6.5,6.5,,.F.,,,,.T.,.F.)
    oFont07  := TFont():New("Courier New",07,07,,.F.,,,,.T.,.F.)
    oFont08  := TFont():New("Courier New",08,08,,.F.,,,,.T.,.F.)   
	oFont09  := TFont():New("Courier New",09,09,,.F.,,,,.T.,.F.)
	oFont12	 := TFont():New("Courier New",12,12,,.F.,,,,.T.,.F.)
	oFont10  := TFont():New("Courier New",10,10,,.F.,,,,.T.,.F.)
	oFont10n := TFont():New("Courier New",10,10,,.T.,,,,.T.,.F.) //Negrito
	oFont14n := TFont():New("Courier New",14,14,,.T.,,,,.T.,.F.)     //Negrito//

nEpoca:= SET(5,1910)
//-- MUDAR ANO PARA 4 DIGITOS 
SET CENTURY ON     
        
AjustaSX1T() 
AjustaHlp()

pergunte("GPRAFP",.F.)  

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Envia controle para a funcao SETPRINT                        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
wnrel:="GPERAFP"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,,,nTamanho)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                         ³
³ mv_par01        //  Tipo do relatorio(Previsión|Futuro Bolívia)| 
³ mv_par02        //  Filial De						           ³ 
³ mv_par03        //  Filial Ate					           ³
³ mv_par04        //  Mes/Ano?     				               |
³ mv_par05        //  Matricula De                             ³
³ mv_par06        //  Matricula Ate                            ³
³ mv_par07        //  Centro de Custo De                       ³
³ mv_par08        //  Centro de Custo Ate                      ³   
³ mv_par09        //  Nome De                                  ³
³ mv_par10        //  Nome Ate                                 ³
³ mv_par11        //  Situações a imp?                         ³
³ mv_par12        //  Categorias a imp?                        ³                 
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
nOrdem   	:= aReturn[8]

nTipo		:= mv_par01
cFilialDe 	:= mv_par02
cFilialAte  := mv_par03 
cMes 		:= substr( mv_par04, 1, 2 ) 
cAno 		:= substr( mv_par04, 3, 4 )
cMatDe		:= mv_par05      
cMatAte     := mv_par06
cCustoDe    := mv_par07
cCustoAte   := mv_par08   
cNomeDe		:= mv_par09
cNomeAte	:= mv_par10
cSit        := mv_par11
cCat        := mv_par12 
nInteres	:= mv_par13
nIncrement	:= mv_par14
nIntViv		:= mv_par15
nIncViv		:= mv_par16           
nIntSol		:= mv_par17
nIncSol		:= mv_par18           


//-- Objeto para impressao grafica
oPrint 	:= TMSPrinter():New( If(nTipo = 1, STR0004, STR0005) ) //"Planilla Previsión" ou
															    //"Planilla Futuro de Bolívia" 
oPrint:SetPortrait()                

Titulo := If(nTipo = 1, STR0004, STR0005) //"Planilla Previsión" ou "Planilla Futuro de Bolívia" 
											 
RptStatus({|lEnd| IMPAFP(@lEnd,wnRel,cString,.F. )},Capital(Titulo))   

oPrint:Preview()  							// Visualiza impressao grafica antes de imprimir
                                                                              
Return                       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IMPAFP    ºAutor  ³Erika Kanamori      º Data ³  03/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IMPAFP()                 
            
Local cAcessaSRA	:= &( " { || " + ChkRH( "GPERAFP" , "SRA", "2" ) + " } " )       

Local nAux
Local nSavRec
Local nSavOrdem    
Local cVerCodFol
Local cContrAdic 
Local cContrVol  

Local nIdade     := 0 
Local ntot       := 0
Local nTotFunc   := 0

Local cFilAnt    := ""   
Local cCodFolJub := ""
Local cFim       := ""

Local aCodFol    := {} 
Local aPerAberto := {}
Local aPerFechado:= {}
Local aPerTodos  := {}

Local lAchou     := .F.
Local lJubilac   := .F.	

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis para controle em ambientes TOP.                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
Local cCateg
Local cSitu
Local cQuery
Local cAlias	:= ""
Local cQrySRA	:= "SRA"
Local cQrySRC	:= "SRC"  
Local cQrySRD	:= "SRD"    
Local aStruct	:= {}      
Local lQuery	:= .F.   

//Vaviaveis private para impressao  
Private nVCol21 	:= 0
Private nVCol22 	:= 0
Private nVCol23 	:= 0
Private nVCol24 	:= 0
Private nVCol25 	:= 0
Private nVCol26 	:= 0
Private nVCol27 	:= 0
Private nVCol28 	:= 0 
Private nVCol33 	:= 0
Private nVCol34 	:= 0
Private nVCol35 	:= 0
Private nVCol36 	:= 0
Private nVCol37 	:= 0
Private nVCol38 	:= 0
Private nVCol42 	:= 0
Private nVCol43 	:= 0 
Private nVCol47 	:= 0
Private nVCol48 	:= 0
Private nVCol49 	:= 0
Private nVCol50 	:= 0
Private nVCol51 	:= 0
Private nVCol52 	:= 0
Private nCol21Tot	:= 0
Private nCol22Tot	:= 0
Private nCol23Tot	:= 0
Private nCol24Tot	:= 0
Private nCol25Tot	:= 0 
Private nCol26Tot	:= 0
Private nCol27Tot	:= 0 
Private nCol28Tot	:= 0
Private aInfo		:= {}


#IfDef TOP    			
		
	//Filtra do SRA: filial, matricula de/ate, centro de custo de/ate, categoria e situacoes   
	cAlias  := "SRA"
	cQrySRA := "QSRA"
	       
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Buscar Situacao e Categoria em formato para SQL              ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
	cSitu   := "(" 
	For nAux := 1 To (Len( cSit )-1)
		cSitu += "'" + Substr( cSit, nAux, 1) + "',"
	Next nAux
	cSitu += "'" + Substr( cSit, len(cSit), 1) + "')" 
		          
	cCateg   := "("
	For nAux := 1 To (Len( cCat )-1)
		cCateg += "'" + Substr( cCat, nAux, 1) + "',"
	Next nAux
	cCateg	+= "'" + Substr( cCat, len(cCat), 1) + "')" 
		
		
	//montagem da query
	cQuery := "SELECT "
	cQuery += " RA_FILIAL, RA_MAT,  RA_NOME, RA_CIC, RA_ADMISSA,"
 	cQuery += " RA_SITFOLH, RA_DEMISSA, RA_NASC, RA_NACIONA, RA_TPAFP, RA_AFPOPC, RA_JUBILAC, RA_TPSEGUR"		
	cQuery += " FROM " + RetSqlName(cAlias)
	cQuery += " WHERE "
	cQuery += " RA_FILIAL BETWEEN '" + cFilialDe + "' AND '" + cFilialAte + "'"
	cQuery += "  AND "
	cQuery += " RA_MAT BETWEEN '" + cMatDe + "' AND '" + cMatAte + "'"
	cQuery += "  AND "
	cQuery += " RA_NOME BETWEEN '" + cNomeDe + "' AND '" + cNomeAte + "'"
	cQuery += "  AND "
	cQuery += " RA_CC BETWEEN '" + cCustoDe + "' AND '" + cCustoAte + "'"
	cQuery += "  AND "
	cQuery += " RA_TPAFP = '" + If(nTipo = 1, "1", "2") + "'"
	cQuery += " AND "  
   	cQuery += " RA_SITFOLH IN " + cSitu 
	cQuery += "  AND "                
	cQuery += " RA_CATFUNC IN " + cCateg
	cQuery += "  AND "  
	cQuery += " RA_TPAFP = '" + If(nTipo = 1, "1", "2") + "'"
	cQuery += " AND "  
	cQuery += " D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY RA_FILIAL, RA_MAT "
        
	cQuery := ChangeQuery(cQuery)      
	aStruct := (cAlias)->(dbStruct())  
			
	If  MsOpenDbf(.T.,"TOPCONN",TcGenQry(, ,cQuery),cQrySRA,.T.,.T.)
		For nAux := 1 To Len(aStruct)
			If ( aStruct[nAux][2] <> "C" )
				TcSetField(cQrySRA,aStruct[nAux][1],aStruct[nAux][2],aStruct[nAux][3],aStruct[nAux][4])
			EndIf
		Next nAux
	Endif  
	   
	lQuery := .T.
	dbSelectArea(cQrySRA)
	(cQrySRA)->(dbGoTop())		 

#ELSE

	dbSelectArea("SRA")
	nSavRec   := RecNo()
	nSavOrdem := IndexOrd()
	dbSetOrder(1)
	dbSeek( cFilialDe + cMatDe, .T. )
		
#ENDIF	   


	cFim     := cFilialAte + cMatAte	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega Regua de Processamento                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	(cQrySRA)->( SetRegua(RecCount()) )
	SetPrc(0,0)   
	
	
	While (cQrySRA)->(!Eof()) .And. ((cQrySRA)->(RA_FILIAL+RA_MAT) <= cFim )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Movimenta Regua de Processamento                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      
	    IncRegua() 
	     
		If lEnd
			@Prow()+1,0 PSAY cCancel
			Exit
	    Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consiste Parametrizacao do Intervalo de Impressao            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  !lQuery .And. ;
			((SRA->RA_MAT < cMatDe)   .Or. (SRA->RA_MAT > cMatAte)    .Or. ;
			(SRA->RA_CC  < cCustoDe) .Or. (SRA->RA_CC  > cCustoAte)   .Or. ;
			(SRA->RA_NOME < cNomeDe) .Or. (SRA->RA_NOME > cNomeAte)   .Or. ;
			!(SRA->RA_CATFUNC $ cCat) .Or. !(SRA->RA_SITFOLH $ cSit)) .Or. ;
			!(SRA->RA_TPAFP == If(nTipo=1, "1", "2"))
			SRA->(dbSkip(1))		
			Loop
		EndIf           
	        
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Consiste Filiais e Acessos                                             ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		IF !( (cQrySRA)->RA_FILIAL $ fValidFil() ) .or. !Eval( cAcessaSRA )
	      	(cQrySRA)->( dbSkip() )
	       	Loop
		Endif            

		lJubilac := (cQrySRA)->RA_JUBILAC == "1"
		
		//se filial eh diferente da anterior, inicia-se nova pagina
		If cFilAnt <> (cQrySRA)->RA_FILIAL   
			
			If nTotFunc <> 0	 
			    //totaliza campos

			    nVCol33 := (0.1392 * nCol21Tot)
			    nVCol34 := (0.105  * nCol22Tot)
			    nVCol35 := (0.0392 * nCol23Tot)
			    nVCol36 := (0.005  * nCol24Tot)
			    nVCol37 := nCol25Tot
			    nVCol38 := nVCol33 + nVCol34 + nVCol35 + nVCol36 + nVCol37		   
	  			nVCol42 := nCol26Tot
	  			nVCol43 := (0.02   * nCol26Tot) 
	  			nVCol47 := nCol27Tot
	  			nVCol48 := nCol28Tot
	  			nVCol49 := (0.03   * nCol27Tot)
	 			nVCol50 := (0.005  * nCol27Tot)
	  			nVCol51 := (0.02   * nCol28Tot)
 	  			nVCol52 :=  nVCol49 + nVCol50 + nVCol51 
			    
				//imprime relatorio
				oPrint:Endpage()
				ImprAFP()  
			Endif     
			
			//Zera variaveis para cada filial
			nVCol21  := nVCol22 := nVCol23 := 0
			nVCol24  := nVCol25 := nVCol26 := 0   
			nVCol27  := nVCol28 := nVCol33 := 0
			nVCol34  := nVCol35 := nVCol36 := 0
			nVCol37  := nVCol38 := nVCol42 := 0
			nVCol43  := nVCol47 := nVCol48 := 0
			nVCol49  := nVCol50 := nVCol51 := 0
            nVCol52  := 0
			nCol21Tot := nCol22Tot  := nCol23Tot  := 0 
			nCol24Tot := nCol25Tot  := nCol26Tot := 0
			nCol27Tot := nCol28Tot  :=0
					
			fInfo(@aInfo, (cQrySRA)->RA_FILIAL)     //carrega informacoes da filial
			
			/*
			ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			³ Carrega Variaveis Codigos Da Folha                           ³
			ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
			If !fP_CodFol(@aCodFol,(cQrySRA)->RA_FILIAL)
				Return
			Endif
			
  			cVerCodFol:= aCodFol[731,1]// armazena verba relacionada a AFP 
			cCodFolJub:= aCodFol[737,1]// armazena verba relacionada a AFP para funcionarios jubilados
			cContrAdic:= aCodFol[1112,1] //armazena a verba de Contribuicao Adicional
			cContrVol := aCodFol[1113,1] //armazena a verba de Contribuicao Voluntaria
			
			
			
			//carrega periodo da competencia selecionada
			fRetPerComp( cMes , cAno , , , , @aPerAberto , @aPerFechado , @aPerTodos )  

			cFilAnt:= (cQrySRA)->RA_FILIAL
			
		Endif            
		
		//procura registros do funcionario no SRC
		If !(len(aPerAberto) < 1)  

			//zera variaveis para cada funcionario   
			nIdade := nTotAux := 0
			//Calcula a idade baseada na data de nascimento e no ultimo dia do periodo
			nIdade := Calc_Idade( aPerAberto[len(aPerAberto)][6] , (cQrySRA)->RA_NASC )
			lMaior := nIdade >= 65
		                                        	
			If lQuery
				cAlias := "SRC"                                                         
				cQrySRC := "QSRC"   
				
				//busca periodos para formato Query
				cPeriodos   := "(" 
				For nAux:= 1 to (len(aPerAberto)-1)
					cPeriodos += "'" + aPerAberto[nAux][1] + "',"
				Next nAux
				cPeriodos += "'" + aPerAberto[len(aPerAberto)][1]+"')"
						   		
				//montagem da query
				cQuery := "SELECT "
				cQuery += " RC_FILIAL, RC_MAT, RC_PROCES, RC_ROTEIR, RC_PERIODO,RC_SEMANA, RC_VALOR, RC_PD "			
				cQuery += " FROM " + RetSqlName(cAlias)
				cQuery += " WHERE "
				cQuery += " RC_FILIAL = '" + cFilAnt + "'"
				cQuery += " AND "
				cQuery += " RC_MAT = '" + (cQrySRA)->RA_MAT + "'"
				cQuery += " AND "
				cQuery += " RC_PERIODO IN " + cPeriodos
				cQuery += " AND "
				cQuery += " D_E_L_E_T_ <> '*' 
				cQuery += " ORDER BY RC_FILIAL, RC_MAT, RC_PROCES, RC_ROTEIR, RC_PERIODO,RC_SEMANA "			
								
				cQuery := ChangeQuery(cQuery)      
				aStruct := (cAlias)->(dbStruct())  
										
				If  MsOpenDbf(.T.,"TOPCONN",TcGenQry(, ,cQuery),cQrySRC,.T.,.T.)
					For nAux := 1 To Len(aStruct)
						If ( aStruct[nAux][2] <> "C" )
							TcSetField(cQrySRC,aStruct[nAux][1],aStruct[nAux][2],aStruct[nAux][3],aStruct[nAux][4])
						EndIf
					Next nAux
				Endif  
			Else                
				dbSelectArea(cQrySRC)
				dbSetOrder(6)                     
			Endif 
							
			For nAux:=1 to len(aPerAberto)     
		  	
		  		(cQrySRC)->(dbGoTop())      
						
				While (cQrySRC)->(!Eof()) .And. (cQrySRA)->(RA_FILIAL+RA_MAT)+ aPerAberto[nAux][7] == (cQrySRC)->(RC_FILIAL+RC_MAT+RC_PROCES) 
			
					lVerba := (cQrySRC)->RC_PD == aCodFol[731,1]
	
				    If lVerba
						If lJubilac .AND. "1" $ (cQrySRA)->RA_AFPOPC
							If !lMaior
								nVCol23 := (cQrySRC)->RC_VALOR
								lReg	:= .T.
							Elseif lMaior
								nVCol24 := (cQrySRC)->RC_VALOR
								lReg	:= .T.	  
					        EndIF
					    ElseiF !lJubilac .AND. "2" $ (cQrySRA)->RA_AFPOPC
							If !lMaior
								nVCol21 := (cQrySRC)->RC_VALOR
								lReg	:= .T.
							Elseif lMaior
								nVCol22 := (cQrySRC)->RC_VALOR
								lReg	:= .T.
							EndIf	
						EndIf
					EndIf
					
					If(cQrySRC)->RC_PD == aCodFol[1112,1] .or. (cQrySRC)->RC_PD == aCodFol[1113,1] //armazena a verba de Contribuicao Adicional
						nVCol25 := (cQrySRC)->RC_VALOR
						lReg	:= .T.	            
					Endif
					If(cQrySRC)->RC_PD == aCodFol[0737,1]       // armazena Vivienda
						nVCol26 := (cQrySRC)->RC_VALOR
						lReg	:= .T.	            
					Endif
					If(cQrySRC)->RC_PD == aCodFol[1227,1]  .and. (cQrySRA)->RA_TPSEGUR == "E"     // armazena Fondo Solidario
						nVCol27 := (cQrySRC)->RC_VALOR
						lReg	:= .T.			
					Endif     
					If(cQrySRC)->RC_PD == aCodFol[1227,1]  .and. (cQrySRA)->RA_TPSEGUR <> "E"     // armazena Fondo Solidario MINEROS
						nVCol28 := (cQrySRC)->RC_VALOR
						lReg	:= .T.			
					Endif     
					(cQrySRC)->(dbSkip())
				End
			
			Next nAux  
		
			(cQrySRC)->(dbCloseArea())
		Endif             
	         

		//procura registros do funcionario no SRD	       
		If !(len(aPerFechado) < 1) 
		
			//zera variaveis para cada funcionario   
			nIdade := nTotAux := 0
			//Calcula a idade baseada na data de nascimento e no ultimo dia do periodo
			nIdade := Calc_Idade( aPerFechado[len(aPerFechado)][6] , (cQrySRA)->RA_NASC )
			lMaior := nIdade >= 65
			                                      	
			If lQuery
				cAlias := "SRD"                                                         
				cQrySRD := "QSRD"   
				lAchou := .T.
				//busca periodos para formato Query
				cPeriodos   := "(" 
				For nAux:= 1 to (len(aPerFechado)-1)
					cPeriodos += "'" + aPerFechado[nAux][1] + "',"
				Next nAux
				cPeriodos += "'" + aPerFechado[len(aPerFechado)][1]+"')"
						   		
				//montagem da query
				cQuery := "SELECT "
				cQuery += " RD_FILIAL, RD_MAT, RD_PROCES, RD_ROTEIR, RD_PERIODO,RD_SEMANA, RD_VALOR, RD_PD "			
				cQuery += " FROM " + RetSqlName(cAlias)
				cQuery += " WHERE "
				cQuery += " RD_FILIAL = '" + cFilAnt + "'"
				cQuery += " AND "
				cQuery += " RD_MAT = '" + (cQrySRA)->RA_MAT + "'"
				cQuery += " AND "
				cQuery += " RD_PERIODO IN " + cPeriodos
				cQuery += " AND "
				cQuery += " D_E_L_E_T_ <> '*' 
				cQuery += " ORDER BY RD_FILIAL, RD_MAT, RD_PROCES, RD_ROTEIR, RD_PERIODO,RD_SEMANA "			
								
				cQuery := ChangeQuery(cQuery)      
				aStruct := (cAlias)->(dbStruct())  
				If  MsOpenDbf(.T.,"TOPCONN",TcGenQry(, ,cQuery),cQrySRD,.T.,.T.)
					For nAux := 1 To Len(aStruct)
						If ( aStruct[nAux][2] <> "C" )
							TcSetField(cQrySRD,aStruct[nAux][1],aStruct[nAux][2],aStruct[nAux][3],aStruct[nAux][4])
						EndIf
					Next nAux
				Endif 
			Else                
					dbSelectArea(cQrySRD)
					dbSetOrder(5)                     
			Endif
			                  		
			For nAux:=1 to len(aPerFechado)

				(cQrySRD)->(dbGoTop())
				
				//Se o Roteiro de calculo vier em branco no array pega o roteiro ordinario
				cRotPer:= fGetRotOrdinar()				
			 	If Empty(aPerFechado[nAux][8]) 
			 		aPerFechado[nAux][8]:=cRotPer 
			 	Endif
			 	
				If !lQuery
					dbSeek((cQrySRA)->(RA_FILIAL+RA_MAT)+ aPerFechado[nAux][7]+ aPerFechado[nAux][8]+ aPerFechado[nAux][1]+ aPerFechado[nAux][2]) 
				Else
			   		While (cQrySRD)->(!Eof()) .And. !((cQrySRA)->(RA_FILIAL+RA_MAT)+aPerFechado[nAux][7]+aPerFechado[nAux][8]+aPerFechado[nAux][1]+aPerFechado[nAux][2]== (cQrySRD)->(RD_FILIAL+RD_MAT+RD_PROCES+RD_ROTEIR+RD_PERIODO+RD_SEMANA))
						(cQrySRD)->(dbSkip())
					End
				Endif

			   	While (cQrySRD)->(!Eof()) .And.  (cQrySRA)->(RA_FILIAL+RA_MAT)+aPerFechado[nAux][7]+aPerFechado[nAux][8]+aPerFechado[nAux][1]+aPerFechado[nAux][2]== (cQrySRD)->(RD_FILIAL+RD_MAT+RD_PROCES+RD_ROTEIR+RD_PERIODO+RD_SEMANA)
	
					lVerba := (cQrySRD)->RD_PD == aCodFol[731,1]

				    If lVerba
						If lJubilac .AND. "1" $ (cQrySRA)->RA_AFPOPC
							If !lMaior
								nVCol23 := (cQrySRD)->RD_VALOR
								lReg	:= .T.
							Elseif lMaior
								nVCol24 := (cQrySRD)->RD_VALOR
								lReg	:= .T.	  
					        EndIF
					    ElseiF !lJubilac .AND. "2" $ (cQrySRA)->RA_AFPOPC
							If !lMaior
								nVCol21 := (cQrySRD)->RD_VALOR
								lReg	:= .T.
							Elseif lMaior
								nVCol22 := (cQrySRD)->RD_VALOR
								lReg	:= .T.
							EndIf	
						EndIf
					EndIf

					If(cQrySRD)->RD_PD == aCodFol[1112,1] .or. (cQrySRD)->RD_PD == aCodFol[1113,1] //armazena a verba de Contribuicao Adicional
						nVCol25 := (cQrySRD)->RD_VALOR
						lReg	:= .T.	            
					Endif
				
					If(cQrySRD)->RD_PD == aCodFol[0737,1]       // armazena Vivienda
						nVCol26 := (cQrySRD)->RD_VALOR
						lReg	:= .T.	            
					Endif
					If(cQrySRD)->RD_PD == aCodFol[1227,1]  .and. (cQrySRA)->RA_TPSEGUR == "E"     // armazena Fondo Solidario
						nVCol27 := (cQrySRD)->RD_VALOR
						lReg	:= .T.			
					Endif     
					If(cQrySRD)->RD_PD == aCodFol[1227,1]  .and. (cQrySRA)->RA_TPSEGUR <> "E"     // armazena Fondo Solidario MINEROS
						nVCol28 := (cQrySRD)->RD_VALOR
						lReg	:= .T.			
					Endif     
					(cQrySRD)->(dbSkip())         
				End
				   
			Next nAux  
			(cQrySRD)->(dbCloseArea())			
		Endif	
	    
		//totaliza variaveis     
		nTotFunc+= 1
		
		If nVCol21 <> 0 .OR. nVCol22 <> 0 .OR. nVCol23 <> 0 .OR. nVCol24 <> 0
            nCol21Tot += nVCol21  
            nCol22Tot += nVCol22 
            nCol23Tot += nVCol23  
            nCol24Tot += nVCol24 
            nCol25Tot += nVCol25  
			nCol26Tot += nVCol26  
			nCol27Tot += nVCol27  
			nCol28Tot += nVCol28 
			nVCol21  := nVCol22 := nVCol23 := 0
			nVCol24  := nVCol25 := nVCol26 := 0   
			nVCol27  := nVCol28 :=  0
		Endif
		
		(cQrySRA)->(dbSkip()) 
	EndDo
	
	If !(len(aPerAberto) < 1) 
		//montagem da query  para totalizar os funcionarios
		cQuery := "SELECT SUM (RC_VALOR) AS NTOT "	
		cQuery += " FROM " + RetSqlName("SRA") + " SRA, " + RetSqlName("SRC") + " SRC "
		cQuery += " WHERE "
		cQuery += " SRC.RC_FILIAL = SRA.RA_FILIAL "
		cQuery += " AND "
		cQuery += " SRC.RC_MAT = SRA.RA_MAT "
		cQuery += " AND "
		cQuery += " RC_FILIAL = '" + cFilAnt + "'"
		cQuery += " AND "
		cQuery += " RC_PD = '" + cCodFolJub + "'"
		cQuery += " AND "
		cQuery += " RC_PERIODO IN " + cPeriodos
		cQuery += " AND "
		cQuery += " RA_TPAFP = '" + If(nTipo = 1, "1", "2") + "'"
		cQuery += " AND "  
		cQuery += " SRC.D_E_L_E_T_ <> '*'"
		cQuery += " AND "  
		cQuery += " SRA.D_E_L_E_T_ <> '*'"

	ElseIf !(len(aPerFechado) < 1)

		cQuery := "SELECT SUM (RD_VALOR) AS NTOT "	
		cQuery += " FROM " + RetSqlName("SRA") + " SRA, " + RetSqlName("SRD") + " SRD "
		cQuery += " WHERE "
		cQuery += " SRD.RD_FILIAL = SRA.RA_FILIAL "
		cQuery += " AND "
		cQuery += " SRD.RD_MAT = SRA.RA_MAT "
		cQuery += " AND "
		cQuery += " RD_FILIAL = '" + cFilAnt + "'"
		cQuery += " AND "
		cQuery += " RD_PD = '" + cCodFolJub + "'"
		cQuery += " AND "
		cQuery += " RD_PERIODO IN " + cPeriodos
		cQuery += " AND "
		cQuery += " RA_TPAFP = '" + If(nTipo = 1, "1", "2") + "'"
		cQuery += " AND "  
		cQuery += " SRD.D_E_L_E_T_ <> '*'"
		cQuery += " AND "  
		cQuery += " SRA.D_E_L_E_T_ <> '*'"
	Endif		

	If !(len(aPerAberto) < 1) .Or. !(len(aPerFechado) < 1)

	   	cQuery	:= ChangeQuery( cQuery )
		IF ( MsOpenDbf(.T.,"TOPCONN",TcGenQry(,,cQuery),"__QRYSUM",.T.,.T.) )
			NTOT := __QRYSUM->NTOT
					__QRYSUM->( dbCloseArea() )
		Endif 
	                   
		//totaliza campos

		nVCol33 := (0.1392 * nCol21Tot)
		nVCol34 := (0.105  * nCol22Tot)
		nVCol35 := (0.0392 * nCol23Tot)
		nVCol36 := (0.005  * nCol24Tot)
		nVCol37 := nCol25Tot
		nVCol38 := nVCol33 + nVCol34 + nVCol35 + nVCol36 + nVCol37
		nVCol42 := nCol26Tot
		nVCol43 := (0.02   * nCol26Tot) 
		nVCol47 := nCol27Tot
		nVCol48 := nCol28Tot
		nVCol49 := (0.03   * nCol27Tot)
		nVCol50 := (0.005  * nCol27Tot)
		nVCol51 := (0.02   * nCol28Tot)
 		nVCol52 :=  nVCol49 + nVCol50 + nVCol51 

		//imprime relatorio 
		If nTotFunc <> 0
			oPrint:Endpage()
			ImprAFP()
		Endif
	Endif 
	
	If !lQuery		
		dbSelectArea(cQrySRA)
		dbSetOrder(nSavOrdem)
		dbGoTo(nSavRec)      
	Endif                              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o alias padrao                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lQuery
	If Select(cQrySRA) > 0
	 (cQrySRA)->(dbCloseArea())
	Endif
	If Select(cQrySRD) > 0
	 (cQrySRD)->(dbCloseArea())
	Endif
EndIf		

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImprAFP   ºAutor  ³Erika Kanamori      º Data ³  03/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImprAFP()  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³FORMULARIO DE PAGO DE CONTRIBUCIONES                                        |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
oPrint:StartPage() 			//Inicia uma nova pagina    

oPrint:say ( 0050, 0030, aInfo[3], oFont09)
oPrint:say ( 0100, 0030, aInfo[5], oFont09)

oPrint:say ( 0150, 0680, STR0006, oFont14n)// "FORMULARIO DE PAGO DE CONTRIBUCIONES"
oPrint:say ( 0200, 0620, STR0007, oFont12)//"Seguro Social Obligatorio y Aportes para Vivienda"
                  

oPrint:say ( 0250, 0800, STR0008, oFont12)//"Período de Cotización: "   
oPrint:say ( 0250, 1370, cAno + "/" + cMes, oFont12)       
                                                                    
oPrint:say ( 0300, 0900, If(nTipo=1, STR0004, STR0005), oFont12)// "AFP Previsión" ou "AFP Futuro de Bolívia"

oPrint:box ( 0400, 0020, 1100, 2440 ) //box
oPrint:say ( 0400, 0900, "APORTES AL SISTEMA INTEGRAL DE PENSIONES", oFont10n)

oPrint:line ( 0450, 0020, 0450, 2440 )  
oPrint:line ( 0500, 0020, 0500, 2440 )
oPrint:line ( 0550, 0020, 0550, 2440 )
oPrint:line ( 0600, 0020, 0600, 2440 )
oPrint:line ( 0650, 0020, 0650, 2440 )
oPrint:line ( 0700, 0020, 0700, 2440 )
oPrint:line ( 0750, 0020, 0750, 2440 )
oPrint:line ( 0800, 0020, 0800, 2440 )
oPrint:line ( 0850, 0020, 0850, 2440 )
oPrint:line ( 0900, 0020, 0900, 2440 )
oPrint:line ( 0950, 0020, 0950, 2440 )
oPrint:line ( 1000, 0020, 1000, 2440 ) 
oPrint:line ( 1050, 0020, 1050, 2440 )

oPrint:line ( 0450, 2135, 1100, 2135 )     //VERTICAL   
  
	                 
   // Os titulos foram definidos diretamente no fonte pois trata-se de formulario legal e nao pode ser alterado.
	oPrint:say ( 0455, 0030, "(29)", oFont07)
  	oPrint:say ( 0455, 2150, Transform(nCol21Tot, "999,999,999.99"), oFont08)
	oPrint:say ( 0463, 0085, "SUMATORIA DEPENDIENTE O ASEGURADO COM PENSION DEL SIP MENOR DE 65 AÑOS QUE DECIDE SEGUIR APORTANDO AL SIP O DEPENDIENTE COM PENSION DE INVALIDEZ SUMA(21)", oFont06)
	
	oPrint:say ( 0505, 0030, "(30)SUMATORIA DEPENDIENTE MAYOR DE 65 AÑOS O ASEGURADO COM PENSION DEL SIP MAYOR DE 65 AÑOS QUE DECIDE SEGUIR APORTANDO AL SIP SUMA(22)", oFont07)
	oPrint:say ( 0505, 2150, Transform(nCol22Tot, "999,999,999.99"), oFont08) 
	
	oPrint:say ( 0555, 0030, "(31)SUMATORIA ASEGURADO COM PENSION DEL SIP MENOR DE 65 AÑOS QUE DECIDE NO SEGUIR APORTANDO AL SIP SUMA(23)", oFont07)
	oPrint:say ( 0555, 2150, Transform(nCol23Tot, "999,999,999.99"), oFont08)
	
	oPrint:say ( 0605, 0030, "(32)SUMATORIA ASEGURADO COM PENSION DEL SIP MAYOR DE 65 AÑOS QUE DECIDE NO SEGUIR APORTANDO AL SIP SUMA(24))", oFont07)
	oPrint:say ( 0605, 2150, Transform(nCol24Tot, "999,999,999.99"), oFont08)
	
	oPrint:say ( 0655, 0030, "(33)", oFont07)
	oPrint:say ( 0655, 2150, Transform(nVCol33, "999,999,999.99"), oFont08)   
	oPrint:say ( 0663, 0085, "CONTRIBUCÍON DEPENDIENTE O ASEGURADO COM PENCION DEL SIP MENOR DE 65 AÑOS QUE DECIDE SEGUIR APORTANDO AL SIP O DEPENDIENTE DE INVALIDEZ (FILA 29 X 13,92%)", oFont06)
	
	oPrint:say ( 0705, 0030, "(34)", oFont07)
	oPrint:say ( 0705, 2150, Transform(nVCol34, "999,999,999.99"), oFont08)
	oPrint:say ( 0713, 0085, "CONTRIBUCÍON DEPENDIENTE MAYOR DE 65 AÑOS O ASEGURADO COM PENSION DEL SIP MAYOR DE 65 AÑOS QUE DECIDE SEGUIR APORTANDO AL SIP(FILA 30 x 10.50%)", oFont06)
	
	oPrint:say ( 0755, 0030, "(35)CONTRIBUCÍON ASEGURADO COM PENSION DEL SIP MENOR DE 65 AÑOS QUE DECIDE NO SEGUIR APORTANDO AL SIP (FILA 31 x 3.92%)", oFont07)
	oPrint:say ( 0755, 2150, Transform(nVCol35, "999,999,999.99"), oFont08)
	
	oPrint:say ( 0805, 0030, "(36)CONTRIBUCÍON ASEGURADO COM PENSION DEL SIP MAYOR DE 65 AÑOS QUE DECIDE NO SEGUIR APORTANDO AL SIP (FILA 32 x 0.5%)", oFont07)
	oPrint:say ( 0805, 2150, Transform(nVCol36, "999,999,999.99"), oFont08)
	
	oPrint:say ( 0855, 0030, "(37)SUMATORIA COTIZACIONES ADICIONALES SUMA(25)", oFont07)
	oPrint:say ( 0855, 2150, Transform(nCol25Tot, "999,999,999.99"), oFont08)
	
	oPrint:say ( 0905, 0030, "(38)SUB-TOTAL PRIMAS Y CONTRIBUCIONES (33 + 34 + 35 + 36 + 37)", oFont07)
	oPrint:say ( 0905, 2150, Transform(nVCol38, "999,999,999.99"), oFont08)
	
	oPrint:say ( 0955, 0030, "(39)INTERES POR MORA", oFont07)
	oPrint:say ( 0955, 2150, Transform(nInteres, "999,999,999.99"), oFont08)
	
	oPrint:say ( 1005, 0030, "(40)INTERES INCREMENTAL", oFont07)
	oPrint:say ( 1005, 2150, Transform(nIncrement, "999,999,999.99"), oFont08)
	
	oPrint:say ( 1055, 0030, "(41)TOTAL A PAGAR SIP (38 + 39 + 40)", oFont07)
	oPrint:say ( 1055, 2150, Transform(nVCol38+nInteres+nIncrement, "999,999,999.99"), oFont08)
	
	 
	//MONTAGEM FO FORMULARIO APORTE PATRONAL PARA VIVIENDA
	
	oPrint:box ( 1200, 0020, 1500, 2440) //box 
	oPrint:say ( 1200, 0900, "APORTE PATRONAL PARA VIVIENDA", oFont10n)
	
	
	oPrint:line ( 1250, 0020, 1250, 2440 )
	oPrint:line ( 1300, 0020, 1300, 2440 ) 
	oPrint:line ( 1350, 0020, 1350, 2440 ) 
	oPrint:line ( 1400, 0020, 1400, 2440 ) 
	oPrint:line ( 1450, 0020, 1450, 2440 )  

	oPrint:line ( 1250, 2135, 1500, 2135 )     //VERTICAL
	
	
	oPrint:say ( 1255, 0030, "(42) SUMATORIA DEL TOTAL GANADO SUMA(26)", oFont07)
	oPrint:say ( 1255, 2150, Transform(nVCol42, "999,999,999.99"), oFont08)
	
	oPrint:say ( 1305, 0030, "(43)CONTRIBUCIONES DE VIVIENDA ( FILA 42 x 2%)", oFont07)
	oPrint:say ( 1305, 2150, Transform(nVCol43, "999,999,999.99"), oFont08)
	
	oPrint:say ( 1355, 0030, "(44)INTERES POR MORA", oFont07)
	oPrint:say ( 1355, 2150, Transform(nIntViv, "999,999,999.99"), oFont08)
	
	oPrint:say ( 1405, 0030, "(45)INTERES INCREMENTAL", oFont07)
	oPrint:say ( 1405, 2150, Transform(nIncViv, "999,999,999.99"), oFont08)
	
	oPrint:say ( 1455, 0030, "(50)TOTAL A PAGAR  ( 43 + 44 + 45 )" , oFont07)        
	oPrint:say ( 1455, 2150, Transform(nVcol43+nIntViv+nIncViv, "999,999,999.99"), oFont08)   


	//MONTAGEM FORMULARIO APORTE SOLIDARIO PATRONAL Y DEL ASEGURADO
	
	oPrint:box ( 1700, 0020, 2200, 2440) //box 
	oPrint:say ( 1700, 0900, "APORTE SOLIDARIO PATRONAL Y DEL ASEGURADO", oFont10n)
	
	
	oPrint:line ( 1750, 0020, 1750, 2440 )  // 2750
	oPrint:line ( 1800, 0020, 1800, 2440 ) 
	oPrint:line ( 1850, 0020, 1850, 2440 ) 
	oPrint:line ( 1900, 0020, 1900, 2440 ) 
	oPrint:line ( 1950, 0020, 1950, 2440 )  
	oPrint:line ( 2000, 0020, 2000, 2440 ) 
	oPrint:line ( 2050, 0020, 2050, 2440 )  
	oPrint:line ( 2100, 0020, 2100, 2440 ) 
	oPrint:line ( 2150, 0020, 2150, 2440 )  
	
	oPrint:line ( 1750, 2135, 2200, 2135 )     //VERTICAL
	
	
	oPrint:say ( 1755, 0030, "(47) SUMATORIA DEL TOTAL GANADO SUMA(27)", oFont07)
	oPrint:say ( 1755, 2150, Transform(nVCol47, "999,999,999.99"), oFont08)
	
	oPrint:say ( 1805, 0030, "(48) SUMATORIA DEL TOTAL GANADO APORTE SOLIDARIO MINERO SUMA(28)", oFont07)
	oPrint:say ( 1805, 2150, Transform(nVCol48, "999,999,999.99"), oFont08)

	oPrint:say ( 1855, 0030, "(49) APORTE PATRONAL SOLIDARIO (FILA 47 * 3%)", oFont07)
	oPrint:say ( 1855, 2150, Transform(nVCol49, "999,999,999.99"), oFont08)
	
	oPrint:say ( 1905, 0030, "(50) APORTE SOLIDARIO DEL ASEGURADO (FILA 47 * 0.5%)", oFont07)
	oPrint:say ( 1905, 2150, Transform(nVCol50, "999,999,999.99"), oFont08)
	
	oPrint:say ( 1955, 0030, "(51) APORTE SOLIDARIO MINERO (FILA 48 * 2%)", oFont07)
	oPrint:say ( 1955, 2150, Transform(nVCol51, "999,999,999.99"), oFont08)
	
	oPrint:say ( 2005, 0030, "(52) SUB-TOTAL PRIMAS Y CONTRIBUCIONES (49 + 50 +51)", oFont07)
	oPrint:say ( 2005, 2150, Transform(nVCol52, "999,999,999.99"), oFont08)
	
	oPrint:say ( 2055, 0030, "(53)INTERES POR MORA", oFont07)
	oPrint:say ( 2055, 2150, Transform(nIntSol, "999,999,999.99"), oFont08)
	
	oPrint:say ( 2105, 0030, "(54)INTERES INCREMENTAL", oFont07)
	oPrint:say ( 2105, 2150, Transform(nIncSol, "999,999,999.99"), oFont08)
	
	oPrint:say ( 2155, 0030, "(55)TOTAL A PAGAR  ( 52 + 53 + 54 )" , oFont07)        
	oPrint:say ( 2155, 2150, Transform(nVcol52+nIntViv+nIncViv, "999,999,999.99"), oFont08)   


Return        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ AjustaSX1º Autor ³Erika Kanamori      º Data ³  03/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Criacao de Perguntas no SX1                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPERAFP                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Static Function AjustaSx1T()

Local aArea		:= GetArea()
Local cPerg 	:= "GPRAFP"
Local aRegs 	:= {}
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local aHelp
Local nTamSX1	:= Len(SX1->X1_GRUPO)

aHelpPor := {{'Informe o tipo de relatório desejado'},; 
			{'Informe o mês e o ano desejado'},;
			{'El interés por mora aplicado a las',;
			 'a las contribuciones al SSO no pagadas' },;  
			{'Es el valor o monto a ser pagado por el empregador',;     	          
			'equivalente al 20% del monto de Interes por Mora '}}			  		 

aHelpSpa := {{'Informe el tipo de formulario desejado'},;
			{'Informe el mes y año desejado'},;
			{'El interés por mora aplicado a las',;
			 'a las contribuciones al SSO no pagadas' },;  
			{'Es el valor o monto a ser pagado por el empregador',;     	          
			'equivalente al 20% del monto de Interes por Mora '}}

aHelpEng := {{'Inform the form type you wish to print'},;
			{'Inform the month and year you wish'},;
			{'El interés por mora aplicado a las',;
			 'a las contribuciones al SSO no pagadas' },;  
			{'Es el valor o monto a ser pagado por el empregador',;     	          
			'equivalente al 20% del monto de Interes por Mora '}}
			
aHelp := {".GPRAFP01.",".GPRAFP04.",".GPRAFP13.",".GPRAFP14.",".GPRAFP15.",".GPRAFP16."} 


/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³             Grupo   Ordem    Perg.Port.                            Perg.Esp.                               Perg.Ingles                      Variavel    Tipo     Tamanho  Decimal Presel   GSC    Valid         Var01        Def01             DefSPA1    DefEng1           Cnt01    Var02    Def02           DefSpa2           DefEng2	        Cnt02     Var03    Def03        DefSpa3   DefEng3    Cnt03    Var04    Def04    DefSpa4    DefEng4     Cnt04 	    Var05     Def05     DefSpa5     DefEng5     Cnt05  	  XF3      GrgSxg     cPyme    aHelpPor    aHelpEng	   aHelpSpa      cHelp      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
Aadd( aRegs,{ cPerg ,  '01'  , "Formulário Tipo?"                 , "¿Tipo de Formulario?"                , "Form Type?"                     ,  "mv_ch1" ,  "N" ,    1    ,   0   ,   0   , "C" , ""          , "MV_PAR01" , "Previsión"   , "Previsión" ,"Previsión"      ,  ""   ,  " "  ,"Futuro Bolívia","Futuro Bolívia","Futuro Bolívia",   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , ""   ,     " "   ,   "S"   ,aHelpPor[1],aHelpEng[1] ,aHelpSpa[1],aHelp[1]   } ) 
Aadd( aRegs,{ cPerg ,  '02'  , "Filial De?"                       , "¿De Sucursal?"                       , "From Brench?"                   ,  "mv_ch2" ,  "C" ,    2    ,   0   ,   0   , "G" , ""          , "MV_PAR02" ,  ""           ,    ""       ,    ""           ,  ""   ,  " "  ,   ""           ,   ""           ,  ""   	         ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "XM0",     "033"   ,   "S"   ,  ""       ,   ""       , ""         ,".RHFILDE."} )
Aadd( aRegs,{ cPerg ,  '03'  , "Filial Até?"                      , "¿Ate Sucursal?"                      , "To Brench?"                     ,  "mv_ch3" ,  "C" ,    2    ,   0   ,   0   , "G" , "naovazio"  , "MV_PAR03" ,  ""           ,    ""       ,    ""           ,  ""   ,  " "  ,   ""           ,   ""           ,  ""   	         ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "XM0",     "033"   ,   "S"   ,  ""       ,   ""       , ""         ,".RHFILAT."} )
Aadd( aRegs,{ cPerg ,  '04'  , "Mes/Ano?"                         , "¿Mes/Ano"                            , "Month/Year?"                    ,  "mv_ch4" ,  "C" ,    6    ,   0   ,   0   , "G" , "FCHKCOMP()", "MV_PAR04" ,  ""           ,    ""       ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""           ,  ""        	 ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,aHelpPor[2],aHelpEng[2] ,aHelpSpa[2],aHelp[2]   } )
Aadd( aRegs,{ cPerg ,  '05'  , "Matrícula De?"                    , "¿De Matricula?"                      , "From Registration?"             ,  "mv_ch5" ,  "C" ,    6    ,   0   ,   0   , "G" , ""          , "MV_PAR05" ,  ""           ,    ""       ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""           ,  ""   	         ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "SRA",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHMATD." } )
Aadd( aRegs,{ cPerg ,  '06'  , "Matrícula Até?"                   , "¿Ate Matricula?"                     , "To Registration?"               ,  "mv_ch6" ,  "C" ,    6    ,   0   ,   0   , "G" , "naovazio"  , "MV_PAR06" ,  ""           ,    ""       ,    ""  		 ,  ""   ,  " "  ,   ""           ,   ""           ,  ""      	     ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "SRA",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHMATA." } )
Aadd( aRegs,{ cPerg ,  '07'  , "Centro de Custo De?"              , "¿De Centro de Costo?"                , "From Cost Center?"              ,  "mv_ch7" ,  "C" ,    9    ,   0   ,   0   , "G" , ""          , "MV_PAR07" ,  ""           ,    ""       ,    "" 			 ,  ""   ,  " "  ,   ""           ,   ""           ,  ""      	     ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "CTT",     "004" ,   "S"   ,  ""       ,   ""       , ""         ,".RHCCDE." } )
Aadd( aRegs,{ cPerg ,  '08'  , "Centro de Custo Até?"             , "¿Ate Centro de Costo?"               , "To Cost Center?"                ,  "mv_ch8" ,  "C" ,    9    ,   0   ,   0   , "G" , "naovazio"  , "MV_PAR08" ,  ""           ,    ""       ,    ""  		 ,  ""   ,  " "  ,   ""           ,   ""           ,  ""    	     ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "CTT",     "004" ,   "S"   ,  ""       ,   ""       , ""         ,".RHCCAT." } )
Aadd( aRegs,{ cPerg ,  '09'  , "Nome De?"                         , "¿De Nombre?"                         , "From Name?"                     ,  "mv_ch9" ,  "C" ,    30   ,   0   ,   0   , "G" , ""          , "MV_PAR09" ,  ""    		 ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""   		    ,  ""  		 	 ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "   ",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHNOMED."} )
Aadd( aRegs,{ cPerg ,  '10'  , "Nome Até?"                        , "¿Ate Nombre?"                        , "To Name?"                       ,  "mv_chA" ,  "C" ,    30   ,   0   ,   0   , "G" , "naovazio"  , "MV_PAR10" ,  ""    		 ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""   		    ,  ""   		 ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "   ",     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHNOMEA."} )
Aadd( aRegs,{ cPerg ,  '11'  , "Situações a Imp.?"                , "¿Situaciones p/ Imp.?"               , "Status to Print?"               ,  "mv_chB" ,  "C" ,    5    ,   0   ,   0   , "G" , "fSituacao" , "MV_PAR11" ,  ""    	     ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""   	  	    ,  ""   		 ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHSITUA."} )
Aadd( aRegs,{ cPerg ,  '12'  , "Categorias a Imp.?"               , "¿Categorias p/ Imp.?"                , "Categories to Print?"           ,  "mv_chC" ,  "C" ,    15   ,   0   ,   0   , "G" , "fCategoria", "MV_PAR12" ,  ""    	     ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""  		  	,  ""   		 ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,  ""       ,   ""       , ""         ,".RHCATEG."} )
Aadd( aRegs,{ cPerg ,  '13'  , "(39) Interés por Mora"            , "(39) Interés por Mora"               , "(39) Interés por Mora"          ,  "mv_chD" ,  "N" ,    12   ,   2   ,   0   , "G" , ""          , "MV_PAR13" ,  ""    		 ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""   		    ,  ""  		 	 ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "   ",     " "   ,   "S"   ,aHelpPor[3],aHelpEng[3] ,aHelpSpa[3],aHelp[3]} )
Aadd( aRegs,{ cPerg ,  '14'  , "(40) Interés Incremental"         , "(40) Interés Incremental"            , "(40) Interés Incremental"       ,  "mv_chE" ,  "N" ,    12   ,   2   ,   0   , "G" , "" 			, "MV_PAR14" ,  ""    		 ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""   		    ,  ""   		 ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   , "   ",     " "   ,   "S"   ,aHelpPor[4],aHelpEng[4] ,aHelpSpa[4],aHelp[4]} )
Aadd( aRegs,{ cPerg ,  '15'  , "(44) Interés por Mora"            , "(44) Interés por Mora"               , "(44) Interés por Mora"          ,  "mv_chF" ,  "N" ,    12    ,  2   ,   0   , "G" , "" 			, "MV_PAR15" ,  ""    	     ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""   	  	    ,  ""   		 ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,aHelpPor[3],aHelpEng[3] ,aHelpSpa[3],aHelp[3]} )
Aadd( aRegs,{ cPerg ,  '16'  , "(45) Interés Incremental"         , "(45) Interés Incremental"            , "(45) Interés Incremental"       ,  "mv_chG" ,  "N" ,    12   ,   2   ,   0   , "G" , ""			, "MV_PAR16" ,  ""    	     ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""  		  	,  ""   		 ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,aHelpPor[4],aHelpEng[4] ,aHelpSpa[4],aHelp[4]} ) 
Aadd( aRegs,{ cPerg ,  '17'  , "(53) Interés por Mora"            , "(53) Interés por Mora"               , "(53) Interés por Mora"          ,  "mv_chH" ,  "N" ,    12    ,  2   ,   0   , "G" , "" 			, "MV_PAR17" ,  ""    	     ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""   	  	    ,  ""   		 ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,aHelpPor[3],aHelpEng[3] ,aHelpSpa[3],aHelp[3]} )
Aadd( aRegs,{ cPerg ,  '18'  , "(54) Interés Incremental"         , "(54) Interés Incremental"            , "(54) Interés Incremental"       ,  "mv_chI" ,  "N" ,    12   ,   2   ,   0   , "G" , ""			, "MV_PAR18" ,  ""    	     ,    ""   		 ,    ""   		 ,  ""   ,  " "  ,   ""           ,   ""  		  	,  ""   		 ,   " "   ,  " "  ,  " "         ,  " "   ,   " "   ,   " "   ,  " "   ,  " "  ,    " "   ,    " "   ,    " "    ,   " "   ,   " "   ,    " "    ,    " "    ,   " "   ,  ""  ,     " "   ,   "S"   ,aHelpPor[4],aHelpEng[4] ,aHelpSpa[4],aHelp[4]} ) 

ValidPerg(aRegs,cPerg,.F.)			//-- Inclui Pergunta    

// Atualiza Grupo de Campos e tamanho para perguntas de/ate FILIAL
If SXG->(MsSeek("033"))
	dbSelectArea("SX1")
	If MsSeek(PADR(cPerg,nTamSX1)+"02") .And. ( X1_GRPSXG <> "033" .Or. X1_TAMANHO <> SXG->XG_SIZE )
		Reclock("SX1",.F.)
		SX1->X1_TAMANHO	:= SXG->XG_SIZE
		SX1->X1_GRPSXG	:= "033"
		MsUnlock()
	Endif
	If MsSeek(PADR(cPerg,nTamSX1)+"03") .And. ( X1_GRPSXG <> "033" .Or. X1_TAMANHO <> SXG->XG_SIZE )
		Reclock("SX1",.F.)
		SX1->X1_TAMANHO	:= SXG->XG_SIZE
		SX1->X1_GRPSXG	:= "033"
		MsUnlock()
	Endif
Endif

RestArea(aArea)

Return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaHLPºAutor  ³ Ricardo Berti      º Data ³  25/04/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclui / atualiza Helps SX1						          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPERCNS                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaHLP()

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local cPerg 	:= "GPRAFP"
Local lUpdate	:= .T.

//-------- Help .GPRAFP01.
aHelpPor := {'Informe o tipo de relatório desejado.'}
aHelpSpa := {'Informe el tipo de formulario desejado.'}
aHelpEng := {'Inform the form type you wish to print.'}

PutSX1Help("P."+cPerg+"01.",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

//-------- Help .GPRAFP04.
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}

AADD(aHelpPor,'Informe o mês e ano para a geração do ')
AADD(aHelpPor,'relatório, no formato MMAAAA.')

AADD(aHelpSpa,'Informe el mes y el año para generar ')
AADD(aHelpSpa,'el informe, en el formato MMAAAA.')

AADD(aHelpEng,'Enter "S" so that the system can assess ')
AADD(aHelpEng,'generating the report, using the format ')
AADD(aHelpEng,'MMYYYY.')

PutSX1Help("P."+cPerg+"04.",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

//-------- Help XINVMESANO
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Período inválido.')
AADD(aHelpSpa,'Perido invalido.')
AADD(aHelpEng,'Invalid Period.')

PutSX1Help("P"+"XINVMESANO",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
AADD(aHelpPor,'Favor preencher mês e ano no formato: ')
AADD(aHelpPor,'MMAAAA. Ex. 012012.')
AADD(aHelpSpa,'Por favor, llene mes y ano en el ')
AADD(aHelpSpa,'formato: MMAAAA. Ej. 012012.')
AADD(aHelpEng,'Please, enter month and year in the following')
AADD(aHelpEng,'following format: MMYYYY. Ex.:012012.')

PutSX1Help("S"+"XINVMESANO",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

Return Nil
