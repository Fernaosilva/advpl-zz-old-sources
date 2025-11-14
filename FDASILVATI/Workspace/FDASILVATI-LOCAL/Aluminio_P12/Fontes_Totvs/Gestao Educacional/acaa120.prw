#INCLUDE "Acaa120.CH"    
#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA120  ³ Autor ³ Marco Aurelio         ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastramento de Gabarito;                                 ³±±
±±³          ³                  Gabarito X Questoes						  ³±±
±±³          ³                  Gabarito X Questoes X Respostas           ³±±
±±³          ³                                                            ³±±
±±³          ³ Esta rotina permite o cadastramento dos Gabaritos para,    ³±±
±±³          ³ cada fase do processo seletivo, com isso o sistema pode    ³±±
±±³          ³ realizar o processo de selecao dos alunos. Esses gabaritos ³±±
±±³          ³ podem ser utilizados para qualquer tipo de avaliacao que a ³±±
±±³          ³ entidade realiza(Processo Seletivo, Provas, etc..)         ³±±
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
Function ACAA120()
Local aStruct  := {} 	// Array auxiliar para criacao de arquivos temporarios
Local cIndJAM1 := ""	// Arquivo de indice temporario
Local cIndJAN1 := ""	// Arquivo de indice temporario


Private aRotina     := MenuDef() //Implementa menu funcional					  	  	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro   := STR0006	//"Cadastro de Gabaritos"
Private cArqJAM     := ""  		// Nome do arquivo temporario referente ao cadastro de Questoes
Private cArqJAN     := "" 		// Nome do arquivo temporario referente ao cadastro de Respostas
Private lPai        := .f.		// Define-se nivel referente ao Gabarito(Pai) ja foi criado
Private oBt120Adi  				// Objeto Botao Adiciona
Private oBt120Edi  				// Objeto Botao Edita
Private oBt120Exc 				// Objeto Botao Exclui
Private oTree   				// Objeto TREE

Private aQuesDis :={} // array para garantir que nao sera cadastrada duas respostas para dissertativas usado em A120Adiciona
 
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()
          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza alguns ajustes no dicionario de dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria arquivo temporario para o cadastro de Questoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAM") // Gabarito X Questoes

aStruct := dbStruct()

Aadd(aStruct, {"EXCLUIR","C",1,0})
Aadd(aStruct, {"CARGO"  ,"C",1,0})

cArqJAM  := CriaTrab(aStruct)
cIndJAM1 := CriaTrab(Nil, .F.)

dbUseArea(.T.,, cArqJAM, "TMPJAM", .F., .F. )
IndRegua("TMPJAM",cIndJAM1,"JAM_CODGAB+JAM_CODQUE",,,STR0007)  //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cIndJAM1 + OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria arquivo temporario para o cadastro de Respostas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAN") // Gabaritos X Questoes X Respostas

aStruct := dbStruct()

Aadd(aStruct, {"EXCLUIR","C",1,0})
Aadd(aStruct, {"CARGO"  ,"C",1,0})

cArqJAN  := CriaTrab(aStruct)
cIndJAN1 := CriaTrab('', .F.)

dbUseArea( .T.,, cArqJAN, "TMPJAN", .F., .F. )
IndRegua("TMPJAN",cIndJAN1,"JAN_CODGAB+JAN_CODQUE+JAN_CODRES",,,STR0007) //"Selecionando Registros..." //"Selecionando Registros..."

dbClearIndex()
dbSetIndex(cIndJAN1 + OrdBagExt())

dbSelectArea("JAL") // Gabaritos
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACmBrowse( 6, 1,22,75,"JAL")

DbSelectArea("TMPJAM")
DbCloseArea()

FErase(cArqJAM+GetDBExtension())
FErase(cIndJAM1+OrdBagExt())

DbSelectArea("TMPJAN")
DbCloseArea()

FErase(cArqJAN+GetDBExtension())
FErase(cIndJAN1+OrdBagExt())

