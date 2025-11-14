#INCLUDE "plsa773.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "PLSMGER.CH"
#INCLUDE 'MSOBJECT.CH'
#INCLUDE "TCBROWSE.CH"
#INCLUDE "RwMake.ch"
#INCLUDE "MsOle.ch"
#INCLUDE "ap5mail.ch"
#INCLUDE "RPTDEF.CH"

#Define CRLF Chr(13) + Chr(10)
#Define OLECREATELINK  400
#Define OLECLOSELINK   401
#Define OLEOPENFILE    403
#Define OLESAVEASFILE  405
#Define OLECLOSEFILE   406
#Define OLESETPROPERTY 412
#Define OLEWDVISIBLE   "206"
#Define WDFORMATTEXT   "2"
#Define WDFORMATPDF    "17" // Formato PDF

#IFDEF TOP
	#include "TOPCONN.CH"
#ENDIF

STATIC __aTables := {{"BEA", "Atendimento", 1}, {"B44", "Aut. Reembolso", 1}, {"B4A", "Anexos Clínicos", 1}, {"B4Q", "Prorrogação de internação", 1}}	//	{Alias, Descrição, Indice da Guia}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA773 ³ Autor ³ Totvs.                 ³ Data ³ 03.06.13 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Rotina para controle de Protocolos e confecção da Justifi_ ³±±±
±±³          ³ cativa de Negativa.                                        ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSA773().                                                 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ PLS                                                        ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial.                              ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                       ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³          ³      ³             ³                                       ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA773()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define opcoes da rotina...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cAlias	:= "B00"
PRIVATE cFiltro := "@"+cAlias+"_FILIAL = '"+xFilial(cAlias)+"' AND D_E_L_E_T_ = ' '"
PRIVATE aCdCores:= {	;
	{ 'BR_VERDE'	,'Pendente' },; 	//'Pendente'
	{ 'BR_VERMELHO'	,'Encerrado' }}  	//'Encerrado'
PRIVATE aCores 	:= {	;
	{ cAlias+'_STATUS = "1"',aCdCores[1,1] },;	//'Pendente'
	{ cAlias+'_STATUS = "2"',aCdCores[2,1] }} 	//'Encerrado'
PRIVATE aRotina		:= MenuDef()
PRIVATE cCadastro	:= PLSRetTit(cAlias)
Private cChvGui	  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as criticas da rotina...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PL773CarCr()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta mbrowse padrao...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAlias)->(DbSetOrder(1))
DbSelectArea(cAlias)
SET FILTER TO &cFiltro
(cAlias)->(DbSeek(xFilial(cAlias)))
(cAlias)->(mBrowse(006,001,022,075,cAlias,nil,nil,nil,nil,nil,aCores,nil,nil,nil,nil,.F.,nil,nil,""/*cFiltro*/))
(cAlias)->(DbClearFilter())
SET KEY VK_F12 TO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MenuDef  ³ Autor ³ Totvs                 ³ Data ³03/06/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()

Local lRN395 := GetNewPar("MV_PLRN395","0") == "1"

Private aRotina := {}

Aadd(aRotina,{ OemtoAnsi("Pesquisar")   , 'AxPesqui'          , 0, K_Pesquisar 	, 0, .F.}) //"Pesquisar"
Aadd(aRotina,{ OemtoAnsi("Visualizar")  , 'AxVisual'          , 0, K_Visualizar	, 0, Nil}) //"Visualizar"
If lRN395
	Aadd(aRotina,{ OemtoAnsi("Cria nº protocolo") , 'PL773IncPr'        , 0, K_Incluir   	, 0, Nil}) //"Cria nº protocolo"
Else
	Aadd(aRotina,{ OemtoAnsi("Incluir")     , 'PLSA773Inc'        , 0, K_Incluir   	, 0, Nil}) //"Incluir"
EndIf
Aadd(aRotina,{ OemtoAnsi("Alterar")     , 'PLSA773Alt'        , 0, K_Alterar   	, 0, Nil}) //"Alterar"
Aadd(aRotina,{ OemtoAnsi("Negativas Atend."), 'PLSA773Ger'     , 0, K_Visualizar	, 0, Nil}) //"Negativas Atend."
Aadd(aRotina,{ OemtoAnsi("Legenda")     , 'PL773LEG(aCdCores)' , 0, K_Visualizar	, 0, .F.}) //"Legenda"

If lRN395
	Aadd(aRotina,{ OemtoAnsi("Gera PDF")        , 'PLSA773Pro(.F.)', 0, K_Visualizar	, 0, Nil})
	Aadd(aRotina,{ OemtoAnsi("Impressão/E-mail"), 'PLSA773Pro(.T.)', 0, K_Visualizar	, 0, Nil})
	Aadd(aRotina,{ OemtoAnsi("Visualizar Guia") , 'PL773VsGui'     , 0, K_Visualizar	, 0, Nil})
EndIf

Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSA773Inc ³ Autor ³ Totvs                 ³ Data ³03/06/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclusao de dados.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSA773 - Protocolo de Justificativas de Negativa           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA773Inc(cAlias,nReg,nOpc)
Return ( AxInclui(cAlias,nReg,nOpc,,,,"PLA773bOk(nOpc)") )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSA773Alt ³ Autor ³ Totvs                 ³ Data ³03/06/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Alteracao de dados.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSA773 - Protocolo de Justificativas de Negativa           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA773Alt(cAlias,nReg,nOpc)

If B00->(B00_STATUS) == "2" .And. GetNewPar("MV_PLRN395","0") != "1"
	MsgInfo(STR0001) //"Não é possível alterar Protocolos Encerrados !!!"
Else
	nOpc := K_Alterar
	AxAltera(cAlias,nReg,nOpc,,,,,"PLA773bOk(nOpc)")
EndIf

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PL773LEG  ³ Autor ³ Totvs                 ³ Data ³03/06/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe a legenda...                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSA773 - Protocolo de Justificativas de Negativa           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL773LEG(aBkCores)

BrwLegenda(cCadastro,STR0002,aBkCores) //"Status"

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLA773bOk ³ Autor ³ Totvs                 ³ Data ³03/06/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao do botao "Confirmar".                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSA773 - Protocolo de Justificativas de Negativa           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLA773bOk(nOpc)

LOCAL aArea 	:= GetArea()
LOCAL lRet		:= .T.
LOCAL cAlias	:= GetNextAlias()
LOCAL cSql		:= ""
LOCAL cMsg 		:= ""
LOCAL cNumProto := ""
LOCAL cEmail	:= ""
LOCAL cNumGuia	:= M->B00_NUMGUI
LOCAL cContato	:= M->B00_CONTAT
LOCAL cDtHrProt := DTOC(M->B00_DTPROT) +" - "+ Transform(M->B00_HRPROT,'@R !!:!!')
LOCAL cStatus	:= IIf(M->B00_STATUS == "1","PENDENTE","ENCERRADO")
LOCAL cAliasGuia := IIf(!EMPTY(M->B00_ALIGUI), M->B00_ALIGUI,"BEA")
LOCAL aGuia		:= PA773Guia(AllTrim(M->B00_NUMGUI), cAliasGuia)
LOCAL cNomBene	:= ""
LOCAL oBot01
LOCAL oDlgFim
LOCAL oSay
LOCAL oFontNum
LOCAL oFontAutor
LOCAL oFontTit
LOCAL cField := ""
LOCAL lRn395 := GetNewPar("MV_PLRN395","0") == "1"

DEFAULT nOpc    := K_Visualizar

If len(aGuia) == 0 
	MsgStop( STR0033,STR0009 )//"Problema !!! Guia não encontrada !!!", "Atenção",
Else
	cNomBene := aGuia[07]
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos obrigatorios   													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRn395
	If M->B00_TIPPRO == "1" .And. Empty(M->B00_NUMGUI)
		lRet := .F.
		Aviso( STR0009, 'O campo "Numero Guia" na aba "Guias" é obrigatório.' , {STR0006} ) 	// "Atenção","Problema !!! Negativas não encontradas !!!"
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao do E-mail. 													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. nOpc <> K_Visualizar
	If lRet .AND. EMPTY(M->B00_EMAILD) .AND. M->B00_TPENVI == "2" .AND. nOpc == K_Alterar // Alteracao
		If len(aGuia) > 0 .And. !EMPTY(aGuia[09])
			M->B00_EMAILD := Posicione("BTS",1,xFilial("BTS")+aGuia[09],"BTS_EMAIL")
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a opção for email e estiver vazio o campo de email deve-se criticar. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .AND. EMPTY(M->B00_EMAILD) .AND. M->B00_TPENVI == "2" // Tipo de envio - Email
		lRet := .F.
		Aviso( STR0003, STR0004, {STR0006} ) //"E-mail Inválido", "Para o envio de e-mail deve-se inserir o E-mail do Destinatário corretamente !!!"
	EndIf
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se tiver o campo de email preenchido deve-se validar, independente se   ³
	//³ houver como opcao tipo de envio email ou nao...							³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .AND. !EMPTY(cEmail := M->B00_EMAILD)
		If ( nResto := At( "@", cEmail )) > 0 .and. At( "@", Right( cEmail, LEN( cEmail ) - nResto )) == 0
			If ( nResto := At( ".", Right( cEmail, LEN( cEmail ) - nResto ))) > 0
				lRet := .T.
			Else
				lRet := .F.
			Endif
		Else
			lRet := .F.
		Endif
		If !lRet
			Aviso( STR0003, STR0004, {STR0006} ) //"E-mail Inválido", "Para o envio de e-mail deve-se inserir o E-mail do Destinatário corretamente !!!"
		EndIf
	EndIf
EndIf

If lRet .AND. nOpc == K_Incluir
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ja existe no numero de guia apresentado um protocolo vincula_³
	//³ do e mostra os dados para o usuário decidir se deseja realmente gravar   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := "SELECT B00_COD, B00_CONTAT, B00_NUMGUI, B00_DTPROT, B00_HRPROT, B00_STATUS " + CRLF
	cSql += ", B00_ALIGUI "
	cSql += "FROM "+ RetSqlName("B00") + " " 												+ CRLF
	cSql += "WHERE D_E_L_E_T_ = ' ' AND B00_FILIAL = '"+ xFilial("B00") + "' " 				+ CRLF
	cSql += "AND B00_STATUS = '1' AND B00_NUMGUI = '" + M->B00_NUMGUI + "' " 				+ CRLF
	cSql += "AND B00_ALIGUI = '" + M->B00_ALIGUI + "' "

	cSql := ChangeQuery(cSql)
	DBUseArea( .T. , "TOPCONN" , TCGENQRY(,,cSql) , cAlias , .F. , .T. )
	(cAlias)->(DBGoTop())
	If (cAlias)->(!Eof())
		cMsg := "Ja existe um Protocolo Pendente vinculado a esta Guia." + chr(13) 	// "Ja existe um Protocolo Pendente vinculado a esta Guia."
		cMsg += "Deseja incluir o protocolo assim mesmo ?" + chr(13) 		   		// "Deseja incluir o protocolo assim mesmo ?"
		cMsg += chr(13)
		cMsg += "Protocolo Anterior.: " + (cAlias)->(B00_COD) 		+ chr(13) 		// "Protocolo Anterior.: "
		cMsg += "Contato Prot. Ante.: " + (cAlias)->(B00_CONTAT) 	+ chr(13)  		// "Contato Prot. Ante.: "
		cMsg += "Num. Guia Anterior.: " + (cAlias)->(B00_NUMGUI) 	+ chr(13)  		// "Num. Guia Anterior.: "
		cMsg += "Data/Hora Anterior.: " + DToC( SToD((cAlias)->(B00_DTPROT)) ) +" - "+ Transform( (cAlias)->(B00_HRPROT),'@R !!:!!' ) + chr(13) // "Data/Hora Anterior.: "
		cMsg += "Status Prot. Anter.: " + IIf((cAlias)->(B00_STATUS) == "1","PENDENTE","ENCERRADO") + chr(13) // "Status Prot. Anter.: "
		cMsg += chr(13)
		lRet := MsgYesNo(OemtoAnsi(cMsg)) //"Ja existe um Protocolo vinculado a esta Guia. Deseja incluir o protocolo assim mesmo ?"
	EndIf
Endif
If lRet .And. nOpc == K_Incluir // Inclusao

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define fontes utilizadas somente nesta funcao...                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE FONT oFontNum   NAME "Arial" SIZE 000,-016 BOLD
	DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-019 BOLD
	DEFINE FONT oFontTit   NAME "Arial" SIZE 000,-011 BOLD

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o numero do Protocolo e trata a inclusao do numero do protocolo 	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->B00_COD := cNumProto := GETSX8NUM("B00","B00_COD")

	DEFINE MSDIALOG oDlgFim TITLE STR0005 FROM 009,000 TO 024,070 OF GetWndDefault() //"Dados do Protocolo"

	oBot01 := SButton():New(097, 005, 1, {|| oDlgFim:End() },,.T.)
	oBot01:cToolTip := STR0006 //"Fechar Tela"

	@ 007,005 SAY oSay PROMPT STR0025   SIZE 220,010 OF oDlgFim PIXEL FONT oFontNum //"Número Protocolo.: "
	@ 006,095 SAY oSay PROMPT cNumProto SIZE 220,010 OF oDlgFim PIXEL FONT oFontAutor COLOR CLR_HRED

	@ 025,005 SAY oSay PROMPT STR0026   SIZE 220,010 OF oDlgFim PIXEL	//"Nº Guia Atendimento"
	@ 023,065 MSGET Transform(cNumGuia,'@R !!!!.!!!!.!!-!!!!!!!!') 	SIZE 205,010 OF oDlgFim WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 040,005 SAY oSay PROMPT STR0027   SIZE 220,010 OF oDlgFim PIXEL 		//"Beneficiário"
	@ 038,065 MSGET cNomBene            SIZE 205,010 OF oDlgFim WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 055,005 SAY oSay PROMPT STR0028   SIZE 220,010 OF oDlgFim PIXEL 	   		//"Contato"
	@ 053,065 MSGET cContato            SIZE 205,010 OF oDlgFim WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 070,005 SAY oSay PROMPT STR0029   SIZE 220,010 OF oDlgFim PIXEL  //"Data e Hora Protocolo"
	@ 068,065 MSGET cDtHrProt           SIZE 205,010 OF oDlgFim WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 085,005 SAY oSay PROMPT STR0002   SIZE 220,010 OF oDlgFim PIXEL  //"Status"
	@ 083,065 MSGET cStatus             SIZE 205,010 OF oDlgFim WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	ACTIVATE MSDIALOG oDlgFim CENTERED on init if(Type('oBot01') == "O",oBot01:SetFocus(),Nil)
	B00->( ConfirmSx8() )
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ RN 395 altera o cabecalho com o numero do protocolo                  	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. nOpc == K_Alterar .And. lRn395 .And. !Empty(M->B00_NUMGUI)

	cAlias := M->B00_ALIGUI
	If cAlias == "BEA"
		BEA->(DbSetOrder(1))//BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
		If BEA->(DbSeek(xFilial("BEA")+M->B00_NUMGUI))
			If Empty(BEA->BEA_PROATE)
				BEA->(RecLock("BEA",.F.))
				BEA->BEA_PROATE := M->B00_COD
				BEA->(MsUnLock())
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a internacao                                            	³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			BE4->(DbSetOrder(2))//BE4_FILIAL + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT
			If BEA->BEA_TIPO == "3" .And. BE4->(DbSeek(xFilial("BE4")+M->B00_NUMGUI)) .And. Empty(BE4->BE4_PROATE)
				BE4->(RecLock("BE4",.F.))
				BE4->BE4_PROATE := M->B00_COD
				BE4->(MsUnLock())
			EndIf
		EndIf

	ElseIf cAlias == "B4A"
		B4A->(DbSetOrder(1))//B4A_FILIAL + B4A_OPEMOV + B4A_ANOAUT + B4A_MESAUT + B4A_NUMAUT + DTOS(B4A_DATPRO) + B4A_HORPRO
		If B4A->(DbSeek(xFilial("B4A")+M->B00_NUMGUI)) .And. Empty(B4A->B4A_PROATE)
			B4A->(RecLock("B4A",.F.))
			B4A->B4A_PROATE := M->B00_COD
			B4A->(MsUnLock())
		EndIf

	ElseIf cAlias == "B44"
		B44->(DbSetOrder(1))//B44_FILIAL+B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT
		If B44->(DbSeek(xFilial("B44")+M->B00_NUMGUI)) .And. Empty(B44->B44_PROATE)
			B44->(RecLock("B44",.F.))
			B44->B44_PROATE := M->B00_COD
			B44->(MsUnLock())
		EndIf

	ElseIf cAlias == "B4Q"
		B4Q->(DbSetOrder(1))//B4Q_FILIAL + B4Q_OPEMOV + B4Q_ANOAUT + B4Q_MESAUT + B4Q_NUMAUT + DTOS(B4Q_DATPRO) + B4Q_HORPRO
		If B4Q->(DbSeek(xFilial("B4Q")+M->B00_NUMGUI)) .And. Empty(B4Q->B4Q_PROATE)
			B4Q->(RecLock("B4Q",.F.))
			B4Q->B4Q_PROATE := M->B00_COD
			B4Q->(MsUnLock())
		EndIf

	EndIf

	cNumProto := M->B00_COD

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe tela com o numero da guia alterada                               	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgFim TITLE STR0005 FROM 009,000 TO 024,070 OF GetWndDefault() //"Dados do Protocolo"

	oBot01 := SButton():New(097, 005, 1, {|| oDlgFim:End() },,.T.)
	oBot01:cToolTip := STR0006 //"Fechar Tela"

	@ 007,005 SAY oSay PROMPT STR0025   SIZE 220,010 OF oDlgFim PIXEL FONT oFontNum //"Número Protocolo.: "
	@ 006,095 SAY oSay PROMPT cNumProto SIZE 220,010 OF oDlgFim PIXEL FONT oFontAutor COLOR CLR_HRED

	@ 025,005 SAY oSay PROMPT STR0026   SIZE 220,010 OF oDlgFim PIXEL	//"Nº Guia Atendimento"
	@ 023,065 MSGET Transform(cNumGuia,'@R !!!!.!!!!.!!-!!!!!!!!') 	SIZE 205,010 OF oDlgFim WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 040,005 SAY oSay PROMPT STR0027   SIZE 220,010 OF oDlgFim PIXEL 		//"Beneficiário"
	@ 038,065 MSGET cNomBene            SIZE 205,010 OF oDlgFim WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 055,005 SAY oSay PROMPT STR0028   SIZE 220,010 OF oDlgFim PIXEL 	   		//"Contato"
	@ 053,065 MSGET cContato            SIZE 205,010 OF oDlgFim WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 070,005 SAY oSay PROMPT STR0029   SIZE 220,010 OF oDlgFim PIXEL  //"Data e Hora Protocolo"
	@ 068,065 MSGET cDtHrProt           SIZE 205,010 OF oDlgFim WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	@ 085,005 SAY oSay PROMPT STR0002   SIZE 220,010 OF oDlgFim PIXEL  //"Status"
	@ 083,065 MSGET cStatus             SIZE 205,010 OF oDlgFim WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

	ACTIVATE MSDIALOG oDlgFim CENTERED on init if(Type('oBot01') == "O",oBot01:SetFocus(),Nil)
EndIf
RestArea(aArea)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PLA773VAL ³ Autor ³ Totvs                 ³ Data ³03/06/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validação do Número da Guia                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSA773 - Protocolo de Justificativas de Negativa           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLA773VAL()

LOCAL lRet := .F.
LOCAL aArea := GetArea()
LOCAL cChave := AllTrim(M->B00_NUMGUI)
LOCAL cAliasCab := ""
LOCAL cAliasCri := ""
LOCAL cMatVida := ""
LOCAL lRN395 := GetNewPar("MV_PLRN395", "0") == "1"
LOCAL nFor := 0
LOCAL cStatAut := "1" 

If EMPTY(cChave)
	M->B00_DTATEN := ""
	M->B00_HRATEN := ""
