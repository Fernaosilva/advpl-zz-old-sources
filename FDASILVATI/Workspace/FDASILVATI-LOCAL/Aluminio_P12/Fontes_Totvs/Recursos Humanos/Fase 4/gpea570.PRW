#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEA570.CH"

#DEFINE Confirma 1
#DEFINE Redigita 2
#DEFINE Abandona 3
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gpea570  ³ Autor ³ Tatiane Vieira Matias ³ Data ³ 31.03.08   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetivacao da programacao de ferias                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Erika        ³23/05/08³------³Ajuste nos indices da tabela SR8 para com-³±±
±±³              ³        ³      ³patibilizar os dicionarios do Mexico eR1.2|±±  
±±³Valdeci Lira  |17/07/08|150098|Troca do Alias RGD para RGJ e RGG P/ RGK  ³±±
±±³Valdeci Lira  |14/10/08|154741|Alterada a mensagem ao usuario que informa³±±  
±±³              ³        ³      ³a tabela RGJ como vazio para que se saiba |±±  
±±³              ³        ³      ³como preencher.                           |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ FNC    ³Motivo da Alteracao                     ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Valdeci Lira  ³23/05/08³84882008³Tirado alteracao dos campos R8_DEPTO e  ³±±
±±³              ³        ³        ³R8_POSTO                                ³±±
±±³Alex Fagundes ³05/01/11³029757  ³Atender a Nova Interface MP 11.5 com uso³±±
±±³              ³        ³  /2010 ³da funcao MsAdvSize( p/ flexibilidade da³±±
±±³              ³        ³        ³tela de acordo com a resolucao).        ³±±
±±³Glaucia M.    ³28/06/11³14535/11³Readequacao das telas para diversas     ³±±
±±³		         ³        ³SDRHAS  ³resolucoes.								³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function Gpea570(nOpcAuto)
	Local aArea 	 	:= GetArea()
	Local aIndexRGJ	    := {}		//Variavel Para Filtro
	Local aAdvSize		:= {}		// Variavel para controle de coordenadas da janela.
	Local aInfoAdvSize	:= {}		// Variavel para controle de coordenadas da janela.
	Local aObjCoords	:= {}		// Variavel para controle de coordenadas da janela.
	Local aObjSize		:= {}		// Variavel para controle de coordenadas da janela.
	Local aNotFields    := {}		// vetor com os campos que nao seria visualizados. (variavel para getdados da tabela RGJ)
	Local bSet15		:= { || NIL }
	Local bSet24		:= { || NIL }
	Local bSkip		    := { || RGJ->RGJ_STATUS <> '3' }
	Local nReg			:= 0
	Local nPosMat       := 0
	Local nPosDtIni     := 0
	Local nPosPer       := 0
	Local nPosNPag      := 0
	Local nUsado        := 0
	Local cPerRGJ       := Space(TamSx3("RGJ_PER")[1])
	Local cNumPgRGJ		:= Space(TamSx3("RGJ_NUMPAG")[1])
	Local oDlg								// Variavel do tipo objetos
	Local oFont	

	Private bFiltraBrw := {|| Nil}		//Variavel para Filtro
	Private aHeader    := {}
	Private aCols      := {}
	Private aRecno	   := {}
	Private cCond      := "1"
	Private cProcesso  := ""
	Private cPeriodo   := ""

	_SetOwnerPrvt( "nOpcNewGd", GD_UPDATE)

	cAlias := "RGJ"
	cCadastro := OemToAnsi(STR0001)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Arquivo Esta Vazio                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dbSelectArea("RGJ")
	If !ChkVazio(cAlias, .F.)
		Help( " " , 1 , "ARQUIVAZIO" , NIL , OemToAnsi(STR0003) + CRLF + OemToAnsi(STR0004), 4 , 2 )
		Return
	Endif                                


	//Inicializa o filtro utilizando a funcao FilBrowse
	cFiltraRh := CHKRH("GPEA570","RGJ","1")
	bFiltraBrw 	:= {|| FilBrowse("RGJ",@aIndexRGJ,@cFiltraRH) }
	Eval(bFiltraBrw)

		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o cabecalho                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AAdd(aNotFields, "RGJ_CODIGO")
	AAdd(aNotFields, "RGJ_STATUS")
	AAdd(aNotFields, "RGJ_NIVELI")
	AAdd(aNotFields, "RGJ_FILINI")
	AAdd(aNotFields, "RGJ_MATINI")
	AAdd(aNotFields, "RGJ_NIVELA")
	AAdd(aNotFields, "RGJ_FILAPR")
	AAdd(aNotFields, "RGJ_MATAPR")
	AAdd(aNotFields, "RGJ_WFID")
	AAdd(aNotFields, "RGJ_IDENT")
	AAdd(aNotFields, "RGJ_CODMEM")

	//Localizar se existe algum registro para efetivacao
	DbSelectArea( cAlias )
	(cAlias)->( DbSetOrder( 1 ) )
	(cAlias)->( DbGoTop() )
	
	aCols := (cAlias)->( GdMontaCols(@aHeader		,; 	//01 -> Array com os Campos do Cabecalho da GetDados
							  	     @nUsado		,;	//02 -> Numero de Campos em Uso
							  		 NIL			,;	//03 -> [@]Array com os Campos Virtuais
							  		 NIL	  		,;	//04 -> [@]Array com os Campos Visuais
            	              		 cAlias			,;	//05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
							  		 aNotFields		,;	//06 -> Opcional, Campos que nao Deverao constar no aHeader
							  		 @aRecno		,;	//07 -> [@]Array unidimensional contendo os Recnos
							  		 cAlias			,;	//08 -> Alias do Arquivo Pai
						  			 xFilial("RGJ")	,;	//09 -> Chave para o Posicionamento no Alias Filho
				 			  		 NIL			,;	//10 -> Bloco para condicao de Loop While
		  			 				 bSkip			,;  //11 -> Bloco para Skip no Loop While
									 NIL			,;	//12 -> Se Havera o Elemento de Delecao no aCols 
									 NIL			,;	//13 -> Se cria variaveis Publicas
									 NIL			,;	//14 -> Se Sera considerado o Inicializador Padrao
									 NIL			,;	//15 -> Lado para o inicializador padrao
									 NIL			,;	//16 -> Opcional, Carregar Todos os Campos
									 NIL			,;	//17 -> Opcional, Nao Carregar os Campos Virtuais
									 NIL			,;	//18 -> Opcional, Utilizacao de Query para Selecao de Dados
									 NIL			,;	//19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
									 NIL			,;	//20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
									 {{"COLBMP","'WFUNCHK'"}} ;	//21 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
								  	);
						)

	nPosMat   := GdFieldPos( "RGJ_MAT"	 , aHeader )	
	nPosDtIni := GdFieldPos( "RGJ_DTINI" , aHeader )	
	nPosPer   := GdFieldPos( "RGJ_PER"	 , aHeader )	
	nPosNPag  := GdFieldPos( "RGJ_NUMPAG", aHeader )	

	If Len(aCols) == 1
		If Empty(aCOls[1,nPosDtIni])
			Help( " " , 1 , "ARQUIVAZIO" , NIL , "RGJ" , 4 , 2 )
			Return
		EndIf
	EndIf

	For nReg := 1 to Len(aCols)                    
		gp570Per(aCols[nReg,nPosMat], aCols[nReg,nPosDtIni], @cPerRGJ, @cNumPgRGJ)		
		aCols[nReg,nPosPer]  := cPerRGJ
		aCols[nReg,nPosNPag] :=	cNumPgRGJ	
	Next nReg
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Apresenta as Filiais que deverao ter seus enderecos alterados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpca := 0     
	
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 5 }
	aAdd( aObjCoords , { 000 , 030 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize := MsObjSize( aInfoAdvSize , aObjCoords )
	
	DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0001) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL//Definicao de Regras para Calculo do Balanco Social 
	
		@ aObjSize[1,1] , aObjSize[1,2] Say OemToAnsi (STR0002) Size 350, 007 Of oDlg Pixel FONT oFont
	
		oGet := MsNewGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4],nOpcNewGd,"gp570LinOk","gp570TudOk","",NIL,0,99999,NIL,NIL,NIL,oDlg,aHeader,aCols)

		oGet:oBrowse:blDblClick := {|| If(oGet:oBrowse:nColPos == 1, fChangeBMP(), oGet:EDITCELL()) }
	
		bSet15	:= {|| nOpcA := 1, aCols:=oGet:aCols, If(oGet:TudoOk(),oDlg:End(),nOpca:=0)}
		bSet24	:= {|| oDlg:End()} 

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15, bSet24) CENTERED
	If nOpcA == Confirma
		gp570Efetiv()
	Endif

	//Deleta o filtro utilizando a funcao FilBrowse
	EndFilBrw("RGJ",aIndexRGJ)

	//Restaura a integridade da janela
	RestArea( aArea )

