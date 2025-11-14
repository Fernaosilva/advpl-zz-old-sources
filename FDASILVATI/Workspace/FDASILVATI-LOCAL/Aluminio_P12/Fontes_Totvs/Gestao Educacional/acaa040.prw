#INCLUDE "Acaa040.ch"
#INCLUDE "FIVEWIN.CH"
#INCLUDE "DBTREE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA040  ³ Autor ³ Marco Aurelio         ³ Data ³ 19/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastramento de Local;                                    ³±±
±±³          ³                  Local X Predio						      ³±±
±±³          ³                  Local X Predio X Sala                     ³±±
±±³          ³                                                            ³±±
±±³          ³ Esta rotina permite o cadastramento de todos os locais,    ³±±
±±³          ³ internos e externos, onde serao realizadas, provas,        ³±±
±±³          ³ inscricoes para o processo seletivo, etc.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA040()

Private aRotina := MenuDef() // implementa menu funcional
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro   := STR0006	//"Cadastro de Locais"
Private cArqJA4     := ""  		// Nome do arquivo temporario referente ao cadastro de Predios
Private cArqJA5     := "" 		// Nome do arquivo temporario referente ao cadastro de Salas
Private cIndJA41    := ""
Private cIndJA42    := ""
Private cIndJA51    := ""
Private cIndJA52    := ""
Private lPai        := .f.		// Define-se nivel referente ao Local(Pai) ja foi criado
Private oBt040Adi  				// Objeto Botao Adiciona
Private oBt040Edi  				// Objeto Botao Edita
Private oBt040Exc 				// Objeto Botao Exclui
Private oTree   				// Objeto TREE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria arquivo temporario para o cadastro de Predios³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A040GerJA4()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria arquivo temporario para o cadastro de Salas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A040GerJA5()

dbSelectArea("JA3") // Locais
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACmBrowse( 6, 1,22,75,"JA3")

A040Select("TMPJA4")
DbCloseArea()

FErase(cArqJA4+GetDBExtension())
FErase(cIndJA41+OrdBagExt())
FErase(cIndJA42+OrdBagExt())

A040Select("TMPJA5")
DbCloseArea()

