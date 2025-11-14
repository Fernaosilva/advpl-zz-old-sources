#INCLUDE  "Protheus.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "MSOLE.CH"
#INCLUDE "SM_WORD.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Sm_Word() ºAutor  ³Paulo Carnelossi    º Data ³  28/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprimir documentos com Merge dos dados de Cadastro         º±±
±±º          ³Cadastro Disponiveis - Pessoas/Produtos                     º±±
±±º          ³Baseado no Programa GPEWORD.PRW                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Sm_Word()

Local		oDlg 
Local 	cAlias
Local   	cWordArq
Local   	cArqSaida
Local   	nCad
Local   	nCopias
Local		cPerg	 := "WRDARQ"
Local   	lSelPar  := .F.
Local    lSelCad  := .F.
Local   	aTexto
Local   	aPerg   := {}

Aadd(aPerg,{cPerg,"01","Entidade         ?","¿Entidad         ?","Entity           ?","mv_ch1","N",01,0,2, "C"," ","mv_par01","Pessoas","Personas","Persons"," "," ","Produtos","Productos","Products"," "," ","","",""," "," ","","",""," "," "," "," "," "," "," "," "," "," "," "," "})
aAdd(aPerg,{cPerg,"02","Arquivo do Word  ?","¿Archivo de Word ?","Word File        ?","mv_ch2","C",30,0,0, "G","fOpen_Word()","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"03","Arquivo de Saida ?","¿Arch. de Salida ?","Output File      ?","mv_ch3","C",30,0,0, "G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"04","TextoLivre1      ?","¿TextoLibre1     ?","FreeText1        ?","mv_ch4","C",30,0,0, "G","","mv_par04","","","","<TextoLivre01>","<TextoLibre01>","<FreeText01>","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"05","TextoLivre2      ?","¿TextoLibre2     ?","FreeText2        ?","mv_ch5","C",30,0,0, "G","","mv_par05","","","","<TextoLivre02>","<TextoLibre02>","<FreeText02>","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"06","TextoLivre3      ?","¿TextoLibre3     ?","FreeText3        ?","mv_ch6","C",30,0,0, "G","","mv_par06","","","","<TextoLivre03>","<TextoLibre03>","<FreeText03>","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"07","TextoLivre4      ?","¿TextoLibre4     ?","FreeText4        ?","mv_ch7","C",30,0,0, "G","","mv_par07","","","","<TextoLivre04>","<TextoLibre04>","<FreeText04>","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPerg,{cPerg,"08","Nro.deCopias     ?","¿Num. de Copias  ?","No. of Copies    ?","mv_ch8","N",03,0,0, "G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
CreateSX1(aPerg)
Pergunte(cPerg,.F.)
nCad     := mv_par01
cWordArq := mv_par02

DEFINE MSDIALOG oDlg FROM 096,042 TO 323,520 TITLE OemToAnsi(STR0001) PIXEL //"Integracao com MS-Word"
DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	
@ 1,1 SAY STR0002 of oDlg  //"Impressao de Documentos Word. Serao impressos de acordo com a Selecao dos Parametros"
SmSelArq(nCad,cWordArq)
@ 090,010 BUTTON STR0014		SIZE 55 ,15   		FONT oDlg:oFont  OF oDlg PIXEL ACTION (Pergunte(cPerg,.T.),nCad:=mv_par01,lSelCad := IF(mv_par01 == 1 .or. mv_par01 == 2, .T., .F.),lSelPar := File(mv_par02),SmCargaVar(@cAlias,@aTexto,@cWordArq,@cArqSaida,@nCopias,@nCad),SmSelArq(nCad,cWordArq))	//'Parametros'
@ 090,065 BUTTON STR0004 		SIZE 55 ,15   		FONT oDlg:oFont  OF oDlg PIXEL ACTION fVarW_Imp(cAlias,aTexto) When lSelCad   		//"Impr. Variaveis"
@ 090,120 BUTTON STR0005 		SIZE 55 ,15   		FONT oDlg:oFont  OF oDlg PIXEL ACTION fWord_Imp(cWordArq,cAlias,cArqSaida,nCopias,aTexto) When lSelPar//"Impr. Documento"
@ 090,175 BUTTON STR0015		SIZE 55 ,15   		FONT oDlg:oFont  OF oDlg PIXEL ACTION (ODlg:End())     		//'Cancela
ACTIVATE MSDIALOG oDlg CENTERED

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³fWord_Imp ³ Autor ³Marinaldo de Jesus     ³ Data ³05/07/2000³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Impressao do Documento Word                                 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fWord_Imp(cArqWord,cAlias,cArqSaida,nCopias,aTexto)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Definindo Variaveis Locais                                             ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local cFiltro
Local cArqAux
Local nX			:= 0
Local nSvOrdem		:= 0
Local nSvRecno		:= 0

Local lImpress      := If(Empty(cArqSaida), .T. , .F. )

Local oWord			:= NIL
Local aCampos		:= {}

Local   aPerg   := {}
Local	cPerg	 := "WRD"+cAlias 

If nCopias <= 0
   nCopias := 1
EndIf

If cAlias == "SA1" 
	Aadd(aPerg, {cPerg,"01","Identificador?","¿Identificador?","Identifier   ?","mv_ch1","N",1,0,1,"C","","mv_par01","1-Cliente","1-Cliente","1-Customer","","","2-Fornecedor","2-Proveedor","2-Supplier","","","3-Vendedor","3-Vendedor","3-Sl.Repres.","","","4-Todos","4-Todos","4-All","","","","","","",""} )
	aAdd(aPerg, {cPerg,"02","De Pessoa    ?","¿De Persona   ?","From Person ?","mv_ch2","C",6,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA1"} )
	aAdd(aPerg, {cPerg,"03","Ate Pessoa   ?","¿A  Persona   ?","To Person   ?","mv_ch3","C",6,0,0,"G","","mv_par03","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA1"} )
	aAdd(aPerg, {cPerg,"04","De Nome      ?","¿De Nombre    ?","From Name    ?","mv_ch4","C",40,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""} )
	aAdd(aPerg, {cPerg,"05","Ate Nome     ?","¿A  Nombre    ?","To Name      ?","mv_ch5","C",40,0,0,"G","","mv_par05","","","",Repl("Z",40),"","","","","","","","","","","","","","","","","","","","",""} )
	aAdd(aPerg, {cPerg,"06","De Estado    ?","¿De Estado    ?","From State   ?","mv_ch6","C",2,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""} )
	aAdd(aPerg, {cPerg,"07","Ate Estado   ?","¿A  Estado    ?","To State     ?","mv_ch7","C",2,0,0,"G","","mv_par07","","","","ZZ","","","","","","","","","","","","","","","","","","","","",""} )
	aAdd(aPerg, {cPerg,"08","De Municipio ?","¿De Municipio ?","From City    ?","mv_ch8","C",15,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""} )
	aAdd(aPerg, {cPerg,"09","Ate Municipio?","¿A  Municipio ?","To City      ?","mv_ch9","C",15,0,0,"G","","mv_par09","","","",Repl("Z",15),"","","","","","","","","","","","","","","","","","","","",""} )
	aAdd(aPerg, {cPerg,"10","De CEP       ?","¿De CP        ?","From ZIP Code?","mv_cha","C",8,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","",""} )
	aAdd(aPerg, {cPerg,"11","Ate CEP      ?","¿A  CP        ?","To ZIP Code  ?","mv_chb","C",8,0,0,"G","","mv_par11","","","",Repl("Z",8),"","","","","","","","","","","","","","","","","","","","",""} )
	CreateSX1(aPerg)
ElseIf cAlias == "SB1"
	Aadd(aPerg, {cPerg,"01","De Produto         ?","¿De Producto       ?","From Product       ?","mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"} )
	aAdd(aPerg, {cPerg,"02","Até Produto        ?","¿A  Producto       ?","To Product         ?","mv_ch2","C",15,0,0,"G","","mv_par02","","","",Repl("Z",15),"","","","","","","","","","","","","","","","","","","","","SB1"} )
	aAdd(aPerg, {cPerg,"03","De Grupo           ?","¿De Grupo          ?","From Group         ?","mv_ch3","C",4,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SBM"}  )
	aAdd(aPerg, {cPerg,"04","Até Grupo          ?","¿A  Grupo          ?","To Group           ?","mv_ch4","C",4,0,0,"G","","mv_par04","","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","SBM"} )
	aAdd(aPerg, {cPerg,"05","De Tipo            ?","¿De Tipo           ?","From Type          ?","mv_ch5","C",2,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",""} )
	aAdd(aPerg, {cPerg,"06","Até Tipo           ?","¿A  Tipo           ?","To Type            ?","mv_ch6","C",2,0,0,"G","","mv_par06","","","","ZZ","","","","","","","","","","","","","","","","","","","","",""} )
	aAdd(aPerg, {cPerg,"07","De Descricao       ?","¿De Descripcion    ?","From Description   ?","mv_ch7","C",40,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",""} )
	aAdd(aPerg, {cPerg,"08","Ate Descricao      ?","¿A  Descripcion    ?","To Description     ?","mv_ch8","C",40,0,0,"G","","mv_par08","","","",Repl("Z",40),"","","","","","","","","","","","","","","","","","","","",""} )
	CreateSX1(aPerg)
End If

IF Pergunte(cPerg,.T.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem do Filtro                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltro := ""
	IF cAlias == "SA1"
  	  	   cFiltro += "A1_FILIAL == '"+xFilial("SA1")+"' .And. "

 	  	   If mv_par01 == 1 // Cliente
				cFiltro += "A1_CLIENTE == 'S' .And. "
		   EndIf   
  	  	   If mv_par01 == 2 //Fornecedor
				cFiltro += "A1_FORNEC  == 'S' .And. "
		   EndIf   
  	  	   If mv_par01 == 3 //Vendedor
				cFiltro += "A1_VEND    == 'S' .And. "
		   EndIf   

		   cFiltro += "A1_PESSOA >= '"+mv_par02+"' .And. A1_PESSOA <= '"+mv_par03+"' .And. "
		   cFiltro += "A1_NOME   >= '"+mv_par04+"' .And. A1_NOME   <= '"+mv_par05+"' .And. "
		   cFiltro += "A1_EST    >= '"+mv_par06+"' .And. A1_EST    <= '"+mv_par07+"' .And. "
		   cFiltro += "A1_MUN    >= '"+mv_par08+"' .And. A1_MUN    <= '"+mv_par09+"' .And. "
		   cFiltro += "A1_CEP    >= '"+mv_par10+"' .And. A1_CEP    <= '"+mv_par11+"'"
	ElseIf cAlias == "SB1"
			cFiltro += "B1_FILIAL == '"+xFilial("SB1")+"' .And. "
			cFiltro += "B1_CODPROD>= '"+mv_par01+"' .And. B1_CODPROD<= '"+mv_par02+"' .And. "
			cFiltro += "B1_CODGRP >= '"+mv_par03+"' .And. B1_CODGRP <= '"+mv_par04+"' .And. "
			cFiltro += "B1_TIPO   >= '"+mv_par05+"' .And. B1_TIPO   <= '"+mv_par06+"' .And. "
			cFiltro += "B1_DESCRI >= '"+mv_par07+"' .And. B1_DESCRI <= '"+mv_par08+"'"
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa o Ole com o MS-Word 97 ( 8.0 )						      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oWord	:= OLE_CreateLink() ; OLE_NewFile( oWord , cArqWord )

	dbSelectArea(cAlias)
	dbSeek(xFilial(cAlias)+IF(cAlias = "SB1",mv_par01,mv_par02),.T.)
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Ira Executar Enquanto Estiver dentro do Escopo dos Parametros³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	While !Eof()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Avaliar a expressao cFiltro                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !(&cFiltro)
		   dbSkip()
		   Loop
		EndIf   
        /*
   		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         ³ Carrega Campos Disponiveis para Edicao                       ³
   		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
		aCampos := fCpos_Word(cAlias,aTexto)

	    /*
   		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         ³ Ajustando as Variaveis do Documento                          ³
   		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   		*/ 
		Aeval(	aCampos																								,; 
				{ |x| OLE_SetDocumentVar( oWord, x[1]  																,;
											IF( Subst( AllTrim( x[3] ) , 4 , 2 )  == "->"          					,; 
												Transform( x[2] , PesqPict( Subst( AllTrim( x[3] ) , 1 , 3 )		,;
																			Subst( AllTrim( x[3] )  				,;
										        			         			  - ( Len( AllTrim( x[3] ) ) - 5 )	 ;	
										          								 )	  	 							 ; 
																	      )                                          ;
												         )															,; 
												Transform( x[2] , x[3] )                                     		 ;
				  	 						  ) 														 	 		 ; 
										)																			 ;
				}     																 							 	 ;
			 )
        	
		/*
   		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         ³ Atualiza as Variaveis                                        ³
   		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
   	OLE_ExecuteMacro( oWord, "Macro1" ) 
      OLE_UpDateFields( oWord )

		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Imprimindo o Documento                                                 ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		IF lImpress
			For nX := 1 To nCopias
				OLE_SetProperty( oWord, '208', .F. ) ; OLE_PrintFile( oWord )
			Next nX
		Else
		    nX++
		    While .T.
		    	 cArqAux := cArqSaida+"_"+StrZero(nX,5)
		    	 If !File(cArqAux+".DOC")
		    	    Exit
		       EndIf
		       nX++
		    End
		    OLE_SaveAsFile( oWord, cArqAux+".DOC" )
		EndIF
		
		dbSelectArea(cAlias)                                               
      dbSkip()

	Enddo	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Encerrando o Link com o Documento                                      ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	OLE_CloseLink( oWord )
 
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Restaurando dados de Entrada                                           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
EndIf

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡Æo    ³fOpen_Word³ Autor ³ Marinaldo de Jesus    ³ Data ³06/05/2000³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡Æo ³Selecionaro os Arquivos do Word.                            ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fOpen_Word()

Local cSvAlias		:= Alias()
Local lAchou		:= .F.
Local cTipo			:= STR0006														
Local cNewPathArq	:= cGetFile( cTipo , STR0007 )									

IF !Empty( cNewPathArq )
	IF Upper( Subst( AllTrim( cNewPathArq), - 3 ) ) == Upper( AllTrim( STR0008 ) )	
		Aviso( STR0009 , cNewPathArq , { STR0010 } )								
    Else
    	MsgAlert( STR0011 )															
    	Return
    EndIF
Else
    Aviso(STR0012 ,{ STR0010 } )													
    Return
EndIF

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Limpa o parametro para a Carga do Novo Arquivo                         ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
dbSelectArea("SX1")
IF lAchou := ( SX1->( dbSeek( "WRDARQ02" , .T. ) ) )
	RecLock("SX1",.F.,.T.)
	SX1->X1_CNT01 := Space( Len( SX1->X1_CNT01 ) )
	mv_par02 := cNewPathArq
	MsUnLock()
EndIF	
dbSelectArea( cSvAlias )

Return( .T. )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³fCpos_Word³ Autor ³Marinaldo de Jesus     ³ Data ³06/07/2000³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Retorna Array com as Variaveis Disponiveis para Impressao   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³          ³aExp[x,1] - Variavel Para utilizacao no Word (Tam Max. 30)  ³
³          ³aExp[x,2] - Conteudo do Campo                (Tam Max. 49)  ³
³          ³aExp[x,3] - Campo para Pesquisa da Picture no X3 ou Picture ³
³          ³aExp[x,4] - Descricao da Variaval                           ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fCpos_Word(cAlias,aTexto)

Local nCpo
Local nCountCpos
Local aExp			:= {}
Local aExpAux       := {}

dbSelectArea(cAlias)
nCountCpos    := FCount()

For nCpo :=1 TO nCountCpos

    If X3Uso(Trim(FieldName(nCpo)), cAlias)
    
	    aExpAux       := {}
	    
	    aAdd(aExpAux, 'SM'+Trim(FieldName(nCpo)) )
	    aAdd(aExpAux, FieldGet(nCpo) )
	    aAdd(aExpAux, cAlias+"->"+FieldName(nCpo) )
	    aAdd(aExpAux, FieldDic(FieldName(nCpo),SD_FTITLE,cAlias) )
	
		 aAdd( aExp, aExpAux ) 
		
   EndIf
   
Next

For nCpo := 1 TO Len(aTexto)
    
    aExpAux       := {}
    aAdd(aExpAux, "SM_TEXT_"+StrZero(nCpo,02) )
    aAdd(aExpAux, aTexto[nCpo] )
    aAdd(aExpAux, "@!" )
    aAdd(aExpAux, STR0021 ) //"Texto livre para impressao no documento"

	aAdd( aExp, aExpAux ) 

Next


Return( aExp )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡Æo    ³fVarW_Imp ³ Autor ³ Marinaldo de Jesus    ³ Data ³07/05/2000³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡Æo ³Impressao das Variaveis disponiveis para uso                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fVarW_Imp(cAlias,aTexto)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Define Variaveis Locais                                      ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Local cTitulo := STR0020+If(cAlias == "SA1", STR0017, STR0018 )
Local cPerg   := "WRDVAR"
Local Tamanho := "P"
Local aPerg   := {}

 If cAlias != NIL
	Aadd(aPerg,{"WRDVAR","01","Ordem            ?","Orden            ?","Order            ?","mv_ch1","N",1,0,2, "C"," ","mv_par01","1-Variavel","1-Variable","1-Variable"," "," ","2-Descricao","2-Descripcion","2-Descript."," "," ","","",""," "," ","","",""," "," "," "," "," "," "," "," "," "," "," "," "})
	CreateSX1(aPerg)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte(cPerg,.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//³ mv_par01    Ordem -- Variavel ou Descricao                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//SetPrint(<nome do programa>,<titulo>,<pergunta>,<tamanho*>,<impressao sem interface>,<mostrar janela de impressao)
	wnRel:= SetPrint("WRDVAR",cTitulo,cPerg,Tamanho,.F.,.T.)

	SetDefault()

	RptStatus({|lEnd| fImpVar(@lEnd,cTitulo,wnRel,Tamanho,mv_par01,cAlias,aTexto)},cTitulo)

	EndPrint()
	
EndIf

Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡Æo    ³fImpVar   ³ Autor ³ Marinaldo de Jesus    ³ Data ³07/05/2000³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡Æo ³Impressao das Variaveis disponiveis para uso                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fImpVar(lEnd,cTitulo,wnRel,Tamanho,nOrdem,cAlias,aTexto)
Local cCabec1:= cTitulo
Local cCabec2:= " "
Local nLin   := 080
Local cFiltro:= " "
Local nIndex := 0

Local aCampos	:= {}
Local nX		:= 0
Local cDetalhe	:= ""

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carregando Variaveis                                         ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
aCampos := fCpos_Word(cAlias,aTexto)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Ordena aCampos de Acordo com a Ordem Selecionada             ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/        
IF nOrdem = 1
	aSort( aCampos , , , { |x,y| x[1] < y[1] } )
Else
	aSort( aCampos , , , { |x,y| x[4] < y[4] } )
EndIF

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carrega Regua de Processamento                               ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/        
SetRegua( Len( aCampos ) )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Impressao do Relatorio                                       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/        
For nX := 1 To Len( aCampos )

        /*
        ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        ³ Movimenta Regua Processamento                                ³
        ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/        
        IncRegua()  

        /*
        ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        ³ Cancela ImpresÆo                                             ³
        ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If lEnd
			nLin++
			@ PROW()+1,001 PSAY STR0019 // "CANCELADO PELO OPERADOR"
			Exit
		EndIf
        
		If nLin > 60
			Cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho)
			nLin:= 8
		EndIf
        	            
		/*
        ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        ³ Mascara do Relatorio                                         ³
        ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
        //        10        20        30        40        50        60        70        80
        //12345678901234567890123456789012345678901234567890123456789012345678901234567890
		//Variaveis                      Descricao
		//XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

		/*
        ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        ³ Carregando Variavel de Impressao                             ³
        ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		cDetalhe := IF( Len( AllTrim( aCampos[nX,1] ) ) < 30 , AllTrim( aCampos[nX,1] ) + ( Space( 30 - Len( AllTrim ( aCampos[nX,1] ) ) ) ) , aCampos[nX,1] )
		cDetalhe := cDetalhe + AllTrim( aCampos[nX,4] )
      	
      	/*
        ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        ³ Imprimindo Relatorio                                         ³
        ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
        @ nLin,000 PSay cDetalhe

		nLin++
		IncRegua()

Next nX

@ nLin,000 PSAY __PrtThinLine()

If nLin <> 80
	Roda()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SmCargaVarºAutor  ³Paulo Carnelossi    º Data ³  02/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega as Variaveis mv_par para tipo Local para uso        º±±
±±º          ³nas funcoes executadas pelos Botoes                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function SmCargaVar(cAlias,aTexto,cWordArq,cArqSaida,nCopias)

cAlias 		:= If(mv_par01 = 1, "SA1","SB1")
aTexto 		:= SmTexto() 
cWordArq 	:= mv_par02
cArqSaida 	:= STRTRAN(Trim(Upper(mv_par03)), ".DOC", "")
nCopias 	   := mv_par08
   
Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SmSelArq  ºAutor  ³Paulo Carnelossi    º Data ³  02/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para exibir os parametros selecionados como          º±±
±±º          ³alias do arquivo de cadastro e nome do arquivo .dot *Word*  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SmSelArq(nCad,cWordARq)
Local cCad,cArq
cCad 	:= Padr(STR0016 + If(nCad=1,STR0017,STR0018) , 20) //"Cadastro: "/"Pessoas"/"Produtos"
cArq 	:= Padr(STR0009 + cWordArq,50) //"Arquivo Selecionado:"
@ 3,05 Get cCad Size 175,10 When .F.
@ 4,05 Get cArq Size 175,10 When .F.
@ 030,030 TO 070,225 LABEL OemToAnsi(STR0003) PIXEL    //"Itens Selecionados:"
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SmTexto   ºAutor  ³Paulo Carnelossi    º Data ³  02/09/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carregar as variaveis <texto livre n> para um array         º±±
±±º          ³objetivo facilitar a passagem de parametros                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SmTexto()

Local aTexto := {}
aAdd(aTexto,mv_par04)
aAdd(aTexto,mv_par05)
aAdd(aTexto,mv_par06)
aAdd(aTexto,mv_par07)
Return aTexto