Else

	If LEN(cChave) < 18 
		MSGSTOP(STR0092,STR0009) //"Número imcompleto, uma guia possui 18 posições."#Atenção
		Return .F.
	EndIf 
	
	//	Localiza Alias da Guia e da Crítica
	FOR nFor := 1 TO LEN(__aTables)
		cAliasCab := __aTables[nFor, 1]	//	Cabeçalho da Guia
		(cAliasCab)->(DBSETORDER(__aTables[nFor, 3]))	//	_FILIAL + _OPEMOV + _ANOAUT + _MESAUT + _NUMAUT
		lRet := (cAliasCab)->(DBSEEK(XFILIAL() + cChave))
		IF lRet
			EXIT
		ENDIF
	NEXT
	
	IF lRet .AND. &(cAliasCab+"->"+cAliasCab+"_AUDITO") == "0"  
		cAliasCri := PLSRELGUI(cAliasCab, 3)	//	Crítica de Procedimento
		(cAliasCri)->(DBSETORDER(1))
		lRet := (cAliasCri)->(DBSEEK(XFILIAL() + cChave))
		IF !lRet
			cAliasCri := PLSRELGUI(cAliasCab, 3, .T.)	//	Crítica de Evolução
			IF !EMPTY(cAliasCri)	//	Só irá pesquisar se existir a Evolução para esse tipo de Guia
				lRet := (cAliasCri)->(DBSEEK(XFILIAL() + cChave))
			ENDIF
			
				B53->(DBSETORDER(1))
				lRet := (B53->(DBSEEK(XFILIAL() + cChave)) .AND. B53->B53_STATUS > "1") //	Auditoria
			
			If cAliasCab == "B44" 
				cStatAut := "2"
			EndIf 
			
			IF !lRet .OR. &(cAliasCab+"->"+cAliasCab+"_STATUS") == cStatAut 
				MSGSTOP(STR0030,STR0009) 	// "Não exsitem Negativas para este Atendimento !!!", "Atenção"
				ENDIF
			ENDIF

	ELSEIF &(cAliasCab+"->"+cAliasCab+"_AUDITO") == "1" 
	
		MSGSTOP(STR0093, STR0009) //"Guia em análise pela auditoria!"#"Atenção"
		lRet := .F.
	ELSE
		lRet := .F.
		MSGSTOP( STR0033,STR0009 ) 			//  "Problema !!! Guia não encontrada !!!", "Atenção",
	ENDIF

	IF lRet .AND. &(cAliasCab+"->"+cAliasCab+"_AUDITO") == "0" 
		M->B00_ALIGUI := cAliasCab
		If cAliasCab == "BEA"
			cMatVida := BEA->BEA_MATVID
		ELSE
			cMatVida := Posicione("BA1", 2, xFilial("BA1")+&(cAliasCab + "->(" + cAliasCab + "_OPEUSR+" + cAliasCab + "_CODEMP+" + cAliasCab + "_MATRIC+" + cAliasCab + "_TIPREG)"), "BA1_MATVID")
		EndIf
		If !EMPTY(cAliasCri) .AND. !(cAliasCri)->(EOF()) .AND. &(cAliasCab+"->"+cAliasCab+"_STATUS") != cStatAut .Or. lRN395 
			M->B00_DTATEN := &(cAliasCab + "->" + cAliasCab + "_DATPRO")

			// Campos de preenchimento automatico somente para a RN 395
			If lRN395
				If GetNewPar("MV_PLSUNI","1") == "1" .And. &(cAliasCab + "->" + cAliasCab + "_CODEMP") == GetNewPar("MV_PLSGEIN","0050")
					M->B00_INTERC := "1"
				EndIf
				M->B00_CONTAT := &(cAliasCab + "->" + cAliasCab + "_NOMUSR")
				If &(cAliasCab + "->" + cAliasCab + "_AUDITO") == "1"
					M->B00_STATE := "4"  //4=Pendente Auditoria
				ElseIf &(cAliasCab + "->" + cAliasCab + "_STATUS") $ "1/4/5"
					M->B00_STATE := "1" //1=Autorizada
				ElseIf &(cAliasCab + "->" + cAliasCab + "_STATUS") == "2"
					M->B00_STATE := "2" //2=Autorizada Parcialmente
				ElseIf &(cAliasCab + "->" + cAliasCab + "_STATUS") == "3"
					M->B00_STATE := "3" //3=Nao Autorizada
				EndIf
				M->B00_MATRIC := &(cAliasCab+"->("+cAliasCab+"_OPEUSR+"+cAliasCab+"_CODEMP+"+cAliasCab+"_MATRIC+"+cAliasCab+"_TIPREG+"+cAliasCab+"_DIGITO)")
				M->B00_NOMUSR := &(cAliasCab+"->" +cAliasCab+"_NOMUSR")
			EndIf

			If cAliasCab <> "B4A" .AND. cAliasCab <> "B4Q" .AND. !EMPTY(&(cAliasCab + "->" + cAliasCab + "_HORPRO"))
				M->B00_HRATEN := &(cAliasCab + "->" + cAliasCab + "_HORPRO")
			Else
				M->B00_HRATEN := "0000"
			EndIf
		Else 
			B53->(DBSETORDER(1))
			IF B53->(DBSEEK(XFILIAL()+cChave)) .AND. &(cAliasCab+"->"+cAliasCab+"_STATUS") != cStatAut 
				M->B00_DTATEN := B53->B53_DATMOV
				M->B00_HRATEN := B53->B53_HORMOV
			ELSE	//	Se existir um senário ainda não tratado
				lRet := .F.
				MsgStop(STR0030, STR0009) //	"Não exitem Negativas para este Atendimento !!!", "Atenção!"
				RestArea(aArea)
				B00->(DbClearFilter())
			ENDIF
		Endif
	ELSEIF lRet .AND. &(cAliasCab+"->"+cAliasCab+"_AUDITO") == "1" 
	
		MSGSTOP(STR0093, STR0009) //"Guia em análise pela auditoria!"#"Atenção"
		lRet := .F.
	EndIf
	
	If lRet
		If EMPTY(cMatVida) .AND. cAliasCab == "BEA"
			cMatVida := Posicione("BA1",2,xFilial("BA1")+BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG),"BA1_MATVID")
		EndIf
		M->B00_EMAILD := Posicione("BTS",1,xFilial("BTS")+cMatVida,"BTS_EMAIL")
	Else
		M->B00_EMAILD := ""
	EndIf
ENDIF
RestArea(aArea)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PA773Guia ³ Autor ³ Totvs                 ³ Data ³03/06/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array com dados da guia...                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSA773 - Protocolo de Justificativas de Negativa           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PA773Guia(cGuia, cAliasCab)

LOCAL aRet := {}
LOCAL aAreaBEA := BEA->(GetArea())
LOCAL cAliasCri	:=''
LOCAL lGuiaBEA	:=.F.

DEFAULT cAliasCab := "BEA"

//Se for protocolo de reembolso, o numero da guia deve ser o próprio número do protocolo.
if cAliasCab == "BOW"
	cGuia := B00->B00_COD
endif

(cAliasCab)->(DbSetOrder(1))//BEA_FILIAL+BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT+DTOS(BEA_DATPRO)+BEA_HORPRO
If (cAliasCab)->(DbSeek(xFilial(cAliasCab)+cGuia))
	lGuiaBEA:=.T.
	aAdd(aRet,(cAliasCab)->(Recno())) 																	// 01-RECNO
	aAdd(aRet, IIF(cAliasCab == "BOW", cGuia, &(cAliasCab + "->(" + cAliasCab + "_OPEMOV+" + cAliasCab + "_ANOAUT+" + cAliasCab + "_MESAUT+" + cAliasCab + "_NUMAUT)"))) 	// 02-Guia completa
	IF cAliasCab == "B4A"
		aAdd(aRet, POSICIONE("BE2", 1, XFILIAL("BE2")+(cAliasCab)->(B4A_OPEMOV+B4A_ANOAUT+B4A_MESAUT+B4A_NUMAUT), "BE2_OPERDA + BE2_CODRDA"))
		aAdd(aRet, BEA->BEA_NOMRDA)
	ELSEIF cAliasCab == "B4Q"
		aAdd(aRet, POSICIONE("BE2", 1, XFILIAL("BE2")+(cAliasCab)->(B4Q_OPEMOV+B4Q_ANOAUT+B4Q_MESAUT+B4Q_NUMAUT), "BE2_OPERDA + BE2_CODRDA"))
		aAdd(aRet, B4Q->B4Q_NOMRDA)
	ELSE
		aAdd(aRet,&(cAliasCab + "->(" + cAliasCab + "_OPERDA+" + cAliasCab +"_CODRDA)"))	// 03-RDA
		aAdd(aRet,&(cAliasCab + "->"  + cAliasCab + "_NOMRDA"))	// 04-Nome RDA
	ENDIF
	aAdd(aRet,&(cAliasCab +"->(" + cAliasCab +"_OPEUSR+" + cAliasCab +"_CODEMP+" + cAliasCab +"_MATRIC+" + cAliasCab +"_TIPREG+" + cAliasCab +"_DIGITO)")) 			   		// 05-Matricula
	aAdd(aRet,&(cAliasCab +"->(" + cAliasCab +"_CONEMP+" + cAliasCab +"_VERCON+" + cAliasCab +"_SUBCON+" + cAliasCab +"_VERSUB)"))			 			   		// 06-Contrato e SubContrato
	aAdd(aRet,&(cAliasCab +"->(" + cAliasCab +"_NOMUSR)")) 														   		// 07-Nome Usuario
	If cAliasCab == "BEA"
		cMatVida := BEA->BEA_MATVID
		cCPF     := BEA->BEA_CPFUSR
	Else
		cMatVida := Posicione("BA1",2,xFilial("BA1")+&(cAliasCab + "->(" + cAliasCab + "_OPEUSR+" + cAliasCab + "_CODEMP+" + cAliasCab + "_MATRIC+" + cAliasCab + "_TIPREG)"),"BA1_MATVID")
		cCPF     := Posicione("BA1",2,xFilial("BA1")+&(cAliasCab + "->(" + cAliasCab + "_OPEUSR+" + cAliasCab + "_CODEMP+" + cAliasCab + "_MATRIC+" + cAliasCab + "_TIPREG)"),"BA1_CPFUSR")
	EndIf
	
	//Define o alias de critica - Para protocolo de reembolso será tratado de outra maneira, pois não possui críticas no protocolo de reembolso, e sim motivo de indeferimento
	DO CASE
	CASE cAliasCab == "B44"
		cAliasCri   := "B46"
	CASE cAliasCab == "B44"
		cAliasCri   := "B46"
	CASE cAliasCab == "B4A"
		cAliasCri   := "BEG"
	CASE BEA->BEA_TIPO   == "3"
		IF     BEA->BEA_TIPGUI == "03"	//	Internação
			cAliasCri := "BEL"
		ELSEIF BEA->BEA_TIPGUI == "11"	//	Prorrogação (Evolução)
			cAliasCri := "BQZ"
		ENDIF
	CASE cAliasCab == "B4Q"
		cAliasCri   := "BQZ"
	CASE cAliasCab == "BOW" //Protocolo de reembolso, não possui críticas
		cAliasCri   := "BOW"
	OTHERWISE
	 	cAliasCri   := "BEG"
	ENDCASE
	
	aAdd(aRet,cCpf)      // 08-CPF Usuario
	aAdd(aRet,cMatVida)  // 09-Matricula da Vida
	aAdd(aRet,cAliasCri) // 10-Alias Critica
	aAdd(aRet,&(cAliasCab + "->" + cAliasCab + "_OPEMOV"))	// 11 - OPEMOV
	IF (cAliasCab == "B4Q")  //Nova Prorrogação
		aAdd(aRet,"11")	// 12 - TIPGUI
	ELSEIF (cAliasCab == "BOW") //Protocolo de reembolso
		aAdd(aRet,"")
	ELSE
		aAdd(aRet,&(cAliasCab + "->" + cAliasCab + "_TIPGUI"))	// 12 - TIPGUI
	ENDIF
	
	IF (cAliasCab == "BOW")
		aAdd(aRet,&(cAliasCab + "->" + cAliasCab + "_DTDIGI"))
	ELSE
	aAdd(aRet,&(cAliasCab + "->" + cAliasCab + "_DATPRO"))	// 13 - DATPRO
	ENDIF	
EndIf


If !lGuiaBEA .And. cAliasCab =="BEA"
	//ESSE ITEM SE FAZ NECESSARIOS DEVIDO NA CONCEPÇÃO DA NOVA PRORROGAÇÃO NAO CRIAVA A BEA
	If B4Q->(DbSeek(xFilial("B4Q")+cGuia))
		cAliasCab:="B4Q"
		aAdd(aRet,(cAliasCab)->(Recno())) 																	// 01-RECNO
		aAdd(aRet, IIF(cAliasCab == "BOW", cGuia, &(cAliasCab + "->(" + cAliasCab + "_OPEMOV+" + cAliasCab + "_ANOAUT+" + cAliasCab + "_MESAUT+" + cAliasCab + "_NUMAUT)"))) 	// 02-Guia completa
		aAdd(aRet, POSICIONE("BE2", 1, XFILIAL("BE2")+(cAliasCab)->(B4Q_OPEMOV+B4Q_ANOAUT+B4Q_MESAUT+B4Q_NUMAUT), "BE2_OPERDA + BE2_CODRDA"))
		aAdd(aRet, B4Q->B4Q_NOMRDA)
		aAdd(aRet,&(cAliasCab +"->(" + cAliasCab +"_OPEUSR+" + cAliasCab +"_CODEMP+" + cAliasCab +"_MATRIC+" + cAliasCab +"_TIPREG+" + cAliasCab +"_DIGITO)")) 			   		// 05-Matricula
		aAdd(aRet,&(cAliasCab +"->(" + cAliasCab +"_CONEMP+" + cAliasCab +"_VERCON+" + cAliasCab +"_SUBCON+" + cAliasCab +"_VERSUB)"))			 			   		// 06-Contrato e SubContrato
		aAdd(aRet,&(cAliasCab +"->(" + cAliasCab +"_NOMUSR)")) 														   		// 07-Nome Usuario
		cMatVida := Posicione("BA1",2,xFilial("BA1")+&(cAliasCab + "->(" + cAliasCab + "_OPEUSR+" + cAliasCab + "_CODEMP+" + cAliasCab + "_MATRIC+" + cAliasCab + "_TIPREG)"),"BA1_MATVID")
		cCPF     := Posicione("BA1",2,xFilial("BA1")+&(cAliasCab + "->(" + cAliasCab + "_OPEUSR+" + cAliasCab + "_CODEMP+" + cAliasCab + "_MATRIC+" + cAliasCab + "_TIPREG)"),"BA1_CPFUSR")
		cAliasCri   := "BQZ"
		
		aAdd(aRet,cCpf)      // 08-CPF Usuario
		aAdd(aRet,cMatVida)  // 09-Matricula da Vida
		aAdd(aRet,cAliasCri) // 10-Alias Critica
		aAdd(aRet,&(cAliasCab + "->" + cAliasCab + "_OPEMOV"))	// 11 - OPEMOV
		aAdd(aRet,"11")	// 12 - TIPGUI
		aAdd(aRet,&(cAliasCab + "->" + cAliasCab + "_DATPRO"))	// 13 - DATPRO
	Endif	
Endif


RestArea(aAreaBEA)

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PLSA773Ger ³ Autor ³ Totvs                 ³ Data ³03/06/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de geração da Justificativa de Negativa...           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSA773 - Protocolo de Justificativas de Negativa           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA773Ger(cAlias,nReg,nOpc)

LOCAL aBene := {}
LOCAL aOperadora := {}
LOCAL aNegativas := {}
LOCAL cAliasGuia := IIf(!EMPTY(B00->B00_ALIGUI), AllTrim(B00->B00_ALIGUI),"BEA")
LOCAL aGuia := PA773Guia(AllTrim(B00->B00_NUMGUI), cAliasGuia)

If !(MsgYesNo(STR0008+B00->B00_COD)) // "Deseja gerar a Justificativa de Negativa do protocolo: "
	Return (.T.)
Endif

If !EMPTY(aGuia)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Preenche dados do Beneficiário...                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aBene := { aGuia[07],aGuia[08],aGuia[05] }

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona na Operadora para Dados Cadastrais...                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BA0->(DbSetOrder(1))
	BA0->(DbSeek(xFilial("BA0") + aGuia[11]))
	aOperadora := { BA0->(BA0_NOMINT),BA0->(BA0_CIDADE),BA0->(BA0_EST) }

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Preenche dados das Negativas...                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cAliasGuia == "BOW" //Protocolo de reembolso
		aNegativas := P001AIndef(aGuia)
	else
		aNegativas := P773Negat(aGuia)
	endif

	If ExistBlock( "PLS773DOT" )
		cAliCab := Iif(B00->(FieldPos("B00_ALIGUI")) > 0,B00->B00_ALIGUI,"BEA")
		cChvGui := B00->B00_NUMGUI

		ExecBlock( "PLS773DOT", .F., .F., {cAliCab,cChvGui,aGuia,aNegativas,aBene} )

		Return (.T.)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Emite a Justificativa...                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	If !EMPTY(aNegativas)
		PL773Just(aBene,aOperadora,aNegativas)
	ElseIf cAliasGuia == "BOW"
		Aviso( STR0009, STR0091 , {STR0006} ) // "Atenção", "Não existem negativas para este protocolo de reembolso. Verifique o status e itens do protocolo."		
	Else
		Aviso( STR0009, STR0032 , {STR0006} ) 	// "Atenção", "As Negativas dessa Guia já foram tratadas !!!"
	EndIf
Else
	Aviso( STR0009, STR0033 , {STR0006} ) 			// "Atenção","Problema !!! Guia não encontrada !!!"
EndIf

