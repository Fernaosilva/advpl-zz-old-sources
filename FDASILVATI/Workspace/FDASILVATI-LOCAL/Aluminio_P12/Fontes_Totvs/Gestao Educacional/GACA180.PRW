#INCLUDE "GACA180.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSMGADD.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACA180   ºAutor  ³Andre Veiga         º Data ³  20/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Circulacao das publicacoes                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ DATA   ³ BOPS ³Analista³ALTERACAO                            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³11.10.06³96346 ³Cristina³Criacao dos pontos de entrada "GAC180EM",     ³±±
±±³        ³      ³TI6374  ³"GAC180RE", "GAC180DE", "GAC180GR" apos a     ³±±
±±³        ³      ³        ³gravacao da circulacao do acervo para         ³±±
±±³        ³      ³        ³tratamentos especificos como emissao de       ³±±
±±³   	   ³	  ³		   ³protocolos ou a integracao com outros sistemas³±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACA180                                                    
                                  
                                                                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabe‡alho da tela de atualiza‡oes                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro	:= STR0004 //"Movimentação"

Private aRotina := MenuDef()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o dicionario de dados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

mBrowse( 6, 1,22,75,"JMM")

Return Nil                             	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACA180_01ºAutor  ³Andre Veiga         º Data ³  20/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para manutencao das movimentacoes                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GACA180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±³ DATA   ³ BOPS ³Analista³ALTERACAO                            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³22.11.05³87150 ³Eduardo ³Permite que a data de previsao de entrega e/ou³±±
±±³        ³      ³        ³valor do emprestimo sejam alterados, de acordo³±±
±±³        ³      ³        ³com dicionario de dados do cliente. Esta per- ³±±
±±³        ³      ³        ³missao ocorre nas pastas Devolucao e Renovacao³±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACA180_01( cAlias, nReg, nOpc )
Local aArea			:= GetArea()				// Guarda a area de trabalho
Local aCamposEnc	:= {}						// Campos da Enchoice
Local aCampos		:= {}						// Array para controle da enchoice "Array contida"
Local aCamposAux 	:= {}						// Array com os campos que serao alterados na GetDados
Local aCamposDev	:= {}						// Array com os campos da pasta 'Devolucoes'
Local aCamposRen	:= {}						// Array com os campos da pasta 'Renovacoes'
Local aFoldersMov	:= {} 						// Folder de controle do "Emprestimo"/"Devolucao"/"Renovacao"
Local nX			:= 0						// Controle de loop
Local aHeaderAux	:= {}						// Variavel auxiliar para a aHeader
Local aHeaderDev	:= {}						// Array para cabecalho da pasta 'Devolucoes'
Local aHeaderRen	:= {}                       // Array paea cabecalho da pasta 'Renovacoes'
Local aColsAux		:= {}						// Variavel auxiliar para a aCols
Local aColsDev		:= {}                       // Array para as colunas da pasta 'Devolucoes'
Local aColsRen		:= {}						// Array para as colunas da pasta 'Renovacoes'
Local lConfirma		:= .F.						// Escolha do usuário na enchoice bar (confirma ou cancela)
Local aButtons		:= {}						// Botoes da enchoicebar
Local nTamDefault	:= 0						// Variavel auxiliar para o controle do tamanho dos objetos
Local nSaveSx8		:= GetSx8Len()				// Controle de semaforo
Local cTitulo		:= ""						// Titulo da publicacao
Local cTombo 		:= ""						// Codigo do tombo
Local nVlrMovim		:= 0						// Valor da movimentacao 
Local nPos			:= 0						// Variavel auxiliar
Local aRet			:= {}						// Retorno da aCols e aHeader
Local oDlgMovim									// Objeto da MSDialog de movimentacao
Local oPanelVlr									// Objeto do Painel dos valores
Local aTamSx3		:= {}						// Variavel para pegar o tamanho, decimal e tipo dos campos
Local cCampoSX3		:= ""						// Variavel auxiliar para montagem dos campos da MarkBrowse
Local lGravou		:= .F.						// Retorno da funcao de gravacao da movimentacao
Local lEmprestimo 	:= .F.						// Indica foi efetuado um emprestimo ou uma renovacao
Local nCont			:= 0						// Contador para laco
Local nCont2		:= 0						// Contador para lacow
Local nPosDev  		:= 0						// Indica a posicao do campo JMM-DTPRDV
Local aCamposEmp    := {}	                    // Indica apenas o campo JMM_EXEMPL deve ser alteravel na FillGetDados

Private aSizeAut 	:= MsAdvSize()				// Variavel para montagem da tela 
Private aObjects1 	:= {}						// Variavel para montagem da tela (Folders)
Private aInfo1		:= {}						// Variavel para montagem da tela (Folders)
Private aPosObj1	:= {}						// Variavel para montagem da tela (Folders)
Private aObjects2 	:= {}						// Variavel para montagem da tela (Divisao dentro do panel)
Private aInfo2		:= {}						// Variavel para montagem da tela (Divisao dentro do panel)
Private aPosObj2	:= {}						// Variavel para montagem da tela (Divisao dentro do panel)
Private aTotais 	:= Array(4,4)				// Array que contem os totais da movimentacao da publicacao
Private oEncJMM									// Objeto da Enchoice de movimentacao
Private oFolders								// Objeto dos Folders
Private oEmprestimo								// Objeto GetDados com os emprestimos
Private oDevolucao								// Objeto GetDados com as devolucoes
Private oRenovacao								// Objeto GetDados com as renovacoes
Private cCodCli		:= ""						// Codigo do cliente em atendimento
Private cLojaCli	:= ""						// Loja do cliente em atendimento
Private nDescOri	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis de Apoio dos Objetos GETs³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nSubtEmp		:= 0
Private nMultaEmp		:= 0
Private nDescEmp		:= 0
Private nTotEmp 		:= 0
Private nSubtDev		:= 0
Private nMultaDev		:= 0
Private nDescDev		:= 0
Private nTotDev 		:= 0
Private nSubtRen		:= 0
Private nMultaRen		:= 0
Private nDescRen		:= 0
Private nTotRen 		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objetos GETS                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oGetSubEmp
Private oGetMulEmp
Private oGetDesEmp
Private oGetTotEmp
Private oGetSubDev
Private oGetMulDev
Private oGetDesDev
Private oGetTotDev
Private oGetSubRen
Private oGetMulRen
Private oGetDesRen
Private oGetTotRen
                     



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as posicoes dos objetos na tela (Enchoice superior)             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aSizeAut[5] > 1000
	AADD( aObjects1, {100,25,.T.,.T.} )
	AADD( aObjects1, {100,50,.T.,.T.} )
	AADD( aObjects1, {100,25,.T.,.T.} )
Else
	AADD( aObjects1, {100,30,.T.,.T.} )
	AADD( aObjects1, {100,45,.T.,.T.} )
	AADD( aObjects1, {100,25,.T.,.T.} )
Endif
aInfo1    := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }
aPosObj1  := MsObjSize( aInfo1, aObjects1, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as posicoes dos objetos na tela (Dentro do panel)               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aObjects2, {100,33,.T.,.T.} )
AADD( aObjects2, {100,33,.T.,.T.} )
AADD( aObjects2, {100,34,.T.,.T.} )

aInfo2    := { 0, (aPosObj1[3,3]-aPosObj1[3,1])*.10, aPosObj1[3,4]-aPosObj1[3,2], aPosObj1[3,3]-aPosObj1[3,1], 3, 3 }
aPosObj2  := MsObjSize( aInfo2, aObjects2, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializacao dos campos dos Totais                                     ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ Estrutura da aTotais                                                    ³
//³ [1] - Legenda do valor                                                  ³
//³ [2] - Valor                                                             ³
//³ [3] - Objeto do Get                                                     ³
//³ [4] - Picture                                                           ³
//³                                                                         ³
//³ Sendo as linhas:                                                        ³
//³ [1] - SubTotal                                                          ³
//³ [2] - Multas/Acréscimo                                                  ³
//³ [3] - Descontos                                                         ³
//³ [4] - Total                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval( aTotais, { |x| x[2] := 0 } )
aEval( aTotais, { |x| x[3] := "" } )
aEval( aTotais, { |x| x[4] := "@E 999,999,999.99" } )
aTotais[1][1] := STR0005 //"SubTotal"
aTotais[2][1] := STR0006 //"Multas/Acréscimo"
aTotais[3][1] := STR0007 //"Descontos"
aTotais[4][1] := STR0008 //"Total"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos que serão tratados na enchoice                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCamposEnc := { "JMM_CODMOV", "JMO_STATUS", "JMM_TPUSR" , "JMM_TPDESC" , "JMM_IDENTI" , "JMM_CLIENT", "JMM_LOJA", "JMM_NOME" }
                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array de controle dos folders "Emprestimo"/"Devolucao"/"Renovacao"       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFoldersMov	:= { STR0009, STR0010, STR0011 } //"&Empréstimos"###"&Devoluções"###"&Renovações"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara os campos para a montagem da enchoice e inicializa os campos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( cAlias, (nOpc==3) )
                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta as variaveis do cadastro de usuario (cliente - JMO)             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "JMO" )
