#INCLUDE "GACA010.ch"
#INCLUDE "MSMGADD.CH"
#INCLUDE "Protheus.ch"
 
#DEFINE ALIAS_PUBLICACAO 	"JM1,JMD"		// Alias do Exemplar/Anexos
#DEFINE ALIAS_AUTORES 		"JM3,JM5"		// Alias que utilizam o cadastro de autores


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA010   บAutor  ณAndre Veiga         บ Data ณ  04/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCadastro de publica็๕es do acervo                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACA010
Private lExistJMV	  := TCCanOpen(RetSqlName("JMV"))                                  


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define o cabealho da tela de atualizaoes                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private cCadastro	:= STR0006 //"Cadastro de acervo"     

Private aRotina := MenuDef()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFlag para UpdGac04 (Autores em qualquer tipo de Publicacao)ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Private lRecarrega    := .F.    //Flag de controle para aCols do oGDAutor (Caso inverta tppubl de JM3 para SZ1 por exemplo, campo codigo aumenta tam)


Private lGAC010Exem   := Existblock("GAC010Exem") 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAjusta o dicionario de dados.ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSX()

mBrowse( 6, 1,22,75,"JM0" )

Return Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA010_01บAutor  ณAndre Veiga         บ Data ณ  04/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para manutencao no acervo                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACA010_01( cAlias, nReg, nOpc )
Local aSizeAut 		:= MsAdvSize()				// Variavel para montagem da tela 
Local aObjects1 	:= {}						// Variavel para montagem da tela (Folders)
Local aInfo1		:= {}						// Variavel para montagem da tela (Folders)
Local aPosObj1		:= {}						// Variavel para montagem da tela (Folders)
Local aObjects2 	:= {}						// Variavel para montagem da tela (Folders)
Local aInfo2		:= {}						// Variavel para montagem da tela (Folders)
Local oDlgAcervo								// Janela principal do cadastro de acervo
Local aAliasPubl 	:= {}						// Alias das tabelas das publicacoes
Local aFolders1		:= {}						// Titulos dos folders (oFolder1)
Local aFolders2		:= {}						// Titulos dos folders (oFolder2)
Local nPos			:= 0						// Variavel auxiliar para buscas em array
Local aCamposAlt	:= {}						// Array auxiliar com os campos que sofrerao alteracao na Getdados
Local aCamposJM0	:= {}						// 
Local nX 			:= 0						// Variavel auxiliar
Local nY	 		:= 0						// Variavel auxiliar
Local aColsAux 		:= {}						// aCols auxiliar
Local aHeaderAux 	:= {}						// aHeader auxiliar 
Local nFolderOld 	:= 1						// Variavel para controle da troca dos folders
Local cInitCpo		:= ""						// Campo de precisa de um inicializador na aCols 
Local nSaveSx8		:= GetSx8Len()				// Controle do semaforo
Local aChaveJM0		:= {}						// Campos do indice
Local cChaveJM0		:= {}						// Campos do indice
Local cAliasTrab	:= ""						// Alias auxiliar para a montagem das enchoices
Local aButtons		:= {}						// Botoes da enchoicebar
Local lAdiciona		:= .T.						// Utilizada na montagem do aHeader da pasta exemplares
Local aDados		:= {}						// Eh preenchida se tiver personalizacao na pasta exemplares

Private aRotina := MenuDef()					
Private nOpcx := nOpc
Private aPosObj2	:= {}						// Variavel para montagem da tela (Folders)
Private lConfAcervo := .F.						// Escolha do usuแrio na enchoice bar (confirma ou cancela)
Private oGDAutor								// Objeto da GetDados da aCols da tela de Autores
Private oEncPub									// Enchoice das publicacoes
Private aObjFolder	:= {}						// Array com os objetos dos folders
Private oFolder1 								// Primeiro folder (identificacao da publicacao)
Private oFolder2								// Folder das publicacoes
Private aMemos		:= {}						// Controle dos campos Memos
Private oButton01								// Controle do botao na EnchoiceBar
Private oButton02								// Controle do botao na EnchoiceBar
Private oButton03								// Controle do botao na EnchoiceBar
Private oButton04 								// Controle do botao na EnchoiceBar
Private oButton05								// Controle do botao na EnchoiceBar
Private oButton06								// Controle do botao na EnchoiceBar
Private oButton07								// Controle do botao na EnchoiceBar
Private oButton08 								// Controle do botao na EnchoiceBar
Private oButton09 								// Controle do botao na EnchoiceBar
Private nLinhas := 0							// Numero de Linhas Acols
Private lDelExe := .F.							// Faz o controle da newgetados para nใo exibir mensagens duas vezes
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Alimenta a array aMemos para o controle dos campos Memos                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aMemos, {"JM0_CODSIN", "JM0_SINTES"} )
aAdd( aMemos, {"JM0_CODOBS", "JM0_OBS   "} )
aAdd( aMemos, {"JM0_CODRES", "JM0_RESUMO"} )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Calcula as posicoes da tela // Primeira divisao - Posicao dos folders   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AADD( aObjects1, {100,50,.T.,.T.} )
AADD( aObjects1, {100,50,.T.,.T.} )

aInfo1    := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }
aPosObj1  := MsObjSize( aInfo1, aObjects1, .T. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Calcula as posicoes da tela // Segunda divisao - Posicao das enchoices  ณ
//ณ superiores                                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AADD( aObjects2, {100,100,.T.,.T.} )

aInfo2    := { aPosObj1[1][1], aPosObj1[1][2], aPosObj1[1][3], aPosObj1[1][4], 3, 3 }
aPosObj2  := MsObjSize( aInfo2, aObjects2, .T. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Tratamento das variaveis da interface                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aFolders1 	:= { STR0022 }  	// Folder principal

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Adiciona no array aAliasPubl as tabelas que serao tratadas              ณ
//ณฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤณ
//ณ Estrutura da array aAliasPubl                                           ณ
//ณ [1] - Alias                                                             ณ
//ณ [2] - (1) - Enchoice ou (2) - GetDados                                  ณ
//ณ [3] - Chave unica                                                       ณ
//ณ [4] - Chave de amarracao com a tabeja JM0 (Publicacao)                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aAliasPubl, {"JM1", 2, 1, 3 } ) 	// Exemplares
aAdd( aAliasPubl, {"JM3", 1, 1, 2 } ) 	// Livros
aAdd( aAliasPubl, {"JM4", 1, 1, 2 } ) 	// Peri๓dicos
aAdd( aAliasPubl, {"JM5", 1, 1, 3 } ) 	// Teses / Dissertacoes / Monografias
aAdd( aAliasPubl, {"JMD", 2, 1, 1 } ) 	// Anexos

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica os tipos das publicacoes que serao tratadas para o caso de     ณ
//ณ customizacoes                                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("JM2")
dbSetOrder( 1 ) 	// JM2_FILIAL + JM2_TPPUBL
dbSeek(xFilial("JM2"))
While !Eof() .And. JM2->JM2_FILIAL == xFilial("JM2")
	If !Empty(JM2->JM2_ALIAS)
		nPos := aScan( aAliasPubl, {|x| x[1] == JM2->JM2_ALIAS } )
		If nPos == 0
			aAdd( aAliasPubl, {JM2->JM2_ALIAS, 1, Val(JM2->JM2_CHAVE), Val(JM2->JM2_CHPUBL) } )
		Endif
	Endif
	dbSkip()
Enddo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Alimenta o array aFolders2 com o Label das pastas                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX2")
dbSetOrder( 1 )	// X2_CHAVE
For nX := 1 to Len( aAliasPubl )
	If dbSeek( aAliasPubl[nX][1] )
		aAdd( aFolders2, Capital(Alltrim(X2NOME())) )
	Endif
Next

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica os nomes dos folders e coloca um atalho para acessar a pasta   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aFolders2 := Gaca010_06( aFolders2 )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializacao das variaveis da Enchoice principal (JM0 - Publicacoes)   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RegToMemory( cAlias, (nOpc==3) )

dbSelectArea("SX3")
dbSetOrder( 1 ) // ARQUIVO+ORDEM
dbSeek( cAlias )
While !Eof() .And. SX3->X3_ARQUIVO == cAlias
	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		aAdd( aCamposJM0, SX3->X3_CAMPO )
	Endif
	dbSkip()
End

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializacao das variaveis dos folders de relacionamento da Publicacao ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len( aAliasPubl )
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Dah um select nas tabelas para forcar a abertura/criacao dos arquivos   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea( aAliasPubl[nX][1] )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Variaveis auxiliares para controles dos campos                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aColsAux 	:= {}
	aHeaderAux 	:= {}
	aCamposAlt	:= {}

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Trata a enchoice / aAliasPubl[nX][2]=1 - Enchoice                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If aAliasPubl[nX][2] == 1
		
		If nOpc <> 3
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Se for alteracao, posiciona as tabelas                                  ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cChaveJM0 	:= Alltrim(Posicione("SIX",1,aAliasPubl[nX][1]+Alltrim(Str(aAliasPubl[nX][3])),"SIX->CHAVE"))
			aChaveJM0	:= StrTokArr( cChaveJM0, "+" ) 
			If aAliasPubl[nX][4] <> 0
				dbSelectArea( aAliasPubl[nX][1] )
				dbSetOrder( aAliasPubl[nX][4] ) 	// Seleciona a ordem que faz a amarracao com a tabela JM0
				dbSeek( xFilial(aAliasPubl[nX][1]) + M->JM0_PUBLIC )
			Endif
		Endif

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Carrega as variaveis das enchoices                                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		RegToMemory( aAliasPubl[nX][1], (nOpc==3) )

		dbSelectArea("SX3")
		dbSetOrder( 1 ) // ARQUIVO+ORDEM
		dbSeek( aAliasPubl[nX][1] )
		While !Eof() .And. SX3->X3_ARQUIVO == aAliasPubl[nX][1]
			If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
				aAdd( aCamposAlt, SX3->X3_CAMPO )
			Endif
			dbSkip()
		End

	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Montagem da FillGetDados / aAliasPubl[nX][2]=2 - FillGetDados           ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Inicializa o aHeader                                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nOpc <> 3
			If aAliasPubl[nX][1] == "JM1"
				_aAreaJMU := GetArea()
				If ChkFile("JMU")
					If AllTrim(JM0->JM0_TPPUBL) != ""
						DbSelectArea("JMU")
						DbSetOrder(1) //Tp. Publicacao + Ordem
						If (DbSeek(xFilial("JMU") + JM0->JM0_TPPUBL))
		            		Do While !Eof() .And. JMU_TPPUBL == JM0->JM0_TPPUBL
								If JMU_USADO == "1"
									aAdd(aDados, {JMU_CAMPO, JMU_TITULO})
								EndIf
								JMU->(DbSkip())
							EndDo
						EndIf
						
						dbSelectArea("SX3")
						dbSetOrder( 2 )	// X3_CAMPO
						
						For nY := 1 To Len(aDados)
							If SX3->(dbSeek( aDados[nY][1] ))
								If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
									aAdd( aHeaderAux,{  aDados[nY][2],; //Titulo do Campo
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
														".T."})
									aAdd( aCamposAlt, SX3->X3_CAMPO )
									lAdiciona := .F.
								EndIf
							EndIf
						Next 
					EndIf
				EndIf
				RestArea(_aAreaJMU)
			EndIf
		EndIf
			
    	If lAdiciona
			dbSelectArea("SX3")
			dbSetOrder( 1 )	// X3_ARQUIVO+X3_ORDEM
			dbSeek( aAliasPubl[nX][1] )
			While !Eof() .And. SX3->X3_ARQUIVO == aAliasPubl[nX][1]
				If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
					aAdd( aHeaderAux,{	TRIM(x3titulo()),;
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
										".T."})
					aAdd( aCamposAlt, SX3->X3_CAMPO )
				EndIf
				dbSkip()
			Enddo
		Else
			lAdiciona := .T.
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Inicializa o aCols                                                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nOpc == 3
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Para inclusao cria um acols vazio                                       ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			aColsAux := Array( 1, Len(aHeaderAux)+1 )
			aColsAux[1][Len(aHeaderAux)+1] := .F.
			For nY := 1 to Len( aHeaderAux )
				If Alltrim(aHeaderAux[nY][2]) == "JMD_ANEXO"
					aColsAux[1][nY] := StrZero(1,TamSx3("JMD_ANEXO")[1],0)
				Else
					aColsAux[1][nY] := CriaVar(aHeaderAux[nY][2])
				Endif
			Next nY 
			
		Else	

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Carrega a aCols do arquivo                                              ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			cChaveJM0 	:= Alltrim(Posicione("SIX",1,aAliasPubl[nX][1]+Alltrim(Str(aAliasPubl[nX][4])),"SIX->CHAVE"))
			aChaveJM0	:= StrTokArr( cChaveJM0, "+" )
			
			aColsAux := {}
			dbSelectArea( aAliasPubl[nX][1] )
			dbSetOrder( aAliasPubl[nX][4] )	
			dbSeek( xFilial(aAliasPubl[nX][1])+M->JM0_PUBLIC )
			While !Eof() .And. &(aChaveJM0[1]+"+"+aChaveJM0[2]) == xFilial(aAliasPubl[nX][1])+M->JM0_PUBLIC
				aAdd( aColsAux, aClone(Array( Len(aHeaderAux)+1 )) )
				aColsAux[Len(aColsAux)][Len(aHeaderAux)+1] := .F.
				For nY := 1 to Len( aHeaderAux )
					If aHeaderAux[nY][10] <> "V"
						M->&(aHeaderAux[nY][2])			:= &(aAliasPubl[nX][1]+"->"+aHeaderAux[nY][2]) 	// Utilizado para a inicializacao dos campos virtuais
						aColsAux[Len(aColsAux)][nY] 	:= &(aAliasPubl[nX][1]+"->"+aHeaderAux[nY][2])
					Else
						aColsAux[Len(aColsAux)][nY] := CriaVar(aHeaderAux[nY][2])
					Endif
				Next nY
				dbSkip()
			End
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณSe for altera็ใo e os dados do exemplar e dos anexos nใo tiverem sido inclusosณ
			//ณprecisamos preparar as tabelas e os iniciadores.                              ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If Len(aColsAux) == 0
				aAdd( aColsAux, aClone(Array( Len(aHeaderAux)+1 )) )
				aColsAux[Len(aColsAux)][Len(aHeaderAux)+1] := .F.
				For nY := 1 to Len( aHeaderAux )
					If aHeaderAux[nY][10] <> "V"
						If Alltrim(aHeaderAux[nY][2]) == "JMD_ANEXO"
							aColsAux[1][nY] := StrZero(1,TamSx3("JMD_ANEXO")[1],0)
						Else							
							aColsAux[Len(aColsAux)][nY] := CriaVar(aHeaderAux[nY][2])
						EndIf							
					EndIf
				Next nY
			Endif
			
		Endif
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Estrutura da aObjFolder                                                 ณ
	//ณ [1] - Identificacao do objeto  1-Enchoice 2-Getdados                    ณ
	//ณ [2] - Objeto (enchoice ou getdados)                                     ณ
	//ณ [3] - aCols                                                             ณ
	//ณ [4] - aHeader                                                           ณ
	//ณ [5] - Campos que serao alterados na enchoice ou acols                   ณ
	//ณ [6] - Alias                                                             ณ
	//ณ [7] - Chave unica                                                       ณ
	//ณ [8] - Chave de amarracao com a tabeja JM0 (Publicacao)                  ณ
	//ณ [9] - Recno (para enchoices)                                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aAdd( aObjFolder, { aAliasPubl[nX][2],;
						"Object",;
						aClone(aColsAux),;
						aClone(aHeaderAux),;
						aClone(aCamposAlt),;
						aAliasPubl[nX][1],;
						aAliasPubl[nX][3],;
						aAliasPubl[nX][4],;
						&(aAliasPubl[nX][1]+"->(Recno())") } )