Return(.T.)




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA120Vis ³ Autor ³ Marco Aurelio         ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de visualizacao de Gabaritos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA120Vis(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA120Vis(cAlias,nReg,nOpc)
Local cCodigo  := JAL->JAL_CODIGO 	// Codigo do Gabarito
Local cA120Desc:= JAL->JAL_DESC	// Descricao do Gabarito
Local aAreaAnt := GetArea()		// Guarda ambiente anterior
Local oDlg							// Objeto janela de dados
Local oDesc                			// Objeto Descricao do Gabarito

DEFINE MSDIALOG oDlg FROM  15,6 TO 299,537 TITLE cCadastro PIXEL

@ 008,008 SAY   OemToAnsi(STR0008)	SIZE 050,07 OF oDlg PIXEL  			//"Codigo Gabarito:"
@ 006,050 MSGET cCodigo            	SIZE 020,10 OF oDlg PIXEL WHEN .f.
@ 008,110 SAY   OemToAnsi(STR0009) 	SIZE 025,07 OF oDlg PIXEL	 		//"Descricao:"
@ 006,145 MSGET oDesc Var cA120Desc	SIZE 113,10 OF oDlg PIXEL WHEN .f.

@ 025,008 TO 115, 258  LABEL '' OF oDlg  	PIXEL

DEFINE DBTREE oTree FROM 32,12 TO 112,254 OF oDlg CARGO

DEFINE 	SBUTTON FROM	122, 199 								;// Coordenadas de posicionamento
			TYPE    		11 										;// Tipo do botao - Edicao
			ENABLE OF 		oDlg  									;// Janela a qual pertence
  		   	ACTION 			A120Editar(cCodigo,cA120Desc,nOpc) // Acao a ser executada

DEFINE 	SBUTTON FROM	122, 227 	;// Coordenadas de posicionamento
			TYPE    		2 			;// Tipo do botao - Cancelamento
			ENABLE OF 		oDlg  		;// Janela a qual pertence
  		   	ACTION 			oDlg:End()	 // Acao a ser executada

ACTIVATE MSDIALOG oDlg CENTERED ON INIT Processa({|lEnd| A120MontaTree(cA120Desc,cCodigo,nOpc)},STR0010,STR0011,.F.)  //"Aguarde"###"Montando Estrutura do Relacionamento"

RestArea(aAreaAnt)

Return(Nil)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA120Inc  ³ Autor ³ Marco Aurelio        ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina inclusao de Gabaritos                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA120In(eXPc1,eXPn1,eXPn2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA120Inc(cAlias,nReg,nOpc)
Local nSaveSX8  := GetSX8Len()
Local cCodigo   := GetSxeNum("JAL","JAL_CODIGO")	// Pega proxima sequencia do Codigo de Gabarito
Local lIncOK    := .F.								// Determina houve confirmacao de alguma inclusao efetuada quando .t.
Local cA120Desc := Criavar("JAL->JAL_DESC")		// Incializa campo descricao conforme X3
Local oDlg                                   		// Objeto janela de dados
Local oDesc   	                         			// Objeto Descricao do Gabarito
Local nOpca     := 0

lPai := .f.

DEFINE MSDIALOG oDlg FROM  15,6 TO 299,537 TITLE cCadastro PIXEL

@ 008,008 SAY   OemToAnsi(STR0008)	SIZE 050,07 OF oDlg PIXEL  			//"Codigo Gabarito:"
@ 006,050 MSGET cCodigo            	SIZE 020,10 OF oDlg PIXEL  WHEN .f.
@ 008,110 SAY   OemToAnsi(STR0009) 	SIZE  025,07 OF oDlg PIXEL	 		//"Descricao:"
@ 006,145 MSGET oDesc Var cA120Desc	SIZE 113,10 OF oDlg PIXEL PICTURE PesqPict('JAL','JAL_DESC') VALID A120GeraPai(cCodigo,cA120Desc,.t.)

@ 025,008 TO 115, 258  LABEL '' OF oDlg  PIXEL

DEFINE DBTREE oTree FROM 32,12 TO 112,254 OF oDlg CARGO

A120LimpaTmp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defini‡„o dos Bot”es Utilizados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE 	SBUTTON 	oBt120Adi								;// Nome do objeto
FROM		122, 115 								;// Coordenadas de posicionamento
TYPE    	4 										;// Tipo do botao - Adicionar
ENABLE OF 	oDlg  									;// Janela a qual pertence
ACTION 		A120Adiciona(cCodigo,cA120Desc)	// Acao a ser executada

oBt120Adi:lReadOnly := .t.

DEFINE 	SBUTTON 	oBt120Edi	    					;// Nome do objeto
FROM		122, 143 							;// Coordenadas de posicionamento
TYPE    	11 									;// Tipo do botao - Edicao
ENABLE OF 	oDlg  								;// Janela a qual pertence
ACTION 		A120Editar(cCodigo,cA120Desc,nOpc) // Acao a ser executada

oBt120Edi:lReadOnly := .t.

DEFINE 	SBUTTON 	oBt120Exc						;// Nome do objeto
FROM		122, 171 						;// Coordenadas de posicionamento
TYPE    	3 								;// Tipo do botao - Exclusao
ENABLE OF 	oDlg  							;// Janela a qual pertence
ACTION 		A120Editar(cCodigo,cA120Desc,5)// Acao a ser executada

oBt120Exc:lReadOnly := .t.

DEFINE 	SBUTTON FROM	122, 199 				  					;// Coordenadas de posicionamento
TYPE    		1 						  					;// Tipo do botao - Confirmacao
ENABLE OF 		oDlg  										;// Janela a qual pertence
ACTION 			A120Confirma(cA120Desc,oDlg,nOpc,cCodigo,@nOpca,nSaveSX8)	 // Acao a ser executada

DEFINE 	SBUTTON FROM	122, 227 						;// Coordenadas de posicionamento
TYPE    		2 								;// Tipo do botao - Cancelamento
ENABLE OF 		oDlg  							;// Janela a qual pertence
ACTION 			If(Empty(cA120Desc) .or. A120VerCan(lIncOK),oDlg:End(),)// Acao a ser executada

ACTIVATE MSDIALOG oDlg CENTERED //ON INIT EnchoiceBar(oDlg, { || nOpca := 1, oDlg:End() }, { || nOpca := 0, oDlg:End() })

If nOpca == 0
	RollBackSX8()
EndIf

Return(.t.)




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA120Alt  ³ Autor ³ Marco Aurelio        ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina alteracao de Gabaritos                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA120Alt(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA120Alt(cAlias,nReg,nOpc)
Local nSaveSX8  := GetSX8Len()
Local cCodigo   := JAL->JAL_CODIGO	// Codigo do Gabarito
Local cA120Desc := JAL->JAL_DESC	// Descricao do Gabarito
Local lAltOK    := .F.				// Determina houve confirmacao de alguma alteracao efetuada quando .t.
Local oDlg							// Objeto da janela de dados
Local oDesc                      	// Objeto da Descricao do Gabarito

// bloqueia acesso simultaneo nos registros da JAM
if nOpc == 4 
	if !SoftLock("JAL")
		MsUnlock()
		Return
	endif
endif


DEFINE MSDIALOG oDlg FROM  15,6 TO 299,537 TITLE cCadastro PIXEL

@ 008,008 SAY   OemToAnsi(STR0008)	SIZE 050,07 OF oDlg PIXEL  			//"Codigo Gabarito:"
@ 006,050 MSGET cCodigo            	SIZE 020,10 OF oDlg PIXEL  WHEN .f.
@ 008,110 SAY   OemToAnsi(STR0009) 	SIZE 025,07 OF oDlg PIXEL	 		//"Descricao:"
@ 006,145 MSGET oDesc Var cA120Desc	SIZE 113,10 OF oDlg PIXEL PICTURE PesqPict('JAL','JAL_DESC') VALID A120GeraPai(cCodigo,cA120Desc,.t.)

@ 025,008 TO 115, 258  LABEL '' OF oDlg  PIXEL

DEFINE DBTREE oTree FROM 32,12 TO 112,254 OF oDlg CARGO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defini‡„o dos Bot”es Utilizados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE 	SBUTTON 	oBt120Adi							;// Nome do objeto
FROM		122, 115 							;// Coordenadas de posicionamento
TYPE    	4 									;// Tipo do botao - Adicionar
ENABLE OF 	oDlg  								;// Janela a qual pertence
ACTION 		A120Adiciona(cCodigo,cA120Desc) 	 // Acao a ser executada

oBt120Adi:lReadOnly := .t.

DEFINE 	SBUTTON 	oBt120Edi	    					;// Nome do objeto
FROM		122, 143 							;// Coordenadas de posicionamento
TYPE    	11 									;// Tipo do botao - Edicao
ENABLE OF 	oDlg  								;// Janela a qual pertence
ACTION 		A120Editar(cCodigo,cA120Desc,nOpc) // Acao a ser executada

oBt120Edi:lReadOnly := .t.

DEFINE 	SBUTTON 	oBt120Exc						;// Nome do objeto
FROM		122, 171 						;// Coordenadas de posicionamento
TYPE    	3 								;// Tipo do botao - Exclusao
ENABLE OF 	oDlg  							;// Janela a qual pertence
ACTION 		A120Editar(cCodigo,cA120Desc,5)// Acao a ser executada

oBt120Exc:lReadOnly := .t.

DEFINE 	SBUTTON FROM	122, 199 				  				  ;// Coordenadas de posicionamento
TYPE    		1 						  				  ;// Tipo do botao - Confirmacao
ENABLE OF 		oDlg  									  ;// Janela a qual pertence
ACTION 			A120Confirma(cA120Desc,oDlg,nOpc,cCodigo,,nSaveSX8)// Acao a ser executada

DEFINE 	SBUTTON FROM	122, 227 							;// Coordenadas de posicionamento
TYPE    		2 									;// Tipo do botao - Cancelamento
ENABLE OF 		oDlg  								;// Janela a qual pertence
ACTION 			If(A120VerCan(lAltOK),oDlg:End(),)// Acao a ser executada

ACTIVATE MSDIALOG oDlg CENTERED ON INIT Processa({|lEnd| A120MontaTree(cA120Desc,cCodigo,nOpc)},STR0010,STR0011,.F.)  //"Aguarde"###"Montando Estrutura do Relacionamento"

Return(.t.)





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA120Exc ³ Autor ³ Marco Aurelio         ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de exclusao de Gabaritos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA120Exc(eXPc1,eXPn1,eXPn2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA120Exc(cAlias,nReg,nOpc)
Local aAreaAnt := GetArea()    	// Guarda ambiente anterior
Local lExcOK   := .F.				// Determina saida da janela de exclusao quando .t.
Local cCodigo  := JAL->JAL_CODIGO	// Codigo do Gabarito
Local cA120Desc:= JAL->JAL_DESC	// Descricao do Gabarito
Local oDlg	    					// Objeto da Janela de Dados

// bloqueia acesso simultaneo nos registros da JAM
if nOpc == 5 
	if !SoftLock("JAL")
		MsUnlock()
		Return
	endif
endif

DEFINE MSDIALOG oDlg FROM  15,6 TO 299,537 TITLE cCadastro PIXEL

@ 008,008 SAY   OemToAnsi(STR0008)	SIZE 050,07 OF oDlg PIXEL  			//"Codigo Gabarito:"
@ 006,050 MSGET cCodigo            	SIZE 020,10 OF oDlg PIXEL  WHEN .f.
@ 008,110 SAY   OemToAnsi(STR0009) 	SIZE 025,07 OF oDlg PIXEL	 		//"Descricao:"
@ 006,145 MSGET oDesc Var cA120Desc	SIZE 113,10 OF oDlg PIXEL WHEN .f.

@ 025,008 TO 115, 258  LABEL '' OF oDlg  	PIXEL

DEFINE DBTREE oTree FROM 32,12 TO 112,254 OF oDlg CARGO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defini‡„o dos Bot”es Utilizados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE 	SBUTTON FROM	122, 171 							;// Coordenadas de posicionamento
TYPE    		11 									;// Tipo do botao - Edicao
ENABLE OF 		oDlg  								;// Janela a qual pertence
ACTION 			A120Editar(cCodigo,cA120Desc,nOpc) // Acao a ser executada

DEFINE 	SBUTTON FROM	122, 199 														;// Coordenadas de posicionamento
TYPE    		1 																;// Tipo do botao - Confirmacao
ENABLE OF 		oDlg  															;// Janela a qual pertence
ACTION 		   	( Iif(A120VerExc(nOpc,@lExcOK,cCodigo),						;// Acao a ser executada
(A120AtuDados(nOpc,cCodigo,cA120Desc),oDlg:End()),)) 	 // Abandona apos exclusao



DEFINE 	SBUTTON FROM	122, 227 	;// Coordenadas de posicionamento
TYPE    		2 			;// Tipo do botao - Cancelamento
ENABLE OF 		oDlg  		;// Janela a qual pertence
ACTION 			oDlg:End()	 // Acao a ser executada

ACTIVATE MSDIALOG oDlg CENTERED ON INIT Processa({|lEnd| A120MontaTree(cA120Desc,cCodigo,nOpc)},STR0010,STR0011,.F.)  //"Aguarde"###"Montando Estrutura do Relacionamento"

RestArea(aAreaAnt)

Return(Nil)






/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A120Adiciona³ Autor ³ Marco Aurelio             ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de inclusao de Questoes ou Respostas dependendendo de onde³±±
±±³          ³ estiver posicionado o prompt. Caso estiver sobre o item Pai      ³±±
±±³          ³ trata-se da inclusao de Questoes, caso contrario serao incluidas ³±±
±±³          ³ Respostas para a Questao em que estiver posicionado. 			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A120Adiciona(cCodigo,cA120Desc)                          		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCodigo   = Codigo do Gabarito                                 	³±±
±±³          ³cA120Desc = Descricao do Gabarito                              	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     		³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A120Adiciona(cCodigo,cA120Desc)
Local oDlgEncho      	// DIALOG referente a Enchoice()
Local aAltera   := {}	// Campos exibidos na Enchoice()
Local lQuest    := .F.	// Define tipo de inclusao ( Questoes ou Respostas )
Local nOpcA     := 0	// Conteudo de retorno da Enchoice()
Local cAlias    := ""	// Alias para edicao ( Questoes ou Respostas )
Local cTitulo   := "" 	// Titulo da janela
Local cCargo    := ""	// Chave atribuida como CARGO de cada nivel
Local nNivel    := ""	// Determina o nivel para insercao de itens
Local lExec     := .t. // Determina se Enchoice() pode ser executada quando Resposta
Local cPrompt   := .f. // Descricao exibida como titulo da TREE
Local lRet      := .T.
Local nCount     := 0

Local lQuesDis   :=.t.

lQuest := Iif(Empty(oTree:GetCargo()),.T.,.F.)
cAlias := If(lQuest,"JAM","JAN")
INCLUI := .T. // Forca tratamento de inclusao mesmo quando alteracao

dbSelectArea(cAlias)
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para geracao de variaveis de memoria  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAMemory(cAlias)

If lQuest
	
	aAltera := {"JAM_CODDIS","JAM_DESCR","JAM_CODQUE","JAM_TIPO","JAM_PESO"}
	cTitulo := STR0012 //"Cadastro de Questoes"
	
	M->JAM_CODGAB := cCodigo
	
Else
	
	cKey := AllTrim(oTree:GetCargo())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona arquivo temporario de Questoes ³
	//³conforme item selecionado na TREE        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("TMPJAM")
	TMPJAM->( dbSetOrder(1) )
	
	If TMPJAM->(dbSeek(cKey))
		
		aAltera := 	{"JAN_CODRES","JAN_PERC"}
		cTitulo := STR0013 //"Cadastro de Respostas"
		
		M->JAN_CODGAB := cCodigo
		M->JAN_CODDIS := TMPJAM->JAM_CODDIS
		M->JAN_CODQUE := TMPJAM->JAM_CODQUE
		        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inclui a questao para a disciplina no array somente se nao existir ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aScan( aQuesDis, { |x| x[1] == cCodigo .And. x[2] == TMPJAM->JAM_CODDIS .And. x[3] == TMPJAM->JAM_CODQUE } ) == 0
		
			aAdd(aQuesDis,{    cCodigo,;
							   TMPJAM->JAM_CODDIS,;
							   TMPJAM->JAM_CODQUE,;
							   TMPJAM->JAM_TIPO,})
		
		EndIf							   
		
	Else
		lExec := .f.
	EndIf
	
EndIf

If lExec
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a entrada de dados do arquivo                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aTELA[0][0],aGETS[0]
	
	DEFINE MSDIALOG oDlgEncho TITLE cTitulo FROM 9,0 TO TranslateBottom(.F.,28),80 OF oMainWnd
	
	aPosEnch := {,,(oDlgEncho:nClientHeight - 4)/2,}  // ocupa todo o  espaco da janela
	
	EnChoice(cAlias,Recno(),3,,,,, aPosEnch, aAltera, , , , , , ,.T. )
	
	ACTIVATE MSDIALOG oDlgEncho ON INIT EnchoiceBar(oDlgEncho,{|| nOpca := 1,If(Obrigatorio(aGets,aTela),oDlgEncho:End(),(nOpca:=0,.f.))},{|| nOpca := 0,oDlgEncho:End()})
	
	If nOpcA == 1
		
		If lQuest
			
			cCargo  :=  M->JAM_CODGAB+M->JAM_CODQUE+"Q"
			cPrompt :=  "QUESTAO - "+M->JAM_CODQUE
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera arquivo temporario de Questoes ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("TMPJAM")

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inclui a questao para a disciplina no array somente se nao existir ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aScan( aQuesDis, { |x| x[1] == cCodigo .And. x[2] == TMPJAM->JAM_CODDIS .And. x[3] == TMPJAM->JAM_CODQUE } ) == 0

				aAdd(aQuesDis,{M->JAM_CODGAB,;
							   M->JAM_CODDIS,;
							   M->JAM_CODQUE,;
							   M->JAM_TIPO,})
							   
			EndIf
					
			RecLock("TMPJAM",.T.)
			
			TMPJAM->JAM_FILIAL := xFilial("JAM")
			TMPJAM->JAM_CODGAB := M->JAM_CODGAB
			TMPJAM->JAM_CODDIS := M->JAM_CODDIS
			TMPJAM->JAM_CODQUE := M->JAM_CODQUE
			TMPJAM->JAM_TIPO   := M->JAM_TIPO
			TMPJAM->JAM_PESO   := M->JAM_PESO
			If JAM->( FieldPos( "JAM_ANULA" ) ) > 0
				TMPJAM->JAM_ANULA  := M->JAM_ANULA
			Endif
			TMPJAM->CARGO      := substr(cCargo, 1, 1)
			
			MsUnLock()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza campo MEMO do arquivo de Questoes ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MSMM(TMPJAM->JAM_CODMEM,,,M->JAM_DESCR,1,,,"TMPJAM","JAM_CODMEM")
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Adiciona Questao como item da TREE ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oTree:AddItem( cPrompt			,;	// Label a ser exibido em cada nivel
			 				cCargo		 	,; // Chave de representacao deste nivel
			 				"FOLDER5"	 	,;	// Bitmap de representacao do item da TREE - Pasta fechada 
			 				"FOLDER6"    ,,,;	// Bitmap de representacao do item da TREE - Pasta aberta
			 				2)    				// Nivel da TREE para adicao de itens
		
		Else
			
			nNivel  := Iif(Right(AllTrim(oTree:GetCargo()),1) # "R",2,1)
			cCargo  := M->JAN_CODGAB+M->JAN_CODQUE+M->JAN_CODRES+"R"
			cPrompt := "RESPOSTA - "+M->JAN_CODRES
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Gera arquivo temporario de Respostas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("TMPJAN")
			
			For nCount:=1 to Len(aQuesDis)
					
				if 	M->JAN_CODGAB==aQuesDis[nCount,1] .and.	M->JAN_CODDIS==aQuesDis[nCount,2] .and.;
		 			M->JAN_CODQUE==aQuesDis[nCount,3] .and.	aQuesDis[nCount,4]=='1' .and. aQuesDis[nCount,5]==.t.
         	 		lQuesDis:=.f.                              
         	 		// Atencao ### "Nao e possivel o cadastro de mais alternativas, pois a questao e dissertativa."
		 			Aviso( STR0017,STR0023, {"OK"} )
		 			Exit
		 		elseif aQuesDis[nCount,4]=='1'
					aQuesDis[nCount,5]:=.t.
				endif
								 		    
		 	Next cCount	
            
			If lQuesDis			
				RecLock("TMPJAN",.T.)
				
				TMPJAN->JAN_FILIAL := xFilial("JAN")
				TMPJAN->JAN_CODGAB := M->JAN_CODGAB
				TMPJAN->JAN_CODDIS := M->JAN_CODDIS
				TMPJAN->JAN_CODQUE := M->JAN_CODQUE
				TMPJAN->JAN_CODRES := M->JAN_CODRES
				TMPJAN->JAN_PERC   := M->JAN_PERC
				TMPJAN->CARGO      := substr(cCargo, 1, 1)
				
				MsUnLock()				
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Adiciona Resposta como item da TREE do Questao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oTree:AddItem(  cPrompt		,;	// Label a ser exibido em cada nivel
					cCargo		,; // Chave de representacao deste nivel
					"FOLDER5"	,;	// Bitmap de representacao do item da TREE - Pasta fechada
					"FOLDER6",,,;	// Bitmap de representacao do item da TREE - Pasta aberta
					nNivel)  		// Nivel da TREE para adicao de itens
				oTree:Refresh()
			endif
			
		EndIf
		
		DBENDTREE oTree
		
	EndIf
	
	If oTree:nTotal > 1
		oBt120Edi:lReadOnly := .f.
		oBt120Exc:lReadOnly := .f.
	EndIf
	
EndIf

Return(lRet)




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A120Editar   ³ Autor ³ Marco Aurelio      ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria tela de Enchoice para edicao de dados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A1200Editar()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A120Editar(cCodigo,cA120Desc,nOpc)
Local oDlgEncho         // DIALOG referente a Enchoice()
Local lQuest    := .F.	// Define tipo de inclusao ( Questoes ou Respostas )
Local cAliasTMP := ""	// Alias do arquivo temporario ( Questao ou Resposta )
Local aAltera   := {}	// Campos exibidos na Enchoice()
Local nOpcA     := 0	// Conteudo de retorno da Enchoice()
Local nInd	    := 0	// Indexador de laco For/Next
Local cTitulo   := "" 	// Titulo da janela
Local cKey      := "" 	// Chave para posicionamento do arquivo temporario ( Questao ou Resposta )
Local cPrompt	:= ""	// Descricao exibida como titulo da TREE 
Local cCargo	:= ""	// Chave atribuida como CARGO do nivel 
Local cAlias    := ""	// Alias usado para geracao de variaveis de memoria a partir do
Local lAltResp	:= .F.	// Indica se alterou o codigo da resposta
Local nPosQues	:= 0	// Posicao da questao no array aQuesDis
// SX3( Questao ou Resposta )

lQuest    := Iif(Right(AllTrim(oTree:GetCargo()),1) # "R",.T.,.F.)
cAliasTMP := Iif(lQuest,"TMPJAM","TMPJAN")
cAlias    := Iif(lQuest,"JAM","JAN")
cKey      := AllTrim(oTree:GetCargo())

If (nOpc # 5) .or. (nOpc == 5 .and. A120VerExc() )
	
	If ( Empty(Right(AllTrim(oTree:GetCargo()),1)) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³O prompt esta no item Pai³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help( " ", 1, Iif(nOpc==5,"ACAA120_01","ACAA120_02"))
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona arquivo temporario de Questoes ou Respostas ³
		//³conforme item selecionado na TREE                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea(cAliasTMP)
		dbSetOrder(1)
		
		If MsSeek(cKey)
			
			Do While (cAliasTMP)->( !lQuest .And. ! EoF() .And. (cAliasTMP)->EXCLUIR == "S" )
				(cAliasTMP)->( dbSkip() )
			EndDo
			
			ALTERA := .T. // Forca tramento de alteracao mesmo quando alteracao
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama rotina para geracao de variaveis de memoria  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ACAMemory(cAlias)
			
			If lQuest
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso exista respostas do gabarito na opcao de Candidatos x Respostas ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JAP->( dbSetOrder( 4 ) )
				If JAP->( dbSeek( xFilial( "JAP" ) + TMPJAM->JAM_CODGAB ) )
					aAltera := {"JAM_DESCR","JAM_TIPO","JAM_PESO","JAM_ANULA" }
				Else
					aAltera := {"JAM_CODDIS","JAM_DESCR","JAM_TIPO","JAM_PESO","JAM_ANULA"}
				EndIf	

				cKey := TMPJAM->JAM_CODGAB+TMPJAM->JAM_CODQUE
				cTitulo := STR0012 //"Cadastro de Questoes"
				
				M->JAM_FILIAL := xFilial("JAM")
				M->JAM_CODGAB := cCodigo
				M->JAM_CODDIS := TMPJAM->JAM_CODDIS
				M->JAM_DDISCI := Posicione("JAE",1,XFILIAL("JAE")+M->JAM_CODDIS,"JAE_DESC")
				M->JAM_DESCR  := MSMM(TMPJAM->JAM_CODMEM)
				M->JAM_CODQUE := TMPJAM->JAM_CODQUE
				M->JAM_TIPO   := TMPJAM->JAM_TIPO
				M->JAM_PESO   := TMPJAM->JAM_PESO
				If JAM->( FieldPos( "JAM_ANULA" ) ) > 0
					M->JAM_ANULA  := TMPJAM->JAM_ANULA
				Endif
				M->EXCLUIR    := Iif(nOpc == 5,"S","N")
				
			Else
				
				aAltera := 	{"JAN_PERC","JAN_CODRES"}
				cTitulo := STR0013 //"Cadastro de Respostas"
				cKey    :=	TMPJAN->JAN_CODGAB+TMPJAN->JAN_CODQUE+TMPJAN->JAN_CODRES
				
				M->JAN_FILIAL := xFilial("JAN")
				M->JAN_CODGAB := cCodigo
				M->JAN_CODDIS := TMPJAN->JAN_CODDIS
				M->JAN_CODQUE := TMPJAN->JAN_CODQUE
				M->JAN_CODRES := TMPJAN->JAN_CODRES
				M->JAN_PERC   := TMPJAN->JAN_PERC
				M->EXCLUIR    := Iif(nOpc == 5,"S","N")
				
			EndIf
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a entrada de dados do arquivo                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Private aTELA[0][0],aGETS[0]
		
		DEFINE MSDIALOG oDlgEncho TITLE cTitulo FROM 9,0 TO TranslateBottom(.F.,28),80 OF oMainWnd
		
		aPosEnch := {,,(oDlgEncho:nClientHeight - 4)/2,}  // ocupa todo o  espaço da janela
		
		EnChoice(cAlias,Recno(),nOpc,,,,, aPosEnch, aAltera, , , , , , ,.T. )
		
		ACTIVATE MSDIALOG oDlgEncho ON INIT EnchoiceBar(oDlgEncho,{|| nOpca := 1,If(Obrigatorio(aGets,aTela),oDlgEncho:End(),(nOpca:=0,.f.))},{|| nOpca := 0,oDlgEncho:End()})
		
		If nOpcA == 1
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza arquivo temporario de Questoes/Respostas ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea(cAliasTMP) // Arquivo temporario de Questoes ou Respostas
			dbSetOrder(1)
			
			If MsSeek(cKey)
				              
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Indica se alterou o codigo da resposta e nao eh exclusao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lAltResp := !lQuest .And. ( M->JAN_CODRES # TMPJAN->JAN_CODRES .And. M->EXCLUIR # "S" )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza arquivo temporario de respostas se a excluiu a resposta ou alterou seu codigo ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lQuest .And. ( M->EXCLUIR == "S" .Or. lAltResp )
			
	   				Do While TMPJAN->( ! EoF() .And. JAN_CODGAB+JAN_CODQUE+JAN_CODRES == cKey )
	   					If TMPJAN->EXCLUIR # "S"
		    				RecLock("TMPJAN",.F.)
	   						TMPJAN->EXCLUIR := "S"
	   						TMPJAN->(MsUnlock())
	   					EndIf
	   					TMPJAN->( dbSkip() )
	   				EndDo

					TMPJAN->( MsSeek(cKey) )

				EndIf
				
				If M->EXCLUIR == "S"  .AND. TMPJAM->(JAM_CODGAB+JAM_CODQUE == cKey )
					RecLock("TMPJAM",.F.)
   					TMPJAM->( dbDelete() )
   					TMPJAM->(MsUnlock())
   				Endif    
   				                                                                                                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza campos do arquivo com variavel de memoria correspondente. Caso seja alteracao de um codigo ³
				//³de resposta, inclui um registro novo pois o antigo foi alterado para exclusao no codigo acima       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lQuest .And. lAltResp
					RecLock(cAliasTMP,.T.)
				Else   
					RecLock(cAliasTMP,.F.)
				EndIf
				
				For nInd := 1 To (Fcount()-1)
					FieldPut(nInd,&("M->"+(Field(nInd))))
				Next nInd
				
				MsUnLock()
				               
				If lQuest
				
					If ( nOpc # 5 )

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza no array de validacao de respostas o tipo da questao quando alterado ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nPosQues := TMPJAM->( aScan( aQuesDis, {|x| x[1] == JAM_CODGAB .And. x[2] == JAM_CODDIS .And. x[3] == JAM_CODQUE }))	
				
						If nPosQues # 0 .And. aQuesDis[nPosQues,4] # TMPJAM->JAM_TIPO
							aQuesDis[nPosQues,4] := TMPJAM->JAM_TIPO
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza campo MEMO do arquivo temporario de Questoes ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						MSMM(TMPJAM->JAM_CODMEM,,,M->JAM_DESCR,1,,,"TMPJAM","JAM_CODMEM")
						
					Else
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Quando for exclusao de Questao deverao ser excluidas todas as Respostas  ³
						//³ relacionadas a esta			    									     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea("TMPJAN") // Arquivo temporario de Respostas
						
						If MsSeek(cKey)
							
							While TMPJAN->JAN_CODGAB+TMPJAN->JAN_CODQUE == cKey
								
								RecLock("TMPJAN",.F.)
								
								TMPJAN->EXCLUIR := "S"
								
								dbSkip()
								
							Enddo
							
						EndIf
					EndIf
				
				Else
		                        
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza array de validacao de respostas para disciplinas dissertativas ao excluir a resposta ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If M->EXCLUIR == "S"
						nPosQues := TMPJAN->( aScan( aQuesDis, {|x| x[1] == JAN_CODGAB .And. x[2] == JAN_CODDIS .And. x[3] == JAN_CODQUE }))

						If nPosQues # 0 .And. ! Empty(aQuesDis[nPosQues,5]) .And. aQuesDis[nPosQues,5]
					 		aQuesDis[nPosQues,5] := .F.
						EndIf
					EndIf	
		               
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Somente atualiza o objeto oTree com a resposta alterada se nao for exclusao ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lAltResp

						cCargo  := TMPJAN->(JAN_CODGAB+JAN_CODQUE+JAN_CODRES+"R")
						cPrompt := "RESPOSTA - " + TMPJAN->JAN_CODRES

						oTree:TreeSeek(cCargo)
						oTree:DelItem()
   						oTree:AddItem(  cPrompt		,;	// Label a ser exibido em cada nivel
										cCargo      ,; // Chave de representacao deste nivel
										"FOLDER5"	,;	// Bitmap de representacao do item da TREE - Pasta fechada
										"FOLDER6",,,;	// Bitmap de representacao do item da TREE - Pasta aberta
										Iif(Right(AllTrim(oTree:GetCargo()),1) # "R",2,1))  		// Nivel da TREE para adicao de itens

					EndIf

				EndIf
            
			EndIf
			
			If M->EXCLUIR == "S"
				oTree:DelItem()
			EndIf
			
		EndIf
		
		If oTree:nTotal <= 1
			oBt120Edi:lReadOnly := .t.
			oBt120Exc:lReadOnly := .t.
		EndIf

		oTree:Refresh()
		oTree:SetFocus()
		
	EndIf
	
EndIf

Return(Nil)






/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A120VerResp ³ Autor ³ Marco Aurelio       ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida entrada de Codigo da Resposta                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A120VerResp()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A120VerResp()
Local lRet     := .f. // Conteudo de rtorno desta rotina
Local lFindJAN := .f. // Determina se foi encontrada Resposta no arquivo principal
Local lFindTMP := .f. // Determina se foi encontrada Resposta no arquivo temporario
Local nTotal2  := 0   // Total de respostas cadastradas para uma questao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no cadastro de Respostas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAN")
dbSetOrder(1)

lFindJAN := dbSeek(xFilial("JAN")+M->JAN_CODGAB+M->JAN_CODQUE+M->JAN_CODRES)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no arquivo temporario de Respostas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TMPJAN")

lFindTMP := dbSeek(M->JAN_CODGAB+M->JAN_CODQUE+M->JAN_CODRES)

If !lFindJAN .or. ( lFindJAN .and. lFindTMP )
	
	lRet := .t.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o codigo ja existe no arquivo temporario de Respostas e ³
	//³se nao esta como excluido, nao permitindo duplicidade neste caso    ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TMPJAN")
	    
	If (lFindTMP)
	         
		do while TMPJAN->( ! EoF() .And. JAN_CODGAB+JAN_CODQUE+JAN_CODRES == M->JAN_CODGAB+M->JAN_CODQUE+M->JAN_CODRES )
	    	If TMPJAN->EXCLUIR # "S"
	    		lRet := .F.
	    		Exit
	    	EndIf
			dbSkip()
		enddo
	
	EndIf
	
EndIf

If !lRet

	Help( " ", 1, "ACAA120_03" )

Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica em casos de questoes dissertativas, a inclusão de mais de uma alternativa, bloqueando-a³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TMPJAM->( dbSetOrder( 1 ) )
	TMPJAM->( MsSeek( M->JAN_CODGAB + M->JAN_CODQUE ) )

    If TMPJAM->JAM_TIPO == '1' .And. TMPJAN->( MsSeek( M->JAN_CODGAB + M->JAN_CODQUE ) )

		Do While TMPJAN->( ! EoF() .And. JAN_CODGAB+JAN_CODQUE == M->JAN_CODGAB+M->JAN_CODQUE )
			If TMPJAN->EXCLUIR # "S"
				nTotal2++
			EndIf	
			TMPJAN->( dbSkip() )
		EndDo	                

	EndIf	

	if nTotal2 # 0
		Aviso( STR0017,STR0023, {"OK"} )
		lRet := .F.
		oTree:Refresh()
	else
		lRet := .T.
		oTree:Refresh()
	endif

EndIf

Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A120VerQues ³ Autor ³ Marco Aurelio       ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida entrada de Codigo do Questao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A120VerQues()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A120VerQues()
Local lRet     := .f.	// Conteudo de retorno desta rotina
Local lFindJAM := .f.	// Determina se foi encontrado Questao no arquivo principal
Local lFindTMP := .f.  // Determina se foi encontrado Questao no arquivo temporario

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no cadastro de Questao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAM")
dbSetOrder(1)

lFindJAM := dbSeek(xFilial("JAM")+M->JAM_CODGAB+M->JAM_CODQUE)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no arquivo temporario de Questao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TMPJAM")

lFindTMP := dbSeek(+M->JAM_CODGAB+M->JAM_CODQUE)

If !lFindJAM .or. ( lFindJAM .and. lFindTMP )
	
	lRet := .t.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o codigo ja existe no arquivo temporario de Questao e se esta como excluido³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TMPJAM")
	
	If (lFindTMP) .and. (TMPJAM->EXCLUIR#"S")
		lRet := .f.
	EndIf
	
EndIf

If !lRet
	Help( " ", 1, "ACAA120_04" )
EndIf

Return(lRet)




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A120GeraPai ³ Autor ³ Marco Aurelio       ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria nivel pai na estrutura TREEE						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A120GeraPai(cCodigo,cA120Desc,lValid)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCodigo  = Codigo do Gabarito                               ³±±
±±³          ³cA120Desc= Descricao do Gabarito                            ³±±
±±³          ³lValid   = Determina se a funcao esta sendo chamada do VALID³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A120GeraPai(cCodigo,cA120Desc,lValid)
Local aAreaAnt := GetArea()	// Guarda ambiente anterior
Local lRet     := .F.			// BitMap pasta aberta

If !Empty(cA120Desc)
	
	If !lPai .and. (INCLUI .or. !lValid)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona nivel pai da TREE - Unico³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DBADDTREE oTree	PROMPT 	 cA120Desc	 			;// Label a ser exibido em cada nivel
		RESOURCE "FOLDER5","FOLDER6"	;// Bitmap de representacao dos niveis
		CARGO	 Space(30)				 // Chave de represntacao deste nivel
		
		DBENDTREE oTree
		
		lPai := .T.
		
		If INCLUI
			oBt120Adi:lReadOnly := .f.
		EndIf
		
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Forca atualizacao do Prompt considerando possivel alteracao no campo Descricao do Local³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oTree:ChangePrompt(cA120Desc)
		
	EndIf
	
	lRet := .T.
	
EndIf

RestArea(aAreaAnt)

Return(lRet)





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A120MontaTree³ Autor ³ Marco Aurelio      ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Montagem da Tree para Visualizacao, Alteracao e Exclusao   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A1200MontaTree()                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A120MontaTree(cA120Desc,cCodigo,nOpc)
Local aAreaAnt := GetArea()	// Guarda ambiente anterior
Local cCargo   := Space(30)	// Chave atribuida como CARGO de cada nivel
Local cKeyJAN  := ""			// Chave de pesquisa do arquivo de Respostas
Local cPrompt  := .f. 			// Descricao exibida como titulo da TREE
Local nInd     := 0

lPai := .f.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera nivel referente ao Gabarito(Pai)        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A120GeraPai(cCodigo,cA120Desc,.f.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para limpeza dos arquivos temporarios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A120LimpaTmp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo de Questoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("JAM") // Cadastro de Gabarito X Questoes
DbSetOrder(1)       // Ordem: Gabarito + Disciplina + Questao
DbSeek(xFilial("JAM")+cCodigo)

ProcRegua(RecCount())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Loop para selecionar todas as Questoes referentes ao Gabarito³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ( !Eof()) .And. (JAM->JAM_FILIAL+JAM->JAM_CODGAB == xFilial("JAM")+cCodigo)
	
	IncProc() // Incrementa regua de processamento
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona TREE no nivel do item pai ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(oTree:cArqTree)
	dbSetOrder(4) // Ordem: Cargo
	
	oTree:TreeSeek(Space(30))
	
	cCargo  :=  JAM->JAM_CODGAB+JAM->JAM_CODQUE+"Q"
	cKeyJAN :=  JAM->JAM_CODGAB+JAM->JAM_CODQUE
	cPrompt :=  "QUESTAO - "+JAM->JAM_CODQUE
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona cada Questao como item da TREE ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTree:AddItem( cPrompt			,;	// Label a ser exibido em cada nivel
	cCargo		 	,; // Chave de representacao deste nivel
	"FOLDER5"	 	,;	// Bitmap de representacao do item da TREE - Pasta fechada
	"FOLDER6"    ,,,;	// Bitmap de representacao do item da TREE - Pasta aberta
	2)    				// Nivel da TREE para adicao de itens
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona TREE no nivel do item predo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(oTree:cArqTree)
	dbSetOrder(4) // Ordem: Cargo
	
	oTree:TreeSeek(cCargo)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera arquivo temporario de Questoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("TMPJAM") 	// Arquivo temporario de Questoes
	
	RecLock("TMPJAM",.T.)
	
	For nInd := 1 To Fcount()
		If AllTrim(Field(nInd))=="EXCLUIR"
			FieldPut(nInd,Iif(nOpc==5,"S"," "))
		ElseIf AllTrim(Field(nInd))=="CARGO"
			FieldPut(nInd,cCargo)
		Else
			FieldPut(nInd,JAM->(FieldGet(nInd)))
		EndIf
	Next nInd
	
	MsUnLock()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona arquivo de Respostas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("JAN") // Cadastro de Gabaritos X Questoes X Respostas
	DbSetOrder(1)       // Ordem: Gabarito + Disciplina + Questao + Resposta
	DbSeek(xFilial("JAN")+cKeyJAN)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Loop para selecionar todas as Resostas referentes ao Gabarito³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While ( !Eof()) .And. (JAN->JAN_FILIAL+JAN->JAN_CODGAB+JAN->JAN_CODQUE == xFilial("JAN")+cKeyJAN)
		
		cCargo  :=  JAN->JAN_CODGAB+JAN->JAN_CODQUE+JAN->JAN_CODRES+"R"
		cPrompt := "RESPOSTA - "+JAN->JAN_CODRES
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona cada sala como item da TREE do Questoes	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oTree:AddItem( cPrompt			,;	// Label a ser exibido em cada nivel
		cCargo		 	,; // Chave de representacao deste nivel
		"FOLDER5"	 	,;	// Bitmap de representacao do item da TREE - Pasta fechada
		"FOLDER6"    ,,,;	// Bitmap de representacao do item da TREE - Pasta   aberta
		2)          		// Nivel da TREE para adicao de itens
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera arquivo temporario de Respostas ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("TMPJAN") // Arquivo temporario de Questoes
		
		RecLock("TMPJAN",.T.)
		
		For nInd := 1 To Fcount()
			
			If AllTrim(Field(nInd))=="EXCLUIR"
				FieldPut(nInd,Iif(nOpc==5,"S"," "))
			ElseIf AllTrim(Field(nInd))=="CARGO"
				FieldPut(nInd,cCargo)
			Else
				FieldPut(nInd,JAN->(FieldGet(nInd)))
			EndIf
			
		Next nInd
		
		MsUnLock()
		
		DbSelectArea("JAN")
		DbSkip()
		
	EndDo
	
	DbSelectArea("JAM")
	DbSkip()
	
EndDo

If (nOpc == 3) .or. (nOpc == 4)
	If oTree:nTotal == 1
		oBt120Adi:lReadOnly := .f.
	ElseIf oTree:nTotal > 1
		oBt120Adi:lReadOnly := .f.
		oBt120Edi:lReadOnly := .f.
		oBt120Exc:lReadOnly := .f.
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
±±³Fun‡„o    ³A120Confirma ³ Autor ³ Marco Aurelio      ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Avalia se a operacao pode ser confirmada                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A120Confirma(oDlg,nOpcx)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³oDlg  = Nome do objeto da Dialog principal                  ³±±
±±³          ³nOpcx = Valor retornado para Dialog                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A120Confirma(cA120Desc,oDlg,nOpc,cCodigo,nOpca,nSaveSX8)

Local lOk := .T.
Local nQuestions := 0

DEFAULT nOpca := 0

If Empty(cA120Desc)
	
	Help(' ',1,'ACAA120_05')
	
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se todas as questoes tem pelo menos uma resposta³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TMPJAM->( dbGoTop() )
	
	Do While TMPJAM->( ! EoF() )
		
		If TMPJAM->EXCLUIR # "S"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Em caso de questao de Multipla Escolha, conta o numero de ³
			//³alternativas de resposta, que deve ser maior que 1.       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if TMPJAM->JAM_TIPO	== "2"	// 1 = Dissertativa; 2 = Multipla Escolha
				
				TMPJAN->( dbSeek( TMPJAM->( JAM_CODGAB + JAM_CODQUE ) ) )
				
				nQuestions := 0
				
				While ! TMPJAN->(Eof()) .and. TMPJAM->( JAM_CODGAB + JAM_CODQUE ) == TMPJAN->( JAN_CODGAB + JAN_CODQUE )
					
					nQuestions++
					
					If nQuestions > 1
						lOk := .T.
						Exit
					EndIF
					
					TMPJAN->(dbSkip())
					
				EndDo
				
				If nQuestions < 2
					MsgStop(STR0022)
					lOk := .F.
					Exit
				Endif
			EndIf
		EndIf
		
		TMPJAM->( dbSkip() )
		
	EndDo
	
	If lOk
		nOpca := 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama rotina para atualizacao dos dados  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A120AtuDados(nOpc,cCodigo,cA120Desc,nSaveSX8)
		
		oDlg:End()
		
	EndIf
EndIf

Return(Nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A120AtuDados ³ Autor ³ Marco Aurelio         ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza dados das tabelas de Gabaritos, Questoes e Respostas ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A1200AtuDados(nOpc,cCodigo)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpc      = Numero da opcao(1=Inclusao,2=Alteracao,3=Exclusao) ³±±
±±³          ³cCodigo   = Codigo do Gabarito                                 ³±±
±±³          ³cA120Desc = Descricao do Gabarito                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A120AtuDados(nOpc,cCodigo,cA120Desc,nSaveSX8)
Local aAreaAnt := GetArea() // Guarda ambiente anterior
Local cKey     := ""		// Chave para refente
Local nInd     := 0			// Indexador de laco For/Next
Local aDel     := {}		// Array contendo os registros que serão deletados
Local aNaoDel  := {}		// Array contendo os recnos que nao devem ser excluidos da tabela JAN
Local lSeek    := .F.		// Retorno do Seek nas tabelas, Utilizado no RecLock para tratar Inclusão/Alteracao
Local nLen     := 0			// Quantidade de linhas no array aDel

JAL->( dbSetOrder(1) )
JAM->( dbSetOrder(1) )
JAN->( dbSetOrder(1) )

Begin Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo de Gabarito para atualizacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If JAL->( dbSeek(xFilial("JAL")+cCodigo) )
	If nOpc == 5
		aAdd( aDel, { 3, "JAL", "", JAL->(RecNo()) } )
	Else
		JAL->( RecLock("JAL", .F.) )
		JAL->JAL_DESC := cA120Desc
		JAL->( MsUnLock("JAL") )
	Endif
Else
	JAL->( RecLock("JAL", .T.) )
	JAL->JAL_FILIAL := xFilial("JAL")
	JAL->JAL_CODIGO := cCodigo
	JAL->JAL_DESC   := cA120Desc
	JAL->( MsUnLock("JAL") )
	
	While (GetSX8Len() > nSaveSX8)
		ConfirmSX8()
	End
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo temporario de Questoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMPJAM->( dbGoTop() )
While TMPJAM->( ! Eof() )
	lSeek := JAM->( dbSeek(xFilial("JAM")+TMPJAM->JAM_CODGAB+TMPJAM->JAM_CODQUE) )
	If TMPJAM->EXCLUIR == "S" .and. lSeek
		aAdd( aDel, { 2, "JAM", "", JAM->(RecNo()) } )
	Else
		JAM->( RecLock("JAM", !lSeek ) )
		For nInd := 1 To JAM->( Fcount() )
			JAM->( FieldPut(nInd,TMPJAM->(FieldGet(nInd))) )
		Next nInd
		JAM->( MsUnLock("JAM") )
	Endif
	TMPJAM->( dbSkip() )
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo temporario de Respostas para atualizacao dos dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMPJAN->( dbGoTop() )
While TMPJAN->( !Eof() )
	lSeek := JAN->( dbSeek(xFilial("JAN")+TMPJAN->JAN_CODGAB+TMPJAN->JAN_CODQUE+TMPJAN->JAN_CODRES) )
	If TMPJAN->EXCLUIR == "S" .and. lSeek
		aAdd( aDel, { 1, "JAN", TMPJAN->(JAN_CODGAB+JAN_CODQUE+JAN_CODRES), JAN->(RecNo()) } )
	ElseIf TMPJAN->EXCLUIR # "S"
		nNovaRes := aScan( aDel, { |x| x[3] == TMPJAN->(JAN_CODGAB+JAN_CODQUE+JAN_CODRES) } )
		If nNovaRes # 0 .And. aScan( aNaoDel, TMPJAN->(JAN_CODGAB+JAN_CODQUE+JAN_CODRES)) == 0
			aAdd( aNaoDel, TMPJAN->(JAN_CODGAB+JAN_CODQUE+JAN_CODRES ))
		EndIf
		JAN->( RecLock("JAN", !lSeek) )
		For nInd := 1 To JAN->( Fcount() )
			JAN->( FieldPut(nInd,TMPJAN->(FieldGet(nInd))) )
		Next nInd
		JAN->( MsUnLock("JAN") )
	Endif                        
	TMPJAN->( dbSkip() )
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclusão dos registros marcados para deletação³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSort( aDel,,, { |x,y| x[1] < y[1] } )
nLen := Len(aDel)
For nInd := 1 To nLen
	If aDel[nInd,1] # 1 .Or. ( aDel[nInd,1] == 1 .And. aScan( aNaoDel, aDel[nInd,3] ) == 0 )
		dbSelectArea( aDel[nInd][2] )
		dbGoTo( aDel[nInd][4] )
		RecLock( aDel[nInd][2], .F. )
		dbDelete()
		MsUnLock()
	EndIf
Next nInd

oTree:Refresh()

End Transaction

RestArea(aAreaAnt)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A120LimpaTmp ³ Autor ³ Marco Aurelio      ³ Data ³ 29/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Limpa os arquivos temporarios                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A120LimpaTmp()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A120LimpaTmp()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa arquivotemporario de Questoes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TMPJAM")

__DbZap()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpa arquivo temporario de Respostas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TMPJAN")

__DbZap()

Return(Nil)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A120VerExc   ³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica possibilidade de exclusao de um Local considerando³±±
±±³          ³ amarracao com outros arquivos                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A120VerExc()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpc   = Numero correspondente a opcao da MBrowe            ³±±
±±³          ³lExcOK = Referencia de retorno para rotina origem de chamada³±±
±±³          ³cCodigo= Codigo do gabarito.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A120VerExc(nOpc,lExcOK, cCodigo)

Local nLen	  := 0			// Tamanho dos campos para montar a chave
Local cKeyGab := Space(21) // Chave para pesquisa de Gabarito no arquivo JAP-Candidatos X Respostas
Local lRet    := .T.		// Conteudo de retorno
Local cTipo   := "" 		// Tipo de manutencao, Gabarito, Questao ou Resposta
Local cMens   := "" 		// Mensagem de alerta

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a chave para pesquisa em Candidatos X Respostas |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTipo := Right(AllTrim(oTree:GetCargo()),1)

If nOpc # 5
	
	If Empty( cTipo )		// Primeiro Nivel - Gabarito
		cKeyGab	:= ""
		lRet 	:= .F.
		// O prompt esta no item Pai
		Help( " ", 1, "ACAA120_01" )
		
	ElseIf cTipo == "Q"		// Segundo Nivel - Questao
		nLen	:= TamSX3("JAP_CODGAB")[1] + TamSX3("JAP_CODQUE")[1]
		cKeyGab := xFilial( "JAP" ) + SubStr( AllTrim(oTree:GetCargo()), 1, nLen )
		
	ElseIf cTipo == "R"		// Terceiro Nivel - Resposta
		nLen	:= TamSX3("JAP_CODGAB")[1] + TamSX3("JAP_CODQUE")[1] + TamSX3("JAP_CODRES")[1]
		cKeyGab := xFilial( "JAP" ) + SubStr( AllTrim(oTree:GetCargo()), 1, nLen )
		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se excolheu a opcao de exclusao na ACmBrowse passa soh  |
	//³ codigo do gabarito pois nao importa qual eh a questao |
	//³ ou resposta.                                          |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else
	
	If ! Empty( cTipo )
		nLen	:= TamSX3("JAP_CODGAB")[1]
		cKeyGab := xFilial( "JAP" ) + SubStr( AllTrim(oTree:GetCargo()), 1, nLen )
	Else
		cKeyGab := xFilial( "JAP" ) + cCodigo
	EndIf
	
EndIf

If lRet
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o item selecionado pode ser excluido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("JAP")	// Candidato X Resposta
	dbSetOrder(4)		// Ordem: Gabarito+Questao+Resposta
	
	If MsSeek(cKeyGab)
		
		// Este item nao pode ser excluido, encontrado relacao deste no
		// cadastro de Candidato X Respostas
		Help( " ", 1, "ACAA120_06")
		lRet := .f.
		
	Else
		
		If nOpc == 5 // Opcao de Exclusao generica - MBrowse
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mostra tela de alerta a respeito da exclusao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMens := OemToAnsi(STR0014)+chr(13)  //"A confirmacao deste procedimento implicara na exclusao do Gabarito,"
			cMens += OemToAnsi(STR0015)+chr(13)  //"bem como de todos as Questoes e Respostas a este relacionadas."
			cMens += OemToAnsi(STR0016)+chr(13)  //"Verifique se este Gabarito pode ser realmente excluido."
			
			IF !MsgNoYes(cMens,OemToAnsi(STR0017))  //"ATEN€O"
				lRet := .f.
			Else
				lExcOk := .t.
			Endif
			
		EndIf
		
	EndIf
	
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A120VerCan   ³ Autor ³ Marco Aurelio      ³ Data ³ 22/10/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se acao de cancelamento pode ser efetivada        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³A120VerCan(lOK)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³lOk   = Determina se houve confirmacao dos dados quando .t. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA120                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A120VerCan(lOK)
Local lRet  := .T.	// Conteudo de retorno
Local cMens := "" 	// Mensagem de alerta

If !lOk
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta mensagem a ser exibida para o usuario ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cMens := OemToAnsi(STR0018)+chr(13)  //"Eventuais manutencoes efetuadas para este Gabarito ainda nao foram salvas e serao,"
	cMens += OemToAnsi(STR0019)+chr(13)  //"perdidas caso esta operacao for confirmada."
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Mostra tela de alerta a respeito do cancelamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF !MsgNoYes(cMens,OemToAnsi(STR0017))  //"ATEN€O"
		lRet := .f.
	Endif
	
EndIf

Return(lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A120VerTipoºAutor³ Gustavo Henrique   º Data ³  05/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida mudanca do tipo da questao de multipla escolha p/   º±±
±±º          ³ dissertativa. Nao pode ter mais de uma resposta.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A120VerTipo()

Local lFindJAM	:= .T.		// Indica se encontrou a questao na tabela temporaria
Local lRet		:= .T.		// Retorna verdadeiro se o tipo OK       
Local nTotal2	:= 0		// Total de disciplinas da questao atual

Local aTMPJAM	:= TMPJAM->( GetArea() )
Local aTMPJAN	:= TMPJAN->( GetArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o codigo ja existe no cadastro de Questao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAM")
dbSetOrder(1)

lFindJAM := dbSeek(xFilial("JAM")+M->JAM_CODGAB+M->JAM_CODQUE)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida se existe mais que uma resposta para a questao ao tentar alterar o tipo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFindJAM .And. M->JAM_TIPO == "1"

	dbSelectArea( "TMPJAN" )
	dbSetOrder(1)
		            
	MsSeek( M->JAM_CODGAB + M->JAM_CODQUE )
		
	Do While ! EoF() .And. JAN_CODGAB + JAN_CODQUE == M->( JAM_CODGAB + JAM_CODQUE )
		If EXCLUIR # "S"
			nTotal2++
		EndIf
		dbSkip()
	EndDo
		
	If nTotal2 > 1      
		// Atencao ### Uma questão dissertativa não pode ter mais que uma resposta cadastrada.
		Aviso( STR0017, STR0024, { "Ok" } )
		lRet := .F.
	EndIf

EndIf	

RestArea( aTMPJAM )
RestArea( aTMPJAN )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A120TipDis   ºAutor  ³Luis Gustavo     º Data ³  24/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica o tipo da disciplina , Processo Seletivo ou Curso  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A120TipDis()

Local lRet	:= .T.

DbSetorder(1)
JAE->(DbSeek(xfilial() + JAM_CODDIS ))

if JAE->JAE_APLICA == '2'
	lRet := .T.
else
	lRet := .F.
    alert(STR0025)
endif

Return (lRet) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX ºAutor  ³ Gustavo Henrique   º Data ³  05/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa alteracoes e faz ajustes no dicionario de dados º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Cadastro de Gabaritos                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
                        
local aAreaSX3 := SX3->( GetArea() )

SX3->( dbSetOrder( 2 ) )
SX3->( MsSeek( "JAM_TIPO" ) )

If ! ( "A120VerTipo" $ SX3->X3_VALID )
	RecLock( "SX3", .F. )
	SX3->X3_VALID := AllTrim( SX3->X3_VALID ) + " .And. A120VerTipo()"	
	SX3->( MsUnlock() )
EndIf
                                     
RestArea( aAreaSX3 )

SX3->( dbSetOrder( 2 ) )
SX3->( MsSeek( "JAM_CODDIS" ) )

If ! ( "A120TipDis" $ SX3->X3_VALID )
	RecLock( "SX3", .F. )
	SX3->X3_VALID := AllTrim( SX3->X3_VALID ) + " .And. A120TipDis()"	
	SX3->( MsUnlock() )

EndIf
                       
Return                

                                                                         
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
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//³ 5. Verifica se a Senha tem acesso a esse tipo de transa‡Æo   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aRotina 	:= 	{ 	{ STR0001, "AxPesqui"  , 0, 1},;		//"Pesquisar"
						  	{ STR0002, "ACA120Vis" , 0, 2},;		//"Visualizar"
					  	  	{ STR0003, "ACA120Inc" , 0, 3, 81},;	//"Incluir"
					  	  	{ STR0004, "ACA120Alt" , 0, 4, 82},;	//"Alterar"
					  	  	{ STR0005, "ACA120Exc" , 0, 5, 3},;	//"Excluir"
							{ STR0020, "MsDocument", 0, 4} }		//"Documentos"


Return aRotina
