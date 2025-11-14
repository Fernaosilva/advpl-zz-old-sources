#include "protheus.ch"
#include "PMSR106.ch"
                 
Static nTotHDurac	:= 0
Static nHDurac		:= 0
Static nTotHQuant	:= 0
Static nHQuant		:= 0
Static nHApont		:= 0
Static cTpTrf		:= ""
Static cDescTp		:= ""

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMSR106   ³ Autor ³Totvs                  ³ Data ³18/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de Extrato de Recurso por Tipo de Tarefa.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSR106()
Private cRetSX1		:= ""

If PmsBlkInt() .OR. !FindFunction( "TRepInUse" )
	Return Nil
EndIf

// Este relatorio foi desenvolvido somente para release 4
AjustSx1()
PR106R4()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PR106R4   ³ Autor ³Totvs                  ³ Data ³14/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio de Extrado por Tipo de Tarefa.                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PR106R4()
Local aArea		:= GetArea()

Pergunte( "PMR106", .T. )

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
±±³Programa  ³ReportDef ³ Autor ³Totvs                  ³ Data ³14/06/2010³±±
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
oReport := TReport():New( 	"PMSR106", STR0002, "",;
							{ |oReport| ReportPrint( oReport ) },;
							STR0001 )

If MV_PAR08 == 1
	PR106Analitico( oReport )
Else
	PR106Sintetico( oReport )
EndIf

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PR106Sintetico³ Autor ³Totvs              ³ Data ³14/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PR106Sintetico( oReport )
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
TRCell():New(oProjeto,	"AFA_RECURS"	,"AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AFA_RECURS })
TRCell():New(oProjeto,	"AE8_DESCRI"	,"AE8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AE8_DESCRI })

oTipo := TRSection():New(oProjeto, STR0006, { "AFC" },/*aOrdem*/,.F.,.F.)
TRCell():New(oTipo,	"AF9_TIPPAR"	,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,			{|| cTpTrf })
TRCell():New(oTipo,	"AN4_DESCRI"	,"AN4",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,			{|| cDescTp })
TRCell():New(oTipo,	"nHrDur"		,"AF9", STR0010/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| nHDurac } ) 		//"Total Hrs Prev."
TRCell():New(oTipo,	"nHrApo"		,"AF9", STR0011/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| nHQuant } )			//"Total Hrs Apont."

oBrkEnd 	:= TRBreak():New( oProjeto, { || /*cArqTmp->(Eof())*/	}, OemToAnsi( STR0008 ) ) //"T O T A L  G E R A L  ==> "
oTotGer 	:= TRFunction():New( oTipo:Cell( "nHrDur" ),, "ONPRINT", oBrkEnd, /*Titulo*/, PesqPict( "AF9", "AF9_HDURAC" ), { || nTotHDurac },.F.,.F.,.F., oTrf )
oTotGer2 	:= TRFunction():New( oTipo:Cell( "nHrApo" ),, "ONPRINT", oBrkEnd, /*Titulo*/, PesqPict( "AFU", "AFU_HQUANT" ), { || nTotHQuant },.F.,.F.,.F., oTrf )

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PR106Analitico³ Autor ³Totvs              ³ Data ³14/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PR106Analitico( oReport )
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
TRCell():New(oProjeto,	"AFA_RECURS"	,"AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AFA_RECURS })
TRCell():New(oProjeto,	"AE8_DESCRI"	,"AE8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AE8_DESCRI })

oTipo := TRSection():New(oProjeto, STR0006, { "AFC" },/*aOrdem*/,.F.,.F.)
TRCell():New(oTipo,	"AF9_TIPPAR"	,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AF9_TIPPAR })
TRCell():New(oTipo,	"AN4_DESCRI"	,"AN4",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AN4_DESCRI })

oTrf := TRSection():New(oProjeto, STR0005, { "AFC" },/*aOrdem*/,.F.,.F.)
TRCell():New(oTrf,	"AF9_PROJET"	,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AF9_PROJET })
TRCell():New(oTrf,	"AF8_DESCRI"	,"AF8",/*Titulo*/,/*Picture*/,40/*Tamanho*/,/*lPixel*/,	{|| AF8_DESCRI })
TRCell():New(oTrf,	"AF9_EDTPAI"	,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AF9_EDTPAI })
TRCell():New(oTrf,	"AF9_TAREFA"	,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AF9_TAREFA })
TRCell():New(oTrf,	"AF9_DESCRI"	,"AF9",/*Titulo*/,/*Picture*/,40/*Tamanho*/,/*lPixel*/,	{|| AF9_DESCRI })
TRCell():New(oTrf,	"AF9_TIPPAR"	,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AF9_TIPPAR })
TRCell():New(oTrf,	"AF9_HDURAC"	,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| AF9_HDURAC })
TRCell():New(oTrf,	"AFU_HQUANT"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	{|| nHApont })
oTrf:Cell("AF9_PROJET"):SetLineBreak()
oTrf:Cell("AF8_DESCRI"):SetLineBreak()