Next nX	                                                                        	   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define os botoes da EnchoiceBar                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc<>3
	aAdd(aButtons, {'BMPINCLUIR', {|| Gaca100_05(oDlgAcervo,/*cliente*/,/*loja*/,/*exemplar*/,M->JM0_PUBLIC)   }, STR0007} ) //"Visualiza Reservas"
EndIf
aAdd(aButtons, {'POSCLI', {|| If (!(M->JM0_TPPUBL $ "JM3,JM5") .AND. !lExistJMV,MsgAlert(STR0023), Gaca010_08( oDlgAcervo, nOpc ))  }, STR0013} ) //"Autores"

If ExistBlock("GA010BTN")
	aButtons:= ExecBlock( "GA010BTN",.F., .F., { aButtons, nOpc } )
EndIf
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define a interface                                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlgAcervo TITLE STR0006 + " - " + StrTran(aRotina[nOpc][1],"&","") FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] of oMainWnd PIXEL //"Cadastro de acervo"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Folder das Informacoes gerais das Publicacoes (JM0)                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oFolder1 	:= TFolder():New(aPosObj1[1][1], aPosObj1[1][2], aFolders1, {}, oDlgAcervo,,,, .T., .F., aPosObj1[1][4]-aPosObj1[1][2],aPosObj1[1][3]-aPosObj1[1][1])

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Enchoice da JM0                                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
// Msmget():New(cAlias,nReg,nOpc,aCRA,cLetras,cTexto,aACho,aPos,aCpos,nModelo,nColMens,cMensagem, cTudoOk,oWnd,lF3,lMemoria,lColumn,caTela,lNoFolder,lProperty,aField,aFolder,lCreate)
oEncPub 	:= MsMGet():New( cAlias, nReg, nOpc, , , , , aPosObj2[1], , 3, , , , oFolder1 , , .T. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Folders com os detalhes das Publicacoes                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oFolder2 := TFolder():New(aPosObj1[2][1],aPosObj1[2][2],aFolders2, Array(Len(aFolders2)),oDlgAcervo,,,, .T., .F.,aPosObj1[2][4]-aPosObj1[2][2],aPosObj1[2][3]-aPosObj1[2][1],)
oFolder2:bChange 	:= { || Gaca010_04( @nFolderOld ) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Objetos dos folders (enchoices e getdados)                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len( aObjFolder )
	If aObjFolder[nX][1] == 1
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Monta a Enchoice                                                        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cAliasTrab := aObjFolder[nX][6]
		aObjFolder[nX][2] := MsMGet():New( aObjFolder[nX][6], aObjFolder[nX][9], nOpc, , , , , {0,0,aPosObj2[1][4]-aPosObj2[1][2]-6,aPosObj2[1][3]}, , 3, , , , oFolder2:aDialogs[nX] , , .T. )
	Else
		// Verifica se precisa incluir um inicializador em alguma getdados
		If aObjFolder[nX][6] == "JMD"
			cInitCpo := "+JMD_ANEXO"
		Else
			cInitCpo := Nil
		Endif
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Monta a GetDados                                                        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aObjFolder[nX][2] := MsNewGetDados():New(0, 0, aPosObj2[1,4]-aPosObj2[1,2]-7, aPosObj2[1,3]-1, If(nOpc<>2.And.nOpc<>5,GD_INSERT+GD_UPDATE+GD_DELETE,0),'Gaca010_22()',"AllwaysTrue"/*TUDOOK*/,cInitCpo,aObjFolder[nX][5],/*freeze*/,500,/*fieldok*/,/*superdel*/,If(aObjFolder[nX][6]=="JM1","Gaca010_14()",/*delok*/),oFolder2:aDialogs[nX],aObjFolder[nX][4],aObjFolder[nX][3])
		aObjFolder[nX][2]:oBrowse:bChange := { || Gaca010_12(nOpc) }

	Endif
Next nX

nLinhas	:= Len(aObjFolder[1][2]:aCols)  //"Numero de Linhas Acols"
	
ACTIVATE MSDIALOG oDlgAcervo VALID If((nOpc==3 .Or. nOpc==4).And.lConfAcervo,Gaca010_07(nOpc),.T.) ON INIT ; 
EnchoiceBar(oDlgAcervo,{|| dbSelectArea("JM0"),lConfAcervo:=.T.,oDlgAcervo:End() },{||(lConfAcervo:=.F.,oDlgAcervo:End())},,aButtons)  //colocado a enchoicebar do padrao para a nova versao

	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se confirmou ou nao a tela de gestao do acervo                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc <> 2
	If lConfAcervo
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se existem movimenta็๕es ou reservas para a publica็ใo         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Gaca010_13(nOpc,M->JM0_PUBLIC,NIL)
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Chama a funcao de gravacao                                              ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If Gaca010_02( nOpc, aCamposJM0, nSaveSx8 )
				While (GetSx8Len() > nSaveSx8)
					ConfirmSx8()
				End
			Else
				While (GetSx8Len() > nSaveSx8)
					RollBackSx8()
				End
			Endif
		EndIf
	Else
		While (GetSx8Len() > nSaveSx8)
			RollBackSx8()
		End
	Endif
Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA010_02บAutor  ณAndre Veiga         บ Data ณ  04/12/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para gravacao dos arquivos da publicacao             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_02( nOpc, aCamposJM0, nSaveSX8 )
Local lRet 			:= .T. 						// Retorno da funcao
Local nX 			:= 0						// Variavel auxiliar para controle de laco
Local nY 			:= 0						// Variavel auxiliar para controle de laco
Local nZ 			:= 0						// Variavel auxiliar para controle de laco
Local aColsAux 		:= {}						// aCols auxiliar
Local aHeaderAux	:= {}						// aHeader auxiliar
Local aCamposAux	:= {}						// Array auxiliar com os campos a serem gravados
Local aChave		:= {}						// Campos do indice
Local cChave		:= ""						// Variavel utilizada para a busca da chave
Local lAppend		:= .F.						// Controle do append
Local aChaveJM0		:= {}						// Campos do indice
Local cChaveJM0		:= {}						// Campos do indice
Local aCamposObrig	:= {} 						// Campos obrigatorios para checagem da gravacao da aCols
Local aCamposaHeader:= {}						// Controle de gravacao
Local lGrava	 	:= .F. 						// Controle da gravacao
Local nPos			:= 0						// Variavel para controle do aScan
Local nPosCpo		:= 0						// Variavel para controle do aScan
Local cPublicacao 	:= ""						// Variavel para controle de gravacao da chave primaria do JM0
Local cMay 			:= ""						// Variavel para controle de gravacao da chave primaria do JM0
Local nTent			:= 0						// Variavel para controle de gravacao da chave primaria do JM0
Local cSeek			:= ""						// Controle na alteradao do JMR/JMS
Local cAliasAutor 	:= ""						// Controle na alteracao do JMR/JMS
Local cTipoPubl		:= ""
Local cPrefixCpo	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inclusao ou Alteracao                                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc == 3 .Or. nOpc == 4
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava a enchoice principal (JM0)                                        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JM0")
    dbSetOrder( 1 )	// FILIAL + PUBLIC
	Begin Transaction 
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se eh inclusao ou alteracao                                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nOpc == 3
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Checa se pode usar o numero que esta na variavel JM0_PUBLIC             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		// Caso o SXE e o SXF estejam corrompidos cNumOrc estava se repetindo.
		cMay := Alltrim(xFilial("JM0"))+M->JM0_PUBLIC
		FreeUsedCode()
		JM0->(dbSetOrder(1))	//JM0_FILIAL+JM0_PUBLIC
		// Se dois usuarios iniciam ao mesmo tempo a MayIUseCode impede que ambos utilizem o mesmo numero.
		nTent := 0
		While JM0->(dbSeek(xFilial("JM0")+M->JM0_PUBLIC)) .Or. !MayIUseCode(cMay)
			If ++nTent > 40
				Final(STR0010) //"Impossํvel gerar o n๚mero da publicacao correto. Arquivo SXE/SXF corrompido. Entre em contato com o administrador do sistema."
			Endif
			While (GetSX8Len() > nSaveSx8)
				ConfirmSx8()
			End
			M->JM0_PUBLIC := CriaVar("JM0_PUBLIC")
			FreeUsedCode()
			cMay := Alltrim(xFilial("JM0"))+M->JM0_PUBLIC
		End	
		RecLock("JM0",.T.)
	Else
	    lAppend := !dbSeek( xFilial("JM0")+M->JM0_PUBLIC )
	    RecLock("JM0",lAppend)
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Efetua a gravacao                                                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	FieldPut( FieldPos("JM0_FILIAL"), xFilial("JM0") )
	For nX := 1 to Len(aCamposJM0)
		If Alltrim(aCamposJM0[nX]) $ "JM0_SINTES,JM0_OBS,JM0_RESUMO"
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Grava os campos Memo                                                    ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If Alltrim(Upper(aCamposJM0[nX])) == "JM0_SINTES"
				MSMM( JM0->JM0_CODSIN,,,M->JM0_SINTES,1,,,"JM0","JM0_CODSIN")
			ElseIf Alltrim(Upper(aCamposJM0[nX])) == "JM0_OBS"
				MSMM( JM0->JM0_CODOBS,,,M->JM0_OBS,1,,,"JM0","JM0_CODOBS")
			ElseIf Alltrim(Upper(aCamposJM0[nX])) == "JM0_RESUMO"
				MSMM( JM0->JM0_CODRES,,,M->JM0_RESUMO,1,,,"JM0","JM0_CODRES")
			Endif
		Else
			FieldPut( FieldPos(aCamposJM0[nX]), &("M->"+aCamposJM0[nX]) )
		Endif
	Next nX                      
	//Grava o codigo do local de origem do usuario logado no Protheus. Como eh um campo do 
	//tipo "nao usado" nao consta na lista de campos 
	If nOpc == 3
 		If GacxGetLoc() = Nil
			GACA220()
		EndIf	
			
		JM0->JM0_LOCACE := GacxGetLoc() //cLocalLog
	EndIf
	
	MsUnlock()
	
	End Transaction

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava os dados dos folder dos detalhes das publicacoes                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nX := 1 to Len( aObjFolder )
		If aObjFolder[nX][6] $ ALIAS_PUBLICACAO+","+M->JM0_TPPUBL

			If aObjFolder[nX][1] == 1 // Enchoice
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Campos que serao tratados na alteracao                                  ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				aCamposAux := aObjFolder[nX][5]
				                                        
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Verifica se e inclusao ou alteracao                                     ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If nOpc == 4
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Pega no JM2 qual a chave devera ser utilizada para busca no arquivo     ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					dbSelectArea("JM2")
					If dbSeek(xFilial("JM2")+aObjFolder[nX][6])
						cChave := JM2->JM2_CHAVE
					Else
						cChave := "1"
					Endif
				
					&(aObjFolder[nX][6]+"->(dbSetOrder("+cChave+"))")
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Pega a chave primaria do arquivo no SIX                                 ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					dbSelectArea("SIX")
					If dbSeek( aObjFolder[nX][6]+cChave )
						aChave := StrTokArr(Alltrim(SIX->CHAVE),"+")
						cChave := xFilial(aObjFolder[nX][6])
						For nY := 2 to Len(aChave)
							cChave += &("M->"+aChave[nY])
						Next nY
						dbSelectArea( aObjFolder[nX][6] )
						lAppend := !dbSeek( cChave )
					Else
						lAppend := .T.
					Endif 
				Endif
				          
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Verifica se e inclusao ou alteracao                                     ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If nOpc == 3 .Or. lAppend
					RecLock( aObjFolder[nX][6], .T. )
				Else
					RecLock( aObjFolder[nX][6], .F. )
				Endif

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Faz a gravacao dos arquivos                                             ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	  		  	cAliasAutor	:= M->JM0_TPPUBL	 
	
			   	DbSelectArea("SX3") 
    			dbSetOrder(2)
		
		
				If	dbSeek(cAliasAutor+"_FILIAL")
    				lTrata := .F.
		       	ELSE
					lTrata := .T.
				EndIf 
		
		   	
	   	
	   			If	!lTrata   	   	
	   				dbSelectArea( aObjFolder[nX][6] )
					
					For nY := 1 to Len(aCamposAux)
						FieldPut( FieldPos(aCamposAux[nY]), &("M->"+aCamposAux[nY]) )
					Next nY      
					
					FieldPut( FieldPos(aObjFolder[nX][6]+"_FILIAL"), xFilial(aObjFolder[nX][6]) )
					FieldPut( FieldPos(aObjFolder[nX][6]+"_PUBLIC"), M->JM0_PUBLIC )

				Else
							
					dbSelectArea( aObjFolder[nX][6] )
					
					For nY := 1 to Len(aCamposAux)
					   	FieldPut( FieldPos(aCamposAux[nY]), &("M->"+aCamposAux[nY]) )
					Next nY  
					
					FieldPut( FieldPos(substr(aObjFolder[nX][6],2,2)+"_FILIAL"), xFilial(aObjFolder[nX][6]) )
					FieldPut( FieldPos(substr(aObjFolder[nX][6],2,2)+"_PUBLIC"), M->JM0_PUBLIC )
					    		
				EndIf  
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Desbloqueia os registros                                                ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
				MsUnlock()
				
			ElseIf aObjFolder[nX][1] == 2 // GetDados
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Se for alteracao, faz a delecao para depois gravar os arquivos          ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
				If nOpc == 4
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Pega no JM2 qual a chave devera ser utilizada para busca no arquivo     ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					cChaveJM0 	:= Alltrim(Posicione("SIX",1,aObjFolder[nX][6]+Alltrim(Str(aObjFolder[nX][8])),"SIX->CHAVE"))
					aChaveJM0	:= StrTokArr( cChaveJM0, "+" )
				
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Posiciona o arquivo                                                     ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
					dbSelectArea( aObjFolder[nX][6] )
					dbSetOrder( aObjFolder[nX][8] )
					dbSeek( xFilial(aObjFolder[nX][6]) + M->JM0_PUBLIC )
					While !Eof() .And. &(aChaveJM0[1]+"+"+aChaveJM0[2]) == xFilial(aObjFolder[nX][6])+M->JM0_PUBLIC
						RecLock( aObjFolder[nX][6], .F. )
						dbDelete()
						MsUnlock()
						dbSkip()
					Enddo
				Endif
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Faz a gravacao do conteudo da GetDados                                  ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				aHeaderAux 	:= aClone(aObjFolder[nX][2]:aHeader)
				aColsAux 	:= aClone(aObjFolder[nX][2]:aCols)
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Campos que deverao ser checados na gravacao da aCols (se estiverem em   ณ
				//ณ branco a linha nao sera gravada)                                        ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				aCamposObrig := {}
				aAdd( aCamposObrig, { "JMD", "JMD_ANEXO+JMD_DESCRI" } )
				If lGAC010Exem
					aAdd( aCamposObrig, { "JM1", "JM1_TOMBO+JM1_CHAMAD" } )				
				Else
					aAdd( aCamposObrig, { "JM1", "JM1_EXEMPL+JM1_TOMBO+JM1_CHAMAD" } )
				EndIf	
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Faz o loop no aCols                                                     ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				For nY := 1 to Len( aColsAux )
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Checa os campos que precisam estar preenchidos para incluir a aCols     ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				                 
					lGrava := .T.
					nPos := aScan(aCamposObrig, { |x| x[1] == aObjFolder[nX][6] })
					If nPos > 0
						aCamposaHeader := StrTokArr(aCamposObrig[nPos][2],"+")
						For nZ := 1 to Len(aCamposaHeader)
							nPosCpo := aScan( aObjFolder[nX][4], { |x| Alltrim(Upper(x[2])) == Alltrim(Upper(aCamposaHeader[nZ])) } )
							If nPosCpo > 0 .And. Empty(aColsAux[nY][nPosCpo])
								lGrava := .F.
								Exit
							Endif
						Next
					Endif
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Faz a gravacao do conteudo da GetDados                                  ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If lGrava
						If !aColsAux[nY][Len(aColsAux[nY])]  //Verifica se a linha nao estah deletada
							dbSelectArea( aObjFolder[nX][6] )
							RecLock( aObjFolder[nX][6], .T. )
							For nZ := 1 to Len(aHeaderAux)
								If aHeaderAux[nZ][10] <> "V" 
									If lGAC010Exem .and. aHeaderAux[nZ][2] == "JM1_EXEMPL"   
										FieldPut( FieldPos(aHeaderAux[nZ][2]), Execblock("GAC010Exem", .F., .F., {aColsAux,nY,aHeaderAux}) )										
									Else
										FieldPut( FieldPos(aHeaderAux[nZ][2]), aColsAux[nY][nZ] )
									EndIf	
								Endif
							Next nZ
							FieldPut( FieldPos(aObjFolder[nX][6]+"_FILIAL"), xFilial(aObjFolder[nX][6]) )
							FieldPut( FieldPos(aObjFolder[nX][6]+"_PUBLIC"), M->JM0_PUBLIC )
							MsUnlock()
						Endif
					Endif
				Next nY
				
			Endif	

		Endif
	Next nX	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Trata a gravacao da tabela de amarracao do Livro x Autores e Teses x    ณ
	//ณ Autores                                                                 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If  ValType(oGDAutor) == "O"                     
		If nOpc == 4
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Se for alteracao trata os registros para ver se eh preciso deletar algumณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If M->JM0_TPPUBL == "JM3"
				cAliasAutor := "JMR"
				cSeek 		:= xFilial("JMR")+M->JM3_LIVRO
				cChave 		:= "JMR->JMR_FILIAL+JMR->JMR_LIVRO"
			ElseIf M->JM0_TPPUBL == "JM5"
				cAliasAutor := "JMS"
				cSeek		:= xFilial("JMS")+M->JM5_DOCUM
				cChave 		:= "JMS->JMS_FILIAL+JMS->JMS_DOCUM"
		    Elseif lExistJMV 
			    //lTrata = Flag para tratativa de campos com alias de tamanho 3 (xxx_campo) e tamanho 2 (xx_campo)
			    dbSelectArea("SX3") 
    			SX3->(dbSetOrder(2))	
				cPrefixCpo := Iif(dbSeek(M->JM0_TPPUBL+"_FILIAL"),M->JM0_TPPUBL,substr(M->JM0_TPPUBL,2,2))

			    cAliasAutor := "JMV"
				cTipoPubl := M->JM0_TPPUBL
			 	cChave := "JMV->JMV_FILIAL+JMV->JMV_PUBLIC"
			 	cSeek := xFilial(cTipoPubl)+&(cTipoPubl+'->'+cPrefixCpo+'_PUBLIC')
			Endif

			dbSelectArea( cAliasAutor )
			dbSetOrder(1) 	// FILIAL + (LIVRO ou DOCUM) + AUTOR		
			if dbSeek(cSeek)
				While !Eof() .And. &(cChave) == cSeek
					RecLock(cAliasAutor,.F.)
					dbDelete()
					MsUnlock()
					dbSkip()
				End
			endif 	
		Endif
				
		If nOpc == 3 .Or. nOpc == 4
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Faz a gravacao da amarracao Livros x Autores                            ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
			If M->JM0_TPPUBL == "JM3"
				cAliasAutor := "JMR"
				cSeek 		:= xFilial("JMR")+M->JM3_LIVRO
				cChave 		:= "JMR->JMR_FILIAL+JMR->JMR_LIVRO"
			ElseIf M->JM0_TPPUBL == "JM5"
				cAliasAutor := "JMS"
				cSeek		:= xFilial("JMS")+M->JM5_DOCUM
				cChave 		:= "JMS->JMS_FILIAL+JMS->JMS_DOCUM"
			Elseif lExistJMV 
			    //lTrata = Flag para tratativa de campos com alias de tamanho 3 (xxx_campo) e tamanho 2 (xx_campo)
			    dbSelectArea("SX3") 
    			SX3->(dbSetOrder(2))	
				cPrefixCpo := Iif(dbSeek(M->JM0_TPPUBL+"_FILIAL"),M->JM0_TPPUBL,substr(M->JM0_TPPUBL,2,2))
			
			    cAliasAutor := "JMV"
				cTipoPubl := M->JM0_TPPUBL
			 	cSeek := xFilial(cTipoPubl)+&(cTipoPubl+'->'+cPrefixCpo+'_PUBLIC')+"001" //Filial +
				cChave := "JMV->JMV_FILIAL+JMV->JMV_PUBLIC"
			Endif
			
			dbSelectArea( cAliasAutor )
			dbSetOrder(1)
			For nX := 1 to Len( oGDAutor:aCols )
				If !oGDAutor:aCols[nX][Len(oGDAutor:aHeader)+1]
					RecLock(cAliasAutor,.T.)
			                        
			  		FieldPut( FieldPos(cAliasAutor + "_FILIAL"), xFilial(cAliasAutor) )
					For nY := 1 to Len( oGDAutor:aHeader )
						If oGDAutor:aHeader[nY][10] <> "V" .and. !oGDAutor:aCols[nX][Len(oGDAutor:aHeader)+1] //Campo nao virtual e linha nao deletada
							FieldPut( FieldPos(oGDAutor:aHeader[nY][2]), oGDAutor:aCols[nX][nY] )
						Endif
					Next nY
					MsUnlock()
				Endif
			Next nX
		Endif
	Endif	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Exclusao                                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ElseIf nOpc == 5

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Faz a delecao da amarracao Livro x Autores                              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If M->JM0_TPPUBL == "JM3"
		cAliasAutor := "JMR"
		cSeek 		:= xFilial("JMR")+M->JM3_LIVRO
		cChave 		:= "JMR->JMR_FILIAL+JMR->JMR_LIVRO"
	ElseIf M->JM0_TPPUBL == "JM5"
		cAliasAutor := "JMS"
		cSeek		:= xFilial("JMS")+M->JM5_DOCUM
		cChave 		:= "JMS->JMS_FILIAL+JMS->JMS_DOCUM"
	Elseif lExistJMV 
	    //lTrata = Flag para tratativa de campos com alias de tamanho 3 (xxx_campo) e tamanho 2 (xx_campo)
		dbSelectArea("SX3") 
    	SX3->(dbSetOrder(2))	
		cPrefixCpo := Iif(dbSeek(M->JM0_TPPUBL+"_FILIAL"),M->JM0_TPPUBL,substr(M->JM0_TPPUBL,2,2))
	    
	    cAliasAutor := "JMV"
		cTipoPubl := M->JM0_TPPUBL
		cSeek := xFilial(cTipoPubl)+&(cTipoPubl+'->'+cPrefixCpo+'_PUBLIC')
		cChave := "JMV->JMV_FILIAL+JMV->JMV_PUBLIC"

	
		DbSelectArea("SX3") 
    	dbSetOrder(2)
		
		
		If	dbSeek(cAliasAutor+"_FILIAL")
    		lTrata := .F.
       	ELSE
			lTrata := .T.
		EndIf 
		
		   	
	   	
	   	If	!lTrata   	   	
	   		cChave 		:= cAliasAutor+"->"+cAliasAutor+"_FILIAL+"+cAliasAutor+"->"+cAliasAutor+"_PUBLIC"
		Else
			cChave 		:= cAliasAutor+"->"+substr(cAliasAutor,2,3)+"_FILIAL+"+cAliasAutor+"->"+substr(cAliasAutor,2,3)+"_PUBLIC"		
		EndIf
	Endif			   
    

	If !Empty(cAliasAutor)
	
		dbSelectArea( cAliasAutor )
		dbSetOrder(1) 	// FILIAL + (LIVRO ou DOCUM) + AUTOR		
		dbSeek( cSeek )
		While !Eof() .And. &(cChave) == cSeek
			RecLock(cAliasAutor,.F.)
			dbDelete()
			MsUnlock()
			dbSkip()
		End
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Exclusao das tabelas Filho / Varre os folders                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nX := 1 to Len(aObjFolder)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Pega no JM2 qual a chave devera ser utilizada para busca no arquivo     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cChaveJM0 	:= Alltrim(Posicione("SIX",1,aObjFolder[nX][6]+Alltrim(Str(aObjFolder[nX][8])),"SIX->CHAVE"))
		aChaveJM0	:= StrTokArr( cChaveJM0, "+" )
	
		dbSelectArea( aObjFolder[nX][6] )
		dbSetOrder( aObjFolder[nX][8] ) 	// Seleciona a ordem que faz a amarracao com a tabela JM0
		dbSeek( xFilial(aObjFolder[nX][6]) + M->JM0_PUBLIC )
		While !Eof() .And. &(aChaveJM0[1]+"+"+aChaveJM0[2]) == xFilial(aObjFolder[nX][6])+M->JM0_PUBLIC
			RecLock( aObjFolder[nX][6], .F. )
			dbDelete()
			MsUnlock()
			dbSkip()
		Enddo
			
	Next nX
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Exclusao do JM0 (tabela Pai)                                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JM0")
	RecLock("JM0",.F.)
	dbDelete()
	MsUnlock()

Endif


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_04บAutor  ณAndre Veiga         บ Data ณ  15/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao chamada do bloco de codigo bChange                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_04( nFolderOld )

Local cAlias := ALIAS_PUBLICACAO

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Nao permite acessar um folder que nao esteja ligado ao tipo da publica- ณ
//ณ cao selecionada no campo JM0_TPPUBL                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !( aObjFolder[oFolder2:nOption][6] $ cAlias+","+M->JM0_TPPUBL )

	MsgStop(STR0011 + STR0012 + " (" + Alltrim(Capital(M->JM0_TPDESC)) + ")") //"Esta pasta nใo cont้m informa็๕es relacionadas com o tipo de publica็ใo selecionada no campo "###" Tipo Public."
	oFolder2:SetOption( nFolderOld )
	oFolder2:Refresh()	

Else

	nFolderOld := oFolder2:nOption

Endif

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_05บAutor  ณAndre Veiga         บ Data ณ  15/01/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para visualizacao da publicacao                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณConsulta analitica SXB - Tipo 8                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_05( nReg )
Local lIncluiOld	:= Inclui
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Chama a funcao de visualizacao do cadastro da publicacao                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Inclui := .F. // Define o valor da lInclui como .F. para a correta visualizacao da publicacao
Gaca010_01( "JM0", nReg, 2 )
Inclui := lIncluiOld  // Volta o valor original da lInclui

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_06บAutor  ณAndre Veiga         บ Data ณ  05/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para colocar um atalho nos nomes dos folders         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGaca010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Gaca010_06( aFolders2 )
Local nX 		:= 0
Local nY 		:= 0
Local lOk		:= .F.
Local cStrings	:= ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Percorre os folders para colocar um atalho (&)                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len( aFolders2 )
	lOk := .F.
	nY 	:= 1
	While nY <= Len(aFolders2[nX]) .And. !lOk
		If !(Upper(Substr(aFolders2[nX],nY,1)) $ cStrings)
			cStrings 		:= cStrings + Upper(Substr(aFolders2[nX],nY,1))
			aFolders2[nX] 	:= Substr(aFolders2[nX],1,nY-1)+"&"+Substr(aFolders2[nX],nY)
			lOk 			:= .T.
		Endif
		nY++
	End
Next nX

Return aFolders2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_07บAutor  ณAndre Veiga         บ Data ณ  05/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao dos campos obrigatorios                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGaca010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Gaca010_07( nOpc )
Local lRet		:= .T.								// Retorno da funcao
Local nX		:= 1								// Controle do loop
	                               
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valida o folder principal (JM0)                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lRet := Obrigatorio(oEncPub:aGets,oEncPub:aTela)
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Percorre os folders e faz as validacoes                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While nX <= Len(aObjFolder) .And. lRet
	If aObjFolder[nX][6] $ ALIAS_PUBLICACAO+","+M->JM0_TPPUBL
		If aObjFolder[nX][1] == 1 	// Enchoice
			lRet := Obrigatorio(aObjFolder[nX][2]:aGets,aObjFolder[nX][2]:aTela)
		Endif
	Endif
	nX++
End	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExecuta a validacao da linha/get de exemplaresณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRet .and. (nOpcx == 4 .or. nOpcx == 3)
 	lRet := gaca010_22()
endif
	
Return lRet                                                        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_08บAutor  ณAndre Veiga         บ Data ณ  19/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณManutencao dos autores para quando o tipo da publicacao     บฑฑ
ฑฑบ          ณfor livros                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_08( oDlgAcervo, nOpc )
Local aSizeAut 		:= {}						// Variavel para montagem da tela 
Local nTamWinCol	:= oMainWnd:nRight-(oMainWnd:nRight/4)		// Tamanho da tela em colunas 
Local nTamWinLin	:= oMainWnd:nBottom-(oMainWnd:nBottom/2)	// Tamanho da tela em linhas
Local aObjects1 	:= {}						// Variavel para montagem da tela (Folders)
Local aInfo1		:= {}						// Variavel para montagem da tela (Folders)
Local aPosObj1		:= {}						// Variavel para montagem da tela (Folders)
Local aCamposGetD	:= {}						// Campos que serao tratados na GetDados
Local aHeaderAux	:= {}						// aHeader Auxiliar
Local aColsAux		:= {}						// aCols Auxiliar
Local nX			:= 0						// Controle de loop
Local oDlgAutores								// Objeto da MSDialog
Local lConfirma 	:= .F.						// Controle da confirmacao ou cancelamento na enchoicebar
Local cSeek 		:= "" 						// Busca no do alias corrente
Local cSeekComp		:= "" 						// Busca no do alias corrente
Local cChave 		:= "" 						// Busca no do alias corrente
Local cAliasAutores	:= ""						// Alias do arquivo de autores
Local cTipoPubl     := ""                   
Local cPrefixCpo	:= ""


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCheca se o campo tipo de publica็ใo ja foi alimentadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if empty(alltrim(M->JM0_TPPUBL)) .and. lExistJMV
   	msgAlert(STR0029) //'Aten็ใo. Nenhum Tipo de Publica็ใo foi informado. Selecione um tipo de publicacao vแlido antes de prosseguir com o cadastro de autores') 
   	Return(.F.)
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Checa se a publicacao precisa informar autores                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If M->JM0_TPPUBL == "JM3"  		// Livros
	cAliasAutores := "JMR"
	cInitCpo := "+JMR_ITEM"
ElseIf M->JM0_TPPUBL == "JM5"	// Teses/Dissertacoes/Monografias
	cAliasAutores := "JMS" 
	cInitCpo := "+JMS_ITEM"
Elseif lExistJMV
	cAliasAutores := "JMV" 
	cInitCpo := "+JMV_ITEM"
Else
	cAliasAutores := ""
Endif

If Empty(cAliasAutores)
	MsgStop(STR0023)
	Return Nil
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define a variavel com as dimensoes da tela                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSizeAut := {0, 12, (nTamWinCol/2)+3, (nTamWinLin)/2, nTamWinCol, nTamWinLin, 0}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Calcula as posicoes dos objetos na tela                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AADD( aObjects1, {100,100,.T.,.T.} )

aInfo1    := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }
aPosObj1  := MsObjSize( aInfo1, aObjects1, .T. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializacao das variaveis da GetDados                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa o aHeader                                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SX3->(dbSetOrder( 1 ))	// X3_ARQUIVO+X3_ORDEM
SX3->(dbSeek( cAliasAutores ))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == cAliasAutores
	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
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
							"(SX3->X3_VISUAL<>'V')"	})
						
		aAdd( aCamposGetD, SX3->X3_CAMPO )
	Endif			
	SX3->(dbSkip())
Enddo			

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa o aCols                                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc <> 3
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica no objeto oGDAutor se jah foram informados ou se eh a 1a vez   ณ
	//ณ a entrar na tela                                                        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If ValType(oGDAutor) <> "O" .Or. Empty(oGDAutor:aCols)
		dbSelectArea( cAliasAutores )
		dbSetOrder( 1 )
		If cAliasAutores == "JMR"
			If JMR->( FieldPos("JMR_ITEM") > 0 )
 				cSeek := xFilial("JMR")+M->JM3_LIVRO+"001" //Filial + Livro + Item
 				cSeekComp := xFilial("JMR")+M->JM3_LIVRO //Filial + Livro
				cChave := "JMR->JMR_FILIAL+JMR->JMR_LIVRO"
				dbSetOrder(2)
        	Else 
				cSeek := xFilial("JMR")+M->JM3_LIVRO
				cChave := "JMR->JMR_FILIAL+JMR->JMR_LIVRO"
			EndIf
		ElseIf cAliasAutores == "JMS"
			If JMS->( FieldPos("JMS_ITEM") > 0 )
 				cSeek := xFilial("JMS")+M->JM5_DOCUM+"001" //Filial + Livro
				cSeekComp := xFilial("JMS")+M->JM5_DOCUM
				cChave := "JMS->JMS_FILIAL+JMS->JMS_DOCUM"
				dbSetOrder(2)
			Else
 				cSeek := xFilial("JMS")+M->JM5_DOCUM+"001" //Filial + Livro
				cChave := "JMS->JMS_FILIAL+JMS->JMS_DOCUM"
			EndIf
		Elseif lExistJMV
			 	//lTrata = Flag para tratativa de campos com alias de tamanho 3 (xxx_campo) e tamanho 2 (xx_campo)
			    dbSelectArea("SX3") 
    			SX3->(dbSetOrder(2))	
				cPrefixCpo := Iif(dbSeek(M->JM0_TPPUBL+"_FILIAL"),M->JM0_TPPUBL,substr(M->JM0_TPPUBL,2,2))
				
			 	dbSelectArea('JMV')
			 	dbSetOrder(1)
			 	cTipoPubl := M->JM0_TPPUBL
			 	//cSeek     := xFilial("JMV")+&(cAliasAutores+'->'+cAliasAutores+'_PUBLIC')+"001" //Filial + Livro
				//cSeekComp := xFilial("JMV")+&(cAliasAutores+'->'+cAliasAutores+'_PUBLIC')
				cSeek := xFilial("JMV")+&('M->'+cPrefixCpo+'_PUBLIC')+"001" //Filial + Livro
				cSeekComp:= xFilial("JMV")+&('M->'+cPrefixCpo+'_PUBLIC')
				cChave := "JMV->JMV_FILIAL+JMV->JMV_PUBLIC"
		Endif                                             
		
		
		dbSeek( cSeek )
		If Len(cSeekComp) > 0 
			cSeek := cSeekComp
		EndIf   
		
		While !Eof() .And. &(cChave) == cSeek
		    aAdd( aColsAux, Array( Len(aHeaderAux)+1 ) )
		    For nX := 1 to Len( aHeaderAux ) 
		    	If aHeaderAux[nX][10] == "V"
		    		aColsAux[Len(aColsAux)][nX] 	:= CriaVar(aHeaderAux[nX][2])
		    	Else
		    		M->&(aHeaderAux[nX][2]) 		:= FieldGet( FieldPos(aHeaderAux[nX][2]) )
		    		aColsAux[Len(aColsAux)][nX] 	:= FieldGet( FieldPos(aHeaderAux[nX][2]) )
				Endif
		    Next nX
		    aColsAux[Len(aColsAux)][Len(aHeaderAux)+1] := .F.
			dbSkip()
		EndDo
	Else
		aColsAux := aClone(oGDAutor:aCols)
	Endif
Endif

if Valtype(oGDAutor) <> "U" .and. len(oGDAutor:aCols) > 0
	aColsAux := aClone(oGDAutor:aCols)	
endif

If nOpc == 3 .and. Empty( aColsAux ) 
	If ValType(oGDAutor) <> "O" .Or. Empty(oGDAutor:aCols) .or. lRecarrega
		aColsAux := Array( 1, Len(aHeaderAux)+1 )
		aColsAux[1][Len(aHeaderAux)+1] := .F.
		For nX := 1 to Len( aHeaderAux )
			M->&(aHeaderAux[nX][2]) 	:= CriaVar(aHeaderAux[nX][2])
			If AllTrim(aHeaderAux[nX][2]) == "JMR_ITEM" .Or. AllTrim(aHeaderAux[nX][2]) == "JMS_ITEM" .Or. AllTrim(aHeaderAux[nX][2]) == "JMV_ITEM"
				aColsAux[1][nX] 			:= StrZero(1, 3)
			Else
				aColsAux[1][nX] 			:= CriaVar(aHeaderAux[nX][2])
			EndIf
		Next nX 
		lRecarrega := .T.
	Else
		aColsAux := aClone(oGDAutor:aCols)
	EndIf
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define a interface com o usuario                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlgAutores TITLE STR0013 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] of oDlgAcervo PIXEL //"Autores"

