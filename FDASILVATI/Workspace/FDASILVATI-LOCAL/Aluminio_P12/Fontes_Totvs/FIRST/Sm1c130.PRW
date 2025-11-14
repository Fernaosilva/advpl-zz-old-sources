#INCLUDE "SM1C130.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

#Define _nMaxLin 60

#DEFINE NPOSICMS 1  //ICMS
#DEFINE NPOSICRT 2  //ICMS Retido
#DEFINE NPOSICFE 3  //ICMS Difal Fora
#DEFINE NPOSICDE 4  //ICMS Difal Dentro 
#DEFINE NPOSIPI  5  //IPI
#DEFINE NPOSISS  6  //ISS
#DEFINE NPOSPIS  7  //PIS
#DEFINE NPOSCOFI 8  //ICMS
#DEFINE NPOSINSS 9  //ICMS
#DEFINE NPOSIRRF 10 //IRRF
#DEFINE NPOSCSLL 11 //CSLL
#DEFINE NPOSFUN  12 //FUNRURAL
#DEFINE NPOSGRP  13 //Chave

#DEFINE NTOTIMP  12  //Qtd Itens no Array

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM1C130  ³ Autor ³ Marcelo Custodio      ³ Data ³ 21/08/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Tributos                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C130                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM1C130()
Local cTitulo := OemToAnsi(STR0001) //"Orcamento por Exercicio  x Real"
Local cPerg   := "M1C130"
Local aPerg := SmPergunte(cPerg)
Local Tamanho := "G"
Local wnRel

If Pergunte(cPerg,.T.)
	If FindFunction("TRepInUse") .And. TRepInUse()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressão                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:= ReportDef("M1C130")
		oReport:PrintDialog()
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Executa relatorio                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		wnRel:= SetPrint("SM1C130",STR0001,"M1C130",132,.F.,.T.)   //"Relacao de Tributos"
		
		SetDefault()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime relatorio                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RptStatus({|lEnd| C130IMP(@lEnd,cTitulo,wnRel,Tamanho)},STR0001) //"Relacao de Tributos"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza impressao               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		EndPrint()
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  02/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição do objeto do relatório personalizável e das      º±±
±±º          ³ seções que serão utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
Local oReport
Local oSection1 //Cabecalho
Local oSection2 //Titulo
Local oSection3 //Tributos de Entradas/Saida
Local oSection4 //Cabecalho de Entrada/Saida

oReport:= TReport():New("SM1C130",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Relação de Tributos"

oReport:SetPortrait()      //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cabecalho                    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1)
oSection1 := TRSection():New(oReport,STR0042,{""},,,,,,.F.)//"Cabeçalho"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)
oSection1:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSection1,"cCabecalho"    ,"",StrTran(STR0001,":","")  ,/*Picture*/                     ,25         ,/*lPixel*/,{|| "" })
oSection1:Cell("cCabecalho"):SetCellBreak(.T.)
TRCell():New(oSection1,"dPeriodo"      ,"",StrTran(STR0035,":","")  ,/*Picture*/                     ,35         ,/*lPixel*/,{|| DTOC(MV_PAR01)+" - "+DTOC(MV_PAR02) })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³"Doc. Entrada"                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(2)
oSection2 := TRSection():New(oReport,STR0044,{"SF1"},,,,,,.F.)
oSection2:SetTotalInLine(.F.)
oSection2:SetLineStyle(.T.)

