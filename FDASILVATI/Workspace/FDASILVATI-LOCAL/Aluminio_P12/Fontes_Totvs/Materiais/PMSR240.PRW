#include "protheus.ch"
#include "PMSR240.ch"
                 
Static cStatus		:= ""
Static nTotHQuant	:= 0

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMSR240   ³ Autor ³Totvs                  ³ Data ³21/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de Pre-Apontamento dos Recursos.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSR240()
Private cRetSX1		:= ""

If PmsBlkInt() .OR. !FindFunction( "TRepInUse" )
	Return Nil
EndIf

// Este relatorio foi desenvolvido somente para release 4
AjustSx1()
PR240R4()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PR240R4   ³ Autor ³Totvs                  ³ Data ³21/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de Pre-Apontamento dos Recursos.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PR240R4()
Local aArea		:= GetArea()

Pergunte( "PMR240", .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef()
If !Empty(oReport:uParam)
	Pergunte(oReport:uParam,.F.)
EndIf	

oReport:PrintDialog()

RestArea(aArea)
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Totvs                  ³ Data ³21/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local oReport

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New( 	"PMSR240", STR0002, "",;
							{ |oReport| ReportPrint( oReport ) },;
							STR0001 )

PR240Analitico( oReport )

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PR240Analitico³ Autor ³Totvs              ³ Data ³21/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PR240Analitico( oReport )
Local oProjeto
Local oTipo
Local oTrf
Local oBrkEnd
Local oTotGer
Local oBrkTipo
Local oTotTipo
Local oTotTipo2
Local oTotGer2

Local aOrdem := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oProjeto := TRSection():New( oReport, STR0004, { "AF9" }, aOrdem /*{}*/, .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRCell():New(oProjeto,	"AJK_RECURS"	,"AJK",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,		{|| AJK_RECURS })
TRCell():New(oProjeto,	"AE8_DESCRI"	,"AE8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,		{|| AE8_DESCRI })

oTrf := TRSection():New(oProjeto, STR0005, { "AJK" },/*aOrdem*/,.F.,.F.)
TRCell():New(oTrf,	"AJK_DATA"		,"AJK",/*Titulo*/,/*Picture*/,10/*Tamanho*/,/*lPixel*/,			{|| StoD( AJK_DATA ) })
TRCell():New(oTrf,	"AJK_PROJET"	,"AJK",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,			{|| AJK_PROJET })
TRCell():New(oTrf,	"AF8_DESCRI"	,"AF8",/*Titulo*/,/*Picture*/,40/*Tamanho*/,/*lPixel*/,			{|| AF8_DESCRI })
TRCell():New(oTrf,	"AF9_EDTPAI"	,"AF9",STR0006/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AF9_EDTPAI })
TRCell():New(oTrf,	"AJK_TAREFA"	,"AJK",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,			{|| AJK_TAREFA })
TRCell():New(oTrf,	"AF9_DESCRI"	,"AF9",/*Titulo*/,/*Picture*/,40/*Tamanho*/,/*lPixel*/,			{|| AF9_DESCRI })
TRCell():New(oTrf,	"AJK_HORAI"		,"AJK",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,			{|| AJK_HORAI })
TRCell():New(oTrf,	"AJK_HORAF"		,"AJK",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,			{|| AJK_HORAF })
TRCell():New(oTrf,	"AJK_HQUANT"	,"AJK",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,			{|| AJK_HQUANT })
TRCell():New(oTrf,	"cStatus"		,"AJK",STR0008 /*Titulo*/,/*Picture*/,20/*Tamanho*/,/*lPixel*/,	{|| cStatus })

oTrf:Cell("AJK_PROJET"):SetLineBreak()
oTrf:Cell("AF8_DESCRI"):SetLineBreak()
oBrkEnd 	:= TRBreak():New( oProjeto, { || /*cArqTmp->(Eof())*/	}, OemToAnsi( STR0007 ) ) //"Total de Horas do Recurso -->"
oTotGer 	:= TRFunction():New( oTrf:Cell( "AJK_HQUANT" ),, "ONPRINT", oBrkEnd, /*Titulo*/, PesqPict( "AJK", "AJK_HQUANT" ),	{ || nTotHQuant },.F.,.F.,.F., oTrf )

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Totvs                 ³ Data ³21/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³que faz a chamada desta funcao ReportPrint()                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint( oReport )
Local cQry			:= ""
Local cRecurso		:= ""
Local cOldRecurso	:= ""
Local cAlias	 	:= GetNextAlias()
Local oProjeto  	:= oReport:Section( 1 )
Local oTrf		  	:= oReport:Section( 1 ):Section( 1 )
Local lSkip			:= .F.

// Monta a query para emissao do relatorio
cQry += "SELECT AJK.AJK_DATA, "
cQry += " AJK.AJK_PROJET, "
cQry += " AJK.AJK_RECURS, "
cQry += " AE8.AE8_DESCRI, "
cQry += " AF8.AF8_DESCRI, "
cQry += " AF9.AF9_EDTPAI, "
cQry += " AJK.AJK_TAREFA, "
cQry += " AF9.AF9_DESCRI, "
cQry += " AF9.R_E_C_N_O_ AS AF9REC, "
cQry += " AJK.AJK_HORAI, "
cQry += " AJK.AJK_HORAF, "
cQry += " AJK.AJK_HQUANT, "
cQry += " AJK.AJK_SITUAC, "
cQry += " AJK.R_E_C_N_O_ AS AJKREC "
cQry += "FROM " + RetSqlName( "AJK" ) + " AJK "
cQry += "LEFT JOIN " + RetSqlName( "AF8" ) + " AF8 ON AF8_PROJET = AJK_PROJET AND AF8_REVISA = AJK_REVISA "
cQry += "LEFT JOIN " + RetSqlName( "AF9" ) + " AF9 ON AF9_PROJET = AJK_PROJET AND AF9_REVISA = AJK_REVISA AND AF9_TAREFA = AJK_TAREFA "
cQry += "LEFT JOIN " + RetSqlName( "AE8" ) + " AE8 ON AE8_RECURS = AJK_RECURS "
cQry += "WHERE AJK.D_E_L_E_T_ = '' "
cQry += "AND AF8.D_E_L_E_T_ = '' "
cQry += "AND AF9.D_E_L_E_T_ = '' "
cQry += "AND AE8.D_E_L_E_T_ = '' "
cQry += "AND AF9.AF9_FILIAL = '" + xFilial( "AF9" ) + "' "
cQry += "AND AF8.AF8_FILIAL = '" + xFilial( "AF8" ) + "' "
cQry += "AND AE8.AE8_FILIAL = '" + xFilial( "AE8" ) + "' "
cQry += "AND AJK.AJK_FILIAL = '" + xFilial( "AJK" ) + "' "
cQry += "AND AJK.AJK_RECURS >= '" + MV_PAR01 + "' "
cQry += "AND AJK.AJK_RECURS <= '" + MV_PAR02 + "' "
cQry += "AND AJK.AJK_PROJET >= '" + MV_PAR03 + "' "
cQry += "AND AJK.AJK_PROJET <= '" + MV_PAR04 + "' "
cQry += "AND AJK.AJK_DATA   >= '" + DtoS( MV_PAR05 ) + "' "
cQry += "AND AJK.AJK_DATA   <= '" + DtoS( MV_PAR06 ) + "' "
cQry += "ORDER BY AJK_RECURS, AJK_DATA, AJK_PROJET, AF9_EDTPAI, AJK_TAREFA "
cQry := ChangeQuery( cQry )
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQry ), cAlias, .T., .T. )

