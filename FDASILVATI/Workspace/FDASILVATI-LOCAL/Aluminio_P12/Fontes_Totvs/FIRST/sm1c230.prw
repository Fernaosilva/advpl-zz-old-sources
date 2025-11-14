#INCLUDE "sm1c230.ch" 
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1c230  ³ Autor ³WILSON JORGE TEDOKON   ³ Data ³12/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Notas Fiscais emitidas                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function sm1c230()
Local cAgrup  := ""
Local cPerg   := "M1C230"
Local aPerg   := SmPergunte(cPerg)
Private cNomArq    := "" // Nome do arquivo temporário
Private cNomArq1   := "" // Nome do arquivo de indice temporário

Pergunte("M1C230",.T.)

If MV_PAR12 == 1 	// Agrupa por Cliente
	cAgrup     := STR0009
ElseIf MV_PAR12 == 2	// Agrupa por Grupo de Produto
	cAgrup     := STR0010
Else 					// Agrupa por Emissão
	cAgrup     := STR0018
EndIf 
If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
Else
	SetPrint("sm1c230",STR0001+cAgrup+STR0003,cPerg,230,.F.,.T.) //'Nf emitidas por cliente'
	
	SetDefault()
	RptStatus({|lEnd| M1C230Set(@lEnd)},STR0001) 
	
	EndPrint()
EndIf
If Select("TRBC230") > 0
	dbSelectArea("TRBC230")
	dbCloseArea()

	Ferase(cNomArq+GetDBExtension())
	Ferase(cNomArq1+OrdBagExt())
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³David Moraes        º Data ³  22/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
Local oReport
Local oSec1
Local oSec2
Local oSec21
Local oTotFil
Local oTotEmp
Local cAliasTmp  := "TRBC230"
Local cStrAgrup  := ""
Local cStrTot    := ""
Local cAgrup     := ""

oReport:= TReport():New("SM1C230",STR0001+cStrAgrup+STR0003,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport)},STR0033,,,,,.F.)//"Nf emitidas por período"
oReport:SetLandscape()  //Define orientação de página do relatório como paisagem
//oReport:lUserFilter := .F.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cabeçalho Empresa/Filial     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:= TRSection():New(oReport,STR0032,{cAliasTmp},,,,,,.T.)
oSec1:SetTotalInLine(.F.)
oSec1:SetEditCell(.F.)//Desabilita Edicao

oSec1:SetLineStyle(.T.)

