#INCLUDE "Protheus.ch"
#INCLUDE "APWEBEX.CH"
#INCLUDE "ACADEF.CH" 
#INCLUDE "ACAA671.CH" 

Static oGreen    	:= LoadBitmap( GetResources(), "BR_VERDE" )    
Static oYellow     	:= LoadBitmap( GetResources(), "BR_AMARELO" ) 
Static oBlack     	:= LoadBitmap( GetResources(), "BR_PRETO" )              
Static cACvlDt      := Substr(GetNewPar("MV_ACVLDT","10"),1,2)       //Verifica quantidade de dias onde a Análise ainda pode sofrer alterações													 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa   º  ACAA671   º Autor º Denis D. Almeida   º Data º 01/12/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Cadastro de analise de grade curricular                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Sintaxe    º ACAA671()                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros º Nenhum                                                    º±±         
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno    º NIL                                                       º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso        º Academico                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          Atualizacoes efetuadas desde a codificacao inicial            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador º  Data  º BOPS º             Motivo da Alteracao           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º            ºxx/xx/02ºxxxxxxº                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acaa671()
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Inicio de Declaracao - Variaveis Locais ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis Locais da Funcao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea			:= GetArea()
Local aHabili	 	:= {}  								// Combo de Habilitações
Local oHabili										 	// Combo de Habilitacao
Local aPerlet	 	:= {}  								// Combo de PerLet
Local cPerlet	 										// Combo de Perlet
Local oPerlet											// Combo de Perlet
Local cDescC	 	:= Space(TamSX3("JAH_DESC")[1])  	// Descricao do Curso Vigenmte
Local oDescC           									// Objeto Curso Vigente
Local nOpcA      	:= 0                                // Variavel de retorno na confirmacao de Tela
Local nOpcA2      	:= 0                                // Variavel de retorno na confirmacao de Tela
Local aButtons   	:= { 	{ 'BMPTABLE', { || Ac671Grade(3) }, STR0005 , STR0038 },;
							{ 'br_branco', { || Aca671Leg() }, STR0041 , STR0042 } } //"Curso Padrão"###"Leganda"  
