#INCLUDE "ACAA210.ch" 
#INCLUDE "PROTHEUS.CH"    
#include "apwizard.ch"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicao do aHeader utilizado nas GetDados da rotina de Matriz Curricular.	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#define COMPONENTE  1
#define DISCIPLINA  2
#define ATIVIDADE   3     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os niveis por Componente no vetor aCurricular		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
#define _COM 1  //Componente
#define _PER 2  //Periodos Letivos
#define _DIS 3  //Disciplinas    
#define _CMD 4  //Cod. do Modelo Curricular utilizado no Componente
#define _MOD 5  //Estrutura do Modelo Curricular utilizado no Componente

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define as posiçoes do TWBROWSE de Periodo Letivo    		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
#define _OK 1      //Seleção do Periodo Letivo
#define _PERLET 2  //Codigo do Periodo Letivo
#define _DPERLE 3  //Descrição  do Periodo Letivo
#define _HABILI 4  //Codigo da Habilidade
#define _DHABIL 5  //Descrição da Habilidade

Static lMvLiber  := GetNewPar("MV_ACLIBC",.F.) //Libera Curso para cadastro com Carga Horária inferior a total do Curso
Static oVerde	 := LoadBitmap( GetResources(), "LBOK" )
Static oVermelho := LoadBitmap( GetResources(), "LBNO" )
Static oBranco	 := LoadBitmap( GetResources(), "LBNO" )
Static lMSSQL	 := "MSSQL"$Upper(TCGetDB())
Static lMySQL	 := "MYSQL"$Upper(TCGetDB()) 
Static lMsg	 := .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA210  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 21/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Curso Padrão                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Gustavo H.  ³03/05/02³XXXXXX³Inclusao de opcao duplicar na mBrowse     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA210()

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
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nInd
Local aCores 	:=	{;
{ "JAF_ATIVO == '1'", "BR_VERDE"		},;		// Versao atual da Grade curricular
{ "JAF_ATIVO == '2'", "BR_VERMELHO"	} }		    // Versao antiga da grade curricular

Private aMemos 	  := {	{ "JAY_MEMO1", "JAY_CONTEU" },;
						{ "JAY_MEMO2", "JAY_BIBLIO" } }
Private aMemosJAF := {	{ "JAF_MEMO1", "JAF_DISLEG" } }

Private cCadastro := STR0011 //"Cursos"
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private aTelas    := {}
Private aCurricular := {}  
Private aSavaHeader := {{},{},{}}
Private aSavaCols   := {{},{},{}}   
Private aSavTela    := {}     
Private aSavGets    := {} 
Private oEncCur             
Private oGetComp   
Private oPerLet   
Private oFolder  
Private aColsJFK := {}
Private aHeaderJFK := {}   
Private aBloqMod := {}

Private lExistJI1 := TCCanOpen(RetSqlName("JI1")) //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
Private lExistJFK := TCCanOpen(RetSqlName("JFK"))
                
Private aRotina	:= MenuDef(lExistJI1, JAR->(FieldPos("JAR_VERSAO")) > 0)	// Implementa Menu Funcional

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

AAdd( aObjects, { 315,  70, .T., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

// Ajusta Dicionário de Dados
AjustaSX()
     
// Ponto de Entrada para tratamento de campos MEMO criados pelo usuario na tabela JAF
// O PE deve retornar um array com quais campos MEMO devem ser tratados.
// O array deve ter, na primeira coluna, o nome do campo Caractere(6) e na segunda o campo virtual tipo Memo
if ExistBlock( "AC210MM1" )
	aTmp := ExecBlock( "AC210MM1", .F., .F. )
	for nInd := 1 to len( aTmp )
		aAdd( aMemosJAF, aTmp[nInd] )
	next nInd
endif

// Ponto de Entrada para tratamento de campos MEMO criados pelo usuario na tabela JAY
// O PE deve retornar um array com quais campos MEMO devem ser tratados.
// O array deve ter, na primeira coluna, o nome do campo Caractere(6) e na segunda o campo virtual tipo Memo
if ExistBlock( "AC210MM2" )
	aTmp := ExecBlock( "AC210MM2", .F., .F. )
	for nInd := 1 to len( aTmp )
		aAdd( aMemos, aTmp[nInd] )
	next nInd
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACmBrowse( 6, 1,22,75,"JAF",,,,,,aCores)

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA210Man ³ Autor ³ Priscila Arruda Prado ³ Data ³ 21/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a manutencao de Visualizacao, Inclusao,³±±
±±³          ³ Alteracao e Exclusao da Grade Curricular      	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA210Man(cAlias,nReg,nOpc,lNVer)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±³          ³ lNVer = Determina que esta rotina foi chamada pela rotina  ³±±
±±³          ³         "Nova Versao" quando .T.                           ³±±
±±³          ³ lDup  = Se deve duplicar o curso. Chamada pela rotina      ³±±
±±³          ³         "Duplicar" quando .T.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA210                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA210Man(cAlias,nReg,nOpc,lNVer,lDup)
Local oDlg              	// Janela de dados
Local cCodCur      := ""	// Codigo auxiliar usado na opcao Nova Versao
Local cCampo       := ""	// Auxiliar para criacao das colunas do aCols
Local lLinJAWVazia := ""	// Linha vazia no aCols do arquivo JAW quando .T.
Local cKeyJAF      := ""	// Chave de pesquisa para preenchimento do aCols
Local aAltera      := {}	// Campo editavel da Enchoice()
Local nInd         := 0		// Contador de laco For/Next
Local nOpca        := 0		// Recebe o valor de saida da DIALOG - Quando "1"
// operacao foi confirmada

lNVer := If(ValType(lNVer)=="L",lNVer,.f.) 	// Parametro recebido pela funcao
lDup  := If(ValType(lDup)=="L",lDup,.f.)		// Parametro recebido pela funcao

Private cVerCur      := ""               	   // Codigo de versao auxiliar usado na opcao Nova Versao
Private cVerCurAtu   := ""					   // Guarda valor da nova versao para uso posterior	
Private nUsado := 0
Private aTela[0][0]
Private aGets[0]
Private aHeader[0]
Private aCols := {}
Private oGetd
Private cFilOri	:= if( lDup, JAF->JAF_FILIAL, xFilial("JAF") )

if nOpc == 4 .or. nOpc == 5 .or. lNVer
	if !SoftLock("JAF") // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Muda caracteristica da manutencao quando opcao Duplicar registro para ³
//³inicializacao de variaveis como sendo alteracao						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lNVer .or. lDup
	INCLUI := .F.
EndIf

// Se for duplicacao para outra filial, verifica se as disciplinas existem
if lDup .and. xFilial("JAF") <> cFilOri
	if !CheckDis( cFilOri, JAF->JAF_COD, JAF->JAF_VERSAO, xFilial("JAF") )
		Return .F.
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis de memoria e gera o aHeader do arquivo JAF(Cursos)           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JAF")
While ( !Eof() .And. SX3->X3_ARQUIVO == "JAF" )
	If x3uso(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
		cCampo := SX3->X3_CAMPO
		If	( SX3->X3_CONTEXT == "V" .Or. INCLUI)
			M->&(cCampo) := CriaVar(SX3->X3_CAMPO)
		Else
			If AllTrim( cCampo ) == "JAF_COD"
				If lNVer  // Nova Versao
					M->&(cCampo) := JAF->JAF_COD
				ElseIf lDup
					M->&(cCampo) := CriaVar(SX3->X3_CAMPO)
				Else
					M->&(cCampo) := JAF->(FieldGet(FieldPos(SX3->X3_CAMPO)))
				EndIf
				
			ElseIf AllTrim( cCampo ) == "JAF_VERSAO"
				If nOpc == 3 .or. lDup	//	Incluir ou Duplicar
					M->&(cCampo) := "001"
				ElseIf lNVer	//	Nova Versao
					M->&(cCampo) := Soma1( JAF->JAF_VERSAO,3 )
				Else
					M->&(cCampo) := JAF->(FieldGet(FieldPos(SX3->X3_CAMPO)))
				EndIf
				
			ElseIf AllTrim( cCampo ) == "JAF_ATIVO"
				If nOpc == 3 .Or. lNVer .Or. lDup	// Nova Versao ou Duplicar
					M->&(cCampo) := "1"
				Else
					M->&(cCampo) := JAF->(FieldGet(FieldPos(SX3->X3_CAMPO)))
				EndIf
				
			Else
				M->&(cCampo) := JAF->(FieldGet(FieldPos(SX3->X3_CAMPO)))
			EndIf
		EndIf
		
		if SX3->X3_PROPRI == "U"
			aAdd( aAltera, Alltrim( SX3->X3_CAMPO ) )
		endif
	EndIf
	DbSelectArea("SX3")
	DbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada apos as variaveis de memoria estarem carregados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("AC210Cpos")
	ExecBlock("AC210Cpos", .f., .f., {nOpc,lNVer,lDup} )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe curso vigente amarrado ao curso padrao, limitando os campos ³
//³permitidos para alteracao em caso afirmativo.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aAltera, "JAF_CCUSTO" )

//Incluído devido solicitação. BOPS 0000132231 
aAdd( aAltera, "JAF_CCONTB" ) 
aAdd( aAltera, "JAF_AVANDI" ) 
//Incluído devido solicitação. BOPS 0000132231

aAdd( aAltera, "JAF_CARGA" )
aAdd( aAltera, "JAF_CARMIN" )
aAdd( aAltera, "JAF_TIPHOR" )
aAdd( aAltera, "JAF_REGIME" )
aAdd( aAltera, "JAF_PROVAO" )
aAdd( aAltera, "JAF_CRIAVA" )
If nOpc == 3		//Inclusão
	aAdd( aAltera, "JAF_EQVCON" )
ElseIf nOpc == 4	//Alteração
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz o bloqueio do campo, caso o curso padrão tenha algum curso vigente associado. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAH")
	dbSetOrder(4)
	If !dbSeek(xFilial("JAH")+JAF->JAF_COD+JAF->JAF_VERSAO)
		aAdd( aAltera, "JAF_EQVCON" )
	EndIf
EndIf
aAdd( aAltera, "JAF_QTDATV" )
aAdd( aAltera, "JAF_PROCUR" )
aAdd( aAltera, "JAF_ARQCON" )
aAdd( aAltera, "JAF_DISLEG" )
aAdd( aAltera, "JAF_CONCEI" )
aAdd( aAltera, "JAF_FORMAC" )  // permitir alteracao do campo até que tenha sido cadastrada uma grade para o curso
aAdd( aAltera, "JAF_AREA" ) 
if jaf->( fieldpos("jaf_mstur") ) > 0 .and. jaf->( fieldpos("jaf_mscf") ) > 0 .and. jaf->( fieldpos("jaf_msvag") ) > 0
	aAdd( aAltera, "JAF_MSTUR" )  // permitir alteracao do campo até que tenha sido cadastrada uma grade para o curso
	aAdd( aAltera, "JAF_MSCF" )
	aAdd( aAltera, "JAF_MSVAG" )  // permitir alteracao do campo até que tenha sido cadastrada uma grade para o curso    
endif
If jaf->( fieldpos("JAF_CODMOD") ) > 0
	aAdd( aAltera, "JAF_CODMOD" )
EndIf	

If jaf->(fieldpos("JAF_PRODUT"))  > 0
	aAdd( aAltera, "JAF_PRODUT" )
Endif
If !A210CurVig()
	aAdd( aAltera, "JAF_DESC" )
	aAdd( aAltera, "JAF_CLASFI" )
EndIf
If JAF->(FieldPos("JAF_DESMEC")) > 0
	aAdd( aAltera, "JAF_DESMEC" )  
Endif

cKeyJAF := xFilial("JAF")+M->JAF_COD+M->JAF_VERSAO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Incrementa codigo quando opcao Duplicar registro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lNVer .or. lDup
	
	cCodCur := JAF->JAF_COD
	cVerCur := JAF->JAF_VERSAO
	
	If lNVer
		M->JAF_COD    := JAF->JAF_COD  // GetSXENum("JAF","JAF_COD")
		M->JAF_VERSAO := A210NewVeP()//Soma1( JAF->JAF_VERSAO,3 )
	ElseIf lDup

		M->JAF_VERSAO := "001"
	EndIf
	
	cKeyJAF := cFilOri+cCodCur+cVerCur
	cVerCurAtu 	:= M->JAF_VERSAO
	
Endif

dbSelectArea("JAW")		// Itens Curso
dbSetOrder(1)   		// Ordem: Codigo do Curso + Versao + Periodo Letivo

lLinJAWVazia := !dbSeek(cKeyJAF)

dbSelectArea("SX3")
dbSeek("JAW")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (X3_ARQUIVO == "JAW")
	
	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
		
		Aadd(aHeader,{ alltrim( X3Titulo() )	,;
		X3_CAMPO	,;
		X3_PICTURE	,;
		X3_TAMANHO	,;
		X3_DECIMAL	,;
		X3_VALID	,;
		X3_USADO	,;
		X3_TIPO	,;
		X3_ARQUIVO	,;
		X3_CONTEXT } )
		
	EndIf
	
	dbSkip()
	
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aCols - Itens Curso    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLinJAWVazia
	
	aCols := Array( 1, Len(aHeader) +  1 )
	
	dbSelectArea("SX3")
	dbSeek("JAW")
	
	nUsado := 0
	
	While !Eof() .And. (X3_ARQUIVO == "JAW")
		
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
			
			nUsado++
			
			If	Alltrim(X3_CAMPO) == "JAW_PERLET"
				aCols[1][nUsado] := "01"
			ElseIf Alltrim(X3_CAMPO) == "JAW_ITEM"
				aCols[1][nUsado] := "01"
			Else
				aCols[1][nUsado] := CriaVar(alltrim(X3_CAMPO))
			Endif
			
		Endif
		
		dbSkip()
		
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[1][nUsado+1] := .F.
	
ElseIf !lLinJAWVazia
	dbSelectArea("JAW")		// Itens do Curso
	dbSetOrder(1)   		// Ordem: Codigo do Curso + Versao + Periodo Letivo
	
	While JAW->JAW_FILIAL+JAW->JAW_CURSO+JAW->JAW_VERSAO == cKeyJAF
		
		AADD(aCols,Array(Len(aHeader)+1))
		
		For nInd:=1 To Len(aHeader)
			
			cCampo := Alltrim(aHeader[nInd,2])
			
			If aHeader[nInd,10] # "V"
				aCols[Len(aCols)][nInd] := FieldGet(FieldPos(cCampo))
			Else
				aCols[Len(aCols)][nInd] := CriaVar(cCampo)
			Endif
			
		Next nInd
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
		
		dbSelectArea("JAW")
		dbSkip()
		
	EndDo
	
EndIf
     
If Len(aPosObj) == 0
	aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
EndIf

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( cAlias, nReg, nOpc,,,,, aPosObj[1],Iif(nOpc==4,aAltera,), , , , , , ,.T. )

oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc ,"ACA210LOk","ACA210TOk"  ,"+JAW_ITEM",.T.,,,,,,,,"AC210DelPL")
dbSelectArea("JAW")

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk(),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()})


IF nOpcA == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua gravacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACA210Grava(nOpc,cCodCur,lNVer,lDup)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Incrementa codigo quando opcao Duplicar registro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lNVer
		ConfirmSX8()
	Endif
	
Else
	RollBackSX8()
Endif

JAF->( msUnlock() ) 

dbSelectArea(cAlias)

Return(Nil)

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA210Grava³ Autor ³ Priscila Arruda Prado ³ Data ³ 21/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes as tabelas 		³±±
±±³          ³JAF(Curso), JAW(Itens de Curso)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA210Grava(nOpc,cCodCur,lNVer)		    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc    = 3-Inclusao,4-Alteracao,5-Exclusao                  ³±±
±±³          ³ cCodCur = Codigo original do curriculum quando opcao Duplicar³±±
±±³          ³ lNVer   = Indica se foi chamada da opcao "Nova Versao"       ³±±
±±³          ³ lDup    = Indica se foi chamada da opcao "Duplicar"          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA210Grava(nOpc,cCodCur,lNVer,lDup)
Local lRet       := .T.	// Conteudo de retorno
Local nInd       := 0	   // Indexador de laco For/Next
Local nExc       := 0
Local nMem       := 0     // Indexador de laco For/Next
Local nCpo       := 0	  // Indexador de laco For/Next para gravacao de campos
Local nPosCpo    := 0	  // Posicao de um determinado campo no aCols
Local lAtuDados  := .f. // Define se efetua ou nao gravacao dos dados referentes ao aCols
Local aCposJBZ   := {}
Local aCposJAY   := {}
Local aDupDis    := {}
Local nPosPerLet := aScan( aHeader, { |x| Alltrim(x[2])=="JAW_PERLET" } )
Local nPosHabili := aScan( aHeader, { |x| Alltrim(x[2])=="JAW_HABILI" } )
Local nPosItem   := aScan( aHeader, { |x| Alltrim(x[2])=="JAW_ITEM" } )
Local nItem      := 1
Local nPerLet    := 1
Local aArea      := GetArea()
Local nCntFor    := 0
Local aHeaderJAY := JAY->( dbStruct() )
Local aHeaderJBZ := JBZ->( dbStruct() )
Local nX         := 0
Local cQuery 	 := ""
Local lAtualJAY  := .t.
Local lSeekJAY
Local lAviso     := .f.
Local aCursoJAY  := {}
Local lNovaVers  := .f.
Local nRecnojaf        
Local nPos		 := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procede inclusao, alteracao ou exclusao do Header do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction

dbSelectArea("JAF")		// Cursos
dbSetOrder(1)   		// Ordem: Codigo do Curso + Versao

If nOpc == 5 // Exclusao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se pode ser excluido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := !A210CurVig(.F.)
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui campos memos virtuais³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Type("aMemosJAF") == "A"
			For nMem := 1 To Len(aMemosJAF)
				MSMM(&(aMemosJAF[nMem][1]),,,,2)
			Next
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Retorna versao anterior como ativa ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "Select Max( R_E_C_N_O_ ) REC
		cQuery += "  from " + RetSQLName("JAF")
		cQuery += " where JAF_FILIAL  = '" + xFilial("JAF") + "' "
		cQuery += "   and JAF_COD     = '" + M->JAF_COD     + "' "
		cQuery += "   and JAF_VERSAO <> '" + M->JAF_VERSAO  + "' "
		cQuery += "   and D_E_L_E_T_ <> '*' "
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYJAF", .F., .F.)
		TCSetField( "QRYJAF", "REC", "N", 10, 0 )
		If QRYJAF->REC > 0
			JAF->( dbGoTo( QRYJAF->REC ) )
			RecLock("JAF",.F.)
			JAF->JAF_ATIVO := "1"
			JAF->( MsUnLock() )
		Endif
		QRYJAF->( dbCloseArea() )
		dbSelectArea("JAF")
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Este curso padrao esta sendo utilizado pelo sistema e nao podera ser excluido. Para excluir ³
		//³ um curso padrao, certifique-se de que ele nao esta sendo utilizado pelo sistema.            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ",1,"ACAA210_03")
	Endif
Else
	JAF->( dbSetOrder(1) )
	If JAF->( dbSeek(xFilial("JAF")+M->JAF_COD+M->JAF_VERSAO) )
		RecLock("JAF",.F.)
	Else
		RecLock("JAF",.T.)
	EndIf
	
	If nOpc == 3 // Inclusao
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava os campos chaves ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAF->JAF_FILIAL := xFilial("JAF")
		JAF->JAF_COD    := M->JAF_COD
		JAF->JAF_VERSAO := M->JAF_VERSAO
		If !Empty(JAF->( FieldPos("JAF_DIPCER") ))
			JAF->JAF_DIPCER := M->JAF_DIPCER
		Endif
		
		If __lSX8
			ConfirmSX8()
		Else
			RollBackSX8()
		Endif
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os campos genericos( Alteracao ou Inclusao) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd := 1 To JAF->( Fcount() )
		If !AllTrim(Field(nInd)) $ "JAF_FILIAL|JAF_COD|JAF_OK|JAF_MEMO1" .And. Type( "M->"+(Field(nInd)) ) <> "U"
			JAF->( FieldPut(nInd,&("M->"+(Field(nInd)))) )
		EndIf
	Next nInd
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza campos memo se for inclusao ou alteracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("aMemosJAF") == "A"
		For nInd := 1 To Len(aMemosJAF)
			cMemo := aMemosJAF[nInd][2]
			If	nOpc == 3		//Inclusao
				MSMM(,TamSx3(aMemosJAF[nInd][2])[1],,&cMemo,1,,,"JAF",aMemosJAF[nInd][1])
			Else
				MSMM(&(aMemosJAF[nInd,1]),TamSx3(aMemosJAF[nInd][2])[1],,&cMemo,1,,,"JAF",aMemosJAF[nInd][1])
			EndIf
		Next
	EndIf
	
	JAF->( MsUnLock() )
EndIf

JAH->( dbSetOrder(4) )
JAH->( dbSeek( xFilial("JAH")+JAF->JAF_COD+JAF->JAF_VERSAO ) )
while JAH->( !eof() .and. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+JAF->JAF_COD+JAF->JAF_VERSAO )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza carga horaria do curso vigente ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock( "JAH", .F. )
	JAH->JAH_CARGA := JAF->JAF_CARGA
	JAH->( MsUnlock() )
	
	JAH->( dbSkip() )
end

JAR->( dbSetOrder(1) )

dbSelectArea("JAW")		// Itens Curso
dbSetOrder(1)   		// Ordem: Codigo do Curso + Versao + Periodo Letivo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza dados referentes aos Itens do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAW->( dbSetOrder(1) )   		// Ordem: Codigo do Curso + Versao + Periodo Letivo
If nOpc == 5
	if lRet
		while JAW->( dbSeek( xFilial("JAW")+M->JAF_COD+M->JAF_VERSAO ) )
			RecLock("JAW",.F.)
			If lRet
				AC210ExcPL( JAW->JAW_CURSO, JAW->JAW_VERSAO, JAW->JAW_PERLET, JAW->JAW_HABILI )
				JAW->( dbDelete() )
				A210GRAVADE(nOpc, JAW->JAW_PERLET,,JAW->JAW_HABILI)
			Endif
			JAW->( MsUnLock() )
		end
	endif
Else
	For nInd:=1 To Len(aCols)
		//JAW_FILIAL+JAW_CURSO+JAW_VERSAO+JAW_PERLET+JAW_HABILI
		JAW->( dbSetOrder(1) )		
		If (JAW->(dbSeek(xFilial("JAW")+M->JAF_COD+M->JAF_VERSAO+aCols[nInd][nPosPerLet]+aCols[nInd][nPosHabili])) .or. GDDeleted(nInd) ) .And. (nOpc # 5)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If GDDeleted(nInd)
				If JAW->(!Found())  
					//Procura pelo numero do item  
					JAW->( dbSetOrder(3) ) //JAW_FILIAL, JAW_CURSO, JAW_VERSAO, JAW_ITEM, R_E_C_N_O_, D_E_L_E_T_
					If JAW->( !dbSeek(xFilial("JAW")+M->JAF_COD+M->JAF_VERSAO+aCols[nInd][nPosItem] ) )
						Loop
					EndIf	
				EndIf         
				
				RecLock("JAW",.F.)
				
				AC210ExcPL( JAW->JAW_CURSO, JAW->JAW_VERSAO, JAW->JAW_PERLET,JAW->JAW_HABILI )
				
				if lExistJI1 //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Exclui todos os Componentes pertencentes ao periodo letivo que esta sendo excluido³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("JHZ") //Componentes do Curso Padrao
					JHZ->( dbSetOrder(1) ) //JHZ_FILIAL+JHZ_CURSO+JHZ_VERSAO+JHZ_PERLET+JHZ_HABILI+JHZ_COMP
					if JHZ->( dbSeek( xFilial("JHZ")+JAW->JAW_CURSO+JAW->JAW_VERSAO+JAW->JAW_PERLET+JAW->JAW_HABILI ) )
						while JHZ->( !EoF() .and. JHZ_FILIAL+JHZ_CURSO+JHZ_VERSAO+JHZ_PERLET+JHZ_HABILI == xFilial("JHZ")+JAW->JAW_CURSO+JAW->JAW_VERSAO+JAW->JAW_PERLET+JAW->JAW_HABILI )
							RecLock( "JHZ", .F. )
							JHZ->( dbDelete() )
							JHZ->( msUnlock() )
							JHZ->( dbSkip() )
						end
					endif
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Exclui todos os Itens dos Componentes pertencentes ao periodo letivo que esta sendo excluido³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("JI1") //Itens Curso Padrao X Componente
					JI1->( dbSetOrder(1) ) //JI1_FILIAL+JI1_CURSO+JI1_VERSAO+JI1_PERLET+JI1_HABILI+JI1_COMP+JI1_ITEMOD
					if JI1->( dbSeek( xFilial("JI1")+JAW->JAW_CURSO+JAW->JAW_VERSAO+JAW->JAW_PERLET+JAW->JAW_HABILI ) )
						while JI1->( !EoF() .and. JI1_FILIAL+JI1_CURSO+JI1_VERSAO+JI1_PERLET+JI1_HABILI == xFilial("JI1")+JAW->JAW_CURSO+JAW->JAW_VERSAO+JAW->JAW_PERLET+JAW->JAW_HABILI )
							RecLock( "JI1", .F. )
							JI1->( dbDelete() )
							JI1->( msUnlock() )
							JI1->( dbSkip() )
						end
					endif
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Quando possuir atividades cadastradas, exclui todas as Ativ. dos Componentes pertencentes ao periodo letivo que esta sendo excluido³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("JI2") //Curso Padrao X Atividades
					JI2->( dbSetOrder(1) ) //JI2_FILIAL+JI2_CURSO+JI2_VERSAO+JI2_PERLET+JI2_HABILI+JI2_COMP+JI2_ITEMOD+JI2_CODGRP
					if JI2->( dbSeek( xFilial("JI2")+JAW->JAW_CURSO+JAW->JAW_VERSAO+JAW->JAW_PERLET+JAW->JAW_HABILI ) )
						while JI2->( !EoF() .and. JI2_FILIAL+JI2_CURSO+JI2_VERSAO+JI2_PERLET+JI2_HABILI == xFilial("JI2")+JAW->JAW_CURSO+JAW->JAW_VERSAO+JAW->JAW_PERLET+JAW->JAW_HABILI )
							RecLock( "JI2", .F. )
							JI2->( dbDelete() )
							JI2->( msUnlock() )
							JI2->( dbSkip() )
						end
					endif
				endif
				
				JAW->( dbDelete() )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando Alteracao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lAtuDados := .F.
			Else
				RecLock("JAW",.F.)
				lAtuDados := .T.
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclui se a linha do aCols nao estiver deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !GDDeleted(nInd) .And. !Empty(aCols[nInd][nPosPerLet])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclusao de registros e atualizacao de campos chaves ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                // Verifica se item ja eh cadastrado, se sim somente atualiza
				JAW->( dbSetOrder(3) )		//JAW_FILIAL, JAW_CURSO, JAW_VERSAO, JAW_ITEM, R_E_C_N_O_, D_E_L_E_T_
				If JAW->(dbSeek(xFilial("JAW")+M->JAF_COD+M->JAF_VERSAO+aCols[nInd][nPosItem] ))
					RecLock("JAW",.F.)
				Else	
					RecLock("JAW",.T.)	
				EndIf	
				
				JAW->JAW_FILIAL := xFilial("JAW")
				JAW->JAW_CURSO  := M->JAF_COD
				JAW->JAW_VERSAO := M->JAF_VERSAO
				JAW->JAW_PERLET := aCols[nInd][nPosPerLet]
				JAW->JAW_HABILI := aCols[nInd][nPosHabili]
				
				lAtuDados := .t.
				
			EndIf
		EndIf
		
		If lAtuDados
			
			For nCpo:=1 To JAW->( FCount() )
				
				if JAW->( FieldName( nCpo ) ) == "JAW_ITEM"
					JAW->JAW_ITEM := StrZero( nItem++, TamSX3("JAW_ITEM")[1] )
				else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³grava somente se o campo da estrutura existe no aCols³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nPosCpo := JAW->( GDFieldPos(Field(nCpo)) )
					
					If nPosCpo > 0
						
						JAW->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
						
						If JAW->( FieldName( nCpo ) ) == "JAW_PERLET"
							aAdd( aDupDis, { aCols[nInd,nPosCpo], } )
						ElseIf JAW->( FieldName( nCpo ) ) == "JAW_HABILI"
							aDupDis[len(aDupDis),2] := aCols[nInd,nPosCpo]
						EndIf
						
					EndIf
				EndIf
			Next nCpo
			lAtuDados := .f.
			
		EndIf
		JAW->( MsUnLock() )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Arquivo JAY na alteracao.                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Altera
			A210AtuJAY(JAW->JAW_ITEM, JAW->JAW_PERLET, JAW->JAW_HABILI)
		EndIf
		
		JAH->( dbSeek( xFilial("JAH")+JAW->JAW_CURSO+JAW->JAW_VERSAO ) )
		while JAH->( !eof() .and. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+JAW->JAW_CURSO+JAW->JAW_VERSAO )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza carga horaria do periodo do curso vigente ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if JAR->( dbSeek( xFilial("JAR")+JAH->JAH_CODIGO+JAW->JAW_PERLET ) )
				RecLock( "JAR", .F. )
				JAR->JAR_CARGA 	:= JAW->JAW_CARGA
				JAR->JAR_DPERLE := JAW->JAW_DPERLE
				JAR->( MsUnlock() )
			endif
			
			JAH->( dbSkip() )
		end
		
	Next nInd
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Quando for opcao Nova Versao ou Duplicar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lNVer .or. lDup
	
	If !Empty(cCodCur)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Altera o campo JAF_ATIVO da versao anterior para '2'                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAF->( dbSetOrder(1) ) 		// Ordem: Codigo do Curso + Versao
		If JAF->( dbSeek( cFilOri+cCodCur+cVerCur) )
			nRecnojaf := jaf->( recno() )                                                     
			//Desativando versões anteriores de Curso Padrão independente da seleção efetuada na mBrowse
			ADesVerAnt(cCodCur,lNVer)	                                                                        
			//retomando o recno
			jaf->( dbgoto(nRecnojaf) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Percorre os periodos letivos armazenando as informacoes para replicar³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAW->( dbSetOrder( 1 ) )
			JAW->( dbSeek( cFilOri + cCodCur + cVerCur ) )
			While JAW->( !Eof() ) .And. JAW->( JAW_FILIAL + JAW_CURSO + JAW_VERSAO ) == cFilOri + cCodCur + cVerCur
				
				aCposJAY := {}
				aCposJBZ := {}
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Armazena as informacoes das disciplinas (Grade Curricular)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JAY ->( dbsetorder(1) )
				If JAY->( dbSeek( cFilOri + cCodCur + cVerCur + JAW->JAW_PERLET + JAW->JAW_HABILI ) )
					While JAY->( !EoF() .and. JAY->( JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI ) == cFilOri+cCodCur+cVerCur+JAW->JAW_PERLET+JAW->JAW_HABILI )
						
						If aScan( aDupDis, { |x| x[1] + x[2] == JAW->JAW_PERLET + JAW->JAW_HABILI } ) > 0
							
							aAdd( aCposJAY, Array( Len( aHeaderJAY ) ) )
							
							For nCntFor := 1 to JAY->( FCount() )
								aCposJAY[Len(aCposJAY),nCntFor] := JAY->( FieldGet(nCntFor) )
							Next nCntFor
							
							aCposJAY[Len(aCposJAY), aScan( aHeaderJAY, { |x| x[1] == "JAY_FILIAL" } )] := xFilial("JAY")
							aCposJAY[Len(aCposJAY), aScan( aHeaderJAY, { |x| x[1] == "JAY_CURSO"  } )] := M->JAF_COD
							aCposJAY[Len(aCposJAY), aScan( aHeaderJAY, { |x| x[1] == "JAY_VERSAO" } )] := M->JAF_VERSAO
							
						EndIf
						
						JAY->( dbSkip() )
					End
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Armazena as informacoes dos pre-requesitos das disciplinas³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JBZ->( dbsetorder(1) )
				If JBZ->( dbSeek( cFilOri + cCodCur + cVerCur + JAW->JAW_PERLET ) )
					While JBZ->( !eof() ) .and. JBZ->( JBZ_FILIAL + JBZ_CURSO + JBZ_VERSAO + JBZ_PERLET ) == cFilOri + cCodCur + cVerCur + JAW->JAW_PERLET
						
						If aScan( aDupDis, { |x| x[1] + x[2] == JAW->JAW_PERLET + JAW->JAW_HABILI } ) > 0
							
							AAdd( aCposJBZ, Array( Len( aHeaderJBZ ) ) )
							
							For nCntFor := 1 to JBZ->( FCount() )
								aCposJBZ[Len(aCposJBZ),nCntFor] := JBZ->( FieldGet(nCntFor) )
							Next nCntFor
							
							aCposJBZ[ Len(aCposJBZ), aScan(aHeaderJBZ, { |x| x[1] == "JBZ_FILIAL" } )] := xFilial("JBZ")
							aCposJBZ[ Len(aCposJBZ), aScan(aHeaderJBZ, { |x| x[1] == "JBZ_CURSO"  } )] := M->JAF_COD
							aCposJBZ[ Len(aCposJBZ), aScan(aHeaderJBZ, { |x| x[1] == "JBZ_VERSAO" } )] := M->JAF_VERSAO
							
						EndIf
						
						JBZ->( dbSkip() )
					EndDo
				Endif
				
				if !jay->( dbSeek( cFilOri+cCodCur+M->JAF_VERSAO+JAW->JAW_PERLET+JAW->JAW_HABILI ) )
					//Se for a primeira criação de Versao recria as Disciplinas identica a versao anterior
					if jay->( dbSeek( cFilOri+cCodCur+M->JAF_VERSAO ) )
						while jay->( !eof() .and. jay_filial+jay_curso+jay_versao == cFilOri+cCodCur+cVerCur )
							aadd( aCursoJAY, { jay->jay_curso, jay->jay_versao } )
							jay->( dbskip() )
						end
					endif
					
					if !len(aCursoJAY) > 0
						For nCntFor := 1 to Len( aCposJAY )
							RecLock( "JAY", .t. )
							For nCpo := 1 to Len(aHeaderJAY)
								JAY->( FieldPut( FieldPos( aHeaderJAY[nCpo,1] ), aCposJAY[nCntFor,nCpo] ) )
							Next nCpo
							JAY->( MsUnlock() )
						Next nCntFor
						lNovaVers := .t.
					endif
				endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gravar JAY do periodo corrente ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if !lNovaVers
					lSeekJAY := JAY->( dbSeek( cFilOri+cCodCur+cVerCur+JAW->JAW_PERLET+JAW->JAW_HABILI ) )
					if lSeekJAY
						For nCntFor := 1 to Len( aCposJAY )
							if lSeekJAY .and. !lAviso
								lAtualJAY := .f.
								lAviso := .t.
							endif
							
							if lAtualJAY .or. lDup
								RecLock( "JAY", .t. )
								For nCpo := 1 to Len(aHeaderJAY)
									JAY->( FieldPut( FieldPos( aHeaderJAY[nCpo,1] ), aCposJAY[nCntFor,nCpo] ) )
								Next nCpo
								JAY->( MsUnlock() )
							endif
						Next nCntFor
					endif
				endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Gravar JBZ do periodo corrente ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nCntFor := 1 to Len( aCposJBZ )
					RecLock( "JBZ", .T. )
					For nCpo := 1 to Len(aHeaderJBZ)
						JBZ->( FieldPut( FieldPos( aHeaderJBZ[nCpo,1] ), aCposJBZ[nCntFor,nCpo] ) )
					Next nCpo
					JBZ->( MsUnlock() )
				Next nCntFor
				
				JAW->( dbSkip() )
			EndDo
		EndIf
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apos excluir todas as tabelas relacionadas, exclui tabela de curso padrao (JAF) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpc == 5 .And. lRet
	//³ Exclusao da matriz curricular
	If lExistJI1 //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui todos os Componentes pertencentes ao Curso que esta sendo excluido         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JHZ")
		DbSetOrder( 1 ) //JHZ_FILIAL+JHZ_CURSO+JHZ_VERSAO+JHZ_PERLET+JHZ_HABILI+JHZ_COMP
		DbSeek( xFilial( "JHZ" ) + M->JAF_COD+M->JAF_VERSAO)
		While JHZ->JHZ_FILIAL == xFilial( "JHZ" ) .And.	JHZ->(JHZ_CURSO+JHZ_VERSAO) == M->JAF_COD+M->JAF_VERSAO
			RecLock("JHZ",.F.)
			JHZ->( dbDelete() )
			JHZ->( MsUnlock() )
			dbSkip()
		enddo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui todos os Itens dos Componentes pertencentes ao Curso que esta sendo excluido         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea( "JI1" )
		DbSetOrder( 1 )
		DbSeek( xFilial( "JI1" ) + M->JAF_COD+M->JAF_VERSAO ) //JI1_FILIAL+JI1_CURSO+JI1_VERSAO+JI1_PERLET+JI1_HABILI+JI1_COMP+JI1_ITEMOD
		While JI1->JI1_FILIAL == xFilial( "JI1" ) .And.	JI1->(JI1_CURSO+JI1_VERSAO) == M->JAF_COD+M->JAF_VERSAO
			RecLock("JI1",.F.)
			JI1->( dbDelete() )
			JI1->( MsUnlock() )
			dbSkip()
		enddo

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando possuir atividades cadastradas, exclui todas as Ativ. dos Componentes pertencentes ao Curso que esta sendo excluido³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea( "JI2" )
		DbSetOrder( 1 )
		DbSeek( xFilial( "JI2" ) + M->JAF_COD+M->JAF_VERSAO ) //JI2_FILIAL+JI2_CURSO+JI2_VERSAO+JI2_PERLET+JI2_HABILI+JI2_COMP+JI2_ITEMOD+JI2_CODGRP
		While JI2->JI2_FILIAL == xFilial( "JI2" ) .And.	JI2->(JI2_CURSO+JI2_VERSAO) == M->JAF_COD+M->JAF_VERSAO
			RecLock("JI2",.F.)
			JI2->( dbDelete() )
			JI2->( MsUnlock() )
			dbSkip()
		enddo
	endif

	JAF->( dbSetOrder(1) )
	if JAF->( dbSeek(xFilial("JAF")+M->JAF_COD+M->JAF_VERSAO) )
		RecLock("JAF",.F.)
		JAF->( dbDelete() )
		JAF->( MsUnlock() )
	endif
	
endif

If lExistJI1 .and. (lNVer .or. lDup) //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
	AC210DupMC(cCodCur,cVerCur,aHeader,aCols)
endif

End Transaction

RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA210LOk³ Autor ³ Priscila Arruda Prado ³ Data ³ 21/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados   								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA210LOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA210LOk(nLin)
Local lRet       := .T.    // Conteudo de retorno
Local nInd 		  := 0	   // Indexador de laco For/Next
Local nElemHab    := 0
Local nCargaHab   := 0
Local nPosCarga   := aScan(aHeader,{|x| AllTrim(x[2]) == "JAW_CARGA"})
Local nPosPerLet  := aScan(aHeader,{|x| AllTrim(x[2]) == "JAW_PERLET"}) // Posicao da Descricao do Periodo Letivo na acols
Local nPosHabili  := aScan(aHeader,{|x| AllTrim(x[2]) == "JAW_HABILI"})
Local aCargaHab   := {}
Local nTotCarga   := 0
Local lExistCpo   := JAF->( ( FieldPos( "JAF_DIPCER" ) > 0 ) )
Local cPerlet     := " "

nLin := If( ValType( nLin ) == "N", nLin, n )

// Verifica se o periodo letivo nao foi informado
If !GDDeleted(nLin) .and. Empty(aCols[nLin][nPosPerLet])
	Help( " ", 1, "ACAA210_11" )		// Periodo letivo nao informado
	lRet := .F.
EndIf

// Se o curso emite Diplima ou Certificado, verifica se o tipo de emissao foi informado.
If lRet .AND. lExistCpo .And. !GDDeleted( nLin )
	If Empty(GDFieldGet( "JAW_EMISDC", nLin ))
		MsgStop( OemToAnsi( STR0089 ) ) // "Informe se o período emite Diploma/Certificado."
		lRet := .F.
	ElseIf GDFieldGet( "JAW_EMISDC", nLin ) == "1" .And. Empty( GDFieldGet( "JAW_TPEMIS", nLin ) )
		MsgStop( OemToAnsi( STR0043 ) ) // "Informe o tipo de emissao do Diploma/Certificado."
		lRet := .F.
	EndIf
EndIf

// Verifica se a carga horaria da habilitacao ultrapassou o total do curso
if lRet
	For nInd:=1 To Len(aCols)
		If !GDDeleted(nInd)
			If Empty(aCols[nInd][nPosHabili])
				nTotCarga += aCols[nInd][nPosCarga]
			Else
				nElemHab := Ascan(aCargaHab, { |x| x[1] == aCols[nInd][nPosHabili] })
				
				If Empty(nElemHab)
					Aadd(aCargaHab, { aCols[nInd][nPosHabili], aCols[nInd][nPosCarga] })
				Else
					aCargaHab[nElemHab][2] += aCols[nInd][nPosCarga]
				EndIf
			EndIf
		EndIf
	Next nInd
	
	If Empty(aCargaHab) .And. ( nTotCarga > M->JAF_CARGA ) .And. !lMvLiber .And. !Altera
		Help(" ",1,"ACAA210_02") // Carga horaria informada eh superior a carga horaria do curso
		lRet := .F.
	ElseIf !Empty(aCargaHab)
		For nInd := 1 To Len(aCargaHab)
			nCargaHab := nTotCarga + aCargaHab[nInd][2]
			If nCargaHab > M->JAF_CARGA .AND. !lMvLiber
				MsgAlert(STR0029 + aCargaHab[nInd][1] + STR0032)  // "A carga horária total da Habilitação "###" esta acima da carga horária total do curso."
				lRet := .F.
			EndIf
		Next nInd
	EndIf
Endif

dbSelectArea("JAW")

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA210TOk³ Autor ³ Priscila Arruda Prado ³ Data ³ 21/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados   								 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA210TOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA210TOk()
Local lRet 		  	:= .T. 		//Conteudo de retorno
Local nInd 		  	:= 0	   	//Indexador de laco For/Next
Local nA          	:= 0	   	//Indexador de laco For/Next
Local nTotCarga   	:= 0
Local lA210VCarga 	:= ExistBlock("A210VCarga")
Local nHab        	:= 0
Local nElemHab    	:= 0
Local nCargaHab   	:= 0
Local cItem       	:= Space(TamSX3("JAW_ITEM")[1])
Local nPosCarga   	:= aScan(aHeader,{|x| AllTrim(x[2]) == "JAW_CARGA"})
Local nPosItem    	:= aScan(aHeader,{|x| AllTrim(x[2]) == "JAW_ITEM"})
Local nPosPerLet  	:= aScan(aHeader,{|x| AllTrim(x[2]) == "JAW_PERLET"})
Local nPosHabili  	:= aScan(aHeader,{|x| AllTrim(x[2]) == "JAW_HABILI"})
Local aCargaHab   	:= {}
Local nTotCarga2  	:= 0 
Local lHabili		:= .F.
Local cPerlet       := " "


If M->JAF_PROVAO == "1" .and. Empty(M->JAF_CONCEI)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Quando "Provao do Mec" for definido como "Sim" o campo Conceito deve ser informado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA210_09")
	lRet := .f.
	
ElseIf M->JAF_CRIAVA == "2" .and. Empty(M->JAF_EQVCON)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Quando criterio de avaliacao for "Conceito" o campo "Equivalencia de Conceito" deve³
	//³ser informado.                                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA210_10")
	lRet := .f.
	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ordena o Array por Periodo Letivo + Habilitacao.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Asort(aCols,,, { |x,y| x[nPosPerLet] + x[nPosHabili] < y[nPosPerLet] + y[nPosHabili] })
	
	For nInd:=1 To Len(aCols)
		
		If !ACA210LOK(nInd)
			lRet := .F.
			Exit
			
		ElseIf ! GDDeleted(nInd)
			If Empty(aCols[nInd][nPosHabili])
				nTotCarga += aCols[nInd][nPosCarga]
			Else
				nElemHab := Ascan(aCargaHab, { |x| x[1] == aCols[nInd][nPosHabili] })
				lHabili := .T.
				If Empty(nElemHab)
					Aadd(aCargaHab, { aCols[nInd][nPosHabili], aCols[nInd][nPosCarga] })
				Else
					aCargaHab[nElemHab][2] += aCols[nInd][nPosCarga]
				EndIf
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Periodo Letivo + Habilitacao ja existe. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Ac210VlHab(aCols[nInd][nPosPerlet], aCols[nInd][nPosHabili], nInd)
			lRet := .F.
			Exit
		EndIf
		If !GDDeleted(nInd) .and. cPerlet <> aCols[nInd][nPosPerlet]
		    cperlet := aCols[nInd][nPosPerlet]
			nTotCarga2 += aCols[nInd][nPosCarga]
		Endif
	Next nInd
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada para substituir a validação padrão da carga horaria ³
	//³do sistema. Parametro enviados:                              		³
	//³ParamIXB[1] = "1" - Curso Padrao / "2" - Grade Curricular Curs.Padrao³
	//³ParamIXB[2] = nTotCarga - Carga Horaria Total                 		³
	//³ParamIXB[3] = aCargaHab - Carga Horaria Total por habilitacao 		³
	//³				 aCargaHab[n,1] = Codigo da Habilitacao                 ³
	//³				 aCargaHab[n,2] = Carga Horaria Total da Habilitacao    ³
	//³Obs. So eh passado o terceiro padrao quando for inc/alt/exc quando a ³
	//³opcao for grade curricular o primeiro padrao eh "2" e nao existe o   ³
	//³terceiro parametro.                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	//Parâmetro que efetua a liberação ou não de digitação de Carga Horária diferenciada nas 
	//Disciplinas do Curso Padrão
	If !lMvLiber
		If (nTotCarga2 < M->JAF_CARGA)
			Help(" ",1,"ACAA210_01") // Carga horaria total informada nos periodos diferente da carga horaria do curso
			lRet := .F.
		ElseIf( nTotCarga2 > M->JAF_CARGA .And. !lHabili) .Or. nTotCarga > M->JAF_CARGA  
			Help(" ",1,"ACAA210_02") // Carga horaria informada eh superior a carga horaria do curso
			lRet := .F.
		EndIf
	EndIf
	
	If lRet .and. ExistBlock("AC210Carga")
		lRet := ExecBlock("AC210Carga", .F., .F., { "1", nTotCarga, aCargaHab } )
	Else
		If !lMvLiber
			If lRet .And. Empty(aCargaHab) .And. nTotCarga < M->JAF_CARMIN
				Help(" ",1,"ACAA210_01") // Carga horaria total informada nos periodos diferente da carga horaria do curso
				lRet := .F.
			ElseIf lRet .And. !Empty(aCargaHab)
				For nHab := 1 To Len(aCargaHab)
					nCargaHab := nTotCarga + aCargaHab[nHab][2]
 					If (nCargaHab < M->JAF_CARGA)
						Help(" ",1,"ACAA210_01") // Carga horaria total informada nos periodos diferente da carga horaria do curso
						lRet := .F.
					EndIf
					
					If nCargaHab > M->JAF_CARGA .Or. nCargaHab < M->JAF_CARMIN
						MsgAlert(STR0029 + aCargaHab[nHab][1] + STR0030)  // "A carga horária total da Habilitação " # " está diferente da carga horária do curso."
						
						lRet := .F.
					EndIf
				Next nHab
			EndIf
		Endif
		If lRet .And. lA210VCarga
			lRet := ExecBlock( "A210VCarga", .F., .F., { .F. } )
		Endif
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Redefine a numeracao dos itens quando for inclusao.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Inclui
	For nA := 1 To Len(aCols)
		cItem := Soma1(cItem, TamSX3("JAW_ITEM")[1])
		
		aCols[nA][nPosItem] := cItem
	Next nA
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi alterada a descricao dos periodos letivos para alterar também nos cursos vigentes        |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	lRet := Ac210VDPer()
EndIf

if lRet
	lRet:= !ExistBlock("AC210TOK") .or. ExecBlock("AC210TOK", .f., .f.,)
endif

dbSelectArea("JAW")

Return( lRet )


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210IniVar³ Autor ³ Priscila Arruda Prado ³ Data ³ 21/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Inicializa variveis referentes a campos Memo                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210IniVar()							    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210IniVar()

aCols[n][GDFieldPos("JAY_CARGA")]  := JAE->JAE_CARGA
aCols[n][GDFieldPos("JAY_CONTEU")] := MSMM(JAE->JAE_MEMO1,,,,3)
aCols[n][GDFieldPos("JAY_BIBLIO")] := MSMM(JAE->JAE_MEMO3,,,,3)

//Campo criado para os componentes curriculares
If JAE->( FieldPos("JAE_CREDIT") ) > 0
	aCols[n][GDFieldPos("JAY_CREDIT")] := JAE->JAE_CREDIT
EndIf	

Return(JAE->JAE_DESC)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA210Leg ³ Autor ³ Priscila Arruda Prado ³ Data ³ 22/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Legenda                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA210Leg()

BrwLegenda( STR0011,;										//"Cursos"
		   	STR0008,;             							//"Legenda"
			{ { 'ENABLE',  STR0009 } ,; 					//"Versao Atual"
			{   'DISABLE', STR0010 } } ) 					//"Versao Anterior"

Return( .T. )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA210CAR³ Autor ³ Priscila Arruda Prado ³ Data ³ 22/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida a carga horaria do periodo             			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA210CAR()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA210CAR()
Local lRet   := .T.           // Conteudo de retorno
Local nCarga := &(ReadVar()) // Valor Digitado na Carga Horaria do Periodo - aCols

If nCarga > M->JAF_CARGA .AND. !lMvLiber
	Help(" ",1,"ACAA210_02") // Carga horaria informada eh superior a carga horaria do curso
	lRet := .F.
Endif

Return( lRet )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA210NoVer| Autor ³ Priscila Arruda Prado ³ Data ³ 22/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Possibilita a inclusao de um novo Curso a partir de um ja   ³±±
±±³          ³ existente                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA210NoVer(cAlias,nReg,nOpc)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                    ³±±
±±³          ³ nReg  = Numero do registro                                  ³±±
±±³          ³ nOpc  = Opcao selecionada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA210                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA210NoVer(cAlias,nReg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a chamada da rotina de inclusao de Cursos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACA210Man(cAlias,nReg,3,.T.,.F.)

Return(Nil)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA210Dup  | Autor ³ Gustavo Henrique      ³ Data ³ 04/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Possibilita a inclusao de um novo Curso a partir de um ja   ³±±
±±³          ³ existente                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA210Dup(cAlias,nReg,nOpc)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                    ³±±
±±³          ³ nReg  = Numero do registro                                  ³±±
±±³          ³ nOpc  = Opcao selecionada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA210                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA210Dup(cAlias,nReg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a chamada da rotina de inclusao de Cursos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACA210Man(cAlias,nReg,3,.F.,.T.)

Return(Nil)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA210Sele³ Autor ³ Priscila Arruda Prado ³ Data ³ 22/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina para selecao do Periodo Letivo                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ACA210Sele()					                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cItem = Item selecionado na ComboBox                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA210                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA210Sele(cItem)

Local nOpca   := 0  // Determina qual botao foi acionado - Confirma / Cancela
Local cTitulo := STR0012       //"Selecione o Periodo Letivo"
Local oDlgPer,oComboPer,oSBtn2,oSBtn3

oDlgPer := MSDIALOG():Create()
oDlgPer:cName := "oDlgPer"
oDlgPer:nLeft := 0
oDlgPer:nTop := 0
oDlgPer:nWidth := 539
oDlgPer:nHeight := 173
oDlgPer:lCentered := .T.
oDlgPer:bInit := {|| oComboPer:aItems:=aPerLet }
oDlgPer:bStart := {|| oDlgPer:cTitle := cTitulo }

oComboPer := TCOMBOBOX():Create(oDlgPer)
oComboPer:cName := "oComboPer"
oComboPer:nLeft := 23
oComboPer:nTop := 29
oComboPer:nWidth := 485
oComboPer:nHeight := 21
oComboPer:lReadOnly := .F.
oComboPer:Align := 0
oComboPer:cVariable := "cItem"
oComboPer:bSetGet := {|u| If(PCount()>0,cItem:=u,cItem) }
oComboPer:lVisibleControl := .T.
oComboPer:aItems := { "1"}
oComboPer:nAt := 0

oSBtn2 := SBUTTON():Create(oDlgPer)
oSBtn2:cName := "oSBtn2"
oSBtn2:nLeft := 382
oSBtn2:nTop := 101
oSBtn2:nWidth := 52
oSBtn2:nHeight := 22
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 1
oSBtn2:bLClicked := {|| nOpca:=1,oDlgPer:End() }

oSBtn3 := SBUTTON():Create(oDlgPer)
oSBtn3:cName := "oSBtn3"
oSBtn3:nLeft := 454
oSBtn3:nTop := 101
oSBtn3:nWidth := 52
oSBtn3:nHeight := 22
oSBtn3:lReadOnly := .F.
oSBtn3:Align := 0
oSBtn3:cVariable := "nOpca"
oSBtn3:bSetGet := {|u| If(PCount()>0,nOpca:=u,nOpca) }
oSBtn3:lVisibleControl := .T.
oSBtn3:nType := 2
oSBtn3:bLClicked := {|| nOpca:=0,oDlgPer:End() }

oDlgPer:Activate()

Return(nOpca)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA210Grade³ Autor ³Priscila Arruda Prado  ³ Data ³ 22/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Permite a inclusao, alteracao ou exclusao de Disciplinas     ³±±
±±³          ³para um determinado Periodo Letivo selecionado               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA210Grade()				                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA210                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA210Grade()
Local oDlg                        	// Janela de dados
Local cItem 	   := ""        	// Item selecionado na ComboBox
Local nOpca        := 0           	// Determina qual botao foi acionado - Confirma / Cancela
Local lAtuGrade    := .F.			// Indica se a grade de disciplinas foi alterada
Local aAreaAnt     := GetArea()		// Guarda posicao da linha da MBrowse
Local nInd         := 0  			// Contador de laco For/Next
Local cHabilitacao := Space( TamSX3("JAW_HABILI")[1] )
Local cDescHab     := ""
Local nPosHabili   := 0
Local aLocReq      := {}			// Guarda as disciplinas de Pre-Requisitos
Local aButtons		:= {}

Private aPerLet   := {}
Private aReqItens := {}
Private aReqDels  := {}
Private aColsJAY   := {}
Private aHeaderJAY := {}
if !SoftLock("JAF") // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
endif


    
aAdd( aButtons, {"SUMARIO",{|| a210PreReq(@aLocReq)},STR0014, STR0051 } )
if ExistBlock("AC210BtG")
	aButtons := ExecBlock("AC210BtG", .F., .F., aButtons)
endif

If lExistJFK
	AADD(aButtons, { 'PROJETPMS',{| | AC210MatDi() } , STR0045} ) //"Materiais x Disciplinas"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis de tela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aTela[0][0]
Private aGets[0]
Private oGetd
Private aHeader := {}
Private aCols  := {}
Private nUsado := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados - Disciplinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(1) )
SX3->( dbSeek("JAY") )	

While SX3->( !eof() ) .and. SX3->X3_ARQUIVO == "JAY"
	
	If X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		If ! SX3->X3_CAMPO$"JAY_FRQMIN/JAY_QTDFAT/JAY_VALOR /JAY_ITEJAW"
			
			Aadd(aHeader,{ alltrim( X3Titulo() )	,;
			SX3->X3_CAMPO	,;
			SX3->X3_PICTURE	,;
			SX3->X3_TAMANHO	,;
			SX3->X3_DECIMAL	,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_ARQUIVO	,;
			SX3->X3_CONTEXT } )
		Endif
	EndIf
	
	SX3->( dbSkip() )
	
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche o aCols com todos os Periodos Letivos referentes ao Curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JAW")
dbSetOrder(1)

dbSeek(xFilial("JAF")+JAF->JAF_COD+JAF->JAF_VERSAO+cItem)

While JAW->JAW_FILIAL+JAW->JAW_CURSO+JAW->JAW_VERSAO == xFilial("JAW")+JAF->JAF_COD+JAF->JAF_VERSAO
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem os dados da Habilitacao.             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cHabilitacao := JAW->JAW_HABILI
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria variaveis de memoria e gera o aHeader do arquivo JAY(Periodo Letivo X Disciplinas) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RegToMemory("JAF",.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o aCols - Periodo Letivo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAY->( dbSetOrder(2) )   		// Ordem: Codigo do Curso + Versao + Periodo Letivo + Item + Disciplina
	JAY->( dbSeek(xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+JAW->JAW_PERLET+cHabilitacao) )
	while JAY->( JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI ) == xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+JAW->JAW_PERLET+cHabilitacao .and. JAY->( !eof() )
		
		aAdd(aCols, Array(Len(aHeader)+1) )
		
		For nInd:=1 To Len(aHeader)
			
			If !aHeader[nInd,2]$"JAY_FRQMIN/JAY_QTDFAT/JAY_VALOR "
				If aHeader[nInd,10] # "V"
					aCols[Len(aCols)][nInd] := JAY->(FieldGet( FieldPos( aHeader[nInd,2] ) ))
				Else
					aCols[Len(aCols)][nInd] := CriaVar( aHeader[nInd,2] )
				Endif
			Endif
		Next nInd
		
		aCols[Len(aCols)][Len(aHeader)+1] := .F.
		
		JAY->( dbSkip() )
	end
	
	JAW->(dbSkip())
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria uma linha em branco caso nao exista nenhuma grade para o curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( aCols )
	
	aAdd(aCols, Array(Len(aHeader)+1) )
	
	for nInd := 1 to len( aHeader )
		aCols[1][nInd] := CriaVar( aHeader[nInd,2] )
	next nInd
	
	aCols[1][len(aHeader)+1] := .F.
	
EndIf



DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( "JAF" ,,2,,,,, aPosObj[1],, , , , , , ,.T. )

oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],4,"A210GRALOk","A210GRATOk",,.T.,,,,500,,,,"AC210GRADI")

nOpca := 0

SetKey(16,{ || a210PreReq(@aLocReq)})

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .And. oGetd:TudoOk() .and. A210ConfAtu(@lAtuGrade),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,aButtons)	// "Pré-Requisitos"###"Pré-Req"

SetKey(16,NIL)

IF nOpcA == 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua gravacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	A210GRAVADE(,,lAtuGrade)
	
EndIf

aColsJFK := {}
aHeaderJFK := {}	        


JAF->( msUnlock() )

RestArea(aAreaAnt)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210ValDis³ Autor ³ Priscila Arruda Prado ³ Data ³ 22/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida codigo de Disciplina (X3_VALID campo JAY_CODDIS)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210ValGra()							    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210ValGra()

Local aAreaAnt := GetArea()
Local cCodigo  := &(ReadVar())	// Valor digitado no Codigo do Disciplina - aCols
Local lRet     := .T. 			// Conteudo de retorno
Local nInd     := 0				// Indexador de laco For/Next
Local nPosCod  := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_CODDIS" } )
Local nPosDis  := 0     
Local nPosDisD := 0     
Local nPosComp := 0
Local nComp    := 0
Local nPeri    := 0
Local nDisA    := 0
Local nDel     := 0
Local nPosPerlet 	:= aScan( aHeader, { |x| Alltrim(x[2])=="JAY_PERLET" } )  
Local nPosHab  		:= aScan( aHeader, { |x| Alltrim(x[2])=="JAY_HABILI" } )
Local nPosDiscip  	:= aScan( aHeader, { |x| Alltrim(x[2])=="JAY_CODDIS" } )
Local cPerlet  		:= aCols[n,nPosPerlet]
Local cHabili  		:= aCols[n,nPosHab]
Local nPosDisGr		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Codigo informado deve existir na tabela de Disciplina  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ExistCpo("JAE",M->JAY_CODDIS)
	lRet := .f.
ElseIf !lExistJI1  //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
	nPosDisGr:=aScan(aCols, {|x| x[nPosPerlet] == cPerlet .and. (x[nPosHab] == cHabili .or. Empty(x[nPosHab])) .and. x[nPosDiscip] == cCodigo .and. x[Len(aHeader)+1] == .f. } )	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nao permite entrada duplicada de Disciplinas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nPosDisGr > 0 .and. nPosDisGr <> n        
		Help(" ",1,"ACAA210_04") // Codigo de Disciplina ja informado
				
		lRet := .f.
				
	EndIf
	
ElseIf lExistJI1 //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
	lRet := GdCheckKey( { "JAY_CODDIS" }, 4 )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a disciplina pode ser excluida se nao estiver usando a matriz curricular³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. !lExistJI1 //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
	lRet := AC210DelDi(GDFieldGet("JAY_CODDIS"))
Endif

If lRet
	// verifica se a disciplina é aplicada aos cursos ou somente processo seletivo
	JAE->( dbSetOrder(1))
	JAE->( dbSeek(xFilial("JAE")+cCodigo))
	If JAE->JAE_APLICA <> "1" 
		Aviso(STR0017,STR0052,{"OK"}) // "Atenção"###"Esta disciplina não está configurada para ser utilizada em cursos"
		lRet := .F.
	Endif 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Só efetua as validações da Matriz Curricular quando a nova estrutura estiver devidamente implementada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRet .And. lExistJI1 //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
   
		If ValType(aCurricular)=="A" .and. lRet //Verifica se a validação esta sendo feita pela tela de Matriz Curricular.
		
		nPosDisD  := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_CODDIS"})
		nPosDis   := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_CODDIS" } )
		nPosComp  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_COMP" } )
		nDel      := Len(aSavaHeader[DISCIPLINA])+1
		
		//Verifica se ja esta cadastrado para outra disciplina dentro da rotina
		For nComp:=1 to Len(aCurricular)
			aModelos := aClone(aCurricular[nComp,_MOD])
			For nPeri:=1 to Len(aCurricular[nComp,_PER])
				For nDisA:=1 to Len(aCurricular[nComp,_DIS,nPeri])
					If aModelos[nDisA,2]=="1" 										//Disciplina
						For nInd:=1 to Len(aCurricular[nComp,_DIS,nPeri,nDisA,2])
							If !aCurricular[nComp,_DIS,nPeri,nDisA,2,nInd,nDel] 	//Verifica se a linha nao esta deletada.
								If cCodigo == aCurricular[nComp,_DIS,nPeri,nDisA,2,nInd,nPosDisD] .and. ;
									oGetComp:aCols[nComp,nPosDis]#oGetComp:aCols[oGetComp:nAT,nPosDis] .and. ;
									!Empty(aCurricular[nComp,_DIS,nPeri,nDisA,2,nInd,nPosDisD])
									Aviso(STR0017,STR0084+Alltrim(oGetComp:aCols[nComp,nPosDis])+STR0085,{"OK"}) // "Atenção"###"Essa disciplina ja foi cadastrada para uma disciplina pai com codigo "###", diferente da atual."
									lRet := .F.
									Exit
								EndIF
							EndIF
						Next nInd
					Endif
				Next nDisA
			Next nPeri
		Next nComp
		
		aModelos := aClone(aCurricular[nComponente,_MOD])
		
		If lRet
			//Verifica se essa disciplina possui uma disciplina pai diferente.
			JAE->( dbSetOrder(1))
			If JAE->( dbSeek(xFilial("JAE")+cCodigo))
				If oGetComp:aCols[oGetComp:nAT,nPosDis]#JAE->JAE_DISPAI .AND. !Empty(JAE->JAE_DISPAI)
					Aviso(STR0017,STR0084+Alltrim(JAE->JAE_DISPAI)+STR0085,{"OK"}) // "Atenção"###"Essa disciplina ja foi cadastrada para uma disciplina pai com codigo "###", diferente da atual."
					lRet := .F.
				EndIF
			EndIF
		EndIf
		
		If lRet
			nPeri := IIF(Empty(aPeriodos[nPeriodo,2]),nPeriodo+1,nPeriodo)
			
			If aOBJETOS[2,nDisAti]:nAT <= Len(aCurricular[nComponente,_DIS,nPeriodo,nDisAti,2])
				If !Empty(aCurricular[nComponente,_DIS,nPeriodo,nDisAti,2,aOBJETOS[2,nDisAti]:nAT,nPosDisD])
					If cCodigo#aCurricular[nComponente,_DIS,nPeriodo,nDisAti,2,aOBJETOS[2,nDisAti]:nAT,nPosDisD]
						JAY->(dbSetOrder(5))
						If JAY->(DbSeek(xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+aCurricular[nComponente,_PER,nPeri,_PERLET]+;
							aCurricular[nComponente,_PER,nPeri,_HABILI]+oGetComp:aCols[oGetComp:nAT,nPosComp]+Substr(aModelos[nDisAti,1],7,3)+;
							aCurricular[nComponente,_DIS,nPeriodo,nDisAti,2,aOBJETOS[2,nDisAti]:nAT,nPosDisD]))
							MsgAlert(STR0086) //"Disciplina nao pode ser alterada. Excluir essa diciplina e incluir uma nova a seguir."
							lRet := .F.
						EndIF
					EndIF
				EndIf
			EndIF
		EndIf
		
	EndIF

EndIf

RestArea(aAreaAnt)

Return lRet  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210ValGrp³ Autor ³ Cleber Souza          ³ Data ³ 02/02/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida codigo da Atividade (X3_VALID campo JI2_CODGRP)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210ValGrp()							    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210ValGrp()

Local aAreaAnt := GetArea()
Local cCodigo  := &(ReadVar())	// Valor digitado no Codigo da Atividade - aCols
Local lRet     := .T. 			// Conteudo de retorno
Local nPeri    := IIF(Empty(aPeriodos[nPeriodo,2]),nPeriodo+1,nPeriodo)  
Local nPosDisA := Ascan(aSavaHeader[ATIVIDADE],{|x| Upper(Alltrim(x[2])) == "JI2_CODGRP"})
Local nPosComp := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_COMP" } )

If aOBJETOS[2,nDisAti]:nAT <= Len(aCurricular[nComponente,_DIS,nPeri,nDisAti,2]) 
	If cCodigo#aCurricular[nComponente,_DIS,nPeriodo,nDisAti,2,aOBJETOS[2,nDisAti]:nAT,nPosDisA]
     	JI2->(dbSetOrder(1))
     	If JI2->(DbSeek(xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+aCurricular[nComponente,_PER,nPeri,_PERLET]+;
						aCurricular[nComponente,_PER,nPeri,_HABILI]+oGetComp:aCols[oGetComp:nAT,nPosComp]+Substr(aModelos[nDisAti,1],7,3)+;
						aCurricular[nComponente,_DIS,nPeriodo,nDisAti,2,aOBJETOS[2,nDisAti]:nAT,nPosDisA]))
			MsgAlert(STR0087) //"Atividade nao pode ser alterada. Excluir essa diciplina e incluir uma nova a seguir."
			lRet := .F.											
		EndIF
	EndIF
EndIF

Return(lRet)		

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210GraLOk³ Autor ³ Priscila Arruda Prado³ Data ³ 22/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linha da Getdados - Periodo Letivo X Disciplinas    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210GraLOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 - Linha                                             ³±±
±±³          ³ EXPL1 - Se for .T. significa que a funcao foi chamada qdo.³±±
±±³          ³         trocado de linha.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210GraLOk(nLin,lValLin)

Local lRet  	  := .T.	// Conteudo de retorno
Local nInd		  := 0
Local nPosDis	  := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_CODDIS" } )
Local nPosPerLet  := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_PERLET" } )
Local nPosHabili  := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_HABILI" } )
Local nPosTipo    := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_TIPO" } )
Local nPos        := 0
Local aInconsist  := {}
Local aTotCarga	  := {{"", "", 0, 0}}  	// Total de carga horaria das disciplinas. Estrutura: {per.let, habili, carga obrig., carga optativa}
Local lA210VCarga := ExistBlock( "A210VCarga" )
Local nCont		  	:= 0
Local lDisOp    	:= GetNewPar("MV_ACDISOP",.F.) //Computa disciplinas optativas para validar a carga horária total do curso
Local lA210HrOpt  := ExistBlock("A210HrOpt")
Local lHrOpt		:= .F.

Default lValLin := .T.

nLin := If( ValType( nLin ) == "N", nLin, n )

If !GDDeleted(nLin)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca e posiciona no periodo letivo da disciplina ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAW->( dbSetOrder(1) )   		// Ordem: Codigo do Curso + Versao + Periodo Letivo
	If JAW->(!dbSeek( xFilial("JAW")+JAF->JAF_COD+JAF->JAF_VERSAO+GDFieldGet("JAY_PERLET", nLin)+GDFieldGet("JAY_HABILI", nLin)))
		If GDFieldGet("JAY_TIPO", nLin) == "1" //A disciplina foi marcada como obrigatoria, porem nao existe periodo letivo / habilitacao relacionados
			MsgAlert(STR0100)//"Não existe período letivo / habilitação relacionados para esta disciplina tida como 'obrigatória'
			Return .F.
		Endif
	Endif
		
	// Obtem as variaveis de memoria
	RegToMemory("JAW",.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Essse campos podem estar como não usados na Enchoice pois a JAW eh item da tabela JAF ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->JAW_CURSO  := JAW->JAW_CURSO
	M->JAW_VERSAO := JAW->JAW_VERSAO
	If !Empty(JAW->( FieldPos("JAW_EMISDC") ))
		M->JAW_EMISDC:=JAW->JAW_EMISDC
	Endif
	
	For nInd:=1 To Len(aCols)
		If  !aCols[nInd][Len(aHeader)+1]
			If AllTrim(aCols[nInd][nPosDis]) == AllTrim(GDFieldGet("JAY_CODDIS", nLin)) .And. nLin <> nInd .and. ( AllTrim(aCols[nInd][nPosHabili]) == AllTrim(GDFieldGet("JAY_HABILI", nLin)) .or. Empty(aCols[nInd][nPosHabili]))
				Aadd( aInconsist, {AllTrim(aCols[nInd][nPosDis]) , aCols[nInd][nPosTipo]} )
			EndIf
		EndIf
	Next nInd
	
	if len(aInconsist) > 0
		// Verifica se a disciplina ja existe em outro periodo letivo
		dbSelectArea("JAY")
		dbSetOrder(3)
		if dbSeek(xFilial("JAY") + GDFieldGet("JAY_CODDIS", nLin) + M->JAW_CURSO + M->JAW_VERSAO)
			nPos := Ascan( aCols, {|x| x[2] == GDFieldGet("JAY_CODDIS", nLin) } )
			// Se uma das duas for obrigatoria, bloqueia a linha. A disciplina so pode se repetir se for opcional em todos os periodos
			if !GDDeleted(nLin)
				If JAY->JAY_PERLET <> M->JAW_PERLET .and. (JAY->JAY_TIPO == "1" .or. GDFieldGet("JAY_TIPO", nLin) == "1")
					Help(" ",1,"ACAA210_05") // Codigo de Disciplina ja informado
					lRet := .f.
				EndIf
				
				If lRet .And. GDFieldGet("JAY_TIPO", nLin) == "1" .And. GDFieldGet("JAY_STATUS", nLin) == "2"
					MsgStop(STR0031,STR0017)//"Esta disciplina não poderá ter o Tipo de Grade como Optativa, pois foi configurada como Tipo obrigatória."//"Atenção"
					lRet := .F.
				EndIf
			endif 
		Else
			For nInd:=1 To Len(aInconsist)                                                      
				If aInconsist[nInd][2] == "1" .or. GDFieldGet("JAY_TIPO", nLin) == "1"
					Help(" ",1,"ACAA210_05") // Codigo de Disciplina ja informado
					lRet := .f. 
				EndIf
			Next nInd
		endif
	endif

EndIf

//Somente entra pra validar a carga total das disciplinas qdo. nao for validacao na troca de linha e sim na confirmacao da tela,
//pois se validar na troca de linha nao permite que as disciplinas sejam alteradas caso a carga do periodo letivo tenha diminuido (JAW_CARGA)
If lRet .and. !lValLin
   If JAY->( FieldPos("JAY_COMP") ) == 0

		For nInd:=1 To Len(aCols)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de entrada para controlar se a carga horária das		   ³
			//³ disciplinas "Optativas" serão somadas na carga horária total	³
			//³ do período letivo. O parametro tem que estar MV_ACDISOP = .T.	³
			//³ ParamIXB[1] = Linha do aCols 											³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lA210HrOpt .And. lDisOp
				lHrOpt := ExecBlock("A210HrOpt", .F., .F., {nInd})
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ8¿
			//³verfica se o valor da carga é maior que zero³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ8Ù
			If GDFieldGet("JAY_CARGA",nInd) <= 0 .and. aCols[nInd,len(aHeader)+1] == .F.
				MsgAlert(STR0129) // "O Valor da carga horária deve ser superior a 0"   
				Return(.F.)
			EndIf            

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua o calculo total das cargas horarias e guarda no array.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  !GDDeleted(nInd) .And. !Empty(acols[nInd][nPosDis])
				nPos := aScan( aTotCarga, {|x| x[1]+x[2] == aCols[nInd,nPosPerLet]+AllTrim(aCols[nInd,nPosHabili])} )
				if nPos > 0
					If aCols[nInd,GDFieldPos("JAY_TIPO")] == "1"
						aTotCarga[nPos,3] += aCols[nInd,GDFieldPos("JAY_CARGA")]				//Obrigatorio
					ElseIf !lHrOpt
						aTotCarga[nPos,4] += aCols[nInd,GDFieldPos("JAY_CARGA")]				//Optativo
					Endif
				else
					Aadd (aTotCarga, {aCols[nInd,nPosPerLet],AllTrim(aCols[nInd,nPosHabili]),0,0})
					If aCols[nInd,GDFieldPos("JAY_TIPO")] == "1"
						aTotCarga[Len(aTotCarga),3] += aCols[nInd,GDFieldPos("JAY_CARGA")]	//Obrigatorio
					ElseIf !lHrOpt
						aTotCarga[Len(aTotCarga),4] += aCols[nInd,GDFieldPos("JAY_CARGA")]  //Optativo
					Endif
				endif
			Else
				Aadd (aTotCarga, {"","",0,0}) //Somente para nao perder a referencia na validacao acima (aTotCarga[nInd])
			EndIf
		Next
	
	Endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de Entrada para substituir a validação padrão da carga horaria ³
	//³do sistema. Parametro enviados:                              		³
	//³ParamIXB[1] = "1" - Curso Padrao / "2" - Grade Curricular Curs.Padrao³
	//³ParamIXB[2] = aTotCarga - Carga Horaria                       		³
	//³				 aTotCarga[n,1] - Carga Horaria Obrigatoria        		³	
	//³				 aTotCarga[n,2] - Carga Horaria Optativa        		³	
	//³ParamIXB[3] = aCargaHab - Carga Horaria Total por habilitacao 		³
	//³				 aCargaHab[n,1] = Codigo da Habilitacao                 ³
	//³				 aCargaHab[n,2] = Carga Horaria Total da Habilitacao    ³
	//³Obs. So eh passado o terceiro padrao quando for inc/alt/exc quando a ³
	//³opcao for grade curricular o primeiro padrao eh "2" e nao existe o   ³
	//³terceiro parametro.                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If .F. //ExistBlock("AC210Carga")
		//Esse Ponto de Entrada foi retirado temporariamente por ter sido modificada a estrutura do Array "aTotCarga"
		//ate que seja informado para todos os clientes sobre essa alteracao
		lRet := ExecBlock("AC210Carga", .F., .F., { "2", aTotCarga } )
	Else
		If lRet
			dbSelectArea("JAW")
			dbSetOrder(1)
			
			MsSeek(xFilial("JAW") + JAF->(JAF_COD+JAF_VERSAO))			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Varre todos os periodos verificando se o total de horas e valido ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While lRet .And. !JAW->(EOF()) .And. xFilial("JAF") + JAF->(JAF_COD+JAF_VERSAO) == xFilial("JAW") + JAW->(JAW_CURSO+JAW_VERSAO)
				
				nPos := aScan( aTotCarga, {|x| x[1]+x[2] == JAW->JAW_PERLET+AllTrim(JAW->JAW_HABILI)} )				
                If nPos > 0
					if (aTotCarga[nPos][3] + iif(lDisOp, aTotCarga[nPos][4], 0))  > JAW->JAW_CARGA
						if !lMvLiber 
							Aviso( STR0017, iif(lDisOp,STR0101,STR0099) +" "+ JAW->JAW_PERLET +".", {"Ok"} )	//"Atenção!"###"A carga horária das Disciplinas Obrigatórias excedem a carga horária total do Período Letivo ##."
							lRet := .F.
						endif
					endif
				endif				
				JAW->(dbSkip())
			EndDo
		EndIf
		
		if lRet .And. lA210VCarga
			lRet := ExecBlock( "A210VCarga", .F., .F., { .T. } )
		endif
	Endif
Endif                    


Return( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210GraTOk³ Autor ³ Priscila Arruda Prado³ Data ³ 22/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida Linhas da Getdados - Periodo X Disciplinas          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210GraTOk()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210GraTOk()
Local lRet        := .T.	// Conteudo de retorno
Local nInd        := 0	 	// Indexador de laco For/Next
Local aTotCarga	  := {{"", "", 0, 0}} // Total de carga horaria das disciplinas. Estrutura: {per.let, habili, carga obrig., carga optativa}
Local nPosDis     := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_CODDIS" } )
Local nPosPerLet  := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_PERLET" } )
Local nPosHabili  := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_HABILI" } )
Local nPos		  	:= 0
Local lDisOp    	:= GetNewPar("MV_ACDISOP",.F.) //Computa disciplinas optativas para validar a carga horária total do curso
Local lA210HrOpt  := ExistBlock("A210HrOpt")
Local lHrOpt		:= .F.

For nInd:=1 To Len(aCols)
	If  !A210GraLOk(nInd, .F.)
		lRet := .F.
		Exit
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada para controlar se a carga horária das		   ³
		//³ disciplinas "Optativas" serão somadas na carga horária total	³
		//³ do período letivo. O parametro tem que estar MV_ACDISOP = .T.	³
		//³ ParamIXB[1] = Linha do aCols 											³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lA210HrOpt .And. lDisOp
			lHrOpt := ExecBlock("A210HrOpt", .F., .F., {nInd})
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua o calculo total das cargas horarias e guarda no array.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If  !GDDeleted(nInd) .And. !Empty(aCols[nInd][nPosDis])
			nPos := aScan( aTotCarga, {|x| x[1]+x[2] == aCols[nInd,nPosPerLet]+AllTrim(aCols[nInd,nPosHabili])} )
			if nPos > 0
				If aCols[nInd,GDFieldPos("JAY_TIPO")] == "1"
					aTotCarga[nPos,3] += aCols[nInd,GDFieldPos("JAY_CARGA")]					//Obrigatorio
				ElseIf !lHrOpt
					aTotCarga[nPos,4] += aCols[nInd,GDFieldPos("JAY_CARGA")]					//Optativo
				Endif
			else
				Aadd (aTotCarga, {aCols[nInd,nPosPerLet],AllTrim(aCols[nInd,nPosHabili]),0,0})
				If aCols[nInd,GDFieldPos("JAY_TIPO")] == "1"
					aTotCarga[Len(aTotCarga),3] += aCols[nInd,GDFieldPos("JAY_CARGA")]		//Obrigatorio
				ElseIf !lHrOpt
					aTotCarga[Len(aTotCarga),4] += aCols[nInd,GDFieldPos("JAY_CARGA")]		//Optativo
				Endif
			endif
		EndIf
	EndIf
	
Next

If lRet
	dbSelectArea("JAW")
	dbSetOrder(1)
	
	DbSeek(xFilial("JAW") + JAF->JAF_COD + JAF->JAF_VERSAO)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Varre todos os periodos verificando se o total de horas e valido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While lRet .And. !JAW->(EOF()) .And. xFilial("JAF") + JAF->JAF_COD + JAF->JAF_VERSAO == xFilial("JAW") + JAW->JAW_CURSO + JAW->JAW_VERSAO
		
		nPos := aScan( aTotCarga, {|x| x[1]+x[2] == JAW->JAW_PERLET+AllTrim(JAW->JAW_HABILI)} )				
        
		If nPos > 0
			if ( aTotCarga[nPos][3] + iif(lDisOp,aTotCarga[nPos][4],0) )  < JAW->JAW_CARGA
				if !lMvLiber 
					Help(" ",1,"ACAA210_01") // Carga horaria total das disciplinas diferente da carga horaria total do periodo
					lRet := .F.
				endif
			endif
		Else
			if !lMvLiber 
				Help(" ",1,"ACAA210_01") // Carga horaria total das disciplinas diferente da carga horaria total do periodo
				lRet := .F.
			endif
		Endif			
		JAW->(dbSkip())
	EndDo
	
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210GRAVADE ³ Autor ³ Priscila Arruda Prado³ Data ³ 22/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua gravacao ou exclui dados referentes a tabela 			³±±
±±³          ³JAY(Curso X Grade Curricular)  								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210GRAVADE()    					    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPN1 - Opcao da mBrowse                                     ³±±
±±³          ³ EXPC1 - Periodo Letivo                                       ³±±
±±³          ³ EXPL1 - Atualiza grade de disciplinas                        ³±±
±±³          ³ EXPC2 - Codigo da Habilitacao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210GRAVADE(nOpc,nPerlet,lAtuGrade,cHabilitacao)
Local lRet      := .T.	// Conteudo de retorno
Local nInd      := 0	// Indexador de laco For/Next
Local nExc      := 0
Local nMem      := 0	// Indexador de laco For/Next
Local lIncMemo  := .f.	// Determina se o campo se trata de uma inclusao de campo memo
Local nCpo      := 0	// Indexador de laco For/Next para gravacao de campos
Local nPosCpo   := 0	// Posicao de um determinado campo no aCols
Local i         := 0   
Local j         := 0
Local lAtuDados := .F.	// Define se efetua ou nao gravacao dos dados referentes ao aCols
Local aDisAlt	:= {}	// Disciplinas alteradas
Local nPosCodDis := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_CODDIS" } )
Local nPosCodPer := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_PERLET" } )
Local nPosCodHab := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_HABILI" } )
Local nPosCodMat := aScan( aHeaderJFK, { |x| Alltrim(x[2])=="JFK_CODMAT" } )
Local nPosQtd := aScan( aHeaderJFK, { |x| Alltrim(x[2])=="JFK_QTDE" } )
Local cQuery	:= "" 
Local nJFK      := 0	// Indexador de laco For/Next
Local lAtuJAS   := .F.  // indica se um item deve ser adicionado ou nao ao array aAtuJAS
Local aAtuJAS   := {}	// array que contem os dados que deverao ser atualizados na JAS (curso vigente)
Local cVersao   := M->JAF_VERSAO //Posicione("JAF",6,xFilial("JAF")+"1"+JAF->JAF_COD,"JAF_VERSAO")
Local lSeek
Local lValtPer  := .f.
Local cDiscIn	:= ""
Local cItem		:= ""

Default lAtuGrade := .F.

if nOpc <> 5	

	Begin Transaction
	//Valida alterações de Grade pegando as Disciplinas que estão
	//diferentes durante as inclusões atuais e a grade original
	//das Disciplinas na tabela JAY  
	lValtPer := AC210vDisc()
	cItem	 := STRZERO(0,TamSx3("JAY_ITEM")[1])
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza tabela de disciplinas do curso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAY->( dbSetOrder( 1 ) ) // Ordem: Codigo do Curso + Versao + Periodo Letivo + Habilitacao + Codigo da Disciplina
	For nInd:=1 To Len(aCols)
	
		// Monta string para conferir, ao final, se sobrou linhas na JAY que precisem ser removidas da grade.
		cDiscIn += ", '"+aCols[nInd][nPosCodPer]+aCols[nInd][nPosCodHab]+aCols[nInd,nPosCodDis]+"'"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca e posiciona no periodo letivo da disciplina ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAW->( dbSetOrder(1) )   		// Ordem: Codigo do Curso + Versao + Periodo Letivo
		JAW->(dbSeek( xFilial("JAW")+M->JAF_COD+M->JAF_VERSAO+aCols[nInd][nPosCodPer]+aCols[nInd][nPosCodHab]))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Remove as disciplinas que foram deletadas da tela de Pre Requisitos ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBZ->( dbSetOrder(1) )
		for i := 1 to len( aReqDels )
			while JBZ->(dbSeek(xFilial("JBZ")+M->JAF_COD+M->JAF_VERSAO+JAW->JAW_PERLET+JAW->JAW_HABILI+aReqDels[i,1]+aReqDels[i,2]))
				JBZ->( RecLock("JBZ",.F.) )
				JBZ->( dbDelete() )
				JBZ->( msUnlock() )
			end
		next i		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui, Atualiza ou Inclui Dados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JAY->( dbSeek(xFilial("JAY")+M->JAF_COD+M->JAF_VERSAO+JAW->JAW_PERLET+JAW->JAW_HABILI+aCols[nInd,nPosCodDis]) )
			If GDDeleted(nInd)
				AC210ExcDi( JAY->JAY_CURSO, JAY->JAY_VERSAO, JAY->JAY_PERLET, JAY->JAY_HABILI, JAY->JAY_CODDIS,,lVAltPer )
				nExc ++
				lAtuDados := .F.
			Else		
				//if JAY->JAY_CODDIS == aCols[nInd,nPosCodDis]
				//	AC210ExcDi( JAY->JAY_CURSO, JAY->JAY_VERSAO, JAY->JAY_PERLET, JAY->JAY_HABILI, JAY->JAY_CODDIS, .F.,lVAltPer )
				//endif
				RecLock("JAY",.F.)
				lAtuDados := .T.
			EndIf	
		ElseIf !GDDeleted(nInd) .And. !Empty(acols[nInd][nPosCodDis])
			
			//JAY->( dbSeek( xFilial("JAY")+M->JAF_COD+M->JAF_VERSAO ) )
			//while JAY->( !eof() .and. JAY_FILIAL+JAY_CURSO+JAY_VERSAO == xFilial("JAY")+M->JAF_COD+M->JAF_VERSAO )
			//	if JAY->JAY_CODDIS == aCols[nInd,nPosCodDis] .and. JAY->JAY_PERLET <> aCols[nInd,nPosCodPer]
			//		AC210ExcDi( JAY->JAY_CURSO, JAY->JAY_VERSAO, JAY->JAY_PERLET, JAY->JAY_HABILI, aCols[nInd,nPosCodDis],,lVAltPer )
			//	endif
			//	JAY->( dbSkip() )
			//end
			
			RecLock("JAY",.T.)
			
			JAY->JAY_FILIAL := xFilial("JAY")
			JAY->JAY_CURSO  := M->JAF_COD
			JAY->JAY_VERSAO := M->JAF_VERSAO
			JAY->JAY_PERLET := JAW->JAW_PERLET
			JAY->JAY_HABILI := JAW->JAW_HABILI
			JAY->JAY_CODDIS := aCols[nInd][nPosCodDis]
			JAY->JAY_ITEJAW := JAW->JAW_ITEM
			
			lIncMemo  := .T.
			lAtuDados := .T.
			
		EndIf
		
		If lAtuDados
			
			AAdd( aDisAlt, { aCols[nInd,GDFieldPos("JAY_CODDIS")], JAY->JAY_ITEM, .T., .T., .T., .T., .T. } )
			cItem := Soma1(cItem,TamSx3("JAY_ITEM")[1])       
			
			JAY->JAY_ITEM   := cITem 
			JAY->JAY_CODDIS := aCols[nInd][nPosCodDis]
			
			For nCpo:=1 To JAY->( FCount() )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³grava somente se o campo da estrutura existe no aCols³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPosCpo := GDFieldPos(JAY->(Field(nCpo)))
				
				If (nPosCpo) > 0 .or. (AllTrim(JAY->(Field(nCpo)))== "JAY_ITEM")
					If AllTrim(Field(nCpo))== "JAY_ITEM"
						JAY->( FieldPut(nCpo,cItem ))
					Elseif Alltrim(Field(nCpo)) == "JAY_VERSAO"
						JAY->JAY_VERSAO := JAW->JAW_VERSAO
					Else
						JAY->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
					EndIf
				EndIf
				
			Next nCpo
			
			JAY->( msUnLock() )
			
			cQuery := "select JAY_CARGA, JAY_TIPO, JAY_FRQMIN, JAY_QTDFAT, JAY_VALOR "
			cQuery += "  from " + RetSQLName("JAY") + " JAY "
			cQuery += " where JAY_FILIAL = '"+xFilial("JAY")+"' "
			cQuery += "   and JAY_CURSO  = '"+M->JAF_COD+"' "
			cQuery += "   and JAY_VERSAO = '"+M->JAF_VERSAO+"' "
			cQuery += "   and JAY_PERLET = '"+JAY->JAY_PERLET+"' "
			cQuery += "   and JAY_HABILI = '"+JAY->JAY_HABILI+"' "
			cQuery += "   and JAY_CODDIS = '"+JAY->JAY_CODDIS+"' "
			cQuery += "   and D_E_L_E_T_ = ' ' "
			
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )
			
			TCSetField( "QRY", "JAY_CARGA" , "N", TamSX3("JAY_CARGA")[1] , TamSX3("JAY_CARGA")[2] )
			TCSetField( "QRY", "JAY_FRQMIN", "N", TamSX3("JAY_FRQMIN")[1], TamSX3("JAY_FRQMIN")[2] )
			TCSetField( "QRY", "JAY_QTDFAT", "N", TamSX3("JAY_QTDFAT")[1], TamSX3("JAY_QTDFAT")[2] )
			TCSetField( "QRY", "JAY_VALOR" , "N", TamSX3("JAY_VALOR")[1] , TamSX3("JAY_VALOR")[2] )
			
			if QRY->( !eof() )
				aDisAlt[len(aDisAlt),3] := QRY->JAY_CARGA  <> JAY->JAY_CARGA
				aDisAlt[len(aDisAlt),4] := QRY->JAY_TIPO   <> JAY->JAY_TIPO
				aDisAlt[len(aDisAlt),5] := QRY->JAY_FRQMIN <> JAY->JAY_FRQMIN
				aDisAlt[len(aDisAlt),6] := QRY->JAY_QTDFAT <> JAY->JAY_QTDFAT
				aDisAlt[len(aDisAlt),7] := QRY->JAY_VALOR  <> JAY->JAY_VALOR
			endif
			
			QRY->( dbCloseArea() )
			dbSelectArea("JAY")
			
			For nCpo := 1 to Len(aReqItens)
				
				If aReqItens[nCpo][1] == aCols[nInd][nPosCodDis] .and. aReqItens[nCpo,3] == 0
					
					JBZ->(RecLock("JBZ",.T.))
					JBZ->JBZ_FILIAL := xFilial("JBZ")
					JBZ->JBZ_CURSO  := M->JAF_COD
					JBZ->JBZ_VERSAO := M->JAF_VERSAO
					JBZ->JBZ_PERLET := JAW->JAW_PERLET
					JBZ->JBZ_HABILI := JAW->JAW_HABILI
					JBZ->JBZ_CODDIS := aCols[nInd][nPosCodDis]
					JBZ->JBZ_PREREQ := aReqItens[nCpo][2]
					
					JBZ->(MsUnLock())
					
				EndIf
				
			Next nCpo
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza campos memo se for inclusao ou alteracao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("aMemos") == "A"
				
				For nMem := 1 To Len(aMemos)
					cMemo := aCols[nInd][GDFieldPos(aMemos[nMem][2])]
					If	lIncMemo	//Inclusao
						MSMM(,TamSx3(aMemos[nMem][2])[1],,cMemo,1,,,"JAY",aMemos[nMem][1])
					Else
						MSMM(&(aMemos[nMem,1]),TamSx3(aMemos[nMem][2])[1],,cMemo,1,,,"JAY",aMemos[nMem][1])
					EndIf
				Next
			EndIf
			
			lAtuDados := .f.
			
		Endif
		
		// Pesquisar se existe algum curso vigente definido para o curso + versao
		JAH->( dbSetOrder(4) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Obtem um array contendo os dados que deverao ser atualizados no curso vigente ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JAH->( dbSeek( xFilial("JAH")+M->JAF_COD+M->JAF_VERSAO ) ) .and. lAtuGrade
			lAtuJAS := .T.
			For j := 1 To Len(aAtuJAS)
				If aAtuJAS[j][1] == M->JAF_COD .And. aAtuJAS[j][2] == M->JAF_VERSAO .And. aAtuJAS[j][3] == JAW->JAW_PERLET .And. aAtuJAS[j][4] == JAW->JAW_HABILI
			    	lAtuJAS := .F.
			    	Exit
			 	EndIf
			Next
			if lAtuJAS
				aAdd(aAtuJAS, { M->JAF_COD, M->JAF_VERSAO, JAW->JAW_PERLET, JAW->JAW_HABILI, aDisAlt})
			EndIf
		EndIf
		
		
	Next nInd
	
	cDiscIn := Subs( cDiscIn, 2 )
	
	// Verifica linhas na JAY que não existem mais na aCols para eliminar
	cQuery := "select JAY_PERLET, JAY_HABILI, JAY_CODDIS "
	cQuery += "  from " + RetSQLName("JAY") + " JAY "
	cQuery += " where JAY_FILIAL = '"+xFilial("JAY")+"' "
	cQuery += "   and JAY_CURSO  = '"+M->JAF_COD+"' "
	cQuery += "   and JAY_VERSAO = '"+M->JAF_VERSAO+"' "
	if lMSSQL
		cQuery += "   and JAY_PERLET + JAY_HABILI + JAY_CODDIS not in ("+cDiscIn+") "
	elseif lMySQL
		cQuery += "   and Concat( JAY_PERLET, JAY_HABILI, JAY_CODDIS ) not in ("+cDiscIn+") "
	else
		cQuery += "   and JAY_PERLET || JAY_HABILI || JAY_CODDIS not in ("+cDiscIn+") "
	endif
	cQuery += "   and D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )	
	
	while QRY->( !eof() )
		AC210ExcDi( M->JAF_COD, M->JAF_VERSAO, QRY->JAY_PERLET, QRY->JAY_HABILI, QRY->JAY_CODDIS )
		QRY->( dbSkip() )
	end
	
	QRY->( dbCloseArea() )
	dbSelectArea("JAF")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza todos os cursos vigentes cadastrados com este curso e versao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !lVAltPer
		For j := 1 to Len(aAtuJAS)
			MsgRun( STR0019, STR0020, { || A210GradVig( aAtuJAS[j][1], aAtuJAS[j][2], aAtuJAS[j][3], aAtuJAS[j][4], aAtuJAS[j][5]) } )
		Next j
	endif
	
	If lExistJFK
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualizar a tabela JFK (Disciplinas x Materiais)                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		
		//Carrega variáveis caso não tenham sido carregada ainda.
		While Len(aColsJFK) <> Len(aCols)
			aadd(aColsJFK,{})
		End	
	
		dbSelectArea("SX3")
		MsSeek("JFK")
		If len(aHeaderJFK) == 0
			While !Eof() .And. (x3_arquivo == "JFK")
				If X3USO(x3_usado) .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$"JFK_CODMAT|JFK_DESMAT|JFK_QTDE"
					nUsado++
					Aadd(aHeaderJFK,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
						x3_tamanho, x3_decimal, x3_valid,;
						x3_usado, x3_tipo, x3_arquivo, x3_context } )
				EndIf
				dbSkip()
			Enddo
		EndIf
		
		dbSelectArea("JFK")
		JFK->(dbSetOrder(1)) //JFK_FILIAL+JFK_CURSO+JFK_VERSAO+JFK_PERLET+JFK_CODDIS+JFK_CODMAT
		
		For nInd:=1 To Len(aCols)
			If GDDeleted(nInd)
				//Excluir caso exista na JFK			
				while JFK->(dbSeek(xFilial("JFK")+JAF->JAF_COD+JAW->JAW_VERSAO+JAW->JAW_PERLET+aCols[nInd][nPosCodDis])) 
					JFK->( RecLock("JFK",.F.) )
					JFK->( dbDelete() )
					JFK->( msUnlock() )
				end
			Else
				//Incluir caso exista no acolsJFK
				aColsJAY   := aClone(aCols)
				aHeaderJAY := aClone(aHeader)
				
				aHeader := aClone(aHeaderJFK)
				aCols   := aClone(aColsJFK[nInd])
		
				If !Empty( aCols )
					For nJFK :=1 To Len(aCols)
						If GDDeleted(nJFK)
							If JFK->(dbSeek(xFilial("JFK")+JAF->JAF_COD+JAW->JAW_VERSAO+JAW->JAW_PERLET+aColsJAY[nInd][nPosCodDis]+aCols[nJFK][nPosCodMat])) 
								JFK->( RecLock("JFK",.F.) )
								JFK->( dbDelete() )
								JFK->( msUnlock() )
							end	
						Else
							If JFK->(dbSeek(xFilial("JFK")+JAF->JAF_COD+JAF->JAF_VERSAO+JAW->JAW_PERLET+aColsJAY[nInd][nPosCodDis]+aCols[nJFK][nPosCodMat])) 
								JFK->( RecLock("JFK",.F.) )
								JFK->JFK_QTDE := aCols[nJFK][nPosQtd]
								JFK->( msUnlock() )
							Else
								JFK->( RecLock("JFK",.T.) ) 
								JFK->JFK_FILIAL := xFilial("JFK")
								JFK->JFK_CURSO := JAF->JAF_COD
								JFK->JFK_VERSAO := JAF->JAF_VERSAO
								JFK->JFK_PERLET := JAW->JAW_PERLET
								JFK->JFK_CODDIS := aColsJAY[nInd][nPosCodDis]
								JFK->JFK_CODMAT := aCols[nJFK][nPosCodMat]
								JFK->JFK_QTDE := aCols[nJFK][nPosQtd]
								JFK->( msUnlock() )										
							end	
						EndIf
				    Next nJFK
				    
				EndIf
				aHeader := aClone(aHeaderJAY)
				aCols   := aClone(aColsJAY)
			EndIf
		Next nInd
	Endif
	End Transaction
	
EndIf

dbSelectArea("JAF")

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210CurVig  | Autor ³ Marco Aurelio        ³ Data ³ 22/03/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se existe Curso Vigente relacionado ao Curso Padrao 	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210CurVig()    				   	        				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 - .T.: Indica que deve apenas validar se existe curso  ³±±
±±³          ³               vigente.                                       ³±±
±±³          ³         .F.: Deve verificar se o curso padrao pode ser       ³±±
±±³          ³              excluido, de acordo com sua utilizacao pelo     ³±±
±±³          ³              sistema.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210CurVig( lCurVig )

local lRet   := .T.
local aArea  := GetArea()
local cQuery := ""

Default lCurVig := .T.

JAH->( dbSetOrder( 4 ) )   	// Ordem: Curso Padrao + Versao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se lCurVig for .T., retorna .T. quando achar um curso vigente correspondente ao curso padrao, caso seja ³
//³ para validar se o curso padrao pode ser excluido, retorna .T. se o curso padrao puder ser exlcuido.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lCurVig
	
	lRet := JAH->( dbSeek( xFilial("JAH") + M->JAF_COD + M->JAF_VERSAO ) )
	
else
	
	lRet := JAH->( dbSeek( xFilial("JAH") + M->JAF_COD + M->JAF_VERSAO ) )
	
	JB3->( dbSetOrder( 1 ) )	// JB3_FILIAL+JB3_CURSO+JB3_VERSAO+JB3_PERLET+JB3_ANO+JB3_PERIOD+JB3_CODDIS
	JCF->( dbSetOrder( 1 ) )	// JCF_FILIAL + JCF_CURSO + DTOS(JCF_DATA1)
	
	if ! lRet
		lRet := JB3->( dbSeek( xFilial( "JB3" ) + M->JAF_COD + M->JAF_VERSAO ) )
	endif
	
	if ! lRet      
		//Verifica se existem mais versoes do curso padrao
		cQuery := "Select Count(*) QUANT "
		cQuery += "  From " + RetSqlName("JAF") + " JAF "
		cQuery += " Where JAF.JAF_FILIAL = '" + xFilial("JAF")  + "' "
		cQuery += "   and JAF.JAF_COD = '" + M->JAF_COD + "' "
		cQuery += "   and JAF.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery( cQuery )
		If Select("QRYEXC") > 0 
			QRYEXC->( dbCloseArea() )		
		EndIf
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
		TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
		                                 
		If JCF->( dbSeek( xFilial( "JCF" ) + M->JAF_COD ) ) .and. QRYEXC->QUANT == 1
			lRet := .T.
		Else
			lRet := .F.
		EndIf	
		
		QRYEXC->( dbCloseArea() )
	
	endif
	
	if ! lRet
		
		cQuery := "Select Count(*) QUANT "
		cQuery += "  From " + RetSqlName("JDD") + " JDD "
		cQuery += " Where JDD_FILIAL = '" + xFilial("JDD")  + "' "
		cQuery += "   and JDD_CURSO = '" + M->JAF_COD + "' "
		cQuery += "   and D_E_L_E_T_ != '*' "
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
		TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
		
		lRet := ( QRYEXC->QUANT # 0 )
		
		QRYEXC->( dbCloseArea() )
		
	endif
	
	if ! lRet
		
		cQuery := "Select Count(*) QUANT "
		cQuery += "  From " + RetSqlName("JD3") + " JD3 "
		cQuery += " Where JD3_FILIAL = '" + xFilial("JD3")  + "' "
		cQuery += "   and JD3_CURSO = '" + M->JAF_COD + "' "
		cQuery += "   and D_E_L_E_T_ != '*' "
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
		TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
		
		lRet := ( QRYEXC->QUANT # 0 )
		
		QRYEXC->( dbCloseArea() )
		
	endif
	
	if ! lRet
		
		cQuery := "Select Count(*) QUANT "
		cQuery += "  From " + RetSqlName("JCJ") + " JCJ "
		cQuery += " Where JCJ_FILIAL = '" + xFilial("JCJ")  + "' "
		cQuery += "   and JCJ_CURSO = '" + M->JAF_COD + "' "
		cQuery += "   and JCJ_VERSAO = '" + M->JAF_VERSAO + "' "
		cQuery += "   and D_E_L_E_T_ != '*' "
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
		TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
		
		lRet := ( QRYEXC->QUANT # 0 )
		
		QRYEXC->( dbCloseArea() )
		
	endif
	
	if ! lRet
		
		cQuery := "Select Count(*) QUANT "
		cQuery += "  From " + RetSqlName("JC8") + " JC8 "
		cQuery += " Where JC8_FILIAL = '" + xFilial("JC8")  + "' "
		cQuery += "   and JC8_CURSO = '" + M->JAF_COD + "' "
		cQuery += "   and JC8_VERSAO = '" + M->JAF_VERSAO + "' "
		cQuery += "   and D_E_L_E_T_ != '*' "
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
		TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )
		
		lRet := ( QRYEXC->QUANT # 0 )
		
		QRYEXC->( dbCloseArea() )
		
	endif
	
endif

RestArea( aArea )

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A210PreReqºAutor  ³Edney S. de Souza   º Data ³  04/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Traz os pré-requisitos daquela ocorrência                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function a210PreReq(aLocReq)
Local nReq := 1
Local nPosDis := Ascan( aHeader, { | x | AllTrim(x[2]) == "JAY_CODDIS" } )   // Posicao do campo Turma no aCols

Local cDisciplina := Space(TamSX3("JBZ_PREREQ")[1])

If ! Empty(Readvar()) .and. ! "JAY" $ Readvar()
	Return NIL
EndIf

If Empty(n) .or. n > Len(aCols) .or. empty(nPosDis) .or. empty(aCols[n][nPosDis])
	Return NIL
EndIf

JBZ->(dbSetOrder(1))
JBZ->(dbSeek(xFilial("JBZ")+JAF->JAF_COD+JAF->JAF_VERSAO))

If Empty(aReqItens)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pega os pre-requisitos de todas as disciplina constantes no periodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !JBZ->(Eof()) .and. JBZ->JBZ_FILIAL+JBZ->JBZ_CURSO+JBZ->JBZ_VERSAO == xFilial("JBZ")+JAF->JAF_COD+JAF->JAF_VERSAO
		
		Aadd(aReqItens,{JBZ->JBZ_CODDIS,JBZ->JBZ_PREREQ,1})
		
		JBZ->(DbSkip())
		
	EndDo
	
EndIF

aLocReq := {}
For nReq:=1 to Len(aReqItens)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera array a ser exibido na ListBox somente dos pre-requisitos relacionados ³
	//³a disciplina da posicao atual do aCols.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (aReqItens[nReq][1] == aCols[n][nPosDis])
		
		aadd(aLocReq,{aReqItens[nReq][2],Posicione("JAE",1,xFilial("JAE")+aReqItens[nReq][2],"JAE_DESC"),nReq})
		
	EndIf
	
Next nReq

If Empty(aLocReq)
	aLocReq := {{Space(TamSX3("JBZ_PREREQ")[1]),"",0}}
EndIf

DEFINE MSDIALOG oReqWindow TITLE STR0014 FROM 10,15 TO 270,280 OF GetWndDefault() PIXEL

@ 2,2 LISTBOX oReq FIELDS HEADER STR0015 FIELDSIZES 256 SIZE 130,105  PIXEL OF oReqWindow

oReq:SetArray(aLocReq)
oReq:bChange := {||oReq:Refresh()}
oReq:bLine := { || {aLocReq[oReq:nAt][2]}}

@ 115,3 MSGET cDisciplina SIZE 40,10 F3 "JAE" PIXEL OF oReqWindow

DEFINE SBUTTON FROM 115,045 TYPE 4 ACTION { || a210AddReq(@aLocReq,@cDisciplina,@oReq,@nPosDis,aCols,n,JAF->JAF_COD,JAF->JAF_VERSAO) } ENABLE PIXEL OF oReqWindow

DEFINE SBUTTON FROM 115,075 TYPE 3 ACTION { || a210DelReq(@aLocReq,@cDisciplina,@oReq,@nPosDis,aCols,n) } ENABLE PIXEL OF oReqWindow

DEFINE SBUTTON FROM 115,105 TYPE 1 ACTION oReqWindow:End()ENABLE PIXEL OF oReqWindow

ACTIVATE MSDIALOG oReqWindow CENTERED

For nReq := 1 to Len(aLocReq)
	
	If !Empty(aLocReq[nReq][1]) .and. aScan( aReqItens, {|x| x[1]+x[2] == aCols[n,nPosDis]+aLocReq[nReq,1]} ) == 0
		Aadd(aReqItens,{aCols[n][nPosDis],aLocReq[nReq][1],0})
	EndIf
	
Next nReq

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A210AddReqºAutor  ³Edney Souza         º Data ³  08/11/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Adiciona pre-requisitos no Array                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA210                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a210AddReq(aLocReq,cDisciplina,oReq,nPosDis,aCols,n,cCurso,cVersao)

If Empty(cDisciplina) .or. cDisciplina = aCols[n][nPosDis]
	Return NIL
EndIf

JC8->(dbSetOrder(1))
if ! JC8->(dbSeek(xFilial("JC8")+cDisciplina+aCols[n][nPosDis]+cCurso+cVersao))  .and. ! JC8->(dbSeek(xFilial("JC8")+aCols[n][nPosDis]+cDisciplina+cCurso+cVersao))
	
	If Ascan(aLocReq,{|x| x[1]=cDisciplina})=0
		
		If Empty(aLocReq[1][1])
			aLocReq[1][1] := cDisciplina
			aLocReq[1][2] := Posicione("JAE",1,xFilial("JAE")+cDisciplina,"JAE_DESC")
			aLocReq[1][3] := 0
		Else
			
			aadd(aLocReq,{cDisciplina,Posicione("JAE",1,xFilial("JAE")+cDisciplina,"JAE_DESC"),0})
			
			oReq:nLogicLen ++
			
		EndIf
		
		oReq:Refresh()
		
	EndIf
	
endif

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A210DelReqºAutor  ³Edney Souza         º Data ³  08/11/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Deleta pre-requisitos do Array                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA210                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a210DelReq(aLocReq,cDisciplina,oReq,nPosDis,aCols,n)
Local nCpo       := 0
Local lExistJI1	:= TCCanOpen(RetSqlName("JI1"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir controle de componente a tabela utilizada e a JHZ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExistJI1 //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
	nPosDis := Ascan( oGetComp:aHeader, { | x | AllTrim(x[2]) == "JHZ_CODDIS" } )   	// Posicao do campo Turma no aCols
	aAdd( aReqDels, { oGetComp:aCols[oGetComp:nAT][nPosDis] , aLocReq[oReq:nAt,1] } )
Else
	aAdd( aReqDels, { GDFieldGet("JAY_CODDIS"), aLocReq[oReq:nAt,1]} )
EndIf

If Len(aLocReq) > 1
	aDel(aLocReq,oReq:nAt)
	aSize(aLocReq,len(aLocReq)-1)
Else
	aLocReq := {{Space(TamSX3("JBZ_PREREQ")[1]),"",1}}
EndIf

For nCpo := 1 to Len(aReqItens)
	
	If aReqItens[nCpo][1] == aReqDels[1][1] .and. aReqItens[nCpo][2] == aReqDels[1][2]  .and. aReqItens[nCpo,3] == 0
		
		aDel(aReqItens, nCpo)
		aSize(aReqItens,len(aReqItens)-1)
		
	EndIf
	
Next nCpo

oReq:Refresh()

Return NIL



/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210VldOpta | Autor ³ Marco Aurelio        ³ Data ³ 05/06/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida entrada do campo de disciplinas optativas    			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210VldOpta()  				   	        				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210VldOpta()
Local lRet     := .t.
Local cCampo   := ReadVar()
Local nPosOpta := nPosOpta := aScan( aHeader, { |x| Alltrim(x[2])=="JAW_QTDOPT" } )
Local nQtdOpta := &(ReadVar())

//-- Verifica se o campo existe na base para obter o conteudo
If JAW->( FieldPos("JAW_CHOPT") ) > 0 .And. AllTrim( cCampo ) == "M->JAW_CHOPT"
	nPosOpta := aScan( aHeader, { |x| Alltrim(x[2])=="JAW_CHOPT" } )
EndIf

If nQtdOpta > 0
	
	If n > 1 .And. nQtdOpta < aCols[n-1][nPosOpta]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quantidade optativa nao pode ser menor que a informada no periodo anterior ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ",1,"ACAA210_07")		
		lRet := .f.		
	EndIf
	
ElseIf nQtdOpta < 0
	lRet := .f.
EndIf

Return(lRet)



/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210VldConce| Autor ³ Marco Aurelio        ³ Data ³ 16/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Controla a edicao do campo JAF_CONCEI conforme conteudo 		³±±
±±³          ³campo JAF_PROVAO.                                       		³±±
±±³          ³Chamada no X3_WHEN do campo JAF_CONCEI                  		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210VldConce()  				   	        				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210VldConce()
Local lRet := .t. // Conteudo de retorno

If M->JAF_PROVAO # "1" // Diferente de "Sim"
	
	M->JAF_CONCEI := " "
	lRet          := .f.
	
EndIf

Return(lRet)


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210CriAva  | Autor ³ Marco Aurelio          ³ Data ³ 09/09/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Controla a edicao do campo JAF_EQVCON conforme conteudo 		  ³±±
±±³          ³campo JAF_CRIAVA.                                       		  ³±±
±±³          ³Chamada no X3_VALID do campo JAF_CRIAVA                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210CriAva()  				   	        				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210CriAva()
Local lRet := .t. // Conteudo de retorno

If  &(ReadVar()) == "1" // Criterio de avaliacao igual a Nota
	M->JAF_EQVCON := Space(6)
	M->JAF_ECDESC := Space(40)
ElseIf Altera
	M->JAF_EQVCON := JAF->JAF_EQVCON
	M->JAF_ECDESC := Posicione("JDE",1,xFilial("JDE")+JAF->JAF_EQVCON,"JDE_DESCRI")
EndIf

Return(lRet)




/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210EqvCon  | Autor ³ Marco Aurelio          ³ Data ³ 09/09/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Controla a edicao do campo JAF_EQVCON conforme conteudo 		  ³±±
±±³          ³campo JAF_CRIAVA.                                       		  ³±±
±±³          ³Chamada a partir do X3_WHEN do campo JAF_EQVCON                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210EqvCon()  				   	        				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³   	                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210EqvCon()
Local lRet := .t. // Conteudo de retorno

If  M->JAF_CRIAVA # "2" // Criterio de Avaliacao diferente de conceito Nota
	lRet := .f.
EndIf

Return(lRet)



/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A210GradVig | Autor ³ Gustavo Henrique      ³ Data ³ 11/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza a grade de disciplina dos cursos vigentes a partir das³±±
±±³          ³ disciplinas alteradas no curso padrao.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210GradVig() 				   	        				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Curso                                                  ³±±
±±³          ³ EXPC2 - Versao                                                 ³±±
±±³          ³ EXPC3 - Periodo Letivo                                         ³±±
±±³          ³ EXPC4 - Habilitacao                                            ³±±
±±³          ³ EXPA5 - Vetor com disciplinas alteradas                        ³±±
±±³          ³ EXPA6 - Deve atualizar os dados da JAS a partir da JAY         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A210GradVig( cCurso, cVersao, cPerLet, cHabilitacao, aDisAlt, lAtuJAY )

Local cBiblio		:= ""
Local cConteudo		:= ""
Local cItem			:= ""
Local nCont			:= 0
Local nPos			:= 0
Local nPosHabili	:= 0
Local nPosCodDis	:= 0
Local nPosCarga		:= 0
Local nPosPerLet	:= 0
Local nPosTipo		:= 0
Local lAC210CAl  	:= ExistBlock("AC210CAl") 
Local lProcessa     := .T.

Default lAtuJAY := .T.

if lAtuJAY
    nPosHabili  := aScan( aHeader, { |x| AllTrim( x[2] ) == "JAY_HABILI" } )
	nPosCodDis	:= aScan( aHeader, { |x| AllTrim( x[2] ) == "JAY_CODDIS" } )
	nPosCarga	:= aScan( aHeader, { |x| AllTrim( x[2] ) == "JAY_CARGA"  } )
	nPosTipo	:= aScan( aHeader, { |x| AllTrim( x[2] ) == "JAY_TIPO"   } )
	nPosPerLet	:= aScan( aHeader, { |x| AllTrim( x[2] ) == "JAY_PERLET" } )
endif

Begin Transaction
                          
If lAC210CAl
	lProcessa :=  ExecBlock("AC210CAl", .F., .F., {cCurso, cVersao, @aCols, @aHeader } )
EndIf

If !lAC210CAl .Or. (lAC210CAl .And. lProcessa)
               
	// Posiciona tabelas do curso e do periodo letivo corrente
	JAR->( dbSetOrder( 1 ) )
	
	JAY->( dbSetOrder( 1 ) )
	
	JAF->( dbSetOrder( 1 ) )
	JAF->( dbSeek( xFilial( "JAF" ) + cCurso + cVersao ) )
	
	JAW->( dbSetOrder( 1 ) )
	JAW->( dbSeek( xFilial( "JAW" ) + cCurso + cVersao + cPerLet + cHabilitacao) )
	
	JAH->( dbSetOrder( 4 ) )
	JAH->( dbSeek( xFilial( "JAH" ) + cCurso + cVersao ) )
	
	Do While JAH->( ! EoF() .and. JAH_FILIAL == xFilial( "JAH" ) .and. JAH_CURSO == cCurso .and. JAH_VERSAO == cVersao )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza carga horaria do curso vigente ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock( "JAH", .F. )
		JAH->JAH_CARGA := JAF->JAF_CARGA
		JAH->( MsUnlock() )
		
		If JAR->( dbSeek( xFilial( "JAR" ) + JAH->JAH_CODIGO + cPerLet + cHabilitacao) )
			RecLock( "JAR", .F. )
			JAR->JAR_CARGA := JAW->JAW_CARGA
			JAR->( MsUnlock() )
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza as disciplinas do curso vigente, somente quando houve alguma alteracao ³
		//³ pela rotina de grade curricular.                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lAtuJAY
			
			cItem := StrZero(1, TamSX3("JAS_ITEM")[1])
			
			For nCont := 1 To Len( aCols )
			
				If aCols[nCont,nPosPerLet] == cPerLet
				
					JAY->( dbSeek( xFilial( "JAY" )+cCurso+cVersao+cPerLet+aCols[nCont,nPosHabili]+aCols[nCont,nPosCodDis] ) )
					
					JAS->( dbSetOrder( 5 ) ) //JAS_FILIAL, JAS_CODDIS, JAS_CODCUR, JAS_PERLET, JAS_HABILI, R_E_C_N_O_, D_E_L_E_T_
					
					If JAS->( dbSeek( xFilial( "JAS" )+aCols[nCont,nPosCodDis]+JAH->JAH_CODIGO+cPerLet+aCols[nCont,nPosHabili] ) )
						
						If GDDeleted( nCont )
							
							RecLock( "JAS", .F. )
							JAS->( dbDelete() )
							JAS->( msUnlock() )
							
						Else
							nPos := aScan( aDisAlt, { |x| x[1] == aCols[nCont,nPosCodDis] } )
							
							RecLock( "JAS", .F. )
							JAS->JAS_ITEM := cItem
							
							if JAY->( GDFieldPos( "JAY_CARGA" ) ) > 0 .and. ( nPos == 0 .or. aDisAlt[nPos,3] )
								JAS->JAS_CARGA	:= JAY->JAY_CARGA
							endif
							
							if nPos == 0 .or. aDisAlt[nPos,4]
								JAS->JAS_TIPO	:= aCols[nCont,nPosTipo]
							endif
							
							if JAY->( GDFieldPos( "JAY_FRQMIN" ) ) > 0 .And. ( nPos == 0 .or. aDisAlt[nPos,5] )
								JAS->JAS_FRQMIN	:= JAY->JAY_FRQMIN
							endif
							
							if JAY->( GDFieldPos( "JAY_QTDFAT" ) ) > 0 .And. ( nPos == 0 .or. aDisAlt[nPos,6] )
								JAS->JAS_QTDFAT	:= JAY->JAY_QTDFAT
							endif
							
							if JAY->( GDFieldPos( "JAY_VALOR" ) ) > 0 .And. ( nPos == 0 .or. aDisAlt[nPos,7] )
								JAS->JAS_VALOR	:= JAY->JAY_VALOR
							endif
							
							JAS->( msUnlock() )
							
						EndIf
						
					Else
						
						nPos := aScan( aDisAlt, { |x| x[1] == aCols[nCont,nPosCodDis] } )
						
						JAS->( dbSetOrder( 1 ) )
						
						If nPos # 0 .and. JAS->( dbSeek( xFilial( "JAS" ) + JAH->JAH_CODIGO + cPerLet + aCols[nCont,nPosHabili] + aDisAlt[nPos,2] ) )
							
							RecLock( "JAS", .F. )
							JAS->JAS_ITEM		:= cItem
							JAS->JAS_CODDIS		:= aCols[nCont,nPosCodDis]
							
							if aDisAlt[nPos,3]
								JAS->JAS_CARGA	:= aCols[nCont,nPosCarga]
							endif
							if aDisAlt[nPos,4]
								JAS->JAS_TIPO	:= aCols[nCont,nPosTipo]
							endif
							if JAY->( GDFieldPos( "JAY_FRQMIN" ) ) > 0 .And. aDisAlt[nPos,5]
								JAS->JAS_FRQMIN	:= JAY->JAY_FRQMIN
							endif
							if JAY->( GDFieldPos( "JAY_QTDFAT" ) ) > 0 .And. aDisAlt[nPos,6]
								JAS->JAS_QTDFAT	:= JAY->JAY_QTDFAT
							endif
							if JAY->( GDFieldPos( "JAY_VALOR" ) ) > 0 .And. aDisAlt[nPos,7]
								JAS->JAS_VALOR	:= JAY->JAY_VALOR
							endif
							
							JAS->( MsUnlock() )
							
						Else
							JAR->( dbSetOrder(1) )
							If ! GDDeleted( nCont ) .and. JAR->( dbSeek( xFilial("JAR")+JAH->JAH_CODIGO+cPerLet+aCols[nCont,nPosHabili] ) )
								
								cConteudo	:= MSMM( JAY->JAY_MEMO1 )
								cBiblio		:= MSMM( JAY->JAY_MEMO2 )
								
								RecLock( "JAS", .T. )
								
								JAS->JAS_FILIAL		:= xFilial( "JAS" )
								JAS->JAS_CODCUR		:= JAH->JAH_CODIGO
								JAS->JAS_ITEM		:= cItem
								JAS->JAS_PERLET		:= cPerLet
								JAS->JAS_HABILI		:= aCols[nCont,nPosHabili]
								JAS->JAS_CODDIS		:= aCols[nCont,nPosCodDis]
								JAS->JAS_CARGA		:= aCols[nCont,nPosCarga]
								JAS->JAS_FRQMIN		:= JAY->JAY_FRQMIN
								JAS->JAS_QTDFAT		:= JAY->JAY_QTDFAT
								JAS->JAS_VALOR		:= JAY->JAY_VALOR
								JAS->JAS_TIPO		:= aCols[nCont,nPosTipo]
								JAS->JAS_TIPNOT		:= "2"
								If !Empty(cConteudo)
									JAS->( MSMM(,TamSX3("JAS_CONTEUD")[1],,JAY->( MSMM( JAY_MEMO1 ) ),1,,,"JAS","JAS_MEMO1") )	// Conteudo
								    //MSMM(,TamSX3("JAS_MEMO1")[1],,cConteudo,1,,,"JAS","JAS_MEMO1")	// Conteudo
								EndIf
								If !Empty(cBiblio)
									//MSMM(,TamSX3("JAS_MEMO2")[1],,cBiblio,1,,,"JAS","JAS_MEMO2")	// Bibliografia
									If JAS->( dbSeek( xFilial( "JAS" ) + JAH->JAH_CODIGO + cPerLet + aCols[nCont,nPosHabili] + aDisAlt[nPos,2] ) )
										JAS->( MSMM(,TamSx3("JAS_BIBLIO")[1],,JAY->( MSMM( JAY_MEMO2 ) ),1,,,"JAS","JAS_MEMO2") )	// Bibliografia
									EndIf
								EndIf
								JAS->( MsUnlock() )
								
								
							EndIf
							
						EndIf
						
					EndIf
					
					If ! GDDeleted( nCont )
						cItem := Soma1( cItem )
					EndIf
				EndIf	
			Next nCont
			
		Endif
		
		JAH->( dbSkip() )
		
	EndDo
EndIf
	
End Transaction

Return( .T. )


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A210ConfAtu | Autor ³ Gustavo Henrique      ³ Data ³ 11/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Confirmar a atualizacao da grade de disciplinas dos cursos     ³±±
±±³          ³ vigentes definidos para este curso e versao.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210ConfAtu() 				   	        				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 - Deve atualizar a grade de disciplinas nos cursos       ³±±
±±³          ³ vigentes.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A210ConfAtu( lAtuGrade )

Local nInd		:= 0
Local nLen		:= Len( aCols )
Local lRet		:= ! JAH->( dbSeek( xFilial( "JAH" ) + JAF->JAF_COD + JAF->JAF_VERSAO ) )
Local lApDis	:= .T.	// Indica se a disciplina pode ser apagada, caso nao tenha nenhum apontamento de notas/faltas

Default lAtuGrade := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Soh pergunta se houve inclusao ou exclusao de algum item ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! lRet
	
	JAY->( dbSetOrder( 1 ) ) //JAY_FILIAL, JAY_CURSO, JAY_VERSAO, JAY_PERLET, JAY_HABILI, JAY_CODDIS, R_E_C_D_E_L_
	
	For nInd := 1 to nLen
		
		// Caso os itens processados nao sofreram alteracao, executa verificacao de alteracoes no item
		If ! lAtuGrade .and. lApDis
			
			// Encontrou a disciplina.
			If JAY->( dbSeek( xFilial( "JAY" ) + JAF->JAF_COD + JAF->JAF_VERSAO + aCols[nInd,GDFieldPos("JAY_PERLET")] + aCols[nInd,GDFieldPos("JAY_HABILI")] + aCols[nInd,GDFieldPos("JAY_CODDIS")]  ) )
				// A linha nao foi apagada.
				If ! GDDeleted( nInd )
					
					If aCols[nInd,GDFieldPos("JAY_TIPO")] # JAY->JAY_TIPO
						lAtuGrade := .T.
					EndIf
					
					If aCols[nInd,GDFieldPos("JAY_CARGA")] # JAY->JAY_CARGA
						lAtuGrade := .T.
					EndIf
					// Se alterou o codigo da disciplina e ela jah tem apontamento de notas/faltas, exibe aviso e nao atualiza a grade
					If aCols[nInd,GDFieldPos("JAY_CODDIS")] # JAY->JAY_CODDIS
						lApDis := AC210DelDi(JAY->JAY_CODDIS)
					EndIf
					
				Else
					lAtuGrade := .T.
					lApDis    := AC210DelDi(JAY->JAY_CODDIS)
				EndIf
			Else
				// Nao encontrou a disciplina na grade e a linha não está deletada: Item novo.
				// Se nao encontrou a disciplina e a linha esta deletada: Nao atualiza a base.
				lAtuGrade := ! GDDeleted( nInd )
			EndIf
			
		Else
			
			Exit
			
		EndIf
		
	Next nInd
	
	If lApDis
		If lAtuGrade
			// (STR0017) : Atencao
			// (STR0018) : A grade de disciplinas dos cursos vigentes definidos com este curso e versão serão atualizados. Confirma ?
			lRet := MsgNoYes( STR0018, STR0017 )
		Else
			lRet := .T.
		EndIf
	Else
		lAtuGrade := .F.
		lRet      := .F.
	EndIf
	
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210DelPLºAutor  ³Rafael Rodrigues    º Data ³  14/Out/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao da exclusao de periodos letivos. Nao permite que  º±±
±±º          ³seja excluido um periodo letivo se ja ouver curso x salas   º±±
±±º          ³definido para algum curso vigente deste curso padrao.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210DelPL()
Local lRet		   := .T.
Local cPerLet	   := GDFieldGet("JAW_PERLET")
Local cHabilitacao := GDFieldGet("JAW_HABILI")

JBN->( dbSetOrder(1) )
JAH->( dbSetOrder(4) )	//JAH_FILIAL+JAH_CURSO+JAH_VERSAO
JAH->( dbSeek( xFilial("JAH")+M->JAF_COD+M->JAF_VERSAO ) )
while lRet .and. JAH->( !eof() ) .and. JAH->( JAH_FILIAL+JAH_CURSO+JAH_VERSAO ) == xFilial("JAH")+M->JAF_COD+M->JAF_VERSAO
	if JBN->( dbSeek( xFilial("JBN")+JAH->JAH_CODIGO+cPerLet+cHabilitacao ) )
		Aviso( STR0021, STR0022	, {"Ok"} )	//"Exclusão não permitida!"###"Já existe Curso x Salas cadastrado para este período letivo."
		lRet := .F.
	endif
	JAH->( dbSkip() )
end

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210DelDiºAutor  ³Rafael Rodrigues    º Data ³  14/Out/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao da exclusao de disciplina da grade curricular.    º±±
±±º          ³Bloqueia exclusao de disciplinas que ja tenham apontamentos º±±
±±º          ³nos cursos vigentes.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³EXPC1 - Codigo da disciplina                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210DelDi(cCodDis,cPerLet,cHabili,cCurPad,cVersao,lMsg)
Local lRet		   := .T.
Local lExistJI1	:= TCCanOpen(RetSqlName("JI1"))
Default lMsg := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca e posiciona no periodo letivo da disciplina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lExistJI1
	JAW->( dbSetOrder(1) )   		// Ordem: Codigo do Curso + Versao + Periodo Letivo
	JAW->(dbSeek( xFilial("JAW")+JAF->JAF_COD+JAF->JAF_VERSAO+GDFieldGet("JAY_PERLET", N)+GDFieldGet("JAY_HABILI", N)))

	// Obtem as variaveis de memoria
	RegToMemory("JAW",.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Essse campos podem estar como não usados na Enchoice pois a JAW eh item da tabela JAF ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->JAW_CURSO  := JAW->JAW_CURSO
	M->JAW_VERSAO := JAW->JAW_VERSAO
	If !Empty(JAW->( FieldPos("JAW_EMISDC") ))
		M->JAW_EMISDC:=JAW->JAW_EMISDC
	Endif

EndIf

Default cCodDis		:= GDFieldGet("JAY_CODDIS")
Default cPerLet	   	:= M->JAW_PERLET
Default cHabili		:= M->JAW_HABILI
Default cCurPad		:= M->JAW_CURSO
Default cVersao		:= M->JAW_VERSAO

JBR->( dbSetOrder(1) )	//JBR_FILIAL+JBR_CODCUR+JBR_PERLET+JBR_TURMA+JBR_CODDIS+JBR_CODAVA
JDB->( dbSetOrder(1) )	//JDB_FILIAL+JDB_CODCUR+JDB_PERLET+JDB_TURMA+JDB_CODDIS+JDB_CODAVA+JDB_ATIVID
JCH->( dbSetOrder(3) )	//JCH_FILIAL+JCH_CODCUR+JCH_PERLET+JCH_TURMA+JCH_DISCIP+JCH_CODAVA
JBO->( dbSetOrder(1) )	//JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_TURMA
JAH->( dbSetOrder(4) )	//JAH_FILIAL+JAH_CURSO+JAH_VERSAO

JAH->( dbSeek( xFilial("JAH")+cCurPad+cVersao ) )
while lRet .and. JAH->( !eof() ) .And. JAH->( JAH_FILIAL+JAH_CURSO+JAH_VERSAO ) == xFilial("JAH")+cCurPad+cVersao
	JBO->( dbSeek( xFilial("JBO")+JAH->JAH_CODIGO+cPerLet+cHabili ) )
	while lRet .and. JBO->( !eof() ) .and. JBO->( JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI ) == xFilial("JBO")+JAH->JAH_CODIGO+cPerLet+cHabili
		if	JBR->( dbSeek( xFilial("JBR")+JAH->JAH_CODIGO+cPerLet+cHabili+JBO->JBO_TURMA+cCodDis ) ) .or. ;
			JDB->( dbSeek( xFilial("JDB")+JAH->JAH_CODIGO+cPerLet+cHabili+JBO->JBO_TURMA+cCodDis ) ) .or. ;
			JCH->( dbSeek( xFilial("JCH")+JAH->JAH_CODIGO+cPerLet+cHabili+JBO->JBO_TURMA+cCodDis ) )
			if lMsg //Exibe Mensagem?
				Aviso( STR0021, STR0023 + RTrim(cCodDis), {"Ok"} )	//"Exclusão não permitida!"###"Já existe apontamento de Notas/Faltas cadastrado para a disciplina:"
			endif
			lRet := .F.
		endif
		JBO->( dbSkip() )
	end
	JAH->( dbSkip() )
end

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210ExcPLºAutor  ³Rafael Rodrigues    º Data ³  14/Out/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para excluir um periodo letivo e todas as tabelas    º±±
±±º          ³auxiliares nos cursos vigentes de um determinado curso.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210ExcPL( cCurso, cVersao, cPerLet, cHabili )
Local lExistJFK	:= TCCanOpen(RetSqlName("JFK"))
Local lExistJI1	:= TCCanOpen(RetSqlName("JI1"))

JAY->( dbSetOrder(1) )	//JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_CODDIS
while JAY->( dbSeek( xFilial("JAY")+cCurso+cVersao+cPerLet+cHabili) )
	AC210ExcDi( cCurso, cVersao, cPerLet, cHabili, JAY->JAY_CODDIS )
	JAY->( dbSkip() )
end

If lExistJFK
	JFK->( dbSetOrder(1) )	//JFK_FILIAL+JFK_CURSO+JFK_VERSAO+JFK_PERLET+JFK_CODDIS+JFK_CODMAT
	while JFK->( dbSeek( xFilial("JFK")+cCurso+cVersao+cPerLet) )
		RecLock("JFK",.F.)
		JFK->( dbDelete() )
		JFK->( msUnlock() )
		JFK->( dbSkip() )
	end
Endif	

JAR->( dbSetOrder(1) )	//JAR_FILIAL+JAR_CODCUR+JAR_PERLET
JBK->( dbSetOrder(1) )	//JBK_FILIAL+JBK_CODCUR+JBK_PERLET+JBK_TURMA
JBQ->( dbSetOrder(1) )	//JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_ITEM+DTOS(JBQ_DATA)
JAH->( dbSetOrder(4) )	//JAH_FILIAL+JAH_CURSO+JAH_VERSAO
JAH->( dbSeek( xFilial("JAH")+cCurso+cVersao ) )
while JAH->( !eof() ) .and. JAH->( JAH_FILIAL+JAH_CURSO+JAH_VERSAO ) == xFilial("JAH")+cCurso+cVersao
	JAR->( dbSeek( xFilial("JAR")+JAH->JAH_CODIGO+cPerLet+cHabili ) )
	while JAR->( !eof() ) .and. JAR->( JAR_FILIAL+JAR_CODCUR ) == xFilial("JAR")+JAH->JAH_CODIGO
		
		If lExistJI1  
	    	JI3->(DBSetORder(1)) //JI3_FILIAL+JI3_CODCUR+JI3_PERLET+JI3_HABILI+JI3_COMP
	    	JI4->(DBSetOrder(1)) //JI4_FILIAL+JI4_CODCUR+JI4_PERLET+JI4_HABILI+JI4_COMP+JI4_ITEMOD
	    	JI3->( DBSeek(xFilial("JI3") + JAR->(JAR_CODCUR + JAR_PERLET + JAR_HABILI) ) )
	    	While JI3->( !Eof() ) .and. JI3->(JI3_FILIAL+JI3_CODCUR+JI3_PERLET+JI3_HABILI) ==  JAR->(JAR_FILIAL + JAR_CODCUR + JAR_PERLET + JAR_HABILI)
	
				//Exclui os componentes do periodo letivo excluido (Tabela JI4) Item Curso Vigente X Componentes
				JI4->( DbSeek( xFilial("JI4") + JI3->(JI3_CODCUR+JI3_PERLET+JI3_HABILI+JI3_COMP) ) )
				While JI4->(!Eof()) .and. JI4->(JI4_FILIAL + JI4_CODCUR+JI4_PERLET+JI4_HABILI+JI4_COMP) ==JI3->(JI3_FILIAL+ JI3_CODCUR+JI3_PERLET+JI3_HABILI+JI3_COMP) 
		
					RecLock("JI4",.F.)
					JI4->( dbDelete() )
					JI4->( msUnlock() )
					JI4->( DBSkip() )
				EndDo
                                                                                                            
				// Exclui os componentes do Curso Vigente (Tabela JI3) Componentes do Curso Vigente
				RecLock("JI3",.F.)
				JI3->( dbDelete() )
				JI3->( msUnlock() )
				JI3->( dbSkip() )
			
	    	EndDo
	
		EndIf


		JBK->( dbSeek( xFilial("JBK")+JAR->( JAR_CODCUR+JAR_PERLET+JAR_HABILI ) ) )
		while JBK->( !eof() ) .and. JBK->( JBK_FILIAL+JBK_CODCUR+JBK_PERLET+JBK_HABILI ) == xFilial("JBK")+JAR->( JAR_CODCUR+JAR_PERLET+JAR_HABILI )
			RecLock("JBK",.F.)
			JBK->( dbDelete() )
			JBK->( msUnlock() )
			JBK->( dbSkip() )
		end
		
		JBQ->( dbSeek( xFilial("JBQ")+JAR->( JAR_CODCUR+JAR_PERLET+JAR_HABILI ) ) )
		while JBQ->( !eof() ) .and. JBQ->( JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI ) == xFilial("JBQ")+JAR->( JAR_CODCUR+JAR_PERLET+JAR_HABILI )
			RecLock("JBQ",.F.)
			JBQ->( dbDelete() )
			JBQ->( msUnlock() )
			JBQ->( dbSkip() )
		end
		
		RecLock("JAR",.F.)
		JAR->( dbDelete() )
		JAR->( msUnlock() )
		JAR->( dbSkip() )
	end
	JAH->( dbSkip() )
end

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210ExcDiºAutor  ³Rafael Rodrigues    º Data ³  14/Out/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para eliminar do curso vigente uma disciplina que    º±±
±±º          ³tenha sido eliminada do curso padrao.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210ExcDi( cCurso, cVersao, cPerLet, cHabilitacao, cCodDis, lDelJAY, lVAltPer )
Local aArea := JAY->( GetArea() )
Local nMem  	:= 0
Local lDelGrade := .F.
Local lExistJFK	:= TCCanOpen(RetSqlName("JFK"))
Local lExistJI1	:= TCCanOpen(RetSqlName("JI1"))
Local lAC210DEx := ExistBlock("AC210DEx")
Local lProcessa := .T.

Default lDelJAY := .T.
Default lVAltPer:= .f.

If lExistJFK
	JFK->( dbSetOrder(1) )	//JFK_FILIAL+JFK_CURSO+JFK_VERSAO+JFK_PERLET+JFK_CODDIS+JFK_CODMAT
	while JFK->( dbSeek( xFilial("JFK")+cCurso+cVersao+cPerLet+cCodDis) )
		RecLock("JFK",.F.)
		JFK->( dbDelete() )
		JFK->( msUnlock() )
		JFK->( dbSkip() )
	end
Endif


If lAC210DEx
	lProcessa := ExecBlock("AC210DEx", .F., .F., {cCurso, cVersao, @aCols, @aHeader} ) 
EndIf

If !lAC210DEx .Or. (lAC210DEx .And. lProcessa)

		
	JBL->( dbSetOrder(4) )	//JBL_FILIAL+JBL_CODDIS+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA
	JAS->( dbSetOrder(2) )	//JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_CODDIS
	JAH->( dbSetOrder(4) )	//JAH_FILIAL+JAH_CURSO+JAH_VERSAO
	JDA->( dbSetOrder(1) )	//JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA+JDA_ATIVD
	JD9->( dbSetOrder(1) )	//JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA
	JBO->( dbSetOrder(1) )  //JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI+JBO_TURMA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no primeiro curso vigente do curso + versao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !lVAltPer
		JAH->( dbSeek( xFilial("JAH")+cCurso+cVersao ) )
		//Valida se Apontamentos de Notas e Faltas existem para o Curso
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui os dados referentes ao relacionamento com curso vigente ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		while JAH->( !eof() ) .and. JAH->( JAH_FILIAL+JAH_CURSO+JAH_VERSAO ) == xFilial("JAH")+cCurso+cVersao
			
			JBL->( dbSeek( xFilial("JBL")+cCodDis+JAH->JAH_CODIGO+cPerLet+cHabilitacao ) )
			while JBL->( !eof() ) .and. JBL->( JBL_FILIAL+JBL_CODDIS+JBL_CODCUR+JBL_PERLET+JBL_HABILI ) == xFilial("JBL")+cCodDis+JAH->JAH_CODIGO+cPerLet+cHabilitacao
				
				JC7->( dbSetOrder(2) ) //JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_TURMA+JC7_DISCIP+
				JC7->( dbSeek( xFilial("JC7")+JBL->( JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS ) ) )
				while JC7->( !eof() ) .and. JC7->( JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP ) == xFilial("JC7")+JBL->( JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS )
					RecLock("JC7",.F.)
					JC7->( dbDelete() )
					JC7->( msUnlock() )
					JC7->( dbSkip() )
				end
				
				JC7->( dbSetOrder(6) ) //JC7_FILIAL+JC7_OUTCUR+JC7_OUTPER+JC7_OUTTUR+JC7_DISCIP+
				JC7->( dbSeek( xFilial("JC7")+JBL->( JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS ) ) )
				while JC7->( !eof() ) .and. JC7->( JC7_FILIAL+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP ) == xFilial("JC7")+JBL->( JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS )
					RecLock("JC7",.F.)
					JC7->( dbDelete() )
					JC7->( msUnlock() )
					JC7->( dbSkip() )
				end
				
				JD2->(DbSetOrder(6)) //JD2_FILIAL, JD2_CODCUR, JD2_PERLET, JD2_HABILI, JD2_TURMA, JD2_CODDIS, JD2_CODLOC, JD2_CODPRE, JD2_ANDAR, JD2_CODSAL, JD2_DIASEM, JD2_CODHOR, JD2_HORA1, JD2_HORA2, R_E_C_N_O_, D_E_L_E_T_
				JD2->( dbSeek( xFilial("JD2")+JBL->( JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL->JBL_CODDIS ) ) ) 
				while JD2->( !eof() ) .and.   JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA +JBL_CODDIS ) == JD2->( JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS )
					RecLock("JD2",.F.)
					JD2->( dbDelete() )
					JD2->( msUnlock() )
					JD2->( dbSkip() )									
				End

				JCE->( dbSetOrder(1) ) //JCE_FILIAL, JCE_CODCUR, JCE_PERLET, JCE_HABILI, JCE_TURMA, JCE_DISCIP, JCE_CODLOC, JCE_CODPRE, JCE_ANDAR, JCE_CODSAL, JCE_DIASEM, JCE_HORA1, JCE_HORA2
				JCE->( dbSeek(xFilial("JCE")+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_TURMA+JBL->JBL_CODDIS ) )
				While JCE->( !eof() ) .and. JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS ) == xFilial("JCE")+JCE->(JCE_CODCUR+JCE_PERLET+JCE_HABILI+JCE_TURMA+JCE_DISCIP )
					RecLock("JCE", .F.)
					JCE->( dbDelete() )
					JCE->( MsUnlock() )
					JCE->( dbSkip() )
				End

				RecLock("JBL",.F.)
				JBL->( dbDelete() )
				JBL->( msUnlock() )
				JBL->( dbSkip() )				
			end
			
			JAS->( dbSeek( xFilial("JAS")+JAH->JAH_CODIGO+cPerLet+cHabilitacao+cCodDis ) )
			while JAS->( !eof() ) .and. JAS->( JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_CODDIS ) == xFilial("JAS")+JAH->JAH_CODIGO+cPerLet+cHabilitacao+cCodDis
				
				//Exclui os Componentes do aluno (Tabela JI6) Aluno X Componentes X Curso Vigente
				If lExistJI1
					JI6->(DBSetOrder(2)) //JI6_FILIAL+JI6_CODCUR+JI6_COMP+JI6_NUMRA 
					JI6->( DbSeek( xFilial("JI6") + JAS->JAS_CODCUR + JAS->JAS_COMP ) )
					While JI6->( !Eof() ) .and. JI6->(JI6_FILIAL+JI6_CODCUR+JI6_COMP) == JAS->( JAS_FILIAL+JAS_CODCUR+JAS_COMP )
						RecLock("JI6",.F.)
						JI6->( dbDelete() )
						JI6->( msUnlock() )
						JI6->( dbSkip() )
				    EndDo
				EndIf
				
				
				RecLock("JAS",.F.)
				JAS->( dbDelete() )
				JAS->( msUnlock() )
				JAS->( dbSkip() )
			end
			
			if JAS->( !dbSeek( xFilial("JAS")+JAH->JAH_CODIGO+cPerLet+cHabilitacao ) )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Exclui os dados referentes a atividades x avaliacao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JBO->( dbSeek( xFilial("JBO") + JAH->JAH_CODIGO + cPerLet + cHabilitacao ) )
				
				while JBO->( !eof() .and. JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI == xFilial("JBO") + JAH->JAH_CODIGO + cPerLet + cHabilitacao )
					
					JDA->( dbSeek( xFilial("JDA") + JAH->JAH_CODIGO + cPerlet + cHabilitacao + JBO->JBO_TURMA + cCodDis ) )
					while JDA->( !eof() .and. JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS == xFilial("JDA") + JAH->JAH_CODIGO + cPerlet + cHabilitacao + JBO->JBO_TURMA + cCodDis )
						RecLock("JDA",.F.)
						JDA->( dbDelete() )
						JDA->( msUnlock() )
						JDA->( dbSkip() )
					end
					
					JD9->( dbSeek( xFilial("JD9") + JAH->JAH_CODIGO + cPerlet + cHabilitacao + JBO->JBO_TURMA + cCodDis ) )
					while JD9->( !eof() .and. JD9_FILIAL+JD9_CODCUR+JD9_PERLET+JD9_HABILI+JD9_TURMA+JD9_CODDIS == xFilial("JD9") + JAH->JAH_CODIGO + cPerlet + cHabilitacao + JBO->JBO_TURMA + cCodDis )
						RecLock("JD9",.F.)
						JD9->( dbDelete() )
						JD9->( msUnlock() )
						JD9->( dbSkip() )
					end
					
					JBO->( dbSkip() )
					
				end
			endif
			
			JAH->( dbSkip() )
		end
	endif
EndIf	

if !lVAltPer   
	JAY->( dbSetOrder(1) )	//JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_CODDIS
	If JAY->( dbSeek( xFilial("JAY")+cCurso+cVersao+cPerLet+cHabilitacao+cCodDis ) )
		
		JBZ->( dbSetOrder(1) )	//JBZ_FILIAL+JBZ_CURSO+JBZ_VERSAO+JBZ_PERLET+JBZ_CODDIS+JBZ_PREREQ
		JBZ->( dbSeek( xFilial("JBZ")+JAY->( JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI+JAY_CODDIS ) ) )
		while JBZ->( !eof() ) .and. JBZ->( JBZ_FILIAL+JBZ_CURSO+JBZ_VERSAO+JBZ_PERLET+JBZ_HABILI+JBZ_CODDIS ) == xFilial("JBZ")+JAY->( JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI+JAY_CODDIS )
			RecLock("JBZ",.F.)
			JBZ->( dbDelete() )
			JBZ->( dbSkip() )
		end
		
		if lDelJAY
			RecLock("JAY",.F.)
			
			if Type("aMemos") == "A"
				for nMem := 1 to len(aMemos)
					MSMM(&(aMemos[nMem][1]),,,,2)
				next nMem
			endif
			
			JAY->( dbDelete() )
			JAY->( msUnlock() )
		endif
    EndIf
EndIf
JAY->( RestArea( aArea ) )
Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Ac210Habil  | Autor ³ Marcos Cesar          ³ Data ³ 15/04/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza a descricao da Habilitacao.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ac210Habil()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa210	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac210Habil()

Local lRet         := .T.
Local nPosDHabil   := Ascan(aHeader, { |x| x[2] == "JAW_DHABIL" })
Local cHabilitacao := &(ReadVar())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o Cadastro de Habilitacoes.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cHabilitacao) .And. !ExistCpo("JDK",cHabilitacao)
	lRet := .F.
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a descricao da Habilitacao.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols[n][nPosDHabil] := Posicione("JDK",1,xFilial("JDK") + cHabilitacao,"JDK_DESC")
EndIf

Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Ac210VlHab  | Autor ³ Marcos Cesar          ³ Data ³ 16/04/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consiste a Habilitacao informada no Periodo Letivo.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ac210VlHab(ExpC1,ExpC2,ExpN1)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Periodo Letivo                                         ³±±
±±³          ³ ExpC2 : Habilitacao                                            ³±±
±±³          ³ ExpN1 : Posicao no aCols                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa210	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac210VlHab(cPerLet, cHabilitacao, nPos)

Local lRet       := .T.
Local nA         := 0
Local nQuant     := 0
Local nPosPerLet := Ascan(aHeader, { |x| x[2] == "JAW_PERLET" })
Local nPosHabili := Ascan(aHeader, { |x| x[2] == "JAW_HABILI" })
Local nPosItem   := Ascan(aHeader, { |x| x[2] == "JAW_ITEM  " })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe duplicacao de Periodo Letivo + Habilitacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !GdDeleted(nPos)
	For nA := 1 To Len(aCols)
		If aCols[nA][nPosPerLet] == cPerLet      .And.;
			aCols[nA][nPosHabili] == cHabilitacao .And. !GdDeleted(nA) .And. nPos <> nA
			nQuant++
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe Periodo Letivo com Habilitacao em branco junto ³
		//³ com Habilitacao informada.                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .And. !GdDeleted(nA) .And. Empty(aCols[nA][nPosHabili]) .And. !Empty(Ascan(aCols, { |x| !Empty(x[nPosHabili]) .And. x[nPosPerLet] <= aCols[nA][nPosPerLet] .And. x[nPosItem] <> aCols[nA][nPosItem] .And. !x[Len(aHeader) + 1] }))
			MsgAlert(STR0025 + aCols[nA][nPosPerLet])  // "Existe Habilitação em branco no Período Letivo "
			
			lRet := .F.
		EndIf
	Next nA
	
	If !Empty(nQuant)
		If Empty(cHabilitacao)
			MsgAlert(STR0026 + cPerLet + STR0027)  // "O Período Letivo " # " já está cadastrado."
		Else
			MsgAlert(STR0026 + cPerLet + STR0028 + cHabilitacao + STR0027)  // "O Período Letivo " # " /Habilitação " # " já está cadastrado."
		EndIf
		
		lRet := .F.
	EndIf
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A210AtuJAY ³ Autor ³ Marcos Cesar         ³ Data ³ 27/04/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o Periodo Letivo e a Habilitacao na Grade Curricular³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210AtuJAY(ExpC1,ExpC2,ExpC3)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Item do Periodo Letivo no aCols do JAW               ³±±
±±³          ³ ExpC2 : Periodo Letivo                                       ³±±
±±³          ³ ExpC3 : Habilitacao                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa210                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210AtuJAY(cItemJAW, cPerLet, cHabilitacao)

Local aDisAlt := {}  // Disciplinas alteradas

Begin Transaction
JBZ->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza tabela de disciplinas do curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAY->(dbSetOrder(1))  // Ordem: Codigo do Curso + Versao + Perlet + habili + Discip
JAY->(dbSeek(xFilial("JAY") + M->JAF_COD + M->JAF_VERSAO + cPerLet + cHabilitacao))

While JAY->JAY_FILIAL == xFilial("JAY") .And.;
	JAY->JAY_CURSO  == M->JAF_COD     .And.;
	JAY->JAY_VERSAO == M->JAF_VERSAO  .And.;
	JAY->JAY_PERLET == cPerLet  .And.;
	JAY->JAY_HABILI == cHabilitacao  .And. JAY->(!Eof())
	Aadd(aDisAlt, { JAY->JAY_CODDIS, JAY->JAY_ITEM } )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os campos Periodo Letivo e Habilitacao.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAY->(RecLock("JAY",.F.))
	
	JAY->JAY_PERLET := cPerLet
	JAY->JAY_HABILI := cHabilitacao
	
	JAY->(MsUnLock())
	JAY->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza todos os cursos vigentes cadastrados com este curso e versao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAH->(dbSetOrder(4))

If JAH->( dbSeek( xFilial( "JAH" ) + M->JAF_COD + M->JAF_VERSAO ) )
	MsgRun( STR0019, STR0020, { || A210GradVig( M->JAF_COD, M->JAF_VERSAO, cPerLet, cHabilitacao, aDisAlt, .F. ) } )
EndIf
End Transaction

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A210AltOk º Autor ³ Gustavo Henrique   º Data ³  17/03/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Nao permitir que o periodo letivo e a habilitacao sejam    º±±
±±º          ³ alterados, se ja existir pelo menos um curso vigente para  º±±
±±º          ³ o curso padrao.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObjetivo  ³ Evitar que ao alterar o periodo letivo e/ou a habilitacao, º±±
±±º          ³ os cursos vigentes, alocacao dos alunos e apontamento de   º±±
±±º          ³ notas/faltas fiquem inconsistentes. Para isso devera ser   º±±
±±º          ³ cadastrada uma nova versao do curso padrao.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GE - Chamada do X3_WHEN dos campos JAW_PERLET e JAW_HABILI º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210AltOk()
local lRet 		 := .T.
local cReadVar   := &( ReadVar() )
Local cQuery     := ""                
Local cAlias     := GetNextAlias()
Local aArea      := GetArea()

if ! Empty( cReadVar ) .or. ReadVar() == "M->JAW_HABILI"
	cQuery := " SELECT JAH.JAH_CODIGO "
	cQuery += " FROM " + RetSqlName("JAH") + " JAH, " + RetSQLName("JAR") + " JAR "
	cQuery += " WHERE JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND "
	cQuery += " JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND "
	cQuery += " JAH.JAH_CODIGO = JAR.JAR_CODCUR AND "
	cQuery += " JAH.JAH_CURSO = '" + M->JAF_COD + "' AND "
	cQuery += " JAH.JAH_VERSAO = '" + M->JAF_VERSAO + "' AND "
	cQuery += " JAR.JAR_PERLET = '" + GdFieldGet("JAW_PERLET") + "' AND "
	cQuery += " JAR.JAR_HABILI = '" + GdFieldGet("JAW_HABILI") + "' "
	cQuery += " AND JAR.D_E_L_E_T_ = ' ' "
	cQuery += " AND JAH.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .F.)

	If (cAlias)->( !Eof() )	
    	// Periodo letivo já está em uso nos cursos vigentes
		lRet := .f.
	else
		lRet:= .t.
	endif   
	(cAlias)->( DBCloseArea() )
	
endif
                             
RestArea(aArea)
Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA210SXB ³ Autor ³ Cesar Eduardo Valadao ³ Data ³18/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao da Consulta Analitica do SXB                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Chamada pelo SXB Tipo 8                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA210SXB
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private aTelas    := {}

AAdd( aObjects, { 315,  70, .T., .t. } )
AAdd( aObjects, { 100, 100, .t., .t. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

ACA210Man("JAF", JAF->(Recno()), 2)
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210GRADIºAutor  ³Ivan Morelatto Tore º Data ³  29/06/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validar a deleção de uma disciplina na acols.              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA210                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210GRADI

Local lRet    := .T.
Local nPosCod := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_CODDIS" } )
Local nPosHabil := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_HABILI" } )
Local nInd

If GDDeleted()
	For nInd:=1 To Len(aCols)
		If !aCols[nInd][Len(aHeader)+1]
			If n <> nInd .and. aCols[nInd][nPosCod] == aCols[n][nPosCod] .and. aCols[nInd][nPosHabil] ==aCols[n][nPosHabil]
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Nao permite entrada duplicada de Disciplinas ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help(" ",1,"ACAA210_04") // Codigo de Disciplina ja informado
				lRet := .f.
				Exit
			EndIf
		EndIf
	Next nInd
EndIf

If lRet
	lRet := A210ValDis()
EndIf
Return lRet



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA210Whe³ Autor ³ Robson Alves          ³ Data ³ 10/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao para edicao dos campos.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAA210Whe()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Gestao Educacional                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA210Whe()

Local lRet     := .T.
Local cCampo   := ReadVar()
Local lExecVld := JAW->( FieldPos("JAW_CHOPT") ) > 0 //-- Verifica se o campo existe na base.

// So permite a edicao do campo, quando Qtd. Optativa estiver preenchido.
If lExecVld .and. AllTrim( cCampo ) == "M->JAW_QTDOPT"
	lRet := Empty( GDFieldGet( "JAW_CHOPT", n ) )
ElseIf lExecVld .and.  AllTrim( cCampo ) == "M->JAW_CHOPT"
	lRet := Empty( GDFieldGet( "JAW_QTDOPT", n ) )
ElseIf JFK->( FieldPos("JFK_CODMAT") ) > 0 .and. AllTrim( cCampo ) == "M->JFK_CODMAT"  
	// So permite a edicao do campo se o mesmo ainda não estiver gravado na tabela.
	JFK->( dbSetOrder( 1 ) )
	lRet := !( JFK->( MsSeek( xFilial("JFK") + JAF->JAF_COD + JAW->JAW_VERSAO + JAW->JAW_PERLET + M->JFK_CODDIS + GdFieldGet("JFK_CODMAT", n) ) ) )
Endif

Return( lRet )

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Ac210VDPer  |Autora ³Solange Zanardi Camilo ³ Data ³ 14/07/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se houve alteração na descrição dos períodos letivos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Ac210VDPer(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5,ExpN1)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do curso                                        ³±±
±±³          ³ ExpC2 : Versao                                                 ³±±
±±³          ³ ExpC3 : Periodo Letivo                                         ³±±
±±³          ³ ExpC4 : Habilitacao                                            ³±±
±±³          ³ ExpC5 : Descrição do Periodo Letivo                            ³±±
±±³          ³ ExpN1 : Posicao no aCols                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa210	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac210VDPer()
Local aArea      	:= GetArea()
Local lRet       	:= .T.
Local nFor			:= 0
Local nPosPerLet 	:= aScan(aHeader,{|x| AllTrim(x[2]) == "JAW_PERLET"})
Local nPosHabili 	:= aScan(aHeader,{|x| AllTrim(x[2]) == "JAW_HABILI"})
Local nPosDPerle 	:= aScan(aHeader,{|x| AllTrim(x[2]) == "JAW_DPERLE"})
Local nDPerleDif	:= 0
Local nCurEncer		:= 0
Local nCurAbert		:= 0

JAW->( DbSetOrder(1) )

For nFor:=1 To Len(aCols)
	
	If Empty(aCols[nFor][nPosHabili])
		JAW->( DbSeek(xFilial("JAW")+M->JAF_COD+M->JAF_VERSAO+aCols[nFor][nPosPerLet]) )
	Else
		JAW->( DbSeek(xFilial("JAW")+M->JAF_COD+M->JAF_VERSAO+aCols[nFor][nPosPerLet]+aCols[nFor][nPosHabili]) )
	EndIf
	
	If JAW->( !Eof() ) .And. aCols[nFor][nPosDPerle] <> JAW->JAW_DPERLE
		nDPerleDif += 1
	EndIf
	
Next nFor

If nDPerleDif > 0
	
	JAH->( DbSetOrder(4) )
	If JAH->( DbSeek(xFilial("JAH")+M->JAF_COD+M->JAF_VERSAO) )
		
		While JAH->( !Eof() ) .And. JAH->JAH_FILIAL+JAH->JAH_CURSO+JAH->JAH_VERSAO == xFilial("JAF")+M->JAF_COD+M->JAF_VERSAO
			If JAH->JAH_STATUS == '2'
				nCurEncer += 1
			Else
				nCurAbert += 1
			EndIf
			JAH->( DbSkip() )
		End
		
		lRet := Iif( Aviso( STR0017,;															//"Atenção"
		STR0033+AllTrim(Str(nDPerleDif))+STR0034+; 							//"Você alterou a descrição de " //" período(s) letivo(s). "
		STR0035+AllTrim(Str(nCurEncer+nCurAbert))+STR0036+;					//"Esta alteração será replicada para " //" curso(s) vigente(s)"
		Iif(nCurEncer>0,STR0037+AllTrim(Str(nCurEncer))+STR0038,STR0039)+; 	//", sendo que " //" já se encontra(m) encerrado(s) e consequentemente possue(m) documentos emitidos. "//" em aberto. "
		STR0040,{STR0041,STR0042}) == 1 , .T. , .F. ) 						//"Confirma a alteração?" //"&Sim" //"&Não"
	EndIf
EndIf

If !Empty(aArea)
	RestArea(aArea)
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³DENIS DIAS          º Data ³ 20/07/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza ajustes necessarios no dicionario de dados.         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GESTAO EDUCACIONAL                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local lRec  := .F.
local cReserv
local cUsado
local nOrd
Local lExistJI1	:= TCCanOpen(RetSqlName("JI1"))

SX3->( dbSetOrder(2) )
if lExistJI1 //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
	If SX3->( dbSeek("JAY_FILIAL") )
		cUsado	:= SX3->X3_USADO
		cReserv	:= SX3->X3_RESERV
	EndIf
else
	If SX3->( dbSeek("JAS_CODDIS") )
		cUsado	:= SX3->X3_USADO
		cReserv	:= SX3->X3_RESERV
	EndIf
endif
if SX3->( dbSeek("JAY_HABILI") .and. X3_USADO+X3_RESERV+X3_ORDEM+X3_VISUAL <> cUsado+cReserv+"06" )
	// Se for ordem diferente de 6, joga os demais campos para baixo, para poder usar o 06.
	if SX3->X3_ORDEM > "06"
		nOrd := Val( SX3->X3_ORDEM ) - 1
		SX3->( dbSetOrder(1) )
		while nOrd >= 6
			if SX3->( dbSeek("JAY"+StrZero(nOrd,2) ) )
				RecLock("SX3", .F.)
				SX3->X3_ORDEM	:= StrZero(nOrd+1, 2)
				SX3->( msUnlock() )
			endif
			nOrd := nOrd - 1
		end
		SX3->( dbSetOrder(2) )
		SX3->( dbSeek("JAY_HABILI") )
	endif
		
	RecLock("SX3", .F.)
	SX3->X3_USADO	:= cUsado
	SX3->X3_RESERV	:= cReserv
	SX3->X3_ORDEM	:= "06"
	SX3->X3_VALID	:= 'ExistCpo("JAW",M->JAF_COD+M->JAF_VERSAO+Alltrim(GDFieldGet("JAY_PERLET"))+AllTrim(M->JAY_HABILI),1)'
	SX3->X3_VISUAL	:= " "
	SX3->X3_F3		:= "JDK"
	SX3->( msUnlock() )
	if SX3->( dbSeek("JAY_CARGA") .and. !Empty(X3_VISUAL) )
		RecLock("SX3", .F.)
		SX3->X3_VISUAL :=" "
		SX3->( msUnlock() )
	endif
	if SX3->( dbSeek("JAY_PERLET") .and. X3_USADO+X3_RESERV <> cUsado+cReserv )
		RecLock("SX3", .F.)
		SX3->X3_USADO	:= cUsado
		SX3->X3_RESERV	:= cReserv
		SX3->X3_VALID	:= "A210VLDPER()"
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek("JAW_HABILI") ) .and. Alltrim(SX3->X3_VALID) <> 'AC210Habil() .AND. AC210VldPerLet(2)'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'AC210Habil() .AND. AC210VldPerLet(2)'
		SX3->( msUnlock() )
	endif
	if SX3->( dbSeek("JAW_PERLET") ) .and. Alltrim(SX3->X3_VALID) <> 'AC210VldPerLet(1)'
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'AC210VldPerLet(1)'
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek("JAF_TIPGRD") ) .and. "AC210TIPGRD"$UPPER( SX3->X3_VALID )
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'Pertence("12")'
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek("JAF_DFORMA") ) .and. Alltrim(SX3->X3_INIBRW) <> 'Tabela("FX", JAF->JAF_FORMAC, .F.)'
		RecLock("SX3",.F.)
		SX3->X3_INIBRW := 'Tabela("FX", JAF->JAF_FORMAC, .F.)'
		SX3->( msUnlock() )
	endif
	
	if SX3->( dbSeek("JAF_FORMAC") ) .and. Alltrim(SX3->X3_WHEN) <> 'if(Altera,AC210VldCpo(),.T.)'
		RecLock("SX3",.F.)
		SX3->X3_WHEN := 'if(Altera,AC210VldCpo(),.T.)'
		SX3->( msUnlock() )
	endif
	
	if SX3->(dbSeek("JAY_CODDIS") ) .and. ( Alltrim(SX3->X3_VALID) <> 'A210ValGra()' .or. Alltrim(SX3->X3_WHEN) <> 'A210ValDis()' )
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'A210ValGra()'
		SX3->X3_WHEN := 'A210ValDis()'
		SX3->( msUnlock() )
	endif
	
	If SX3->( dbSeek("JAF_CCUSTO") )
		cReserv := SX3->X3_RESERV
		cUsado  := SX3->X3_USADO
	Endif
	
		
	If SX3->( dbSeek("JAF_AREA") )
		RecLock("SX3", .F.)
		SX3->X3_RESERV := cReserv
		SX3->X3_USADO  := cUsado
		SX3->( MsUnLock() )
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³gatilho para preencher com zeros a esquerda o campo JAW_PERLET³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if SX7->( !dbSeek("JAW_PERLET001") ) .or. alltrim(SX7->X7_REGRA) <> 'STRZERO(Val(M->JAW_PERLET),TamSX3("JAW_PERLET")[1])'
		if SX7->( !dbSeek("JAW_PERLET001") )
			lRec := .T.
		else
			lRec := .F.
		endif
		
		Reclock("SX7",lRec)
		SX7->X7_CAMPO	:=	"JAW_PERLET"
		SX7->X7_SEQUENC	:=	"001"
		SX7->X7_CDOMIN	:=	"JAW_PERLET"
		SX7->X7_TIPO	:=  "P"
		SX7->X7_REGRA   :=  'STRZERO(Val(M->JAW_PERLET),TamSX3("JAW_PERLET")[1])'
		SX7->X7_SEEK 	:=  "N"
		SX7->( msUnlock() )
		
		SX3->( dbSetOrder(2) )
		SX3->( dbSeek("JAW_PERLET") )
		Reclock("SX3",.F.)
		SX3->X3_TRIGGER := "S"
		SX3->( msUnlock() )
	endif     
	
endif         

//Incluído consulta F3 devido solicitação. BOPS 0000132231
SX3->( dbSetOrder(2) )
If SX3->( dbSeek("JAF_CCONTB") )  .AND. SX3->X3_F3 != 'CT1'
	RecLock("SX3", .F.) 
	SX3->X3_F3:= 'CT1'
	SX3->( msUnlock() )
Endif

if SX3->( dbSeek("JAY_PERLET") .and. Alltrim(X3_WHEN) <> "A210ValDis()")
		RecLock("SX3", .F.)
		SX3->X3_WHEN	:= "A210ValDis()"
		SX3->( msUnlock() )
endif

if SX3->( dbSeek("JAY_BIBLIO")) .and. Alltrim(SX3->X3_VISUAL) <> "A"
		RecLock("SX3", .F.)
		SX3->X3_VISUAL	:= "A"
		SX3->( msUnlock() )
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210VldCpo()ºAutor ³Rodrigo Fazan     º Data ³ 22/08/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao que verifica a possibilidade de alterar o campo   º±±
±±º          ³Formacao no cadastro de cursos.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GESTAO EDUCACIONAL                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210VldCpo()
Local lRet   := .T.
Local cQuery :=""

cQuery :=" Select Count(*) Grade"
cQuery +=" From "+RetSQLName("JAF")+" JAF, "+RetSQLName("JAH")+" JAH, "+RetSQLName("JBK")+" JBK "
cQuery +=" Where JAF.D_E_L_E_T_ = ' '"
cQuery +=" and JAH.D_E_L_E_T_ = ' '"	
cQuery +=" and JBK.D_E_L_E_T_ = ' '"
cQuery +=" and JAF.JAF_COD = JAH.JAH_CURSO
cQuery +=" and JAH.JAH_CODIGO = JBK.JBK_CODCUR
cQuery +=" and JAF.JAF_COD = '"+M->JAF_COD+"'"
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRBVLD", .F., .F.)
TCSetField( "TRBVLD", "Grade", "N", 10, 0 )
		if TRBVLD->Grade > 0
           lRet:=.F.
        endif
		TRBVLD->( dbCloseArea() )
		dbSelectArea("JAF")
Return lRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACAA210Vld³ Autor ³ Robson Alves          ³ Data ³21.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao de campos.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Gestao Educacional                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAA210Vld()
Local cCampo := ReadVar()
Local lRet   := .T.
Local nA     := 0

If JAW->( FieldPos("JAW_TPEMIS") ) > 0 .and. JAF->( FieldPos("JAF_DIPCER") ) > 0 .and. AllTrim( cCampo ) == "M->JAW_TPEMIS"
	If M->JAF_DIPCER == "1" .And. M->JAW_TPEMIS <> "2"
		MsgStop( OemToAnsi( STR0044 ) ) // "Para emissao de Diploma, apenas a opcao 'Apostilamento' pode ser selecionada."
		lRet := .F.
	EndIf
ElseIf JAW->( FieldPos("JAW_TPEMIS") ) > 0 .and. JAF->( FieldPos("JAF_DIPCER") ) > 0 .and. AllTrim( cCampo ) == "M->JAF_DIPCER"
	For nA := 1 To Len( aCols )
		GdFieldPut( "JAW_EMISDC", Space( 1 ), nA )
		GdFieldPut( "JAW_TPEMIS", Space( 1 ), nA )
	Next nA
	oGetd:oBrowse:Refresh()
ElseIf JFK->( FieldPos("JFK_CODMAT") ) > 0 .and. AllTrim( cCampo ) == "M->JFK_CODMAT"
	For nA := 1 To Len( aCols )
		If nA <> n .And. GdFieldGet( "JFK_CODMAT", nA ) == M->JFK_CODMAT
			MsgStop( STR0048, STR0017 ) //"Em uma mesma disciplina não pode ser cadastrado duas vezes o mesmo material."##"Atenção" 
			lRet := .F.
		EndIf
	Next nA
EndIf
                                                                                 
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC210MatDi³ Autor ³ Fabiana Leal          ³ Data ³25.07.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclusao de Materiais x Disciplinas (JFK).                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE - Gestao Educacional                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/


Function AC210MatDi()

Local nJAY       := n 
Local nPosCodDis := Ascan( aHeader, {|x| AllTrim(x[2]) == "JAY_CODDIS" })

Local cCadastro := STR0045 //"Materiais x Disciplinas"
Local aSize    := {}
Local aObjects := {}
Local aInfo    := {}
Local aPosObj  := {}
Local aPosGet  := {}
Local nUsado   := 0
Local npCodPro := 0
Local lDel := .T.
Local oDlg
Local oGet
Local i
Local lOk := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos que devem ser mostrados na Enchoice. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCpoEnch := { "JFK_CURSO", "JFK_VERSAO", "JFK_PERLET", "JFK_CODDIS" }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos p/ criacao de variaveis de memoria.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCpoVar := "JFK_CURSO|JFK_VERSAO|JFK_PERLET|JFK_CODDIS"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos p/ alteracao da Enchoice.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAltera := {}           

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos p/ exibição na GetDados.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCampos := "JFK_CODMAT|JFK_DESMAT|JFK_QTDE"

Local aTela2 := aTela
Local aGets2 := aGets  
                          
If AllTrim(aCols[nJay][nPosCodDis]) == ""
	MsgAlert(STR0046, STR0047) //"Necessário selecionar uma disciplina para atribuir materiais."##"Aviso:"
Else
	aTela := {}
	aGets := {}
	
	While Len(aColsJFK) <> Len(aCols)
		aadd(aColsJFK,{})
	End
	
	aColsJAY   := aClone(aCols)
	aHeaderJAY := aClone(aHeader)
	
	cAlias := "JFK"
	
	dbSelectArea("SX3")
	MsSeek("JFK")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o aHeader para os campos da GetDados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If len(aHeaderJFK) == 0
		While !Eof() .And. (x3_arquivo == "JFK")
			If X3USO(x3_usado) .And. cNivel >= x3_nivel .and.Trim(x3_Campo)$cCampos
				nUsado++
				Aadd(aHeaderJFK,{ alltrim( X3Titulo() ), x3_campo, x3_picture,;
					x3_tamanho, x3_decimal, x3_valid,;
					x3_usado, x3_tipo, x3_arquivo, x3_context } )
			EndIf
			dbSkip()
		Enddo
	EndIf
	
	aHeader := aClone(aHeaderJFK)
	aCols   := aClone(aColsJFK[nJAY])
	
	If Empty( aCols )
		
		// Carrega aCols
		dbSelectArea("JFK")
		dbSetOrder(1)
		
		JFK->(Dbseek(xFilial("JFK")+JAF->JAF_COD+JAW->JAW_VERSAO+JAW->JAW_PERLET+aColsJAY[nJay][nPosCodDis]))
		IF !EOF()
			While JFK->(!EOF() .And. JFK_FILIAL+JFK_CURSO+JFK_VERSAO+JFK_PERLET+JFK_CODDIS == xFilial("JFK")+JAF->JAF_COD+JAW->JAW_VERSAO+JAW->JAW_PERLET+aColsJAY[nJay][nPosCodDis])
				Aadd( aCols, Array( Len( aHeader ) + 1 ) )
				For i := 1 to len(aHeader)
					If	aHeader[i,10] = "V"
						aCols[Len(aCols), i] := CriaVar(aHeader[i,2])
					Else
						aCols[Len(aCols)][i] := FieldGet(FieldPos(aHeader[i][2]))
					EndIf
				Next i
				
				aCols[Len(aCols)][len(aHeader) + 1] := .F.
				JFK->(dbSkip())
			EndDo
		Else
	
			Aadd( aCols, Array( Len( aHeader ) + 1 ) )
			For i := 1 To Len( aHeader )
					aCols[1][i] := CriaVar(aHeader[i][2])
			Next i
			aCols[1,Len(aHeader)+1] := .F.
		Endif
	Else
		aCols := aClone(aColsJFK[nJAY])
	EndIf
	
	// Calcula as dimensoes dos objetos
	aSize := MsAdvSize(.T.)
	
	// calcula coordenadas do objeto
	aAdd(aObjects, {50, 25, .T., .T.})
	aAdd(aObjects, {50, 75, .T., .T.})
	
	aInfo := {aSize[1], aSize[2], aSize[3], aSize[4], 5, 5}
	aPosObj := msObjSize(aInfo, aObjects, .T.)
	aPosGet := msObjGetPos(aSize[3] - aSize[1], 396, {{5,30,140,165,150}})
	
	// Monta dialogo
	Define msDialog oDlg Title OemtoAnsi(cCadastro) From aSize[7],0 to aSize[6],aSize[5] of oMainWnd Pixel
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Rotina para geracao de variaveis de memoria.       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AcaMemory(cAlias,cCpoVar)
	
	M->JFK_CURSO  := JAF->JAF_COD
	M->JFK_VERSAO := JAF->JAF_VERSAO
	M->JFK_PERLET  := JAW->JAW_PERLET
	M->JFK_CODDIS := aColsJAY[nJay][nPosCodDis]
	
	EnChoice( cAlias, , 3,,,,aCpoEnch, aPosObj[1], aAltera, , , , , , , .T.)
	
	oGet := msGetDados():New(aPosObj[2][1], aPosObj[2][2], aPosObj[2][3], aPosObj[2][4], 3, "AC210LCON", "AllWaysTrue","" , lDel   ,       ,       , .T.)
	
	//Activate msDialog oDlg on Init EnchoiceBar(oDlg, {|| lOk := .T.,oDlg:End()}, {|| oDlg:End()},,  )
	Activate msDialog oDlg on Init EnchoiceBar(oDlg, {|| If(Obrigatorio(aGets,aTela) .and. AC210LCON(),(lOk := .T.,oDlg:End()),lOk := .F.)}, {|| lOk := .F.,oDlg:End()},, )
	
	If lOk //Grava informacoes
		aColsJFK[nJAY] := aClone(aCols)
		aHeaderJFK     := aClone(aHeader)
	Endif
	
	n          := nJAY
	aCols      := aClone(aColsJAY)
	aHeader    := aClone(aHeaderJAY)
	
	aTela := aTela2
	aGets := aGets2
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC210LCONºAutor  ³Fabiana Leal        º Data ³  26/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a linha do acols da tabela JFK                      º±±
±±ºDesc.     ³ ( Disciplinas x Materiais)                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ AC210LCON                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA210                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210LCON
Local lRet := .T.
Local i := 0
Local y := 0
Local nPosJFKCODMAT := Ascan( aHeader, {|x| AllTrim(x[2]) == "JFK_CODMAT"  })
Local nPosJFKQTDE := Ascan( aHeader, {|x| AllTrim(x[2]) == "JFK_QTDE"  })

If GdDeleted(n)
	lRet := .T.
Else 
	For i := 1 to Len(aCols)
		For y := i + 1 to Len(aCols)
			If aCols[i][nPosJFKCODMAT] == aCols[Y][nPosJFKCODMAT] .And. GDDeleted(i) == .F. .And. GDDeleted(y) == .F.
				lRet := .F.
				MsgStop(STR0048,STR0017) //"Em uma mesma disciplina não pode ser cadastrado duas vezes o mesmo material."##"Atenção" 
				i := Len(aCols)
				y := Len(aCols)
				lRet := .F.
			Endif
		Next y  
	Next i
	
	If lRet == .T.
		For i := 1 to Len(aCols)
			If AllTrim(aCols[i][nPosJFKCODMAT]) == ""
				MsgStop(STR0049,STR0017) //"Favor informar código do material."##"Atenção"
				lRet := .F.
			ElseIf AllTrim(cValtoChar(aCols[i][nPosJFKQTDE])) == "0"
				MsgStop(STR0050,STR0017) //"Favor informar a quantidade."##"Atenção"
				lRet := .F.
			End If
		Next i
	EndIf
	
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210VldPerLetºAutor  ³Alberto Deviciente  º Data ³  19/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao para nao permitir que seja cadastrado um periodo     º±±
±±º          ³ letivo repetido sendo que o mesmo acabou de ser deletado e     º±±
±±º			 ³ ainda nao foi confirmada sua delecao.    					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GESTAO EDUCACIONAL                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210VldPerLet(nTipo)
Local lRet	:= .T.
Local nInd	:= 0
Local nInd2	:= 0
Local cPerlet	:= Iif(nTipo==2,aCols[oGetd:oBrowse:nAt,2],M->JAW_PERLET)
Local cHabili	:= Iif(nTipo==1,aCols[oGetd:oBrowse:nAt,6],M->JAW_HABILI)

For nInd:=1 To Len(aCols)-1
	For nInd2:=nInd+1 To Len(aCols) 
		if aCols[nInd][2] == cPerlet
			if GDDeleted(nInd)
			   	MsgAlert(STR0053 + aCols[nInd][1] + ".")//"Você está tentando incluir um período letivo que acabou de excluir. Item "#.
			   	lRet := .F.
			else                   
				If aCols[nInd][6] == cHabili
					MsgAlert(STR0026 + aCols[nInd][2] + STR0027)  // "O Período Letivo " # " já está cadastrado."
					lRet := .F.
				Endif
			endif
		endif
	Next nInd2
Next nInd

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CheckDis  ºAutor  ³Alberto Deviciente  º Data ³  05/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se existe disciplinas cadastradas iguais ao do    º±±
±±º          ³ curso que sera replicado para a outra Filial               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CheckDis( cOrigem, cCurso, cVersao, cDestino )
Local lRet
Local cQuery	:= ""
Local cDiscip	:= ""

cQuery += "select distinct JAY.JAY_CODDIS DIS"
cQuery += " from "
cQuery += RetSQLName("JAY") + " JAY "
cQuery += " where JAY.D_E_L_E_T_ <> '*' "
cQuery += " and JAY.JAY_CODDIS NOT IN "
cQuery += " ( select JAE.JAE_CODIGO "
cQuery += " from "
cQuery += RetSQLName("JAE") + " JAE "
cQuery += " where JAE.JAE_FILIAL = '" + cDestino + "' "
cQuery += " and JAE.D_E_L_E_T_ <> '*' ) "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYFIL", .F., .F. )

QRYFIL->( dbGoTop() )
while QRYFIL->( !eof() )
	If Empty(cDiscip) 
		cDiscip += AllTrim( QRYFIL->DIS )
	else
		cDiscip += ", "+AllTrim( QRYFIL->DIS )
	endif
	QRYFIL->( dbSkip() )
end
		QRYFIL->( dbGoTop() )
		If !Empty(cDiscip)
			Aviso( STR0017, STR0055 +cDiscip+".", {"Ok"} ) //"Atenção"###"Para replicar este curso, antes devem ser replicadas as discilplinas: "###"." 
			lRet := .F.
		else
			lRet := .T.
		endif
		QRYFIL->( dbCloseArea() )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210MatC ºAutor  ³Cleber Souza        º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de Inclusão da Matriz Curricular do Curso Padrão.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPC1 = Alias da tabela									  ³±±
±±³			 ³ EXPN1 = Numero do Recno									  ³±±
±±³			 ³ EXPN2 = Opção da rotina									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Function AC210MatC(cAlias,nReg,nOpc)
                         
Local nOpcA      := 0
Local lAtuGrade    := .F.			// Indica se a grade de disciplinas foi alterada
Local bOk        := {|| IIF(AC210VALMAT() .and. A210ConfMC(@lAtuGrade) ,{nOpcA := 1,oDlgMat:END()},.F.)}
Local bCancel    := {|| Ac210Lock("", "2"), nOpcA := 0,oDlgMat:END()}
Local bBlock
Local aSize  	 := {}
Local aInfo	     := {}  
Local aObjects   := {}  
Local aHeader    := {}
Local aCols      := {}     
Local aRetMat    := {} 
Local aRetDis    := {}   
Local aTitDis    := {}
Local aPagDis    := {}   
Local aFields    := {}
Local aSizes     := {} 
Local aGetDis    := {}
Local aTelDis    := {}
Local aButtons 	 := {}

Local nX         := 0
Local nY         := 0
Local nComp      := 0   
Local nPeri      := 0
Local nDisA      := 0   
Local nCount	 := 0

Private nComponente := 1
Private nCompAnt    := 1
Private nPeriodo    := 1
Private nPerAnt     := 1   
Private nDisAti     := 1
Private nDisAnt     := 1

//Relacao dos Objetos 
Private oDlgMat   
Private oEncCur             
Private oGetComp   
Private oPerLet   
Private oFolder      
Private oEnc  
Private oGet  

//Arrays de Apoio 
Private aCurricular := {}    
Private aPeriodos   := {}
Private aPerAux     := {}  
Private aModelos    := {}
Private aObjetos    := {{},{}}
Private aColsItens  := {}
Private aDelIteComp := {}
                              
Private hOk     := LoadBitmap(GetResources(),"LBOK")  //OK
Private hNo     := LoadBitmap(GetResources(),"LBNO")  //Nao OK   

Private lDisciplina := .T.
Private lAtividade  := .T.
Private lCarMin		:= .F.
Private lCarMax		:= .F.
Private lCreMin		:= .F.
Private lCreMax		:= .F.

Private aSavaHeader := {{},{},{}}
Private aSavaCols   := {{},{},{}}   
Private aSavTela    := {}     
Private aSavGets    := {}     
Private aTela       := {}  
Private aGets       := {}
Private aCpoEnc     := {{},{}}  

Private aReqItens   := {}
Private aReqDels    := {}

//Seta a variável publica do sistema como alteração para permitir as execuções da getdados
ALTERA				:= .T.

CursorWait()

//Posição da Tela                                                
aSize	:= MsAdvSize()
aInfo	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
aPosObj := MsObjSize(aInfo,aObjects,.T.)

dbSelectArea("JHZ")
JHZ->( dbSetOrder(1) )//JHZ_FILIAL+JHZ_CURSO+JHZ_VERSAO+JHZ_PERLET+JHZ_HABILI+JHZ_COMP
JHZ->( dbSeek( xFilial("JHZ")+JAF->JAF_COD+JAF->JAF_VERSAO ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena o aHeader e aCols para os Componentes Curriculares  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader                := aClone(APBuildHeader("JHZ"))
aCols                  := aClone(AC210aCols("JHZ",Len(aHeader)))
aSavaHeader[COMPONENTE] := aClone(aHeader)
aSavaCols[COMPONENTE]   := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena o aHeader e aCols para Disciplinas 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader                := aClone(APBuildHeader("JAY"))
aCols                  := aClone(AC210aCols("JAY",Len(aHeader)))
aSavaHeader[DISCIPLINA] := aClone(aHeader)
aSavaCols[DISCIPLINA]   := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena o aHeader e aCols para Atividades          		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader                := aClone(APBuildHeader("JI2"))
aCols                  := aClone(AC210aCols("JI2",Len(aHeader)))
aSavaHeader[ATIVIDADE] := aClone(aHeader) 
aSavaCols[ATIVIDADE]   := aClone(aCols)  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o vetor com os campos a serem utilizados na Enchoice   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(dbSetOrder(1))
SX3->(MsSeek("JI1"))
While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "JI1") 
	If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)
		Aadd(aCpoEnc[1],SX3->X3_CAMPO)
		Aadd(aCpoEnc[2],SX3->X3_CONTEXT)
	EndIf
	SX3->(dbSkip())
Enddo   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os vetores com as opcoes no Folder (Modelo Curricular) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !AC210MATRIZ(nOpc,@aRetDis)   
	Return()
EndIF    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os vetores com os Laboratorios utilizados nas Operacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY:=1 to Len(aRetDis)
	AADD(aTitDis,OemToAnsi(aRetDis[nY,1]))
	AADD(aPagDis,aRetDis[nY,2])
Next nY

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Reset das Variaveis de Controle da Tela.					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nComponente   :=1
nPeriodo      :=1
nDisciplina   :=1   

DEFINE MSDIALOG oDlgMat TITLE STR0067 From aSize[7],000 To aSize[6],aSize[5] OF GetWndDefault() PIXEL  //"Matriz Curricular"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da Enchoice do Curso		     				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory("JAF")
oEncCur:=MsMGet():New("JAF",nReg,2,,,,,{1,1,27,50},,3,,,,oDlgMat,,.T.,,,,,,,.T.)
oEncCur:oBox:Align := CONTROL_ALIGN_TOP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da GetDados do Componente	     				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetComp := MsNewGetDados():New(1,2,95,382,GD_INSERT+GD_DELETE+GD_UPDATE,{||AC210LIOK()},{||AC210TUOK(o)},"",,,,,,,oDlgMat,aSavaHeader[COMPONENTE],aSavaCols[COMPONENTE])
oGetComp:bChange := {|| nCompAnt:=nComponente,nComponente:=oGetComp:nAT,nPerAnt:=nPeriodo,nPeriodo:=1,nDisAnt:=nDisAti,nDisAti:=1,AC210FCHANGE(1)}
oGetComp:oBrowse:Align := CONTROL_ALIGN_TOP   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao da ListBox do Periodo Letivo     				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Preenche os titulos dos campos			
aFields := {"",STR0063,STR0064,STR0065,STR0066,STR0090} //Cod.Periodo###"Periodo Letivo"###"Cod.Habil"###"Habilitação"###"Carga Horaria"
                                      
//Preenche o tamanho dos campos								 
aSizes := {35, 80, 120, 80, 120 , 20}
bBlock:= {||Afill(Array(Len(aSizes))," ")} 
aPeriodos := aCurricular[nComponente,_PER]

oPerLet:= TwBrowse():New(1,0.49,150,110,bBlock,aFields,aSizes,oDlgMat)
oPerLet:SetArray(aPeriodos)      
oPerLet:lMChange      := .F.      
oPerLet:nClrBackFocus := GetSysColor(13)
oPerLet:nClrForeFocus := GetSysColor(14) 
oPerLet:bLine :=   {||{aPeriodos[oPerLet:nAt,1],aPeriodos[oPerLet:nAt,2],aPeriodos[oPerLet:nAt,3],aPeriodos[oPerLet:nAt,4],;
					   aPeriodos[oPerLet:nAt,5],aPeriodos[oPerLet:nAt,6]}}    
oPerLet:bChange := {||{nPerAnt:=nPeriodo,nPeriodo:=oPerLet:nAt}} 
oPerLet:bLDblClick 		 := {||{ AC210DBLPER() }}
oPerLet:Align   := CONTROL_ALIGN_ALLCLIENT

//Botoes
aAdd( aButtons, {"PMSDOC",{|| AC210PreRM()},STR0014, STR0051 } ) // "Pré-Requisitos"###"Pré-Req" 
aAdd( aButtons, {"BMPTABLE",{|| A210IteComp(nReg)},STR0104, STR0105 } ) //"Itens do Componente"###"Itens Comp"

ACTIVATE MSDIALOG oDlgMat ON INIT (EnchoiceBar(oDlgMat,bOk,bCancel,,aButtons))


If nOpcA == 1
	Begin Transaction
		AC210GRVALL(lAtuGrade)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Libera o bloqueio de todos os modelos curriculares bloqueados  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Ac210Lock("", "2")
    End Transaction 
EndIf	

CursorArrow()

Return      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210aColsºAutor  ³Cleber Souza        º Data ³  01/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina utilizada para geração de aCols com os dados em     º±±
±±º          ³ branco.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPC1 = Alias da tabela									  ³±±
±±³			 ³ EXPN1 = Quantidade de campos usados no aHeader			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPA1 = Array com a aCols montada mais sem conteudo.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC210aCols(cAlias,nUsado)

Local aAreaAnt := GetArea()
Local aAreaSX3 := SX3->(GetArea())
Local aColsTmp := {}

nUsado++

//Monta o aCols em um array auxiliar
aColsTmp := Array(1,nUsado)
	
nUsado := 0
dbSelectArea("SX3")
dbSetorder(1)
MsSeek(cAlias)
While !Eof() .And. (X3_ARQUIVO == cAlias)
	If X3Uso(X3_USADO) .And. (cNivel >= X3_NIVEL)
		nUsado++
		If cAlias == "JHZ" .or. cAlias == "JAY"
        	 if x3_campo $ "JAY_DDISCI"
	        	 aColsTmp[1,nUsado] := ""
        	 else
	        	 aColsTmp[1,nUsado] := CriaVar(AllTrim(x3_campo))
        	 endif
		Else
			If x3_tipo == "C"
				aColsTmp[1,nUsado] := Space(x3_tamanho)
			ElseIf x3_tipo == "N"
				aColsTmp[1,nUsado] := 0
			ElseIf x3_tipo == "D"
				aColsTmp[1,nUsado] := CtoD("  /  /  ")
			Elseif X3_TIPO == "M"
				aColsTmp[1,nUsado] := ""
			Else
				aCols[1][nUsado]   := .F.
			Endif
		EndIf
	EndIf
	dbSkip()
EndDo
aColsTmp[1,nUsado+1] := .F.
	
RestArea(aAreaSX3)
RestArea(aAreaAnt) //Retorna a area corrente

Return(aColsTmp)                       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210MATRIZºAutor  ³Cleber Souza        º Data ³  01/13/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Rotina utilizada para carregar a array aCurricular com os º±±
±±º          ³  dados referentes a matriz curricular.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPC1 = Codigo do Curso									  ³±±
±±³			 ³ EXPC2 = Versao do Curso									  ³±±
±±³			 ³ EXPN1 = Opção da rotina									  ³±±
±±³			 ³ EXPA1 = Array para retorno dos modelos curriculares.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210MATRIZ(nOpc,aRetDis)        

Local cTitMod      := "" 
Local nPosLet      := 0   
Local cTeclas      := ""     
Local aColsAux     := {} 
Local aHeadAux     := {}  

Local nX           := 0  
Local nY           := 0  
Local nComp        := 0
Local nPeri        := 0  
Local cPerlet      := ""
Local cHabili      := ""
     
Local lSemVinc     := .F.
Local aCompPer	   := {} //Armazena o componente e o periodo

Local nPosCodMod := aScan( aSavaHeader[COMPONENTE], { |x| Alltrim(x[2])=="JHZ_CODMOD" } )
Local aMods   	 := {}
Local nPos
Local lAchouJHZ  := .F.
Local cCodMod  	 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³              Nova estrutura do vetor aResultados             ³
//ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ Elemento ³                     Descricao                     ³
//ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ [1,1]    ³ Componete   							 			 ³
//³          ³                    	                             ³
//³ [1,2]    ³ Periodos Letivos 					 			 ³
//³ [1,2,01] ³ Cod Periodo							 			 ³
//³ [1,2,02] ³ Descricao do Periodo					 			 ³
//³ [1,2,03] ³ Codigo da Habilidade        				 		 ³
//³ [1,2,04] ³ Descricao da Habilidade     				 		 ³
//³ [1,2,05] ³ Carga horária do período letivo	 		 ³
//³          ³                    	                             ³
//³ [1,3,1]  ³ Disciplinas/Atividades (Enchoice)				 ³
//³ [1,3,2]  ³ Disciplinas/Atividades (GetDados)				 ³
//³          ³                    	                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Componentes curriculares.							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JHZ")
dbSetOrder(1)
If dbSeek(xFilial("JHZ")+JAF->JAF_COD+JAF->JAF_VERSAO)
	lAchouJHZ := .T.
	While JHZ->(!EOF()) .and. JHZ->JHZ_FILIAL+JHZ->JHZ_CURSO+JHZ->JHZ_VERSAO == xFilial("JHZ")+JAF->JAF_COD+JAF->JAF_VERSAO
	    nPos := Ascan(aColsAux,{|x|x[1]==JHZ->JHZ_COMP})
	    If nPos == 0
		    Aadd(aColsAux,Array(Len(aSavaHeader[COMPONENTE])+1))
			For nX := 1 To Len(aSavaHeader[COMPONENTE])                
  				If (aSavaHeader[COMPONENTE][nX,10] # "V")
				    aColsAux[Len(aColsAux),nX] := &(FieldName(FieldPos(AllTrim(aSavaHeader[COMPONENTE][nX,2]))))
  				Else
  				    aColsAux[Len(aColsAux),nX] := CriaVar(AllTrim(aSavaHeader[COMPONENTE][nX,2]))
  				EndIf
   			Next nX
   	 		aColsAux[Len(aColsAux),Len(aSavaHeader[COMPONENTE])+1] := .F.
   	 		
			aAdd(aCompPer,{JHZ->JHZ_COMP,JHZ->JHZ_PERLET})
  	 	Else
  	 		aCompPer[nPos][2] := aCompPer[nPos][2]+"|"+JHZ->JHZ_PERLET
        EndIF

		If Empty(JHZ->JHZ_PERLET)
			lSemVinc := .T.        
		EndIf
			
		JHZ->(dbSkip())
	EndDo
    
	aSort(aColsAux,,,{|x,y|x[1]<y[1]})
	aSort(aCompPer,,,{|x,y|x[1]<y[1]})

    For nX:=1 to Len(aColsAux)
		Aadd(aCurricular,{aColsAux[nX,1],{},{},aColsAux[nX][nPosCodMod],{}})     
    Next nX

	aSavaCols[COMPONENTE] := aClone(aColsAux)
Else
	Aadd(aCurricular,{JHZ->JHZ_COMP,{},{},"",{}})     
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Periodos Letivos.									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    

//Incluindo item "sem associação a periodos letivos
AADD(aPerAux,{hNo,"",STR0068,"","",""})  //"sem associacao a periodo letivo"

dbSelectArea("JAW")
dbSetOrder(1)
If dbSeek(xFilial("JAW")+JAF->JAF_COD+JAF->JAF_VERSAO)
	While JAW->(!EOF()) .AND. JAW->JAW_FILIAL+JAW->JAW_CURSO+JAW->JAW_VERSAO == xFilial("JAW")+JAF->JAF_COD+JAF->JAF_VERSAO
	
		AADD(aPerAux,{hNo,;
		              IIF(Empty(JAW->JAW_DPERLE),Space( TamSX3("JAW_PERLET")[1] ),JAW->JAW_PERLET),;
		              JAW->JAW_DPERLE,;
		              IIF(Empty(JAW->JAW_DPERLE),Space( TamSX3("JAW_HABILI")[1] ),JAW->JAW_HABILI),;
		              Posicione("JDK",1,xFilial("JDK") + JAW->JAW_HABILI,"JDK_DESC"),;
   		              JAW->JAW_CARGA})

		JAW->(dbSkip())	
	EndDo
EndIf

If Len(aPerAux)==0
	MsgAlert(STR0069 + JAF->JAF_COD + STR0070 + JAF->JAF_VERSAO) //"Nao existem periodos letivos informados para o curso "###" versao "
	Return(.F.)
EndIf

//Inclui os periodos do curso no array aCurricular
For nY:=1 to Len(aCurricular)
	For nPeri:=1 to Len(aPerAux)
		AADD(aCurricular[nY,_PER],aClone(aPerAux[nPeri]))   
		AADD(aCurricular[nY,_DIS],{})
	Next nPeri
Next nY	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega Matriz Disciplinas e Atividades.					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nComp:=1 to Len(aCurricular)   		//Por Componente
	
	if lAchouJHZ
		cCodMod := aCurricular[nComp,_CMD]
	else
		cCodMod := JAF->JAF_CODMOD
	endif

	if Empty(cCodMod)
		Exit
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua o bloqueio do modelo curricular para que o mesmo nao seja alterado ³
	//³simultaneamente pela rotina de cadastro de modelo curricular              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if Ac210Lock(cCodMod, "1")
		//"O modelo curricular "###" pertencente a Matriz Curricular desse curso está sendo utilizado por outro usuário. Portanto não será possível efetuar manutenção na Matriz Curricular desse curso agora"
		MsgAlert(STR0106+AllTrim(cCodMod+"-"+Posicione("JHV",1,xFilial("JHV")+cCodMod,"JHV_DESC"))+STR0107+".")
		Return .F.
	endif

	nPos := aScan( aMods, { |x| x[1] == cCodMod } )
	if nPos > 0
		aModelos := aClone(aMods[nPos,2])
	else
		aAdd(aMods, {cCodMod,A210Modelo(cCodMod)})
		aModelos := aClone(aMods[Len(aMods),2])
	endif
	
	aCurricular[nComp,_MOD] := aClone(aModelos)
	
	For nPeri:=1 to Len(aCurricular[nComp,_PER] )  //Por Periodo Letivo 
		cPerLet := IIF(nPeri==1 .and. lSemVinc,aCurricular[nComp,_PER,nPeri+1,_PERLET],aCurricular[nComp,_PER,nPeri,_PERLET])
		cHabili := IIF(nPeri==1 .and. lSemVinc,aCurricular[nComp,_PER,nPeri+1,_HABILI],aCurricular[nComp,_PER,nPeri,_HABILI])
		
		For nY:=1 to Len(aModelos) 		//Por Item da Grade Curricular
			AADD(aCurricular[nComp,_DIS,nPeri],{{},{}})
			
			If aModelos[nY,2] == "1" 	//Disciplina
				aColsAux := {} 
				// verifica se periodo letivo esta associado ao componente ou se nao esta associado a periodo letivo
				If !Empty(aCompPer) .and. Iif(lSemVinc,Alltrim(aCompPer[nComp,2])== Alltrim(aCurricular[nComp,_PER,nPeri,_PERLET]),Alltrim(aCurricular[nComp,_PER,nPeri,_PERLET]) $ Alltrim(aCompPer[nComp,2])) .and. Alltrim(aCompPer[nComp,1]) == Alltrim(aCurricular[nComp,1])		
					dbSelectArea("JAY")
					dbSetOrder(5)  
					If DbSeek(xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+aSavaCols[COMPONENTE,nComp,1]+Substr(aModelos[nY,1],7,3))
		            
						//Marcar o Periodo Letivo  
						aCurricular[nComp,_PER,nPeri,_OK] := hOK
					
						While JAY->(!EOF()) .AND. JAY->JAY_FILIAL+JAY->JAY_CURSO+JAY->JAY_VERSAO+JAY->JAY_PERLET+JAY->JAY_HABILI+JAY->JAY_COMP+JAY->JAY_ITEMOD ==;
							xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+aSavaCols[COMPONENTE][nComp,1]+Substr(aModelos[nY,1],7,3)
      						Aadd(aColsAux,Array(Len(aSavaHeader[DISCIPLINA])+1))
      						For nX := 1 To Len(aSavaHeader[DISCIPLINA])                
				  				If (aSavaHeader[DISCIPLINA][nX,10] # "V")
							    	aColsAux[Len(aColsAux),nX] := &(FieldName(FieldPos(AllTrim(aSavaHeader[DISCIPLINA][nX,2]))))
				  				Else
							    	aColsAux[Len(aColsAux),nX] := CriaVar(AllTrim(aSavaHeader[DISCIPLINA][nX,2]))
								EndIf
							Next nX
					 		aColsAux[Len(aColsAux),Len(aSavaHeader[DISCIPLINA])+1] := .F.
							JAY->(dbSkip())
						EndDo
						aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aColsAux)
										
					Else
						aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[DISCIPLINA])
					EndIF
				Else
					aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[DISCIPLINA])
				EndIf					
			Else 						//Atividade
				If !Empty(aCompPer) .and. Iif(lSemVinc,Alltrim(aCompPer[nComp,2])== Alltrim(aCurricular[nComp,_PER,nPeri,_PERLET]),Alltrim(aCurricular[nComp,_PER,nPeri,_PERLET]) $ Alltrim(aCompPer[nComp,2])) .and. Alltrim(aCompPer[nComp,1]) == Alltrim(aCurricular[nComp,1])
					dbSelectArea("JI2")
					dbSetOrder(1)  //JI2_FILIAL+JI2_CURSO+JI2_VERSAO+JI2_PERLET+JI2_HABILI+JI2_COMP+JI2_ITEMOD+JI2_CODGRP
					aColsAux := {} 
					If DbSeek(xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerlet+cHabili+aSavaCols[COMPONENTE][nComp,1]+Substr(aModelos[nY,1],7,3))
			 			//Marcar o Periodo Letivo
						aCurricular[nComp,_PER,nPeri,_OK] := hOK
		
						While JI2->(!EOF()) .AND. JI2->JI2_FILIAL+JI2->JI2_CURSO+JI2->JI2_VERSAO+JI2->JI2_PERLET+JI2->JI2_HABILI+JI2->JI2_COMP+JI2->JI2_ITEMOD ==; 
							xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerlet+cHabili+aSavaCols[COMPONENTE][nComp,1]+Substr(aModelos[nY,1],7,3)				
      						Aadd(aColsAux,Array(Len(aSavaHeader[ATIVIDADE])+1))
      						For nX := 1 To Len(aSavaHeader[ATIVIDADE])                
				  				If (aSavaHeader[ATIVIDADE][nX,10] # "V")
								    aColsAux[Len(aColsAux),nX] := &(FieldName(FieldPos(AllTrim(aSavaHeader[ATIVIDADE][nX,2]))))
				  				Else
				 	 			    aColsAux[Len(aColsAux),nX] := CriaVar(AllTrim(aSavaHeader[ATIVIDADE][nX,2]))
				  	 			EndIf
				   	 		Next nX
						 	aColsAux[Len(aColsAux),Len(aSavaHeader[ATIVIDADE])+1] := .F.
							JI2->(dbSkip())
						EndDo
						aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aColsAux)
					Else
						aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[ATIVIDADE])
					EndIF
				Else
					aCurricular[nComp,_DIS,nPeri,nY,2]:= aClone(aSavaCols[ATIVIDADE])				
				EndIF
			EndIF  
			
			//Carrega Enchoice
			// verifica se periodo letivo esta associado ao componente ou se nao esta associado a periodo letivo
			If !Empty(aCompPer) .and. Alltrim(aCurricular[nComp,_PER,nPeri,_PERLET]) $ Alltrim(aCompPer[nComp,2]) .and. Alltrim(aCompPer[nComp,1]) == Alltrim(aCurricular[nComp,1])
				dbSelectArea("JI1")
				dbSetOrder(1)  
				aColsAux := {} 
				If DbSeek(xFilial("JI1")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerlet+cHabili+aSavaCols[COMPONENTE,nComp,1]+Substr(aModelos[nY,1],7,3))
					aCurricular[nComp,_DIS,nPeri,nY,1]:= aClone(AC210FILENC("JI1",.T.))
				Else                      
					aCurricular[nComp,_DIS,nPeri,nY,1]:= aClone(AC210FILENC("JI1",.F.))
				EndIf                                                                  
			Else
				aCurricular[nComp,_DIS,nPeri,nY,1]:= aClone(AC210FILENC("JI1",.F.))	
			EndIf
			
		Next nY
	Next Peri
Next nComp


Return(.T.)
                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210DBLPERºAutor  ³Cleber Souza        º Data ³  01/16/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de DblClick utilizado no objeto TWBrowse dos        º±±
±±º          ³ Periodos Letivos.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ NIL							                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210DBLPER()
Local nFor 		:= 0	//Contador de laço
Local lSelected	:= !aPeriodos[oPerLet:nAT,1] == hOk
Local nY 		:=0
Local nPosTpCom := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_TIPCOM" } )
                        
//Verifica se o componente nao possui ligação por periodo letivo.
If aPeriodos[1,1] == hOk .and. oPerLet:nAT > 1
	MsgAlert(STR0071) //"Esse componente não pode ser associado a esse periodo letivo."
	Return
EndIf	 

//Verifica se a linha do componente esta deletada.
If oGetComp:aCols[oGetComp:nAT,Len(oGetComp:aheader)+1]
	MsgAlert(STR0071) //"Esse componente não pode ser associado a esse periodo letivo."
	Return
EndIF

if oPerLet:nAT > 1 //Somente entra nesta validacao se o periodo letivo selecionado nao for "SEM ASSOCIACAO A PERIODO LETIVO"
	if lSelected //Se foi selecionado o periodo letivo, verifica se o mesmo componente ja foi tambem associado a outro periodo letivo
		
		for nY:=2 to len(aPeriodos)
			if aPeriodos[nY,1] == hOk //Verifica se ja existe outro periodo letivo selecionado para o componente
				if oGetComp:aCols[nComponente,nPosTpCom] == "1" //Obrigatorio
					MsgAlert(STR0124)//"Para associar o componente a mais de um período letivo, o mesmo deve estar configurado como OPTATIVO."
					Return
				endif
			endif
		next nY

	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o item "sem associação com período letivo for acionado" os outros devem ser desmarcados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AllTrim(Upper(aPeriodos[oPerLet:nAT,3])) == AllTrim(Upper(STR0068))
	For nFor := 1 To Len(aPeriodos)
		If nFor == 1  
			// Caso esteja marcada: Desmarca
			If aPeriodos[nFor,1] == hOk
				aPeriodos[nFor,1] := hNo
			Else    
			// Caso contrario: Marca
				aPeriodos[nFor,1] := hOk
			Endif
		Else
			aPeriodos[nFor,1] := hNo
		EndIf
		oPerLet:Refresh()
	Next nFor
Else
	If aPeriodos[oPerLet:nAT,1] == hOk
		aPeriodos[oPerLet:nAT,1] := hNo
	Else
		aPeriodos[oPerLet:nAT,1] := hOk
	EndIf	
	oPerLet:Refresh()     
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210FCHANGEºAutor  ³Cleber Souza        º Data ³  01/16/06 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina que atualiza as informações da tela durante o eventoº±±
±±º          ³ Change dos objetos (Componentes e Periodos Letivos).       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPA1 = Array com o change dos objetos da tela:			  ³±±
±±³			 ³	       1= Navegação entre os componetes.                  ³±±
±±³			 ³	       2= Navegação entre os Periodos Letivos	 		  ³±±
±±³			 ³	       3= Navegação entre os folder dos Modelos Curric.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210FCHANGE(nTipo)  
Local nX    	:= 0
Local aAux 		:= {}
Local nPosMod 	:= 0
Local cCodMod  	:= ""

If nTipo <= 1

	If nComponente > Len(aCurricular)
		nPosMod		:= aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_CODMOD" } )
		cCodMod 	:= oGetComp:aCols[nComponente,nPosMod]
		
		Aadd(aCurricular,{"",{},{},"",{}})
		aCurricular[nComponente,_PER] := aClone(aPerAux)
		
		if !Empty(cCodMod)
			//Adiciona o array com o controle do modelo curricular
			A210VldMod(cCodMod,.T.)
		endif
		
	EndIF
	
	if nCompAnt > nComponente
		if len(oGetComp:aCols) < Len(aCurricular)
			aDel(aCurricular, nCompAnt)
		endif
		
		for nX:=1 to Len(aCurricular)
			if aCurricular[nX] <> NIL
				aAdd(aAux, aCurricular[nX])
			endif
		next nX
		
		aCurricular := aClone(aAux)
	endif
	
	aPeriodos    := aCurricular[nComponente,_PER]     
	
	//Verifica se existe periodo marcado
	nPeriodo     := 1 
	oPerLet:nAT  := 1
	For nX:=1 to Len(aPeriodos)
		If aPeriodos[nX,1]==hOK
			nPeriodo     := nX 
			oPerLet:nAT  := nX
		EndIf
	Next nX
	oPerLet:Refresh()

EndIF

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210LIOK ºAutor  ³Clebe Souza	     º Data ³  01/16/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação da linha da GetDados dos componentes da matriz.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPL1 = Caso TRUE a linha da GetDados esta correta.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210LIOK()

Local lRet 			:= .T.
Local nPosComp		:= Ascan(aSavaHeader[COMPONENTE],{|x| Upper(Alltrim(x[2])) == "JHZ_COMP"}) //Componente
Local nPosDis		:= Ascan(aSavaHeader[COMPONENTE],{|x| Upper(Alltrim(x[2])) == "JHZ_CODDIS"}) //Disciplina
Local nPosCodMod	:= Ascan(aSavaHeader[COMPONENTE],{|x| Upper(Alltrim(x[2])) == "JHZ_CODMOD"})

If Empty(oGetComp:aCols[oGetComp:nAT,nPosDis]) //Verifica se a Disciplina do componente foi informada
	MsgAlert(STR0108+oGetComp:aCols[oGetComp:nAT,nPosComp]+".") //"É obrigatório informar o campo Disciplina para o componente curricular "###"."
	lRet := .F.
ElseIf Empty(oGetComp:aCols[oGetComp:nAT,nPosCodMod]) //Verifica se o Modelo Curricular do componente foi informado
	MsgAlert(STR0109+oGetComp:aCols[oGetComp:nAT,nPosComp]+".") //"É obrigatório informar o Modelo Curricular para o componente "###"."
	lRet := .F.
EndIF

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210TUOK ºAutor  ³Cleber Souza        º Data ³  01/16/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida todas as informações contidas na GetDados dos       º±±
±±º          ³ componentes da Matriz curricular.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPO1 = Objeto NewGetDados								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPL1 = Se TRUE as informações estão corretas.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210TUOK(o)
Local lRet        := .T.  
Local nComp	      := 0
Local nOldPos     := oGetComp:oBrowse:nAt

For nComp := 1 to Len(oGetComp:aCols) 
	oGetComp:oBrowse:nAt := nComp
	
	If !AC210LIOK(o)
		lRet := .f.
		Exit
	EndIf                                                                                                                     
Next nComp

oGetComp:oBrowse:nAt := nOldPos

Return(lRet) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210IniComºAutor  ³Cleber Souza		  º Data ³  01/16/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina que inicializa os itens dos componentes da matriz.  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPC1 = Proxima sequencia do componente.					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210IniCom()
Local nTam := TamSX3("JHZ_COMP")[1]
Local cSeq := "  "
Local nPos

If Alltrim(FunName())#"ACAA210
	Return("")
EndIF	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso o objeto das Operacoes nao seja criado, envia a numera- ³
//³ cao do aEspecificacao.										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCurricular) > 0 .and. ValType(oGetComp) <> "U"
	IF Empty(oGetComp:aCols[Len(oGetComp:aCols),1])
		nPos := If(Len(oGetComp:aCols)==1,1,Len(oGetComp:aCols)-1)
		cSeq := Soma1(oGetComp:aCols[nPos,1],nTam)
	Else
		cSeq := oGetComp:aCols[oGetComp:oBrowse:nAt,1]
	EndIF
Else
	cSeq := StrZero(1,nTam)
EndIF	

Return(cSeq)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210FILENC ºAutor  ³Cleber Souza        º Data ³  01/17/06 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina utilizada para pesquisar e preencher os dados da    º±±
±±º          ³ enchoice.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPC1 = Alias da tabela									  ³±±
±±³			 ³ EXPL1 = Se TRUE indica que os dados foram encontrados.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPA1 = Array contendo os dados da enchoice.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210FILENC(cAlias,lAchou)
Local aDados := {}                                                       

//Pesquisa os campos em uso para edicao
SX3->(dbSetOrder(1))
SX3->(MsSeek(cAlias))
While SX3->(!Eof()) .and. SX3->X3_ARQUIVO == cAlias
   	If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)    
		If lAchou                                      
	   		If SX3->X3_CONTEXT == "V"
		    	Aadd(aDados,CriaVar(AllTrim(SX3->X3_CAMPO)))
			Else                 
		    	Aadd(aDados,&(SX3->X3_CAMPO))                     
		    EndIf	
    	Else
	    	Aadd(aDados,CriaVar(AllTrim(SX3->X3_CAMPO)))
    	EndIf	                                       

    EndIf
	SX3->(dbSkip())
EndDo
Return(aDados)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210VALMATºAutor  ³Cleber Souza        º Data ³  01/18/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de validação dos dados digitados nas pastas de      º±±
±±º          ³ modelo curricular referente a disciplinas e atividades.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ EXPL1 = Retorno TRUE validação OK.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210VALMAT()                                  
Local lRet        :=.T.
Local nComp       := 0   
Local nPeri       := 0
Local nDisA       := 0
Local nY          := 0  
Local nX          := 0  
Local nDel        := 0             
Local nDelComp    := Len(oGetComp:aHeader)+1
Local nQtdDis     := 0

Local nPosDis   := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_CODDIS"})
Local nPosAti   := Ascan(aSavaHeader[ATIVIDADE],{|x| Upper(Alltrim(x[2])) == "JI2_CODGRP"})   
Local nPosDisA  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_CODDIS"})      
Local nPosTipo  := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_TIPO"})

Local nPosCHMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CARMAX"}) 
Local nPosCHMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CARMIN"}) 

Local nPosCRMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CREMAX"}) 
Local nPosCRMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CREMIN"}) 

Local nPosMax 	:= 0
Local nPosMin 	:= 0                            
Local nPosMod	:= 0                                
Local nCargPer	:= 0				//Carga total dos períodos letivos                           
Local aTotCarga := {}				//Carga das disciplinas
Local nCargCur	:= 0				//Carga total para o curso
Local cPerHab	:= ""				//Armazena o conteudo do periodo letivo mais habilitacao para a totalização correta dos periodos
Local nPosCarg  := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_CARGA"})                                 
Local cMensa	:= ""				//Mensagem de Alerta que será exibida ao operador
Local lDisOp    := GetNewPar("MV_ACDISOP",.F.) //Computa disciplinas optativas para validar a carga horária total do curso
Local lDisAti   := .F.
Local nPosComp	:= Ascan(aSavaHeader[COMPONENTE],{|x| Upper(Alltrim(x[2])) == "JHZ_COMP"}) //Componente
Local nPosCodMod:= Ascan(aSavaHeader[COMPONENTE],{|x| Upper(Alltrim(x[2])) == "JHZ_CODMOD"})
Local lPerAssoc := .T. // indica se o componente esta associado a algum periodo letivo
Local lSemAssoc	:= .F. // indica se existe componente com a opcao selecionada "sem associacao a periodo letivo"

//Percorre todos os componentes fazendo verificacoes 
for nComp:=1 to len(oGetComp:aCols)
	if !oGetComp:aCols[nComp,nDelComp] //Se nao estiver deletado
		
		//Verifica se foi informada a Disciplina para o componente
		If Empty(oGetComp:aCols[nComp,nPosDisA])
			MsgAlert(STR0108+oGetComp:aCols[oGetComp:nAT,nPosComp]+".") //"É obrigatório informar o campo Disciplina para o componente curricular "###"."
			Return .F.
		EndIf
		
		//Verifica se foi informado o Modelo Curricular para o componente
		if Empty(oGetComp:aCols[nComp,nPosCodMod])
			MsgAlert(STR0109+oGetComp:aCols[oGetComp:nAT,nPosComp]+".") //"É obrigatório informar o Modelo Curricular para o componente "###"."
			Return .F.
		endif
	
		//Verifica se existe componente associado a sem periodo letivo
		If aCurricular[nComp,_PER,1,_OK] == hOK
			lSemAssoc	:= .T.                             
		EndIf
	endif
next nComp

//Verifica se existem disciplinas para os componentes informados
For nComp:=1 To Len(aCurricular)
	
	if !lPerAssoc
		MsgAlert(STR0110+oGetComp:aCols[nComp,nPosComp]+".")//"Não existe período letivo associado para o componente "
		Return .F.
	endif
	
	aModelos := aClone(aCurricular[nComp,_MOD])
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Em alguma situação a aCurricular ficou inferior a aCols do objeto de componentes provocando array out of bounds³
	//³esta situação não deveria ocorrer mas não conseguimos ainda identificar	                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nComp <= Len(oGetComp:aCols) .And. !oGetComp:aCols[nComp,nDelComp]
		
		lPerAssoc := .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processa todos os períodos letivos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nPeri:=1 To Len(aCurricular[nComp,_PER])

			If aCurricular[nComp,_PER,nPeri,_OK] == hOK
				
				lPerAssoc := .T. //Para indicar que existe pelo menos um periodo letivo associado ao componente
				
   				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Somando carga horaria odos letivos mais habilitação o primeiro e desprezado pq e sem associação ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    			If nPeri<>1 .And. cPerHab <> aCurricular[nComp,_PER,nPeri,2]+aCurricular[nComp,_PER,nPeri,4] 
   					cPerHab 	:= aCurricular[nComp,_PER,nPeri,2]+aCurricular[nComp,_PER,nPeri,4]
					nCargPer 	:= aCurricular[nComp,_PER,nPeri,6]
				EndIf	
				
				lDisAti := .F.
				aTotCarga	:= {}
				Aadd (aTotCarga, {0,0})
				
				For nDisA:=1 to Len(aCurricular[nComp,_DIS,nPeri])
					
					nDel := len(aCurricular[nComp,_DIS,nPeri,nDisA,2,1])
					
					If aModelos[nDisA,2]=="1" //Disciplina

						//Soma a carga horaria total das disciplinas
						//nCargCur += Iif(lDisOp, aTotCarga[1,1]+aTotCarga[1,2], aTotCarga[1,1])
						For nY:=1 to Len(aCurricular[nComp,_DIS,nPeri,nDisA,2])
							If !aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nDel]
								If !Empty(aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosDis])
									lDisAti := .T.
									If aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosTipo] == "1" //1=Obrigatoria
										nCargCur    += aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosCarg]
									Else
										nCargCur    += iif(lDisOp,aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosCarg],0)
									EndIf	
								EndIf
							EndIF
						Next nY
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Somando carga horária das disciplinas exceto para o periodo sem associacao   ³
						//³Somatoria para TODOS os componentes contidos no mesmo Periodo Letivo		   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
						For nX:=1 to Len(aCurricular)
							if !oGetComp:aCols[nX,nDelComp] //Se nao estiver deletado
								For nY:=1 to Len(aCurricular[nX,_DIS,nPeri,nDisA,2])
									nDel := Len(aCurricular[nX,_DIS,nPeri,nDisA,2,nY])
									If !aCurricular[nX,_DIS,nPeri,nDisA,2,nY,nDel]
										If !Empty(aCurricular[nX,_DIS,nPeri,nDisA,2,nY,nPosDis])
											If nPeri<>1
						 						If aCurricular[nX,_DIS,nPeri,nDisA,2,nY,nPosTipo] == "1" //Obrigatoria no periodo letivo
													aTotCarga[1,1] += aCurricular[nX,_DIS,nPeri,nDisA,2,nY,nPosCarg]
												ElseIf lDisOp
													aTotCarga[1,2] += aCurricular[nX,_DIS,nPeri,nDisA,2,nY,nPosCarg]
												Endif					
											EndIf	
										EndIf
									EndIF
								Next nY
							endif
						Next nX
					
					ElseIf aModelos[nDisA,2]=="2" //Atividades

						//Verifica se existe alguma atividade informada para o componente
						For nY:=1 to Len(aCurricular[nComp,_DIS,nPeri,nDisA,2])
							If !aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nDel]
								If !Empty(aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti])
									lDisAti := .T.
								EndIf
							EndIF
						Next nY
						
					EndIf
				Next nDisA
				
				If !lDisAti
					MsgAlert(STR0111+oGetComp:aCols[nComp,nPosComp]+".")//"Não existem disciplinas ou atividades informadas para o componente "
					Return(.F.)
				EndIf	
				
				If nPeri <> 1
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Valida o cálculo de cargas horarias por período letivo x disciplinas³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                         
					If ( aTotCarga[1,1] + iif(lDisOp,aTotCarga[1,2],0) )  > nCargPer
						Aviso( STR0017, iif(lDisOp,STR0101,STR0099) + " "+aCurricular[nComp,_PER,nPeri,3], {"Ok"} )	//"Atenção!"###"A carga horária das Disciplinas Obrigatórias excedem a carga horária total do Período Letivo."				
						Return(.F.)
					ElseIf (aTotCarga[1,1] + iif(lDisOp,aTotCarga[1,2],0)) < nCargPer 
						// somente permite carga horaria menor qdo houver componente sem associacao a periodo letivo
						// e deve-se contar as optativas
						If ! (lSemAssoc .and. lDisOp)
							MsgAlert(STR0091 + " - " + aCurricular[nComp,_PER,nPeri,3] ) // "Carga horária total das disciplinas está diferente da carga horaria total do periodo letivo."
							Return(.F.)
						EndIf	
					EndIf
				EndIf	
			EndIf
		Next nPeri
		
	EndIf
Next nComp

if !lPerAssoc
	MsgAlert(STR0110+oGetComp:aCols[nComp-1,nPosComp]+".") //"Não existe período letivo associado para o componente "###"."
	Return .F.
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Critica cargas horarias para o curso                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ							
If nCargCur <> M->JAF_CARGA
	//"Atenção"  
	//"A carga horaria das disciplinas esta diferente da carga horaria total do curso, nao sera possivel associar cursos vigentes a este curso padrao." 
	//"Total de carga horaria do curso: "					
	//"Total de carga horaria das disciplinas: "
	//"Deseja continuar?"
	//"Sim" "Não"
   	If Aviso(STR0017,STR0095+Chr(10)+STR0097+" "+AllTrim(Str(M->JAF_CARGA))+"."+Chr(10)+STR0096+" "+AllTrim(Str(nCargCur))+".   "+STR0098,{STR0041,STR0042}) == 2
	  	lRet := .F.
	EndIf	

EndIf
                        
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210GRVALLºAutor  ³Cleber Souza        º Data ³  01/19/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de gravação dos dados referente a Matriz Curricular.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional.                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210GRVALL(lAtuGrade)  

Local nComp     := 0
Local nPeri     := 0
Local nDisA     := 0
Local nY        := 0  
Local nW        := 0
Local nPUsado   := 0
Local nDelCp    := Len(oGetComp:aHeader)+1 
Local nCount	:= 0 						// variavel para controle da gravação dos campos memo
Local nMem		:= 0

Local lSemVinc  := .F.
Local lAtualiz  := .F.
Local lItemdelet:= .F. //Quando for .T., indica que algum item de alguma Folder foi excluido

Local nPosComp  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_COMP" } )
Local nPosCDis  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_CODDIS" } ) 

Local nPosDis   := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_CODDIS"})
Local nPosAti   := Ascan(aSavaHeader[ATIVIDADE],{|x| Upper(Alltrim(x[2])) == "JI2_CODGRP"})   

Local nPosCHMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CARMAX"}) 
Local nPosCHMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CARMIN"}) 

Local nPosCRMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CREMAX"}) 
Local nPosCRMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CREMIN"}) 
               
Local cConteud	:= ""
Local nPos

Default lAtuGrade := .F.


//Exclui itens dos componentes que tiveram o modelo curricular alterado
if Len(aDelIteComp) > 0
	A210ExItens()
endif


For nComp:=1 to Len(oGetComp:aCols)
	lSemVinc  := .F.
	//Verifica se a linha esta deletada
	If !oGetComp:aCols[nComp,nDelCp]
		For nPeri:=1 to Len(aCurricular[nComp,_PER])
			
			lItemdelet := .F.
			lAtuGrade  := .F.
			
			//Verifica se a opção de disciplina sem vinculo por periodo letivo esta ativo.
			If nPeri==1 .and. aCurricular[nComp,_PER,nPeri,_OK] == hOK .AND. Empty(aCurricular[nComp,_PER,nPeri,_PERLET])
				lSemVinc  := .T.
			EndIF
			
			If aCurricular[nComp,_PER,nPeri,_OK] == hOK .OR. lSemVinc
			
				cPerLet  := IIF(lSemVinc .and. nPeri==1,Space( TamSX3("JHZ_PERLET")[1] ),aCurricular[nComp,_PER,nPeri,_PERLET])
				cHabili  := IIF(lSemVinc .and. nPeri==1,Space( TamSX3("JHZ_HABILI")[1] ),aCurricular[nComp,_PER,nPeri,_HABILI]) 
				
				If !lSemVinc .OR. (lSemVinc .AND. Empty(cPerlet))
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza a tabela JHZ 					     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					dbSelectArea("JHZ")
					dbSetOrder(1)
					If !dbSeek(xFilial("JHZ")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerlet+cHabili+;
						oGetComp:aCols[nComp,1])
						RecLock("JHZ",.T.)
						JHZ->JHZ_FILIAL   := xFilial("JHZ")
						JHZ->JHZ_CURSO    := JAF->JAF_COD
						JHZ->JHZ_VERSAO   := JAF->JAF_VERSAO
						JHZ->JHZ_PERLET   := cPerlet
						JHZ->JHZ_HABILI   := cHabili
						JHZ->JHZ_COMP     := oGetComp:aCols[nComp,nPosComp]

						lAtuGrade := .t.
						
					Else
						RecLock("JHZ",.F.)
					EndIf
   	
					For nW:=1 to Len(oGetComp:aHeader)
						If oGetComp:aHeader[nW,10]#"V"
							// verifica se linha foi modificada
							cConteud := &("JHZ->"+Alltrim(oGetComp:aHeader[nW,2]))
							If  cConteud <> oGetComp:aCols[nComp,nW]
								lAtuGrade := .t.
							EndIf	
						
							&("JHZ->"+Alltrim(oGetComp:aHeader[nW,2])) := oGetComp:aCols[nComp,nW]
						EndIF
					Next nW
					
					MsUnlock()
					
					If lAtuGrade
						// atualiza os cursos vigentes JI3
						AC210GrMC(JAF->JAF_COD,JAF->JAF_VERSAO,cPerlet,cHabili,	oGetComp:aCols[nComp,1],.T.,.f.,.f.,.f.)
					EndIf
				    
				    
					//Grava Pre-Requisitos
					For nY := 1 to Len(aReqItens)
				
						If aReqItens[nY][1] == JHZ->JHZ_CODDIS .and. aReqItens[nY,3] == 0
							
							JBZ->(dbSetOrder(1))
							If !JBZ->(dbSeek(xFilial("JBZ")+JAF->JAF_COD+JAF->JAF_VERSAO+Space(TamSX3("JAW_PERLET")[1])+Space(TamSX3("JAW_HABILI")[1])+JHZ->JHZ_CODDIS+aReqItens[nY][2]))
            				
								JBZ->(RecLock("JBZ",.T.))
								JBZ->JBZ_FILIAL := xFilial("JBZ")
								JBZ->JBZ_CURSO  := JHZ->JHZ_CURSO
								JBZ->JBZ_VERSAO := JHZ->JHZ_VERSAO
								JBZ->JBZ_PERLET := Space(TamSX3("JAW_PERLET")[1])
								JBZ->JBZ_HABILI := Space(TamSX3("JAW_HABILI")[1])
								JBZ->JBZ_CODDIS := JHZ->JHZ_CODDIS
								JBZ->JBZ_PREREQ := aReqItens[nY][2]
								JBZ->(MsUnLock())
				        	
				        	EndIF
						EndIf
				
					Next nY

				ElseIf lSemVinc .and. !Empty(cPerlet)
					AC210DELPER(nComp,nPeri,lSemVinc)	
				EndIf
				
				For nDisA:=1 to Len(aCurricular[nComp,_DIS,nPeri])
					
					nPUsado      := IIF(lSemVinc,1,nPeri)
					lAtualiz     := .F.
					
					aModelos := aClone(aCurricular[nComp,_MOD])
					
					//Se estiver preenchido a (Carga Min. ou Max) OU (Credito Min. ou Max.), grava os itens das Folders
					If !Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCHMin]) .or. !Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCHMax]) .or.;
						!Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCRMin]) .or. !Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCRMax])
						lAtualiz := .T. //Atualiza a tabela
					EndIf
					
					nDel := len(aCurricular[nComp,_DIS,nPUsado,nDisA,2,1])
					
					if aCurricular[nComp,_DIS,nPUsado,nDisA,2,1,nDel] //Se o item da Folder estiver deletado, atualiza a tabela
						lAtualiz := .T. //Atualiza a tabela
						//Indicar que existe item deletado em alguma das Folders, para que seja verificado se ficou registro "Orfao" na tabela JI1
						lItemdelet := .T.
					endif
					
					if aModelos[nDisA,2]=="1" //Disciplina
						nPos := nPosDis
					else
						nPos := nPosAti
					endif
					
					//Verifica se foi informada a disciplina ou atividade caso exista apenas uma linha na folder ou se nao controla credito/carga
					if len(aCurricular[nComp,_DIS,nPUsado,nDisA,2]) == 1 .or. aModelos[nDisA,4] == "1" //1=NAO CONTROLA
						if !Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,2,1,nPos]) //Se foi informada a Disciplina/Atividades
							lAtualiz := .T.
						endif
					endif
					
					If lAtualiz
						
						lAtuGrade := .F.
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Atualiza a tabela JI1 					     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea("JI1")
						dbSetOrder(1)
						If !DbSeek(xFilial("JI1")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+;
							cHabili+JHZ->JHZ_COMP+Substr(aModelos[nDisA,1],7,3))
							
							RecLock("JI1",.T.)
							JI1->JI1_FILIAL   := xFilial("JAY")
							JI1->JI1_CURSO    := JAF->JAF_COD
							JI1->JI1_VERSAO   := JAF->JAF_VERSAO
							JI1->JI1_PERLET   := cPerlet
							JI1->JI1_HABILI   := cHabili
							JI1->JI1_COMP     := oGetComp:aCols[nComp,nPosComp]
							JI1->JI1_ITEMOD   := Substr(aModelos[nDisA,1],7,3)
							
							lAtuGrade := .T.
						Else
							RecLock("JI1",.F.)
						EndIf
						                   
						// verifica se houve alteracao nas cargas
						If ( JI1->JI1_CARMIN + JI1->JI1_CARMAX <> aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCHMin] + aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCHMax] ) .or.;
						   ( JI1->JI1_CREMIN + JI1->JI1_CREMAX <> aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCRMin] + aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCRMax] )
						   
							lAtuGrade := .T.						
						EndIf						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Efetua a gravação das cargas horárias e créditos³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						JI1->JI1_CARMIN  := aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCHMin]
						JI1->JI1_CARMAX  := aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCHMax]
						JI1->JI1_CREMIN  := aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCRMin]
						JI1->JI1_CREMAX  := aCurricular[nComp,_DIS,nPUsado,nDisA,1,nPosCRMax]
						
						MsUnlock()
						
						If lAtuGrade
							// atualiza os cursos vigentes JI4
							AC210GrMC(JAF->JAF_COD,JAF->JAF_VERSAO,cPerlet,cHabili,	oGetComp:aCols[nComp,1],.F.,.T.,.F.,.F.,Substr(aModelos[nDisA,1],7,3))
						EndIf
						
						
						If aModelos[nDisA,2]=="1" //Disciplina
							
							
							For nY:=1 to Len(aCurricular[nComp,_DIS,nPUsado,nDisA,2])
							
								lAtuGrade := .F.
								
								If !aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nDel] 
									
									If !Empty(aCurricular[nComp,_PER,nPeri,_PERLET])
									
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Atualiza a tabela JAY 					     ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										DbSelectArea("JAY")
										JAY->( dbSetOrder(5) )
										If !DbSeek(xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+;
											cHabili+JHZ->JHZ_COMP+Substr(aModelos[nDisA,1],7,3)+;
											aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nPosDis])
										
											RecLock("JAY",.T.)
											JAY->JAY_FILIAL   := xFilial("JAY")
											JAY->JAY_CURSO    := JAF->JAF_COD
											JAY->JAY_VERSAO   := JAF->JAF_VERSAO
											JAY->JAY_PERLET   := cPerlet
											JAY->JAY_HABILI   := cHabili
											JAY->JAY_COMP     := oGetComp:aCols[nComp,nPosComp]
											JAY->JAY_ITEMOD   := Substr(aModelos[nDisA,1],7,3)
											JAY->JAY_CODDIS   := aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nPosDis]
										
											lAtuGrade := .T.
										Else
											RecLock("JAY",.F.)
										EndIF
										
										For nW:=1 to Len(aSavaHeader[DISCIPLINA])
											If aSavaHeader[DISCIPLINA][nW,10]#"V"
												// verifica se houve alteracao na linha
												cConteud := &("JAY->"+Alltrim(aSavaHeader[DISCIPLINA][nW,2]))
												If	cConteud <> aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nW]                                     
													lAtuGrade := .T.
												EndIf
												
												If Alltrim(aSavaHeader[DISCIPLINA][nW,2]) == "JAY_TIPO" .and. lSemVinc             
										        	//se disciplina nao possui associacao ao periodo letivo, gravar como optativa nos periodos
									        		&("JAY->"+Alltrim(aSavaHeader[DISCIPLINA][nW,2])) := "2" //optativa
                                                Else
													&("JAY->"+Alltrim(aSavaHeader[DISCIPLINA][nW,2])) := aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nW]
												EndIf
											EndIF
										Next nW     
										
										For nCount := 1 to Len(aMemos)
												// pequisa a posicao do campo memo no array para obter o conteudo
											nMem := aScan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == alltrim(aMemos[nCount,2] ) } )
												// armazena o conteudo
											cMemo := aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nMem]
												//Caso o campo do codigo do memo estiver em branco eh Inclusao											
											If !Empty( &("JAY->"+aMemos[nCount, 1]) )
												MSMM(,TamSx3(aMemos[nCount][2])[1],,cMemo,1,,,"JAY",aMemos[nCount][1])
											Else
												MSMM(&(aMemos[nCount,1]),TamSx3(aMemos[nCount][2])[1],,cMemo,1,,,"JAY",aMemos[nCount][1])
											EndIf
										Next nCount                                                                                              

										JAY->( MsUnlock() )

										If lAtuGrade
											// atualiza disciplinas dos cursos vigentes JAS
											AC210AltMC(JAF->JAF_COD,JAF->JAF_VERSAO,cPerLet,cHabili,oGetComp:aCols[nComp,nPosComp],Substr(aModelos[nDisA,1],7,3),aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nPosDis],.f. )
										EndIf

										
										// define a disciplina do componente como pai no cadastro de disciplinas
										AC210SetP( JAY->JAY_CODDIS, JAY->JAY_CURSO, JAY->JAY_VERSAO, JAY->JAY_PERLET, JAY->JAY_HABILI, JAY->JAY_COMP )
									EndIF
								Else
									
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Apaga registro da tabela JAY				     ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									DbSelectArea("JAY")
									dbSetOrder(5)
									If DbSeek(xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+;
										cHabili+oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3)+;
										If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosDis]))										
										
										RecLock("JAY",.F.)
										dbDelete()
										MsUnlock()
										
                                        lAtuGrade := .T.                    
                                         
										If lAtuGrade
											// exclui disciplinas dos cursos vigentes JAS
											AC210AltMC(JAF->JAF_COD,JAF->JAF_VERSAO,cPerLet,cHabili,oGetComp:aCols[nComp,nPosComp],Substr(aModelos[nDisA,1],7,3),If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosDis]),.T. )
							
										EndIf


									EndIf
								EndIF
								
							Next nY
						Else
							
							For nY:=1 to Len(aCurricular[nComp,_DIS,nPUsado,nDisA,2])
						
								lAtuGrade := .F.
									
								If !aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nDel]
									
									If !Empty(aCurricular[nComp,_PER,nPeri,_PERLET])
									
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Atualiza a tabela JI2					     ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										DbSelectArea("JI2")
										dbSetOrder(1)
										If !DbSeek(xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+;
											cHabili+oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3)+;
											If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti]))
											
											RecLock("JI2",.T.)
											JI2->JI2_FILIAL   := xFilial("JI2")
											JI2->JI2_CURSO    := JAF->JAF_COD
											JI2->JI2_VERSAO   := JAF->JAF_VERSAO
											JI2->JI2_PERLET   := cPerLet
											JI2->JI2_HABILI   := cHabili
											JI2->JI2_COMP     := oGetComp:aCols[nComp,nPosComp]
											JI2->JI2_ITEMOD   := Substr(aModelos[nDisA,1],7,3)
											
											lAtuGrade := .T.			
										Else
											RecLock("JI2",.F.)
										EndIF
									
										For nW:=1 to Len(aSavaHeader[ATIVIDADE])
											If aSavaHeader[ATIVIDADE][nW,10]#"V"
												//verifica se houve alteracao na linha
												cConteud := &("JI2->"+Alltrim(aSavaHeader[ATIVIDADE][nW,2]))
												If  cConteud <> aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nW]
													lAtuGrade := .T.
												EndIf
												
												&("JI2->"+Alltrim(aSavaHeader[ATIVIDADE][nW,2])) := aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nW]
											EndIF
										Next nW
										MsUnlock()
										
										If lAtuGrade
											// atualiza disciplinas dos cursos vigentes JI5
											AC210GrMC(JAF->JAF_COD,JAF->JAF_VERSAO,cPerlet,cHabili,	oGetComp:aCols[nComp,1],.F.,.F.,.T.,.F.,Substr(aModelos[nDisA,1],7,3),If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti]))
										EndIf
										
									
									Else
									
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³Apaga registro da tabela JI2				     ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										DbSelectArea("JI2")
										dbSetOrder(1)
										If DbSeek(xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+;
											cHabili+oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3)+;
											If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti]))
											
											RecLock("JI2",.F.)
											dbDelete()
											MsUnlock()
										
											lAtuGrade := .T.
											
											If lAtuGrade
												// exclui no curso vigente as atividades JI5
												AC210GrMC(JAF->JAF_COD,JAF->JAF_VERSAO,cPerlet,cHabili,	oGetComp:aCols[nComp,1],.F.,.F.,.T.,.T.,Substr(aModelos[nDisA,1],7,3),If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti]))
											EndIf
										EndIf
										                                
										
									EndIf	

								Else

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Apaga registro da tabela JI2				     ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									DbSelectArea("JI2")
									dbSetOrder(1)
									If DbSeek(xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+;
										cHabili+oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3)+;
										If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti]))
										
										RecLock("JI2",.F.)
										dbDelete()
										MsUnlock()
										
										lAtuGrade := .T.
										
										If lAtuGrade
											// exclui no curso vigente as atividades JI5
											AC210GrMC(JAF->JAF_COD,JAF->JAF_VERSAO,cPerlet,cHabili,	oGetComp:aCols[nComp,1],.F.,.F.,.T.,.T.,Substr(aModelos[nDisA,1],7,3),If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti]))
										EndIf

									EndIf
								
								EndIF
								
							Next nY
							
						EndIf
					EndIF
				Next nDisA
            Else
				AC210DELPER(nComp,nPeri,lSemVinc)
			EndIF
			
			//Se existir item deletado em alguma das Folders, verifica se ficou registro "Orfao" na tabela JI1 
			//Isso ocorre quando todos os itens da Folder estiverem deletados
			if lItemdelet
				AC210DELItMod(nComp,nPeri,lSemVinc)
			endif
			
		Next nPeri
	Else
		
		For nPeri:=1 to Len(aCurricular[nComp,_PER])
			//Verifica se a opção de disciplina sem vinculo por periodo letivo esta ativo.
			If nPeri==1 .and. aCurricular[nComp,_PER,nPeri,_OK] == hOK
				lSemVinc  := .T.
			EndIF

			If aCurricular[nComp,_PER,nPeri,_OK] == hOK .OR. lSemVinc
				AC210DELPER(nComp,nPeri,lSemVinc, .T.)
			EndIF
			
		Next nPeri
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Deleta Pre Requisitos					     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY := 1 to Len(aReqItens)
			If aReqItens[nY][1] == oGetComp:aCols[nComp,nPosCDis]
				JBZ->(dbSetOrder(1))
				If JBZ->(dbSeek(xFilial("JBZ")+JAF->JAF_COD+JAF->JAF_VERSAO+Space(TamSX3("JAW_PERLET")[1])+Space(TamSX3("JAW_HABILI")[1])+oGetComp:aCols[nComp,nPosCDis]+aReqItens[nY][2]))
					JBZ->(RecLock("JBZ",.F.))
					JBZ->(dbDelete())
					JBZ->(MsUnLock())
				EndIF
			EndIf
		Next nY
	
	EndIF
Next nComp

Return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210DELPER ºAutor  ³Cleber Souza        º Data ³  01/23/06 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de exclusão dos periodos letivos e diciplinas /     º±±
±±º          ³ atividades informadas por modelo curricular.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPN1 = Posicao do componente							  ³±±
±±³			 ³ EXPN2 = Posicao do periodo letivo						  ³±±
±±³			 ³ EXPL3 = Caso TRUE Sem Vinculo com pediodo letivo			  ³±±
±±³			 ³ EXPL4 = Caso TRUE exclusao de componente		 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210DELPER(nComp,nPeri,lSemVinc, lExclui) 

Local nDisA    := 0  
Local nY       := 0
Local cPerLet  := IIF(lSemVinc .and. nPeri==1,Space(TamSX3("JAY_PERLET")[1]),aCurricular[nComp,_PER,nPeri,_PERLET])
Local cHabili  := IIF(lSemVinc .and. nPeri==1,Space(TamSX3("JAY_HABILI")[1]),aCurricular[nComp,_PER,nPeri,_HABILI]) 
Local nPosComp := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_COMP" } ) 
Local nPosDis  := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_CODDIS"})
Local nPosAti  := Ascan(aSavaHeader[ATIVIDADE],{|x| Upper(Alltrim(x[2])) == "JI2_CODGRP"})
                                                            
Default lExclui := .f.
//localizar todos os cursos vigentes 

//excluir         
                
JAH->(DbSetOrder(4)) //JAH_FILIAL, JAH_CURSO, JAH_VERSAO, R_E_C_N_O_, D_E_L_E_T_
JAS->(DbSetOrder(6)) //JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_COMP+JAS_ITEMOD+JAS_CODDIS

aModelos := aClone(aCurricular[nComp,_MOD])

For nDisA:=1 to Len(aCurricular[nComp,_DIS,nPeri])
	
	If aModelos[nDisA,2]=="1" //Disciplina
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a tabela JAY 					     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("JAY")
		dbSetOrder(5)           
		If ( aCurricular[nComp,_PER,nPeri,_OK] <> hOK .and. aCurricular[nComp,_PER,1,_OK] <> hOK ) .or. lExclui 
			If DbSeek(xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+ cPerLet + ;
				cHabili + oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3))
				While JAY->(!EOF()) .AND. JAY->JAY_FILIAL+JAY->JAY_CURSO+JAY->JAY_VERSAO+JAY->JAY_PERLET+JAY->JAY_HABILI+JAY->JAY_COMP+JAY->JAY_ITEMOD == ;
					xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3)
				
					//exclui todas as disciplinas do curso vigente  (tabela JAS)				                        
					AC210AltMC( JAF->JAF_COD, JAF->JAF_VERSAO, cPerLet, cHabili, JAY->JAY_COMP,JAY->JAY_ITEMOD,JAY->JAY_CODDIS,.t. )

					RecLock("JAY",.F.)
					dbDelete()
					MsUnlock()
					JAY->(dbSkip())
				EndDo                
			EndIf
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a tabela JI2					     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        JI5->(DBSetOrder(1)) //JI5_FILIAL+JI5_CODCUR+JI5_PERLET+JI5_HABILI+JI5_COMP+JI5_ITEMOD+JI5_CODGRP
		DbSelectArea("JI2")
		dbSetOrder(1)
		If aCurricular[nComp,_PER,nPeri,_OK] <> hOK .and. aCurricular[nComp,_PER,1,_OK] <> hOK  
			If DbSeek(xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+;
					cHabili+oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3))
				While JI2->(!EOF()) .AND. JI2->JI2_FILIAL+JI2->JI2_CURSO+JI2->JI2_VERSAO+JI2->JI2_PERLET+JI2->JI2_HABILI+JI2->JI2_COMP+JI2->JI2_ITEMOD == ;
					xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3)
				
					//exclui Curso Vigente X Atividades  (tabela JI5)
					JAH->( DBSeek( xFilial("JAH")+JAF->JAF_COD+JAF->JAF_VERSAO ) )
					While JAH->( !Eof() ) .and. JAH->(JAH_FILIAL + JAH_CURSO + JAH_VERSAO) == xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO
						If JI5->(DbSeek( xFilial("JI5") + JAH->JAH_CODIGO + cPerLet + cHabili + JI2->JI2_COMP+JI2->JI2_ITEMOD ))

							RecLock("JI5",.F.)
							JI5->( dbDelete() )
							JI5->( MsUnlock() )
					
		    			EndIf
		    			JAH->( DBSkip() )
					EndDo
				
				
					RecLock("JI2",.F.)
					dbDelete()
					MsUnlock()
					JI2->(dbSkip())
				EndDo
			EndIF
		EndIf	
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza a tabela JI1 					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JI4->( DBSetOrder(1) ) //JI4_FILIAL+JI4_CODCUR+JI4_PERLET+JI4_HABILI+JI4_COMP+JI4_ITEMOD
	DbSelectArea("JI1")
	dbSetOrder(1) //JI1_FILIAL+JI1_CURSO+JI1_VERSAO+JI1_PERLET+JI1_HABILI+JI1_COMP+JI1_ITEMOD                                                                                       
	If DbSeek(xFilial("JI1")+JAF->JAF_COD+JAF->JAF_VERSAO+Iif(nPeri == 1,Space(TamSX3("JAY_PERLET")[1]),cPerLet)+;
		iif(nPeri==1,Space(TamSX3("JAY_HABILI")[1]),cHabili)+oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3))
		              
		//exclui Item Curso Vigente X Componentes  (tabela JI4)
		JAH->( DBSeek( xFilial("JAH")+JAF->JAF_COD+JAF->JAF_VERSAO ) )
		While JAH->( !Eof() ) .and. JAH->(JAH_FILIAL + JAH_CURSO + JAH_VERSAO) == xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO
			If JI4->(DbSeek( xFilial("JI4") + JAH->JAH_CODIGO + Iif(nPeri == 1,Space(TamSX3("JAY_PERLET")[1]),cPerLet) + iif(nPeri==1,Space(TamSX3("JAY_HABILI")[1]),cHabili) + JI1->JI1_COMP+JI1->JI1_ITEMOD ))

				RecLock("JI4",.F.)
				JI4->( dbDelete() )
				JI4->( MsUnlock() )
					
		    EndIf
		    JAH->( DBSkip() )
		EndDo
			
		RecLock("JI1",.F.)
		dbDelete()
		MsUnlock()
	EndIf
	
Next nDisA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a tabela JHZ 					     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JI3->(DBSetOrder(1)) //JI3_FILIAL+JI3_CODCUR+JI3_PERLET+JI3_HABILI+JI3_COMP
dbSelectArea("JHZ")
dbSetOrder(1)
If dbSeek(xFilial("JHZ")+JAF->JAF_COD+JAF->JAF_VERSAO+Iif(nPeri == 1,Space(TamSX3("JAY_PERLET")[1]),cPerLet)+iif(nPeri==1,Space(TamSX3("JAY_HABILI")[1]),cHabili)+oGetComp:aCols[nComp,1])

	//exclui Componentes do Curso Vigente  (tabela JI3)
	JAH->( DBSeek( xFilial("JAH")+JAF->JAF_COD+JAF->JAF_VERSAO ) )
	While JAH->( !Eof() ) .and. JAH->(JAH_FILIAL + JAH_CURSO + JAH_VERSAO) == xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO
		If JI3->(DbSeek( xFilial("JI3") + JAH->JAH_CODIGO + Iif(nPeri == 1,Space(TamSX3("JAY_PERLET")[1]),cPerLet) + iif(nPeri==1,Space(TamSX3("JAY_HABILI")[1]),cHabili) + JHZ->JHZ_COMP ))

			RecLock("JI3",.F.)
			JI3->( dbDelete() )
			JI3->( MsUnlock() )

			//Exclui os Componentes do aluno (Tabela JI6) Aluno X Componentes X Curso Vigente
			JI6->(DBSetOrder(2)) //JI6_FILIAL+JI6_CODCUR+JI6_COMP+JI6_NUMRA 
			JI6->( DbSeek( xFilial("JI6") + JAH->JAH_CODIGO + JHZ->JHZ_COMP ) )
			While JI6->( !Eof() ) .and. JI6->(JI6_FILIAL+JI6_CODCUR+JI6_COMP) == xFilial("JI6") + JAH->JAH_CODIGO + JHZ->JHZ_COMP
					RecLock("JI6",.F.)
					JI6->( dbDelete() )
					JI6->( msUnlock() )
					JI6->( dbSkip() )
		    EndDo

			
	    EndIf
	    JAH->( DBSkip() )
	EndDo

	RecLock("JHZ",.F.)
	dbDelete()
	MsUnlock()
EndIf   

Return()  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210PreRMºAutor  ³Cleber Souza        º Data ³  31/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Traz os pré-requisitos daquela ocorrência                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210PreRM()
Local nReq        := 1
Local nPosDis     := Ascan( oGetComp:aHeader, { | x | AllTrim(x[2]) == "JHZ_CODDIS" } )   // Posicao do campo Turma no aCols
Local aLocReq     := {} 
Local cDisciplina := Space(TamSX3("JBZ_PREREQ")[1])

If Empty(nPosDis) .or. Empty(oGetComp:aCols[oGetComp:nAT][nPosDis])
	Return NIL
EndIf

JBZ->(dbSetOrder(1))
JBZ->(dbSeek(xFilial("JBZ")+JAF->JAF_COD+JAF->JAF_VERSAO ))

If Empty(aReqItens)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pega os pre-requisitos de todas as disciplina constantes no periodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !JBZ->(Eof()) .and. JBZ->JBZ_FILIAL+JBZ->JBZ_CURSO+JBZ->JBZ_VERSAO == xFilial("JBZ")+JAF->JAF_COD+JAF->JAF_VERSAO
		Aadd(aReqItens,{JBZ->JBZ_CODDIS,JBZ->JBZ_PREREQ,1})
		JBZ->(DbSkip())
	EndDo
EndIF

aLocReq := {}
For nReq:=1 to Len(aReqItens)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera array a ser exibido na ListBox somente dos pre-requisitos relacionados ³
	//³a disciplina da posicao atual do aCols.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (aReqItens[nReq][1] == oGetComp:aCols[oGetComp:nAT][nPosDis])
		aadd(aLocReq,{aReqItens[nReq][2],Posicione("JAE",1,xFilial("JAE")+aReqItens[nReq][2],"JAE_DESC"),nReq})
	EndIf
Next nReq

If Empty(aLocReq)
	aLocReq := {{Space(TamSX3("JBZ_PREREQ")[1]),"",0}}
EndIf

DEFINE MSDIALOG oReqWindow TITLE STR0014+ " - " + oGetComp:aCols[oGetComp:nAT][nPosDis] FROM 10,15 TO 270,280 OF GetWndDefault() PIXEL

@ 2,2 LISTBOX oReq FIELDS HEADER STR0015 FIELDSIZES 256 SIZE 130,105  PIXEL OF oReqWindow

oReq:SetArray(aLocReq)
oReq:bChange := {||oReq:Refresh()}
oReq:bLine := { || {aLocReq[oReq:nAt][2]}}

@ 115,3 MSGET cDisciplina SIZE 40,10 F3 "JAE" PIXEL OF oReqWindow

DEFINE SBUTTON FROM 115,045 TYPE 4 ACTION { || a210AddReq(@aLocReq,@cDisciplina,@oReq,@nPosDis,oGetComp:aCols,oGetComp:nAT,JAF->JAF_COD,JAF->JAF_VERSAO) } ENABLE PIXEL OF oReqWindow

DEFINE SBUTTON FROM 115,075 TYPE 3 ACTION { || a210DelReq(@aLocReq,@cDisciplina,@oReq,@nPosDis,oGetComp:aCols,oGetComp:nAT) } ENABLE PIXEL OF oReqWindow

DEFINE SBUTTON FROM 115,105 TYPE 1 ACTION oReqWindow:End()ENABLE PIXEL OF oReqWindow

ACTIVATE MSDIALOG oReqWindow CENTERED

For nReq := 1 to Len(aLocReq)
	
	If !Empty(aLocReq[nReq][1]) .and. aScan( aReqItens, {|x| x[1]+x[2] == oGetComp:aCols[oGetComp:nAT,nPosDis]+aLocReq[nReq,1]} ) == 0
		Aadd(aReqItens,{oGetComp:aCols[oGetComp:nAT,nPosDis],aLocReq[nReq][1],0})
	EndIf
	
Next nReq

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210SetP ºAutor  ³Rafael / Solange    º Data ³ 31/Jan/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza a disciplina pai no cadastro das disciplinas       º±±
±±º          ³filhas                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210SetP( cCodDis, cCurso, cVersao, cPerLet, cHabili, cComp )
Local aAreaJHZ

dbSelectArea("JHZ")
aAreaJHZ := GetArea()

JHZ->( dbSetOrder(1) )
if JHZ->( dbSeek( xFilial("JHZ")+cCurso+cVersao+cPerLet+cHabili+cComp ) .and. !Empty(JHZ_CODDIS) )
	JAE->( dbSetOrder(1) )
	if cCodDis <> JHZ->JHZ_CODDIS
		if JAE->( dbSeek( xFilial("JAE")+cCodDis ) .and. JAE_DISPAI <> JHZ->JHZ_CODDIS )
			RecLock("JAE",.F.)
			JAE->JAE_DISPAI	:= JHZ->JHZ_CODDIS
			JAE->( msUnlock() )
		endif
	endif
endif

RestArea( aAreaJHZ )

Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A210ExiMaCv |Autora ³Solange Zanardi Camilo ³ Data ³ 13/03/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existem matrizes ja criadas para cursos vigentes   ³±±
±±³          ³ neste caso não permitirá manutenções                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210ExiMaCv()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGE 	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210ExiMaCv(cCurso,cVersao)
Local lRet   	:= .F.
Local aArea  	:= GetArea()
Local cQuery 	:= ""
Local aCurVig	:= {}
Local cCurVig	:= ""

Default cCurso 	:= JAF->JAF_COD
Default cVersao := JAF->JAF_VERSAO

JAH->( DbSetOrder( 4 ) ) // Ordem: Curso Padrao + Versao
JAH->( DbSeek( xFilial("JAH") + cCurso + cVersao ) )
While JAH->( !Eof() .And. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+cCurso+cVersao )
	AAdd( aCurVig , JAH->JAH_CODIGO )
	JAH->( DbSkip() )	
End

aEval( aCurVig, {|x| cCurVig+= "'"+x+"'," } )
cCurVig := AllTrim(Left( cCurVig, Len(cCurVig) -1 ))

If !Empty(cCurVig)
	
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JI3") + " JI3 "
	cQuery += " Where JI3_FILIAL = '" + xFilial("JI3")  + "' "
	cQuery += "   And JI3_CODCUR IN (" + cCurVig + ") "
	cQuery += "   And D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )
		
	DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRBCOMP", .F., .F. )
	
	If !TRBCOMP->( Eof() )
		lRet := .T.
	EndIf
	
	TRBCOMP->( DbCloseArea() )
		
EndIf

RestArea( aArea )

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC210DupMC ³Autora ³ Aline Correa do Vale ³ Data ³ 21/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua a copia da matriz curricular para o curso padrao     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Solange   ³        ³      ³Ao replicar gerava erro de chave primária   ³±±
±±³          ³        ³      ³e nao obedecias as inf. alteradas na tela   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AC210DupMC(cCurOri,cVerOri,aHeadJAW,aColsJAW,cCurNew,cVerNew)
Local aArea			:= GetArea()
Local aHeadJHZ		:= {}
Local aHeadJI1		:= {}
Local aHeadJI2		:= {}
Local aHeadJAY		:= {}
Local aColsJHZ		:= {}
Local aColsJI1		:= {}
Local aColsJI2		:= {}
Local aColsJAY		:= {}

Local nUsado		:= 0
Local nX			:= 0
Local nY			:= 0
Local nPosPerLet 	:= 0 
Local nPosHabili 	:= 0 
Local nPeriodo		:= 0
Local nDelete		:= 0

Default cCurOri		:= JAF->JAF_COD
Default cVerOri		:= JAF->JAF_VERSAO
Default aHeadJAW	:= aClone(aHeader)
Default aColsJAW    := aClone(aCols)
Default cCurNew		:= M->JAF_COD
Default cVerNew		:= M->JAF_VERSAO

nPosPerLet 	:= Ascan( aHeadJAW, { |x| Alltrim(x[2])=="JAW_PERLET" } )
nPosHabili 	:= Ascan( aHeadJAW, { |x| Alltrim(x[2])=="JAW_HABILI" } )
nDelete		:= Len(aHeadJAW)+1

CursorWait()

aHeadJHZ 	:= aClone(MontaHeader("JHZ"))
aHeadJI1 	:= aClone(MontaHeader("JI1"))
aHeadJI2 	:= aClone(MontaHeader("JI2"))
aHeadJAY 	:= aClone(MontaHeader("JAY"))
nUsado 		:= Len( aHeadJHZ )

//Esta rotina já está sendo chamada de uma transação por isso nao inserimos o begin e end transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader e aCols para o processo de gravacao dos componentes do CV   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Len(aHeadJHZ) > 0

	DbSelectArea( "JHZ" )
	JHZ->(DbSetOrder( 1 ))
	If JHZ->(DbSeek( xFilial( "JHZ" ) + cCurOri + cVerOri )) //JHZ_FILIAL+JHZ_CURSO+JHZ_VERSAO+JHZ_PERLET+JHZ_HABILI+JHZ_COMP)
		While JHZ->( !Eof()) .and. JHZ->JHZ_FILIAL == xFilial( "JHZ" ) .And. JHZ->JHZ_CURSO == cCurOri .And. JHZ->JHZ_VERSAO == cVerOri
			//So replicar para a JAY os dados que ficaram na array de periodos letivos pois o usuario poderá deletar informações
			nPeriodo := Ascan( aColsJAW, { |x| x[nPosPerLet]+x[nPosHabili] == JHZ->JHZ_PERLET+JHZ->JHZ_HABILI })
			If (nPeriodo > 0 .And. !aColsJAW[nPeriodo][nDelete]) .Or. nPeriodo == 0
				Aadd(aColsJHZ,Array(nUsado+1))
				For nX := 1 To nUsado
					If (aHeadJHZ[nX,10]<>"V")
						If AllTrim(aHeadJHZ[nX,2]) == "JHZ_CURSO"
							aColsJHZ[Len(aColsJHZ)][nX] := cCurNew
						ElseIf AllTrim(aHeadJHZ[nX,2]) == "JHZ_VERSAO"
							aColsJHZ[Len(aColsJHZ)][nX] := cVerNew
						ElseIf AllTrim(aHeadJHZ[nX,2]) == "JHZ_PERLET" .And. nPeriodo == 0
							aColsJHZ[Len(aColsJHZ)][nX] := "  "							
						Else
							aColsJHZ[Len(aColsJHZ)][nX] := JHZ->(FieldGet(FieldPos(aHeadJHZ[nX,2])))
						EndIf
					Else              
						aColsJHZ[Len(aColsJHZ)][nX] := CriaVar(aHeadJHZ[nX,2],.T.)
					EndIf
				Next nX	
			EndIf
			aColsJHZ[Len(aColsJHZ)][nUsado+1] 	:= .F.
			DbSelectArea( "JHZ" )
			JHZ->(DbSkip())
		End
	Endif
	
	For nX := 1 To Len(aColsJHZ) 
		//CHAVE UNICA: JHZ_FILIAL+JHZ_CURSO+JHZ_VERSAO+JHZ_PERLET+JHZ_HABILI+JHZ_COMP
		If !DbSeek( xFilial( "JHZ" ) + GDFieldGet("JHZ_CURSO" ,nX,aHeadJHZ,aColsJHZ) + GDFieldGet("JHZ_VERSAO",nX,aHeadJHZ,aColsJHZ) + GDFieldGet("JHZ_PERLET",nX,aHeadJHZ,aColsJHZ) + GDFieldGet("JHZ_HABILI",nX,aHeadJHZ,aColsJHZ) + GDFieldGet("JHZ_COMP"  ,nX,aHeadJHZ,aColsJHZ))
			RecLock("JHZ",.T.)
			For nY := 1 To Len(aHeadJHZ)
				If aHeadJHZ[nY][10] <> "V"
					JHZ->(FieldPut(FieldPos(aHeadJHZ[nY][2]),aColsJHZ[nX][nY]))
				EndIf
			Next nY
			JHZ->(MsUnLock())
		EndIf	
	Next nX
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader e aCols para o processo de gravacao dos componentes do CV   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aHeadJI1) > 0

	DbSelectArea( "JI1" )
	DbSetOrder( 1 )
	nUsado := Len( aHeadJI1 )
	If DbSeek( xFilial( "JI1" ) + cCurOri + cVerOri ) //JI1_FILIAL+JI1_CURSO+JI1_VERSAO+JI1_PERLET+JI1_HABILI+JI1_COMP+JI1_ITEMOD
		While JI1->( !Eof()) .and. JI1->JI1_FILIAL == xFilial( "JI1" ) .And.	JI1->JI1_CURSO == cCurOri .And. JI1->JI1_VERSAO == cVerOri
			//So replicar para a JAY os dados que ficaram na array de periodos letivos pois o usuario poderá deletar informações
			nPeriodo := Ascan( aColsJAW, { |x| x[nPosPerLet]+x[nPosHabili] == JI1->JI1_PERLET+JI1->JI1_HABILI })
			If nPeriodo > 0 .And. !aColsJAW[nPeriodo][nDelete]
				Aadd(aColsJI1,Array(nUsado+1))
				For nX := 1 To nUsado
					If (aHeadJI1[nX,10]<>"V")
						If AllTrim(aHeadJI1[nX,2]) == "JI1_CURSO"
							aColsJI1[Len(aColsJI1)][nX] := cCurNew
						ElseIf AllTrim(aHeadJI1[nX,2]) == "JI1_VERSAO"
							aColsJI1[Len(aColsJI1)][nX] := cVerNew
						Else
							aColsJI1[Len(aColsJI1)][nX] := JI1->(FieldGet(FieldPos(aHeadJI1[nX,2])))
						EndIf	
					Else
						aColsJI1[Len(aColsJI1)][nX] := CriaVar(aHeadJI1[nX,2],.T.)
					EndIf
				Next nX
				aColsJI1[Len(aColsJI1)][nUsado+1] 	:= .F.
			EndIf
			DbSelectArea( "JI1" )
			DbSkip()
		End
	Endif
	
	For nX := 1 To Len(aColsJI1)
		//CHAVE UNICA: JI1_FILIAL+JI1_CURSO+JI1_VERSAO+JI1_PERLET+JI1_HABILI+JI1_COMP+JI1_ITEMOD
		If !DbSeek( xFilial( "JI1" ) + GDFieldGet("JI1_CURSO" ,nX,aHeadJI1,aColsJI1) + GDFieldGet("JI1_VERSAO",nX,aHeadJI1,aColsJI1) + GDFieldGet("JI1_PERLET",nX,aHeadJI1,aColsJI1) + GDFieldGet("JI1_HABILI",nX,aHeadJI1,aColsJI1) + GDFieldGet("JI1_COMP"  ,nX,aHeadJI1,aColsJI1) + GDFieldGet("JI1_ITEMOD",nX,aHeadJI1,aColsJI1))
			RecLock("JI1",.T.)
			For nY := 1 To Len(aHeadJI1)
				If aHeadJI1[nY][10] <> "V"
					JI1->(FieldPut(FieldPos(aHeadJI1[nY][2]),aColsJI1[nX][nY]))
				EndIf
			Next nY
			JI1->(MsUnLock())
		EndIf	
	Next nX
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader e aCols para o processo de gravacao das disciplinas do CV   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aHeadJAY) > 0

	DbSelectArea( "JAY" )
	DbSetOrder( 5 ) //JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI+JAY_COMP+JAY_ITEMOD+JAY_CODDIS
	nUsado := Len( aHeadJAY )
	If DbSeek( xFilial( "JAY" ) + cCurOri + cVerOri )
		While JAY->( !Eof()) .and. JAY->JAY_FILIAL == xFilial( "JAY" ) .And.	JAY->JAY_CURSO == cCurOri .And. JAY->JAY_VERSAO == cVerOri
			nPeriodo := Ascan( aColsJAW, { |x| x[nPosPerLet]+x[nPosHabili] == JAY->JAY_PERLET+JAY->JAY_HABILI })
			If nPeriodo > 0 .And. !aColsJAW[nPeriodo][nDelete]
				Aadd(aColsJAY,Array(nUsado+1))	
				For nX := 1 To nUsado
					If (aHeadJAY[nX,10]<>"V")
						If AllTrim(aHeadJAY[nX,2]) == "JAY_CODCUR"
							aColsJAY[Len(aColsJAY)][nX] := cCurNew						
						ElseIf AllTrim(aHeadJAY[nX,2]) == "JAY_VERSAO"
							aColsJAY[Len(aColsJAY)][nX] := cVerNew
						Else
							aColsJAY[Len(aColsJAY)][nX] := JAY->(FieldGet(FieldPos(aHeadJAY[nX,2])))
						EndIf	
					Else
						aColsJAY[Len(aColsJAY)][nX] := CriaVar(aHeadJAY[nX,2],.T.)
					EndIf
				Next nX
				aColsJAY[Len(aColsJAY)][nUsado+1] 	:= .F.
			EndIf	
			DbSelectArea( "JAY" )
			DbSkip()
		End
	Endif

	For nX := 1 To Len(aColsJAY)
		//CHAVE UNICA: JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI+JAY_COMP+JAY_ITEMOD+JAY_CODDIS
		If !DbSeek( xFilial( "JAY" ) + GDFieldGet("JAY_CURSO" ,nX,aHeadJAY,aColsJAY) + GDFieldGet("JAY_VERSAO",nX,aHeadJAY,aColsJAY) + GDFieldGet("JAY_PERLET",nX,aHeadJAY,aColsJAY) + GDFieldGet("JAY_HABILI",nX,aHeadJAY,aColsJAY) + GDFieldGet("JAY_COMP",nX,aHeadJAY,aColsJAY) + GDFieldGet("JAY_ITEMOD",nX,aHeadJAY,aColsJAY) + GDFieldGet("JAY_CODDIS",nX,aHeadJAY,aColsJAY) )
			RecLock("JAY",.T.)			
			For nY := 1 To Len(aHeadJAY)
				If aHeadJAY[nY][10] <> "V"
					JAY->(FieldPut(FieldPos(aHeadJAY[nY][2]),aColsJAY[nX][nY]))
				EndIf
			Next nY
			JAY->(MsUnLock())
		EndIf	
	Next nX
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aHeader e aCols para o processo de gravacao das disciplinas do CV   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aHeadJI2) > 0

	DbSelectArea( "JI2" )
	DbSetOrder( 1 )
	nUsado := Len( aHeadJI2 )
	If DbSeek( xFilial( "JI2" ) + cCurOri + cVerOri ) //JI2_FILIAL+JI2_CURSO+JI2_VERSAO+JI2_PERLET+JI2_HABILI+JI2_COMP+JI2_ITEMOD+JI2_CODGRP
		While JI2->( !Eof()) .and. JI2->JI2_FILIAL == xFilial( "JI2" ) .And.	JI2->JI2_CURSO == cCurOri .And. JI2->JI2_VERSAO == cVerOri
			nPeriodo := Ascan( aColsJAW, { |x| x[nPosPerLet]+x[nPosHabili] == JI2->JI2_PERLET+JI2->JI2_HABILI })
			If nPeriodo > 0 .And. !aColsJAW[nPeriodo][nDelete]
				Aadd(aColsJI2,Array(nUsado+1))	
				For nX := 1 To nUsado
					If (aHeadJI2[nX,10]<>"V")
						If AllTrim(aHeadJI2[nX,2]) == "JI2_CURSO"
							aColsJI2[Len(aColsJI2)][nX] := cCurNew					
						ElseIf AllTrim(aHeadJI2[nX,2]) == "JI2_VERSAO"
							aColsJI2[Len(aColsJI2)][nX] := cVerNew					
						Else	
							aColsJI2[Len(aColsJI2)][nX] := JI2->(FieldGet(FieldPos(aHeadJI2[nX,2])))
						EndIf						
					Else              
						aColsJI2[Len(aColsJI2)][nX] := CriaVar(aHeadJI2[nX,2],.T.)
					EndIf
				Next nX
				aColsJI2[Len(aColsJI2)][nUsado+1] 	:= .F.
			EndIf
			DbSelectArea( "JI2" )
			DbSkip()
		End
	Endif
	
	For nX := 1 To Len(aColsJI2)
		//CHAVE UNICA: JI2_FILIAL+JI2_CURSO+JI2_VERSAO+JI2_PERLET+JI2_HABILI+JI2_COMP+JI2_ITEMOD+JI2_CODGRP
		If !DbSeek( xFilial( "JI2" ) + GDFieldGet("JI2_CURSO",nX,aHeadJI2,aColsJI2) + GDFieldGet("JI2_VERSAO",nX,aHeadJI2,aColsJI2) + GDFieldGet("JI2_PERLET",nX,aHeadJI2,aColsJI2) + GDFieldGet("JI2_HABILI",nX,aHeadJI2,aColsJI2) + GDFieldGet("JI2_COMP",nX,aHeadJI2,aColsJI2) + GDFieldGet("JI2_ITEMOD",nX,aHeadJI2,aColsJI2) + GDFieldGet("JI2_CODGRP",nX,aHeadJI2,aColsJI2))
			RecLock("JI2",.T.)
			For nY := 1 To Len(aHeadJI2)
				If aHeadJI2[nY][10] <> "V"
					JI2->(FieldPut(FieldPos(aHeadJI2[nY][2]),aColsJI2[nX][nY]))
				EndIf
			Next nY
			JI2->(MsUnLock())
		EndIf	
	Next nX
	
EndIf

CursorArrow()
	
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MontaHeader³Autora ³ Aline Correa         ³ Data ³ 06/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao do aHeader para utilização na GetDados             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaHeader(Expc1)			                              ³±±
±±³          | Expc1 - Alias para criacao                                 |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestão Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaHeader(cAlias)
Local aCabecalho := {}	//Conteúdo do aHeader

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek(cAlias)

While !Eof() .And. (X3_ARQUIVO == cAlias)
	
	Aadd(aCabecalho,{Trim(X3_TITULO)	,;
		              AllTrim(X3_CAMPO)	,;
					  X3_PICTURE		,;
					  X3_TAMANHO		,;
					  X3_DECIMAL		,;
					  X3_VALID			,;
					  X3_USADO			,;
					  X3_TIPO			,;
					  X3_ARQUIVO		,;
					  X3_CONTEXT} )
	
	DbSkip()
	
Enddo

Return(aCabecalho)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A210ValDis  º Autor ³ WILKER VALLADARES  º Data ³  08/02/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se pode ser alterado o campo a partir da grade da º±±
±±º          ³ JAY                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA210                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210ValDis()
Local lRet     := .F.
Local cQuery   := ""                      
Local cAlias   := Alias()                             
Local cCurso   := Space(TamSX3("JAW_CURSO")[1])
Local cVersao  := Space(TamSX3("JAW_VERSAO")[1])
Local cPerlet  := Space(TamSX3("JAW_PERLET")[1])
Local cHabili  := Space(TamSX3("JAW_HABILI")[1])
Local cDiscip  := GDFieldGet("JAY_CODDIS")
Local lExistJI1	:= TCCanOpen(RetSqlName("JI1"))
Local cAlunos  := ""
Local nCont	   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca e posiciona no periodo letivo da disciplina ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAW->( dbSetOrder(1) )   		// Ordem: Codigo do Curso + Versao + Periodo Letivo
if lExistJI1 //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
	JAW->(dbSeek( xFilial("JAW")+JAF->JAF_COD+JAF->JAF_VERSAO+aPeriodos[oPerLet:nAt,2]+aPeriodos[oPerLet:nAt,3]))
else
	JAW->(dbSeek( xFilial("JAW")+JAF->JAF_COD+JAF->JAF_VERSAO+GDFieldGet("JAY_PERLET", N)+GDFieldGet("JAY_HABILI", N)))
endif

// Obtem as variaveis de memoria
RegToMemory("JAW",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Essse campos podem estar como não usados na Enchoice pois a JAW eh item da tabela JAF ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
M->JAW_CURSO  := JAW->JAW_CURSO
M->JAW_VERSAO := JAW->JAW_VERSAO
If !Empty(JAW->( FieldPos("JAW_EMISDC") ))
	M->JAW_EMISDC:=JAW->JAW_EMISDC
Endif

If Type("M->JAW_CURSO") == "C"
	cCurso   := M->JAW_CURSO
	cVersao  := M->JAW_VERSAO
	cPerlet  := M->JAW_PERLET
	cHabili  := M->JAW_HABILI
EndIf

If !Empty(cCurso)    
    
	cQuery := " SELECT COUNT(JC7.JC7_NUMRA) CONTA FROM " 
	cQuery += RetSQLName("JAH")+ " JAH, " + RetSQLName("JAF") + " JAF, " + RetSQLName("JC7") + " JC7 "
	cQuery += " WHERE JAF.JAF_FILIAL = '" + xFilial("JAF") + "' "
	cQuery += " AND JAH.JAH_FILIAL   = '" + xFilial("JAH") + "' "
	cQuery += " AND JC7.JC7_FILIAL   = '" + xFilial("JC7") + "' "
	cQuery += " AND JAF.JAF_COD      = '" + cCurso + "' "
	cQuery += " AND JAF.JAF_VERSAO   = '" + cVersao + "' "
	cQuery += " AND JC7.JC7_DISCIP   = '" + cDiscip + "' "
	cQuery += " AND JAH.JAH_CURSO    = JAF.JAF_COD "
	cQuery += " AND JAH.JAH_VERSAO   = JAF.JAF_VERSAO "
	cQuery += " AND ( JAH.JAH_CODIGO   = JC7.JC7_CODCUR OR JAH.JAH_CODIGO = JC7.JC7_OUTCUR )  "
	cQuery += " AND  JC7.JC7_OUTCUR  = ' ' "
	cQuery += " AND JAH.D_E_L_E_T_   = ' ' "
	cQuery += " AND JAF.D_E_L_E_T_   = ' ' "
	cQuery += " AND JC7.D_E_L_E_T_   = ' ' "
    
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYVAL", .F., .F. )
	TCSetField( "QRYVAL", "CONTA", "N", 10, 0 )
         
	lRet := ! ( QRYVAL->CONTA > 0 )

	QRYVAL->( dbclosearea() )
Else
	lRet := .T.
EndIf	

If lRet .AND. !Empty(cCurso) .And. !GDDeleted(n)

	cQuery := " Select distinct JC7.JC7_NUMRA NUMRA FROM " 
	cQuery += RetSQLName("JAH")+ " JAH, " + RetSQLName("JAF") + " JAF, " + RetSQLName("JC7") + " JC7 "
	cQuery += " WHERE JAF.JAF_FILIAL = '" + xFilial("JAF") + "' "
	cQuery += " AND JAH.JAH_FILIAL   = '" + xFilial("JAH") + "' "
	cQuery += " AND JC7.JC7_FILIAL   = '" + xFilial("JC7") + "' "
	cQuery += " AND JAF.JAF_COD      = '" + cCurso + "' "
	cQuery += " AND JAF.JAF_VERSAO   = '" + cVersao + "' "
	cQuery += " AND JC7.JC7_DISCIP   = '" + cDiscip + "' "
	cQuery += " AND JAH.JAH_CURSO    = JAF.JAF_COD "
	cQuery += " AND JAH.JAH_VERSAO   = JAF.JAF_VERSAO "
	cQuery += " AND ( JAH.JAH_CODIGO   = JC7.JC7_CODCUR OR JAH.JAH_CODIGO = JC7.JC7_OUTCUR )  "
	cQuery += " AND JAH.D_E_L_E_T_   = ' ' "
	cQuery += " AND JAF.D_E_L_E_T_   = ' ' "
	cQuery += " AND JC7.D_E_L_E_T_   = ' ' "
    
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYOUT", .F., .F. )


	While QRYOUT->( !eof() )
	    nCont++
	    
		If nCont == 1
	   		cAlunos += QRYOUT->NUMRA  
	 	Else
	 		cAlunos += "," + QRYOUT->NUMRA	
	 	Endif
	  
		QRYOUT->(DbSkip())	
	End
	
	QRYOUT->( dbclosearea() )
	
	If !Empty(cAlunos) .AND. lMsg  
	    lMsg := .F.
		lRet := MSGYesNo ("Existe(m) aluno(s) matriculado(s) nesta disciplina em outro curso, deseja excluir a disciplina?") 
	Else
		lMsg := .T.
	Endif

Endif
dbselectarea(cAlias)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A210InfObr  ºAutora ³Solange Zanardi     º Data ³  08/02/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Regrava o campo de obrigatoriedade do aInfo pois a Lib tem  º±±
±±º          ³problemas para esta verificação                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA210                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A210InfObr(oGet)
Local nFor	:= 0

For nFor := 1 To Len(oGet:aHeader)
	oGet:aInfo[nFor,8] := x3Obrigat(oGet:aHeader[nFor,2])
Next nFor

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GDFieldGet³ Autor ³ Sergio Silveira       ³ Data ³ 05/03/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Devolve o conteudo de um campo na GetDados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpX1 := GDFieldGet( ExpC1, [ ExpL1 ] )                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Campo / ExpL1 -> Linha do aCols                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpX1 -> Conteudo                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GDFieldGet( cCampo, nLine , aTmpHeader, aTmpCols)

LOCAL nPos		:= 0
LOCAL xConteudo	:= Nil

Default aTmpHeader := aHeader
Default aTmpCols := aCols
Default nLine := n

nPos	:= AScan( aTmpHeader, { |x| AllTrim( x[2] ) == AllTrim(cCampo) } )

If !Empty( nPos )
	xConteudo := aTmpCols[ nLine, nPos ]
EndIf

Return( xConteudo )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AcVldObrig³Autora ³ Solange Zanardi       ³ Data ³ 26/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se os campos obrigatorios estao preenchidos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AcVldObrig(aHeader,aCols,nPos,nComp)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcVldObrig(aHeader,aCols,nPos,nComp)
Local nX   	:= 0
Local lRet 	:= .T.
             
For nX := 1 To Len( aHeader )
	If X3Obrigat( Alltrim(aHeader[nX][2]) ) .And. Empty( aCols[nPos][nX] )
		Help("",1,"OBRIGAT",,STR0094+StrTran(Str(nComp,3)," ","0"),4,0) //"(as) relacionada(as) ao componente "
		lRet := .F.
		Exit
	EndIf          
Next nX

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210ApVerºAutor  ³Rafael Rodrigues    º Data ³ 13/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Assistente de aplicacao de versao curricular                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210ApVer()
Local aGrupos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "FC"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_GRUPO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aCursos		:= {}
Local aVersoes		:= {}
Local aAnos			:= {}
Local aTurnos		:= {}
Local aUnidades		:= {}
Local aPerLets		:= {}
Local aHabilis		:= {}
Local i, nCol
Local cArqTRB       := ""
Local cInd1TRB      := ""
Local aCpos         := {}
Local nInd          := 0  
Local cCursoVig     := ""
// Cria arquivo de Trabalho para a tabela JBY
Local aCampoTRB :=	{ { "TRB_OK"  , "C", 2, 0 },;
{ "TRB_CODCUR", "C", Tamsx3("JBE_CODCUR")[1], 0 },;
{ "TRB_DESCRI", "C", Tamsx3("JAH_DESC")[1], 0 },;
{ "TRB_UNIDAD", "C", Tamsx3("JA3_DESLOC")[1], 0 },;
{ "TRB_TURNO", "C", 20, 0 },; 
{ "TRB_PERLET", "C", Tamsx3("JBE_PERLET")[1], 0 } }
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o Arquivo de Trabalho que tera as datas de realizacao de prova.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
if Select("TRB") > 0
	TRB->( dbCloseArea() )
endif
cArqTRB := CriaTrab(aCampoTRB, .T.)
dbUseArea(.T.,,cArqTRB,"TRB",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice 1 do Arquivo de Trabalho com as datas de prova para o candidato ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cInd1TRB := CriaTrab(Nil, .F.)
IndRegua("TRB",cInd1TRB,"TRB_CODCUR+TRB_PERLET",,,"Gerando arquivo de trabalho...")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre os indices do Arquivo de Trabalho.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbSetIndex(cInd1TRB + OrdBagExt())

Private oWizard, oGrp1, oGrp2, oGrp3, oGrupoFil, oCursoFil, oVersaoFil, oAnoFil, oUnidFil, oTurnoFil, oPerLetFil, oHabiliFil
Private cGrupoFil	:= Space(3)
Private cCursoFil	:= Space(6)
Private cVersaoFil	:= Space(3)
Private cAnoFil		:= GetNewPar( "MV_ACANOCR", Space(4) )
Private cPeriodFil	:= GetNewPar( "MV_ACPERCR", Space(2) )
Private cUnidFil	:= Space(6)
Private cTurnoFil	:= Space(3)
Private cPerLetFil	:= Space(2)
Private cHabiliFil	:= Space(6)
Private aCurVigs	:= {}
Private aFreeObj	:= {}
Private aHeader		:= {}
Private aCols		:= {}
Private cMark       := GetMark()
Private oMark

oWizard := APWizard():New( "Assistente de aplicação de versão"/*<chTitle>*/, ""/*<chMsg>*/, "Aplicação de versão"/*<cTitle>*/, "O assistente irá auxiliá-lo no processo de manutenção dos cursos vigentes em andamento."/*<cText>*/, {|| .T.}/*<bNext>*/, {|| .T. }/*<bFinish>*/, /*<.lPanel.>*/,,,/*<.lNoFirst.>*/ )
//
// Primeiro painel - Dados de filtro
//
oWizard:NewPanel( "Dados para seleção"/*<chTitle>*/, "Passo 01 - Escolha o curso padrão a ser aplicado nos cursos vegentes em andamento e clique em <Avançar>"/*<chMsg>*/, {|| .T.}/*<bBack>*/, {|| VldPanel1() .and. CalcGantt( aCurVigs ) }/*<bNext>*/, {|| .T. }/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

	oGrp1 := TGROUP():Create(oWizard:oMPanel[2])
	oGrp1:cName := "oGrp1"
	oGrp1:cCaption := "Selecione o Curso Padrão"
	oGrp1:nLeft := 0
	oGrp1:nTop := 2
	oGrp1:nWidth := oWizard:oMPanel[2]:nClientWidth - 4
	oGrp1:nHeight := 65
	oGrp1:lShowHint := .F.
	oGrp1:lReadOnly := .F.
	oGrp1:Align := 0
	oGrp1:lVisibleControl := .T.

	TSay():New( 016/2/*<nRow>*/, 014/2/*<nCol>*/, {|| "Ano/Período" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 016/2/*<nRow>*/, 098/2/*<nCol>*/, {|| "Grupo" }	   		/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 016/2/*<nRow>*/, 250/2/*<nCol>*/, {|| "Curso" }	   		/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 016/2/*<nRow>*/, 510/2/*<nCol>*/, {|| "Versão" }		/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

	oAnoFil := TGET():Create(oWizard:oMPanel[2])
	oAnoFil:cName := "oAnoFil"
	oAnoFil:nLeft := 14
	oAnoFil:nTop := 32
	oAnoFil:nWidth := 48
	oAnoFil:nHeight := 21
	oAnoFil:lShowHint := .F.
	oAnoFil:lReadOnly := .F.
	oAnoFil:Align := 0
	oAnoFil:cVariable := "cAnoFil"
	oAnoFil:bSetGet := {|u| If(PCount()>0,cAnoFil:=u,cAnoFil) }
	oAnoFil:lVisibleControl := .T.
	oAnoFil:lPassword := .F.
	oAnoFil:lHasButton := .F.
	oAnoFil:bValid := {|| CbFiltros( Subs(cGrupoFil, 201, 3), Subs(cCursoFil, 201, 6), cAnoFil, cPeriodFil ) }
	
	oPeriodFil := TGET():Create(oWizard:oMPanel[2])
	oPeriodFil:cName := "oPeriodFil"
	oPeriodFil:nLeft := 64
	oPeriodFil:nTop := 32
	oPeriodFil:nWidth := 24
	oPeriodFil:nHeight := 21
	oPeriodFil:lShowHint := .F.
	oPeriodFil:lReadOnly := .F.
	oPeriodFil:Align := 0
	oPeriodFil:cVariable := "cPeriodFil"
	oPeriodFil:bSetGet := {|u| If(PCount()>0,cPeriodFil:=u,cPeriodFil) }
	oPeriodFil:lVisibleControl := .T.
	oPeriodFil:lPassword := .F.
	oPeriodFil:lHasButton := .F.
	oPeriodFil:bValid := {|| CbFiltros( Subs(cGrupoFil, 201, 3), Subs(cCursoFil, 201, 6), cAnoFil, cPeriodFil ) }
	
	oGrupoFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oGrupoFil:cName := "oGrupoFil"
	oGrupoFil:nLeft := 98
	oGrupoFil:nTop := 32
	oGrupoFil:nWidth := 142
	oGrupoFil:nHeight := 21
	oGrupoFil:lShowHint := .F.
	oGrupoFil:lReadOnly := .F.
	oGrupoFil:Align := 0
	oGrupoFil:cVariable := "cGrupoFil"
	oGrupoFil:bSetGet := {|u| If(PCount()>0,cGrupoFil:=u,cGrupoFil) }
	oGrupoFil:lVisibleControl := .T.
	oGrupoFil:aItems := aGrupos
	oGrupoFil:nAt := 0
	oGrupoFil:bChange := {|| aCursos := CbCursos( Subs(cGrupoFil, 201, 3) ), oCursoFil:aItems := aCursos, oCursoFil:Refresh(), Eval( oCursoFil:bChange ) }
	
	oCursoFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oCursoFil:cName := "oCursoFil"
	oCursoFil:nLeft := 250
	oCursoFil:nTop := 32
	oCursoFil:nWidth := 250
	oCursoFil:nHeight := 21
	oCursoFil:lShowHint := .F.
	oCursoFil:lReadOnly := .F.
	oCursoFil:Align := 0
	oCursoFil:cVariable := "cCursoFil"
	oCursoFil:bSetGet := {|u| If(PCount()>0,cCursoFil:=u,cCursoFil) }
	oCursoFil:lVisibleControl := .T.
	oCursoFil:aItems := aCursos
	oCursoFil:nAt := 0
	oCursoFil:bChange := {|| CbFiltros( Subs(cGrupoFil, 201, 3), Subs(cCursoFil, 201, 6), cAnoFil, cPeriodFil ), aVersoes := if( Empty(cCursoFil), {}, aSort( ACToArray( "JAF" /*cAlias*/, 1/*nIndex*/, Subs(cCursoFil,201,6)/*cChave sem filial*/, {|| JAF->JAF_VERSAO }/*bRet*/, .T./*lBranco*/, /*bFiltro*/) ) ), cVersaoFil := "", oVersaoFil:aItems := aVersoes, oVersaoFil:Refresh(), Eval( oVersaoFil:bChange ) }
	oCursoFil:bWhen := {|| !Empty(cGrupoFil) }

	oVersaoFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oVersaoFil:cName := "oVersaoFil"
	oVersaoFil:nLeft := 510
	oVersaoFil:nTop := 32
	oVersaoFil:nWidth := 50
	oVersaoFil:nHeight := 21
	oVersaoFil:lShowHint := .F.
	oVersaoFil:lReadOnly := .F.
	oVersaoFil:Align := 0
	oVersaoFil:cVariable := "cVersaoFil"
	oVersaoFil:bSetGet := {|u| If(PCount()>0,cVersaoFil:=u,cVersaoFil) }
	oVersaoFil:lVisibleControl := .T.
	oVersaoFil:aItems := aVersoes
	oVersaoFil:nAt := 0
	oVersaoFil:bChange := {|| }
	oVersaoFil:bWhen := {|| !Empty(cCursoFil) }

	oGrp2 := TGROUP():Create(oWizard:oMPanel[2])
	oGrp2:cName := "oGrp2"
	oGrp2:cCaption := "Selecione os cursos vigentes"
	oGrp2:nLeft := 0
	oGrp2:nTop := 71
	oGrp2:nWidth := oWizard:oMPanel[2]:nClientWidth - 4
	oGrp2:nHeight := 195
	oGrp2:lShowHint := .F.
	oGrp2:lReadOnly := .F.
	oGrp2:Align := 0
	oGrp2:lVisibleControl := .T.

	TSay():New( 085/2/*<nRow>*/, 014/2/*<nCol>*/, {|| "Unidade" }		/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 25/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 085/2/*<nRow>*/, 190/2/*<nCol>*/, {|| "Turno" }			/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 085/2/*<nRow>*/, 350/2/*<nCol>*/, {|| "Per.Letivo" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	TSay():New( 085/2/*<nRow>*/, 410/2/*<nCol>*/, {|| "Habilitação" }	/*<{cText}>*/, oWizard:oMPanel[2]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	
	oUnidFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oUnidFil:cName := "oUnidFil"
	oUnidFil:nLeft := 14
	oUnidFil:nTop := 101
	oUnidFil:nWidth := 166
	oUnidFil:nHeight := 21
	oUnidFil:lShowHint := .F.
	oUnidFil:lReadOnly := .F.
	oUnidFil:Align := 0
	oUnidFil:cVariable := "cUnidFil"
	oUnidFil:bSetGet := {|u| If(PCount()>0,cUnidFil:=u,cUnidFil) }
	oUnidFil:lVisibleControl := .T.
	oUnidFil:aItems := aUnidades
	oUnidFil:nAt := 0
	oUnidFil:bChange := {|| FiltraCur( Subs( cUnidFil, 201, 6 ), Subs( cTurnoFil, 201, 3 ), cPerLetFil, Subs( cHabiliFil, 201, 6 ) ) }
	oUnidFil:bWhen := {|| !Empty(cCursoFil) }
	
	oTurnoFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oTurnoFil:cName := "oTurnoFil"
	oTurnoFil:nLeft := 190
	oTurnoFil:nTop := 101
	oTurnoFil:nWidth := 150
	oTurnoFil:nHeight := 21
	oTurnoFil:lShowHint := .F.
	oTurnoFil:lReadOnly := .F.
	oTurnoFil:Align := 0
	oTurnoFil:cVariable := "cTurnoFil"
	oTurnoFil:bSetGet := {|u| If(PCount()>0,cTurnoFil:=u,cTurnoFil) }
	oTurnoFil:lVisibleControl := .T.
	oTurnoFil:aItems := aTurnos
	oTurnoFil:nAt := 0
	oTurnoFil:bChange := {|| FiltraCur( Subs( cUnidFil, 201, 6 ), Subs( cTurnoFil, 201, 3 ), cPerLetFil, Subs( cHabiliFil, 201, 6 ) ) }
	oTurnoFil:bWhen := {|| !Empty(cCursoFil) }
	
	oPerLetFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oPerLetFil:cName := "oPerLetFil"
	oPerLetFil:nLeft := 350
	oPerLetFil:nTop := 101
	oPerLetFil:nWidth := 50
	oPerLetFil:nHeight := 21
	oPerLetFil:lShowHint := .F.
	oPerLetFil:lReadOnly := .F.
	oPerLetFil:Align := 0
	oPerLetFil:cVariable := "cPerLetFil"
	oPerLetFil:bSetGet := {|u| If(PCount()>0,cPerLetFil:=u,cPerLetFil) }
	oPerLetFil:lVisibleControl := .T.
	oPerLetFil:aItems := aPerLets
	oPerLetFil:nAt := 0
	oPerLetFil:bChange := {|| FiltraCur( Subs( cUnidFil, 201, 6 ), Subs( cTurnoFil, 201, 3 ), cPerLetFil, Subs( cHabiliFil, 201, 6 ) ) }
	oPerLetFil:bWhen := {|| !Empty(cCursoFil) }

	oHabiliFil := TCOMBOBOX():Create(oWizard:oMPanel[2])
	oHabiliFil:cName := "oHabiliFil"
	oHabiliFil:nLeft := 410
	oHabiliFil:nTop := 101
	oHabiliFil:nWidth := 150
	oHabiliFil:nHeight := 21
	oHabiliFil:lShowHint := .F.
	oHabiliFil:lReadOnly := .F.
	oHabiliFil:Align := 0
	oHabiliFil:cVariable := "cHabiliFil"
	oHabiliFil:bSetGet := {|u| If(PCount()>0,cHabiliFil:=u,cHabiliFil) }
	oHabiliFil:lVisibleControl := .T.
	oHabiliFil:aItems := aHabilis
	oHabiliFil:nAt := 0
	oHabiliFil:bChange := {|| FiltraCur( Subs( cUnidFil, 201, 6 ), Subs( cTurnoFil, 201, 3 ), cPerLetFil, Subs( cHabiliFil, 201, 6 ) ) }
	oHabiliFil:bWhen := {|| !Empty(cCursoFil) .and. Len( oHabiliFil:aItems ) > 1 }
    //Alimentação da Primeira linha - Branco
    RecLock("TRB",.T.) 
    TRB->TRB_OK 	:= "  "   			
    TRB->TRB_CODCUR := Space(Tamsx3("JBE_CODCUR")[1])
    TRB->TRB_DESCRI := Space(Tamsx3("JAH_DESC")[1])
    TRB->TRB_UNIDAD := Space(30)
    TRB->TRB_TURNO  := Space(20)
    TRB->TRB_PERLET := Space(Tamsx3("JBE_PERLET")[1])
    TRB->( MsUnlock() )             
    //Campos que deverão aparecer na MarkBrowse
	aAdd( aCpos, { "TRB_OK"  , , " ", "" } )
	aAdd( aCpos, { "TRB_CODCUR", , "Curso", "@!" } )     //"Curso"
	aAdd( aCpos, { "TRB_DESCRI", , "Descricao", "@!" } ) //"Descricao"
	aAdd( aCpos, { "TRB_UNIDAD", , "Unidade", "@!" } ) 	 //"Unidade"
	aAdd( aCpos, { "TRB_TURNO", , "Turno", "@!" } )      //"Turno" 
	aAdd( aCpos, { "TRB_PERLET", , "Perlet", "@!" } )    //"Turno"

	TRB->( dbGoTop() )
    //Monta a Markbrowse para posterior validação
    oMark := MsSelect():New( "TRB", "TRB_OK",, aCpos,, @cMark, { 064, 008, 130, 280 } ,,, oWizard:oMPanel[2] )
	oMark:bAval := {|| AC210kAlu( @oMark,cMark ), oMark:oBrowse:Refresh() }
	oMark:oBrowse:lHasMark    := .T.
	oMark:oBrowse:lCanAllMark := .F.	
	oMark:oBrowse:nFreeze     := 1                             
	oMark:oBrowse:Refresh()

	FErase( cArqTRB+GetDBExtension() )
	FErase( cInd1TRB+OrdBagExt())    
	//
	// Segundo painel - Barras com evolução dos cursos
	//
	oWizard:NewPanel( "Seleção de versão"/*<chTitle>*/, "Passo 02 - Confira no quadro abaixo como ficarão os cursos vigentes e clique em <Finalizar>"/*<chMsg>*/, {|| TRB->( dbGotop() ),aEval( aFreeObj, {|x| x:Free()} ), aFreeObj := {}, .T. }/*<bBack>*/, {|| .T. }/*<bNext>*/, {|| GrvVersao() }/*<bFinish>*/, /*<.lPanel.>*/, {|| .T.}/*<bExecute>*/ )

	//oGantt := TPanel():New( 2 /*<nRow>*/, 0 /*<nCol>*/, /*<cText>*/, oWizard:oMPanel[3] /*oWnd*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<nClrText>*/, /*<nClrBack>*/, oWizard:oMPanel[3]:nClientWidth - 4/*<nWidth>*/, 270/*<nHeight>*/, .T./*<.lLowered.>*/, /*<.lRaised.>*/ )
	oGantt := TScrollBox():New( oWizard:oMPanel[3]/*<oWnd>*/, 2/*<nRow>*/, 0/*<nCol>*/, 240/2/*<nHeight>*/, (oWizard:oMPanel[3]:nClientWidth - 4)/2/*<nWidth>*/, .T./*<.v.>*/, .T./*<.h.>*/, .T./*<.lBorder.>*/ )

	// Cria a legenda do Gantt
	TPanel():New( 249/2/*<nRow>*/,   0/2/*<nCol>*/, /*<cText>*/, oWizard:oMPanel[3]/*oWnd*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<nClrText>*/, CLR_HGRAY/*<nClrBack>*/, 8/2/*<nWidth>*/, 8/2/*<nHeight>*/, /*<.lLowered.>*/, /*<.lRaised.>*/ )
	TSay():New( 246/2/*<nRow>*/, 014/2/*<nCol>*/, {|| "Anterior ao ano/periodo indicado" }/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 130/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

	TPanel():New( 249/2/*<nRow>*/, 300/2/*<nCol>*/, /*<cText>*/, oWizard:oMPanel[3]/*oWnd*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<nClrText>*/, CLR_HRED/*<nClrBack>*/, 8/2/*<nWidth>*/, 8/2/*<nHeight>*/, /*<.lLowered.>*/, /*<.lRaised.>*/ )
	TSay():New( 246/2/*<nRow>*/, 314/2/*<nCol>*/, {|| "Possui apontamentos (não será alterado)" }/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 130/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

	TPanel():New( 265/2/*<nRow>*/, 0/2/*<nCol>*/, /*<cText>*/, oWizard:oMPanel[3]/*oWnd*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<nClrText>*/, CLR_GREEN/*<nClrBack>*/, 8/2/*<nWidth>*/, 8/2/*<nHeight>*/, /*<.lLowered.>*/, /*<.lRaised.>*/ )
	TSay():New( 262/2/*<nRow>*/, 014/2/*<nCol>*/, {|| "Já atua na versão escolhida" }/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 130/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )

	TPanel():New( 265/2/*<nRow>*/, 300/2/*<nCol>*/, /*<cText>*/, oWizard:oMPanel[3]/*oWnd*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<nClrText>*/, CLR_HGREEN/*<nClrBack>*/, 8/2/*<nWidth>*/, 8/2/*<nHeight>*/, /*<.lLowered.>*/, /*<.lRaised.>*/ )
	TSay():New( 262/2/*<nRow>*/, 314/2/*<nCol>*/, {|| "Será alterado com sucesso" }/*<{cText}>*/, oWizard:oMPanel[3]/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 130/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )
	
oWizard:Activate( .T./*<.lCenter.>*/,/*<bValid>*/, /*<bInit>*/, /*<bWhen>*/ )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldPanel1 ºAutor  ³Rafael Rodrigues    º Data ³ 13/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida as informacoes do primeiro painel do assistente de   º±±
±±º          ³aplicacao de versao curricular.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldPanel1()
Local lRet := .F.

if Empty( cAnoFil ) .or. Empty( cPeriodFil )
	Aviso( "Atenção", "É necessário informar um ano e um período para filtro.", {"Ok"} )
elseif Empty( cGrupoFil )
	Aviso( "Atenção", "É necessário selecionar um grupo de cursos.", {"Ok"} )
elseif Empty( cCursoFil )
	Aviso( "Atenção", "É necessário selecionar um curso.", {"Ok"} )
elseif Empty( cVersaoFil )
	Aviso( "Atenção", "É necessário selecionar a versão do curso que será aplicada.", {"Ok"} )
else
	lRet := .T.
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CalcGantt ºAutor  ³Rafael Rodrigues    º Data ³ 13/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta o painel grafico com a ilustracao de execucao dos     º±±
±±º          ³cursos vigentes e legenda.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CalcGantt( aCursos )

Local oFont			:= TFont():New( "Courier New"/*<cName>*/, /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .T./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Local oFontB		:= TFont():New( "Courier New", /*<nWidth>*/, -10/*<nHeight>*/, /*<.from.>*/, .T./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Local oFontC		:= TFont():New( /*<cName>*/, /*<nWidth>*/, -9/*<nHeight>*/, /*<.from.>*/, .T./*[<.bold.>]*/, /*<nEscapement>*/, , /*<nWeight>*/, /*[<.italic.>]*/, /*[<.underline.>]*/,,,,,, /*[<oDevice>]*/ )
Local cAlias		:= GetNextAlias()
Local aCurQry		:= {}
Local aNaoMuda		:= {}
Local cQuery		:= ""
Local cIn			:= ""
Local i,j,nCol,nLin
Local oGrp
Local lRet			:= .F.
Local nCont2,nCont 	:= 0
Local cCodcur       := ""

aHeader	:= {}
aCols	:= {}

CursorWait()
TRB->( dbSetOrder(1) )
for i := 1 to len( aCursos )
	if TRB->( dbSeek( aCursos[i,2] ) )
		if TRB->TRB_OK <> "  "
			cIn += "'" + TRB->TRB_CODCUR + "', "
		endif
	endif
next i

cIn := left( cIn, len(cIn) - 2 )

if empty(cIn)
	cIn := "'"+Space(tamsx3("JBE_CODCUR")[1])+"'"
endif
cQuery := "select jar_codcur, jah_desc, jar_perlet, jar_habili, jdk_desc, jar_anolet, jar_period, jar_versao"
cQuery += "  from "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JAR")+" JAR left join "
cQuery += RetSQLName("JDK")+" JDK on jdk_filial = '"+xFilial("JDK")+"' and jdk.d_e_l_e_t_ = ' '"
cQuery += "                      and jdk_codigo = jar_habili"
cQuery += " where jar_filial = '"+xFilial("JAR")+"' and jar.d_e_l_e_t_ = ' '"
cQuery += "   and jah_filial = '"+xFilial("JAH")+"' and jah.d_e_l_e_t_ = ' '"
cQuery += "   and jah_codigo = jar_codcur"
cQuery += "   and jah_codigo in ("+cIn+")"
cQuery += " order by jar_anolet, jar_period, jar_codcur"

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cAlias, .F., .F. )

if (cAlias)->( !eof() )
	lRet := .T.
	
	// Adiciona no aHeader os cabecalhos de codigo e descricao do curso vigente
	aAdd( aHeader, { "Curso Vigente", 300 } )
	
	nCont := 0
	nCont2:= 0
	jbe->( dbsetorder(2) ) //Alunos Matriculados
	jbk->( dbsetorder(1) ) //Grades existentes
	jbl->( dbsetorder(1) ) //Horários de Aulas
	// Adiciona no aHeader os cabecalhos de anos/periodos
	while (cAlias)->( !eof() )
		//Verifica se existem Alunos Matriculados e/ou Horário de Aulas cadastrado
		if cCodcur <> (cAlias)->jar_codcur+(cAlias)->jar_perlet+(cAlias)->jar_habili
			jbe->( dbseek( xfilial("JBE")+(cAlias)->jar_codcur+(cAlias)->jar_perlet+(cAlias)->jar_habili ) )
			while jbe->( !eof() .and. jbe_filial+jbe_codcur+jbe_perlet+jbe_habili == xfilial("JBE")+(cAlias)->jar_codcur+(cAlias)->jar_perlet+(cAlias)->jar_habili )
				if jbe->jbe_ativo $ "1"	.and. jbe->jbe_situac $ "2"
					if Posicione("JBK",1,xfilial("JBK")+(cAlias)->jar_codcur+(cAlias)->jar_perlet+(cAlias)->jar_habili+jbe->jbe_turma,"jbk_ativo")$"1"
						if jbl->( dbseek( xfilial("JBL")+jbk->jbk_codcur+jbk->jbk_perlet+jbk->jbk_habili+jbk->jbk_turma ) )
							while jbl->( !eof() .and. jbl_filial+jbl_codcur+jbl_perlet+jbl_habili+jbl_turma == xfilial("JBL")+jbk->jbk_codcur+jbk->jbk_perlet+jbk->jbk_habili+jbk->jbk_turma )
								nCont2++
								jbl->( dbskip() )
							end
						endif
					endif
					nCont++
				endif
				jbe->( dbskip() )
			end
			cCodcur := (cAlias)->jar_codcur+(cAlias)->jar_perlet+(cAlias)->jar_habili
		endif  
		
		if aScan( aHeader, {|x| x[1] == (cAlias)->( JAR_ANOLET+"/"+JAR_PERIOD ) } ) == 0
			aAdd( aHeader, { (cAlias)->( JAR_ANOLET+"/"+JAR_PERIOD ), 70 } )
		endif
		
		aAdd( aCurQry, { (cAlias)->JAR_CODCUR, (cAlias)->JAR_PERLET, (cAlias)->JAR_HABILI } )
		
		(cAlias)->( dbSkip() )
	end
	
	aNaoMuda := ACTstVer( aCurQry, cVersaoFil )
	
	// Alimenta o aCols, agora que possui cabecalho para saber qual dado em qual coluna
	(cAlias)->( dbGoTop() )
	while (cAlias)->( !eof() )
		nCol := aScan( aHeader, {|x| x[1] == (cAlias)->( JAR_ANOLET+"/"+JAR_PERIOD ) } )
		
		if ( nLin := aScan( aCols, {|x| x[1] == (cAlias)->( JAR_CODCUR+JAR_HABILI ) } ) ) == 0
			aAdd( aCols, Array( len(aHeader) + 1 ) )
			nLin := len( aCols )
			
			aCols[nLin,1] := (cAlias)->( JAR_CODCUR+JAR_HABILI )
			if !Empty( (cAlias)->JAR_HABILI ) .and. aScan( aCols, {|x| x[1] == (cAlias)->( JAR_CODCUR+Space(6) ) } ) > 0
				aCols[nLin,2] := Alltrim( (cAlias)->JDK_DESC )
			else
				aCols[nLin,2] := Alltrim( (cAlias)->( JAR_CODCUR+" - "+Substr(JAH_DESC,1,30) ) )
			endif
		endif
		
		aCols[nLin,nCol+1] := { (cAlias)->JAR_PERLET+" (v. "+iif(((cAlias)->JAR_PERLET == TRB->TRB_PERLET),cVersaoFil,(cAlias)->(JAR_VERSAO))+")"+iif(nCont>0," A",""), }
		
		if (cAlias)->( JAR_ANOLET+JAR_PERIOD ) < cAnoFil+cPeriodFil
			aCols[nLin,nCol+1,2] := CLR_HGRAY
		elseif (cAlias)->JAR_VERSAO == cVersaoFil
			aCols[nLin,nCol+1,2] := CLR_GREEN
		elseif aScan( aNaoMuda, {|x| x[1]+x[2]+x[3] == (cAlias)->( JAR_CODCUR+JAR_PERLET+JAR_HABILI ) } ) > 0
			aCols[nLin,nCol+1,2] := CLR_HRED
		else
			aCols[nLin,nCol+1,2] := CLR_HGREEN
		endif
		
		(cAlias)->( dbSkip() )
	end
	
	(cAlias)->( dbCloseArea() )
	dbSelectArea("JA2")
	
	// Coluna inicial eh com 2 pixeis
	nCol := 2
	
	for i := 1 to len( aHeader )
		aAdd( aFreeObj, TSay():New( 004/2/*<nRow>*/, nCol/2/*<nCol>*/, &("{|| '"+aHeader[i,1]+"' }")/*<{cText}>*/, oGantt/*[<oWnd>]*/, /*[<cPict>]*/, oFont/*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 50/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) )
		nCol += aHeader[i,2]
		
		aAdd( aFreeObj, oGrp := TGROUP():Create(oGantt) )
		oGrp:cName := "oGrp"
		oGrp:cCaption := ""
		oGrp:nLeft := nCol
		oGrp:nTop := 0
		oGrp:nWidth := 2
		oGrp:nHeight := Max( (len(aCols)+1)*20, oGantt:nHeight - 20 )
		oGrp:lShowHint := .F.
		oGrp:lReadOnly := .F.
		oGrp:Align := 0
		oGrp:lVisibleControl := .T.
		
		nCol += 2
	next i
	
	aAdd( aFreeObj, oGrp := TGROUP():Create(oGantt) )
	oGrp:cName := "oGrp"
	oGrp:cCaption := ""
	oGrp:nLeft := 0
	oGrp:nTop := 16
	oGrp:nWidth := oGantt:nWidth
	oGrp:nHeight := 2
	oGrp:lShowHint := .F.
	oGrp:lReadOnly := .F.
	oGrp:Align := 0
	oGrp:lVisibleControl := .T.
	
	for i := 1 to len( aCols )
		nCol := 2
		aAdd( aFreeObj, TSay():New( (4+(20 * i))/2/*<nRow>*/, nCol/2/*<nCol>*/, &("{|| '"+aCols[i,2]+"' }")/*<{cText}>*/, oGantt/*[<oWnd>]*/, /*[<cPict>]*/, oFontB/*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, aHeader[1,2]/2/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) )
		nCol += aHeader[1,2] + 2
		for j := 3 to len( aCols[i] )
			if aCols[i,j] <> nil
				aAdd( aFreeObj, TPanel():New( (7+(20 * i))/2/*<nRow>*/, nCol/2/*<nCol>*/, aCols[i,j,1]/*<cText>*/, oGantt/*oWnd*/, oFontC/*<oFont>*/, .T./*<.lCenter.>*/, /*<.lRight.>*/, /*<nClrText>*/, aCols[i,j,2]/*<nClrBack>*/, aHeader[j-1,2]/2/*<nWidth>*/, 12/2/*<nHeight>*/, /*<.lLowered.>*/, /*<.lRaised.>*/ ) )
			endif
			nCol += aHeader[j-1,2] + 2
		next j
	next i
	
	oGantt:Refresh()
else
	TRB->( dbGoTop() )
	Aviso( "Atenção!", "Nenhum curso vigente foi selecionado com os filtros informados. Revise os dados e tente novamente!", {"Ok"} )
	
	(cAlias)->( dbCloseArea() )
	dbSelectArea("JA2")
endif
CursorArrow()

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GrvVersao ºAutor  ³Rafael Rodrigues    º Data ³ 13/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava os dados alterando a versão dos cursos vigentes.      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GrvVersao()
Local lRet		:= .T.
Local i, j
Local aChange	:= {}
Local cCodCur, cPerLet, cHabili

CursorWait()

for i := 1 to len( aCols )
	for j := 3 to len( aCols[i] )
		if aCols[i,j] <> nil .and. aCols[i,j,2] == CLR_HGREEN
			cCodCur := Left( aCols[i,1], TamSX3("JAH_CODIGO")[1] )
			cPerLet	:= aCols[i,j,1]
			cHabili := Subs( aCols[i,1], TamSX3("JAH_CODIGO")[1]+1 )
			
			aAdd( aChange, { cCodCur, cPerLet, cHabili } )
		endif
	next j
next i

if !Empty( aChange )
	ACChgVer( aChange, cVersaoFil )
	Aviso( "Sucesso!", "Aplicação da versão realizada com sucesso!"+Chr(13)+Chr(10)+"Confira as disciplinas dos cursos vigentes afetados.", {"Ok"} )
else
	Aviso( "Atenção!", "Nenhum período letivo será alterado. Revise sua seleção de filtro e o status dos cursos vigentes.", {"Ok"} )
	lRet := .F.
endif

CursorArrow()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CbCursos  ºAutor  ³Rafael Rodrigues    º Data ³ 13/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alimenta o combo com os cursos disponiveis para o grupo de  º±±
±±º          ³cursos escolhido.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CbCursos(cGrupo)
Local cAlias	:= GetNextAlias()
Local aRet		:= {""}
Local cQuery

CursorWait()

cQuery := "select distinct jaf_cod, jaf_desc"
cQuery += "  from "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JAF")+" JAF"
cQuery += " where jah_filial = '"+xFilial("JAH")+"' and jah.d_e_l_e_t_ = ' '"
cQuery += "   and jaf_filial = '"+xFilial("JAF")+"' and jaf.d_e_l_e_t_ = ' '"
cQuery += "   and jah_curso  = jaf_cod "
cQuery += "   and jah_versao = jaf_versao "
cQuery += "   and jah_grupo  = '"+cGrupo+"' "
cQuery += " order by jaf_desc"

dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cAlias, .F., .F. )

while (cAlias)->( !eof() )
	aAdd( aRet, PadR( (cAlias)->JAF_DESC, 200 )+(cAlias)->JAF_COD )
	(cAlias)->( dbSkip() )
end

(cAlias)->( dbCloseArea() )
dbSelectArea("JA2")

CursorArrow()

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CbFiltros ºAutor  ³Rafael Rodrigues    º Data ³ 13/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alimenta os combos para filtro de unidade, turno, periodos  º±±
±±º          ³letivos e habilitacao, de acordo com o curso escolhido      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CbFiltros( cGrupo, cCurso, cAno, cPeriod )
Local cAlias	:= GetNextAlias()
Local aUnidades	:= {""}
Local aTurnos	:= {""}
Local aPerLets	:= {""}
Local aHabilis	:= {""}
Local cQuery
Local i
Local nInd      := 0
Local cCursoVig := ""

aCurVigs	:= {}
CursorWait()

if !Empty(cAno) .and. !Empty(cPeriod)
	//
	// Atualiza o combo de turno
	//
	cQuery := "select distinct jah_codigo, jah_desc, jar_perlet, jar_habili, jdk_desc, jah_unidad, ja3_desloc, jah_turno, x5_descri"
	cQuery += "  from "
	cQuery += RetSQLName("JAH")+" JAH, "
	cQuery += RetSQLName("JAR")+" JAR left join "
	cQuery += RetSQLName("JDK")+" JDK "
	cQuery += "    on JDK_FILIAL = '"+xFilial("JDK")+"' and jdk.d_e_l_e_t_ = ' '"
	cQuery += "   and JDK_CODIGO = JAR_HABILI, "
	cQuery += RetSQLName("SX5")+" SX5, "
	cQuery += RetSQLName("JA3")+" JA3"
	cQuery += " where jah_filial = '"+xFilial("JAH")+"' and jah.d_e_l_e_t_ = ' '"
	cQuery += "   and jar_filial = '"+xFilial("JAR")+"' and jar.d_e_l_e_t_ = ' '"
	cQuery += "   and x5_filial  = '"+xFilial("SX5")+"' and sx5.d_e_l_e_t_ = ' '"
	cQuery += "   and ja3_filial = '"+xFilial("JA3")+"' and ja3.d_e_l_e_t_ = ' '"
	cQuery += "   and jah_curso  = '"+cCurso+"'"
	cQuery += "   and jah_grupo  = '"+cGrupo+"'"
	if lMSSQL
		cQuery += "   and jar_anolet + jar_period >= '"+cAno+cPeriod+"'"
	elseif lMySQL
		cQuery += "   and Concat( jar_anolet, jar_period ) >= '"+cAno+cPeriod+"'"
	else
		cQuery += "   and jar_anolet || jar_period >= '"+cAno+cPeriod+"'"
	endif
	cQuery += "   and ja3_codloc = jah_unidad"
	cQuery += "   and jar_codcur = jah_codigo"
	cQuery += "   and x5_tabela  = 'F5'"
	cQuery += "   and x5_chave   = jah_turno"
	
	dbUseArea( .T., "TopConn", TCGenQry(,,ChangeQuery(cQuery)), cAlias, .F., .F. )
	
	while (cAlias)->( !eof() )
		if aScan( aUnidades, (cAlias)->( PadR( JA3_DESLOC, 200 )+JAH_UNIDAD ) ) == 0
			aAdd( aUnidades, (cAlias)->( PadR( JA3_DESLOC, 200 )+JAH_UNIDAD ) )
		endif
	
		if aScan( aTurnos, (cAlias)->( PadR( X5_DESCRI, 200 )+JAH_TURNO ) ) == 0
			aAdd( aTurnos, (cAlias)->( PadR( X5_DESCRI, 200 )+JAH_TURNO ) )
		endif
		
		if aScan( aPerLets, Alltrim( (cAlias)->JAR_PERLET ) ) == 0
			aAdd( aPerLets, Alltrim( (cAlias)->JAR_PERLET ) )
		endif
	
		if aScan( aHabilis, Alltrim( (cAlias)->( PadR( JDK_DESC, 200 )+JAR_HABILI ) ) ) == 0
			aAdd( aHabilis, Alltrim( (cAlias)->( PadR( JDK_DESC, 200 )+JAR_HABILI ) ) )
		endif
	
		if aScan( aCurVigs, {|x| x[2] == (cAlias)->JAH_CODIGO } ) == 0
			aAdd( aCurVigs, { oVerde, (cAlias)->JAH_CODIGO, (cAlias)->JAH_DESC, (cAlias)->JAH_UNIDAD, (cAlias)->JA3_DESLOC, (cAlias)->JAH_TURNO, (cAlias)->X5_DESCRI, (cAlias)->JAR_PERLET } )
		endif
	
		(cAlias)->( dbSkip() )
	end
	
	(cAlias)->( dbCloseArea() )
	dbSelectArea("JA2")

endif

oUnidFil:aItems := aClone( aSort( aUnidades ) )
oUnidFil:Refresh()
Eval( oUnidFil:bChange )

oTurnoFil:aItems := aClone( aSort( aTurnos ) )
oTurnoFil:Refresh()
Eval( oTurnoFil:bChange )

oPerLetFil:aItems := aClone( aSort( aPerLets ) )
oPerLetFil:Refresh()
Eval( oPerLetFil:bChange )

oHabiliFil:aItems := aClone( aSort( aHabilis ) )
oHabiliFil:Refresh()
Eval( oHabiliFil:bChange )

CursorArrow()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FiltraCur ºAutor  ³Rafael Rodrigues    º Data ³ 13/Jul/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra o listbox dos cursos vigentes a partir dos combos    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FiltraCur( cUnidade, cTurno, cPerLet, cHabili )

Local aCurFil	:= {}
Local i
Local nInd      := 0
Local cCursoVig := ""

JAR->( dbSetOrder(1) )
for i := 1 to len( aCurVigs )
	if Empty( cUnidade ) .or. Alltrim( cUnidade ) == Alltrim( aCurVigs[i,4] )
		if Empty( cTurno ) .or. Alltrim( cTurno ) == Alltrim( aCurVigs[i,6] )
			if Empty( cPerLet ) .or. Alltrim( cPerLet ) == Alltrim( aCurVigs[i,8] )
				if Empty( cHabili ) .or. JAR->( dbSeek( xFilial("JAR")+aCurVigs[i,2]+aCurVigs[i,8]+cHabili ) )
					aAdd( aCurFil, aClone( aCurVigs[i] ) )
				endif
			endif
		endif
	endif
next i
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpando o arquivo de trabalho para poder efetuar as consultas ³
//³relacionadas aos Cursos Vigentes que vigorem na seleção do     ³
//³usuario.                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->( dbGoTop() )
do while TRB->( ! EoF() )
	RecLock( "TRB", .F. )
	TRB->( dbDelete() )
	TRB->( MsUnlock() )
	TRB->( dbSkip() )
enddo

for nInd := 1 to len(aCurFil)
	if cCursoVig <> aCurFil[nInd,2]+aCurFil[nInd,8]
		if !TRB->( dbSeek( aCurVigs[nInd,2] ) )
			RecLock("TRB",.T.)
			TRB->TRB_OK 	:= "  "
			TRB->TRB_CODCUR := aCurFil[nInd,2]
			TRB->TRB_DESCRI := aCurFil[nInd,3]
			TRB->TRB_UNIDAD := aCurFil[nInd,5]
			TRB->TRB_TURNO  := aCurFil[nInd,7]
			TRB->TRB_PERLET := aCurFil[nInd,8]
			TRB->( MsUnlock() )
		endif
		cCursoVig := aCurVigs[nInd,2]+aCurFil[nInd,8]
	endif
next nInd
TRB->( dbGoTop() )
oMark:oBrowse:Refresh(.T.)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A210VLDPER º Autor ³Tiago Bandeira      º Data ³  15/07/06 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Faz a validacao no campo periodo letivo (JAW_PERLET),       º±±
±±º          ³verifica se o valor se encontra dentro de um limite         º±±
±±º          ³maximo e minimo definido.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±± 
±±ºUso       ³ SX3                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210VLDPER()
Local lRet

JAW->( dbSetOrder(1) )
lRet := JAW->( dbSeek( xFilial("JAW")+M->JAF_COD+M->JAF_VERSAO+ALLTRIM(M->JAY_PERLET) ))

if !lRet
	MsgAlert("O período letivo informado não é válido.")
EndIf

Return (lRet) 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210vDiscºAutor  ³Denis D. Almeida    º Data ³  20/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua exclusão de disciplinas que não mais encontram-se na º±±
±±º          ³grade do Curso Padrão após atualizações no Acols            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±± Alteração: Incluso para receber o parametro aDisJay contendo as disci-  ±±
±± plinas de cada componente curricular do curso padrao. Karen			   ±±	 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210vDisc(aDisJay)
//Declaraçao de variaveis Locais
local lRet 		 := .T.
local nInd 		 := 0
local aDisNaoGrd := {} //disciplinas que apos alterações no aCols encontram-se a mais na Grade Curricular JAY
local nPosDis 	 := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_CODDIS" } )
Local nPosPerlet := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_PERLET" } )  
local aGradeJAY  := {}
local nPos    	 := 0
local aExcDiscip := {}                                        

Default aDisJay  := {}
//Verifica Disciplinas existentes na Grade jay do Curso padrão
jay->( dbsetorder(1) )
jay->( dbseek( xfilial("JAY")+jaf->jaf_cod+m->jaf_versao ) )
while jay->( !eof() .and. jay_filial+jay_curso+jay_versao == xfilial("JAY")+jaf->jaf_cod+jaf->jaf_versao )
	aadd( aGradeJAY, {jay->jay_curso,m->jaf_versao,jay->jay_perlet,jay->jay_habili,jay->jay_coddis} )
	jay->( dbskip() )
end	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica Dsiciplinas para Atualização de Grade de Aulas  ³
//³e Disciplinas na JC7 caso ocorram alterações de Período  ³
//³Letivo entre as Disciplinas e não existam Notas e Faltas ³
//³apontadas para o Curso em questão.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := AC210AltPe(aGradeJAY,jaf->jaf_cod,jaf->jaf_versao)

if !lRet
	for nInd := 1 to len(aGradeJAY)
		nPos := Ascan( aCols, { |x| Alltrim(x[nPosPerlet]) + Alltrim(x[nPosDis]) == Alltrim(aGradeJAY[nInd,3]) + Alltrim(aGradeJAY[nInd,5]) } )
		if !nPos > 0
			aadd( aExcDiscip, {aGradeJAY[nInd,1],aGradeJAY[nInd,2],aGradeJAY[nInd,3],aGradeJAY[nInd,4],aGradeJAY[nInd,5]} )
		endif
	next nInd

	for nInd := 1 to len(aExcDiscip)
		//Exclui Disciplinas que extejam na jay mas não mais encontrem-se no aCols após atualizações de Grade Curricular
		//do Curso padrão
		AC210ExcDi( aExcDiscip[nInd,1], aExcDiscip[nInd,2], aExcDiscip[nInd,3], aExcDiscip[nInd,4], aExcDiscip[nInd,5],,lRet )
	next nInd
endif
	 
Return lRet     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210kAlu ºAutor  ³Denis D. Almeida    º Data ³  21/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua Marcação do arquivo de trabalho                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC210kAlu( oMark,cMarca )

local lMarca 	:= Iif( TRB->TRB_OK <> cMarca, .T., .F.)
local nRecno 	:= TRB->( Recno() )

CursorWait()
if TRB->( ! EoF() ) 
	TRB->( dbGoTop() )
	TRB->( dbGoTo(nRecno) )
	RecLock( "TRB", .F. )
	TRB->TRB_OK := iif( lMarca, cMarca, "  " )
	TRB->( MsUnlock() )
	oMark:oBrowse:Refresh(.T.)
endif
CursorArrow()
	
Return (.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210AltPeºAutor  ³Denis D. Almeida    º Data ³  24/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Nas alterações de periodos letivos no Curso Padrao é efetuada±±
±±º          ³a exclusao da disciplina no periodo atual(JAY) e replicada  º±±
±±º          ³para os Cursos Vigentes que tenham versoes identicas a   	  º±±
±±º          ³indicada  												  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210AltPe( aGradeJAY,cCursoPdr,cVersaoAt )

local lRet 	      := .t.
local i,nPos,nPos2:= 0
local nPosCodDis  := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_CODDIS" } )
local nPosCodPer  := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_PERLET" } )
local nPosCodHab  := aScan( aHeader, { |x| Alltrim(x[2])=="JAY_HABILI" } )
local aCusoVig    := {}
local aAltDisVer  := {}
local aVigentes   := {}
local aDiscipDel  := {}
local aDiscaCols  := {}
local aDiscJAY    := {}
local nDelGr      := 0   //Verifica ocorrência de Disciplina para Cursos Vigentes relacionados
Local lAC210GrA   := ExistBlock("AC210GrA")
Local lProcessa   := .T.

jah->( dbsetorder(4) )
jar->( dbsetorder(1) )//Períodos Letivos Vigente
jas->( dbsetorder(2) )//Grade Curso Vigente
jbl->( dbsetorder(1) )//Grade de Aulas - Disciplinas
jbr->( dbsetorder(1) )//Notas
jdb->( dbsetorder(1) )//Atividades
jcg->( dbsetorder(1) )//Faltas
jay->( dbsetorder(1) )//Grade do Curso Padrao
jc7->( dbsetorder(2) )//Grade JC7
for i := 1 to len(aCols)
	nPos := Ascan( aGradeJAY, { |x| Alltrim(x[4])+Alltrim(x[5]) == Alltrim(aCols[i,2])+Alltrim(aCols[i,3]) } )
	if nPos > 0
		if alltrim(aCols[i,nPosCodPer]) <> alltrim(aGradeJAY[nPos,3])	
			IncProc("Verificando Disciplinas que sofreram alterações...")
			//Adiciona Disciplinas que foram alteradas na Grade do Curso Padrao (alteracao de periodo letivo)
			aadd( aDiscipDel, { aGradeJAY[nPos,1],aGradeJAY[nPos,2],aCols[i,nPosCodDis],aGradeJAY[nPos,3],aCols[i,nPosCodPer],aGradeJAY[nPos,4] }  )
		endif
	endif
next i

for i := 1 to len(aDiscipDel)
	//Excluindo a Disciplina na Grade Curricular de Origem para não existir duplicidade
	if jay->( dbseek( xfilial("JAY")+aDiscipDel[i,1]+aDiscipDel[i,2]+aDiscipDel[i,4]+aDiscipDel[i,6]+aDiscipDel[i,3] ) )
		reclock("jay", .f.)
		jay->( dbdelete() )
		jay->( msunlock() )
	endif
next i        
            

If lAC210GrA
	lProcessa := ExecBlock("AC210GrA", .F., .F., {cCursoPdr, cVersaoAt,@aCols, @aHeader} ) 
EndIf

If !lAC210GrA .or. (lAC210GrA .and. lProcessa) 

	if jar->( fieldpos("jar_versao") ) > 0
		//Busca de Cursos Vigentes pois na Grade dos períodos pode existir a versao em qualquer período Letivo JAR
		if !empty(cCursoPdr)
			if jah->( dbseek( xfilial("JAH")+cCursoPdr ) )
				while jah->( !eof() .and. jah_filial+jah_curso == xfilial("JAH")+cCursoPdr )
					if jah->jah_status == "1"
						IncProc("Verificando Cursos Vigentes ativos...")
						aadd( aCusoVig, { jah->jah_codigo } )
					endif
					jah->( dbskip() )
				end
			endif
		endif
		//Procura por incidência da versao
		for i := 1 to len(aCusoVig)
			if jar->( dbseek( xfilial("JAR")+aCusoVig[i,1] ) )
				while jar->( !eof() .and. jar_filial+jar_codcur == xfilial("JAR")+aCusoVig[i,1] )
					if jar->jar_versao == cVersaoAt
						if jas->( dbseek( xfilial("JAS")+jar->jar_codcur+jar->jar_perlet+jar->jar_habili ) )
							while jas->( !eof() .and. jas_filial+jas_codcur+jas_perlet+jas_habili == xfilial("JAS")+jar->jar_codcur+jar->jar_perlet+jar->jar_habili )
								nPos2 := Ascan( aDiscipDel, { |x| Alltrim(x[3]) == Alltrim(jas->jas_coddis) } )
								if nPos2 > 0
									if !jbr->( dbseek( xfilial("JBR")+jas->jas_codcur+jas->jas_perlet+jas->jas_habili ) ) .and.;
										!jdb->( dbseek( xfilial("JDB")+jas->jas_codcur+jas->jas_perlet+jas->jas_habili ) ) .and.;
										!jcg->( dbseek( xfilial("JCG")+jas->jas_codcur+jas->jas_perlet+jas->jas_habili ) )
										//Cursos Vigentes / Períodos Letivos / Turma / Habilitacao
										aadd( aVigentes, { jas->jas_codcur,jas->jas_perlet,jas->jas_habili,jar->jar_versao,jas->jas_coddis,aDiscipDel[nPos2,5],aDiscipDel[nPos2,4] } )
									endif
								endif
								jas->( dbskip() )
							end
						endif
					endif
					jar->( dbskip() )
				end
			endif
		next i
		
		if len(aVigentes) > 0
			
			ProcRegua( Len( aVigentes ) )
			for i := 1 to len(aVigentes)
				IncProc( "Atualizando itens relativos ao Curso Vigente "+aVigentes[i,1]+"..." )
				//Deleta Disciplina se o período letivo for o atual inserido no aCols
				if jas->( dbseek( xfilial("JAS")+aVigentes[i,1]+aVigentes[i,6]+aVigentes[i,3]+aVigentes[i,5] ) )
					while jas->( !eof() .and. jas_filial+jas_codcur+jas_perlet+jas_habili+jas_coddis == xfilial("JAS")+aVigentes[i,1]+aVigentes[i,6]+aVigentes[i,3]+aVigentes[i,5] )
						
						if !Ascan( aDiscaCols, { |x| x[1]+x[2]+x[3] == jas->jas_codcur+aVigentes[i,6]+jas->jas_coddis } ) > 0
							aadd( aDiscaCols, { jas->jas_codcur,aVigentes[i,6],jas->jas_coddis,jas->jas_carga,;
							jas->jas_habili,jas->jas_frqmin,jas->jas_memo1,;
							jas->jas_amg_,jas->jas_qtdfat,jas->jas_tipo,jas->jas_memo2,;
							jas->jas_valor,jas->jas_data1,jas->jas_data2,jas->jas_tipnot,;
							jas->jas_escdia,jas->jas_qaulas,jas->jas_item } )
						endif
						
						reclock("jas", .f.)
						jas->( dbdelete() )
						jas->( msunlock() )
						jas->( dbskip() )
					end
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Efetuando validação de Grade para os Cursos Vigentes que³
					//³devem ter a mesma apagada. Só paga a Grade se houver    ³
					//³ocorrência da Disciplina no Curso Vigente.              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nDelGr := A210VlDis(aVigentes[i,1],aVigentes[i,7],aVigentes[i,3],aVigentes[i,5]) //Período Letivo de Origem
					if nDelGr > 0
						if jbl->( dbseek( xfilial("JBL")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3] ) )
							while jbl->( !eof() .and. jbl_filial+jbl_codcur+jbl_perlet+jbl_habili == xfilial("JBL")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3] )
								IncProc("Excluindo a Grade de origem Curso "+jbl->jbl_codcur+"...")
								reclock("jbl", .f.)
								jbl->( dbdelete() )
								jbl->( msunlock() )
								jbl->( dbskip() )
							end
						endif
						//Deleta Dsiciplinas na tabela JC7
						if jc7->( dbseek( xfilial("JC7")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3] ) )
							while jc7->( !eof() .and. jc7_filial+jc7_codcur+jc7_perlet+jc7_habili == xfilial("JC7")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3] )
								if aVigentes[i,5] == jc7->jc7_discip
									reclock("jc7", .f.)
									jc7->( dbdelete() )
									jc7->( msunlock() )
								endif
								jc7->( dbskip() )
							end
						endif
					endif
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Efetuando validação de Grade para os Cursos Vigentes que³
					//³devem ter a mesma apagada. Só paga a Grade se houver    ³
					//³ocorrência da Disciplina no Curso Vigente.              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nDelGr := A210VlDis(aVigentes[i,1],aVigentes[i,6],aVigentes[i,3],aVigentes[i,5]) //Período Letivo de Origem
					if nDelGr > 0
						if jbl->( dbseek( xfilial("JBL")+aVigentes[i,1]+aVigentes[i,6]+aVigentes[i,3] ) )
							while jbl->( !eof() .and. jbl_filial+jbl_codcur+jbl_perlet+jbl_habili == xfilial("JBL")+aVigentes[i,1]+aVigentes[i,6]+aVigentes[i,3] )
								IncProc("Excluindo a Grade de destino Curso "+jbl->jbl_codcur+"...")
								reclock("jbl", .f.)
								jbl->( dbdelete() )
								jbl->( msunlock() )
								jbl->( dbskip() )
							end
						endif
						//Deleta Dsiciplinas na tabela JC7 Atual
						if jc7->( dbseek( xfilial("JC7")+aVigentes[i,1]+aVigentes[i,6]+aVigentes[i,3] ) )
							while jc7->( !eof() .and. jc7_filial+jc7_codcur+jc7_perlet+jc7_habili == xfilial("JC7")+aVigentes[i,1]+aVigentes[i,6]+aVigentes[i,3] )
								if aVigentes[i,5] == jc7->jc7_discip
									reclock("jc7", .f.)
									jc7->( dbdelete() )
									jc7->( msunlock() )
								endif
								jc7->( dbskip() )
							end
						endif
					endif
				endif
				//Deleta a Disciplina se a mesma existir no período letivo de destino
				if jas->( dbseek( xfilial("JAS")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3]+aVigentes[i,5] ) )
					while jas->( !eof() .and. jas_filial+jas_codcur+jas_perlet+jas_habili+jas_coddis == xfilial("JAS")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3]+aVigentes[i,5] )
						
						if !Ascan( aDiscaCols, { |x| x[1]+x[2]+x[3] == jas->jas_codcur+aVigentes[i,7]+jas->jas_coddis } ) > 0
							aadd( aDiscaCols, { jas->jas_codcur,aVigentes[i,6],jas->jas_coddis,jas->jas_carga,;
							jas->jas_habili,jas->jas_frqmin,jas->jas_memo1,;
							jas->jas_amg_,jas->jas_qtdfat,jas->jas_tipo,jas->jas_memo2,;
							jas->jas_valor,jas->jas_data1,jas->jas_data2,jas->jas_tipnot,;
							jas->jas_escdia,jas->jas_qaulas,jas->jas_item } )
						endif
						
						reclock("jas", .f.)
						jas->( dbdelete() )
						jas->( msunlock() )
						jas->( dbskip() )
					end
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Efetuando validação de Grade para os Cursos Vigentes que³
					//³devem ter a mesma apagada. Só paga a Grade se houver    ³
					//³ocorrência da Disciplina no Curso Vigente.              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nDelGr := A210VlDis(aVigentes[i,1],aVigentes[i,7],aVigentes[i,3],aVigentes[i,5]) //Período Letivo de Origem
					if nDelGr > 0
						if jbl->( dbseek( xfilial("JBL")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3] ) )
							while jbl->( !eof() .and. jbl_filial+jbl_codcur+jbl_perlet+jbl_habili == xfilial("JBL")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3] )
								IncProc("Excluindo a Grade de origem Curso "+jbl->jbl_codcur+"...")
								reclock("jbl", .f.)
								jbl->( dbdelete() )
								jbl->( msunlock() )
								jbl->( dbskip() )
							end
						endif
						//Deleta Dsiciplinas na tabela JC7
						if jc7->( dbseek( xfilial("JC7")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3] ) )
							while jc7->( !eof() .and. jc7_filial+jc7_codcur+jc7_perlet+jc7_habili == xfilial("JC7")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3] )
								if aVigentes[i,5] == jc7->jc7_discip
									reclock("jc7", .f.)
									jc7->( dbdelete() )
									jc7->( msunlock() )
								endif
								jc7->( dbskip() )
							end
						endif
					endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Efetuando validação de Grade para os Cursos Vigentes que³
					//³devem ter a mesma apagada. Só paga a Grade se houver    ³
					//³ocorrência da Disciplina no Curso Vigente.              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					nDelGr := A210VlDis(aVigentes[i,1],aVigentes[i,6],aVigentes[i,3],aVigentes[i,5]) //Período Letivo de Origem
					if nDelGr > 0
						if jbl->( dbseek( xfilial("JBL")+aVigentes[i,1]+aVigentes[i,6]+aVigentes[i,3] ) )
							while jbl->( !eof() .and. jbl_filial+jbl_codcur+jbl_perlet+jbl_habili == xfilial("JBL")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3] )
								IncProc("Excluindo a Grade de destino Curso "+jbl->jbl_codcur+"...")
								reclock("jbl", .f.)
								jbl->( dbdelete() )
								jbl->( msunlock() )
								jbl->( dbskip() )
							end
						endif
						//Deleta Dsiciplinas na tabela JC7 Atual
						if jc7->( dbseek( xfilial("JC7")+aVigentes[i,1]+aVigentes[i,6]+aVigentes[i,3] ) )
							while jc7->( !eof() .and. jc7_filial+jc7_codcur+jc7_perlet+jc7_habili == xfilial("JC7")+aVigentes[i,1]+aVigentes[i,7]+aVigentes[i,3] )
								if aVigentes[i,5] == jc7->jc7_discip
									reclock("jc7", .f.)
									jc7->( dbdelete() )
									jc7->( msunlock() )
								endif
								jc7->( dbskip() )
							end
						endif
					endif
				endif
			next i
			//Recria as Disciplinas (Curso Vigente) nos períodos alterados durante as transações de Grade Curricular do Curso Padrao
			for i := 1 to len(aDiscaCols)
				reclock("jas", .t.)
				jas->jas_codcur := aDiscaCols[i,1]
				jas->jas_perlet := aDiscaCols[i,2]
				jas->jas_coddis := aDiscaCols[i,3]
				jas->jas_carga 	:= aDiscaCols[i,4]
				jas->jas_habili := aDiscaCols[i,5]
				jas->jas_frqmin := aDiscaCols[i,6]
				jas->jas_memo1	:= aDiscaCols[i,7]
				jas->jas_amg_ 	:= aDiscaCols[i,8]
				jas->jas_qtdfat := aDiscaCols[i,9]
				jas->jas_tipo 	:= aDiscaCols[i,10]
				jas->jas_memo2	:= aDiscaCols[i,11]
				jas->jas_valor 	:= aDiscaCols[i,12]
				jas->jas_data1 	:= aDiscaCols[i,13]
				jas->jas_data2 	:= aDiscaCols[i,14]
				jas->jas_tipnot := aDiscaCols[i,15]
				jas->jas_escdia := aDiscaCols[i,16]
				jas->jas_qaulas := aDiscaCols[i,17]
				jas->jas_item   := aDiscaCols[i,18]
				jas->( msunlock() )
			next i
			lRet := .t.
		else
			lRet := .f.
		endif
	else
		lRet := .f.
	endif
EndIf	
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A210VlDis ºAutor  ³Denis D. Almeida    º Data ³  26/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua validação de exclusão de Grade de Aulas caso a Disci º±±
±±º          ³plina exista na mesma - Conforme Curso Vigente              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210VlDis(cCurso,cPerlet,cHabilitacao,cDisciplin)

local cQuery := ""
local cAlias := GetNextAlias()
local nCont  := 0

cQuery := " select  jbl.jbl_codcur, "
cQuery += "         jbl.jbl_perlet, "
cQuery += "         jbl.jbl_turma, "
cQuery += "         jbl.jbl_habili, "
cQuery += "         jbl.jbl_coddis "
cQuery += "    from "+RetSqlName("jbl")+" jbl "
cQuery += "   where jbl.jbl_filial='"+xfilial("JBL")+"' "
cQuery += "    and  jbl.d_e_l_e_t_<>'*' "
cQuery += "    and  jbl.jbl_codcur='"+cCurso+"' "
cQuery += "    and  jbl.jbl_perlet='"+cPerlet+"' "
cQuery += "    and  jbl.jbl_habili='"+cHabilitacao+"' "
cQuery += "    and  jbl.jbl_coddis='"+cDisciplin+"' "
cQuery += " group by "
cQuery += "         jbl.jbl_codcur, "
cQuery += "         jbl.jbl_perlet, "
cQuery += "         jbl.jbl_turma, "
cQuery += "         jbl.jbl_habili, "
cQuery += "         jbl.jbl_coddis "                              

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
(cAlias)->( dbEval( { || nCont++} ) )

Return nCont


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A210VlMod ºAutor  ³karen honda         º Data ³  21/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua validação do campo JAF_CODMOD de componente curricular±±
±±º          ³para não permitir selecionar modelo curricular indisponivel º±±
±±º           Chamada do campo SX3_VALID 								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210VlMod(cCodMod)

local cQuery := ""
local cAlias := GetNextAlias()
local lRet   := .F.

cQuery := " SELECT JHV.JHV_STATUS "
cQuery += " FROM "+RetSqlName("JHV")+" JHV "
cQuery += " WHERE JHV.JHV_FILIAL='"+xfilial("JHV")+"' "
cQuery += " AND  JHV.JHV_CODMOD='"+cCodMod+"' "
cQuery += " AND  JHV.D_E_L_E_T_<>'*' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
If (cAlias)->JHV_STATUS = "1" 
	lRet   := .T.
Else
   Aviso( STR0017,STR0102,{"OK"} )
	
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |A210WhenMoºAutor  ³karen honda         º Data ³  21/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua validacao de campos para permitir ou nao a alteracao º±±
±±º          ³do modelo curricular ou a disciplina.                       º±±
±±º          ³Verifica se existe apontamentos.                            º±±
±±º          ³Chamada do campo SX3_WHEN  								  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210WhenMo(cCurso, cVersao, cCampo)

local cQuery := ""
local cAlias := GetNextAlias()                     
local lRet   := .T.
local lTemApont := .F.
Local nPosComp  := 0
Local nPosDis	:= 0
Local nPosMod	:= 0
Local cComp     := ""
Local cCodDis   := ""
Local cCodMod   := ""

Default cCampo := ""

if cCampo == "JHZ_CODMOD" .or. cCampo == "JHZ_CODDIS" //When dos campos JHZ_CODMOD e JHZ_CODDIS
	
	nPosComp  	:= aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_COMP" } )
	nPosDis	  	:= aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_CODDIS" })
	nPosMod	  	:= aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_CODMOD" })
	cComp     	:= oGetComp:aCols[nComponente,nPosComp]
	cCodDis   	:= oGetComp:aCols[nComponente,nPosDis]
	cCodMod   	:= oGetComp:aCols[nComponente,nPosMod]
	
	//Se a funcao foi chamada do campo JHZ_CODDIS
	//Se nao havia disciplina informada ainda libera o campo para informar a disciplina
	if cCampo == "JHZ_CODDIS" .and. Empty(cCodDis)
		Return .T.
	endif

	//Se a funcao foi chamada do campo JHZ_CODMOD
	//Verifica se ainda nao existe Modelo informado para o componente
	if cCampo == "JHZ_CODMOD" .and. Empty(cCodMod)
		Return .T.
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existem apontamentos para as disciplinas ou atividades do componente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//Busca todas as disciplinas relacionadas ao curso de acordo com o modelo curricular
	cQuery := "SELECT JAY_PERLET, JAY_HABILI, JAY_CODDIS "
	cQuery += "  FROM "+RetSqlName("JAY")+" JAY "
	cQuery += " WHERE JAY_FILIAL = '"+xFilial("JAY")+"' "
	cQuery += "   AND JAY_CURSO = '"+cCurso+"' "
	cQuery += "   AND JAY_VERSAO = '"+cVersao+"' "
	cQuery += "   AND JAY_COMP = '"+cComp+"' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

	while (cAlias)->( !EoF() )
	    //Verifica se existe apontamentos para a disciplina
	    lTemApont := !AC210DelDi((cAlias)->JAY_CODDIS,(cAlias)->JAY_PERLET,(cAlias)->JAY_HABILI,cCurso,cVersao,.F.)
		
		if lTemApont
			(cAlias)->( dbCloseArea())
			dbSelectArea("JHZ")
			Aviso(STR0112, STR0113, {"Ok"})//"Alteração não permitida!"###"Existem apontamentos de notas/faltas para as disciplinas deste componente"
			Return .F.
		endif
	    
	    (cAlias)->( dbSkip() )
    end

    (cAlias)->( dbCloseArea())

    
	//Busca todas as atividades relacionadas ao curso de acordo com o modelo curricular
	cQuery := "SELECT JI2_PERLET, JI2_HABILI, JI2_CODGRP "
	cQuery += "  FROM "+RetSqlName("JI2")+" JI2 "
	cQuery += " WHERE JI2_FILIAL = '"+xFilial("JI2")+"' "
	cQuery += "   AND JI2_CURSO = '"+cCurso+"' "
	cQuery += "   AND JI2_VERSAO = '"+cVersao+"' "
	cQuery += "   AND JI2_COMP = '"+cComp+"' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

	while (cAlias)->( !EoF() )
		//Verifica se existe apontamentos de atividades
		lTemApont := !AC210DelAt(cComp,(cAlias)->JI2_PERLET,(cAlias)->JI2_HABILI,cCurso,cVersao,(cAlias)->JI2_CODGRP,.F.)
		
		if lTemApont
			(cAlias)->( dbCloseArea())
			Aviso(STR0112, STR0114, {"Ok"})//"Alteração não permitida!"###"Existem apontamentos de atividades para este componente"
			dbSelectArea("JHZ")
			Return .F.
		endif
	    
	    (cAlias)->( dbSkip() )
    end

    (cAlias)->( dbCloseArea())
   	dbSelectArea("JHZ")
    
	//Se a funcao foi chamada do campo JHZ_CODDIS
	if cCampo == "JHZ_CODDIS"
		//Faz a busca para verificar se o componente jah existe cadastrado na base
		//Caso exista, nao permite alterar. Entao devera excluir e incluir um novo Componente
		lRet := A210VerComp(cComp)
		if !lRet
			Aviso(STR0017, STR0115, {"Ok"})//"Atenção"###"Disciplina não pode ser alterada. Excluir esse componente e incluir um novo a seguir."
			Return lRet
		endif
	endif

endif

Return lRet
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210DELItModºAutor  ³Alberto Deviciente º Data ³ 15/Mar/07 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de exclusao de Item do Modelo Curricular da tabela  º±±
±±º          ³ JI1, qdo. todos os itens de determinada Folder estiverem   º±±
±±º          ³ excluidos.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ EXPN1 = Posicao do componente							  ³±±
±±³			 ³ EXPN2 = Posicao do periodo letivo						  ³±±
±±³			 ³ EXPL1 = Caso TRUE Sem Vinculo com pediodo letivo			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³ Gestão Educacional - Componentes Curriculares              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210DELItMod(nComp,nPeri,lSemVinc)
Local aAreaAnt 		:= GetArea()
Local cPerLet  		:= IIF(lSemVinc .and. nPeri==1,Space(TamSX3("JAY_PERLET")[1]),aCurricular[nComp,_PER,nPeri,_PERLET])
Local cHabili  		:= IIF(lSemVinc .and. nPeri==1,Space(TamSX3("JAY_HABILI")[1]),aCurricular[nComp,_PER,nPeri,_HABILI])
Local nPosComp 		:= aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_COMP" } ) 
Local lTemItemMod 	:= .F. //Qdo. for .T., indica que existe item cadastrado para o Item do modelo

dbSelectArea("JI1") //(Itens do componente)
dbSelectArea("JAY") //(Disciplinas X Cursos)
dbSelectArea("JI2") //(Curso X Atividades)
JI1->( dbSetOrder(1) ) //JI1_FILIAL+JI1_CURSO+JI1_VERSAO+JI1_PERLET+JI1_HABILI+JI1_COMP+JI1_ITEMOD
JAY->( dbSetOrder(5) ) //JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI+JAY_COMP+JAY_ITEMOD+JAY_CODDIS
JI2->( dbSetOrder(1) ) //JI2_FILIAL+JI2_CURSO+JI2_VERSAO+JI2_PERLET+JI2_HABILI+JI2_COMP+JI2_ITEMOD+JI2_CODGRP

if JI1->( dbSeek(xFilial("JI1")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+oGetComp:aCols[nComp,nPosComp]) )
	while JI1->( !EoF() .and. JI1_FILIAL+JI1_CURSO+JI1_VERSAO+JI1_PERLET+JI1_HABILI+JI1_COMP == xFilial("JI1")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+oGetComp:aCols[nComp,nPosComp] )
		
		lTemItemMod := .F.
		
		//Verifica se existe pelo menos um registro com o mesmo Item do Modelo Curricular na tabela JAY - (Disciplinas X Cursos)
		if JAY->( dbSeek(xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+oGetComp:aCols[nComp,nPosComp]+JI1->JI1_ITEMOD) )
			lTemItemMod := .T.
		endIf
		
		//Verifica se existe pelo menos um registro com o mesmo Item do Modelo Curricular na tabela JI2 - (Curso X Atividades)
		if JI2->( dbSeek(xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+oGetComp:aCols[nComp,nPosComp]+JI1->JI1_ITEMOD) )
			lTemItemMod := .T.
		endif
		
		if !lTemItemMod //Se nao encontrou nenhum registro cadastrado para o Item do Modelo
			RecLock("JI1",.F.)
			JI1->( dbDelete() )
			JI1->( MsUnlock() )
			
			//exclui do curso vigente (JI4) Item Curso Vigente X Componentes			          
			AC210GrMC( JAF->JAF_COD, JAF->JAF_VERSAO, cPerLet, cHabili, oGetComp:aCols[nComp,nPosComp],.f.,.T., .f.,.T.,JI1->JI1_ITEMOD)

		endif
		
		JI1->( dbSkip() )
	end
	
endif

RestArea(aAreaAnt)

Return
                                                 

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A210ConfMC | Autor ³ Karen Honda		       ³ Data ³ 15/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Confirmar a atualizacao da matriz curricular nos cursos        ³±±
±±³          ³ vigentes definidos para este curso e versao.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210ConfMC() 				   	        				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPL1 - Deve atualizar a grade de disciplinas nos cursos       ³±±
±±³          ³ vigentes.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A210ConfMC( lAtuGrade )

Local lRet		:= .F.
Local lSemVinc  := .F.          
Local nPeri		:= 0
Local nComp		:= 0    
Local cPerLet	:= ""
Local cHabili	:= "" 
Local nPUsado	:= 0          
Local nDel		:= 0
Local nY		:= 0
Local nDisA		:= 0 
Local nDelCp    := Len(oGetComp:aHeader)+1 
Local lDelDisc	:= .T.// Indica se a disciplina pode ser apagada, caso nao tenha nenhum apontamento de notas/faltas

Local nPosDis   := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_CODDIS"})
Local nPosAti   := Ascan(aSavaHeader[ATIVIDADE],{|x| Upper(Alltrim(x[2])) == "JI2_CODGRP"})   
Local nPosDisA  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_CODDIS"})      
Local nPosTipo  := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_TIPO"})
Local nPosComp  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_COMP" } )                         

Local nPosCHMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CARMAX"}) 
Local nPosCHMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CARMIN"}) 

Local nPosCRMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CREMAX"}) 
Local nPosCRMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CREMIN"}) 


lAtuGrade := .F.
                    
JAH->(DbSetOrder(4))  
lRet := ! JAH->( dbSeek( xFilial( "JAH" ) + JAF->JAF_COD + JAF->JAF_VERSAO ) )

If ! lRet
	
	For nComp:=1 to Len(oGetComp:aCols)
		
		aModelos := aClone(aCurricular[nComp,_MOD])
		
		If !lDelDisc
			Exit
		EndIf	
		
		lSemVinc  := .F.
	
		//Verifica se a linha esta deletada
		If !oGetComp:aCols[nComp,nDelCp]
			For nPeri:=1 to Len(aCurricular[nComp,_PER])
				//Verifica se a opção de disciplina sem vinculo por periodo letivo esta ativo.
				If nPeri==1 .and. aCurricular[nComp,_PER,nPeri,_OK] == hOK .AND. Empty(aCurricular[nComp,_PER,nPeri,_PERLET])
					lSemVinc  := .T.
				EndIF
			
				If aCurricular[nComp,_PER,nPeri,_OK] == hOK .OR. lSemVinc
				
					cPerLet  := IIF(lSemVinc .and. nPeri==1,Space( TamSX3("JHZ_PERLET")[1] ),aCurricular[nComp,_PER,nPeri,_PERLET])
					cHabili  := IIF(lSemVinc .and. nPeri==1,Space( TamSX3("JHZ_HABILI")[1] ),aCurricular[nComp,_PER,nPeri,_HABILI]) 
				
					If !lSemVinc .OR. (lSemVinc .AND. Empty(cPerlet))
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se houve alteracao na tabela JHZ 					     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("JHZ")
						dbSetOrder(1)
						If !dbSeek(xFilial("JHZ")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerlet+cHabili+oGetComp:aCols[nComp,1])
							//houve modificacao
							lAtuGrade := .T.
						EndIf
					EndIf

					For nDisA:=1 to Len(aCurricular[nComp,_DIS,nPeri])
						If !lDelDisc
							Exit						
						EndIf
					
						nPUsado      := IIF(lSemVinc,1,nPeri)
					     
						nDel := len(aCurricular[nComp,_DIS,nPUsado,nDisA,2,1])
					
						if aCurricular[nComp,_DIS,nPUsado,nDisA,2,1,nDel] //Se o item da Folder estiver deletado, atualiza a tabela
							// houve modificação
							lAtuGrade := .T.
						endif
						

						If aModelos[nDisA,2]=="1" //Disciplina
							
							For nY:=1 to Len(aCurricular[nComp,_DIS,nPUsado,nDisA,2])
								
								If !aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nDel] 
									
									If !Empty(aCurricular[nComp,_PER,nPUsado,_PERLET])
									
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Verifica se foi atualizada a tabela JAY	     ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
										DbSelectArea("JAY")
										JAY->( dbSetOrder(5) )
										If !DbSeek(xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+;
											cHabili+JHZ->JHZ_COMP+Substr(aModelos[nDisA,1],7,3)+;
											aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nPosDis])

											
											//TEVE ALTERACAO
											lAtuGrade := .T.

										ENDIF
									EndIf
								ELSE
									
									//TEVE DELECAO
									lAtuGrade := .T.
									
								EndIf
							Next nY
						ELSE
							For nY:=1 to Len(aCurricular[nComp,_DIS,nPUsado,nDisA,2])
									
								If !aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nDel]
									
									If !Empty(aCurricular[nComp,_PER,nPUsado,_PERLET])
									             
										If !Empty(aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nPosAti])
											//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
											//³Verifica se atualizou a tabela JI2		     ³
											//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											DbSelectArea("JI2")
											dbSetOrder(1)
											If !DbSeek(xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+;
												cHabili+oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3)+;
												If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti]))
											
												//TEVE ALTERACAO
												lAtuGrade := .T.
											
											ENDIF
										EndIf	
									ENDIF
								ELSE
									lDelDisc := AC210DelAt(oGetComp:aCols[nComp,nPosComp],cPerLet,cHabili,JAF->JAF_COD,JAF->JAF_VERSAO,If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti]))
									
									//TEVE DELEÇÃO
									lAtuGrade := .T.
									
								ENDIF
							Next nY
						ENDIF		
					Next nDisA
				endif	
			Next nPeri	
			
		ELSE
		    //verifica se pode remover componente, se nao houver apontamentos nas disciplinas
			For nPeri:=1 to Len(aCurricular[nComp,_PER])
				//Verifica se a opção de disciplina sem vinculo por periodo letivo esta ativo.
				If nPeri==1 .and. aCurricular[nComp,_PER,nPeri,_OK] == hOK
					lSemVinc  := .T.
				EndIF         

				If aCurricular[nComp,_PER,nPeri,_OK] == hOK .OR. lSemVinc
					cPerLet  := IIF(lSemVinc .and. nPeri==1,Space( TamSX3("JHZ_PERLET")[1] ),aCurricular[nComp,_PER,nPeri,_PERLET])
					cHabili  := IIF(lSemVinc .and. nPeri==1,Space( TamSX3("JHZ_HABILI")[1] ),aCurricular[nComp,_PER,nPeri,_HABILI]) 

				EndIF
				
				if Len(aCurricular[nComp,_DIS]) > 0 //Verifica se existe disciplinas informadas para este componente
					For nDisA:=1 to Len(aCurricular[nComp,_DIS,nPeri]) 
						If !lDelDisc
							Exit
						EndIf	
						nPUsado      := IIF(lSemVinc,1,nPeri)
						     
						nDel := len(aCurricular[nComp,_DIS,nPUsado,nDisA,2,1])
						
	
						If aModelos[nDisA,2]=="1" //Disciplina
								
							For nY:=1 to Len(aCurricular[nComp,_DIS,nPUsado,nDisA,2])
								If !lDelDisc
									Exit
								EndIf	
	
								If !Empty(aCurricular[nComp,_PER,nPeri,_PERLET])
									
									//Ativa o Check para garantir que o componente fique associado ao periodo letivo para que seja excluido corretamente
									aCurricular[nComp,_PER,nPeri,_OK] := hOK
									
									cPerLet := aCurricular[nComp,_PER,nPeri,_PERLET]
									cHabili := aCurricular[nComp,_PER,nPeri,_HABILI]
									
									DbSelectArea("JAY")
									JAY->( dbSetOrder(5) )
									If JAY->(DbSeek(xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+;
											cHabili+aCurricular[nComp,_COM]+Substr(aModelos[nDisA,1],7,3)+;
											aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nPosDis]))
	            
										lDelDisc := AC210DelDi(JAY->JAY_CODDIS,cPerLet,cHabili,JAF->JAF_COD,JAF->JAF_VERSAO)
									ELSE
										lDelDisc := AC210DelDi(aCurricular[nComp,_DIS,nPUsado,nDisA,2,nY,nPosDis],cPerLet,cHabili,JAF->JAF_COD,JAF->JAF_VERSAO)
									ENDIF
								EndIf
							Next nY
						ELSE
							For nY:=1 to Len(aCurricular[nComp,_DIS,nPUsado,nDisA,2])
								If !lDelDisc
									Exit
								EndIf	
				
								If !Empty(aCurricular[nComp,_PER,nPeri,_PERLET])

									//Ativa o Check para garantir que o componente fique associado ao periodo letivo para que seja excluido corretamente
									aCurricular[nComp,_PER,nPeri,_OK] := hOK
									
									cPerLet := aCurricular[nComp,_PER,nPeri,_PERLET]
									cHabili := aCurricular[nComp,_PER,nPeri,_HABILI]
										     
									If !Empty(aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti]) .or. !Empty(aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti])	
										DbSelectArea("JI2")
										dbSetOrder(1)
										If !DbSeek(xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+;
											cHabili+oGetComp:aCols[nComp,nPosComp]+Substr(aModelos[nDisA,1],7,3)+;
											If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti]))
	                        				// verificar se houve apontamento de atividades
	               							lDelDisc := AC210DelAt(oGetComp:aCols[nComp,nPosComp],cPerLet,cHabili,JAF->JAF_COD,JAF->JAF_VERSAO,If(lSemVinc,aCurricular[nComp,_DIS,1,nDisA,2,nY,nPosAti],aCurricular[nComp,_DIS,nPeri,nDisA,2,nY,nPosAti]))
	                        			
										ELSE
											
	                        				// verificar se houve apontamento de atividades
	               							lDelDisc := AC210DelAt(JI2->JI2_COMP,cPerLet,cHabili,JAF->JAF_COD,JAF->JAF_VERSAO,JI2->JI2_CODGRP)
									
										ENDIF
									EndIf	
	        					EndIf
							Next nY
						ENDIF		
					Next nDisA
				endif

			Next nPeri
			
			//TEVE DELECAO DE COMP
			lAtuGrade := .T.
			
		ENDIF
	Next nComp
	                    
	If lDelDisc
		If lAtuGrade 
			// (STR0017) : Atencao
			// (STR0018) : A grade de disciplinas dos cursos vigentes definidos com este curso e versão serão atualizados. Confirma ?
			lRet := MsgNoYes( STR0018, STR0017 )
		Else
			lREt := .T.	
		EndIf
	Else
		lRet:=lDelDisc
	EndIf	
	
EndIf

DbSelectArea("JAF")

Return( lRet )
                               
/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AC210GrMC   | Autor ³ karen honda           ³ Data ³ 11/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza componente curricular dos cursos vigentes a partir das³±±
±±³          ³ disciplinas alteradas no curso padrao.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC210GrMC() 				   	        				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPC1 - Curso Padrao                                           ³±±
±±³          ³ EXPC2 - Versao                                                 ³±±
±±³          ³ EXPC3 - Periodo Letivo                                         ³±±
±±³          ³ EXPC4 - Habilitacao                                            ³±±
±±³          ³ EXPA5 - Componente                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA210	        										      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AC210GrMC( cCurso, cVersao, cPerLet, cHabilitacao, cComp,lAtuJI3,lAtuJI4, lAtuJI5,lExclui,cItemod, cCodGrp)

Local lAtuJI6   := .F.   
Local cQuery	:= ""

Default lAtuJI3 := .F.
Default lAtuJI4 := .F.
Default lAtuJI5 := .F.
Default lExclui := .F.   
Default cItemod := Space(TamSx3("JI2_ITEMOD")[1])
Default cCodGrp := Space(TamSx3("JI2_CODGRP")[1])
                    
JI3->( dbSetOrder(1) ) //JI3_FILIAL+JI3_CODCUR+JI3_PERLET+JI3_HABILI+JI3_COMP
JI4->( dbSetOrder(1) ) //JI4_FILIAL+JI4_CODCUR+JI4_PERLET+JI4_HABILI+JI4_COMP+JI4_ITEMOD
JI5->( dbSetOrder(1) ) //JI5_FILIAL+JI5_CODCUR+JI5_PERLET+JI5_HABILI+JI5_COMP+JI5_ITEMOD+JI5_CODGRP
JBE->( dbSetOrder(1) ) //JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
JI6->( dbSetOrder(1) ) //JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP                                                                                                                        
              
// localiza todos os cursos vigentes do curso padrao
JAH->( dbSetOrder(4) )
JAH->( dbSeek( xFilial("JAH")+cCurso+cVersao ) )
while JAH->( !eof() .and. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+cCurso+cVersao )
	if jah->jah_status == "1"
		If lAtuJI3
			// Atualiza JI3
			If JHZ->( dbSeek(xFilial("JHZ")+cCurso+cVersao+cPerlet+cHabili+cComp) )  
				If JI3->( dbSeek(xFilial("JI3") + JAH->JAH_CODIGO + cPerlet + cHabili + cComp ) )
					Reclock("JI3",.F.)
					lAtuJI6 := .F.
				Else
					RecLock("JI3",.T.)
					JI3->JI3_FILIAL   := xFilial("JI3")
					JI3->JI3_CODCUR    := JAH->JAH_CODIGO
					JI3->JI3_PERLET   := cPerlet
					JI3->JI3_HABILI   := cHabili
					JI3->JI3_COMP     := cComp
					
					lAtuJI6 := .T.
				EndIf	              
			           
				JI3->JI3_DESC	:= JHZ->JHZ_DESC
				JI3->JI3_TIPO	:= JHZ->JHZ_TIPCOM
				JI3->JI3_TIPAPR	:= JHZ->JHZ_TIPAPR
				JI3->JI3_TIPREP	:= JHZ->JHZ_TIPREP		
				JI3->JI3_CODMOD	:= JHZ->JHZ_CODMOD
				JI3->( MsUnlock() )		
                                 
				If lAtuJI6       
					//localiza todos os alunos do curso vigente para gerar a JI6 do novo componente
					cQuery := " SELECT DISTINCT JBE_NUMRA, JBE_CODCUR FROM " + RetSqlName("JBE")  
					cQuery += " WHERE JBE_FILIAL = '" + xFilial("JBE") + "' AND "
					cQuery += " JBE_CODCUR = '" + JAH->JAH_CODIGO + "' AND "
					cQuery += " D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYJBE", .F., .F.)
					
					While QRYJBE->( !Eof() )   
						//verifica o periodo do aluno

						If JBE->(DbSeek(xFilial("JBE") + QRYJBE->JBE_NUMRA + JAH->JAH_CODIGO + cPerlet+cHabili))
							// se encontrou periodo, verifica se aluno esta ativo ou pre-matriculado neste periodo
							If (JBE->JBE_ATIVO = '1' .and. JBE->JBE_SITUAC = '2') .or. (JBE->JBE_ATIVO = '2' .and. JBE->JBE_SITUAC = '1')
								cSituac :=	'1' // Cursando
							Else
								cSituac := 'A' // A Cursar
							EndIf		
						Else 
							// se nao encontrou periodo, pq ainda não cursou o periodo
							cSituac := 'A' // A Cursar						
						EndIf	
						// verifica se esta cadastrado o componente na JI6 do aluno 
						IF JI6->(!DbSeek(xFilial("JI6")+ QRYJBE->JBE_NUMRA + JAH->JAH_CODIGO + cComp) )														
							RecLock("JI6", .T.)
							JI6->JI6_FILIAL := xFilial("JI6")
							JI6->JI6_NUMRA  := QRYJBE->JBE_NUMRA
							JI6->JI6_CODCUR := JAH->JAH_CODIGO
							JI6->JI6_COMP	:= cComp
							JI6->JI6_SITUAC := cSituac

							JI6->(MsUnLock())						
					
					    EndIf 
						QRYJBE->(DbSkip())
					EndDo					
					QRYJBE->(DbCloseArea())
				
				EndIf
			EndIf
		EndIf
	
		If lAtuJI4
			//Atualiza JI4
			JI1->( dbSeek(xFilial("JI1")+cCurso+cVersao+cPerlet+cHabili+cComp+cItemod) )                                                                           
			While JI1->(JI1_FILIAL+JI1_CURSO+JI1_VERSAO+JI1_PERLET+JI1_HABILI+JI1_COMP+JI1_ITEMOD) == xFilial("JI1")+cCurso+cVersao+cPerlet+cHabili+cComp+cItemod						
	    		If !lExclui                    
			
					If JI4->( DbSeek(xFilial("JI4") + JAH->JAH_CODIGO + cPerlet +cHabili+cComp + JI1->JI1_ITEMOD ) )
						Reclock("JI4",.f.)
					Else
						Reclock("JI4",.T.)
						JI4->JI4_FILIAL   := xFilial("JI4")
						JI4->JI4_CODCUR   := JAH->JAH_CODIGO
						JI4->JI4_PERLET   := cPerlet
						JI4->JI4_HABILI   := cHabili
						JI4->JI4_COMP     := cComp
						JI4->JI4_ITEMOD   := JI1->JI1_ITEMOD
	
	    			EndIf 
					JI4->JI4_CARMIN  := JI1->JI1_CARMIN
					JI4->JI4_CARMAX  := JI1->JI1_CARMAX
					JI4->JI4_CREMIN  := JI1->JI1_CREMIN
					JI4->JI4_CREMAX  := JI1->JI1_CREMAX
        	
					JI4->(MsUnlock())
        	    EndIf

				JI1->( DBSkip() )
			EndDo
			If lExclui
				If JI4->( DbSeek(xFilial("JI4") + JAH->JAH_CODIGO + cPerlet +cHabili+cComp + cItemod ))
					Reclock("JI4",.f.)
					JI4->(DBDelete())
					JI4->( MSUnlock() ) 
			
				EndIf
			EndIf
		EndIf
			                            
		//Atualiza JI5                                                              
		If lAtuJI5
			JI2->(DbSeek(xFilial("JI2") + cCurso + cVersao + cPerlet + cHabili + cComp + cItemod + cCodGrp))
			While JI2->(JI2_FILIAL+JI2_CURSO+JI2_VERSAO+JI2_PERLET+JI2_HABILI+JI2_COMP+JI2_ITEMOD+JI2_CODGRP) == xFilial("JI2")+cCurso+cVersao+cPerlet+cHabili+cComp+cItemod + cCodGrp									
				IF !lExclui			
					If JI5->( DbSeek(xFilial("JI5") + JAH->JAH_CODIGO + cPerlet +cHabili+cComp + JI2->JI2_ITEMOD + JI2->JI2_CODGRP) )
						Reclock("JI5",.f.)
					Else
						Reclock("JI5",.T.)
						JI5->JI5_FILIAL   := xFilial("JI5")
						JI5->JI5_CODCUR   := JAH->JAH_CODIGO
						JI5->JI5_PERLET   := cPerLet
						JI5->JI5_HABILI   := cHabili
						JI5->JI5_COMP     := cComp
						JI5->JI5_ITEMOD   := JI2->JI2_ITEMOD
				
					EndIf          
					JI5->JI5_CODGRP	:= JI2->JI2_CODGRP    
					JI5->JI5_CARGA  := JI2->JI2_CARGA
					JI5->JI5_CREDIT	:= JI2->JI2_CREDIT
					JI5->( MSUnlock() )
			
				EndIf
				JI2->( DBSkip() )
        	EndDo
			If lExclui
				If JI5->( DbSeek(xFilial("JI5") + JAH->JAH_CODIGO + cPerlet +cHabili+cComp + cItemod + cCodGrp) )
					Reclock("JI5",.f.)
					JI5->(DBDelete())
					JI5->( MSUnlock() ) 
					
				EndIf
			Endif			

		EndIf
    ENDIF
	JAH->( dbSkip() )
end

                       
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210AltMCºAutor  ³Karen Honda         º Data ³  16/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Nas alterações de periodos letivos no Curso Padrao é efetuada±±
±±º          ³a exclusao da disciplina no periodo atual(JAY) e replicada  º±±
±±º          ³para Matriz curricular dos Cursos Vigentes que tenham versoes º±±
±±º          ³ identicas a indicada 									  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±Parâmetros : aGradeJAY: Array contendo as disciplinas gravadas na JAY	  ¼±±
±±			   cCursoPdr: Código do curso padrão				  		  ¼±±
±±			   cVersaoAt: Versão do Curso								  ¼±±
±±			   aDisJay	: Array com as disciplinas cadastradas na tela 	  ¼±±	
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210AltMC( cCursoPdr, cVersaoAt, cPerLet, cHabilitacao, cComp,cItemod,cDisJay,lExclui ) 

local lRet 	      := .t.
Local lFound	  := .F.	
Local lDelJas	  := .F.

jah->( dbsetorder(4) )
jar->( dbsetorder(1) )//Períodos Letivos Vigente
jas->( dbsetorder(2) )//Grade Curso Vigente //JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_CODDIS                                                                                                          
jbl->( dbsetorder(1) )//Grade de Aulas - Disciplinas
jbr->( dbsetorder(1) )//Notas
jdb->( dbsetorder(1) )//Atividades
jcg->( dbsetorder(1) )//Faltas
jay->( dbsetorder(5) )//Grade do Curso Padrao JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI+JAY_COMP+JAY_ITEMOD+JAY_CODDIS
jc7->( dbsetorder(2) )//Grade JC7  //JC7_FILIAL+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL                                                     

                                                                   
//posiciona na disciplina do curso padrao JAY                                         

JAY->(DBSeek(xFilial("JAY")+ cCursoPdr + cVersaoAt + cPerLet + cHabilitacao + cComp + cItemod + cDisJay ))
                                         
                                         
JAH->( dbSetOrder(4) )
JAH->( dbSeek( xFilial("JAH")+cCursoPdr + cVersaoAt ) )
while JAH->( !eof() .and. JAH_FILIAL+JAH_CURSO+JAH_VERSAO == xFilial("JAH")+cCursoPdr + cVersaoAt )
	if jah->jah_status == "1"
		If !lExclui
			if jas->( dbseek( xfilial("JAS")+JAH->JAH_CODIGO+cPerlet+cHabilitacao + cDisJay) )
				if !jbr->( dbseek( xfilial("JBR")+jas->jas_codcur+jas->jas_perlet+jas->jas_habili ) ) .and.;
				!jdb->( dbseek( xfilial("JDB")+jas->jas_codcur+jas->jas_perlet+jas->jas_habili ) ) .and.;
		    	!jcg->( dbseek( xfilial("JCG")+jas->jas_codcur+jas->jas_perlet+jas->jas_habili ) )
		       
		    		// verifica se jay_comp = jas_comp, jay_itemod = jas_itemmod
					reclock("JAS", .F.)					
					jas->jas_carga 	:= JAY->JAY_CARGA
					jas->jas_qtdfat := JAY->JAY_QTDFAT
					jas->jas_tipo 	:= JAY->JAY_TIPO
					jas->jas_valor 	:= JAY->JAY_VALOR
					jas->jas_item   := JAY->JAY_ITEM
					JAS->JAS_COMP	:= JAY->JAY_COMP
					JAS->JAS_ITEMOD	:= JAY->JAY_ITEMOD
               		JAS->(MsUnlock())

				EndIf	

			Else
			
				// adiciona disciplina
				reclock("JAS", .t.) 
				JAS->JAS_FILIAL := xFilial("JAS")
				jas->jas_codcur := JAH->JAH_CODIGO
				jas->jas_perlet := cPerlet
				jas->jas_coddis := JAY->JAY_CODDIS
				jas->jas_carga 	:= JAY->JAY_CARGA
				jas->jas_habili := cHabilitacao
				jas->jas_qtdfat := JAY->JAY_QTDFAT
				jas->jas_tipo 	:= JAY->JAY_TIPO
				jas->jas_valor 	:= JAY->JAY_VALOR
				jas->jas_item   := JAY->JAY_ITEM
				JAS->JAS_COMP	:= JAY->JAY_COMP
				JAS->JAS_ITEMOD	:= JAY->JAY_ITEMOD   
				
				JAS->JAS_TIPNOT	:= &(Posicione( "SX3", 2, "JAS_TIPNOT", "X3_RELACAO" ))
				JAS->JAS_ESCDIA	:= &(Posicione( "SX3", 2, "JAS_ESCDIA", "X3_RELACAO" ))
				JAS->JAS_PESO	:= JAY->JAY_PESO
				JAS->JAS_CREDIT	:= JAY->JAY_CREDIT
				
				If !Empty( JAY->JAY_MEMO1 )
					JAS->( MSMM(,TamSx3("JAS_CONTEUD")[1],,JAY->( MSMM( JAY_MEMO1 ) ),1,,,"JAS","JAS_MEMO1") )
				EndIf
				If !Empty( JAY->JAY_MEMO2 )
					If JAS->( DbSeek( xFilial("JAS")+JAH->JAH_CODIGO+cPerlet+cHabilitacao+cDisJay) )
						JAS->( MSMM(,TamSx3("JAS_BIBLIO")[1],,JAY->( MSMM( JAY_MEMO2 ) ),1,,,"JAS","JAS_MEMO2") )
					EndIf
				EndIf
			
				jas->( msunlock() )
				
			EndIf			
        Else
        	lDelJas := .T.
        EndIf
                          
    	If lDelJas                                                                 
    		lFound := jas->( dbseek( xfilial("JAS")+JAH->JAH_CODIGO+cPerlet+cHabilitacao + cDisJay) )
    		If !lFound                  
    			// se não localizou a disciplina, tenta localizar por componente	
				JAS->( DBSetOrder(6) )  //JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_COMP+JAS_ITEMOD+JAS_CODDIS                                                                                      
    			lFound := JAS->( DBSeek( xfilial("JAS")+JAH->JAH_CODIGO+cPerlet+cHabilitacao + JAY->JAY_COMP + JAY->JAY_ITEMOD ) )			
 			EndIf   
    	    
    		If lFound
				if !jbr->( dbseek( xfilial("JBR")+jas->jas_codcur+jas->jas_perlet+jas->jas_habili ) ) .and.;
				!jdb->( dbseek( xfilial("JDB")+jas->jas_codcur+jas->jas_perlet+jas->jas_habili ) ) .and.;
		    	!jcg->( dbseek( xfilial("JCG")+jas->jas_codcur+jas->jas_perlet+jas->jas_habili ) )
    		
					// se disciplina mudou, deletar JBL, JC7   
					if jbl->( dbseek( xfilial("JBL")+ JAH->JAH_CODIGO + cPerlet + cHabilitacao ) )
						while jbl->( !eof() .and. jbl_filial+jbl_codcur+jbl_perlet+jbl_habili == xfilial("JBL")+ JAH->JAH_CODIGO + cPerlet + cHabilitacao )
							IncProc("Excluindo a Grade de origem Curso "+jbl->jbl_codcur+"...")
							If JBL->JBL_CODDIS == JAS->JAS_CODDIS
							
								reclock("JBL", .f.)
								jbl->( dbdelete() )
								jbl->( msunlock() )
							EndIf	
							jbl->( dbskip() )
						end
					endif

					//Deleta Disciplinas na tabela JC7
					if JC7->( dbseek( xfilial("JC7")+ JAH->JAH_CODIGO + cPerlet + cHabilitacao ) )
						while JC7->( !eof() .and. JC7_filial+JC7_codcur+JC7_perlet+JC7_habili == xfilial("JC7") + JAH->JAH_CODIGO + cPerlet + cHabilitacao )
							if JAS->JAS_CODDIS == JC7->JC7_DISCIP
								reclock("JC7", .f.)
								JC7->( dbdelete() )
								JC7->( msunlock() )
							endif
							JC7->( dbskip() )
						end
					endif
			    
					//deleta disciplina da JAS
					
					reclock("JAS", .F.)
					JAS->( dbdelete() )
					JAS->( msunlock() )
				EndIf	
			EndIf	
        EndIf
	Endif
	JAH->( DBSkip() )
EndDo

Return lRet
          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC210DelAtºAutor  ³Karen Honda      º Data ³  21/05/07      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao da exclusao de atividades do componente curricularº±±
±±º          ³Bloqueia exclusao de atividades que ja tenham apontamentos  º±±
±±º          ³nos cursos vigentes.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³EXPC1 - Codigo da atividade                                 º±±
±±ºParametros³EXPC2 - Periodo letivo                                	  º±±
±±ºParametros³EXPC3 - Habilitacao                                 		  º±±
±±ºParametros³EXPC4 - Curso padrao                                		  º±±
±±ºParametros³EXPC5 - Versao do curso padrao                              º±±
±±ºParametros³EXPC6 - Grupo de atividades                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC210DelAt(cComp,cPerLet,cHabili,cCurPad,cVersao,cGrupo,lMsg)
Local lRet		   := .T.                       
Local cQuery	   := ""	

Default lMsg := .T.

JII->( dbSetORder(1) )  //JII_FILIAL+JII_NUMRA+JII_CODCUR+JII_PERLET+JII_HABILI+JII_TURMA+JII_COMP+JII_CODGRP+JII_ATIVID                                                                  
JAH->( dbSetOrder(4) )	//JAH_FILIAL+JAH_CURSO+JAH_VERSAO

JAH->( dbSeek( xFilial("JAH")+cCurPad+cVersao ) )
while lRet .and. JAH->( !eof() ) .And. JAH->( JAH_FILIAL+JAH_CURSO+JAH_VERSAO ) == xFilial("JAH")+cCurPad+cVersao
	cQuery := " SELECT JII_NUMRA FROM " + RetSQLName("JII")
	cQuery += " WHERE JII_FILIAL = '" + xFilial("JII") + "' AND "
	cQuery += " JII_CODCUR = '" + JAH->JAH_CODIGO + "' AND "
	cQuery += " JII_PERLET = '" + cPerLet + "' AND "
	cQuery += " JII_HABILI = '" + cHabili + "' AND "
	cQuery += " JII_COMP   = '" + cComp + "' AND "
	cQuery += " JII_CODGRP = '" + cGrupo + "' AND "
	cQuery += " D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYJII", .F., .F.)

	If QRYJII->( !Eof() )	
		if lMsg //Exibe Mensagem?
			Aviso( STR0021, STR0103 + Posicione("JHX",1,xFilial("JHX")+cGrupo,"JHX_DESC"), {"Ok"} )	//"Já existe apontamento de atividades cadastrado para o grupo: "
		endif
		lRet := .F.
	endif    
	QRYJII->( dbCloseArea() )
	JAH->( dbSkip() )
end

Return lRet          


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A210NewVePºAutor  ³Denis D. Almeida    º Data ³  18/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica qual será a próxima versão relacionada ao Curso    º±±
±±º          ³Padrão                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A210NewVeP()

local cVersao := ""
local cQuery  := ""
local cAlias1 := GetNextAlias()      
local nCont   := 0

cQuery := " select max(jaf.jaf_versao) versao "
cQuery += "    from "+retsqlname("jaf")+" jaf "
cQuery += "   where jaf.jaf_filial = '"+xfilial("JAF")+"' "
cQuery += "     and jaf.d_e_l_e_t_ = ' ' "
cQuery += "     and jaf.jaf_cod = '"+m->jaf_cod+"' "
cQuery := ChangeQuery( cQuery )  
if Select(cAlias1) > 0  
	(cAlias1)->( dbCloseArea() )
endif
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias1, .F., .F. )        
(cAlias1)->( dbEval( { || nCont++} ) )
(cAlias1)->( dbGoTop() )

if nCont > 0
	cVersao := StrZero(val((cAlias1)->versao)+1,3)
else                                        
	cVersao := "001"
endif

return cVersao   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ADesVerAntºAutor  ³Denis D. Almeida    º Data ³  18/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Desativa versoes anteriores de Curso Padrão sem levar em    º±±
±±º          ³consideração a seleção efetuada no mBrowse                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ADesVerAnt(cCodCur,lNVer)
      
local lRet := .t.

if lNVer
	jaf->( dbsetorder(1) )
	jaf->( dbseek( xfilial("JAF")+cCodCur ) )
	
	while JAF->( !eof()) .And. JAF->( JAF_FILIAL + JAF_COD ) == (xfilial("JAF") + cCodCur )
		if jaf->jaf_ativo == "1" .and. jaf->jaf_versao != cVerCurAtu //Versões que ainda encontram-se Ativas
			reclock("jaf", .f.)
			jaf->jaf_ativo := "2"
			jaf->( MsUnlock() )
		endif
		jaf->( dbskip() )
	end
endif

return lRet	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma |A210IteCompºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela de manutencao dos itens do componente                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A210IteComp(nReg)
Local oDlg
Local nOpca     := 0
Local nPosComp  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_COMP" } )
Local nPosDis   := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_CODDIS" } )
Local nPosDes   := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_DESC" } )
Local nPosMod	:= aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_CODMOD" } )
Local cComp     := oGetComp:aCols[nComponente,nPosComp]
Local cCodDis   := oGetComp:aCols[nComponente,nPosDis]
Local cDesDis   := oGetComp:aCols[nComponente,nPosDes]
Local cCodMod   := oGetComp:aCols[nComponente,nPosMod]
Local cPerLet  	:= ""
Local nX 		:= 0
Local nY 		:= 0
Local nDisA 	:= 0
Local nPeri 	:= 0
Local nComp 	:= 0
Local nPosLet   := 0
Local cTitMod 	:= ""
Local cTeclas 	:= ""
Local aRetDis 	:= {}
Local aTitDis 	:= {}
Local aPagDis 	:= {}
Local lSemVinc	:= .F.
Local lTemAssoc	:= .F.
Local nTamCmp 	:= 10
Local lRet      := .T.

//Verifica se a Disciplina do componente foi informada
if Empty(cCodDis)
	MsgAlert(STR0108+cComp+".") //"É obrigatório informar o campo Disciplina para o componente curricular "###"."
	Return .F.
endif

//Verifica se o Modelo Curricular do componente foi informada
if Empty(cCodMod)
	MsgAlert(STR0109+cComp+".") //"É obrigatório informar o Modelo Curricular para o componente "###"."
	Return .F.
endif

aModelos 	:= {}
aObjetos    := {{},{}}
nDisAti     := 1
aColsItens  := {}

if aCurricular[nComponente,_PER,nPeriodo][1]==hOk //Verifica se o periodo letivo em foco estah associado ao componente
	lTemAssoc := .T.
	cPerLet := aCurricular[nComponente,_PER,nPeriodo][2]
endif

if lTemAssoc
	if Empty(cPerLet)
		cPerLet := STR0068 //"sem associacao a periodo letivo"
	endif
else
	MsgAlert(STR0116+cComp+".") //"O período letivo selecionado não está associado ao componente "###"."
	Return .F.
endif

//Copia os dados do componente selecionado
aColsItens := aClone(aCurricular[nComponente])

//Carrega a estrutura do Modelo Curricular
aModelos := A210Modelo(cCodMod, .T., @aRetDis, @aTitDis, @aPagDis, .T.)

if Empty(aModelos)
	Return .F.
endif


DEFINE MSDIALOG oDlg TITLE STR0117 FROM 00,00 TO aSize[4],aSize[5] PIXEL  //"Manutenção dos Itens do Componente"
@ 12,00 TO 42,440 LABEL "" OF oDlg PIXEL

@ 018,002 SAY STR0118 SIZE  50,07 OF oDlg PIXEL //"Componente"
@ 016,034 MSGET cComp      SIZE  15,09 OF oDlg PIXEL WHEN .F.

@ 018,071 SAY STR0119 SIZE  50,07 OF oDlg PIXEL //"Discip."
@ 016,089 MSGET cCodDis SIZE  55,09 OF oDlg PIXEL WHEN .F.
@ 016,145 MSGET cDesDis SIZE 282,09 OF oDlg PIXEL WHEN .F.

if cPerLet == STR0068 //"sem associacao a periodo letivo"
	nTamCmp := 100 //Se for "sem associacao a periodo letivo", entao o tamanho do campo serah 100.
endif

@ 032,002 SAY STR0064 SIZE 60,07 OF oDlg PIXEL //"Periodo Letivo"
@ 029,040 MSGET cPerLet SIZE  nTamCmp,09 OF oDlg PIXEL WHEN .F.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os vetores com os Laboratorios utilizados nas Operacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY:=1 to Len(aRetDis)
	AADD(aTitDis,OemToAnsi(aRetDis[nY,1]))
	AADD(aPagDis,aRetDis[nY,2])
Next nY

//Monta as Folders
oFolder:= TFolder():New(42,0,aTitDis,aPagDis,oDlg,,,,.T.,.T.,aSize[3],88)  
oFolder:bSetOption:={|nPosN|nDisAnt:=nDisAti,nDisAti:=nPosN,A210SavFol(nComponente,nPeriodo,nDisAnt,"2|3"),A210AtuEnc()}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Enchoice com os tipos de Controle.  				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nY:=1 to Len(aRetDis)

	RegToMemory("JI1")  
	aTela := {}
	aGets := {} 
	Aeval(aCpoEnc[1],{|x,y|M->&(aCpoEnc[1,y]):=aColsItens[_DIS,nPeriodo,nDisAti,1,y]})
	oEnc:=MsMGet():New("JI1",nReg,3,,,,,{1,1,28,50},aCpoEnc[1],3,,,,oFolder:aDialogs[nY],,.T.,,,,,,,.T.)
	aGetDis := aClone(aGets)
	aTelDis := aClone(aTela)
	oEnc:oBox:Align := CONTROL_ALIGN_TOP
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definicao da GetDados do Componete	     				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oGet := MsNewGetDados():New(1,2,48,382,GD_INSERT+GD_DELETE+GD_UPDATE,"ALLWAYSTRUE","ALLWAYSTRUE","",,,,,,,oFolder:aDialogs[nY];
	,IIF(aRetDis[nY,3]=="1",aSavaHeader[DISCIPLINA],aSavaHeader[ATIVIDADE]),aColsItens[_DIS,nPeriodo,nY,2])
	oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Regravar campos obrigatorio no aInfo devido a problema na Lib    |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	A210InfObr(oGet)		

	AADD(aObjetos[1],oEnc)
	AADD(aObjetos[2],oGet)

Next nY   

//Verifica bloqueio dos campos da Enchoice
lCarMin 	:= (aModelos[nDisAti,4]$"24")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCarMax		:= (aModelos[nDisAti,4]$"34")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCreMin 	:= (aModelos[nDisAti,5]$"24")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCreMax		:= (aModelos[nDisAti,5]$"34")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| A210SavFol(nComponente,nPeriodo,nDisAti,"2|3"), If(AC210VlFold(),(nOpca := 1,oDlg:End()),nOpca := 0)},{||oDlg:End()})

if nOpca ==1
	//Grava as informacoes digitadas na Folders para o Array aCurricular
	A210GrvItens()
	lRet := .T. //Confirmou a tela [botao OK]
else
	lRet := .F. //Cancelou a tela [botao CANCELA]
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |A210AtuEncºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza Enchoices das folders                             º±±
±±º          ³ Bloqueia/Desbloqueia campos para edicao                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210AtuEnc()

//Atualiza os dados dos campos da Enchoice
Aeval(aCpoEnc[1],{|x,y|M->&(aCpoEnc[1,y]) := aColsItens[_DIS,nPeriodo,nDisATi,1,y]}) 

//Verifica bloqueio dos campos da Enchoice
lCarMin 	:= (aModelos[nDisAti,4]$"24")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCarMax		:= (aModelos[nDisAti,4]$"34")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCreMin 	:= (aModelos[nDisAti,5]$"24")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS
lCreMax		:= (aModelos[nDisAti,5]$"34")	//1=NAO CONTROLA;2=CONTROLA MINIMO;3=CONTROLA MAXIMO;4=CONTROLA AMBOS

aOBJETOS[1,nDisAti]:SetFocus()
aOBJETOS[1,nDisAti]:EnchRefreshAll()
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |A210SavFolºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao utilizada para salvar os dados das folders para a   º±±
±±º          ³ array aColsItens durante a navegação da tela.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210SavFol(nComp,nPeri,nFolderAnt,cOpcSav)
Local nW  := 0

If "1" $ cOpcSav
	//Salva os Dados do Componente Anterior
	aColsItens[_PER] := aClone(aPeriodos)
EndIf 

//Salva aCols da Folder as Disciplinas ou Atividades
If "2" $ cOpcSav
	aColsItens[_DIS,nPeri,nFolderAnt,2] := aClone(aOBJETOS[2,nFolderAnt]:aCols)
EndIf

//Salva Enchoice
If "3" $ cOpcSav
	//Salva Enchoice com os controles
	Aeval(aCpoEnc[1],{|x,y|aColsItens[_DIS,nPeri,nFolderAnt,1,y] := M->&(aCpoEnc[1,y])}) 
	
	//Atualiza o array aColsItens com os valores digitados na Enchoice
	for nW:=1 to len(aCpoEnc[1])
		aColsItens[_DIS,nPeri,nFolderAntAnt,1,nW] := &("M->" + aCpoEnc[1,nW])
	next nW

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma|A210GrvItensºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava no Array aCurricular os dados informados nos Folders  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A210GrvItens()
Local aAux 	:= {}
Local nX 	:= 0
Local nY 	:= 0

for nX:=1 to len(aColsItens[_DIS,nPeriodo])
	aAux := {}
	for nY:=1 to Len(aColsItens[_DIS,nPeriodo,nX,2])
		aAdd(aAux, aClone(aColsItens[_DIS,nPeriodo,nX,2,nY]))
	next nY
	aColsItens[_DIS,nPeriodo,nX,2] := aClone(aAux)
next nX

aCurricular[nComponente] := aClone(aColsItens)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |A210ModeloºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega o Modelo Curricular                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A210Modelo(cMod, lMontFold, aRetDis, aTitDis, aPagDis, lBloq)
Local aRet 		:= {}
Local nPosLet 	:= 0
Local cTeclas 	:= ""
Local cTitMod 	:= ""

Default lMontFold := .F.
Default lBloq 	  := .F. //Indica se bloqueia ou nao o registro para alteracao

dbSelectArea("JHV")
JHV->( dbSetOrder(1) )
If dbSeek(xFilial("JHV")+cMod)
	if lBloq // bloqueia o registro

		
		/*if !SoftLock("JHV")
			Return aRet
		endif*/
	endif
	
	If JHV->JHV_STATUS == "1"		
		dbSelectArea("JHW")
		dbSetOrder(1)
		If dbSeek(xFilial("JHW")+JHV->JHV_CODMOD)
			While JHW->(!EOF()) .and. JHW->JHW_FILIAL+JHW->JHW_CODMOD == xFilial("JHW")+JHV->JHV_CODMOD	
				if lMontFold
					cTitMod := AllTrim(JHW_DESC)
					For nPosLet := 1 to Len(cTitMod)
						If At("&",cTitMod) == 0
							If At(SubStr(cTitMod,nPosLet,1),cTeclas) == 0
								cTeclas += SubStr(cTitMod,nPosLet,1)
								cTitMod := Stuff(cTitMod,nPosLet,0,"&")
							EndIf
						EndIf
					Next nPosLet
					Aadd(aRetDis,{cTitMod,Upper(AllTrim(JHW_DESC)),JHW_TPCONT})
				endif
				AADD(aRet,{JHW->JHW_CODMOD+JHW->JHW_ITEMOD,JHW->JHW_TPCONT,Alltrim(JHW->JHW_DESC),JHW->JHW_CARGA,JHW->JHW_CREDIT})
				JHW->(dbSkip())
			EndDo		       
		EndIf	
	EndIf
EndIf    

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  AC210VlFoldºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica integridade dos dados digitados nos Folders        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC210VlFold()
Local lRet := .T.
Local nPeri       := 0
Local nDisA       := 0
Local nY          := 0  
Local nX          := 0  
Local nDel        := 0             
Local nDelComp    := Len(oGetComp:aHeader)+1
Local lEncOK      := .T.
Local lGetOk      := .T.
Local lDisAti     := .T.    
Local nQtdDis     := 0
Local cDisciplina := ""
Local cDiscip     := ""

Local nPosDis   := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_CODDIS"})
Local nPosAti   := Ascan(aSavaHeader[ATIVIDADE],{|x| Upper(Alltrim(x[2])) == "JI2_CODGRP"})   
Local nPosDisA  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_CODDIS"})      
Local nPosTipo  := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_TIPO"})

Local nPosCHMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CARMAX"}) 
Local nPosCHMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CARMIN"}) 

Local nPosCRMax := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CREMAX"}) 
Local nPosCRMin := Ascan(aCpoEnc[1],{|x|AllTrim(x)=="JI1_CREMIN"}) 

Local nPosMax 	:= 0
Local nPosMin 	:= 0                            
Local nPosMod	:= 0                                
Local cMensa	:= ""				//Mensagem de Alerta que será exibida ao operador
Local nCompVLD	:= 0				// Codigo do Componente que sera validado no Tudo OK
Local lDelAllItens:= .F.
Local lTemApont := .F.
Local cComp		:= aColsItens[_COM]
Local cPerLet 	:= aColsItens[_PER,nPeriodo,_PERLET]
Local cHabili 	:= aColsItens[_PER,nPeriodo,_HABILI]
Local cGrpAtiv  := ""
Local lNoItens  := .F. //variavel indica se existem disciplinas cadastradas para o item do modelo
Local lDisUnica := .F.

aModelos := aClone(aColsItens[_MOD])

For nDisA:=1 to Len(aColsItens[_DIS,nPeriodo])
	lEncOk := .F.
	lGetOk := .F.
	lNoItens := .F.
	
	nDel := Len(aOBJETOS[2,nDisA]:aHeader)+1
	
	If aModelos[nDisA,2]=="1" //Disciplina

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega variáveis para validar cargas horárias digitadas CR ou CH     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aModelos[nDisA,4] <> "1"	//Se for <> de (1 = Não controla por carga horaria) significa que controla por crédito
			nPosMin := nPosCHMin
			nPosMax := nPosCHMax
			nPosMod := 4
		Else
			nPosMin := nPosCRMin
			nPosMax := nPosCRMax 
			nPosMod := 5
		EndIf	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificação dos dados da Enchoice			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If len(aColsItens[_DIS,nPeriodo,nDisA,2]) == 1 //Se possuir apenas uma disciplina cadastrada para o item do modelo
			if Empty(aColsItens[_DIS,nPeriodo,nDisA,2,1,1]) .or. aColsItens[_DIS,nPeriodo,nDisA,2,1,nDel]
				lNoItens := .T. //Indica que nao existem disciplinas cadastradas para o item do modelo
			endif
		Endif
		
		If aModelos[nDisA,nPosMod]=="2" 		//2=CONTROLA MINIMO
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin]) .or. lNoItens
				if lNoItens
					aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin] := 0
				endif
				lEncOk := .T.
			Else
				cMensa := STR0073 + aModelos[nDisA,3] + STR0074 //"O preenchimento das cargas horarios do modelo de disciplina "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		ElseIf aModelos[nDisA,nPosMod]=="3" 	//3=CONTROLA MAXIMO
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax]) .or. lNoItens
				if lNoItens
					aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax] := 0
				endif
				lEncOk := .T.
			Else
				cMensa := STR0073 + aModelos[nDisA,3] + STR0074 //"O preenchimento das cargas horarios do modelo de disciplina "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		ElseIf aModelos[nDisA,nPosMod]=="4" 	//4=CONTROLA AMBOS												
			If (!Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax]) .AND. ;
				!Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin])) .or. lNoItens
				if lNoItens
					aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax] := 0
					aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin] := 0
				endif
				lEncOk := .T.
			ElseIf !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax]) .OR. ;
				   !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin])
				cMensa := STR0073 + aModelos[nDisA,3] + STR0074 //"O preenchimento das cargas horarios do modelo de disciplina "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		Else							//1=NAO CONTROLA
			lEncOk := .T.						
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificação dos dados da aCols.			 	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		lDelAllItens := .T.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Consistindo campos da getdados 			 	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY:=1 to Len(aColsItens[_DIS,nPeriodo,nDisA,2])
			If !aColsItens[_DIS,nPeriodo,nDisA,2,nY,nDel]
				lDelAllItens := .F.
				If !Empty(aColsItens[_DIS,nPeriodo,nDisA,2,nY,nPosDis])
					lGetOk 	 	:= .T.
					cDisciplina := aColsItens[_DIS,nPeriodo,nDisA,2,nY,nPosDis]
					if cDisciplina == oGetComp:aCols[nComponente,nPosDisA]
						lDisUnica := .T. //Indica que a disciplina informada nos itens do modelo eh a mesma do componente
					endif
					nQtdDis ++                                                                        
					nCompVLD := If (Empty(aColsItens[1]),nComponente, Val(aColsItens[1]))
					If !AcVldObrig(aOBJETOS[2,nDisA]:aHeader,aColsItens[_DIS,nPeriodo,nDisA,2],nY,nCompVLD)
						Return(.F.)
					EndIf
				ElseIf Empty(aColsItens[_DIS,nPeriodo,nDisA,2,nY,nPosDis]) .and. len(aColsItens[_DIS,nPeriodo,nDisA,2]) == 1
					lGetOK := .T.
				EndIf
			Else
				cDiscip := aColsItens[_DIS,nPeriodo,nDisA,2,nY,nPosDis]
				
				//Verifica se existe apontamento para a disciplina
				lTemApont := !AC210DelDi(cDiscip,cPerLet,cHabili,JAF->JAF_COD,JAF->JAF_VERSAO)
				if lTemApont //Se existir apontamentos nao permite deletar
					Return(.F.)
				endif
			EndIF
		Next nY
		
		If lDelAllItens
			Loop
		ElseIf lEncOk .and. !lGetOK
			MsgAlert(STR0075 + aModelos[nDisA,3]) //"É necessário informar disciplinas para o modelo de disciplina "
			Return(.F.)
		ElseIf !lEncOk .and. lGetOK
			If Empty(cMensa)
				MsgAlert(STR0076 + aModelos[nDisA,3]) //"É necessário informar as cargas horarias referente ao modelo de disciplina "
			Else
				MsgAlert(cMensa)							
			EndIf								
			Return(.F.)
		ElseIf lEncOK .and. lGetOK
			lDisAti := .T.
		EndIf
		
	ElseIf aModelos[nDisA,2]=="2" //Atividades
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega variáveis para validar cargas horárias digitadas CR ou CH     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aModelos[nDisA,4] <> "1"	//Se for <> de (1 = Não controla por carga horaria) significa que controla por crédito
			nPosMin := nPosCHMin
			nPosMax := nPosCHMax
			nPosMod := 4
		Else
			nPosMin := nPosCRMin
			nPosMax := nPosCRMax 
			nPosMod := 5
		EndIf	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificação dos dados da Enchoice			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If len(aColsItens[_DIS,nPeriodo,nDisA,2]) == 1 //Se possuir apenas uma atividade cadastrada para o item do modelo
			if Empty(aColsItens[_DIS,nPeriodo,nDisA,2,1,1]) .or. aColsItens[_DIS,nPeriodo,nDisA,2,1,nDel]
				lNoItens := .T. //Indica que nao existem atividades cadastradas para o item do modelo
			endif
		Endif
		
		
		If aModelos[nDisA,nPosMod]=="2" 		//2=CONTROLA MINIMO
		
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin]) .or. lNoItens
				if lNoItens
					aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin] := 0
				endif
				lEncOk := .T.
			Else
				cMensa := STR0077 + aModelos[nDisA,3] + STR0078 //"O preenchimento dos creditos do modelo de atividade "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		ElseIf aModelos[nDisA,nPosMod]=="3" 	//3=CONTROLA MAXIMO
			If !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax]) .or. lNoItens
				if lNoItens
					aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax] := 0
				endif
				lEncOk := .T.
			Else
				cMensa := STR0077 + aModelos[nDisA,3] + STR0078 //"O preenchimento dos creditos do modelo de atividade "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		ElseIf aModelos[nDisA,nPosMod]=="4" 	//4=CONTROLA AMBOS												
			If (!Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax]) .AND. ;
				!Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin])) .or. lNoItens
				if lNoItens
					aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax] := 0
					aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin] := 0
				endif
				lEncOk := .T.
			ElseIf !Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMax]) .OR. ;
				!Empty(aColsItens[_DIS,nPeriodo,nDisA,1,nPosMin])
				cMensa := STR0077 + aModelos[nDisA,3] + STR0078 //"O preenchimento dos creditos do modelo de atividade "###" esta imcompleto."
				lEncOk := .F.
			EndIf
		Else							//1=NAO CONTROLA
			lEncOk := .T.						
			lGetOk := .T.
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificação dos dados da aCols.			     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDel := Len(aOBJETOS[2,nDisA]:aHeader)+1
		
		lDelAllItens := .T.
		
		For nY:=1 To Len(aColsItens[_DIS,nPeriodo,nDisA,2])
			If !aColsItens[_DIS,nPeriodo,nDisA,2,nY,nDel]
				lDelAllItens := .F.
				If !Empty(aColsItens[_DIS,nPeriodo,nDisA,2,nY,nPosAti])
					lGetOk := .T. 
					nCompVLD := If (Empty(aColsItens[1]),nComponente, Val(aColsItens[1]))
					If !AcVldObrig(aOBJETOS[2,nDisA]:aHeader,aColsItens[_DIS,nPeriodo,nDisA,2],nY,nCompVLD)
						Return(.F.)
					EndIf
				Else
					lGetOk := .T.
				EndIf
			Else
				cGrpAtiv	:= aColsItens[_DIS,nPeriodo,nDisA,2,nY,nPosDisA]
				
				//Verifica se existe apontamento de atividades
				lTemApont := !AC210DelAt(cComp,cPerLet,cHabili,JAF->JAF_COD,JAF->JAF_VERSAO,cGrpAtiv)
				if lTemApont //Se existir apontamentos nao permite deletar
					Return(.F.)
				endif
			EndIF
		Next nY
		
		If lDelAllItens
			Loop
		ElseIf lEncOk .and. !lGetOK
			MsgAlert(STR0079 + aModelos[nDisA,3]) //"É necessário informar grupos de atividade para o modelo de atividade "
			Return(.F.)
		ElseIf !lEncOk .and. lGetOK
			If Empty(cMensa)
				MsgAlert(STR0080 + aModelos[nDisA,3]) //"É necessário informar creditos referente ao modelo de atividade "
			Else
				MsgAlert(cMensa)							
			EndIf	
			Return(.F.)
		ElseIf lEncOK .and. lGetOK
			lDisAti := .T.
		EndIf
		
	EndIf
	
Next nDisA

//Verifica se foi informada outra disciplina alem da disciplica principal qdo. a disciplina filha for a mesma do componente
If nQtdDis > 1 .And. lDisUnica
	MsgAlert(STR0120) //"Ao informar a mesma disciplina do componente em um dos modelos de disciplina, não é permitido informar mais de uma disciplina."
	lRet := .F.
EndIf

If nQtdDis==1 .And. cDisciplina#oGetComp:aCols[nComponente,nPosDisA]
	MsgAlert(STR0088) //"Ao informar apenas 1 disciplina para o componente, é obrigatorio que essa disciplina seja igual a disciplina pai."
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A210VldModºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua validacao do campo JHZ_CODMOD do componente curricular±±
±±º          ³                                                            º±±
±±º          ³Monta tambem a estrutura do Modelo Curricular escolhido     º±±
±±º          ³atualizando o array aCurricular                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ cCodMod   = Cod. do Modelo Curricular                      ³±±
±±³          ³ lNovoComp = Indica que um novo item estah sendo incluido   ³±±
±±³ 		 ³			(um novo componente)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210VldMod(cCodMod, lNovoComp)
Local lRet   	:= .T.
Local nPeri  	:= 0
Local nX 	  	:= 0
Local nY 	  	:= 0
Local nPosComp	:= aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_COMP" } )
Local cComp   	:= oGetComp:aCols[nComponente,nPosComp]
Local cPerLet   := ""
Local cHabili   := ""

Default lNovoComp := .F.

if !lNovoComp
	//Se o modelo curricular ainda nao foi informado ou se for selecionado o mesmo que jah estava informado, sai sem fazer alteracao nos dados do array aCurricular
	if Empty(cCodMod) .or. aCurricular[nComponente,_CMD] == cCodMod
		Return .T.
	endif
endif

//Verifica se o Modelo Curricular selecionado estah disponivel
lRet := A210VlMod(cCodMod)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua o bloqueio do modelo curricular para que o mesmo nao seja alterado ³
//³simultaneamente pela rotina de cadastro de modelo curricular              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Ac210Lock(cCodMod, "1")
	//"O modelo curricular "###" pertencente a Matriz Curricular desse curso está sendo utilizado por outro usuário. Portanto não será possível efetuar manutenção na Matriz Curricular desse curso agora"
	MsgAlert(STR0106+AllTrim(cCodMod+"-"+Posicione("JHV",1,xFilial("JHV")+cCodMod,"JHV_DESC"))+STR0107+".")
	lRet := .F.
endif

if lRet
	if !lNovoComp
		cPerLet := aCurricular[nComponente,_PER,nPeriodo,_PERLET]
		cHabili := aCurricular[nComponente,_PER,nPeriodo,_HABILI]
	
		//Se jah existe Modelo Curricular informado para o componente, adiciona os itens que serao excluidos (Disciplinas/Atividades)
		if !Empty(aCurricular[nComponente,_CMD])
			//Adiciona itens que serao excluidos ao confirmar a tela principal
			for nX:=1 to len(aCurricular[nComponente,_DIS,nPeriodo])
				for nY:=1 to len(aCurricular[nComponente,_DIS,nPeriodo,nX,1])
					if aCurricular[nComponente,_DIS,nPeriodo,nX,1,nY] > 0
						//Componente, periodo letivo, habilitacao, Cod.+Item do Modelo Curricular, Tipo controle, Disciplinas/atividades
						aAdd(aDelIteComp, { cComp, cPerLet, cHabili, aModelos[nX,1], aModelos[nX,2], aCurricular[nComponente,_DIS,nPeriodo,nX] } )
					endif
				next nY
			next nX
		endif
	endif
	
	aCurricular[nComponente,_COM] := cComp
	aCurricular[nComponente,_CMD] := cCodMod
	
	//Carrega a estrutura do Modelo Curricular
	aModelos := A210Modelo(cCodMod)
	
	aCurricular[nComponente,_MOD] := aClone(aModelos)
	aCurricular[nComponente,_DIS] := {}
	
	For nPeri:=1 to Len(aCurricular[nComponente,_PER])
		AADD(aCurricular[nComponente,_DIS],{}) 
		For nY:=1 to Len(aModelos) // Por Item da Grade Curricular
			AADD(aCurricular[nComponente,_DIS,nPeri],{{},{}})  
			
			//Carrega aCols em branco.
			If aModelos[nY,2] == "1"	
				aCurricular[nComponente,_DIS,nPeri,nY,2]:= aClone(aSavaCols[DISCIPLINA])
			Else 
				aCurricular[nComponente,_DIS,nPeri,nY,2]:= aClone(aSavaCols[ATIVIDADE])
			EndIF
            
			//Carrega enchoice em branco.
			aCurricular[nComponente,_DIS,nPeri,nY,1]:= aClone(AC210FILENC("JI1",.F.))

		Next nY			
	Next nPeri
	
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac210VlDisºAutor  ³Alberto Deviciente  º Data ³ 06/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua validacao do campo JHZ_CODDIS                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac210VlDis()
Local lRet 		:= .T.
Local nX  		:= 0
Local nPosCodDis:= aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_CODDIS" } )
Local nPosComp  := aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_COMP" } )
Local cComp		:= oGetComp:aCols[nComponente,nPosComp]
Local cCodDis   := &(ReadVar())

//Verifica se a disciplina informada para o componnete jah foi informada antes para outro componente
for nX:=1 to Len(oGetComp:aCols)
	if cCodDis == oGetComp:aCols[nX,nPosCodDis] .and. cComp <> oGetComp:aCols[nX,nPosComp]
		lRet 	:= .F.
		Aviso(STR0017, STR0121+oGetComp:aCols[nX,nPosComp]+".", {"Ok"})//"Atenção"###"Essa disciplina já foi informada para o componente "###"."
	endif
next nX

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³A210ExItensºAutor  ³Alberto Deviciente  º Data ³ 11/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui itens dos componentes que tiveram o modelo curricularº±±
±±º          ³alterado                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A210ExItens()
Local nDisA    	:= 0  
Local nX       	:= 0
Local cComp		:= ""
Local cPerLet  	:= ""
Local cHabili  	:= ""
Local cTpCont  	:= ""
Local cCodMod  	:= ""
Local cIteMod  	:= ""
Local nPosComp 	:= aScan( oGetComp:aHeader, { |x| Alltrim(x[2])=="JHZ_COMP" } ) 

             
JAH->(DbSetOrder(4)) //JAH_FILIAL, JAH_CURSO, JAH_VERSAO, R_E_C_N_O_, D_E_L_E_T_
JAS->(DbSetOrder(6)) //JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_COMP+JAS_ITEMOD+JAS_CODDIS

for nX:=1 to Len(aDelIteComp)
	cComp 	:= aDelIteComp[nX][1] 				//Componente
	cPerLet := aDelIteComp[nX][2] 				//Periodo letivo
	cHabili := aDelIteComp[nX][3] 				//Habilitacao
	cCodMod := Substr(aDelIteComp[nX][4],1,6) 	//Cod. do Modelo curricular
	cIteMod := Substr(aDelIteComp[nX][4],7,3) 	//Item do Modelo curricular
	cTpCont := aDelIteComp[nX][5] 				//Tipo de controle
	
	If cTpCont == "1" //Disciplina
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a tabela JAY 					     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("JAY")
		dbSetOrder(5) //JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI+JAY_COMP+JAY_ITEMOD+JAY_CODDIS
		If DbSeek(xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+cComp+cIteMod)
			While JAY->(!EOF()) .AND. JAY->( JAY_FILIAL+JAY_CURSO+JAY_VERSAO+JAY_PERLET+JAY_HABILI+JAY_COMP+JAY_ITEMOD ) == ;
				xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+cComp+cIteMod
				
				//exclui todas as disciplinas do curso vigente  (tabela JAS)				                        
				AC210AltMC( JAF->JAF_COD, JAF->JAF_VERSAO, cPerLet, cHabili, JAY->JAY_COMP,JAY->JAY_ITEMOD,JAY->JAY_CODDIS,.t. )
				
				RecLock("JAY",.F.)
				dbDelete()
				MsUnlock()
				JAY->(dbSkip())
			EndDo
		EndIf
	Else //Atividade
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a tabela JI2					     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        JI5->(DBSetOrder(1)) //JI5_FILIAL+JI5_CODCUR+JI5_PERLET+JI5_HABILI+JI5_COMP+JI5_ITEMOD+JI5_CODGRP
		DbSelectArea("JI2")
		dbSetOrder(1)
		If DbSeek(xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+cComp+cIteMod)
			While JI2->(!EOF()) .AND. JI2->( JI2_FILIAL+JI2_CURSO+JI2_VERSAO+JI2_PERLET+JI2_HABILI+JI2_COMP+JI2_ITEMOD ) == ;
				xFilial("JI2")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+cComp+cIteMod
				
				//exclui Curso Vigente X Atividades  (tabela JI5)
				JAH->( DBSeek( xFilial("JAH")+JAF->JAF_COD+JAF->JAF_VERSAO ) )
				While JAH->( !Eof() ) .and. JAH->(JAH_FILIAL + JAH_CURSO + JAH_VERSAO) == xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO
					If JI5->(DbSeek( xFilial("JI5") + JAH->JAH_CODIGO + cPerLet + cHabili + JI2->JI2_COMP+JI2->JI2_ITEMOD ))

						RecLock("JI5",.F.)
						JI5->( dbDelete() )
						JI5->( MsUnlock() )
					
		    		EndIf
		    		JAH->( DBSkip() )
				EndDo
				
				
				RecLock("JI2",.F.)
				dbDelete()
				MsUnlock()
				JI2->(dbSkip())
			EndDo
		EndIF
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza a tabela JI1 					     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	JI4->( DBSetOrder(1) ) //JI4_FILIAL+JI4_CODCUR+JI4_PERLET+JI4_HABILI+JI4_COMP+JI4_ITEMOD
	DbSelectArea("JI1")
	dbSetOrder(1)
	If DbSeek(xFilial("JI1")+JAF->JAF_COD+JAF->JAF_VERSAO+cPerLet+cHabili+cComp+cIteMod)
		              
		//exclui Item Curso Vigente X Componentes  (tabela JI4)
		JAH->( DBSeek( xFilial("JAH")+JAF->JAF_COD+JAF->JAF_VERSAO ) )
		While JAH->( !Eof() ) .and. JAH->(JAH_FILIAL + JAH_CURSO + JAH_VERSAO) == xFilial("JAY")+JAF->JAF_COD+JAF->JAF_VERSAO
			If JI4->(DbSeek( xFilial("JI4") + JAH->JAH_CODIGO + cPerLet + cHabili + JI1->JI1_COMP+JI1->JI1_ITEMOD ))

				RecLock("JI4",.F.)
				JI4->( dbDelete() )
				JI4->( MsUnlock() )
					
		    EndIf
		    JAH->( DBSkip() )
		EndDo
			
		RecLock("JI1",.F.)
		dbDelete()
		MsUnlock()
	EndIf

next nX

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A210IniModºAutor  ³Alberto Deviciente  º Data ³ 12/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializa o valor do campo virtual JHZ_DESMOD              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210IniMod()
Local cRet := ""
Local lNewLinha := .F.

if valtype(oGetComp) == "O"
	lNewLinha := oGetComp:LINSERT
endif

if !lNewLinha .and. !Empty(JHZ->JHZ_CODMOD)
	cRet := Posicione("JHV",1,xFilial('JHV')+JHZ->JHZ_CODMOD,"JHV_DESC")
else
	cRet := Posicione("JHV",1,xFilial('JHV')+JAF->JAF_CODMOD,"JHV_DESC")
endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³A210VerCompºAutor  ³Alberto Deviciente  º Data ³ 13/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verificar se o componente jah existe cadastrado na base     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A210VerComp(cComp)
Local lRet	 := .T.
Local cQuery := ""

cQuery := "SELECT COUNT(JHZ_COMP) QTD"
cQuery += "  FROM "+RetSQLName("JHZ")+" JHZ"
cQuery += " WHERE JHZ_FILIAL = '"+xFilial("JHZ")+"'"
cQuery += "   AND JHZ_CURSO  = '"+JAF->JAF_COD+"'"
cQuery += "   AND JHZ_VERSAO = '"+JAF->JAF_VERSAO+"' "
cQuery += "   AND JHZ_COMP   = '"+cComp+"'"
cQuery += "   AND D_E_L_E_T_ = ' '"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYJHZ", .F., .F.)

If QRYJHZ->( !Eof() ) .and. QRYJHZ->QTD > 0
	lRet := .F.
endif
QRYJHZ->( dbCloseArea() )

dbSelectArea("JHZ")

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A210VlDiAt³ Autor ³ Alberto Devicienteado ³ Data ³30/Jul/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida codigo de Disciplina (X3_VALID campo JAY_CODDIS)  e   ³±±
±±³          ³Valida codigo da Atividade  (X3_VALID campo JI2_CODGRP)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A210VlDiAt()							    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gestao Educacional               						   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A210VlDiAt(cCampo)
Local lRet 		:= .T.
Local nX 		:= 0
Local nPos	 	:= 0
Local cValor  	:= &(ReadVar()) //Pega o valor digitado
Local nFold     := 0
Local nDel  	:= 0

if cCampo == "JAY_CODDIS" //Valida disciplina informada no campo JAY_CODDIS
	
	nPos   := Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_CODDIS"})
	
	for nFold:=1 to len(aOBJETOS[2]) //Verifica em todas as folders
		
		if aModelos[nFold,2]=="1" //Disciplina
			nDel := Len(aOBJETOS[2,nFold]:aHeader)+1
			for nX:=1 to Len(aOBJETOS[2,nFold]:aCols) //Verifica todos os itens da folder
				if !aOBJETOS[2,nFold]:aCols[nX,nDel] //Se nao estiver deletado
					If !Empty(aOBJETOS[2,nFold]:aCols[nX,nPos]) .and. AllTrim(aOBJETOS[2,nFold]:aCols[nX,nPos]) == AllTrim(cValor) .and. ( nDisAti <> nFold .or. aOBJETOS[2,nFold]:nAT <> nX )
						MsgAlert(STR0122+ aModelos[nFold,3]+ ".")//"Disciplina já informada para o modelo de disciplina "
						lRet := .F.
						Exit
					EndIf
				endif
			next nX
		endif
		
	next nFold
elseif cCampo == "JI2_CODGRP" //Valida grupo de atividades informado no campo JI2_CODGRP
	
	nPos := Ascan(aSavaHeader[ATIVIDADE],{|x| Upper(Alltrim(x[2])) == "JI2_CODGRP"})

	for nFold:=1 to len(aOBJETOS[2]) //Verifica em todas as folders
		
		if aModelos[nFold,2]=="2" //Atividade
			nDel := Len(aOBJETOS[2,nFold]:aHeader)+1
			For nX:=1 to Len(aOBJETOS[2,nFold]:aCols) //Verifica todos os itens da folder
				if !aOBJETOS[2,nFold]:aCols[nX,nDel] //Se nao estiver deletado
					If !Empty(aOBJETOS[2,nFold]:aCols[nX,nPos]) .and. AllTrim(aOBJETOS[2,nFold]:aCols[nX,nPos]) == AllTrim(cValor) .and. ( nDisAti <> nFold .or. aOBJETOS[2,nFold]:nAT <> nX )
						MsgAlert(STR0123+ aModelos[nFold,3]+ ".")//"Atividade já informada para o modelo de atividade "
						lRet := .F.
						Exit
					EndIf
				endif
			Next nX
		endif
		
	next nFold
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Ac210LockºAutor  ³ Alberto Deviciente º Data ³ 06/Ago/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua o bloqueio ou desbloqueio dos Modelos curriculares   º±±
±±º          ³utilizados pelos componentes da Matriz em manutencao para   º±±
±±º          ³que os mesmos nao sejam alterados simutaneamente pela       º±±
±±º          ³rotina de cadastro de modelo curricular                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ cCodMod  = Cod. do Modelo Curricular                       ³±±
±±³          ³ cTpBloc  = Qual tipo de acao sera executada                ³±±
±±³ 		 ³			(1=Bloqueio,2=Desbloqueio)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac210Lock(cCodMod, cTpBloq)
Local aArea 	:= GetArea()
Local nX  		:= 0
Local nPos  	:= 0
Local nRec      := 0
Local lRet 	    := .F.

dbSelectArea("JHV")
JHV->( dbSetOrder(1) ) //JHV_FILIAL+JHV_CODMOD
	
//Se o cod. do modelo nao for passado, sera efetuado o desbloqueio de todos os modelos curriculares bloqueados

if !empty(cCodMod) //Efetua o bloqueio/desbloqueio apenas para o modelo curricular
	if JHV->( dbSeek( xFilial("JHV")+cCodMod ) )
		nRec := JHV->(Recno())
		
		nPos := aScan( aBloqMod, cCodMod )
		
		if cTpBloq == "1" .and. nPos == 0 //Bloqueia
			
			//Chama a funcao para efetuar o bloqueio
			lRet := AcRecBloq( xFilial("JHV"), "ACAA210", "JHV", nRec, "1", 60, .F., {"ACAA655"} )
			if !lRet
				aAdd(aBloqMod, cCodMod )
			endif
		elseif cTpBloq == "2" .and. nPos > 0 //Desbloqueia
			//Chama a funcao para efetuar o desbloqueio
			AcRecBloq( xFilial("JHV"), "ACAA210", "JHV", nRec, "2", 60, .F., "" )
			aDel(aBloqMod, nPos)
		endif
		
	endif
	
else //Efetua o desbloqueio para todos os modelos curriculares que foram bloqueados
	
	for nX:=1 to len(aBloqMod)
		if aBloqMod[nX] <> NIL
		
			if JHV->( dbSeek( xFilial("JHV")+aBloqMod[nX] ) )
				nRec := JHV->(Recno())
				
				//Chama a funcao para efetuar o desbloqueio
				AcRecBloq( xFilial("JHV"), "ACAA210", "JHV", nRec, "2", 60, .F., "" )
			endif
			
		endif
	next nX
	aBloqMod := {}
	
endif

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³A210VlTpComºAutor  ³ Alberto Deviciente º Data ³ 21/Set/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao do campo JHZ_TIPCOM                               º±±
±±º          ³Chamada do X3_WHEN                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A210VlTpCom(cTipo)
Local lRet 		:= .T.
Local nPer 		:= 0
Local nX 		:= 0
Local nY 		:= 0
Local nZ 		:= 0
Local nPosDis 	:= Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_CODDIS"})
Local nPosTipo 	:= Ascan(aSavaHeader[DISCIPLINA],{|x| Upper(Alltrim(x[2])) == "JAY_TIPO"})
Local lControl 	:= .F.

if GDFieldGet("JHZ_TIPCOM") <> cTipo //Somente efetua validacoes se o valor do campo foi alterado
	
	if cTipo == "1" //Obrigatorio
		for nX:=2 to len(aPeriodos)
			if aPeriodos[nX][1] == hOk //Verifica se o periodo esta selecionado
				nPer++
				if nPer > 1
					//"Este componente está associado a mais de um período letivo."
					//"Para definir o componente como obrigatório, o mesmo deverá estar associado apenas a um período letivo."
					MsgAlert(STR0125+Chr(13)+Chr(10)+STR0126)
					lRet := .F.
					Exit
				endif
				
				//Verifica se ja foi informada alguma disciplina para este componnete
				for nY:=1 to len(aCurricular[nComponente,_DIS,nX]) //Por folders
					if !lControl
						if aCurricular[nComponente,_MOD,nY,2] == "1" //Tipo de controle: por disciplina
							for nZ:=1 to len(aCurricular[nComponente,_DIS,nX,nY,2])
								//Se encontrar pelo menos uma disciplina ja informada para o componente, chama a tela para manutencao das disciplina do componente
								if !Empty(aCurricular[nComponente,_DIS,nX,nY,2,nZ,nPosDis]) .and. aCurricular[nComponente,_DIS,nX,nY,2,nZ,nPosTipo] == "2"//2=Disciplina Optativa
									//"Ao alterar a configuração do componente para OBRIGATÓRIO, é necessário configurar as disciplinas que também serão obrigatórias."
									//"Deseja continuar?"
									if MsgYesNo(STR0127+Chr(13)+Chr(10)+STR0098)
										//Chama Tela de manutencao dos itens do componente
										if A210IteComp() //Se confirmou a tela [OK]
											lControl := .T.
											lRet := .T.
										else
											lControl := .T.
											lRet := .F.
										endif
										
										Exit
									else
										lControl := .T.
										lRet := .F.
										Exit
									endif
								endif
							next nZ
					    endif
				    endif
				next nY
			endif
		next nX
	endif
	
	if cTipo == "2" //Optativo
		//"Ao alterar a configuração do componente para OPTATIVO, todas as disciplinas deste componente também serão consideradas como optativas no período letivo."
		//"Deseja continuar?"
		if MsgYesNo(STR0128+Chr(13)+Chr(10)+STR0098)
			for nX:=2 to len(aPeriodos)
				if aPeriodos[nX][1] == hOk //Verifica se o periodo esta selecionado
					for nY:=1 to len(aCurricular[nComponente,_DIS,nX]) //Por folders
						if aCurricular[nComponente,_MOD,nY,2] == "1" //Tipo de controle: por disciplina
							//Altera todas as disciplina como "OPTATIVA"
							for nZ:=1 to len(aCurricular[nComponente,_DIS,nX,nY,2])
								if !Empty(aCurricular[nComponente,_DIS,nX,nY,2,nZ,nPosDis])
									aCurricular[nComponente,_DIS,nX,nY,2,nZ,nPosTipo] := "2" //2=Disciplina Optativa
								endif
							next nZ
					    endif
					next nY
				endif
			next nX
		else
			lRet := .F.
		endif
	endif

endif

Return lRet                                                   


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
Static Function MenuDef(lExistJI1,lVersao)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa				  ³
//³ ----------- Elementos contidos por dimensao ------------				  ³
//³ 1. Nome a aparecer no cabecalho                                       	  ³
//³ 2. Nome da Rotina associada                                           	  ³
//³ 3. Usado pela rotina                                                  	  ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                   	  ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados                      	  ³
//³    2 - Simplesmente Mostra os Campos                                  	  ³
//³    2 - Legenda do MBrowse											  ³
//³																	  ³
//³    3 - Inclui registros no Bancos de Dados                          	  ³
//³    3 - Possibilita a inclusao de um novo Curso a partir de um ja existente³
//³																	  ³
//³    4 - Altera o registro corrente                                     	  ³
//³    4 - Rotina de Inclusão da Matriz Curricular do Curso Padrão.		  	  ³
//³    4 - Permite a inclusao, alteracao ou exclusao de Disciplinas para um    ³
//³		   determinado Periodo Letivo selecionado						  ³
//³    4 - Assistente de aplicacao de versao curricular 					  ³
//³																	  ³
//³    5 - Remove o registro corrente do Banco de Dados                   	  ³
//³    6 - Alteracao sem inclusao de registro                             	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRotina :=	{ }
	
aAdd( aRotina, { STR0001, "AxPesqui"   , 0, 1} )			//"Pesquisar"
aAdd( aRotina, { STR0002, "ACA210Man"  , 0, 2} )			//"Visualizar"
aAdd( aRotina, { STR0003, "ACA210Man"  , 0, 3, 81} )		//"Incluir"
aAdd( aRotina, { STR0004, "ACA210Man"  , 0, 4, 82} )		//"Alterar"
aAdd( aRotina, { STR0005, "ACA210Man"  , 0, 5, 3} )		//"Excluir"
aAdd( aRotina, { STR0006, "ACA210NoVer", 0, 6} )			//"Nova Versao"
aAdd( aRotina, { STR0016, "ACA210Dup"  , 0, 3} )			//"Replicar"
If lExistJI1 //Verifica se existe a tabela JI1 na base [Componentes Curriculares]
	aAdd( aRotina, { STR0062, "AC210MatC" , 0, 4})		//"Matriz Curricular"
Else
	aAdd( aRotina, { STR0007, "ACA210Grade", 0, 4})		//"Grade Curricular"
	if lVersao
		aAdd( aRotina, { "Aplicar versão", "AC210ApVer" , 0, 4})		//"Aplicar versão"
	endif
EndIf
aAdd( aRotina, { STR0013, "MsDocument" , 0, 4} )		//"Proj. Pedagogico"
aAdd( aRotina, { STR0008, "ACA210Leg"  , 0, 2} )		//"Legenda"
	
Return aRotina

                                                      