TRCell():New(oSec1,"cEmpresa"         ,cAliasTmp,STR0014,PesqPict("XX1","XX1_DESC"     ),TamSX3("XX1_DESC" )[1],/*lPixel*/,)//"Empresa"
oSec1:Cell("cEmpresa"  ):SetCellBreak(.T.)
TRCell():New(oSec1,"cFilial"          ,cAliasTmp,STR0015,PesqPict("XX2","XX2_DSCFIL"   ),TamSX3("XX2_DSCFIL" )[1],/*lPixel*/,)//"Filial"
oSec1:Cell("cFilial"  ):SetCellBreak(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Agrupamento Cliente/Grup Prod |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec2:= TRSection():New(oReport,STR0030,{"SF2","SBM"})
oSec2:SetTotalInLine(.F.)
oSec2:SetLineStyle(.T.)

TRCell():New(oSec2,"cPessoa"           ,"SF2",cStrAgrup,PesqPict("SA1","A1_NOME"     ),TamSX3("A1_NOME" )[1]+7,/*lPixel*/,{||},)//"Cliente/Produto

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Relação de NF                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec3:= TRSection():New(oReport,STR0031,{"SF2"},,,,,,.T.)
oSec3:SetTotalInLine(.F.)

TRCell():New(oSec3,"cNF"          ,"SF2",STR0016,PesqPict("SF2","F2_DOC"      ),TamSX3("F2_DOC" )[1]    ,/*lPixel*/,{||TRBC230->TRB_DOC},"LEFT")//"N.F"
TRCell():New(oSec3,"cSerie"       ,"SF2",STR0017,PesqPict("SF2","F2_SERIE"    ),TamSX3("F2_SERIE" )[1]  ,/*lPixel*/,{||TRBC230->TRB_SERIE},"LEFT")//"Serie"
TRCell():New(oSec3,"cEmissao"     ,"SF2",STR0018,PesqPict("SF2","F2_EMISSAO"  ),TamSX3("F2_EMISSAO" )[1],/*lPixel*/,{||TRBC230->TRB_EMISSA},"LEFT")//"Emissão"
TRCell():New(oSec3,"cFop"         ,"SF2",STR0019,PesqPict("SF2","D2_CFOP"     ),TamSX3("D2_CFOP" )[1]   ,/*lPixel*/,{||TRBC230->TRB_CFOP},"LEFT")//"CFOP"
TRCell():New(oSec3,"cCondPag"     ,"SF2",STR0021,PesqPict("SF2","F2_COND"     ),TamSX3("F2_COND" )[1]   ,/*lPixel*/,{||Posicione("SE6",1,TRBC230->TRB_COND,"E6_DESCRI")},"LEFT")//"	Cond. Pgto"
TRCell():New(oSec3,"cProduto"     ,"SF2",STR0022,PesqPict("SD2","D2_CODPROD"  ),TamSX3("D2_CODPROD" )[1],/*lPixel*/,{||TRBC230->TRB_CODPROD },"LEFT")//"Produto"
TRCell():New(oSec3,"cDesc"        ,"SF2",STR0023,PesqPict("SB1","B1_DESCRI"   ),32                         ,/*lPixel*/ ,{||SubStr(TRBC230->TRB_DESCRI,1,32)},"LEFT")//"Descrição"
TRCell():New(oSec3,"nQuant"       ,"SF2",STR0024,"@E 999999.99"                 ,TamSX3("D2_QUANT" )[1]  ,/*lPixel*/,{||TRBC230->TRB_QUANT},"RIGHT",,"RIGHT")//"Quantidade"
TRCell():New(oSec3,"nValUnit"     ,"SF2",STR0025,PesqPict("SD2","D2_PRCUNI"   ),TamSX3("D2_PRCUNI" )[1] ,/*lPixel*/,{||TRBC230->TRB_PRCUNI},"RIGHT",,"RIGHT")//"Valor Unit."
TRCell():New(oSec3,"nTotItem"     ,"SF2",STR0026,PesqPict("SD2","D2_TOTAL"    ),TamSX3("D2_TOTAL" )[1]  ,/*lPixel*/,{||TRBC230->TRB_TOTAL},"RIGHT",,"RIGHT")//"Total Item"
TRCell():New(oSec3,"cLote"        ,"SF2",STR0027,PesqPict("SB2","B2_LOTE"     ),TamSX3("B2_LOTE" )[1]   ,/*lPixel*/,{||TRBC230->TRB_LOTE},"LEFT")//"Lote"
TRCell():New(oSec3,"dDtFabri"     ,"SF2",STR0028,PesqPict("SB2","B2_DTFABRI"  ),TamSX3("B2_DTFABRI" )[1],/*lPixel*/,{||TRBC230->TRB_DTFABR},"LEFT")//"Dt.Fabri"
TRCell():New(oSec3,"dDtValid"     ,"SF2",STR0029,PesqPict("SB2","B2_DTVALID"  ),TamSX3("B2_DTVALID" )[1],/*lPixel*/,{||TRBC230->TRB_DTVALI},"LEFT")//"Dt.Valid"
TRCell():New(oSec3,"VlrDev"       ,"SF2",STR0034,PesqPict("SF1","F1_VALBRUT" ),TamSX3("F1_VALBRUT" )[1],/*lPixel*/,{||TRBC230->TRB_VALBRU},"RIGHT",,"RIGHT")//"Vlr - Dev"
IF MV_PAR12 != 4
	TRFunction():New(oSec3:Cell("nQuant"   ),/*cName*/,"SUM",/*oBreak*/,"","@E 999999.99",/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
	TRFunction():New(oSec3:Cell("nTotItem" ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SD2","D2_TOTAL"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
	TRFunction():New(oSec3:Cell("VlrDev" ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF1","F1_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
EndIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Filial "              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTotFil:= TRSection():New(oReport,STR0012,{cAliasTmp},,,,,,.T.)
oTotFil:SetTotalInLine(.F.)
oTotFil:HideHeader()
oTotFil:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oTotFil,"nTamFil1"      ,cAliasTmp,STR0013,,90,/*lPixel*/,,"RIGHT")//"Total Empresa"
oTotFil:Cell("nTamFil1"):Hide()
oTotFil:Cell("nTamFil1"):HideHeader()
TRCell():New(oTotFil,"nQuantFil"     ,cAliasTmp,STR0013,"@E 999999.99"                 ,TamSX3("D2_QUANT" )[1]  ,/*lPixel*/,,"RIGHT")//"Total Empresa"
oTotFil:Cell("nQuantFil"):HideHeader()
TRCell():New(oTotFil,"nTamFil2"      ,cAliasTmp,STR0013,PesqPict("SD2","D2_PRCUNI"   ),TamSX3("D2_PRCUNI" )[1],/*lPixel*/,,"RIGHT")//"Total Empresa"
oTotFil:Cell("nTamFil2"):Hide()
oTotFil:Cell("nTamFil2"):HideHeader()
TRCell():New(oTotFil,"nTotFil"       ,cAliasTmp,STR0013,PesqPict("SD2","D2_TOTAL"    ),TamSX3("D2_TOTAL" )[1]  ,/*lPixel*/,,"RIGHT")//"Total Empresa"
oTotFil:Cell("nTotFil"):HideHeader()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Empresa "             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTotEmp:= TRSection():New(oReport,STR0013,{cAliasTmp},,,,,,.T.)
oTotEmp:SetTotalInLine(.F.)
oTotEmp:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oTotEmp,"nTamEmp1"      ,cAliasTmp,STR0013,,90,/*lPixel*/,,"RIGHT")//"Total Empresa"
oTotEmp:Cell("nTamEmp1"):Hide()
oTotEmp:Cell("nTamEmp1"):HideHeader()
TRCell():New(oTotEmp,"nQuantEmp"     ,cAliasTmp,STR0013,"@E 999999.99"                 ,TamSX3("D2_QUANT" )[1]  ,/*lPixel*/,,"RIGHT")//"Total Empresa"
oTotEmp:Cell("nQuantEmp"):HideHeader()
TRCell():New(oTotEmp,"nTamEmp2"      ,cAliasTmp,STR0013,PesqPict("SD2","D2_PRCUNI"   ),TamSX3("D2_PRCUNI" )[1] ,/*lPixel*/,,"RIGHT")//"Total Empresa"
oTotEmp:Cell("nTamEmp2"):Hide()
oTotEmp:Cell("nTamEmp2"):HideHeader()
TRCell():New(oTotEmp,"nTotEmp"       ,cAliasTmp,STR0013,PesqPict("SD2","D2_TOTAL"    ),TamSX3("D2_TOTAL" )[1]  ,/*lPixel*/,,"RIGHT")//"Total Empresa"
oTotEmp:Cell("nTotEmp"):HideHeader()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ TOTAL NF - Simplificado      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec6:= TRSection():New(oReport,STR0031,{"SF2"},,,,,,.T.)
oSec6:SetTotalInLine(.F.)
oSec6:SetEditCell(.F.)//Desabilita Edicao
IF MV_PAR21 == 2
	TRCell():New(oSec6,"cNF"          ,"SF2",STR0016,PesqPict("SF2","F2_DOC"      ),TamSX3("F2_DOC" )[1]    ,/*lPixel*/,,"LEFT")//"N.F"
	oSec6:Cell("cNF"):HideHeader()
	TRCell():New(oSec6,"cSerie"       ,"SF2",STR0017,PesqPict("SF2","F2_SERIE"    ),TamSX3("F2_SERIE" )[1]  ,/*lPixel*/,,"LEFT")//"Serie"
	oSec6:Cell("cSerie"):HideHeader()
	TRCell():New(oSec6,"cEmissao"     ,"SF2",STR0018,PesqPict("SF2","F2_EMISSAO"  ),TamSX3("F2_EMISSAO" )[1],/*lPixel*/,,"LEFT")//"Emissão"
	oSec6:Cell("cEmissao"):HideHeader()
	TRCell():New(oSec6,"cCondPag"     ,"SF2",STR0021,PesqPict("SF2","F2_COND"     ),TamSX3("F2_COND" )[1]   ,/*lPixel*/,,"LEFT")//"	Cond. Pgto"
	oSec6:Cell("cCondPag"):HideHeader()
	TRCell():New(oSec6,"nTot1"     ,"SF2",STR0026,PesqPict("SD2","D2_TOTAL"    ),TamSX3("D2_TOTAL" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Total Item"
	oSec6:Cell("nTot1"):HideHeader()
	TRCell():New(oSec6,"nTot2"     ,"SF2",STR0034,PesqPict("SD2","D2_TOTAL"    ),TamSX3("D2_TOTAL" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Total Item"
	oSec6:Cell("nTot2"):HideHeader()
Else
	TRCell():New(oSec6,"cNF"          ,"SF2",STR0016,PesqPict("SF2","F2_DOC"      ),TamSX3("F2_DOC" )[1]    ,/*lPixel*/,,"LEFT")//"N.F"
	oSec6:Cell("cNF"):HideHeader()
	TRCell():New(oSec6,"cSerie"       ,"SF2",STR0017,PesqPict("SF2","F2_SERIE"    ),TamSX3("F2_SERIE" )[1]  ,/*lPixel*/,,"LEFT")//"Serie"
	oSec6:Cell("cSerie"):HideHeader()
	TRCell():New(oSec6,"cEmissao"     ,"SF2",STR0018,PesqPict("SF2","F2_EMISSAO"  ),TamSX3("F2_EMISSAO" )[1],/*lPixel*/,,"LEFT")//"Emissão"
	oSec6:Cell("cEmissao"):HideHeader()
	TRCell():New(oSec6,"cFop"         ,"SF2",STR0019,PesqPict("SF2","D2_CFOP"     ),TamSX3("D2_CFOP" )[1]   ,/*lPixel*/,,"LEFT")//"CFOP"
	oSec6:Cell("cFop"):HideHeader()
	TRCell():New(oSec6,"cCondPag"     ,"SF2",STR0021,PesqPict("SF2","F2_COND"     ),TamSX3("F2_COND" )[1]   ,/*lPixel*/,,"LEFT")//"	Cond. Pgto"
	oSec6:Cell("cCondPag"):HideHeader()
	TRCell():New(oSec6,"cProduto"     ,"SF2",STR0022,PesqPict("SD2","D2_CODPROD"  ),TamSX3("D2_CODPROD" )[1],/*lPixel*/,,"LEFT")//"Produto"
	oSec6:Cell("cProduto"):HideHeader()
	TRCell():New(oSec6,"cDesc"        ,"SF2",STR0023,PesqPict("SB1","B1_DESCRI"   ),32                     ,/*lPixel*/ ,,"LEFT")//"Descrição"
	oSec6:Cell("cDesc"):HideHeader()
	TRCell():New(oSec6,"nQuant"       ,"SF2",STR0024,"@E 999999.99"                 ,TamSX3("D2_QUANT" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Quantidade"
	oSec6:Cell("nQuant"):HideHeader()
	TRCell():New(oSec6,"nValUnit"     ,"SF2",STR0025,PesqPict("SD2","D2_PRCUNI"   ),TamSX3("D2_PRCUNI" )[1] ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Valor Unit."
	oSec6:Cell("nValUnit"):HideHeader()
	TRCell():New(oSec6,"nTot1"     ,"SF2",STR0026,PesqPict("SD2","D2_TOTAL"    ),TamSX3("D2_TOTAL" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Total Item"
	oSec6:Cell("nTot1"):HideHeader()
	TRCell():New(oSec6,"cLote"        ,"SF2",STR0027,PesqPict("SB2","B2_LOTE"     ),TamSX3("B2_LOTE" )[1]   ,/*lPixel*/,,"LEFT")//"Lote"
	oSec6:Cell("cLote"):HideHeader()
	TRCell():New(oSec6,"dDtFabri"     ,"SF2",STR0028,PesqPict("SB2","B2_DTFABRI"  ),TamSX3("B2_DTFABRI" )[1],/*lPixel*/,,"LEFT")//"Dt.Fabri"
	oSec6:Cell("dDtFabri"):HideHeader()
	TRCell():New(oSec6,"dDtValid"     ,"SF2",STR0029,PesqPict("SB2","B2_DTVALID"  ),TamSX3("B2_DTVALID" )[1],/*lPixel*/,,"LEFT")//"Dt.Valid"
	oSec6:Cell("dDtValid"):HideHeader()
	TRCell():New(oSec6,"nTot2"     ,"SF2",STR0034,PesqPict("SD2","D2_TOTAL"    ),TamSX3("D2_TOTAL" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Total Item"
	oSec6:Cell("nTot2"):HideHeader()
EndIF

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³David Moraes        º Data ³    22/02/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oSec2     := oReport:Section(2)
Local oSec3     := oReport:Section(3)
Local oTotFil   := oReport:Section(4)
Local oTotEmp   := oReport:Section(5)
Local oSec6   := oReport:Section(6)
Local cAgrEmp   := "" // Agrupamento da empresa
Local cAliasTmp := "TRBC230"
Local nQuantEmp := 0
Local nTotEmp   := 0
Local nFilQtde  := 0
Local nFilTotal := 0
Local cAgrup1   := ""
Local cAgrup2   := ""
Local cAgrFil   := "" // Agrupamento da filial
Local cQuebra1  := ""
Local cProc      := M1C230Temp(,.F.,oReport)
Local nT1 := 0
Local nT2 := 0
Local nTQuant := 0

If MV_PAR12 == 1 	// Agrupa por Cliente
	If MV_PAR13 == 2 //Considera Filtro Empresa = SIM
		cAgrup1     := "TRB_PESSOA+TRB_FILIAL"
	Else
		cAgrup1     := "TRB_PESSOA"
	EndIf
	cAgrup2     := "IIF(MV_PAR13==2,'TRB_FILIAL+','')+TRB_PESSOA+TRB_DOC+TRB_SERIE+TRB_PESSOA+TRB_TIPO"
ElseIf	MV_PAR12 == 2	// Agrupa por Grupo de Produto
	If MV_PAR13 == 2 //Considera Filtro Empresa = SIM
		cAgrup1     := "TRB_CODGRP+TRB_FILIAL"
	Else
		cAgrup1     := "TRB_CODGRP"
	EndIf
	cAgrup2     := "IIF(MV_PAR13==2,'TRB_FILIAL+','')+TRB_CODGRP+TRB_DOC+TRB_SERIE+TRB_PESSOA+TRB_TIPO"
Else                // Emissão
	If MV_PAR13 == 2 //Considera Filtro Empresa = SIM
		cAgrup1     := "DTOS(TRB_EMISSA)+TRB_FILIAL"
	Else
		cAgrup1     := "TRB_EMISSA"
	EndIf
	cAgrup2     := "IIF(MV_PAR13==2,'TRB_FILIAL+','')+TRB_EMISSA+TRB_DOC+TRB_SERIE+TRB_PESSOA+TRB_TIPO"
EndIf 

if mv_par16 == 2 //não
	oSec3:Cell("VlrDev"):Disable()
EndIf
If MV_PAR21 == 2
	oSec3:Cell("cDesc"):Disable()
	oSec3:Cell("cProduto"):Disable()
	oSec3:Cell("cFop"):Disable()
	oSec3:Cell("cDesc"):Disable()
	oSec3:Cell("nQuant"):Disable()
	oSec3:Cell("nValUnit"):Disable()
	oSec3:Cell("cLote"):Disable()
	oSec3:Cell("dDtFabri"):Disable()
	oSec3:Cell("dDtValid"):Disable()
EndIf
SBM->(dbSetOrder(1))
SF2->(dbSetOrder(1))
SD2->(dbSetOrder(1))

DbSelectArea(cAliasTmp)
DbGoTop()

cAgrEmp := ""
While !oReport:Cancel() .and.  TRBC230->( !Eof() )
	
	cQuebra1     := &cAgrup1
	If MV_PAR12 != 4
		oSec2:Init()
	EndIF
	oSec3:Init()
	While TRBC230->( !Eof()  .And. IIF(MV_PAR12 != 4, cQuebra1 == &cAgrup1, .T.) )
		nT1 += TRBC230->TRB_TOTAL
		nT2 += TRBC230->TRB_VALBRU
		nTQuant += TRBC230->TRB_QUANT
		M1C230Fil(oReport,@cAgrEmp,@nQuantEmp,@nTotEmp,@cAgrFil,@nFilQtde,@nFilTotal)
		
		If MV_PAR12 == 1 	// Agrupa por Cliente
			cAgrup    := TRBC230->TRB_PESSOA
			cStrTot   := STR0007 //"Total Cliente :"
			oSec2:Cell("cPessoa"):SetTitle(STR0009)			
		ElseIf MV_PAR12 == 2	// Agrupa por Grupo de Produto
			cStrTot   := STR0011 //"Total Grupo de Produto :"
			cAgrup    := AllTrim(TRBC230->TRB_CODGRP)
			oSec2:Cell("cPessoa"):SetTitle(STR0010)
		ElseIf MV_PAR12 == 3
			cStrTot   := STR0035 //"Total Emissão :"
			cAgrup    := DTOC(TRBC230->TRB_EMISSA)
			oSec2:Cell("cPessoa"):SetTitle(STR0018)
		EndIf
		
		If MV_PAR12 != 4
			oSec2:Cell("cPessoa"  ):SetValue(cAgrup+IIF(MV_PAR12 == 1,"-"+Posicione("SA1",1,TRBC230->TRB_PESSOA,"A1_NOME"),IIF(MV_PAR12 == 2,"-"+Posicione("SBM",1,TRBC230->TRB_CODGRP,"BM_DESCRI"),"")))
		EndIf
		
		SBM->(dbSeek( PADR(LEFT(TRBC230->TRB_FILIAL,2),4 )+TRBC230->TRB_CODGRP) )
		IF MV_PAR12 != 4
			oSec2:PrintLine()
			oSec2:Finish()
			oSec3:SetRelation({|| TRBC230->&cAgrup2 },cAliasTmp,1,.F.)
			oSec3:SetParentFilter( {|cParam|TRBC230->&cAgrup1 == cParam }, {|| TRBC230->&cAgrup1 } )
			oSec3:SetTotalText(cStrTot)
		Else
			If MV_PAR21 == 2
				oSec3:Cell("cFop"):SetValue("")
				oSec3:Cell("cProduto"):SetValue("")
				oSec3:Cell("cDesc"):SetValue("")
				oSec3:Cell("nValUnit"):SetValue(0)
				oSec3:Cell("cLote"):SetValue("")
				oSec3:Cell("dDtFabri"):SetValue(CTOD("  /  /  "))
				oSec3:Cell("dDtValid"):SetValue(CTOD("  /  /  "))
			EndIf
			oSec3:Cell("nQuant"):SetValue(TRBC230->TRB_QUANT)
		EndIf
		SF2->(dbSeek( TRBC230->TRB_SEEKF2 ) )
		SD2->(dbSeek( TRBC230->TRB_SEEKD2 ) )
		oSec3:PrintLine()
		TRBC230->( DbSkip())
	EndDo
	oSec3:Finish()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ "Total Filial "              |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If MV_PAR13 == 2
		If !Empty(cAgrFil)
			If TRBC230->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> TRBC230->TRB_FILIAL .And. (!Empty(nFilQtde) .Or. !Empty(nFilTotal)))
				oTotFil:Init()
				oReport:PrintText(STR0012 + cAgrFil)//"Total Filial "
				oReport:ThinLine()
				oTotFil:Cell("nQuantFil"  ):SetValue(nFilQtde )
				oTotFil:Cell("nTotFil"    ):SetValue(nFilTotal)
				oTotFil:PrintLine()
				oTotFil:Finish()
				nFilQtde  := 0
				nFilTotal := 0
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ "Total Empresa "             |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cAgrEmp <> Left(TRBC230->TRB_FILIAL,2)
			oTotEmp:Init()
			oReport:PrintText(STR0013 + cAgrEmp)//"Total Empresa "
			oReport:ThinLine()
			oTotEmp:Cell("nQuantEmp"  ):SetValue(nQuantEmp)
			oTotEmp:Cell("nTotEmp"    ):SetValue(nTotEmp  )
			oTotEmp:PrintLine()
			oTotEmp:Finish()
			nTotEmp   := 0
			nQuantEmp := 0
			nFilQtde  := 0
			nFilTotal := 0
		EndIf
	Else
		oTotFil:Disable()
		oTotEmp:Disable()
	EndIf
EndDo

	IF MV_PAR12 == 4
		oSec6:Init()
		oReport:ThinLine()
		oSec6:Cell("nTot1"):SetValue(nT1)
		oSec6:Cell("nTot2"):SetValue(nT2)
		If MV_PAR21 == 1
			oSec6:Cell("nQuant"):SetValue(nTQuant)
		EndIf
		oSec6:PrintLine()
		oSec6:Finish()
	EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M1C230Fil³ Autor ³ David Moraes          ³ Data ³22/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Empresa/Filial                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1C230Fil(oReport,cNovaPag,nQuantEmp,nTotEmp,cAgrFil,nFilQtde,nFilTotal)
Local oSec1     := oReport:Section(1)
Local cAgrEmp   := cNovaPag

nQuantEmp += TRBC230->TRB_QUANT
nTotEmp   += TRBC230->TRB_TOTAL
nFilQtde  += TRBC230->TRB_QUANT
nFilTotal += TRBC230->TRB_TOTAL
	
If MV_PAR13 == 2
	If cNovaPag <> Left(TRBC230->TRB_FILIAL,2)
		oReport:EndPage()//Fim da Página
		oReport:SetStartPage(.T.)//Nova Página
		cNovaPag := Left(TRBC230->TRB_FILIAL,2)			
	EndIf
	
	If cAgrEmp <> Left(TRBC230->TRB_FILIAL,2) .Or. cAgrEmp <> Right(TRBC230->TRB_FILIAL,2)
		oSec1:Init()
		oSec1:Cell("cFilial"):Enable()
		If cAgrEmp <> Left(TRBC230->TRB_FILIAL,2)
			oSec1:Cell("cEmpresa" ):Enable()
			cAgrEmp   := Left(TRBC230->TRB_FILIAL,2)
			cEmpAnt   := cAgrEmp //Altera empresa corrente
			cAgrFil   := ""

			oSec1:Cell("cEmpresa" ):SetValue(cAgrEmp + "-" +Posicione("XX1", 1,Left(TRBC230->TRB_FILIAL,2), "XX1_DESC"))					
		EndIf

		If !Empty(Right(TRBC230->TRB_FILIAL,2))
			If cAgrEmp+cAgrFil <> TRBC230->TRB_FILIAL
				cAgrFil  := Right(TRBC230->TRB_FILIAL,2)	
				cFilAnt  := cEmpAnt+cAgrFil //Altera filial corrente
				DbSelectArea("XX2")
				DbSetOrder(1)
				
				If DbSeek(TRBC230->TRB_FILIAL)
					oSec1:Cell("cFilial" ):SetValue(cAgrFil + "-" + XX2_DSCFIL)
				EndIf
				DbSelectArea("TRBC230")
			Else
				oSec1:Cell("cFilial"):Disable()
			EndIf
		Else
			oSec1:Cell("cFilial"):Disable()
		EndIf
		oSec1:PrintLine()
		oSec1:Cell("cEmpresa" ):Disable()

		oSec1:Finish()
	EndIf

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C230IMP  ³ Autor ³WILSON JORGE TEDOKON   ³ Data ³22/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do relatorio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1C230Temp(lEnd,lSetPrint,oReport)
Local cAliasRel := ""
Local cAliasRel1:= ""
Local cFilter   := ""
Local cFiltro1	:= ""
Local cFiltro2	:= ""
Local cFiltro3	:= ""
Local lReport   := .T.
Local nTotal    := 0
Local aAbateDev := {}
Local lVends	  := .T.
Local aArea
Local aVends1   := {}
Local aVends    := {}
Local aVends2 := {}
Local aVends3 := {}
Local nX        := 0
Local nCont
Local nD2TOTAL := 0
Local nD2VALBRUT := 0
Local nDEVOL := 0
// Cria arquivo temporário que será utilizadopara impressão do relatório.
CriaArqTMP()

cAliasRel := "SF2"
cAliasRel1 := "SD2"

DbSelectarea("SF2")
SF2->( DbSetOrder(2) ) //F2_FILIAL+F2_PESSOA+F2_DOC+F2_SERIE#STR01286

If MV_PAR13 == 1//NAO
	cFilter := 	" F2_FILIAL == '" + xFilial("SF2") + "' .And. "
Else
	cFilter := SmFiltrFil(MV_PAR14, MV_PAR15, "SF2")
EndIf
cFilter +=  " DtoS(F2_EMISSAO) >= '" + Dtos(mv_par01)+ "' .And. Dtos(F2_EMISSAO) <= '" + Dtos(mv_par02) + "' .And. "
cFilter +=  " F2_PESSOA        >= '" + mv_par03       + "' .And. F2_PESSOA        <= '" + mv_par04        + "' .And. "
cFilter +=  " F2_STATUS        <> '2' "

If mv_par11 == 1 // NF de venda?
	cFilter +=  " .And. F2_BASEDUP > 0 "
ElseIf mv_par11 == 2
	cFilter +=  " .And. F2_BASEDUP <= 0 "
EndIf
If !lSetPrint
	IF(!Empty(oReport:Section(2):GetAdvplExp('SF2')))
		cFilter+= ".And. "+ oReport:Section(2):GetAdvplExp('SF2')
	EndIf
	IF(!Empty(oReport:Section(3):GetAdvplExp('SF2')))
		cFilter+= ".And. "+ oReport:Section(3):GetAdvplExp('SF2')
	EndIf
EndIf
(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasRel)-> ( dbGoTop() )

DbSelectArea("SD2") 
SD2->( DbSetOrder(1) ) //D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+D2_ITEM#STR00817

DbSelectArea("SE6")
SE6->( DbSetOrder(1) )

DbSelectArea("SB2")
SB2->( DbSetOrder(1) )

DbSelectArea("SBM")
SBM->( DbSetOrder(1) )

While (cAliasRel)-> ( !Eof() )
	If (MV_PAR18 == 2 .OR. MV_PAR19 == 2 .OR. MV_PAR20 == 2) .AND. lVends
		lVends := .F.
		aArea := GetArea()
		DbSelectArea("SA1")
		DBSetOrder(1)
		DbGoTop()
		DbSeek(xFilial("SA1") + SPACE(6), .T.)
		While !(EOF()) .AND. SA1->A1_FILIAL == xFilial("SA1") 
			If SA1->A1_VEND == "S"
				AADD(aVends, {SA1->A1_PESSOA, A1_NOME})
			EndIf
			SA1->(DbSkip())
		End
		aVends2 := ACLONE(aVends)
		aVends3 := ACLONE(aVends)
		If MV_PAR18 == 2
			aVends1 := ShowSet(aVends, { "Codigo", "Nome"}, "Selecione os Vendedores 1", 1)
			For nX := 1 to LEN(aVends1)
				cFiltro1 += aVends1[nX][1] + "|"
			Next
		EndIf
		aVends1 := {}
		If MV_PAR19 == 2
			aVends1 := ShowSet(aVends2, { "Codigo", "Nome"}, "Selecione os Vendedores 2", 1)
			For nX := 1 to LEN(aVends1)
				cFiltro2 += aVends1[nX][1] + "|"
			Next
		EndIf
		aVends1 := {}
		If MV_PAR20 == 2
			aVends1 := ShowSet(aVends3, { "Codigo", "Nome"}, "Selecione os Vendedores 3", 1)
			For nX := 1 to LEN(aVends1)
				cFiltro3 += aVends1[nX][1] + "|"
			Next
		EndIf
		RestArea(aArea)

	EndIf
	IF !EMPTY(cFiltro1)
		IF !(SF2->F2_VEND1 $ cFiltro1)
			SF2->(DbSkip())
			Loop
		EndIf
	ElseIf MV_PAR18 == 2
		If SF2->F2_VEND1 != SPACE(6)
			SF2->(DbSkip())
			Loop
		EndIf
	EndIF
	IF !EMPTY(cFiltro2)
		IF !(SF2->F2_VEND2 $ cFiltro2)
			SF2->(DbSkip())
			Loop
		EndIf
	ElseIf MV_PAR19 == 2
		If SF2->F2_VEND2 != SPACE(6)
			SF2->(DbSkip())
			Loop
		EndIf
	EndIF
	IF !EMPTY(cFiltro3)
		IF !(SF2->F2_VEND3 $ cFiltro3)
			SF2->(DbSkip())
			Loop
		EndIf
	ElseIf MV_PAR20 == 2
		If SF2->F2_VEND3 != SPACE(6)
			SF2->(DbSkip())
			Loop
		EndIf
	EndIF
	lImpCli := .T.
	cChave := SF2->( F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO )
	cNota  := AllTrim(SF2->F2_DOC)
	SD2->( MsSeek( cChave,.F. ) )

	While !lEnd .And. SD2->( !Eof()  .And. D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO == cChave )
		
		SB1->( MsSeek( xFilial("SB1") + SD2->D2_CODPROD ) )
		If ( SB1->B1_CODGRP < mv_par07 .Or. SB1->B1_CODGRP > mv_par08 )
			SD2->( DbSkip() )
			Loop
		EndIf
		
		If !lSetPrint
			SBM->( MsSeek(xFilial("SBM") + SB1->B1_CODGRP ))
			lReport :=  IIF(!Empty(oReport:Section(2):GetAdvplExp('SBM')),&("SBM->"+oReport:Section(2):GetAdvplExp('SBM')),.T.)"
			If !lReport
				SD2->(DbSkip())
				Loop
			EndIf
		EndIf	
	
		If ( SB1->B1_CODPROD < mv_par05 .Or. SB1->B1_CODPROD > mv_par06 )
			SD2->( DbSkip() )
			Loop
		EndIf

		If SB2->( MsSeek( xFilial("SB2") + SD2->( D2_CODPROD + D2_LOCAL + D2_LOTE ) ) ) .And. ( SB2->B2_LOTE < mv_par09 .Or. SB2->B2_LOTE > mv_par10 )
			SD2->( DbSkip() )
			Loop
		EndIf
		
		If mv_par16 == 1 .AND. MV_PAR21 != 2//Desconta devolução
			If mv_par17 == 1 // Não
				nTotal := (cAliasRel1)->D2_TOTAL	// Total do Item sem cálculo de desconto/despesa/frete/impostos
			Else
				nTotal := (cAliasRel1)->D2_VALBRUT	// Total do Item com cálculo de desconto/despesa/frete/impostos
			EndIf
			aAbateDev := SmAbateDev(	(cAliasRel1)->D2_DOC,;
			(cAliasRel1)->D2_SERIE,;
			(cAliasRel1)->D2_PESSOA,;
			(cAliasRel1)->D2_CODPROD,;
			(cAliasRel1)->D2_ITEM,;
			.F.) //Parâmetro fixo, pois não é considerado imposto
														 		
			If !Empty(aAbateDev)//Subtrai o valor devolvido
				nTotal -= aAbateDev[1][1] 	
			EndIf						
		EndIf	
		nD2TOTAL := 0
		nD2VALBRUT := 0
		nDEVOL := 0
		nCont := 1
		If MV_PAR21 == 2
			nCont := CalcTotD2(SD2->(RECNO()), @nD2TOTAL, @nD2VALBRUT, @nDEVOL)
			If mv_par16 == 1
				If mv_par17 == 1 // Não
					nTotal := nD2TOTAL - nDEVOL	// Total do Item sem cálculo de desconto/despesa/frete/impostos
				Else
					nTotal := nD2VALBRUT - nDEVOL	// Total do Item com cálculo de desconto/despesa/frete/impostos
				EndIf
			EndIf
		EndIf
		RecLock("TRBC230", .T.)
		IF MV_PAR21 == 1
			TRB_FILIAL := SF2->F2_FILIAL
			TRB_DOC    := SF2->F2_DOC     		  // Número da nota
			TRB_SERIE  := SF2->F2_SERIE   		  // Série da nota
			TRB_EMISSA := SF2->F2_EMISSAO 		  // Data da emissão
			TRB_PESSOA := SF2->F2_PESSOA  		  // Código da pessoa
			TRB_TIPO   := SD2->D2_TIPO    		  // Tipo
			TRB_CFOP   := SD2->D2_CFOP    		  // CFOP
			TRB_COND   := SF2->F2_COND    		  // Condição de Pagamento
			TRB_CODPRO := SD2->D2_CODPROD 		  // Código do Produto
			TRB_DESCRI := SD2->D2_DESCRI  		  // Código do Produto
			TRB_CODGRP := SB1->B1_CODGRP  		  // Grupo de Produto
			TRB_QUANT  := SD2->D2_QUANT   		  // Quantidade
			TRB_PRCUNI := SD2->D2_PRCUNI  		  // Valor Unitário
			
			If mv_par17 == 1 // Não
				TRB_TOTAL := SD2->D2_TOTAL		  // Total do Item sem cálculo de desconto/despesa/frete/impostos
			Else
				TRB_TOTAL := SD2->D2_VALBRUT 	  // Total do Item com cálculo de desconto/despesa/frete/impostos
			EndIf
			
			TRB_LOTE   := SB2->B2_LOTE    		  // Lote
			TRB_DTFABR := SB2->B2_DTFABRI 		  // Data de Fabricação
			TRB_DTVALI := SB2->B2_DTVALID 		  // Data de Validade
			TRB_VALBRU := nTotal 				  // Vlr.Devolução 
			TRB_SEEKF2 := cChave                 //Campos da temporaria utilizados para posicionamento correto do cursor nas tabelas durante impressão do relatório
			TRB_SEEKD2 := cChave + SD2->D2_ITEM  //Campos da temporaria utilizados para posicionamento correto do cursor nas tabelas durante impressão do relatório
		Else
			TRB_FILIAL := SF2->F2_FILIAL
			TRB_DOC    := SF2->F2_DOC     		  // Número da nota
			TRB_SERIE  := SF2->F2_SERIE   		  // Série da nota
			TRB_EMISSA := SF2->F2_EMISSAO 		  // Data da emissão
			TRB_PESSOA := SF2->F2_PESSOA  		  // Código da pessoa
			TRB_TIPO   := SD2->D2_TIPO    		  // Tipo
			TRB_COND   := SF2->F2_COND    		  // Condição de Pagamento
			TRB_CODGRP := SB1->B1_CODGRP  		  // Grupo de Produto
			TRB_QUANT  := SD2->D2_QUANT   		  // Quantidade
			If mv_par17 == 1 // Não
				TRB_TOTAL := nD2TOTAL		  // Total do Item sem cálculo de desconto/despesa/frete/impostos
			Else
				TRB_TOTAL := nD2VALBRUT 	  // Total do Item com cálculo de desconto/despesa/frete/impostos
			EndIf
			
			TRB_VALBRU := nTotal 				  // Vlr.Devolução
			TRB_SEEKF2 := cChave                 //Campos da temporaria utilizados para posicionamento correto do cursor nas tabelas durante impressão do relatório
			TRB_SEEKD2 := cChave + SD2->D2_ITEM  //Campos da temporaria utilizados para posicionamento correto do cursor nas tabelas durante impressão do relatório
		EndIf
		SD2->( DbSkip(nCont) )
    EndDo

	(cAliasRel)-> ( dbSkip() ) 
EndDo

(cAliasRel)->( DbClearFilter() )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M1C230Set³ Autor ³ David Moraes          ³ Data ³22/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a impressão em modo SetPrint                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1C230Set(lEnd)
Local mQuebra 
Local nCount    := 0
Local nTotClQtd := 0
Local nTotClVal := 0
Local nTotQtd   := 0
Local nTotVal   := 0
Local nTotClBru := 0
Local nTotal    := 0
Local cquebra1  := ""
Local cQuebra2  := ""
Local lImpCli   := .F.
Local lTotCli   := .F.
Local lImpTot   := .F.
Local lTotal    := .F.
Local cNota     := ""
Local nLin      := 80  
Local nEmpQtde  := 0 //Total da Quantidade empresa
Local nEmpTotal := 0 //Valor total do Item empresa
Local nFilQtde  := 0 //Total da Quantidade Filial
Local nFilTotal := 0 //Valor total do Item Filial
Local cFilFilial:= "" // Filtro da filial 
Local cAgrEmp   := "" // Agrupamento da empresa
Local cAgrFil   := "" // Agrupamento da filial
Local cEmpBak   := cEmpAnt
Local cFilBak   := cFilAnt
Local lEmpCli	:= .F.
Local cAgrup1   := ""
Local cAgrup2   := ""

Local aAreaXX1  := XX1->( GetArea() )
Local aAreaXX2  := XX2->( GetArea() )

If MV_PAR12 == 1 	// Agrupa por Cliente
	cAgrup1     := "TRB_PESSOA"
	cAgrup2     := "IIF(MV_PAR13==2,'TRB_FILIAL+','')+TRB_PESSOA+TRB_DOC+TRB_SERIE+TRB_PESSOA+TRB_TIPO"
ElseIf MV_PAR12 == 2	// Agrupa por Grupo de Produto
	cAgrup1     := "TRB_CODGRP"
	cAgrup2     := "IIF(MV_PAR13==2,'TRB_FILIAL+','')+TRB_CODGRP+TRB_DOC+TRB_SERIE+TRB_PESSOA+TRB_TIPO"
Else
	cAgrup1     := "TRB_EMISSA"
	cAgrup2     := "IIF(MV_PAR13==2,'TRB_FILIAL+','')+DTOS(TRB_EMISSA)+TRB_DOC+TRB_SERIE+TRB_PESSOA+TRB_TIPO"
EndIf 

M1C230Temp(@lEnd,.T.)//Grava os arquivos temporários

DbSelectArea("TRBC230")
DbGoTop()
DbSetOrder(1)

cquebra1     := &cAgrup1

While TRBC230->( !Eof() ) .And. !lEnd

	lImpCli := .T.
	While TRBC230->( !Eof() ) .And. cquebra1 == &cAgrup1 .And. !lEnd

		cChave := &cAgrup2
		While !lEnd .And. TRBC230->( !Eof()  .And. &cAgrup2 == cChave )
  			If MV_PAR13 == 2

  				If TRBC230->(!Eof()) .And. (cAgrEmp <> Left(TRBC230->TRB_FILIAL,2))
					nLin := Cabec(,STR0002,"","sm1c230")+1
				EndIf

				If cAgrEmp <> Left(TRBC230->TRB_FILIAL,2)
					cAgrEmp   := Left(TRBC230->TRB_FILIAL,2)
					cEmpAnt   := cAgrEmp //Altera empresa corrente
					cAliasEsp := GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First 
					nEmpQtde  := 0
					nEmpTotal := 0
					cAgrFil	  := ""
					lImpCli   := .T.

					@ nLin,000 PSay STR0014 + cAgrEmp + "-" + Posicione("XX1", 1, Left(TRBC230->TRB_FILIAL,2), "XX1_DESC")
					nLin++
				EndIf

				If !Empty(Right(TRBC230->TRB_FILIAL,2))
					If cAgrEmp+cAgrFil <> TRBC230->TRB_FILIAL
						cAgrFil  := Right(TRBC230->TRB_FILIAL,2)
						cFilAnt  := cEmpAnt+cAgrFil //Altera filial corrente 
						nFilQtde := 0
						nFilTotal:= 0
						DbSelectArea("XX2")
						DbSetOrder(1)
						
						If DbSeek(TRBC230->TRB_FILIAL)
							@ nLin,004 PSay STR0015 + cAgrFil + "-" + XX2_DSCFIL
						EndIf
						nLin++
					EndIf
					DbSelectArea("TRBC230")
				EndIf
			EndIf
			
			If lImpCli
				If nLin > 55
					nLin := Cabec(,STR0002,"","sm1c230")+1
				EndIf

				If MV_PAR12 == 1 	// Agrupa por Cliente
					SA1->( MsSeek(xFilial("SA1") + cquebra1 ) ) 
					@ nLin,003 Psay STR0009 + ":  " + AllTrim(cquebra1) + "-" + SA1->A1_NOME // " Cliente"
				ElseIf MV_PAR12 == 2		// Agrupa por Grupo de Produto
					SBM->( MsSeek(xFilial("SBM") + cquebra1 ) ) 
					@ nLin,003 Psay STR0010 + ":  " + AllTrim(cquebra1) + "-" + SBM->BM_DESCRI // " Grupo de Produto"					cAgrup2     := "TRB_CODGRP+TRB_DOC+TRB_SERIE+TRB_PESSOA+TRB_TIPO"
				Else
					@ nLin,003 Psay STR0018 + ":  " + Dtoc(cquebra1) // " Emissao"
				EndIf 

				nLin++
				@ nLin,000 Psay __PrtThinLine() 
				nLin++
				lImpCli := .F.
				lTotCli := .T.
				lTotal  := .T.
			EndIf
			// N.F     Serie  Emissao     CFOP      Cond.Pgto              Produto                                            Quantidade    Valor Unit.         Total item   Lote       Dt.Fabri.  Dt.Valid  "
			// XXXXXX    XXX  99/99/9999  XXXXXX   XXXXXXXXXXXXXXXXXXXX   XXXXXX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX      999999.99  99,999,999.99  99,999,999,999.99  XXXXXXXXXX   99/99/9999 99/99/9999
			// 12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			//         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16	   17        18        19

			If nLin > 60
				nLin := Cabec(,STR0002,"","sm1c230")+1
			EndIf
			lImpTot := .T.

			@ nLin,001 PSay TRBC230->TRB_DOC
			@ nLin,011 Psay TRBC230->TRB_SERIE
			@ nLin,016 PSay TRBC230->TRB_EMISSA
			@ nLin,028 Psay TRBC230->TRB_CFOP
	
			SE6->( MsSeek(xFilial("SE6") + TRBC230->TRB_COND ) )
			@ nLin,037 PSay SE6->E6_DESCRI

			@ nLin,060 Psay SubStr((AllTrim(TRBC230->TRB_CODPROD) + "-" + TRBC230->TRB_DESCRI),1,48)
			@ nLin,113 PSay Transform(TRBC230->TRB_QUANT,"@E 999999.99")
			@ nLin,125 Psay Transform(TRBC230->TRB_PRCUNI,"@E 99,999,999.99999")
			@ nLin,139 Psay Transform(TRBC230->TRB_TOTAL,"@E 99,999,999,999.99")

			@ nLin,158 PSay TRBC230->TRB_LOTE
			@ nLin,171 Psay TRBC230->TRB_DTFABR
			@ nLin,182 PSay TRBC230->TRB_DTVALI

			nTotClQtd += TRBC230->TRB_QUANT
			nTotClVal += TRBC230->TRB_TOTAL

			nTotQtd   += TRBC230->TRB_QUANT
			nTotVal   += TRBC230->TRB_TOTAL
			nLin++

			//Total Empresa
			nEmpTotal += TRBC230->TRB_TOTAL
			nEmpQtde  += TRBC230->TRB_QUANT

			//Total Filial
			If !Empty(cAgrFil)
				nFilTotal+= TRBC230->TRB_TOTAL
				nFilQtde += TRBC230->TRB_QUANT
			EndIf

			TRBC230->( DbSkip() )
		EndDo
		
		If MV_PAR12 == 2 //Agrupar por Produto
			If MV_PAR13 == 2 // SIM
				If cAgrEmp <> Left(TRBC230->TRB_FILIAL,2) 
					lEmpCli   := .T. //
				EndIf

				If lEmpCli
					If nLin > 60
						nLin := Cabec(,STR0002,"","sm1c230")+1
					EndIf
					@ nLin,000 Psay __PrtThinLine() 
					nLin++
					If MV_PAR12 == 1
						@ nLin,009 PSay AllTrim(cquebra1) + " - " + STR0007 // "Total Cliente"
					Else
						@ nLin,009 PSay AllTrim(cquebra1) + " - " + STR0011 // "Total Grupo de Produto"
					EndIf
					@ nLin,113 PSay Transform(nTotClQtd,"@E 999999.99")
					@ nLin,139 PSay Transform(nTotClVal,"@E 99,999,999,999.99")

					nTotClVal := 0
					nTotClQtd := 0
					nTotClBru := 0

					cquebra1  := &cAgrup1

					nLin := nLin + 2
					lEmpCli := .F.
				ElseIf cquebra1 <> &cAgrup1
					cquebra1 := &cAgrup1
				EndIf
			EndIf
			If MV_PAR13 == 2 // SIM
	
				If !Empty(cAgrFil)				
					If TRBC230->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> TRBC230->TRB_FILIAL .And. (!Empty(nFilQtde) .Or. !Empty(nFilTotal)))
						@ nLin,004 PSay STR0012 + cAgrFil
						@ nLin,105 PSay Transform(nFilQtde,"@E 99,999,999,999.99")
						@ nLin,139 PSay Transform(nFilTotal,"@E 99,999,999,999.99")
						nLin++
						nLin++
						nFilQtde  := 0
						nFilTotal := 0
					EndIf
				EndIf
				If !Empty(nEmpQtde) .Or. !Empty(nEmpTotal)
					If TRBC230->(Eof()) .Or. (cAgrEmp <> Left(TRBC230->TRB_FILIAL,2))
						@ nLin,000 PSay STR0013 + cAgrEmp
						@ nLin,105 PSay Transform(nEmpQtde,"@E 99,999,999,999.99")
						@ nLin,139 PSay Transform(nEmpTotal,"@E 99,999,999,999.99")
						nLin++
						nEmpQtde  := 0
						nEmpTotal := 0
					EndIf
				EndIf
			EndIf
				
		EndIf
		If MV_PAR13 == 2//Considera Filtro Empresa = SIM		
			If TRBC230->(!Eof()) .And. cAgrEmp+cAgrFil <> TRBC230->TRB_FILIAL 
				If !Empty(cAgrFil) 
					If TRBC230->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> TRBC230->TRB_FILIAL .And. (!Empty(nFilQtde) .Or. !Empty(nFilTotal)))
						@ nLin,004 PSay STR0012 + cAgrFil 
						@ nLin,105 PSay Transform(nFilQtde,"@E 99,999,999,999.99")
						@ nLin,139 PSay Transform(nFilTotal,"@E 99,999,999,999.99")
						nLin++
						nLin++
						nFilQtde  := 0
						nFilTotal := 0
					EndIf
				EndIf
			EndIf
		EndIf
	EndDo
	If MV_PAR12 == 1 .Or. MV_PAR13 == 1
		If lTotCli

			If nLin > 60
				nLin := Cabec(,STR0002,"","sm1c230")+1
			EndIf
			@ nLin,000 Psay __PrtThinLine() 
			nLin++
			If MV_PAR12 == 1
				@ nLin,009 PSay AllTrim(cquebra1) + " - " + STR0007 // "Total Cliente"
			ElseIf MV_PAR12 == 2 
				@ nLin,009 PSay AllTrim(cquebra1) + " - " + STR0011 // "Total Grupo de Produto"
			Else 
				@ nLin,009 PSay Dtoc(cquebra1) + " - " + STR0036 // "Total do dia"
			EndIf
			@ nLin,113 PSay Transform(nTotClQtd,"@E 999999.99")
			@ nLin,139 PSay Transform(nTotClVal,"@E 99,999,999,999.99")

			nTotClVal := 0
			nTotClQtd := 0
			nTotClBru := 0

			cquebra1     := &cAgrup1

			nLin := nLin + 2
			lTotCli := .F.
		ElseIf cquebra1 <> &cAgrup1
			cquebra1 := &cAgrup1
		EndIf
		If MV_PAR13 == 2 // SIM

			If !Empty(cAgrFil)				
				If TRBC230->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> TRBC230->TRB_FILIAL .And. (!Empty(nFilQtde) .Or. !Empty(nFilTotal)))
					@ nLin,004 PSay STR0012 + cAgrFil
					@ nLin,105 PSay Transform(nFilQtde,"@E 99,999,999,999.99")
					@ nLin,139 PSay Transform(nFilTotal,"@E 99,999,999,999.99")
					nLin++
					nLin++
					nFilQtde  := 0
					nFilTotal := 0
				EndIf
			EndIf
			If !Empty(nEmpQtde) .Or. !Empty(nEmpTotal)
				If TRBC230->(Eof()) .Or. (cAgrEmp <> Left(TRBC230->TRB_FILIAL,2))
					@ nLin,000 PSay STR0013 + cAgrEmp
					@ nLin,105 PSay Transform(nEmpQtde,"@E 99,999,999,999.99")
					@ nLin,139 PSay Transform(nEmpTotal,"@E 99,999,999,999.99")
					nLin++
					nEmpQtde  := 0
					nEmpTotal := 0
				EndIf
			EndIf
		EndIf
	EndIf 
EndDo

If lTotal
	If nLin > 60
		nLin := Cabec(,STR0002,"","sm1c230")+1
	EndIf
	nLin++

	@ nLin,000 Psay __PrtThinLine() 
	nLin++

	@ nLin,009 PSay STR0008 // "Total Geral"
	@ nLin,113 PSay Transform(nTotQtd,"@E 999999.99")
	@ nLin,139 PSay Transform(nTotVal,"@E 99,999,999,999.99")

	nLin := nLin + 2	
EndIf	
Roda()

// Restaura o cEmpAnt e cFilAnt
cEmpAnt 	:= cEmpBak
cFilAnt 	:= cFilBak
cAliasEsp 	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaArqTMPºAutor  ³WILSON JORGE TEDOKONº Data ³  22/09/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria arquivo temporário para o relatório                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CriaArqTMP()
Local aStru      := {}
Local aTamSX3    := {}

aTamSX3 := TamSX3("F2_FILIAL")
Aadd( aStru,{ "TRB_FILIAL" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("F2_DOC")
Aadd( aStru,{ "TRB_DOC" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("F2_SERIE")
Aadd( aStru,{ "TRB_SERIE" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("F2_EMISSAO")
Aadd( aStru,{ "TRB_EMISSA" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("F2_PESSOA")
Aadd( aStru,{ "TRB_PESSOA" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("D2_TIPO")
Aadd( aStru,{ "TRB_TIPO" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("D2_CFOP")
Aadd( aStru,{ "TRB_CFOP" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("F2_COND")
Aadd( aStru,{ "TRB_COND" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("D2_CODPROD")
Aadd( aStru,{ "TRB_CODPRO" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("D2_DESCRI")
Aadd( aStru,{ "TRB_DESCRI" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("B1_CODGRP")
Aadd( aStru,{ "TRB_CODGRP" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("D2_QUANT")
Aadd( aStru,{ "TRB_QUANT" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("D2_PRCUNI")
Aadd( aStru,{ "TRB_PRCUNI" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("D2_TOTAL")
Aadd( aStru,{ "TRB_TOTAL" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("B2_LOTE")
Aadd( aStru,{ "TRB_LOTE" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("B2_DTFABRI")
Aadd( aStru,{ "TRB_DTFABR" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("B2_DTVALID")
Aadd( aStru,{ "TRB_DTVALI" ,aTamSX3[3], aTamSX3[1], aTamSX3[2]})
aTamSX3 := TamSX3("F1_VALBRUT")
Aadd( aStru,{ "TRB_VALBRU", aTamSX3[3], aTamSX3[1], aTamSX3[2]})

//Campos da temporaria utilizados para posicionamento correto do cursor nas tabelas durante impressão do relatório
Aadd( aStru,{ "TRB_SEEKF2", "C", 23, 0})
Aadd( aStru,{ "TRB_SEEKD2", "C", 25, 0})

cNomArq  := CriaTrab(aStru,.T.)
cNomArq1 := Subs(cNomArq,1,7)+"A"

DbUseArea(.T.,,cNomArq,"TRBC230",.F.,.F.)
//Índice 1
If MV_PAR12 == 1 	// Agrupa por Cliente
	IndRegua("TRBC230",cNomArq1,IIF(MV_PAR13==2,"TRB_FILIAL+","")+"TRB_PESSOA+TRB_DOC+TRB_SERIE+TRB_PESSOA+TRB_TIPO",,,OemToAnsi("Indexando Arquivo...")) //"Indexando Arquivo..."
ElseIf MV_PAR12 == 2		// Agrupa por Grupo de Produto
	IndRegua("TRBC230",cNomArq1,IIF(MV_PAR13==2,"TRB_FILIAL+","")+"TRB_CODGRP+TRB_DOC+TRB_SERIE+TRB_PESSOA+TRB_TIPO",,,OemToAnsi("Indexando Arquivo...")) //"Indexando Arquivo..."
Else				// Emissão
	IndRegua("TRBC230",cNomArq1,IIF(MV_PAR13==2,"TRB_FILIAL+","")+"DTOS(TRB_EMISSA)+TRB_DOC+TRB_SERIE+TRB_PESSOA+TRB_TIPO",,,OemToAnsi("Indexando Arquivo...")) //"Indexando Arquivo..."
EndIf

dbClearIndex()

dbSetIndex(cNomArq1+OrdBagExt())

Return
/*/{Protheus.doc} CalcTotD2
Recebe um RECNO de um item da NF e retorna a quantidade de itens
que a nota tem. Também calcula a soma do D2_TOTAL e D2_VALBRUT de todos os itens da nota
@author Mateus Boiani
@since 06/01/2017
@version 1.0
/*/
Static Function CalcTotD2(nChave, nD2TOTAL, nD2VALBRUT, nDEVOL)
Local aArea := GetArea()
Local aAreaSD2 := SD2->(GetArea())
Local cChave := ""
Local nCont := 0
Local cAliasRel1 := "SD2"
Local aAbateDev := {}

DBSelectArea("SD2")
DbSetOrder(1)
DbGoTop()
DBGoTo(nChave)
cChave := D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO
While D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO == cChave

	aAbateDev := SmAbateDev(	(cAliasRel1)->D2_DOC,;
				(cAliasRel1)->D2_SERIE,;
				(cAliasRel1)->D2_PESSOA,;
				(cAliasRel1)->D2_CODPROD,;
				(cAliasRel1)->D2_ITEM,;
				.F.)
	If !Empty(aAbateDev)//Subtrai o valor devolvido
		nDEVOL += aAbateDev[1][1] 	
	EndIf	
	nD2TOTAL += D2_TOTAL
	nD2VALBRUT += D2_VALBRUT
	SD2->(DbSkip())
	nCont++
End

RestArea(aAreaSD2)
RestArea(aArea)
Return nCont