Local lExistJGX
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Inicio de Declaracao - Variaveis Private ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem de Variaveis Private da Funcao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _oDlg
Private INCLUI   	:= .F.
Private aCurOri	 	:= {}  								// Combo de Cursos Origem
Private oCurOri           								// Combo de Cursos Origem
Private cCurOri           								// Combo de Cursos Origem
Private lReturn  	:= .T.
Private lRetorn  	:= .F.
Private cANome	 	:= Space(TamSX3("JA2_NOME")[1])  	// Nome
Private oANome  
Private oPLetD            								// Per. letivo
Private cPLetD	 	:= ""  								// Período Letivo
Private cPerio	 	:= Space(TamSX3("JBE_PERLET")[1])  	// Período
Private oCursD            								// Curso Destino
Private cCursD	 	:= Space(TamSX3("JBE_CODCUR")[1])  	// Curso Destino
Private aCursD   	:= {}
Private cAno	 	:= Space(TamSX3("JBE_PERLET")[1])  	// Ano
Private oAno	            							// Ano
Private oPerio
Private cUnidad		:= Space(TamSX3("JAH_CODIGO")[1])	// Combo de Unidade
Private oUnidad											// Combo de Unidade
Private aUnidad		:= {}								// Combo de Unidade
Private cTurno	 	:= Space(TamSX3("JAH_TURNO")[1])	// Combo de Turno
Private cUniName    := Space(TamSX3("JA3_DESLOC")[1])
Private oUniName
Private oListOrig
Private aListOrig 	:= {}
Private oListDes
Private aListDes 	:= {}
Private oListSem
Private aListSem 	:= {}
Private cHabili		:= ""								// Combo de Habilitacao
Private aHeader 	:= {}
Private aCols 		:= {}
Private oGet
Private lGetD       := .F.
Private cAluno	    := Space(TamSX3("JA2_NUMRA")[1])  	// Aluno
Private cCursoDes   := ""
Private oCursP
Private aCursP      := {}
Private cCursP      := ""
Private oCDest
Private cCDest     	:= Space(TamSX3("JAH_CODIGO")[1])
Private oCDestNome
Private cCDestNome 	:= Space(TamSX3("JAH_DESC")[1])
Private oSemestre
Private cSemestre  	:= Space(TamSX3("JBE_PERLET")[1])
Private aSemestreL  := {}
Private oTurma
Private cTurma     	:= Space(TamSX3("JAR_PERLET")[1])
Private aColsTot    := {}
Private cCursoDest  := ""
Private oDlgTpSel  
Private oTpSelec
Private aTpSelec	:= {STR0043,STR0044,STR0045} //"Selecione"###"Aluno"###"Externo"
Private cTpSelec
Private cList1      := ""
Private oTurmD
Private cTurmD      := ""
Private oHabOr
Private cHabOr      := Space(TamSX3("JBE_HABILI")[1])
Private aHabOr      := {}
Private oAluno            								// Aluno
Private cAnoOrig    := Space(TamSX3("JBE_PERLET")[1])
Private oAnoOrig
Private oPerOrig
Private cPerOrig	:= Space(TamSX3("JAR_PERIOD")[1])
Private oCombVig
Private aCombVig    := {}
Private cCombVig    := ""
Private oTurmaVig
Private cTurmaVig   := Space(TamSX3("JBE_PERLET")[1])
Private aTurmaVig   := {}
Private oUniOrig
Private cUniOrig    := Space(TamSX3("JAH_UNIDAD")[1])
Private oTurOrig
Private cTurOrig    := Space(TamSX3("JAH_TURNO")[1])
Private cCodAn      := Space(Tamsx3("JBE_CODCUR")[1])
Private oCodAn
Private oTurn    
Private aUser       := {} 
Private cUserID     := ""
Private cCoordUsr   := ""
Private lVigent     := .F.   
Private lTurmCad    := .F.
Private aTela[0][0]
Private aGets[0]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Equivalencias Especificas						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aColsJGX	:= {}
Private aHeaderJGX	:= {}  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao de aRotina pois havia a necessidade para posterior Montagem de GetDados no Sistema            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private aRotina	:= MenuDef()	// Implementa Menu Funcional
lExistJGX := TCCanOpen(RetSqlName("JGX"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ACols que guarda valores editados na GetDados mesmo após seleção e atualização automatica de Semestres³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aColsTmp    := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tipo de Fonte utilizada no sistema³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Define FONT oBold NAME "Arial" SIZE 6, 15 BOLD
//Ajuste de Dicionario de Dados
AjustaSXAn() 

// Posiciona no usuario cadastrado na JAJ e pega o nome   
PswOrder(1)
PswSeek(__cUserID)
aUser   := PswRet()

DEFINE MSDIALOG oDlgTpSel TITLE OemtoAnsi(STR0121) FROM ACCalcTam(270),ACCalcTam(204) TO ACCalcTam(355),ACCalcTam(681) PIXEL //"Novo Formulário" //"Análise de Grade Curricular"
// Cria as Groups do Sistema
@ ACCalcTam(000),ACCalcTam(001) TO ACCalcTam(043),ACCalcTam(239) LABEL STR0047 PIXEL OF oDlgTpSel //"Tipo de Análise a ser Efetuada"
// Cria Componentes Padroes do Sistema
@ ACCalcTam(015),ACCalcTam(056) ComboBox oTpSelec   var cTpSelec 	    Items aTpSelec 	Size ACCalcTam(135),ACCalcTam(010) 	PIXEL OF oDlgTpSel
@ ACCalcTam(014),ACCalcTam(006) Say 	 STR0048 										Size ACCalcTam(030),ACCalcTam(008) COLOR CLR_BLACK 	PIXEL OF oDlgTpSel //"Tp. Anáilse:"
@ ACCalcTam(027),ACCalcTam(006) Say 	 STR0049 										Size ACCalcTam(055),ACCalcTam(008) COLOR CLR_BLACK 	PIXEL OF oDlgTpSel //"Código da Análise:"
@ ACCalcTam(027),ACCalcTam(056) MsGet    oCodAn 	Var cCodAn    						Size ACCalcTam(023),ACCalcTam(006) 				    PIXEL F3 "J70" OF _oDlg
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica qual Tipo de Seleção - Aluno ou Externo permite que seja efetuada a Alteração da Análise de Grade³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTpSelec:bChange := {|| ACBloqAlt(cTpSelec) }

ACTIVATE MSDIALOG oDlgTpSel On Init EnchoiceBar(oDlgTpSel, {|| nOpca2:=1, oDlgTpSel:End() }, {|| oDlgTpSel:End() } ,,) CENTERED

if nOpca2 == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botao para inclusao de Disciplinas Externas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lExistJGX
		Aadd( aButtons, { 'S4WB014B', { || ACEquivEsp(,,cAluno) }, STR0033 , STR0050 } )//"Disciplinas Externas" //"Equivalências Específicas"###"Eqv.Espec."
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Botao para Cadastramento de Externos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cTpSelec <> STR0044 //"Aluno"
		Aadd( aButtons, { 'PROJETPMS', { || AcAA671Ext() }, STR0051, STR0052 } ) // Cadastro de Externos //"Cadastro de Externos"###"Externos"
	endif
	
	if !Empty(cCodAn)
		Aadd( aButtons, { 'PEDIDO', { || AC671Extr() }, STR0053 , STR0054 } )//"Extrato da Análise" //"Extrato da Analise Curricular"###"Extrato"
		Aadd( aButtons, { 'NOTE', { || ACAltCdAn() }, STR0055 , STR0056 } )//"Extrato da Análise" //"Alteração de Análise"###"Alt.An."
	endif
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Montagem de Interface ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para tema "Flat"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (Alltrim(GetTheme()) == "FLAT").Or. SetMdiChild()
		DEFINE MSDIALOG _oDlg TITLE OemtoAnsi(STR0006) FROM ACCalcTam(178),ACCalcTam(187) TO ACCalcTam(679),ACCalcTam(1055) PIXEL
	else
		DEFINE MSDIALOG _oDlg TITLE OemtoAnsi(STR0006) FROM ACCalcTam(178),ACCalcTam(187) TO ACCalcTam(665),ACCalcTam(973) PIXEL
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criação de Campos Group (Labels) na rotina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !Empty(cCodAn)
		@ ACCalcTam(015),ACCalcTam(002) TO ACCalcTam(108),ACCalcTam(180) LABEL STR0057+cCodAn COLOR CLR_HBLUE PIXEL OF _oDlg //"Curso de Origem - Alteração da Análise - Código: "
	else
		@ ACCalcTam(015),ACCalcTam(002) TO ACCalcTam(108),ACCalcTam(180) LABEL STR0058 PIXEL OF _oDlg //"Curso de Origem"
	endif
	@ ACCalcTam(015),ACCalcTam(181) TO ACCalcTam(138),ACCalcTam(435) LABEL STR0059 PIXEL OF _oDlg //"Grade curricular de Destino - Disciplinas"
	@ ACCalcTam(110),ACCalcTam(002) TO ACCalcTam(150),ACCalcTam(180) LABEL STR0060 PIXEL OF _oDlg //"Curso Destino - Filtros"
	@ ACCalcTam(153),ACCalcTam(002) TO ACCalcTam(243),ACCalcTam(180) LABEL STR0061 PIXEL OF _oDlg //"Curso Padrão - Versões"
	@ ACCalcTam(141),ACCalcTam(181) TO ACCalcTam(243),ACCalcTam(435) LABEL STR0062 PIXEL OF _oDlg //"Grade curricular de Origem (somente leitura)"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criação de Componentes gerais utilizados na Interface da rotina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ ACCalcTam(021),ACCalcTam(005) Say 	 	STR0117 															Size ACCalcTam(055),ACCalcTam(007) COLOR CLR_HBLUE PIXEL OF _oDlg //"Identificação"
	if cTpSelec == STR0044 //"Aluno"
	    cANome := Posicione("JA2",1,xFilial("JA2")+cAluno,"JA2_NOME")
		@ ACCalcTam(027),ACCalcTam(004) MsGet 	 oAluno 	Var cAluno 											    Size ACCalcTam(060),ACCalcTam(005) COLOR CLR_BLACK PIXEL F3 "J67" OF _oDlg Valid ExistCpo( "JA2", cAluno, 1 ) .and. MsgRun(STR0122 ,STR0123 , { || ACFilComb(cAluno,"1") } ) WHEN .T. //"Processando seleção de Filtros"###"Aguarde"
		@ ACCalcTam(027),ACCalcTam(066) MsGet 	 oANome 	Var cANome  											Size ACCalcTam(109),ACCalcTam(005) COLOR CLR_BLACK PIXEL OF _oDlg WHEN .F.
	else
	    cANome := Posicione("JCR",1,xFilial("JCR")+cAluno,"JCR_NOME")
		@ ACCalcTam(027),ACCalcTam(004) MsGet 	 oAluno 	Var cAluno 												Size ACCalcTam(060),ACCalcTam(005) COLOR CLR_BLACK PIXEL F3 "JCR" OF _oDlg Valid ExistCpo( "JCR", cAluno, 1 ) .and. MsgRun(STR0122 ,STR0123 , { || ACFilComb(cAluno,"1") } ) WHEN .T. //"Processando seleção de Filtros"###"Aguarde"
		@ ACCalcTam(027),ACCalcTam(066) MsGet 	 oANome 	Var cANome 												Size ACCalcTam(109),ACCalcTam(005) COLOR CLR_BLACK PIXEL OF _oDlg WHEN .F.
	endif
	// Curso de Origem - Informações - Label Inicial
	@ ACCalcTam(040),ACCalcTam(005) Say 	 Alltrim(ACVerSX3C("JAH_CURSO"))+STR0063 							    Size ACCalcTam(055),ACCalcTam(007) COLOR CLR_HBLUE PIXEL OF _oDlg //" Padrão "
	@ ACCalcTam(040),ACCalcTam(042) ComboBox oCursP 	Var cCursP 	Items aCursP 									Size ACCalcTam(133),ACCalcTam(010) 				   PIXEL OF _oDlg when lReturn
	@ ACCalcTam(053),ACCalcTam(004) Say 	 ACVerSX3C("JAH_CODIGO")+STR0064 										Size ACCalcTam(055),ACCalcTam(008) COLOR CLR_HBLUE PIXEL OF _oDlg //" Origem"
	@ ACCalcTam(060),ACCalcTam(004) ComboBox oCurOri 	Var cCurOri Items aCurOri 								    Size ACCalcTam(137),ACCalcTam(005) 				   PIXEL OF _oDlg when lReturn
	@ ACCalcTam(053),ACCalcTam(143) Say 	 Substr(ACVerSX3C("JAR_PERLET"),1,4)+"/"+ACVerSX3C("JBE_TURMA") 		Size ACCalcTam(055),ACCalcTam(007) COLOR CLR_HBLUE PIXEL OF _oDlg
	@ ACCalcTam(060),ACCalcTam(143) MsGet 	 oPLetD 	Var cPLetD	 												Size ACCalcTam(017),ACCalcTam(005) COLOR CLR_BLACK PIXEL OF _oDlg when lReturn
	@ ACCalcTam(060),ACCalcTam(163) MsGet 	 oTurmD 	Var cTurmD	 												Size ACCalcTam(017),ACCalcTam(005) COLOR CLR_BLACK PIXEL OF _oDlg when lReturn
	@ ACCalcTam(072),ACCalcTam(004) Say 	 ACVerSX3C("JBE_HABILI") 										        Size ACCalcTam(055),ACCalcTam(007) COLOR CLR_HBLUE PIXEL OF _oDlg
	@ ACCalcTam(078),ACCalcTam(004) ComboBox oHabOr 	Var cHabOr Items aHabOr 								    Size ACCalcTam(137),ACCalcTam(005) 				   PIXEL OF _oDlg when lReturn
	@ ACCalcTam(071),ACCalcTam(143) Say 	 ACVerSX3C("JAR_ANOLET")+"/"+ACVerSX3C("JAR_PERIOD")					Size ACCalcTam(055),ACCalcTam(007) COLOR CLR_HBLUE PIXEL OF _oDlg
	@ ACCalcTam(078),ACCalcTam(143) MsGet 	 oAnoOrig 	Var cAnoOrig 								    			Size ACCalcTam(012),ACCalcTam(005) 				   PIXEL OF _oDlg when lReturn
	@ ACCalcTam(078),ACCalcTam(160) MsGet 	 oPerOrig 	Var cPerOrig 								    			Size ACCalcTam(010),ACCalcTam(005) 				   PIXEL OF _oDlg when lReturn
	@ ACCalcTam(089),ACCalcTam(004) Say 	 ACVerSX3C("JAH_UNIDAD") 										        Size ACCalcTam(055),ACCalcTam(007) COLOR CLR_HBLUE PIXEL OF _oDlg
	@ ACCalcTam(089),ACCalcTam(143) Say 	 ACVerSX3C("JAH_TURNO") 										        Size ACCalcTam(055),ACCalcTam(007) COLOR CLR_HBLUE PIXEL OF _oDlg
	@ ACCalcTam(096),ACCalcTam(004) MsGet 	 oUniOrig 	Var cUniOrig 								    			Size ACCalcTam(132),ACCalcTam(005) 				   PIXEL OF _oDlg when lReturn
	@ ACCalcTam(096),ACCalcTam(143) MsGet 	 oTurOrig 	Var cTurOrig 								    			Size ACCalcTam(035),ACCalcTam(005) 				   PIXEL OF _oDlg when lReturn
	// Filtros - Label Bottom
	@ ACCalcTam(116),ACCalcTam(005) Say 	 Alltrim(ACVerSX3C("JBE_ANOLET"))+"/"+Alltrim(ACVerSX3C("JAR_PERIOD")) 	Size ACCalcTam(055),ACCalcTam(007) COLOR CLR_HBLUE PIXEL OF _oDlg
	@ ACCalcTam(123),ACCalcTam(024) MsGet 	 oPerio 	Var cPerio 													Size ACCalcTam(013),ACCalcTam(005) COLOR CLR_BLACK valid ACFilPdr(aListDes, oListDes, cCDest, cAno, cPerio) WHEN lRetorn PIXEL OF _oDlg
	@ ACCalcTam(123),ACCalcTam(005) MsGet    oAno 		Var cAno 													Size ACCalcTam(012),ACCalcTam(005) COLOR CLR_BLACK valid ACFilPdr(aListDes, oListDes, cCDest, cAno, cPerio) WHEN lRetorn PIXEL OF _oDlg
	@ ACCalcTam(116),ACCalcTam(042) Say 	 ACVerSX3C("JAH_UNIDAD")+"/"+ACVerSX3C("JAH_TURNO") 				    Size ACCalcTam(055),ACCalcTam(007) COLOR CLR_BLACK PIXEL OF _oDlg
	@ ACCalcTam(123),ACCalcTam(042) MsGet    oUnidad 	Var cUnidad  								    			Size ACCalcTam(030),ACCalcTam(005) valid ACFilPdr( aListDes, oListDes, cCDest, cAno, cPerio ) PIXEL F3 "J68" OF _oDlg
	@ ACCalcTam(123),ACCalcTam(076) MsGet    oUniName 	Var Posicione("JA3",1,xFilial("JA3")+cUnidad,"JA3_DESLOC")  Size ACCalcTam(100),ACCalcTam(005) PIXEL F3 OF _oDlg when .F.
	@ ACCalcTam(136),ACCalcTam(005) MsGet    oTurn 	    Var Tabela("F5",cTurno,.F.)  								Size ACCalcTam(055),ACCalcTam(005) PIXEL F3 OF _oDlg when .F.
	// Filtro relacionado ao Curso Padrão
	@ ACCalcTam(157),ACCalcTam(005) Say  	 ACVerSX3C("JAF_COD") 													Size ACCalcTam(055),ACCalcTam(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ ACCalcTam(166),ACCalcTam(005) MsGet  	 oCDest 	Var cCDest 													Size ACCalcTam(037),ACCalcTam(005) COLOR CLR_BLACK VALID ACFilPdr(aListDes, oListDes, cCDest, cAno, cPerio) PIXEL F3 "J2D" OF _oDlg WHEN lRetorn
	@ ACCalcTam(166),ACCalcTam(042) MsGet 	 oCDestNome Var Posicione("JAF",1,xFilial("JAF")+cCDest,"JAF_DESC") 	Size ACCalcTam(132),ACCalcTam(005) COLOR CLR_BLACK PIXEL OF _oDlg WHEN .F.	
	//Verifica se o Username é o mesmo contido na tabela de Coordenadores 
	cCoordUsr := ACValCoord()
	//Se não encontrar vínculo do usuário na tabela de Corrdenadores libera o Acesso
	if Empty(cCoordUsr)
	    lVigent := .T. 
	    @ ACCalcTam(217),ACCalcTam(005) Say  	 ACVerSX3C("JAH_CODIGO") 												Size ACCalcTam(055),ACCalcTam(008) COLOR CLR_BLACK PIXEL OF _oDlg
		@ ACCalcTam(226),ACCalcTam(005) ComboBox oCombVig 	Var cCombVig Items aCombVig 								Size ACCalcTam(120),ACCalcTam(005) PIXEL OF _oDlg
	endif
	
	if Empty(cCoordUsr)
		@ ACCalcTam(217),ACCalcTam(135) Say 	 Substr(ACVerSX3C("JBE_PERLET"),1,4)+ "/" +	ACVerSX3C("JBE_TURMA")		Size ACCalcTam(076),ACCalcTam(008) COLOR CLR_HBLUE PIXEL OF _oDlg 	
		@ ACCalcTam(226),ACCalcTam(157) MsGet  	 oTurmaVig 	Var cTurmaVig 												Size ACCalcTam(003),ACCalcTam(005) COLOR CLR_BLACK PIXEL F3 "J69" OF _oDlg WHEN .F.
	else
		lVigent  := .T.  
		lTurmCad := .T.
	endif
	@ ACCalcTam(217),ACCalcTam(135) Say 	 Substr(ACVerSX3C("JBE_PERLET"),1,4)									Size ACCalcTam(076),ACCalcTam(008) COLOR CLR_HBLUE PIXEL OF _oDlg
	@ ACCalcTam(226),ACCalcTam(135) ComboBox oSemestre  Var cSemestre Items	aSemestreL								Size ACCalcTam(020),ACCalcTam(005) COLOR CLR_BLACK Valid iif(Empty(cCoordUsr),oTurmaVig:bWhen := {|| .T. },"") PIXEL OF _oDlg WHEN .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chamada de ListBox utilizados no sistema com atualizações automaticas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AC671List1()
	AC671List3()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama Função para Montagem Inicial de GetDados no sistema³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AC671MntD( ,,,.T. )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a chamada foi efetuada para um Externo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cTpSelec <> STR0044 //"Aluno"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Bloqueia ou Libera campos para edição conforme Aluno ou Externo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AC671LCpo(.T.)
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Bloqueia ou Libera campos para edição conforme Aluno ou Externo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AC671LCpo(.T.)
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Traz informações relativas a Analise existente na JCS e JCT³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !Empty(cCodAn)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Filtragem das informaçoes existentes na GetDados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cAluno := Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_NUMRA")
		oAluno:bWhen := {|| .F. }
		oAluno:Refresh()
		
		ACFilComb(Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_NUMRA"),"1",cCodAn)
		oListOrig:SetFocus()
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ativa MsDialog     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg, { || If(Obrigatorio(aGets,aTela) .And. oGet:TudoOk() .and. AC671TudOk(), (nOpcA := 1, _oDlg:End()), nOpcA := 0) }, { || _oDlg:End() },, aButtons) center
	
	If nOpcA == 1
		Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetua a gravacao dos arquivos de Analise da Grade Curricular. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Acaa671Grv(3)
		End Transaction
	Else
		If __lSX8
			RollBackSX8()
		EndIf
	EndIf
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a Area utilizada no sistema³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea( aArea )
//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return(.T.)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACVerSX3C ºAutor  ³Denis D. Almeida    º Data ³  28/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pega Descrição do Campo Existente no SX3                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educaional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACVerSX3C( cCampo )

Local cDescri := ""

dbSelectArea( "SX3" )
dbSetOrder( 2 )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega Valor existente na variavel cCampo para posterior Montagem de Tela³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->( dbSeek( cCampo ) )
	cDescri := Alltrim(SX3->X3_TITULO)
endif

Return cDescri



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ACCalcTam   ³ Autor ³ Denis D. Almeida      ³ Data ³25/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolução horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACCalcTam(nTam)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem de Variaveis Locais										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nHRes	:=	GetScreenRes()[1]	//Resolucao horizontal do monitor
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verificação da Resolução atual no Micro							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case nHRes == 640	//Resolucao 640x480
		nTam *= 0.8
	Case nHRes == 800	//Resolucao 800x600
		nTam *= 1 
	OtherWise			//Resolucao 1024x768 e acima
		nTam *= 1.28
End Case
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para tema "Flat"									     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (Alltrim(GetTheme()) == "FLAT").Or. SetMdiChild()
	nTam *= 0.90
EndIf
	
Return Int(nTam)  


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   | AC671List1 ³ Autor ³ Denis D. Almeida      ³ Data ³25/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Montagem da ListBox - Curso de Destino - Padrão              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC671List1()                         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ListBox do Curso de Destino³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ ACCalcTam(177),ACCalcTam(005) ListBox oListDes Var cList1 Fields HEADER "",ACVerSX3C("JAF_COD"),ACVerSX3C("JAF_DESC"),ACVerSX3C("JAF_VERSAO"),ACVerSX3C("JAR_PERIOD"),ACVerSX3C("JAR_ANOLET"),ACVerSX3C("JAR_DATA1"),ACVerSX3C("JAR_DATA2");
Size ACCalcTam(169),ACCalcTam(040) Of _oDlg Pixel
// Montagem do ListBox com alimentacao inicial do array em branco //ON CHANGE ACListSem( iif(!Empty(aListDes[oListDes:nAT,01]),aListDes[oListDes:nAT,01],"") ) 
oListDes:SetArray(aListDes)
Aadd(aListDes,{ oBlack,;
				Space(TamSX3("JAF_COD")[1]),;
				Space(TamSX3("JAF_DESC")[1]),;
				Space(TamSX3("JAF_VERSAO")[1]),;
				Space(TamSX3("JAR_PERIOD")[1]),;			
				Space(TamSX3("JAR_ANOLET")[1]),; 
				Space(TamSX3("JAR_DATA1")[1]),;
				Space(TamSX3("JAR_DATA2")[1]) })
oListDes:bLine := {|| {;
				aListDes[oListDes:nAT,01],;
				aListDes[oListDes:nAT,02],;
				aListDes[oListDes:nAT,03],;
				aListDes[oListDes:nAT,04],;
				aListDes[oListDes:nAT,05],;				 
				aListDes[oListDes:nAT,06],;
				aListDes[oListDes:nAT,07],;
				aListDes[oListDes:nAT,08] }}
Return Nil



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³AC671List3  ³ Autor ³ Denis D. Almeida      ³ Data ³25/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Montagem da ListBox com Grade Curricular de Origem           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC671List3()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grade Curricular de Origem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ ACCalcTam(149),ACCalcTam(184) ListBox oListOrig Fields HEADER ACVerSX3C("JBE_PERLET"),ACVerSX3C("JC7_DISCIP"),ACVerSX3C("JAE_DESC"),ACVerSX3C("JC7_MEDFIM"),ACVerSX3C("JCH_QTD"),ACVerSX3C("JC7_SITUAC") Size ACCalcTam(249),ACCalcTam(92) Of _oDlg Pixel
// Alimentacao do array inicial - Array em branco
oListOrig:SetArray(aListOrig)
Aadd(aListOrig,{Space(TamSx3("JBE_PERLET")[1]),Space(TamSx3("JC7_DISCIP")[1]),Space(TamSx3("JAE_DESC")[1]),Space(TamSx3("JC7_MEDFIM")[1]),ACVerSX3C("JCH_QTD"),Space(TamSx3("JC7_SITUAC")[1])})
oListOrig:bLine := {|| {;
aListOrig[oListOrig:nAT,01],;
aListOrig[oListOrig:nAT,02],;
aListOrig[oListOrig:nAT,03],;
aListOrig[oListOrig:nAT,04],;
aListOrig[oListOrig:nAT,05],;
aListOrig[oListOrig:nAT,06]}}

Return Nil 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Aca671Leg ºAutor  ³Denis D. Almeida    º Data ³  16/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Legenda Demonstrando se o Curso Padrão já possui C. Vigentesº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa671                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Aca671Leg
Local aLegenda	:= { {"BR_VERDE", STR0065 },{"BR_AMARELO", STR0066 },{"BR_PRETO", STR0067 } } //"Curso com Grade Ativa"###"Curso sem Grade Ativa - Sem Curso Vigente"###"Versao de Curso não Ativa"
BrwLegenda(STR0041,STR0068,aLegenda) //"Curso Padrão"###"Legenda"
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACFilComb ºAutor  ³Denis D. Almeida    º Data ³  28/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza valores dos ComboBox conforme seleção do usuário   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACFilComb(cVariabl,cType,cCodAn)

Local lRet    	:= .T.
Local cCodCur 	:= ""
Local nCont     := 0
Local aSemestre := {}
Local cArqTRB  	:= ""
Local cInd1TRB 	:= ""
Local cInd2TRB  := ""
Local cSem     	:= ""
Local i         := 0
Local lValSitV  := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem de Arquivo de Trabalho para inclusao de Disciplinas Externas - Disciplinas Cursadas em Outras Instituições³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTRB := {	{ "JD1_ITEM"  , "C", iif(JD1->(FieldPos("JD1_ITEM")) > 0,TamSX3("JD1_ITEM")[1],2), 0 },;
{ "JD1_NUMRA" , "C", iif(JD1->(FieldPos("JD1_NUMRA")) > 0,TamSX3("JD1_NUMRA")[1],15), 0 },;
{ "JD1_CODCUR", "C", TamSX3("JD1_CODCUR")[1], 0 },;
{ "JD1_PERLET", "C", TamSX3("JD1_PERLET")[1], 0 },;
{ "JD1_HABILI", "C", TamSX3("JD1_HABILI")[1], 0 },;
{ "JD1_DISCIP", "C", TamSX3("JD1_DISCIP")[1], 0 },;
{ "JD1_DISEXT", "C", TamSX3("JD1_DISEXT")[1], 0 },;
{ "JD1_CARGA" , "N", TamSX3("JD1_CARGA")[1] , TamSX3("JD1_CARGA")[2] },;
{ "JD1_NOTA"  , "N", TamSX3("JD1_NOTA")[1]  , TamSX3("JD1_NOTA")[2]  },;
{ "JD1_CONCEI", "C", TamSX3("JD1_CONCEI")[1], 0 },;
{ "JD1_CODINS", "C", TamSX3("JD1_CODINS")[1], 0 },;
{ "JD1_NOMINS", "C", TamSX3("JD1_NOMINS")[1], 0 },;
{ "JD1_CURPAD", "C", TamSX3("JD1_CURPAD")[1], 0 },;
{ "JD1_DELET" , "C", 1, 0 } }

Default cCodAn := Space(Tamsx3("JCS_CODIGO")[1])
// Verifica se o Arquivo de Trabalho esta Aberto para posteriormente fecha-lo
If !Empty(Select("TRB"))
	dbSelectArea("TRB")
	dbCloseArea()
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se houve selecao de RA por parte do usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !Empty(cVariabl) 
	
	CursorWait()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua busca na JA2 para certificar-se que o Código em questão trata-se de Externo ou Aluno³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JA2->( dbSetOrder(1) )
	JA2->( dbSeek(xFilial("JA2")+cVariabl) )
	
	if JA2->( Found() )
		cTpSelec := STR0044 //"Aluno"
		cANome := Posicione("JA2",1,xFilial("JA2")+cAluno,"JA2_NOME")
		oANome:Refresh()
	else
		cTpSelec := STR0045 //"Externo"
		cANome := Posicione("JCR",1,xFilial("JCR")+cAluno,"JCR_NOME")
		oANome:Refresh()
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera aCols contendo todos os Semestres³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsTot := {}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zera Arrays conforme troca de Alunos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsJGX   := {}
	aHeaderJGX := {}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria o Arquivo de Trabalho das disciplinas equivalentes de outras instituicoes. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cArqTRB := CriaTrab(aCampoTRB, .T.)
	dbUseArea(.T.,,cArqTRB,"TRB",.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice 1 do Arquivo de Trabalho.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cInd1TRB := CriaTrab(Nil, .F.)
	IndRegua("TRB",cInd1TRB,"JD1_NUMRA + JD1_CODCUR + JD1_PERLET + JD1_HABILI + JD1_DISCIP + JD1_ITEM",,,STR0010)  // "Criando indice do Arquivo de Trabalho"
	dbClearIndex()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice 2 do Arquivo de Trabalho.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cInd2TRB := CriaTrab(Nil, .F.)
	IndRegua("TRB",cInd2TRB,"JD1_NUMRA + JD1_CURPAD + JD1_PERLET + JD1_HABILI + JD1_DISCIP + JD1_ITEM",,,STR0010)  // "Criando indice do Arquivo de Trabalho"
	dbClearIndex()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre os indices do Arquivo de Trabalho.                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSetIndex(cInd1TRB + OrdBagExt())
	dbSetIndex(cInd2TRB + OrdBagExt())
	
	Do Case
		Case cType == "1" // Combo de Cursos Origem
			aCurOri 	:= {}
			cPLetD  	:= Space(TamSx3("JBE_PERLET")[1])
			cTurmD      := Space(TamSx3("JBE_TURMA")[1])
			// Limpa valores das variaveis relativas aos filtros
			cCDest 		:= Space(TamSx3("JAF_COD")[1])
			cCDestNome  := Space(TamSx3("JAF_DESC")[1])
			oCDest:Refresh()
			oCDestNome:Refresh()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Limpa valores correspondentes ao Curso Padrão, referentes à seleção efetuada enteriormente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AC671FcP( @aListDes, @oListDes, @cCDest, @cAno, @cPerio )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrega ComboBox com cursos de Origem³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBE->( dbSetOrder(1) )
			JBE->( dbSeek(xFilial("JBE") + Alltrim(cVariabl) ) )
			// Lista Cursos Ativos do Aluno
			while JBE->( !eof() .and. JBE_FILIAL+Alltrim(JBE_NUMRA) == xFilial("JBE")+Alltrim(cVariabl))
				if JBE->JBE_ATIVO == "1" .and. JBE->JBE_SITUAC == "2" .or. (JBE->JBE_ATIVO == "4" .or. JBE->JBE_ATIVO == "7" .or. JBE->JBE_ATIVO == "9")
					if cCodCur <> JBE->JBE_CODCUR
						aAdd(aCurOri , JBE->JBE_CODCUR+" - "+Padr(Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_DESC"),35) )
						aAdd(aHabOr ,  JBE->JBE_HABILI+Space(1)+Padr(Posicione("JDK",1,xFilial("JDK")+JBE->JBE_HABILI,"JDK_DESC"),35) )
						cUniOrig := Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_UNIDAD"),"JA3_DESLOC")
						cTurOrig := Tabela("F5",Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR,"JAH_TURNO"),.F.)
						cCodCur := JBE->JBE_CODCUR
						if (JBE->JBE_ATIVO == "4" .or. JBE->JBE_ATIVO == "7" .or. JBE->JBE_ATIVO == "9")
							// Perlet de Origem
							cPLetD := Space(1)+JBE->JBE_PERLET
							oPLetD:Refresh()
							cTurmD := Space(1)+JBE->JBE_TURMA
							oTurmD:Refresh() 
							lValSitV := .T.
						endif
						nCont++
					endif
				endif
				JBE->( dbSkip() )
			end
			
			// Desabilita ComboBox no caso de só existir um retorno - Um Curso de origem ativo
			if nCont == 1
				oCurOri:Disable()
				oHabOr:Disable()
			endif
			// Se existirem valores relativos ao aluno - Cursos de Origem - Traz valores na ComboBox
			if nCont > 0
				oCurOri:aItems := aCurOri
				oCurOri:SetFocus()
				oCurOri:bChange := {|| ACTrChkPer( cVariabl, Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1]) ) }
				oCurOri:Refresh()
				// Habilitacao de Origem
				oHabOr:aItems := aHabOr
				oHabOr:Refresh()
				// Perlet de Origem 
				if !lValSitV
				cPLetD := Space(1)+Posicione("JBE",3,xFilial("JBE") + "1" + cVariabl + Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1]),"JBE_PERLET")
				oPLetD:Refresh()
				cTurmD := Space(1)+Posicione("JBE",3,xFilial("JBE") + "1" + cVariabl + Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1]),"JBE_TURMA")
				oTurmD:Refresh()
				endif
			else
				AADD( aCurOri, Space(TamSX3("JBE_CODCUR")[1]) ) // Alimenta Combo em branco
				oCurOri:aItems := aCurOri
				oCurOri:Refresh()
				cPLetD := ""	// Perlet de Origem
				oPLetD:Refresh()
			endif
			lRetorn := .T.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrega ListBox com informações relativas ao Curso de origem do aluno Grade curricular de Origem³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if cTpSelec == STR0044 //"Aluno"
				// Aluno sem alocação de origem
				if Empty(cCurOri)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Em caso de Externo Limpa campos relativos a Origem³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aCols     := {}
					aListOrig := {}
					aCursP    := {}
					aCurOri   := {}
					aHabOr    := {}
					oListOrig:SetArray(aListOrig)
					Aadd(aListOrig,{Space(TamSx3("JBE_PERLET")[1]),Space(TamSx3("JC7_DISCIP")[1]),Space(TamSx3("JAE_DESC")[1]),Space(TamSx3("JC7_MEDFIM")[1]),Space(TamSx3("JCH_QTD")[1]),Space(TamSx3("JC7_SITUAC")[1])})
					oListOrig:bLine := {|| {;
					aListOrig[oListOrig:nAT,01],;
					aListOrig[oListOrig:nAT,02],;
					aListOrig[oListOrig:nAT,03],;
					aListOrig[oListOrig:nAT,04],;
					aListOrig[oListOrig:nAT,05],;
					aListOrig[oListOrig:nAT,06]}}
					oListOrig:Refresh()
					// Alimenta Combo com Curso Padrão
					AAdd( aCursP, Space(Tamsx3("JAF_DESC")[1]) )
					oCursP:aItems := aCursP
					oCursP:Disable()
					oCursP:Refresh()
					// Limpa Curso Vigente
					AADD( aCurOri, Space(TamSX3("JBE_CODCUR")[1]) ) // Alimenta Combo em branco
					oCurOri:aItems := aCurOri
					oCurOri:Refresh()
					cPLetD := ""	// Perlet de Origem
					oPLetD:Refresh()
					// Turma Origem
					cTurmD := Space(Tamsx3("JBE_TURMA")[1])
					oTurmD:Refresh()
					// Habilitacao de Origem
					AADD( aHabOr, Space(TamSX3("JBE_HABILI")[1]) ) // Alimenta Combo em branco
					oHabOr:aItems := aHabOr
					oHabOr:Refresh()
					// Unidade e Turno de Origem
					cUniOrig := Space(TamSX3("JA3_DESLOC")[1])
					oUniOrig:Refresh()
					cTurOrig := Space(TamSX3("JA3_DESLOC")[1])
					oTurOrig:Refresh()
					// Ano e Periodo de Origem
					cAnoOrig := Space(4)
					oAnoOrig:Refresh()
					cPerOrig := Space(TamSX3("JAR_PERIOD")[1])
					oPerOrig:Refresh()
					lRet := .F.
				endif
				
				if lRet
					JAS->( dbSetOrder(1) )
					JAS->( dbSeek(xFilial("JAS")+Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1]) ) )
					
					if !Empty(Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1]))
						aListOrig  := {}
						aCursP     := {}
						
						while JAS->( !eof() .and. JAS_FILIAL + JAS_CODCUR == xFilial("JAS") + Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1]) )
							//Posicione("JAR",1,xFilial("JAR")+Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1])+JAS->JAS_PERLET,"JAR_DPERLE")
							AAdd( aListOrig, { JAS->JAS_PERLET,;
							JAS->JAS_CODDIS,;
							Posicione("JAE",1,xFilial("JAE")+JAS->JAS_CODDIS,"JAE_DESC"),;
							Transform(Posicione("JC7",4,xFilial("JC7")+cVariabl+Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1])+JAS->JAS_CODDIS,"JC7_MEDFIM"),PesqPict("JC7","JC7_MEDFIM")),;
							Transform(Posicione("JCH",2,xFilial("JCH")+cVariabl+Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1])+JAS->JAS_PERLET+JAS->JAS_HABILI+Posicione("JBE",3,xFilial("JBE") + "1" + cVariabl + Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1]),"JBE_TURMA")+JAS->JAS_CODDIS,"JCH_QTD"),PesqPict("JC7","JC7_MEDFIM")),;
							iif(Empty(AcaX3Combo("JC7_SITUAC",Posicione("JC7",4,xFilial("JC7")+cVariabl+Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1])+JAS->JAS_CODDIS,"JC7_SITUAC"))),;
							"A CURSAR",;
							AcaX3Combo("JC7_SITUAC",Posicione("JC7",4,xFilial("JC7")+cVariabl+Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1])+JAS->JAS_CODDIS,"JC7_SITUAC"))) } )
							
							JAS->( dbSkip() )
						end
						
						if Len(aListOrig) > 0
							// Alimenta Combo com Curso Padrão
							AAdd( aCursP, Posicione("JAH",1,xFilial("JAH")+Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1]),"JAH_CURSO")+" - "+Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+Substr(cCurOri,1,TamSX3("JBE_CODCUR")[1]),"JAH_CURSO"),"JAF_DESC" ) )
							oCursP:aItems := aCursP
							oCursP:Disable()
							oCursP:SetFocus()
							oCursP:Refresh()
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Verificação do Ano letivo e Periodo relativos ao Curso Padrão de Origem³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							for i := 1 To Len(aCursP)
								AC671AnoOr( Substr(aCursP[i],1,TamSx3("JAF_COD")[1]) )
							next i
							// Grade do Curso de Origem
							oListOrig:SetArray(aListOrig)
							oListOrig:bLine := {|| {;
							aListOrig[oListOrig:nAT,01],;
							aListOrig[oListOrig:nAT,02],;
							aListOrig[oListOrig:nAT,03],;
							aListOrig[oListOrig:nAT,04],;
							aListOrig[oListOrig:nAT,05],;
							aListOrig[oListOrig:nAT,06]}}
							oListOrig:Refresh()
						else
							oListOrig:SetArray(aListOrig)
							Aadd(aListOrig,{Space(TamSx3("JBE_PERLET")[1]),Space(TamSx3("JC7_DISCIP")[1]),Space(TamSx3("JAE_DESC")[1]),Space(TamSx3("JC7_MEDFIM")[1]),Space(TamSx3("JCH_QTD")[1]),Space(TamSx3("JC7_SITUAC")[1])})
							oListOrig:bLine := {|| {;
							aListOrig[oListOrig:nAT,01],;
							aListOrig[oListOrig:nAT,02],;
							aListOrig[oListOrig:nAT,03],;
							aListOrig[oListOrig:nAT,04],;
							aListOrig[oListOrig:nAT,05],;
							aListOrig[oListOrig:nAT,06]}}
							oListOrig:Refresh()
						endif
					endif
				endif
			else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Em caso de Externo Limpa campos relativos a Origem³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aListOrig := {}
				aCursP    := {}
				aCurOri   := {}
				aHabOr    := {}
				oListOrig:SetArray(aListOrig)
				Aadd(aListOrig,{Space(TamSx3("JBE_PERLET")[1]),Space(TamSx3("JC7_DISCIP")[1]),Space(TamSx3("JAE_DESC")[1]),Space(TamSx3("JC7_MEDFIM")[1]),Space(TamSx3("JCH_QTD")[1]),Space(TamSx3("JC7_SITUAC")[1])})
				oListOrig:bLine := {|| {;
				aListOrig[oListOrig:nAT,01],;
				aListOrig[oListOrig:nAT,02],;
				aListOrig[oListOrig:nAT,03],;
				aListOrig[oListOrig:nAT,04],;
				aListOrig[oListOrig:nAT,05],;
				aListOrig[oListOrig:nAT,06]}}
				oListOrig:Refresh()
				// Alimenta Combo com Curso Padrão
				AAdd( aCursP, Space(Tamsx3("JAF_DESC")[1]) )
				oCursP:aItems := aCursP
				oCursP:Disable()
				oCursP:Refresh()
				// Limpa Curso Vigente
				AADD( aCurOri, Space(TamSX3("JBE_CODCUR")[1]) ) // Alimenta Combo em branco
				oCurOri:aItems := aCurOri
				oCurOri:Refresh()
				cPLetD := ""	// Perlet de Origem
				oPLetD:Refresh()
				// Turma Origem
				cTurmD := Space(Tamsx3("JBE_TURMA")[1])
				oTurmD:Refresh()
				// Habilitacao de Origem
				AADD( aHabOr, Space(TamSX3("JBE_HABILI")[1]) ) // Alimenta Combo em branco
				oHabOr:aItems := aHabOr
				oHabOr:Refresh()
				// Unidade e Turno de Origem
				cUniOrig := Space(TamSX3("JA3_DESLOC")[1])
				oUniOrig:Refresh()
				cTurOrig := Space(TamSX3("JA3_DESLOC")[1])
				oTurOrig:Refresh()
				// Ano e Periodo de Origem
				cAnoOrig := Space(4)
				oAnoOrig:Refresh()
				cPerOrig := Space(TamSX3("JAR_PERIOD")[1])
				oPerOrig:Refresh()
			endif
	EndCase
	
	CursorArrow()
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o momento em que deve se alimentar os campos Ano Destino e Periodo Destino - Filtros³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cAno   := Alltrim(Str(Year(dDatabase))) //Ano Destino - Filtro
cPerio := "01" //Periodo Destino - Filtro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ano Letivo onde ocorreu a primeira oferta do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oAno:bSetGet := {|u| If(PCount()>0,cAno:=u,cAno) }
oAno:Picture := PesqPict("JAR","JAR_ANOLET")
oAno:bWhen := {|| .T. }
oAno:Refresh()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Periodo Letivo onde ocorreu a primeira oferta do Curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPerio:bSetGet := {|u| If(PCount()>0,cPerio:=u,cPerio) }
oPerio:Picture := PesqPict("JAR","JAR_PERIOD")
oPerio:bWhen := {|| .T. }
oPerio:Refresh()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem Inicial da GetDados com valores correspondentes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lRet
	if Len(aListDes) > 0
		AC671FcP(aListDes, oListDes, cCDest, cAno, cPerio )
		AC671MntD( aListDes[oListDes:nAT,02],aListDes[oListDes:nAT,05],aListDes[oListDes:nAT,04],.F.,cAno )
	endif
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna valores dos campos Unidade e Turno e também zera o valor do campo cCDest Curso de Destino filtro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cUnidad := Space(TamSx3("JAH_UNIDAD")[1])
cTurno  := Space(TamSx3("JAH_TURNO")[1])
cCDest  := Space(TamSx3("JAH_CODIGO")[1])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Periodo Letivo onde ocorreu a primeira oferta do Curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oUnidad:bSetGet := {|u| If(PCount()>0,cUnidad:=u,cUnidad) }
oUnidad:Picture := PesqPict("JAR","JAH_UNIDAD")
oUnidad:bWhen := {|| .T. }
oUnidad:Refresh()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Periodo Letivo onde ocorreu a primeira oferta do Curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oCDest:bSetGet := {|u| If(PCount()>0,cCDest:=u,cCDest) }
oCDest:Picture := PesqPict("JAR","JAR_CODCUR")
oCDest:bWhen := {|| .T. }
oCDest:Refresh()    