Return Nil

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ gp570Per		³Autor³  Tatiane V. Matias³ Data ³01/04/2008³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Retorna o periodo conforme o mes da data inicial da progra- ³
³          ³macao de ferias.                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA570                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³Periodo    													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
Static Function gp570Per(cMat, cDataIni, cPerRGJ, cNumPgRGJ)
Local cProcRGJ := ""
Local cMes	   := ""                      
Local cAno     := ""
                                    
	cPerRGJ   := Space(TamSx3("RGJ_PER")[1])
	cNumPgRGJ := Space(TamSx3("RGJ_NUMPAG")[1])
	
	//Mes e Ano da data inicio da programacao de ferias
	If !( Valtype(cDataIni) == "U" )
		cMes := StrZero(Month(cDataIni), 2)
		cAno := StrZero(Year(cDataIni), 4)
	EndIf
		                                 
	///Busca Processo do funcionario
	If !( Valtype(cMat) == "U" )
		dbSelectArea("SRA")
		SRA->( dbSetOrder(1) ) //RA_FILIAL + RA_MAT
		If SRA->( dbSeek(xFilial("SRA") + cMat) )
			cProcRGJ := SRA->RA_PROCES
		EndIf
		SRA->( dbCloseArea() )
	EndIf
	
	//Busca Periodo e Numero de pagamento conforme mes, ano e processo
	dbSelectArea("RCH")   
	RCH->( dbSetOrder(7) )	//RCH_FILIAL+RCH_ANO+RCH_MES
	If RCH->( dbSeek(xFilial("RCH") + cAno + cMes) )
    	While RCH->( !Eof() ) .and. RCH_FILIAL+RCH_ANO+RCH_MES == xFilial("RCH") + cAno + cMes
    		If Alltrim(RCH->RCH_PROCES) == Alltrim(cProcRGJ) .and. EMPTY(RCH->RCH_DTFECH)
    			cPerRGJ   := RCH->RCH_PER
    			cNumPgRGJ := RCH->RCH_NUMPAG 
    			exit
    		EndIf           
    		RCH->( dbSkip() )
    	EndDo
	EndIf                     
	RCH->( dbCloseArea() )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp570LinOk³ Autor ³ Tatiane Vieira Matias ³ Data ³ 01.04.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Critica linha digitada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp570LinOk()