Return (.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ P773Negat ³ Autor ³ Totvs                 ³ Data ³03/06/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna array com os procedimentos da guia e suas negativas.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PLSA773 - Protocolo de Justificativas de Negativa           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function P773Negat(aGuia,lRN395)

LOCAL aRet := {}
LOCAL aObs := {}
LOCAL aProced	:= {}
LOCAL aCriticas	:= {}
LOCAL cAlias1	:= GetNextAlias()
LOCAL cAlias2	:= GetNextAlias()
LOCAL cAliasCri := ""	//	Tabela de Críticas
LOCAL cAliasPro := ""	//	Tabela de Procedimentos
LOCAL cAliasCab := ""	//	Tabela de Cabeçalho da Guia
LOCAL cSql := ""
LOCAL cData := ""
LOCAL dDtGui := ""
LOCAL cCodPro := ""
LOCAL cCampos := ""
LOCAL cCritica := ""
LOCAL cChaveSIX := ""
LOCAL lLacoBQV := .F.
LOCAL nPos := 0

DEFAULT lRN395  := .F.

cAliasCri := aGuia[10]
cAliasPro := PLSRELGUI(cAliasCri, 2)
IF cAliasPro == "BE2"	//	Atendimentos
	BE2->(DBSETORDER(1))
	IF !BE2->(DBSEEK(XFILIAL() + B00->B00_NUMGUI))
		cAliasPro	:= "B4C"	//	Anexos Clínicos
	ENDIF
ENDIF
cAliasCab := PLSRELGUI(cAliasPro, 1)
If cAliasCab == "BEA" .AND.  !(cAliasCab)->(DbSeek(xFilial()+IIF(cAliasCab $ "BOW", B00->B00_COD, B00->B00_NUMGUI)))
	// esse item se faz necessarios devido na conepção da nova rotina de prorrogação não estava gerando BEA. 
	cAliasCab := "B4Q"
Endif

(cAliasCab)->(DBSEEK(XFILIAL()+IIF(cAliasCab $ "BOW", B00->B00_COD, B00->B00_NUMGUI)))
(cAliasCab)->(DBSETORDER(IIF(cAliasCab $ "BE4", 2, 1)))
(cAliasCab)->(DBSEEK(XFILIAL()+IIF(cAliasCab $ "BOW", B00->B00_COD, B00->B00_NUMGUI)))
dDtGui := (cAliasCab)->(&(cAliasCab + IIF(cAliasCab $ "BOW", "_DTDIGI","_DATPRO")))	//	Data do procedimento
IF EMPTY(dDtGui)
	IF (cAliasCab)->(FIELDPOS(cAliasCab + "_DTDIGI")) > 0	//	Verifica se existe Data da Digitação na Tabela Corrente
		dDtGui := (cAliasCab)->(&(cAliasCab + "_DTDIGI"))	//	Data da Inclusão da Guia
	ELSE
		IF !EMPTY(B00->B00_DTATEN)
			dDtGui := B00->(MIN(B00_DTATEN, B00_DTPROT))	//	Data do Atendimento
		ELSE
			dDtGui := B00->B00_DTPROT
		ENDIF
	ENDIF
ENDIF
aRet := {dDtGui}// Data do atendimento da Guia
WHILE .T.	//	Serve para processar Críticas de Procedimentos e com Prorrogação
	//	Monta Campos do Select e Group By
	cCampos := cAliasPro + "_FILIAL, " + cAliasPro + "_CODPAD, " + cAliasPro + "_CODPRO, " + ;
		IIF(cAliasPro <> "B45" .AND. (cAliasPro)->(FIELDPOS(cAliasPro + "_DESPRO")) > 0, cAliasPro + "_DESPRO, ", "") + ;
		cAliasPro + "_QTDPRO, " + cAliasPro + "_DATPRO, "
	If lRN395
		cCampos += cAliasPro + "_AUDITO, "
	EndIf
	IF cAliasCri $ "BEL,BQZ"
		cCampos += cAliasCri + "_CODOPE, "
		cCampos += cAliasCri + "_ANOINT, "
		cCampos += cAliasCri + "_MESINT, "
		cCampos += cAliasCri + "_NUMINT, "
	Else
		cCampos += cAliasCri + "_OPEMOV, "
		cCampos += cAliasCri + "_ANOAUT, "
		cCampos += cAliasCri + "_MESAUT, "
		cCampos += cAliasCri + "_NUMAUT, "
	EndIf
	cCampos += cAliasCri + "_SEQUEN "
	cSql := "SELECT " + cCampos + CRLF

	//	Cabeçalho da Guia
	cSql += "FROM " + RetSqlName(cAliasCab) + " " + cAliasCab + " " + CRLF

	//Procedimentos
	cSql += "INNER JOIN " + RetSqlName(cAliasPro) + " " + cAliasPro + " "
	cSql +=    "ON " + cAliasPro + "_FILIAL = '" + XFILIAL(cAliasPro) + "' "
	IF     cAliasPro == "BQV" .And. aGuia[12] == "02"
		cSql += "AND " + cAliasCab + "_OPEMOV = " + cAliasPro + "_CODOPE "
		cSql += "AND " + cAliasCab + "_ANOAUT = " + cAliasPro + "_ANOINT "
		cSql += "AND " + cAliasCab + "_MESAUT = " + cAliasPro + "_MESINT "
		cSql += "AND " + cAliasCab + "_NUMAUT = " + cAliasPro + "_NUMINT "
	ELSEIF cAliasPro $ "BEJ,BQV"
		cSql += "AND " + cAliasCab + IIf(cAliasCab=='BEA' .OR. cAliasCab=='B4Q', "_OPEMOV = ", "_CODOPE = " ) + cAliasPro + "_CODOPE "
		cSql += "AND " + cAliasCab + IIf(cAliasCab=='B4Q', "_ANOAUT = ", "_ANOINT = " ) + cAliasPro + "_ANOINT "
		cSql += "AND " + cAliasCab + IIf(cAliasCab=='B4Q', "_MESAUT = ", "_MESINT = " ) + cAliasPro + "_MESINT "
		cSql += "AND " + cAliasCab + IIf(cAliasCab=='B4Q', "_NUMAUT = ", "_NUMINT = " ) + cAliasPro + "_NUMINT "
	ELSE
		cSql += "AND " + cAliasCab + "_OPEMOV = " + cAliasPro + "_OPEMOV "
		cSql += "AND " + cAliasCab + "_ANOAUT = " + cAliasPro + "_ANOAUT "
		cSql += "AND " + cAliasCab + "_MESAUT = " + cAliasPro + "_MESAUT "
		cSql += "AND " + cAliasCab + "_NUMAUT = " + cAliasPro + "_NUMAUT "
	EndIf
	cSql +=   "AND " + cAliasPro + ".D_E_L_E_T_ = ' ' " + CRLF

	//	Críticas
	cSql += "INNER JOIN " + RetSqlName(cAliasCri) + " " + cAliasCri + " "
	cSql +=    "ON " + cAliasCri + "_FILIAL = '" + XFILIAL(cAliasCri) + "' "
	IF cAliasCri $ "BEL,BQZ"
		cSql += "AND " + cAliasCri + "_CODOPE = " + cAliasPro + "_CODOPE "
		cSql += "AND " + cAliasCri + "_ANOINT = " + cAliasPro + "_ANOINT "
		cSql += "AND " + cAliasCri + "_MESINT = " + cAliasPro + "_MESINT "
		cSql += "AND " + cAliasCri + "_NUMINT = " + cAliasPro + "_NUMINT "
	Else
		cSql += "AND " + cAliasCri + "_OPEMOV = " + cAliasPro + "_OPEMOV "
		cSql += "AND " + cAliasCri + "_ANOAUT = " + cAliasPro + "_ANOAUT "
		cSql += "AND " + cAliasCri + "_MESAUT = " + cAliasPro + "_MESAUT "
		cSql += "AND " + cAliasCri + "_NUMAUT = " + cAliasPro + "_NUMAUT "
	EndIf
	cSql +=   "AND " + cAliasCri + ".D_E_L_E_T_ = ' ' "
	cSql += CRLF
	cSql += "WHERE " + cAliasCab + ".D_E_L_E_T_ = ' ' AND " + cAliasCab + "_FILIAL = '" + xFilial(cAliasCab) + "' "
	cSql +=   "AND " + cAliasPro + "_NIVAUT = ' ' AND " + cAliasPro + "_NIVCRI <> ' ' "
	cSql +=   "AND " + cAliasCri + "_SEQUEN = " + cAliasPro + "_SEQUEN "

	//	Número da Guia
	If cAliasCri $ "BEL,BQZ"
		cSql += "AND " + cAliasPro + "_CODOPE = '" + SubStr(aGuia[02],01,4) + "' "
		cSql += "AND " + cAliasPro + "_ANOINT = '" + SubStr(aGuia[02],05,4) + "' "
		cSql += "AND " + cAliasPro + "_MESINT = '" + SubStr(aGuia[02],09,2) + "' "
		cSql += "AND " + cAliasPro + "_NUMINT = '" + SubStr(aGuia[02],11,8) + "' "
		If lRN395 .And. cAliasCri == "BQZ" //"BQV"
			cSql += " AND " + cAliasPro + "_PROATE = '"+Alltrim(B00->B00_COD)+ "' "
		EndIf
	Else
		cSql += "AND " + cAliasPro + "_OPEMOV = '" + SubStr(aGuia[02],01,4) + "' "
		cSql += "AND " + cAliasPro + "_ANOAUT = '" + SubStr(aGuia[02],05,4) + "' "
		cSql += "AND " + cAliasPro + "_MESAUT = '" + SubStr(aGuia[02],09,2) + "' "
		cSql += "AND " + cAliasPro + "_NUMAUT = '" + SubStr(aGuia[02],11,8) + "' "
	EndIf

	//	Matricula
	IF cAliasPro $ "BEJ,B45,B4C"
		cSql += "AND " + cAliasCab + "_OPEUSR = '" + SubStr(aGuia[05],01,4) + "' "
		cSql += "AND " + cAliasCab + "_CODEMP = '" + SubStr(aGuia[05],05,4) + "' "
		cSql += "AND " + cAliasCab + "_MATRIC = '" + SubStr(aGuia[05],09,6) + "' "
		cSql += "AND " + cAliasCab + "_TIPREG = '" + SubStr(aGuia[05],15,2) + "' "
		cSql += "AND " + cAliasCab + "_DIGITO = '" + SubStr(aGuia[05],17,1) + "' "
	Else
		cSql += "AND " + cAliasPro + "_OPEUSR = '" + SubStr(aGuia[05],01,4) + "' "
		cSql += "AND " + cAliasPro + "_CODEMP = '" + SubStr(aGuia[05],05,4) + "' "
		cSql += "AND " + cAliasPro + "_MATRIC = '" + SubStr(aGuia[05],09,6) + "' "
		cSql += "AND " + cAliasPro + "_TIPREG = '" + SubStr(aGuia[05],15,2) + "' "
		cSql += "AND " + cAliasPro + "_DIGITO = '" + SubStr(aGuia[05],17,1) + "' "
	EndIf

	If lRN395
		cSql += " AND " + iif(lLacoBQV,cAliasPro,cAliasCab) + "_PROATE = '"+Alltrim(B00->B00_COD)+ "' "
	EndIf
	cSql += CRLF
	cSql += "GROUP BY " + cCampos
	If lRN395
		cSql +=  " ORDER BY "+cAliasPro+"_AUDITO DESC "
	EndIf
	cSql := ChangeQuery(cSql)
	DBUseArea( .T., "TOPCONN", TCGENQRY(,,cSql), cAlias1, .F., .T. )
	IF !(cAlias1)->(Eof())
		While !(cAlias1)->( EOF() )
			aProced := {}
			aAdd( aProced,(cAlias1)->(&(cAliasPro + "_CODPAD")) + '-' + (cAlias1)->(&(cAliasPro + "_CODPRO")) )
			cDesPro := posicione("BR8",1,xFilial("BR8")+(cAlias1)->(&(cAliasPro + "_CODPAD+" + cAliasPro + "_CODPRO")),"BR8_DESCRI")
			IF EMPTY(cDesPro)
				cDesPro := (cAlias1)->(&(cAliasPro + "_DESPRO"))
			EndIf
			aAdd( aProced,cDesPro )
			aAdd( aProced,(cAlias1)->(&(cAliasPro + "_QTDPRO")) )

			// Adiciona as criticas em Procedimentos
			cSql := "SELECT " + cAliasCri + "_CODGLO, " + cAliasCri + "_DESGLO, " + cAliasCri + "_INFGLO " + CRLF
			cSql +=   "FROM " + RetSQLName(cAliasCri) + " " + CRLF
			cSql +=  "WHERE " + cAliasCri + "_FILIAL = '"	+ xFilial(cAliasCri)	+"' "
			If cAliasCri $  "BEL,BQZ"
				cSql +=  "AND " + cAliasCri + "_CODOPE = '"	+ (cAlias1)->&(cAliasCri+"_CODOPE") +"' "
				cSql +=  "AND " + cAliasCri + "_ANOINT = '"	+ (cAlias1)->&(cAliasCri+"_ANOINT") +"' "
				cSql +=  "AND " + cAliasCri + "_MESINT = '"	+ (cAlias1)->&(cAliasCri+"_MESINT") +"' "
				cSql +=  "AND " + cAliasCri + "_NUMINT = '"	+ (cAlias1)->&(cAliasCri+"_NUMINT") +"' "
				cSql +=  "AND " + cAliasCri + "_CODGLO <> '025' " 
				cSql +=  "AND " + cAliasCri + "_CODGLO <> '' " 
			Else
				cSql +=  "AND " + cAliasCri + "_OPEMOV = '"	+ (cAlias1)->&(cAliasCri+"_OPEMOV") +"' "
				cSql +=  "AND " + cAliasCri + "_ANOAUT = '"	+ (cAlias1)->&(cAliasCri+"_ANOAUT") +"' "
				cSql +=  "AND " + cAliasCri + "_MESAUT = '"	+ (cAlias1)->&(cAliasCri+"_MESAUT") +"' "
				cSql +=  "AND " + cAliasCri + "_NUMAUT = '"	+ (cAlias1)->&(cAliasCri+"_NUMAUT") +"' "
				cSql +=  "AND " + cAliasCri + "_CODGLO <> '025' " 
				cSql +=  "AND " + cAliasCri + "_CODGLO <> '' " 
			EndIf

			cSql +=    "AND " + cAliasCri + "_SEQUEN = '"	+ (cAlias1)->&(cAliasCri+"_SEQUEN") +"' "
			cSql +=    "AND D_E_L_E_T_ = ' ' "
			cSql +=  "ORDER BY " + cAliasCri + "_SEQUEN"
			cSql := ChangeQuery(cSql)
			dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAlias2,.F.,.T.)
			aCriticas := {}

			If !(cAlias2)->(Eof())

				While !(cAlias2)->( EOF() )
					cCritica := (cAlias2)->&(cAliasCri+"_INFGLO")
					IF EMPTY(cCritica)
						cCritica := (cAlias2)->&(cAliasCri+"_DESGLO")
					ENDIF

					//	Não considera Crítica em Branco ou que tem somente o Número do Procedimento
					IF !(EMPTY(cCritica) .OR. ALLTRIM(cCritica) $ aProced[1])
						aAdd( aCriticas, cCritica)
						aAdd( aCriticas,(cAlias2)->&(cAliasCri+"_CODGLO") )
					ENDIF

					(cAlias2)->( DbSkip() )
				EndDo
			EndIf
			(cAlias2)->(DbCloseArea())
			aAdd( aProced, aCriticas )
			If lRN395
				aAdd( aProced, (cAlias1)->(&(cAliasPro + "_AUDITO")) )
			EndIf
			(cAlias1)->(DbSkip())
			If ExistBlock( "PL773OBS" )
				aObs := ExecBlock( "PL773OBS", .F., .F., {aProced} )
				If ValType(aObs) == "A"
					aAdd( aProced,aObs )
				Else
					Help("",1,"PLSA773OBS")
				Endif
			EndIf
			aAdd( aRet,aProced )
			aCriticas := {}
			aProced := {}
		EndDo
	EndIf
	(cAlias1)->(DbCloseArea())
	IF cAliasCri $ "BEL,BEG" .AND. cAliasCab $ "BE4,BEA" 	//	Se tem Crítica de Internação ou Atendimento, verifica se tem também na Prorrogação
		cAliasCri := "BQZ"
		cAliasPro := "BQV"
		lLacoBQV  := .T.
	ELSE	//	Senão sai
		EXIT
	ENDIF
ENDDO
B53->(DBSETORDER(1))
IF B53->(DBSEEK(XFILIAL() + aGuia[2]))	//	Verifica se está na Auditoria
	(cAliasPro)->(DBSETORDER(1))	//	Número Guia
	B72->(DBSETORDER(1))
	IF B72->(DBSEEK(XFILIAL() + B53->(B53_ALIMOV + B53_RECMOV)))	//	Trata o parecer
		WHILE !B72->(EOF()) .AND. XFILIAL("B72") + B53->(B53_ALIMOV + B53_RECMOV) == B72->(B72_FILIAL + B72_ALIMOV + B72_RECMOV)
			IF B72->B72_PARECE <> "0"	//	Não Autorizado
				cCodPro := ALLTRIM(B72->(B72_CODPAD + "-" + B72_CODPRO))
				nPos := ASCAN(aRet, {|x| ALLTRIM(x[1]) == ALLTRIM(cCodPro)}, 2)
				IF nPos == 0	//	Não deixa duplicar Procedimento
					AADD(aProced, cCodPro)
					AADD(aProced, Posicione("BR8", 1, xFilial("BR8") + B72->(B72_CODPAD + B72_CODPRO), "BR8_DESCRI"))
					AADD(aProced, B72->B72_QTDAUT)
				ENDIF
				AADD(aCriticas, "(" + B72->B72_MOTIVO + ") " + Posicione("BCT", 1, xFilial("BCT") + B53->B53_CODOPE + B72->B72_MOTIVO, "BCT_DESCRI"))
				IF nPos > 0	//	Inclui Status da Auditoria
					AADD(aRet[nPos, 4], aCriticas[1])
				ELSE
					AADD(aProced, aCriticas )
					If lRN395
						aAdd(aProced, "0")
					EndIf
					AADD(aRet, aProced )
				ENDIF
				aCriticas := {}
				aProced := {}
			ENDIF
			B72->(DBSKIP())
		ENDDO
	ELSEIF (cAliasPro)->(DBSEEK(XFILIAL() + B53->B53_NUMGUI))  	//	Se não existir Parecer e nem Crítica
		SIX->(DBSETORDER(1))
		SIX->(DBSEEK(cAliasPro))	//	Indice "1" por Guia
		cChaveSIX := ALLTRIM(SIX->CHAVE)
		WHILE !(cAliasPro)->(EOF()) .AND. XFILIAL(cAliasPro) + B53->B53_NUMGUI $ &(cAliasPro + "->(" + cChaveSIX + ")")
			cCodPro := ALLTRIM(&(cAliasPro + "->(" + cAliasPro + "_CODPAD " + " + '-' + " + cAliasPro + "_CODPRO)"))
			IF ASCAN(aRet, {|x| ALLTRIM(x[1]) == cCodPro}, 2) == 0	//	Não deixa duplicar Procedimento
			  IF &(cAliasPro + "->" + cAliasPro + "_STATUS") == "0"	//	Não Autorizada
					AADD(aProced, cCodPro)
					AADD(aProced, Posicione("BR8", 1, xFilial("BR8") + &(cAliasPro + "->(" + cAliasPro + "_CODPAD + " + cAliasPro + "_CODPRO)"), "BR8_DESCRI"))
					AADD(aProced, &(cAliasPro + "->" + cAliasPro + "_QTDPRO"))
				  AADD(aCriticas, "Não Autorizado")
					AADD(aProced, aCriticas )
					AADD(aRet, aProced )
					aCriticas := {}
					aProced := {}
				ENDIF
			ENDIF
			(cAliasPro)->(DBSKIP())
		ENDDO
	ENDIF
ENDIF
IF LEN(aRet) == 1
	aRet := {}	//	Se os itens em Auditoria foram Autorizados
ENDIF

If LEN(aRet) >= 2
	
	If LEN(aRet[2][4]) == 0
		aAdd( aRet[2][4],STR0007 ) //"Não encontrado críticas para o procedimento." 
	EndIf 
EndIf

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PL773Just º Autor ³ Totvs              º Data ³ 03/06/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Confecção e Impressao das Justificaticas de Negativas      º±±
±±º          ³ Via Microsoft Word                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSA773 - Protocolo de Justificativas de Negativa          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PL773Just(aBene,aOperadora,aNegativas,aAutorizad,lProtRN395,lImpEmail,lAtendTMK)

LOCAL nI := 0
LOCAL lRetMail := .F.
LOCAL lEncerra := .F.
LOCAL lCopy1 := .F.
LOCAL lCopy2 := .F.
LOCAL aProc := {.F.,.F.}
LOCAL cArqAgl := ""
LOCAL cMensag := ""
LOCAL cPathTMP := ""
LOCAL cPathArq := GetNewPar( "MV_PLDIDOT" , "\dot" ) // Define o local de origem dos arquivos de modelo .DOT dentro da pasta system que serão utilizados pelo SIGAPLS.
LOCAL cEmailTo := ""
LOCAL cFile := ""
LOCAL cArqDOC := ""

Default aAutorizad := {}
Default lProtRN395 := .F.
Default lImpEmail  := .F.
Default lAtendTMK  := .F.

Private aWord	:= {}
Private hWord	:= Nil
Private nConDoc	:= 0
Private cArqDot	:= ""
Private cPathEst:= ALLTRIM(GetNewPar( "MV_PLDIRJN", "c:\temp_negativa" )) // Path onde serao gravados os arquivos DOT na estacao de trabalho referentes á Declaracao de Quitação de Débitos.

If Empty(cPathArq)
	cPathArq := GetSrvProfString("StartPath", "")