oGet:oBrowse:SetFocus()
oGet:ForceRefresh()

Return lRet 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC671AnoOrºAutor  ³Denis D. Almeida    º Data ³  17/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Alimenta Ano e Periodo relativos ao Curso Padrão de Origem  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC671AnoOr( cCurPdrOr, lAnalise )
//Variaveis Locais da Funcao
Local cQuery 		:= ""
Local cArqTrb		:= CriaTrab(, .F. )

Default lAnalise    := .F.

cQuery := " select "
cQuery += "  	 jaf.jaf_cod, "
cQuery += " 	 jaf.jaf_desc, "
cQuery += " 	 jaf.jaf_area, "
cQuery += " 	 jaf.jaf_versao, "
cQuery += " 	 jaf.jaf_ativo, "
cQuery += " 	 jaf.jaf_carga, "
cQuery += " 	 jaf.jaf_carmin, "
cQuery += " 	 min(jar.jar_anolet) jar_anolet, "
cQuery += " 	 min(jar.jar_period) jar_period, "
cQuery += " 	 min(jar.jar_perlet) jar_perlet, "
cQuery += " 	 min(jar.jar_data1) jar_data1, "
cQuery += " 	 min(jar.jar_data2) jar_data2 "
cQuery += "    from "+RetSqlName("JAF")+" jaf left join "+RetSqlName("JAH")+" jah  "
cQuery += " 	 on  jaf_cod = jah_curso  "
cQuery += " 	 and jaf.jaf_filial = '"+xFilial("JAF")+"' "
cQuery += " 	 and jah.jah_filial = '"+xFilial("JAH")+"' "
cQuery += "      and jaf.d_e_l_e_t_<>'*' "
cQuery += "      and jah.d_e_l_e_t_<>'*' "
cQuery += "      left join "+RetSqlName("JAR")+" jar  "
cQuery += " 	 on jah_codigo = jar_codcur "
cQuery += " 	 and jar.jar_filial = '"+xFilial("JAR")+"' "
cQuery += "      and  jar.d_e_l_e_t_<>'*' "
cQuery += "  where jaf.jaf_cod in ('"+cCurPdrOr+"')  "
cQuery += " group by "
cQuery += "  	 jaf.jaf_cod, "
cQuery += " 	 jaf.jaf_desc, "
cQuery += " 	 jaf.jaf_area, "
cQuery += " 	 jaf.jaf_versao, "
cQuery += " 	 jaf.jaf_ativo, "
cQuery += " 	 jaf.jaf_carga, "
cQuery += " 	 jaf.jaf_carmin "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )

(cArqTrb)->( DbGoTop() )
while (cArqTrb)->( !eof() )
	if !lAnalise
		cAnoOrig := (cArqTrb)->JAR_ANOLET
		cPerOrig := (cArqTrb)->JAR_PERIOD
	else
		cAno   := (cArqTrb)->JAR_ANOLET
		cPerio := (cArqTrb)->JAR_PERIOD
	endif
	(cArqTrb)->( dbSkip() )
end
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ano Letivo onde ocorreu a primeira oferta do Curso³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lAnalise
	oAnoOrig:bSetGet := {|u| If(PCount()>0,cAnoOrig:=u,cAnoOrig) }
	oAnoOrig:Picture := PesqPict("JAR","JAR_ANOLET")
	oAnoOrig:bWhen := {|| .F. }
	oAnoOrig:Refresh()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Periodo Letivo onde ocorreu a primeira oferta do Curso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPerOrig:bSetGet := {|u| If(PCount()>0,cPerOrig:=u,cPerOrig) }
	oPerOrig:Picture := PesqPict("JAR","JAR_PERIOD")
	oPerOrig:bWhen := {|| .F. }
	oPerOrig:Refresh()
else
	oAno:bWhen := {|| .F. }
	oAno:Refresh()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Periodo Letivo onde ocorreu a primeira oferta do Curso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPerio:bWhen := {|| .F. }
	oPerio:Refresh()
endif

Return




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACTrChkPerºAutor  ³Denis D. Almeida    º Data ³  28/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Seleciona em caso de troca de curso do combo, a qual perlet º±±
±±º          ³foi efetuada a alocação                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACTrChkPer( cNumra,cOper )
Local lRet 		:= .T.
cPLetD := Posicione("JBE",3,xFilial("JBE")+"1"+cNumra+cOper,"JBE_PERLET")
oPLetD:Refresh()
Return lRet  




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACFilPdr  ºAutor  ³Denis D. Almeida    º Data ³  16/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra Cursos Padrões e suas versões disponíveis            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACFilPdr(aListDes, oListDes, cCDest, cAno, cPerio, lDblClick )

Local lRet 	   := .T.
Local cCurso   := ""  

Default lDblClick := .F.
// Atribui valor do Curso padrão a variável
cCurso  := cCDest

if !Empty(cAno) .and. !Empty(cPerio)    
    CursorWait()
	
	if cPerio > "02"
		MsgStop(STR0118) //"Deve-se informar o Período do Ano, sendo que o mesmo não pode ser superior a dois !"
		lRet := .F.
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chamada de função responsável pela alimentação do ListBox ³
	//³contendo os Cursos Padrões cadastrados na Base de Dados.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	lTotValue := AC671FcP( aListDes, oListDes, cCDest, cAno, cPerio, lDblClick )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtro relacionado aos valores digitados em tempo de execução na GetDados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lTotValue
		if Len(aListDes) > 0
			if Empty(cCDest)
				cCurso := aListDes[oListDes:nAT,02] //Recebe o valor setado no ListBox
			endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta GetDados com valores correspondentes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AC671MntD( cCurso,cPerio,Posicione("JAF",6,xFilial("JAF")+"1"+cCurso,"JAF_VERSAO"),.F.,cAno )
		endif
	else
		if Len(aListDes) > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta GetDados com valores correspondentes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AC671MntD( aListDes[oListDes:nAT,02],aListDes[oListDes:nAT,05],aListDes[oListDes:nAT,04],.F.,cAno )
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta GetDados com valores correspondentes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AC671MntD( aListDes[oListDes:nAT,02],aListDes[oListDes:nAT,05],aListDes[oListDes:nAT,04],.F.,cAno )
		endif
	endif
	CursorArrow()
endif  
                  
Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC671FcP  ºAutor  ³Denis D. Almeida    º Data ³  12/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua filtros verificando os Cursos Padrões disponíveis    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC671FcP( aListDes, oListDes, cCDest, cAno, cPerio, lDblClick )

//Variaveis Locais da Funcao
Local cQuery 		:= ""
Local cArqTrb		:= CriaTrab(, .F. )
Local cQry          := ""
Local cQry2         := ""
Local cCursoFil     := ""

Default cAno        := Space(TamSx3("JAR_ANOLET")[1])
Default cPerio      := Space(TamSx3("JAR_PERIOD")[1])

CursorWait()
if Empty(cCodAn)
	if !Empty(cAno) .and. !Empty(cPerio)
		if !Empty(cUnidad) .or. !Empty(cTurno)
			if Empty(cTurno)
				cTurno := "001"
			else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza campo relativo aoTurno durante filtro efetuado pela consulta SXB³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oTurn:bSetGet := {|u| If(PCount()>0,Tabela("F5",cTurno,1):=u,Tabela("F5",cTurno,.F.)) }
				oTurn:Picture := PesqPict("JAH","JAH_TURNO")
				oTurn:bWhen := {|| .F. }
				oTurn:Refresh()
			endif
			// Caso não tenha sido selecionada nehuuma unidade - primeira interacao
			cQry2 += " (jah.jah_unidad = '"+cUnidad+"') and (jah.jah_turno = '"+cTurno+"') or (jah.jah_codigo is null)"
		endif
		cQry := " having (min(jar.jar_anolet) = '"+cAno+"' and min(jar.jar_period) = '"+cPerio+"') "
		cQry += " or (min(jar.jar_anolet) is null or min(jar.jar_period) is null) "
		cQry += " order by jaf.jaf_cod, jaf.jaf_desc "
	endif
else
	cCDest := Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_CURPAD")
	cAno   := Space(Tamsx3("JAR_ANOLET")[1]) //Ano Destino - Filtro
	cPerio := Space(Tamsx3("JAR_PERIOD")[1]) //Periodo Destino - Filtro
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ano Letivo onde ocorreu a primeira oferta do Curso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oAno:bSetGet := {|u| If(PCount()>0,cAno:=u,cAno) }
	oAno:Picture := PesqPict("JAR","JAR_ANOLET")
	oAno:bWhen := {|| .F. }
	oAno:Refresh()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Periodo Letivo onde ocorreu a primeira oferta do Curso ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPerio:bSetGet := {|u| If(PCount()>0,cPerio:=u,cPerio) }
	oPerio:Picture := PesqPict("JAR","JAR_PERIOD")
	oPerio:bWhen := {|| .F. }
	oPerio:Refresh()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Insere Ano Letivo com relacao ao Curso Padrao informado anteriormente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !Empty(cCDest)
		AC671AnoOr( cCDest,.T. )
	endif
endif    

cQuery := " select distinct "
cQuery += "      jaf.jaf_cod, "
cQuery += "      jaf.jaf_desc, "
cQuery += "      jaf.jaf_area, "
cQuery += "      jaf.jaf_versao, "
cQuery += "      jaf.jaf_ativo, "
cQuery += "      jaf.jaf_carga, "
cQuery += "      jaf.jaf_carmin, "
cQuery += "      jaf.jaf_ativo, "
cQuery += "      min(jar.jar_anolet) jar_anolet, "
cQuery += "      min(jar.jar_period) jar_period, "
cQuery += "      min(jar.jar_data1) jar_data1, "
cQuery += "      min(jar.jar_data2) jar_data2  "
cQuery += "    from "+RetSqlName("JAF")+" jaf left join "+RetSqlName("JAH")+" jah " 
cQuery += "      on jaf.jaf_cod = jah.jah_curso "
cQuery += "      left join "+RetSqlName("JAR")+" jar "
cQuery += "      on jah.jah_codigo = jar.jar_codcur "
cQuery += "     and jah.jah_filial='"+xFilial("JAH")+"' "
cQuery += "     and jah.d_e_l_e_t_<>'*' "
cQuery += "     and jar.jar_filial='"+xFilial("JAR")+"' "
cQuery += "     and jar.d_e_l_e_t_<>'*' "  
cQuery += "     and jaf.jaf_filial='"+xFilial("JAF")+"' and jaf.d_e_l_e_t_<>'*' "
cQuery += " where jaf.jaf_ativo in ('1')"
if Empty(cAno) .and. Empty(cQry)
	cQuery += " and jar.jar_anolet in ('"+Alltrim(Str(Year(dDatabase)))+"') " 
else
	cQuery += " and jar.jar_anolet in ('"+cAno+"') " 
endif
if !Empty(cCDest)
	cQuery += "  and jaf.jaf_cod in ('"+cCDest+"')  "
endif                                                    
if !Empty(cCDest) .and. !Empty(cQry2)
	cQuery += " and "+cQry2+" " 
elseif !Empty(cQry2)
    cQuery += " and "+cQry2+" " 
endif                                                    
cQuery += " group by "
cQuery += " 	jaf.jaf_cod, "
cQuery += " 	jaf.jaf_desc, "
cQuery += " 	jaf.jaf_area, "
cQuery += " 	jaf.jaf_versao, "
cQuery += " 	jaf.jaf_ativo, "
cQuery += " 	jaf.jaf_carga, "
cQuery += " 	jaf.jaf_carmin, "
cQuery += " 	jaf.jaf_ativo "
if !Empty(cQry)
	cQuery += " 	,jah.jah_unidad, "
	cQuery += " 	 jah.jah_turno "
endif
cQuery += " "+cQry+" "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )

aListDes := {}

(cArqTrb)->( DbGoTop() )	
while (cArqTrb)->( !eof() )
	if cCursoFil <> (cArqTrb)->JAF_COD
		AaDD( aListDes, { iif( Empty((cArqTrb)->JAR_ANOLET),oYellow,if((cArqTrb)->JAF_ATIVO == "1",oGreen,oBlack) ),;
		Alltrim((cArqTrb)->JAF_COD),;
		Substr(Posicione("JAF",1,xFilial("JAF")+(cArqTrb)->JAF_COD,"JAF_DESC" ),1,35),;
		(cArqTrb)->JAF_VERSAO,;
		(cArqTrb)->JAR_PERIOD,;
		(cArqTrb)->JAR_ANOLET,;
		Substr((cArqTrb)->JAR_DATA1,7,2)+"/"+Substr((cArqTrb)->JAR_DATA1,5,2)+"/"+Substr((cArqTrb)->JAR_DATA1,1,4),;
		Substr((cArqTrb)->JAR_DATA2,7,2)+"/"+Substr((cArqTrb)->JAR_DATA2,5,2)+"/"+Substr((cArqTrb)->JAR_DATA2,1,4) } ) // Dados relativos ao Curso em questão
		cCursoFil := (cArqTrb)->JAF_COD
	endif
	(cArqTrb)->( dbSkip() )
end
// Reordena o Array - Versao
aListDes := aSort( aListDes,,, { |x,y| x[2] < y[2] } )

//Verifica se a Query retornou informações relativas aos Filtros executados
if (cArqTrb)->( !eof() )
	Aviso(STR0124,STR0125,{"OK"}) //"Atenção"###"Informações relativas a Curso Padrão não encontradas com os parâmetros indicados nos filtros !"
endif

// Verifica se existem valores para posterior montagem de ListBox
if !Len(aListDes) > 0
	aadd( aListDes, {oGreen,"","","","","","",""} )
endif

if Len(aListDes) > 0	
	oListDes:SetArray(aListDes)						
	oListDes:bLine := {|| { iif(!Empty(aListDes[1,2]),aListDes[oListDes:nAT,01],oBlack),;
	iif(!Empty(aListDes[1,2]),aListDes[oListDes:nAT,02],Space(TamSX3("JAF_COD")[1])),;
	iif(!Empty(aListDes[1,2]),aListDes[oListDes:nAT,03],Space(TamSX3("JAF_DESC")[1])),;
	iif(!Empty(aListDes[1,2]),aListDes[oListDes:nAT,04],Space(TamSX3("JAF_VERSAO")[1])),;
	iif(!Empty(aListDes[1,2]),aListDes[oListDes:nAT,05],Space(TamSX3("JAR_PERIOD")[1])),;
	iif(!Empty(aListDes[1,2]),aListDes[oListDes:nAT,06],Space(TamSX3("JAR_ANOLET")[1])),;
	iif(!Empty(aListDes[1,2]),aListDes[oListDes:nAT,07],Space(TamSX3("JAR_DATA1")[1])),;
	iif(!Empty(aListDes[1,2]),aListDes[oListDes:nAT,08],Space(TamSX3("JAR_DATA2")[1])) }}	
	 	
	oListDes:bChange := {|| iif(!Empty(aListDes[1,2]),AC671MntD( 	aListDes[oListDes:nAT,02],;   // Curso
										aListDes[oListDes:nAT,05],;   // Periodo Letivo
										aListDes[oListDes:nAT,04],;   // Versao
										.F.,;
										aListDes[oListDes:nAT,06] ),Aviso(STR0126,STR0127,{"OK"}) ) } // Anolet      	 //"Aviso"###"Problemas de processamento !Favor efetue os filtros novamente !"
	oListDes:Refresh()
 else
	Aadd(aListDes,{ oGreen,;
	Space(TamSX3("JAF_COD")[1]),;
	Space(TamSX3("JAF_DESC")[1]),; 
	Space(TamSX3("JAF_VERSAO")[1]),;
	Space(TamSX3("JAR_PERIOD")[1]),;	
	Space(TamSX3("JAR_ANOLET")[1]),;
	Space(TamSX3("JAR_DATA1")[1]),;
	Space(TamSX3("JAR_DATA2")[1]) })
	oListDes:SetArray(aListDes)
	oListDes:bLine := {|| {aListDes[oListDes:nAT,01],;
	aListDes[oListDes:nAT,02],;
	aListDes[oListDes:nAT,03],;
	aListDes[oListDes:nAT,04],;
	aListDes[oListDes:nAT,05],;
	aListDes[oListDes:nAT,06],;
	aListDes[oListDes:nAT,07],;
	aListDes[oListDes:nAT,08] }}		
	oListDes:Refresh()