Local lRet     := .T.
Local aCposKey := {}
                                             
	//Verifica se esta selecionado para efetivacao
	If aCols[n][1] == "WFCHK"
		//Verifica Se o Campos Estao Devidamente Preenchidos
		aCposKey := GdObrigat( aHeader )
		lRet := GdNoEmpty( aCposKey )
	EndIf
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp570TudOk³ Autor ³ Tatiane Vieira Matias ³ Data ³ 01.04.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Critica linha digitada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp570TudOk()
Local lTudoOk	:= .T.
Local nLoop     := 0
Local nLoops    := 0

Begin Sequence

	nLoops := Len( aCols )
	For nLoop := 1 To nLoops
		n := nLoop
		IF !( lTudoOk := gp570LinOk() )
			Break
		EndIF
	Next nLoop

End Sequence

Return( lTudoOk )
                        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp570CarProc³Autor ³Tatiane Vieira Matias ³ Data ³ 01.04.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega a variavel Processo que sera utilizada na consulta  ³±±
±±³          ³padrao de periodo e numero de pagamento.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ WHEN do campo RGJ_PER e RGJ_NUMPAG                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp570CarProc()
Local lRet    := .T.
Local cCampo  := ReadVar()                            
Local nPosMat := GdFieldPos("RGJ_MAT", aHeader)
Local nPosPer := GdFieldPos("RGJ_PER", aHeader)

	//Busca processo do funcionario
	dbSelectArea("SRA")
	SRA->( dbSetOrder(1) ) //RA_FILIAL + RA_MAT
	If SRA->( dbSeek(xFilial("SRA") + acols[oGet:nAt,nPosMat]) )
		cProcesso := SRA->RA_PROCES
	EndIf       
	SRA->( dbCloseArea() )
	
	If Alltrim(cCampo) == "M->RGJ_NUMPAG"
		cPeriodo := If(Valtype(acols[oGet:nAt,nPosPer]) == "U", "", acols[oGet:nAt,nPosPer])
	EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp570Efetiv ³Autor  ³Tatiane Vieira Matias  ³ Data ³ 03.04.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetiva as programacoes de ferias selecionadas                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA570                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function gp570Efetiv()                    