oBrkTipo := TRBreak():New( oTipo, { || /*cArqTmp->(Eof())*/	}, OemToAnsi( STR0007 ) ) //"Total do Tipo de Tarefa ==>"
oTotTipo := TRFunction():New( oTrf:Cell( "AF9_HDURAC" ),, "ONPRINT", oBrkTipo, /*Titulo*/, PesqPict( "AF9", "AF9_HDURAC" ), { || nHDurac },.F.,.F.,.F., oTrf )
oTotTipo2:= TRFunction():New( oTrf:Cell( "AFU_HQUANT" ),, "ONPRINT", oBrkTipo, /*Titulo*/, PesqPict( "AFU", "AFU_HQUANT" ), { || nHQuant },.F.,.F.,.F., oTrf )

oBrkEnd 	:= TRBreak():New( oProjeto, { || /*cArqTmp->(Eof())*/	}, OemToAnsi( STR0008 ) ) //"Total no Projeto ==> "
oTotGer 	:= TRFunction():New( oTrf:Cell( "AF9_HDURAC" ),, "ONPRINT", oBrkEnd, /*Titulo*/, PesqPict( "AF9", "AF9_HDURAC" ),	{ || nTotHDurac },.F.,.F.,.F., oTrf )
oTotGer2 	:= TRFunction():New( oTrf:Cell( "AFU_HQUANT" ),, "ONPRINT", oBrkEnd, /*Titulo*/, PesqPict( "AFU", "AFU_HQUANT" ),	{ || nTotHQuant },.F.,.F.,.F., oTrf )
Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Totvs                 ³ Data ³14/06/2010³±±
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
Local aFilTrf		:= PMSSplit( MV_PAR05, ";" )
Local aQuadro		:= {}
Local cQry			:= ""
Local cRecurso		:= ""
Local cOldRec    	:= ""
Local cTipo			:= ""
Local cOldTipo		:= ""
Local nInc			:= 0
Local cAlias	 	:= GetNextAlias()
Local oProjeto  	:= oReport:Section( 1 )
Local oTipo	  		:= oReport:Section( 1 ):Section( 1 )
Local oTrf		  	:= oReport:Section( 1 ):Section( 2 )

// Monta a query para emissao do relatorio
cQry += "SELECT AF9.AF9_PROJET, AF8.AF8_DESCRI, AF8.AF8_REVISA, AF9.AF9_EDTPAI, AF9.AF9_TAREFA, AF9.AF9_DESCRI, AF9.AF9_TIPPAR, AF9.AF9_HDURAC, AFA.AFA_RECURS,AN4.AN4_DESCRI, AE8.AE8_DESCRI "
cQry += "FROM " + RetSqlName( "AF8" ) + " AF8 "
cQry += "LEFT JOIN " + RetSqlName( "AFA" ) + " AFA ON AFA_PROJET = AF8_PROJET AND AFA_REVISA = AF8_REVISA "
cQry += "LEFT JOIN " + RetSqlName( "AF9" ) + " AF9 ON AF9_PROJET = AF8_PROJET AND AF9_REVISA = AF8_REVISA AND AF9_TAREFA = AFA_TAREFA "
cQry += "LEFT JOIN " + RetSqlName( "AN4" ) + " AN4 ON AN4_TIPO = AF9_TIPPAR "
cQry += "LEFT JOIN " + RetSqlName( "AE8" ) + " AE8 ON AE8_RECURS = AFA_RECURS "
cQry += "WHERE "
cQry += "AF8.D_E_L_E_T_ = '' "
cQry += "AND AFA.D_E_L_E_T_ = '' "
cQry += "AND AF9.D_E_L_E_T_ = '' "
cQry += "AND AN4.D_E_L_E_T_ = '' "
cQry += "AND AFA.AFA_RECURS <> '' "
cQry += "AND AFA.AFA_REVISA = AF8.AF8_REVISA "
cQry += "AND AF9.AF9_TIPPAR <> '' "