endif
CursorArrow()
if lDblClick
	_oDlgSxb:End()	
endif

Return iif(Len(aListDes) > 0,.T.,.F.) 




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Acaa671ExtºAutor  ³Denis D. Almeida    º Data ³  23/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua chamada de rotina para inclusão de Externos          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AcAA671Ext()

Local lRet   	:= .T.
Local nReq   	:= 0
Local cQuery 	:= ""
Local cArqTrb	:= CriaTrab(, .F. )
Local cAlias 	:= "JCR"
Local nOpc      := 3
Local aRotAnt   := {} 

Private aSize     := MsAdvSize(,.F.,430)
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() // devolve o tamanho da tela atualmente no micro do usuario
Private cCadastro := ""//"Cadastro da Analise curricular
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zera valores relacionados ao aRotina salvando-os em um array Temporário³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotAnt := aClone(aRotina)
aRotina := {}
aRotina := {     { , , 0, 1 },;	// Pesquisar
				 { , , 0, 2 },;	// Visualizar
				 { , , 0, 3 },;	// Incluir
				 { , , 0, 4 },;	// Alterar
				 { , , 0, 5 } }	// Excluir

cCadastro := STR0006

Aadd( aObjects, { 315,  70, .T., .t. } )
aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

if !Empty(cAluno)
	cQuery := "SELECT MAX(R_E_C_N_O_) REC "
	cQuery += "FROM "+RetSqlName("JCR")+" "
	cQuery += "WHERE JCR_FILIAL='"+xFilial("JCR")+"' "
	cQuery += "AND  D_E_L_E_T_<>'*' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "REC", "N", 10, 0 )
	
	nReq := ( cArqTrb )->REC
	
	( cArqTrb )->( dbCloseArea() )
	dbSelectArea("JCR")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Efetua chamada da rotina de Cadastro de Externos através da Análise Curricular³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACA660Inc( cAlias, nReq+1, nOpc  )
	
endif
aRotina := aClone(aRotAnt)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC671MntD ºAutor  ³Denis D. Almeida    º Data ³  29/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera informações relativas ao aCols e aHeader               º±±
±±º          ³Carga inicial                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                         	
Function AC671MntD( cCurso,cSemestre,cVersao,lMontHead, cAnolet )

Local aDadosJCT 	:= {}
Local lLJAYVazia
Local cKeyJAY       := ""
Local nX			:= 0
Local nInd          := 0
Local nOpc          := 4
Local cAlias        := "JAY"
Local cLinhaOk      := ""
Local cTudoOk       := ""
Local nY            := 0
Local cSitDis       := ""
Local lTemGrade
Local nNota			:= 0
Local cConcei 		:= ""
Local cCodIns 		:= ""
Local cAnoIns 		:= ""
Local cDesMCo 		:= ""
Local cJustif 		:= ""
Local cRA     		:= cAluno
Local nPosSit   	:= Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
Local nPosDisc  	:= Ascan(aHeader, { |x| x[2] == "JCT_DISCIP" })
Local j             := 0
Local aSem          := {}
Local cSem          := ""
Local i             := 0
Local aEquival      := {}
Local y             := 0
Local lAchouJCO     := .F.
Local cTpCurso      := Space(Tamsx3("JCT_TIPCUR")[1])
Local lExistJGX := TCCanOpen(RetSqlName("JGX"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve o tamanho da tela atualmente no micro do usuario.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSizeAut 	:= MsAdvSize()
Private aInfo     	:= {}
Private aPosObj   	:= {}
Private aObjects  	:= {}

Default cCurso      := ""
Default cVersao     := ""
Default cSemestre   := ""
Default cAnolet     := ""

cLinhaOk := "Ac671LinOk()"
cTudoOk  := "Ac671LinOk()"

DEFINE FONT oBold
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega definicoes de objetos para calculo automatico         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects, { 200, 200, .T., .T. })
aAdd( aObjects, { 130, 130, .T., .T. })

aInfo    := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects, .T. )
aPosGetD := { 10, 20, aPosObj[ 2, 4 ] - 18, aPosObj[ 2, 3 ] - 8 }

lVisual 	:= (nOpc == 2)
lInclui		:= (nOpc == 3)
lAltera		:= (nOpc == 4)
lExclui 	:= (nOpc == 5)

CursorWait()
if !Empty(cCurso)
	
	cKeyJAY := xFilial("JAY") + cCurso + cVersao
	aCols   := {}
	
	if Len(aListDes) > 0
		cCursoDes := aListDes[oListDes:nAT,02]
	endif

endif

dbSelectArea("JAY")		// Itens do Curso X Periodo Letivo
dbSetOrder(1)   		// Ordem: Codigo do Curso + Periodo Letivo