// MsNewGetDados():New(nTop,nLeft,nBottom,nRight,nStyle,uLinhaOk,uTudoOk,cIniCpos,aAlter,nFreeze,nMax,cFieldOk,uSuperDel,uDelOk,oWnd,aParHeader,aParCols,uChange)
oGDAutor := MsNewGetDados():New(aPosObj1[1,1], aPosObj1[1,2], aPosObj1[1,3], aPosObj1[1,4], If(nOpc==2.Or.nOpc==5,0,GD_INSERT+GD_UPDATE+GD_DELETE),"Gaca010_09"/*linok*/,"Gaca010_19"/*tudok*/,/*"+JMR_ITEM"*/cInitCpo,aCamposGetD,/*freeze*/,500,/*fieldok*/,/*superdel*/,"Gaca010_16"/*delok*/,oDlgAutores,aHeaderAux,aColsAux)
oGDAutor:Refresh()	
ACTIVATE MSDIALOG oDlgAutores CENTERED ON INIT (EnchoiceBar(oDlgAutores,{||(Iif(Gaca010_19().and. Gaca010_20(),(lConfirma:=.T.,oDlgAutores:End()),lConfirma:=.F.))},{||(lConfirma:=.F.,oDlgAutores:End())}))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se o usuario cancelar a tela, volta ao valores iniciais da aCols        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lConfirma
	oGDAutor:aCols := aClone(aColsAux)
