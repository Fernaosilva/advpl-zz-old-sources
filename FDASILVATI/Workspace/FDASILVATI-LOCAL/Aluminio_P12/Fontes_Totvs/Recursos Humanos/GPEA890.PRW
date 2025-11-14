#INCLUDE "PROTHEUS.CH"            
#INCLUDE "PONCALEN.CH"     
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "GPEA890.CH"   

#DEFINE Confirma 1
#DEFINE Redigita 2  
#DEFINE Abandona 3  
#DEFINE Alterar  4 

/*                                             
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEA890  ³ Autor ³ Christiane Vieira    ³ Data ³ 04.11.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadasto de Deslocamento                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Localizado: Portugal                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador³ Data   ³ BOPS  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³           ³        ³       ³                                    	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function Gpea890(nOpcAuto)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis locais         					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LOCAL aIndexSRA		:= {}	   	    //Variavel Para Filtro

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis privadas       					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local bFiltraBrw 	:= {|| Nil}		//Variavel para Filtro
	
	If cPaisLoc = "PTG"  
		dbSelectArea("SX3")
		dbSetOrder(2)

		If !SX3->( dbSeek("RH7_FILIAL") )  	
			Aviso(OemToAnsi(STR0011), OemToAnsi(STR0023), {"OK"})
		    Return
		Endif
	Endif               
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define array contendo as Rotinas a executar do programa      ³
	//³ ----------- Elementos contidos por dimensao ------------     ³
	//³ 1. Nome a aparecer no cabecalho                              ³
	//³ 2. Nome da Rotina associada                                  ³
	//³ 3. Usado pela rotina                                         ³
	//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
	//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
	//³    2 - Simplesmente Mostra os Campos                         ³
	//³    3 - Inclui registros no Bancos de Dados                   ³
	//³    4 - Altera o registro corrente                            ³
	//³    5 - Remove o registro corrente do Banco de Dados          ³
	//³    6 - Legenda das Cores do Browse                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aRotina := MenuDef() // Chamada da funcao MenuDef() que contem aRotina

	cCadastro := OemToAnsi(STR0001) //Cadastro de exercicio de cargos superiores

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Arquivo Esta Vazio                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !ChkVazio("SRA")
		Return
	Endif                                

	If nOpcAuto <> Nil
		Do Case
			Case nOpcAuto == 3
				INCLUI := .T.
				ALTERA := .F.
			Case nOpcAuto == 4
				INCLUI := .F.
				ALTERA := .T.
			OtherWise	
				INCLUI := .F.
				ALTERA := .F.
		EndCase		
 	
		dbSelectArea('SRA')
		nPos := Ascan(aRotina,{|x| x[4]== nOpcAuto})
		If ( nPos <> 0 )
			bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nPos,2 ] + "(a,b,c,d,e) }" )
			Eval( bBlock, Alias(), (Alias())->(Recno()),nPos)
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cFiltraRh 	:= CHKRH("GPEA890","SRA","1")
		bFiltraBrw 	:= {|| FilBrowse("SRA",@aIndexSRA,@cFiltraRH) }
		Eval(bFiltraBrw)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Endereca a funcao de BROWSE                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SRA")
		mBrowse( 6, 1,22,75,"SRA",,,,,,fCriaCor() )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		EndFilBrw("SRA",aIndexSra)
	EndIf
Return

/*           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp890Atu  ³ Autor ³ Christiane Vieira   ³ Data ³ 04.11.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de (Vis.,Inc.,Alt. e Del.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gp890Atu(ExpC1,ExpN1,ExpN2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA890                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function gp890Atu(cAlias,nReg,nOpcx)        

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis locais         					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local nCnt								//Armazena a quantidade de registros de um determinado funcionario. Utilizada para verificar se usuario podera "Incluir" ou "Alterar".
	Local nOpcNewGd
	Local aArea 	 	:= GetArea()
	Local aAdvSize		:= {}				// Variavel para controle de coordenadas da janela.
	Local aInfoAdvSize	:= {}				// Variavel para controle de coordenadas da janela.
	Local aObjCoords	:= {}				// Variavel para controle de coordenadas da janela.
	Local aObjSize		:= {}				// Variavel para controle de coordenadas da janela.
	Local oDlg								// Variavel do tipo objetos
	Local oFont								// Variavel do tipo objetos
	Local oGroup							// Variavel do tipo objetos
	Local cKey			:= ""				// variavel com os valores das chaves. (variavel para getdados da tabela GRL)
	Local aRH7NotFields	:= {}				// vetor com os campos que nao seria visualizados. (variavel para getdados da tabela GRL)
	Local aRH7VirtGd	:= {}				// vetor com os campos virtuais. (variavel para getdados da tabela RH7)
	Local aRH7VisualGD	:= {} 				// vetor com os campos visuais. (variavel para getdados da tabela RH7)
	Local aRH7AltFields := {} 				// vetor com os campos alteráveis. (variavel para getdados da tabela RH7)
  	Local aRH7Cols		:= {}				// vetor com as colunas da GetDados. (variavel para getdados da tabela RH7)
	Local bSet15		:= { || NIL }		// Bloco com as validacoes do botao OK. (variavel da janela)
	Local bSet24		:= { || NIL }		// Bloco com as validacoes do botao Cancelar. (variavel da janela) 
	Local nPosCdEst		:= 0
	Local cPosDcEst     := ""  
	Local nPosSeq		:= 0
	Local nPosDtIni		:= 0
	Local nPosDtFim     := 0
	Local nPosSal		:= 0
	Local nPosDur		:= 0
	Local nPosDesc		:= 0
	Local nLinha		:= 0
	Local cQuery		:= ""   
	Local nOpca			:= 0   
	Local nLinha1		:= 1
	Local nMaxArray 	:= 0				// Quantidade de colunas da RH7.   
	Local ny			:= 1 
	Local cFunc 	    := ""  
	Local cDesc			:= ""  
	Local aButtons      := {}
	Local aRet			:= {} 	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis privadas       					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private cFil	 		:= SRA->RA_FILIAL  	//Armazena a filial. Utilizada como chave de pesquisa.
	Private cMat  	 		:= SRA->RA_MAT     	//Armazena a matricula. Utilizada como chave de pesquisa.
	Private aRH7ColsRec		:= {}					// vetor que contem os Recnos da tabela. (variavel para getdados da tabela RH7)
	Private aHeader			:= {}						// vetor com o cabecalho da GetDados RH7. (variavel para getdados da tabela RH7)
	Private nRH7Usado		:= 0.00 				// variavel que retorna a quantidade de campos da tabela. (variavel para getdados da tabela RH7)
	Private oGet								// Variavel do tipo objetos  
	Private lExec 			:= .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Status do Empregado        					     ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	nOpcNewGd = IF( nOpcX == 2 .or. nOpcX == 5 , 0 , GD_INSERT + GD_UPDATE + GD_DELETE)
	
	cAlias := "RH7"   
	
	DbSelectArea(cAlias)   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta as Dimensoes dos Objetos         					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
	aAdd( aObjCoords , { 015 , 020 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )

	While .T.        
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe algum dado no arquivo                     ³   
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		#IFDEF TOP
			cQuery := " SELECT COUNT(*) TOTAL " 
			cQuery += " FROM "+	RetSqlName(cAlias)
			cQuery += " WHERE "                  			
		  	cQuery += " RH7_FILIAL = '" + cFil + "' AND "
			cQuery += " RH7_MAT    = '" + cMat + "' AND "   
			
			If TcSrvType() != "AS/400"    
				cQuery += " D_E_L_E_T_ <> '*' "		
			Else
				cQuery += " @DELETED@ <> '*' "		
			EndIf		
			
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'QRH7', .F., .T.)
			dbSelectArea("QRH7")
		  	nCnt := QRH7->TOTAL
	   
			dbCloseArea()
		
		#ELSE   
			dbSelectArea( cAlias )   
			dbSeek( cFil + cMat )
		    nCnt := 0
		    While !EOF() .And. RH7_FILIAL + RH7_MAT == cFil + cMat
				nCnt++
				dbSkip()
		    EndDo
		#ENDIF  
		
	 	If nCnt > 0  .And. nOpcx = 3    //--Quando Inclusao e existir Registro		
	 		MsgInfo( OEMTOANSI(STR0012), OEMTOANSI(STR0011)) //Atencao!#Ja existem deslocamentos cadastrados para este funcionario. Utilize a opcao 'Alterar'"
	 		Exit			
	    Elseif nCnt == 0 .And. nOpcx # 3  //--Quando Nao for Inclusao e nao existir Registro
   	 		MsgInfo( OEMTOANSI(STR0013), OEMTOANSI(STR0011)) //Atencao!# E necessario realizar a inclusao para efetuar esta acao!
	 		Exit       
	 	Endif
		     
		DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD
		DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0010) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL	//
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta os Dados para a GetDados      						 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		// campos que nao serao visualizados na getdados
		aAdd( aRH7NotFields , "RH7_FILIAL" ) 
		aAdd( aRH7NotFields , "RH7_MAT"    )
		
		//campos que podem ser alterados na getdados
		aAdd( aRH7AltFields	 ,"RH7_CESTAB" ) 
		aAdd( aRH7AltFields	 ,"RH7_DTINI"  )
		aAdd( aRH7AltFields , "RH7_DTFIM"  )
		  
		        
	   	#IFDEF TOP  
    	   		                              
		  	cQuery := "  RH7_FILIAL = '" + cFil + "'"
		  	cQuery += "  AND "
			cQuery += "   RH7_MAT = '" + cMat + "'"
			cQuery += "  AND "
			    
			If TcSrvType() != "AS/400"
				cQuery += "  D_E_L_E_T_ <> '*' "		
			Else
				cQuery += "  @DELETED@ <> '*' "						
			EndIf 
			
		#ENDIF                                
		  		
    	cKey	 	:= ( xFilial( "SRA" ) + SRA->RA_MAT )
		aRH7Cols 	:= RH7->( GdMontaCols(@aHeader,;  //01 -> Array com os Campos do Cabecalho da GetDados
								  @nRH7Usado	,;	//02 -> Numero de Campos em Uso
								  @aRH7VirtGd	,;	//03 -> [@]Array com os Campos Virtuais
								  @aRH7VisualGd	,;	//04 -> [@]Array com os Campos Visuais
		                          "RH7"			,;	//05 -> Opcional, Alias do Arquivo Carga dos Itens do aCols
								  aRH7NotFields	,;	//06 -> Opcional, Campos que nao Deverao constar no aHeader
								  @aRH7ColsRec	,;	//07 -> [@]Array unidimensional contendo os Recnos
								  "SRA"			,;	//08 -> Alias do Arquivo Pai
								  cKey			,;	//09 -> Chave para o Posicionamento no Alias Filho
								  NIL			,;	//10 -> Bloco para condicao de Loop While
								  NIL			,;	//11 -> Bloco para Skip no Loop While
		  						  NIL			,;	//12 -> Se Havera o Elemento de Delecao no aCols 
				  				  NIL			,;	//13 -> Se cria variaveis Publicas
						  		  NIL			,;	//14 -> Se Sera considerado o Inicializador Padrao
		  						  NIL			,;	//15 -> Lado para o inicializador padrao
				  				  NIL			,;	//16 -> Opcional, Carregar Todos os Campos
						  		  NIL 			,;	//17 -> Opcional, Nao Carregar os Campos Virtuais
		  						  cQuery		,;	//18 -> Opcional, Utilizacao de Query para Selecao de Dados
				  				  .F.			,;	//19 -> Opcional, Se deve Executar bKey  ( Apenas Quando TOP )
						  		  .F.			,;	//20 -> Opcional, Se deve Executar bSkip ( Apenas Quando TOP )
								  .T.			,;	//21 -> Carregar Coluna Fantasma e/ou BitMap ( Logico ou Array )
								  NIL			,;	//22 -> Inverte a Condicao de aNotFields carregando apenas os campos ai definidos
 								  NIL			,;	//23 -> Verifica se Deve Checar se o campo eh usado
								  NIL			,;	//24 -> Verifica se Deve Checar o nivel do usuario
								  NIL			,;	//25 -> Verifica se Deve Carregar o Elemento Vazio no aCols
								  NIL			,;	//26 -> [@]Array que contera as chaves conforme recnos
								  NIL			,;	//27 -> [@]Se devera efetuar o Lock dos Registros
								  NIL			,;	//28 -> [@]Se devera obter a Exclusividade nas chaves dos registros
								  NIL			,;	//29 -> Numero maximo de Locks a ser efetuado
								  .T.			 ;	//30 -> Utiliza Numeracao na GhostCol
		 						  ))
                                        
		aHeader[ GdFieldPos( "GHOSTCOL" , aHeader ) , __AHEADER_INITPAD__ ] := ""  
		
 		//Ordena a GetDados por data inicial 
		nPosDtIni		:= GdFieldPos( "RH7_DTINI"	, aHeader )	
   		aSort( aRH7Cols ,,, { |x,y| DTOS(x[nPosDtIni]) < DTOS(y[nPosDtIni])}) 

   		//Realiza o preenchimento da coluna de descricao que e um campo virtual 	
   		For ny := 1 to nCnt  
			aRH7Cols[ny][2] := gp890PesDes("RCO_NOME", aRH7Cols[ny][1])
		Next ny
  	   
  		@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup TO ( aObjSize[1,3] - 3 ),( ( aObjSize[1,4]/100*10 - 2 ) )				LABEL OemToAnsi(STR0021) OF oDlg PIXEL	// "Matricula:"
  		oGroup:oFont:= oFont
  		@ aObjSize[1,1] , ( ( aObjSize[1,4]/100*10 ) ) GROUP oGroup TO ( aObjSize[1,3] - 3 ),( aObjSize[1,4]/100*80 - 2 )	LABEL OemToAnsi(STR0022) OF oDlg PIXEL	// "Nome:"
  		oGroup:oFont:= oFont
  		@ aObjSize[1,1] , ( aObjSize[1,4]/100*80 ) GROUP oGroup TO ( aObjSize[1,3] - 3 ),aObjSize[1,4]						LABEL OemToAnsi(STR0014) OF oDlg PIXEL	// "Admiss„o:"
  		oGroup:oFont:= oFont
  		@ ( ( aObjSize[1,3] ) - ( ( ( aObjSize[1,3] - 3 ) - aObjSize[1,2] ) / 2 ) ) , ( aObjSize[1,2] + 5 )				SAY StrZero(Val(SRA->RA_MAT),Len(SRA->RA_MAT))	SIZE 050,10 OF oDlg PIXEL FONT oFont
  		@ ( ( aObjSize[1,3] ) - ( ( ( aObjSize[1,3] - 3 ) - aObjSize[1,2] ) / 2 ) ) , ( ( aObjSize[1,4]/100*10 ) + 5 )	SAY OemToAnsi(SRA->RA_NOME) 					SIZE 146,10 OF oDlg PIXEL FONT oFont
  		@ ( ( aObjSize[1,3] ) - ( ( ( aObjSize[1,3] - 3 ) - aObjSize[1,2] ) / 2 ) ) , ( ( aObjSize[1,4]/100*80 ) + 5 )	SAY Dtoc(SRA->RA_ADMISSA)						SIZE 050,10 OF oDlg PIXEL FONT oFont
  	  
			oGet := MsNewGetDados():New(aObjSize[2,1],;	// nTop   
									 aObjSize[2,2],;   	// nLelft
									 aObjSize[2,3],;	// nBottom
		                             aObjSize[2,4],;	// nRright
									 nOpcNewGd,;		// controle do que podera ser realizado na GetDado - nstyle
									 "gp890LinOk",;		// funcao para validar a edicao da linha - ulinhaOK
									 "gp890TudOk",;		// funcao para validar todas os registros da GetDados - uTudoOK
	  								 NIL,;				// cIniCPOS
									 aRH7AltFields,;	// aAlter
									 0,; 				// nfreeze
									 99999,;  			// nMax
									 NIL,;		 		// cFieldOK     
									 NIL,;				// usuperdel
									 If(nOpcx=2.Or.nOpcx=5,Nil,.T.),;		// udelOK
									 @oDlg,;        	// objeto de dialogo - oWnd
									 @aHeader,;	   		// Vetor com Colunas - AparHeader
									 @aRH7Cols;			// Vetor com Header - AparCols      
									)                  
		   						    	 
		bSet15	:= {|| lExec := .F., nOpca := (IF(nOpcx=5,2,1)), IF(oGet:TudoOk(),oDlg:End(),nOpca:=0)}
		bSet24	:= {|| lExec := .F., oDlg:End()}      
		
	  	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24, NIL, aButtons ) CENTERED 	   				 			
    	
		//--Se nao for Exclusao      
	    If nOpcx # 5
	        IF nOpcA == Redigita
	            LOOP
	        ELSEIF nOpcA == Confirma .And. nOpcx # 2   
	            Begin Transaction
	                //--Gravacao
	                gp890Grava(cAlias, nOpcx)
	                //--Processa Gatilhos                 
	                EvalTrigger()
	            End Transaction    
            
	        Endif
	    //--Se for Exclusao
	    Elseif nOpca == 2 .And. nOpcx == 5
	        Begin Transaction
	            gp890Dele()
	        End Transaction
	    Endif
		Exit
	EndDo
		            
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura a integridade da janela                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RestArea( aArea )
	
 	 If nOpcx == 3                          
		MBrChgLoop(.F.)     
	EndIf	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³                   ROTINAS DE CRITICA DE CAMPOS                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp890Grava³ Autor ³ Christiane Vieira   ³ Data ³ 04.11.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava no arquivo de Exercico de Funcoes Superiores         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gp890Grava                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function gp890Grava(cAlias, nOpc)    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis locais         					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local ny		:= 0.00	 								// Contador de colunas.
	Local n			:= 1									// Contador de linhas.
	Local nTotal    := 0  	                                                                               
	  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis private para uso no ponto de entrada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aColsRH7  := (oGet:aCols)	
	Private nMaxArray := Len( aHeader  )					// Quantidade de colunas da RH7.
	Private nAcols	  := Len( aColsRH7    )					// Quantidade de linhas da RH7.
	Private nAcolsRec := Len( aRH7ColsRec )
	

	dbSelectArea(cAlias)
	For n:=1 TO nAcols
	    If n <= nAcolsRec
	        dbGoto(aColsRH7[n][7])//(aRH7ColsRec[n]) 
	        
	        RecLock(cAlias,.F.,.T.)
	        //--Verifica se esta deletado
	        If aColsRH7[n,nRH7Usado+1] == .T. 	        	
	   	        If nTotal == 0 
	   	    	    dbSelectArea("RH7")  
   		        	dbGoto(aColsRH7[n][7])//(aRH7ColsRec[n])
			        RecLock("RH7",.F.)    	    	    
	        	    dbDelete()   
	        	 Endif   
	            Loop
	        Endif     
	    Else                        
	    	//--Verifica se Nao esta Deletado no aCols
	       	If aColsRH7[n,nRH7Usado+1]  = .F.
        	   	RecLock(cAlias,.T.,.T.)
	            RH7->RH7_FILIAL	:= cFil
	            RH7->RH7_MAT	:= SRA->RA_MAT
	       	Else
	            Loop                   
	       	Endif     
	  	Endif    

		For ny := 1 To nMaxArray      
			
		   	IF ( AllTrim(aHeader[ny,2]) == "RH7_CESTAB" )      
			
				cCampo    	:= Trim(aHeader[ny][2])
    	      	xConteudo 	:= aColsRH7[n,ny]
						
		   	 	RH7->RH7_CESTAB		:= 	xConteudo 
		   	 	
        		
        	ELSEIF ( AllTrim(aHeader[ny,2]) == "RH7_DTINI" )
			                                                         
				cCampo    	:= Trim(aHeader[ny][2])
				xConteudo 	:= aColsRH7[n,ny] 	
				
        		RH7->RH7_DTINI      := xConteudo
        		                                                   

        	ELSEIF ( AllTrim(aHeader[ny,2]) == "RH7_DTFIM" )
			
				cCampo    	:= Trim(aHeader[ny][2])
				xConteudo 	:= aColsRH7[n,ny]  	
        		
        		RH7->RH7_DTFIM      := xConteudo                                    
        		
           	ENDIF          	
           			   	
	    Next ny   	  	
		RecLock(cAlias,.F.,.T.) 
      	( cAlias )->( MsUnlock() )
	Next n

Return( NIL )

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp890Dele ³ Autor ³ Christiane Vieira   ³ Data ³ 08.07.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Deleta os Registro                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gp890Dele                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function gp890Dele()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis locais         					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local cAlias	:= "RH7"  
	Local nX		:= 0			//Quantidade de linhas da RH7.
	Local aRH7Cols 	:= (oGet:aCols)
	
	nCnt := 0  
	dbSelectArea(cAlias)

	For nx := 1 to Len(aRH7Cols)
		If dbSeek(SRA->RA_FILIAL+SRA->RA_MAT)		
			RecLock(cAlias,.F.,.T.)
			dbDelete( )
	    	MsUnlock()
			nCnt++
		Endif
	Next nx

Return( NIL )      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp890LinOk³ Autor ³ Christiane Vieira   ³ Data ³ 04.11.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Critica linha digitada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp890LinOk()      
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Declaracao de variaveis locais         					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local aRH7Cols		:= (oGet:aCols)
	Local aCposKey	  	:= {} 
	Local lRet		  	:= .T.									
	Local aColsRH7  	:= (oGet:aCols)	
	Local nQtdLin	  	:= Len( aColsRH7 )					// Quantidade de linhas da RH7.
	Local nLinha	  	:= 0  
 	Local nLinDup		:= 0    
	Local nPosCdEst	   	:= GdFieldPos( "RH7_CESTAB"	, aHeader )		
   	Local nPosDtIni	  	:= GdFieldPos( "RH7_DTINI"	, aHeader )	
   	Local nPosDtFim		:= GdFieldPos( "RH7_DTFIM"	, aHeader )	
   	Local dDtIni		:= ""    
   	Local dDtFim		:= ""  

   		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Verifica Itens Duplicados na GetDados						   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
		aCposKey := {}
		aAdd( aCposKey , "RH7_CESTAB" )  				
		aAdd( aCposKey , "RH7_DTINI"  )

		IF !( lRet := GdCheckKey( aCposKey , 4 ) )  
			If lRet == .F.
				MsgInfo( OEMTOANSI(STR0015), OEMTOANSI(STR0011)) //Atencao!#Existem dados duplicados
	       	 EndIF	
		EndIF  

	    /*/               
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Verifica se todos os campos estao devidamente preenchidos     ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
         For nLinha := 1 To nQtdLin    
         
	    	If Empty(aRH7Cols[nLinha,nPosDtIni]) .And. !GDDeleted(nLinha)
       			MsgInfo( OEMTOANSI(STR0003), OEMTOANSI(STR0011)) //Atencao!#Data Inicial em branco   
	   	    	lRet := .F.
	   	    	exit
	   		EndIF  

          
		    If !Empty(aRH7Cols[nLinha,nPosDtFim]) .And. (aRH7Cols[nLinha,nPosDtIni] > aRH7Cols[nLinha,nPosDtFim]).And. !GDDeleted(nLinha)
				MsgInfo( OEMTOANSI(STR0016), OEMTOANSI(STR0011)) //Atencao!#Data inicial maior que a Data Final   
		       	lRet := .F.
		       	exit 
		    EndIF                                                 
		    
			If Empty(aRH7Cols[nLinha,nPosCdEst]) .And. !GDDeleted(nLinha)
				MsgInfo( OEMTOANSI(STR0002), OEMTOANSI(STR0011)) //Atencao!#Codigo do estabelecimento e obrigatorio 
				lRet := .F.
				exit 
			EndIf  
			
                
			dDtIni = aRH7Cols[nLinha,nPosDtIni]   
			dDtFim = aRH7Cols[nLinha,nPosDtFim]    
			
	   	  	For nLinDup := 1 to nQtdLin  //Verifica se existem datas iguais para estabelecimentos diferentes  
                
				If nLinDup != nLinha .AND. lRet != .F. .And. !GDDeleted(nLinha)
		   		
		   			If (dDtIni == aRH7Cols[nLinDup,nPosDtIni])
		   				MsgInfo( OEMTOANSI(STR0017), OEMTOANSI(STR0011)) //Atencao!#Existe uma data inicial duplicada 
	       				lRet := .F.  
	       				exit 
		    		EndIf
		    		
	    			If  (dDtFim == aRH7Cols[nLinDup,nPosDtFim])  
						MsgInfo( OEMTOANSI(STR0018), OEMTOANSI(STR0011)) //Atencao!#Existe uma data final duplicada   
	       				lRet := .F.
	       				exit
		    		EndIf   	    					     
                     
                	If (aRH7Cols[nLinDup,nPosDtIni] >= dDtIni .AND. aRH7Cols[nLinDup,nPosDtIni] <= dDtFim)
						MsgInfo( OEMTOANSI(STR0019), OEMTOANSI(STR0011)) //Atencao!#Uma data inicial esta dentro de um periodo existente
	       				lRet := .F.
	       				exit
		    		EndIf    
		    		
                	If (aRH7Cols[nLinDup,nPosDtFim] >= dDtIni .AND. aRH7Cols[nLinDup,nPosDtFim] <= dDtFim)
                		MsgInfo( OEMTOANSI(STR0020), OEMTOANSI(STR0011)) //Atencao!#"Uma data final esta dentro de um periodo existente"   
		    			lRet := .F. 
		    	  		exit
		    		EndIf     
		    		
		        Endif
                                    
				If lRet == .F. 
					exit
				Endif
                
		    Next nLinDup  	
		    
			If  lRet == .F.          
 	 			Exit
			Endif
		Next nLinha  