cQry += "AND AFA.AFA_RECURS >= '" + MV_PAR01 + "' "
cQry += "AND AFA.AFA_RECURS <= '" + MV_PAR02 + "' "
cQry += "AND AF9.AF9_PROJET >= '" + MV_PAR03 + "' "
cQry += "AND AF9.AF9_PROJET <= '" + MV_PAR04 + "' "
cQry += "AND AF9.AF9_START  >= '" + DtoS( MV_PAR06 ) + "' "
cQry += "AND AF9.AF9_START  <= '" + DtoS( MV_PAR07 ) + "' "
cQry += "AND AF9.AF9_FILIAL = '" + xFilial( "AF9" ) + "' "
cQry += "AND AF8.AF8_FILIAL = '" + xFilial( "AF8" ) + "' "
cQry += "AND AN4.AN4_FILIAL = '" + xFilial( "AN4" ) + "' "
cQry += "AND AFA.AFA_FILIAL = '" + xFilial( "AFA" ) + "' "
cQry += "AND AE8.AE8_FILIAL = '" + xFilial( "AE8" ) + "' "

// Filtra o tipo de tarefa conforme selecao no MarkBrow
If !Empty( MV_PAR05 )
	cQry += "AND AF9.AF9_TIPPAR IN ( "
	For nInc := 1 To Len( aFilTrf )
		cQry += "'" + aFilTrf[nInc] + " '"

		If nInc < Len( aFilTrf )
			cQry += ", "
		EndIf
	Next

	cQry += " ) "
EndIf

cQry += "ORDER BY AFA_RECURS, AF9_TIPPAR, AF8_REVISA, AF9_TAREFA "
cQry := ChangeQuery( cQry )
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQry ), cAlias, .T., .T. )

oReport:SetMeter( (cAlias)->( LastRec() ) )

// Zera os totalizadores
nHDurac		:= 0
nHQuant		:= 0
nTotHDurac	:= 0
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

	// Controla a quebra
	cRecurso := (cAlias)->AFA_RECURS
	If cRecurso <> cOldRec
		oProjeto:Init()
		oProjeto:PrintLine()

		cOldRec := cRecurso
		nTotHDurac	:= 0
		nTotHQuant	:= 0
	EndIf

	// Imprime as tarefas
	If MV_PAR08 == 1
		cTipo := (cAlias)->AF9_TIPPAR
		If cTipo <> cOldTipo
			oTipo:Init()
			oTipo:PrintLine()

			cOldTipo	:= cTipo
			nHDurac		:= 0
			nHQuant		:= 0
		EndIf

		// Localiza a quantidade de horas apontadas na tarefa
		nHApont		:= getApont( (cAlias)->AF9_PROJET, (cAlias)->AF8_REVISA, (cAlias)->AF9_TAREFA, (cAlias)->AFA_RECURS )
		nHQuant		+= nHApont
		nTotHQuant	+= nHApont

		// Atualiza o quadro resumo que sera impresso no final do relatorio
		nPos := aScan( aQuadro, { |x| x[1] == (cAlias)->AF9_TIPPAR } )
		If nPos > 0
			aQuadro[nPos][3] += 1
			aQuadro[nPos][4] += (cAlias)->AF9_HDURAC
			aQuadro[nPos][5] := nHQuant
		Else
			aAdd( aQuadro, { (cAlias)->AF9_TIPPAR, (cAlias)->AN4_DESCRI, 1, (cAlias)->AF9_HDURAC, nHQuant } )
		EndIf

		oTrf:Init()
		oTrf:PrintLine()

		nHDurac 	+= (cAlias)->AF9_HDURAC
		nTotHDurac	+= (cAlias)->AF9_HDURAC
		(cAlias)->( DbSkip() )
	
		// Encerra a sessao para impressao do cabecalho quando for necessario a quebra
		If (cAlias)->AF9_TIPPAR <> cOldTipo .OR. (cAlias)->AF9_PROJET <> cOldProjeto
			oReport:SkipLine()
			oTipo:Finish()
			oTrf:Finish()
		EndIf

		If (cAlias)->AFA_RECURS <> cOldRec
			oReport:SkipLine()
			oProjeto:Finish()
		EndIf
	Else
		nHDurac 	+= (cAlias)->AF9_HDURAC
		nTotHDurac	+= (cAlias)->AF9_HDURAC

		// Localiza a quantidade de horas apontadas na tarefa
		nHApont		:= getApont( (cAlias)->AF9_PROJET, (cAlias)->AF8_REVISA, (cAlias)->AF9_TAREFA, (cAlias)->AFA_RECURS )
		nHQuant		+= nHApont
		nTotHQuant	+= nHApont

		// Atualiza o quadro resumo que sera impresso no final do relatorio
		nPos := aScan( aQuadro, { |x| x[1] == (cAlias)->AF9_TIPPAR } )
		If nPos > 0
			aQuadro[nPos][3] += 1
			aQuadro[nPos][4] += (cAlias)->AF9_HDURAC
			aQuadro[nPos][5] := nHQuant
		Else
			aAdd( aQuadro, { (cAlias)->AF9_TIPPAR, (cAlias)->AN4_DESCRI, 1, (cAlias)->AF9_HDURAC, nHQuant } )
		EndIf

		cTipo := (cAlias)->AF9_TIPPAR
		If cTipo <> cOldTipo
			oTipo:Init()
			cOldTipo	:= cTipo
		EndIf

		// Armazena o tipo de variavel para impressao
		cTpTrf	:= (cAlias)->AF9_TIPPAR
		cDescTp	:= (cAlias)->AN4_DESCRI

		(cAlias)->( DbSkip() )

		// Encerra a sessao para impressao do cabecalho quando for necessario a quebra
		If (cAlias)->AF9_TIPPAR <> cOldTipo .OR. (cAlias)->AF9_PROJET <> cOldProjeto .OR. (cAlias)->( Eof() )
			oReport:SkipLine()

			oTipo:PrintLine()
			oTipo:Finish()

			nHDurac		:= 0
			nHQuant		:= 0
		EndIf

		If (cAlias)->AFA_RECURS <> cOldRec
			oReport:SkipLine()
			oProjeto:Finish()
		EndIf
	EndIf