Local nReg       := 0       
Local dDtIni     := CTOD("//")
Local dDtFim     := CTOD("//")
Local nDNAplic   := 0
Local nEmpDias   := 0
Local nDuracao   := 0
Local nPosTpAfa  := GdFieldPos( "RGJ_TIPOAF", aHeader )
Local nPosPd     := GdFieldPos( "RGJ_PD"	, aHeader )
Local nPosPer    := GdFieldPos( "RGJ_PER"   , aHeader )
Local nPosNumPag := GdFieldPos( "RGJ_NUMPAG", aHeader )
Local nPosData   := GdFieldPos( "RGJ_DATA"  , aHeader )
Local nPosContin := GdFieldPos( "RGJ_CONTIN", aHeader )
Local nPosRegPat := GdFieldPos( "RGJ_CODRPA", aHeader )
Local nPosNIncap := GdFieldPos( "RGJ_NCERIN", aHeader )
Local nPosProRsc := GdFieldPos( "RGJ_PRORSC", aHeader )
Local nPosTpRsc  := GdFieldPos( "RGJ_TIPORS", aHeader )
Local nPosResInc := GdFieldPos( "RGJ_RESINC", aHeader )
Local nPosTp1    := GdFieldPos( "RGJ_TPFOL1", aHeader )
Local nPosFol1   := GdFieldPos( "RGJ_FOLST1", aHeader )
Local nPosTp2    := GdFieldPos( "RGJ_TPFOL2", aHeader )
Local nPosFol2   := GdFieldPos( "RGJ_FOLST2", aHeader )
Local nPosMemo   := GdFieldPos( "RGJ_MEMO"  , aHeader )