if !Empty(cCodAn)
	if !Empty(Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_CURSO"))
		aCombVig := {}
		aAdd( aCombVig, Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_CURSO")+" - "+Posicione("JAH",1,xFilial("JAH")+Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_CURSO"),"JAH_DESC") )
		//Se não encontrar vínculo do usuário na tabela de Corrdenadores libera o Acesso
		if Empty(cCoordUsr)
			oCombVig:aItems := aCombVig
			oCombVig:SetFocus()
			oCombVig:Refresh()
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Turma cadastrada na primeira interação da Analise ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if !Empty(Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_TURMA"))
			cTurmaVig := Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_TURMA")
		else
			cTurmaVig := Space(Tamsx3("JBE_PERLET")[1])
		endif
		
		if !lVigent .and. !lTurmCad
			oTurmaVig:bWhen := {|| .T. }
			oTurmaVig:Refresh()
		endif 
		
		oCDest:bWhen := {|| .F. }
		oCDest:SetFocus()
		
		oUnidad:bWhen := {|| .F. }
		oUnidad:SetFocus()
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Preenche o ComboBox dos Cursos Vigentes relacionados aos Curso Padrão em foco³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AC671SVig( cAno, cPerio, Substr(cUnidad,1,TamSx3("JAH_UNIDAD")[1]), Substr(cTurno,1,TamSx3("JAH_TURNO")[1]) ) // Carrega Cursos Vigentes no ComboBox Cursos de Destino
	endif
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenche o ComboBox dos Cursos Vigentes relacionados aos Curso Padrão em foco³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AC671SVig( cAno, cPerio, Substr(cUnidad,1,TamSx3("JAH_UNIDAD")[1]), Substr(cTurno,1,TamSx3("JAH_TURNO")[1]) ) // Carrega Cursos Vigentes no ComboBox Cursos de Destino
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Listagem de Semestres relativos ao Curso em foco no ListBox³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Empty(cCodAn)
	JAY->( dbSetOrder(1) )
	JAY->( dbSeek(xFilial("JAY") + cCurso + cVersao ) ) //Curso e Versao
	aSemestreL := {}
	aSem       := {}
	while JAY->( !eof() .and. JAY_FILIAL + JAY_CURSO + JAY_VERSAO == xFilial("JAY") + cCurso + cVersao )
		Aadd( aSemestreL, {JAY->JAY_PERLET} )
		JAY->( dbSkip() )
	end
	aSemestreL := aSort( aSemestreL,,, {|x,y| x[1] < y[1]} )
	Aadd( aSem, Space(TamSx3("JBE_PERLET")[1]) )
	for i := 1 To len(aSemestreL)
		if cSem <> aSemestreL[i,1]
			Aadd( aSem, aSemestreL[i,1] )
			cSem := aSemestreL[i,1]
		endif
	next i
	oSemestre:aItems := aSem
	oSemestre:bChange := {|| AC671LPeT( .F., .T.,lVigent ) }
	oSemestre:SetFocus()
	oSemestre:Refresh()
else
	aSemestre := {}
	if !Empty(Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_SERIE"))
		aAdd( aSemestre, Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_SERIE") )
	endif
	
	if Len(aSemestre) > 0
		oSemestre:aItems := aSemestre
		oSemestre:bChange := {|| AC671LPeT( .F., .T.,lVigent ) }
		oSemestre:Disable()
		oSemestre:SetFocus()
		oSemestre:Refresh()
	else
		cCurso  := Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_CURPAD")
		cVersao := Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_VERSAO")
		
		JAY->( dbSetOrder(1) )
		JAY->( dbSeek(xFilial("JAY") + cCurso + cVersao ) ) //Curso e Versao
		aSem       := {}
		while JAY->( !eof() .and. JAY_FILIAL + JAY_CURSO + JAY_VERSAO == xFilial("JAY") + cCurso + cVersao )
			Aadd( aSemestreL, {JAY->JAY_PERLET} )
			JAY->( dbSkip() )
		end
		aSemestreL := aSort( aSemestreL,,, {|x,y| x[1] < y[1]} )
		Aadd( aSem, Space(TamSx3("JBE_PERLET")[1]) )
		for i := 1 To len(aSemestreL)
			if cSem <> aSemestreL[i,1]
				Aadd( aSem, aSemestreL[i,1] )
				cSem := aSemestreL[i,1]
			endif
		next i
		oSemestre:aItems := aSem
		oSemestre:bChange := {|| AC671LPeT( .F., .T.,lVigent ) }
		oSemestre:Disable()
		oSemestre:SetFocus()
		oSemestre:Refresh()
	endif
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aHeader. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lMontHead
	dbSelectArea("SX3")
	dbSetOrder(1)
	dbSeek("JCT")
	
	While SX3->X3_ARQUIVO == "JCT" .And. SX3->( !Eof() )
		If !(Alltrim(X3_CAMPO) $ "JCT_CODIGO") .AND. X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
			Aadd(aHeader, {	AllTrim(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			SX3->X3_VALID,;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_ARQUIVO,;
			SX3->X3_CONTEXT } )
			
			aAdd( aDadosJCT, { X3_CAMPO, X3_CONTEXT } )
		EndIf
		
		SX3->( dbSkip() )
	EndDo
	
endif

if !Empty(cKeyJAY)
	
	dbSelectArea("JAY")
	dbSetOrder(1)
	If !lInclui
		While JAY->( !Eof() .And. JAY_CURSO + JAY_VERSAO == cKeyJAY )
			aAdd( aCols, Array(Len(aHeader)+1))
			For nX := 1 to Len(aCols[1])-1
				aCols[Len(aCols)][nX] := FieldGet( FieldPos(aDadosJCT[nX][1]) )
			Next nX
			aCols[Len(aCols)][Len(aHeader)+1] := .F.
			dbSkip()
		Enddo
	Endif
	
	If !Empty(cCursoDes)
		If lInclui .or. Empty(aCols)
			dbSelectArea(cAlias)
			dbSetOrder(1)          //cCurso,cPerlet,cHabili,cSemestre
			If dbSeek( cKeyJAY )
				
				ProcRegua(RecCount())
				
				While JAY->( !Eof() .And. Trim(xFilial("JAY") + JAY_CURSO + JAY_VERSAO ) = Trim( cKeyJAY ) )
					IncProc(STR0128) // Incrementa regua de processamento //"Processando Registros"
					cSitDis := Space(TamSX3("JCT_SITUAC")[1])
					lTemGrade := .F.
					Aadd(aCols, Array(Len(aHeader) + 1))
					
					if JC7->( dbSeek( xFilial("JC7")+cRA+JAY->JAY_CODDIS ) )
						While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_DISCIP == xFilial("JC7")+cRA+JAY->JAY_CODDIS )
							If ! (JC7->JC7_SITDIS $ "004;008;009")
								If ( AcaCurPad(JC7->JC7_CODCUR) == AcaCurPad(cCurso) .OR. JC7->JC7_SITUAC == "8") .AND. cSitDis <> "003" .AND. cSitDis <> "011"
									cSitDis := JC7->JC7_SITDIS
									nNota	:= JC7->JC7_MEDFIM
									cConcei := JC7->JC7_MEDCON
									cCodIns := JC7->JC7_CODINS
									cAnoIns := JC7->JC7_ANOINS
									cDesMCo := JC7->JC7_DESMCO
								ElseIf JC7->JC7_SITUAC == "2"
									cSitDis := "003"
									nNota	:= JC7->JC7_MEDFIM
									cConcei := JC7->JC7_MEDCON
									cCodIns := JC7->JC7_CODINS
									cAnoIns := JC7->JC7_ANOINS
									cDesMCo := JC7->JC7_DESMCO
								ElseIf JC7->JC7_SITUAC $ "345" .and. Empty(cSitDis)
									cSitDis := "002"
									nNota	:= JC7->JC7_MEDFIM
									cConcei := JC7->JC7_MEDCON
									cCodIns := JC7->JC7_CODINS
									cAnoIns := JC7->JC7_ANOINS
									cDesMCo := JC7->JC7_DESMCO
								EndIf
							EndIf
							JC7->( dbSkip() )
						EndDo
					endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se a disciplina não foi dispensada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !Empty(cRA)
						cQuery := "Select * "
						cQuery += "  from " + RetSqlName("JCO")
						cQuery += " where JCO_FILIAL = '" + xFilial("JCO") + "' "
						cQuery += "   and JCO_NUMRA  = '" + cRA + "' "
						cQuery += "   and JCO_DISCIP = '" + JAY->JAY_CODDIS + "' "
						cQuery += "   and D_E_L_E_T_ <> '*' "
						cQuery := ChangeQuery( cQuery )
						dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYJCO", .F., .F. )
						If QRYJCO->( !Eof() )
							cSitDis  := "003"
							nNota	 := QRYJCO->JCO_MEDFIM
							cConcei  := QRYJCO->JCO_MEDCON
							cCodIns  := QRYJCO->JCO_CODINS
							cAnoIns  := QRYJCO->JCO_ANOINS
							cDesMCo  := QRYJCO->JCO_DESMCO
							cTpCurso := QRYJCO->JCO_TIPCUR
							if JCO->( FieldPos( "JCO_MEMO1" ) > 0 )
								cJustif := MSMM( QRYJCO->JCO_MEMO1 )
							endif
							lAchouJCO := .T.
						Endif
						QRYJCO->( dbCloseArea() )
						dbSelectArea("JAS")
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se não encontrar registros na tabela JCO veriffica inclusões na tabela JCT³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					if !Empty(cCodAn)
						if !Empty(cRA) .and. !lAchouJCO
							cQuery := " select "
							cQuery += " jct.jct_perlet, "
							cQuery += " jct.jct_discip, "
							cQuery += " jct.jct_situac, "
							cQuery += " jct.jct_medfim, "
							cQuery += " jct.jct_medcon, "
							cQuery += " jct.jct_desmco, "
							cQuery += " jct.jct_codins, "
							cQuery += " jct.jct_anoins, "
							cQuery += " jct.jct_tipcur "
							cQuery += " from "+RetSqlName("JCT")+" jct, "
							cQuery += " "+RetSqlName("JCS")+" jcs "
							cQuery += " where jct.jct_filial='"+xFilial("JCT")+"' "
							cQuery += " and   jct.d_e_l_e_t_<>'*' "
							cQuery += " and   jcs_filial='"+xFilial("JCS")+"' "
							cQuery += " and   jcs.d_e_l_e_t_<>'*' "
							cQuery += " and   jct.jct_codigo = jcs.jcs_codigo "
							cQuery += " and   jcs.jcs_numra  = '"+cRA+"' "
							cQuery += " and   jcs.jcs_curpad = '"+cCursoDes+"' "
							cQuery += " and   jct.jct_discip = '"+JAY->JAY_CODDIS+"' "
							cQuery += " group by "
							cQuery += " jct.jct_perlet, "
							cQuery += " jct.jct_discip, "
							cQuery += " jct.jct_situac, "
							cQuery += " jct.jct_medfim, "
							cQuery += " jct.jct_medcon, "
							cQuery += " jct.jct_desmco, "
							cQuery += " jct.jct_codins, "
							cQuery += " jct.jct_anoins, "
							cQuery += " jct.jct_tipcur "
							cQuery := ChangeQuery( cQuery )
							dbUseArea( .t., "TopConn", TCGenQry(,,cQuery),"QRYJCT", .F., .F. )
							If QRYJCT->( !Eof() )
								cSitDis  := QRYJCT->JCT_SITUAC
								nNota	 := QRYJCT->JCT_MEDFIM
								cConcei  := QRYJCT->JCT_MEDCON
								cCodIns  := QRYJCT->JCT_CODINS
								cAnoIns  := QRYJCT->JCT_ANOINS
								cDesMCo  := QRYJCT->JCT_DESMCO
								cTpCurso := QRYJCT->JCT_TIPCUR
							endif
							QRYJCT->( dbCloseArea() )
							dbSelectArea("JAY")
						endif
					endif
					lTemGrade := !Empty( cSitDis )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se existem Equivalencias Especificas ou Primarias para o Aluno em questão³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aEquival := ACEquiValen( JAY->JAY_CODDIS )
					
					for y := 1 To Len(aEquival)
						cSitDis := aEquival[y,1]
						nNota	:= aEquival[y,2]
						cConcei := aEquival[y,3]
						cCodIns := aEquival[y,4]
						cAnoIns := aEquival[y,5]
						cDesMCo := aEquival[y,6]
					next y
					
					For nX := 1 To Len(aHeader)
						If aHeader[nX][2] == "JCT_DISCIP"
							aCols[Len(aCols)][nX] := JAY->JAY_CODDIS
						ElseIf aHeader[nX][2] == "JCT_DDISCI"
							aCols[Len(aCols)][nX] := Posicione("JAE",1,xFilial("JAE") + JAY->JAY_CODDIS,"JAE_DESC")
						ElseIf Alltrim(aHeader[nX][2]) == "JCT_CARGA"
							aCols[Len(aCols)][nX] := JAY->JAY_CARGA
						ElseIf aHeader[nX][2] == "JCT_PERLET"
							aCols[Len(aCols)][nX] := JAY->JAY_PERLET
						ElseIf aHeader[nX][2] == "JCT_SITUAC"
							aCols[Len(aCols)][nX] := if( lTemGrade, cSitDis, "010" )
						ElseIf aHeader[nX][2] == "JCT_DSITUA"
							aCols[Len(aCols)][nX] := Tabela( "F3", if( lTemGrade, cSitDis, "010" ), .F. )
						ElseIf aHeader[nX][2] == "JCT_TIPCUR"
							aCols[Len(aCols)][nX] := cTpCurso
						ElseIf aHeader[nX][2] == "JCT_DTIPCU"
							aCols[Len(aCols)][nX] := iif(!Empty(cTpCurso),Tabela("FC",cTpCurso,.F.),Space(Tamsx3("JCT_TIPCUR")[1]))
						ElseIf aHeader[nX][2] == "JCT_MATRIC"
							aCols[Len(aCols)][nX] := JAY->JAY_TIPO  //1=Obrigatorio;2=Optativo
						ElseIf aHeader[nX][2] == "JCT_MEDFIM"
							aCols[Len(aCols)][nX] := if( lTemGrade, nNota, 0 )
						ElseIf aHeader[nX][2] == "JCT_MEDCON"
							aCols[Len(aCols)][nX] := if( lTemGrade, cConcei, Space(TamSX3("JCT_MEDCON")[1]) )
						ElseIf aHeader[nX][2] == "JCT_DESMCO"
							aCols[Len(aCols)][nX] := if( lTemGrade, cDesMCo, Space(TamSX3("JCT_DESMCO")[1]) )
						ElseIf aHeader[nX][2] == "JCT_CODINS"
							aCols[Len(aCols)][nX] := if( lTemGrade, cCodIns, Space(TamSX3("JCT_CODINS")[1]) )
						ElseIf aHeader[nX][2] == "JCT_NOMINS"
							If lTemGrade
								if lMontHead
									aCols[Len(aCols)][nX] := Space(TamSX3("JCT_NOMINS")[1])
								else
									aCols[Len(aCols)][nX] := if(!Empty(cCodIns),Posicione( "JCL", 1, xFilial("JCL") + cCodIns, "JCL_NOME" ),"")
								endif
							Else
								aCols[Len(aCols)][nX] := Space(TamSX3("JCT_NOMINS")[1])
							EndIf
						ElseIf aHeader[nX][2] == "JCT_ANOINS"
							aCols[Len(aCols)][nX] := if( lTemGrade, cAnoIns, Space(TamSX3("JCT_ANOINS")[1]) )
						ElseIf aHeader[nX][2] == "JCT_JUSTIF"
							aCols[Len(aCols)][nX] := cJustif
						EndIf
					Next nX
					aCols[Len(aCols)][Len(aHeader) + 1] := .F.
					dbSelectArea(cAlias)
					dbSkip()
				EndDo
			Endif
		Endif
		
	Endif
Endif

if Empty( aCols )
	Aadd(aCols, Array(Len(aHeader) + 1))
	For nY := 1 To Len(aHeader)
		aCols[1][nY] := CriaVar(aHeader[nY][2])
	Next nY
	aCols[1][Len(aHeader) + 1] := .F.
endif

if !Empty(cCurso)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Salva Valores correspondentes ao aCols e aHeader Temporariamente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aColsT   	:= aClone(aCols)
	aHeaderT 	:= aClone(aHeader)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o aCols e o aHeader das equivalencias especias caso a tabela      ³
	//³ exista no dicionario de dados e o vetor de linhas da GetDados esteja vazio ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols  		:= {}
	aHeader 	:= {}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a tabela JGX existe na Base³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lExistJGX .and. len(aColsJGX) == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama funcao responsavel pelo cadastro de Equivalencias Especificas para o Aluno³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ACCriaJGX( cAluno, Substr(cCursoDes,1,TamSX3("JAR_CODCUR")[1]) )
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura os valores correspondentes ao aCols e aHeader iniciais³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols   	:= aClone(aColsT)
	aHeader 	:= aClone(aHeaderT)
endif
CursorArrow()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto GetDados - Montagem da GetDados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGet := MsGetDados():New(ACCalcTam(20), ACCalcTam(185), aPosObj[2,3]-aPosObj[2,1]+ACCalcTam(43), aPosObj[2,4]-ACCalcTam(5), 4,cLinhaOk,"AlwaysTrue" ,cTudoOk, .T., , , , , , , , , _oDlg )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Blocos de codigo para a EnchoiceBar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader := aClone(aHeader)
aCols := aClone(aCols)
oGet:oBrowse:lDisablePaint := .F.
oGet:ForceRefresh()

Return (Nil)

 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC671SVig ºAutor  ³Denis D. Almeida    º Data ³  29/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua Carga dos Cursos Vigentes realcionados ao curso      º±±
±±º          ³padrão na seleção do curso de origem                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC671SVig( cAletivo,cPeriodo, cUnid, cTurn, cCurVigFi, cType )

Local lRet 			:= .T.
Local cQuery 		:= ""
Local cArqTrb		:= CriaTrab(, .F. )

Default cUnid    	:= ""
Default cTurn    	:= ""
Default cCurVigFi   := ""
Default cType       := ""

cQuery := " SELECT "
cQuery += " 	JAR.JAR_CODCUR, "
cQuery += "  	JAH.JAH_DESC, "
cQuery += " 	JAR.JAR_DPERLE, "
cQuery += "     JAR.JAR_HABILI "
cQuery += "    FROM "+RetSqlName("JAR")+" JAR, "
cQuery += " 	"+RetSqlName("JBK")+" JBK, "
cQuery += " 	"+RetSqlName("JAH")+" JAH "
cQuery += "   WHERE JAR.JAR_FILIAL='"+xFilial("JAR")+"' "
cQuery += "     AND  JAR.D_E_L_E_T_<>'*'   "
cQuery += "     AND  JBK.JBK_FILIAL='"+xFilial("JBK")+"' "
cQuery += "     AND  JBK.D_E_L_E_T_<>'*' "
cQuery += "     AND  JAH.JAH_FILIAL='"+xFilial("JAH")+"' "
cQuery += "     AND  JAH.D_E_L_E_T_<>'*' "
cQuery += "     AND  JAR.JAR_CODCUR = JBK.JBK_CODCUR "
cQuery += "     AND  JAR.JAR_PERLET = JBK.JBK_PERLET "
cQuery += "     AND  JAR.JAR_CODCUR = JAH.JAH_CODIGO "
cQuery += "     AND  JAR.JAR_ANOLET = '"+cAletivo+"' "
cQuery += "     AND  JBK.JBK_ATIVO  = '1' "
cQuery += "     AND  JAR.JAR_PERIOD = '"+cPeriodo+"' "
if !Empty(cUnid)
	cQuery += "     AND  JAH.JAH_UNIDAD='"+Substr(cUnid,1,TamSX3("JAH_UNIDAD")[1])+"' "
endif
if !Empty(cTurn)
	cQuery += "     AND  JAH.JAH_TURNO='"+Substr(cTurn,1,TamSX3("JAH_TURNO")[1])+"' "
endif
if cTpSelec == STR0044 //"Aluno"
	if Len(aListDes) > 0
		if !Empty(aListDes[oListDes:nAT,02])
			cQuery += "     AND  JAH.JAH_CURSO='"+aListDes[oListDes:nAT,02]+"' "
		endif
	endif
else
	if Len(aListDes) > 0
		if !Empty(aListDes[oListDes:nAT,02])
			cQuery += "     AND  JAH.JAH_CURSO='"+aListDes[oListDes:nAT,02]+"' "
		endif
	endif
endif
cQuery += " GROUP BY "
cQuery += " 	JAR.JAR_CODCUR, "
cQuery += " 	JAH.JAH_DESC, "
cQuery += " 	JAR.JAR_DPERLE, "
cQuery += "  	JAR.JAR_HABILI "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )

if !Empty(cAletivo) .and. !Empty(cPeriodo)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o usuário esta entrando no sistema pelo código da Análise já efetuada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCombVig := {}
	aadd( aCombVig, Space(TamSX3("JAH_DESC")[1]) )
	(cArqTrb)->( dbGoTop() )
	while (cArqTrb)->( !eof() )
		aAdd(aCombVig , (cArqTrb)->JAR_CODCUR+" - "+(cArqTrb)->JAH_DESC )
		(cArqTrb)->( dbSkip() )
	end
endif

if Len(aCombVig) > 0
	if Empty(cCoordUsr)
		oCombVig:aItems := aCombVig
		oCombVig:bChange := {|| AC671LPeT( .T., .F.,lVigent ) }
		oCombVig:Refresh()
	endif
else
	if Empty(cCoordUsr)
		aCombVig := {}
		AADD( aCombVig, Space(TamSX3("JAH_TURNO")[1]) )
		oCombVig:aItems := aCombVig
		oCombVig:Refresh()
	endif
endif

// Fecha a area de trabalho e restaura area para evitar problemas relativos a desposicionamento na tabela
(cArqTrb)->( dbCloseArea() )
dbSelectArea("JAH")

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac671Disp     ³ Autor ³ Marcos Cesar     ³ Data ³ 06/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exige que o usuario informe a nota da disciplina dispensada³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac671Disp(ExpN1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 : 1 (Funcao chanada atraves da EnchoiceBar)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa671                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac671Disp(nChamada)

Local aArea        := GetArea()
Local cSituacao    := ""
Local cDisciplina  := ""
Local cCodIns      := Space(6)
Local cConceito    := Space( TamSX3("JCO_MEDCON")[1] )
Local cDesMCo      := Space( TamSX3("JCO_DESMCO")[1] )
Local cTipCur      := Space(3)
Local cDTipCu      := Space(30)
Local cAno         := Space(15)
Local cJustif	   := Space(80)
Local cNomIns      := ""
Local lRet         := .T.
Local lConceito    := .T.
Local lNota        := .T.
Local nNota        := 0
Local lDispensa	   := .T.
Local nOper        := 3

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza os campos na GetDados.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPosDisciplina := Ascan(aHeader, { |x| x[2] == "JCT_DISCIP" })
Local nPosSituacao   := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
Local nPosMedCon     := Ascan(aHeader, { |x| x[2] == "JCT_MEDCON" })
Local nPosDesMCo     := Ascan(aHeader, { |x| x[2] == "JCT_DESMCO" })
Local nPosTipCur     := Ascan(aHeader, { |x| x[2] == "JCT_TIPCUR" })
Local nPosDTipCu     := Ascan(aHeader, { |x| x[2] == "JCT_DTIPCU" })
Local nPosMedFim     := Ascan(aHeader, { |x| x[2] == "JCT_MEDFIM" })
Local nPosCodIns     := Ascan(aHeader, { |x| x[2] == "JCT_CODINS" })
Local nPosNomeIns    := Ascan(aHeader, { |x| x[2] == "JCT_NOMINS" })
Local nPosAnoIns     := Ascan(aHeader, { |x| x[2] == "JCT_ANOINS" })
Local nPosDesc       := Ascan(aHeader, { |x| x[2] == "JCT_DSITUA" })
Local nPosJustif	 := Ascan(aHeader, { |x| x[2] == "JCT_JUSTIF"  })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atribui um valor default para o parametro.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT nChamada := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem a situacao da disciplina.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSituacao := Iif(nChamada == 0, &(ReadVar()), aCols[n][nPosSituacao])

If cSituacao == "003"
	
	nNota           := aCols[n][nPosMedFim]
	cConceito       := aCols[n][nPosMedCon]
	cDesMCo			:= aCols[n][nPosDesMCo]
	if nPosTipCur > 0
		cTipCur			:= aCols[n][nPosTipCur]
		cDTipCu			:= aCols[n][nPosDTipCu]
	endif
	if nPosJustif > 0
		cJustif		:= aCols[n][nPosJustif]
	endif
	cCodIns         := aCols[n][nPosCodIns]
	cNomIns         := aCols[n][nPosNomeIns]
	cAno            := aCols[n][nPosAnoIns]
	cDisciplina     := aCols[n][nPosDisciplina]
	cNomeDisciplina := Posicione("JAE",1,xFilial("JAE") + cDisciplina,"JAE_DESC")
	lNota           := Iif(Empty(cConceito), .T., .F.)
	lConceito       := Iif(Empty(cConceito), .F., .T.)
	nOper			:= If( !Empty(cCodIns), 2, 1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Disponibiliza dialogo de dispensa de disciplina                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACDlgDisp( @cCodIns, @cNomIns, @cConceito, @cAno, cNomeDisciplina, @nNota, lNota, lConceito, @lRet, .F., @cDesMCo, @cTipCur, @cDTipCu, ,@nOper, @cJustif )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os campos na GetDados.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		aCols[n][nPosMedFim]  := nNota
		aCols[n][nPosMedCon]  := cConceito
		aCols[n][nPosDesMCo]  := cDesMCo
		if nPosTipCur > 0
			aCols[n][nPosTipCur]  := cTipCur
			aCols[n][nPosDTipCu]  := cDTipCu
		endif
		if nPosJustif > 0
			aCols[n][nPosJustif] := cJustif
		endif
		aCols[n][nPosCodIns]  := cCodIns
		aCols[n][nPosNomeIns] := cNomIns
		aCols[n][nPosAnoIns]  := cAno
		If nOper == 3
			aCols[n][nPosSituacao] := "010"
		Endif
		aCols[n][nPosDesc] := Tabela("F3", cSituacao, .F.)
	endif
	if FunName() == "ACAA671"
		// Inclui informações digitadas anteriormente para gerar historico de operações
		aAdd( aColsTmp, { cDisciplina, nNota, cConceito, cTipCur, cJustif, cCodIns, cAno, cSituacao, cDesMCo, cDTipCu, cNomIns } )
	endif
	RestArea(aArea)
	
ElseIf !Empty(nChamada)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A disciplina nao foi dispensada.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA670_01")
EndIf

if cSituacao == "010"
	
	nNota           := aCols[n][nPosMedFim]
	cConceito       := aCols[n][nPosMedCon]
	cDesMCo			:= aCols[n][nPosDesMCo]
	if nPosTipCur > 0
		cTipCur			:= aCols[n][nPosTipCur]
		cDTipCu			:= aCols[n][nPosDTipCu]
	endif
	if nPosJustif > 0
		cJustif		:= aCols[n][nPosJustif]
	endif
	cCodIns         := aCols[n][nPosCodIns]
	cNomIns         := aCols[n][nPosNomeIns]
	cAno            := aCols[n][nPosAnoIns]
	cDisciplina     := aCols[n][nPosDisciplina]
	cNomeDisciplina := Posicione("JAE",1,xFilial("JAE") + cDisciplina,"JAE_DESC")
	lNota           := Iif(Empty(cConceito), .T., .F.)
	lConceito       := Iif(Empty(cConceito), .F., .T.)
	nOper			:= If( !Empty(cCodIns), 2, 1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os campos na GetDados.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		aCols[n][nPosMedFim]  := nNota
		aCols[n][nPosMedCon]  := cConceito
		aCols[n][nPosDesMCo]  := cDesMCo
		if nPosTipCur > 0
			aCols[n][nPosTipCur]  := cTipCur
			aCols[n][nPosDTipCu]  := cDTipCu
		endif
		if nPosJustif > 0
			aCols[n][nPosJustif] := cJustif
		endif
		aCols[n][nPosCodIns]  := cCodIns
		aCols[n][nPosNomeIns] := cNomIns
		aCols[n][nPosAnoIns]  := cAno
		If nOper == 3
			aCols[n][nPosSituacao] := "010"
		Endif
		aCols[n][nPosDesc] := Tabela("F3", cSituacao, .F.)
	endif
	if FunName() == "ACAA671"
		// Inclui informações digitadas anteriormente para gerar historico de operações
		aAdd( aColsTmp, { cDisciplina, nNota, cConceito, cTipCur, cJustif, cCodIns, cAno, cSituacao, cDesMCo, cDTipCu, cNomIns } )
	endif
	RestArea(aArea)
	
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac671LinOkºAutor  ³Denis D. Almeida    º Data ³  30/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua validação das linhas                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac671LinOk()

Local lRet := .T. 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o usuário está tentando efetuar a inclusão de valores na GetDados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
if !GdDeleted(n)
	if Empty(GDFieldGet("JCT_DISCIP",n))
		Aviso(STR0069,"Não é permitida a dição de registros no aCols, somente sua alteração ! A linha inclusa será automaticamente deletada !",{STR0071})    //"Problema"###"Não é permitida a dição de registros no aCols, somente sua alteração !"###"OK"
		//Deleta automaticamente a linha do aCols inclusa incorretamente durante alteracoes na Analise de Grade Curricular
		if !GdDeleted(n)
			aCols[Len(aCols)][Len(aHeader) + 1] := .T.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Blocos de codigo para a EnchoiceBar³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aHeader := aClone(aHeader)
			aCols 	:= aClone(aCols)
			oGet:oBrowse:lDisablePaint := .F.
			oGet:ForceRefresh()
		endif
		lRet := .F.
	endif
endif

Return lRet  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC671SXB  ºAutor  ³Denis D. Almeida    º Data ³  12/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria Consulta customizada SXB j2d Curso Vigente             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC671SXB()

//Variaveis Locais da Funcao
Local aCombo1  		:= {""}
Local cCombo1
Local cEdit1   		:= Space(TamSX3("JAH_UNIDAD")[1])
Local lCheck1  		:= .T.
Local oCheck1
Local oEdit1
Local oListCDest
Local aListCDest 	:= {}
Local cFilter  		:= ""
Local cQuery 		:= ""
Local cArqTrb		:= CriaTrab(, .F. )
Local cChave        := ""
Local nOpc          := 0
Local oCombo1

// Variaveis Private da Funcao
Private _oDlgSxb


cQuery 	:= " SELECT  JAH.JAH_UNIDAD, "
cQuery 	+= " 	JA3.JA3_DESLOC,JAH.JAH_TURNO,SX5.X5_DESCRI "
cQuery 	+= "    FROM "+RetSqlName("JAH")+" JAH, "
cQuery 	+= " 	"+RetSqlName("JAR")+" JAR, "
cQuery 	+= " 	"+RetSqlName("JA3")+" JA3, "
cQuery 	+= " 	"+RetSqlName("SX5")+" SX5 "
cQuery 	+= "   WHERE JAH.JAH_FILIAL='"+xFilial("JAH")+"' "
cQuery 	+= "    AND  JAH.D_E_L_E_T_<>'*' "
cQuery 	+= "    AND  JAR.JAR_FILIAL='"+xFilial("JAR")+"' "
cQuery 	+= "    AND  JAR.D_E_L_E_T_<>'*' "
cQuery 	+= "    AND  SX5.X5_FILIAL='"+xFilial("SX5")+"' "
cQuery 	+= "    AND  SX5.D_E_L_E_T_<>'*' "
cQuery 	+= "    AND  JA3.JA3_FILIAL='"+xFilial("JA3")+"' "
cQuery 	+= "    AND  JA3.D_E_L_E_T_<>'*' "
cQuery 	+= "    AND  JAH.JAH_CODIGO = JAR.JAR_CODCUR "
cQuery 	+= "    AND  JAH.JAH_UNIDAD = JA3.JA3_CODLOC "
cQuery 	+= "    AND  JAH.JAH_TURNO  = SX5.X5_CHAVE "
cQuery 	+= "    AND  SX5.X5_TABELA  = 'F5' "
cQuery 	+= "    AND  JAR.JAR_ANOLET = '"+cAno+"' "
cQuery 	+= "    AND  JAR.JAR_PERIOD = '"+cPerio+"'     "
cQuery 	+= " GROUP BY "
cQuery 	+= " 	JAH.JAH_UNIDAD, "
cQuery 	+= " 	JAH.JAH_TURNO, "
cQuery 	+= " 	JA3.JA3_DESLOC, SX5.X5_DESCRI"
cQuery 	+= " ORDER BY "
cQuery 	+= " 	JAH.JAH_UNIDAD, "
cQuery 	+= " 	SX5.X5_DESCRI,JAH.JAH_TURNO,"
cQuery 	+= " 	JA3.JA3_DESLOC "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )

DEFINE MSDIALOG _oDlgSxb TITLE OemtoAnsi(STR0072) FROM ACCalcTam(209),ACCalcTam(222) TO ACCalcTam(560),ACCalcTam(680) PIXEL //"Consulta - Unidade X Turno - Análise de Grade Curricular"

// Cria as Groups do Sistema
@ ACCalcTam(147),ACCalcTam(000) TO ACCalcTam(165),ACCalcTam(237) LABEL "" PIXEL OF _oDlgSxb

// Cria Componentes Padroes do Sistema
@ ACCalcTam(002),ACCalcTam(001) ComboBox oCombo1 var cCombo1 Items aCombo1 Size ACCalcTam(220),ACCalcTam(010) PIXEL OF _oDlgSxb
@ ACCalcTam(013),ACCalcTam(001) MsGet oEdit1 Var cEdit1 Size ACCalcTam(197),ACCalcTam(009) COLOR CLR_BLACK valid ACTrChkFil( cCombo1, @oEdit1, @cEdit1, "2", @oListCDest, @aListCDest ) PIXEL OF _oDlgSxb
@ ACCalcTam(024),ACCalcTam(001) CheckBox oCheck1 Var lCheck1 Prompt STR0073 Size ACCalcTam(095),ACCalcTam(008) PIXEL OF _oDlgSxb //"Posicionar no Browse na Abertura"
@ ACCalcTam(153),ACCalcTam(001) Say STR0074 Size ACCalcTam(037),ACCalcTam(007) COLOR CLR_RED PIXEL OF _oDlgSxb //"SEM FILTRO"
DEFINE SBUTTON oBtOk     FROM ACCalcTam(166),ACCalcTam(002) type 1 enable action ( nOpc := 1, _oDlgSxb:End() ) of _oDlgSxb pixel
DEFINE SBUTTON oBtCancel FROM ACCalcTam(166),ACCalcTam(028) type 2 enable action ( nOpc := 0, _oDlgSxb:End() ) of _oDlgSxb pixel

// Preenche ListBox após efetuar o Filtro
(cArqTrb)->( DbGoTop() )
aListCDest := {}
while (cArqTrb)->( !eof() )
	AaDD( aListCDest, { (cArqTrb)->JAH_UNIDAD, (cArqTrb)->JA3_DESLOC, (cArqTrb)->JAH_TURNO, (cArqTrb)->X5_DESCRI } ) // Dados relativos a Unidade em questão
	(cArqTrb)->( dbSkip() )
end
// Chamadas das ListBox do Sistema
@ ACCalcTam(034),ACCalcTam(000) ListBox oListCDest Fields HEADER ACVerSX3C("JAH_UNIDAD"),ACVerSX3C("JA3_DESLOC"),STR0075,ACVerSX3C("JAH_TURNO") Size ACCalcTam(231),ACCalcTam(114) Of _oDlgSxb Pixel //"Cod.Turno"
// Verifica se existem valores para posterior montagem de ListBox

if Len(aListCDest) > 0	
	oListCDest:bChange := {|| ACFilSXB(aListCDest[oListCDest:nAT,01],aListCDest[oListCDest:nAT,03]) } // A cada mudança de selecao no ListBox efetua a função
	oListCDest:bLDblClick := {|| AC671FcP( aListDes, oListDes, cCDest, cAno, cPerio,.T. ) }
	oListCDest:SetArray(aListCDest)
	oListCDest:bLine := {|| {;
	aListCDest[oListCDest:nAT,01],;
	aListCDest[oListCDest:nAT,02],;
	aListCDest[oListCDest:nAT,03],;
	aListCDest[oListCDest:nAT,04]}}
	oListCDest:Refresh()  
else
	Aadd(aListCDest,{Space(TamSx3("JAH_UNIDAD")[1]),Space(TamSx3("JA3_DESLOC")[1]),Space(TamSx3("JAH_TURNO")[1]),Space(10) })
	oListCDest:SetArray(aListCDest)
	oListCDest:bLine := {|| {;
	aListCDest[oListCDest:nAT,01],;
	aListCDest[oListCDest:nAT,02],;
	aListCDest[oListCDest:nAT,03],;
	aListCDest[oListCDest:nAT,04]}}
	oListCDest:Refresh()
endif
oCheck1:Disable()

oCombo1:aItems := {ACVerSX3C("JAH_UNIDAD"), ACVerSX3C("JA3_DESLOC")}
oCombo1:bChange := {|| ACTrChkFil( cCombo1, @oEdit1, @cEdit1, "1" ) }
oCombo1:Refresh()

oListCDest:SetFocus()

ACTIVATE MSDIALOG _oDlgSxb CENTERED

if nOpc == 1
	cChave := cUnidad  // Valor Private retornado da função
endif    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conforme parâmetros retornados na chave de pesquisa efetua busca na tabela JA3  ³
//³a partir dai, efetua consulta SXB J68 que retorna codigo e descricao da Unidade.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JA3->( dbSetOrder(1) )
if Empty( Alltrim( cChave ) )
	JA3->( dbGoTop() )
else
	JA3->( dbSeek( xFilial("JA3")+cChave ) )
endif

oListOrig:SetFocus()

Return nOpc 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACFilSXB  ºAutor  ³Denis D. Almeida    º Data ³  12/13/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Filtra valores relativos ao change do ListBox da Consulta   º±±
±±º          ³customizada SXB                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACFilSXB( cFiltro, cTurn )

cUnidad := cFiltro                 
cTurno  := cTurn

Return cUnidad   




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACTrChkFilºAutor  ³Denis D. Almeida    º Data ³  13/12/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua filtros relacionados a consulta SXB customizada      º±±
±±º          ³fazendo com que ocorra as alterações no ListBox             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACTrChkFil( cValue, oEdit1, cEdit1, cType, oListCDest, aListCDest )

Local lRet 	 		:= .F.
Local cQuery 		:= ""
Local cArqTrb		:= CriaTrab(, .F. )

if cType == "1"
	if cValue == ACVerSX3C("JAH_UNIDAD")
		cEdit1 := Space(TamSX3("JAH_UNIDAD")[1])
		oEdit1:Refresh()
		lRet := .T.
	elseif cValue == ACVerSX3C("JA3_DESLOC")
		cEdit1 := Space(TamSX3("JA3_DESLOC")[1])
		oEdit1:Refresh()
		lRet := .T.
	endif
else
	cQuery 	:= " SELECT  JAH.JAH_UNIDAD, "
	cQuery 	+= " 	JA3.JA3_DESLOC,JAH.JAH_TURNO,SX5.X5_DESCRI "
	cQuery 	+= "    FROM "+RetSqlName("JAH")+" JAH, "
	cQuery 	+= " 	"+RetSqlName("JAR")+" JAR, "
	cQuery 	+= " 	"+RetSqlName("JA3")+" JA3, "
	cQuery 	+= " 	"+RetSqlName("SX5")+" SX5 "
	cQuery 	+= "   WHERE JAH.JAH_FILIAL='"+xFilial("JAH")+"' "
	cQuery 	+= "    AND  JAH.D_E_L_E_T_<>'*' "
	cQuery 	+= "    AND  JAR.JAR_FILIAL='"+xFilial("JAR")+"' "
	cQuery 	+= "    AND  JAR.D_E_L_E_T_<>'*' "
	cQuery 	+= "    AND  SX5.X5_FILIAL='"+xFilial("SX5")+"' "
	cQuery 	+= "    AND  SX5.D_E_L_E_T_<>'*' "
	cQuery 	+= "    AND  JA3.JA3_FILIAL='"+xFilial("JA3")+"' "
	cQuery 	+= "    AND  JA3.D_E_L_E_T_<>'*' "
	cQuery 	+= "    AND  JAH.JAH_CODIGO = JAR.JAR_CODCUR "
	cQuery 	+= "    AND  JAH.JAH_UNIDAD = JA3.JA3_CODLOC "
	cQuery 	+= "    AND  JAH.JAH_TURNO  = SX5.X5_CHAVE "
	cQuery 	+= "    AND  SX5.X5_TABELA  = 'F5' "
	cQuery 	+= "    AND  JAR.JAR_ANOLET = '"+cAno+"' "
	cQuery 	+= "    AND  JAR.JAR_PERIOD = '"+cPerio+"'     "
	if Substr(cValue,1,3) == "Uni"
		if !Empty(cEdit1)
			cQuery += "	   AND  JAH.JAH_UNIDAD  = '"+cEdit1+"' "          // Por Codigo
		endif
	else
		if !Empty(cEdit1)
			cQuery += "	   AND  JA3.JA3_DESLOC LIKE '%"+Upper(Alltrim(cEdit1))+"%' "  // Por Descricao
		endif
	endif
	cQuery 	+= " GROUP BY "
	cQuery 	+= " 	JAH.JAH_UNIDAD, "
	cQuery 	+= " 	JAH.JAH_TURNO, "
	cQuery 	+= " 	JA3.JA3_DESLOC, SX5.X5_DESCRI"
	cQuery 	+= " ORDER BY "
	cQuery 	+= " 	JAH.JAH_UNIDAD, "
	cQuery 	+= " 	SX5.X5_DESCRI,JAH.JAH_TURNO,"
	cQuery 	+= " 	JA3.JA3_DESLOC "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	
	if !Empty(cValue)
		aListCDest := {}
		(cArqTrb)->( DbGoTop() )
		while(cArqTrb)->( !eof() )
			AaDD( aListCDest, { (cArqTrb)->JAH_UNIDAD, (cArqTrb)->JA3_DESLOC, (cArqTrb)->JAH_TURNO, (cArqTrb)->X5_DESCRI } ) // Dados relativos a Unidade em questão
			(cArqTrb)->( DbSkip() )
		end
		
		if Len(aListCDest) > 0
			oListCDest:bChange := {|| ACFilSXB(aListCDest[oListCDest:nAT,01]) } // A cada mudança de selecao no ListBox efetua a função
			oListCDest:SetArray(aListCDest)
			oListCDest:bLine := {|| {;
			aListCDest[oListCDest:nAT,01],;
			aListCDest[oListCDest:nAT,02],;
			aListCDest[oListCDest:nAT,03],;
			aListCDest[oListCDest:nAT,04]}}
			oListCDest:Refresh()
		else
			Aadd(aListCDest,{Space(TamSx3("JAH_UNIDAD")[1]),Space(TamSx3("JA3_DESLOC")[1]),Space(TamSx3("JAH_TURNO")[1]),Space(10)})
			oListCDest:SetArray(aListCDest)
			oListCDest:bLine := {|| {;
			aListCDest[oListCDest:nAT,01],;
			aListCDest[oListCDest:nAT,02],;
			aListCDest[oListCDest:nAT,03],;
			aListCDest[oListCDest:nAT,04]}}
			oListCDest:Refresh()
		endif
		
	endif
	lRet := .T.
	oListCDest:SetFocus()
	
	if Len(aListCDest) > 0
		cUnidad := aListCDest[oListCDest:nAT,01]  // Por Descricao 
		cTurno  := aListCDest[oListCDest:nAT,03]  // Turno
	endif
	cChave := cUnidad  // Valor Private retornado da função
	// para construção da chave de pesquisa na tabela Unidades
	JA3->( dbSetOrder(1) )
	if Empty( Alltrim( cChave ) )
		JA3->( dbGoTop() )
	else
		JA3->( dbSeek( xFilial("JA3")+cChave ) )
	endif                                           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua Listagem dos Curso Padrões existentes para o filtro determinado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACFilPdr( aListDes, oListDes, cCDest, cAno, cPerio )	

endif

Return lRet  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC671TurmaºAutor  ³Denis D. Almeida    º Data ³  22/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Executa filtro relativo as Turmas do Aluno                  º±±
±±º          ³Consulta SXB - J69                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                          
Function AC671Turma()

Local cRetorno := ""
Local cLocal   := Posicione("JAH",1,xFilial("JAH")+Substr(cCombVig,1,TamSx3("JBO_CODCUR")[1]),"JAH_UNIDAD")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se o filtro está sendo executado pelo Coordenador do Curso, em caso negativo apresenta os Cursos relacionados ao Padrão para seleção de Turmas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lVigent
	if Empty(cCombVig)
		cRetorno := ""
	else
		if !Empty(cUnidad)
			if Alltrim(cUnidad) == Alltrim(cLocal)
				cRetorno := xFilial("JBO") + Substr(cCombVig,1,TamSx3("JBO_CODCUR")[1]) + cSemestre
			else
				cRetorno := ""
			endif
		else
			cRetorno := xFilial("JBO") + Substr(cCombVig,1,TamSx3("JBO_CODCUR")[1]) + cSemestre
		endif
	endif
else
	cRetorno := xFilial("JBO")
endif

Return (cRetorno)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC671LPeT ºAutor  ³Denis D. Almeida    º Data ³  22/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Libera para Escolha os Campos Perlet de Destino e Turma     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC671LPeT( lCurVig, lPerletV, lVigent )   

Local lRet := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libera campo conforme seleção do Curso Vigente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lCurVig
	if !lVigent .and. !lTurmCad
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Periodo Letivo onde ocorreu a primeira oferta do Curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTurmaVig := Space(TamSX3("JBE_PERLET")[1])
		oTurmaVig:bWhen := {|| .T. }
		oTurmaVig:Refresh()
	endif
else
	if !lVigent .and. !lTurmCad
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Periodo Letivo onde ocorreu a primeira oferta do Curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTurmaVig := Space(TamSX3("JBE_PERLET")[1])
		oTurmaVig:bWhen := {|| .T. }
		oTurmaVig:Refresh()
	endif
endif

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac671Grade    ³ Autor ³ Marcos Cesar     ³ Data ³ 08/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite ao usuario informar as disciplinas de outras uni-  ³±±
±±³          ³ versidades que sao equivalentes as disciplinas dispensadas.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac671Grade(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 : Opcao escolhida pelo usuario na mBrowse.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa671                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac671Grade(nOpc)

Local aArea           := GetArea()
Local aHeaderAnt      := {}			//Guarda informações relativas ao aHeader Anterior
Local aColsAnt        := {}        	//Guarda informações relativas ao aCols Anterior
Local aGetsAnt        := {}
Local aTelaAnt        := {}
Local cSituacao       := ""
Local cDisciplina     := ""
Local cCargaH         := ""
Local cNomeDisciplina := ""
Local lExclui         := Iif(nOpc == 3, .T., .F.) // Verifica se item pode ser Excluido da GetDados
Local nOpcA           := 0
Local nA              := 0
Local nX              := 0
Local nY              := 0
Local oDlgExt
Local oGetExt
Local aGets
Local aTela
Local cDiscip         := ""
Local lRet            := .T.
Local lCursoPdr       := .F.
Local bWhile
Local bWhile2
Local lSeek
Local nItem           := 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza os campos na GetDados principal.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPosDisciplina := Ascan(aHeader, { |x| x[2] == "JCT_DISCIP" })
Local nPosDescDisc   := Ascan(aHeader, { |x| x[2] == "JCT_DDISCI" })
Local nPosSituacao   := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Informações relativas a resulução utilizada pelo usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aInfo     := {}
Local aPosObj   := {}
Local aObjects  := {}
Local aSizeAut  := MsAdvSize()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem a situacao da disciplina.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSituacao := aCols[n][nPosSituacao]

if !Empty(cAluno) 

	If cSituacao == "003" .and. !Empty(cCursoDes)// Se Dispensa de Disciplinas
		
		cDisciplina     := aCols[n][nPosDisciplina]
		cNomeDisciplina := aCols[n][nPosDescDisc]
		cCargaH         := Posicione("JAE",1,xFilial("JAE")+cDisciplina,"JAE_CARGA")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Salva a posicao do cursor no aCols anterior.                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosAcols := n
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Salva o aHeader e o aCols.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeaderAnt := Aclone(aHeader)
		aColsAnt   := Aclone(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa o aHeader e o aCols.                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeader := {}
		aCols   := {}
		aGets   := {}
		aTela   := {}
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o aHeader do Arquivo JD1.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX3")
		DbSetOrder(1)
		dBSeek("JD1")
		
		While !Eof() .And. SX3->X3_ARQUIVO == "JD1"
			If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
				Aadd(aHeader,{ alltrim( X3Titulo() ),;
				AllTrim(SX3->X3_CAMPO),;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT } )
			EndIf
			
			dbSelectArea("SX3")
			dbSkip()
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo de Trabalho.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TRB")
		TRB->(dbSetOrder(1))
		TRB->( dbGoTop() )
		lSeek := TRB->( dbSeek(cAluno + Substr(cCombVig,1,Tamsx3("JBE_CODCUR")[1]) + cPerio + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina) )
		
		if !lSeek
			TRB->(dbSetOrder(2))
			TRB->( dbGoTop() )
			lSeek := TRB->( dbSeek(cAluno + cCursoDes + cPerio + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina) )
			lCursoPdr := .T.
		endif
		
		if !lCursoPdr
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua busca pelo Curso Vigente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			bWhile  := {|| TRB->JD1_CODCUR == Substr(cCombVig,1,Tamsx3("JBE_CODCUR")[1]) }
			bWhile2 := {|| JD1->JD1_CODCUR == Substr(cCombVig,1,Tamsx3("JBE_CODCUR")[1]) }
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua busca pelo Curso Padrão³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			bWhile  := {|| TRB->JD1_CURPAD == cCursoDes }
			bWhile2 := {|| JD1->JD1_CURPAD == cCursoDes }
		endif
		
		If TRB->( Found() )
			While TRB->JD1_NUMRA == cAluno .And.;
				Eval(bWhile) .And.;
				TRB->JD1_PERLET == cPerio .And.;
				TRB->JD1_HABILI == Padr(cHabili,TamSX3("JBE_HABILI")[1]) .And.;
				TRB->JD1_DISCIP == cDisciplina   .And. !Eof()
				if cDiscip <> cDisciplina+TRB->JD1_ITEM
					Aadd(aCols, Array(Len(aHeader) + 1))
					For nX := 1 To Len(aHeader)
						If Alltrim(aHeader[nX][2]) == "JD1_ITEM" // Tratamento do novo campo Item na tabela JD1
							aCols[Len(aCols)][nX] := StrZero(nItem,2)
						ElseIf !Empty(FieldPos(aHeader[nX][2]))
							aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX][2]))
						EndIf
					Next nX
					aCols[Len(aCols)][Len(aHeader) + 1] := .F.
					dbSelectArea("TRB")
					cDiscip := cDisciplina+TRB->JD1_ITEM
					nItem++
				endif
				dbSkip()
			EndDo
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo JD1.                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("JD1")
			dbSetOrder(2)
			lSeek := dbSeek(xFilial("JD1") + cAluno + Substr(cCombVig,1,Tamsx3("JBE_CODCUR")[1]) + cPerio + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina)
			
			if !lSeek
				JD1->( dbSetOrder(3) )
				lSeek := JD1->( dbSeek(xFilial("JD1") + cAluno + cCursoDes + cPerio + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina) )
			endif
			
			If JD1->( Found() )
				While JD1->JD1_FILIAL == xFilial()     .And.;
					JD1->JD1_NUMRA  == cAluno .And.;
					Eval(bWhile2) .And.;
					JD1->JD1_PERLET == cPerio .And.;
					JD1->JD1_HABILI == Padr(cHabili,TamSX3("JBE_HABILI")[1]) .And.;
					JD1->JD1_DISCIP == cDisciplina   .And. !Eof()
					if cDiscip <> cDisciplina+JD1->JD1_ITEM
						Aadd(aCols, Array(Len(aHeader) + 1))
						For nX := 1 To Len(aHeader)
							If aHeader[nX][10] <> "V"
								aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX][2]))
							Elseif Alltrim(aHeader[nX][2]) == "JD1_ITEM" // Tratamento do novo campo Item na tabela JD1
								aCols[Len(aCols)][nX] := "01"
							Else
								aCols[Len(aCols)][nX] := CriaVar(AllTrim(aHeader[nX][2]))
							EndIf
						Next nX
						aCols[Len(aCols)][Len(aHeader) + 1] := .F.
						dbSelectArea("JD1")
						cDiscip := cDisciplina+JD1->JD1_ITEM
					endif
					dbSkip()
				EndDo
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicia o aCols, caso esteja em branco.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aCols)
			Aadd(aCols, Array(Len(aHeader) + 1))
			
			For nY := 1 To Len(aHeader)
				if Alltrim(aHeader[nY][2]) == "JD1_ITEM" // Tratamento do novo campo Item na tabela JD1
					aCols[Len(aCols)][nY] := "01"
				Else
					aCols[1][nY] := CriaVar(aHeader[nY][2])
				Endif
			Next nY
			
			aCols[1][Len(aHeader) + 1] := .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega definicoes de objetos para calculo automatico         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aadd(aObjects, { 200, 200, .T., .T. })
		Aadd(aObjects, { 130, 130, .T., .T. })
		
		aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
		aPosObj := MsObjSize( aInfo, aObjects, .T. )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dialog principal da Grade Curricular.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlgExt TITLE STR0007 FROM aSizeAut[7],0 TO (aSizeAut[6]-120),(aSizeAut[5]-215) OF oMainWnd PIXEL // "Disciplinas equivalentes de outras instituicoes"
		@ 15,05 TO 85,392 LABEL "" OF oDlgExt PIXEL
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Codigo e Descricao do Curso.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 025,008 SAY STR0008 SIZE  50,07 OF oDlgExt PIXEL  			// "Curso"
		@ 023,050 MSGET cCursoDes     SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
		@ 023,100 MSGET Posicione("JAF",1,xFilial("JAF")+cCursoDes,"JAF_DESC") SIZE 287,10 OF oDlgExt PIXEL WHEN .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Codigo e Descricao da Disciplina. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 040,008 SAY STR0009 SIZE  50,07 OF oDlgExt PIXEL  			// "Disciplina"
		@ 038,050 MSGET cDisciplina      SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
		@ 038,100 MSGET cNomeDisciplina  SIZE 287,10 OF oDlgExt PIXEL WHEN .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carga horaria da Disciplina. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 055,008 SAY STR0076    SIZE  50,07 OF oDlgExt PIXEL  			// "Carga Horaria" //"Carga Horária"
		@ 053,050 MSGET cCargaH          SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ GetDados para o usuario informar as disciplinas de outras instituicoes.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oGetExt := MsGetDados():New(90,5,205,390,Iif(nOpc == 4,3,nOpc),"Ac671LinEx","Ac671LinEx","+JD1_ITEM",lExclui)
		
		ACTIVATE MSDIALOG oDlgExt ON INIT EnchoiceBar(oDlgExt, { || If(Obrigatorio(aGets,aTela) .And. oGetExt:TudoOk(), (nOpcA := 1, oDlgExt:End()), nOpcA := 0) }, { || oDlgExt:End() }) CENTERED
		
		If nOpcA == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo de Trabalho.                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("TRB")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetua busca pelo Curso Vigente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TRB->(dbSetOrder(1))
			lSeek := dbSeek(cAluno + Substr(cCombVig,1,Tamsx3("JBE_CODCUR")[1]) + cPerio + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina)
			
			if !lSeek
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Efetua busca pelo Curso Padrão³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TRB->(dbSetOrder(2))
				lSeek := dbSeek(cAluno + cCursoDes + cPerio + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina)
			endif
			
			if TRB->( Found() )	
				While TRB->JD1_NUMRA == cAluno .And.;
					Eval(bWhile) .And.;
					TRB->JD1_PERLET == cPerio .And.;
					TRB->JD1_HABILI == Padr(cHabili,TamSX3("JBE_HABILI")[1]) .And.;
					TRB->JD1_DISCIP == cDisciplina   .And. !Eof()
					RecLock("TRB", .F.)
					dbDelete()
					MsUnLock()
					
					dbSelectArea("TRB")
					dbSkip()
				EndDo
			endif
			
			dbSelectArea("TRB")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o Arquivo de Trabalho.                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nA := 1 To Len(aCols)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a situação encontra-se ligada a exclusão de registro (Linha Deletada do aCols)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If aCols[nA][Len(aHeader) + 1]
					RecLock("TRB", .T.)
					TRB->JD1_NUMRA  := cAluno
					TRB->JD1_CODCUR := cCombVig
					TRB->JD1_CURPAD := cCursoDes
					TRB->JD1_PERLET := cPerio
					TRB->JD1_HABILI := Padr(cHabili,TamSX3("JBE_HABILI")[1])
					TRB->JD1_DISCIP := cDisciplina
					
					For nX := 1 To Len(aHeader)
						if Alltrim(aHeader[nX,2]) == "JD1_ITEM"
							TRB->JD1_ITEM := aCols[nA][nX] // Adiciona campo Item para composicao da chave unica
						elseif aHeader[nX,10] <> "V"
							TRB->( FieldPut(FieldPos(aHeader[nX][2]), aCols[nA][nX]) )
						endif
					Next nX
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Item deletado no aCols				  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TRB->JD1_DELET := "D"
					
					TRB->( MsUnLock() )
					Loop
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava informações no arquivo de trabalho referentes a nao exclusao na GetDados³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("TRB", .T.)
				TRB->JD1_NUMRA  := cAluno
				TRB->JD1_CODCUR := cCombVig
				TRB->JD1_CURPAD := cCursoDes
				TRB->JD1_PERLET := cPerio
				TRB->JD1_HABILI := Padr(cHabili,TamSX3("JBE_HABILI")[1])
				TRB->JD1_DISCIP := cDisciplina
				
				For nX := 1 To Len(aHeader)
					if Alltrim(aHeader[nX,2]) == "JD1_ITEM"
						TRB->JD1_ITEM := aCols[nA][nX] // Adiciona campo Item para composicao da chave unica
					elseif aHeader[nX,10] <> "V"
						FieldPut(FieldPos(aHeader[nX][2]), aCols[nA][nX])
					EndIf
				Next nX
				TRB->( MsUnLock() )
			Next nA
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retorna o aHeader e o aCols anterior.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeader := Aclone(aHeaderAnt)
		aCols   := Aclone(aColsAnt)
		aGets   := Aclone(aGetsAnt)
		aTela   := Aclone(aTelaAnt)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Retorna a posicao do cursor no aCols anterior.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		n := nPosAcols
	Elseif Empty(cCombVig)
	  if cSituacao == "003"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A disciplina nao foi dispensada.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if MsgNoYes(STR0077) //"O Curso Vigente não foi selecionado ! Deseja Prosseguir com o cadastro de Disciplinas Externas ? Obs.: Será incluso o código do Curso Padrão para posterior conferência !"
			lRet := .T.
		else
			lRet := .F.
		endif
	   else
	       MsgAlert(STR0078) //"A Disciplina não foi Dispensada !"
	       lRet := .F.
	   endif
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A disciplina nao foi dispensada.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MsgStop(STR0079) //"A Disciplina nao foi Dispensada"
		lRet := .F.
	EndIf
	JD1->( dbCloseArea() )
	dbSelectArea("JBE")
