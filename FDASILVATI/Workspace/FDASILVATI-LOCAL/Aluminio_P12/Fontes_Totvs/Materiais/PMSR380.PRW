#include "protheus.ch"
#include "pmsr380.ch"

Function PMSR380()
Private cArqTmp

If PMSBLKINT()
	Return Nil
EndIf

AjustaSX1()

PMSR380R4()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSR380R4 ºAutor  ³ Marcelo Akama      º Data ³  17/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Previsto X Realizado de Recursos do Projeto                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PMSR380R4()
Local aArea := GetArea()
Local oReport

dbSelectArea("AF8")
dbSetOrder(1)
dbSeek(xFilial("AF8"))

cArqTmp := CriaTrb()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef()
oReport:PrintDialog()

dbSelectArea("cArqTmp")
dbCloseArea()

If Select("cArqTmp") == 0
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIf	

RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Marcelo Akama       º Data ³  17/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()
Local cPerg		:= "PMR380"
Local cDesc1	:= STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2	:= STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3	:= STR0003 //"Previsto X Realizado de Recursos do Projeto"

Local oReport
Local oApont_AFU
Local oRecurso
Local oApontamentoR
Local oProjeto
Local oApontamentoP
Local oEquipe
Local oApontamentoE
Local aOrdem  := {}

Local aCfg:={;
				{ Titulo("AFU_DATA"  ),                        ,                         },;	// Data
				{ Titulo("AE8_RECURS"), X3Picture("AE8_RECURS"), TamSX3("AE8_RECURS")[1] },;	// Cod Recurso
				{ Titulo("AE8_DESCRI"), X3Picture("AE8_DESCRI"), TamSX3("AE8_DESCRI")[1] },;	// Nome Recurso
				{ Titulo("AED_EQUIP" ), X3Picture("AED_EQUIP" ), TamSX3("AED_EQUIP" )[1] },;	// Cod Equipe
				{ Titulo("AED_DESCRI"), X3Picture("AED_DESCRI"), TamSX3("AED_DESCRI")[1] },;	// Descr. Equipe
				{ Titulo("AF8_PROJET"), X3Picture("AF8_PROJET"), TamSX3("AF8_PROJET")[1] },;	// Cod Projeto
				{ Titulo("AF8_DESCRI"), X3Picture("AF8_DESCRI"), TamSX3("AF8_DESCRI")[1] },;	// Titulo do projeto
				{ Titulo("AF9_TAREFA"), X3Picture("AF9_TAREFA"), TamSX3("AF9_TAREFA")[1] },;	// Tarefa
				{ Titulo("AF9_DESCRI"), X3Picture("AF9_DESCRI"), TamSX3("AF9_DESCRI")[1] },;	// Descr Tarefa
				{ STR0014             , X3Picture("AFU_HQUANT"), TamSX3("AFU_HQUANT")[1] },;	// Horas Prevista
				{ STR0015             , X3Picture("AFU_CUSTO1"), TamSX3("AFU_CUSTO1")[1] },;	// Custo Previsto
				{ STR0016             , X3Picture("AFU_HQUANT"), TamSX3("AFU_HQUANT")[1] },;	// Horas Realizadas
				{ STR0017             , X3Picture("AFU_CUSTO1"), TamSX3("AFU_CUSTO1")[1] };		// Custo Realizado
			}


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport := TReport():New("PMSR380",STR0003, cPerg, ;
			{|oReport| ReportPrint(oReport)},;
			cDesc1+CRLF+cDesc2+CRLF+cDesc3 )
//STR0003 "Previsto X Realizado de Recursos do Projeto"

Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto de  ?                                               ³
//³ MV_PAR02 : Projeto ate ?                                               ³
//³ MV_PAR03 : Recurso de  ?                                               ³
//³ MV_PAR04 : Recurso ate ?                                               ³
//³ MV_PAR05 : Data de     ?                                               ³
//³ MV_PAR06 : Data ate    ?                                               ³
//³ MV_PAR07 : Quebra      ?  1 - Por Recurso / 2 - Por Projeto /          ³
//                                              3 - Por Equipe             ³
//³ MV_PAR08 : Equipe de   ?                                               ³
//³ MV_PAR09 : Equipe ate  ?                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport:SetLandscape()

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