Else
	oGDAutor:aCols := GACAPack(oGDAutor:aCols, .T.)
	M->JM0_CUTTER := Gaca010_15()
Endif

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_09บAutor  ณAndre Veiga         บ Data ณ  21/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao chamada na LinOk da amarracao Livros x Autores       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_09()
Local lRet		:= .T.
Local nPosAutor := aScan( oGDAutor:aHeader, { |x| Alltrim(Substr(x[2],4)) == "_AUTOR" } )
Local nLinha 	:= oGDAutor:nAt

If Empty(oGDAutor:aCols[nLinha][nPosAutor])
	lRet := .F.
	MsgStop(STR0014) //"Falta informar o Autor."
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_10บAutor  ณAndre Veiga         บ Data ณ  25/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMonta a EnchoiceBar da tela de acervos                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_10( oDlgAcervo, nOpc, bOk, bCancel, aButtons )
Local oBar	

Default aButtons 	:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define a barra de botoes                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlgAcervo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Definicao dos botoes default do sistema                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE BUTTON RESOURCE "S4WB008N" OF oBar GROUP  ACTION Calculadora() 	PROMPT 	STR0021 TOOLTIP STR0018 //"Calc" ## "Calculadora"
DEFINE BUTTON RESOURCE "S4WB010N" OF oBar GROUP  ACTION OurSpool() 		TOOLTIP STR0019 //"Spool"
DEFINE BUTTON RESOURCE "S4WB016N" OF oBar GROUP  ACTION HelProg() 		TOOLTIP STR0020 //"Ajuda"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Definicao dos botoes vindos da aButtons                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Botao de consulta das RESERVAS                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE BUTTON oButton03 RESOURCE aButtons[1][1] OF oBar ACTION Eval(aButtons[1][2]) PROMPT STR0017 TOOLTIP aButtons[1][3] //Reservas
If nOpc == 3
	oButton03:Disable()
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Botao AUTORES                                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE BUTTON oButton04 RESOURCE aButtons[2][1] OF oBar ACTION Eval(aButtons[2][2]) PROMPT aButtons[2][3] TOOLTIP aButtons[2][3]
If !(M->JM0_TPPUBL $ "JM3,JM5") .AND. !lExistJMV
	oButton04:Disable()
Endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Botoes de Usuarios                                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Len(aButtons) >=3
	DEFINE BUTTON oButton05 RESOURCE aButtons[3][1] OF oBar ACTION Eval(aButtons[3][2]) PROMPT aButtons[3][3] TOOLTIP aButtons[3][3]
EndIf
If Len(aButtons) >=4
	DEFINE BUTTON oButton06 RESOURCE aButtons[4][1] OF oBar ACTION Eval(aButtons[4][2]) PROMPT aButtons[4][3] TOOLTIP aButtons[4][4]
EndIf
If Len(aButtons) >=5
	DEFINE BUTTON oButton07 RESOURCE aButtons[5][1] OF oBar ACTION Eval(aButtons[5][2]) PROMPT aButtons[5][3] TOOLTIP aButtons[5][4]
EndIf
If Len(aButtons) >=6
	DEFINE BUTTON oButton08 RESOURCE aButtons[6][1] OF oBar ACTION Eval(aButtons[6][2]) PROMPT aButtons[6][3] TOOLTIP aButtons[6][4]
EndIf
If Len(aButtons) >=7
	DEFINE BUTTON oButton09 RESOURCE aButtons[7][1] OF oBar ACTION Eval(aButtons[7][2]) PROMPT aButtons[7][3] TOOLTIP aButtons[7][4]
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define o botao OK                                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE BUTTON oButton01 RESOURCE "OK" OF oBar GROUP ACTION (Eval(bOk)) TOOLTIP STR0015	//"Ok - <Ctrl-O>"
SetKEY(15,oButton01:bAction)
oDlgAcervo:bSet15 := oButton01:bAction

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define o botao Cancela                                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE BUTTON oButton02 RESOURCE "CANCEL" OF oBar ACTION (Eval(bCancel)) TOOLTIP STR0016	//"Cancelar - <Ctrl-X>"
SetKEY(24,oButton02:bAction)
oDlgAcervo:bSet24 := oButton02:bAction

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_11บAutor  ณAndre Veiga         บ Data ณ  25/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se eh para habilitar ou desabilitar o botao da     บฑฑ
ฑฑบ          ณenchoice bar que chama o cadastro de autores dependendo     บฑฑ
ฑฑบ          ณdo tipo da publicacao escolhida.                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณlExp1 := Gaca010_11( cExp2 )                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณlExp1 - Logico. Valida ou nao a digitacao do campo          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณcExp2 - Tipo da publicacao                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณVerifica se o tipo da publicacao eh JM3-Livros ou JM5-Teses/บฑฑ
ฑฑบ          ณDissertacoes/Monografias para entao habilitar o botao do    บฑฑ
ฑฑบ          ณcadastro de autores                                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010 / Valid do campo JM0_TPPUBL                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_11( cTpPubl )
Default cTpPubl := ""				// Tipo 
/*
if lExistJMV 
	oButton04:Enable()
ElseIf cTpPubl $ ALIAS_AUTORES
	oButton04:Enable()
Else
	oButton04:Disable()
Endif
*/
If TCCanOpen(RetSQLName("JMU"))
	Gaca010_17( cTpPubl ) //Funcao para alinhar GetDados dos Exemplares conforme configuracao previa
EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_12บAutor  ณFlavia Monzano      บ Data ณ 01/04/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณControla a numeracao dos codigos dos exemplares.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_12(nOpc)
Local nPosDtAqui := Ascan( aObjFolder[1][2]:aHeader , {|x| x[2] == "JM1_DTAQUI" } )                                
Local nPosExempl := Ascan( aObjFolder[1][2]:aHeader , {|x| x[2] == "JM1_EXEMPL" } )                                
                                
If Len(aObjFolder[1][2]:aCols) > nLinhas 
    nLinhas := Len(aObjFolder[1][2]:aCols)     
    If lGAC010Exem 
    	aObjFolder[1][2]:aCols[nLinhas][nPosExempl] := ""
    Else
	   	aObjFolder[1][2]:aCols[nLinhas][nPosExempl] := GetSxeNum("JM1","JM1_EXEMPL")  
    EndIf
    aObjFolder[1][2]:Refresh()
Else       
	If Len(aObjFolder[1][2]:aCols) < nLinhas
		RollBackSX8()
		nLinhas := Len(aObjFolder[1][2]:aCols)	
	Endif
Endif

If (nOpc == 3 .Or. (nOpc == 4 .And. Empty(aObjFolder[1][2]:aCols[nLinhas][1]))  ) .And. Empty(aObjFolder[1][2]:aCols[nLinhas][1])
    If lGAC010Exem
    	aObjFolder[1][2]:aCols[nLinhas][nPosExempl] := ""
    Else
    	aObjFolder[1][2]:aCols[nLinhas][nPosExempl] := GetSxeNum("JM1","JM1_EXEMPL")  
    EndIf

	If nPosDtAqui > 0
		aObjFolder[1][2]:aCols[nLinhas][nPosDtAqui] := DDatabase
	EndIf

    aObjFolder[1][2]:Refresh()
Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_13บAutora ณSolange Zanardi     บ Data ณ 31/08/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se a publica็ใo pode ser excluida, se existirem    บฑฑ
ฑฑบ          ณreservas ou movimenta็๕es nใo deve possibilitar             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_13(nOpc,cCodPublic,cCodExemp)
Local lRet  := .T.			//Retorno da fun็ใo
Local aArea	:= GetArea()	//Salva แrea de trabalho

Default cCodExemp := ""		//C๓digo para verifica็ใo por exemplar

If nOpc == 5
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAbrindo tabelas nใo acionadas pelo menu|
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("JMM")
	DbSelectArea("JMN")	

	If Empty(cCodExemp)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se existem movimenta็๕es para a publica็ใoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JMM->( DbSetOrder( 7 ) ) 		//JMM_FILIAL+JMM_PUBLIC+DTOS(JMM_DTENT)
		If JMM->( DbSeek(xFilial("JMM")+cCodPublic) )
			MsgAlert(STR0024) 			//"Esta publica็ใo nใo pode ser excluํda, pois existem movimenta็๕es para a mesma."
			lRet := .F.
		Else
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se existem reservas para a publica็ใo     ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			JMN->( DbSetOrder( 6 ) )	//JMN_FILIAL+JMN_PUBLIC+JMN_EXEMPL+JMN_CLIENT+JMN_LOJA
			If JMN->( DbSeek(xFilial("JMN")+cCodPublic) )
				MsgAlert(STR0025) 		//"Esta publica็ใo nใo pode ser excluํda, pois existem reservas para a mesma."
				lRet := .F.	
			EndIf
		EndIf
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se existem movimenta็๕es para o exemplar  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JMM->( DbSetOrder( 2 ) ) //JMM_FILIAL+JMM_EXEMPL+DTOS(JMM_DTENT)
		If JMM->( DbSeek(xFilial("JMM")+cCodExemp) )
			MsgAlert(STR0026) //"Este exemplar nใo pode ser excluํdo, pois existem movimenta็๕es para o mesmo."
			lRet := .F.
		Else
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se existem reservas para a publica็ใo     ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			JMN->( DbSetOrder( 2 ) ) //JMN_FILIAL+JMN_PUBLIC+JMN_EXEMPL+JMN_CLIENT+JMN_LOJA
			If JMN->( DbSeek(xFilial("JMN")+cCodExemp) )
				MsgAlert(STR0027) //"Este exemplar nใo pode ser excluํdo, pois existem reservas o mesmo."
				lRet := .F.	
			EndIf
		EndIf
	EndIf		
EndIf

RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_14บAutora ณSolange Zanardi     บ Data ณ 01/09/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o exemplar pode ser excluido, se existirem      บฑฑ
ฑฑบ          ณreservas ou movimenta็๕es nใo deve permitir                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_14()
Local lRet    := .T.
Local nPosExe := Ascan( aObjFolder[1][2]:aHeader , {|x| x[2] == "JM1_EXEMPL" } )  //"Numero de Linhas Acols"
Local nPosDel := Len(aObjFolder[1][2]:aHeader)+1

If !lDelExe
	If nPosExe > 0
		If !Empty(aObjFolder[1][2]:aCols[n,nPosExe]) .And. !aObjFolder[1][2]:aCols[n,nPosDel]
			lRet 	:= Gaca010_13(5,M->JM0_PUBLIC,aObjFolder[1][2]:aCols[n,nPosExe])
			lDelExe := .T.
		EndIf			
	EndIf
Else
	lDelExe := .F.