else	               
    MsgAlert(STR0080) //"Selecione o Código do Aluno para dar continuidade a operação !"
    lRet := .F.
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a area de trabalho anterior.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC671LCpo ºAutor  ³Denis D. Almeida    º Data ³  23/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que efetua bloqueio ou liberação dos campos conforme º±±
±±º          ³tipo de chamada inicial - Aluno ou Externo                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC671LCpo()                            
  lReturn := .F.
Return 



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao      º Acaa671Grv º Autor º Denis D. Almeida   º Data º 01/12/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º             Gravacao da Enchoice e das GetDados         			   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe     º Acaa671Grv(ExpN1)                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros  º ExpN1 : Opcao do aRotina                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno     º                                                           º±±
±±ºÍÍÍÍÍÍÍÍÍÍÍÍÎÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso         º Sistema Academico                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Acaa671Grv(nOpcx)

Local aArea          := GetArea()
Local cPerLet        := ""
Local cHabili        := ""
Local cAluno1  		 := ""
Local cCursoJD1      := ""
Local cPerLetJD1     := ""
Local cHabiliJD1     := ""
Local cDisciplina    := ""
Local lAtuDados      := .F.		// Indicar se deve atualizar campos da tabela
Local nA             := 0
Local nInd           := 0		// Contador generico
Local nCpo           := 0		// Contador generico
Local nPosCpo        := 0
Local nPosDisciplina := Ascan(aHeader, { |x| x[2] == "JCT_DISCIP" })
Local nRecnoJDI      := 0
Local nPosJustif	 := Ascan(aHeader, { |x| x[2] == "JCT_JUSTIF" })
Local nPosSituacao   := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
Local lTemJustif     := JCT->( FieldPos( "JCT_MEMO1" ) > 0 )
Local nTamColsJGX	 := 0		// Indicar o tamanho do aCols da tabela JGX (equivalencias especiais)
Local nTamHeadJGX	 := 0		// Indicar o tamanho do aHeader da tabela JGX (equivalencias especiais)
Local nPosDisJGX	 := Ascan( aHeaderJGX, { |x| AllTrim(x[2]) == "JGX_CODDIS" } )
Local lRet           := .T.
Local lExistJGX := TCCanOpen(RetSqlName("JGX"))