oRecurso := TRSection():New(oReport, STR0004, {"cArqTmp"}, aOrdem /*{}*/, .F., .F.)
TRCell():New(oRecurso,	"RECURSO"		,"cArqTmp",aCfg[ 2,1],aCfg[ 2,2],aCfg[ 2,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oRecurso,	"NOME"			,"cArqTmp",aCfg[ 3,1],aCfg[ 3,2],aCfg[ 3,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oRecurso,	"EQUIPE"		,"cArqTmp",aCfg[ 4,1],aCfg[ 4,2],aCfg[ 4,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)

oRecurso:SetLineStyle()

oApontamentoR := TRSection():New(oRecurso, STR0013, {"cArqTmp"}, /*{aOrdem}*/, .F., .F.) //"Previsto X Realizado"
TRCell():New(oApontamentoR,	"DT"			,"cArqTmp",aCfg[ 1,1],          ,          ,/*lPixel*/,{|| DTOC(("cArqTmp")->DT) })
TRCell():New(oApontamentoR,	"PROJETO"		,"cArqTmp",aCfg[ 6,1],aCfg[ 6,2],aCfg[ 6,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"DSCPROJ"		,"cArqTmp",aCfg[ 7,1],aCfg[ 7,2],aCfg[ 7,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"TAREFA"		,"cArqTmp",aCfg[ 8,1],aCfg[ 8,2],aCfg[ 8,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"DSCTAREFA"		,"cArqTmp",aCfg[ 9,1],aCfg[ 9,2],aCfg[ 9,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"EQUIPE"		,"cArqTmp",aCfg[ 4,1],aCfg[ 4,2],aCfg[ 4,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"DSCEQUIPE"		,"cArqTmp",aCfg[ 5,1],aCfg[ 5,2],aCfg[ 5,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"HORAPREV"		,"cArqTmp",aCfg[10,1],aCfg[10,2],aCfg[10,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"CUSTPREV"		,"cArqTmp",aCfg[11,1],aCfg[11,2],aCfg[11,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"HORAREAL"		,"cArqTmp",aCfg[12,1],aCfg[12,2],aCfg[12,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"CUSTREAL"		,"cArqTmp",aCfg[13,1],aCfg[13,2],aCfg[13,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)


oApontamentoR:Cell("PROJETO"):SetLineBreak()
oApontamentoR:Cell("TAREFA"):SetLineBreak()
oApontamentoR:Cell("EQUIPE"):SetLineBreak()

oProjeto := TRSection():New(oReport, STR0005, {"cArqTmp"}, aOrdem /*{}*/, .F., .F.)
TRCell():New(oProjeto,	"PROJETO"		,"cArqTmp",aCfg[ 6,1],aCfg[ 6,2],aCfg[ 6,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"DSCPROJ"		,"cArqTmp",aCfg[ 7,1],aCfg[ 7,2],aCfg[ 7,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
oProjeto:SetLineStyle()

oApontamentoP := TRSection():New(oProjeto, STR0013, {"cArqTmp"}, /*{aOrdem}*/, .F., .F.) //"Previsto X Realizado"
TRCell():New(oApontamentoP,	"DT"			,"cArqTmp",aCfg[ 1,1],aCfg[ 1,2],aCfg[ 1,3],/*lPixel*/,{|| DTOC(("cArqTmp")->DT) })
TRCell():New(oApontamentoP,	"TAREFA"		,"cArqTmp",aCfg[ 8,1],aCfg[ 8,2],aCfg[ 8,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"DSCTAREFA"		,"cArqTmp",aCfg[ 9,1],aCfg[ 9,2],aCfg[ 9,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"RECURSO"		,"cArqTmp",aCfg[ 2,1],aCfg[ 2,2],aCfg[ 2,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"NOME"			,"cArqTmp",aCfg[ 3,1],aCfg[ 3,2],aCfg[ 3,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"EQUIPE"		,"cArqTmp",aCfg[ 4,1],aCfg[ 4,2],aCfg[ 4,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"DSCEQUIPE"		,"cArqTmp",aCfg[ 5,1],aCfg[ 5,2],aCfg[ 5,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"HORAPREV"		,"cArqTmp",aCfg[10,1],aCfg[10,2],aCfg[10,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"CUSTPREV"		,"cArqTmp",aCfg[11,1],aCfg[11,2],aCfg[11,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"HORAREAL"		,"cArqTmp",aCfg[12,1],aCfg[12,2],aCfg[12,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"CUSTREAL"		,"cArqTmp",aCfg[13,1],aCfg[13,2],aCfg[13,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)

oApontamentoP:Cell("TAREFA"):SetLineBreak()
oApontamentoP:Cell("EQUIPE"):SetLineBreak()
oApontamentoP:Cell("RECURSO"):SetLineBreak()

oEquipe := TRSection():New(oReport, STR0006, {"cArqTmp"}, /*{aOrdem}*/, .F., .F.)
TRCell():New(oEquipe,	"EQUIPE"		,"cArqTmp",aCfg[ 4,1],aCfg[ 4,2],aCfg[ 4,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEquipe,	"DSCEQUIPE"		,"cArqTmp",aCfg[ 5,1],aCfg[ 5,2],aCfg[ 5,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
oEquipe:SetLineStyle()

oApontamentoE := TRSection():New(oEquipe, STR0013, {"cArqTmp"}, /*{aOrdem}*/, .F., .F.) //"Previsto X Realizado"
TRCell():New(oApontamentoE,	"DT"			,"cArqTmp",aCfg[ 1,1],aCfg[ 1,2],aCfg[ 1,3],/*lPixel*/,{|| DTOC(("cArqTmp")->DT) })
TRCell():New(oApontamentoE,	"PROJETO"		,"cArqTmp",aCfg[ 6,1],aCfg[ 6,2],aCfg[ 6,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"DSCPROJ"		,"cArqTmp",aCfg[ 7,1],aCfg[ 7,2],aCfg[ 7,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"TAREFA"		,"cArqTmp",aCfg[ 8,1],aCfg[ 8,2],aCfg[ 8,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"DSCTAREFA"		,"cArqTmp",aCfg[ 9,1],aCfg[ 9,2],aCfg[ 9,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"RECURSO"		,"cArqTmp",aCfg[ 2,1],aCfg[ 2,2],aCfg[ 2,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"NOME"			,"cArqTmp",aCfg[ 3,1],aCfg[ 3,2],aCfg[ 3,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"HORAPREV"		,"cArqTmp",aCfg[10,1],aCfg[10,2],aCfg[10,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"CUSTPREV"		,"cArqTmp",aCfg[11,1],aCfg[11,2],aCfg[11,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"HORAREAL"		,"cArqTmp",aCfg[12,1],aCfg[12,2],aCfg[12,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"CUSTREAL"		,"cArqTmp",aCfg[13,1],aCfg[13,2],aCfg[13,3],/*lPixel*/,/*{|| bloco-de-impressao }*/)

oApontamentoE:Cell("PROJETO"):SetLineBreak()
oApontamentoE:Cell("TAREFA"):SetLineBreak()
oApontamentoE:Cell("RECURSO"):SetLineBreak()


Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³Marcelo Akama     º Data ³  17/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local aArea		:= GetArea()

Private oProcess := NIL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oProcess := MsNewProcess():New( {|lEnd| FillTrb(cArqTmp, lEnd, oProcess)} , STR0018 )	// "Criando Arquivo Temporario..."
oProcess:Activate()

dbSelectArea("cArqTmp")
dbSetOrder(1)
dbGoTop()

Do Case
	Case mv_par07 == 1
		Pmr380_Rec(oReport)
	Case mv_par07 == 2
		Pmr380_Prj(oReport)
	Case mv_par07 == 3
		Pmr380_Eqp(oReport)
End Case

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pmr380_Rec  ºAutor  ³Marcelo Akama     º Data ³  17/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pmr380_Rec(oReport)
Local oRecurso 		:= oReport:Section(1)
Local oApontamento 	:= oReport:Section(1):Section(1)
Local oTotCustP, oTotHoraP, oTotCustR, oTotHoraR

("cArqTmp")->(dbGoTop())

If !("cArqTmp")->(EoF())

	oReport:SetMeter(("cArqTmp")->(RecCount()))
	
	oApontamento:SetParentFilter({|cParam| ("cArqTmp")->(RECURSO+TAREFA) == cParam  },{|| ("cArqTmp")->(RECURSO+TAREFA)})

	oApontamento:SetLinesBefore(0)
	oApontamento:SetHeaderPage()
	
	oTotHoraP := TRFunction():New(oApontamento:Cell("HORAPREV"),"NSUMHORAP"  ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotCustP := TRFunction():New(oApontamento:Cell("CUSTPREV"),"NSUMCUSTOP" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotHoraR := TRFunction():New(oApontamento:Cell("HORAREAL"),"NSUMHORAR"  ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotCustR := TRFunction():New(oApontamento:Cell("CUSTREAL"),"NSUMCUSTOR" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

	oApontamento:SetTotalInLine(.F.)
	oReport:SetTotalInLine(.F.)

	oApontamento:SetTotalText(STR0007) //"TOTAIS DO RECURSO "
	oReport:SetTotalText(STR0008) //"TOTAL GERAL DOS RECURSOS "

	oRecurso:Print()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pmr380_Prj  ºAutor  ³Marcelo Akama     º Data ³  17/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pmr380_Prj(oReport)
Local oRecurso     := oReport:Section(2)
Local oApontamento := oReport:Section(2):Section(1)
Local oTotCustP, oTotHoraP, oTotCustR, oTotHoraR

("cArqTmp")->(dbGoTop())

If !("cArqTmp")->(EoF())

	oReport:SetMeter(("cArqTmp")->(RecCount()))
	
	oApontamento:SetParentFilter({|cParam| ("cArqTmp")->(PROJETO+REVISAO+TAREFA+RECURSO) == cParam  },{|| ("cArqTmp")->(PROJETO+REVISAO+TAREFA+RECURSO) })

	oApontamento:SetLinesBefore(0)
	oApontamento:SetHeaderPage()
	
	oTotHoraP := TRFunction():New(oApontamento:Cell("HORAPREV"),"NSUMHORAP"  ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotCustP := TRFunction():New(oApontamento:Cell("CUSTPREV"),"NSUMCUSTOP" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotHoraR := TRFunction():New(oApontamento:Cell("HORAREAL"),"NSUMHORAR"  ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotCustR := TRFunction():New(oApontamento:Cell("CUSTREAL"),"NSUMCUSTOR" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

	oApontamento:SetTotalInLine(.F.)
	oReport:SetTotalInLine(.F.)

	oApontamento:SetTotalText(STR0007) //"TOTAIS DO RECURSO "
	oReport:SetTotalText(STR0010) //"TOTAL GERAL DOS PROJETOS "

	oRecurso:Print()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pmr380_Eqp  ºAutor  ³Marcelo Akama     º Data ³  17/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pmr380_Eqp(oReport)
Local oRecurso 		:= oReport:Section(3)
Local oApontamento 	:= oReport:Section(3):Section(1)
Local oTotCustP, oTotHoraP, oTotCustR, oTotHoraR

("cArqTmp")->(dbGoTop())

If !("cArqTmp")->(EoF())

	oReport:SetMeter(("cArqTmp")->(RecCount()))
	
oApontamento:SetParentFilter({|cParam| ("cArqTmp")->EQUIPE == cParam  },{|| ("cArqTmp")->EQUIPE })

	oApontamento:SetLinesBefore(0)
	oApontamento:SetHeaderPage()
	
	oTotHoraP := TRFunction():New(oApontamento:Cell("HORAPREV"),"NSUMHORAP"  ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotCustP := TRFunction():New(oApontamento:Cell("CUSTPREV"),"NSUMCUSTOP" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotHoraR := TRFunction():New(oApontamento:Cell("HORAREAL"),"NSUMHORAR"  ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotCustR := TRFunction():New(oApontamento:Cell("CUSTREAL"),"NSUMCUSTOR" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

	oApontamento:SetTotalInLine(.F.)
	oReport:SetTotalInLine(.F.)

	oApontamento:SetTotalText(STR0011) //"TOTAIS DA EQUIPE "
	oReport:SetTotalText(STR0012) //"TOTAL GERAL DAS EQUIPES "
	oReport:SetTotalInLine(.F.)

	oRecurso:Print()
EndIf

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SeekCusto1  ºAutor  ³Reynaldo Miyashitaº Data ³  25/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca o custo do apontamento do recurso, caso o tipo de     º±±
±±º          ³ apontamento seja por custo médio. Pois deve procurar a     º±±
±±º          ³ movimentacao interna gerada pelo apontamento.              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SeekCusto1(cCodTipoReal,cCodProduto ,cLocal ,cNumSeq ,nCusto)
Local aAreaSD3 := SD3->(GetArea())

DEFAULT nCusto := 0

	If cCodTipoReal == "1" // Custo real por custo medio, ou seja a movimentacao interna
		dbSelectArea("SD3")
		dbSetOrder(3)
		If dbSeek(xFilial("SD3")+cCodProduto+cLocal+cNumSeq)
			nCusto := SD3->D3_CUSTO1
		EndIf
	EndIf
	
RestArea(aAreaSD3)
Return nCusto


Static Function Titulo(cField)
Local cRet:=''
Local aArea:=GetArea()

dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek(cField)
	cRet:=X3Titulo()
EndIf

RestArea(aArea)
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CriaTrb   ³ Autor ³ Marcelo Akama         ³ Data ³ 18/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Cria Arquivo Temporario para imprimir o Relatorio           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³CriaTrb()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³Nome do arquivo temporario                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaTrb()
			
Local aTamCusto	:= TamSX3("AFU_CUSTO1")
Local aTamHoras	:= TamSX3("AFU_HQUANT")
Local aTamRecur	:= TamSX3("AE8_RECURS")
Local aTamProje	:= TamSX3("AF8_PROJET")
Local aTamRevis	:= TamSX3("AF8_REVISA")
Local aTamTaref	:= TamSX3("AF9_TAREFA")
Local aTamEquip	:= TamSX3("AED_EQUIP")
Local aCampos

aCampos	:=	{;
				{ "DT"			, "D",            8,            0},;	// Data
				{ "RECURSO"		, "C", aTamRecur[1],            0},;	// Cod Recurso
				{ "NOME"		, "C",           30,            0},;	// Nome Recurso
				{ "EQUIPE"		, "C", aTamEquip[1],            0},;	// Cod Equipe
				{ "DSCEQUIPE"	, "C",           30,            0},;	// Descr. Equipe
				{ "PROJETO"		, "C", aTamProje[1],            0},;	// Cod Projeto
				{ "REVISAO"		, "C", aTamRevis[1],            0},;	// Revisao Projeto
				{ "DSCPROJ"		, "C",           90,            0},;	// Titulo do projeto
				{ "TAREFA"		, "C", aTamTaref[1],            0},;	// Tarefa
				{ "DSCTAREFA"	, "C",           90,            0},;	// Descr Tarefa
				{ "CUSTPREV"	, "N", aTamCusto[1], aTamCusto[2]},;	// Custo Previsto
				{ "HORAPREV"	, "N", aTamHoras[1], aTamHoras[2]},;	// Horas Prevista
				{ "CUSTREAL"	, "N", aTamCusto[1], aTamCusto[2]},;	// Custo Realizado
				{ "HORAREAL"	, "N", aTamHoras[1], aTamHoras[2]};		// Horas Realizadas
			}

cArqTmp := CriaTrab(aCampos, .T.)

dbUseArea( .T.,, cArqTmp, "cArqTmp", .F., .F. )

Return cArqTmp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³FillTrb   ³ Autor ³ Marcelo Akama         ³ Data ³ 18/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Popula o Arquivo Temporario para imprimir o Relatorio       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³FillTrb(cArqTmp,lEnd,oProc)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpC1 = Arquivo temporario                                 ³±±
±±³           ³ ExpL1 = Acao do Codeblock                                  ³±±
±±³           ³ ExpO1 = Objeto oProcess                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FillTrb(cArqTmp,lEnd,oProc)
			
Local cIndTmp
Local dDtAux
Local lAppend
Local nHrs
Local nCust
Local dtIni
Local dtFim
Local cHoraIni
Local cHoraFim
Local nTot, nRec, nTasks

cIndTmp := CriaTrab(nil, .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indices Temporarios do Arquivo de Trabalho 1.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par07 == 1
	cChave 	:= "RECURSO + DTOS(DT) + PROJETO + REVISAO + TAREFA"
ElseIf mv_par07 == 2
	cChave 	:= "PROJETO + REVISAO + TAREFA + RECURSO + DTOS(DT)"
Else
	cChave 	:= "EQUIPE + RECURSO + DTOS(DT) + PROJETO + REVISAO + TAREFA"
EndIf

dbSelectArea("cArqTmp")
IndRegua("cArqTmp",cArqTmp,cChave,,,STR0019)  //"Selecionando Registros..."
cChave := "DTOS(DT) + RECURSO + PROJETO + REVISAO + TAREFA"
IndRegua("cArqTmp",cIndTmp,cChave,,,STR0019)  //"Selecionando Registros..."
dbSelectArea("cArqTmp")
dbSetIndex(cArqTmp+OrdBagExt())
dbSetIndex(cIndTmp+OrdBagExt())
dbSetOrder(1)

dbSelectArea("AFU")
AFU->(dbSetOrder(1))

dbSelectArea("AF9")
AF9->(dbSetOrder(1))

dbSelectArea("AED")
AED->(dbSetOrder(1))

dbSelectArea("AE8")
AE8->(dbSetOrder(1))

dbSelectArea("AFA")
AFA->(dbSetOrder(1))

dbSelectArea("AF8")
AF8->(dbSetOrder(1))
AF8->(dbSeek( xFilial("AF8") + alltrim(mv_par01) ))
nTot:=0
nRec:=0
dbEval( {|x| nTot++ },,{|| !Eof() .And. AF8->AF8_FILIAL+AF8->AF8_PROJET <= xFilial("AF8")+alltrim(mv_par02)} )
oProc:SetRegua1(nTot)

AF8->(dbSeek( xFilial("AF8") + alltrim(mv_par01) ))
Do While !AF8->(Eof()) .And. AF8->AF8_FILIAL+AF8->AF8_PROJET <= xFilial("AF8")+alltrim(mv_par02)
	nRec++
	oProc:IncRegua1( STR0020+' '+alltrim(str(nRec))+' '+STR0021+' '+alltrim(str(nTot)) )

	AFA->(dbSeek( xFilial("AFA") + AF8->AF8_PROJET + AF8->AF8_REVISA ))
	nTasks:=0
	AFA->( dbEval( {|x| nTasks++ },,{|| !AFA->(Eof()) .And. AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA == xFilial("AFA")+AF8->AF8_PROJET+AF8->AF8_REVISA} ) )
	AFA->(dbSeek( xFilial("AFA") + AF8->AF8_PROJET + AF8->AF8_REVISA ))
	oProc:SetRegua2(nTasks)
	Do While !AFA->(Eof()) .And. AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA == xFilial("AFA")+AF8->AF8_PROJET+AF8->AF8_REVISA
		oProc:IncRegua2(STR0022)
		
		If !Empty(AFA->AFA_RECURS) .And. AFA->AFA_RECURS >= alltrim(mv_par03) .And. AFA->AFA_RECURS <= alltrim(mv_par04)
			If AE8->(dbSeek( xFilial("AE8")+AFA->AFA_RECURS ))
				AED->(dbSeek( xFilial("AED")+AE8->AE8_EQUIP ))
				AF9->(dbSeek( xFilial("AF9")+AF8->AF8_PROJET+AF8->AF8_REVISA+AFA->AFA_TAREFA ))

				dtIni := AFA->AFA_START
                If DTOS(dtIni)<DTOS(mv_par05)
                	dtIni := mv_par05
                EndIf
				dtFim := AFA->AFA_FINISH
                If DTOS(dtFim)>DTOS(mv_par06)
                	dtFim := mv_par06
                EndIf
                
				dDtAux := dtIni
				Do While dDtAux <= dtFim
					If dDtAux == AFA->AFA_START
						cHoraIni := AFA->AFA_HORAI
					Else
						cHoraIni := "00:00"
					EndIf
					If dDtAux == AFA->AFA_FINISH
						cHoraFim := AFA->AFA_HORAF
					Else
						cHoraFim := "24:00"
					EndIf
					nHrs := PmsHrUtil(dDtAux,"00"+cHoraIni,"00"+cHoraFim,AE8->AE8_CALEND,,AF8->AF8_PROJET,AE8->AE8_RECURS) * (AFA->AFA_ALOC / 100)
					nCust:= AFA->AFA_CUSTD * nHrs
					If ("cArqTmp")->(dbSeek( DTOS(dDtAux)+AE8->AE8_RECURS+AF8->AF8_PROJET+AF8->AF8_REVISA+AF9->AF9_TAREFA ))
						lAppend := .F.
						nHrs    := nHrs  + ("cArqTmp")->HORAPREV
						nCust   := nCust + ("cArqTmp")->CUSTPREV
					Else
						lAppend := .T.
					EndIf				
					RecLock("cArqTmp", lAppend)
					("cArqTmp")->DT			:= dDtAux
					("cArqTmp")->RECURSO	:= AE8->AE8_RECURS
					("cArqTmp")->NOME		:= AE8->AE8_DESCRI
					("cArqTmp")->EQUIPE		:= AED->AED_EQUIP
					("cArqTmp")->DSCEQUIPE	:= AED->AED_DESCRI
					("cArqTmp")->PROJETO	:= AF8->AF8_PROJET
					("cArqTmp")->REVISAO	:= AF8->AF8_REVISA
					("cArqTmp")->DSCPROJ	:= AF8->AF8_DESCRI
					("cArqTmp")->TAREFA		:= AF9->AF9_TAREFA
					("cArqTmp")->DSCTAREFA	:= AF9->AF9_DESCRI
					("cArqTmp")->CUSTPREV	:= nCust
					("cArqTmp")->HORAPREV	:= nHrs
					MsUnlock()
					dDtAux := dDtAux + 1
				EndDo
			EndIf
		EndIf

		AFA->(dbSkip())
	EndDo

	AFU->(dbSeek( xFilial("AFU") + "1" + AF8->AF8_PROJET + AF8->AF8_REVISA ))
	nTasks:=0
	AFU->( dbEval( {|x| nTasks++ },,{|| !AFU->(Eof()) .And. AFU->AFU_FILIAL+AFU->AFU_CTRRVS+AFU->AFU_PROJET+AFU->AFU_REVISA == xFilial("AFU")+"1"+AF8->AF8_PROJET+AF8->AF8_REVISA} ) )
	AFU->(dbSeek( xFilial("AFU") + "1" + AF8->AF8_PROJET + AF8->AF8_REVISA ))
	oProc:SetRegua2(nTasks)
	Do While !AFU->(Eof()) .And. AFU->AFU_FILIAL+AFU->AFU_CTRRVS+AFU->AFU_PROJET+AFU->AFU_REVISA == xFilial("AFU")+"1"+AF8->AF8_PROJET+AF8->AF8_REVISA
		oProc:IncRegua2(STR0023)
		
		If  AFU->AFU_RECURS >= alltrim(mv_par03) .And. AFU->AFU_RECURS <= alltrim(mv_par04);
				.And. DTOS(AFU->AFU_DATA) >= DTOS(mv_par05) .And. DTOS(AFU->AFU_DATA) <= DTOS(mv_par06);
				.And. AE8->(dbSeek( xFilial("AE8")+AFU->AFU_RECURS ))
			AED->(dbSeek( xFilial("AED")+AE8->AE8_EQUIP ))
			AFA->(dbSeek( xFilial("AFA")+AF8->AF8_PROJET+AF8->AF8_REVISA+AFU->AFU_TAREFA ))
			AF9->(dbSeek( xFilial("AF9")+AF8->AF8_PROJET+AF8->AF8_REVISA+AFA->AFA_TAREFA ))
			nHrs := AFU->AFU_HQUANT
			nCust:= SeekCusto1(AFU->AFU_TPREAL, AFU->AFU_COD, AFU->AFU_LOCAL, AFU->AFU_NUMSEQ, AFU->AFU_CUSTO1)
			If ("cArqTmp")->(dbSeek( DTOS(AFU->AFU_DATA)+AE8->AE8_RECURS+AF8->AF8_PROJET+AF8->AF8_REVISA+AFU->AFU_TAREFA ))
				lAppend := .F.
				nHrs    := nHrs  + ("cArqTmp")->HORAREAL
				nCust   := nCust + ("cArqTmp")->CUSTREAL
			Else
				lAppend := .T.
			EndIf
			
			aAreaAF9 := GetArea()
				posicione("AF9",1, XFILIAL("AF9")+AF8->AF8_PROJET+AF8->AF8_REVISA+AFU->AFU_TAREFA, "AF9_DESCRI")
			RestArea(aAreaAF9)
							
			RecLock("cArqTmp", lAppend)
			("cArqTmp")->DT			:= AFU->AFU_DATA
			("cArqTmp")->RECURSO	:= AE8->AE8_RECURS
			("cArqTmp")->NOME		:= AE8->AE8_DESCRI
			("cArqTmp")->EQUIPE		:= AED->AED_EQUIP
			("cArqTmp")->DSCEQUIPE	:= AED->AED_DESCRI
			("cArqTmp")->PROJETO	:= AF8->AF8_PROJET
			("cArqTmp")->REVISAO	:= AF8->AF8_REVISA
			("cArqTmp")->DSCPROJ	:= AF8->AF8_DESCRI
			("cArqTmp")->TAREFA		:= AFU->AFU_TAREFA
			("cArqTmp")->DSCTAREFA	:= AF9->AF9_DESCRI
			("cArqTmp")->CUSTREAL	:= nCust
			("cArqTmp")->HORAREAL	:= nHrs
			MsUnlock()
		EndIf

		AFU->(dbSkip())
	EndDo

	AF8->(dbSkip())
EndDo
			
dbSelectArea("cArqTmp")
dbClearIndex()
FErase(cIndTmp+OrdBagExt())
dbSetIndex(cArqTmp+OrdBagExt())
dbSetOrder(1)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Marcelo Akama          º Data ³  18/08/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMSR380                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()
Local aHelpPor, aHelpEng, aHelpSpa

//            "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890"
aHelpPor := { "Informe o código inicial dos"            , "projetos a serem considerados"           , "na emissao do relatório." }
aHelpEng := { "Digite el codigo inicial de"             , "los proyectos a considerarse"            , "en la emision del informe." }
aHelpSpa := { "Enter the intial code of the projects to", "be considered when printing the report." }
//     cGrupo  , cOrd, cPergunt	      , cPerSpa            , cPerEng         , cVar    ,cTip,nTa,nD, nPresel,cGSC, cValid, cF3  , cGrpSxg, cPy, cVar01    , cDef01   , cDefSpa1 , cDefEng1  , cCnt01      , cDef02   , cDefSpa2  , cDefEng2 , cDef03  , cDefSpa3, cDefEng3, cDef04 , cDefSpa4, cDefEng4, cDef05, cDefSpa5, cDefEng5, aHelpPor, aHelpEng, aHelpSpa, cHelp
PutSx1("PMR380", "01", "Projeto de?"  , "¿De proyecto?"    , "From project?" , "MV_CH1", "C", 10, 0, 0      , "G", ""    , "AF8", ""     , "S", "mv_par01", ""       , ""       , ""        , Repl(' ',10), ""       , ""        , ""       , ""      , ""      , ""      , ""     , ""      , ""      , ""    , ""      , ""      , aHelpPor, aHelpEng, aHelpSpa)

//            "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890"
aHelpPor := { "Informe o código final dos"              , "projetos a serem considerados"           , "na emissao do relatório." }
aHelpEng := { "Digite el codigo final de"               , "los proyectos a considerarse"            , "en la emision del informe" }
aHelpSpa := { "Enter the final code of the projects to" , "be considered when printing the report." }
//     cGrupo  , cOrd, cPergunt	      , cPerSpa            , cPerEng         , cVar    ,cTip,nTa,nD, nPresel,cGSC, cValid, cF3  , cGrpSxg, cPy, cVar01    , cDef01   , cDefSpa1 , cDefEng1  , cCnt01      , cDef02   , cDefSpa2  , cDefEng2 , cDef03  , cDefSpa3, cDefEng3, cDef04 , cDefSpa4, cDefEng4, cDef05, cDefSpa5, cDefEng5, aHelpPor, aHelpEng, aHelpSpa, cHelp
PutSx1("PMR380", "02", "Projeto ate?" , "¿A proyecto?"     , "To project?"   , "MV_CH2", "C", 10, 0, 0      , "G", ""    , "AF8", ""     , "S", "mv_par02", ""       , ""       , ""        , Repl('Z',10), ""       , ""        , ""       , ""      , ""      , ""      , ""     , ""      , ""      , ""    , ""      , ""      , aHelpPor, aHelpEng, aHelpSpa)

//            "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890"
aHelpPor := { "Informe o código inicial dos"            , "recursos a serem considerados"           , "na emissao do relatório." }
aHelpEng := { "Digite el codigo inicial de"             , "los recursos a considerarse"             , "en la emision del informe." }
aHelpSpa := { "Enter the initial code of the"           , "resources to be considered"              , "when printing the report." }
//     cGrupo  , cOrd, cPergunt	      , cPerSpa            , cPerEng         , cVar    ,cTip,nTa,nD, nPresel,cGSC, cValid, cF3  , cGrpSxg, cPy, cVar01    , cDef01   , cDefSpa1 , cDefEng1  , cCnt01      , cDef02   , cDefSpa2  , cDefEng2 , cDef03  , cDefSpa3, cDefEng3, cDef04 , cDefSpa4, cDefEng4, cDef05, cDefSpa5, cDefEng5, aHelpPor, aHelpEng, aHelpSpa, cHelp
PutSx1("PMR380", "03", "Recurso de?"  , "¿De recurso?"     , "From resource?", "MV_CH3", "C", 15, 0, 0      , "G", ""    , "AE8", ""     , "S", "mv_par03", ""       , ""       , ""        , Repl(' ',15), ""       , ""        , ""       , ""      , ""      , ""      , ""     , ""      , ""      , ""    , ""      , ""      , aHelpPor, aHelpEng, aHelpSpa)

//            "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890"
aHelpPor := { "Informe o código final dos"              , "recursos a serem considerados"           , "na emissao do relatório." }
aHelpEng := { "Digite el codigo final de"               , "los recursos a considerarse"             , "en la emision del informe." }
aHelpSpa := { "Enter the final code of the resources to", "be considered when printing the report." }
//     cGrupo  , cOrd, cPergunt	      , cPerSpa            , cPerEng         , cVar    ,cTip,nTa,nD, nPresel,cGSC, cValid, cF3  , cGrpSxg, cPy, cVar01    , cDef01   , cDefSpa1 , cDefEng1  , cCnt01      , cDef02   , cDefSpa2  , cDefEng2 , cDef03  , cDefSpa3, cDefEng3, cDef04 , cDefSpa4, cDefEng4, cDef05, cDefSpa5, cDefEng5, aHelpPor, aHelpEng, aHelpSpa, cHelp
PutSx1("PMR380", "04", "Recurso ate?" , "¿A Recurso?"      , "To resource?"  , "MV_CH4", "C", 15, 0, 0      , "G", ""    , "AE8", ""     , "S", "mv_par04", ""       , ""       , ""        , Repl('Z',15), ""       , ""        , ""       , ""      , ""      , ""      , ""     , ""      , ""      , ""    , ""      , ""      , aHelpPor, aHelpEng, aHelpSpa)

//            "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890"
aHelpPor := { "Informe a data inicial dos"              , "projetos a serem considerados"           , "na emissao do relatório." }
aHelpEng := { "Digite la fecha inicial de"              , "los proyectos a considerarse"            , "en la emision del informe." }
aHelpSpa := { "Enter the initial date of the"           , "projects to be considered when"          , "printing the report." }
//     cGrupo  , cOrd, cPergunt	      , cPerSpa            , cPerEng         , cVar    ,cTip,nTa,nD, nPresel,cGSC, cValid, cF3  , cGrpSxg, cPy, cVar01    , cDef01   , cDefSpa1 , cDefEng1  , cCnt01      , cDef02   , cDefSpa2  , cDefEng2 , cDef03  , cDefSpa3, cDefEng3, cDef04 , cDefSpa4, cDefEng4, cDef05, cDefSpa5, cDefEng5, aHelpPor, aHelpEng, aHelpSpa, cHelp
PutSx1("PMR380", "05", "Data inicial?", "¿Fecha de inicio?", "Initial date?" , "MV_CH5", "D",  8, 0, 0      , "G", ""    , ""   , ""     , "S", "mv_par05", ""       , ""       , ""        , "01/01/2009", ""       , ""        , ""       , ""      , ""      , ""      , ""     , ""      , ""      , ""    , ""      , ""      , aHelpPor, aHelpEng, aHelpSpa)

//            "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890"
aHelpPor := { "Informe a data final dos"                , "projetos a serem considerados"           , "na emissao do relatório." }
aHelpEng := { "Digite la fecha final de"                , "los proyectos a considerarse"            , "en la emision del informe." }
aHelpSpa := { "Enter the final date of the projects to" , "be considered when printing the report." }
//     cGrupo  , cOrd, cPergunt	      , cPerSpa            , cPerEng         , cVar    ,cTip,nTa,nD, nPresel,cGSC, cValid, cF3  , cGrpSxg, cPy, cVar01    , cDef01   , cDefSpa1 , cDefEng1  , cCnt01      , cDef02   , cDefSpa2  , cDefEng2 , cDef03  , cDefSpa3, cDefEng3, cDef04 , cDefSpa4, cDefEng4, cDef05, cDefSpa5, cDefEng5, aHelpPor, aHelpEng, aHelpSpa, cHelp
PutSx1("PMR380", "06", "Data final?"  , "¿Fecha fina?"     , "Final date?"   , "MV_CH6", "D",  8, 0, 0      , "G", ""    , ""   , ""     , "S", "mv_par06", ""       , ""       , ""        , "31/12/2009", ""       , ""        , ""       , ""      , ""      , ""      , ""     , ""      , ""      , ""    , ""      , ""      , aHelpPor, aHelpEng, aHelpSpa)

//            "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890"
aHelpPor := { "Informe como o relatório"                , "deve ser agrupado." }
aHelpEng := { "Especifique como se agruparan"           , "los datos en el informe." }
aHelpSpa := { "Inform how the report should be grouped." }
//     cGrupo  , cOrd, cPergunt	      , cPerSpa            , cPerEng         , cVar    ,cTip,nTa,nD, nPresel,cGSC, cValid, cF3  , cGrpSxg, cPy, cVar01    , cDef01   , cDefSpa1 , cDefEng1  , cCnt01      , cDef02   , cDefSpa2  , cDefEng2 , cDef03  , cDefSpa3, cDefEng3, cDef04 , cDefSpa4, cDefEng4, cDef05, cDefSpa5, cDefEng5, aHelpPor, aHelpEng, aHelpSpa, cHelp
PutSx1("PMR380", "07", "Quebra por?"  , "¿Saltar por?"     , "Break by?"     , "MV_CH7", "N",  1, 0, 1      , "C", ""    , ""   , ""     , "S", "mv_par07", "Recurso", "Recurso", "Resource", ""          , "Projeto", "Proyecto", "Project", "Equipe", "Equipo", "Team"  , ""     , ""      , ""      , ""    , ""      , ""      , aHelpPor, aHelpEng, aHelpSpa)

//            "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890"
aHelpPor := { "Informe o codigo inicial das"            , "equipes a serem consideradas"            , "na emissao do relatorio." }
aHelpEng := { "Digite el codigo inicial de"             , "los equipos a considerarse en"           , "la emision del informe." }
aHelpSpa := { "Enter the initial code of the teams to"  , "be considered when printing the report." }
//     cGrupo  , cOrd, cPergunt	      , cPerSpa            , cPerEng         , cVar    ,cTip,nTa,nD, nPresel,cGSC, cValid, cF3  , cGrpSxg, cPy, cVar01    , cDef01   , cDefSpa1 , cDefEng1  , cCnt01      , cDef02   , cDefSpa2  , cDefEng2 , cDef03  , cDefSpa3, cDefEng3, cDef04 , cDefSpa4, cDefEng4, cDef05, cDefSpa5, cDefEng5, aHelpPor, aHelpEng, aHelpSpa, cHelp
PutSx1("PMR380", "08", "Equipe de?"   , "¿De equipo?"      , "Team from?"    , "MV_CH8", "C", 10, 0, 0      , "G", ""    , "AED", ""     , "S", "mv_par08", ""       , ""       , ""        , Repl(' ',10), ""       , ""        , ""       , ""      , ""      , ""      , ""     , ""      , ""      , ""    , ""      , ""      , aHelpPor, aHelpEng, aHelpSpa)

//            "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890", "1234567890123456789012345678901234567890"
aHelpPor := { "Informe o codigo final das"              , "equipes a serem consideradas"            , "na emissao do relatorio." }
aHelpEng := { "Digite el codigo final de"               , "los equipos a considerarse"              , "en la emision del informe." }
aHelpSpa := { "Enter the final code of the teams to be" , "considered when printing the report" }
//     cGrupo  , cOrd, cPergunt	      , cPerSpa            , cPerEng         , cVar    ,cTip,nTa,nD, nPresel,cGSC, cValid, cF3  , cGrpSxg, cPy, cVar01    , cDef01   , cDefSpa1 , cDefEng1  , cCnt01      , cDef02   , cDefSpa2  , cDefEng2 , cDef03  , cDefSpa3, cDefEng3, cDef04 , cDefSpa4, cDefEng4, cDef05, cDefSpa5, cDefEng5, aHelpPor, aHelpEng, aHelpSpa, cHelp
PutSx1("PMR380", "09", "Equipe ate?"  , "¿A equipo?"       , "To team?"      , "MV_CH9", "C", 10, 0, 0      , "G", ""    , "AED", ""     , "S", "mv_par09", ""       , ""       , ""        , Repl('Z',10), ""       , ""        , ""       , ""      , ""      , ""      , ""     , ""      , ""      , ""    , ""      , ""      , aHelpPor, aHelpEng, aHelpSpa)

Return