Begin Transaction

	dbSelectArea("SRA")
	SRA->( dbSetOrder(1) )

	dbSelectArea("SR8")
	SR8->( dbSetOrder(RetOrdem("SR8","R8_FILIAL+R8_MAT+DTOS(R8_DATAINI)+R8_TIPOAFA+STR(R8_DIASEMP)" )) )	

	For nReg := 1 to Len(aCols)
		//Efetivar
		If aCols[nReg,1] == "WFCHK"    
			//Posicionar na programacao de ferias
			(cAlias)->( dbGoto( aRecno[nReg] ) )                     
			
			//Posicionar no funcionario
			SRA->( dbSeek((cAlias)->RGJ_FILIAL + (cAlias)->RGJ_MAT) )
                 
			//Calcular dias nao aplicados
			If SR8->( dbSeek((cAlias)->RGJ_FILIAL + (cAlias)->RGJ_MAT) )

				dDtIni	:= (cAlias)->RGJ_DTINI                 
				dDtFim	:= (cAlias)->RGJ_DTFIM
                     
				While SR8->( !Eof() ) .and. SR8->(R8_FILIAL + R8_MAT) == (cAlias)->RGJ_FILIAL + (cAlias)->RGJ_MAT
		 		    If (dDtIni >= SR8->R8_DATAINI)
						If (!Empty(SR8->R8_DATAFIM) .and. (dDtIni >= SR8->R8_DATAINI) .and. (dDtIni <= SR8->R8_DATAFIM) .and. ( (dDtFim > SR8->R8_DATAFIM) .OR. Empty(dDtFim)))
							nDNAplic := (SR8->R8_DATAFIM - dDtIni + 1)
							Exit
						ElseIf (!Empty(SR8->R8_DATAFIM) .and. (dDtFim >= SR8->R8_DATAINI) .and. (dDtFim <= SR8->R8_DATAFIM) .and. (dDtIni < SR8->R8_DATAINI)) .OR. ;
						   	   (Empty(SR8->R8_DATAFIM) .and. (dDtIni <= SR8->R8_DATAINI) .and. (dDtFim >= SR8->R8_DATAINI))
							nDNAplic := (dDtFim - SR8->R8_DATAINI + 1)
							Exit
						ElseIf (!Empty(SR8->R8_DATAFIM) .and. (dDtIni >= SR8->R8_DATAINI) .and. (dDtFim <= SR8->R8_DATAFIM))
							nDNAplic := (cAlias)->RGJ_DIAS
							Exit
						ElseIf (!Empty(SR8->R8_DATAFIM) .and. (dDtIni < SR8->R8_DATAINI) .and. (dDtFim > SR8->R8_DATAFIM))
							nDNAplic := SR8->R8_DURACAO
							Exit
	   					EndIf
					EndIf  
					SR8->( dbSkip() )
				EndDo 
			EndIf

			//Calcular Dias Empresa                               
			nEmpDias := gp240RetCont("RCM", 1, xFilial("RCM") + aCols[nReg, nPosTpAfa], "RCM_DIASEM")

			//Calcular Dias a Pagar e Saldo de Dias a Pagar
			nDuracao := (cAlias)->RGJ_DIAS - nDNAplic

			//Incluir na tabela de afastamentos  (SR8)
			RecLock("SR8",.T.)              
			
			SR8->R8_FILIAL  := (cAlias)->RGJ_FILIAL
			SR8->R8_MAT     := (cAlias)->RGJ_MAT
			SR8->R8_DATA    := aCols[nReg, nPosData]
			SR8->R8_TIPOAFA := aCols[nReg, nPosTpAfa]
			SR8->R8_PD		:= aCols[nReg, nPosPd]
			SR8->R8_DATAINI := (cAlias)->RGJ_DTINI
			SR8->R8_DURACAO := (cAlias)->RGJ_DIAS
			SR8->R8_DATAFIM := (cAlias)->RGJ_DTFIM
			SR8->R8_CONTINU := aCols[nReg, nPosContin]
			SR8->R8_PER     := aCols[nReg, nPosPer]
			SR8->R8_NUMPAGO := aCols[nReg, nPosNumPag]
			SR8->R8_PROCES  := SRA->RA_PROCES
			SR8->R8_CODRPAT := aCols[nReg, nPosRegPat]
			SR8->R8_DNAPLIC := nDNAplic
			SR8->R8_DIASEMP := nEmpDias
			SR8->R8_DPAGAR  := If(nEmpDias < nDuracao, nEmpDias, nDuracao)
			SR8->R8_SDPAGAR := If(nEmpDias < nDuracao, nEmpDias, nDuracao)
		    SR8->R8_NCERINC := aCols[nReg, nPosNIncap]
		    SR8->R8_PRORSC  := aCols[nReg, nPosProRsc]
		    SR8->R8_TIPORSC := aCols[nReg, nPosTpRsc]
		    SR8->R8_RESINC  := aCols[nReg, nPosResInc]
		    SR8->R8_TPFOL1  := aCols[nReg, nPosTp1]
		    SR8->R8_FOLST1  := aCols[nReg, nPosFol1]
		    SR8->R8_TPFOL2  := aCols[nReg, nPosTp2]
		    SR8->R8_FOLST2  := aCols[nReg, nPosFol2]   
		    SR8->R8_NUMID   := cAlias + (cAlias)->RGJ_MAT + aCols[nReg, nPosPd] + ;
		    				   STRZERO(YEAR((cAlias)->RGJ_DTINI),4) + ;
	    					   STRZERO(MONTH((cAlias)->RGJ_DTINI),2) + ;
	    					   STRZERO(DAY((cAlias)->RGJ_DTINI),2)
			MsMm(SR8->R8_CODMEMO,NIL,NIL,aCols[nReg,nPosMemo],1,NIL,NIL,"SR8","R8_CODMEMO")

			SR8->( MsUnLock() )

			//Alterar o Status para '4' - Efetivado
			//Atualiza dados informados
			(cAlias)->( RecLock(cAlias,.F.) )
			(cAlias)->RGJ_STATUS := '4'			
			(cAlias)->RGJ_PER    := aCols[nReg, nPosPer]
			(cAlias)->RGJ_NUMPAG := aCols[nReg, nPosNumPag]
			(cAlias)->RGJ_TIPOAF := aCols[nReg, nPosTpAfa]
			(cAlias)->RGJ_PD	 := aCols[nReg, nPosPd]
			(cAlias)->( MsUnLock() )
			
		EndIf
	Next nReg

    SRA->( dbCloseArea() )
    SR8->( dbCloseArea() )
	