Return(lRet)    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp890TudOk³ Autor ³ Christiane Vieira   ³ Data ³ 04.11.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ gp890TudOk                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp890TudOk(o)

	Local lRetorna    	:= .T.
	
	lRetorna = gp890LinOk()  
	
Return( lRetorna ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    | gp890PesDes | Autor ³ Christiane Vieira   ³ Data ³ 04.11.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Realiza pesquisa e retorna descricao do Estabelecimento       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp890PesDes(cCampo,cCodigo )

LOCAL cVar  
Local cAlias := "RCO"

cVar := cCodigo
dbSelectArea("RCO")
nOrdemV := IndexOrd()
dbSetOrder(1)

	dbSeek( cFilial + cVar)
	dbSetOrder(nOrdemV)
	dbSelectArea(cAlias)

Return ( RCO_NOME )    

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef	³Autor³  Christiane Vieira  ³ Data ³ 04.11.2010 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA890                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()     

Local aRotina :=  {}    
              
	aAdd( aRotina, { STR0004 , "PesqBrw"		, 0 , 1 } )			//"Pesquisar"
	aAdd( aRotina, { STR0005 , "gp890Atu"		, 0 , 2 } )			//"Visualizar"
	aAdd( aRotina, { STR0006 , "gp890Atu"		, 0 , 3 } )			//"Incluir"
	aAdd( aRotina, { STR0007 , "gp890Atu"		, 0 , 4 } )			//"Alterar"
	aAdd( aRotina, { STR0008 , "gp890Atu"		, 0 , 5 } )			//"Excluir"		
	aAdd( aRotina, { STR0009 , "gpLegend"		, 0 , 7, ,.F. } )	//"Legenda"
Return aRotina  