End

oProjeto:Finish()

If !Empty( aquadro )
	PR106Quadro( oReport, aQuadro )
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PR106Quadro³ Autor ³Totvs                 ³ Data ³15/06/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para impressao do quadro resumo.                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
rßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PR106Quadro( oReport, aQuadro )
Local nInc		:= 1
Local nTotCol1	:= 0
Local nTotCol2	:= 0
Local oQuadro
Local oTipo
Local oDesc
Local oQtde
Local oHDur
Local oHApo
Local oBreak
Local oTotDur
Local oTotApo

oQuadro	:= TRSection():New( oReport, STR0009, { "AF9" },/*aOrdem*/,.F.,.F.) // "Quadro Resumo"
oTipo	:= TRCell():New( oQuadro,	"AF9_TIPPAR"	,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	/*{|| AF9_TIPPAR }*/ )
oDesc	:= TRCell():New( oQuadro,	"AN4_DESCRI"	,"AN4",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	/*{|| AN4_DESCRI }*/ )
oQtde	:= TRCell():New( oQuadro,	"AF9_QUANT"		,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	/*{|| AF9_HDURAC }*/ )
oHDur	:= TRCell():New( oQuadro,	"nHrDur"		,"AF9", STR0010/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	/*{|| AF9_HDURAC }*/ ) //"Total Hrs Prev."
oHApo	:= TRCell():New( oQuadro,	"nHrApo"		,"AF9", STR0011/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,	/*{|| AF9_HDURAC }*/ ) //"Total Hrs Apont."

oBreak	:= TRBreak():New( oQuadro, { || /*cArqTmp->(Eof())*/	}, OemToAnsi( STR0012 ) ) //"Total"
oTotDur	:= TRFunction():New( oQuadro:Cell( "nHrDur" ),, "ONPRINT", oBreak, /*Titulo*/, PesqPict( "AF9", "AF9_HDURAC" ), { || nTotCol1 },.F.,.F.,.F., oQuadro )
oTotApo	:= TRFunction():New( oQuadro:Cell( "nHrApo" ),, "ONPRINT", oBreak, /*Titulo*/, PesqPict( "AF9", "AF9_HDURAC" ), { || nTotCol2 },.F.,.F.,.F., oQuadro )

// Inicia a impressao do quadro resumo
oReport:SkipLine()
oReport:PrintText( Upper( STR0009 ) ) // "Quadro Resumo"
oQuadro:Init()
For nInc := 1 To Len( aQuadro )
	oTipo:setBlock( { || aQuadro[nInc][1] } )
	oDesc:setBlock( { || aQuadro[nInc][2] } )
	oQtde:setBlock( { || aQuadro[nInc][3] } )
	oHDur:setBlock( { || aQuadro[nInc][4] } )
	oHApo:setBlock( { || aQuadro[nInc][5] } )

	nTotCol1	+= aQuadro[nInc][4]
	nTotCol2	+= aQuadro[nInc][5]

	oQuadro:PrintLine()	