End Transaction

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fChangeBMP ³Autor ³Tatiane Vieira Matias ³ Data ³ 03.04.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Troca a imagem da linha posicionada - para mostrar se o     ³±±
±±³          ³registro foi selecionado ou nao.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA570                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fChangeBMP()
Local lRet := .T.
	               
	If oGet:aCols[oGet:nAt][1] == "WFCHK"
		oGet:aCols[oGet:nAt][1] := "WFUNCHK"
	Else                            
		oGet:aCols[oGet:nAt][1] := "WFCHK"
	Endif
	oGet:Refresh()
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp570ValidPer   ³ Autor ³ Tatiane Matias        ³ Data ³04.04.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao do campo Numero de Pagamento                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gp570ValidPer()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cPer    	= Valor informado no campo periodo                      ³±±
±±³          ³ cNumPag 	= Valor informado no campo numero de pagamento          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Valid do campo do SX3                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function gp570PerValid(cPer, cNumPag)
             
	Local cChkNrPgto	:= Getmv("MV_CATNPGT") // Armazena as categorias que nao deverao validar o numero de pagamento informado.
	Local cRotBlank		:= ""
	Local lRet			:= .T.
	Local cCategoria    := ""
	Local cRot          := ""     
	Local nPosMat       := GdFieldPos("RGJ_MAT", aHeader)

	DEFAULT cPer 		:= aCols[n, GdFieldPos("RGJ_PER"	,aHeader)]
        
	//Busca a categoria do funcionario
	dbSelectArea("SRA")
	SRA->( dbSetOrder(1) ) //RA_FILIAL + RA_MAT
	If SRA->( dbSeek(xFilial("SRA") + acols[oGet:nAt,nPosMat]) )
		cCategoria  := SRA->RA_CATFUNC 	// Armazena a categoria do funcionario. Utilizada para a validacao do numero de pagamento.    
	EndIf       
	SRA->( dbCloseArea() )

	cRot := fGetRotOrdinar()
	
	//Localizar se existe algum periodo com este roteiro, senao procurar roteiros em branco
	DbSelectArea( "RCH" )
	DbSetOrder( 4 )
	DbSeek( xFilial( "RCH" ) + cProcesso + cRot, .F. ) 
	If Eof()
		cRot := Space( GetSx3Cache( "RCH_ROTEIR", "X3_TAMANHO" ) )
	EndIf

	// Nao validar o numero de pagamento se a categoria do funcionario selecionado
	// nao estiver cadastrado no parametro MV_CATNPGT.
	If !( cCategoria $ cChkNrPgto )                                                         
		DbSelectArea( "RCH" )
		cRotBlank := Space( GetSx3Cache( "RCH_ROTEIR", "X3_TAMANHO" ) )
		If cNumPag == NIL
			DbSetOrder( 4 )
			lRet := DbSeek( xFilial( "RCH" ) + cProcesso + cRot + cPer, .F. )
			If Eof()
				lRet := DbSeek( xFilial( "RCH" ) + cProcesso + cRotBlank + cPer, .F. )
			EndIf
		Else
			DbSetOrder( 1 )			
			lRet := DbSeek( xFilial( "RCH" ) + cProcesso + cPer + cNumPag + cRot, .F. )
			If Eof()
				lRet := DbSeek( xFilial( "RCH" ) + cProcesso + cPer + cNumPag + cRotBlank, .F. )
			EndIf
		EndIf
		If !lRet
			Help( " ", 1, "REGNOIS" )
		EndIf
	EndIf
	
Return (lRet)