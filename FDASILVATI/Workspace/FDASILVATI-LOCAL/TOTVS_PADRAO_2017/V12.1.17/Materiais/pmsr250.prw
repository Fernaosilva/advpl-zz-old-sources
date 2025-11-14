#include "protheus.ch"
#include "pmsr250.ch"

//-------------------------------------RELEASE 4-------------------------------------//
Function PMSR250()

If PMSBLKINT()
	Return Nil
EndIf

If TRepInUse()
	PMSR250R4()
Else
	Return PMSR250R3() // Executa versão anterior do fonte
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSR250R4 ºAutor  ³Paulo Carnelossi    º Data ³  14/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PMSR250R4()
Local aArea := GetArea()
Local oReport

dbSelectArea("AF8")
dbSetOrder(1)
dbSeek(xFilial("AF8"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef()
oReport:PrintDialog()

RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Paulo Carnelossi    º Data ³  14/08/06   º±±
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
Local cPerg		:= "PMR250"
Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003 //"Apontamentos de Recursos do Projeto"

Local oReport
Local oApont_AFU
Local oRecurso
Local oApontamentoR
Local oProjeto
Local oApontamentoP
Local oEquipe
Local oApontamentoE
Local aOrdem  := {}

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

oReport := TReport():New("PMSR250",STR0003, cPerg, ;
			{|oReport| ReportPrint(oReport)},;
			cDesc1+CRLF+cDesc2+CRLF+cDesc3 )
//STR0003 "Apontamentos de Recursos do Projeto"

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

oRecurso := TRSection():New(oReport, STR0031, {"AE8", "AED"}, aOrdem /*{}*/, .F., .F.)
TRCell():New(oRecurso,	"AFU_RECURS"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oRecurso,	"AE8_DESCRI"	,"AE8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oRecurso,	"AED_EQUIP"		,"AED",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

TRPosition():New(oRecurso, "AED", 1, {|| xFilial("AED") + AE8->AE8_EQUIP})

oRecurso:SetLineStyle()

oApontamentoR := TRSection():New(oRecurso, STR0034, { "AFU"}, /*{aOrdem}*/, .F., .F.) //"Apontamentos"
TRCell():New(oApontamentoR,	"AFU_DATA"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"AFU_PROJET"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"AF8_DESCRI"	,"AF8",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"AFU_TAREFA"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"AF9_DESCRI"	,"AF9",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"AED_EQUIP"		,"AED",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"AED_DESCRI"	,"AED",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"AFU_CUSTO1"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"AFU_HORAI"		,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"AFU_HORAF"		,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"AFU_HQUANT"	,"AFU",/*Titulo*/,"@E 9,999,999.99"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoR,	"nHHMMTOT"		,	  ,STR0042/*Titulo*/,"@!"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)


//TRPosition():New(oApontamentoR, "AFU", 1, {|| xFilial("AFU") + AFU->AFU_RECURS})
oApontamentoR:Cell("AF8_DESCRI"):SetLineBreak()
oApontamentoR:Cell("AF9_DESCRI"):SetLineBreak() 
oApontamentoR:Cell("AED_DESCRI"):SetLineBreak()

oProjeto := TRSection():New(oReport, STR0032, {"AF8" }, aOrdem /*{}*/, .F., .F.)
TRCell():New(oProjeto,	"AFU_PROJET"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"AF8_DESCRI"	,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
oProjeto:SetLineStyle()

oApontamentoP := TRSection():New(oProjeto, STR0034, { "AFU"}, /*{aOrdem}*/, .F., .F.) //"Apontamentos"
TRCell():New(oApontamentoP,	"AFU_DATA"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"AFU_TAREFA"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"AF9_DESCRI"	,"AF9",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"AFU_RECURS"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"AE8_DESCRI"	,"AE8",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"AED_EQUIP"		,"AED",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"AED_DESCRI"	,"AED",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"AFU_CUSTO1"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"AFU_HORAI"		,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"AFU_HORAF"		,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"AFU_HQUANT"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoP,	"nHHMMTOT"	    ,	  ,STR0042/*Titulo*/,"@!"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

//TRPosition():New(oApontamentoP, "AFU", 1, {|| xFilial("AFU") + })
oApontamentoP:Cell("AF9_DESCRI"):SetLineBreak()
oApontamentoP:Cell("AED_DESCRI"):SetLineBreak()
oApontamentoP:Cell("AE8_DESCRI"):SetLineBreak()

#IFDEF TOP
	oEquipe := TRSection():New(oReport, STR0033, { "AED" }, /*{aOrdem}*/, .F., .F.)
	//TRPosition():New(oEquipe, "AED", 1, {|| xFilial("AED") + AE8->AE8_EQUIP})
#ELSE
	oEquipe := TRSection():New(oReport, STR0033, { "AED" }, /*{aOrdem}*/, .F., .F.)
#ENDIF
TRCell():New(oEquipe,	"AED_EQUIP"		,"AED",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oEquipe,	"AED_DESCRI"	,"AED",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
oEquipe:SetLineStyle()
                                                                    '
oApontamentoE := TRSection():New(oEquipe, STR0034, {  "AFU" /*, "AE8", "AED" */}, /*{aOrdem}*/, .F., .F.) //"Apontamentos"
TRCell():New(oApontamentoE,	"AFU_DATA"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"AFU_PROJET"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"AF8_DESCRI"	,"AF8",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"AFU_TAREFA"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"AF9_DESCRI"	,"AF9",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"AFU_RECURS"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"AE8_DESCRI"	,"AE8",/*Titulo*/,/*Picture*/,30/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"AFU_CUSTO1"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"AFU_HORAI"		,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"AFU_HORAF"		,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"AFU_HQUANT"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oApontamentoE,	"nHHMMTOT"	    ,	  ,STR0042/*Titulo*/,"@!"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

//TRPosition():New(oApontamentoP, "AE8", 1, {|| xFilial("AE8") + AFU->AFU_RECURS})
//TRPosition():New(oApontamentoP, "AED", 1, {|| xFilial("AED") + AE8->AE8_EQUIP})
oApontamentoE:Cell("AF8_DESCRI"):SetLineBreak()
oApontamentoE:Cell("AF9_DESCRI"):SetLineBreak()
oApontamentoE:Cell("AE8_DESCRI"):SetLineBreak()

//Recurso por dia

oRecurso2 := TRSection():New(oReport, STR0035, {"AE8", "AED"}, aOrdem /*{}*/, .F., .F.) //'Recurso por dia'
TRCell():New(oRecurso2,	"AFU_RECURS"	,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oRecurso2,	"AE8_DESCRI"	,"AE8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oRecurso2,	"AED_EQUIP"		,"AED",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

TRPosition():New(oRecurso2, "AED", 1, {|| xFilial("AED") + AE8->AE8_EQUIP})

oRecurso2:SetLineStyle() 

oAponR2 := TRSection():New(oRecurso2, STR0034, { "AFU","AE8","AED" }, /*{aOrdem}*/, .F., .F.) //"Apontamentos"
TRCell():New(oAponR2,	"AFU_DATA"		,"AFU",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oAponR2,	"AED_EQUIP"		,"AED",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oAponR2,	"AE8_DESCRI"	,"AE8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oAponR2,	"AFU_HORAI"		,"AFU",STR0040,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oAponR2,	"AFU_HORAF"		,"AFU",STR0041,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oAponR2,	"AFU_HQUANT"	,"AFU",/*Titulo*/,"@E 9,999,999.99"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oAponR2,	"nHHMMTOT"	    ,	  ,STR0042/*Titulo*/,"@!"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/) 

oAponR2:SetReadOnly()

Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³Paulo Carnelossi  º Data ³  14/08/06   º±±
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

Do Case
	Case mv_par07 == 1
		Pmr250_Rec(oReport)
	Case mv_par07 == 2
		Pmr250_Prj(oReport)
	Case mv_par07 == 3
		Pmr250_Eqp(oReport)
	Case mv_par07 == 4
		#IFNDEF TOP
			Aviso(STR0036,STR0039,{STR0038}) //"Nao disponivel" ## "Ordem 'Recurso por dia' somente disponível para ambiente SQL"
		#ELSE
			Pmr250Rec2(oReport)
		#ENDIF
End Case

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pmr250_Rec  ºAutor  ³Paulo Carnelossi  º Data ³  14/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pmr250_Rec(oReport)
Local oRecurso 		:= oReport:Section(1)
Local oApontamento 	:= oReport:Section(1):Section(1)
Local oBreak, oTotalCusto, oTotalHoras

#IFDEF TOP
	Local cAlias := GetNextAlias()
	Local cSql := ""

	MakeSqlExp("REPORT")

	cSql += "AND AFU_PROJET >= '"+mv_par01+"' "
	cSql += "AND AFU_PROJET <= '"+mv_par02+"' "

	cSql += "AND AE8_RECURS >= '"+mv_par03+"' "
	cSql += "AND AE8_RECURS <= '"+mv_par04+"' "
                      
	cSql += "AND AFU_DATA >= '"+DTOS(mv_par05)+"' "
	cSql += "AND AFU_DATA <= '"+DTOS(mv_par06)+"' "

	cSql += "AND AE8_EQUIP >= '"+mv_par08+"' "
	cSql += "AND AE8_EQUIP <= '"+mv_par09+"' "
	cSql := "%"+cSql+"%"
	
	oRecurso:BeginQuery()
	BeginSql alias cAlias
		SELECT AFU_DATA, AFU_PROJET, AF8_DESCRI, AFU_TAREFA, AF9_DESCRI, 
				AFU_RECURS, AE8_DESCRI, AED_EQUIP, AED_DESCRI, AFU_CUSTO1, 
				AFU_HORAI, AFU_HORAF, AFU_HQUANT ,AFU_TPREAL ,AFU_COD ,AFU_LOCAL ,AFU_NUMSEQ
		
		FROM %table:AFU% AFU, %table:AF8% AF8, %table:AF9% AF9,%table:AE8% AE8 LEFT OUTER JOIN %table:AED% AED ON 
				AE8_EQUIP = AED_EQUIP				
		
		WHERE 	AFU_FILIAL = %xfilial:AFU% AND AFU.%notDel% AND
				AF8_FILIAL = %xfilial:AF8% AND AF8.%notDel% AND
				AF9_FILIAL = %xfilial:AF9% AND AF9.%notDel% AND
				AE8_FILIAL = %xfilial:AE8% AND AE8.%notDel% AND
				COALESCE(AED_FILIAL,%xfilial:AED%) = %xfilial:AED% AND
				COALESCE(AED.D_E_L_E_T_ , ' ') = ' ' AND
				AFU_PROJET = AF8_PROJET AND
				AFU_PROJET = AF9_PROJET AND
				AFU_TAREFA = AF9_TAREFA AND
				AFU_REVISA = AF8_REVISA AND
				AF9_REVISA = AF8_REVISA AND
				AFU_CTRRVS = '1' AND
				AFU_RECURS = AE8_RECURS
				%exp:cSql%				
		
		ORDER BY AFU_RECURS, AFU_DATA, AFU_HORAI, AFU_PROJET, AFU_REVISA, AFU_TAREFA
		
	EndSql
	
	oRecurso:EndQuery()	
	
	oApontamento:SetParentQuery()
	oApontamento:SetParentFilter({|cParam| (cAlias)->AFU_RECURS == cParam},{|| (cAlias)->AFU_RECURS })

#ELSE

	Local cAlias := "AFU"
	Local cFiltro := ""

	MakeAdvplExpr("REPORT")
	DbSelectArea(cAlias)
	DbSetOrder(3)     //ordem --> AFU_FILIAL+AFU_CTRRVS+AFU_RECURS+DTOS(AFU_DATA)+AFU_PROJET+AFU_REVISA+AFU_TAREFA

	cFiltro += "AFU_FILIAL == '"+xfilial("AFU")+"' "
	cFiltro += ".AND. AFU_CTRRVS == '1' "

	cFiltro += ".AND. AFU_PROJET >= '"+mv_par01+"' "
	cFiltro += ".AND. AFU_PROJET <= '"+mv_par02+"' "

	cFiltro += ".AND. AFU_RECURS >= '"+mv_par03+"' "
	cFiltro += ".AND. AFU_RECURS <= '"+mv_par04+"' "
                      
	cFiltro += ".AND. DTOS(AFU_DATA) >= '"+DTOS(mv_par05)+"' "
	cFiltro += ".AND. DTOS(AFU_DATA) <= '"+DTOS(mv_par06)+"' "

	oRecurso:SetFilter(cFiltro,"AFU_FILIAL+AFU_CTRRVS+AFU_RECURS+DTOS(AFU_DATA)+AFU_PROJET+AFU_REVISA+AFU_TAREFA")

	TRPosition():New(oRecurso,"AE8",1,{|| xFilial("AE8")+AFU->AFU_RECURS})
	oApontamento:SetParentFilter({|cParam| AFU->AFU_RECURS == cParam},{|| AE8->AE8_RECURS})

	TRPosition():New(oApontamento,"AF8",1,{|| xFilial("AF8")+AFU->AFU_PROJET})
	oApontamento:SetLineCondition({|| AF8->AF8_REVISA == AFU->AFU_REVISA })	

	TRPosition():New(oApontamento,"AF9",1,{|| xFilial("AF9")+AFU->AFU_PROJET+AFU->AFU_REVISA+AFU->AFU_TAREFA})
	TRPosition():New(oApontamento,"AED",1,{|| xFilial("AED")+AE8->AE8_EQUIP})
	
	oApontamento:SetLineCondition({|| AE8->AE8_EQUIP >= MV_PAR08 .and. AE8->AE8_EQUIP <= MV_PAR09})

#ENDIF

oApontamento:Cell("AFU_CUSTO1"):SetBlock({||SeekCusto1((cAlias)->AFU_TPREAL ,(cAlias)->AFU_COD ,(cAlias)->AFU_LOCAL ,(cAlias)->AFU_NUMSEQ ,(cAlias)->AFU_CUSTO1)})
oApontamento:Cell("nHHMMTOT"):SetBlock({|| Pmr250FmtHours( IntToHora((cAlias)->AFU_HQUANT ,5) ) })

oApontamento:SetLinesBefore(0)
oApontamento:SetHeaderPage()
	
oTotalCusto := TRFunction():New(oApontamento:Cell("AFU_CUSTO1"),"NSUMCUSTO" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
oTotalHoras := TRFunction():New(oApontamento:Cell("AFU_HQUANT"),"NSUMHORA" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

TRFunction():New(oApontamento:Cell("nHHMMTOT"),"NSTHRS","ONPRINT",,/*cTitle*/ ,"@!"/*cPicture*/ ,{|| Pmr250FmtHours( IntToHora(oTotalHoras:SectionValue(),5) )}/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oApontamento:Cell("nHHMMTOT"),"NSTHRSX","ONPRINT",,/*cTitle*/,"@!"/*cPicture*/ ,{|| Pmr250FmtHours( IntToHora(oTotalHoras:ReportValue(),5 ) )}/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

oApontamento:SetTotalInLine(.F.)
oReport:SetTotalInLine(.F.)

oApontamento:SetTotalText(STR0019) //"TOTAIS DO RECURSO "
oReport:SetTotalText(STR0020) //"TOTAL GERAL DOS RECURSOS "
oRecurso:Print()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pmr250_Rec  ºAutor  ³Paulo Carnelossi  º Data ³  14/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pmr250Rec2(oReport)
Local oRecurso 		:= oReport:Section(4)
Local oApontamento 	:= oReport:Section(4):Section(1)
Local oBreak, oTotalCusto, oTotalHoras

#IFDEF TOP
	Local cAlias := GetNextAlias()
	Local cSql := ""

	MakeSqlExp("REPORT")

	cSql += "AND AFU_PROJET >= '"+mv_par01+"' "
	cSql += "AND AFU_PROJET <= '"+mv_par02+"' "

	cSql += "AND AE8_RECURS >= '"+mv_par03+"' "
	cSql += "AND AE8_RECURS <= '"+mv_par04+"' "
                      
	cSql += "AND AFU_DATA >= '"+DTOS(mv_par05)+"' "
	cSql += "AND AFU_DATA <= '"+DTOS(mv_par06)+"' "

	cSql += "AND AE8_EQUIP >= '"+mv_par08+"' "
	cSql += "AND AE8_EQUIP <= '"+mv_par09+"' "
	cSql := "%"+cSql+"%"
	
	oRecurso:BeginQuery()
	BeginSql alias cAlias
		SELECT AFU_DATA, AFU_RECURS, AE8_DESCRI, AED_EQUIP, AED_DESCRI, MIN(AFU_HORAI) AFU_HORAI, MAX(AFU_HORAF) AFU_HORAF, Sum(AFU_HQUANT) AFU_HQUANT 
		FROM %table:AFU% AFU, %table:AE8% AE8 LEFT OUTER JOIN %table:AED% AED ON 
				AE8_EQUIP = AED_EQUIP				
		
		WHERE 	AFU_FILIAL = %xfilial:AFU% AND AFU.%notDel% AND
				AE8_FILIAL = %xfilial:AE8% AND AE8.%notDel% AND
				COALESCE(AED_FILIAL,%xfilial:AED%) = %xfilial:AED% AND
				COALESCE(AED.D_E_L_E_T_ , ' ') = ' ' AND
				AFU_CTRRVS = '1' AND
				AFU_RECURS = AE8_RECURS
				%exp:cSql%				
		                                                                            
		GROUP BY AFU_RECURS, AFU_DATA, AE8_DESCRI, AED_EQUIP, AED_DESCRI
		ORDER BY AFU_RECURS, AFU_DATA
		
	EndSql
	
	oRecurso:EndQuery()	
	
	oApontamento:SetParentQuery()
	oApontamento:SetParentFilter({|cParam| (cAlias)->AFU_RECURS == cParam},{|| (cAlias)->AFU_RECURS })
#ENDIF

oApontamento:Cell("nHHMMTOT"):SetBlock({|| Pmr250FmtHours( IntToHora((cAlias)->AFU_HQUANT ,5) ) })

oApontamento:SetLinesBefore(0)
oApontamento:SetHeaderPage()
	
oTotalHoras := TRFunction():New(oApontamento:Cell("AFU_HQUANT"),"NSUMHORA" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

TRFunction():New(oApontamento:Cell("nHHMMTOT"),"NSTHRS","ONPRINT",,/*cTitle*/ ,"@!"/*cPicture*/ ,{|| Pmr250FmtHours( IntToHora(oTotalHoras:SectionValue(),5) )}/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oApontamento:Cell("nHHMMTOT"),"NSTHRSX","ONPRINT",,/*cTitle*/,"@!"/*cPicture*/ ,{|| Pmr250FmtHours( IntToHora(oTotalHoras:ReportValue(),5 ) )}/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

oApontamento:SetTotalInLine(.F.)
oReport:SetTotalInLine(.F.)

oApontamento:SetTotalText(STR0019) //"TOTAIS DO RECURSO "
oReport:SetTotalText(STR0020) //"TOTAL GERAL DOS RECURSOS "
oRecurso:Print()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pmr250_Prj  ºAutor  ³Paulo Carnelossi  º Data ³  14/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pmr250_Prj(oReport)
Local oRecurso     := oReport:Section(2)
Local oApontamento := oReport:Section(2):Section(1)
Local oBreak, oTotalCusto, oTotalHoras

#IFDEF TOP
	Local cAlias := GetNextAlias()
	Local cSql := ""

	MakeSqlExp("REPORT")

	cSql += "AND AFU_PROJET >= '"+mv_par01+"' "
	cSql += "AND AFU_PROJET <= '"+mv_par02+"' "

	cSql += "AND AE8_RECURS >= '"+mv_par03+"' "
	cSql += "AND AE8_RECURS <= '"+mv_par04+"' "
                      
	cSql += "AND AFU_DATA >= '"+DTOS(mv_par05)+"' "
	cSql += "AND AFU_DATA <= '"+DTOS(mv_par06)+"' "

	cSql += "AND AE8_EQUIP >= '"+mv_par08+"' "
	cSql += "AND AE8_EQUIP <= '"+mv_par09+"' "
	cSql := "%"+cSql+"%"
	
	oRecurso:BeginQuery()
	BeginSql alias cAlias
		SELECT AFU_DATA, AFU_PROJET, AF8_DESCRI, AFU_TAREFA, AF9_DESCRI, 
				AFU_RECURS, AE8_DESCRI, AED_EQUIP, AED_DESCRI, AFU_CUSTO1, 
				AFU_HORAI, AFU_HORAF, AFU_HQUANT ,AFU_TPREAL ,AFU_COD ,AFU_LOCAL ,AFU_NUMSEQ
		
		FROM %table:AFU% AFU, %table:AF8% AF8, %table:AF9% AF9, %table:AE8% AE8 LEFT OUTER JOIN %table:AED% AED
				ON  AE8_EQUIP = AED_EQUIP
		
		WHERE 	AFU_FILIAL = %xfilial:AFU% AND AFU.%notDel% AND
				AF8_FILIAL = %xfilial:AF8% AND AF8.%notDel% AND
				AF9_FILIAL = %xfilial:AF9% AND AF9.%notDel% AND
				AE8_FILIAL = %xfilial:AE8% AND AE8.%notDel% AND
				COALESCE(AED_FILIAL,%xfilial:AED%) = %xfilial:AED% AND
				COALESCE(AED.D_E_L_E_T_ , ' ') = ' ' AND
				AFU_PROJET = AF8_PROJET AND
				AFU_PROJET = AF9_PROJET AND
				AFU_TAREFA = AF9_TAREFA AND
				AFU_REVISA = AF8_REVISA AND
				AF9_REVISA = AF8_REVISA AND
				AFU_CTRRVS = '1' AND
				AFU_RECURS = AE8_RECURS
				
				%exp:cSql%				
		
		ORDER BY AFU_PROJET, AFU_REVISA, AFU_DATA, AFU_HORAI, AFU_TAREFA, AFU_RECURS
                       
	EndSql
	oRecurso:EndQuery()
	
	oApontamento:SetParentQuery()

#ELSE

	Local cAlias := "AFU"
	Local cFiltro := ""

	MakeAdvplExpr("REPORT")
	DbSelectArea(cAlias)
	DbSetOrder(6)     //ordem --> AFU_FILIAL+AFU_CTRRVS+AFU_RECURS+DTOS(AFU_DATA)+AFU_PROJET+AFU_REVISA+AFU_TAREFA

	cFiltro += "AFU_FILIAL == '"+xfilial("AFU")+"' "
	cFiltro += ".AND. AFU_CTRRVS == '1' " 

	cFiltro += ".AND. AFU_PROJET >= '"+mv_par01+"' "
	cFiltro += ".AND. AFU_PROJET <= '"+mv_par02+"' "

	cFiltro += ".AND. AFU_RECURS >= '"+mv_par03+"' "
	cFiltro += ".AND. AFU_RECURS <= '"+mv_par04+"' "
                      
	cFiltro += ".AND. DTOS(AFU_DATA) >= '"+DTOS(mv_par05)+"' "
	cFiltro += ".AND. DTOS(AFU_DATA) <= '"+DTOS(mv_par06)+"' "

	oRecurso:SetFilter(cFiltro,"AFU_FILIAL+AFU_CTRRVS+AFU_PROJET+AFU_REVISA+DTOS(AFU_DATA)+AFU_RECURS")

	TRPosition():New(oRecurso,"AE8",1,{|| xFilial("AE8")+(cAlias)->AFU_RECURS})
	TRPosition():New(oRecurso,"AED",1,{|| xFilial("AED")+AE8->AE8_EQUIP})

	TRPosition():New(oApontamento,"AF9",1,{|| xFilial("AF9")+AFU->AFU_PROJET+AFU->AFU_REVISA+AFU->AFU_TAREFA})
	
	oApontamento:SetLineCondition({|| AF8->AF8_REVISA == AFU->AFU_REVISA})	
	oApontamento:SetLineCondition({|| AE8->AE8_EQUIP >= MV_PAR08 .and. AE8->AE8_EQUIP <= MV_PAR09})

#ENDIF

oApontamento:Cell("AFU_CUSTO1"):SetBlock({||SeekCusto1((cAlias)->AFU_TPREAL ,(cAlias)->AFU_COD ,(cAlias)->AFU_LOCAL ,(cAlias)->AFU_NUMSEQ ,(cAlias)->AFU_CUSTO1)})
oApontamento:Cell("nHHMMTOT"):SetBlock({|| Pmr250FmtHours( IntToHora((cAlias)->AFU_HQUANT ,5) ) })

oApontamento:SetParentFilter({|cParam| (cAlias)->AFU_PROJET == cParam},{|| (cAlias)->AFU_PROJET })
oApontamento:SetHeaderPage()

oTotalCusto := TRFunction():New(oApontamento:Cell("AFU_CUSTO1"),"NSUMCUSTO" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
oTotalHoras := TRFunction():New(oApontamento:Cell("AFU_HQUANT"),"NSUMHORA" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/) 

TRFunction():New(oApontamento:Cell("nHHMMTOT"),"NSTHRS","ONPRINT",,/*cTitle*/ ,"@!"/*cPicture*/ ,{|| Pmr250FmtHours( IntToHora(oTotalHoras:SectionValue(),5) )}/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oApontamento:Cell("nHHMMTOT"),"NSTHRSX","ONPRINT",,/*cTitle*/,"@!"/*cPicture*/ ,{|| Pmr250FmtHours( IntToHora(oTotalHoras:ReportValue(),5 ) )}/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

oApontamento:SetTotalInLine(.F.)  
oReport:SetTotalInLine(.F.) 

oApontamento:SetTotalText(STR0021) //"TOTAIS DO PROJETO "
oReport:SetTotalText(STR0022) //"TOTAL GERAL DOS PROJETOS "
	
oRecurso:Print()

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pmr250_Eqp  ºAutor  ³Paulo Carnelossi  º Data ³  14/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pmr250_Eqp(oReport)
Local oRecurso 		:= oReport:Section(3)
Local oApontamento 	:= oReport:Section(3):Section(1)
Local oBreak, oTotalCusto, oTotalHoras

#IFDEF TOP
	Local cAlias := GetNextAlias()
	Local cSql := ""

	MakeSqlExp("REPORT")

	cSql += "AND AFU_PROJET >= '"+mv_par01+"' "
	cSql += "AND AFU_PROJET <= '"+mv_par02+"' "

	cSql += "AND AE8_RECURS >= '"+mv_par03+"' "
	cSql += "AND AE8_RECURS <= '"+mv_par04+"' "
                      
	cSql += "AND AFU_DATA >= '"+DTOS(mv_par05)+"' "
	cSql += "AND AFU_DATA <= '"+DTOS(mv_par06)+"' "

	cSql += "AND AE8_EQUIP >= '"+mv_par08+"' "
	cSql += "AND AE8_EQUIP <= '"+mv_par09+"' "
	cSql := "%"+cSql+"%"
	
	oRecurso:BeginQuery()	
	BeginSql alias cAlias
		SELECT AFU_DATA, AFU_PROJET, AF8_DESCRI, AFU_TAREFA, AF9_DESCRI, 
				AFU_RECURS, AE8_DESCRI, AED_EQUIP, AED_DESCRI, AFU_CUSTO1, 
				AFU_HORAI, AFU_HORAF, AFU_HQUANT ,AFU_TPREAL ,AFU_COD ,AFU_LOCAL ,AFU_NUMSEQ
		
		FROM %table:AFU% AFU, %table:AF8% AF8, %table:AF9% AF9, %table:AE8% AE8, %table:AED% AED
		
		WHERE 	AFU_FILIAL = %xfilial:AFU% AND AFU.%notDel% AND
				AF8_FILIAL = %xfilial:AF8% AND AF8.%notDel% AND
				AF9_FILIAL = %xfilial:AF9% AND AF9.%notDel% AND
				AE8_FILIAL = %xfilial:AE8% AND AE8.%notDel% AND
				AED_FILIAL = %xfilial:AED% AND AED.%notDel% AND				
				AE8_FILIAL = AED_FILIAL AND
				AFU_PROJET = AF8_PROJET AND
				AFU_PROJET = AF9_PROJET AND
				AFU_TAREFA = AF9_TAREFA AND
				AFU_REVISA = AF8_REVISA AND
				AF9_REVISA = AF8_REVISA AND
				AFU_CTRRVS = '1' AND
				AFU_RECURS = AE8_RECURS AND 
				AE8_EQUIP  = AED_EQUIP				
				%exp:cSql%				
		
		ORDER BY AED_EQUIP, AFU_RECURS, AFU_DATA, AFU_HORAI, AFU_PROJET, AFU_REVISA, AFU_TAREFA
		
	EndSql
	oRecurso:EndQuery()
	
	oApontamento:SetParentQuery()
	oApontamento:SetParentFilter({|cParam| (cAlias)->(AED_EQUIP) == cParam},{|| (cAlias)->(AED_EQUIP) })
	
	oBreak:= TRBreak():New( oReport,{|| (cAlias)->(AED_EQUIP) },STR0023)

#ELSE

	Local cAlias := "AFU"
	Local cFiltro := ""
	Local cFiltAED := ""
	
	MakeAdvplExpr("REPORT")
	DbSelectArea("AE8")
	DbSetOrder(4)

	DbSelectArea("AED")
	DbSetOrder(1)
	
	cFiltAED += "AED_FILIAL == '"+xfilial("AED")+"' "

	cFiltAED += ".AND. AED_EQUIP >= '"+mv_par08+"' "
	cFiltAED += ".AND. AED_EQUIP <= '"+mv_par09+"' "
	oRecurso:SetFilter(cFiltAED,"AED_FILIAL+AED_EQUIP")

	DbSelectArea(cAlias)
	DbSetOrder(3)     //ordem --> AFU_FILIAL+AFU_CTRRVS+AFU_RECURS+DTOS(AFU_DATA)+AFU_PROJET+AFU_REVISA+AFU_TAREFA

	cFiltro += "AFU_FILIAL == '"+xfilial("AFU")+"' "
	cFiltro += ".AND. AFU_CTRRVS == '1' "

	cFiltro += ".AND. AFU_PROJET >= '"+mv_par01+"' "
	cFiltro += ".AND. AFU_PROJET <= '"+mv_par02+"' "

	cFiltro += ".AND. AFU_RECURS >= '"+mv_par03+"' "
	cFiltro += ".AND. AFU_RECURS <= '"+mv_par04+"' "
                      
	cFiltro += ".AND. DTOS(AFU_DATA) >= '"+DTOS(mv_par05)+"' "
	cFiltro += ".AND. DTOS(AFU_DATA) <= '"+DTOS(mv_par06)+"' "
	oApontamento:SetFilter(cFiltro,"AFU_FILIAL+AFU_CTRRVS+AFU_RECURS+DTOS(AFU_DATA)+AFU_PROJET+AFU_REVISA+AFU_TAREFA")

	TRPosition():New(oRecurso,"AE8",4,{|| xFilial("AE8")+AED->AED_EQUIP})
	oApontamento:SetParentFilter({|cParam| AFU->AFU_RECURS == cParam},{|| AE8->AE8_RECURS})

	TRPosition():New(oApontamento,"AF9",1,{|| xFilial("AF9")+AFU->AFU_PROJET+AFU->AFU_REVISA+AFU->AFU_TAREFA})
	TRPosition():New(oApontamento,"AED",1,{|| xFilial("AED")+AE8->AE8_EQUIP})

	oApontamento:SetLineCondition({|| AF8->AF8_REVISA == AFU->AFU_REVISA })	

	oRecurso:SetLineCondition({|| AE8->(MsSeek(xFilial("AE8") + AED->AED_EQUIP)) })
	
	oBreak:= TRBreak():New( oReport,{||AFU->AFU_RECURS},STR0023)

#ENDIF

oApontamento:Cell("AFU_CUSTO1"):SetBlock({||SeekCusto1((cAlias)->AFU_TPREAL ,(cAlias)->AFU_COD ,(cAlias)->AFU_LOCAL ,(cAlias)->AFU_NUMSEQ ,(cAlias)->AFU_CUSTO1)})
oApontamento:Cell("nHHMMTOT"):SetBlock({|| Pmr250FmtHours( IntToHora((cAlias)->AFU_HQUANT ,5) ) })

oApontamento:SetHeaderPage()


oTotalCusto := TRFunction():New(oApontamento:Cell("AFU_CUSTO1"),"NSUMCUSTO" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
oTotalHoras := TRFunction():New(oApontamento:Cell("AFU_HQUANT"),"NSUMHORA" ,"SUM",,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

TRFunction():New(oApontamento:Cell("nHHMMTOT"),"NSTHRS","ONPRINT",,/*cTitle*/ ,"@!"/*cPicture*/ ,{|| Pmr250FmtHours( IntToHora(oTotalHoras:SectionValue(),5) )}/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oApontamento:Cell("nHHMMTOT"),"NSTHRSX","ONPRINT",,/*cTitle*/,"@!"/*cPicture*/ ,{|| Pmr250FmtHours( IntToHora(oTotalHoras:ReportValue(),5 ) )}/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

oApontamento:SetTotalInLine(.F.) 
oReport:SetTotalInLine(.F.) 

oReport:SetTotalText(STR0024)
	
oRecurso:Print()  

Return 

//------------------------------------------------------------------------------
/*/{Protheus.doc} Pmr250FmtHours
Converte as horas em valor.

@sample 	Pmr250FmtHours() 
@return		horas, numerico, horas em valor.

@author		SQUAD CRM / FAT
@since		09/05/18   
@version	P12.1.17 
/*/
//------------------------------------------------------------------------------
Static Function Pmr250FmtHours(cHours)  
	Local nPos		:= 0
	Local nHours	:= 0		
	Local cMM		:= ""
	Default cHours  := "00:00"

	nPos := At(":",cHours)
 
	nHours := Val( SubStr(cHours,1,nPos-1) )
	cMM	   := Substr(cHours,nPos,Len(cHours))
	cHours := Str(nHours,nHours) + cMM

Return cHours  
 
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

//-------------------------------------RELEASE 3-------------------------------------//



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMSR250R3 ³ Autor ³ Cristiano G. da Cunha ³ Data ³ 30.04.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apontamentos de Recursos do Projeto                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Function PMSR250R3()
Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0003 //"Apontamentos de Recursos do Projeto"
Local titulo         := STR0003 //"Apontamentos de Recursos do Projeto"
Local nLin           := 80

Local Cabec1         := ""
Local Cabec2         := ""
Local aOrd           := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "PMSR250" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 18
Private aReturn      := { STR0004, 1, STR0005, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cPerg        := "PMR250"
Private CbTxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "PMSR250" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "AFU"

Cabec1 := ""

dbSelectArea("AF8")
dbSetOrder(1)
dbSeek(xFilial("AF8"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as Perguntas Selecionadas                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

// |   Data   | Projeto    | Descricao do Projeto                           | Tarefa       | Descricao da Tarefa                                | Equipe     | Descricao da Equipe            |H.Inicial| H.Final | Qtde.Horas |
// | 99/99/99 | 1234567890 | 1234567890123456789012345678901234567890123456 | 123456789012 | 12345678901234567890123456789012345678901234567890 | 1234567890 | 123456789012345678901234567890 |  99:99  |  99:99  | 999.999,99 |
// | Total de horas utilizadas deste recurso ...................................................................................................................................................................:

// |   Data   | Tarefa       | Descricao da Tarefa                  | Recurso         | Descricao do Recurso                     | Equipe     | Descricao da Equipe            | Hora Inicial |  Hora Final  |  Qtde. de Horas |
// | 99/99/99 | 123456789012 | 123456789012345678901234567890123456 | 123456789012345 | 1234567890123456789012345678901234567890 | 1234567890 | 123456789012345678901234567890 |    99:99     |     99:99    |    9.999.999,99 |
// | Total de horas utilizadas deste recurso nesta tarefa .................................................................................................................................................:    999,999,999.99

// | Data     | Projeto    | Descricao do Projeto                          | Tarefa       | Descricao da Tarefa            | Recurso         | Descricao do Recurso           | Hora Inicial |  Hora Final  |  Qtde. de Horas |
// | 99/99/99 | 1234567890 | 123456789012345678901234567890123456789012345 | 123456789012 | 123456789012345678901234567890 | 123456789012345 | 123456789012345678901234567890 |    99:99     |     99:99    |    9.999.999,99 |
// | Total de horas utilizadas desta equipe ................................................................................................................................................................:  999,999,999.99
//  01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//  0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2         
//	 0                                                                                                   1                                                                                                   2                             
							
Do Case
	Case mv_par07 == 1  
		If Len(AFU->AFU_TAREFA) > 12
			Cabec1 :=  STR0025	//"|   Data   | Projeto    | Descricao do Projeto                | Tarefa                                             | Descricao da Tarefa                     "
			Cabec2 :=  STR0026	//"|                                                                                                                  | Equipe     | Descricao da Equipe                 |             Custo |H.Inicial| H.Final | Qtde.Horas |"
		Else
			Cabec1 := STR0006  //"|   Data   | Projeto    | Descricao do Projeto                | Tarefa       | Descricao da Tarefa                      | Equipe     | Descricao da Equipe            |             Custo |H.Inicial| H.Final | Qtde.Horas |"
		Endif
		RptStatus({|| Pmr250Rec(Titulo,Cabec1,Cabec2,nLin)},Titulo)
	Case mv_par07 == 2
		If Len(AFU->AFU_TAREFA) > 12
			Cabec1 := 	STR0027 //"|   Data   | Tarefa                                           | Descricao da Tarefa                                                                    | Recurso           | Descricao do Recurso                           "
			Cabec2 := 	STR0028 //"                                                              | Equipe     | Descricao da Equipe                                                       |             Custo | Hora Inicial |  Hora Final  |  Qtde. de Horas |"
		Else
			Cabec1 := STR0007 //	"|   Data   | Tarefa       | Descricao da Tarefa            | Recurso         | Descricao do Recurso      | Equipe     | Descricao da Equipe            |             Custo | Hora Inicial |  Hora Final  |  Qtde. de Horas |"
		Endif
		RptStatus({|| Pmr250Prj(Titulo,Cabec1,Cabec2,nLin)},Titulo)
	Case mv_par07 == 3                                                                                       
		If Len(AFU->AFU_TAREFA) > 12
 			Cabec1 := STR0029 	//"| Data     | Projeto    | Descricao do Projeto                          | Tarefa                                             | Descricao da Tarefa                                                                            "
			Cabec2 := STR0030 	//"                                                                        | Recurso         | Descricao do Recurso                                       |             Custo | Hora Inicial |  Hora Final  |  Qtde. de Horas |"
		Else
			Cabec1 := STR0013 //	"| Data     | Projeto    | Descricao do Projeto           | Tarefa       | Descricao da Tarefa          | Recurso         | Descricao do Recurso        |             Custo | Hora Inicial |  Hora Final  |  Qtde. de Horas |"
		Endif
		RptStatus({|| Pmr250Eqp(Titulo,Cabec1,Cabec2,nLin)},Titulo)
	Case mv_par07 == 4
		Aviso(STR0036,STR0037 ,{STR0038}) //"Nao disponivel" ## "Ordem 'Recurso por dia' somente disponível para ambiente SQL e relatorio personalizável"
End Case
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Pmr250Rec ³ Autor ³ Cristiano G. da Cunha ³ Data ³ 02.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apontamentos de Recursos por recurso                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pmr250Rec()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Pmr250Rec(Titulo,Cabec1,Cabec2,nLin)

Local nTotHrs	:= 0
Local nTotGHrs:= 0
Local nTotCus	:= 0
Local nTotGCus:= 0
Local nCusto1 := 0
Local cDesAF8	:= ""
Local cRevAF8	:= ""
Local cDesAF9	:= ""
Local lImpRec	:= .F.
Local lEquipe 	:= .F.
Local lTotal	:= .F.

dbSelectArea("AE8")
dbSetOrder(1)
MsSeek(xFilial("AE8") + mv_par03,.T.)
SetRegua(AE8->(RecCount()))

While AE8->(!Eof()) .And. AE8->AE8_FILIAL == xFilial("AE8") .And. AE8->AE8_RECURS <= mv_par04

	If lAbortPrint
		@nLin,00 PSAY STR0008 //"*** CANCELADO PELO OPERADOR ***"
		nLin++
		Exit
	Endif

	If AE8->AE8_EQUIP < mv_par08 .Or. AE8->AE8_EQUIP > mv_par09
		dbSkip()
		Loop
	EndIf
	
	lImpRec := .T.

		dbSelectArea("AFU")
		dbSetOrder(3)
		MsSeek(xFilial("AFU") + "1" + AE8->AE8_RECURS+DTOS(mv_par05),.T.)
		nTotCus := 0
		nTotHrs := 0
		While AFU->AFU_FILIAL+AFU->AFU_CTRRVS+AFU->AFU_RECURS == xFilial("AFU")+"1"+AE8->AE8_RECURS .And. AFU->AFU_DATA <= mv_par06

			dbSelecTArea("AF9")
			dbSetOrder(1)
			MsSeek(xFilial()+AFU->AFU_PROJET+AFU->AFU_REVISA+AFU->AFU_TAREFA)
			// valida o filtro do usuario
			dbSelecTArea("AFU")
			If !Empty(aReturn[7]) .And. !&(aReturn[7])
				dbSelecTArea("AFU")
				dbSkip()
				Loop
			EndIf
			dbSelecTArea("AFU")
		
			If AFU->AFU_PROJET < mv_par01 .Or. AFU->AFU_PROJET > mv_par02 
				AFU->(dbSkip())
				Loop
			EndIf
			If nLin > 58
				nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin++
				lImpRec := .T.
			Endif
			If lImpRec
				@ nLin,01 PSAY STR0009 //"Recurso: "
				@ nLin,11 PSAY AE8->AE8_RECURS + " - " + AE8->AE8_DESCRI + " - " + AE8->AE8_EQUIP
				nLin++
				nLin++
				lImpRec := .F.
			Endif
			dbSelectArea("AF8")
			dbSetOrder(1)
			If dbSeek(xFilial("AF8")+AFU->AFU_PROJET)
				cDesAF8 := AF8->AF8_DESCRI
				cRevAF8 := AF8->AF8_REVISA
				cDesAF9 := Posicione("AF9",1,xFilial("AF9")+AFU->AFU_PROJET+cRevAF8+AFU->AFU_TAREFA,"AF9_DESCRI")
			EndIf
			
			dbSelectArea("AED")
			AED->(dbSetOrder(1))
			lEquipe := AED->(MSSeek(xFilial() + AE8->AE8_EQUIP))
			
			dbSelectArea("AFU")
			@ nLin,000 PSAY "|"
			@ nLin,002 PSAY AFU->AFU_DATA
			@ nLin,012 PSAY "|"
			@ nLin,014 PSAY AFU->AFU_PROJET
			@ nLin,025 PSAY "|"
			@ nLin,027 PSAY Substr(cDesAF8, 1, 35)
			@ nLin,063 PSAY "|"
			@ nLin,065 PSAY AFU->AFU_TAREFA
			If Len(AFU->AFU_TAREFA) <= 12
				@ nLin,078 PSAY "|"
				@ nLin,080 PSAY Substr(cDesAF9,1,40)
				@ nLin,121 PSAY "|"
				If lEquipe
					@ nLin,123 PSAY AED->AED_EQUIP PICTURE PesqPict("AED", "AED_EQUIP")
				EndIf
	
				@ nLin,134 PSAY "|"
				If lEquipe
					@ nLin,136 PSAY Substr(AED->AED_DESCRI, 1, 30)
				EndIf
			Else 
				@ nLin,116 PSAY "|"
				@ nLin,118 PSAY Substr(cDesAF9,1,90)
				nLin++		   		
				@ nLin,119 PSAY "|"
				If lEquipe
					@ nLin,118 PSAY AED->AED_EQUIP PICTURE PesqPict("AED", "AED_EQUIP")
				EndIf
	
				@ nLin,129 PSAY "|"
	
				If lEquipe
					@ nLin,131 PSAY Substr(AED->AED_DESCRI, 1, 25)
				EndIf
			Endif   		
			@ nLin,167 PSAY "|"
			
			nCusto1 := SeekCusto1(AFU->AFU_TPREAL ,AFU->AFU_COD ,AFU->AFU_LOCAL ,AFU->AFU_NUMSEQ ,AFU->AFU_CUSTO1)
			
			@ nLin,169 PSAY nCusto1 PICTURE PesqPict("AFU", "AFU_CUSTO1")
			@ nLin,187 PSAY "|"
			@ nLin,190 PSAY AFU->AFU_HORAI
			@ nLin,197 PSAY "|"
			@ nLin,200 PSAY AFU->AFU_HORAF
			@ nLin,207 PSAY "|"
			@ nLin,209 PSAY AFU->AFU_HQUANT Picture "@E 999,999.99"
			@ nLin,220 PSAY "|"
			nLin++
			nTotCus += nCusto1
			nTotGCus+= nCusto1
			nTotHrs += AFU->AFU_HQUANT
			nTotGHrs+= AFU->AFU_HQUANT
			lTotal := .T.
			dbSelectArea("AFU")
			dbSkip()
		End

		If lTotal
			If nLin > 58
				nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				lImpRec := .T.
			Endif
			nLin++
			@ nLin,00 PSAY "| "+STR0019+"..................................................................................................................................................:"
			@ nLin,169 PSAY nTotCus PICTURE PesqPict("AFU", "AFU_CUSTO1")
			@ nLin,209 PSAY nTotHrs Picture "@E 999,999.99"
			@ nLin,220 PSAY "|"
			nLin++
			@ nLin,00 PSAY __PrtThinLine()
			nLin++
			lTotal := .F.
		EndIf
	IncRegua()
	dbSelectArea("AE8")
	dbSkip()
End

If nLin > 56
	nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	lImpRec := .T.
Endif

nLin+=3
@ nLin,00 PSAY "| "+STR0020+"...........................................................................................................................................:"
@ nLin,169 PSAY nTotGCus PICTURE PesqPict("AFU", "AFU_CUSTO1")
@ nLin,209 PSAY nTotGHrs Picture "@E 999,999.99"
@ nLin,220 PSAY "|"
nLin++
@ nLin,00 PSAY __PrtThinLine()
nLin++

SET DEVICE TO SCREEN

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Pmr250Prj ³ Autor ³ Cristiano G. da Cunha ³ Data ³ 03.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apontamentos de Recursos por projeto                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pmr250Prj()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Pmr250Prj(Titulo,Cabec1,Cabec2,nLin)

Local nTotCus
Local nTotHrs
Local nCusto1 := 0
Local nTotCusPrj	:= 0
Local nTotGCusPrj	:= 0
Local nTotHrsPrj	:= 0
Local nTotGHrsPrj	:= 0
Local lImpPrj	:= .T.  
Local lTotal 	:= .F.
Local lTotPrj := .F.

dbSelectArea("AF8")
dbSetOrder(1)
dbSeek(xFilial("AF8")+mv_par01,.T.)
SetRegua(AF8->(RecCount()))
While AF8->(!EOF()) .And. AF8->AF8_FILIAL == xFilial("AF8") .And. AF8->AF8_PROJET <= mv_par02
	nTotCusPrj := 0
	nTotHrsPrj := 0
	lImpPrj := .T.	

	If lAbortPrint
		@nLin,00 PSAY STR0008 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
		dbSelectArea("AFU")
		dbSetOrder(6)
		MsSeek(xFilial("AFU") + "1" + AF8->AF8_PROJET+AF8->AF8_REVISA+DTOS(mv_par05),.T.)
		nTotCus := 0
		nTotHrs := 0
		While AFU->AFU_FILIAL+AFU->AFU_CTRRVS+AFU->AFU_PROJET+AFU->AFU_REVISA == ;
				xFilial("AFU")+"1"+AF8->AF8_PROJET+AF8->AF8_REVISA .And. AFU->AFU_DATA <= mv_par06

			cTarefa := AFU->AFU_TAREFA
			cRecurs := AFU->AFU_RECURS

			dbSelecTArea("AF9")
			dbSetOrder(1)
			MsSeek(xFilial()+AFU->AFU_PROJET+AFU->AFU_REVISA+AFU->AFU_TAREFA)
			// valida o filtro do usuario
			dbSelecTArea("AFU")
			If !Empty(aReturn[7]) .And. !&(aReturn[7])
				dbSelecTArea("AFU")
				dbSkip()
				Loop
			EndIf
			dbSelecTArea("AFU")


			If AFU->AFU_RECURS < mv_par03 .Or. AFU->AFU_RECURS > mv_par04
				dbSkip()
				Loop
			EndIf

			dbSelectArea("AE8")
			dbSetOrder(1)
			MsSeek(xFilial()+AFU->AFU_RECURS)
			
			If AE8->AE8_EQUIP < mv_par08 .Or. AE8->AE8_EQUIP > mv_par09
				dbSelectArea("AFU")
				dbSkip()
				Loop
			EndIf		

			dbSelectArea("AED")
			dbSetOrder(1)
			MsSeek(xFilial()+AE8->AE8_EQUIP)

			If nLin > 58
				nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin++
				lImpPrj := .T.
			Endif

			If lImpPrj
				lTotPrj := .T.
				nLin++				
				@ nLin,01 PSAY STR0011 //"Projeto:"
				@ nLin,11 PSAY AF8->AF8_PROJET + " - " + AF8->AF8_DESCRI
				nLin++
				nLin++
				lImpPrj := .F.
			Endif

			@ nLin,000 PSAY "|" 
			@ nLin,002 PSAY AFU->AFU_DATA
			@ nLin,012 PSAY "|"
			@ nLin,014 PSAY AFU->AFU_TAREFA
			If Len(AFU->AFU_TAREFA) <= 12
				@ nLin,027 PSAY "|"
				@ nLin,029 PSAY Substr(AF9->AF9_DESCRI, 1, 30)
				@ nLin,060 PSAY "|"
				@ nLin,062 PSAY AFU->AFU_RECURS
				@ nLin,078 PSAY "|"
				@ nLin,080 PSAY Substr(AE8->AE8_DESCRI, 1, 25)
				@ nLin,106 PSAY "|"
				@ nLin,108 PSAY AE8->AE8_EQUIP
				@ nLin,119 PSAY "|"
				@ nLin,121 PSAY Substr(AED->AED_DESCRI, 1, 30)
				@ nLin,152 PSAY "|"
			Else 
				@ nLin,063 PSAY "|"
				@ nLin,065 PSAY Substr(AF9->AF9_DESCRI, 1, 85)
				@ nLin,152 PSAY "|"
				@ nLin,154 PSAY AFU->AFU_RECURS
				@ nLin,172 PSAY "|"
				@ nLin,174 PSAY AE8->AE8_DESCRI
				nLin++
				@ nLin,063 PSAY "|"
				@ nLin,065 PSAY AE8->AE8_EQUIP
				@ nLin,076 PSAY "|"
				@ nLin,078 PSAY Substr(AED->AED_DESCRI, 1, 75)
				@ nLin,152 PSAY "|"
			Endif

			nCusto1 := SeekCusto1(AFU->AFU_TPREAL ,AFU->AFU_COD ,AFU->AFU_LOCAL ,AFU->AFU_NUMSEQ ,AFU->AFU_CUSTO1)
			@ nLin,154 PSAY nCusto1 PICTURE PesqPict("AFU", "AFU_CUSTO1")			
			@ nLin,172 PSAY "|"
			@ nLin,177 PSAY AFU->AFU_HORAI
			@ nLin,187 PSAY "|"
			@ nLin,193 PSAY AFU->AFU_HORAF
			@ nLin,202 PSAY "|"
			@ nLin,207 PSAY AFU->AFU_HQUANT Picture "@E 9,999,999.99"
			@ nLin,220 PSAY "|" 
			nLin++
			nTotCus += nCusto1
			nTotHrs += AFU->AFU_HQUANT
			nTotCusPrj += nCusto1
			nTotGCusPrj+= nCusto1
			nTotHrsPrj += AFU->AFU_HQUANT
			nTotGHrsPrj+= AFU->AFU_HQUANT
			lTotal	:= .T.
			
			dbSelectArea("AFU")
			dbSkip()
         /*
			If AFU->AFU_TAREFA <> cTarefa .Or. AFU->AFU_RECURS <> cRecurs
				If lTotal
					If nLin > 58
						nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
						lImpPrj := .T.
					Endif
					nLin++
					@ nLin,00 PSAY "| "+STR0019+" ..................................................................................................................................:" //"TOTAIS DO RECURSO"
					@ nLin,153 PSAY nTotCus PICTURE PesqPict("AFU", "AFU_CUSTO1")
					@ nLin,206 PSAY nTotHrs Picture "@E 9,999,999.99"
					@ nLin,219 PSAY "|"		
					nLin++
					nLin++
					lTotal := .F.
				EndIf
				nTotHrs := 0
				nTotCus := 0

				cTarefa := AFU->AFU_TAREFA
				cRecurs := AFU->AFU_RECURS
			Endif
			*/			
		EndDo
	If lTotPrj 
		If nLin > 58
			nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		Endif
		nLin++
		@ nLin,00 PSAY "| "+STR0021+"..................................................................................................................................:"
		@ nLin,154 PSAY nTotCusPrj PICTURE PesqPict("AFU", "AFU_CUSTO1")
		@ nLin,207 PSAY nTotHrsPrj Picture "@E 9,999,999.99"
		@ nLin,220 PSAY "|"
		nLin++
		lTotPrj := .F.
	EndIf	
	IncRegua()
	dbSelectArea("AF8")
	dbSkip()
EndDo

If nLin > 56
	nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	lImpRec := .T.
Endif

nLin+=3
@ nLin,00 PSAY "| "+STR0022+"...........................................................................................................................:"
@ nLin,154 PSAY nTotGCusPrj PICTURE PesqPict("AFU", "AFU_CUSTO1")
@ nLin,207 PSAY nTotGHrsPrj Picture "@E 9,999,999.99"
@ nLin,220 PSAY "|"
nLin++
@ nLin,00 PSAY __PrtThinLine()
nLin++

SET DEVICE TO SCREEN

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Pmr250Eqp ³ Autor ³ Adriano Ueda          ³ Data ³ 30.05.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Apontamentos de Recursos por projeto                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pmr250Eqp()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Pmr250Eqp(Titulo,Cabec1,Cabec2,nLin)
Local nTotHrs := 0
Local nTotGHrs:= 0
Local nTotCus := 0
Local nTotGCus:= 0
Local nCusto1 := 0
Local lImpEqp := .T. 
Local lTotal := .F.

dbSelectArea("AED")
dbSetOrder(1)
MsSeek(xFilial("AED") + mv_par08, .T.)
SetRegua(AED->(RecCount()))
While AED->(!Eof()) .and. AED->AED_FILIAL == xFilial("AED") .And. AED->AED_EQUIP <= mv_par09

	lImpEqp := .T.

	nTotHrs := 0
	nTotCus := 0
	
	If lAbortPrint
		@nLin,00 PSAY STR0008 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	dbSelectArea("AE8")
	dbSetOrder(4)
	MsSeek(xFilial() + AED->AED_EQUIP)
	While !Eof() .And. AE8_FILIAL + AE8_EQUIP==xFilial()+AED->AED_EQUIP

		If AE8->AE8_RECURS < mv_par03 .Or. AE8->AE8_RECURS > mv_par04
			dbSkip()
			Loop
		EndIf

		dbSelectArea("AFU")
		dbSetOrder(3)
		MsSeek(xFilial("AFU") + "1" + AE8->AE8_RECURS+DTOS(mv_par05),.T.)
		  
		While AFU->(!Eof()) .And. AFU->AFU_FILIAL + AFU_CTRRVS + AFU->AFU_RECURS == ;
		                          xFilial("AFU")  + "1"        + AE8->AE8_RECURS .And. AFU->AFU_DATA <= mv_par06

			dbSelecTArea("AF9")
			dbSetOrder(1)
			MsSeek(xFilial()+AFU->AFU_PROJET+AFU->AFU_REVISA+AFU->AFU_TAREFA)
			// valida o filtro do usuario
			dbSelecTArea("AFU")
			If !Empty(aReturn[7]) .And. !&(aReturn[7])
				dbSelecTArea("AFU")
				dbSkip()
				Loop
			EndIf
			dbSelecTArea("AFU")

			// verifica se o Projeto do Apontamento esta dentro da faixa especificada				
			If AFU->AFU_PROJET < mv_par01 .Or. AFU->AFU_PROJET > mv_par02
				dbSkip()
				Loop
			EndIf
			
			If nLin > 58
				nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				lImpEqp := .T.
				nLin++
			Endif
		
			If lImpEqp
				@ nLin, 001 PSAY STR0014 //"Equipe:"
				@ nLin, 011 PSAY AED->AED_EQUIP + " - " + AED->AED_DESCRI
				nLin++
				nLin++
				lImpEqp := .F.
			EndIf

			@ nLin,000 PSay "|" 
			@ nLin,002 PSay AFU->AFU_DATA
			@ nLin,012 PSay "|"
			@ nLin,014 PSay AFU->AFU_PROJET
			@ nLin,025 PSay "|"
			@ nLin,027 PSay Substr(GetProjDesc(AFU->AFU_PROJET), 1, 30)
			If Len(AFU->AFU_TAREFA) <= 12
				@ nLin,058 PSay "|"
				@ nLin,060 PSay AFU->AFU_TAREFA
				@ nLin,073 PSay "|"
				@ nLin,075 PSay Substr(Posicione("AF9",1,xFilial("AF9")+AFU->AFU_PROJET+AFU->AFU_REVISA+AFU->AFU_TAREFA,"AF9_DESCRI"), 1, 28)
				@ nLin,104 PSay "|"
				@ nLin,106 PSay AFU->AFU_RECURS
				@ nLin,122 PSay "|"
				@ nLin,124 PSay Substr(AE8->AE8_DESCRI, 1, 27)
			Else
				@ nLin,073 PSay "|"
				@ nLin,075 PSay AFU->AFU_TAREFA
				@ nLin,126 PSay "|"
				@ nLin,128 PSay Substr(Posicione("AF9",1,xFilial("AF9")+AFU->AFU_PROJET+AFU->AFU_REVISA+AFU->AFU_TAREFA,"AF9_DESCRI"), 1, 100)
				nLin++
				@ nLin,073 PSay "|"
				@ nLin,075 PSay AFU->AFU_RECURS
				@ nLin,091 PSay "|"
				@ nLin,093 PSay Substr(AE8->AE8_DESCRI, 1, 48)
			Endif
			@ nLin,151 PSay "|"

			nCusto1 := SeekCusto1(AFU->AFU_TPREAL ,AFU->AFU_COD ,AFU->AFU_LOCAL ,AFU->AFU_NUMSEQ ,AFU->AFU_CUSTO1)
			@ nLin,154 PSay nCusto1 Picture PesqPict("AFU", "AFU_CUSTO1")
			@ nLin,172 PSay "|"
			@ nLin,174 PSay AFU->AFU_HORAI
			@ nLin,187 PSay "|"
			@ nLin,193 PSay AFU->AFU_HORAF
			@ nLin,202 PSay "|"
			@ nLin,207 PSay AFU->AFU_HQUANT Picture "@E 9,999,999.99"
			@ nLin,220 PSay "|"
			nLin++  
			lTotal := .T.
			nTotHrs += AFU->AFU_HQUANT
			nTotGHrs+= AFU->AFU_HQUANT
			nTotCus += nCusto1
			nTotGCus+= nCusto1
			
			dbSelectArea("AFU")
			dbSkip()
		End
		 
		dbSelectArea("AE8")
		dbSkip()
	End

	If lTotal
		If nLin > 58
			nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			lImpEqp := .T.
		Endif
		nLin++
		@ nLin,000 PSay "|"
		@ nLin,002 PSay STR0023+"....................................................................................................................................:"
		@ nLin,154 PSay nTotCus Picture PesqPict("AFU", "AFU_CUSTO1")
		@ nLin,209 PSay nTotHrs Picture "@E 999,999.99"
		@ nLin,220 PSay "|"
		nLin++
		@ nLin,000 PSay __PrtThinLine()
		nLin++
		lTotal := .F.
	EndIf
	IncRegua()
	dbSelectArea("AED")
	dbSkip()
End

If nLin > 56
	nLin := Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	lImpEqp := .T.
Endif
nLin+=3
@ nLin,000 PSay "|"
@ nLin,002 PSay STR0024+".............................................................................................................................:"
@ nLin,154 PSay nTotGCus Picture PesqPict("AFU", "AFU_CUSTO1")
@ nLin,209 PSay nTotGHrs Picture "@E 999,999.99"
@ nLin,220 PSay "|"
nLin++
@ nLin,000 PSay __PrtThinLine()
nLin++

SET DEVICE TO SCREEN

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return