dbSelectArea("TRB")
dbGoTop()

While !Eof()
	cAluno1       := TRB->JD1_NUMRA
	cCursoJD1     := TRB->JD1_CODCUR
	cPerLetJD1    := TRB->JD1_PERLET
	cHabiliJD1    := TRB->JD1_HABILI
	cDisciplina   := TRB->JD1_DISCIP
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui os dados dessa disciplina do Arquivo JD1.                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JD1->( dbSetOrder(2) )
	JD1->( dbSeek(xFilial("JD1") + cAluno1 + cCursoJD1 + cPerLetJD1 + cHabiliJD1 + cDisciplina + TRB->JD1_ITEM ) )
	
	While JD1->JD1_FILIAL == xFilial("JD1")     .And.;
		JD1->JD1_NUMREQ == cAluno1 .And.;
		JD1->JD1_CODCUR == cCursoJD1     .And.;
		JD1->JD1_PERLET == cPerLetJD1    .And.;
		JD1->JD1_HABILI == cHabiliJD1    .And.;
		JD1->JD1_DISCIP == cDisciplina   .And. !Eof()
		
		RecLock("JD1", .F.)
		dbDelete()
		JD1->( MsUnLock() )
		
		dbSkip()
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava os dados no Arquivo JD1.                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("TRB")
	
	While TRB->JD1_NUMRA == cAluno1 .And.;
		TRB->JD1_CODCUR == cCursoJD1     .And.;
		TRB->JD1_PERLET == cPerLetJD1    .And.;
		TRB->JD1_HABILI == cHabiliJD1    .And.;
		TRB->JD1_DISCIP == cDisciplina   .And. !Eof()
		//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Novo indice³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
		JD1->( dbSetOrder(2) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se exite registro na tabela JD1 (Diisciplinas Cursadas em outras Instituições)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lSeek := JD1->(dbSeek(xFilial("JD1")+cAluno1+cCursoJD1+TRB->JD1_PERLET+TRB->JD1_HABILI+TRB->JD1_DISCIP+TRB->JD1_ITEM))
		
		if TRB->JD1_DELET == "D"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclsao dos registros marcados como Deletados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("JD1",.F.)
			JD1->( dbDelete() )
			JD1->( MsUnlock() )
		else
			// Gravacao dos dados referenciados no arquivo de trabalho TR5
			Reclock("JD1",!lSeek)
			JD1->JD1_FILIAL := xFilial("JD1")
			JD1->JD1_ITEM   := TRB->JD1_ITEM // Para posterior composicao de chave unica no Database
			JD1->JD1_NUMREQ	:= Space(TamSX3("JD1_NUMREQ")[1])
			JD1->JD1_NUMRA	:= TRB->JD1_NUMRA
			JD1->JD1_DISCIP	:= TRB->JD1_DISCIP
			JD1->JD1_CODCUR	:= TRB->JD1_CODCUR
			JD1->JD1_CURPAD	:= TRB->JD1_CURPAD
			JD1->JD1_DISEXT	:= TRB->JD1_DISEXT
			JD1->JD1_PERLET	:= TRB->JD1_PERLET
			JD1->JD1_CARGA	:= TRB->JD1_CARGA
			JD1->JD1_HABILI	:= TRB->JD1_HABILI
			JD1->JD1_NOTA	:= TRB->JD1_NOTA
			JD1->JD1_CONCEI	:= TRB->JD1_CONCEI
			JD1->JD1_CODINS	:= TRB->JD1_CODINS
			JD1->( MsUnlock() )
		endif
		
		dbSelectArea("TRB")
		dbSkip()
	EndDo
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusao dos dados referentes a equivalencias especiais de disciplinas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExistJGX
	ACGrvEqvEsp( PadR( cAluno, TamSX3("JA2_NUMRA")[1] ), Substr(cCursoDes,1,TamSX3("JBE_CODCUR")[1]) )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao para Gravacao de Análise nas tabelas JCS e JCT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACGerAnal( PadR( cAluno, TamSX3("JA2_NUMRA")[1] ), Substr(cCombVig,1,TamSX3("JBE_CODCUR")[1]), cSemestre, cTurmaVig )        

RestArea(aArea)

Return Nil




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACGerAnal ºAutor  ³Denis D. de Almeida º Data ³  10/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava informações relativas a Análise de Grade nas tabelas  º±±
±±º          ³JCS e JCT                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACGerAnal( cNumra, cCodCur, cSemestre, cTurma )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lSeek
Local nInd  		:= 0
Local nCpo  		:= 0
Local lTemJustif   	:= JCT->( FieldPos( "JCT_MEMO1" ) > 0 )
Local aColsTSem     := {}
Local aColsAlt      := {}
Local aColsDis      := {}
Local cChave        := ""
Local nSaveSX8		:= GetSX8Len()
Local nPosSituacao  := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
Local nPosDiscipl   := Ascan(aHeader, { |x| x[2] == "JCT_DISCIP" })
Local nPosMedFim   	:= Ascan(aHeader, { |x| x[2] == "JCT_MEDFIM" })
Local nPosMedCon   	:= Ascan(aHeader, { |x| x[2] == "JCT_MEDCON" })
Local nPosDesMec   	:= Ascan(aHeader, { |x| x[2] == "JCT_DESMCO" })
Local nPosCodIns   	:= Ascan(aHeader, { |x| x[2] == "JCT_CODINS" })
Local nPosAnoIns   	:= Ascan(aHeader, { |x| x[2] == "JCT_ANOINS" })
Local nPosTpCurs   	:= Ascan(aHeader, { |x| x[2] == "JCT_TIPCUR" })
Local nPosJustif	:= Ascan(aHeader, { |x| x[2] == "JCT_JUSTIF" })

JCS->( dbSetOrder(6) ) // Header da Análsie de Grade
lSeek := JCS->( dbSeek( xFilial("JCS")+cAluno+Substr(cCursoDes,1,TamSX3("JAF_COD")[1])+Posicione("JAF",1,xFilial("JAF")+Substr(cCursoDes,1,TamSX3("JAF_COD")[1]),"JAF_VERSAO") ) )

RecLock("JCS", !lSeek)
JCS->JCS_FILIAL  	:= xFilial("JCS")
JCS->JCS_NUMRA 	 	:= cAluno
if !lSeek
	JCS->JCS_CODIGO 	:= GetSXENum("JCS", "JCS_CODIGO")
else
	JCS->JCS_CODIGO 	:= JCS->JCS_CODIGO
endif
JCS->JCS_CURPAD  	:= Substr(cCursoDes,1,TamSX3("JAF_COD")[1])
JCS->JCS_VERSAO  	:= Posicione("JAF",6,xFilial("JAF")+"1"+Substr(cCursoDes,1,TamSX3("JAF_COD")[1]),"JAF_VERSAO") //Versao do Curso Padrao
JCS->JCS_CURSO 	 	:= Substr(cCodCur,1,TamSX3("JAF_COD")[1])
JCS->JCS_SERIE	 	:= cSemestre
JCS->JCS_TURMA 	    := cTurma
JCS->JCS_HABILI 	:= cHabili
JCS->JCS_STATUS     := "1"      // Análise em Andamento   
if JCS->( FieldPos("JCS_DATA") ) > 0
	JCS->JCS_DATA       := dDatabase
endif
JCS->( MsUnLock() )

While (GetSX8Len() > nSaveSX8)
	ConfirmSX8()
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Copia valores dos Arrays aColsTot (Total de linhas por Disciplina geradas para todos os Semestres³
//³relacionando os Filtros) e aColsTmp (Modificações efetuadas no aCols).                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsDis      := AClone(aCols)
aColsAlt      := AClone(aColsTmp)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem o Periodo Letivo e o conteudo do aCols de cada Folder.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd := 1 To Len(aColsDis)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem a situacao da disciplina.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSituacao := aColsDis[nInd][nPosSituacao]
	cDiscipli := aColsDis[nInd][2]                                            

	if cSituacao == "003" .and. !Empty(cCombVig) //Dispensa de Disciplina
		JCO->( dbSetOrder(1) )
		lSeek := JCO->( dbSeek(xFilial("JCO")+cAluno+Substr(cCombVig,1,TamSx3("JBE_CODCUR")[1])+cSemestre+Space(TamSX3("JBE_HABILI")[1])+cDiscipli ) )
		Reclock("JCO",!lSeek)
		JCO_FILIAL 	:= xFilial("JCO")
		JCO_NUMRA	:= cAluno
		JCO_CODCUR	:= Substr(cCombVig,1,TamSx3("JBE_CODCUR")[1])
		JCO_PERLET	:= cSemestre
		JCO_DISCIP	:= cDiscipli
		JCO_HABILI	:= Space(TamSX3("JBE_HABILI")[1])
		JCO_MEDFIM	:= aColsDis[nInd][nPosMedFim]
		JCO_MEDCON	:= aColsDis[nInd][nPosMedCon]
		JCO_CODINS	:= aColsDis[nInd][nPosCodIns]
		JCO_ANOINS	:= aColsDis[nInd][nPosAnoIns]
		JCO_DESMCO	:= aColsDis[nInd][nPosDesMec]
		JCO_TIPCUR	:= aColsDis[nInd][nPosTpCurs]
		JCO->( MsUnlock() )
	endif  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JCT (Itens da Analise da Grade Curricular).            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JCT->( dbSetOrder(4) )
	JCT->( dbSeek(xFilial("JCT") + JCS->JCS_CODIGO + aColsDis[nInd,2] + aColsDis[nInd,1] + JCS->JCS_HABILI) )
	
	If JCT->( Found() )
		RecLock("JCT", .F.)
		lAtuDados := .T.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inclusao de registros e atualizacao de campos chaves. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("JCT", .T.)
		JCT->JCT_FILIAL := xFilial("JCT")
		JCT->JCT_CODIGO := JCS->JCS_CODIGO
		JCT->JCT_NUMREQ := Space(TamSX3("JCT_NUMREQ")[1])
		JCT->JCT_PERLET := aColsDis[nInd,1]
		JCT->JCT_HABILI := cHabili
		lAtuDados := .T.
	EndIf
	
	If lAtuDados
		
		For nCpo := 1 To FCount()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava somente se o campo da estrutura existe no aCols. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosCpo := GDFieldPos(Field(nCpo))
			If !Empty(nPosCpo)
				If Alltrim(Field(nCpo))=="JCT_TIPCUR"
					FieldPut(nCpo, iif(aColsDis[nInd][nPosCpo]#Nil,aColsDis[nInd][nPosCpo],""))
				else
					FieldPut(nCpo, aColsDis[nInd][nPosCpo])
				endif
			EndIf
		Next nCpo
		
		if lTemJustif .and. aColsDis[nInd][nPosSituacao] == "003" .and. ! empty( aColsDis[nInd][nPosJustif] )
			if Found()
				MSMM(JCT->JCT_MEMO1,TamSx3("JCT_JUSTIF")[1],,aColsDis[nInd][nPosJustif],1,,,"JCT","JCT_MEMO1")		// Justificativa de dispensa
			else
				MSMM(,TamSx3("JCT_JUSTIF")[1],,aColsDis[nInd][nPosJustif],1,,,"JCT","JCT_MEMO1")		// Justificativa de dispensa
			endif
		endif
		lAtuDados := .F.
		
	EndIf
	JCT->( MsUnLock() )
	
Next nInd

Return

 



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac671LinEx   ³ Autor ³ Marcos Cesar      ³ Data ³ 05/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia na GetDados das Disciplinas externas quando   ³±±
±±³          ³ houver mudanca de linha.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac671LinEx()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa671                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac671LinEx()

Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local nPosNota   := Ascan(aHeader, { |x| AllTrim(x[2]) == "JD1_NOTA" })
Local nPosConcei := Ascan(aHeader, { |x| AllTrim(x[2]) == "JD1_CONCEI" })

If !GdDeleted(n) .And. Empty(aCols[n][nPosNota]) .And. Empty(aCols[n][nPosConcei])
	MsgAlert(STR0022)  // "É obrigatório informar a Nota ou Conceito da disciplina."
	
	lRet := .F.
EndIf
RestArea(aAreaAnt)

Return lRet     



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC671TudOkºAutor  ³Denis D. Almeida    º Data ³  23/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua todas validações relevantes ao cadastro da Análise   º±±
±±º          ³de Grade Currricular                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educaional                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC671TudOk()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de Variáveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lRet    		:= .T.
Local nInd    		:= 0 
Local dDataLim 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega Situacao da Disciplina inclusa no aCols para verificacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cSituac 		:= ""
Local nPosSituacao  := Ascan(aHeader, { |x| x[2] == "JCT_SITUAC" })
Local lSeek
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lista o aCols procurando Disciplinas que encontram-se no Semestre superior ao informado³
//³para cadastro da simulação da Análise e que tenham Situação diferente de Matriculado   ³
//³não permitindo a inclusão da Simulação.                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
if !Empty(cSemestre)
	for nInd := 1 To Len(aCols)
		cSituac := aCols[nInd][nPosSituacao]
		if aCols[nInd,1] > cSemestre .and. cSituac # "010"
			MsgAlert(STR0081+cSemestre+STR0082) //"Nos Semestres superiores ao Semestre de Alocação da Análise ("###"), as situações não devem ser diferentes de Matriculado !"
			lRet := .F.
			exit
		elseif aCols[nInd,1] < cSemestre
			if !aCols[nInd][nPosSituacao] $ "001/003/011"
				MsgAlert(STR0083+cSemestre+STR0084) //"Nos Semestres anteriores ao Semestre de Alocação da Análise ("###"), as situações não devem ser diferentes de Adaptação e Dispensada !"
				lRet := .F.
				exit
			endif
		endif
	next nInd
endif          	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a Análise de Grade em questão foi finalizada, caso contrário deixa efetuar alterações na mesma.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JCS->( dbSetOrder(5) )
lSeek := JCS->( dbSeek(xFilial("JCS") + cCodAn ) )
//Dias configurados no parâemtro para validar se a Análies de Grade Curricular pode ou não sofrer alterações
if JCS->( FieldPos("JCS_DATA") ) > 0
	if !Empty(JCS->JCS_DATA)
		dDataLim := JCS->JCS_DATA + Val(cACvlDt)
	else
	    dDataLim := dDataBase
	endif
endif

if lSeek
   if JCS->JCS_STATUS == "2" 
      MsgAlert(STR0085) //"A Analise de Grade selecionada foi finalizada, a mesma não poderá sofrer alterações !"
      lRet := .F.   
   endif
endif

if lSeek
	if JCS->( FieldPos("JCS_DATA") ) > 0
		if dDatabase > dDataLim
			MsgAlert(STR0119) //"A Análise de Grade em questão não poderá sofrer alterações, pois a data limite é superior a data atual do Sistema !"
			lRet := .F.
		endif
	endif
endif

if lRet
	if MsgYesNo(STR0086) //"As informações disponibilizadas durante a simulção serão gravadas, para posterior avaliação e efetivação ! Deseja Prosseguir ?"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Le o Arquivo de Trabalho para gravar o Arquivo JD1.                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if Empty(cSemestre)
			Aviso(STR0126,STR0129,{"OK"}) //"O cadastro não poderá ser efetuado sem a inclusão do Período Letivo de Destino, Favor retorne a Análise e indique o Semestre de Destino ! "			 //"Aviso"###"O cadastro não poderá ser efetuado sem a inclusão do Período Letivo de Destino, Favor retorne a Análise e indique o Semestre de Destino ! "
			lRet := .F.			
		endif
	else
		lRet := .F.
	endif
endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACEquiPrimºAutor  ³Denis D. Almeida    º Data ³  23/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Analisa as Equivalências Primarias existentes na Tabela     º±±
±±º          ³JC8 e Equivalencias Especificas Tabela JGX                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACEquiValen( cDisciplEq )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de Variáveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lSeek
Local lSeek1
Local lExistJC8 := .F.
Local lExistJ   := .F.
Local aReturn   := {} 
Local lExistJGX := TCCanOpen(RetSqlName("JGX"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura por Equivalencias existentes na tabela JC8 - Equivalencias Primarias³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JC7->( dbSetOrder(3) )
JC8->( dbSetOrder(1) )
lSeek  := JC8->( dbSeek(xFilial("JC8") + cDisciplEq ) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir Equivalencia nas tabelas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lSeek
	while JC8->( !eof() .and. JC8_FILIAL + JC8_DISC1 == xFilial("JC8") + cDisciplEq )
		while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_DISCIP == xFilial("JC7")+cAluno+JC8->JC8_DISC2 )
			//Retorna Valores existentes para a Disciplina Equivalente
			aAdd( aReturn, {JC7->JC7_SITDIS,;
			JC7->JC7_MEDFIM,;
			JC7->JC7_MEDCON,;
			JC7->JC7_CODINS,;
			JC7->JC7_ANOINS,;
			JC7->JC7_DESMCO } )
			JC7->( dbskip() )
		end
		JC8->( dbSkip() )
	end
	lExistJC8 := .T.
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura por Equivalencias existentes na tabela JC8 - Equivalencias Primarias³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JC8->( dbSetOrder(2) )
lSeek1 := JC8->( dbSeek(xFilial("JC8") + cDisciplEq ) )

if lSeek1
	while JC8->( !eof() .and. JC8_FILIAL + JC8_DISC2 == xFilial("JC8") + cDisciplEq )
		while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_DISCIP == xFilial("JC7")+cAluno+JC8->JC8_DISC1 )
			//Retorna Valores existentes para a Disciplina Equivalente
			aAdd( aReturn, {JC7->JC7_SITDIS,;
			JC7->JC7_MEDFIM,;
			JC7->JC7_MEDCON,;
			JC7->JC7_CODINS,;
			JC7->JC7_ANOINS,;
			JC7->JC7_DESMCO } )
			JC7->( dbskip() )
		end
		JC8->( dbSkip() )
	end
	lExistJC8 := .T.
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura por Equivalencias Específicas do Aluno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
if lExistJGX
	JGX->( dbSetOrder(2) )
	lExistJ := JGX->( dbSeek(xFilial("JGX") + cAluno + cCursoDes + Posicione("JAF",1,xFilial("JAF")+cCursoDes,"JAF_VERSAO") + cDisciplEq ) )
	
	if lExistJ
		while JGX->( !eof() .and. JGX_FILIAL + JGX_NUMRA + JGX_CURSO + JGX_VERSAO + JGX_CODDIS == xFilial("JGX") + cAluno + cCursoDes + Posicione("JAF",1,xFilial("JAF")+cCursoDes,"JAF_VERSAO") + cDisciplEq )
			while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_DISCIP == xFilial("JC7")+cAluno+JGX->JGX_CODDIS )
				//Retorna Valores existentes para a Disciplina Equivalente
				aAdd( aReturn, {JC7->JC7_SITDIS,;
				JC7->JC7_MEDFIM,;
				JC7->JC7_MEDCON,;
				JC7->JC7_CODINS,;
				JC7->JC7_ANOINS,;
				JC7->JC7_DESMCO } )
				JC7->( dbskip() )
			end
			JGX->( dbSkip() )
		end
	endif
endif

Return aReturn     




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC671Extr ºAutor  ³Denis D. de Alemida º Data ³  24/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Emite o Extrato relativos as Análises de Grade Existentes   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC671Extr()

Local cString		:= "JCS"
Local aOrd			:= {}
Local titulo		:= STR0088  //"Extrato - Análise de Grade Curricular"
Local cDesc1		:= STR0089  //"Emite o Extrato da Análise ao Aluno"
Local cDesc2		:= ""
Local cDesc3		:= ""
Local cOrder		:= ""
Local cTamanho	    := "G"

Private cArqTmp 	:= ""
Private nLastKey	:= 0
Private aReturn		:= {STR0090, 1,STR0091, 2, 2, 1, "",1 } //"Zebrado"###"Administracao" //"Zebrado"###"Administracao"
Private nomeprog	:= "ACAA671"
Private cPerg       := ""
Private m_pag		:= 1
Private wnrel		:= "ACAA671"
Private cCabec1		:= ""
Private cCabec2		:= ""

wnrel := SetPrint(cString,wnrel,Nil,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf
// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|ACR671Imp(@lEnd,titulo,wnrel,cTamanho)})

Return   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ACR671Imp ºAutor  ³Denis D. Almeida    º Data ³24/01/06     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a impressao do Extrato da analise de grade.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACR671Imp(lEnd,titulo,wnrel,cTamanho)

Local i         := 0
Local j         := 0
Local cAluno1   := ""
Local cString   := ""
Local cString2  := ""
Local cString3  := ""
Local nCntInsc  := 0

Private li		:= 80

if Len(aListOrig) > 0
	SetRegua(RecCount())
	
	for i := 1 To Len(aListOrig)
		IncProc(STR0092+cCodAn+STR0093) //"Processando valores relativos a Análise "###"..."
		
		IncRegua()
		If lEnd
			li++
			@ PROW()+1,001 PSAY STR0094 // "CANCELADO PELO OPERADOR" //"Cancelado pelo Operador"
			Exit
		EndIf
		
		If li > 55 .and. cAluno1 <> cAluno
			Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li := 6
			@ li,000 PSAY STR0095+cCodAn //"Análise...: "
			li++
			if cTpSelec == STR0044 //"Aluno"
				@ li,000 PSAY STR0096+cAluno+" - "+Posicione("JA2",1,xFilial("JA2")+cAluno,"JA2_NOME") //"Aluno:      "
				li++
				@ li,000 PSAY STR0097+cCursP+" - "+Substr(Posicione("JAF",1,xFilial("JAF")+cCursP,"JAF_DESC"),1,30) //"Curso Padrão de Origem: "
			else
				@ li,000 PSAY STR0096+cAluno+" - "+Posicione("JCR",1,xFilial("JCR")+cAluno,"JCR_NOME") //"Aluno:      "
				li++
				@ li,000 PSAY STR0097+Space(6)+" - "+Space(32) //"Curso Padrão de Origem: "
			endif
			li++
			@ li,000 PSAY __PrtThinLine()
			// Imprime Cabecalho para posterior criação de relatório
			li := ACR671CabA(li)
			li++
			@ li,000 PSAY __PrtThinLine()
			cAluno1 := cAluno
			li++
			// Imprime Cabecalho para posterior criação de relatório
			li := ACR671CabE(li)
			@ li,000  PSAY STR0102 +Space(2) //"C. Vigente.:"
			@ li,015  PSAY if(!Empty(cCurOri),Substr(cCurOri,1,30),"")
			li++
			@ li,000  PSAY STR0098 +Space(2) //"Unidade   .:"
			@ li,015  PSAY cUniOrig+Space(1)+cTurOrig
			li++
			@ li,055 PSAY __PrtThinLine()
			li++
		endif
		
		if li > 55
			Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li := 06
			if cString3 <> cAluno
				li++
				@ li,000 PSAY __PrtThinLine()
				// Imprime Cabecalho para posterior criação de relatório
				li := ACR671CabA(li)
				li++
				@ li,000 PSAY __PrtThinLine()
				cAluno1 := cAluno
				li++
				// Imprime Cabecalho para posterior criação de relatório
				li := ACR671CabE(li)
				@ li,000  PSAY STR0102 +Space(2) //"C. Vigente.:"
				@ li,015  PSAY Substr(cCurOri,1,30)
				li++
				@ li,000  PSAY STR0098 +Space(2) //"Unidade   .:"
				@ li,015  PSAY cUniOrig+Space(1)+cTurOrig
				li++
				@ li,055 PSAY __PrtThinLine()
				li++
				cString3 := cAluno
			endif
		endif
		
		if cTpSelec == STR0044 //"Aluno"
			@ li,055 PSAY Substr(aListOrig[i,1],1,5)
			@ li,065 PSAY Substr(aListOrig[i,3],1,40)
			@ li,115 PSAY Transform(aListOrig[i,4],PesqPict("JC7","JC7_MEDFIM"))
			@ li,125 PSAY aListOrig[i,5]
		else
			@ li,055 PSAY STR0120 //"Sem Alocação de Origem"
			@ li,065 PSAY Space(Tamsx3("JBE_PERLET")[1])
			@ li,115 PSAY Transform(Space(Tamsx3("JC7_MEDFIM")[1]),PesqPict("JC7","JC7_MEDFIM"))
			@ li,125 PSAY Space(Tamsx3("JC7_SITUAC")[1])
		endif
		li++
	next i
else
	If cAluno1 <> cAluno
		Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		li := 6
		@ li,000 PSAY STR0095+cCodAn //"Análise...: "
		li++
		if cTpSelec == STR0044 //"Aluno"
			@ li,000 PSAY STR0096+cAluno+" - "+Posicione("JA2",1,xFilial("JA2")+cAluno,"JA2_NOME") //"Aluno:      "
		else
			@ li,000 PSAY STR0096+cAluno+" - "+Posicione("JCR",1,xFilial("JCR")+cAluno,"JCR_NOME") //"Aluno:      "
		endif
		li++
		@ li,000 PSAY __PrtThinLine()
		// Imprime Cabecalho para posterior criação de relatório
		li := ACR671CabA(li)
		li++
		@ li,000 PSAY __PrtThinLine()
		cAluno1 := cAluno
		li++
		// Imprime Cabecalho para posterior criação de relatório
		li := ACR671CabE(li)
		li++
		@ li,055 PSAY __PrtThinLine()
		li++
		nCntInsc++
	endif
endif

if Len(aCols) > 0
	for j := 1 To Len(aCols)
		if cString <> Posicione("JCS",5,xFilial("JC5")+cCodAn,"JCS_CURPAD")
			li++
			@ li,000 PSAY STR0099 //"Informações relativas ao Curso de Destino"
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
			// Imprime Cabecalho para posterior criação de relatório
			li := ACR671CabF(li)
			@ li,000  PSAY STR0100 +Space(1) //"Cur.Padrao.:"
			@ li,015  PSAY Posicione("JCS",5,xFilial("JC5")+cCodAn,"JCS_CURPAD")+Space(2)+Substr(Posicione("JAF",1,xFilial("JAF")+Posicione("JCS",5,xFilial("JC5")+cCodAn,"JCS_CURPAD"),"JAF_DESC"),1,30)+Space(2)
			@ li,055  PSAY STR0101+Space(1)+Posicione("JCS",5,xFilial("JC5")+cCodAn,"JCS_VERSAO") //"Versão.:"
			li++
			if !Empty(cCombVig)
				@ li,000  PSAY STR0102 +Space(2) //"C. Vigente.:"
				@ li,015  PSAY Substr(cCombVig,1,30) +Space(2)
				li++
				@ li,000  PSAY STR0098 +Space(2) //"Unidade   .:"
				@ li,015  PSAY Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+cCombVig,"JAH_UNIDAD"),"JA3_DESLOC")+Space(1)+Tabela("F5",Posicione("JAH",1,xFilial("JAH")+cCombVig,"JAH_UNIDAD"),.F.)
			endif
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
			cString := Posicione("JCS",5,xFilial("JC5")+cCodAn,"JCS_CURPAD")
		endif
		
		if li > 55
			Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li := 06
			if cString2 <> Posicione("JCS",5,xFilial("JC5")+cCodAn,"JCS_CURPAD")
				li++
				@ li,000 PSAY STR0099 //"Informações relativas ao Curso de Destino"
				li++
				@ li,000 PSAY __PrtThinLine()
				li++
				// Imprime Cabecalho para posterior criação de relatório
				li := ACR671CabF(li)
				@ li,000  PSAY STR0100 +Space(1) //"Cur.Padrao.:"
				@ li,015  PSAY Posicione("JCS",5,xFilial("JC5")+cCodAn,"JCS_CURPAD")+Space(2)+Substr(Posicione("JAF",1,xFilial("JAF")+Posicione("JCS",5,xFilial("JC5")+cCodAn,"JCS_CURPAD"),"JAF_DESC"),1,30)+Space(2)
				@ li,055  PSAY STR0101+Space(1)+Posicione("JCS",5,xFilial("JC5")+cCodAn,"JCS_VERSAO") //"Versão.:"
				li++
				if !Empty(cCombVig)
					@ li,000  PSAY STR0102 +Space(2) //"C. Vigente.:"
					@ li,015  PSAY Substr(cCombVig,1,30) +Space(2)
					li++
					@ li,000  PSAY STR0098 +Space(2) //"Unidade   .:"
					@ li,015  PSAY Posicione("JA3",1,xFilial("JA3")+Posicione("JAH",1,xFilial("JAH")+cCombVig,"JAH_UNIDAD"),"JA3_DESLOC")+Space(1)+Tabela("F5",Posicione("JAH",1,xFilial("JAH")+cCombVig,"JAH_UNIDAD"),.F.)
				endif
				li++
				@ li,000 PSAY __PrtThinLine()
				li++
				cString2 := Posicione("JCS",5,xFilial("JC5")+cCodAn,"JCS_CURPAD")
			endif
		endif
		@ li,055 PSAY aCols[j,1]
		@ li,065 PSAY Substr(Posicione("JAE",1,xFilial("JAE") + aCols[j,2],"JAE_DESC"),1,40)
		@ li,115 PSAY Transform(aCols[j,6],PesqPict("JC7","JC7_MEDFIM"))
		@ li,125 PSAY aCols[j,5]
		@ li,146 PSAY aCols[j,10]
		@ li,176 PSAY aCols[j,13]
		li++
	next j
	nCntInsc++
endif

If li <> 80
	Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
	li+=5
	@ li,075 PSAY STR0103 //"__________________________________"
	@ li,135 PSAY STR0103 //"__________________________________"
	li++
	@ li,075 PSAY STR0104 //"          Funcionário"
	@ li,135 PSAY STR0105 //"            Aluno"
	li++
	roda(0,Space(10),cTamanho)
EnDif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return

 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ACR671CabEºAutor  ³Denis D. Almeida    º Data ³24/01/06     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o subcabecalho                       				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³nLin: numero da linha atual para impressao                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³variavel nLin atualizada                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACR671CabE(nLin)

@ nlin++,000 psay Repl("-",220)
@ nLin  ,000 psay STR0106   //"Codigo"
@ nlin	,010 psay STR0107	 //"Descricao"
@ nlin	,055 psay STR0108	 //"Perlet"
@ nlin	,065 psay STR0009	 //"Disciplina"
@ nlin	,115 psay STR0109 //"Media"
@ nlin	,125 psay STR0110 //"Situacao"
nlin++
@ nlin++,000 psay Repl("-",220)

Return nLin


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ACR901CabAºAutor  ³Denis D. Almeida    º Data ³24/01/06     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o subcabecalho                 					  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³nLin: numero da linha atual para impressao                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³variavel nLin atualizada                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACR671CabA(nLin)
nLin++
@ nLin  ,000 psay STR0111   	 //"Informações relativas ao Curso de Origem"
Return nLin   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ACR671CabFºAutor  ³Denis D. Almeida    º Data ³24/01/06     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o subcabecalho                       				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³nLin: numero da linha atual para impressao                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³variavel nLin atualizada                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACR671CabF(nLin)

@ nlin++,000 psay Repl("-",220)
@ nLin  ,000 psay STR0106   //"Codigo"
@ nlin	,010 psay STR0107	 //"Descricao"
@ nlin	,055 psay STR0108	 //"Perlet"
@ nlin	,065 psay STR0009	 //"Disciplina"
@ nlin	,115 psay STR0109 //"Media"
@ nlin	,125 psay STR0110 //"Situacao"
@ nlin	,145 psay STR0112 //"Instituicao"
@ nlin	,175 psay STR0113 //"Tp.Curso"
nlin++
@ nlin++,000 psay Repl("-",220)

Return nLin  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAltCdAn ºAutor  ³Denis D. Almeida    º Data ³  28/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua nova busca relativa ao codigo de Análise selecionado º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAltCdAn()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de Variáveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oDlgAn,oGrpAn,oSAnalise,oGCodAn     
Local cGCodAn  := Space(Tamsx3("JCT_CODIGO")[1])    
Local lRet     := .T.
Local nOpca3   := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Window³
//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
oDlgAn := MSDIALOG():Create()
oDlgAn:cName := "oDlgAn"
oDlgAn:cCaption := STR0114 //"Consulta de Análise"
oDlgAn:nLeft := 0
oDlgAn:nTop := 0
oDlgAn:nWidth := 357
oDlgAn:nHeight := 110
oDlgAn:lShowHint := .F.
oDlgAn:lCentered := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Grupo - Label³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGrpAn := TGROUP():Create(oDlgAn)
oGrpAn:cName := "oGrpAn"
oGrpAn:cCaption := STR0115 //"Pesquisar Análise"
oGrpAn:nLeft := 3
oGrpAn:nTop := 26
oGrpAn:nWidth := 344
oGrpAn:nHeight := 51
oGrpAn:lShowHint := .F.
oGrpAn:lReadOnly := .F.
oGrpAn:Align := 0
oGrpAn:lVisibleControl := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descricao do Campo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSAnalise := TSAY():Create(oDlgAn)
oSAnalise:cName := "oSAnalise"
oSAnalise:cCaption := STR0116 //"Código da Análise"
oSAnalise:nLeft := 11
oSAnalise:nTop := 44
oSAnalise:nWidth := 91
oSAnalise:nHeight := 17
oSAnalise:lShowHint := .F.
oSAnalise:lReadOnly := .F.
oSAnalise:Align := 0
oSAnalise:lVisibleControl := .T.
oSAnalise:lWordWrap := .F.
oSAnalise:lTransparent := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Codigo da Análise					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@  018,055 MsGet oGCodAn Var cGCodAn Size 017,006 PIXEL F3 "J70" OF oDlgAn
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia valores para a MsDialog³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlgAn:bInit := {|| EnchoiceBar(oDlgAn, { || nOpca3:=1,oDlgAn:End() }, { || oDlgAn:End() })}
oDlgAn:Activate()  
// Conforme ação do Usuário executa Filtros distintos
if nOpca3 == 1 
    cCodAn := cGCodAn
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtragem das informaçoes existentes na GetDados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAluno := Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_NUMRA")
	oAluno:bWhen := {|| .F. }
	oAluno:Refresh()
	
	ACFilComb(Posicione("JCS",5,xFilial("JCS")+cCodAn,"JCS_NUMRA"),"1",cCodAn)
	oListOrig:SetFocus()
endif

Return lRet  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACBloqAlt ºAutor  ³Denis D. Almeida    º Data ³  28/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Bloqueia rotina de Atulização de Análise para Externos      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACBloqAlt(cTpSelec)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³cType == 1 -> Aluno  ³
//³cType == 2 -> Externo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cTpSelec == STR0044 //"Aluno"
    cCodAn := Space(Tamsx3("JCT_CODIGO")[1])
	oCodAn:Picture := PesqPict("JCT","JCT_CODIGO")
	oCodAn:bWhen := {|| .T. }
	oCodAn:SetFocus()	
	oCodAn:Refresh()
else
    cCodAn := Space(Tamsx3("JCT_CODIGO")[1])
	oCodAn:Picture := PesqPict("JCT","JCT_CODIGO")
	oCodAn:bWhen := {|| .F. }	
	oCodAn:SetFocus()
	oCodAn:Refresh()
endif

Return               


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACValCoordºAutor  ³Denis D. Almeida    º Data ³  01/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina que Verifica se o Usuário Logado e Coordenador de    º±±
±±º          ³Algum tipo de Curso para posterior validaçãio de Analise    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACValCoord()

Local cUserCoord := ""
Local cQuery     := ""
Local cArqTrb    := CriaTrab(, .F. )
//Pega o ID do usuário que efetuou o LogOn no sistema 
if Len(aUser) > 0
    cUserID := aUser[1,1]
endif

cQuery := " select "
cQuery += "     jaj_codcur, "
cQuery += " 	jaj_codcoo, "
cQuery += " 	jaj_tipo, "
cQuery += " 	jaj_usua "
cQuery += "    from "+RetSQLName("JAJ")+" "
cQuery += "  where  jaj_filial='"+xFilial("JAJ")+"' "
cQuery += "    and  d_e_l_e_t_<>'*' "
cQuery += "    and  jaj_usua = '"+cUserID+"' "
cQuery += " group by "
cQuery += " 	jaj_codcur, "
cQuery += " 	jaj_codcoo, "
cQuery += " 	jaj_tipo, "
cQuery += " 	jaj_usua "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )

(cArqTrb)->( dbGoTop() )
while (cArqTrb)->( !eof() )
	cUserCoord := (cArqTrb)->JAJ_USUA
	(cArqTrb)->( dbSkip() )
end

Return cUserCoord  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSXAnºAutor  ³Denis D. Almeida    º Data ³  21/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajuste de Dicionário de Dados com informações relevantes    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AjustaSXAn() 
//Declaração de variáveis Locais
Local aCampos := {"JCT_PERLET","JCT_MEDFIM","JCS_CURPAD","JCS_VERSAO","JCS_DCURPA","JCS_HABILI","JCS_DHABIL","JCS_TURMA"}
Local nInd    := 0

DbSelectArea("SX3")
SX3->( dbSetOrder(2) )
//Verifica se campo existe no dicionário para posteriores atualizações
For nInd := 1 To Len(aCampos)
	if !Alltrim(aCampos[nInd]) $ "JCS_CURPAD/JCS_VERSAO/JCS_DCURPA/JCS_HABILI/JCS_DHABIL/JCS_TURMA"
		if SX3->( dbSeek(aCampos[nInd]) )
			RecLock("SX3",.F.)
			SX3->X3_VISUAL := "V"
			SX3->( MsUnlock() )
		endif                                   
	else
		if SX3->( dbSeek(aCampos[nInd]) )
			RecLock("SX3",.F.)
			SX3->X3_BROWSE := "N"
			SX3->( MsUnlock() )			
		endif
	endif
Next nInd

Return ( .T. )                                                                                                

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
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRotina  	:= {	{ STR0001, "AxPesqui" , 0, 1 },; 	// "Pesquisar"
{ STR0002, "", 0, 2 },;  			// "Visualizar"
{ STR0003, "", 0, 3 },;  			// "Incluir"
{ STR0004, "", 0, 4 },;  			// "Alterar"
{ STR0005, "", 0, 5 },;  			// "Excluir"
{ STR0009, "", 0, 6 } }  			// "Legenda"

Return aRotina