Else
	If !(Substr(cPathArq,1,1) == "\" .OR. Substr(cPathArq,1,1) == "/")
		cPathTMP := GetSrvProfString("StartPath", "")
		cPathArq := IIF( Substr(cPathTMP,Len(cPathTMP),1) $ "\/", cPathTMP, cPathTMP+"\" ) + cPathArq
	EndIf
EndIf
cPathArq := IIF( Substr(cPathArq,Len(cPathArq),1) $ "\/", cPathArq, cPathArq+"\" )
If Empty(cPathEst)
	cPathEst := GetTempPath()
EndIf
cPathEst := PLSMUDSIS(cPathEst)

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Inicia a Integracao com o Word                                          º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
If lAtendTMK
	cArqDot  := "protocolo_callcenter.dot"
	cArqAgl  := "protocolo_callcenters.dot"
ElseIf lProtRN395
	cArqDot  := "protocolo_atendimento.dot"
	cArqAgl  := "protocolo_atendimentos.dot"
Else
	cArqDot  := "justificativa_negativa.dot"
	cArqAgl  := "justificativa_negativas.dot"
EndIf
//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Se nao for alterado via parametro procura o arquivo na pasta "system"   º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
cPathDot := PLSMUDSIS(cPathArq + cArqDot)
cPathAgl := PLSMUDSIS(cPathArq + cArqAgl)

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Verifica a Existencia dos Arquivos DOT no StartPath do Protheus         º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
If !File(cPathDot)
	Aviso( STR0009,STR0010 +CRLF+ cPathDot +CRLF+ STR0011,{STR0006} ) //"Atenção" , "O arquivo de Configuração:" , "nao foi encontrado pelo Servidor!!!"
	Return()
EndIf

If !File(cPathAgl)
	Aviso( STR0009,STR0010 +CRLF+ cPathAgl +CRLF+ STR0011,{STR0006} ) //"Atenção" , "O arquivo de Configuração:" , "nao foi encontrado pelo Servidor!!!"
	Return()
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Verifica Path do Temporário para gravação na Estacao de Trabalho        º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
If Substr(cPathEst,1,1) == "\" .OR. Substr(cPathEst,1,1) == "/"
	cMensag := STR0012 +CRLF+ cPathEst +CRLF+ STR0013 +CRLF+ GetTempPath() //"Não foi validado o diretório temporário da Estação:" , "Os arquivos temporários serão gravados no diretório:"
	Aviso( STR0009 , cMensag , {STR0006} ) // "Atenção"
	cPathEst := PLSMUDSIS(GetTempPath())
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Verifica Path para Armazenamento na Estacao de Trabalho                 º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
If Substr(cPathEst,len(cPathEst),1) $ "\/"
	cPathEst := Substr(cPathEst,1,len(cPathEst)-1)
EndIf
MontaDir( cPathEst )

//	Se ja existir arquivos no local, serão fechados e apagados para a nova geracao
cFile := PLSMUDSIS(Lower( cPathEst + "\" + cArqDot ))
If File( cFile )
	OLE_CloseFile( cFile )
	OLE_CloseLink( cFile )
	Ferase( cFile )
EndIf
cFile := PLSMUDSIS(Lower( cPathEst + "\" + cArqAgl ))
If File( cFile )
	OLE_CloseFile( cFile )
	OLE_CloseLink( cFile )
	Ferase( cFile )
EndIf
cFile := PLSMUDSIS(Lower( cPathEst + "\" + SubStr(cArqAgl,1,Len(cArqAgl)-4) + ".doc" ))
If File( cFile )
	OLE_CloseFile( cFile )
	OLE_CloseLink( cFile )
	Ferase( cFile )
EndIf

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Faz a copia dos arquivos do Servidor para o Remote                      º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
lCopy1 := CpyS2T( cPathDot , cPathEst , .F. )
lCopy2 := CpyS2T( cPathAgl , cPathEst , .F. )

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Verifica as Copias                                                      º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
If !lCopy1 .Or. !lCopy2
	Aviso( STR0014 , STR0015 + CRLF + cPathDot + CRLF + cPathEst , {STR0006} ) //"Processamento Cancelado" , "Houve um problema com a cópia dos arquivos de configuraçao:"
	Return()
EndIf

Processa( {|| aProc := GeraWord(aBene,aOperadora,aNegativas,aAutorizad,lProtRN395,lAtendTMK)} , STR0016 , STR0017 , .F. ) //"Iniciando o processamento..." , "Aguarde"
If aProc[01]

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//º	Fecha os Documentos                                                     º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	For nI := 1 to nConDoc
		OLE_CloseFile( aWord[nConDoc] )
		OLE_CloseLink( aWord[nConDoc] )
	Next

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//º	Cria Documento Unico para aglutinar os resultados                       º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	hWord := OLE_CreateLink()
	OLE_NewFile( hWord , PLSMUDSIS(cPathEst + "\" + cArqAgl) )
	OLE_SetPropertie( hWord, oleWdVisible, .F. )

	OLE_SetDocumentVar( hWord, 'nQtArqs'    , nConDoc )
	OLE_SetDocumentVar( hWord, 'nomeArquivo', PLSMUDSIS("\impcarta") )
	OLE_SetDocumentVar( hWord, 'pastaDocs'  , cPathEst )

	OLE_UpdateFields( hWord )
	OLE_SaveAsFile( hWord, PLSMUDSIS(cPathEst + "\" + SubStr(cArqAgl,1,Len(cArqAgl)-4) + ".doc"),,, .F., oleWdFormatDocument )

  If lAtendTMK
		OLE_ExecuteMacro( hWord, "JuntaTudoCallCenter" )
	ElseIf lProtRN395
		OLE_ExecuteMacro( hWord, "JuntaTudoProtoc" )
	Else
		OLE_ExecuteMacro( hWord, "JuntaTudo" )
	EndIf

	OLE_SaveAsFile( hWord, PLSMUDSIS(cPathEst + "\" + SubStr(cArqAgl,1,Len(cArqAgl)-4) + ".doc"),,, .F., oleWdFormatDocument )

	If !lProtRN395
		//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
		//º	Padrao Protocolo de Negativas pergunta se vai somente gerar PDF         º
		//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
		If MsgYesNo(STR0067) //'Deseja gerar um arquivo PDF?'
			cArqDOC := "justificativa_negativa1"
			aRet := GeraPDF(cPathEst, cArqDOC)
		Else
			lImpEmail := .T.
		EndIf
	ElseIf !lImpEmail
		If lAtendTMK
			cArqDOC := "protocolo_callcenter1"
			aRet := GeraPDF(cPathEst, cArqDOC)
		Else
			cArqDOC := "protocolo_atendimento1"
			aRet := GeraPDF(cPathEst, cArqDOC)
		EndIf
  EndIf
  
  //Alteração claudiol@totvs.com.br
  If lImpEmail
       cArqDOC:= SubStr(cArqAgl,1,Len(cArqAgl)-5)+AllTrim(Str(nConDoc))
  EndIf
  
  IF !EMPTY(cArqDOC)
		//Ponto de Entrada para disponibilizar o caminho e nome do arquivo gerado
		If ExistBlock( "PL773DOC" )
			ExecBlock("PL773DOC",.F.,.F.,{cPathEst, cArqDOC})
		EndIf
	ENDIF
	
	If lImpEmail
		If aProc[02,01]
			//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
			//º	Pergunta se envia a Justificativa por e-mail ou imprime os resultados   º
			//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
			If B00->B00_TPENVI == "2"
				cEmailTo	:= ALLTRIM(Lower(B00->B00_EMAILD))
				If !EMPTY(cEmailTo) .AND. MsgYesNo(STR0018 + AllTrim(Str(nConDoc)) + "." +CRLF+CRLF+ STR0021 +CRLF+ cEmailTo) // "Total de Justificativas de Negativas Geradas: " , "Deseja enviar a Justificativa para o e-mail: "
					lRetMail := A773Mail(cEmailTo, B00->B00_COD, ;
						SubStr(cArqAgl,1,Len(cArqAgl)-5)+AllTrim(Str(nConDoc)),cPathEst+"\", ;
						cPathArq, aProc[02,02], lProtRN395)
					If lRetMail
						Aviso( STR0009 , STR0022 , {"Ok"} ) // "Atenção" , "E-mail com a Justificativa em anexo enviado com sucesso..."
						lEncerra := .T.
					Else
						Aviso( STR0009 , STR0024 , {STR0006} ) // "Atenção" , "Problemas ao enviar o e-mail ao Usuário. Entre em contato com o administrador."
					EndIf
				Else
					cMensag := ""
					If EMPTY(cEmailTo)
						cMensag += ( STR0009 +CRLF+ STR0023 +CRLF+CRLF ) // "Atenção" , "E-mail não encontrado no cadastro de Protocolos..."
					EndIf
					If MsgYesNo(cMensag + STR0019) // "Deseja Imprimir o Arquivo ?"
						OLE_PrintFile( hWord , "PART" , 2 , nConDoc + 1 , 1 )
						Aviso( STR0009 , STR0020 , {"Ok"} ) // "Atenção" , "Arquivo enviado para impressao..."
						lEncerra := .T.
					Endif
				EndIf
			Else
				If MsgYesNo(STR0018 + AllTrim(Str(nConDoc)) +"." +CRLF+ STR0019) // "Total de Justificativas de Negativas Geradas: " , "Deseja Imprimir o Arquivo ?"
					OLE_PrintFile( hWord , "PART" , 2 , nConDoc + 1 , 1 )
					Aviso( STR0009 , STR0020 , {"Ok"} ) // "Atenção" , "Arquivo enviado para impressao..."
					lEncerra := .T.
				Endif
			EndIf
		EndIf
	EndIf

	OLE_CloseFile( hWord )		// Fecha ultimo arquivo
	OLE_CloseLink( hWord )		// Fecha link com Word

		//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
		//º	Apaga os Arquivos Temporarios                                           º
		//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	For nI := 1 to nConDoc
		If File( PLSMUDSIS(cPathEst + "\" + SubStr(cArqDot,1,Len(cArqDot)-4) + ALLTRIM(STR(nI)) + ".doc") )
			FErase(PLSMUDSIS(cPathEst + "\" + SubStr(cArqDot,1,Len(cArqDot)-4) + ALLTRIM(STR(nI)) + ".doc") )
		EndIf
	Next

		//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
		//º	Exclui os Arquivos Temporarios apos a utilizacao.                       º
		//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	If File( Lower( PLSMUDSIS(cPathEst + "\" + cArqDot) ) )
		Ferase(Lower( PLSMUDSIS(cPathEst + "\" + cArqDot) ) )
	EndIf
	If File( Lower( PLSMUDSIS(cPathEst + "\" + cArqAgl) ) )
		Ferase(Lower( PLSMUDSIS(cPathEst + "\" + cArqAgl) ) )
	EndIf

	If lEncerra
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o campo de Status (B00_STATUS) para Encerrado                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		B00->(RecLock("B00",.F.))
		B00->B00_STATUS  := "2"
		B00->B00_DTENCE  := dDataBase
		B00->B00_HRENCE  := StrTran(Time(),":","")
		B00->(MsUnLock())
	EndIf
EndIf

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GeraWord º Autor ³ Totvs              º Data ³ 03/06/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que gera a pagina a ser impressa atraves do modelo. º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSA773 - Protocolo de Justificativas de Negativa          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraWord(aBene,aOperadora,aNegativas,aAutorizad,lProtRN395,lAtendTMK)

Local aRetGrv	   := {}

Default aAutorizad := {}
Default lProtRN395 := .F.
Default lAtendTMK  := .F.

If lAtendTMK
	CriaDOC()
	ZeraCar(nil,.T.)
	aRetGrv := GravaCar( aBene,aOperadora,nil,nil,.F., .T. )
	If aRetGrv[01]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o campo de Quantidades Geradas (B00_QTDGER)                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		B00->(RecLock("B00",.F.))
		B00->B00_QTDGER := B00->B00_QTDGER + 1
		B00->(MsUnLock())
	EndIf
	OLE_CloseFile( aWord[nConDoc] )
	OLE_CloseLink( aWord[nConDoc] )
ElseIf !EMPTY(aNegativas) .Or. !Empty(aAutorizad)
	CriaDOC()
	ZeraCar(lProtRN395)
	//Recno - NomeCli - AnoRef - CPFCNPJ - Pessoa - ArrayFinanceiro - ArrayOperadora - AllPaid
	aRetGrv := GravaCar( aBene, aOperadora, aNegativas, aAutorizad, lProtRN395 )
	If aRetGrv[01]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o campo de Quantidades Geradas (B00_QTDGER)                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		B00->(RecLock("B00",.F.))
		B00->B00_QTDGER := B00->B00_QTDGER + 1
		B00->(MsUnLock())
	EndIf
	OLE_CloseFile( aWord[nConDoc] )
	OLE_CloseLink( aWord[nConDoc] )
EndIf

Return({.T.,aRetGrv})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GravaCar º Autor ³ Totvs              º Data ³ 03/06/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que grava os dados da Consulta na Carta de Justifi_ º±±
±±º          ³ cativa.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSA773 - Protocolo de Justificativas de Negativa          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaCar( aBene,aOperadora,aNegativas,aAutorizad,lProtRN395,lAtendTMK )

LOCAL aDados	:= Array(13)
LOCAL cTelCen	:= GetNewPar( "MV_PLSRTCA" , "" )	// Define o Telefone da Central de Atendimento a ser utilizado na impressão de cartas do SIGAPLS
LOCAL nFor 		:= 0
LOCAL nI		:= 0
LOCAL nLimIni	:= 1
LOCAL nObs		:= 0
LOCAL cProcedim	:= ""
LOCAL cCriticas	:= ""
LOCAL lEstudo   := .F.
LOCAL lNegado   := .F.

Default aAutorizad := {}
Default lProtRN395 := .F.
Default lAtendTMK  := .F.

aDados[01] := IIf( Empty(aOperadora[02])   ,"[Mun. Operadora não infornado]"	,AllTrim(aOperadora[02]) )
aDados[02] := IIf( Empty(aOperadora[03])   ,"[UF. Operadora não infornado]" 	,AllTrim(aOperadora[03]) )
aDados[03] := StrZero(Day(Date()),2) +" de "+ MesExtenso( Month(Date()))  +" de "+  Str(Year(Date()),4)
aDados[04] := IIf( Empty(aBene[01])        ,"[Beneficiário não infornado]"  	,AllTrim(aBene[01]) )
If lProtRN395
	If !Empty(aNegativas)
		aDados[05] := IIf( Empty(aNegativas[01]),"[Dt. de Atendimento não informada]" 	, ;
	   	StrZero(Day(aNegativas[01]),2) +" de "+ MesExtenso( Month(aNegativas[01]))  +" de "+  Str(Year(aNegativas[01]),4))
	ElseIf !Empty(aAutorizad)
		aDados[05] := IIf( Empty(aAutorizad[01]),"[Dt. de Atendimento não informada]" 	, ;
	   	StrZero(Day(aAutorizad[01]),2) +" de "+ MesExtenso( Month(aAutorizad[01]))  +" de "+  Str(Year(aAutorizad[01]),4))
	EndIf
ElseIf lAtendTMK
	aDados[05] := StrZero(Day(B00->B00_DTPROT),2) +" de "+ MesExtenso( Month(B00->B00_DTPROT))  +" de "+  Str(Year(B00->B00_DTPROT),4)
Else
	aDados[05] := IIf( Empty(aNegativas[01])  ,"[Dt. Negativa não infornado]" 	, ;
   	StrZero(Day(aNegativas[01]),2) +" de "+ MesExtenso( Month(aNegativas[01]))  +" de "+  Str(Year(aNegativas[01]),4))
EndIf
aDados[06] := IIf( Empty(aBene[02])         ,"[CPF não infornado]"           	,Transform(AllTrim(aBene[02]), "@R 999.999.999-99") )
aDados[07] := IIf( Empty(aBene[03])         ,"[Matricula não infornado]"     	,Transform(AllTrim(aBene[03]), "@R !!!!.!!!!.!!!!!!-!!-!") )
aDados[08] := IIf( Empty(cTelCen)           ,"0800-000.0000"                         	,AllTrim(cTelCen) )
aDados[09] := IIf( Empty(aOperadora[01])    ,"[Operadora não infornado]"     	,AllTrim(aOperadora[01]) )
aDados[10] := Alltrim(B00->B00_COD)
If lProtRN395 .Or. lAtendTMK
	IIf(!Empty(B00->B00_OBSERV),aDados[11] := "• OBSERVAÇÕES:"+CRLF+CRLF+B00->B00_OBSERV,aDados[11] := "")
Else
	IIf(!Empty(B00->B00_OBSERV),aDados[11] := "Observações: "+Alltrim(B00->B00_OBSERV),aDados[11] := "")
EndIf	
If lAtendTMK
	aDados[12] := B00->B00_OCOTMK
	aDados[13] := B00->B00_SOLTMK
EndIf
OLE_SetDocumentVar( aWord[nConDoc], "MUNOPE"     ,aDados[01] )
OLE_SetDocumentVar( aWord[nConDoc], "UFOPE"      ,aDados[02] )
OLE_SetDocumentVar( aWord[nConDoc], "DATA"       ,aDados[03] )
OLE_SetDocumentVar( aWord[nConDoc], "NOMEBENE"   ,aDados[04] )
OLE_SetDocumentVar( aWord[nConDoc], "DTNEGATIVA" ,aDados[05] )
OLE_SetDocumentVar( aWord[nConDoc], "NUMCPF"     ,aDados[06] )
OLE_SetDocumentVar( aWord[nConDoc], "MATRICULA"  ,aDados[07] )
OLE_SetDocumentVar( aWord[nConDoc], "TELCENTRAL" ,aDados[08] )
OLE_SetDocumentVar( aWord[nConDoc], "NOMEOPE"    ,aDados[09] )
If lAtendTMK
	OLE_SetDocumentVar( aWord[nConDoc], "NUMPROTOC"  ,aDados[10] )
	OLE_SetDocumentVar( aWord[nConDoc], "OCORRENCIA" ,aDados[12] )
	OLE_SetDocumentVar( aWord[nConDoc], "SOLUCAO"    ,aDados[13] )
ElseIf lProtRN395
	OLE_SetDocumentVar( aWord[nConDoc], "NUMPROTOC"  ,aDados[10] )
	OLE_SetDocumentVar( aWord[nConDoc], "OBSERVACAO" ,aDados[11] )
Else
	OLE_SetDocumentVar( aWord[nConDoc], "OBSERVACAO" ,aDados[11] )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ RN 395 nao tem posicoes chumbadas       	                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lProtRN395
	If len(aAutorizad) > 1
 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Procedimentos autorizados                	                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cProcedim := STR0066 + CRLF + CRLF //"• EVENTOS AUTORIZADOS: "
		For nFor := 1+nLimIni To LEN(aAutorizad)
			cProcedim	+= "Qtd: " + STRZERO(aAutorizad[nFor,03],02) +" - "+ AllTrim(aAutorizad[nFor,02]) +"  -  ("+ AllTrim(aAutorizad[nFor,01]) + ")"+CRLF
		Next
		OLE_SetDocumentVar( aWord[nConDoc], "COD_DESC_AUT" , cProcedim)
	EndIf

	If len(aNegativas) > 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Procedimentos negados	                	                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cProcedim := ""
		For nFor := 1+nLimIni To LEN(aNegativas)

			If aNegativas[nFor,05] == "1" .And. !lEstudo
				cProcedim += STR0065 + CRLF + CRLF //"• EVENTOS EM ESTUDO/AUDITORIA: "
				lEstudo := .T.
			ElseIf aNegativas[nFor,05] == "0" .And. !lNegado
				If lEstudo
					cProcedim += CRLF
				EndIf
				cProcedim += STR0064 + CRLF + CRLF //"• EVENTOS NEGADOS: "
				lNegado := .T.
			EndIf

			cProcedim	+= "Qtd: " + STRZERO(aNegativas[nFor,03],02) +" - "+ AllTrim(aNegativas[nFor,02]) +"  -  ("+ AllTrim(aNegativas[nFor,01]) + ")"+CRLF
			cCriticas := ""
			For nI := 1 To LEN(aNegativas[nFor,04])
				cCriticas	+= Space(10) + STRZERO(nI,02) + " - " + AllTrim(aNegativas[nFor,04,nI]) + CRLF
				For nObs := 1 To LEN(aNegativas[nFor,04])
					If ExistBlock( "PL773OBS" ) .And. Len(aNegativas[nFor]) > 5
						cCriticas += Space(10) + aNegativas[nFor,06,nObs] + CRLF
					EndIf
				Next
			Next
			If !Empty(cCriticas)
				cProcedim += cCriticas
			EndIf
			cProcedim += CRLF
		Next
		OLE_SetDocumentVar( aWord[nConDoc], "COD_DESC_NEG" , cProcedim)
	EndIf
ElseIf !lAtendTMK
	For nFor := 1+nLimIni To LEN(aNegativas)
		If nFor-nLimIni <= 10
			cProcedim	:= "Qtd: " + STRZERO(aNegativas[nFor,03],02) +" - "+ AllTrim(aNegativas[nFor,02]) +"  -  ("+ AllTrim(aNegativas[nFor,01]) + ")"
			cCriticas := ""
			For nI := 1 To LEN(aNegativas[nFor,04])
				cCriticas	+= STRZERO(nI,02) + " - " + AllTrim(aNegativas[nFor,04,nI]) + CRLF
				For nObs := 1 To LEN(aNegativas[nFor,04])
					If ExistBlock( "PL773OBS" ) .And. Len(aNegativas[nFor]) > 4
						cCriticas += aNegativas[nFor,05,nObs] + CRLF
					EndIf
				Next
			Next
			OLE_SetDocumentVar( aWord[nConDoc], "COD_DESC_PROC" + STRZERO(nFor-nLimIni,02), cProcedim)
			OLE_SetDocumentVar( aWord[nConDoc], "DESC_MOTIVO"   + STRZERO(nFor-nLimIni,02), cCriticas)
		EndIf
	Next
EndIf

OLE_UpdateFields( aWord[nConDoc] )
OLE_SaveAsFile( aWord[nConDoc] , PLSMUDSIS(cPathEst + "\" + SubStr(cArqDot,1,Len(cArqDot)-4) + ALLTRIM(STR(nConDoc)) + ".doc") ,,, .F. , oleWdFormatDocument )

Return({.T.,aDados})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ZeraCar  º Autor ³ Totvs              º Data ³ 03/06/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Zera os controladores para geracao de nova Carta.          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSA773 - Protocolo de Justificativas de Negativa          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ZeraCar(lProtRN395,lAtendTMK)

LOCAL nFor := 0

Default lProtRN395 := .F.
Default lAtendTMK  := .F.

OLE_SetDocumentVar( aWord[nConDoc], "MUNOPE"     , "" )
OLE_SetDocumentVar( aWord[nConDoc], "UFOPE"      , "" )
OLE_SetDocumentVar( aWord[nConDoc], "DATA"       , "" )
OLE_SetDocumentVar( aWord[nConDoc], "NOMEBENE"   , "" )
OLE_SetDocumentVar( aWord[nConDoc], "DTNEGATIVA" , "" )
OLE_SetDocumentVar( aWord[nConDoc], "NUMCPF"     , "" )
OLE_SetDocumentVar( aWord[nConDoc], "MATRICULA"  , "" )
OLE_SetDocumentVar( aWord[nConDoc], "TELCENTRAL" , "" )
OLE_SetDocumentVar( aWord[nConDoc], "NOMEOPE"    , "" )
If lAtendTMK
	OLE_SetDocumentVar( aWord[nConDoc], "OCORRENCIA", "" )
	OLE_SetDocumentVar( aWord[nConDoc], "SOLUCAO"   , "" )
ElseIf lProtRN395
	OLE_SetDocumentVar( aWord[nConDoc], "NUMPROTOC"   , "" )
	OLE_SetDocumentVar( aWord[nConDoc], "COD_DESC_AUT", "" )
	OLE_SetDocumentVar( aWord[nConDoc], "COD_DESC_NEG", "" )
	OLE_SetDocumentVar( aWord[nConDoc], "OBSERVACAO", "" )
Else
	OLE_SetDocumentVar( aWord[nConDoc], "OBSERVACAO", "" )
	For nFor := 1 To 10
		OLE_SetDocumentVar( aWord[nConDoc], "COD_DESC_PROC" + STRZERO(nFor,02), "" )
		OLE_SetDocumentVar( aWord[nConDoc], "DESC_MOTIVO"   + STRZERO(nFor,02), "" )
	Next nFor
EndIf

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ CriaDOC  º Autor ³ Totvs              º Data ³ 03/06/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera o novo arquivo para gravacao.                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSA773 - Protocolo de Justificativas de Negativa          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function CriaDOC()

aAdd( aWord , 0 )
nConDoc++
aWord[nConDoc] := OLE_CreateLink()

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Cria o novo arquivo no Remote                                           º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
OLE_NewFile( aWord[nConDoc] , PLSMUDSIS(cPathEst + "\" + cArqDot) )

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Ajusta Propriedades do Arquivo                                          º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
OLE_SetPropertie( aWord[nConDoc] , oleWdVisible , .F. )

//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
//º	Salva o arquivo com o novo nome no Remote                               º
//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
OLE_SaveAsFile( aWord[nConDoc] , PLSMUDSIS(cPathEst + "\" + SubStr(cArqDot,1,Len(cArqDot)-4) + ALLTRIM(STR(nConDoc)) + ".doc") ,,, .F. , oleWdFormatDocument )

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A773Mail º Autor ³ Totvs              º Data ³ 03/06/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Envia Arquivo por E-mail.                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSA773 - Protocolo de Justificativas de Negativa          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A773Mail(cTo, cProtocolo, cAnexo, cPathRem, cPathSrv, aDados, lProtRN395, cPathServ)

LOCAL cNomeProg := "plsa773"
LOCAL cBody     := GetNewPar("MV_RELBODY" , "Não responda este e-mail. Esta mensagem é automática e não deve ser respondida.") // Determina a mensagem padrão que orá no corpo do e-mail.
LOCAL cSubject  := ""
LOCAL lOkEnvio  := .F.
LOCAL aRet      := {}
LOCAL cSubPasta := PLSMUDSIS("pdf_email\")
LOCAL cWFID     := ""
LOCAL cPathHtml := PLSMUDSIS("\workflow\"+cNomeProg+".htm")
LOCAL nHandle   := 0
LOCAL cHtml     := ""
LOCAL aFiles	  := {}
DEFAULT lProtRN395 := .F.
DEFAULT cPathServ  := ""

If lProtRN395
	cSubject := STR0058 + cProtocolo //"Protocolo de Atendimento ao Beneficiário - "
Else
	cSubject := STR0034 + cProtocolo //"Justificativa de Negativas de Cobertura - Protocolo: "
EndIf
If MakeDir(PLSMUDSIS("\workflow")) == 3
	Aviso(STR0009, STR0059, {STR0006},2 ) 	//"Não foi possível criar a pastas 'WorkFlow' no Rootpath"
	Return(lOkEnvio)
EndIf

cHtml := ;
	"<html>"  + CHR(13) + ;
	"<body>"  + CHR(13) + ;
		"<h1>"  + cBody + "</h1>" + CHR(13) + ;
	"</body>" + CHR(13) + ;
	"</html>"

IF (nHandle := FCREATE(cPathHtml)) < 0
	Aviso(STR0009,STR0063 + cPathHtml, {STR0006},2 ) //"Erro criando arquivo "
ELSE
	FWrite(nHandle, cHtml)
	FClose(nHandle)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transforma o DOC em PDF e salva copia no server...						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lProtRN395
		aRet := PA773PDF(cPathRem,cPathSrv,cSubPasta,cAnexo,cProtocolo)
	Else
	   aRet := {.T.,cPathServ}
	EndIf
	If aRet[01]
		aadd(aFiles, aRet[02])
		__cFrom := ""
		lOkEnvio := SetMail(cTo,cSubject,cBody,aFiles,.F.,.F.,.F.,.F.,"",.F.)

		If ! lOkEnvio
			GET MAIL ERROR cErrorMsg
			ConOut(cNomeProg + STR0061 + cErrorMsg) //": Erro na tentativa de enviar email: "
		EndIf
	Else
		Aviso( STR0009, STR0060 + CRLF + aRet[02], {STR0006} ) //"Erro ao copiar o arquivo PDF para o servidor no caminho: "
	EndIf
ENDIF

Return (lOkEnvio)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PA773PDF º Autor ³ Totvs              º Data ³ 03/06/2013  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Transforma o DOC em PDF.                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLSA773 - Protocolo de Justificativas de Negativa          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PA773PDF(cPathLocal,cPathSrv,cSubPasta,cArquivo,cProtocolo)

LOCAL lRet		:= .T.
LOCAL hWinWord  := nil
LOCAL cDocument := cPathLocal 	+ cArquivo 	+ ".doc"
LOCAL cArqPDF	:= Substr(cArquivo,1,LEN(cArquivo)-1) + "_" + cProtocolo + ".pdf"
LOCAL cPDFLocal := cPathLocal 	+ cSubPasta	+ cArqPDF
LOCAL cPDFSrv 	:= ""

lRet := MontaDir( cPathLocal+cSubPasta )
If !lRet
	cPDFLocal := cPathLocal + cArqPDF
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Esse exemplo é exclusivo para ambiente Windows...						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(GetRemoteType() == 1) .and. !(isPlugin())
	Aviso( STR0009, STR0035, {STR0006} ) //"Exclusivo para ambiente Windows"
	Return ({.F.,cPDFSrv})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o documento existe...										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(cDocument)
	Aviso( STR0009, STR0036 + CRLF + cDocument, {STR0006} ) //"Documento não encontrado no caminho: "
	Return ({.F.,cPDFSrv})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria objeto OLE para conversar com WinWord...							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
hWinWord := (execInClient(OLECREATELINK, {"TMSOLEWORD97"}))[1]
If !(Val(hWinWord) == 0)
	Aviso( STR0009, STR0037, {STR0006} ) //"Falha ao criar o objeto OLE para conversar com WinWord"
	Return ({.F.,cPDFSrv})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o documento (doc ou docx)...										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ExecInClient(OLEOPENFILE, { hWinWord, cDocument, "0", "", "" } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva o documento como PDF...											³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ExecInClient(OLESAVEASFILE, { hWinWord, cPDFLocal, "", "", "0", WDFORMATPDF } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha conexão com objeto OLE...		  									³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ExecInClient( OLECLOSEFILE, { hWinWord } )
hWord := execInClient( OLECLOSELINK, { hWinWord, 1 } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia o PDF para o Server para assim enviar em anexo por email...		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := MontaDir( cPathSrv+cSubPasta )
If lRet
	cPDFSrv:= cPathSrv+cSubPasta
Else
	cPDFSrv:= cPathSrv
EndIf

lRet := CpyT2S( cPDFLocal, cPDFSrv, .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga o arquivo PDF do Remote...										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File( Lower( cPDFLocal ) )
	Ferase( Lower(cPDFLocal) )
EndIf

Return ({lRet,cPDFSrv+cArqPDF})

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PL773CarCr ³ Autor ³ TOTVS    		      | Data ³ 05/05/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Carrega as criticas    									  				³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PL773CarCr()

PutHelp("PPLSA773OBS",{STR0038,STR0041,""},{},{},.T.) //"Retorno do ponto de entrada PL773OBS" "inválido"
PutHelp("SPLSA773OBS",{STR0039,STR0040,""},{},{},.T.)//"Verifique como deve ser o retorno" "na documentação disponível no TDN."

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSCPADGU2 ³ Autor ³ Bruno Iserhardt    ³ Data ³ 15.06.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa generica de itens das tabelas de dominio TISS    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCPADGU2()

LOCAL lRet := .T.

cChvGui := PLSCPADGUI()
lRet := !Empty(cChvGui)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSCPADGUI ³ Autor ³ Bruno Iserhardt    ³ Data ³ 15.06.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa generica de itens das tabelas de dominio TISS    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSCPADGUI()

LOCAL cChave     := Space(100) //IIF (!Empty(cCodVinc), cCodVinc, Space(100))
LOCAL oDlgPesTis
LOCAL oTipoPes
LOCAL nOpca      := 0
LOCAL aBrowUsr   := {}
LOCAL aVetPad    := { {"","","","",""} }
LOCAL oBrowUsr
LOCAL bRefresh   := { || If(!Empty(cChave),PLSPESGUI(AllTrim(cChave),Subs(cTipoPes,1,1),cTipoGuia,lChkChk,aBrowUsr,aVetPad,oBrowUsr),.T.), If( Empty(aBrowUsr[1,2]) .And. !Empty(cChave),.F.,.T. )  }
LOCAL cValid     := "{|| Eval(bRefresh) }"
LOCAL bOK        := { ||  IIF(!Empty(cChave),(nLin := oBrowUsr:nAt, nOpca := 1,oDlgPesTis:End()),Help("",1,"PLSMCON")) }
LOCAL bCanc      := { || nOpca := 3,oDlgPesTis:End() }
LOCAL nReg
LOCAL oGetChave
LOCAL aTipoPes   := {}
LOCAL nOrdem     := 1
LOCAL cTipoPes   := ""
LOCAL cTipoGuia   := ""
LOCAL oChkChk
LOCAL lChkChk    := .F.
LOCAL nLin       := 1
LOCAL aButtons 	 := {}
LOCAL cSQL
LOCAL cRet       := ''

aBrowUsr := aClone(aVetPad)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Itens do combo do tipo de pesquisa...                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTipoPes  := {"1 - Numero da Guia", "2 - Nome do Usuário", "3 - Matrícula"} //Código Terminologia || Decrição Item Terminologia
aTipoGuia := {"Todas", "BEA - Atendimento", "B44 - Aut. Reembolso", "B4A - Anexos Clínicos", "B4Q - Prorrogação de internação"}
DbSelectArea("B44")
DbSelectArea("B4A")
DbSelectArea("BEA")
DbSelectArea("B4Q")

If GetNewPar("MV_PLRN395","0") == "1" .And. GetNewPar("MV_PLSUNI","1") == "1"
	Aadd(aTipoPes,"4 - Nº Trans. Online")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgPesTis TITLE "Pesquisa de Guias" FROM 009,000 TO 280,780 OF GetWndDefault() PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Browse...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAltv12 := 20	//	Ajuste para Versão 12
oBrowUsr := TcBrowse():New( 040 + nAltv12, 008, 378, 075,,,, oDlgPesTis,,,,,,,,,,,, .F.,, .T.,, .F., )

//Tipo de Guia
oBrowUsr:AddColumn(TcColumn():New("Tipo de Guia",   nil,nil,nil,nil,nil,060,.F.,.F.,nil,nil,nil,.F.,nil))
oBrowUsr:ACOLUMNS[1]:BDATA   := { || aBrowUsr[oBrowUsr:nAt,1] }

//Número Guia
oBrowUsr:AddColumn(TcColumn():New("Número Guia",    nil,nil,nil,nil,nil,070,.F.,.F.,nil,nil,nil,.F.,nil))
oBrowUsr:ACOLUMNS[2]:BDATA   := { || aBrowUsr[oBrowUsr:nAt,2] }

//Data da Guia
oBrowUsr:AddColumn(TcColumn():New("Data da Guia",   nil,nil,nil,nil,nil,055,.F.,.F.,nil,nil,nil,.F.,nil))
oBrowUsr:ACOLUMNS[3]:BDATA   := { || aBrowUsr[oBrowUsr:nAt,3] }

//Nome do Usuário
oBrowUsr:AddColumn(TcColumn():New("Nome do Usuário",nil,nil,nil,nil,nil,070,.F.,.F.,nil,nil,nil,.F.,nil))
oBrowUsr:ACOLUMNS[4]:BDATA   := { || aBrowUsr[oBrowUsr:nAt,4] }

//Matric Usuário
oBrowUsr:AddColumn(TcColumn():New("Matric Usuário", nil,nil,nil,nil,nil,055,.F.,.F.,nil,nil,nil,.F.,nil))
oBrowUsr:ACOLUMNS[5]:BDATA   := { || aBrowUsr[oBrowUsr:nAt,5] }

@ 010 + nAltv12 ,008 SAY oSay PROMPT "Tipo de Pesquisa"	SIZE 090,010 OF oDlgPesTis PIXEL //
@ 020 + nAltv12 ,008 COMBOBOX oTipoPes  Var cTipoPes ITEMS aTipoPes SIZE 090,010 OF oDlgPesTis PIXEL COLOR CLR_HBLUE
@ 010 + nAltv12 ,103 SAY oSay PROMPT "Tipo de Guia"	SIZE 090,010 OF oDlgPesTis PIXEL //
@ 020 + nAltv12 ,103 COMBOBOX oTipoGuia Var cTipoGuia ITEMS aTipoGuia SIZE 090,010 OF oDlgPesTis PIXEL COLOR CLR_HBLUE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta objeto que recebera o a chave de pesquisa  ...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 010 + nAltv12 ,203 SAY oSay PROMPT "Chave de Pesquisa" SIZE 090,010 OF oDlgPesTis PIXEL //
oGetChave := TGet():New(020 + nAltv12 ,203,{ | U | IF( PCOUNT() == 0, cChave, cChave := U ) },oDlgPesTis,140,008 ,"",&cValid,nil,nil,nil,nil,nil,.T.,nil,.F.,nil,.F.,nil,nil,.F.,nil,nil,cChave)

oBrowUsr:SetArray(aBrowUsr)
oBrowUsr:BLDBLCLICK := bOK
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlgPesTis ON INIT Eval({ || EnChoiceBar(oDlgPesTis,bOK,bCanc,.F.,aButtons), EVAL(bRefresh), oGetChave:SetFocus() })

//se o usuário selecionou algum registro
If nOpca == K_OK
	//verifica se o registro não está em branco
	If !Empty(aBrowUsr[nLin,2])
   	//atribui o código do item da terminologia a variável de retorno
		cRet := aBrowUsr[nLin,2]
		cRet := StrTran(cRet,"-","")
		cRet := StrTran(cRet,".","")
		M->B00_ALIGUI := LEFT(aTipoGuia[ASCAN(aTipoGuia, {|x| ALLTRIM(UPPER(aBrowUsr[nLin,1])) $ UPPER(x)})], 3)
	Endif
Endif

If ValType(cChvGui) <> 'U'
	cChvGui := cRet
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da Funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(cRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSPESGUI ³ Autor ³ Bruno Iserhardt    ³ Data ³ 15.06.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa detalhes das terminologias TISS na base de dados ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSPESGUI(cChave,cTipoPes,cTipoGuia,lChkChk,aBrowUsr,aVetPad,oBrowUsr)

Local aArea := GetArea()
LOCAL cSQL := ""
LOCAL cWhere := ""
LOCAL cOrder := ""
LOCAL cSqlPesq := ""
LOCAL cCampo := ""
LOCAL aTables := {}
LOCAL nX := 0
LOCAL lRn395 := GetNewPar("MV_PLRN395","0") == "1"
LOCAL cAliasCab := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se pesquisa por Num. de Trans Online, somente pelo BEA                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipoPes == "4"
	If !cTipoGuia $ "Todas/BEA"
		Aviso( STR0075, STR0076, { "OK" }, 2 )//"Busca não permitida"##"Pesquisa por 'Número de Transação Online' disponível somente para o alias BEA=Atendimento."
		Return(.F.)
	EndIf
	aTables := {{"BEA", "Atendimento"}}
ElseIf cTipoGuia == "Todas"
	aTables := __aTables
Else
	aTables := { {subStr(cTipoGuia,1,3), subStr(cTipoGuia,7,Len(cTipoGuia))} }
EndIf
cChave := Alltrim(cChave)
If ( '"' $ cChave .Or. "'" $ cChave )
	Aviso( STR0073, STR0074, { "OK" }, 2 ) //"Caracter Inválido"##"Existem caracteres inválidos em sua busca"
	Return(.F.)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa resultado...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aBrowUsr := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Efetua busca...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aTables)
	cAliasCab := aTables[nX, 1]
	cSql := " SELECT '" + aTables[nX][2] + "' TIPOGUIA "
	cSql += ", " + cAliasCab + "_FILIAL _FILIAL "
	cSql += ", " + cAliasCab + "_OPEMOV _OPEMOV "
	cSql += ", " + cAliasCab + "_ANOAUT _ANOAUT "
	cSql += ", " + cAliasCab + "_MESAUT _MESAUT "
	cSql += ", " + cAliasCab + "_NUMAUT _NUMAUT "
	If cAliasCab $ "B4A, B4Q"
		cSql += ", ' ' _HORPRO "
	ELSE
		cSql += ", " + cAliasCab + "_HORPRO _HORPRO "
	ENDIF
	cSql += ", " + cAliasCab + "_DATPRO _DATPRO "
	cSql += ", " + cAliasCab + "_OPEUSR _OPEUSR "
	cSql += ", " + cAliasCab + "_CODEMP _CODEMP "
	cSql += ", " + cAliasCab + "_MATRIC _MATRIC "
	cSql += ", " + cAliasCab + "_TIPREG _TIPREG "
	cSql += ", " + cAliasCab + "_NOMUSR _NOMUSR "
	cSql += " FROM " + RetSqlName(cAliasCab)
	cWhere := " WHERE " + cAliasCab + "_FILIAL = '" + xFilial(cAliasCab) + "' "
	cWhere +=  " 	AND " + RetSqlName(cAliasCab) + ".D_E_L_E_T_ = ' ' "
	If lRn395
   	cWhere +=  " AND " + cAliasCab + "_PROATE = '  ' "
	Else
		IF cAliasCab = "B44"
			cWhere += " AND B44_STATUS > '2' "	//	2=Autorizada
		ELSE
			cWhere += " AND " + cAliasCab + "_STATUS > '1' "	//	1=Autorizada
		ENDIF
  EndIf
	//cTipoPes:
	//1 - Numero da Guia : BEA_FILIAL+BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT
	//2 - Nome do Usuário: BEA_FILIAL+BEA_NOMUSR+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT+DTOS(BEA_DATPRO)+BEA_HORPRO
	//3 - Matrícula      : BEA_FILIAL+BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT+DTOS(BEA_DATPRO)+BEA_HORPRO
	If (cTipoPes == '1')	//	Guia
		cCampo := cAliasCab + "_OPEMOV || " + cAliasCab + "_ANOAUT || " + cAliasCab + "_MESAUT || " + cAliasCab + "_NUMAUT"
		cWhere += " 	AND " + cCampo +" LIKE '" + cChave + "%' "
	ElseIf (cTipoPes == '2')	//	Usuário
		cWhere += " 	AND " + cAliasCab + "_NOMUSR LIKE '%" + cChave + "%' "
	ElseIf (cTipoPes == '3')	//	Matricula
		cCampo := cAliasCab + "_OPEMOV || " + cAliasCab + "_CODEMP || " + cAliasCab + "_MATRIC"
		cWhere += " 	AND " + cCampo +" like '" + cChave + "%' "
	ElseIf (cTipoPes == '4' .AND. cAliasCab <> "B4Q")	//	Num. Trans. Online
		cWhere += " 	AND " + cAliasCab + "_NRTROL LIKE '%" + Alltrim(cChave) + "%' "
	ENDIF
	cSqlPesq += cSql + cWhere+ iif(nX != len(aTables)," UNION "," ")
Next
cOrder := " ORDER BY _FILIAL "
If     (cTipoPes == '1')
	cOrder += ", _OPEMOV "
	cOrder += ", _ANOAUT "
	cOrder += ", _MESAUT "
	cOrder += ", _NUMAUT "
	cOrder += ", _DATPRO "
	cOrder += ", _HORPRO "
	cOrder += ", _NOMUSR "
ElseIf (cTipoPes == '2')
	cOrder += ", _NOMUSR "
	cOrder += ", _ANOAUT "
	cOrder += ", _MESAUT "
	cOrder += ", _NUMAUT "
	cOrder += ", _DATPRO "
	cOrder += ", _HORPRO "
ElseIf (cTipoPes == '3')
	cOrder += ", _OPEUSR "
	cOrder += ", _CODEMP "
	cOrder += ", _MATRIC "
	cOrder += ", _TIPREG "
	cOrder += ", _ANOAUT "
	cOrder += ", _MESAUT "
	cOrder += ", _NUMAUT "
	cOrder += ", _DATPRO "
	cOrder += ", _HORPRO "
EndIf
cSqlPesq += cOrder

//Aspas incluidas para permitir nomear a coluna no oracle
cSqlPesq := ChangeQuery(cSqlPesq)
PLSQuery(cSqlPesq,"TrbPes")
TcSetField("TrbPes","_DATPRO" ,"D", TamSx3("BE4_DATPRO")[1], TamSx3("BE4_DATPRO")[2] )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Popula a grid de pesquisa...                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TrbPes->(DbGoTop())
While ! TrbPes->(Eof())
	TrbPes->(aadd(aBrowUsr, { ;
		TIPOGUIA, ;
		_OPEMOV + "-" + _ANOAUT + "." + _MESAUT + "." + _NUMAUT, ;
		_DATPRO, ;
		_NOMUSR, ;
		_OPEUSR + "." + _CODEMP + "." + _MATRIC + "-" + _TIPREG } ))
	TrbPes->(DbSkip())
Enddo
TrbPes->(DbCloseArea())
RestArea(aArea)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa resultado da pesquisa...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aBrowUsr) == 0
 	aBrowUsr := aClone(aVetPad)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza browse...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrowUsr:nAt := 1 // Configuro nAt para um 1 pois estava ocorrendo erro de "array out of bound" qdo se fazia
                  // uma pesquisa mais abrangante e depois uma uma nova pesquisa menos abrangente
                  // Exemplo:
                  // 1a. Pesquisa: "A" - Tecle <END> para ir ao final e retorne ate a primeira linha do browse
                  // (via seta para cima ou clique na primeira linha)
                  // 2a. Pesquisa: "AV" - Ocorria o erro
oBrowUsr:SetArray(aBrowUsr)
oBrowUsr:Refresh()
oBrowUsr:SetFocus()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)

/*/{Protheus.doc} GeraPDF
Converse arquivo word em pdf.
@author  Lucas Nonato
@version P11
@since   11/01/2016
/*/
Static Function GeraPDF(cPathLocal,cArquivo)

LOCAL lRet := .T.
LOCAL hWinWord := nil
LOCAL cDocument := ""
LOCAL cArqPDF := Substr(cArquivo,1,LEN(cArquivo)-1) + "_" + B00->B00_COD + "_" + dtos(date())+ SUBSTR(Time(), 1, 2) + SUBSTR(Time(), 4, 2) + ".pdf"
LOCAL cPDFLocal := ""
LOCAL cPDFSrv := ""
Local oPrint
Local cShellExec := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajusta caminhos                                 						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Substr(cPathLocal,len(cPathLocal),1) $ "\/"
	cDocument := PLSMUDSIS(cPathLocal + cArquivo + ".doc")
	cPDFLocal := PLSMUDSIS(cPathLocal + cArqPDF)
Else
	cDocument := PLSMUDSIS(cPathLocal +'\'+ cArquivo 	+ ".doc")
	cPDFLocal := PLSMUDSIS(cPathLocal +'\'+ cArqPDF)
EndIf

lRet := MontaDir( cPathLocal )
If !lRet
	cPDFLocal := cPathLocal + cArqPDF
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Esse exemplo é exclusivo para ambiente Windows...						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(GetRemoteType() == 1) .and. !(isPlugin())
	Aviso( STR0009, STR0035, {STR0006} ) //"Exclusivo para ambiente Windows"
	Return ({.F.,cPDFSrv})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o documento existe...										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !File(cDocument)
	Aviso( STR0009, STR0036 + CRLF + cDocument, {STR0006} ) //"Documento não encontrado no caminho: "
	Return ({.F.,cPDFSrv})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria objeto OLE para conversar com WinWord...							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
hWinWord := (execInClient(OLECREATELINK, {"TMSOLEWORD97"}))[1]
If !(Val(hWinWord) == 0)
	Aviso( STR0009, STR0037, {STR0006} ) //"Falha ao criar o objeto OLE para conversar com WinWord"
	Return ({.F.,cPDFSrv})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o documento (doc ou docx)...										³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ExecInClient(OLEOPENFILE, { hWinWord, cDocument, "0", "", "" } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva o documento como PDF...											³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ExecInClient(OLESAVEASFILE, { hWinWord, cPDFLocal, "", "", "0", WDFORMATPDF } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha conexão com objeto OLE...		  									³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ExecInClient( OLECLOSEFILE, { hWinWord } )
hWord := execInClient( OLECLOSELINK, { hWinWord, 1 } )
lRet := MontaDir( cPathLocal )
cPDFSrv:= cPathLocal

If Substr(cPDFSrv,len(cPDFSrv),1) $ "\/"
	cShellExec := PLSMUDSIS(cPDFSrv+cArqPDF)
Else
	cShellExec := PLSMUDSIS(cPDFSrv+'\'+cArqPDF)
EndIf
shellExecute("Open", cShellExec, " /k dir", PLSMUDSIS("c:\"), 1 )

Return ({lRet,cShellExec})


//-------------------------------------------------------------------
/*/{Protheus.doc} P773AutInc
Chama tela de inclusao de protocolos. A rotina pode ser chamada do
botao lateral das rotinas de Atendimento (somente visualizacao/alteracao),
chamadas de Usuario e Procedimentos (inclusao de protocolo) e pelo modulo
Call Center (inclusao de protocolo)

@author  PLS TEAM
@version P11
@since   28.03.16
/*/
//-------------------------------------------------------------------
Function P773AutInc(cAlias,cNumProto,oObj,lInterc,lChamBotao,nOpc,lChamTMK,lOkAlt,cMatric,lMsg,lCancPlano)

Local bCancel
Local oFontTit
Local oDlg
Local nFor
Local cNumPrTemp   := cNumProto
Local nOpca        := 0

Default oObj       := nil
Default lInterc    := .F.
Default lChamBotao := .F. //Chamada pelo botao das rotinas de Atendimento
Default nOpc       := K_Alterar
Default lChamTMK   := .F. //Chamada pelo campo "Ocorrencia" do modulo Call Center
Default lOkAlt     := .F.
Default cMatric    := ""
Default lMsg       := .F.
Default lCancPlano := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe mensagem informando se exibe mensagem de usuario de intercambio/local ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMsg .And. GetNewPar("MV_PL395MS","1") == "1"
	If lInterc
		Aviso( STR0054, STR0077 , {STR0078} )//"Protocolo de Atendimento" ##"Foi informado um beneficiário de intercâmbio, informe o protocolo da Operadora Origem.""Ok"
	Else
		Aviso( STR0054, STR0079 , {STR0078} ) //"Protocolo de Atendimento" ## "É necessário gerar/informar um número de protocolo para o atendimento." ## Ok
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para gerar automaticamente o Protocolo sem exibicao da tela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PL773PE2")
	cNumProto := ExecBlock("PL773PE2",.F.,.F.,{cAlias,cNumProto,lInterc,lChamBotao,nOpc,lChamTMK,cMatric})

	If cAlias $ "BE1/BEA/BE4/B01/B4A/B44/B4Q"
		&("M->"+cAlias+"_PROATE") := cNumProto
	EndIf

	If !Empty(cNumProto) .And. ValType(oObj) <> 'U'
		nPosProtoc := Ascan(oObj:aHeader ,{|x|x[2] == "BQV_PROATE"})
		If nPosProtoc > 0
			For nFor := 1 to len(oObj:aCols)
				If Empty(oObj:aCols[nFor][nPosProtoc])
					oObj:aCols[nFor][nPosProtoc] := cNumProto
				EndIf
			Next
		EndIf
		oObj:Refresh()
	EndIf

Else
	DEFINE FONT oFontTit NAME "Arial" SIZE 000,-011

	DEFINE MSDIALOG oDlg TITLE STR0054 FROM 008.0,010.3 TO 014,050 //"Protocolo de Atendimento"

	@ 010,015 SAY oSay PROMPT STR0055  SIZE 080,010 OF oDlg PIXEL COLOR CLR_RED //"Protocolo"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chamada Cancelamento de Plano           						         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	If lCancPlano 
		@ 010,050 MSGET cNumProto SIZE 080,006 OF oDlg F3 "B00CAN" Picture "@!" PIXEL FONT oFontTit COLOR CLR_BLACK 
		@ 030,082 BUTTON STR0057  SIZE 36,13 PIXEL ACTION {||nOpca := 2,gerRegB00(@cNumProto,@oDlg,nil,nil,lChamTMK,cMatric,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,lCancPlano)} //"Gerar Protoc."
		@ 030,120 BUTTON STR0056  SIZE 36,13 PIXEL ACTION {||nOpca := 1,confProtoc("L",@cNumProto,@oDlg,cAlias,nil,nil,nil,lChamTMK,cMatric,lCancPlano)} //"Confirmar" 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chamada do modulo Call Center           						         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
	ElseIf lChamTMK   
		If lInterc      
			@ 010,050 MSGET cNumProto SIZE 080,006 OF oDlg  Picture "@!" PIXEL FONT oFontTit COLOR CLR_BLACK      
			@ 030,082 BUTTON STR0053  SIZE 36,13 PIXEL ACTION {||nOpca := 2,oDlg:End() }//"Cancelar"	
			@ 030,120 BUTTON STR0056  SIZE 36,13 PIXEL ACTION {||nOpca := 1,confProtoc("I",@cNumProto,@oDlg,cAlias,nil,nil,@lOkAlt,lChamTMK,cMatric,lCancPlano)} //"Confirmar"
		Else	
			@ 010,050 MSGET cNumProto SIZE 080,006 OF oDlg F3 "B00TMK" Picture "@!" PIXEL FONT oFontTit COLOR CLR_BLACK 
			@ 030,082 BUTTON STR0057  SIZE 36,13 PIXEL ACTION {||nOpca := 2,gerRegB00(@cNumProto,@oDlg,nil,nil,lChamTMK,cMatric,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,lCancPlano)} //"Gerar Protoc."
			@ 030,120 BUTTON STR0056  SIZE 36,13 PIXEL ACTION {||nOpca := 1,confProtoc("L",@cNumProto,@oDlg,cAlias,nil,nil,nil,lChamTMK,cMatric,lCancPlano)} //"Confirmar" 
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chamada do botao na lateral das rotinas de Atendimento                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ElseIf lChamBotao
		@ 010,050 MSGET cNumPrTemp SIZE 080,006 OF oDlg Picture "@!" PIXEL FONT oFontTit COLOR CLR_BLACK
		@ 030,120 BUTTON STR0053  SIZE 36,13 PIXEL ACTION {||nOpca := 2,oDlg:End() } //"Cancelar"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chamada dos campos de usuario/procedimento nas rotinas de Atendimento    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		If lInterc
			@ 010,050 MSGET cNumProto SIZE 080,006 OF oDlg  Picture "@!" PIXEL FONT oFontTit COLOR CLR_BLACK
			@ 030,082 BUTTON STR0053  SIZE 36,13 PIXEL ACTION {||nOpca := 2,oDlg:End() }//"Cancelar"
			@ 030,120 BUTTON STR0056  SIZE 36,13 PIXEL ACTION {||nOpca := 1,confProtoc("I",@cNumProto,@oDlg,cAlias,nil,nil,@lOkAlt,nil,cMatric) }//"Confirmar"
		Else
			@ 010,050 MSGET cNumProto SIZE 080,006 OF oDlg F3 "B00PLS" Picture "@!" PIXEL FONT oFontTit COLOR CLR_BLACK
			@ 030,082 BUTTON STR0057  SIZE 36,13 PIXEL ACTION {||nOpca := 2,gerRegB00(@cNumProto,@oDlg,cAlias,nil,nil,cMatric) }//"Gerar Protoc."
			@ 030,120 BUTTON STR0056  SIZE 36,13 PIXEL ACTION {||nOpca := 1,confProtoc("L",@cNumProto,@oDlg,cAlias,nil,nil,@lOkAlt,nil,cMatric) } //"Confirmar"
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa dialogo....                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACTIVATE MSDIALOG oDlg CENTERED

	If nOpca == 1 .And. !Empty(cNumProto) .And. ValType(oObj) <> 'U'
		nPosProtoc := Ascan(oObj:aHeader ,{|x|x[2] == "BQV_PROATE"})
		If nPosProtoc > 0
			For nFor := 1 to len(oObj:aCols)
				If Empty(oObj:aCols[nFor][nPosProtoc])
					oObj:aCols[nFor][nPosProtoc] := cNumProto
				EndIf
			Next
		EndIf
		oObj:Refresh()
	EndIf
EndIf

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} gerRegB00
Gera o numero de protocolo de atendimento e registra o sequencial na B3S

@author  PLS TEAM
@version P11
@since   28.03.16
/*/
//-------------------------------------------------------------------
Function gerRegB00(cNumProto,oDlg,cAlias,lIncRot,lChamTMK,cMatric,lWebRN395,cTipManif,cTipCateg,cTipSent,;
						   cIdResp,cOpeSol,cNumTraPre,cMsgLivre,cIDUsuario,cNumProAnt,cNrtrol,cNumTraOri,cOpeDes,lWeb,lCancPlano)
Local lOk         := .T.
Default cNumProto := ""
Default lIncRot   := .F.
Default lChamTMK  := .F.
Default cMatric   := ""
Default lWebRN395 := .F.
Default cTipManif := ""
Default cTipCateg := ""
Default cTipSent  := ""
Default cIdResp   := ""
Default cOpeSol   := PlsIntPad()
Default cNumTraPre:= ""
Default cMsgLivre := ""
Default cIDUsuario:= ""
Default cNumProAnt:= ""
Default cNrtrol   := ""
Default cNumTraOri:= ""
Default cOpeDes   := ""
Default oDlg      := nil
Default lWeb      := .F.
Default lCancPlano:= .F.
B00->(DbSetOrder(1))
If !Empty(cNumProto) .And. B00->(DbSeek(xFilial("B00")+cNumProto))
	lOk  := .F.
		
	If !lWebRN395 .And. !lWeb .And. !(cAlias $ "BOW,B44")
		Aviso( STR0009, STR0052 , {STR0006} ) 	// "Atenção","Problema !!! "Já foi gerado protocolo para este atendimento." !!!"
	EndIf
EndIf

If lOk
	If !lWebRN395 .And. Empty(cNumProto)
		cNumProto := P773GerPro()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registra protocolo de atendimento local/call center						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	B00->(RecLock("B00",.T.))
	B00->B00_FILIAL  := xFilial("B00")
	B00->B00_COD     := cNumProto
	B00->B00_STATUS  := "1"
	B00->B00_DTPROT  := dDataBase
	B00->B00_HRPROT  := StrTran(Time(),":","")
	B00->B00_TPENVI  := "1"
	IIF(lWebRN395,B00->B00_INTERC := "1",B00->B00_INTERC := "0")
	If B00->(FieldPos("B00_OPESOL ")) > 0
   		B00->B00_OPESOL := cOpeSol
   		B00->B00_TRAPRE := cNumTraPre
		B00->B00_CANCEL := "0"
		B00->B00_TRAORI := cNumTraOri
		B00->B00_OPEDES := cOpeDes
   	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca nome do Beneficiario/Contato/Email           						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BA1->(DbSetOrder(2)) //BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
	If !Empty(cMatric) .And. BA1->(DbSeek(xFilial("BA1")+cMatric))
		B00->B00_MATRIC := cMatric
		B00->B00_NOMUSR := BA1->BA1_NOMUSR
		B00->B00_CONTAT := BA1->BA1_NOMUSR
		If !Empty(BA1->BA1_EMAIL)
			B00->B00_TPENVI  := "2"
			B00->B00_EMAILD  := BA1->BA1_EMAIL
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos WebService                                						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lWebRN395 .And. B00->(FieldPos("B00_MANIF")) > 0
		B00->B00_MANIF  := cTipManif
		B00->B00_CATEG  := cTipCateg
		B00->B00_SENTIM := cTipSent
		B00->B00_STAINT := cIdResp
		B00->B00_MSGINT := cMsgLivre
		B00->B00_USUSOL := cIDUsuario
		B00->B00_PROANT := cNumProAnt
		B00->B00_NRTROL := cNrtrol
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos especificos atendimento call center      						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lChamTMK
		B00->B00_TIPPRO  := "2"
	ElseIf lCancPlano
		B00->B00_TIPPRO  := "4"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos especificos atendimento presencial local  						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else
		B00->B00_TIPPRO  := "1"
		If cAlias $ "B4A/B44/BOW"
			B00->B00_ALIGUI  := cAlias
		Else
			B00->B00_ALIGUI  := "BEA"
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza variavel geral com o numero do protocolo  						³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lIncRot
			If cAlias $ "BE1/BEA/BE4/B01/B4A/B44"
				&("M->"+cAlias+"_PROATE") := cNumProto
			EndIf
			If !lWebRN395	.And. !lWeb
		  		oDlg:Refresh()
		  	Endif
		EndIf

	EndIf
	B00->(MsUnLock())
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} confProtoc
Confirma a acao da tela de inclusao de protocolo padrao

@author  PLS TEAM
@version P11
@since   28.03.16
/*/
//-------------------------------------------------------------------
Static Function confProtoc(cAcao,cNumProto,oDlg,cAlias,cNumPrTemp,nOpc,lOkAlt,lChamTMK,cMatric,lCancPlano)
Local lOk        := .T.
Local lGeraB00   := .T.
Local cCriticas  := ""
Local aAreaB00   := {}
Local lInfProtoc := IsInCallStack("PL90InfPro")
Local lPosBA1    := .F.

Default cNumPrTemp := ""
Default lOkAlt     := .F.
Default lChamTMK   := .F.
Default cMatric    := ""
Default lCancPlano := .F.

If Empty(cNumProto)
	cCriticas += STR0051 + Chr(13) //"- Protocolo vazio"
	lOk := .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando registro local, verifica se o registro B00 foi criado               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAcao == "L"
	If B00->(DbSeek(xFilial("B00")+cNumProto))
		BA0->(DbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
		If BA0->(DbSeek(xFilial("BA0")+PlsIntPad())) .And. !Empty(BA0->BA0_SUSEP) .And. Alltrim(BA0->BA0_SUSEP) <> Substr(B00->B00_COD,1,6)
			cCriticas += STR0080 //"O protocolo informado foi vinculado a outra Operadora de Saúde."
			lOk := .F.
		ElseIf !Empty(B00->B00_NUMGUI) .Or. !Empty(B00->B00_CODATE)
			cCriticas += STR0081 //"O protocolo informado já foi utilizado em outra guia/atendimento."
			lOk := .F.
		ElseIf lChamTMK .And. B00->B00_TIPPRO == "1"
			cCriticas += STR0082  //"O protocolo informado é do tipo de atendimento Guia PLS."
			lOk := .F.
		ElseIf !lChamTMK .And. B00->B00_TIPPRO == "2"
			cCriticas += STR0083  //"O protocolo informado é do tipo de atendimento Call Center."
			lOk := .F.
		ElseIf !Empty(cMatric) .And. !Empty(B00->B00_MATRIC) .And. Alltrim(cMatric) <> B00->B00_MATRIC
			cCriticas += STR0084 //"O protocolo selecionado está vinculado com outro beneficiário."
			lOk := .F.
		EndIf
	Else
		cCriticas := STR0085 //"O protocolo informado não foi encontrado."
		lOk := .F.
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Para intercambio devo checar regras de digitacao do protocolo              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAcao == "I"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica REGANS da Operadora                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cMatric)
		aRetDadUsr := PLSDADUSR(cMatric,"1",.T.,dDataBase)
		If !Empty(aRetDadUsr[45]) .And. aRetDadUsr[45] <> PlsIntPad()
			BA0->(DbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
			If BA0->(DbSeek(xFilial("BA0")+aRetDadUsr[45])) .And. !Empty(BA0->BA0_SUSEP) .And. (Substr(cNumProto,1,6) <>  Alltrim(BA0->BA0_SUSEP) )
				cCriticas += STR0086 + Chr(13) //"O registro ANS informado é diferente do cadastro da Operadora."
				lOk := .F.
			EndIf
		EndIf
	EndIf

	If Substr(cNumProto,7,4) <> Substr(Dtos(Date()),1,4) .And. !lInfProtoc
		cCriticas += STR0050 + Chr(13) //"- Ano incorreto"
		lOk := .F.
	EndIf

	If Substr(cNumProto,11,2) <> Substr(Dtos(Date()),5,2) .And. !lInfProtoc
		cCriticas += STR0049 + Chr(13) //"- Mês incorreto"
		lOk := .F.
	EndIf

	If Substr(cNumProto,13,2) <> Substr(Dtos(Date()),7,2) .And. !lInfProtoc
		cCriticas += STR0048 + Chr(13) //"- Dia incorreto"
		lOk := .F.
	EndIf

	If Substr(cMatric,5,4) == GetNewPar("MV_PLSGEIN",'') .And.  Substr(cNumProto,15,1) <> "9"
		cCriticas += STR0047 + Chr(13) //'- Identificador de intercâmbio "9" inválido'
		lOk := .F.
	EndIf

	aAreaB00 := B00->(GetArea())
	B00->(DbSetOrder(1))//B00_FILIAL+B00_COD+B00_NUMGUI
	If B00->(DbSeek(xFilial("B00")+cNumProto))
		If Empty(B00->B00_NUMGUI) .And. Empty(B00->B00_CODATE)
			If !Empty(cMatric) .And. !Empty(B00->B00_MATRIC) .And. Alltrim(cMatric) <> B00->B00_MATRIC
				cCriticas += STR0087 //"O protocolo selecionado está vinculado com outro beneficiário."
				lOk := .F.
			EndIf
			lGeraB00 := .F.
		Else
			cCriticas := STR0046 //"O número de protocolo informado já foi registrado em outro atendimento."
			lOk := .F.
		EndIf
	EndIf
	RestArea(aAreaB00)
EndIf

If lOk .And. cAcao == "I" .And. lGeraB00
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca nome do Beneficiario/Contato/Email           						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BA1->(DbSetOrder(2)) //BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
	If !Empty(cMatric) .And. BA1->(DbSeek(xFilial("BA1")+cMatric))
		lPosBA1 := .T.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Registra atendimento de intercambio   									³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	B00->(RecLock("B00",.T.))
	B00->B00_FILIAL  := xFilial("B00")
	B00->B00_COD     := cNumProto
	B00->B00_STATUS  := "1"
	B00->B00_DTPROT  := dDataBase
	B00->B00_HRPROT  := StrTran(Time(),":","")
	B00->B00_TPENVI  := "1"
	B00->B00_INTERC  := "1"
  If lChamTMK
  	B00->B00_TIPPRO  := "2"
  ElseIf lCancPlano
  		B00->B00_TIPPRO  := "4"
  Else
  	B00->B00_DTATEN  := dDataBase
		B00->B00_HRATEN  := StrTran(Time(),":","")
  	B00->B00_TIPPRO  := "1"
  	If cAlias $ "B4A/B44/B4Q"
			B00->B00_ALIGUI  := cAlias
  		Else
	 		B00->B00_ALIGUI  := "BEA"
 		EndIf
  EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Campos da BA1 posicionada                       						³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lPosBA1
		B00->B00_MATRIC := cMatric
		B00->B00_NOMUSR := BA1->BA1_NOMUSR
		B00->B00_CONTAT := BA1->BA1_NOMUSR
		If !Empty(BA1->BA1_EMAIL)
			B00->B00_TPENVI  := "2"
			B00->B00_EMAILD  := BA1->BA1_EMAIL
		EndIf
	EndIf
	B00->(MsUnLock())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conclui                              								    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOk
	lOkAlt := lOk
	If cAlias == "SUC"
		M->UC_PROTANS := cNumProto
	ElseIf cAlias $ "BE1/BEA/BE4/B01/B4A/B44/B4Q"
		&("M->"+cAlias+"_PROATE") := cNumProto
	EndIf
	oDlg:End()
Else
	MsgInfo(STR0045+Chr(13)+cCriticas) //"O protocolo informado é inválido: "
	If cAcao <> "B"
		cNumProto := Space(20)
	EndIf
	oDlg:Refresh()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} P773TmkCon
Conclui um protocolo ao finalizar o atendimento no Call Center.
Complementa o registro B00 com informacoes do atendimento realizado.
@author  PLS TEAM
@version P11
@since   28.03.16
/*/
//-------------------------------------------------------------------
Function P773TmkCon()

Local cEmail     := ""
Local cNomCont   := ""
Local cMatric    := ""
Local cOcorr     := ""
Local cSoluc     := ""
Local cFieldOcor := ""
Local cFieldSolu := ""
Local aFieldOcor := {}
Local aFieldSolu := {}
Local nX         := 0
Local nY 		 := 0
Local nPosField  := 0
Local lOk        := .F.

If IsInCallStack("TK271CallCenter") .And. !Empty(M->UC_PROTANS)
	AC8->(DbSetOrder(1))//AC8_FILIAL+AC8_CODCON+AC8_ENTIDA+AC8_FILENT+AC8_CODENT
	If AC8->(DbSeek(xFilial("AC8")+M->UC_CODCONT)) .And. AC8->AC8_ENTIDA == "BA1"
		BA1->(DbSetOrder(2))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
		If BA1->(DbSeek(xFilial("BA1")+AC8->AC8_CODENT))
			cNumProto  := M->UC_PROTANS
			cCodAteTMK := M->UC_CODIGO
			cNomCont   := BA1->BA1_NOMUSR
			cMatric    := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
			lOk        := .T.
			If Empty(BA1->BA1_EMAIL)
				cEmail := Posicione("BTS",1,xFilial("BTS")+BA1->BA1_MATVID,"BTS_EMAIL")
			Else
				cEmail := BA1->BA1_EMAIL
			EndIf
		EndIf
	EndIf
EndIf

If lOk .And. B00->(DbSeek(xFilial("B00")+cNumProto))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega campos para preencher a Ocorrencia                           	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFieldOcor := GetNewPar("MV_PL395OC","")

	If !Empty(cFieldOcor)
		aFieldOcor := StrTokArr(cFieldOcor,";")
	EndIf

	For nX := 1 to len(aFieldOcor)
		If Substr(aFieldOcor[nX],1,2) == "UC" .And. !Empty(&("M->"+aFieldOcor[nX]))
			cOcorr += &("M->"+aFieldOcor[nX])+Chr(13)+Chr(10)
		EndIf

		If Substr(aFieldOcor[nX],1,2) == "UD"
			nPosField := aScan(aHeader,{|x|Alltrim(x[2])== Alltrim(aFieldOcor[nX])})
			If nPosField > 0
				For nY := 1 to len(aCols)
					If !Empty(aCols[nY,nPosField])
						cOcorr += aCols[nY,nPosField]+Chr(13)+Chr(10)
					EndIf
				Next
			EndIf
		EndIf
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega campos para preencher a Solucao                               	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFieldSolu  := GetNewPar("MV_PL395SO","")
	If !Empty(cFieldSolu)
		aFieldSolu := StrTokArr(cFieldSolu,";")
	EndIf

	For nX := 1 to len(aFieldSolu)
		If Substr(aFieldSolu[nX],1,2) == "UC" .And. !Empty(&("M->"+aFieldSolu[nX]))
			cSoluc += &("M->"+aFieldSolu[nX])+Chr(13)+Chr(10)
		EndIf

		If Substr(aFieldSolu[nX],1,2) == "UD"
			nPosField := aScan(aHeader,{|x|Alltrim(x[2])== Alltrim(aFieldSolu[nX])})
			If nPosField > 0
				For nY := 1 to len(aCols)
					If !Empty(aCols[nY,nPosField])
						cSoluc += aCols[nY,nPosField]+Chr(13)+Chr(10)
					EndIf
				Next
			EndIf
		EndIf
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Altera registro B00                    								    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	B00->(RecLock("B00",.F.))
	B00->B00_CODATE := cCodAteTMK
	B00->B00_CONTAT := cNomCont
	B00->B00_NOMUSR := cNomCont
	B00->B00_MATRIC := cMatric
	If !Empty(cEmail)
		B00->B00_TPENVI := "2"
		B00->B00_EMAILD := cEmail
	EndIf

	If !Empty(cOcorr)
		B00->B00_OCOTMK := cOcorr
	Endif

	If !Empty(cSoluc)
		B00->B00_SOLTMK := cSoluc
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de entrada para o usuario alterar as informacoes gravadas 		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBLock("PL773PE01")
		ExecBlock("PL773PE01",.F.,.F.,{cCodAteTMK,M->UC_PROTANS,B00->(Recno()) })
	EndIf

	B00->(MsUnLock())
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} P773AutCon
Conclui um protocolo ao finalizar o atendimento. Complementa o registro
B00 com informacoes do atendimento realizado.
@author  PLS TEAM
@version P11
@since   28.03.16
/*/
//-------------------------------------------------------------------
Function P773AutCon(cAlias,cNumProto,cGuia)

Local lFindGui  := .F.
Local cNomCont  := ""
Local aAreaCab  := GetArea()
Local cChaveUsu := ""
Local cEmail    := ""
Local cStatus   := "0"
Local nQtdAut   := 0
Local nQtdNeg   := 0
Local lAltB00   := .F.

If cAlias $ "BEA/BE1/B01"
	aAreaCab := BEA->(GetArea())
	BEA->(DbSetOrder(1))//BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
	If BEA->(DbSeek(xFilial("BEA")+cGuia))
		lFindGui  := .T.
		cNomCont  := BEA->BEA_NOMUSR
		cChaveUsu := BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG+BEA_DIGITO)
	EndIf

	If BEA->BEA_AUDITO == "1"
		cStatus := "4"  //4=Pendente Auditoria
	ElseIf BEA->BEA_STATUS $ "1/4/5"
		cStatus := "1" //1=Autorizada
	ElseIf BEA->BEA_STATUS == "2"
		cStatus := "2" //2=Autorizada Parcialmente
	ElseIf BEA->BEA_STATUS == "3"
		cStatus := "3" //3=Nao Autorizada
	EndIf

ElseIf cAlias == "B4A"
	aAreaCab := B4A->(GetArea())
	B4A->(DbSetOrder(1))//B4A_FILIAL + B4A_OPEMOV + B4A_ANOAUT + B4A_MESAUT + B4A_NUMAUT + DTOS(B4A_DATPRO) + B4A_HORPRO
	If B4A->(DbSeek(xFilial("B4A")+cGuia))
		lFindGui  := .T.
		cNomCont  := B4A->B4A_NOMUSR
		cChaveUsu := B4A->(B4A_OPEUSR+B4A_CODEMP+B4A_MATRIC+B4A_TIPREG+B4A_DIGITO)
	EndIf

	If B4A->B4A_AUDITO == "1"
		cStatus := "4"  //4=Pendente Auditoria
	ElseIf B4A->B4A_STATUS $ "1/4/5"
		cStatus := "1" //1=Autorizada
	ElseIf B4A->B4A_STATUS == "2"
		cStatus := "2" //2=Autorizada Parcialmente
	ElseIf B4A->B4A_STATUS == "3"
		cStatus := "3" //3=Nao Autorizada
	EndIf

ElseIf cAlias == "B44"
	aAreaCab := B44->(GetArea())
	B44->(DbSetOrder(1))//B44_FILIAL+B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT
	If B44->(DbSeek(xFilial("B44")+cGuia))
		lFindGui  := .T.
		cNomCont  := B44->B44_NOMUSR
		cChaveUsu := B44->(B44_OPEUSR+B44_CODEMP+B44_MATRIC+B44_TIPREG+B44_DIGITO)
	EndIf

	If B44->B44_AUDITO == "1"
		cStatus := "4"  //4=Pendente Auditoria
	ElseIf B44->B44_STATUS $ "1/4/5"
		cStatus := "1" //1=Autorizada
	ElseIf B44->B44_STATUS == "2"
		cStatus := "2" //2=Autorizada Parcialmente
	ElseIf B44->B44_STATUS == "3"
		cStatus := "3" //3=Nao Autorizada
	EndIf

ElseIf cAlias == "BE4"
	aAreaCab := BE4->(GetArea())
	BE4->(DbSetOrder(2))//BE4_FILIAL + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT
	If BE4->(DbSeek(xFilial("BE4")+cGuia))
		lFindGui  := .T.
		cNomCont  := BE4->BE4_NOMUSR
		cChaveUsu := BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO)
	EndIf

	If BE4->BE4_AUDITO == "1"
		cStatus := "4"  //4=Pendente Auditoria
	ElseIf BE4->BE4_STATUS $ "1/4/5"
		cStatus := "1" //1=Autorizada
	ElseIf BE4->BE4_STATUS == "2"
		cStatus := "2" //2=Autorizada Parcialmente
	ElseIf BE4->BE4_STATUS == "3"
		cStatus := "3" //3=Nao Autorizada
	EndIf

ElseIf cAlias == "B4Q"
	aAreaCab := B4Q->(GetArea())
	B4Q->(DbSetOrder(1))//B4Q_FILIAL + B4Q_OPEMOV + B4Q_ANOAUT + B4Q_MESAUT + B4Q_NUMAUT + DTOS(B4Q_DATPRO) + B4Q_HORPRO
	If B4Q->(DbSeek(xFilial("B4Q")+cGuia))
		lFindGui  := .T.
		cNomCont  := B4Q->B4Q_NOMUSR
		cChaveUsu := B4Q->(B4Q_OPEUSR+B4Q_CODEMP+B4Q_MATRIC+B4Q_TIPREG+B4Q_DIGITO)
	EndIf

	If B4Q->B4Q_AUDITO == "1"
		cStatus := "4"  //4=Pendente Auditoria
	ElseIf B4Q->B4Q_STATUS $ "1/4/5"
		cStatus := "1" //1=Autorizada
	ElseIf B4Q->B4Q_STATUS == "2"
		cStatus := "2" //2=Autorizada Parcialmente
	ElseIf B4Q->B4Q_STATUS == "3"
		cStatus := "3" //3=Nao Autorizada
	EndIf

ElseIf cAlias == "BQV"
	aAreaCab := BEA->(GetArea())
	BEA->(DbSetOrder(1))//BEA_FILIAL + BEA_OPEMOV + BEA_ANOAUT + BEA_MESAUT + BEA_NUMAUT + DTOS(BEA_DATPRO) + BEA_HORPRO
	If BEA->(DbSeek(xFilial("BEA")+cGuia))
		lFindGui  := .T.
		cNomCont  := BEA->BEA_NOMUSR
		cChaveUsu := BEA->(BEA_OPEUSR+BEA_CODEMP+BEA_MATRIC+BEA_TIPREG+BEA_DIGITO)
	EndIf
	BQV->(DbSetOrder(1))//BQV_FILIAL+BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT_BQV_SEQUEN
	If BQV->(DbSeek(xFilial("BQV")+cGuia))
		cStatus := "1"
		While xFilial("BQV")+cGuia == xFilial("BQV")+BQV->(BQV_CODOPE+BQV_ANOINT+BQV_MESINT+BQV_NUMINT) .And. !BQV->(Eof())
			If Alltrim(BQV->BQV_PROATE) == Alltrim(cNumProto)
				If BQV->BQV_STATUS == "1"
					nQtdAut ++
				ElseIf BQV->BQV_STATUS == "0"
					nQtdNeg ++
				EndIf
			Endif

			If BQV->BQV_AUDITO == "1" .And. Alltrim(BQV->BQV_PROATE) == Alltrim(cNumProto)
				cStatus := "4" //4=Pendente Auditoria
				Exit
			EndIf
			BQV->(DbSkip())
		EndDo
		If cStatus <> "4"
			If nQtdAut > 0 .And. nQtdNeg > 0
				cStatus := "2" //2=Autorizada Parcialmente
			ElseIf nQtdAut > 0 .And. nQtdNeg == 0
				cStatus := "1" //1=Autorizada
			ElseIf nQtdAut == 0 .And. nQtdNeg > 0
				cStatus := "3" //3=Nao Autorizada
			EndIf
		EndIf
	EndIf
	
ElseIf cAlias == "BOW"
	aAreaCab := BOW->(GetArea())
	BOW->(DbSetOrder(1))//BOW_FILIAL+BOW_PROTOC
	If BOW->(DbSeek(xFilial("BOW")+cGuia))
		lFindGui  := .T.
		cNomCont  := BOW->BOW_NOMUSR
		cChaveUsu := BOW->(BOW_OPEUSR+BOW_CODEMP+BOW_MATRIC+BOW_TIPREG+BOW_DIGITO)
	EndIf
									
	If BOW->BOW_STATUS $ "3,6" //Deferido
		cStatus := "1"  //1=Autorizado
	ElseIf BOW->BOW_STATUS $ "C" //Aprovado Parcialmente
		cStatus := "2" //1=Autorizada Parcialmente
	ElseIf BOW->BOW_STATUS $ "4,D,8" //Indeferido
		cStatus := "3" //2=Não autorizada
	ElseIf BOW->BOW_STATUS $ "9"
		cStatus := "4"
	Else
		cStatus := "0"
	EndIf
	                                    
EndIf

BA1->(DbSetOrder(2))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
If BA1->(DbSeek(xFilial("BA1")+cChaveUsu))
	If Empty (BA1->BA1_EMAIL)
   	cEmail := Posicione("BTS",1,xFilial("BTS")+BA1->BA1_MATVID,"BTS_EMAIL")
	Else
		cEmail := BA1->BA1_EMAIL
	EndIf
EndIf

B00->(DbSetOrder(1))//B00_FILIAL+B00_COD+B00_NUMGUI
If lFindGui .And. B00->(DbSeek(xFilial("B00")+cNumProto))
	B00->(RecLock("B00",.F.))
	B00->B00_NUMGUI := cGuia
	B00->B00_CONTAT := cNomCont
	B00->B00_NOMUSR := cNomCont
	B00->B00_MATRIC := cChaveUsu
	B00->B00_DTATEN := dDataBase
	B00->B00_HRATEN := StrTran(Time(),":","")
	If !Empty(cEmail)
		B00->B00_TPENVI := "2"
		B00->B00_EMAILD := cEmail
	EndIf
	B00->B00_STATE  := cStatus
	If cAlias $ "B4A/B44/BOW"
		B00->B00_ALIGUI  := cAlias
	Else
		B00->B00_ALIGUI  := "BEA"
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se o protocolo selecionado e do TMK, altero para registro hibrido '3-Atend PLS e TMK' ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If B00->B00_TIPPRO == "2"
		B00->B00_TIPPRO := "3"
	EndIf
	B00->(MsUnLock())
	lAltB00 := .T.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para alteracao dos dados gravados                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PL773PE3")
	ExecBlock("PL773PE3",.F.,.F.,{cAlias,cNumProto,cGuia,lAltB00})
EndIf

RestArea(aAreaCab)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} P773GerPro
Funcao para geracao do numero sequencial do protocolo

@author  PLS TEAM
@version P11
@since   28.03.16
/*/
//-------------------------------------------------------------------
Function P773GerPro(cNum)

Local _nH := ""

BA0->(DbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT
BA0->(DbSeek(xFilial("BA0")+PlsIntPad()))

B3S->(DbSetOrder(1))//B3S_FILIAL+B3S_SUSEP+B3S_ANO+B3S_MES+B3S_DIA+B3S_CODIGO
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre semaforo                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nH := PL773SMF()

If B3S->(DbSeek(xFilial("B3S")+BA0->BA0_SUSEP+Dtos(Date())))
	B3S->(RecLock("B3S",.F.))
	B3S->B3S_CODIGO := Soma1(B3S->B3S_CODIGO)
	B3S->(MsUnLock())
Else
	B3S->(RecLock("B3S",.T.))
	B3S->B3S_FILIAL := xFilial("B3S")
	B3S->B3S_SUSEP  := BA0->BA0_SUSEP
	B3S->B3S_ANO    := Substr(Dtos(Date()),1,4)
	B3S->B3S_MES    := Substr(Dtos(Date()),5,2)
	B3S->B3S_DIA    := Substr(Dtos(Date()),7,2)
	B3S->B3S_CODIGO := "000001"
	B3S->(MsUnLock())
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha o semaforo                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLSFechaSem(_nH,"PLSA773.SMF")
cNum := B3S->(B3S_SUSEP+B3S_ANO+B3S_MES+B3S_DIA+B3S_CODIGO)

Return(cNum)

//-------------------------------------------------------------------
/*/{Protheus.doc} PL773SMF
Semaforo de controle da numeracao de protocolo
@author  PLS TEAM
@version P11
@since   07.04.16
/*/
//-------------------------------------------------------------------
Static Function PL773SMF()

Local _nH := ''

_nH := PLSAbreSem("PLSA773.SMF")

Return(_nH)

//-------------------------------------------------------------------
/*/{Protheus.doc} P773Autor
Retorna array com os procedimentos da guia autorizados

@author  PLS TEAM
@version P11
@since   07.04.16
/*/
//-------------------------------------------------------------------
Function P773Autor(aGuia)

LOCAL aRet := {}
LOCAL aObs := {}
LOCAL aProced	:= {}
LOCAL cAlias1	:= GetNextAlias()
LOCAL cAlias2	:= GetNextAlias()
LOCAL cAliasCri := ""	//	Tabela de Críticas
LOCAL cAliasPro := ""	//	Tabela de Procedimentos
LOCAL cAliasCab := ""	//	Tabela de Cabeçalho da Guia
LOCAL cSql := ""
LOCAL cData := ""
LOCAL cCodPro := ""
LOCAL cCampos := ""
LOCAL cChaveSIX := ""
LOCAL lLacoBQV  := .F.

cAliasCri := aGuia[10]
cAliasPro := PLSRELGUI(cAliasCri, 2)
IF cAliasPro == "BE2"	//	Atendimentos
	BE2->(DBSETORDER(1))
	IF !BE2->(DBSEEK(XFILIAL() + B00->B00_NUMGUI))
		cAliasPro	:= "B4C"	//	Anexos Clínicos
	ENDIF
ENDIF
cAliasCab := PLSRELGUI(cAliasPro, 1)
AADD(aRet, aGuia[13]) // Data do atendimento da Guia   -- AADD(aRet, (cAliasCab)->(&(cAliasCab + "_DATPRO")))

While .T.

	//	Monta Campos do Select e Group By
	cCampos := cAliasPro + "_FILIAL, " + cAliasPro + "_CODPAD, " + cAliasPro + "_CODPRO, " + ;
		IIF(cAliasPro <> "B45" .AND. (cAliasPro)->(FIELDPOS(cAliasPro + "_DESPRO")) > 0, cAliasPro + "_DESPRO, ", "") + ;
		cAliasPro + "_QTDPRO, " + cAliasPro + "_DATPRO, " + cAliasPro + "_AUDITO, "

	IF cAliasCri $ "BEL,BQZ"
		cCampos += cAliasPro + "_CODOPE, "
		cCampos += cAliasPro + "_ANOINT, "
		cCampos += cAliasPro + "_MESINT, "
		cCampos += cAliasPro + "_NUMINT, "
	Else
		cCampos += cAliasPro + "_OPEMOV, "
		cCampos += cAliasPro + "_ANOAUT, "
		cCampos += cAliasPro + "_MESAUT, "
		cCampos += cAliasPro + "_NUMAUT, "
	EndIf
	cCampos += cAliasPro + "_SEQUEN "
	cSql := "SELECT " + cCampos + CRLF

	//	Cabeçalho da Guia
	cSql += "FROM " + RetSqlName(cAliasCab) + " " + cAliasCab + " " + CRLF

	//Procedimentos
	cSql += "INNER JOIN " + RetSqlName(cAliasPro) + " " + cAliasPro + " "
	cSql +=    "ON " + cAliasPro + "_FILIAL = '" + XFILIAL(cAliasPro) + "' "

	IF cAliasPro == "BQV" .And. aGuia[12] == "02"
		cSql += "AND " + cAliasCab + "_OPEMOV = " + cAliasPro + "_CODOPE "
		cSql += "AND " + cAliasCab + "_ANOAUT = " + cAliasPro + "_ANOINT "
		cSql += "AND " + cAliasCab + "_MESAUT = " + cAliasPro + "_MESINT "
		cSql += "AND " + cAliasCab + "_NUMAUT = " + cAliasPro + "_NUMINT "

	ELSEIF cAliasPro $ "BEJ,BQV"
		cSql += "AND " + cAliasCab + IIf(cAliasCab=='BEA' .OR. cAliasCab=='B4Q', "_OPEMOV = ", "_CODOPE = " ) + cAliasPro + "_CODOPE "
		cSql += "AND " + cAliasCab + IIf(cAliasCab=='B4Q', "_ANOAUT = ", "_ANOINT = " ) + cAliasPro + "_ANOINT "
		cSql += "AND " + cAliasCab + IIf(cAliasCab=='B4Q', "_MESAUT = ", "_MESINT = " ) + cAliasPro + "_MESINT "
		cSql += "AND " + cAliasCab + IIf(cAliasCab=='B4Q', "_NUMAUT = ", "_NUMINT = " ) + cAliasPro + "_NUMINT "
	ELSE
		cSql += "AND " + cAliasCab + "_OPEMOV = " + cAliasPro + "_OPEMOV "
		cSql += "AND " + cAliasCab + "_ANOAUT = " + cAliasPro + "_ANOAUT "
		cSql += "AND " + cAliasCab + "_MESAUT = " + cAliasPro + "_MESAUT "
		cSql += "AND " + cAliasCab + "_NUMAUT = " + cAliasPro + "_NUMAUT "
	EndIf
	cSql +=   "AND " + cAliasPro + ".D_E_L_E_T_ = ' ' " + CRLF
	cSql +=   "AND " + cAliasPro + "." + cAliasPro + "_STATUS = '1' "


	//	Número da Guia
	If cAliasCri $ "BEL,BQZ"
		cSql += "AND " + cAliasPro + "_CODOPE = '" + Substr(aGuia[02],01,4) + "' "
		cSql += "AND " + cAliasPro + "_ANOINT = '" + Substr(aGuia[02],05,4) + "' "
		cSql += "AND " + cAliasPro + "_MESINT = '" + Substr(aGuia[02],09,2) + "' "
		cSql += "AND " + cAliasPro + "_NUMINT = '" + Substr(aGuia[02],11,8) + "' "
		If cAliasCri == "BQZ"
			cSql += " AND " + cAliasPro + "_PROATE = '"+Alltrim(B00->B00_COD)+ "' "
		EndIf
	Else
		cSql += "AND " + cAliasPro + "_OPEMOV = '" + Substr(aGuia[02],01,4) + "' "
		cSql += "AND " + cAliasPro + "_ANOAUT = '" + Substr(aGuia[02],05,4) + "' "
		cSql += "AND " + cAliasPro + "_MESAUT = '" + Substr(aGuia[02],09,2) + "' "
		cSql += "AND " + cAliasPro + "_NUMAUT = '" + Substr(aGuia[02],11,8) + "' "
	EndIf

	//	Matricula
	IF cAliasPro $ "BEJ,B45,B4C"
		cSql += "AND " + cAliasCab + "_OPEUSR = '" + Substr(aGuia[05],01,4) + "' "
		cSql += "AND " + cAliasCab + "_CODEMP = '" + Substr(aGuia[05],05,4) + "' "
		cSql += "AND " + cAliasCab + "_MATRIC = '" + Substr(aGuia[05],09,6) + "' "
		cSql += "AND " + cAliasCab + "_TIPREG = '" + Substr(aGuia[05],15,2) + "' "
		cSql += "AND " + cAliasCab + "_DIGITO = '" + Substr(aGuia[05],17,1) + "' "
	Else
		cSql += "AND " + cAliasPro + "_OPEUSR = '" + Substr(aGuia[05],01,4) + "' "
		cSql += "AND " + cAliasPro + "_CODEMP = '" + Substr(aGuia[05],05,4) + "' "
		cSql += "AND " + cAliasPro + "_MATRIC = '" + Substr(aGuia[05],09,6) + "' "
		cSql += "AND " + cAliasPro + "_TIPREG = '" + Substr(aGuia[05],15,2) + "' "
		cSql += "AND " + cAliasPro + "_DIGITO = '" + Substr(aGuia[05],17,1) + "' "
	EndIf

	cSql += " AND " + iif(lLacoBQV,cAliasPro,cAliasCab) + "_PROATE = '"+Alltrim(B00->B00_COD)+ "' "
	cSql += CRLF
	cSql += " GROUP BY " + cCampos
	cSql += " ORDER BY "+cAliasPro+"_AUDITO DESC "
	cSql := ChangeQuery(cSql)
	DBUseArea( .T., "TOPCONN", TCGENQRY(,,cSql), cAlias1, .F., .T. )
	IF !(cAlias1)->(Eof())
		While !(cAlias1)->( EOF() )
			aProced := {}
			aAdd( aProced,(cAlias1)->(&(cAliasPro + "_CODPAD")) + '-' + (cAlias1)->(&(cAliasPro + "_CODPRO")) )
			cDesPro := posicione("BR8",1,xFilial("BR8")+(cAlias1)->(&(cAliasPro + "_CODPAD+" + cAliasPro + "_CODPRO")),"BR8_DESCRI")
			IF EMPTY(cDesPro)
				cDesPro := (cAlias1)->(&(cAliasPro + "_DESPRO"))
			EndIf
			aAdd( aProced,cDesPro )
			aAdd( aProced,(cAlias1)->(&(cAliasPro + "_QTDPRO")) )
			If ExistBlock( "PL773OBS" )
				aObs := ExecBlock( "PL773OBS", .F., .F., {aProced} )
				If ValType(aObs) == "A"
					aAdd( aProced,aObs )
				Else
					Help("",1,"PLSA773OBS")
				Endif
			EndIf
			(cAlias1)->(DbSkip())
			aAdd( aRet,aProced )
			aProced := {}
		EndDo
	EndIf
	(cAlias1)->(DbCloseArea())
	IF cAliasCab == "BEA" .And. cAliasCri == "BQZ" .Or. cAliasCab $ "B44/B4A"
		Exit
	ElseIF cAliasCri $ "BEL/BEG"	//	Se for Crítica de Internação irá verificar se tem na prorrogação
		cAliasCri := "BQZ"
		cAliasPro := "BQV"
		lLacoBQV  := .T.
	ELSE	//	Senão sai
		Exit
	ENDIF
ENDDO

Return(aRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} PLSA773Pro
Processa a impressao do protocolo no formato da RN 395
@author  PLS TEAM
@version P11
@since   07.04.16
/*/
//-------------------------------------------------------------------
Function PLSA773Pro(lImpEmail, cEmail)//cAlias,nReg,nOpc,

LOCAL aBene := {}
LOCAL aOperadora := {}
LOCAL aNegativas := {}
LOCAL aAutorizad := {}
LOCAL cAliasGuia := ""
LOCAL aGuia      := ""
LOCAL cMsg       := ""
LOCAL cOper      := ""
LOCAL lAtendTMK  := .F.
Default cEmail   := "" // para possibilitar enviar o relatorio para outro email e permitindo tbm ser mais de um

If B00->(FieldPos("B00_TIPPRO")) > 0 .And. B00->B00_TIPPRO == "2"
	lAtendTMK  := .T.
	aBene := PA773AtTMK()
	cOper := PlsIntPad()
	If Empty(aBene)
		cMsg  := STR0071//"Não foi encontrado atendimento correspondente no Call Center."
	EndIf
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida se pode gerar o protocolo de atendimento                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAliasGuia := IIf(B00->(FieldPos("B00_ALIGUI")) > 0 .AND. !EMPTY(B00->B00_ALIGUI), AllTrim(B00->B00_ALIGUI),"BEA")
	aGuia  := PA773Guia(AllTrim(B00->B00_NUMGUI), cAliasGuia)
	IF LEN(aGuia) <> 0
		aBene := { aGuia[07],aGuia[08],aGuia[05] }
		cOper := aGuia[11]
		If Empty(B00->B00_NUMGUI) .and. cAliasGuia <> "BOW"
			cMsg  := STR0044 //"Não foi atrelada uma guia ao protocolo."
		ElseIf EMPTY(aGuia)
			cMsg  := STR0033 //Guia não encontrada
		EndIf
	ENDIF
EndIf
If (LEN(aGuia) <> 0 .Or. lAtendTMK).AND. Empty(cMsg)
	If MsgYesNo(STR0043+B00->B00_COD) //"Deseja gerar o relatório do protocolo selecionado: "

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona na Operadora para Dados Cadastrais...                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("BA0")
		BA0->(DbSetOrder(1))
		BA0->(DbSeek(xFilial("BA0") + cOper))
		aOperadora := { BA0->(BA0_NOMINT),BA0->(BA0_CIDADE),BA0->(BA0_EST) }

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Preenche dados das Guia de Atendimento                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lAtendTMK
			if cAliasGuia == "BOW" //Se for protocolo reembolso, busca apenas os procedimentos que foram indeferidos.
				aNegativas := P001AIndef(aGuia)
			else
				aNegativas := P773Negat(aGuia,.T.)
				aAutorizad := P773Autor(aGuia)
			endif
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Emite a Justificativa...                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 	If Empty(aNegativas) .And. Empty(aAutorizad) .And. !lAtendTMK
			If cAliasGuia == "BOW"
				Aviso( STR0009, STR0091 , {STR0006} ) 	// "Atenção", "Não existem negativas para este protocolo de reembolso. Verifique o status e itens do protocolo."
			Else
				Aviso( STR0009, STR0042 , {STR0006} ) 	// "Atenção","Problema !!! "Não foram encontrados eventos na guia selecionada." !!!"
			EndIf
		Else
			PL773RNRel(aBene,aOperadora,aNegativas,aAutorizad,lImpEmail,lAtendTMK, cEmail)
		EndIf
	EndIf

ElseIf !Empty(cMsg)
	Aviso( STR0009, cMsg , {STR0006} ) 			// "Atenção","Problema !!! Mensagem !!!" "Fechar Tela"
ElseIf LEN(aGuia) == 0
	Aviso( STR0009, STR0033 , {STR0006} ) 			// "Atenção","Problema !!! Guia não encontrada !!!" "Fechar Tela"
EndIf


Return (.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} PL773VsGui
Visualiza a guia selecionada
@author  PLS TEAM
@version P11
@since   07.04.16
/*/
//-------------------------------------------------------------------
Function PL773VsGui()

Local lFind := .F.

BEA->(DbSetOrder(__aTables[1, 3]))//BEA_FILIAL+BEA_OPEMOV+BEA_ANOAUT+BEA_MESAUT+BEA_NUMAUT+BEA_DATPRO+BEA_HORPRO
B44->(DbSetOrder(__aTables[2, 3]))//B44_FILIAL+B44_OPEMOV+B44_ANOAUT+B44_MESAUT+B44_NUMAUT
B4A->(DbSetOrder(__aTables[3, 3]))//B4A_FILIAL+B4A_OPEMOV+B4A_ANOAUT+B4A_MESAUT+B4A_NUMAUT

If B00->B00_TIPPRO <> "2"
	Do Case
	Case B00->B00_ALIGUI == "B4A"
		If B4A->(DbSeek(xFilial("B4A")+B00->B00_NUMGUI))
			PLS09AMov("B4A",B4A->(Recno()),K_Visualizar)
			lFind := .T.
		EndIf
	Case B00->B00_ALIGUI == "B4Q"
		If B4Q->(DbSeek(xFilial("B4Q")+B00->B00_NUMGUI))
			PLS09PMov("B4Q",B4Q->(Recno()),K_Visualizar)
			lFind := .T.
		EndIf
	Case B00->B00_ALIGUI == "B44"
		If B44->(DbSeek(xFilial("B44")+B00->B00_NUMGUI))
			PL001Mov("B44",B44->(Recno()),K_Visualizar)
			lFind := .T.
		EndIf
	Case B00->B00_ALIGUI == "BEA" .And. BEA->(DbSeek(xFilial("BEA")+B00->B00_NUMGUI))
		If BEA->BEA_TIPO == "4"
			PLS090OMov("BEA",BEA->(Recno()),K_Visualizar)
			lFind := .T.
		ElseIf BEA->BEA_TIPO == "3"
			BE4->(DbSetOrder(2))//BE4_FILIAL+BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT
			If BE4->(DbSeek(xFilial("BE4")+B00->B00_NUMGUI))
				PLSA092Mov("BE4",BE4->(Recno()),K_Visualizar)
				lFind := .T.
			EndIf
		Else
			PLSA090Mov("BEA",BEA->(Recno()),K_Visualizar)
			lFind := .T.
		EndIf	
	Case B00->B00_ALIGUI == "BOW"
		If BOW->(DbSeek(xFilial("BOW")+B00->B00_COD))
			PLBOWMOV("BOW",BOW->(Recno()),K_Visualizar)
			lFind := .T.
		EndIf
	EndCase
	
	If !lFind
		Aviso( STR0009, STR0033 , {STR0006} )// "Atenção","Problema !!! Guia não encontrada !!!"
	EndIf
Else
	Aviso( STR0009, STR0070 , {STR0006} )// "Atenção","Problema !!! "Não é possível apresentar a guia em protocolos de atendimento telefônico." !!!"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PL773IncPr
Visualiza a guia selecionada
@author  PLS TEAM
@version P11
@since   15.04.16
/*/
//-------------------------------------------------------------------
Function PL773IncPr()

Local cNumProto := ""

If MsgYesNo(STR0068)//"Confirma a criação de um protocolo para ser adicionado o atendimento posteriormente?"
	gerRegB00(@cNumProto,nil,"BEA",.T.)
	Aviso( STR0009, STR0069+ cNumProto, {STR0006} ) 			// "Atenção","Problema !!! "Criado o protocolo: "!!!" "Fechar Tela"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} PA773AtTMK
Carrega dados do usuario que foi atendido no Call Center para geracao
do relatorio/arquivo PDF
@author  PLS TEAM
@version P11
@since   15.04.16
/*/
//-------------------------------------------------------------------
Static Function PA773AtTMK()

Local aRet := {}

SUC->(DbSetOrder(1))//UC_FILIAL+UC_CODIGO

//Posiciona Atendimento no Call Center
If SUC->(DbSeek(xFilial("SUC")+B00->B00_CODATE))

	//Posiciona no contato utilizado
	AC8->(DbSetOrder(1))//AC8_FILIAL+AC8_CODCON+AC8_ENTIDA+AC8_FILENT+AC8_CODENT
	If AC8->(DbSeek(xFilial("AC8")+SUC->UC_CODCONT+"BA1"))

		//Posiciona no usuario PLS
		BA1->(DbSetOrder(2))//BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO
		If BA1->(DbSeek(xFilial("BA1")+AC8->AC8_CODENT))
			aRet := {Alltrim(BA1->BA1_NOMUSR),;
				BA1->BA1_CPFUSR,;
				AC8->AC8_CODENT}
		EndIf
	EndIf
EndIf

Return(aRet)



/*/{Protheus.doc} PLS773CONTAT
Gatilho para os campos CONTATO e E-MAIL
@author  Mario A. Cavenaghi
@version P12
@since   27-04-2016
/*/
FUNCTION PLS773CONTAT()

LOCAL aMatric := {"_OPEUSR", "_CODEMP", "_MATRIC", "_TIPREG", "_DIGITO"}	//	Campos para compor a Matricula
LOCAL cAliGui := IIF(!EMPTY(M->B00_ALIGUI), M->B00_ALIGUI, "BEA")
LOCAL cContat := cMatric := ""
LOCAL nFor    := 0

IF !EMPTY(M->B00_NUMGUI) .AND. (cAliGui)->(DBSEEK(XFILIAL() + M->B00_NUMGUI))
	cContat := &(cAliGui + "->" + cAliGui + "_NOMUSR")	//	Nome do Usuário
	cMatric := cAliGui + "->("
	FOR nFor := 1 TO LEN(aMatric)	//	Monta a String da Chave de pesquisar da Matricula
		cMatric += cAliGui + aMatric[nFor] + IIF(nFor < LEN(aMatric), " + ", ")")
	NEXT
	cMatric := &(cMatric)
	BA1->(DBSETORDER(2))
	IF BA1->(DBSEEK(XFILIAL() + cMatric))
		BTS->(DBSETORDER(1))
		IF BTS->(DBSEEK(XFILIAL() + BA1->BA1_MATVID))	//	Essa pesquisa é necessária pq nem todas as tabelas tem MATVID
			M->B00_EMAILD := BTS->BTS_EMAIL	//	Retorna o e-mail do cadastro para o campo
		ENDIF
	ENDIF
ENDIF

RETURN(cContat)


//-------------------------------------------------------------------
/*/{Protheus.doc} PL773RNRel

Imprime relatório da RN 395

@author  PLS TEAM
@version P11
@since   28/06/16
/*/
//-------------------------------------------------------------------
Function PL773RNRel(aBene,aOperadora,aNegativas,aAutorizad,lImpEmail,lAtendTMK, cEmail)

Local aDados    := {}
Local aRet      := {}
Local cTelCen	:= GetNewPar( "MV_PLSRTCA" , "" )	// Define o Telefone da Central de Atendimento a ser utilizado na impressão de cartas do SIGAPLS
Local cPathServ	:= GetNewPar( "MV_PLDIDOT" , "\dot" )
Local cSubPasta := PLSMUDSIS("pdf_email\")
Local cEmailTo	:= ALLTRIM(Lower(B00->B00_EMAILD))
Local lRetMail  := .F.
Local lRet      := .T.
Default cEmail := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao com o corpo do relatorio								        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ExistBlock("PLRel395")
	Aviso( STR0009, STR0088 , {STR0078} ) 			// "Atenção" ## "Não foi encontrado o arquivo de modelo de relatório. Contate o administrador do sistema."
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dados do relatorio                                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDados	:= Array(13) //Se criar mais itens no array, adicionar aqui o tamanho da estruttura
aDados[01] := IIf( Empty(aOperadora[02])     ,"[Mun. Operadora não infornado]"	,AllTrim(aOperadora[02]) )
aDados[02] := IIf( Empty(aOperadora[03])     ,"[UF. Operadora não infornado]" 	,AllTrim(aOperadora[03]) )
aDados[03] := StrZero(Day(Date()),2) +" de "+ MesExtenso( Month(Date()))  +" de "+  Str(Year(Date()),4)
aDados[04] := IIf( Empty(aBene[01])          ,"[Beneficiário não infornado]"  	,AllTrim(aBene[01]) )

If lAtendTMK
	aDados[05] := StrZero(Day(B00->B00_DTPROT),2) +" de "+ MesExtenso( Month(B00->B00_DTPROT))  +" de "+  Str(Year(B00->B00_DTPROT),4)
Else
	If !Empty(aNegativas)
		aDados[05] := IIf( Empty(aNegativas[01])     ,"[Dt. de Atendimento não informada]" 	, ;
	   		StrZero(Day(aNegativas[01]),2) +" de "+ MesExtenso( Month(aNegativas[01]))  +" de "+  Str(Year(aNegativas[01]),4))
	ElseIf !Empty(aAutorizad)
		aDados[05] := IIf( Empty(aAutorizad[01])     ,"[Dt. de Atendimento não informada]" 	, ;
	   		StrZero(Day(aAutorizad[01]),2) +" de "+ MesExtenso( Month(aAutorizad[01]))  +" de "+  Str(Year(aAutorizad[01]),4))
	EndIf
EndIf

aDados[06] := IIf( Empty(aBene[02])          ,"[CPF não infornado]"           	,Transform(AllTrim(aBene[02]), "@R 999.999.999-99") )
aDados[07] := IIf( Empty(aBene[03])          ,"[Matricula não infornado]"     	,Transform(AllTrim(aBene[03]), "@R !!!!.!!!!.!!!!!!-!!-!") )
aDados[08] := IIf( Empty(cTelCen)            ,"0800-000.0000"                 	,AllTrim(cTelCen) )
aDados[09] := IIf( Empty(aOperadora[01])     ,"[Operadora não infornado]"     	,AllTrim(aOperadora[01]) )
aDados[10] := Alltrim(B00->B00_COD)
IIf(!Empty(B00->B00_OBSERV),aDados[11] := Alltrim(B00->B00_OBSERV),aDados[11] := "")
If lAtendTMK
	aDados[12] := B00->B00_OCOTMK
	aDados[13] := B00->B00_SOLTMK
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao com o corpo do relatorio								        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := ExecBlock( "PLRel395", .F., .F., {aDados,aAutorizad,aNegativas,lAtendTMK,lImpEmail,cEmail} )
lRet := aRet[1]

If lImpEmail .And. lRet
	aRet2 := PLSMUDSIS(aRet[2])
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o campo de Quantidades Geradas e Status                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	B00->(RecLock("B00",.F.))
	B00->B00_QTDGER := B00->B00_QTDGER + 1
	If B00->B00_STATUS <> "2"
		B00->B00_STATUS  := "2"
		B00->B00_DTENCE  := dDataBase
		B00->B00_HRENCE  := StrTran(Time(),":","")
	EndIf
	B00->(MsUnLock())

	If B00->B00_TPENVI == "2" .or. !Empty(cEmail)

		If !(Substr(cPathServ,len(cPathServ),1) == "\" .Or. Substr(cPathServ,len(cPathServ),1) == "/")
			cPathServ += "\"
		EndIF
		cPathServ  := PLSMUDSIS(cPathServ+cSubPasta)
		
		if(!Empty(cEmail))
			cEmailTo := cEmail
		else
			cEmailTo := ALLTRIM(Lower(B00->B00_EMAILD))
		endIf

		lRet := CpyT2S( aRet[2]+aRet[3], cPathServ, .F. )

		If lRet .And. !Empty(cEmailTo) .And. MsgYesNo(STR0089 +CRLF+ cEmailTo) //"Deseja enviar o protocolo de atendimento para o email: "
			lRetMail := A773Mail(cEmailTo, ;
			B00->B00_COD, ;
			nil,;
			nil, ;
			nil, ;
			nil,;
			.T.,;
			cPathServ+aRet[3])

			If lRetMail
				Aviso( STR0009 , STR0090 , {STR0078} ) // "Atenção" ,  "E-mail com Protocolo de Atendimento Enviado com sucesso."
				lEncerra := .T.
			Else
				Aviso( STR0009 , STR0024 , {STR0006} ) // "Atenção" , "Problemas ao enviar o e-mail ao Usuário. Entre em contato com o administrador."
			EndIf
		Else
			If Empty(cEmailTo)
				Aviso( STR0009 , STR0023 , {STR0078} )
			EndIf
		EndIf

	EndIf
EndIf

Return(nil)

//-------------------------------------------------------------------
/*/{Protheus.doc} PLVldProtInt
Valida o numero do protocolo informado

@author  Lucas Nonato
@version P11
@since   09/08/2016
/*/
//------------------------------------------------------------------- 

Function PLVldProtInt(cMatric, cNumProto)
Local aRetDadUsr 	:= {}
Local cCriticas	:= ""
Local lOk

//Verifica REGANS da Operadora                                               

If !Empty(cMatric) 
  		aRetDadUsr := PLSDADUSR(cMatric,"1",.T.,dDataBase)  
	If !Empty(aRetDadUsr[45]) .And. aRetDadUsr[45] <> PlsIntPad() 
   		BA0->(DbSetOrder(1))//BA0_FILIAL+BA0_CODIDE+BA0_CODINT  
   		If BA0->(DbSeek(xFilial("BA0")+aRetDadUsr[45])) .And. !Empty(BA0->BA0_SUSEP) .And. (Substr(cNumProto,1,6) <>  Alltrim(BA0->BA0_SUSEP) ) 
   			cCriticas += STR0086 + Chr(13) //"O registro ANS informado ?diferente do cadastro da Operadora." 
   			lOk := .F.
   		EndIf
   	EndIf	 
EndIf

If Substr(cNumProto,7,4) <> Substr(Dtos(Date()),1,4) 
	cCriticas += STR0050 + Chr(13) //"- Ano incorreto" 
 	lOk := .F.
EndIf

If Substr(cNumProto,11,2) <> Substr(Dtos(Date()),5,2) 
	cCriticas += STR0049 + Chr(13) //"- Mes incorreto" 
	lOk := .F.
EndIf
	
If Substr(cNumProto,13,2) <> Substr(Dtos(Date()),7,2)
	cCriticas += STR0048 + Chr(13) //"- Dia incorreto" 
	lOk := .F.
EndIf

If Substr(cMatric,5,4) == GetNewPar("MV_PLSGEIN",'') .And.  Substr(cNumProto,15,1) <> "9"
	cCriticas += STR0047 + Chr(13) //'- Identificador de intercambio "9" invalido'   
	lOk := .F.
EndIf

aAreaB00 := B00->(GetArea())
B00->(DbSetOrder(1))//B00_FILIAL+B00_COD+B00_NUMGUI 
If B00->(DbSeek(xFilial("B00")+cNumProto)) 
	If Empty(B00->B00_NUMGUI) .And. Empty(B00->B00_CODATE)
		If !Empty(cMatric) .And. !Empty(B00->B00_MATRIC) .And. Alltrim(cMatric) <> B00->B00_MATRIC
			cCriticas += STR0087 //"O protocolo selecionado esta vinculado com outro beneficiario."
			lOk := .F.
		EndIf
		lGeraB00 := .F.
	Else
		cCriticas := STR0046 //"O numero de protocolo informado j?foi registrado em outro atendimento."
    	lOk := .F.
	EndIf
EndIf
RestArea(aAreaB00)

Return {lOk,cCriticas}

//-------------------------------------------------------------------
/*/{Protheus.doc} P773CPCon
Conclui um protocolo ao finalizar uma solicitacao de cancelamento de plano presencial
Complementa o registro B00 com informacoes do atendimento realizado.

@author  PLS TEAM
@version P11
@since   28.03.16
/*/
//------------------------------------------------------------------- 
Function P773CPCon(cNumProto,cCodigo,cOrigem,cStatus,cObserv,cEmail)
Default cEmail := ""   

If B00->(DbSeek(xFilial("B00")+cNumProto)) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Altera registro B00                    								    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	B00->(RecLock("B00",.F.))
	B00->B00_SOLCAN := cCodigo    
	B00->B00_ORICAN := cOrigem  
	B00->B00_STACAN := cStatus
	B00->B00_OBSCAN := cObserv
	B00->B00_TIPPRO := "4"   
	If !Empty(cEmail)
		B00->B00_EMAILD := cEmail
		B00->B00_TPENVI := "2"
	EndIf
	B00->(MsUnLock()) 
EndIf
	 
Return