oReport:SetMeter( (cAlias)->( LastRec() ) )

// Zera o totalizador
nTotHQuant	:= 0

dbSelectArea( cAlias )
While (cAlias)->( !Eof() )
	oReport:IncMeter()
	oProjeto:lPrintHeader := .T.

	// verifica o cancelamento pelo usuario..
	If oReport:Cancel()	
		oReport:SkipLine()
		oReport:PrintText( STR0003 ) //"*** CANCELADO PELO OPERADOR ***"
	EndIf

	// Forca o posicionamento nas tabelas seguintes para caso o usuario 
	// queira personalizar as celulas do relatorio
	AF9->( DbGoTo( (cAlias)->AF9REC ) )
	AJK->( DbGoTo( (cAlias)->AJKREC ) )

	If MV_PAR07 <> 4
		lSkip := .F.
		If MV_PAR07 == 1 .AND. !Empty( (cAlias)->AJK_SITUAC ) .AND. (cAlias)->AJK_SITUAC <> "1"
			lSkip := .T.
		ElseIf MV_PAR07 == 2 .AND. (cAlias)->AJK_SITUAC <> "2"
			lSkip := .T.
		ElseIf MV_PAR07 == 3 .AND. (cAlias)->AJK_SITUAC <> "3"
			lSkip := .T.
		EndIf

		If lSkip
			(cAlias)->( DbSkip() )

			// Encerra a sessao para impressao do cabecalho quando for necessario a quebra
			If !Empty( cOldRecurso ) .AND. (cAlias)->AJK_RECURS <> cOldRecurso
				oReport:SkipLine()
				oTrf:Finish()
				oProjeto:Finish()
			EndIf

			Loop
		EndIf
	EndIf

	// Controla a quebra
	cRecurso := (cAlias)->AJK_RECURS
	If cRecurso <> cOldRecurso
		oProjeto:Init()
		oProjeto:PrintLine()

		cOldRecurso := cRecurso
		nTotHQuant	:= 0
	EndIf

	nTotHQuant	+= (cAlias)->AJK_HQUANT

	cStatus		:= STR0009 //"Pendente"
	If (cAlias)->AJK_SITUAC == "2" 
		cStatus		:= STR0010 //"Aprovado"
	ElseIf (cAlias)->AJK_SITUAC == "3"
		cStatus		:= STR0011 //"Rejeitado"
	EndIf

	oTrf:Init()
	oTrf:PrintLine()

	(cAlias)->( DbSkip() )

	// Encerra a sessao para impressao do cabecalho quando for necessario a quebra
	If (cAlias)->AJK_RECURS <> cOldRecurso
		oReport:SkipLine()
		oTrf:Finish()
		oProjeto:Finish()
	EndIf