//Primeiro
TRCell():New(oSection2,"cSintetico"    ,"",StrTran(STR0022,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"cPessoa"       ,"",StrTran(STR0023,":","")      ,/*Picture*/                     ,80         ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"cFornec"       ,"",StrTran(STR0031,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"cCliente"      ,"",StrTran(STR0032,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"cDocEntrad"    ,"",StrTran(STR0024,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
//Segundo
TRCell():New(oSection2,"cSerie"        ,"",StrTran(STR0025,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"cTipo"         ,"",StrTran(STR0027,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
oSection2:Cell("cTipo"):SetCellBreak(.T.)
TRCell():New(oSection2,"cDTEmissao"    ,"",StrTran(STR0028,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"cCliFor"       ,"",StrTran(STR0023,":","")      ,/*Picture*/                     ,80         ,/*lPixel*/,{|| "" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³"Doc. Saída"                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(3)
oSection3 := TRSection():New(oReport,STR0040,{"SF2"},,,,,,.F.)
oSection3:SetTotalInLine(.F.)
oSection3:SetLineStyle(.T.)

//Primeiro
TRCell():New(oSection3,"cSintetico"    ,"",StrTran(STR0022,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
TRCell():New(oSection3,"cPessoa"       ,"",StrTran(STR0023,":","")      ,/*Picture*/                     ,80         ,/*lPixel*/,{|| "" })
TRCell():New(oSection3,"cFornec"       ,"",StrTran(STR0031,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
TRCell():New(oSection3,"cCliente"      ,"",StrTran(STR0032,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
TRCell():New(oSection3,"cDocSaida"     ,"",StrTran(STR0029,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
//Segundo
TRCell():New(oSection3,"cSerie"        ,"",StrTran(STR0025,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
TRCell():New(oSection3,"cTipo"         ,"",StrTran(STR0027,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
oSection3:Cell("cTipo"):SetCellBreak(.T.)
TRCell():New(oSection3,"cDTEmissao"    ,"",StrTran(STR0028,":","")      ,/*Picture*/                     ,10         ,/*lPixel*/,{|| "" })
TRCell():New(oSection3,"cCliFor"       ,"",StrTran(STR0023,":","")      ,/*Picture*/                     ,80         ,/*lPixel*/,{|| "" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tributos de Entradas/Saida   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(3)
oSection4 := TRSection():New(oReport,STR0041,{""},,,,,,.F.)//"Tributos de Entradas/Saida"
oSection4:SetTotalInLine(.F.)
oSection4:SetLineStyle(.T.)
oSection4:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSection4,"cICMSC"         ,"SF1",StrTran(STR0004,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco1"       ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cICMSD"         ,"SF2",StrTran(STR0005,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cICMSD"):SetCellBreak(.T.)
TRCell():New(oSection4,"cICMSRetC"      ,"SF1",StrTran(STR0006,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco2"       ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cICMSRetD"      ,"SF2",StrTran(STR0007,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cICMSRetD"):SetCellBreak(.T.)
TRCell():New(oSection4,"cICMSForaC"     ,"SF1",StrTran(STR0046,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco2"       ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cICMSForaD"     ,"SF2",StrTran(STR0047,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cICMSForaD"):SetCellBreak(.T.)
TRCell():New(oSection4,"cICMSDentroC"   ,"SF1",StrTran(STR0048,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco2"       ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cICMSDentroD"   ,"SF2",StrTran(STR0049,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cICMSDentroD"):SetCellBreak(.T.)
TRCell():New(oSection4,"cIPIC"          ,"SF2",StrTran(STR0008,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco3"       ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cIPID"          ,"SF2",StrTran(STR0009,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cIPID"):SetCellBreak(.T.)
TRCell():New(oSection4,"cISSC"          ,"SF1",StrTran(STR0010,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco4"       ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cISSD"          ,"SF2",StrTran(STR0011,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cISSD"):SetCellBreak(.T.)
TRCell():New(oSection4,"cPISC"          ,"SF1",StrTran(STR0012,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco5"       ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cPISD"          ,"SF2",StrTran(STR0013,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cPISD"):SetCellBreak(.T.)
TRCell():New(oSection4,"cCOFINSC"       ,"SF1",StrTran(STR0014,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco6"       ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cCOFINSD"       ,"SF2",StrTran(STR0015,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cCOFINSD"):SetCellBreak(.T.)
TRCell():New(oSection4,"cINSSC"         ,"SF1",StrTran(STR0016,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco7"       ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cINSSD"         ,"SF2",StrTran(STR0017,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cINSSD"):SetCellBreak(.T.)
TRCell():New(oSection4,"cIRRFC"         ,"SF1",StrTran(STR0018,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco8"       ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cIRRFD"         ,"SF2",StrTran(STR0019,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cIRRFD"):SetCellBreak(.T.)
TRCell():New(oSection4,"cCSLLC"         ,"SF1",StrTran(STR0020,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco9"       ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cCSLLD"         ,"SF2",StrTran(STR0021,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cCSLLD"):SetCellBreak(.T.)
TRCell():New(oSection4,"cFunRC"         ,"SF1",StrTran(STR0036,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco10"      ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cFunRD"         ,"SF2",StrTran(STR0037,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cFunRD"):SetCellBreak(.T.)
TRCell():New(oSection4,"cTotCred"       ,"SF1",StrTran(STR0038,":","")      ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cEspaco11"      ,"",""                              ,/*Picture*/                     ,15         ,/*lPixel*/,{|| "" })
TRCell():New(oSection4,"cTotDebt"       ,"SF2",StrTran(STR0039 ,":","")     ,"@E 99,999,999,999.99"          ,25         ,/*lPixel*/,{|| "" })
oSection4:Cell("cTotDebt"):SetCellBreak(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Entradas\Saidas				 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(4)
oSection4 := TRSection():New(oReport,STR0043,{""},,,,,,.T.)// Entradas\Saidas	
oSection4:SetTotalInLine(.F.)
oSection4:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSection4,"cEntrada"       ,"",STR0002                    ,"@!"                            ,65        ,/*lPixel*/,{|| "" })
oSection4:Cell("cEntrada"):Hide()
TRCell():New(oSection4,"cSaida"         ,"",STR0003                    ,"@!"                            ,50        ,/*lPixel*/,{|| "" })
oSection4:Cell("cSaida"):Hide()

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  02/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oSec1      := oReport:Section(1)
Local oSec2      := oReport:Section(2)
Local oSec3      := oReport:Section(3)
Local oSec4      := oReport:Section(4)
Local aTotal     := {}
Local lEnt       := .F.
Local lSai       := .F.
Local nTotDebt   := 0
Local nTotCred   := 0
Local cChave     := ""
Local nX         := 0
Local lSetPrint  := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica layout ,executa processamento das notas  ³
//³ e monta array totalizador                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case MV_PAR04 = 1//Sintetico - Agrupa todas notas
		If MV_PAR03 != 2//Entradas
			ProcRegs("SF1","SD1","","SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO","SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO",aTotal,1,lSetPrint,oReport)
		EndIf
		If MV_PAR03 != 1//Saida
			ProcRegs("SF2","SD2","","SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO","SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO",aTotal,2,lSetPrint,oReport)
		EndIf
	Case MV_PAR04 = 2//Pessoa - Agrupa por pessoa
		If MV_PAR03 != 2//Entradas
			ProcRegs("SF1","SD1","F1_PESSOA","SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO","SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO",aTotal,1,lSetPrint,oReport)
		EndIf
		If MV_PAR03 != 1//Saidas
			ProcRegs("SF2","SD2","F2_PESSOA","SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO","SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO",aTotal,2,lSetPrint,oReport)
		EndIf
	Case MV_PAR04 = 3//Analitico - Exibe todas as notas
		If MV_PAR03 != 2//Entradas
			ProcRegs("SF1","SD1","'E'+F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO","SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO","SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO",aTotal,1,lSetPrint,oReport)
		EndIf
		If MV_PAR03 != 1//Saidas
			ProcRegs("SF2","SD2","'S'+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO","SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO","SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO",aTotal,2,lSetPrint,oReport)
		EndIf
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita campos que nao serao usados            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case MV_PAR04 = 1//Sintetico
		oSec2:Cell("cPessoa"):Disable()
		oSec2:Cell("cDocEntrad"):Disable()
		oSec2:Cell("cSerie"):Disable()
		oSec2:Cell("cTipo"):Disable()
		oSec2:Cell("cDTEmissao"):Disable()
		oSec2:Cell("cCliFor"):Disable()
		oSec2:Cell("cFornec"):Disable()
		oSec2:Cell("cCliente"):Disable()
		
		oSec3:Cell("cSintetico"):Disable()
		oSec3:Cell("cPessoa"):Disable()
		oSec3:Cell("cDocSaida"):Disable()
		oSec3:Cell("cSerie"):Disable()
		oSec3:Cell("cTipo"):Disable()
		oSec3:Cell("cDTEmissao"):Disable()
		oSec3:Cell("cCliFor"):Disable()
		oSec3:Cell("cFornec"):Disable()
		oSec3:Cell("cCliente"):Disable()
	Case MV_PAR04 = 2//Pessoa
		oSec2:Cell("cSintetico"):Disable()
		oSec2:Cell("cDocEntrad"):Disable()
		oSec2:Cell("cSerie"):Disable()
		oSec2:Cell("cTipo"):Disable()
		oSec2:Cell("cDTEmissao"):Disable()
		oSec2:Cell("cCliFor"):Disable()
		
		oSec3:Cell("cSintetico"):Disable()
		oSec3:Cell("cDocSaida"):Disable()
		oSec3:Cell("cSerie"):Disable()
		oSec3:Cell("cTipo"):Disable()
		oSec3:Cell("cDTEmissao"):Disable()
		oSec3:Cell("cCliFor"):Disable()
	Case MV_PAR04 = 3//Analitico
		oSec2:Cell("cSintetico"):Disable()
		oSec2:Cell("cPessoa"):Disable()
		oSec2:Cell("cFornec"):Disable()
		oSec2:Cell("cCliente"):Disable()

		If MV_PAR03 == 2//Saida
			oSec2:Cell("cDocEntrad"):Disable()
		ElseIf MV_PAR03 == 1//Entrada
			oSec3:Cell("cDocSaida"):Disable()
		EndIf

		oSec3:Cell("cSintetico"):Disable()
		oSec3:Cell("cPessoa"):Disable()
		oSec3:Cell("cFornec"):Disable()
		oSec3:Cell("cCliente"):Disable()
End

If MV_PAR05 == 2	
	oSec4:Cell("cICMSD"):Disable()
	oSec4:Cell("cEspaco1"):Disable()
	oSec4:Cell("cICMSC"):Disable()
EndIf
If MV_PAR06 == 2
	oSec4:Cell("cICMSRetD"):Disable()
	oSec4:Cell("cEspaco2"):Disable()
	oSec4:Cell("cICMSRetC"):Disable()
	
	oSec4:Cell("cICMSForaD"):Disable()
	oSec4:Cell("cEspaco2"):Disable()
	oSec4:Cell("cICMSForaC"):Disable()
	
	oSec4:Cell("cICMSDentroD"):Disable()
	oSec4:Cell("cEspaco2"):Disable()
	oSec4:Cell("cICMSDentroC"):Disable()
EndIf
If MV_PAR07 == 2
	oSec4:Cell("cIPID"):Disable()
	oSec4:Cell("cEspaco3"):Disable()
	oSec4:Cell("cIPIC"):Disable()
EndIf
If MV_PAR08 == 2
	oSec4:Cell("cISSD"):Disable()
	oSec4:Cell("cEspaco4"):Disable()
	oSec4:Cell("cISSC"):Disable()
EndIf
If MV_PAR09 == 2
	oSec4:Cell("cPISD"):Disable()
	oSec4:Cell("cEspaco5"):Disable()
	oSec4:Cell("cPISC"):Disable()
EndIf
If MV_PAR10 == 2
	oSec4:Cell("cCOFINSD"):Disable()
	oSec4:Cell("cEspaco6"):Disable()
	oSec4:Cell("cCOFINSC"):Disable()
EndIf
If MV_PAR11 == 2
	oSec4:Cell("cINSSD"):Disable()
	oSec4:Cell("cEspaco7"):Disable()
	oSec4:Cell("cINSSC"):Disable()
EndIf
If MV_PAR12 == 2
	oSec4:Cell("cIRRFD"):Disable()
	oSec4:Cell("cEspaco8"):Disable()
	oSec4:Cell("cIRRFC"):Disable()
EndIf
If MV_PAR13 == 2
	oSec4:Cell("cCSLLD"):Disable()
	oSec4:Cell("cEspaco9"):Disable()
	oSec4:Cell("cCSLLC"):Disable()
EndIf
If MV_PAR14 == 2
	oSec4:Cell("cFunRD"):Disable()
	oSec4:Cell("cEspaco10"):Disable()
	oSec4:Cell("cFunRC"):Disable()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime cabecalho        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:Init()
oSec1:PrintLine()
oSec1:Finish()

If MV_PAR04 = 1//se o relatório for Sintetico imprime título
	oSec2:Init()
	oSec2:PrintLine()
	oSec2:Finish()
	
	oSec3:Init()
	oSec3:PrintLine()
	oSec3:Finish()
	
	lEnt := (MV_PAR03 != 2)//Exibe Entradas
	lSai := (MV_PAR03 != 1)//Exibe Saidas
EndIf

lEnt := (MV_PAR03 != 2)//Exibe Entradas
lSai := (MV_PAR03 != 1)//Exibe Saidas

For nX:=1 To Len(aTotal)
	Do Case
		Case MV_PAR04 = 2//Pessoa
		
			If lEnt
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona na pessoa          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SA1->(dbGoTop())
				SA1->(dbSetOrder(1))
				If SA1->(dbSeek(xFilial("SA1")+AllTrim(aTotal[nx,NPOSGRP])))
					lEnt := (SA1->A1_FORNEC  == "S" .And. (MV_PAR03 != 2))//Fornecedor					
				EndIf
				oSec2:Init()
				oSec2:Cell("cPessoa"):SetValue(Alltrim(SA1->A1_PESSOA) + " - " + Substr(SA1->A1_NOME,1,70))
				oSec2:Cell("cCliente"):SetValue(Iif(SA1->A1_CLIENTE == "S","SIM","NÃO"))
				oSec2:Cell("cFornec"):SetValue(Iif(SA1->A1_FORNEC == "S","SIM","NÃO"))
				oSec2:PrintLine()//imprime o titulo baseado na pessoa
				oSec2:Finish()
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona na pessoa          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SA1->(dbGoTop())
				SA1->(dbSetOrder(1))
				If SA1->(dbSeek(xFilial("SA1")+AllTrim(aTotal[nx,NPOSGRP])))
					lSai := (SA1->A1_CLIENTE == "S" .And. (MV_PAR03 != 1))//Cliente
				EndIf
				oSec3:Init()
				oSec3:Cell("cPessoa"):SetValue(Alltrim(SA1->A1_PESSOA) + " - " + Substr(SA1->A1_NOME,1,70))
				oSec3:Cell("cCliente"):SetValue(Iif(SA1->A1_CLIENTE == "S","SIM","NÃO"))
				oSec3:Cell("cFornec"):SetValue(Iif(SA1->A1_FORNEC == "S","SIM","NÃO"))
				oSec3:PrintLine()//imprime o titulo baseado na pessoa
				oSec3:Finish()
			EndIf
		Case MV_PAR04 = 3//Analitico
			lEnt := (substr(aTotal[nx,NPOSGRP],1,1) == "E" .And. (MV_PAR03 != 2))//Entrada
			lSai := (substr(aTotal[nx,NPOSGRP],1,1) == "S" .And. (MV_PAR03 != 1))//Saida
			
			cChave := SubStr(aTotal[nx,NPOSGRP],2,len(aTotal[nx,NPOSGRP])-1)
			
			If lEnt
				oSec2:Cell("cSerie"     ):Enable()
				oSec2:Cell("cTipo"      ):Enable()
				oSec2:Cell("cDTEmissao"):Enable()
				oSec2:Cell("cCliFor"    ):Enable()
				
				oSec3:Cell("cSerie"     ):Disable()
				oSec3:Cell("cTipo"      ):Disable()
				oSec3:Cell("cDTEmissao"):Disable()
				oSec3:Cell("cCliFor"    ):Disable()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona no documento          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SF1->(dbGoTop())
				SF1->(dbSetOrder(1))
				oSec2:Init()
				If SF1->(dbSeek(xFilial("SF1")+SubStr(aTotal[nx,NPOSGRP],2,len(aTotal[nx,NPOSGRP])-1)))//Imprime data de emissao
					If MV_PAR03 == 3
						oSec2:Cell("cDocEntrad"):Enable()
					EndIf
					oSec2:Cell("cDocEntrad"):SetValue(SF1->F1_DOC)
					oSec2:Cell("cSerie"):SetValue(SF1->F1_SERIE)
					oSec2:Cell("cTipo"):SetValue(SF1->F1_TIPO)
					oSec2:Cell("cDTEmissao"):SetValue(SF1->F1_EMISSAO)
					oSec2:Cell("cCliFor"):SetValue(Alltrim(SF1->F1_PESSOA) + " - " + SubStr(Posicione("SA1",1,SF1->F1_PESSOA,"A1_NOME"),1,70))
					oSec2:PrintLine()//imprime titulo com os detalhes
					If MV_PAR03 == 3
						oSec2:Cell("cDocEntrad"):Disable()
					EndIf
					oSec2:Finish()
				EndIf
			Else
				oSec3:Cell("cSerie"     ):Enable()
				oSec3:Cell("cTipo"      ):Enable()
				oSec3:Cell("cDTEmissao"):Enable()
				oSec3:Cell("cCliFor"    ):Enable()

				oSec2:Cell("cSerie"     ):Disable()
				oSec2:Cell("cTipo"      ):Disable()
				oSec2:Cell("cDTEmissao"):Disable()
				oSec2:Cell("cCliFor"    ):Disable()

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona no documento          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				SF2->(dbGoTop())
				SF2->(dbSetOrder(1))
				oSec3:Init()
				If SF2->(dbSeek(xFilial("SF2")+SubStr(aTotal[nx,NPOSGRP],2,len(aTotal[nx,NPOSGRP])-1)))//Imprime data de emissao
					If MV_PAR03 == 3
						oSec3:Cell("cDocSaida"):Enable()
					EndIf
					oSec3:Cell("cDocSaida"):SetValue(SF2->F2_DOC)
					oSec3:Cell("cSerie"):SetValue(SF2->F2_SERIE)
					oSec3:Cell("cTipo"):SetValue(SF2->F2_TIPO)
					oSec3:Cell("cDTEmissao"):SetValue(SF2->F2_EMISSAO)
					oSec3:Cell("cCliFor"):SetValue(Alltrim(SF2->F2_PESSOA) + " - " + SubStr(Posicione("SA1",1,SF2->F2_PESSOA,"A1_NOME"),1,70))
					oSec3:PrintLine()
					If MV_PAR03 == 3
						oSec3:Cell("cDocSaida"):Disable()
					EndIf
					oSec3:Finish()
				EndIf
			EndIf
	End
	
	oSec4:Init()
	//inicia os valores dos totalizadores zerados.
	oSec4:Cell("cTotDebt"):SetValue(nTotCred)
	oSec4:Cell("cTotCred"):SetValue(nTotDebt)
	If lEnt//Imprime entrada
		oSec4:Cell("cICMSC"):SetValue(aTotal[nx,1,1])
		oSec4:Cell("cICMSRetC"):SetValue(aTotal[nx,2,1])
		oSec4:Cell("cICMSForaC"):SetValue(aTotal[nx,3,1])
		oSec4:Cell("cICMSDentroC"):SetValue(aTotal[nx,4,1])
		oSec4:Cell("cIPIC"):SetValue(aTotal[nx,5,1])
		oSec4:Cell("cISSC"):SetValue(aTotal[nx,6,1])
		oSec4:Cell("cPISC"):SetValue(aTotal[nx,7,1])
		oSec4:Cell("cCOFINSC"):SetValue(aTotal[nx,8,1])
		oSec4:Cell("cINSSC"):SetValue(aTotal[nx,9,1])
		oSec4:Cell("cIRRFC"):SetValue(aTotal[nx,10,1])
		oSec4:Cell("cCSLLC"):SetValue(aTotal[nx,11,1])
		oSec4:Cell("cFunRC"):SetValue(aTotal[nx,12,1])
		nTotDebt := aTotal[nx,1,1] + aTotal[nx,2,1] + aTotal[nx,3,1] + aTotal[nx,4,1] + aTotal[nx,5,1] +;
					aTotal[nx,6,1] + aTotal[nx,7,1] + aTotal[nx,8,1] + aTotal[nx,9,1] + aTotal[nx,10,1] +;
					aTotal[nx,11,1] + aTotal[nx,12,1]
		oSec4:Cell("cTotCred"):SetValue(nTotDebt)
		
		If MV_PAR04 = 3 .Or. lSai != .T.
			oSec4:Cell("cICMSD"):SetValue(0)
			oSec4:Cell("cICMSRetD"):SetValue(0)
			oSec4:Cell("cICMSForaD"):SetValue(0)
			oSec4:Cell("cICMSDentroD"):SetValue(0)
			oSec4:Cell("cIPID"):SetValue(0)
			oSec4:Cell("cISSD"):SetValue(0)
			oSec4:Cell("cPISD"):SetValue(0)
			oSec4:Cell("cCOFINSD"):SetValue(0)
			oSec4:Cell("cINSSD"):SetValue(0)
			oSec4:Cell("cIRRFD"):SetValue(0)
			oSec4:Cell("cCSLLD"):SetValue(0)
			oSec4:Cell("cFunRD"):SetValue(0)
		EndIf
	EndIf
	If lSai//Imprime saida		
		oSec4:Cell("cICMSD"):SetValue(aTotal[nx,1,2])
		oSec4:Cell("cICMSRetD"):SetValue(aTotal[nx,2,2])
		oSec4:Cell("cICMSForaD"):SetValue(aTotal[nx,3,2])
		oSec4:Cell("cICMSDentroD"):SetValue(aTotal[nx,4,2])
		oSec4:Cell("cIPID"):SetValue(aTotal[nx,5,2])
		oSec4:Cell("cISSD"):SetValue(aTotal[nx,6,2])
		oSec4:Cell("cPISD"):SetValue(aTotal[nx,7,2])
		oSec4:Cell("cCOFINSD"):SetValue(aTotal[nx,8,2])
		oSec4:Cell("cINSSD"):SetValue(aTotal[nx,9,2])
		oSec4:Cell("cIRRFD"):SetValue(aTotal[nx,10,2])
		oSec4:Cell("cCSLLD"):SetValue(aTotal[nx,11,2])
		oSec4:Cell("cFunRD"):SetValue(aTotal[nx,12,2])
		nTotCred := aTotal[nx,1,2] + aTotal[nx,2,2] + aTotal[nx,3,2] + aTotal[nx,4,2] + aTotal[nx,5,2] +;
					aTotal[nx,6,2] + aTotal[nx,7,2] + aTotal[nx,8,2] + aTotal[nx,9,2] + aTotal[nx,10,2] +;
					aTotal[nx,11,2] + aTotal[nx,12,2]
		oSec4:Cell("cTotDebt"):SetValue(nTotCred)
		
		If MV_PAR04 = 3 .Or. lEnt != .T.
			oSec4:Cell("cICMSC"):SetValue(0)
			oSec4:Cell("cICMSRetC"):SetValue(0)
			oSec4:Cell("cICMSForaC"):SetValue(0)
			oSec4:Cell("cICMSDentroC"):SetValue(0)
			oSec4:Cell("cIPIC"):SetValue(0)
			oSec4:Cell("cISSC"):SetValue(0)
			oSec4:Cell("cPISC"):SetValue(0)
			oSec4:Cell("cCOFINSC"):SetValue(0)
			oSec4:Cell("cINSSC"):SetValue(0)
			oSec4:Cell("cIRRFC"):SetValue(0)
			oSec4:Cell("cCSLLC"):SetValue(0)
			oSec4:Cell("cFunRC"):SetValue(0)
		EndIf
	EndIf
	//imprime os valores de tributos
	oSec4:PrintLine()
	oSec4:Finish()
	nTotCred := 0
	nTotDebt := 0
	oSec4:Cell("cTotDebt"):SetValue(nTotCred)
	oSec4:Cell("cTotCred"):SetValue(nTotDebt)	
Next

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³C130IMP  ³ Autor ³ Marcelo Custodio       ³ Data ³23.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa impressao do relatorio                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³C130IMP(lExp01,cExp02,oExp03,cExp04)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lExp01 = Informa se o relatorio foi cancelado     	      ³±±
±±³			 ³ cExp02 = Titulo do relatorio							      ³±±
±±³			 ³ oExp03 = Objeto do relatorio                               ³±±
±±³			 ³ cExp04 = Tamanho do relatorio                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function C130IMP(lEnd,cTitulo,wnRel,Tamanho)
Local cCabec1   := ""
Local cCabec2   := ""
Local nLin      := 0
Local cNomeprog := "SM1C130"
//Local Tamanho   := "G"
Local aTotal    := {}
Local aImprime  := {}
//Local nPos      := 0
Local nX        := 0
Local nY        := 0
Local lEnt      := .F.
Local lSai      := .F.
Local cChave    := ""
//Local nLinBck   := 0
Local nCol      := 0
//Local cPict  
Local nTotEntrada:=0
Local nTotSaida:=0 
Local cChaveTipo := ""  
Local lSetPrint  := .T.
Local lImpSaiTot := .F.     //Imprime total de saída? 
Local lImpEntTot := .F.		//Imprime total de entrada? 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta cabecalho                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCabec1 := STR0002+Space(70-len(STR0002))+STR0003//"ENTRADAS                                                              SAIDAS"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime cabecalho                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)+1

@ nLin,000 PSAY OemToAnsi(STR0001)//"Relação de Tributos"
nLin++
nLin++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica layout ,executa processamento das notas  '³
//³ e monta array totalizador                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case MV_PAR04 = 1//Sintetico - Agrupa todas notas
		If MV_PAR03 != 2//Entradas
			ProcRegs("SF1","SD1","","SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO","SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO",aTotal,1,lSetPrint)
		EndIf
		If MV_PAR03 != 1//Saida
			ProcRegs("SF2","SD2","","SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO","SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO",aTotal,2,lSetPrint)
		EndIf
	Case MV_PAR04 = 2//Pessoa - Agrupa por pessoa
		If MV_PAR03 != 2//Entradas
			ProcRegs("SF1","SD1","F1_PESSOA","SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO","SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO",aTotal,1,lSetPrint)
		EndIf
		If MV_PAR03 != 1//Saidas
			ProcRegs("SF2","SD2","F2_PESSOA","SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO","SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO",aTotal,2,lSetPrint)
		EndIf
	Case MV_PAR04 = 3//Analitico - Exibe todas as notas
		If MV_PAR03 != 2//Entradas
			ProcRegs("SF1","SD1","'E'+F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO","SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO","SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO",aTotal,1,lSetPrint)
		EndIf
		If MV_PAR03 != 1//Saidas
			ProcRegs("SF2","SD2","'S'+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO","SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO","SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO",aTotal,2,lSetPrint)
		EndIf
EndCase

aImprime := Array(NTOTIMP)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria array com a estrutura da impressao           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aImprime[NPOSICMS] := {MV_PAR05,STR0004,STR0005,FieldDic("F1_VALICM" ,SD_FPICTURE,"SF1"),FieldDic("F2_VALICM" ,SD_FPICTURE,"SF2")}//"ICMS        (Crédito): ","ICMS        (Débito): "
aImprime[NPOSICRT] := {MV_PAR06,STR0006,STR0007,FieldDic("F1_ICMSRET",SD_FPICTURE,"SF1"),FieldDic("F2_ICMSRET",SD_FPICTURE,"SF2")}//"ICMS Retido (Crédito): ","ICMS Retido (Débito): "
aImprime[NPOSICFE] := {MV_PAR06,STR0046,STR0007,FieldDic("F1_VALCMP",SD_FPICTURE,"SF1"),FieldDic("F2_VALCMP",SD_FPICTURE,"SF2")}//"ICMS Difal Fora   (Crédito): ","ICMS Difal Fora   (Débito): "
aImprime[NPOSICDE] := {MV_PAR06,STR0048,STR0007,FieldDic("F1_VALCMP",SD_FPICTURE,"SF1"),FieldDic("F2_VALCMP",SD_FPICTURE,"SF2")}//"ICMS Difal Dentro (Crédito): ","ICMS Difal Dentro (Débito): "
aImprime[NPOSIPI]  := {MV_PAR07,STR0008,STR0009,FieldDic("F1_VALIPI" ,SD_FPICTURE,"SF1"),FieldDic("F2_VALIPI" ,SD_FPICTURE,"SF2")}//"IPI               (Crédito): ","IPI         (Débito): "
aImprime[NPOSISS]  := {MV_PAR08,STR0010,STR0011,FieldDic("F1_ISS"    ,SD_FPICTURE,"SF1"),FieldDic("F2_ISS"    ,SD_FPICTURE,"SF2")}//"ISS               (Crédito): ","ISS         (Débito): "
aImprime[NPOSPIS]  := {MV_PAR09,STR0012,STR0013,FieldDic("D1_VALPIS" ,SD_FPICTURE,"SD1"),FieldDic("D2_VALPIS" ,SD_FPICTURE,"SD2")}//"PIS               (Crédito): ","PIS         (Débito): "
aImprime[NPOSCOFI] := {MV_PAR10,STR0014,STR0015,FieldDic("D1_VALCOF" ,SD_FPICTURE,"SD1"),FieldDic("D2_VALCOF" ,SD_FPICTURE,"SD2")}//"COFINS      (Crédito): ","COFINS      (Débito): "
aImprime[NPOSINSS] := {MV_PAR11,STR0016,STR0017,FieldDic("F1_INSS"   ,SD_FPICTURE,"SF1"),FieldDic("F2_INSS"   ,SD_FPICTURE,"SF2")}//"INSS        (Crédito): ","INSS        (Débito): "
aImprime[NPOSIRRF] := {MV_PAR12,STR0018,STR0019,FieldDic("F1_IRRF"   ,SD_FPICTURE,"SF1"),FieldDic("F2_IRRF"   ,SD_FPICTURE,"SF2")}//"IRRF        (Crédito): ","IRRF        (Débito): "
aImprime[NPOSCSLL] := {MV_PAR13,STR0020,STR0021,FieldDic("D1_VALCSLL",SD_FPICTURE,"SD1"),FieldDic("D2_VALCSLL",SD_FPICTURE,"SD2")}//"CSLL        (Crédito): ","CSLL        (Débito): "
aImprime[NPOSFUN]  := {MV_PAR14,STR0036,STR0037,FieldDic("F1_CONTSOC",SD_FPICTURE,"SF1"),FieldDic("F2_CONTSOC",SD_FPICTURE,"SF2")}//"FUNRURAL    (Crédito): ","CONTSOC        (Débito): "
	
@ nLin,000 PSAY OemToAnsi(STR0035)+DTOC(MV_PAR01)+" - "+DTOC(MV_PAR02)//"Período: "	
nLin++
nLin++


For nx:=1 to len(aTotal)

	If nLin > _nMaxLin//Imprime Cabecalho
		nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)+1
	EndIf
	
	If lEnd
		nLin++
		@ nLin,001 PSAY OemToAnsi(STR0030) // "CANCELADO PELO OPERADOR"
		Exit
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica layout e imprime resultados              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do Case
		Case MV_PAR04 = 1//Sintetico
			@ nLin,000 PSAY OemToAnsi(STR0022)//"Sintético: "
			lEnt := (MV_PAR03 != 2)//Exibe Entradas
			lSai := (MV_PAR03 != 1)//Exibe Saidas
		Case MV_PAR04 = 2//Pessoa
			@ nLin,000 PSAY OemToAnsi(STR0023+aTotal[nx,NPOSGRP])//"Pessoa: "

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona na pessoa          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SA1->(dbGoTop())
			SA1->(dbSetOrder(1))
			If SA1->(dbSeek(xFilial("SA1")+AllTrim(aTotal[nx,NPOSGRP])))
				lEnt := (SA1->A1_FORNEC  == "S" .And. (MV_PAR03 != 2))//Fornecedor
				lSai := (SA1->A1_CLIENTE == "S" .And. (MV_PAR03 != 1))//Cliente
				@ nLin,017 PSAY SUBSTR(SA1->A1_NOME,1,70)
				@ nLin,090 PSAY STR0031+If(lEnt,STR0033,STR0034)+Space(10)+STR0032+If(lSai,STR0033,STR0034)//Fornecedor/Cliente
			EndIf
		Case MV_PAR04 = 3//Analitico
			lEnt := (substr(aTotal[nx,NPOSGRP],1,1) == "E" .And. (MV_PAR03 != 2))//Entrada
			lSai := (substr(aTotal[nx,NPOSGRP],1,1) == "S" .And. (MV_PAR03 != 1))//Saida
			
			cChave := SubStr(aTotal[nx,NPOSGRP],2,len(aTotal[nx,NPOSGRP])-1)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Exibe chave do documento     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lEnt
				nTam := FieldDic("F1_DOC",SD_FSIZE,"SF1")
				@ nLin,000 PSAY OemToAnsi(STR0024 + substr(cChave,1,nTam))//"Documento de Entrada: "
				cChave      := subStr(cChave,nTam+1,len(cChave)-nTam)
				cChaveTipo := Substr(cChave,1,nTam)
				nCol := 24+nTam
				
				nTam := FieldDic("F1_SERIE",SD_FSIZE,"SF1")
				@ nLin,nCol PSAY OemToAnsi(STR0025 + substr(cChave,1,nTam))//"Série: "
				cChave := subStr(cChave,nTam+1,len(cChave)-nTam)
				nCol += 9+nTam

				
				nTam := FieldDic("F1_TIPO",SD_FSIZE,"SF1")
								
				SF1->(dbSetOrder(1))
				SF1->(MsSeek(xFilial("SF1")+SubStr(aTotal[nx,NPOSGRP],2,len(aTotal[nx,NPOSGRP])-1)))				
				@ nLin,nCol PSAY OemToAnsi(STR0027 + SF1->F1_TIPO)//"Tipo: "
				nCol += 8+nTam

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona no documento          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SF1->(dbGoTop())
				SF1->(dbSetOrder(1))
				If SF1->(dbSeek(xFilial("SF1")+SubStr(aTotal[nx,NPOSGRP],2,len(aTotal[nx,NPOSGRP])-1)))//Imprime data de emissao
					nLin++
					@ nLin,000 PSAY OemToAnsi(STR0028 + DTOC(SF1->F1_EMISSAO))//"Data de Emissão: "

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona na pessoa             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
					SA1->(dbGoTop())
					SA1->(dbSetOrder(1))
					If SA1->(dbSeek(xFilial("SA1")+SF1->F1_PESSOA))
						@ nLin,030 PSAY OemToAnsi(STR0026 + SF1->F1_PESSOA + " - " +SUBSTR(SA1->A1_NOME,1,70))//"Pessoa: "
					EndIF
				EndIf
			Else
				nTam := FieldDic("F2_DOC",SD_FSIZE,"SF2")
				@ nLin,000 PSAY OemToAnsi(STR0029 + substr(cChave,1,nTam))//"Documento de Saída: "
				cChave := subStr(cChave,nTam+1,len(cChave)-nTam)
				nCol := 22+nTam
				
				nTam := FieldDic("F2_SERIE",SD_FSIZE,"SF2")
				@ nLin,nCol PSAY OemToAnsi(STR0025 + substr(cChave,1,nTam))//"Série: "
				cChave := subStr(cChave,nTam+1,len(cChave)-nTam)
				nCol += 9+nTam
				
				nTam := FieldDic("F2_PESSOA",SD_FSIZE,"SF2")
				@ nLin,nCol PSAY OemToAnsi(STR0025 +substr(cChave,1,nTam))//"Pessoa: "
				cChave := subStr(cChave,nTam+1,len(cChave)-nTam)
				nCol += 10+nTam
				
				nTam := FieldDic("F2_TIPO",SD_FSIZE,"SF2")					
				@ nLin,nCol PSAY OemToAnsi(STR0027 + cChave)//"Tipo: "
				nCol += 8+nTam

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona no documento          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				SF2->(dbGoTop())
				SF2->(dbSetOrder(1))
				If SF2->(dbSeek(xFilial("SF2")+SubStr(aTotal[nx,NPOSGRP],2,len(aTotal[nx,NPOSGRP])-1)))//Imprime data de emissao
					nLin++
					@ nLin,000 PSAY OemToAnsi(STR0028 + DTOC(SF2->F2_EMISSAO))//"Data de Emissão: "

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona na pessoa             ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
					SA1->(dbGoTop())            
					SA1->(dbSetOrder(1))
					If SA1->(dbSeek(xFilial("SA1")+SF2->F2_PESSOA))
						@ nLin,030 PSAY OemToAnsi(STR0026 + SF2->F2_PESSOA + " - " +SUBSTR(SA1->A1_NOME,1,70))//"Pessoa: "
					EndIF
				EndIf
			EndIf
	End Case
	nLin++
	nLin++

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Varre estrutura de impresao     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotEntrada :=0 
	nTotSaida   :=0
	For nY:=1 to len(aImprime)
		
        If aImprime[nY,1] == 1//Verifica impressao
			If lEnt//Imprime entrada
				lImpEntTot := .T.
				ImprVal(@nLin,000,aImprime[nY,2],aTotal[nx,nY,1],aImprime[nY,4],cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)		
		   		nTotEntrada += aTotal[nx,nY,1]

			EndIf
			If lSai//Imprime saida
				lImpSaiTot := .T.
				ImprVal(@nLin,070,aImprime[nY,3],aTotal[nx,nY,2],aImprime[nY,5],cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)		
			    nTotSaida +=aTotal[nx,nY,2]
			EndIf
			nLin++
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime cabecalho    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > _nMaxLin
			nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)+1
		EndIf
	Next         
	
	nLin++
			
	if (MV_PAR04 == 1 .Or. MV_PAR04 == 2) // sintetico ou pessoa
		
		If MV_PAR03 != 1 .And. lImpSaiTot//Entradas
			@ nLin  ,85 PSAY "Total: "
			@ nLin  ,93 PSAY nTotSaida   picture "@E 99,999,999,999.99"
		EndIf
		
		If MV_PAR03 != 2 .And. lImpEntTot//Saidas
			@ nLin  ,16 PSAY "Total: "
			@ nLin  ,24 PSAY nTotEntrada picture "@E 99,999,999,999.99" 
		EndIf 	 
			
	else // analitico           
		if (lEnt .And. lImpEntTot)
				@ nLin  ,16 PSAY "Total: "
				@ nLin  ,23 PSAY nTotEntrada picture "@E 99,999,999,999.99"
		elseIf (lSai .And. lImpSaiTot)
				@ nLin  ,85 PSAY "Total: "
				@ nLin  ,92 PSAY nTotSaida   picture "@E 99,999,999,999.99"  	 
		endif
	endIf
	
	
	nLin+=2  	 
	lImpEntTot := .F.
	lImpSaiTot := .F.
Next            

 
	
Return  


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ImprVal  ³ Autor ³ Marcelo Custodio       ³ Data ³23.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprime valor                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ImprVal(nExp01,nExp02,cExp03,nExp04,cExp05,cExp06,cExp07    ³±±
±±³          ³        cExp08,cExp09,cExp10)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp01 = Linha da impressao                       	      ³±±
±±³			 ³ nExp02 = Coluna da impressao							      ³±±
±±³			 ³ cExp03 = Titulo do imposto                                 ³±±
±±³			 ³ nExp04 = Valor do imposto                                  ³±±
±±³			 ³ cExp05 = Picture                                           ³±±
±±³			 ³ cExp06 = Titulo                                            ³±±
±±³			 ³ cExp07 = Cabecalho1                                        ³±±
±±³			 ³ cExp08 = Cabecalho2                                        ³±±
±±³			 ³ cExp09 = Nome da Rotina                                    ³±±
±±³			 ³ cExp10 = Tamanho do relatorio                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ImprVal(nLin,nCol,cTexto,nValor,cPict,cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)
	@ nLin,nCol PSAY OemToAnsi(cTexto+Transform(nValor,cPict))
	
	If nLin > _nMaxLin
		nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)+1
	EndIf
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ProcRegs ³ Autor ³ Marcelo Custodio       ³ Data ³23.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processa as notas de entrada/saida                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ImprVal(cExp01,cExp02,cExp03,cExp04,cExp05,aExp06,nExp07)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp01 = Alias Pai (SF1 - SF2)                    	      ³±±
±±³			 ³ cExp02 = Alias Filho (SD1 - SD2)         			      ³±±
±±³			 ³ cExp03 = Campos para agrupamento                           ³±±
±±³			 ³ cExp04 = Chave do arquivo pai                              ³±±
±±³			 ³ cExp05 = Chave do arquivo filho                            ³±±
±±³			 ³ aExp06 = Array contendo os valores totais                  ³±±
±±³			 ³ nExp07 = Indice do valor (1-Entrada,2-Saida)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ProcRegs(cAlias1,cAlias2,cGrupo,cChave1,cChave2,aTotal,nValor,lSetPrint,oReport)
Local cPref1 := SubStr(cAlias1,2,2)
Local cPref2 := SubStr(cAlias2,2,2)
Local nX     := 0
Local nPos   := 0
Local lFilSF1:= .F.
Local lFilSF2:= .F.
Local nValDIFAL := 0
Private cFilAlias1 
Private cFilAlias2

dbSelectArea(cAlias1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra as notas canceladas				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR15==1
dbSetOrder(1)
	If cAlias1=="SF1"
		cFilter := " F1_FILIAL        == '" + xFilial(cAlias1) + "' .And. "
		cFilter += " F1_STATUS        <> '" + "2"              +"' "
		If !lSetPrint
			cFilter += ".And. "+ IIF(!Empty(oReport:Section(2):GetAdvplExp('SF1')),oReport:Section(2):GetAdvplExp('SF1'),".T.")
		EndIf
		SF1->( dbSetFilter({|| &cFilter },cFilter)  ) 
		SF1->( dbGoTop() )
	Else
		cFilter := " F2_FILIAL        == '" + xFilial(cAlias1) + "' .And. "
		cFilter += " F2_STATUS        <> '" + "2"              +"' "
		If !lSetPrint
			cFilter += ".And."+ IIF(!Empty(oReport:Section(3):GetAdvplExp('SF2')),oReport:Section(3):GetAdvplExp('SF2'),".T.")
		EndIf
		SF2->( dbSetFilter({|| &cFilter },cFilter)  ) 
		SF2->( dbGoTop() )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona no alias pai e ordena pela data ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSetOrder(5)

(cAlias1)->(dbGoTop())
dbSeek(xFilial(cAlias1)+DTOS(MV_PAR01),.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre todos os registros a partir da data inicial ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilAlias1 := xFilial(cAlias1)
While (cAlias1)->&((cPref1)+"_FILIAL") == cFilAlias1 .And. ;
      !(cAlias1)->(Eof()) .And. (cAlias1)->&((cPref1)+"_EMISSAO") <= MV_PAR02
      
    If !lSetPrint
		If cAlias1 == "SF1"
			lFilSF1 := IIF(!Empty(oReport:Section(2):GetAdvplExp("SF1")),&(oReport:Section(2):GetAdvplExp("SF1")),.T.)
			If !lFilSF1
				(cAlias1)->(DbSkip())
				Loop
			EndIf
		EndIf
		
		If cAlias1 == "SF2"
			lFilSF2 := IIF(!Empty(oReport:Section(3):GetAdvplExp("SF2")),&(oReport:Section(3):GetAdvplExp("SF2")),.T.)
			If !lFilSF2
				(cAlias1)->(DbSkip())
				Loop
			EndIf
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe registro para o grupo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nPos := aScan(aTotal,{|x| x[NPOSGRP] == (cAlias1)->&(cGrupo)})) == 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria e inicializa registro para o grupo ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aTotal,Array(NTOTIMP+1))
		nPos := len(aTotal)
		
		aTotal[nPos,NPOSGRP] := (cAlias1)->&(cGrupo)
		For nx:=1 to NTOTIMP
			aTotal[nPos,nx] := {0,0}
		Next
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza valores dos impostos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	aTotal[nPos,NPOSICMS,nValor] += (cAlias1)->&(cPref1+"_VALICM")
	
	nValDIFAL := CalcDIFAL()
	
	aTotal[nPos,NPOSICRT,nValor] += (cAlias1)->&(cPref1+"_ICMSRET")// - nValDIFAL			
	aTotal[nPos,NPOSICFE,nValor] += nValDIFAL-(nValDIFAL*ICMSInPart(SF2->F2_EMISSAO)/100) // Externo
	aTotal[nPos,NPOSICDE,nValor] += nValDIFAL*ICMSInPart(SF2->F2_EMISSAO)/100 // Interno
	
	aTotal[nPos,NPOSIPI,nValor]  += (cAlias1)->&(cPref1+"_VALIPI")	
	aTotal[nPos,NPOSFUN,nValor]  += (cAlias1)->&(cPref1+"_CONTSOC")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona no alias filho      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	(cAlias2)->(dbSetOrder(1))
	(cAlias2)->(xFilial(cAlias2))
	If (cAlias2)->(dbSeek(xFilial(cAlias2)+(&(cChave1))))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Varre registros do relacionamento  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		cFilAlias2 := xFilial(cAlias2)
		While (cFilAlias1+(&(cChave1))) == (cFilAlias2+(&(cChave2)))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza impostos dos itens da nota ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If MV_PAR16 == 2 //Caso esteja configurado como 2, não exibe os impostos retidos
				If (Posicione("SF4", 1, (cAlias2)->&(cPref2+"_TES"), "F4_RETPIS") <> "1")
					aTotal[nPos,NPOSPIS,nValor]  += (cAlias2)->&(cPref2+"_VALPIS")
				EndIf
				
				If (SF4->F4_RETCOF <> "1")
					aTotal[nPos,NPOSCOFI,nValor] += (cAlias2)->&(cPref2+"_VALCOF")
				EndIf
				
				If (SF4->F4_RETCSL <> "1")
					aTotal[nPos,NPOSCSLL,nValor] += (cAlias2)->&(cPref2+"_VALCSLL")
				EndIf
				
				If (SF4->F4_RETISS <> "1")
					aTotal[nPos,NPOSISS,nValor]  += (cAlias2)->&(cPref2+"_VALISS")
				EndIf
				
				If (SF4->F4_RETIRR <> "1")
					aTotal[nPos,NPOSIRRF,nValor]  += (cAlias2)->&(cPref2+"_VALIRRF")
				EndIf
				
				If (SF4->F4_RETINS <> "1")
					aTotal[nPos,NPOSINSS,nValor]  += (cAlias2)->&(cPref2+"_VALINS")
				EndIf
			Else
				aTotal[nPos,NPOSPIS,nValor]  += (cAlias2)->&(cPref2+"_VALPIS")
				aTotal[nPos,NPOSCOFI,nValor] += (cAlias2)->&(cPref2+"_VALCOF")
				aTotal[nPos,NPOSCSLL,nValor] += (cAlias2)->&(cPref2+"_VALCSLL")
				aTotal[nPos,NPOSISS,nValor]  += (cAlias2)->&(cPref2+"_VALISS")
				aTotal[nPos,NPOSIRRF,nValor] += (cAlias2)->&(cPref2+"_VALIRRF")
				aTotal[nPos,NPOSINSS,nValor] += (cAlias2)->&(cPref2+"_VALINS")
			EndIf
			(cAlias2)->(dbSkip())
		EndDo
	EndIf
	
	(cAlias1)->(dbSkip())
EndDo

SF1->( DbClearFilter() )
SF2->( DbClearFilter() )

Return NIL


/*/{Protheus.doc} CalcDIFAL
Calcula o valor referente ao ICMS Difal

@author Roberto Soares
@since 27/07/2016
@version 1.0
/*/
Static Function CalcDIFAL()
Local nRet := 0
Local aArea := GetArea()
Local lTipo := SF2->F2_TIPO $ "1|6"
Local cPessoa := SF2->F2_PESSOA
Local cDoc := SF2->F2_DOC
Local cSerie := SF2->F2_SERIE
Local cTipo := SF2->F2_TIPO
Local cFilEst := GetMv("MV_ESTADO")

DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(xFilial("SA1") + cPessoa,.F.)

If lTipo .And. Empty(VldIE(SA1->A1_INSCR,IIF(SA1->(FIELDPOS("A1_CONTRIB"))>0,SA1->A1_CONTRIB<>"2",.T.)));
	.And. cFilEst != Upper(SA1->A1_EST)
	
	DbSelectArea("SD2")
	SD2->(DbSetOrder(1))
	/*/ApplyFilter("D2_FILIAL == '" + xFilial("SD2") + "' .And. D2_DOC == '";
				+ cDoc + "' .And. D2_SERIE == '" + cSerie + ;
				"' .AND. D2_PESSOA == '" + cPessoa + "' .AND. D2_TIPO == '" + cTipo + "'")
	DbGoTop()/*/
	SD2->(SmSeek(xFilial("SD2")+cDoc+cSerie+cPessoa+cTipo))
	
	While SD2->(!EoF()) .And. SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO) == xFilial("SD2")+cDoc+cSerie+cPessoa+cTipo
		If POSICIONE("SF4",1,SD2->D2_TES,"F4_CONSUMO") != "2"
			If VldANP(POSICIONE("SB1",1,SD2->D2_CODPROD,"B1_CODSIMP"))
				If SD2->D2_VALICM > 0 .And. POSICIONE("SF4",1,SD2->D2_TES,"F4_COMPL") == "1"
					nRet += SD2->D2_VALCMP
				/*/ElseIf SD2->D2_VALICM == 0 .Or. POSICIONE("SF4",1,SD2->D2_TES,"F4_COMPL") != "1"
					nRet += SD2->D2_ICMSRET/*/
				EndIf
			EndIf
		EndIf	
		DbSkip()
	End
	SD2->(DbCloseArea())
	DbSelectArea("SD2")
	DbClearFilter()
EndIf
RestArea(aArea)
Return nRet


/*/{Protheus.doc} VldIE
Valida a Inscrição Estadual do cliente

@param cInsc, character, Número da Inscrição Estadual do cliente
@param lContr, logic, Parâmetro para comparação de IE isenta

@author Roberto Soares
@since 27/07/2016
@version 1.0
/*/
Static Function VldIE(cInsc,lContr)
Local cRet			:= ""
Local nI			:= 1
DEFAULT lContr	:= .T.

For nI:=1 To Len(cInsc)
	If Isdigit(Subs(cInsc,nI,1)) .Or. IsAlpha(Subs(cInsc,nI,1))
		cRet+=Subs(cInsc,nI,1)
	Endif
Next

cRet := AllTrim(cRet)

If "ISENT"$Upper(cRet)
	cRet := ""
EndIf

If lContr .And. Empty(cRet)
	cRet := "ISENTO"
EndIf

If !lContr
	cRet := ""
EndIf
Return(cRet)