EndIf	

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_15บAutor  ณItamar Oliveira     บ Data ณ 18/11/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o Cutter do Autor de sequencia 001                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_15()
Local _aArea 	:= GetArea()
Local cCutter 	:= Space(10)
Local cLivro 	:= Space(06)
Local cAutor 	:= Space(06)
Local lExc		:= .T.

    If ValType(oGDAutor) != "U"
		If Len(oGDAutor:aCols) = 0
	    	cCutter := ""
	    	lExc := .F.
	 	Else
			cAutor := oGDAutor:aCols[1][3]
	 	EndIf
	EndIf
	
	If lExc
		If JM0->JM0_TPPUBL == "JM3" .And. AllTrim(cAutor) == "" .And. !INCLUI
			DbSelectArea("JMR")
			DbSetOrder(1)
			cLivro := JMR_LIVRO
	
			If (DbSeek(xFilial("JMR") + cLivro))
				Do While !JMR->(EOF()) .And. cLivro == JMR_LIVRO
					If JMR->JMR_ITEM == "001"
						cAutor := JMR->JMR_AUTOR
						Exit
					EndIf
					JMR->(DbSkip())
				EndDo
			
			Else
				cCutter := ""
			EndIf
		EndIf
		
		If JM0->JM0_TPPUBL == "JM5" .And. AllTrim(cAutor) == "" .And. !INCLUI
			DbSelectArea("JMS")
			DbSetOrder(1)
			cLivro := JMS_DOCUM
			If (DbSeek(xFilial("JMS") + cLivro))
				Do While !JMS->(EOF()) .And. cLivro == JMS_DOCUM
					If JMS->JMS_ITEM == "001"
						cAutor := JMS->JMS_AUTOR
						Exit
					EndIf
					JMS->(DbSkip())
				EndDo
			Else
				cCutter := ""
			EndIf
		EndIf
		
		If Len(AllTrim(cAutor)) > 0
			DbSelectArea("JMF")
			DbSetOrder(1)
			DbSeek(xFilial("JMF") + cAutor)
			cCutter := JMF->JMF_CLASS
		EndIf
		
	EndIf

RestArea(_aArea)

Return cCutter

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_16บAutor  ณItamar Oliveira     บ Data ณ 18/11/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRenumera os itens apos delecao de autores                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Gaca010_16()
Local nItem := 1, nCont := 0
Private lPassou := .T.

If lPassou //Esta variavel esta aqui devido a Validacao de delecao do NewGetDados executar duas vezes a mesma funcao
	For nCont := 1 To Len(oGDAutor:aCols)
		If !oGDAutor:aCols[nCont][Len(oGDAutor:aHeader)+1] //Nao Deletado
			If nCont != n
				oGDAutor:aCols[nCont][1] := StrZero(nItem, 3)
				nItem++
			EndIf
		Else
			If nCont == n                           
				oGDAutor:aCols[nCont][1] := StrZero(nItem, 3)
				nItem++
			endIf
		EndIf
	Next
	oGDAutor:Refresh()
	lPassou := .F.
Else
	lPassou := .T.
endIf
	
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_17บAutor  ณItamar Oliveira     บ Data ณ 18/11/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRefaz o aCols e aHeader conforme Configurador de exemplares บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACA010_17(cTPPUBL)
Local lRet 			:= .T.
Local _aArea 		:= GetArea()
Local aDados 		:= {}
Local aCamposAlt 	:= {}
Local aHeaderAux 	:= {}
Local aColsAux 		:= {}
Local nY 			:= 0
Local cInitCpo 		:= ""
Local nOpc 			:= 0
Local cChaveJM0 	:= ""

DbSelectArea("JMU")
DbSetOrder(1) //Tp. Publicacao + Ordem
If (DbSeek(xFilial("JMU") + cTPPUBL))
	//Criar aHeader e aCols
	Do While !Eof() .And. JMU_TPPUBL == cTPPUBL
		If JMU_USADO == "1"
			aAdd(aDados, {JMU_CAMPO, JMU_TITULO})
		EndIf
		JMU->(DbSkip())
	EndDo
EndIf

dbSelectArea("SX3")

if !Empty( aDados )
	dbSetOrder( 2 )	// X3_CAMPO
	For nY := 1 To Len(aDados)
		If SX3->(dbSeek( aDados[nY][1] ))
			If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
				aAdd( aHeaderAux,{  aDados[nY][2],; //Titulo do Campo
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
									".T."})
				aAdd( aCamposAlt, SX3->X3_CAMPO )
			EndIf
		EndIf
	Next
else
	SX3->( dbSetOrder( 1 ) )	// X3_ARQUIVO
	SX3->( dbSeek("JM1") )
	while SX3->( !eof() .and. X3_ARQUIVO == "JM1" )
		If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
			aAdd( aHeaderAux,{  X3Titulo(),; //Titulo do Campo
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
								".T."})
			aAdd( aCamposAlt, SX3->X3_CAMPO )
		EndIf
		SX3->( dbSkip() )
	End
endif

If INCLUI
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Para inclusao cria um acols vazio                                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aColsAux := Array( 1, Len(aHeaderAux)+1 )
	aColsAux[1][Len(aHeaderAux)+1] := .F.
	For nY := 1 to Len( aHeaderAux )
		If Alltrim(aHeaderAux[nY][2]) == "JMD_ANEXO"
			aColsAux[1][nY] := StrZero(1,TamSx3("JMD_ANEXO")[1],0)
		Else
			aColsAux[1][nY] := CriaVar(aHeaderAux[nY][2])
		Endif
	Next nY
Else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Carrega a aCols do arquivo                                              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cChaveJM0 	:= Alltrim(Posicione("SIX",1,"JM1"+Alltrim(Str(3)),"SIX->CHAVE"))
	aChaveJM0	:= StrTokArr( cChaveJM0, "+" )
	
	aColsAux := {}
	dbSelectArea( "JM1" )
	dbSetOrder( 3 )
	dbSeek( xFilial("JM1")+M->JM0_PUBLIC )
	While !Eof() .And. &(aChaveJM0[1]+"+"+aChaveJM0[2]) == xFilial("JM1")+M->JM0_PUBLIC
		aAdd( aColsAux, aClone(Array( Len(aHeaderAux)+1 )) )
		aColsAux[Len(aColsAux)][Len(aHeaderAux)+1] := .F.
		For nY := 1 to Len( aHeaderAux )
			If aHeaderAux[nY][10] <> "V"
				M->&(aHeaderAux[nY][2])	:= &("JM1->"+aHeaderAux[nY][2]) 	// Utilizado para a inicializacao dos campos virtuais
				aColsAux[Len(aColsAux)][nY]	:= &("JM1->"+aHeaderAux[nY][2])
			Else
				aColsAux[Len(aColsAux)][nY] := CriaVar(aHeaderAux[nY][2])
			Endif
		Next nY
		dbSkip()
	End
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe for altera็ใo e os dados do exemplar e dos anexos nใo tiverem sido inclusosณ
	//ณprecisamos preparar as tabelas e os iniciadores.                              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Len(aColsAux) == 0
		aAdd( aColsAux, aClone(Array( Len(aHeaderAux)+1 )) )
		aColsAux[Len(aColsAux)][Len(aHeaderAux)+1] := .F.
		For nY := 1 to Len( aHeaderAux )
			If aHeaderAux[nY][10] <> "V"
				If Alltrim(aHeaderAux[nY][2]) == "JMD_ANEXO"
					aColsAux[1][nY] := StrZero(1,TamSx3("JMD_ANEXO")[1],0)
				Else
					aColsAux[Len(aColsAux)][nY] := CriaVar(aHeaderAux[nY][2])
				EndIf
			EndIf
		Next nY
	Endif
	
Endif

nOpc := 3

aObjFolder[1][4]:=aClone(aHeaderAux)
aObjFolder[1][3]:=aClone(aColsAux)
//Refaz o Objeto

cInitCpo := Nil
aObjFolder[1][2]:=MsNewGetDados():New(0, 0, aPosObj2[1,4]-aPosObj2[1,2]-7, aPosObj2[1,3]-1, If(nOpc<>2.And.nOpc<>5,GD_INSERT+GD_UPDATE+GD_DELETE,0),'gaca010_22()',/*tudok*/,cInitCpo,aObjFolder[1][5],/*freeze*/,500,/*fieldok*/,/*superdel*/,If(aObjFolder[1][6]=="JM1","Gaca010_14()",/*delok*/),oFolder2:aDialogs[1],aObjFolder[1][4],aObjFolder[1][3])
aObjFolder[1][2]:oBrowse:bChange := { || Gaca010_12(nOpc) }

RollBackSX8()
Gaca010_12(nOpc)
nLinhas	:= Len(aObjFolder[1][2]:aCols)  //"Numero de Linhas Acols"