dbSetOrder( 1 )	// JMO_FILIAL+JMO_CLIENT+JMO_LOJA
dbSeek( xFilial("JMO")+M->JMM_CLIENT+M->JMM_LOJA )
RegToMemory( "JMO", !Found() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a array aCampos para a enchoice                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder( 2 ))  // X3_CAMPO
For nX := 1 to Len( aCamposEnc )

	If SX3->(dbSeek(PadR(aCamposEnc[nX],10)))
	
		If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Alimenta a array aCampos                                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ADD FIELD aCampos TITULO SX3->X3_TITULO CAMPO SX3->X3_CAMPO ;
			TIPO SX3->X3_TIPO TAMANHO SX3->X3_TAMANHO DECIMAL SX3->X3_DECIMAL ;
			PICTURE PesqPict(SX3->X3_ARQUIVO,SX3->X3_CAMPO) ;
			NIVEL 1 F3 SX3->X3_F3 BOX SX3->X3_CBOX 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Define a validacao do campo                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCampos[Len(aCampos)][7] := &("{ || GACA180_02( '" + Alltrim(SX3->X3_VALID) +"', nOpc ) }")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa se o campo eh visual                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SX3->X3_VISUAL == "V" .Or. SX3->X3_CAMPO == "JMO_STATUS"
				aCampos[Len(aCampos)][13] := .T.
            Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa se o campo eh obrigatorio                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SX3->X3_CAMPO <> "JMO_STATUS"
	   			If x3uso(SX3->X3_USADO) .and. ((SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x") .or. VerByte(SX3->X3_RESERV,7))
					aCampos[Len(aCampos)][8] := .T.
				Endif
			Endif
            
	    Endif
	    
	Endif
	
Next nX
SX3->(dbSetOrder( 1 ))	// X3_ARQUIVO+X3_ORDEM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna o aHeader e o aCols de emprestimo da FillGetDados               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet 		:= aClone( Gaca180_15( nOpc, 1 ) )
aHeaderAux 	:= aClone(aRet[1])
aColsAux	:= aClone(aRet[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta a aCamposAux                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval( aHeaderAux, { |x| aAdd(aCamposAux, x[2]) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta o valor da movimentacao                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPos := aScan(aHeaderAux,{|x|Alltrim(x[2])="JMM_VALOR"})
aEval( aColsAux, { |x| nVlrMovim += x[nPos] } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os botoes da EnchoiceBar                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aButtons, {'NOTE', {|oDlgMovim| Gaca180_04(oDlgMovim,M->JMM_CLIENT,M->JMM_LOJA)}, STR0015, STR0037 } ) //"Histórico de locações" ## Locações
aAdd(aButtons, {'PESQUISA', {|| Gaca180_05()}, STR0016, STR0038 } ) //"Visualiza a publicação" ## Public
aAdd(aButtons, {'BMPINCLUIR', {|oDlgMovim| Gaca100_05(oDlgMovim,M->JMM_CLIENT,M->JMM_LOJA)}, STR0017, STR0039 } ) //"Visualiza reservas" ## Reservas
IF Existblock("GAC180BT")
	
	aButtons := ExecBlock("GAC180BT",.F.,.F.,aButtons)

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Antes de abrir a tela posiciona a tabela                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( cAlias )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da interface com o usuario                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgMovim TITLE STR0004 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] of oMainWnd PIXEL //"Movimentação"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Enchoice principal                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oEncJMM := MsMGet():New( cAlias,,nOpc,,,,,aPosObj1[1],,,,,,oDlgMovim,,,,,,.T.,aCampos )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os folders de emprestimo / devolucao e renovacao                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolders := TFolder():New(aPosObj1[2][1],aPosObj1[2][2],aFoldersMov, Array(Len(aFoldersMov)),oDlgMovim,,,, .T., .F.,aPosObj1[2][4]-aPosObj1[2][2],aPosObj1[2][3]-aPosObj1[2][1],)
oFolders:bSetOption := { |nNovaPasta| Gaca180_19(nNovaPasta) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GetDados do 1o Folder (Emprestimo)                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oEmprestimo := MsNewGetDados():New(0, 0, aPosObj1[2,3]-aPosObj1[2,1]-13, aPosObj1[2,4]-4, If(nOpc==2,0,GD_INSERT+GD_UPDATE+GD_DELETE),/*linok*/,/*tudok*/,/*cInitCpo*/,aCamposAux,/*freeze*/,100,/*fieldok*/,/*superdel*/,"Gaca180_07"/*delok*/,oFolders:aDialogs[1],aHeaderAux,aColsAux)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GetDados do 2o Folder (Devolucao)                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet 		:= aClone( Gaca180_15( nOpc, 2 ) )
aHeaderDev 	:= aClone(aRet[1])
aColsDev	:= aClone(aRet[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta os campos que podem ser alterados na newgetdados               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval( aHeaderDev, { |x| aAdd(aCamposDev, x[2]) } )

oDevolucao 	:= MsNewGetDados():New(0, 0, aPosObj1[2,3]-aPosObj1[2,1]-13, aPosObj1[2,4]-4, If(nOpc==2,0,GD_UPDATE),/*linok*/,/*tudok*/,/*cInitCpo*/,aCamposDev,/*freeze*/,100,/*fieldok*/,/*superdel*/,/*delok*/,oFolders:aDialogs[2],aHeaderDev,aColsDev)
oDevolucao:AddAction("MARCA",{|| GACA180_18(M->MARCA, 2)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GetDados do 3o Folder (Renovacao)                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Realiza uma nova copia do cabecalho e colunas, porem de acordo com configuracao do cliente
aRet 		:= aClone( Gaca180_15( nOpc, 3 ) )
aHeaderRen 	:= aClone(aRet[1])
aColsRen	:= aClone(aRet[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta os campos que podem ser alterados na newgetdados               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aEval( aHeaderRen, { |x| aAdd(aCamposRen, x[2]) } )

oRenovacao := MsNewGetDados():New(0, 0, aPosObj1[2,3]-aPosObj1[2,1]-13, aPosObj1[2,4]-4, If(nOpc==2,0,GD_UPDATE),/*linok*/,/*tudok*/,/*cInitCpo*/,aCamposRen,/*freeze*/,100,/*fieldok*/,/*superdel*/,/*delok*/,oFolders:aDialogs[3],aHeaderRen,aColsRen)
oRenovacao:AddAction("MARCA",{|| GACA180_18( M->MARCA, 3 ) }) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os folders de emprestimo / devolucao e renovacao                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanelVlr  := TPanel():New(aPosObj1[3,1], aPosObj1[3,2], "", oDlgMovim, NIL, .T., .F., NIL, NIL, aPosObj1[3,4]-aPosObj1[3,2], 67, .T., .F. )

//************************************* MONTAGEM BOX, SAY E GET EMPRESTIMOS ****************************************************

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³BOX Emprestimo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBoxEmp:= TGROUP():Create(oPanelVlr)
oBoxEmp:cName := "oBoxEmp"
oBoxEmp:cCaption := 'Empréstimos'
oBoxEmp:nLeft := 15
oBoxEmp:nTop := 05
oBoxEmp:nWidth := 250
oBoxEmp:nHeight := 125
oBoxEmp:lShowHint := .F.
oBoxEmp:lReadOnly := .F.
oBoxEmp:Align := 0
oBoxEmp:lVisibleControl := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Subtotal Emprestimo                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Say
oSaySubEmp:= TSAY():Create(oPanelVlr)
oSaySubEmp:cName := "oSaySubEmp"
oSaySubEmp:cCaption := aTotais[1][1]
oSaySubEmp:nLeft := 30
oSaySubEmp:nTop := 25
oSaySubEmp:nWidth := 65
oSaySubEmp:nHeight := 17
oSaySubEmp:lShowHint := .F.
oSaySubEmp:lReadOnly := .F.
oSaySubEmp:Align := 0
oSaySubEmp:lVisibleControl := .T.
oSaySubEmp:lWordWrap := .F.
oSaySubEmp:lTransparent := .F.
//Get
oGetSubEmp:= TGET():Create(oPanelVlr)
oGetSubEmp:cName := "oGetSubEmp"                        
oGetSubEmp:nLeft := 100 
oGetSubEmp:nTop := 25 
oGetSubEmp:nWidth := 150
oGetSubEmp:nHeight := 21
oGetSubEmp:lShowHint := .F.
oGetSubEmp:lReadOnly := .F.
oGetSubEmp:Align := 0
oGetSubEmp:cVariable := "nSubtEmp"
oGetSubEmp:bSetGet := {|u| If(PCount()>0,nSubtEmp:=u,nSubtEmp) }
oGetSubEmp:lVisibleControl := .T.
oGetSubEmp:lPassword := .F.
oGetSubEmp:lHasButton := .T.
oGetSubEmp:bChange := {|| aTotais[1][2] }
oGetSubEmp:Picture := PesqPict("SE1","E1_VALOR")
oGetSubEmp:bWhen := {|| .F.}	  						
/*oGetSubtEmp:bChange := {|| If((aTotais[3][2]>=0.And.Gac180_SubT(2)+Gac180_Multa(2)-aTotais[3][2]>=0),;
								Gac180_Desc( 2, aTotais[3][2] ),;
								Nil) }*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Multas/Acrescimo  Emprestimo                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Say   
oSayMulEmp:= TSAY():Create(oPanelVlr)
oSayMulEmp:cName := "oSayMulEmp"
oSayMulEmp:cCaption := aTotais[2][1]
oSayMulEmp:nLeft := 30
oSayMulEmp:nTop := 50
oSayMulEmp:nWidth := 65
oSayMulEmp:nHeight := 17
oSayMulEmp:lShowHint := .F.
oSayMulEmp:lReadOnly := .F.
oSayMulEmp:Align := 0
oSayMulEmp:lVisibleControl := .T.
oSayMulEmp:lWordWrap := .F.
oSayMulEmp:lTransparent := .F.
//Get
oGetMulEmp:= TGET():Create(oPanelVlr)
oGetMulEmp:cName := "oGetMulEmp"                        
oGetMulEmp:nLeft := 100 
oGetMulEmp:nTop := 50 
oGetMulEmp:nWidth := 150
oGetMulEmp:nHeight := 21
oGetMulEmp:lShowHint := .F.
oGetMulEmp:lReadOnly := .F.
oGetMulEmp:Align := 0
oGetMulEmp:cVariable := "nMultaEmp"
oGetMulEmp:bSetGet := {|u| If(PCount()>0,nMultaEmp:=u,nMultaEmp) }
oGetMulEmp:lVisibleControl := .T.
oGetMulEmp:lPassword := .F.
oGetMulEmp:lHasButton := .T.
oGetMulEmp:bChange := {|| aTotais[2][2] }
oGetMulEmp:Picture := PesqPict("SE1","E1_VALOR")
oGetMulEmp:bWhen := {|| .F.}	  						
/*oGetMulEmp:bChange := {|| If((aTotais[3][2]>=0.And.Gac180_SubT(2)+Gac180_Multa(2)-aTotais[3][2]>=0),;
								Gac180_Desc( 2, aTotais[3][2] ),;
								Nil) }*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Descontos Emprestimo                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//SAY
oSayDesEmp:= TSAY():Create(oPanelVlr)
oSayDesEmp:cName := "oSayDesEmp"
oSayDesEmp:cCaption := aTotais[3][1]
oSayDesEmp:nLeft := 30
oSayDesEmp:nTop := 75
oSayDesEmp:nWidth := 65
oSayDesEmp:nHeight := 17
oSayDesEmp:lShowHint := .F.
oSayDesEmp:lReadOnly := .F.
oSayDesEmp:Align := 0
oSayDesEmp:lVisibleControl := .T.
oSayDesEmp:lWordWrap := .F.
oSayDesEmp:lTransparent := .F.    
//GET
oGetDesEmp:= TGET():Create(oPanelVlr)
oGetDesEmp:cName := "oGetDesEmp"                        
oGetDesEmp:nLeft := 100 
oGetDesEmp:nTop := 75 
oGetDesEmp:nWidth := 150
oGetDesEmp:nHeight := 21
oGetDesEmp:lShowHint := .F.
oGetDesEmp:lReadOnly := .F.
oGetDesEmp:Align := 0
oGetDesEmp:cVariable := "nDescEmp"
oGetDesEmp:bSetGet := {|u| If(PCount()>0,nDescEmp:=u,nDescEmp) }
oGetDesEmp:lVisibleControl := .T.
oGetDesEmp:lPassword := .F.
oGetDesEmp:lHasButton := .T.
oGetDesEmp:bChange := {|| aTotais[3][2] }
oGetDesEmp:Picture := PesqPict("SE1","E1_VALOR")
oGetDesEmp:bWhen := {|| .T.}	  						
oGetDesEmp:bChange := {|| Gaca180_25()}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Emprestimo                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Say
oSayTotEmp:= TSAY():Create(oPanelVlr)
oSayTotEmp:cName := "oSayTotEmp"
oSayTotEmp:cCaption := aTotais[4][1]
oSayTotEmp:nLeft := 30
oSayTotEmp:nTop := 100
oSayTotEmp:nWidth := 65
oSayTotEmp:nHeight := 17
oSayTotEmp:lShowHint := .F.
oSayTotEmp:lReadOnly := .F.
oSayTotEmp:Align := 0
oSayTotEmp:lVisibleControl := .T.
oSayTotEmp:lWordWrap := .F.
oSayTotEmp:lTransparent := .F.     
//GET
oGetTotEmp:= TGET():Create(oPanelVlr)
oGetTotEmp:cName := "oGetTotEmp"                        
oGetTotEmp:nLeft := 100 
oGetTotEmp:nTop := 100 
oGetTotEmp:nWidth := 150
oGetTotEmp:nHeight := 21
oGetTotEmp:lShowHint := .F.
oGetTotEmp:lReadOnly := .F.
oGetTotEmp:Align := 0
oGetTotEmp:cVariable := "nTotEmp"
oGetTotEmp:bSetGet := {|u| If(PCount()>0,nTotEmp:=u,nTotEmp) }
oGetTotEmp:lVisibleControl := .T.
oGetTotEmp:lPassword := .F.
oGetTotEmp:lHasButton := .T.
oGetTotEmp:bChange := {|| aTotais[4][2] }
oGetTotEmp:Picture := PesqPict("SE1","E1_VALOR")
oGetTotEmp:bWhen := {|| .F.}


//************************************* MONTAGEM BOX, SAY E GET DEVOLUCOES ****************************************************

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³BOX DEVOLUCOES³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBoxDev:= TGROUP():Create(oPanelVlr)
oBoxDev:cName := "oGprFiltros"
oBoxDev:cCaption := 'Devoluções'
oBoxDev:nLeft := 365
oBoxDev:nTop := 05
oBoxDev:nWidth := 250
oBoxDev:nHeight := 125
oBoxDev:lShowHint := .F.
oBoxDev:lReadOnly := .F.
oBoxDev:Align := 0
oBoxDev:lVisibleControl := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Subtotal Devolucoes                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Say
oSaySubDev:= TSAY():Create(oPanelVlr)
oSaySubDev:cName := "oSaySubDev"
oSaySubDev:cCaption := aTotais[1][1]
oSaySubDev:nLeft := 380
oSaySubDev:nTop := 25
oSaySubDev:nWidth := 65
oSaySubDev:nHeight := 17
oSaySubDev:lShowHint := .F.
oSaySubDev:lReadOnly := .F.
oSaySubDev:Align := 0
oSaySubDev:lVisibleControl := .T.
oSaySubDev:lWordWrap := .F.
oSaySubDev:lTransparent := .F.
//Get
oGetSubDev:= TGET():Create(oPanelVlr)
oGetSubDev:cName := "oGetSubDev"                        
oGetSubDev:nLeft := 450 
oGetSubDev:nTop := 25 
oGetSubDev:nWidth := 150
oGetSubDev:nHeight := 21
oGetSubDev:lShowHint := .F.
oGetSubDev:lReadOnly := .F.
oGetSubDev:Align := 0
oGetSubDev:cVariable := "nSubtDev"
oGetSubDev:bSetGet := {|u| If(PCount()>0,nSubtDev:=u,nSubtDev) }
oGetSubDev:lVisibleControl := .T.
oGetSubDev:lPassword := .F.
oGetSubDev:lHasButton := .T.
oGetSubDev:bChange := {|| aTotais[1][2] }
oGetSubDev:Picture := PesqPict("SE1","E1_VALOR")
oGetSubDev:bWhen := {|| .F.}	  						
/*oGetSubDev:bChange := {|| If((aTotais[3][2]>=0.And.Gac180_SubT(2)+Gac180_Multa(2)-aTotais[3][2]>=0),;
								Gac180_Desc( 2, aTotais[3][2] ),;
								Nil) }*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Multas/Acrescimo  Devolucoes                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Say   
oSayMulDev:= TSAY():Create(oPanelVlr)
oSayMulDev:cName := "oSayMulDev"
oSayMulDev:cCaption := aTotais[2][1]
oSayMulDev:nLeft := 380
oSayMulDev:nTop := 50
oSayMulDev:nWidth := 65
oSayMulDev:nHeight := 17
oSayMulDev:lShowHint := .F.
oSayMulDev:lReadOnly := .F.
oSayMulDev:Align := 0
oSayMulDev:lVisibleControl := .T.
oSayMulDev:lWordWrap := .F.
oSayMulDev:lTransparent := .F.
//Get
oGetMulDev:= TGET():Create(oPanelVlr)
oGetMulDev:cName := "oGetMulDev"                        
oGetMulDev:nLeft := 450 
oGetMulDev:nTop := 50 
oGetMulDev:nWidth := 150
oGetMulDev:nHeight := 21
oGetMulDev:lShowHint := .F.
oGetMulDev:lReadOnly := .F.
oGetMulDev:Align := 0
oGetMulDev:cVariable := "nMultaDev"
oGetMulDev:bSetGet := {|u| If(PCount()>0,nMultaDev:=u,nMultaDev) }
oGetMulDev:lVisibleControl := .T.
oGetMulDev:lPassword := .F.
oGetMulDev:lHasButton := .T.
oGetMulDev:bChange := {|| aTotais[2][2] }
oGetMulDev:Picture := PesqPict("SE1","E1_VALOR")
oGetMulDev:bWhen := {|| .F.}	  						
/*oGetMulDev:bChange := {|| If((aTotais[3][2]>=0.And.Gac180_SubT(2)+Gac180_Multa(2)-aTotais[3][2]>=0),;
								Gac180_Desc( 2, aTotais[3][2] ),;
								Nil) }*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Descontos Devolucoes                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//SAY
oSayDesDev:= TSAY():Create(oPanelVlr)
oSayDesDev:cName := "oSayDesDev"
oSayDesDev:cCaption := aTotais[3][1]
oSayDesDev:nLeft := 380
oSayDesDev:nTop := 75
oSayDesDev:nWidth := 65
oSayDesDev:nHeight := 17
oSayDesDev:lShowHint := .F.
oSayDesDev:lReadOnly := .F.
oSayDesDev:Align := 0
oSayDesDev:lVisibleControl := .T.
oSayDesDev:lWordWrap := .F.
oSayDesDev:lTransparent := .F.    
//GET
oGetDesDev:= TGET():Create(oPanelVlr)
oGetDesDev:cName := "oGetDesDev"                        
oGetDesDev:nLeft := 450 
oGetDesDev:nTop := 75 
oGetDesDev:nWidth := 150
oGetDesDev:nHeight := 21
oGetDesDev:lShowHint := .F.
oGetDesDev:lReadOnly := .F.
oGetDesDev:Align := 0
oGetDesDev:cVariable := "nDescDev"
oGetDesDev:bSetGet := {|u| If(PCount()>0,nDescDev:=u,nDescDev) }
oGetDesDev:lVisibleControl := .T.
oGetDesDev:lPassword := .F.
oGetDesDev:lHasButton := .T.
oGetDesDev:bChange := {|| aTotais[3][2] }
oGetDesDev:Picture := PesqPict("SE1","E1_VALOR")
oGetDesDev:bWhen := {|| .T.}	  						
oGetDesDev:bChange := {|| gaca180_27() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Devolucoes                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Say
oSayTotDev:= TSAY():Create(oPanelVlr)
oSayTotDev:cName := "oSayTotDev"
oSayTotDev:cCaption := aTotais[4][1]
oSayTotDev:nLeft := 380
oSayTotDev:nTop := 100
oSayTotDev:nWidth := 65
oSayTotDev:nHeight := 17
oSayTotDev:lShowHint := .F.
oSayTotDev:lReadOnly := .F.
oSayTotDev:Align := 0
oSayTotDev:lVisibleControl := .T.
oSayTotDev:lWordWrap := .F.
oSayTotDev:lTransparent := .F.     
//GET
oGetTotDev:= TGET():Create(oPanelVlr)
oGetTotDev:cName := "oGetTotDev"                        
oGetTotDev:nLeft := 450 
oGetTotDev:nTop := 100 
oGetTotDev:nWidth := 150
oGetTotDev:nHeight := 21
oGetTotDev:lShowHint := .F.
oGetTotDev:lReadOnly := .F.
oGetTotDev:Align := 0
oGetTotDev:cVariable := "nTotDev"
oGetTotDev:bSetGet := {|u| If(PCount()>0,nTotDev:=u,nTotDev) }
oGetTotDev:lVisibleControl := .T.
oGetTotDev:lPassword := .F.
oGetTotDev:lHasButton := .T.
oGetTotDev:bChange := {|| }
oGetTotDev:Picture := PesqPict("SE1","E1_VALOR")
oGetTotDev:bWhen := {|| .F.}

//************************************* MONTAGEM BOX, SAY E GET RENOVACOES ****************************************************

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³BOX RENOVACOES³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBoxRen:= TGROUP():Create(oPanelVlr)
oBoxRen:cName := "oGprFiltros"
oBoxRen:cCaption := 'Renovações'
oBoxRen:nLeft := 715
oBoxRen:nTop := 05
oBoxRen:nWidth := 250
oBoxRen:nHeight := 125
oBoxRen:lShowHint := .F.
oBoxRen:lReadOnly := .F.
oBoxRen:Align := 0
oBoxRen:lVisibleControl := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Subtotal Renovacoes                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Say
oSaySubRen:= TSAY():Create(oPanelVlr)
oSaySubRen:cName := "oSaySubRen"
oSaySubRen:cCaption := aTotais[1][1]
oSaySubRen:nLeft := 730
oSaySubRen:nTop := 25
oSaySubRen:nWidth := 65
oSaySubRen:nHeight := 17
oSaySubRen:lShowHint := .F.
oSaySubRen:lReadOnly := .F.
oSaySubRen:Align := 0
oSaySubRen:lVisibleControl := .T.
oSaySubRen:lWordWrap := .F.
oSaySubRen:lTransparent := .F.
//Get
oGetSubRen:= TGET():Create(oPanelVlr)
oGetSubRen:cName := "oGetSubRen"                        
oGetSubRen:nLeft := 800 
oGetSubRen:nTop := 25 
oGetSubRen:nWidth := 150
oGetSubRen:nHeight := 21
oGetSubRen:lShowHint := .F.
oGetSubRen:lReadOnly := .F.
oGetSubRen:Align := 0
oGetSubRen:cVariable := "nSubtRen"
oGetSubRen:bSetGet := {|u| If(PCount()>0,nSubtRen:=u,nSubtRen) }
oGetSubRen:lVisibleControl := .T.
oGetSubRen:lPassword := .F.
oGetSubRen:lHasButton := .T.
oGetSubRen:bChange := {|| aTotais[1][2] }
oGetSubRen:Picture := PesqPict("SE1","E1_VALOR")
oGetSubRen:bWhen := {|| .F.}	  						
/*oGetSubRen:bChange := {|| If((aTotais[3][2]>=0.And.Gac180_SubT(2)+Gac180_Multa(2)-aTotais[3][2]>=0),;
								Gac180_Desc( 2, aTotais[3][2] ),;
								Nil) }*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Multas/Acrescimo  Renovacoes                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Say   
oSayMulRen:= TSAY():Create(oPanelVlr)
oSayMulRen:cName := "oSayMulRen"
oSayMulRen:cCaption := aTotais[2][1]
oSayMulRen:nLeft := 730
oSayMulRen:nTop := 50
oSayMulRen:nWidth := 65
oSayMulRen:nHeight := 17
oSayMulRen:lShowHint := .F.
oSayMulRen:lReadOnly := .F.
oSayMulRen:Align := 0
oSayMulRen:lVisibleControl := .T.
oSayMulRen:lWordWrap := .F.
oSayMulRen:lTransparent := .F.
//Get
oGetMulRen:= TGET():Create(oPanelVlr)
oGetMulRen:cName := "oGetMulRen"                        
oGetMulRen:nLeft := 800 
oGetMulRen:nTop := 50 
oGetMulRen:nWidth := 150
oGetMulRen:nHeight := 21
oGetMulRen:lShowHint := .F.
oGetMulRen:lReadOnly := .F.
oGetMulRen:Align := 0
oGetMulRen:cVariable := "nMultaRen"
oGetMulRen:bSetGet := {|u| If(PCount()>0,nMultaRen:=u,nMultaRen) }
oGetMulRen:lVisibleControl := .T.
oGetMulRen:lPassword := .F.
oGetMulRen:lHasButton := .T.
oGetMulRen:bChange := {|| aTotais[2][2] }
oGetMulRen:Picture := PesqPict("SE1","E1_VALOR")
oGetMulRen:bWhen := {|| .F.}	  						
/*oGetMulRen:bChange := {|| If((aTotais[3][2]>=0.And.Gac180_SubT(2)+Gac180_Multa(2)-aTotais[3][2]>=0),;
								Gac180_Desc( 2, aTotais[3][2] ),;
								Nil) }*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Descontos Renovacoes                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//SAY
oSayDesRen:= TSAY():Create(oPanelVlr)
oSayDesRen:cName := "oSayDesRen"
oSayDesRen:cCaption := aTotais[3][1]
oSayDesRen:nLeft := 730
oSayDesRen:nTop := 75
oSayDesRen:nWidth := 65
oSayDesRen:nHeight := 17
oSayDesRen:lShowHint := .F.
oSayDesRen:lReadOnly := .F.
oSayDesRen:Align := 0
oSayDesRen:lVisibleControl := .T.
oSayDesRen:lWordWrap := .F.
oSayDesRen:lTransparent := .F.    
//GET
oGetDesRen:= TGET():Create(oPanelVlr)
oGetDesRen:cName := "oGetDesRen"                        
oGetDesRen:nLeft := 800 
oGetDesRen:nTop := 75 
oGetDesRen:nWidth := 150
oGetDesRen:nHeight := 21
oGetDesRen:lShowHint := .F.
oGetDesRen:lReadOnly := .F.
oGetDesRen:Align := 0
oGetDesRen:cVariable := "nDescRen"
oGetDesRen:bSetGet := {|u| If(PCount()>0,nDescRen:=u,nDescRen) }
oGetDesRen:lVisibleControl := .T.
oGetDesRen:lPassword := .F.
oGetDesRen:lHasButton := .T.
oGetDesRen:bChange := {|| aTotais[3][2] }
oGetDesRen:Picture := PesqPict("SE1","E1_VALOR")
oGetDesRen:bWhen := {|| .T.}	  						
oGetDesRen:bChange := {|| Gaca180_25() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Renovacoes                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Say
oSayTotRen:= TSAY():Create(oPanelVlr)
oSayTotRen:cName := "oSayTotRen"
oSayTotRen:cCaption := aTotais[4][1]
oSayTotRen:nLeft := 730
oSayTotRen:nTop := 100
oSayTotRen:nWidth := 65
oSayTotRen:nHeight := 17
oSayTotRen:lShowHint := .F.
oSayTotRen:lReadOnly := .F.
oSayTotRen:Align := 0
oSayTotRen:lVisibleControl := .T.
oSayTotRen:lWordWrap := .F.
oSayTotRen:lTransparent := .F.     
//GET
oGetTotRen:= TGET():Create(oPanelVlr)
oGetTotRen:cName := "oGetTotRen"                        
oGetTotRen:nLeft := 800 
oGetTotRen:nTop := 100 
oGetTotRen:nWidth := 150
oGetTotRen:nHeight := 21
oGetTotRen:lShowHint := .F.
oGetTotRen:lReadOnly := .F.
oGetTotRen:Align := 0
oGetTotRen:cVariable := "nTotRen"
oGetTotRen:bSetGet := {|u| If(PCount()>0,nTotRen:=u,nTotRen) }
oGetTotRen:lVisibleControl := .T.
oGetTotRen:lPassword := .F.
oGetTotRen:lHasButton := .T.
oGetTotRen:bChange := {|| aTotais[4][2] }
oGetTotRen:Picture := PesqPict("SE1","E1_VALOR")
oGetTotRen:bWhen := {|| .F.}

                    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exibe a tela apos montar os objetos que a compoe³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlgMovim ON INIT (Gac180_SubT(2,nVlrMovim),;
 							EnchoiceBar(oDlgMovim,;
 							{|| iif(nOpc<>2,(lConfirma:=Gaca180_21() .and. Gaca180_24() , If(lConfirma,oDlgMovim:End(),NIL)),oDlgMovim:End()) },;
 							{|| lConfirma:=.F.,oDlgMovim:End() } ,,aButtons))
                            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se confirmou ou nao a tela de movimentacao                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc <> 2
	If lConfirma
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama a funcao de gravacao                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lEmprestimo := .F.
		Begin Transaction
		lGravou := Gaca180_09( @lEmprestimo )
		End Transaction
		
		If lGravou .And. lEmprestimo
			While (GetSx8Len() > nSaveSx8)
				ConfirmSx8()
			End
		Else
			While (GetSx8Len() > nSaveSx8)
				RollBackSx8()
			End
		Endif
		
		/* Ponto de entrada generico, disponivel apos a gravacao de todas as transacoes (emprestimos, devolucoes e 
		   renovacoes), para permitir tratamentos especificos como emissao de protocolos ou integracao com outros 
		   sistemas. */
 		
		If ExistBlock("GAC180GR")
			ExecBlock("GAC180GR", .F., .F., M->JMM_CODMOV )
		Endif   
		
	Else
		While (GetSx8Len() > nSaveSx8)
			RollBackSx8()
		End
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a area de trabalho                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GACA180_02ºAutor  ³Andre Veiga         º Data ³  21/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa gatilhos e validacoes da enchoice do JMM           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ lExp1 := Gaca180_02( cExp2 )                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ lExp1 - Logico. Valid do campo digitado na Enchoice        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cExp2 - Valid do campo digitado na Enchoice                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GACA180                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACA180_02( cValid, nOpc )
Local lRet			:= .T.	 					// Retorno da funcao 
Local aCamposDev	:= {}						// Array com os campos que aparecerão no ListBox

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa a validacao do campo                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( cValid )
	lRet := &( cValid )
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa os gatilhos do campo se houver                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If ExistTrigger(SubStr(ReadVar(),4))
		RunTrigger( 1,,,oEncJMM )
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o campo informado for o codigo do cliente inicializa a variavel com  ³
//³ o tipo do cliente (para posteriormente a rotina buscar as regras)       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. (Alltrim(SubStr(ReadVar(),4)) $ "JMM_CLIENT,JMM_LOJA")
	JMO->(dbSetOrder(1))
	If JMO->(dbSeek(xFilial("JMO")+SA1->A1_COD+SA1->A1_LOJA)) .OR. JMO->(dbSeek(xFilial("JMO")+M->JMM_CLIENT))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se venceu o limite do bloqueio, libera o cliente                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JMO->JMO_STATUS == "2" .And. JMO->JMO_DTBLOQ < dDataBase
			JMO->(RecLock("JMO",.F.))
			JMO->JMO_STATUS	:= "1"
			JMO->JMO_DTBLOQ	:= Ctod(Space(8))
		    JMO->(MsUnlock())
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa as variaveis                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M->JMO_TPUSR 	:= JMO->JMO_TPUSR
		M->JMO_STATUS	:= JMO->JMO_STATUS
		M->JMO_DTBLOQ	:= JMO->JMO_DTBLOQ
		// Preenchimento manual   
		M->JMM_TPUSR 	:= JMO->JMO_TPUSR
		M->JMM_STATUS	:= JMO->JMO_STATUS
		M->JMM_DTBLOQ	:= JMO->JMO_DTBLOQ      	
		IF alltrim(M->JMM_LOJA) == "" 
	   		SA1->(dbSetOrder(1))			
			If SA1->(dbSeek(xFilial("SA1")+M->JMM_CLIENT))
				M->JMM_NOME 	:= SA1->A1_NREDUZ
			endif     
			MsgInfo("Para preenchimento de todas informações selecione a empresa","Atenção")
	  	endif
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nao encontrar o cliente inicializa as variaveis "zeradas"            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M->JMO_TPUSR 	:= Space(TamSx3("JMO_TPUSR")[1])
		M->JMO_STATUS	:= "1"				// 1-Regular  2-Suspenso
		M->JMO_DTBLOQ	:= Ctod(Space(8))	// Data limite do bloqueio
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta o arquivo de trabalho para o folder de devolucoes e renovacoes ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		oEmprestimo:aCols:=	{}
		aRet 		     := aClone( Gaca180_15( nOpc, 1 ) )
		oEmprestimo:aCols:= aClone(aRet[2])
		oEmprestimo:oBrowse:Refresh() 
		
		oDevolucao:aCols:=	{}
		aRet 		     := aClone( Gaca180_15( nOpc, 2 ) )
		oDevolucao:aCols:= aClone(aRet[2])
		oDevolucao:oBrowse:Refresh()
		  
		oRenovacao:aCols:=	{}
		aRet 		     := aClone( Gaca180_15( nOpc, 3 ) )
		oRenovacao:aCols:= aClone(aRet[2])
		oRenovacao:oBrowse:Refresh()

		Gaca180_16(NIL,NIL,NIL,nOpc)
		If oFolders:nOption == 2
			oDevolucao:oBrowse:Default()
			oDevolucao:oBrowse:Refresh()
		ElseIf oFolders:nOption == 3
			oRenovacao:oBrowse:Default()
			oRenovacao:oBrowse:Refresh()
		Endif
	Endif
	
Endif

Return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³GACA180_03ºAutor  ³Andre Veiga         º Data ³  21/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para validacao do campo JMM->JMM_EXEMPL e p/  carre-º±±
±±º          ³ gar as informacoes da publicacao na aCols                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GACA180                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_03( cCodExemplar, lRenovacao )
Local lRet 				:= .T.							// Retorno da funcao
Local aHeaderAux		:= {}							// aHeader auxiliar
Local nPosTitulo		:= 0 							// Coluna da aCols que estah o titulo da publicacao
Local nPosDtSai 		:= 0 							// Coluna da aCols que estah a data da movimentacao 
Local nPosDtPrDv		:= 0 							// Coluna da aCols que estah a data da previsao da devolucao
Local nPosValor			:= 0							// Coluna da aCols que estah o valor do emprestimo
Local nPosTombo 		:= 0							// Coluna da aCols que estah o tombo
Local nPosExempl 		:= 0							// Coluna da aCols que estah o Cod.do exemplar
Local nPosPublic 		:= 0							// Coluna da aCols que estah o Cod.da publicacao
Local nPosCodLoc		:= 0							// Coluna da aCols que estah o Cod. do Local do exemplar
Local nPosDesLoc		:= 0							// Coluna da aCols que estah a Descricao do Local do exemplar
Local nLinha 			:= 0							// Linha da aCols
Local nX 				:= 0							// Variavel para controle do Loop
Local nPos				:= 0							// Variavel auxiliar
Local nOpcao 			:= oFolders:nOption 			// Opcao. 1-Emprestar 2-Devolver 3-Renovar
Local cPublicacao		:= ""							// Codigo da publicacao
Local nDiasEmprestimo	:= 0 							// Numero de dias para o emprestimo
Local cReserva			:= ""							// Codigo da reserva
Local nValores			:= 0							// Armazena a valor dos emprestimos
Local aSE1Tmp 			:= StrTokArr(GetMV("MV_GACMUL"),"|")
Local cPrefixo          := ""

Default cCodExemplar	:= &(ReadVar())				// Codigo do exemplar. Pega com readvar pq eh utilizada no valid da getdados na movimentacao
Default lRenovacao 		:= .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ja foi informado o cliente (Eh necessario o cliente para    ³
//³ buscar as regras de emprestimo)                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( M->JMM_CLIENT + M->JMM_LOJA )
	MsgStop( STR0018 ) //"Para fazer a movimentação do acervo é necessário informar o usuário."
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o cliente nao estah bloqueado                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JMO")
JMO->( dbSetOrder(1) )//JMO_FILIAL+JMO_CLIENT+JMO_LOJA
if JMO->(dbSeek (xFilial("JMO")+ M->JMM_CLIENT + M->JMM_LOJA ))
	If JMO->JMO_STATUS == "2" .And. (Empty(M->JMO_DTBLOQ) .Or. M->JMO_DTBLOQ>=dDataBase) 
		MsgStop( STR0019 + If(!Empty(M->JMO_DTBLOQ),STR0020+DtoC(M->JMO_DTBLOQ),"") ) //"O usuário está bloqueado para novos empréstimos"###" até a data "
		Return .F.
	Endif		
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a posicao dos campos na GetDados                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeaderAux 	:= aClone( oEmprestimo:aHeader )
nPosTombo 	:= aScan( aHeaderAux, { |x| Alltrim(x[2]) == "JMM_TOMBO" } )
nPosExempl	:= aScan( aHeaderAux, { |x| Alltrim(x[2]) == "JMM_EXEMPL" } )
nPosTitulo 	:= aScan( aHeaderAux, { |x| Alltrim(x[2]) == "JMM_TITULO" } )
nPosDtSai 	:= aScan( aHeaderAux, { |x| Alltrim(x[2]) == "JMM_DTSAI" } )
nPosDtPrDv 	:= aScan( aHeaderAux, { |x| Alltrim(x[2]) == "JMM_DTPRDV" } )
nPosValor 	:= aScan( aHeaderAux, { |x| Alltrim(x[2]) == "JMM_VALOR" } )
nPosReserva	:= aScan( aHeaderAux, { |x| Alltrim(x[2]) == "JMM_RESERV" } )
nPosPublic	:= aScan( aHeaderAux, { |x| Alltrim(x[2]) == "JMM_PUBLIC" } )
nPosCodLoc	:= aScan( aHeaderAux, { |x| Alltrim(x[2]) == "JMM_LOCACE" } )
nPosDesLoc	:= aScan( aHeaderAux, { |x| Alltrim(x[2]) == "JMM_DESLOC" } )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz a validacao do campo. Verifica se o numero do exemplar informado    ³
//³ existe na tabela JM1                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(ExistCpo('JM1',cCodExemplar,1))
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a publicacao estah no acervo (valida qdo for emprestimo mas ³
//³ nao quando for renovacao)                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRenovacao
	lRet := Gaca180_12( cCodExemplar, .F. )
	If !lRet
		MsgStop( STR0021 ) //"Operação inválida. Esta publicação não está no acervo."
		Return .F.
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a publicacao foi descartada                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Posicione("JM1",1,xFilial("JM1")+cCodExemplar,"JM1_STATUS") == "2"
	MsgStop( STR0022 ) //"Operação inválida. Este exemplar já foi descartado."
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a publicacao estah reservada                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPublicacao := Posicione("JM1",1,xFilial("JM1")+cCodExemplar,"JM1_PUBLIC")
lRet := Gaca100_10( cCodExemplar, cPublicacao, M->JMM_CLIENT, M->JMM_LOJA , lRenovacao )
If !lRet
	Return .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se as validacoes estiverem ok. Alimenta a aCols com as informacoes da   ³
//³ publicacao (Somente se for chamada da getdados)                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. ("JMM_EXEMPL" $ Alltrim(ReadVar()))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ verifica qual o tipo da publicacao                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->JM0_TPPUBL := Gaca180_11( cCodExemplar, "JM0_TPPUBL" )
	
	If M->JM0_TPPUBL <> Nil

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona o arquivo das regras de emprestimo                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea( "JML" )
		dbSetOrder( 1 )	//	JML_FILIAL+JML_TPUSR+JML_TPPUBL
		If !dbSeek( xFilial("JML")+M->JMO_TPUSR+M->JM0_TPPUBL ) 
			If !dbSeek( xFilial("JML")+Space(TamSx3("JMO_TPUSR")[1])+M->JM0_TPPUBL ) 
				If !dbSeek( xFilial("JML")+M->JMO_TPUSR+Space(TamSx3("JM0_TPPUBL")[1]) ) 
					If !dbSeek( xFilial("JML")+Space(TamSx3("JMO_TPUSR")[1])+Space(TamSx3("JM0_TPPUBL")[1]) ) 
						MsgStop(STR0023+; //"Impossível continuar. Não foi encontrada nenhuma regra de empréstimo para esta publicação e este usuário."
								Chr(10)+STR0024) //"Verifique o cadastro de regras de empréstimo."
						Return .F.
					Endif
				Endif
			Endif
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega o aCols com o titulo da publicacao                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLinha := oEmprestimo:nAt
		If nPosTitulo > 0
		 	oEmprestimo:aCols[nLinha][nPosTitulo] 	:= Gaca180_11( cCodExemplar, "JM0_TITULO" )
		Endif
		If nPosDtSai > 0
		 	oEmprestimo:aCols[nLinha][nPosDtSai] 	:= dDataBase
		Endif
		If nPosdtPrDv > 0
			oEmprestimo:aCols[nLinha][nPosDtPrDv]	:= GacDiaUtil( dDataBase, JML->JML_PRAZO, JML->JML_CODCAL,JML->JML_CALEND=="1" )		 	
		Endif
		If nPosValor > 0
		 	oEmprestimo:aCols[nLinha][nPosValor]	:= JML->JML_VALOR
		Endif
		If nPosReserva > 0									
			JMN->(dbSetOrder(2)) // JMN_FILIAL+JMN_EXEMPL+JMN_CLIENT+JMN_LOJA
			If JMN->(dbSeek(xFilial("JMN")+cCodExemplar+M->JMM_CLIENT+M->JMM_LOJA))
			 	oEmprestimo:aCols[nLinha][nPosReserva]	:= JMN->JMN_RESERV
			Endif
		Endif
		If nPosTombo > 0
		 	oEmprestimo:aCols[nLinha][nPosTombo]	:= Posicione("JM1",1,xFilial("JM1")+cCodExemplar,"JM1_TOMBO")
		Endif
		If nPosPublic > 0
		 	oEmprestimo:aCols[nLinha][nPosPublic]	:= Posicione("JM1",1,xFilial("JM1")+cCodExemplar,"JM1_PUBLIC")
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Preenche os dados do local do exemplar selecionado						³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		 	
		If nPosCodLoc > 0
			oEmprestimo:aCols[nLinha][nPosCodLoc]	:= POSICIONE("JA3",1,XFILIAL("JA3")+ POSICIONE("JM1",1,XFILIAL("JM1")+cCodExemplar,"JM1_LOCACE") ,"JA3_CODLOC")
			oEmprestimo:aCols[nLinha][nPosDesLoc]	:= POSICIONE("JA3",1,XFILIAL("JA3")+ POSICIONE("JM1",1,XFILIAL("JM1")+cCodExemplar,"JM1_LOCACE") ,"JA3_DESLOC")
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acerta os valores na tela (soma o valor do emprestimo atual no subtotal)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 To Len(oEmprestimo:aCols)
			nValores := nValores + oEmprestimo:aCols[nX][nPosValor]	
		Next nX
				
		Gac180_SubT( 2, nValores )

	Else
	
		MsgInfo(STR0025 + cCodExemplar + "'") //"Não encontrou o exemplar de código '"
		
	Endif

Endif

Return lRet 
                                                                                                                                                                               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Gaca180_04ºAutor  ³Andre Veiga         º Data ³  22/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta uma tela com o historico de locacoes do cliente      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ void  Gaca180_04( oExp1, cExp2, cExp3 )                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Nil                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ oExp1 - Objeto da tela principal (onde a tela do historico º±±
±±º          ³ estara amarrada)                                           º±±
±±º          ³ cExp2 - Codigo do cliente (SA1)                            º±±
±±º          ³ cExp3 - Codigo da loja                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GACA180                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_04( oDlgMovim, cCliente, cLoja )
Local aSizeAut 		:= {}						// Variavel para montagem da tela 
Local nTamWinCol	:= oMainWnd:nRight-(oMainWnd:nRight/4)		// Tamanho da tela em colunas 
Local nTamWinLin	:= oMainWnd:nBottom-(oMainWnd:nBottom/3)	// Tamanho da tela em linhas
Local aObjects1 	:= {}						// Variavel para montagem da tela (Folders)
Local aInfo1		:= {}						// Variavel para montagem da tela (Folders)
Local aPosObj1		:= {}						// Variavel para montagem da tela (Folders)
Local aButtons		:= {}						// Botoes da EnchoiceBar
Local aCamposGetD	:= {}						// Campos da GetDados
Local aColsAux		:= {}						// aCols Auxiliar
Local aHeaderAux	:= {}						// aHeader Auxiliar
Local cTitulo 		:= "" 						// Titulo da publicacao 
Local nX			:= 0						// Variavel auxiliar para controle de loop
Local cPerg			:= "GAC180"					// Pergunte do filtro
Local lRet          := .F.                                                                                   

Private oObjGetD								// Objeto GetDados das movimentacoes

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao permite continuar caso nao tenha sido escolhido um cliente          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( cCliente + cLoja )
	MsgAlert(STR0026) //"Não é possível visualizar o histórico sem antes selecionar um usuário."
	Return Nil
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa o range de informacoes que serao mostradas na tela                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(Pergunte(cPerg,.T.))
	Return
Endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a variavel com as dimensoes da tela                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSizeAut := {0, 12, (nTamWinCol/2)+3, (nTamWinLin)/2, nTamWinCol, nTamWinLin, 0}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as posicoes dos objetos na tela                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD( aObjects1, {100,100,.T.,.T.} )

aInfo1    := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }
aPosObj1  := MsObjSize( aInfo1, aObjects1, .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as posicoes dos objetos na tela                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aButtons, {"FILTRO", ;
				{|| ( If(Pergunte(cPerg,.T.),(aColsAux:=Gaca180_06(aHeaderAux,MV_PAR01,MV_PAR02,cCliente,cLoja),oObjGetD:aCols:=aClone(aColsAux),oObjGetD:ForceRefresh()),Nil) ) },;
				 STR0027, STR0040 } ) //"Filtra as datas" //Filtros

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos para aparecerem no aCols                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCamposGetD := { "JMM_DTSAI", "JMM_DTENT", "JMM_EXEMPL", "JMM_TOMBO", "JMM_TITULO", "JMM_LOCACE", "JMM_DESLOC", "JMM_OBS" }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega a movimentacao no aCols e aHeader                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o aHeader                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder( 2 ))	// X3_CAMPO
For nX := 1 to Len( aCamposGetD )
	If SX3->(dbSeek( PadR(aCAmposGetD[nX],10) ))
		aAdd( aHeaderAux,{	x3titulo(),;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							SX3->X3_VALID,;
							SX3->X3_USADO,; 
							SX3->X3_TIPO,;
							SX3->X3_F3,;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX,;
							SX3->X3_RELACAO,;
							.F. /*Nao permite alteracao*/	})
	Endif
Next nX
SX3->(dbSetOrder( 1 ))	// X3_ARQUIVO+X3_ORDEM

aColsAux := Gaca180_06( aHeaderAux,MV_PAR01,MV_PAR02,cCliente,cLoja )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da interface com o usuario                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgHistorico TITLE STR0004 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] of oDlgMovim PIXEL //"Movimentação"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GetDados do 1o Folder (Emprestimo)                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MsNewGetDados():New(nTop,nLeft,nBottom,nRight,nStyle,uLinhaOk,uTudoOk,cIniCpos,aAlter,nFreeze,nMax,cFieldOk,uSuperDel,uDelOk,oWnd,aParHeader,aParCols,uChange)
oObjGetD := MsNewGetDados():New(aPosObj1[1,1], aPosObj1[1,2], aPosObj1[1,3], aPosObj1[1,4], 0 /*GD_INSERT+GD_UPDATE+GD_DELETE*/,/*linok*/,/*tudok*/,/*cInitCpo*/,/*aCamposAltera*/,/*freeze*/,100,/*fieldok*/,/*superdel*/,/*delok*/,oDlgHistorico,aHeaderAux,aColsAux)

ACTIVATE MSDIALOG oDlgHistorico CENTERED ON INIT (EnchoiceBar(oDlgHistorico,{||(oDlgHistorico:End())},{||(oDlgHistorico:End())},,aButtons))
		
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Gaca180_05ºAutor  ³Andre Veiga         º Data ³  22/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Visualiza o cadastro da publicacao                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GACA180                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_05()
Local aColsAux			:= {}
Local aHeaderAux		:= {}
Local nLinha 			:= 0
Local nPosExempl		:= 0
Local nFolder			:= oFolders:nOption
Local lIncluiOld		:= Inclui
Local cCodExemplar		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as variaveis que serao utilizadas nas buscas das publicacoes     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeaderAux	:= aClone(oEmprestimo:aHeader)
aColsAux 	:= aClone(oEmprestimo:aCols)
nLinha 		:= oEmprestimo:nAt

If nFolder == 1
	nPosExempl	:= aScan( aHeaderAux, { |x| Alltrim(x[2]) == "JMM_EXEMPL" } )
	If nPosExempl > 0
		cCodExemplar := aColsAux[nLinha][nPosExempl]
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao continua se o codigo do exemplar nao for informado                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( cCodExemplar )
	MsgStop( STR0028 ) //"Selecione um exemplar e então clique na rotina de visualização."
	Return Nil
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o cadastro da publicacao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "JM1" )	// Cadastro de exemplares
dbSetOrder( 1 ) // JM1_FILIAL+JM1_EXEMPL
If dbSeek( xFilial("JM1")+cCodExemplar )

	dbSelectArea( "JM0" ) 	// Informacao geral da publicacao
	dbSetOrder( 1 ) // JM0_FILIAL + JM0_PUBLIC
	If dbSeek( xFilial("JM0")+JM1->JM1_PUBLIC )
		Inclui := .F.	// Define o valor da lInclui como .F. para a correta visualizacao da publicacao
		Gaca010_01( "JM0", JM0->(Recno()), 2 )
		Inclui := lIncluiOld	// Volta o valor original da lInclui
	Endif

Else

	MsgInfo(STR0029 + cCodExemplar + "'") //"Não encontrou a publicação de código de exemplar '"
	
Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Gaca180_06ºAutor  ³Andre Veiga         º Data ³  22/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega a aCols com a movimentacao do cliente               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³aExp1 := Gaca180_06( aExp2, dExp3, dExp4, cExp5, cExp6 )    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³aExp1 - aCols com a movimentacao do cliente                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³aExp2 - aHeader                                             º±±
±±º          ³dExp3 - Data de                                             º±±
±±º          ³dExp4 - Data Ate                                            º±±
±±º          ³cExp5 - Codigo do cliente (SA1)                             º±±
±±º          ³cExp6 - Codigo da loja                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GACA180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_06( aHeaderAux,MV_PAR01,MV_PAR02,cCliente,cLoja )
Local aColsAux			:= {}
Local nX				:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta a aCols                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "JMM" )
dbSetOrder( 4 )		// JMM_FILIAL+JMM_CLIENTE+JMM_LOJA+JMM_DTSAI+JMM_EXEMPL
dbSeek( xFilial("JMM")+cCliente+cLoja+Dtos(MV_PAR01), .T. )
While !Eof() .And. JMM->JMM_FILIAL+JMM->JMM_CLIENT+JMM->JMM_LOJA == xFilial("JMM")+cCliente+cLoja .And.;
					Dtos(JMM->JMM_DTSAI) <= Dtos(MV_PAR02)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta a aCols                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aColsAux, Array( Len(aHeaderAux)+1 ) )
	aColsAux[Len(aColsAux)][1] := JMM->JMM_DTSAI
	aColsAux[Len(aColsAux)][2] := JMM->JMM_DTENT
	aColsAux[Len(aColsAux)][3] := JMM->JMM_EXEMPL
	aColsAux[Len(aColsAux)][4] := Posicione("JM1",1,xFilial("JM1")+JMM->JMM_EXEMPL,"JM1_TOMBO")
	aColsAux[Len(aColsAux)][5] := Gaca180_11( JMM->JMM_EXEMPL, "JM0_TITULO" )
	if len(aHeaderAux) > 7
		aColsAux[Len(aColsAux)][6] := Posicione("JM1",1,xFilial("JM1")+JMM->JMM_EXEMPL,"JM1_LOCACE")
		aColsAux[Len(aColsAux)][7] := Posicione("JA3",1,xFilial("JA3")+aColsAux[Len(aColsAux)][6],"JA3_DESLOC")       
		aColsAux[Len(aColsAux)][8] := JMM->JMM_OBS
	endif
	aColsAux[Len(aColsAux)][Len(aHeaderAux)+1] := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona o cadastro de movimentos antes de voltar ao inicio do loop    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JMM")
	dbSkip()
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao houve movimento para o cliente cria uma linha em branco a aCols  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aColsAux) = 0
	aColsAux := Array( 1, Len(aHeaderAux)+1 )
	For nX := 1 to Len( aHeaderAux )
		aColsAux[1][nX] := " "
	Next nX
	aColsAux[1][Len(aColsAux[1])] := .F.
Endif

Return aColsAux


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Gaca180_07ºAutor  ³Andre Veiga         º Data ³  22/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a validacao na delecao da linha no aCols                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GACA180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_07()
Local lRet 			:= .T.
Local nFolder 		:= oFolders:nOption
Local aColsAux 		:= {}
Local aHeaderAux	:= {}
Local nLinha 		:= 0
Local nPosExempl 	:= 0
Local nPosValor		:= 0
Local cCodExemplar	:= ""
Local nVlrLinha 	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A variavel lPassou foi criada devido a um bug na funcao de               ³
//³delecao que estah sendo chamada 2 vezes.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lPassou		:= .F.
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o objeto ja foi criado para entao fazer a validacao         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lPassou
	If ValType(oEmprestimo) == "O"
		aHeaderAux	:= oEmprestimo:aHeader
		aColsAux 	:= oEmprestimo:aCols
		nLinha 		:= oEmprestimo:nAt
		nPosExempl 	:= aScan(aHeaderAux,{ |x| x[2]==PadR("JMM_EXEMPL",10) })
		nPosValor	:= aScan(aHeaderAux,{ |x| x[2]==PadR("JMM_VALOR",10) })

		cCodExemplar:= aColsAux[nLinha][nPosExempl]
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Valida a volta da linha                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aColsAux[nLinha][Len(aColsAux[nLinha])]
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a publicacao informada nao esta presente nas outras getdados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aScan( oEmprestimo:aCols, { |x| (x[nPosExempl]==cCodExemplar).And.(!x[Len(aHeaderAux)+1]) }) > 0
				MsgStop( STR0030 + oFolders:aDialogs[nX]:cTitle ) //"Esta publicação já foi informada na pasta "
				lRet := .F.
			Endif
		Endif
		
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ajusta os valores quando a linha for deletada e recuperada              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nVlrLinha := aColsAux[nLinha][nPosValor]
	If !aColsAux[nLinha][Len(aColsAux[nLinha])]	// Se estiver sendo deletada
		Gac180_SubT( 2, Gac180_SubT(2)-nVlrLinha )
	Else
		Gac180_SubT( 2, Gac180_SubT(2)+nVlrLinha )
	Endif	
	
	
Endif

//Atualiza valores das gets
gaca180_25()

lPassou := !lPassou
	
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Gaca180_09ºAutor  ³Andre Veiga         º Data ³  30/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a gravacao da movimentacao                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GACA180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ DATA   ³ BOPS ³Analista³ALTERACAO                            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³22.11.05³87150 ³Eduardo ³Alterado o processamento de arquivo de trabalh³±±
±±³        ³      ³        ³o para loop na getdados oDevolucao e oRenovaca³±±
±±³        ³      ³        ³o.                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_09( lEmprestimo )
Local lRet			:= .T.									// Retorno da funcao
Local nX			:= 0									// Controle do loop
Local nY			:= 0									// Controle do loop
Local aColsAux		:= {}									// aCols Auxiliar
Local aHeaderAux	:= {}									// aHeader Auxiliar
Local nPosExempl	:= 0									// Posicao do exemplar na GetDados
Local cCampo		:= ""									// Nome do campo a ser gravado na base
Local cPublicacao	:= ""									// Codigo da publicacao
Local lReserva		:= .F.				 					// Indica se eh para fazer manutencao em reservas
Local nValorEmp		:= 0				 					// Valor do emprestimo
Local nValorDesc 	:= 0									// Valor do desconto
Local aRetSE1		:= {}									// Dados do titulo
Local nDiasBloque 	:= 0									// Numero de dias para o bloqueio do cliente
Local nDiasAtraso	:= 0									// Dias de atraso para bloquear o cliente
Local cTipoUsr		:= ""									// Tipo do usuario
Local cTipoPublic	:= ""									// Tipo da publicacao
Local nDiasVldRes	:= 0									// Numero de dias de validade da reserva
Local cReserva 		:= ""									// Codigo da reserva
Local cExemplar 	:= ""									// Codigo do exemplar
Local aEmailReserva := {}									// Array com os codigos das publicacoes que voltaram das reservas
Local nCont			:= 0									// Contador para laco
Local nPosMulta		:= aScan( oDevolucao:aHeader, { |x| Alltrim(x[2]) == "JMM_MULTA" } ) //Verifica a posicao da coluna multa. Serve para devolucao ou renovacao
Local nPosCodMov	:= aScan( oDevolucao:aHeader, { |x| Alltrim(x[2]) == "JMM_CODMOV" } ) //Verifica a posicao da coluna CODMOV. Serve para devolucao ou renovacao
Local nPosExemDR    := aScan( oDevolucao:aHeader, { |x| Alltrim(x[2]) == "JMM_EXEMPL" } ) //Verifica a posicao da coluna do exemplar. . Serve para devolucao ou renovacao
Local l180EM		:= .F.                               
Local l180RE		:= .F.
Local l180DE		:= .F.
Local nTotMul		:= 0
Local aRateioDesc	:= {}		//Array com dados financeiros da publicacao a ser devolvida, para que caso haja desconto na devolucao ele seja rateado entre os titulos envolvidos
Local aExempl       := {}	




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Legenda do Vetor aRateioDesc                          ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³[1] - Codigo da Moviementacao                         ³
//³[2] - Codigo da Publicacao                            ³
//³[3] - Valor Total do Titulo Referente a Movimentacao  ³
//³[4] - Valor Rateado do Desconto Concedido na Devolucao³
//³[5] - Valor Rateado da Multa Concedida na Devolucao   ³
//³[6] - Valor Percentual do Titulo sobre o Monte Geral  ³
//³[7] - Cod do Titulo Referente a Movimentacao			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa as variaveis                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsAux 	:= aClone(oEmprestimo:aCols)
aHeaderAux 	:= aClone(oEmprestimo:aHeader)
nPosExempl 	:= aScan( aHeaderAux, { |x| Alltrim(x[2])=="JMM_EXEMPL" } )

For nX := 1 to Len( aColsAux )  // SE É EMPRESTIMO
	If !aColsAux[nX][Len(aHeaderAux)+1] .And. !Empty(aColsAux[nX][nPosExempl])
		l180EM	:= .T.
	Endif
Next

For nCont := 1 To Len(oDevolucao:aCols) // SE É DEVOLUÇÃO
	If oDevolucao:aCols[nCont][1] == "LBTIK"
		l180DE	:= .T.
	Endif
Next

For nCont := 1 To Len(oRenovacao:aCols) // SE É RENEGOCIAÇÃO
	If oRenovacao:aCols[nCont][1] == "LBTIK"
		l180RE	:= .T.
	Endif
Next


For nX := 1 to Len( aColsAux )
	If !aColsAux[nX][Len(aHeaderAux)+1] .And. !Empty(aColsAux[nX][nPosExempl])
		Aadd( aExempl, {aColsAux[nX][nPosExempl]} )
	Endif
Next nX 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o titulo a receber                                                ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ Retorno da Gaca180_02                                                   ³
//³ [1] - Prefixo                                                           ³
//³ [2] - Numero                                                            ³
//³ [3] - Parcela                                                           ³
//³ [4] - Tipo                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nValorEmp  := nSubtEmp + nSubtRen + nMultaEmp + nMultaRen
nValorDesc := nDescEmp + nDescRen

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada para que o cliente possa efetuar algum processo de validação antes da gravação ³
// do empréstimo - retornando verdadeiro prossegue a gravação.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If ExistBlock( "G180VLEM" )
	lRet := ExecBlock( "G180VLEM", .F. , .F.,{M->JMM_CLIENT,M->JMM_LOJA,nValorDesc ,aExempl,l180EM,l180DE,l180RE})
EndIf



If lRet
	If nValorEmp > 0
		aRetSE1 := Gaca180_20( nValorEmp, 0, nValorDesc, M->JMM_CLIENT, M->JMM_LOJA )
	Endif
Endif              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava as devolucoes                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCont := 1 To Len(oDevolucao:aCols)         
	If oDevolucao:aCols[nCont][1] == "LBTIK"
	
		// Flag para identificar se deve executar o ponto de entrada GAC180DE
		l180DE	:= .T.
		
	    JMM->(dbSetOrder(1))	// JMM_FILIAL+JMM_CODMOV+JMM_EXEMPL
		If JMM->(dbSeek(xFilial("JMM")+ oDevolucao:aCols[nCont][nPosCodMov] + oDevolucao:aCols[nCont][2]))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajusta as variaveis das regras conforme a publicacao                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTipoUsr	:= Posicione("JMO",1,xFilial("JMO")+M->JMM_CLIENT+M->JMM_LOJA,"JMO_TPUSR")
			cTipoPublic	:= Gaca180_11( JMM->JMM_EXEMPL, "JM0_TPPUBL" )
			nDiasBloque := Gaca140_02( cTipoUsr, cTipoPublic, "JML_BLQPRZ" )
			nDiasAtraso	:= Gaca140_02( cTipoUsr, cTipoPublic, "JML_BLQATR" )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se teve atraso e os dias de atraso for diferente de zero, bloqueia o    ³
			//³ cliente                                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nDiasAtraso > 0
				If dDataBase >= JMM->JMM_DTPRDV + nDiasAtraso
					JMO->(dbSetOrder(1))	// JMO_FILIAL+JMO_CLIENT+JMO_LOJA
					If JMO->(dbSeek(xFilial("JMO")+M->JMM_CLIENT+M->JMM_LOJA))
						JMO->(RecLock("JMO",.F.))
						JMO->JMO_STATUS	:= "2"
						JMO->JMO_DTBLOQ	:= dDataBase + nDiasBloque
						JMO->(MsUnlock())
					Endif
				Endif
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava as informacoes da entrada                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JMM->(RecLock("JMM",.F.))
			JMM->JMM_DTENT	:= dDataBase
			JMM->JMM_MULTA	:= oDevolucao:aCols[nCont][nPosMulta]
			JMM->(MsUnlock())
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se houver multas, adiciona a multa no titulo (SE1)                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            If oDevolucao:aCols[nCont][nPosMulta] > 0
                nTotMul += oDevolucao:aCols[nCont][nPosMulta] 
            Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Controle de Rateio Financeiro³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if alltrim(oDevolucao:aCols[nCont][1]) == "LBTIK"
				AADD(aRateioDesc,{oDevolucao:aCols[nCont][nPosCodMov] , oDevolucao:aCols[nCont][2] ,'' , '' ,'', '', '' })       
		    endif
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existem reservas esperando a entrada desta publicacao       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cPublicacao := Posicione("JM1",1,xFilial("JM1")+JMM->JMM_EXEMPL,"JM1_PUBLIC")
			lReserva	:= .F.
			
			JMN->(dbSetOrder( 6 ))		// JMN_FILIAL, JMN_PUBLIC, JMN_EXEMPL, JMN_CLIENT, JMN_LOJA, R_E_C_N_O_, D_E_L_E_T_
			If JMN->(dbSeek(xFilial("JML")+cPublicacao+JMM->JMM_EXEMPL))
				lReserva := .T.
			ElseIf JMN->(dbSeek(xFilial("JML")+cPublicacao))
				lReserva := .T.
			Endif
			If lReserva
				cTipoUsr	:= Posicione("JMO",1,xFilial("JMO")+JMN->JMN_CLIENT+JMN->JMN_LOJA,"JMO_TPUSR")
				nDiasVldRes	:= Gaca140_02( cTipoUsr, cTipoPublic, "JML_RESERV" )
				JMN->(RecLock("JMN",.F.))
				JMN->JMN_DTLIM	:= dDataBase + nDiasVldRes
				JMN->JMN_EXEMPL	:= JMM->JMM_EXEMPL
				JMN->(MsUnlock())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Alimenta o array com as informacoes dos clentes e exemplares que foram  ³
				//³ reservados para ser enviado um email.                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAdd( aEmailReserva, { JMN->JMN_CLIENT, JMN->JMN_LOJA, JMM->JMM_EXEMPL, JMN->JMN_DTLIM } )
				
			Endif
	    Endif    
	Endif
Next nCont                              

/* Ponto de entrada disponivel apos a gravacao de todas as devolucoes da circulacao, para permitir tratamentos 
   especificos como emissao de protocolos ou integracao com outros sistemas. So e executado quando, durante a 
   movimentacao, alguma devolucao for efetuada. */

If l180DE .and. ExistBlock("GAC180DE")
	ExecBlock("GAC180DE", .F., .F., JMM->JMM_CODMOV )
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Checa se precisa enviar e-mail para o usuario                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( aEmailReserva )
	Gaca100_11( aEmailReserva )
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava as renovacoes                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCont := 1 To Len(oRenovacao:aCols)
	If oRenovacao:aCols[nCont][1] == "LBTIK"
		
		// Flag para identificar se deve executar o ponto de entrada GAC180RE
		l180RE	:= .T.
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta as variaveis das regras conforme a publicacao                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTipoUsr	:= Posicione("JMO",1,xFilial("JMO")+M->JMM_CLIENT+M->JMM_LOJA,"JMO_TPUSR")
		cTipoPublic	:= Gaca180_11( JMM->JMM_EXEMPL, "JM0_TPPUBL" )
		nDiasBloque := Gaca140_02( cTipoUsr, cTipoPublic, "JML_BLQPRZ" )
		nDiasAtraso	:= Gaca140_02( cTipoUsr, cTipoPublic, "JML_BLQATR" )
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se teve atraso e os dias de atraso for diferente de zero, bloqueia o    ³
		//³ cliente                                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nDiasAtraso > 0
			If dDataBase >= JMM->JMM_DTPRDV + nDiasAtraso
				JMO->(dbSetOrder(1))	// JMO_FILIAL+JMO_CLIENT+JMO_LOJA
				If JMO->(dbSeek(xFilial("JMO")+M->JMO_CLIENT+M->JMO_LOJA))
					JMO->(RecLock("JMO",.F.))
					JMO->JMO_STATUS	:= "2"
					JMO->JMO_DTBLOQ	:= dDataBase + nDiasBloque
					JMO->(MsUnlock())
				Endif
			Endif
		Endif
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a entrada dos exemplares                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    JMM->(dbSetOrder(1))	// JMM_FILIAL+JMM_CODMOV+JMM_EXEMPL
		If JMM->(dbSeek(xFilial("JMM")+oRenovacao:aCols[nCont][nPosCodMov] + oRenovacao:aCols[nCont][2]))
			JMM->(RecLock("JMM",.F.))
			JMM->JMM_DTENT	:= dDataBase
			JMM->JMM_MULTA	:= oRenovacao:aCols[nCont][nPosMulta]
			JMM->(MsUnlock())
	    Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se houver multas, adiciona a multa no titulo (SE1)                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oRenovacao:aCols[nCont][nPosMulta] > 0
			nTotMul += oRenovacao:aCols[nCont][nPosMulta]
		Endif
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a saida dos exemplares                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JMM->(dbSetOrder(1))	// JMM_FILIAL+JMM_CODMOV+JMM_EXEMPL
		JMM->(RecLock("JMM",.T.))
		JMM->JMM_FILIAL := xFilial("JMM")
		JMM->JMM_CODMOV	:= M->JMM_CODMOV
		JMM->JMM_CLIENT	:= M->JMM_CLIENT
		JMM->JMM_LOJA	:= M->JMM_LOJA
		For nY := 1 to Len(oRenovacao:aHeader)
			cCampo := "JMM" + Substr(oRenovacao:aHeader[nY][2],4)
			If JMM->(FieldPos(cCampo)) > 0 .And. !( cCampo $ "JMM_CODMOV,JMM_CLIENT,JMM_LOJA" )
				JMM->( FieldPut(FieldPos(cCampo),oRenovacao:aCols[nCont][nY]))
			Endif
		Next nY
		If ValType(aRetSE1) == "A" .And. Len(aRetSE1) == 4
			JMM->JMM_PREFIX	:= aRetSE1[1] 
			JMM->JMM_NUMTIT	:= aRetSE1[2]
			JMM->JMM_PARCEL	:= aRetSE1[3]
			JMM->JMM_TIPO	:= aRetSE1[4]
		Endif		
		JMM->(MsUnlock())
		lEmprestimo := .T.
	
	Endif
Next nCont

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Incrementa a Multa/Desconto no titulo de Empréstimo.                 ³
//³Caso o Valor de Emprestimo tenha sido 0 logo nao foi gerado titulo   ³
//³Entao cria um novo titulo de Multa									³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nMultaDev > 0 .OR. (nDescOri != nDescDev .and. nDescDev > 0)
	Gaca180_20(0, nMultaDev, nDescDev, M->JMM_CLIENT, M->JMM_LOJA, JMM->JMM_PREFIX, JMM->JMM_NUMTIT, JMM->JMM_PARCEL, JMM->JMM_TIPO, aRateioDesc )	
EndIf

/* Ponto de entrada disponivel apos a gravacao de todas as renovacoes da circulacao, para permitir tratamentos 
   especificos como emissao de protocolos ou integracao com outros sistemas. So e executado quando, durante a 
   movimentacao, alguma renovacao for efetuada. */

If l180RE .and. ExistBlock("GAC180RE")
	ExecBlock("GAC180RE", .F., .F., JMM->JMM_CODMOV )
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada para que o cliente possa efetuar algum processo de validação antes da gravação ³
// do empréstimo - retornando verdadeiro prossegue a gravação.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "G180VLEM" )
	lRet := ExecBlock( "G180VLEM", .F. , .F.,{M->JMM_CLIENT,M->JMM_LOJA})
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava os emprestimos                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aExempl := {}
If lRet == .T.
  For nX := 1 to Len( aColsAux )
	If !aColsAux[nX][Len(aHeaderAux)+1] .And. !Empty(aColsAux[nX][nPosExempl])
		
		// Flag para identificar se deve chamar o ponto de entrada GAC180EM
		l180EM	:= .T.
		
		Aadd( aExempl, {aColsAux[nX][nPosExempl]} )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava a movimentacao de saida                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JMM")
		dbSetOrder(1)
		RecLock("JMM",.T.)
		JMM->JMM_FILIAL := xFilial("JMM")
		JMM->JMM_CODMOV	:= M->JMM_CODMOV	
		JMM->JMM_CLIENT	:= M->JMM_CLIENT
		JMM->JMM_LOJA	:= M->JMM_LOJA
		For nY := 1 To Len(aHeaderAux)
			If Substr(aHeaderAux[nY][2],1,4) == "JMM_"
				FieldPut(FieldPos(aHeaderAux[nY][2]), aColsAux[nX][nY] )
			Endif
			If Alltrim(aHeaderAux[nY][2]) == "JMM_EXEMPL"
				cExemplar := aColsAux[nX][nY]
			Endif
			If Alltrim(aHeaderAux[nY][2]) == "JMM_RESERV"
				cReserva := aColsAux[nX][nY]
			Endif
		Next nY	
		If ValType(aRetSE1) == "A" .And. Len(aRetSE1) == 4
			JMM->JMM_PREFIX	:= aRetSE1[1] 
			JMM->JMM_NUMTIT	:= aRetSE1[2]
			JMM->JMM_PARCEL	:= aRetSE1[3]
			JMM->JMM_TIPO	:= aRetSE1[4]
		Endif
		JMM->(MsUnlock())
		lEmprestimo := .T.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dah baixa na reserva quando existir                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cReserva)
			JMN->( dbSetOrder(1) )	// JMN_FILIAL+JMN_RESERV+JMN_EXEMPL+JMN_CLIENT+JMN_LOJA
			If JMN->( dbSeek(xFilial("JMN")+cReserva+cExemplar+JMM->JMM_CLIENT+JMM->JMM_LOJA) )
			    JMN->(RecLock("JMN",.F.))
				JMN->(dbDelete())
				JMN->(MsUnlock())
			Endif
		Else      
			JMN->(DBSetOrder(7)) //JMN_FILIAL, JMN_PUBLIC, JMN_CLIENT, JMN_LOJA, R_E_C_N_O_, D_E_L_E_T_
			//localiza por publicacao
			If JMN->(dbSeek(xFilial("JMN")+JMM->JMM_PUBLIC + JMM->JMM_CLIENT+JMM->JMM_LOJA ))
			    JMN->(RecLock("JMN",.F.))
				JMN->(dbDelete())
				JMN->(MsUnlock())
			Endif
		Endif
	Endif			
Next nX

Endif

/* Ponto de entrada disponivel apos a gravacao de todos os emprestimos da circulacao, para permitir tratamentos 
   especificos como emissao de protocolos ou integracao com outros sistemas. So e executado quando, durante a 
   movimentacao, algum emprestimo for efetuado. */
   
If l180EM .and. ExistBlock("GAC180EM")
	ExecBlock("GAC180EM", .F., .F., JMM->JMM_CODMOV )
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Gaca180_10 ³ Autor ³ Andre Veiga          ³ Data ³ 30/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manipula a array aTotais                             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gaca180_10(nExp1, nExp2, uExp3)		                  	  ³±±
±±³          ³ nExp1 - Linha a ser manipulada					 		  ³±±
±±³          ³ nExp2 - Coluna ser manipulada					 		  ³±±
±±³          ³ uExp3 - Valor a ser recebido								  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp1, tem-se:										  ³±±
±±³          ³ 1 - Sub-total										  	  ³±±
±±³          ³ 2 - Multas/acrescimos                                      ³±±
±±³          ³ 3 - Descontos                                              ³±±
±±³          ³ 4 - Total                                                  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp2, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o titulo do sub-total				  		  ³±±
±±³          ³ Gaca180_10(1, 1, "Valor bruto")							  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o titulo do sub-total:						  ³±±
±±³          ³ Gaca180_10(1, 1)								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ GACA180 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_10( nLinha, nColuna, uParam, lRenov )
local nValorRen := 0
default lRenov := .f.

If uParam = Nil
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna os valores											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Return aTotais[nLinha, nColuna]
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Altera os valores e da o refresh							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    if lRenov
		nValorRen := uParam
	endif 
EndIf

Return iif(lRenov,nValorRen,Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Gac180_SubT³ Autor ³ Andre Veiga          ³ Data ³ 30/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manipula a array aTotais - SUBTOTAL                  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gaca180_SubT( nExp1, uExp2 )   		                  	  ³±±
±±³          ³ nExp1 - Linha a ser manipulada					 		  ³±±
±±³          ³ uExp3 - Valor a ser recebido/manipulado                    ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp2, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o valor do sub-total				  		  ³±±
±±³          ³ Gac180_SubT( 2, 100 )                					  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o valor do sub-total:						  ³±±
±±³          ³ Gac180_SubT( 2 )								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ GACA180 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gac180_SubT( nOpcao, uParam, lRenov )
Local nDescEmpres	:= 0   //Valor total do desconto concedido durante o emprestimo
Local i 			:= 1   //Controle de laco
Local lDev 			:= .F. //Flag para controle -> Se true entao operador esta devolvendo publicacoes
Local nPosCodMov	:= aScan( oDevolucao:aHeader, { |x| Alltrim(x[2]) == "JMM_CODMOV" } ) //Verifica a posicao da coluna CODMOV. Serve para devolucao ou renovacao
Local aArea 		:= {}  //Array de alias em aberto

Default lRenov      := .f.

If nOpcao < 1 .Or. nOpcao > 4
	MsgStop( STR0031 + ProcName() ) //"Erro na passagem de parâmetro para a função "
	Return Nil
Endif

If uParam == Nil
	//Localiza o Desconto Concedido em Emprestimo - somente em caso de devolucao.
	For i:=1 to len(oDevolucao:aCols)
		//Verifica se existem itens a serem devolvidos
		if oDevolucao:aCols[i,1] == 'LBTIK'
		 	lDev := .T.
		endif
	Next i
	aArea := GetArea()
	if lDev
		nDescEmpres := 0
		dbSelectArea('JMM')
		JMM->(dbSetOrder(1))   //JMM_FILIAL + JMM_CODMOV + JMM_PUBLIC
		dbSelectArea('SE1')
		SE1->(dbSetOrder(1))   //E1_FILIAL + E1_PREFIXO + E1_NUM
		For i:=1 to len(oDevolucao:aCols)
			if oDevolucao:aCols[i,1]=='LBTIK'
				if JMM->(dbSeek(xFilial('JMM')+oDevolucao:aCols[i][nPosCodMov]+oDevolucao:aCols[i][2])) 
					if SE1->(dbSeek(xFilial('SE1')+JMM->JMM_PREFIX+JMM->JMM_NUMTIT))
						nDescEmpres += SE1->E1_DECRESC
				    endif
				endif
			endif
		Next i         
		RestArea(aArea)
	endif	
	   
	//Atualiza "Refresh" as Gets de Emprestimo, Devolucoes e Renovacoes
	gaca180_25()    
	Return aTotais[1, nOpcao]
Else
	If !lRenov
    	Gaca180_10( 1, nOpcao, uParam )
    Else                               
    	return Gaca180_10( 1, nOpcao, uParam, lRenov )
    Endif
    
    If nOpcao == 2 .and. !lRenov    	
    	Gac180_Total( 2, Gac180_SubT(2)+Gac180_Multa(2)-Gac180_Desc(2) )    	
    Endif
Endif

Return Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Gac180_Total³Autor ³ Andre Veiga          ³ Data ³ 30/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manipula a array aTotais - TOTAL                     	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gaca180_Total( nExp1, uExp2 )   		                  	  ³±±
±±³          ³ nExp1 - Linha a ser manipulada					 		  ³±±
±±³          ³ uExp3 - Valor a ser recebido/manipulado                    ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp2, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o valor do Total 					  		  ³±±
±±³          ³ Gac180_Total( 2, 100 )                					  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o valor do Total							  ³±±
±±³          ³ Gac180_Total( 2 )								  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ GACA180 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gac180_Total( nOpcao, uParam )
Local nValorEmp		:= Gac180_SubT(2) 						// Valor do emprestimo

If nOpcao < 1 .Or. nOpcao > 4
	MsgStop( STR0031 + ProcName() ) //"Erro na passagem de parâmetro para a função "
	Return Nil
Endif

If uParam == Nil	
	Return aTotais[4, nOpcao]
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Função que efetua validações relacionadas a geração de    ³
	//³título respectivo a Multa por atraso durante a entrega do ³
	//³livro / volume .                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Gac180VeBl(m->jmm_client,m->jmm_loja,nValorEmp,@uParam)
    Gaca180_10( 4, nOpcao, uParam )
Endif
         
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Gac180_Multa³Autor ³ Andre Veiga          ³ Data ³ 30/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manipula a array aTotais - MULTA                     	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gac180_Multa( nExp1, uExp2 )   		                  	  ³±±
±±³          ³ nExp1 - Linha a ser manipulada					 		  ³±±
±±³          ³ uExp3 - Valor a ser recebido/manipulado                    ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp2, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o valor da Multa 					  		  ³±±
±±³          ³ Gac180_Multa( 2, 100 )                					  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o valor da Multa							  ³±±
±±³          ³ Gac180_Multa( 2 )								  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ GACA180 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gac180_Multa( nOpcao, uParam )

If nOpcao < 1 .Or. nOpcao > 4
	MsgStop( STR0031 + ProcName() ) //"Erro na passagem de parâmetro para a função "
	Return Nil
Endif

If uParam == Nil	
	Return aTotais[2, nOpcao]
Else
    Gaca180_10( 2, nOpcao, uParam )
    
    If nOpcao == 2
    	Gac180_Total( 2, Gac180_SubT(2)+Gac180_Multa(2)-Gac180_Desc(2) )
    Endif
Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Gac180_Desc ³Autor ³ Andre Veiga          ³ Data ³ 30/01/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manipula a array aTotais - DESCONTO                     	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gac180_Desc( nExp1, uExp2 )   		                  	  ³±±
±±³          ³ nExp1 - Linha a ser manipulada					 		  ³±±
±±³          ³ uExp3 - Valor a ser recebido/manipulado                    ³±±
±±³          ³ 															  ³±±
±±³          ³ Para nExp2, tem-se:										  ³±±
±±³          ³ 1 - Titulo												  ³±±
±±³          ³ 2 - Valor												  ³±±
±±³          ³ 3 - Objeto												  ³±±
±±³          ³ 4 - Picture												  ³±±
±±³          ³ 															  ³±±
±±³          ³ Exemplos:												  ³±±
±±³          ³ Para alterar o valor do Desconto					  		  ³±±
±±³          ³ Gac180_Desc( 2, 100 )                					  ³±±
±±³          ³ 															  ³±±
±±³          ³ Para receber o valor do Desconto							  ³±±
±±³          ³ Gac180_Desc( 2 )								  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ GACA180 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gac180_Desc( nOpcao, uParam )

If nOpcao < 1 .Or. nOpcao > 4
	MsgStop( STR0031 + ProcName() ) //"Erro na passagem de parâmetro para a função "
	Return Nil
Endif

If uParam == Nil	
	Return aTotais[3, nOpcao]
Else
    Gaca180_10( 3, nOpcao, uParam )
    
    If nOpcao == 2
    	Gac180_Total( 2, Gac180_SubT(2)+Gac180_Multa(2)-Gac180_Desc(2) )
    Endif
Endif
         
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_11ºAutor  ³Andre Veiga         º Data ³  20/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Informa o codigo do exemplar e retorna um campo do JM0      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_11( cCodExemplar, cCampo )
Local aArea		:= GetArea()
Local uRetorno	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o arquivo de exemplares                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JM1")
dbSetOrder( 1 )	// JM1_FILIAL+JM1_EXEMPL
If dbSeek(xFilial("JM1")+cCodExemplar)
	dbSelectArea("JM0")
	dbSetOrder(1)	// JM0_FILIAL+JM0_PUBLIC
	If dbSeek(xFilial("JM0")+JM1->JM1_PUBLIC)
		uRetorno := &( If(At("->",cCampo)>0,cCampo,"JM0->"+cCampo ) )
	Else 
	   uRetorno := ""
	Endif
Else
       uRetorno := ""
Endif

RestArea( aArea )
Return uRetorno
                   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_12ºAutor  ³Andre Veiga         º Data ³  05/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Informa se o exemplar estah no acervo                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³lExp1 := Gaca180_12( cExp2, lExp3 )                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³lExp1 - Logico. Identifica se o exemplar estah ou nao no    º±±
±±º          ³        acervo                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cExp2 - Codigo do exemplar                                  º±±
±±º          ³lExp3 - Mostra msg de aviso                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_12( cCodExemplar, lMensagem )
Default lMensagem		:= .T.						// Indica se mostra ou não mensagem de aviso.
Default cCodExemplar	:= ""						// Codigo do exemplar

JMM->(dbSetOrder( 2 )) 	// JMM_FILIAL+JMM_EXEMPL+DTOS(JMM_DTENT)
If JMM->(dbSeek( xFilial("JMM")+cCodExemplar+Space(8) ))
	If lMensagem
		MsgStop( STR0032 ) //"Este exemplar está emprestado."
	Endif
	Return .F.
Endif

Return .T. 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_13ºAutor  ³Andre Veiga         º Data ³  05/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Informa se existe reserva para o exemplar                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³lExp1 := Gaca180_13( cExp2, lExp3 )                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³lExp1 - Logico. Identifica se existe ou nao uma reserva paraº±±
±±º          ³        o exemplar                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cExp2 - Codigo do exemplar                                  º±±
±±º          ³lExp3 - Mostra msg de aviso                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_13( cCodExemplar, lMensagem )
Default lMensagem		:= .T.						// Indica se mostra ou não mensagem de aviso.
Default cCodExemplar	:= ""						// Codigo do exemplar

    If Select("QRYJMM") > 0 
        QRYJMM->(Dbclosearea())
    EndIf 
	cQuery := "SELECT Count(*) as totReserv FROM " + RetSqlName("JMN") 
	cQuery += " WHERE JMN_FILIAL = '" + xfilial("JMM") + "' "
	cQuery += " and JMN_EXEMPL ='" + cCodExemplar + "' "
	cQuery += " and JMN_DTLIM >='" + DtoS(dDataBase) + "' "
	cQuery += " and D_E_L_E_T_ <> '*' "
   
   	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRYJMM",.F.,.T.)                                                                                           
    
    lReserva := Iif(QRYJMM->totReserv > 0, .T., .F.)
    
    QRYJMM->(Dbclosearea())
	 	   
	If lMensagem .and. lreserva
		MsgStop( STR0033 ) //"Já existe uma reserva deste exemplar."
 	   Return .F.
	Endif

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_14ºAutor  ³Andre Veiga         º Data ³  06/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializador padrao do campo titulo ou Tombo               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³cExp1 := Gaca180_14( cExp2, cExp3 )                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³cExp1 - Titulo da publicacao                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cExp2 - Codigo do exemplar                                  º±±
±±º          ³cExp3 - Codigo da publicacao                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³X3_INIBRW para o campo TITULO da publicacao                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_14( cExempl, cPublic, cCampo )
Local cRet := ""

If Empty(cExempl)
	If "TITULO" $ cCampo
		cRet := Posicione("JM0",1,xFilial("JM0")+cPublic,cCampo)
	ElseIf "TOMBO" $ cCampo
		cRet := " "
	Endif
Else
	If "TITULO" $ cCampo
		cRet := Gaca180_11( cExempl, cCampo )
	ElseIf "TOMBO" $ cCampo
		cRet := Posicione("JM1",1,xFilial("JM0")+cExempl,cCampo)
	Endif
	
Endif

Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_15ºAutor  ³Andre Veiga         º Data ³  06/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializa o aHeader e o aCols                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ DATA   ³ BOPS ³Analista³ALTERACAO                            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³22.11.05³87150 ³Eduardo ³Conforme a configuracao do dicionario de dados³±±
±±³        ³      ³        ³permite que haja alteracao da data de entrega,³±±
±±³        ³      ³        ³valor do emprestimo e multa.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_15( nOpc, nFolder )

Local cX3Valid		:= ""				// Validacao
Local cConector 	:= ""				// Conector para a validacao do campo
Local cTitulo		:= ""				// Titulo da publicacao
Local cTombo		:= ""				// Codigo do tombo
Local cPublic		:= ""				// Codigo da publicacao
Local nX			:= 0				// Controle de Loop
Local aHeaderAux	:= {}				// aHeader Auxiliar
Local aColsAux		:= {}				// aColsAux auxiliar
Local aCamposGD1 	:= {}				// Campos da NewGetDados

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos que serao tratados na GetDados do Emprestimo                     ³
//³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³
//³ Estrutura da array aCamposGD1                                           ³
//³ [1] - Campo                                                             ³
//³ [2] - Validacao                                                         ³
//³ [3] - Titulo (Se ficar em branco pega do X3_TITULO)                     ³
//³ [4] - F3     (Se ficar em branco pega do X3_F3)                         ³
//³ [5] - Indica se e visual (.F.) ou altera (.T.)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aCamposGD1, { "JMM_EXEMPL"	,Iif(nFolder==1,"Gaca180_03()","AllwaysFalse()"), ""	 , "JM1001"	, Iif(nFolder==1,".T.",".F.") } )
aAdd( aCamposGD1, { "JMM_TOMBO"		,"AllwaysFalse()"								, "" 	 ,	""		,".T." } )
aAdd( aCamposGD1, { "JMM_DTSAI"		,"AllwaysFalse()"								, STR0012,	""		,".F." } )
aAdd( aCamposGD1, { "JMM_DTPRDV" 	,""												, STR0013,	""		, Iif(Posicione("SX3",2,"JMM_DTPRDV","X3_VISUAL")=="A",".T.",".F.")})
aAdd( aCamposGD1, { "JMM_TITULO" 	,"AllwaysFalse()"								, ""	 ,	""		,".F."} )
aAdd( aCamposGD1, { "JMM_PUBLIC" 	,"AllwaysFalse()"								, ""	 ,	""		,".F."} )
aAdd( aCamposGD1, { "JMM_VALOR" 	,""												, ""	 ,	""		, Iif(Posicione("SX3",2,"JMM_VALOR","X3_VISUAL")=="A",".T.",".F.")})
aAdd( aCamposGD1, { "JMM_RESERVA" 	,"AllwaysFalse()"								, ""	 ,	""		,".F."} )
aAdd( aCamposGD1, { "JMM_LOCACE" 	,"AllwaysFalse()"	,""				,"" 		,".F." } )
aAdd( aCamposGD1, { "JMM_DESLOC" 	,"AllwaysFalse()"	,""				,"" 		,".F." } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somente as folders Devolucao e Emprestimo precisam do campo Multa e do item para Marcação³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nFolder == 2 .Or. nFolder == 3
	aAdd( aCamposGD1, { "JMM_MULTA"  ,"", "","", Iif(Posicione("SX3",2,"JMM_MULTA" ,"X3_VISUAL")=="A",".T.",".F.")})
	aAdd( aCamposGD1, { "JMM_CODMOV" ,"", "","", ".F." } )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Quando estivermos nas folders de devolucao ou renovacao teremos que adicionar um campo para marcacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aHeaderAux,{" ","MARCA","@BMP",2,0,,,"C",,"V",,"LBTIK",".T."})
EndIf

SX3->(dbSetOrder( 2 ))	// X3_CAMPO

For nX := 1 to Len( aCamposGD1 )

	//No campo marcacao nao precisamos das validações
	If aCamposGD1[nX,1] == "MARCA"
		Loop	
	EndIf
	
	If SX3->(dbSeek( PadR(aCamposGD1[nX][1],10) ))
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Checa as validacoes                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aCamposGD1[nX][2]) .Or. Empty(SX3->X3_VALID)
			cConector:= ""
		Else
			cConector:= ".And."
		Endif

		cX3Valid := aCamposGD1[nX][2] + cConector + SX3->X3_VALID
    		
		aAdd( aHeaderAux,{	If(Empty(aCamposGD1[nX][3]),TRIM(x3titulo()), aCamposGD1[nX][3]),;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							cX3Valid,;
							SX3->X3_USADO,; 
							SX3->X3_TIPO,;
							If(Empty(aCamposGD1[nX][4]),SX3->X3_F3, aCamposGD1[nX][4]),;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX,;
							SX3->X3_RELACAO,;
							aCamposGD1[nX][5]	})
	Endif
Next nX

SX3->(dbSetOrder( 1 ))	// X3_ARQUIVO+X3_ORDEM

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o aCols                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o aCols em branco                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsAux := Array( 1, Len(aHeaderAux)+1 )
	aColsAux[1][Len(aHeaderAux)+1] := .F.
	For nX := 1 to Len( aHeaderAux )
		If aHeaderAux[nX][8] == "C"
			If aHeaderAux[nX][2] == "MARCA"
				aColsAux[1][nX] := "LBNO"
			Else
				aColsAux[1][nX] := Space(TamSx3(aHeaderAux[nX][2])[1])
			EndIf				
		ElseIf aHeaderAux[nX][8] == "D"
			aColsAux[1][nX] := Ctod(Space(8))
		ElseIf aHeaderAux[nX][8] == "N"
			aColsAux[1][nX] := 0
		ElseIf aHeaderAux[nX][8] == "V" 
			aColsAux[1][nX] := CriaVar(aHeaderAux[nX][1])
		Endif
	Next nX
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega o aCols com o conteudo da movimentacao                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JMM")
	dbSetOrder( 1 )		// JMM_FILIAL+JMM_CODMOV
	dbSeek( xFilial("JMM")+M->JMM_CODMOV )
	While !Eof() .And. JMM->JMM_FILIAL+JMM->JMM_CODMOV == xFilial("JMM")+M->JMM_CODMOV
		aAdd( aColsAux, Array( Len(aHeaderAux)+1 ) )
		For nX := 1 to Len( aHeaderAux )
			If Alltrim(aHeaderAux[nX][2]) == "MARCA"
				aColsAux[Len(aColsAux)][nX] := "LBNO"
			ElseIf Alltrim(aHeaderAux[nX][2]) == "JMM_TITULO"
				aColsAux[Len(aColsAux)][nX] := cTitulo
			ElseIf Alltrim(aHeaderAux[nX][2]) == "JMM_TOMBO"
				aColsAux[Len(aColsAux)][nX] := cTombo
			ElseIf Alltrim(aHeaderAux[nX][2]) == "JMM_PUBLIC"
				aColsAux[Len(aColsAux)][nX] := cPublic
			ElseIf aHeaderAux[nX][10] <> "V"
				aColsAux[Len(aColsAux)][nX] := &("JMM->"+aHeaderAux[nX][2])
				If Alltrim(aHeaderAux[nX][2]) == "JMM_EXEMPL"
					cTombo 	:= Posicione("JM1",1,xFilial("JM1")+(&("JMM->"+aHeaderAux[nX][2])),"JM1_TOMBO")
					cTitulo := Gaca180_11( &("JMM->"+aHeaderAux[nX][2]), "JM0_TITULO" )
					cPublic := Posicione("JM1",1,xFilial("JM1")+(&("JMM->"+aHeaderAux[nX][2])),"JM1_PUBLIC")
				Endif
			Else
				aColsAux[Len(aColsAux)][nX] := CriaVar(aHeaderAux[nX][2])
			Endif
		Next nX
		aColsAux[Len(aColsAux)][Len(aHeaderAux)+1] := .F.
		dbSelectArea("JMM")
		dbSkip()
	Enddo
Endif

Return { aClone(aHeaderAux), aClone(aColsAux) }


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_16ºAutor  ³Andre Veiga         º Data ³  06/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alimenta o arquivo de trabalho com os exemplares emprestadosº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ DATA   ³ BOPS ³Analista³ALTERACAO                            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³22.11.05³87150 ³Eduardo ³Realiza a pesquisa de itens emprestados e ar- ³±±
±±³        ³      ³        ³mazena o conteudo na getdados de Devolucao e  ³±±
±±³        ³      ³        ³Renovacao.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_16( dDataDev, nValor, cValida, nOpc )
Local aHeaderAux	:= oDevolucao:aHeader //O mesmo cabecalho da Getdados Devolucao eh utilizada na de Renovacoes
Local nCont			:= 0 //Contador para Laco
Local nLinha		:= 0 //Contador para Linhas da GetDados
Local lRetorno		:= .T. //Retorno padrao caso as operacoes ocorram satisfatoriamente
Local nPosLinha		:= 0 //Linha atual da getdados
Local nPosMulta		:= 0 //Posicao do campo multa
Local nPosValor		:= 0 //Posicao do campo valor
Local nMultaAnt		:= 0 //Armazena o valor da multa antes da edicao, caso seja necessario subtrai-la dos totais
Local nMultaAtu		:= 0 //Armazena o valor da multa apos o calculo
Local nMultaTotal	:= 0 //Valor da multa apos validacoes entre totais
Local nValorAnt		:= 0 //Armazena o valor do emprestimo antes da edicao, caso seja necessario subtrai-la dos totais
Local nValorTotal	:= 0 //Valor do emprestimo apos as validacoes entre totais
Local nPosTombo, nPosTitulo, nPosExempl, nPosMarca

oDevolucao:oBrowse:Refresh()
oRenovacao:oBrowse:Refresh()
/*Seleciona a tabela de Circulacoes*/
JMM->(dbSetOrder(5))		// JMM_FILIAL+JMM_CLIENT+JMM_LOJA+DTOS(JMM_DTENT)
JMM->(dbSeek(xFilial("JMM")+M->JMM_CLIENT+M->JMM_LOJA+Space(8)))

/********************************************************************************************
Seleciona a tabela de Status de Clientes/Gestao de Acervo*/
JMO->(dbSetOrder(1))	// JMO_FILIAL+JMO_CLIENT+JMO_LOJA
JMO->(dbSeek( xFilial("JMO")+M->JMM_CLIENT+M->JMM_LOJA ))

Iif (dDataDev==Nil, M->JMM_DTPRDV, dDataDev)
If cValida == "1" //Campo alterado pela getdados: deve realizar validacao de data
    If (Iif(oFolders:nOPtion==1, dDataBase, JMM->JMM_DTSAI)) > dDataDev //Data de devolucao e menor que a data de saida
     	lRetorno:= .F.
     	MsgAlert ( STR0043 ) //"A data de previsão de devolução é menor que a data de retirada."
    Else
    	nPosLinha := Iif(oFolders:nOption==2,oDevolucao:nAt, oRenovacao:nAt) //Pega a linha atual
		nPosMulta := aScan( Iif(oFolders:nOption==2,oDevolucao:aHeader, oRenovacao:aHeader), { |x| Alltrim(x[2]) == "JMM_MULTA" } )
		nPosValor := aScan( Iif(oFolders:nOption==2,oDevolucao:aHeader, oRenovacao:aHeader), { |x| Alltrim(x[2]) == "JMM_VALOR" } )
        //Armazena valor da multa anterior
		nMultaAnt:= Iif(oFolders:nOption==2,oDevolucao:aCols, oRenovacao:aCols)[nPosLinha][nPosMulta]
		nValorAnt:= Iif(oFolders:nOption==2,oDevolucao:aCols, oRenovacao:aCols)[nPosLinha][nPosValor]
		
		Iif(oFolders:nOption==2,oDevolucao:aCols, oRenovacao:aCols)[nPosLinha][nPosMulta]:= ;
				GAC180MtLn(JMM->JMM_EXEMPL,JMO->JMO_TPUSR , dDataDev)
		nMultaAtu:= Iif(oFolders:nOption==2,oDevolucao:aCols, oRenovacao:aCols)[nPosLinha][nPosMulta]
		//A linha ja esta marcada; deve deduzir o valor anterior do atual
		If (Iif(oFolders:nOption==2,oDevolucao:aCols, oRenovacao:aCols)[nPosLinha][1]) == "LBTIK"
			If nMultaAtu <> nMultaAnt
				nMultaTotal:= nMultaAtu - nMultaAnt
			Endif
			If nValor <> nValorAnt
				nValorTotal:= nValor - nValorAnt
			Endif
		Else
	    	//Se o campo de marcacao estiver desmarcado, marca-o
			Iif(oFolders:nOption==2,oDevolucao:aCols, oRenovacao:aCols)[nPosLinha][1]:= "LBTIK"
			//Da refresh nos objetos gets			
			GACA180_25()
		Endif
		//Atualiza a Getdados com o novo valor da multa
	 	Gaca180_18(Iif(oFolders:nOption==2,oDevolucao:aCols[1][nPosLinha],oRenovacao:aCols[1][nPosLinha]), oFolders:nOption, ;
	    	 "1", iif(nMultaTotal <> 0, nMultaTotal, 0 ) , iif(nValor <> 0, nValorTotal, Nil ))
		//Atualiza o getdados
    	oDevolucao:oBrowse:Refresh()
		oRenovacao:oBrowse:Refresh()    	
	Endif
   	Return(lRetorno)
Endif	
If dDataDev==NIL //Se a funcao foi somente executada para preencher o getdados, o argumento
	dDataDev:= JMM->JMM_DTPRDV // dDataDev estara nulo, trabalhando, entao, com a data do bd
Endif

/*****************************************************************************************
Preenche o array com os dados relativos a emprestimos em aberto (para ser carregado no 
Getdados oDevolucao e oRenovacao*/ 
	
While JMM->(!Eof()) .And. JMM->JMM_FILIAL+JMM->JMM_CLIENT+JMM->JMM_LOJA+Dtos(JMM->JMM_DTENT) == xFilial("JMM")+M->JMM_CLIENT+M->JMM_LOJA+Space(8)

  nLinha++
	if nLinha > 1 //Adiciona uma linha para o aCols - significa que ha mais de um item e eh necessario, portanto, uma nova linha
		Aadd(oDevolucao:aCols,Array(Len(aHeaderAux)+1))
		Aadd(oRenovacao:aCols,Array(Len(aHeaderAux)+1))		
	endif
	
	For nCont := 1 to Len(aHeaderAux)
		If aHeaderAux[nCont][2] == "MARCA"
			oDevolucao:aCols[Len(oDevolucao:aCols)][nCont] := "LBNO"
			oRenovacao:aCols[Len(oRenovacao:aCols)][nCont] := "LBNO"
		ElseIf Alltrim(aHeaderAux[nCont][2]) == "JMM_TITULO" .OR. Alltrim(aHeaderAux[nCont][2]) == "JMM_TOMBO" .OR. Alltrim(aHeaderAux[nCont][2]) == "JMM_PUBLIC"
			Do Case
				Case Alltrim(aHeaderAux[nCont][2]) == "JMM_TITULO"
					oDevolucao:aCols[Len(oDevolucao:aCols)][nCont] := Gaca180_11( oDevolucao:aCols[Len(oDevolucao:aCols)][2], "JM0_TITULO" )
					oRenovacao:aCols[Len(oRenovacao:aCols)][nCont] := Gaca180_11( oRenovacao:aCols[Len(oDevolucao:aCols)][2], "JM0_TITULO" )
				Case Alltrim(aHeaderAux[nCont][2]) == "JMM_TOMBO"
					oDevolucao:aCols[Len(oDevolucao:aCols)][nCont] := Posicione("JM1",1,xFilial("JM1")+oDevolucao:aCols[Len(oDevolucao:aCols)][2],"JM1_TOMBO")
					oRenovacao:aCols[Len(oRenovacao:aCols)][nCont] := Posicione("JM1",1,xFilial("JM1")+oRenovacao:aCols[Len(oRenovacao:aCols)][2],"JM1_TOMBO")					
				Case Alltrim(aHeaderAux[nCont][2]) == "JMM_PUBLIC"
					oDevolucao:aCols[Len(oDevolucao:aCols)][nCont] := Posicione("JM1",1,xFilial("JM1")+oDevolucao:aCols[Len(oDevolucao:aCols)][2],"JM1_PUBLIC")
					oRenovacao:aCols[Len(oRenovacao:aCols)][nCont] := Posicione("JM1",1,xFilial("JM1")+oRenovacao:aCols[Len(oRenovacao:aCols)][2],"JM1_PUBLIC")					
			EndCase
		elseif Alltrim(aHeaderAux[nCont][2]) == "JMM_MULTA" 
            oDevolucao:aCols[Len(oDevolucao:aCols)][nCont] := GAC180MtLn(JMM->JMM_EXEMPL,JMO->JMO_TPUSR , JMM->JMM_DTPRDV)
			oRenovacao:aCols[Len(oRenovacao:aCols)][nCont] := GAC180MtLn(JMM->JMM_EXEMPL,JMO->JMO_TPUSR , JMM->JMM_DTPRDV)
		elseif Alltrim(aHeaderAux[nCont][2]) == "JMM_VALOR"  								
		    oRenovacao:aCols[Len(oRenovacao:aCols)][nCont] := Gac180VRen(JMM->JMM_DTPRDV)				
	   		oDevolucao:aCols[Len(oDevolucao:aCols)][nCont] := Gac180VRen(JMM->JMM_DTPRDV)				
		ElseIf Alltrim(aHeaderAux[nCont][2]) == "JMM_DTSAI" 
            oDevolucao:aCols[Len(oDevolucao:aCols)][nCont] := JMM->( FieldGet(FieldPos(aHeaderAux[nCont][2])) )
			oRenovacao:aCols[Len(oRenovacao:aCols)][nCont] := dDataBase
		ElseIf Alltrim(aHeaderAux[nCont][2]) == "JMM_DTPRDV"	       
            oDevolucao:aCols[Len(oDevolucao:aCols)][nCont] := JMM->( FieldGet(FieldPos(aHeaderAux[nCont][2])) )
			oRenovacao:aCols[Len(oRenovacao:aCols)][nCont] :=	GacDiaUtil( dDataBase, JML->JML_PRAZO, JML->JML_CODCAL,JML->JML_CALEND=="1" )		 	
		else
			If aHeaderAux[nCont][10] <> "V"	
				oDevolucao:aCols[Len(oDevolucao:aCols)][nCont] := JMM->( FieldGet(FieldPos(aHeaderAux[nCont][2])) )
				oRenovacao:aCols[Len(oRenovacao:aCols)][nCont] := JMM->( FieldGet(FieldPos(aHeaderAux[nCont][2])) )
			Else
				oDevolucao:aCols[Len(oDevolucao:aCols)][nCont] := CriaVar(aHeaderAux[nCont][2])
				oRenovacao:aCols[Len(oRenovacao:aCols)][nCont] := CriaVar(aHeaderAux[nCont][2])
			EndIf
		endif
	Next    
	//Verificar o acols nesta linhas
	oDevolucao:aCols[nLinha][Len(aHeaderAux)+1] := .F.
	oRenovacao:aCols[nLinha][Len(aHeaderAux)+1] := .F.
	JMM->(dbSkip())

End
IF nLinha == 0 .AND. .not. nOpc == NIL
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ GetDados do 2o Folder (Devolucao)                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRet 		     := aClone( Gaca180_15( nOpc, 2 ) )
	oDevolucao:aCols := aClone(aRet[2])
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ GetDados do 3o Folder (Renovacao)                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Realiza uma nova copia do cabecalho e colunas, porem de acordo com configuracao do cliente
	aRet 		    := aClone( Gaca180_15( nOpc, 3 ) )
	oRenovacao:aCols:= aClone(aRet[2])
EndIf

oDevolucao:oBrowse:Refresh()
oRenovacao:oBrowse:Refresh()

Return(lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAC180MtLnºAutor  ³Eduardo de Souza    º Data ³  23/Nov/05  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a chamada para a funcao que calcula o valor da multaº±±
±±º          ³(multa por linha)                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GACA180                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GAC180MtLn(cExempl, cUsur, dDataDev)
Local cTipoPublic := Gaca180_11( cExempl, "JM0_TPPUBL" ) //Ajusta o codigo de publicacao
Local nVlrMulta := Gaca140_03( cUsur, cTipoPublic, dDataDev, dDataBase ) //Calcula o valor da multa

Return(nVlrMulta)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_18ºAutor  ³Andre Veiga         º Data ³  06/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca uma linha do MarkBrowse                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ DATA   ³ BOPS ³Analista³ALTERACAO                            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³22.11.05³87150 ³Eduardo ³Alterado o objeto markbrowse para Getdados, a ³±±
±±³        ³      ³        ³fim de permitir alteracoes no proprio grid.   ³±±
±±³        ³      ³        ³Dessa forma, retorna o bmp para a coluna da   ³±±
±±³        ³      ³        ³Getdados e faz o calculo de totais/multas, etc³±±
±±ÀÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_18( cMarca, nFolder, cAtuLinha, nMulta, nValor )
Local lRetorno	:= Iif( AllTrim( cMarca ) == "LBNO", M->MARCA := "LBTIK", M->MARCA := "LBNO" ) //A variavel cRetorno determina se o campo sera ou nao desmarcado
Local nCont		:= 0 //Contador para laco
Local nPosValor := aScan( oDevolucao:aHeader, { |x| Alltrim(x[2]) == "JMM_VALOR" } ) //Verifica em qual coluna esta posicionada a coluna valor. Serve para devolucao ou renovacao
Local nPosMulta	:= aScan( oDevolucao:aHeader, { |x| Alltrim(x[2]) == "JMM_MULTA" } ) //Verifica em qual coluna esta posicionada a coluna multa. Serve para devolucao ou renovacao 
Local nLinha 	:= 0 //Retorna a posicao da linha atual. Como a getdados nao se atualiza automaticamente antes do calculo, eh feita a inversao de comparacao, se for a mesma linha
Local nPosCodLoc:= aScan( oEmprestimo:aHeader, { |x| Alltrim(x[2]) == "JMM_LOCACE" } ) // Verifica se possui o campo LOCACE
Local nPosExempl:= aScan(aHeader, {|x| x[2]=="JMM_EXEMPL"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o arquivo de trabalho e verifica se eh para marcar o registro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPosCodLoc > 0
	If GacxGetLoc() = Nil
		GACA220()
	EndIf	
	if nFolder == 2 .and. oDevolucao:aCols[oDevolucao:nAT,aScan(oDevolucao:aAlter,{|z| z == 'JMM_LOCACE' })] != GacxGetLoc()
		MsgInfo(STR0052) //"A devolução só pode ser realizada no local de origem do exemplar."
		Return
	elseif nFolder == 3 .and. oRenovacao:aCols[oRenovacao:nAT,aScan(oRenovacao:aAlter,{|z| z == 'JMM_LOCACE' })] != GacxGetLoc()   
		MsgInfo(STR0053) //"A renovação só pode ser realizada no local de origem do exemplar."
		Return
	endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se eh possivel marcar registro atual                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nFolder == 3 //Folder Renovacao
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida se eh possivel efetuar a reserva                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinha := oRenovacao:nAt //Captura a linha atual
  	lRet := Gaca180_03( oRenovacao:aCols[nLinha][nPosExempl], .T. ) //Verifica se o exemplar pode ser renovado (posicao [2]: JMM_EXEMPL)
  	//Controle de renovacao de publicacoes em atraso (MV_GACREN)		
  	lRet := gaca180_28() .and. lRet	
  	
	If !lRet //Exemplar nao pode ser renovado
		Return "LBNO"
	Else
		nLinha := oRenovacao:nAt
		nMulta:= IIf( cAtuLinha == Nil, oRenovacao:aCols[nLinha][nPosMulta], nMulta )
		nValor:= IIf( nValor == Nil, oRenovacao:aCols[nLinha][nPosValor], nValor )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se permitir marcar a renovacao, ajusta o valor do emprestimo e multa    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//If oRenovacao:aCols[nLinha][1] == "LBNO"  .OR. cAtuLinha =="1" //A linha foi marcada, porem a getdados ainda nao teve a atualizacao, ou um campo foi alterado (cAtuLinha=1)
		If oRenovacao:aCols[nLinha][1] == "LBTIK"
			oRenovacao:aCols[nLinha][1] := "LBNO"
			Gac180_SubT	( 2, Gac180_SubT (2) + nValor )
			Gac180_Multa( 2, Gac180_Multa(2) + nMulta )
		Else
			oRenovacao:aCols[nLinha][1] := "LBTIK"
			Gac180_SubT ( 2, Gac180_SubT (2) - nValor )
			Gac180_Multa( 2, Gac180_Multa(2) - nMulta )
		Endif
	Endif
Else //Folder Devolucao
	nLinha := oDevolucao:nAt//Captura a linha atual
	nMulta:= IIf( cAtuLinha == Nil, oDevolucao:aCols[nLinha][nPosMulta], nMulta )
   		//If oDevolucao:aCols[nLinha][1] == "LBNO" .OR. cAtuLinha == "1" //A linha foi marcada, porem a getdados ainda nao teve a atualizacao, ou um campo foi alterado (cAtuLinha=1)
		If oDevolucao:aCols[nLinha][1] == "LBTIK"
			oDevolucao:aCols[nLinha][1] := "LBNO"
			Gac180_SubT ( 2, Gac180_SubT (2) - oDevolucao:aCols[nLinha][nPosValor] )
			Gac180_Multa( 2, Gac180_Multa(2) - oDevolucao:aCols[nLinha][nPosMulta] )
			Gac180_Multa( 2, (Gac180_Multa(2) - nMulta)+nMulta )			
		else
			oDevolucao:aCols[nLinha][1] := "LBTIK"
			Gac180_SubT ( 2, Gac180_SubT (2) + oDevolucao:aCols[nLinha][nPosValor] )
			Gac180_Multa( 2, Gac180_Multa(2) + oDevolucao:aCols[nLinha][nPosMulta] )
			Gac180_Multa( 2, (Gac180_Multa(2) + nMulta)-nMulta ) 			
		Endif	
  //	Endif
Endif

Return( lRetorno )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_19ºAutor  ³Andre Veiga         º Data ³  06/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Mudanca de folders                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_19( nNovaPasta )

If nNovaPasta == 1

	oRenovacao:oBrowse:lDisablePaint := .T.
	oDevolucao:oBrowse:lDisablePaint := .T.
	oEmprestimo:oBrowse:SetFocus()

ElseIf nNovaPasta == 2
	oRenovacao:oBrowse:lDisablePaint := .T.
	oDevolucao:oBrowse:lDisablePaint := .F.
	oDevolucao:oBrowse:Default()
	oDevolucao:oBrowse:Refresh()
	oDevolucao:oBrowse:SetFocus()

ElseIf nNovaPasta == 3

	oDevolucao:oBrowse:lDisablePaint := .T.
	oRenovacao:oBrowse:lDisablePaint := .F.
	oRenovacao:oBrowse:Default()
	oRenovacao:oBrowse:Refresh()
	oRenovacao:oBrowse:SetFocus()

Endif

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_20ºAutor  ³Andre Veiga         º Data ³  08/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava o titulo a receber referente aos valor do emprestimo  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_20( nValorEmp, nValorMulta, nValorDesc, cCliente, cLoja, cPrefixo, cNumTitulo, cParcela, cTipo, aRateioDesc )
Local aRet				:= {}			   						// Retorno da funcao
Local cNatureza			:= ""			   						// Natureza do titulo
Local aFIN040			:= {}									// Array com os dados do titulo para a rotina automatica do FINA040
Local aSE1				:= {}				 					// Itens do parametro MV_GACDUP
Local nSaveSx8			:= GetSx8Len()		 					// Controle do semaforo
Local lGetSxeNum		:= .F.                          		// Controle para inclusao dos titulos
Local lNotGeraTit       := .f.
Local i					:= 	1									//Controle do laco do rateio de desconto
Local lRenova			:= .F.
Local nTotal			:=	0									//Valor Total dos titulos que receberam Rateio de Multa/Desconto
Local cCodMov			:= ""									//Codigo da Movimentacao (Rateio de Titulos)
Local nPosValRen        := 0
Local lRenovaDev		:= .F.

Private lMsHelpAuto 	:= .F.			   						// variavel interna da rotina automatica
Private lMsErroAuto 	:= .F.									// variavel interna da rotina automatica

Default cPrefixo		:= Space(TamSx3("E1_PREFIXO")[1])		// Prefixo do titulo 
Default cNumTitulo		:= Space(TamSx3("E1_NUM")[1])			// Numero do titulo
Default cParcela		:= Space(TamSx3("E1_PARCELA")[1])		// Parcela do titulo
Default cTipo			:= Space(TamSx3("E1_TIPO")[1])			// Tipo do titulo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida os parametros                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nValorEmp+nValorMulta+nValorDesc <= 0
	MsgStop( STR0034+ProcName()+"'" ) //"Valores inválido informado para a rotina '"
Endif
     
SA1->(dbSetOrder(1))	// A1_FILIAL+A1_COD+A1_LOJA
If SA1->(!dbSeek(xFilial("SA1")+cCliente+cLoja))
	MsgStop( STR0035+cCliente+cLoja+STR0036 ) //"Operação inválida. O contas a receber não será gerado pois o cliente '"###"' não foi encontrado na base de dados."
	Return aRet
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificar se o título esta liquidado para gerar um novo como multa ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cNumTitulo)
	SE1->(dbSetOrder(2))		// E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If SE1->(dbSeek(xFilial("SE1")+cCliente+cLoja+cPrefixo+cNumTitulo+cParcela+cTipo))
		If Round(SE1->E1_SALDO,2) = 0
			cNumTitulo		:= Space(TamSx3("E1_NUM")[1])
		EndIf
	Endif
EndIf

//Nos casos onde ocorra renovacao e devolucao
For I := 1 to len(oRenovacao:aCols)
    if oRenovacao:aCols[i,1] == 'LBTIK'
    	lRenova := .T.
    	Exit
    endif
Next I
For I := 1 to len(oDevolucao:aCols)
	if oDevolucao:aCols[I,1] == 'LBTIK' .and. lRenova
		lNotgeraTit := .F.  
		cNumTitulo	:= Space(TamSx3("E1_NUM")[1])
		lRenovaDev  := .T.
		Exit
	endif
Next I

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa as variaveis                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cNumTitulo) .and. valtype(oEmprestimo) <> "U"
	if nValorMulta == 0 .and. len(oEmprestimo:aCols) > 0	
		if empty(oEmprestimo:aCols[len(oEmprestimo:aCols),1]) .and. !lRenovaDev
			lNotGeraTit := .t.
		endif
		//Nos casos onde ocorra renovacao
		if valtype(oRenovacao) <> "U" .and. !Empty(oRenovacao:aCols[1,2])
			nPosValRen 	:= aScan( oRenovacao:aHeader, { |x| Alltrim(x[2]) == "JMM_VALOR" } )
			For i:= 1 to len(oRenovacao:aCols)
				if oRenovacao:aCols[I,1] == "LBTIK" .and. oRenovacao:aCols[I,iif(nPosValRen > 0,nPosValRen,1)] > 0 
					lNotGeraTit := .F.                                                                             
					Exit
				endif                       
			Next I  
	    endif
	endif 

	If nValorEmp == 0 .And. nValorMulta > 0
		aSE1 		:= StrTokArr(GetMV("MV_GACMUL"),"|")
		nValorEmp   := nValorMulta
		nValorMulta	:= 0	
	Else
		aSE1 		:= StrTokArr(GetMv("MV_GACDUP"),"|")
	EndIf
	
	cPrefixo 	:= aSE1[1]	// Prefixo
	cNatureza 	:= aSE1[2]	// Natureza
	cTipo 		:= aSE1[3]	// Tipo
	cParcela	:= GetMv("MV_1DUP")
	cNumTitulo	:= GetSxeNum("SE1",PadR("E1_NUM",10))
	lGetSxeNum	:= .T.

Endif                 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara as variaveis para a chamada da rotina automatica de gravacao    ³
//³ do contas a receber                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGetSxeNum .and. !lNotGeraTit 

	// Novo Título
	aFIN040 := {}
	AADD(aFIN040, {"E1_FILIAL"	,xFilial("SE1")			,Nil } )
	AADD(aFIN040, {"E1_PREFIXO"	,cPrefixo				,Nil } )
	AADD(aFIN040, {"E1_NUM"		,cNumTitulo				,Nil } )
	AADD(aFIN040, {"E1_PARCELA"	,cParcela				,Nil } )
	AADD(aFIN040, {"E1_TIPO"	,cTipo					,Nil } )
	AADD(aFIN040, {"E1_NATUREZ"	,cNatureza				,Nil } )
	AADD(aFIN040, {"E1_CLIENTE"	,cCliente 				,Nil } )
	AADD(aFIN040, {"E1_LOJA"	,cLoja 					,Nil } )
	AADD(aFIN040, {"E1_EMISSAO"	,dDataBase				,Nil } )
	AADD(aFIN040, {"E1_VENCTO"	,dDatabase				,Nil } )
	AADD(aFIN040, {"E1_VENCREA"	,DataValida(dDataBase)	,Nil } )
	AADD(aFIN040, {"E1_VALOR"	,nValorEmp				,Nil } )
	AADD(aFIN040, {"E1_MULTA"	,nValorMulta			,Nil } )
	AADD(aFIN040, {"E1_DECRESC"	,nValorDesc				,Nil } )
	AADD(aFIN040, {"E1_SDDECRE"	,nValorDesc				,Nil } )
    AADD(aFIN040, {"E1_ORIGEM" 	,"GACA180" 				,Nil } )
	AADD(aFIN040, {"E1_SALDO"	,nValorEmp				,Nil } )		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama a funcao de gravacao automatica do FINA040                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin TRANSACTION

	MSExecAuto({|x,y| FINA040(x,y)},aFIN040,3)
	If lMsErroAuto
		If lGetSxeNum
			While (GetSx8Len() > nSaveSx8)
				RollBackSx8()
			End
		Endif
	Else
		aRet := { cPrefixo, cNumTitulo, cParcela, cTipo }
		If lGetSxeNum
			While (GetSx8Len() > nSaveSx8)
				ConfirmSx8()
			End
		Endif
	Endif
	END TRANSACTION
Else // Grava a multa e desconto *rateado* no titulo jah existente
	
	if valtype(aRateioDesc)=='A'
		//Elimina Duplicidades no Vetor de Rateio (Codigos de Movimentacao Iguais)
		i:=1
		While i<= len(aRateioDesc)-1
			cCodMov := aRateioDesc[i,1]
			if aRateioDesc[i+1,1] == cCodMov
			 	aDel(aRateioDesc,i)
			 	aSize(aRateioDesc,len(aRateioDesc) - 1)
			else
				i++
			endif
		EndDo	
    endif

	//Caso tenha mais de uma movimentacao envolvida nas publicacoes selecionadas na devolucao (mais de um titulo para atualizar desconto e multa)	
	if valtype(aRateioDesc)=='A' .and. len(aRateioDesc)>1   
		//Pega os valores dos Titulos de cada Movimentacao presente no vetor e grava na posicao 3  
		dbSelectArea('JMM')    
	    JMM->(dbSetOrder(1))
	    dbSelectArea('SE1')
	    SE1->(dbSetOrder(1))
	    For i:= 1 to len(aRateioDesc)
	    	if JMM->(dbSeek(xFilial('JMM')+aRateioDesc[i,1]+aRateioDesc[i,2]))   //JMM_FILIAL + JMM_CODMOV + JMM_EXEMPL
	    		SE1->(dbSeek(xFilial('SE1')+JMM->JMM_PREFIX+JMM->JMM_NUMTIT))
	    		if SE1->E1_SALDO > 0   //Verifica se o titulo ainda esta em aberto, evitando considerar titulos ja baixados
	    			aRateioDesc[i,3] := SE1->E1_VALOR					
	    			aRateioDesc[i,7] := JMM->JMM_NUMTIT
	    			nTotal += SE1->E1_VALOR
	    		else
	    			aDel(aRateioDesc,I)
	    			aSize(aRateioDesc,len(aRateioDesc)-1)
	    		endif
	    	endif
	    Next i
	    if len(aRateioDesc)>1
	    	msgInfo(STR0049)  // As Publicações selecionadas para devolução compõe movimentações de empréstimo...
	    endif
	    	    
	    //Faz o Rateio dos Descontos e Multas Concedidos na Devolucao de Acordo com o Valor Total de Titulo	e grava nas posicoes 4 e 5
	    For i:=1 to len(aRateioDesc)
	     	aRateioDesc[i,6] := (aRateioDesc[i,3] * 100) / nTotal             						      //Percentual Deste Titulo Sobre o Valor Total 
	     	aRateioDesc[i,4] := iif(nValorDesc>0 ,(aRateioDesc[i,6] * nValorDesc)/100,nValorDesc)         //Valor Desconto Final
	     	aRateioDesc[i,5] :=	iif(nValorMulta>0,(aRateioDesc[i,6] * nValorMulta)/100,nValorMulta)		  //Valor Acrescimo	Final
	    Next i
	   
	    
	    // Grava atualizacoes na SE1 com valores de Desconto e Multa Rateados
	    SE1->(dbSetOrder(2))		// E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	    For i:=1 to len(aRateioDesc)
			If SE1->(dbSeek(xFilial("SE1")+cCliente+cLoja+cPrefixo+aRateioDesc[i,7]+cParcela+cTipo))	
				SE1->(RecLock("SE1",.F.))
				SE1->E1_ACRESC	:= SE1->E1_ACRESC  + aRateioDesc[i,5]
				SE1->E1_SDACRES	:= SE1->E1_SDACRES + aRateioDesc[i,5]
				
				//Verifica se ja deu desconto no momento do emprestimo e devolucao. Se positivo, entao emite uma mensagem alertando o operador,
				//questionando se deseja aglutinar os valores de desconto ou sobrescre-lo pelo valor de desconto concedido na devolucao.
				if SE1->E1_DECRESC > 0 .and. aRateioDesc[i,4] > 0
				    if MsgYesNo( STR0042 + ' ' + STR0046 + ' ' + STR0047)  // Deseja aglutinar os descontos ....		
						//Verifica se o valor de desconto nao ira ultrapassar o valor do titulo com multa
						if SE1->E1_DECRESC + nValorDesc <= SE1->E1_VALOR + nValorMulta
							SE1->E1_DECRESC	:= SE1->E1_DECRESC + aRateioDesc[i,4]
							SE1->E1_SDDECRE	:= SE1->E1_SDDECRE + aRateioDesc[i,4]
				    	else
				    		MsgStop(STR0048)   //Impossivel aglutinar os descontos pois ultrapassam o valor total do titulo ... 
				    		SE1->E1_DECRESC	:= aRateioDesc[i,4]
				    		SE1->E1_SDDECRE := aRateioDesc[i,4]
				    	endif
				    else
				    	SE1->E1_DECRESC	:= aRateioDesc[i,4]
				    	SE1->E1_SDDECRE := aRateioDesc[i,4]
				    endif	
				else
					SE1->E1_DECRESC	:= SE1->E1_DECRESC + aRateioDesc[i,4]
					SE1->E1_SDDECRE	:= SE1->E1_SDDECRE + aRateioDesc[i,4]
				endif
				
				SE1->(MsUnlock()) 
			Endif
	    Next i    
	
	else //Possui somente um codigo de Movimentacao nas publicacoes Selecionadas

		// Grava atualizacoes na SE1 sem ratear desconto e multa pois so existe um titulo
		SE1->(dbSetOrder(2))		// E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		If SE1->(dbSeek(xFilial("SE1")+cCliente+cLoja+cPrefixo+cNumTitulo+cParcela+cTipo))	
			SE1->(RecLock("SE1",.F.))
			SE1->E1_ACRESC	:= SE1->E1_ACRESC  + nValorMulta
			SE1->E1_SDACRES	:= SE1->E1_SDACRES + nValorMulta
			
			//Verifica se ja deu desconto no momento do emprestimo e devolucao. Se positivo, entao emite uma mensagem alertando o operador,
			//questionando se deseja aglutinar os valores de desconto ou sobrescre-lo pelo valor de desconto concedido na devolucao.
			if SE1->E1_DECRESC > 0 .and. nValorDesc > 0
			    if MsgYesNo( STR0042 + ' ' + STR0046 + ' ' + STR0047)  // Deseja aglutinar os descontos ....		
					//Verifica se o valor de desconto nao ira ultrapassar o valor do titulo com multa
					if SE1->E1_DECRESC + nValorDesc <= SE1->E1_VALOR + nValorMulta
						SE1->E1_DECRESC	:= SE1->E1_DECRESC + nValorDesc
						SE1->E1_SDDECRE	:= SE1->E1_SDDECRE + nValorDesc
			    	else
			    		MsgStop(STR0048)   //Impossivel aglutinar os descontos pois ultrapassam o valor total do titulo ... 
			    		SE1->E1_DECRESC	:= nValorDesc
			    		SE1->E1_SDDECRE := nValorDesc
			    	endif
			    else
			    	SE1->E1_DECRESC	:= nValorDesc
			    	SE1->E1_SDDECRE := nValorDesc
			    endif	
			else
				SE1->E1_DECRESC	:= SE1->E1_DECRESC + nValorDesc
				SE1->E1_SDDECRE	:= SE1->E1_SDDECRE + nValorDesc
			endif
			
			SE1->(MsUnlock()) 
		Endif
		
	Endif
	
Endif
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutora ³Solange Zanardi     º Data ³ 20/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta SXB na consulta de usuarios do acervo JMO001         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GACA180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
LocaL cUsado	:= ""
Local cReserv	:= ""

CursorWait()

SXB->( DbSetOrder(1) )
If SXB->( DbSeek( "JMO001101DB" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00140101" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO_CLIENT"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO_CLIENT"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00140102" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO_LOJA"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO_LOJA"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00140103" ) ) .And. AllTrim(SXB->XB_CONTEM) <> 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_NOME")'
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_NOME")'
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00140201" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO_CLIENT"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO_CLIENT"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00140202" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO_LOJA"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO_LOJA"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00140203" ) ) .And. AllTrim(SXB->XB_CONTEM) <> 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_NOME")'
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_NOME")'
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00140301" ) ) .And. AllTrim(SXB->XB_CONTEM) <> 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_CGC")'
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= 'Posicione("SA1",1,xFilial("SA1")+JMO->(JMO_CLIENT+JMO_LOJA),"A1_CGC")'
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO00140302" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "Substr(SA1->A1_NOME,1,30)"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "Substr(SA1->A1_NOME,1,30)"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO001501" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO->JMO_CLIENT"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO->JMO_CLIENT"
    SXB->(MsUnlock())
EndIf
If SXB->( DbSeek( "JMO001502" ) ) .And. AllTrim(SXB->XB_CONTEM) <> "JMO->JMO_LOJA"
	RecLock("SXB",.F.)
	   SXB->XB_CONTEM 	:= "JMO->JMO_LOJA"
    SXB->(MsUnlock())
EndIf
                      

//Criando parâmetro para geração financeira dos boletos de multa
SX6->( DbSetOrder(1) )
If !SX6->( DbSeek( xFilial( "SX6" )+"MV_GACMUL"))
	RecLock("SX6",.T.)
	   SX6->X6_VAR	 	:= "MV_GACMUL"
	   SX6->X6_CONTEUD 	:= "GAC|MULTA|BOL"
	   SX6->X6_TIPO 	:= "C"
	   SX6->X6_DESCRIC	:= "Dados do titulo(SE1) gerado pelas multas sendo:"
	   SX6->X6_DESC1    := "Prefixo|Natureza|Tipo"
	   SX6->X6_PROPRI 	:= "S"
	   SX6->X6_PYME 	:= "S"
    SX6->(MsUnlock())
EndIf

//Criando o parametro de renovacoes em atraso
If !SX6->( DbSeek( xFilial( "SX6" )+"MV_GACREN"))
	RecLock("SX6",.T.)
	   SX6->X6_VAR	 	:= "MV_GACREN"
	   SX6->X6_CONTEUD 	:= ".T."
	   SX6->X6_TIPO 	:= "L"
	   SX6->X6_DESCRIC	:= "Permite realizar a renovacao de emprestimo de  "
	   SX6->X6_DESC1    := "publicacao que esteja atrasada."
	   SX6->X6_PROPRI 	:= "S"
	   SX6->X6_PYME 	:= "S"
    SX6->(MsUnlock())
EndIf 
//Adicionando validações nos campos
SX3->( DbSetOrder(2) )
if SX3->( dbSeek( "JMM_DTPRDV" ) ) .and. SubStr(SX3->X3_VALID,1,1) == " "
	RecLock("SX3",.F.)
	SX3->X3_VALID  := "GACA180_16(M->JMM_DTPRDV, M->JMM_VALOR, 1)"
	SX3->(MsUnlock())
endif	
if SX3->( dbSeek( "JMM_VALOR" ) ) .and. SubStr(SX3->X3_VALID,1,1) == " "
	RecLock("SX3",.F.)
	SX3->X3_VALID  := "GACA180_16(M->JMM_DTPRDV, M->JMM_VALOR, 1)"
	SX3->(MsUnlock())
endif	                    
if SX3->( dbSeek( "JMM_DTPRDV" ) ) .and. SubStr(SX3->X3_VALID,1,1) == " "
	RecLock("SX3",.F.)
	SX3->X3_VALID  := "GACA180_16(M->JMM_DTPRDV, M->JMM_VALOR, 1)"
	SX3->(MsUnlock())
endif	
if SX3->( dbSeek( "JMM_EXEMPL" ) ) .and. At(' .And. Gaca180_23() ',SX3->X3_VALID) == 0
	RecLock("SX3",.F.)
	SX3->X3_VALID  := AllTrim(SX3->X3_VALID) + ' .And. Gaca180_23() '
	SX3->(MsUnlock())
endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criando campos para leitura da carteirinha do usuário do acervo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SX3->(DbSeek("JM0_COLEC"))
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
EndIf

if SX3->( !dbSeek( "JMM_TPUSR" ) )
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO := "JMM"
	SX3->X3_ORDEM	:= "21"
	SX3->X3_CAMPO	:= "JMM_TPUSR"
	SX3->X3_TIPO	:= "C"
	SX3->X3_TAMANHO	:= 6
	SX3->X3_TITULO	:= "Tp.Usuario"
	SX3->X3_DESCRIC := "Codigo do Tipo de Usuario"
	SX3->X3_VALID   := 'ExistCpo("JMJ",M->JMM_TPUSR)'
	SX3->X3_USADO	:= cUsado
	SX3->X3_F3		:= "JMJ001"
	SX3->X3_NIVEL	:= 1
	SX3->X3_RESERV	:= cReserv					
	SX3->X3_TRIGGER	:= "S"
	SX3->X3_BROWSE	:= "N"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "V"	
	SX3->X3_PYME	:= "S"
	SX3->(MsUnlock())	
EndIf
if SX3->( !dbSeek( "JMM_TPDESC" ) )
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO := "JMM"
	SX3->X3_ORDEM	:= "22"
	SX3->X3_CAMPO	:= "JMM_TPDESC"
	SX3->X3_TIPO	:= "C"
	SX3->X3_TAMANHO	:= 30
	SX3->X3_TITULO	:= "Desc.Tipo"
	SX3->X3_DESCRIC := "Descricõo do Tipo"
	SX3->X3_USADO	:= cUsado
	SX3->X3_RELACAO	:= 'If(!Empty(M->JMM_TPUSR),Posicione("JMJ",1,xFilial("JMJ")+M->JMM_TPUSR,"JMJ->JMJ_DESCRI"),"")'
	SX3->X3_NIVEL	:= 1
	SX3->X3_RESERV	:= cReserv					
	SX3->X3_BROWSE	:= "N"
	SX3->X3_VISUAL	:= "V"
	SX3->X3_CONTEXT	:= "V"	
	SX3->X3_PYME	:= "S"
	SX3->(MsUnlock())
ElseIf SX3->( dbSeek( "JMM_TPDESC" ) ) .And. SX3->X3_RELACAO <> 'If(!Empty(M->JMM_TPUSR),Posicione("JMJ",1,xFilial("JMJ")+M->JMM_TPUSR,"JMJ->JMJ_DESCRI"),"")'
	RecLock( "SX3", .F. )
	SX3->X3_RELACAO	:= 'If(!Empty(M->JMM_TPUSR),Posicione("JMJ",1,xFilial("JMJ")+M->JMM_TPUSR,"JMJ->JMJ_DESCRI"),"")'
	SX3->( MsUnLock() )	
EndIf
if SX3->( !dbSeek( "JMM_IDENTI" ) )
	RecLock("SX3",.T.)
	SX3->X3_ARQUIVO := "JMM"
	SX3->X3_ORDEM	:= "23"
	SX3->X3_CAMPO	:= "JMM_IDENTI"
	SX3->X3_TIPO	:= "C"
	SX3->X3_TAMANHO	:= 35
	SX3->X3_TITULO	:= "Identific."
	SX3->X3_DESCRIC := "Identificacao do Usuario"
	SX3->X3_PICTURE := "@!"	
	SX3->X3_VALID   := 'GacIdUsuAc(M->JMM_TPUSR,M->JMM_IDENTI,"A")'
	SX3->X3_USADO	:= cUsado
	SX3->X3_NIVEL	:= 1
	SX3->X3_RESERV	:= cReserv					
	SX3->X3_TRIGGER	:= "S"
	SX3->X3_BROWSE	:= "N"
	SX3->X3_VISUAL	:= "A"
	SX3->X3_CONTEXT	:= "V"	
	SX3->X3_PYME	:= "S"
	SX3->(MsUnlock())	
endIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criando gatilhos p/ leitura da carteirinha do usuário do acervo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX7->( DbSetOrder(1) )
if SX7->( !dbSeek( "JMM_TPUSR 001" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_TPUSR"
	SX7->X7_SEQUENC	:= "001"	
	SX7->X7_REGRA	:= 'Posicione("JMJ",1,xFilial("JMJ")+M->JMM_TPUSR,"JMJ_DESCRI")'
	SX7->X7_CDOMIN	:= "JMM_TPDESC"  
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	
if SX7->( !dbSeek( "JMM_TPUSR 002" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_TPUSR"
	SX7->X7_SEQUENC	:= "002"	
	SX7->X7_REGRA	:= 'Space(TamSx3("JMM_IDENTI")[1])'
	SX7->X7_CDOMIN	:= "JMM_IDENTI"  
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	
if SX7->( !dbSeek( "JMM_TPUSR 003" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_TPUSR"
	SX7->X7_SEQUENC	:= "003"	
	SX7->X7_REGRA	:= 'Space(TamSx3("JMM_CLIENT")[1])'
	SX7->X7_CDOMIN	:= "JMM_CLIENT"  
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	
if SX7->( !dbSeek( "JMM_TPUSR 004" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_TPUSR"
	SX7->X7_SEQUENC	:= "004"	
	SX7->X7_REGRA	:= 'Space(TamSx3("JMM_LOJA")[1])'
	SX7->X7_CDOMIN	:= "JMM_LOJA"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	
if SX7->( !dbSeek( "JMM_TPUSR 005" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_TPUSR"
	SX7->X7_SEQUENC	:= "005"	
	SX7->X7_REGRA	:= 'Space(TamSx3("JMM_NOME")[1])'
	SX7->X7_CDOMIN	:= "JMM_NOME"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	
if SX7->( !dbSeek( "JMM_IDENTI001" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_IDENTI"
	SX7->X7_SEQUENC	:= "001"	
	SX7->X7_REGRA	:= "M->JMM_CLIENT"
	SX7->X7_CDOMIN	:= "JMM_CLIENT"  
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	
if SX7->( !dbSeek( "JMM_IDENTI002" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_IDENTI"
	SX7->X7_SEQUENC	:= "002"	
	SX7->X7_REGRA	:= "M->JMM_LOJA"
	SX7->X7_CDOMIN	:= "JMM_LOJA"  
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	
if SX7->( !dbSeek( "JMM_IDENTI003" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_IDENTI"
	SX7->X7_SEQUENC	:= "003"	
	SX7->X7_REGRA	:= 'Posicione("SA1",1,xFilial("SA1")+M->JMM_CLIENT+M->JMM_LOJA,"A1_NOME")'
	SX7->X7_CDOMIN	:= "JMM_NOME"  
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	
if SX7->( !dbSeek( "JMM_CLIENT003" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_CLIENT"
	SX7->X7_SEQUENC	:= "003"	
	SX7->X7_REGRA	:= 'GacTpUsuAc(M->JMM_CLIENT,M->JMM_LOJA,"JMM_TPUSR")'
	SX7->X7_CDOMIN	:= "JMM_TPUSR"  
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	                     
if SX7->( !dbSeek( "JMM_CLIENT004" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_CLIENT"
	SX7->X7_SEQUENC	:= "004"	
	SX7->X7_REGRA	:= 'GacTpUsuAc(M->JMM_CLIENT,M->JMM_LOJA,"JMM_TPDESC")'
	SX7->X7_CDOMIN	:= "JMM_TPDESC"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	                     
if SX7->( !dbSeek( "JMM_CLIENT005" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_CLIENT"
	SX7->X7_SEQUENC	:= "005"	
	SX7->X7_REGRA	:= 'GacTpUsuAc(M->JMM_CLIENT,M->JMM_LOJA,"JMM_IDENTI")'
	SX7->X7_CDOMIN	:= "JMM_IDENTI"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	                     
if SX7->( !dbSeek( "JMM_LOJA  003" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_LOJA"
	SX7->X7_SEQUENC	:= "003"	
	SX7->X7_REGRA	:= 'GacTpUsuAc(M->JMM_CLIENT,M->JMM_LOJA,"JMM_TPUSR")'
	SX7->X7_CDOMIN	:= "JMM_TPUSR"  
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	                     
if SX7->( !dbSeek( "JMM_LOJA  004" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_LOJA"
	SX7->X7_SEQUENC	:= "004"	
	SX7->X7_REGRA	:= 'GacTpUsuAc(M->JMM_CLIENT,M->JMM_LOJA,"JMM_TPDESC")'
	SX7->X7_CDOMIN	:= "JMM_TPDESC"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	                     
if SX7->( !dbSeek( "JMM_LOJA  005" ) )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO 	:= "JMM_LOJA"
	SX7->X7_SEQUENC	:= "005"	
	SX7->X7_REGRA	:= 'GacTpUsuAc(M->JMM_CLIENT,M->JMM_LOJA,"JMM_IDENTI")'
	SX7->X7_CDOMIN	:= "JMM_IDENTI"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->(MsUnlock())	
endif	                     

CursorArrow()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_21ºAutora ³Solange Zanardi     º Data ³  08/02/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se os limites de emprestimos foram excedidos       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_21()
Local lRet			:= .F.
Local aHeaderEmp	:= aClone( oEmprestimo:aHeader )
Local aColsEmp		:= aClone( oEmprestimo:aCols )
Local aHeaderDev	:= aClone( oDevolucao:aHeader )
Local aColsDev		:= aClone( oDevolucao:aCols )
Local aHeaderRen	:= aClone( oRenovacao:aHeader )
Local aColsRen		:= aClone( oRenovacao:aCols )
Local nCont			:= 0
Local nI			:= 0
Local aToTPub		:= {} 
Local aEmp			:= {}
Local cCodPub		:= ""
Local nPos			:= 0 
Local lExc			:= .T.
Local lSemRegra     := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somente efetuar a validação se existir o novo campo de controle para maximo de emprestimos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If JML->( FieldPos("JML_MAXEMP") > 0 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coloca no vetor aTotPub todos os tipos de publicoes existentes e suas quantidades maximas permitidas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('JM2')
	JM2->(dbSetOrder(1))
	JM2->(dbGoTop())
	dbSelectArea('JML')
	JML->(dbSetOrder(1))
	While JM2->(!Eof())
		if JML->(dbSeek(xFilial('JM2')+alltrim(M->JMM_TPUSR)+alltrim(JM2->JM2_ALIAS)))
			aAdd(aTotPub,{alltrim(JM2->JM2_ALIAS),JML->JML_MAXEMP,0})	 	
	    else
		    aAdd(aTotPub,{alltrim(JM2->JM2_ALIAS),0,0})
	    endif
	    JM2->(dbSkip())
	EndDo	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona as areas para inciar os calculos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('JM0') 		//VERIFICANDO TIPO DE PUBLICACAO
	JM0->(dbSetOrder( 1 )) 		//JM0_FILIAL+JM0_PUBLIC
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua a contagem de todos os itens emprestados                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCont := 1 to len(aColsEmp)
		if !aColsEmp[nCont,len(aColsEmp[nCont])] //Se nao eh linha deletada
			nPos := GdFieldPos("JMM_PUBLIC",aHeaderEmp)
			If nPos > 0
				cCodPub := aColsEmp[nCont][nPos]     
				If JM0->(dbSeek(xFilial("JM0")+cCodPub))
					aADD(aEmp,alltrim(JM0->JM0_TPPUBL))
				EndIf
			EndIf
		endif	
	Next nCont 
 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua a contagem de todos os itens nao devolvidos                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCont := 1 to len(aColsDev)
		If aColsDev[nCont][1] == "LBNO"
	   		nPos := GdFieldPos("JMM_PUBLIC",aHeaderDev)
			If nPos > 0
				cCodPub := aColsDev[nCont][nPos] 
				If JMO->(dbSeek(xFilial("JM0")+cCodPub))
					aADD(aEmp,alltrim(JM0->JM0_TPPUBL))
				EndIf
			endif    
		endif
	Next nCont

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua a contagem de todos os itens renovados                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCont := 1 To Len(aColsRen)
		If aColsRen[nCont][1] == "LBTIK"
			nPos := GdFieldPos("JMM_PUBLIC",aHeaderRen)
			If nPos > 0
				cCodPub := aColsDev[nCont][nPos]
				If dbSeek(xFilial("JM0")+cCodPub)
					aADD(aEmp,alltrim(JM0->JM0_TPPUBL))
				EndIf
			EndIf	
		EndIf
	Next nCont
             
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coloca as quantidades alugadas na ordem do vetor de Regras de Emprestimo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCont := 1 to len(aTotPub)
		For nI := 1 to len(aEmp) 
			if alltrim(aEmp[nI]) == alltrim(aTotPub[nCont,1]) 
			 	aTotPub[nCont,3]++
			endif
		Next nI
	Next nCont
                
    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se esta alugando alguma publicação sem regra de emprestimo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCont := 1 to len(aTotPub)
	  	if aTotPub[nCont,2] == 0 .and. aTotPub[nCont,3] > 0
	  	 	lSemRegra := .T. 
	  	 	exit
	  	endif
	Next nCont
    
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se foi excedido o limite para algum tipo de publicacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	If !lSemRegra
		For nCont := 1 to len(aTotPub)
		  	if aTotPub[nCont,3] > aTotPub[nCont,2]
		  	 	lRet := .T. 
		  	 	exit
		  	endif
		Next nCont
    endif
   
EndIf      

If lRet  //SE FOI EXCEDIDO LIMITE 
	//Se existir o controle de permissoes de usuarios verificar se o mesmo possui acesso de liberação
	If TCCanOpen(RetSQLName("JMT")) .And. JMT->( FieldPos( "JMT_TIPPER" ) > 0 )
	    dbSelectArea("JMT")
	    JMT->(dbSetOrder(1))
	    lExc :=  JMT->(dbSeek(xFilial("JMT")+__cUserId)) .And. JMT->JMT_TIPPER == "1"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de Entrada para que o cliente possa efetuar algum processo de validação que queira efetuar³
		//³como por exemplo solicitar senha de algum usuario que ja possua permissao                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	If ExistBlock( "GC180LIB" )
			lRet := ExecBlock( "GC180LIB", .F. , .F. )
		EndIf
	EndIf    
   
EndIf                                                                       
 
if lSemRegra
	MsgInfo(STR0069+STR0024,STR0042) //Uma ou mais publicacoes nao possuem regra de emprestimo definida para este usuario
	lExc := .F.
endif

If lRet .AND. !lExc .and. !lSemRegra
	MsgInfo(STR0041,STR0042) //"Limite de empréstimos excedido."###"Atenção"
EndIf 
 

Return(lExc)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_22ºAutora ³Solange Zanardi     º Data ³  23/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a regra de que deve ser utilizada para o usuario    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_22(cTipoUsr,cTipoPub)
Local aArea		:= GetArea()		//Area de Trabalho
Local aRegra	:= {}				//Regra de Emprestimo para o usuario 
Local cTipo		:= ""				//Tipo de Regra utilizada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona o arquivo das regras de emprestimo                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "JML" )
dbSetOrder( 1 )	//	JML_FILIAL+JML_TPUSR+JML_TPPUBL
If !dbSeek( xFilial("JML")+cTipoUsr+cTipoPub )
	If !dbSeek( xFilial("JML")+Space(TamSx3("JMO_TPUSR")[1])+cTipoPub ) 
		If !dbSeek( xFilial("JML")+cTipoUsr+Space(TamSx3("JM0_TPPUBL")[1]) ) 
			If !dbSeek( xFilial("JML")+Space(TamSx3("JMO_TPUSR")[1])+Space(TamSx3("JM0_TPPUBL")[1]) ) 
				MsgStop(STR0023+; 			//"Impossível continuar. Não foi encontrada nenhuma regra de empréstimo para esta publicação e este usuário."
						Chr(10)+STR0024) 	//"Verifique o cadastro de regras de empréstimo."
			Else
				cTipo := "GEN"
			Endif
		Else
			cTipo := "USR"
		Endif
	Else
		cTipo := "PUB"
	Endif
Else
	cTipo := "PUB"
Endif
            
If !JML->(Eof())
	aAdd( aRegra , { "JML_PRAZO"  , JML->JML_PRAZO	, cTipo } )
	aAdd( aRegra , { "JML_MAXEMP" , JML->JML_MAXEMP , cTipo } )
	aAdd( aRegra , { "JML_VALOR"  , JML->JML_VALOR 	, cTipo } )
	aAdd( aRegra , { "JML_MULTA"  , JML->JML_MULTA  , cTipo } )
	aAdd( aRegra , { "JML_BLQATR" , JML->JML_BLQATR , cTipo } )
	aAdd( aRegra , { "JML_BLQPRZ" , JML->JML_BLQPRZ	, cTipo } )
	aAdd( aRegra , { "JML_RESERV" , JML->JML_RESERV , cTipo } )
	aAdd( aRegra , { "JML_MAXRES" , JML->JML_MAXRES	, cTipo } )
	aAdd( aRegra , { "JML_CALEND" , JML->JML_CALEND	, cTipo } )
	aAdd( aRegra , { "JML_CODCAL" , JML->JML_CODCAL	, cTipo } )
	aAdd( aRegra , { "JML_RESWEB" , JML->JML_RESWEB	, cTipo } )
EndIf

RestArea(aArea)

Return(aRegra)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_23ºAutora ³Solange Zanardi     º Data ³  15/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao do campo JMM_EXEMPL                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gaca180_23()
Local aArea			:= GetArea() 														// Salva a area de trabalho
Local lRet 			:= .T.																// Retorno da funcao 
Local cCodExempl	:= &(ReadVar())		     											// Codigo do exemplar
Local aColsAux		:= aClone( oEmprestimo:aCols )										// aCols Auxiliar
Local aHeaderAux	:= aClone( oEmprestimo:aHeader )									// aHeader Auxiliar
Local nPosExempl	:= aScan( aHeaderAux, {|x| Alltrim(x[2]) == "JMM_EXEMPL" } )		// Posicao do codigo do exemplar na GetDados
Local nPosPublic	:= aScan( aHeaderAux, {|x| Alltrim(x[2]) == "JMM_PUBLIC" } )		// Posicao do campo publicação	
Local cCodPublic	:= Posicione("JM1",1,xFilial("JM1")+cCodExempl,"JM1_PUBLIC" ) 	// Cod. da publicacao relacionado a este exemplar
Local nLinha		:= oEmprestimo:nAt													// Linha da GetDados onde esta posicionado o cursor
Local nLinLoc		:= 0																// Linha onde foi encontrada a repeticao da informacao	
Local cQuery        := ""     
Local cNumPub		:= ""
Local cTipoPub		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A variavel lPassou foi criada devido a um bug na funcao de               ³
//³delecao que estah sendo chamada 2 vezes.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lPassou		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o objeto ja foi criado para entao fazer a validacao         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lPassou
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o exemplar ja foi digitado na getdados                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinLoc := aScan( aColsAux, { |x| x[nPosExempl] == cCodExempl .And. !x[Len(aHeaderAux)+1] } )
	If  nLinLoc > 0 .And. nLinha <> nLinLoc
		MsgStop( STR0044 ) //"Operação inválida. Este exemplar já foi selecionado."
		lRet  := .F.
	EndIf
	
	If lRet	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a publicacao ja foi digitada na getDados                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nLinLoc := aScan( aColsAux, { |x| x[nPosPublic] == cCodPublic  .And. x[nPosExempl] == cCodExempl .And. !x[Len(aHeaderAux)+1] } )
cNumPub := aColsAux[nLinha][nPosPublic]

DbselectArea('JM0')
DbsetOrder(1) 	    

JM0->(Dbseek(xfilial()+cNumPub))
  
cTipoPub := JM0->JM0_TPPUBL
              
    
		If cTipoPub != 'JM4'
    		nLinLoc := aScan( aColsAux, { |x| x[nPosPublic] == cCodPublic .And. !x[Len(aHeaderAux)+1] } )
			If  nLinLoc > 0 .And. nLinha <> nLinLoc		
				MsgStop( STR0045 ) //"Operação inválida. Esta publicação já foi informada."
				lRet  := .F.
			EndIf	
		Endif
	Endif
	
	If lRet .AND. cTipoPub != 'JM4'
		cQuery := "SELECT JMM_CLIENT FROM "+ RetSqlName("JMM")
		cQuery += " WHERE JMM_FILIAL = '"+ xFilial("JMM") + "' AND JMM_LOJA = '"+ M->JMM_LOJA +"'
   		cQuery += " AND JMM_DTENT = ' ' AND JMM_CLIENT = '"+ M->JMM_CLIENT +"' AND JMM_PUBLIC = '"+cCodPublic+"' AND D_E_L_E_T_ = ' '"  
   		cQuery := ChangeQuery(cQuery)
   		if select("QRTJMM") > 0                                                                                                                                 
   			QRTJMM->(dbCloseArea())
   		endif
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRTJMM",.F.,.T.)
		if !Empty(QRTJMM->JMM_CLIENT)
				MsgStop( STR0045 ) //"Operação inválida. Esta publicação já foi informada."
				lRet  := .F.
		endif 
	Endif
	
EndIf // lPassou

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a area de trabalho                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aArea )

Return lRet    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Cristina Santana Souza³ Data ³18/01/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Utilizacao de menu Funcional para o Gestão de Acervos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com as opcoes do aRotina.                             ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gaca180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef()

Local aRotina :=   {{ 	STR0001,	"AxPesqui", 	0 , 1},;	 	//"Pesquisar"
					{ 	STR0002,	"GACA180_01", 	0 , 2},;	 	//"Visualizar"
					{ 	STR0003,	"GACA180_01", 	0 , 3}}	 		//"Atendimento"

Return aRotina

                                                                              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gac180VeBlºAutor  ³Denis D. Almeida    º Data ³  04/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se pode efetuar a geração do título de Multa agluti- º±±
±±º          ³nando o valor ao valor relacionado ao total do emprestimo   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gac180VeBl(cCliente,cLoja,nValorEmp,uParam)   

local cQuery  := "" 
local cQuery2 := ""
local cAlias1 := GetNextAlias() 
local cAlias2 := GetNextAlias()
local nCount  := 0
local aArea   := GetArea() 
local aSE1 	  := StrTokArr(GetMv("MV_GACDUP"),"|")
local cPrefixo:= aSE1[1]	// Prefixo

if !empty(nValorEmp)
	//Baixa Total
	cQuery := " select * "
	cQuery += "    from "+retsqlname("SE1")+" se1 "
	cQuery += "   where se1.e1_filial='"+xfilial("SE1")+"' "
	cQuery += "     and se1. d_e_l_e_t_=' ' "
	cQuery += "     and se1.e1_cliente='"+cCliente+"' "
	cQuery += "     and se1.e1_loja='"+cLoja+"' "
	cQuery += "     and ( se1.e1_baixa <> ' ' and se1.e1_saldo = 0 ) "
	cQuery += "     and se1.e1_prefixo='"+cPrefixo+"' "	
	cQuery := ChangeQuery(cQuery)
	if select(cAlias1) > 0
		(cAlias1)->( dbCloseArea() )
	endif
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias1,.f.,.t.)
	(cAlias1)->( dbEval( {|| nCount++ } ) )
	
	if nCount > 0		
		(cAlias1)->( dbgotop() )
		if (cAlias1)->( !eof() )
			//Somente gera o título com valor da Multa sem adicionar o valor do empréstimo pois o mesmo já foi baixado
			uParam := iif(nValorEmp>=uParam,(nValorEmp-uParam),(uParam-nValorEmp))
		endif
		(cAlias1)->( dbclosearea() )	
	endif
endif
RestArea(aArea)

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAC180SXB ºAutor  ³Tatiane Maestrello  º Data ³ 21/Dez/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao do campo JMM_CLIENT que verifica se o cliente    º±±
±±º          ³ selecionado eh usuario do gac                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao de Acervos    	                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
function GAC180Fil(cCod,cLoja)

Local lRet := .T.

Dbselectarea("JMO")
JMO->(DbSetOrder(1))

If !Empty( cCod )
	lRet:= JMO->(DbSeek(Xfilial("JMO")+cCod+Iif( !Empty( cloja ),cLoja, "") ))     
EndIf

If !lRet
	MsgStop(STR0070) //"Usuário não cadastrado no GAC!"
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gac180VRenºAutor  ³Denis D. Almeida    º Data ³  13/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua somatoria para valor de Renovação do Título conforme º±±
±±º          ³Regras de Emprestimo                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Gac180VRen(dDtDevol) 
Local cTpUser 	 := ''
Local cTpPubl	 := ''
Local nValorRn   := 0 
local nValorTot  := 0
local nDiasAtras := 1  
Local aArea		 := getArea()

//na Get de Renovação                                                                           
local dDataIniEm := dDataBase
//Dias de Atraso do Emprestimo
if dDataIniEm > dDtDevol
	nDiasAtras := (dDataIniEm-dDtDevol)
endif

cTpUser := Posicione('JMO',1,xFilial('JMO')+JMM_CLIENT+JMM_LOJA,'JMO_TPUSR')   //Atencao: JOTA-EME-OH
cTpPubl := Posicione('JM0',1,xFilial('JM0')+JMM->JMM_PUBLIC,'JM0_TPPUBL')      //Atencao: JOTA-EME-ZERO

JML->(dbSeek(xFilial('JML')+cTpUser+cTpPubl))
nValorRn  := Gac180_SubT(2,JML->JML_VALOR,.t.)
//nValorTot := (nDiasAtras*nValorRn)
nValorTot := nValorRn
 
RestArea(aArea)
return nValorTot


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACA180_24ºAutor  ³Cesar A. Bianchi    º Data ³  03/19/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao do tipo TudoOK, valida as moviementacoes de exemplarº±±
±±º          ³ realizadas via rotina de Circulacoes                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
                    
Function GACA180_24() 
Local lRet 	    := .T.
Local aItensDev := {}
Local aItensRen := {}
Local nI 	    := 0
Local aButtons  := {}
Local aSays		:= {}
Local cCodCli   := ''
Local cValor 	:= '' 
Local cMulta	:= ''
Local cDesc		:= ''
Local cNumDoc	:= ''
Local cNomeCli  := ''
Local cSubtot   := ''
Local cMultaDev := ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se esta realizando mais de uma operacao ao mesmo tempo 			³
//³(devolucao e renovacao) e se os codigos de exemplares marcados sao iguais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Grava os itens marcados como devolucao no vetor aItensDev
For nI:= 1 to len(oDevolucao:aCols)
	if alltrim(oDevolucao:aCols[nI,1]) == 'LBTIK'
	 	aAdd(aItensDev,alltrim(oDevolucao:aCols[nI,2]))
	endif
Next nI
//Grava os itens marcados como renovacao no vetor aItensRen
For nI:= 1 to len(oRenovacao:aCols)
	if alltrim(oRenovacao:aCols[nI,1]) == 'LBTIK'
	 	aAdd(aItensRen,alltrim(oRenovacao:aCols[nI,2]))
	endif
Next nI 
//Faz as comparacoes e verifica se marcou o mesmo exemplar na devolucao e na renovacao
For nI := 1 to len(aItensDev)
   	if aScan(aItensRen,{|Z| Z == aItensDev[nI]}) > 0
   		lRet := .F.
   		Exit
   	 endif
Next ni

if !lRet
	Aviso(STR0042,STR0050,{STR0051}) //" Não é possível realizar a devolução e a renovação do mesmo exemplar na mesma operação"
else
	
	//Coleta dados do nome e titulo a ser gerado.
	cCodCli  := Alltrim(JMM_CLIENT)
	cNomeCli := Alltrim(M->JMM_NOME)
	cValor   := Alltrim(Transform(nTotEmp   + nTotRen   ,PesqPict('SE1','E1_VALOR')))
	cMulta 	 := Alltrim(Transform(nMultaEmp + nMultaRen ,PesqPict('SE1','E1_VALOR')))
	cDesc	 := Alltrim(Transform(nDescEmp  + nDescRen  ,PesqPict('SE1','E1_VALOR')))
	cSubTot  := Alltrim(Transform(nSubtEmp  + nSubtRen  ,PesqPict('SE1','E1_VALOR')))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exibe a tela com as informacoes do titulo a ser gerado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	if (nTotEmp   + nTotRen) >0 .or. (nMultaEmp + nMultaRen) >0	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tela caso seja geracao simples de titulo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD( aSays, STR0056) 
		AADD( aSays, STR0057 +cCodCli) 					//Cód Cliente:
	    AADD( aSays, STR0058 +cNomeCli)     		    //Nome Cliente
	    AADD( aSays, STR0054 + STR0060 +cSubTot)      	//Subtotal:
	    AADD( aSays, STR0055 + STR0060 +cMulta)      	//Multa: 
	    AADD( aSays, STR0007 + STR0060 +cDesc)   		//Descontos: 
		AADD( aSays, STR0059 + STR0060 +cValor)         //Total Titulo
		AADD(aButtons, { 21,.T.,{| | (FechaBatch() ) } } ) 
		AADD(aButtons, { 2,.T.,{|o| o:oWnd:End(),lRet:=.F. }} )       
		FormBatch( STR0061, aSays, aButtons,,250,525 )   
    endif                                                                        
    if nMultaDev - nDescDev > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso seja geracao de titulo de multa³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMultaDev := Alltrim(Transform(nMultaDev - nDescDev,PesqPict('SE1','E1_VALOR')))
		aSays:={}
		aButtons := {}
		AADD( aSays, STR0062)
		AADD( aSays, STR0063 +cMultaDev+ STR0064)
		AADD( aSays, STR0065 +cMultaDev)
		AADD( aSays, STR0066) 
		AADD(aButtons, { 21,.T.,{| | (FechaBatch() ) } } ) 
		AADD(aButtons, { 2,.T.,{|o| o:oWnd:End(),lRet:=.F. }} )       
		FormBatch( STR0061, aSays, aButtons,,250,525 ) 
	endif
endif
	
Return lRet    


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_25ºAutor  ³Cesar A. Bianchi    º Data ³  26/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula os valores para as Gets Subtotal Multa Desc. e Totalº±±
±±º          ³das guias de Emprestimo, Devolucao e Renovacao              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function gaca180_25() 
Local nSubt  := 0
Local nMulta := 0
Local nDesc  := 0
Local nPosCodMov:= 0 
Local nPosValor := 0
Local nPosMulta := 0
Local nI :=0
Local aDesconto := {}
Local nPosDelet	:= 0 
Local aArea		:= getArea()
Local lQuitado  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gets de Emprestimos									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if valtype(oEmprestimo) == 'O' 
	//Subtotal
	nPosValor := aScan(oEmprestimo:aHeader,{|x| alltrim(x[2]) =='JMM_VALOR'})
	nPosDelet := len(oEmprestimo:aCols[1])
	For nI := 1 to len(oEmprestimo:aCols)
		  if !oEmprestimo:aCols[nI,nPosDelet] //Linha nao deletada
		  	nSubt += oEmprestimo:aCols[nI,nPosValor]	
		  endif
	Next nI           
	
	//Multa
	nMulta := 0 //Recebe zero pois nao ha multa ao iniciar o emprestimo de uma publicacao
	
	//Total Geral  
	nSubtEmp := nSubt 
	nDescEmp := iif(nSubtEmp >0,nDescEmp,0)
	nTotEmp := nSubtEmp + nMultaEmp - nDescEmp	
	
	//Reinicia variaveis
	nSubt := 0
	nDesc  := 0
endif  


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gets de Devolucoes									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Valtype(oDevolucao) == 'O'
    //Subtotal e Multa
	nPosCodMov := aScan(oDevolucao:aAlter,'JMM_CODMOV')
 	nPosValor  := aScan(oDevolucao:aAlter,'JMM_VALOR')
 	nPosMulta  := aScan(oDevolucao:aAlter,'JMM_MULTA')
 	For nI := 1 to len(oDevolucao:aCols)
 	  	if oDevolucao:aCols[nI,1] == 'LBTIK'
 	  		nSubt  += oDevolucao:aCols[nI,nPosValor]
 	  		nMulta += oDevolucao:aCols[nI,nPosMulta]
 	  	endif
 	Next nI
 	
 	
	if nDescDev <= 0
		//Desconto
		nDesc  := 0
		dbSelectArea('JMM')
		JMM->(dbSetOrder(1))   //JMM_FILIAL + JMM_CODMOV + JMM_PUBLIC
		dbSelectArea('SE1')
		SE1->(dbSetOrder(1))   //E1_FILIAL + E1_PREFIXO + E1_NUM
		For nI := 1 to len(oDevolucao:aCols)
			if oDevolucao:aCols[nI,1]=='LBTIK' .and. aScan(aDesconto,oDevolucao:aCols[nI][nPosCodMov]) <= 0 .and. nDesc <=0
				aAdd(aDesconto,oDevolucao:aCols[nI][nPosCodMov])
				if JMM->(dbSeek(xFilial('JMM')+oDevolucao:aCols[nI][nPosCodMov]+oDevolucao:aCols[nI][2])) 
						if SE1->(dbSeek(xFilial('SE1')+JMM->JMM_PREFIX+JMM->JMM_NUMTIT))
							nDesc += SE1->E1_DECRESC
					    	lQuitado := iif(SE1->E1_SALDO <= 0,.T.,.F.)
					    endif
				endif
			endif 
		Next i    
		nDescDev := nDesc  
		nDescOri := nDesc
	else
		nDesc := nDescDev
	endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso subtotal seja zero, entao desconto recebe zero³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDescDev := iif(nSubtDev > 0,nDesc,0)      

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se titulo esta quitado, entao nao exibe totais nas gets de Desconto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lQuitado 
		nSubtDev := 0
		nMultaDev:= nMulta
		nDescDev := 0
		nTotDev := nSubtDev + nMultaDev - nDescDev
	else	
		//Total Geral       
		nSubtDev := nSubt 
		nMultaDev:= nMulta
		nTotDev := nSubtDev + nMultaDev - nDescDev	     
	endif
   
	
	//Reinicia Variaveis
	nSubt  := 0   
	nMulta := 0
	nDesc  :=0
	aDesconto := {}  
Endif  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gets de Renovacoes									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Valtype(oRenovacao) == 'O'
    //Subtotal e Multa
	nPosCodMov := aScan(oRenovacao:aAlter,'JMM_CODMOV')
 	nPosValor := aScan(oRenovacao:aAlter,'JMM_VALOR')
 	nPosMulta := aScan(oRenovacao:aAlter,'JMM_MULTA')
 	For nI := 1 to len(oRenovacao:aCols)
 	  	if oRenovacao:aCols[nI,1] == 'LBTIK'
 	  		nSubt  += oRenovacao:aCols[nI,nPosValor]
 	  		nMulta += oRenovacao:aCols[nI,nPosMulta]
 	  	endif
 	Next nI
		
	//Total Geral       

	nSubtRen := nSubt 
	nMultaRen:= nMulta
	nDescRen := iif(nSubtRen >0,nDescRen,0)
	nTotRen  := nSubtRen + nMultaRen - nDescRen	     
	
	//Reinicia Variaveis
	nSubt  := 0   
	nMulta := 0
	nDesc  := 0  
	aDesconto := {}
Endif  

          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa o Refresh das Gets							  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
gaca180_26()

RestArea(aArea)	                                         
Return                    



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Gaca180_26ºAutor  ³Cesar A. Bianchi    º Data ³  27/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa o refresh de todas as gets de valores              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Gestao de Acervos - Circulacoes                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gaca180_26()

//Emprestimo
oGetSubEmp:Refresh()
oGetMulEmp:Refresh()
oGetDesEmp:Refresh()
oGetTotEmp:Refresh()
//Devolucoes
oGetSubDev:Refresh()
oGetMulDev:Refresh()
oGetDesDev:Refresh()
oGetTotDev:Refresh()
//Renovacoes
oGetSubRen:Refresh()
oGetMulRen:Refresh()
oGetDesRen:Refresh()
oGetTotRen:Refresh()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACA180_27ºAutor  ³Cesar A. Bianchi    º Data ³  28/03/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza a get Total Devolucao - Somente para casos aonde   º±±
±±º          ³haja multa                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
 
Function gaca180_27()
	nTotDev := nSubtDev + nMultaDev - nDescDev
	gaca180_26()
Return 
 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACA180_28ºAutor  ³Cesar A. Bianchi    º Data ³  02/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para nao permitir a renovacao de publicacoes em     º±±
±±º          ³ casos aonde a entrega seja posterior a data limite         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Gestao de Acervos - Circulacoes                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gaca180_28()
Local lRet := .T.
Local nPosDataDev  := aScan(oDevolucao:aAlter,'JMM_DTPRDV')
Local nLinha       := oRenovacao:nAt	                     
Local lRenAtrasado := getNewPar('MV_GACREN',.T.)

if oRenovacao:aCols[nLinha,1] == 'LBNO' .AND. oDevolucao:aCols[nLinha,nPosDataDev] < dDataBase .and. !lRenAtrasado
	Aviso(STR0067,STR0068,{STR0051})   
	lRet := .F.
endif


Return lRet
                        