FErase(cArqJA5+GetDBExtension())
FErase(cIndJA51+OrdBagExt())
FErase(cIndJA52+OrdBagExt())

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA040Vis ³ Autor ³ Marco Aurelio         ³ Data ³ 23/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de visualizacao de locais                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA040Vis(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA040Vis(cAlias,nReg,nOpc)
Local cCodLoc   := JA3->JA3_CODLOC // Codigo do Local
Local cA040DLoc := JA3->JA3_DESLOC	// Descricao do Local
Local cA040Cgc  := JA3->JA3_CGC
Local aAreaAnt  := GetArea()		// Guarda ambiente anterior
Local oDlg							// Objeto janela de dados
Local oCGC

	DEFINE MSDIALOG oDlg FROM  15,6 TO 309,537 TITLE cCadastro PIXEL

	@ 008,008 SAY   STR0008					SIZE  050,07 OF oDlg PIXEL  		//"Codigo Local:"
	@ 006,050 MSGET cCodLoc					SIZE 020,10 OF oDlg PIXEL  WHEN .f.
	@ 008,110 SAY   STR0009					SIZE  025,07 OF oDlg PIXEL	 		//"Descricao:"
	@ 006,145 MSGET oDescLoc Var cA040DLoc 	SIZE 113,10 OF oDlg PIXEL WHEN .f.
	@ 023,008 SAY   STR0020					SIZE 025,07 OF oDlg PIXEL	 			//"C.N.P.J."
	@ 021,050 MSGET oCGC Var cA040Cgc		SIZE 113,10 OF oDlg PIXEL WHEN .F. PICTURE PesqPict('JA3','JA3_CGC')

	@ 035,008 TO 125, 258  LABEL '' OF oDlg  	PIXEL

	DEFINE DBTREE oTree FROM 42,12 TO 122,254 OF oDlg CARGO

	oTree:bChange := {||a040Prompt(.f.)}	

	DEFINE 	SBUTTON 	oBt040Edi							;// Nome do objeto  
			FROM		132, 199 							;// Coordenadas de posicionamento
			TYPE    	11 									;// Tipo do botao - Edicao
			ENABLE OF 	oDlg  								;// Janela a qual pertence
  		   	ACTION 		A040Editar(cCodLoc,cA040DLoc,nOpc)	 // Acao a ser executada

	DEFINE 	SBUTTON FROM	132, 227 	;// Coordenadas de posicionamento
			TYPE    		2 			;// Tipo do botao - Cancelamento
			ENABLE OF 		oDlg  		;// Janela a qual pertence
  		   	ACTION 			oDlg:End()	 // Acao a ser executada

ACTIVATE MSDIALOG oDlg CENTERED ON INIT	Processa({|lEnd| A040MontaTree(cA040DLoc,cCodLoc,nOpc)},STR0010,STR0011,.F.) //"Aguarde"###"Montando Estrutura do Relacionamento"

RestArea(aAreaAnt)

DeleteObject(oTree)

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA040Alt  ³ Autor ³ Marco Aurelio        ³ Data ³ 23/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina alteracao de Locais                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA040Alt(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA040Alt(cAlias,nReg,nOpc)
Local cCodLoc   := JA3->JA3_CODLOC // Codigo doLocal
Local cA040DLoc := JA3->JA3_DESLOC	// Descricao do Local
Local cA040Cgc  := JA3->JA3_CGC
Local lAltOK    := .F.				// Determina houve confirmacao de alguma alteracao efetuada quando .t.
Local oDlg							// Objeto da janela de dados
Local oDescLoc                      // Objeto da Descricao do LOcal
Local oCGC

If !SoftLock("JA3")
	Return
EndiF

DEFINE MSDIALOG oDlg FROM  15,6 TO 309,537 TITLE cCadastro PIXEL

	@ 008,008 SAY   STR0008						SIZE 050,07 OF oDlg PIXEL  					//"Codigo Local:"
	@ 006,050 MSGET cCodLoc						SIZE 020,10 OF oDlg PIXEL  WHEN .f.
	@ 008,110 SAY   STR0009						SIZE  025,07 OF oDlg PIXEL	 			//"Descricao:"
	@ 006,145 MSGET oDescLoc Var cA040DLoc		SIZE 113,10 OF oDlg PIXEL PICTURE PesqPict('JA3','JA3_DESLOC') VALID A040GeraPai(cCodLoc,cA040DLoc,.t.)
	@ 023,008 SAY   STR0020						SIZE 025,07 OF oDlg PIXEL	 			//"C.N.P.J."
	@ 021,050 MSGET oCGC Var cA040Cgc			SIZE 113,10 OF oDlg PIXEL WHEN .F. PICTURE PesqPict('JA3','JA3_CGC')

	@ 035,008 TO 125, 258  LABEL '' OF oDlg  PIXEL

	DEFINE DBTREE oTree FROM 42,12 TO 122,254 OF oDlg CARGO

	oTree:bChange := {||a040Prompt(.t.)}	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Defini‡„o dos Bot”es Utilizados                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE 	SBUTTON 	oBt040Adi						;// Nome do objeto  
			FROM		132, 115 						;// Coordenadas de posicionamento
			TYPE    	4 								;// Tipo do botao - Adicionar 
			ENABLE OF 	oDlg  							;// Janela a qual pertence
  		   	ACTION 		A040Adiciona(cCodLoc,cA040DLoc) // Acao a ser executada

   	oBt040Adi:lReadOnly := .t.

	DEFINE 	SBUTTON 	oBt040Edi	    					;// Nome do objeto  
	        FROM		132, 143 							;// Coordenadas de posicionamento
			TYPE    	11 									;// Tipo do botao - Edicao
			ENABLE OF 	oDlg  								;// Janela a qual pertence
  		   	ACTION 		A040Editar(cCodLoc,cA040DLoc,nOpc)	 // Acao a ser executada

   	oBt040Edi:lReadOnly := .t.

	DEFINE 	SBUTTON 	oBt040Exc							;// Nome do objeto  
			FROM		132, 171 							;// Coordenadas de posicionamento
			TYPE    	3 									;// Tipo do botao - Exclusao
			ENABLE OF 	oDlg  								;// Janela a qual pertence
  		   	ACTION 		A040Editar(cCodLoc,cA040DLoc,4)  	 // Acao a ser executada

   	oBt040Exc:lReadOnly := .t.

	DEFINE 	SBUTTON FROM	132, 199 				  				 						;// Coordenadas de posicionamento
			TYPE    		1 						  				 						;// Tipo do botao - Confirmacao
			ENABLE OF 		oDlg  									 						;// Janela a qual pertence
  		   	ACTION 			( A040Confirma(cA040DLoc,oDlg,nOpc,cCodLoc,cA040Cgc),lIncOK := .t. ) 	 // Acao a ser executada

	DEFINE 	SBUTTON FROM	132, 227 							;// Coordenadas de posicionamento
			TYPE    		2 									;// Tipo do botao - Cancelamento
			ENABLE OF 		oDlg  								;// Janela a qual pertence
  		   	ACTION 			oDlg:End()// Acao a ser executada

ACTIVATE MSDIALOG oDlg CENTERED ON INIT	Processa({|lEnd| A040MontaTree(cA040DLoc,cCodLoc,nOpc)},STR0010,STR0011,.F.) VALID A040VerCan(lAltOK) //"Aguarde"###"Montando Estrutura do Relacionamento"

JA3->( msUnlock() )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA040Exc ³ Autor ³ Marco Aurelio         ³ Data ³ 23/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de exclusao de locais                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA040Exc(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA040Exc(cAlias,nReg,nOpc)
Local aAreaAnt  := GetArea()    	// Guarda ambiente anterior
Local lExcOK    := .F.				// Determina saida da janela de exclusao quando .t.
Local cCodLoc   := JA3->JA3_CODLOC	// Codigo do Local
Local cA040DLoc := JA3->JA3_DESLOC	// Descricao do Local
Local cA040Cgc  := JA3->JA3_CGC
Local oDlg	    					// Objeto da Janela de Dados
Local oCGC

If !SoftLock("JA3")
	Return
EndiF

DEFINE MSDIALOG oDlg FROM  15,6 TO 309,537 TITLE cCadastro PIXEL

	@ 008,008 SAY   STR0008					SIZE  050,07 OF oDlg PIXEL  				//"Codigo Local:"
	@ 006,050 MSGET cCodLoc                 SIZE 020,10 OF oDlg PIXEL  WHEN .f.

	@ 008,110 SAY   STR0009					SIZE  025,07 OF oDlg PIXEL	 			//"Descricao:"
	@ 006,145 MSGET oDescLoc Var cA040DLoc	SIZE 113,10 OF oDlg PIXEL WHEN .f.

	@ 023,008 SAY   STR0020					SIZE 025,07 OF oDlg PIXEL	 			//"C.N.P.J."
	@ 021,050 MSGET oCGC Var cA040Cgc		SIZE 113,10 OF oDlg PIXEL WHEN .F. PICTURE PesqPict('JA3','JA3_CGC')

	@ 035,008 TO 125, 258  LABEL '' OF oDlg  	PIXEL

	DEFINE DBTREE oTree FROM 42,12 TO 122,254 OF oDlg CARGO

  	oTree:bChange := {||a040Prompt(.f.)}	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Defini‡„o dos Bot”es Utilizados                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE 	SBUTTON 	oBt040Edi							;// Nome do objeto  
			FROM		132, 171 							;// Coordenadas de posicionamento
			TYPE    	11 									;// Tipo do botao - Edicao
			ENABLE OF 	oDlg  								;// Janela a qual pertence
  		   	ACTION 		A040Editar(cCodLoc,cA040DLoc,2) 	 // Acao a ser executada

	DEFINE 	SBUTTON FROM	132, 199 														;// Coordenadas de posicionamento
			TYPE    		1 																;// Tipo do botao - Confirmacao
			ENABLE OF 		oDlg  															;// Janela a qual pertence
  		   	ACTION 		   	( Iif(A040VerExc(.f.,cCodLoc,nOpc,@lExcOK),						;// Acao a ser executada	
  		   					A040AtuDados(nOpc,cCodLoc,cA040DLoc),),If(lExcOk,oDlg:End(),))	 // Abandona apos exclusao

	DEFINE 	SBUTTON FROM	132, 227 		;// Coordenadas de posicionamento
			TYPE    		2 				;// Tipo do botao - Cancelamento
			ENABLE OF 		oDlg  			;// Janela a qual pertence
  		   	ACTION 			oDlg:End()		 // Acao a ser executada

ACTIVATE MSDIALOG oDlg CENTERED ON INIT	Processa({|lEnd| A040MontaTree(cA040DLoc,cCodLoc,nOpc)},STR0010,STR0011,.F.)  //"Aguarde"###"Montando Estrutura do Relacionamento"

RestArea(aAreaAnt)

JA3->( msUnlock() )

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040Adiciona³ Autor ³ Marco Aurelio       ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de inclusao de Predios ou Salas dependendendo de    ³±±
±±³          ³ onde estiver posicionado o prompt. Caso estiver sobre o    ³±±
±±³          ³ item Pai trata-se da inclusao de Predio, caso contrario    ³±±
±±³          ³ sera incluida Sala para o Predio que estiver posicionado.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040Adiciona(cCodLoc,cA040DLoc)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCodLoc   = Codigo do Local                                 ³±±
±±³          ³cA040DLoc = Descricao do Local                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040Adiciona(cCodLoc,cA040DLoc)
Local oDlgEncho      	// DIALOG referente a Enchoice()
Local aAltera    := {}	// Campos exibidos na Enchoice()
Local aAltPE	 := {}  // Alimenta o aAltera com os campos informados no 'PE' AC040AltJA5
Local nAlt		 := 0
Local lPredio    := .F.	// Define tipo de inclusao ( Predio(.t.) ou Sala(.f.) )
Local nOpcA      := 0	// Conteudo de retorno da Enchoice()
Local nAndar     := 0	// Indexador de laco For/Next para incremento de Andares
Local cDescAndar := 0	// Descricao referente ao andar
Local cAlias     := ""	// Alias para edicao ( Predio ou Sala )
Local cTitulo    := "" 	// Titulo da janela
Local cCargo     := ""	// Chave atribuida como CARGO de cada nivel
Local nNivel     := ""	// Determina o nivel para insercao de itens

lPredio := Iif(Empty(oTree:GetCargo()),.T.,.F.)
cAlias  := If(lPredio,"JA4","JA5")	
INCLUI  := .T. // Forca tratamento de inclusao mesmo quando alteracao

dbSelectArea(cAlias)
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory(cAlias)
 
If lPredio

	aAltera := {"JA4_CODPRE","JA4_DESPRE","JA4_ANDAR","JA4_ANDINI","JA4_TERREO","JA4_CEP","JA4_END","JA4_NUMEND","JA4_COMPLE","JA4_BAIRRO","JA4_CIDADE","JA4_EST","JA4_OBSERV"}
	cTitulo := STR0012 //"Cadastro de Predios"
	
	M->JA4_CODLOC := cCodLoc
		
Else

	aAltera := 	{ "JA5_CODSAL", "JA5_DESCSA", "JA5_LUGAR" }

	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³Criado por Icaro Queiroz - 28/Junho/2007                      ³
	*³PE que retorna os campos adicionais que poderao ser alterados.³
	*³Devera retornar o array de uma posicao, exemplo:              ³
	*³ - aAltPE[1] = JA5_CAMPO1                                     ³
	*³ - aAltPE[2] = JA5_CAMPO2                                     ³
	*³ - aAltPE[3] = JA5_CAMPO3                                     ³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock( "AC040AltJA5" )
		aAltPE := ExecBlock( "AC040AltJA5", .F., .F. )
		If Len( aAltPE ) > 0
			For nAlt := 1 To Len( aAltPE )
				Aadd( aAltera, aAltPE[nAlt] )
			Next nAlt
		EndIf
	EndIf

	cTitulo := STR0013 //"Cadastro de Salas"

	M->JA5_CODLOC := cCodLoc
	M->JA5_CODPRE := SubStr(oTree:GetCargo(),7,6)
	M->JA5_ANDAR  := SubStr(oTree:GetCargo(),13,3)

EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTELA[0][0],aGETS[0]

DEFINE MSDIALOG oDlgEncho TITLE cTitulo FROM 9,0 TO TranslateBottom(.F.,28),80 OF oMainWnd

aPosEnch := {,,(oDlgEncho:nClientHeight - 4)/2,}  // ocupa todo o  espaço da janela

EnChoice(cAlias,Recno(),3,,,,, aPosEnch, aAltera, , , , , , ,.T. )

ACTIVATE MSDIALOG oDlgEncho ON INIT EnchoiceBar(oDlgEncho,{|| nOpca := 1,If(Obrigatorio(aGets,aTela) .and. (!lPredio .or. AC040VlTer()),oDlgEncho:End(),(nOpca:=0,.f.))},{|| nOpca := 0,oDlgEncho:End()})

If nOpcA == 1

	If lPredio

	   	oBt040Adi:lReadOnly := .t.
	   	
		cCargo :=  M->JA4_CODLOC+M->JA4_CODPRE+"P"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seleciona arquivo temporario de predios ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A040Select("TMPJA4")
		dbSetOrder(1) 
		RecLock("TMPJA4",.T.)	
	
		TMPJA4->JA4_FILIAL := xFilial("JA4")
		TMPJA4->JA4_CODLOC := M->JA4_CODLOC
		TMPJA4->JA4_CODPRE := M->JA4_CODPRE
		TMPJA4->JA4_ANDAR  := M->JA4_ANDAR
		TMPJA4->JA4_DESPRE := M->JA4_DESPRE
		TMPJA4->JA4_TERREO := M->JA4_TERREO
		TMPJA4->JA4_ANDINI := M->JA4_ANDINI
		TMPJA4->JA4_CEP    := M->JA4_CEP
		TMPJA4->JA4_END    := M->JA4_END
		TMPJA4->JA4_NUMEND := M->JA4_NUMEND
		TMPJA4->JA4_COMPLE := M->JA4_COMPLE
		TMPJA4->JA4_BAIRRO := M->JA4_BAIRRO
		TMPJA4->JA4_CIDADE := M->JA4_CIDADE
		TMPJA4->JA4_EST    := M->JA4_EST
		TMPJA4->JA4_OBSERV := M->JA4_OBSERV
		TMPJA4->CARGO      := cCargo

		MsUnLock()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona predio como item da TREE ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oTree:AddItem( M->JA4_DESPRE	,;	// Label a ser exibido em cada nivel
		 				cCargo		 	,; // Chave de representacao deste nivel
		 				"FOLDER5"	 	,;	// Bitmap de representacao do item da TREE - Pasta fechada 
		 				"FOLDER6"    ,,,;	// Bitmap de representacao do item da TREE - Pasta aberta
		 				2)    				// Nivel da TREE para adicao de itens

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Loop para geracao dos niveis referentes aos andares ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nAndar := M->JA4_ANDINI - if( TMPJA4->JA4_TERREO == "1" .and. TMPJA4->JA4_ANDINI > 0, 1, 0 ) to ( M->JA4_ANDINI + TMPJA4->JA4_ANDAR ) - if( TMPJA4->JA4_TERREO == "1" .and. TMPJA4->JA4_ANDINI > 0, 2, 1 )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona TREE no nivel referente a predio ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea(oTree:cArqTree)
			dbSetOrder(4) // Ordem: Cargo
		
			oTree:TreeSeek( TMPJA4->JA4_CODLOC+TMPJA4->JA4_CODPRE+"P" )
		
			cCargo := TMPJA4->JA4_CODLOC+TMPJA4->JA4_CODPRE
			if nAndar < 0
				cCargo		+= StrZero( nAndar, 3 )+"A"
				cDescAndar	:= "SUBSOLO "+StrZero( nAndar*(-1), 2 )
			elseif nAndar == 0
				cCargo		+= "000A"
				cDescAndar	:= "TERREO"
			elseif nAndar >= M->JA4_ANDINI
				cCargo		+= StrZero( nAndar, 3 )+"A"
				cDescAndar	:= "ANDAR "+StrZero( nAndar, 3 )
			else
				loop
			endif
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Adiciona cada predio como nivel da TREE ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oTree:AddItem(	cDescAndar	,;	// Label a ser exibido em cada nivel
			 				cCargo		,; 	// Chave de representacao deste nivel
			 				"FOLDER5"	,;	// Bitmap de representacao do item da TREE - Pasta fechada 
			 				"FOLDER6",,	,;	// Bitmap de representacao do item da TREE - Pasta aberta
			 				2)    																// Nivel da TREE para adicao de itens
		
		Next nAndar            

	Else
		
		nNivel := Iif(Right(AllTrim(oTree:GetCargo()),1) # "S",2,1)
		cCargo := M->JA5_CODLOC+M->JA5_CODPRE+M->JA5_ANDAR+M->JA5_CODSAL+"S"
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seleciona arquivo temporario de Salas   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A040Select("TMPJA5")
		dbSetOrder(1)
		RecLock("TMPJA5",.T.)	

		TMPJA5->JA5_FILIAL := xFilial("JA5")
		TMPJA5->JA5_CODLOC := M->JA5_CODLOC
		TMPJA5->JA5_CODPRE := M->JA5_CODPRE
		TMPJA5->JA5_ANDAR  := M->JA5_ANDAR
		TMPJA5->JA5_CODSAL := M->JA5_CODSAL
		TMPJA5->JA5_DESCSA := M->JA5_DESCSA
		TMPJA5->JA5_LUGAR  := M->JA5_LUGAR 
		TMPJA5->CARGO      := cCargo

		MsUnLock()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona sala como item da TREE do predio³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oTree:AddItem( M->JA5_DESCSA	,;	// Label a ser exibido em cada nivel
		 				cCargo		 	,; // Chave de representacao deste nivel
		 				"FOLDER5"	 	,;	// Bitmap de representacao do item da TREE - Pasta fechada 
		 				"FOLDER6"    ,,,;	// Bitmap de representacao do item da TREE - Pasta aberta
		 				nNivel)    			// Nivel da TREE para adicao de itens

	EndIf
	
EndIf

Return(.t.)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040VerSala ³ Autor ³ Marco Aurelio       ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida entrada de Codigo da Sala                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040VerSala()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040VerSala()
Local lRet     := .f. // Conteudo de rtorno desta rotina
Local lFindJA5 := .f. // Determina se foi encontrada Sala no arquivo principal
Local lFindTMP := .f. // Determina se foi encontrada Sala no arquivo temporario                          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no cadastro de Salas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JA5")
dbSetOrder(1)

lFindJA5 := dbSeek(xFilial("JA5")+M->JA5_CODLOC+M->JA5_CODPRE+M->JA5_ANDAR+M->JA5_CODSAL)

A040Select("TMPJA5")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no arquivo temporario de Salas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFindTMP := dbSeek(M->JA5_CODLOC+M->JA5_CODPRE+M->JA5_ANDAR+M->JA5_CODSAL) 
If !lFindJA5 .or. ( lFindJA5 .and. lFindTMP )

	lRet := .t.                           
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o codigo ja existe no arquivo temporario de Salas e se esta como excluido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	A040Select("TMPJA5")
	dbSetOrder(1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o codigo ja existe no arquivo temporario de Salas e se esta como excluido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (lFindTMP) .and. (TMPJA5->EXCLUIR#"S")
	   lRet := .f.
	EndIf    
	
EndIf

If !lRet
	Help( " ", 1, "ACAA040_01")
EndIf

Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040VerPre  ³ Autor ³ Marco Aurelio       ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida entrada de Codigo do Predio                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040VerPre()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040VerPre()
Local lRet     := .f.		// Conteudo de retorno desta rotina
Local lFindJA4 := .f.		// Determina se foi encontrado Predio no arquivo principal
Local lFindTMP := .f.  	// Determina se foi encontrado Predio no arquivo temporario                         

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no cadastro de Predio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JA4")
dbSetOrder(1)

lFindJA4 := dbSeek(xFilial("JA4")+M->JA4_CODLOC+M->JA4_CODPRE)

A040Select("TMPJA4")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no arquivo temporario de Predio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFindTMP := dbSeek(M->JA4_CODLOC+M->JA4_CODPRE) 

If !lFindJA4 .or. ( lFindJA4 .and. lFindTMP )

	lRet := .t.                           
	
	A040Select("TMPJA4")
	dbSetOrder(1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o codigo ja existe no arquivo temporario de Predio e se esta como excluido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (lFindTMP) .and. (TMPJA4->EXCLUIR#"S")
	   lRet := .f.
	EndIf    
	
EndIf

If !lRet
	Help( " ", 1, "ACAA040_02" )
EndIf

Return(lRet)




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040GeraPai ³ Autor ³ Marco Aurelio       ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria nivel pai na estrutura TREEE						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040GeraPai(cCodLoc,cA040DLoc,lValid)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodLoc   = Codigo do local                                ³±±
±±³          ³ cA040DLoc = Descricao do local                             ³±±
±±³          ³ lValid    = Determina se a funcao foi chamada do VALID     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040GeraPai(cCodLoc,cA040DLoc,lValid)
Local aAreaAnt := GetArea()	// Guarda ambiente anterior
Local cKey     := ""		// Chave para posicionamento do arquivo temporario ( Predio ou Sala )
Local lRet     := .F.		// BitMap pasta aberta

If !Empty(cA040DLoc) 

	If !lPai .and. (INCLUI .or. !lValid)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona nivel pai da TREE - Unico³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DBADDTREE oTree	PROMPT 	 cA040DLoc		 		;// Label a ser exibido em cada nivel 
						RESOURCE "FOLDER6","FOLDER5"	;// Bitmap de representacao dos niveis
						CARGO	 Space(30)				 // Chave de represntacao deste nivel
						
		DBENDTREE oTree                   

		oTree:Refresh()
		
		lPai := .T.

		If INCLUI
			oBt040Adi:lReadOnly := .f. 	
		EndIf   	
				
	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona TREE no nivel do item pai ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea(oTree:cArqTree)
		dbSetOrder(4) // Ordem: Cargo

		// Guarda chave antes de posicionar no nivel do item pai
		cKey := AllTrim(oTree:GetCargo())

		oTree:TreeSeek(Space(30))
                                         
		// Verifica se a descricao foi alterada
		If oTree:GetPrompt() # cA040DLoc
			//Forca atualizacao do Prompt considerando possivel alteracao no campo Descricao do Local
			oTree:ChangePrompt(cA040DLoc)
		Else	
			// Caso a descricao nao tenha sido alterada, volta para o item original
			oTree:TreeSeek(cKey)
		EndIf

	EndIf
		
	lRet := .T.

EndIf

RestArea(aAreaAnt)

Return(lRet)





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040MontaTree³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Montagem da Tree para Visualizacao, Alteracao e Exclusao   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A0400MontaTree()                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040MontaTree(cA040DLoc,cCodLoc,nOpc)
Local aAreaAnt   := GetArea()	// Guarda ambiente anterior
Local cCargo     := Space(30)	// Chave atribuida como CARGO de cada nivel
Local nInd	     := 0			// Indexador de laco For/Next
Local nAndar     := 0			// Indexador de laco For/Next - Andares
Local cDescAndar := 0			// Descricao refernte ao andar
Local cKeyJA5    := ""			// Chave de pesquisa do arquivo de Salas

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para limpeza dos arquivos temporarios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A040LimpaTmp()

lPai := .f.

oTree:BeginUpdate()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera nivel referente ao Local(Pai)           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A040GeraPai(cCodLoc,cA040DLoc,.f.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo de Predios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("JA4") // Cadastro de Locais X Predios
DbSetOrder(1)       // Ordem: Local + Predio 
DbSeek(xFilial("JA4")+cCodLoc)

ProcRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Loop para selecionar todos os Predios referentes ao Local ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ( !Eof()) .And. (JA4->JA4_FILIAL+JA4->JA4_CODLOC == xFilial("JA4")+cCodLoc)

	IncProc() // Incrementa regua de processamento

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona TREE no nivel do item pai ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(oTree:cArqTree)
	dbSetOrder(4) // Ordem: Cargo

	oTree:TreeSeek(Space(30)) 
	
	cCargo := JA4->JA4_CODLOC+JA4->JA4_CODPRE+"P"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona cada predio como nivel da TREE ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTree:AddItem( JA4->JA4_DESPRE	,;	// Label a ser exibido em cada nivel
	 				cCargo		 	,; // Chave de representacao deste nivel
	 				"FOLDER5"	 	,;	// Bitmap de representacao do item da TREE - Pasta fechada 
	 				"FOLDER6"    ,,,;	// Bitmap de representacao do item da TREE - Pasta aberta
	 				2)    				// Nivel da TREE para adicao de itens

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona arquivo temporario de predios ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	A040Select("TMPJA4") 	// Arquivo temporario de Predios
	dbSetOrder(1) 			// Ordem: JA4_CODLOC+JA4_CODPRE

	RecLock("TMPJA4",.T.)	

	For nInd := 1 To Fcount()
		If AllTrim(Field(nInd))=="EXCLUIR"
			FieldPut(nInd,Iif(nOpc==4,"S"," "))
        ElseIf AllTrim(Field(nInd))=="CARGO"
			FieldPut(nInd,cCargo)
        Else
       		FieldPut(nInd,JA4->(FieldGet(nInd)))
		EndIf
	Next nInd

	MsUnLock()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Loop para geracao dos niveis referentes aos andares ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nAndar := JA4->JA4_ANDINI - if( JA4->JA4_TERREO == "1" .and. JA4->JA4_ANDINI > 0, 1, 0 ) to ( JA4->JA4_ANDINI+JA4->JA4_ANDAR ) - if( JA4->JA4_TERREO == "1" .and. JA4->JA4_ANDINI > 0, 2, 1 )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona TREE no nivel referente a predio ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea(oTree:cArqTree)
		dbSetOrder(4) // Ordem: Cargo
	
		oTree:TreeSeek(JA4->JA4_CODLOC+JA4->JA4_CODPRE+"P")
	
		cCargo  := JA4->JA4_CODLOC+JA4->JA4_CODPRE
		cKeyJA5 := JA4->JA4_CODLOC+JA4->JA4_CODPRE
		
		if nAndar < 0
			cCargo		+= StrZero( nAndar, 3 )+"A"
			cKeyJA5		+= StrZero( nAndar, 3 )
			cDescAndar	:= "SUBSOLO "+StrZero( nAndar*(-1), 2 )
		elseif nAndar == 0
			cCargo		+= "000A"
			cKeyJA5		+= "000"
			cDescAndar	:= "TERREO"
		elseif nAndar >= JA4->JA4_ANDINI
			cCargo		+= StrZero( nAndar, 3 )+"A"
			cKeyJA5		+= StrZero( nAndar, 3 )
			cDescAndar	:= "ANDAR "+StrZero( nAndar, 3 )
		else
			loop
		endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona cada predio como nivel da TREE ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oTree:AddItem( cDescAndar	,;	// Label a ser exibido em cada nivel
		 				cCargo		,; 	// Chave de representacao deste nivel
		 				"FOLDER5"	,;	// Bitmap de representacao do item da TREE - Pasta fechada 
		 				"FOLDER6",,	,;	// Bitmap de representacao do item da TREE - Pasta aberta
		 				2)    																// Nivel da TREE para adicao de itens
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona TREE no nivel referente a predio ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea(oTree:cArqTree)
		dbSetOrder(4) // Ordem: Cargo
	
		oTree:TreeSeek(cCargo)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona arquivo de Salas   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("JA5") // Cadastro de Locais X Predios X Salas
		DbSetOrder(1)       // Ordem: Local + Predio + Andar + Sala
		DbSeek(xFilial("JA5")+cKeyJA5)
	                            
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Loop para selecionar todas as Salas referentes ao Predio ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While ( !Eof()) .And. (JA5->JA5_FILIAL+JA5->JA5_CODLOC+JA5->JA5_CODPRE+JA5->JA5_ANDAR == xFilial("JA5")+cKeyJA5)
			
			cCargo :=  JA5->JA5_CODLOC+JA5->JA5_CODPRE+JA5->JA5_ANDAR+JA5->JA5_CODSAL+"S"

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Adiciona cada sala como item da TREE do predio ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oTree:AddItem( JA5->JA5_DESCSA	,;	// Label a ser exibido em cada nivel
			 				cCargo		 	,; // Chave de representacao deste nivel
			 				"FOLDER5"	 	,;	// Bitmap de representacao do item da TREE - Pasta fechada 
			 				"FOLDER6"    ,,,;	// Bitmap de representacao do item da TREE - Pasta   aberta
							2)     	    		// Nivel da TREE para adicao de itens
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seleciona arquivo temporario de Salas   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			A040Select("TMPJA5") // Arquivo temporario de Predios
			dbSetOrder(1)
			RecLock("TMPJA5",.T.)	
		
			For nInd := 1 To Fcount()
	
				If AllTrim(Field(nInd))=="EXCLUIR"
					FieldPut(nInd,Iif(nOpc==4,"S"," "))
		        ElseIf AllTrim(Field(nInd))=="CARGO"
					FieldPut(nInd,cCargo)
		        Else
		       		FieldPut(nInd,JA5->(FieldGet(nInd)))
				EndIf
					
			Next nInd
		
			MsUnLock()
			
			DbSelectArea("JA5")
			DbSkip()
			
		EndDo
		
	Next nAndar            
	
	DbSelectArea("JA4")
	DbSkip()
	
EndDo

oTree:EndUpdate()
  
If (nOpc == 3)
	If oTree:nTotal == 1
		oBt040Adi:lReadOnly := .f. 	
	ElseIf oTree:nTotal > 1	
		oBt040Adi:lReadOnly := .f. 	
		oBt040Edi:lReadOnly := .f. 	
		oBt040Exc:lReadOnly := .f. 	
	EndIf	
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona TREE no nivel do item pai ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(oTree:cArqTree)
dbSetOrder(4) // Ordem: Cargo

oTree:TreeSeek(Space(30)) 

RestArea(aAreaAnt)

Return(.T.)





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040Confirma ³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Avalia se a operacao pode ser confirmada                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040Confirma(cA040DLoc,oDlg,nOpc,cCodLoc)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cA040DLoc = Descricao do local                              ³±±
±±³          ³oDlg      = Nome do objeto da Dialog principal   			  ³±±
±±³          ³nOpc      = Opcao selecionada na MBrowse                    ³±±
±±³          ³cCodLoc   = Codigo do local                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040Confirma(cA040DLoc,oDlg,nOpc,cCodLoc,cA040Cgc)

Local lOk := .F.

If Empty(cA040DLoc) 
	Help(' ',1,'ACAA040_03')
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se todos os dados do Local (Predio e Salas) foram cadastrados. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lOk := A040VerEstru(cCodLoc)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama rotina para atualizacao dos dados  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lOk
		A040AtuDados(nOpc,cCodLoc,cA040DLoc,cA040Cgc)

		oDlg:End()	
	EndIf
EndIf

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A040VerEstru ³ Autor ³ Marcos Cesar      ³ Data ³ 25/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o usuario informou toda a estrutura do Local.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040VerEstru(ExpC1)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do Local                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040VerEstru(cCodLocal)
Local nAndar  := 0
Local cAndar  := ""
Local lRet    := .T.
Local lNoSala := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Arquivo temporario JA4 (Locais x Predios).                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TMPJA4")
dbSetOrder(1)
dbSeek(cCodLocal)

If Found()
	While !Eof() .And. TMPJA4->JA4_CODLOC == cCodLocal

		If TMPJA4->EXCLUIR # "S"
	
		 	For nAndar := TMPJA4->JA4_ANDINI - if( TMPJA4->JA4_TERREO == "1" .and. TMPJA4->JA4_ANDINI > 0, 1, 0 ) To ( TMPJA4->JA4_ANDINI+TMPJA4->JA4_ANDAR ) - if( TMPJA4->JA4_TERREO == "1" .and. TMPJA4->JA4_ANDINI > 0, 2, 1 )

				if nAndar < 0
					cAndar := StrZero( nAndar, 3 )
				elseif nAndar == 0
					cAndar := "000"
				elseif nAndar >= TMPJA4->JA4_ANDINI
					cAndar := StrZero( nAndar, 3 )
				else
					loop
				endif
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa o Arquivo temporario JA5 (Locais x Predios x Salas).           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("TMPJA5")
				dbSetOrder(1)
				If dbSeek(cCodLocal + TMPJA4->JA4_CODPRE + cAndar)

					While TMPJA5->(JA5_CODLOC+JA5_CODPRE+JA5_ANDAR) == cCodLocal+TMPJA4->JA4_CODPRE+cAndar
		
						If TMPJA5->EXCLUIR # "S"
							
							lNoSala := .f.
							
							Exit
						
						Else
							lNoSala := .t.
						EndIf
						
						TMPJA5->(dbSkip())
					
					Enddo	
				EndIf
				 
				If lNoSala

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ O Local/Predio/Andar nao tem salas cadastradas.                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Help(" ",1,"ACAA040_07",, STR0021 + AllTrim(TMPJA4->JA4_DESPRE), 4, 0)  // "Predio "
	
					lRet := .F.
	
					Exit

				EndIf
				
			Next	

		EndIf
			
		dbSelectArea("TMPJA4")
		dbSkip()
		
	EndDo
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ O Local nao tem predios cadastrados.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA040_08")

	lRet := .F.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040AtuDados ³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza dados das tabelas de Locais, Predios e Salas      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A0400AtuDados(nOpc,cCodLoc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpc     = Numero da opcao(1=Inc,2=Alt,3=Exc)               ³±±
±±³          ³cCodLoc  = Codigo do Local                                  ³±±
±±³          ³cA040DLoc= Descricao do local                               ³±±
±±³          ³cA040Cgc = CNPJ do Local                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040AtuDados(nOpc,cCodLoc,cA040DLoc,cA040Cgc)
Local aAreaAnt := GetArea() // Guarda ambiente anterior
Local cKey     := ""		 // Chave para refente 
Local nInd     := 0
Local cChave   := ""  // chave auxiliar para atualizacao da tabela JA9

Begin Transaction 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo de Locais para atualizacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JA3")
dbSetOrder(1)

If dbSeek(xFilial("JA3")+cCodLoc)

	If nOpc # 4 // Exclusao
	    RecLock("JA3",.F.)
		JA3->JA3_DESLOC := cA040DLoc
		JA3->JA3_CGC    := cA040Cgc
		MsUnlock()
	EndIf

Else
    
    RecLock("JA3",.T.)
    JA3->JA3_FILIAL := xFilial("JA3")
    JA3->JA3_CODLOC := cCodLoc
    JA3->JA3_DESLOC := cA040DLoc
    JA3->JA3_CGC    := cA040Cgc
	ConfirmSX8()
	MsUnlock()
	
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo temporario de Predios para inclusao/alteracao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A040Select("TMPJA4")
dbSetOrder(1)

dbGoTop()

While !Eof()                                                                     

	dbSelectArea("JA4") 	// Arquivo de Predios
	dbSetOrder(1)			// Ordem: Codigo do Local
	
	cKey := xFilial("JA4")+TMPJA4->JA4_CODLOC+TMPJA4->JA4_CODPRE

	If TMPJA4->EXCLUIR # "S"  // Exclusao

		If MsSeek(cKey)
	    	RecLock("JA4",.F.)
		Else
	    	RecLock("JA4",.T.)
	    EndIf	

		For nInd := 1 To (Fcount())
			FieldPut(nInd,TMPJA4->(FieldGet(nInd)))
		Next nInd
	
		MsUnlock()

    EndIf
    	
	A040Select("TMPJA4")
	dbSkip()

EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo temporario de Salas para atualizacao dos dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A040Select("TMPJA5")
dbSetOrder(1)

dbGoTop()

While !Eof()

	dbSelectArea("JA5") 	// Arquivo de Salas
	dbSetOrder(1)			// Ordem: Codigo do Local + Codigo do Predio + Andar + Codigo da Sala
	
	cKey := xFilial("JA5")+TMPJA5->JA5_CODLOC+TMPJA5->JA5_CODPRE+TMPJA5->JA5_ANDAR+TMPJA5->JA5_CODSAL

	If TMPJA5->EXCLUIR == "S"  // Exclusao

		If MsSeek(cKey)
	
		    RecLock("JA5",.F.)
	    
			DbDelete()
			MsUnlock()
		
		EndIf		
		
	Else

		If MsSeek(cKey)
	    	RecLock("JA5",.F.)
			cChave := "" //chave auxiliar para atualizacao da descricao da sala na tabela JA9
			for nInd := 1 to 5
				cChave += TMPJA5->(FieldGet(nInd))
			next nInd
		Else
	    	RecLock("JA5",.T.)
	    EndIf	

		For nInd := 1 To (Fcount())
			FieldPut(nInd,TMPJA5->(FieldGet(nInd)))
		Next nInd
	    
		MsUnlock()
               
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a descricao da sala na tabela JA9³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if !Empty(cChave)
			JA9->( dbSetOrder(3))
			if JA9->( dbSeek(cChave))
				while cChave == JA9->(JA9_FILIAL+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL)
					RecLock("JA9",.F.)
					JA9->JA9_DSALA := TMPJA5->(FieldGet(6))
					JA9->( msUnlock() )
					JA9->( dbSkip() )
				end
			endif
		endif			
    EndIf	
	
	A040Select("TMPJA5")
	dbSkip()

EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo temporario de Predios para exclusao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A040Select("TMPJA4")
dbSetOrder(1)

dbGoTop()

While !Eof()                                                                     

	dbSelectArea("JA4") 	// Arquivo de Predios
	dbSetOrder(1)			// Ordem: Codigo do Local
	
	cKey := xFilial("JA4")+TMPJA4->JA4_CODLOC+TMPJA4->JA4_CODPRE

	If TMPJA4->EXCLUIR == "S"  // Exclusao

		If MsSeek(cKey)
		    RecLock("JA4",.F.)
			DbDelete()
			MsUnlock()
		EndIf		

    EndIf
    	
	A040Select("TMPJA4")
	dbSkip()

EndDo

End Transaction

RestArea(aAreaAnt)

Return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040Editar   ³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria tela de Enchoice para edicao de dados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A0400Editar()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCodLoc   = Codigo do Local                                 ³±±
±±³          ³cA040DLoc = Descricao do Local                              ³±±
±±³          ³nOpce     = Opcao selecionada                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040Editar(cCodLoc,cA040DLoc,nOpc)
Local oDlgEncho         // DIALOG referente a Enchoice()
Local lPredio    := .F.	// Define tipo de inclusao ( Predio ou Sala )
Local cAliasTMP  := ""	// Alias do arquivo temporario ( Predio ou Sala )
Local cTipoAnt   := ""	// Tipo do primeiro andar(Terreo S/N) original
Local aAltera    := {}	// Campos exibidos na Enchoice()
Local aAltPE	 := {}  // Alimenta o aAltera com os campos informados no 'PE' AC040AltJA5
Local nAlt		 := 0
Local nOpcA      := 0	// Conteudo de retorno da Enchoice()
Local nInd	     := 0	// Indexador de laco For/Next
Local cTitulo    := "" 	// Titulo da janela
Local cCargoS    := "" 	// Chave referente a sala
Local cAndar     := "" 	// Numero sequencial do andar
Local cDescAnd   := "" 	// Descricao do andar
Local nQtdAndar  := "" 	// Quantidade original de andares 
Local nAndIni    := "" 	// Andar inicial original
Local cKey       := "" 	// Chave para posicionamento do arquivo temporario ( Predio ou Sala )
Local cAlias     := ""	// Alias usado para geracao de variaveis de memoria a partir do 
						// SX3( Predio ou Sala )

If (nOpc # 4) .or. (nOpc == 4 .and. A040VerExc() )

	lPredio   := Iif(Right(AllTrim(oTree:GetCargo()),1) # "S",.T.,.F.)
	cAliasTMP := Iif(lPredio,"TMPJA4","TMPJA5")	
	cAlias    := Iif(lPredio,"JA4","JA5")	
	cKey      := AllTrim(oTree:GetCargo())
	
	If ( Empty(Right(AllTrim(oTree:GetCargo()),1)) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³O prompt esta posicionado no item Pai³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help( " ", 1, Iif(nOpc==4,"ACAA040_04","ACAA040_05"))
		
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona arquivo temporario de predios ou salas ³
		//³conforme item selecionado na TREE                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		DbSelectArea(cAliasTMP) 
		dbSetOrder(1)                   
		
	 	If MsSeek(cKey) 			
		
			ALTERA := .T. // Forca tramento de alteracao
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama rotina para geracao de variaveis de memoria  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ACAMemory(cAlias)
		 
			If lPredio
		
				cKey := TMPJA4->JA4_CODLOC+TMPJA4->JA4_CODPRE
		
				aAltera  := {"JA4_DESPRE","JA4_ANDAR","JA4_ANDINI","JA4_TERREO","JA4_CEP","JA4_END","JA4_NUMEND","JA4_COMPLE","JA4_BAIRRO","JA4_CIDADE","JA4_EST","JA4_OBSERV"}
				cTitulo  := STR0012 //"Cadastro de Predios"
				
				M->JA4_FILIAL := xFilial("JA4")
				M->JA4_CODLOC := cCodLoc
				M->JA4_CODPRE := TMPJA4->JA4_CODPRE
				M->JA4_DESPRE := TMPJA4->JA4_DESPRE
				M->JA4_ANDAR  := TMPJA4->JA4_ANDAR 
				M->JA4_ANDINI := TMPJA4->JA4_ANDINI
				M->JA4_TERREO := TMPJA4->JA4_TERREO 
				M->JA4_CEP    := TMPJA4->JA4_CEP
				M->JA4_END    := TMPJA4->JA4_END
				M->JA4_NUMEND := TMPJA4->JA4_NUMEND
				M->JA4_COMPLE := TMPJA4->JA4_COMPLE
				M->JA4_BAIRRO := TMPJA4->JA4_BAIRRO
				M->JA4_CIDADE := TMPJA4->JA4_CIDADE
				M->JA4_EST    := TMPJA4->JA4_EST
				M->JA4_OBSERV := TMPJA4->JA4_OBSERV
				M->EXCLUIR    := Iif(nOpc == 4,"S","N")    
				
				cTipoAnt  := M->JA4_TERREO
				nQtdAndar := TMPJA4->JA4_ANDAR
				nAndIni   := TMPJA4->JA4_ANDINI
	
			Else
			
				aAltera := 	{ "JA5_DESCSA", "JA5_LUGAR" }

				*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				*³Criado por Icaro Queiroz - 28/Junho/2007                      ³
				*³PE que retorna os campos adicionais que poderao ser alterados.³
				*³Devera retornar o array de uma posicao, exemplo:              ³
				*³ - aAltPE[1] = JA5_CAMPO1                                     ³
				*³ - aAltPE[2] = JA5_CAMPO2                                     ³
				*³ - aAltPE[3] = JA5_CAMPO3                                     ³
				*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ExistBlock( "AC040AltJA5" )
					aAltPE := ExecBlock( "AC040AltJA5", .F., .F. )
					If Len( aAltPE ) > 0
						For nAlt := 1 To Len( aAltPE )
							Aadd( aAltera, aAltPE[nAlt] )
						Next nAlt
					EndIf
				EndIf

				cTitulo := STR0013 //"Cadastro de Salas"
				cKey    := TMPJA5->JA5_CODLOC+TMPJA5->JA5_CODPRE+TMPJA5->JA5_ANDAR+TMPJA5->JA5_CODSAL
	
				M->JA5_FILIAL := xFilial("JA5")
				M->JA5_CODLOC := cCodLoc
				M->JA5_CODPRE := SubStr(oTree:GetCargo(),7,6)
				M->JA5_ANDAR  := SubStr(oTree:GetCargo(),13,3)
				M->JA5_CODSAL := TMPJA5->JA5_CODSAL
				M->JA5_DESCSA := TMPJA5->JA5_DESCSA
				M->JA5_LUGAR  := TMPJA5->JA5_LUGAR 
				M->EXCLUIR    := Iif(nOpc == 4,"S","N")
		
			EndIf	
	
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a entrada de dados do arquivo                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Private aTELA[0][0],aGETS[0]
		
		DEFINE MSDIALOG oDlgEncho TITLE cTitulo FROM 9,0 TO TranslateBottom(.F.,28),80 OF oMainWnd
		
		aPosEnch := {,,(oDlgEncho:nClientHeight - 4)/2,}  // ocupa todo o  espaço da janela
		
		EnChoice(cAlias,Recno(),nOpc,,,,, aPosEnch, aAltera, , , , , , ,.T. )
		
		ACTIVATE MSDIALOG oDlgEncho ON INIT EnchoiceBar(oDlgEncho,{|| nOpca := 1,If(Obrigatorio(aGets,aTela) .and. (!lPredio .or. AC040VlTer()),oDlgEncho:End(),(nOpca:=0,.f.))},{|| nOpca := 0,oDlgEncho:End()})
		
		If ( nOpcA == 1 ) 
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza arquivo temporario de Predios/Salas ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea(cAliasTMP) // Arquivo temporario 
			dbSetOrder(1)
		
			If MsSeek(cKey) 			
				
				RecLock(cAliasTMP,.F.)	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza campos do arquivo com variavel de memoria correspondente ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nInd := 1 To (Fcount()-1)
					FieldPut(nInd,&("M->"+(Field(nInd))))
				Next nInd
			
				MsUnLock()
				
				If lPredio 
			
					If ( nOpc == 4 ) // Exclusao
				
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Quando for exclusao de Predio deverao ser excluidas todas as Salas  ³
						//³ relacionadas a este												    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						A040Select("TMPJA5") // Arquivo temporario de Salas
						dbSetOrder(1)
						
						If MsSeek(cKey)
		
							While TMPJA5->JA5_CODLOC+TMPJA5->JA5_CODPRE == cKey
		
								RecLock("TMPJA5",.F.)	
								
								TMPJA5->EXCLUIR := "S"
		
		                     	dbSkip()
		                     	
							Enddo
		
						EndIf
	
					Else

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se houve alteracao da quantidade de andares atualiza nivel³
						//³referente ao Predio										 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If 	( M->JA4_ANDAR  # nQtdAndar ) .or.;
							( M->JA4_TERREO # cTipoAnt  ) .or.;
							( M->JA4_ANDINI # nAndIni   )   
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Posiciona TREE no nivel referente a predio ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							dbSelectArea(oTree:cArqTree)
							dbSetOrder(4) // Ordem: Cargo
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Elimina as salas do andar atual para inclui-las novamente conforme ³
							//³alteracao na quantidade de andares                                 ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							For nInd := ( nAndIni + nQtdAndar ) - Iif( cTipoAnt == "1" .and. nAndIni > 0, 2, 1 ) To nAndIni - Iif( cTipoAnt == "1" .and. nAndIni > 0, 1, 0 ) Step -1

								if nInd <= 0 .or. nInd >= nAndIni
									cAndar := StrZero( nInd, 3 )
								else
									loop
								endif
								
								If oTree:TreeSeek(TMPJA4->JA4_CODLOC+TMPJA4->JA4_CODPRE+cAndar+"A")

									oTree:DelItem()
																	
									TMPJA5->(dbSeek(M->JA4_CODLOC+M->JA4_CODPRE+cAndar))
									
									While TMPJA5->(JA5_CODLOC+JA5_CODPRE+JA5_ANDAR) ==  TMPJA4->(JA4_CODLOC+M->JA4_CODPRE+cAndar)
										
										RecLock("TMPJA5",.f.)
										
										TMPJA5->EXCLUIR := "S"	
	                                                                                                       
										TMPJA5->(MsUnLock())
										TMPJA5->(dbSkip())
	
									Enddo
							     
								EndIf
									
							Next nInd

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Loop para geracao dos niveis referentes aos andares ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							For nInd := M->JA4_ANDINI - if( M->JA4_TERREO == "1" .and. M->JA4_ANDINI > 0, 1, 0 ) To ( M->JA4_ANDINI+M->JA4_ANDAR ) - if( M->JA4_TERREO == "1" .and. M->JA4_ANDINI > 0, 2, 1 )
						     
								if nInd < 0
									cAndar		:= StrZero( nInd, 3 )
									cDescAnd	:= "SUBSOLO "+StrZero( nInd*(-1), 2 )
								elseif nInd == 0
									cAndar		:= "000"
									cDescAnd	:= "TERREO"
								elseif nInd >= M->JA4_ANDINI
									cAndar		:= StrZero( nInd, 3 )
									cDescAnd	:= "ANDAR "+cAndar
								else
									loop
								endif

								oTree:TreeSeek(TMPJA4->JA4_CODLOC+TMPJA4->JA4_CODPRE+"P")
								
								cCargo := TMPJA4->JA4_CODLOC+TMPJA4->JA4_CODPRE
								cCargo += cAndar+"A"
							
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Adiciona nivel de andares na TREE ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								oTree:AddItem( 	cDescAnd	,;	// Label a ser exibido em cada nivel
								 				cCargo		,; 	// Chave de representacao deste nivel
								 				"FOLDER5"	,;	// Bitmap de representacao do item da TREE - Pasta fechada 
								 				"FOLDER6",,	,;	// Bitmap de representacao do item da TREE - Pasta aberta
								 				2)    			// Nivel da TREE para adicao de itens
								
								oTree:TreeSeek(cCargo)
								
								TMPJA5->(dbSeek(M->JA4_CODLOC+M->JA4_CODPRE+cAndar))

								While TMPJA5->(JA5_CODLOC+JA5_CODPRE+JA5_ANDAR) ==  TMPJA4->(M->JA4_CODLOC+M->JA4_CODPRE+cAndar)
                                                                                                       
									cCargoS := TMPJA5->(JA5_CODLOC+JA5_CODPRE+JA5_ANDAR+JA5_CODSAL)+"S"
		
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Adiciona sala como item da TREE do predio³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									oTree:AddItem( 	TMPJA5->JA5_DESCSA	,;		// Label a ser exibido em cada nivel
													cCargoS		 		,;  	// Chave de representacao deste nivel
									 				"FOLDER5"	 		,;		// Bitmap de representacao do item da TREE - Pasta fechada 
									 				"FOLDER6"    		,,,;	// Bitmap de representacao do item da TREE - Pasta aberta
									 				2)	    					// Nivel da TREE para adicao de itens

									RecLock("TMPJA5",.f.)
									
									TMPJA5->EXCLUIR := " "
                                                                                                       
									TMPJA5->(MsUnLock())
						    
									TMPJA5->(dbSkip())

								Enddo
								
								dbSelectArea(oTree:cArqTree)
								dbSetOrder(4) // Ordem: Cargo
								
								oTree:TreeSeek(cCargo)

							Next nInd
							
						EndIf
					EndIf	

				Else
 					oTree:ChangePrompt(TMPJA5->JA5_DESCSA) 
				EndIf
	                                        
			EndIf
			
			If M->EXCLUIR == "S"
				oTree:DelItem()
			EndIf	
	
		EndIf
			
		oTree:Refresh()
		oTree:SetFocus()
	
	EndIf

EndIf

Return(Nil)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040LimpaTmp ³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Limpa os arquivos temporarios                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040LimpaTmp()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040LimpaTmp()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa arquivo temporario de Predios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A040Select("TMPJA4")

__DbZap()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa arquivo temporario de Salas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A040Select("TMPJA5")

__DbZap()

Return(Nil)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040Prompt   ³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Habilita ou desbilita botoes quando posiciona prompt       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040Prompt()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³lUsado = Determina se os Botoes Exclui/Adcionar sao usados  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040Prompt(lUsado)
Local cTipoPrompt := Right(AllTrim(oTree:GetCargo()),1)

If Empty(cTipoPrompt)  		// Item Pai - desabilita botoes

	If lUsado
	 	oBt040Adi:lReadOnly := .f. 	
		oBt040Exc:lReadOnly := .t. 	
	EndIf
	
	oBt040Edi:lReadOnly := .t. 	

ElseIf cTipoPrompt == "P"  // Item Predio - desabilita botao de adicao

	If lUsado
		oBt040Exc:lReadOnly := .f. 	
 		oBt040Adi:lReadOnly := .t. 	
	EndIf
	
	oBt040Edi:lReadOnly := .f. 	

ElseIf cTipoPrompt == "A"  // Item Andar - desabilita botao de exclusao/Edicao

	If lUsado
		oBt040Exc:lReadOnly := .t. 	
 		oBt040Adi:lReadOnly := .f. 	
	EndIf
	
	oBt040Edi:lReadOnly := .t. 	
Else

	If lUsado
	 	oBt040Adi:lReadOnly := .f. 	
		oBt040Exc:lReadOnly := .f. 	
	EndIf	

	oBt040Edi:lReadOnly := .f. 	
	
EndIf

Return(.t.)






/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040VerExc   ³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica possibilidade de exclusao de um Local considerando³±±
±±³          ³ amarracao com outros arquivos                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A040VerExc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³lValid  = Determina se a rotina esta sendo chamada a partir ³±±
±±³          ³          VALID do campo JA4_ANDAR quando .T. ou de outro   ³±±
±±³          ³          ponto desta rotina quando .F.                     ³±±
±±³          ³cKeyPai = Chave passada quando selecionada opcao de Exclusao³±±
±±³          ³          na ACmBrowse()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040VerExc(lValid,cKeyPai,nOpc,lExcOK)
Local cKeyLoc := ""         // Chave para pesquisa de local no arquivo JA9
Local lRet    := .T.		// Conteudo de retorno
Local cTipo   := "" 		// Tipo de manutencao, Local, Predio ou Sala
Local cMens   := "" 		// Mensagem de alerta 
Local aKeyLoc    := {}		// Array com a chave de busca quando o andar inicial for alterado
Local nCntFor    := 0		// Controle do For / Next
Local nPriAndar1 := 0		// Primeiro andar - antes da alteracao
Local nPriAndar2 := 0		// Primeiro andar - apos a alteracao
Local nUltAndar1 := 0		// Ultimo andar - antes da alteracao
Local nUltAndar2 := 0 		// Ultimo andar - apos a alteracao

Default lValid  := .f.
Default cKeyPai := ""

If !lValid
	cTipo := If(!Empty(cKeyPai)," ",Right(AllTrim(oTree:GetCargo()),1))
   If cTipo == " "		// Local
		cKeyLoc := cKeyPai
   ElseIf cTipo == "P" // Predio
		cKeyLoc := Left(oTree:GetCargo(),12)
   ElseIf cTipo == "S"  // Sala
		cKeyLoc := Left(oTree:GetCargo(),18)
   EndIf
Else
	nPriAndar1 := TMPJA4->JA4_ANDINI - if( TMPJA4->JA4_TERREO == "1" .and. TMPJA4->JA4_ANDINI > 0, 1, 0 )
	nPriAndar2 := M->JA4_ANDINI - if( M->JA4_TERREO == "1" .and. M->JA4_ANDINI > 0, 1, 0 )
	nUltAndar1 := ( TMPJA4->JA4_ANDINI + TMPJA4->JA4_ANDAR ) - if( TMPJA4->JA4_TERREO == "1" .and. TMPJA4->JA4_ANDINI > 0, 2, 1 )
	nUltAndar2 := ( M->JA4_ANDINI + M->JA4_ANDAR ) - if( M->JA4_TERREO == "1" .and. M->JA4_ANDINI > 0, 2, 1 )
	If nUltAndar2 <	nUltAndar1
		for nCntFor := ( nUltAndar2 + 1 ) to nUltAndar1
			aAdd( aKeyLoc, M->JA4_CODLOC + M->JA4_CODPRE + StrZero(nCntFor,3) )			
		next nCntFor
	ElseIf (M->JA4_TERREO #	TMPJA4->JA4_TERREO) .and. (TMPJA4->JA4_TERREO == "1")
		cKeyLoc := M->JA4_CODLOC + M->JA4_CODPRE+"000"
	ElseIf nPriAndar2 > nPriAndar1
		for nCntFor := nPriAndar1 to ( nPriAndar2 - 1 )
			aAdd( aKeyLoc, M->JA4_CODLOC + M->JA4_CODPRE + StrZero(nCntFor,3) )
		next nCntFor
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o item selecionado pode ser excluido ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JA9->( dbSetOrder(3) )		// Ordem: Local+Predio+Andar+Sala  
JBO->( dbSetOrder(2) )		// Ordem: Local+Predio+Andar+Sala  

If !Empty(aKeyLoc)
	For nCntFor := 1 To Len(aKeyLoc)
		If JBO->(dbSeek(xFilial("JBO")+aKeyLoc[nCntFor])) .or. JA9->(dbSeek(xFilial("JA9")+aKeyLoc[nCntFor]))
			Help( " ", 1, "ACAA040_06")	// Exclusao nao pode ser efetuada
			lRet := .f.
			Exit
		Endif
	Next nCntFor
ElseIf ! Empty(cKeyLoc) .and. (JBO->(dbSeek(xFilial("JBO")+cKeyLoc)) .or. JA9->(dbSeek(xFilial("JA9")+cKeyLoc)))
	Help( " ", 1, "ACAA040_06")	// Exclusao nao pode ser efetuada
	lRet := .f.
Else
	If nOpc == 4 // Opcao de Exclusao generica - MBrowse
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe predio ou sala para mostrar alerta ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JA4->( dbSetOrder(1) )		// Ordem: Local...
		JA5->( dbSetOrder(1) )		// Ordem: Local...
		
		if JA4->(dbSeek(xFilial("JA4")+cKeyLoc)) .OR. JA5->(dbSeek(xFilial("JA5")+cKeyLoc))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mostra tela de alerta a respeito da exclusao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMens := STR0014+chr(13)  //"A confirmacao deste procedimento implicara na exclusao do Local,"
			cMens += STR0015+chr(13)  //"bem como de todos os Predios e Salas a este relacionados."
			cMens += STR0016+chr(13)  //"Verifique se este Local pode ser realmente excluido."
			
			IF !MsgNoYes(cMens,STR0017)  //"ATEN€O"
				lRet := .f.
			Else
				lExcOk := .t.
			Endif
			
		Else   
		
			lExcOk := .t.

		Endif
		
	EndIf
EndIf
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A040VerCan   ³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se acao de cancelameno pode ser efetivada         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A040VerCan(lOK)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³lOk   = Determina se houve confirmacao dos dados quando .t. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA040                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A040VerCan(lOK)
Local lRet  := .T.	// Conteudo de retorno
Local cMens := "" 	// Mensagem de alerta 

If !lOk
        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta mensagem a ser exibida para o usuario ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	
	cMens := STR0022 + chr (13) // "Confirma manutençoes efetuadas."
	

		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra tela de alerta a respeito do cancelamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF !MsgNoYes(cMens,STR0017)  //"ATEN€O"
		lRet := .f. 
		 
	Endif

EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A040GerJA4ºAutor  ³Edney Souza         º Data ³  03/26/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera TMPJA4                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A040GerJA4()

Local aStruct

dbSelectArea("JA4") // Locais X Predios

aStruct := dbStruct()

Aadd(aStruct, {"EXCLUIR","C",1,0})
Aadd(aStruct, {"CARGO"  ,"C",1,0})

cArqJA4  := CriaTrab(aStruct)
cIndJA41 := Left(cArqJA4,7)+"A"
cIndJA42 := Left(cArqJA4,7)+"B"

dbUseArea(.T.,, cArqJA4, "TMPJA4", .F., .F. )
IndRegua("TMPJA4",cIndJA41,"JA4_CODLOC+JA4_CODPRE",,,STR0007)	//"Selecionando Registros..."
IndRegua("TMPJA4",cIndJA42,"JA4_DESPRE",,,STR0007)  				//"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cIndJA41 + OrdBagExt())
dbSetIndex(cIndJA42 + OrdBagExt())

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A040GerJA5ºAutor  ³Edney Souza         º Data ³  03/26/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera TMPJA5                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A040GerJA5()

Local aStruct

dbSelectArea("JA5") // Locais X Predios X Salas

aStruct := dbStruct()

Aadd(aStruct, {"EXCLUIR","C",1,0})
Aadd(aStruct, {"CARGO"  ,"C",1,0})

cArqJA5  := CriaTrab(aStruct)
cIndJA51:= Left(cArqJA5,7)+"A"
cIndJA52:= Left(cArqJA5,7)+"B"

dbUseArea( .T.,, cArqJA5, "TMPJA5", .F., .F. )
IndRegua("TMPJA5",cIndJA51,"JA5_CODLOC+JA5_CODPRE+JA5_ANDAR+JA5_CODSAL",,,STR0007)//"Selecionando Registros..." //"Selecionando Registros..."
IndRegua("TMPJA5",cIndJA52,"JA5_DESCSA",,,STR0007)  								//"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cIndJA51 + OrdBagExt())
dbSetIndex(cIndJA52 + OrdBagExt())

Return NIL



Function A040Select(cAlias)
If Select(cAlias) = 0
	If cAlias == "TMPJA4"
		A040GerJA4()
	Else
		A040GerJA5()
	EndIF
EndIf

Return (DbSelectArea(cAlias))



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC040VlTer º Autor ³ Rafael / Gustavo   º Data ³ 24/03/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validar o cadastro dos andares e salas                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC040VlTer()

local lRet := .T.

if M->JA4_ANDAR <= 0
	Help( " ", 1, "ACAA040_09")	//Quantidade de andares deve ser maior que zero.
								//Informe a quantidade de andares, sendo que prédios térreos possuem 1 andar.
	lRet := .F.
elseif M->JA4_ANDINI == 0 .and. ( M->JA4_TERREO <> "1" .or. M->JA4_ANDAR <> 1 )
	Help( " ", 1, "ACAA040_10")	//Andar inicial somente pode ser zero quando o prédio for térreo.
								//Para cadastrar um prédio térreo, informa SIM no campo Térreo, 1 na Qtd. Andar e zero no campo Andar Inicial.
	lRet := .F.
elseif M->JA4_ANDINI <> 0 .and. ( M->JA4_TERREO == "1" .and. M->JA4_ANDAR == 1 )
	Help( " ", 1, "ACAA040_11")	//Prédios térreos devem ter andar inicial igual zero.
								//Para cadastrar um prédio térreo, informa SIM no campo Térreo, 1 na Qtd. Andar e zero no campo Andar Inicial.
	lRet := .F.
endif

Return( lRet )
                                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Altera o registro corrente                            ³
//³    4 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aRotina 	:= 	{ 	{ STR0001, "AxPesqui"  		, 0, 1},; 			  //"Pesquisar"
						  	{ STR0002, "ACA040Vis"		, 0, 2},;	 		  //"Visualizar"
						  	{ STR0004, "ACA040Alt"		, 0, 3, 82},; 		  //"Alterar"
						  	{ STR0005, "ACA040Exc"		, 0, 4, 3}} 		  //"Excluir"


Return aRotina