aObjFolder[1][2]:Refresh()
oFolder2:Refresh()
RestArea(_aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_18บAutora ณSolange Zanardi     บ Data ณ 18/03/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTraz a descricao do local ao visualizar ou alterar          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACA010_18()
Local cDesc		:= ""

cDesc := If(!Inclui,Posicione("JA3",1,xFilial("JA3")+JM1->JM1_LOCACE,"JA3->JA3_DESLOC"),"")

Return(cDesc)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_19บAutor  ณOtacilio A. Junior  บ Data ณ 14/11/2007  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida todos os autores para que nใo haja campos em branco. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACA010_19()
Local lRet:= .T.
Local nPosAutor := aScan( oGDAutor:aHeader, { |x| Alltrim(Substr(x[2],4)) == "_AUTOR" } )
Local i

For i:= 1 to Len(oGDAutor:aCols)
	If !oGDAutor:aCols[i][Len(oGDAutor:aHeader)+1] //Nao Deletado
		If Empty(oGDAutor:aCols[i][nPosAutor])
			lRet := .F.
			MsgStop(STR0014) //"Falta informar o Autor."
			Exit
		Endif
	EndIf
Next
                
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_20บAutor  ณOtacilio A. Junior  บ Data ณ 14/11/2007  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida todos os autores para que nใo haja campos em branco. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGACA010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACA010_20()
Local lRet:= .T.
Local nPosAutor := aScan( oGDAutor:aHeader, { |x| Alltrim(Substr(x[2],4)) == "_AUTOR" } )
Local i,J

If Len(oGDAutor:aCols) > 1
	For i:= 1 to Len(oGDAutor:aCols)
		If !oGDAutor:aCols[i][Len(oGDAutor:aHeader)+1] //Nao Deletado
			For j:= 1 to Len(oGDAutor:aCols)
				If !oGDAutor:aCols[j][Len(oGDAutor:aHeader)+1] //Nao Deletado
					If j <> i .And. oGDAutor:aCols[j][nPosAutor] == oGDAutor:aCols[i][nPosAutor]
						lRet := .F.
						MsgStop(STR0028) //"Autor jแ Cadastrado."
						Exit
					EndIf
				EndIf
			Next j 
		EndIf
		If !lRet
		   Exit
		EndIf
	Next i
EndIf
                
Return(lRet)
  

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA010_21บAutor  ณCesar A. Bianchi    บ Data ณ  02/27/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValid do campo JMV_AUTOR                                    บฑฑ
ฑฑบ          ณAlimenta o nome do autor na oGdAutor (JMV_NOMATU)           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
                                            
Function GACA010_21()
Local aArea := GetArea()                                              
if !Empty(M->JMV_AUTOR) .and. ValType(oGdAutor) == 'O'
	dbSelectArea('JMF')
	JMF->(dbSetOrder(1)) 
	oGdAutor:aCols[oGdAutor:nAt,aScan(oGdAutor:aAlter,'JMV_AUTNOM')] := iif(JMF->(dbSeek(xFilial('JMV')+M->JMV_AUTOR)),ALLTRIM(JMF->JMF_NOME),'')
endif
RestArea(aArea)
Return(.T.)      

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGaca010_22บAutor  ณCesar A. Bianchi    บ Data ณ  03/18/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de validadao da linha do exemplar			          บฑฑ
ฑฑบ          ณChamada atrav้s de outra funcao para controle da area abertaบฑฑ
ฑฑบ          ณExecuta tamb้m o ponto de entrada GACA010Lin                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - GESTAO DE ACERVOS - CAD PUBLICACOES                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Function Gaca010_22()
Local aArea   := getArea()                                       //Coleta a area aberta
Local lRet    := .T.                                             //Flag para retorno da funcao (valida ou nao)
Local aCols   := aObjFolder[1][2]:aCols                          //Array contendo todas as linhas da get de Exemplares 
Local nLin    := aObjFolder[1][2]:nAt                            //Nro da linha atual editada pelo usuario (linha c/ foco)
Local nPosEdi := aScan(aObjFolder[1][2]:aAlter,'JM1_EDICAO')     //Nro da posicao da coluna 'Edicao'
Local nPosVol := aScan(aObjFolder[1][2]:aAlter,'JM1_VOLUME')     //Nro da posicao da coluna 'Volume'
Local nPosCha := aScan(aObjFolder[1][2]:aAlter,'JM1_CHAMAD')     //Nro da posicao da coluna 'N. Chamada'
Local nPosTom := aScan(aObjFolder[1][2]:aAlter,'JM1_TOMBO')      //Nro da posicao da coluna 'Tombo'
Local lDelet  := aCols[nLin,len(aCols[1])]                       //Flag para controle de linha deletada ou nao
    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida se campo Chamada e Tombo foram alimentadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if (!Empty(alltrim(aCols[nLin,nPosEdi])) .or. !Empty(alltrim(aCols[nLin,nPosVol]))) .and. !lDelet
	lRet := !(  Empty(alltrim(aCols[nLin,nPosCha])) .or. Empty(alltrim(aCols[nLin,nPosTom]))  )    
endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPonto de entrada para validacao da linha  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRet
	aArea := getArea()
	If ExistBlock("GA010Lin") 
		lRet := ExecBlock( "GA010LIN",.F., .F., {nOpcx,aCols} )
	EndIf             
	RestArea(aArea)	
endif
       

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEm caso negativo, exibe mensagem de alerta ao usuarioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lRet
   msgInfo(STR0030)  //"Os campos 'Chamada' e 'Tombo' sใo de preenchimento obrigat๓rio"
endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMenuDef   ณ Autor ณ Cristina Santana Souzaณ Data ณ18/01/07  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Utilizacao de menu Funcional para o Gestใo de Acervos      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณArray com opcoes da rotina.                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MenuDef()

Local aRotina :=   {{ 	STR0001,	"AxPesqui", 	0 , 1},;	//"Pesquisar" 
					{ 	STR0002,	"GACA010_01", 	0 , 2},;	//"Visualizar"
					{ 	STR0003,	"GACA010_01", 	0 , 3},;	//"Incluir" 
					{ 	STR0004,	"GACA010_01", 	0 , 4},;	//"Alterar"
					{ 	STR0005, 	"GACA010_01", 	0 , 5}} 	//"Excluir"

Return aRotina


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustsx() บAutor  ณLuis Gustavo        บ Data ณ  05/25/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjuste no dicionario de dados                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
             
Static Function AjustaSX()
Local aArea		:= GetArea()

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR001101DB")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="1"
	SXB->XB_SEQ		:="01"
	SXB->XB_COLUNA	:="DB"		
	SXB->XB_DESCRI	:="Fornecedor"
	SXB->XB_DESCSPA	:="Proveedor" 
	SXB->XB_DESCENG	:="Supplier"			
	SXB->XB_CONTEM	:="SA2"
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00120101")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="2"
	SXB->XB_SEQ		:="01"
	SXB->XB_COLUNA	:="01"		
	SXB->XB_DESCRI	:="Codigo"
	SXB->XB_DESCSPA	:="Codigo" 
	SXB->XB_DESCENG	:="Code"			
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00120202")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="2"
	SXB->XB_SEQ		:="02"
	SXB->XB_COLUNA	:="02"		
	SXB->XB_DESCRI	:="Nome"
	SXB->XB_DESCSPA	:="Nombre" 
	SXB->XB_DESCENG	:="Name"			
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00120303")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="2"
	SXB->XB_SEQ		:="03"
	SXB->XB_COLUNA	:="03"		
	SXB->XB_DESCRI	:="CNPJ"
	SXB->XB_DESCSPA	:="CNPJ" 
	SXB->XB_DESCENG	:="CNPJ"			
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00130101")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="3"
	SXB->XB_SEQ		:="01"
	SXB->XB_COLUNA	:="01"		
	SXB->XB_DESCRI	:="Cadastra Novo"
	SXB->XB_DESCSPA	:="Registra Nuevo" 
	SXB->XB_DESCENG	:="Add New"			
	SXB->XB_CONTEM	:="01#A020SXB()"
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00140101")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="4"
	SXB->XB_SEQ		:="01"
	SXB->XB_COLUNA	:="01"		
	SXB->XB_DESCRI	:="Codigo"
	SXB->XB_DESCSPA	:="Codigo" 
	SXB->XB_DESCENG	:="Code"			
	SXB->XB_CONTEM	:="A2_COD"
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00140102")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="4"
	SXB->XB_SEQ		:="01"
	SXB->XB_COLUNA	:="02"		
	SXB->XB_DESCRI	:="Loja"
	SXB->XB_DESCSPA	:="Tienda" 
	SXB->XB_DESCENG	:="Unit"			
	SXB->XB_CONTEM	:="A2_LOJA"
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00140103")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="4"
	SXB->XB_SEQ		:="01"
	SXB->XB_COLUNA	:="03"		
	SXB->XB_DESCRI	:="Nome"
	SXB->XB_DESCSPA	:="Nombre" 
	SXB->XB_DESCENG	:="Name"			
	SXB->XB_CONTEM	:="SUBSTR(A2_NOME,1,30)"
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00140201")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="4"
	SXB->XB_SEQ		:="02"
	SXB->XB_COLUNA	:="01"		
	SXB->XB_DESCRI	:="Codigo"
	SXB->XB_DESCSPA	:="Codigo" 
	SXB->XB_DESCENG	:="Code"			
	SXB->XB_CONTEM	:="A2_COD"
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00140202")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="4"
	SXB->XB_SEQ		:="02"
	SXB->XB_COLUNA	:="02"		
	SXB->XB_DESCRI	:="Loja"
	SXB->XB_DESCSPA	:="Tienda" 
	SXB->XB_DESCENG	:="Unit"			
	SXB->XB_CONTEM	:="A2_LOJA"
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00140203")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="4"
	SXB->XB_SEQ		:="02"
	SXB->XB_COLUNA	:="03"		
	SXB->XB_DESCRI	:="Nome"
	SXB->XB_DESCSPA	:="Nombre" 
	SXB->XB_DESCENG	:="Name"			
	SXB->XB_CONTEM	:="SUBSTR(A2_NOME,1,30)"
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00140301")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="4"
	SXB->XB_SEQ		:="03"
	SXB->XB_COLUNA	:="01"		
	SXB->XB_DESCRI	:="CNPJ"
	SXB->XB_DESCSPA	:="CNPJ" 
	SXB->XB_DESCENG	:="CNPJ" 			
	SXB->XB_CONTEM	:="A2_CGC"
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR00140302")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="4"
	SXB->XB_SEQ		:="03"
	SXB->XB_COLUNA	:="02"		
	SXB->XB_DESCRI	:="Nome"
	SXB->XB_DESCSPA	:="Nombre" 
	SXB->XB_DESCENG	:="Name"			
	SXB->XB_CONTEM	:="SUBSTR(A2_NOME,1,30)"
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SXB")
DbSetOrder(1)
If ! SXB->(DbSeek("FOR001501")) 
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:="FOR001"
	SXB->XB_TIPO	:="5"
	SXB->XB_SEQ		:="01"			
	SXB->XB_CONTEM	:="SA2->A2_COD"
	SXB->(MSUNLOCK())
Endif              

DbSelectArea("SX3")
DbSetOrder(2)
If SX3->(DbSeek("JM3_EDITOR")) .and. ALLTRIM(SX3->X3_F3) <> "FOR001" 
	RecLock("SX3", .F.)
	SX3->X3_F3	:= "FOR001"
	SX3->(MSUNLOCK())
Endif                 

DbSelectArea("SX7")
DbSetOrder(1)
If SX7->(DbSeek("JM3_EDITOR001")) .AND. SX7->X7_REGRA <> 'Cligac("JM3_EDILOJ")' 
	RecLock("SX7", .F.)
	SX7->X7_CAMPO	:="JM3_EDITOR"
	SX7->X7_SEQUENC	:="001" 
	SX7->X7_REGRA	:='Cligac("JM3_EDINOM")'                                                                                
	SX7->X7_CDOMIN	:="JM3_EDINOM"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="N"
	SX7->X7_ALIAS	:=""
	SX7->X7_ORDEM	:=0
	SX7->X7_CHAVE	:="" 
    SX7->X7_CONDIC	:= '!EMPTY(M->JM3_EDITOR)'
	SX7->X7_PROPRI	:="S"
	SX7->(MSUNLOCK())
Endif                

DbSelectArea("SX7")
DbSetOrder(1)
If ! SX7->(DbSeek("JM3_EDITOR002")) 
	RecLock("SX7", .T.)
	SX7->X7_CAMPO	:="JM3_EDITOR"
	SX7->X7_SEQUENC	:="002" 
	SX7->X7_REGRA	:='Cligac("JM3_EDILOJ")'                                                                                
	SX7->X7_CDOMIN	:="JM3_EDILOJ"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="N"
    SX7->X7_CONDIC	:= '!EMPTY(M->JM3_EDITOR)'
	SX7->X7_PROPRI	:="S"
	SX7->(MSUNLOCK())
Endif                 

RestArea(aArea)
Return                       
                     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCLIGAC()  บAutor  ณLuis Gustavo        บ Data ณ  05/27/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณUtilizado no gatilho do campo JM3_EDITOR.                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ 			                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function CliGac(cDomin)
Local cRet

If cDomin == "JM3_EDINOM"
	If SA2->(A2_COD) == M->(JM3_EDITOR)
		cRet := SA2->A2_NREDUZ
	Else                    
		cRet := Posicione("SA2", 1, xFilial("SA2")+M->JM3_EDITOR , "SA2->A2_NREDUZ" )
	EndIf
ElseIf cDomin == "JM3_EDILOJ"
	cRet := SA2->A2_LOJA
EndIf

Return cRet