End

oProjeto:Finish()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx1 ºAutor  ³Totvs               º Data ³  21/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os perguntes do relatorio                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustSx1()
Local aHelpPor	:= {} 

aHelpPor := { "Codigo do recurso inicial do intervalo ", "a serem considerados na seleção dos ", "dados para o relatório" }
PutSx1( "PMR240", "01", "Recurso de?", "Recurso de?", "Recurso de?", "mv_ch1", "C", 15, 0, 0, "G", "", "AE8", "", "",;
		"mv_par01","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do recurso final do intervalo a ", "serem consideradas na seleção dos dados ", "para o relatório" }
PutSx1( "PMR240", "02", "Recurso ate?", "Recurso ate?", "Recurso ate?", "mv_ch2", "C", 15, 0, 0, "G", "", "AE8", "", "",;
		"mv_par02","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do projeto inicial do intervalo ", "a serem consideradas na seleção dos ", "dados para o relatório" }
PutSx1( "PMR240", "03", "Projeto de?", "Projeto de?", "Projeto de?", "mv_ch3", "C", 10, 0, 0, "G", "", "AF8", "", "",;
		"mv_par03","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do projeto final do intervalo a ", "serem consideradas na seleção dos dados ", "para o relatório" }
PutSx1( "PMR240", "04", "Projeto ate?", "Projeto ate?", "Projeto ate?", "mv_ch4", "C", 10, 0, 0, "G", "", "AF8", "", "",;
		"mv_par04","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Data inicial do intervalo das tarefas ", "previstas e os apontamentos de horas ", "dos recursos a serem consideradas na ", "seleção dos dados para o relatório" }
PutSx1( "PMR240", "05", "Data de?", "Data de?", "Data de?", "mv_ch5", "D", 08, 0, 0, "G", "", "", "", "",;
		"mv_par05","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Data final do intervalo das tarefas ", "previstas e os apontamentos de horas ", "dos recursos a serem consideradas na ", "seleção dos dados para o relatório" }
PutSx1( "PMR240", "06", "Data ate?", "Data ate?", "Data ate?", "mv_ch6", "D", 08, 0, 0, "G", "", "", "", "",;
		"mv_par06","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Analítico deve mostrar as tarefas que ", "foram selecionadas para o relatório. ", "No sintético deve ocultar as tarefas." }
PutSx1( "PMR240", "07", "Seleciona Status?", "Seleciona Status?", "Seleciona Status?", "mv_ch7", "N", 1, 0, 1, "C", "", "", "", "",;
		"mv_par07","Pendente","Pendente","Pendente","","Aprovados","Aprovados","Aprovados","Rejeitado","Rejeitado","Rejeitado","Todos","Todos","Todos","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

Return