Next

oQuadro:Finish()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx1 ºAutor  ³Totvs               º Data ³  14/06/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os perguntes do relatorio                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustSx1()
Local aHelpPor	:= {} 

aHelpPor := { "Codigo do recurso inicial do intervalo ", "a serem considerados na seleção dos ", "dados para o relatório" }
PutSx1( "PMR106", "01", "Recurso de?", "Recurso de?", "Recurso de?", "mv_ch1", "C", 15, 0, 0, "G", "", "AE8", "", "",;
		"mv_par01","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do recurso final do intervalo a ", "serem consideradas na seleção dos dados ", "para o relatório" }
PutSx1( "PMR106", "02", "Recurso ate?", "Recurso ate?", "Recurso ate?", "mv_ch2", "C", 15, 0, 0, "G", "", "AE8", "", "",;
		"mv_par02","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do projeto inicial do intervalo ", "a serem consideradas na seleção dos ", "dados para o relatório" }
PutSx1( "PMR106", "03", "Projeto de?", "Projeto de?", "Projeto de?", "mv_ch3", "C", 10, 0, 0, "G", "", "AF8", "", "",;
		"mv_par03","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Código do projeto final do intervalo a ", "serem consideradas na seleção dos dados ", "para o relatório" }
PutSx1( "PMR106", "04", "Projeto ate?", "Projeto ate?", "Projeto ate?", "mv_ch4", "C", 10, 0, 0, "G", "", "AF8", "", "",;
		"mv_par04","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Se deseja selecionar os códigos do Tipo ", "de Tarefa a serem considerados na ", "seleção dos dados para o relatório." }
PutSx1( "PMR106", "05", "Tipo de Tarefa?", "Tipo de Tarefa?", "Tipo de Tarefa?", "mv_ch5", "C", 99, 0, 0, "G", "", "AN4SL", "", "",;
		"mv_par05","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Data inicial do intervalo das tarefas ", "previstas e os apontamentos de horas ", "dos recursos a serem consideradas na ", "seleção dos dados para o relatório" }
PutSx1( "PMR106", "06", "Data de?", "Data de?", "Data de?", "mv_ch6", "D", 08, 0, 0, "G", "", "", "", "",;
		"mv_par06","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Data final do intervalo das tarefas ", "previstas e os apontamentos de horas ", "dos recursos a serem consideradas na ", "seleção dos dados para o relatório" }
PutSx1( "PMR106", "07", "Data ate?", "Data ate?", "Data ate?", "mv_ch7", "D", 08, 0, 0, "G", "", "", "", "",;
		"mv_par07","","","","","","","","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

aHelpPor := { "Analítico deve mostrar as tarefas que ", "foram selecionadas para o relatório. ", "No sintético deve ocultar as tarefas." }
PutSx1( "PMR106", "08", "Formato?", "Formato?", "Formato?", "mv_ch8", "N", 1, 0, 1, "C", "", "", "", "",;
		"mv_par08","Analitico","Analitico","Analitico","1","Sintetico","Sintetico","Sintetico","","","","","","","","","",aHelpPor/*help portugues*/,aHelpPor/*help ingles*/,aHelpPor/*help espanhol*/)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PMSSplit     ³ Autor ³ Totvs                 ³ Data ³ 14/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Quebra uma string com caractere separador em array             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Siga                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PMSSplit( cCode, cSep )
	Local nAt := At(cSep, cCode)
	Local aSplit := {}

	While nAt > 0
		Aadd(aSplit, Left(cCode, nAt - 1))
		cCode := Substr(cCode, nAt + Len(cSep))
		nAt := At(cSep, cCode)
	End
		
	Aadd(aSplit, cCode)
Return aSplit

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ getApont     ³ Autor ³ Totvs                 ³ Data ³ 15/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a quantidade de horas apontadas em determinada tarefa  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function getApont( cProjeto, cRevisa, cTarefa, cRecurso )
Local nRet := 0

AFU->( DbSetOrder( 1 ) )
AFU->( DbSeek( xFilial( "AFU" ) + "1" + cProjeto + cRevisa + cTarefa + cRecurso ) )
While AFU->( !Eof() ) .AND. AFU->( AFU_FILIAL + AFU_CTRRVS + AFU_PROJET + AFU_REVISA + AFU_TAREFA + AFU_RECURS ) ==;
									 xFilial( "AFU" ) + "1" + cProjeto + cRevisa + cTarefa + cRecurso
	nRet += AFU->AFU_HQUANT

	AFU->( DbSkip() )
End

Return nRet
