#INCLUDE "sm1c220.ch" 
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1c220  ³ Autor ³ Wellington A Santos   ³ Data ³10/02/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Nf Emitida por cliente                                     ³±±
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß	ßßßßßßßßßßßßßßßßß
*/
Function sm1c220()
Local aStru     := {}
Local cPerg     := "M1C220"
Local aPerg     := SmPergunte(cPerg)

Static cIndex	:= CriaTrab(,.F.)

aAdd(aStru,{"FILIAL"     ,"C",4,0})
aAdd(aStru,{"PESSOA"     ,"C",6,0})
aAdd(aStru,{"DOC"        ,"C",9,0})
aAdd(aStru,{"SERIE"      ,"C",3,0})
aAdd(aStru,{"EMISSAO"    ,"D",8,0})
aAdd(aStru,{"CFOP"       ,"C",5,0})
aAdd(aStru,{"VALBRUT"    ,"N",14,2})
aAdd(aStru,{"DESCCOND"   ,"C",20,0})
aAdd(aStru,{"CODPROD"    ,"C",15,0})
aAdd(aStru,{"DESCRI"     ,"C",100,0})
aAdd(aStru,{"QUANT"      ,"N",14,2})
aAdd(aStru,{"PRCUNI"     ,"N",14,5})
aAdd(aStru,{"TOTAL"      ,"N",14,2})
aAdd(aStru,{"LOTE"       ,"C",10,0})
aAdd(aStru,{"DTFABRI"    ,"D",8,0})
aAdd(aStru,{"DTVALID"    ,"D",8,0})

DbCreate(cIndex,aStru)
DbUseArea(.T.,,cIndex,cIndex,.F.,.F.)
IndRegua(cIndex,cIndex,"FILIAL+PESSOA+DOC+SERIE")

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
Else
	SetPrint("sm1c220",STR0001,cPerg,220,.F.,.T.) //'Nf emitidas por cliente'
	
	SetDefault()
	RptStatus({|lEnd| M1C220Set(@lEnd)},STR0001) 
	
	EndPrint()	
EndIf
DbSelectArea(cIndex)
DbCloseArea()
FErase(cIndex+GetDbExtension())
FErase(cIndex+OrdBagExt())

                 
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

oReport:= TReport():New("SM1C220",STR0001,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport)},STR0031,,,,,.F.)//"Nf emitidas por cliente"
oReport:SetLandscape()  //Define orientação de página do relatório como paisagem
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Cabeçalho Empresa/Filial"   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:= TRSection():New(oReport,STR0029,{cIndex},,,,,,.T.)//"Cabeçalho Empresa/Filial"
oSec1:SetTotalInLine(.F.)
oSec1:SetEditCell(.F.)//Desabilita Edicao
oSec1:SetLineStyle(.T.)

TRCell():New(oSec1,"cEmpresa"         ,cIndex,STR0011,PesqPict("XX1","XX1_DESC"     ),TamSX3("XX1_DESC" )[1],/*lPixel*/,)//"Empresa"
oSec1:Cell("cEmpresa"  ):SetCellBreak(.T.)
TRCell():New(oSec1,"cFilial"          ,cIndex,STR0012,PesqPict("XX2","XX2_DSCFIL"   ),TamSX3("XX2_DSCFIL" )[1],/*lPixel*/,)//"Filial"
oSec1:Cell("cFilial"  ):SetCellBreak(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cliente                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec2:= TRSection():New(oReport,STR0030,{"SF2"})//"Cliente"
oSec2:SetTotalInLine(.F.)
oSec2:SetLineStyle(.T.)

TRCell():New(oSec2,"cPessoa"           ,cIndex,STR0005,PesqPict("SA1","A1_NOME"     ),TamSX3("A1_NOME" )[1]+7,/*lPixel*/,{||(cIndex)->PESSOA+"-"+;
																																			Posicione("SA1",1,(cIndex)->PESSOA,"A1_NOME")},)//"Pessoa"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Relação de NF                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec3:= TRSection():New(oReport,STR0028,{"SF2"},,,,,,.T.)//Relação de NF
oSec3:SetTotalInLine(.F.)

TRCell():New(oSec3,"cNF"           ,cIndex,STR0013,PesqPict("SF2","F2_DOC"      ),TamSX3("F2_DOC" )[1]    ,/*lPixel*/,{||(cIndex)->DOC},"LEFT")//"N.F"
TRCell():New(oSec3,"cSerie"       ,cIndex,STR0014,PesqPict("SF2","F2_SERIE"    ),TamSX3("F2_SERIE" )[1]  ,/*lPixel*/,{||(cIndex)->SERIE},"LEFT")//"Serie"
TRCell():New(oSec3,"cEmissao"     ,cIndex,STR0015,PesqPict("SF2","F2_EMISSAO" ),TamSX3("F2_EMISSAO" )[1],/*lPixel*/,{||(cIndex)->EMISSAO},"LEFT")//"Emissão"
TRCell():New(oSec3,"cFop"          ,cIndex,STR0016,PesqPict("SF2","D2_CFOP"    ),TamSX3("D2_CFOP" )[1]   ,/*lPixel*/,{||(cIndex)->CFOP},"LEFT")//"CFOP"
TRCell():New(oSec3,"nValBrut"     ,cIndex,STR0017,PesqPict("SF2","F2_VALBRUT" ),TamSX3("F2_VALBRUT" )[1],/*lPixel*/,{||(cIndex)->VALBRUT},"RIGHT")//"Valor Total N.F."
TRCell():New(oSec3,"cCondPag"     ,cIndex,STR0018,PesqPict("SF2","F2_COND"    ),TamSX3("F2_COND" )[1]    ,/*lPixel*/,{||(cIndex)->DESCCOND},"LEFT")//"	Cond. Pgto"
TRCell():New(oSec3,"cProduto"     ,cIndex,STR0032,PesqPict("SD2","D2_CODPROD" ),TamSX3("D2_CODPROD" )[1],/*lPixel*/,{||(cIndex)->CODPROD },"LEFT")//"Codigo"
TRCell():New(oSec3,"cDesc"        ,cIndex,STR0020,PesqPict("SB1","B1_DESCRI"   ),33,/*lPixel*/           ,{||SubStr((cIndex)->DESCRI,1,32)},"LEFT")//"Descrição"
TRCell():New(oSec3,"nQuant"       ,cIndex,STR0021,PesqPict("SD2","D2_VALDESC"  ),TamSX3("D2_VALDESC" )[1]  ,/*lPixel*/,{||(cIndex)->QUANT},"RIGHT",,"RIGHT")//"Quantidade"
TRCell():New(oSec3,"nValUnit"     ,cIndex,STR0022,PesqPict("SD2","D2_PRCUNI"  ),TamSX3("D2_PRCUNI" )[1] ,/*lPixel*/,{||(cIndex)->PRCUNI},"RIGHT",,"RIGHT")//"Valor Unit."
TRCell():New(oSec3,"nTotItem"     ,cIndex,STR0023,PesqPict("SD2","D2_TOTAL"    ),TamSX3("D2_TOTAL" )[1]  ,/*lPixel*/,{||(cIndex)->TOTAL},"RIGHT",,"RIGHT")//"Total Item"
TRCell():New(oSec3,"cLote"        ,cIndex,STR0024,PesqPict("SB2","B2_LOTE"     ),TamSX3("B2_LOTE" )[1]    ,/*lPixel*/,{||(cIndex)->LOTE},"LEFT")//"Lote"
TRCell():New(oSec3,"dDtFabri"     ,cIndex,STR0025,PesqPict("SB2","B2_DTFABRI" ),TamSX3("B2_DTFABRI" )[1] ,/*lPixel*/,{||(cIndex)->DTFABRI},"LEFT")//"Dt.Fabri"
TRCell():New(oSec3,"dDtValid"     ,cIndex,STR0026,PesqPict("SB2","B2_DTVALID" ),TamSX3("B2_DTVALID" )[1] ,/*lPixel*/,{||(cIndex)->DTVALID},"LEFT")//"Dt.Valid"

oSec3:SetTotalText(STR0027)//"Total  Pessoa"
TRFunction():New(oSec3:Cell("nValBrut"),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF2","F2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec3:Cell("nQuant"   ),/*cName*/,"SUM",/*oBreak*/,"","@E 999999.99"               ,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec3:Cell("nTotItem" ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SD2","D2_TOTAL"),/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Filial "              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTotFil:= TRSection():New(oReport,STR0009,{cIndex},,,,,,.T.)
oTotFil:SetTotalInLine(.F.)
oTotFil:HideHeader()
oTotFil:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oTotFil,"cNF"           ,cIndex,STR0013,PesqPict("SF2","F2_DOC"      ),TamSX3("F2_DOC" )[1]    ,/*lPixel*/,{||(cIndex)->DOC},"LEFT")//"N.F"
oTotFil:Cell("cNF"):HideHeader()
oTotFil:Cell("cNF"):Hide()
TRCell():New(oTotFil,"cSerie"       ,cIndex,STR0014,PesqPict("SF2","F2_SERIE"    ),TamSX3("F2_SERIE" )[1]  ,/*lPixel*/,{||(cIndex)->SERIE},"LEFT")//"Serie"
oTotFil:Cell("cSerie"):HideHeader()
oTotFil:Cell("cSerie"):Hide()
TRCell():New(oTotFil,"cEmissao"     ,cIndex,STR0015,PesqPict("SF2","F2_EMISSAO" ),TamSX3("F2_EMISSAO" )[1],/*lPixel*/,{||(cIndex)->EMISSAO},"LEFT")//"Emissão"
oTotFil:Cell("cEmissao"):HideHeader()
oTotFil:Cell("cEmissao"):Hide()
TRCell():New(oTotFil,"cFop"          ,cIndex,STR0016,PesqPict("SF2","D2_CFOP"    ),TamSX3("D2_CFOP" )[1]   ,/*lPixel*/,{||(cIndex)->CFOP},"LEFT")//"CFOP"
oTotFil:Cell("cFop"):HideHeader()
oTotFil:Cell("cFop"):Hide()
TRCell():New(oTotFil,"nFilBrut"     ,cIndex,STR0017,PesqPict("SF2","F2_VALBRUT" ),TamSX3("F2_VALBRUT" )[1],/*lPixel*/,{||(cIndex)->VALBRUT},"RIGHT")//"Valor Total N.F."
oTotFil:Cell("nFilBrut"):HideHeader()
TRCell():New(oTotFil,"cCondPag"     ,cIndex,STR0018,PesqPict("SF2","F2_COND"    ),TamSX3("F2_COND" )[1]    ,/*lPixel*/,{||(cIndex)->DESCCOND},"LEFT")//"	Cond. Pgto"
oTotFil:Cell("cCondPag"):HideHeader()
oTotFil:Cell("cCondPag"):Hide()
TRCell():New(oTotFil,"cProduto"     ,cIndex,STR0019,PesqPict("SD2","D2_CODPROD" ),TamSX3("D2_CODPROD" )[1],/*lPixel*/,{||(cIndex)->CODPROD },"LEFT")//"Produto"
oTotFil:Cell("cProduto"):HideHeader()
oTotFil:Cell("cProduto"):Hide()
TRCell():New(oTotFil,"cDesc"        ,cIndex,STR0020,PesqPict("SB1","B1_DESCRI"   ),33,/*lPixel*/           ,{||SubStr((cIndex)->DESCRI,1,40)},"LEFT")//"Descrição"
oTotFil:Cell("cDesc"):HideHeader()
oTotFil:Cell("cDesc"):Hide()
TRCell():New(oTotFil,"nQuantFil"       ,cIndex,STR0021,PesqPict("SD2","D2_VALDESC"  ),TamSX3("D2_VALDESC" )[1]  ,/*lPixel*/,{||(cIndex)->QUANT},"RIGHT")//"Quantidade"
oTotFil:Cell("nQuantFil"):HideHeader()
TRCell():New(oTotFil,"nValUnit"     ,cIndex,STR0022,PesqPict("SD2","D2_VALDESC"  ),TamSX3("D2_VALDESC" )[1] ,/*lPixel*/,{||(cIndex)->PRCUNI},"RIGHT")//"Valor Unit."
oTotFil:Cell("nValUnit"):HideHeader()
oTotFil:Cell("nValUnit"):Hide()
TRCell():New(oTotFil,"nTotFil"     ,cIndex,STR0023,PesqPict("SD2","D2_TOTAL"    ),TamSX3("D2_TOTAL" )[1]  ,/*lPixel*/,{||(cIndex)->TOTAL},"RIGHT")//"Total Item"
oTotFil:Cell("nTotFil"):HideHeader()
TRCell():New(oTotFil,"cLote"        ,cIndex,STR0024,PesqPict("SB2","B2_LOTE"     ),TamSX3("B2_LOTE" )[1]    ,/*lPixel*/,{||(cIndex)->LOTE},"LEFT")//"Lote"
oTotFil:Cell("cLote"):HideHeader()
oTotFil:Cell("cLote"):Hide()
TRCell():New(oTotFil,"dDtFabri"     ,cIndex,STR0025,PesqPict("SB2","B2_DTFABRI" ),TamSX3("B2_DTFABRI" )[1] ,/*lPixel*/,{||(cIndex)->DTFABRI},"LEFT")//"Dt.Fabri"
oTotFil:Cell("dDtFabri"):HideHeader()
oTotFil:Cell("dDtFabri"):Hide()
TRCell():New(oTotFil,"dDtValid"     ,cIndex,STR0026,PesqPict("SB2","B2_DTVALID" ),TamSX3("B2_DTVALID" )[1] ,/*lPixel*/,{||(cIndex)->DTVALID},"LEFT")//"Dt.Valid"
oTotFil:Cell("dDtValid"):HideHeader()
oTotFil:Cell("dDtValid"):Hide()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Empresa "             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTotEmp:= TRSection():New(oReport,STR0010,{cIndex},,,,,,.T.)
oTotEmp:SetTotalInLine(.F.)
oTotEmp:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oTotEmp,"cNF"           ,cIndex,STR0013,PesqPict("SF2","F2_DOC"      ),TamSX3("F2_DOC" )[1]    ,/*lPixel*/,{||(cIndex)->DOC},"LEFT")//"N.F"
oTotEmp:Cell("cNF"):HideHeader()
oTotEmp:Cell("cNF"):Hide()
TRCell():New(oTotEmp,"cSerie"       ,cIndex,STR0014,PesqPict("SF2","F2_SERIE"    ),TamSX3("F2_SERIE" )[1]  ,/*lPixel*/,{||(cIndex)->SERIE},"LEFT")//"Serie"
oTotEmp:Cell("cSerie"):HideHeader()
oTotEmp:Cell("cSerie"):Hide()
TRCell():New(oTotEmp,"cEmissao"     ,cIndex,STR0015,PesqPict("SF2","F2_EMISSAO" ),TamSX3("F2_EMISSAO" )[1],/*lPixel*/,{||(cIndex)->EMISSAO},"LEFT")//"Emissão"
oTotEmp:Cell("cEmissao"):HideHeader()
oTotEmp:Cell("cEmissao"):Hide()
TRCell():New(oTotEmp,"cFop"          ,cIndex,STR0016,PesqPict("SF2","D2_CFOP"    ),TamSX3("D2_CFOP" )[1]   ,/*lPixel*/,{||(cIndex)->CFOP},"LEFT")//"CFOP"
oTotEmp:Cell("cFop"):HideHeader()
oTotEmp:Cell("cFop"):Hide()
TRCell():New(oTotEmp,"nEmpBrut"     ,cIndex,STR0017,PesqPict("SF2","F2_VALBRUT" ),TamSX3("F2_VALBRUT" )[1],/*lPixel*/,{||(cIndex)->VALBRUT},"RIGHT")//"Valor Total N.F."
oTotEmp:Cell("nEmpBrut"):HideHeader()
TRCell():New(oTotEmp,"cCondPag"     ,cIndex,STR0018,PesqPict("SF2","F2_COND"    ),TamSX3("F2_COND" )[1]    ,/*lPixel*/,{||(cIndex)->DESCCOND},"LEFT")//"	Cond. Pgto"
oTotEmp:Cell("cCondPag"):HideHeader()
oTotEmp:Cell("cCondPag"):Hide()
TRCell():New(oTotEmp,"cProduto"     ,cIndex,STR0019,PesqPict("SD2","D2_CODPROD" ),TamSX3("D2_CODPROD" )[1],/*lPixel*/,{||(cIndex)->CODPROD },"LEFT")//"Produto"
oTotEmp:Cell("cProduto"):HideHeader()
oTotEmp:Cell("cProduto"):Hide()
TRCell():New(oTotEmp,"cDesc"        ,cIndex,STR0020,PesqPict("SB1","B1_DESCRI"   ),33,/*lPixel*/           ,{||SubStr((cIndex)->DESCRI,1,40)},"LEFT")//"Descrição"
oTotEmp:Cell("cDesc"):HideHeader()
oTotEmp:Cell("cDesc"):Hide()
TRCell():New(oTotEmp,"nQuantEmp"       ,cIndex,STR0021,PesqPict("SD2","D2_VALDESC"  ),TamSX3("D2_VALDESC" )[1]  ,/*lPixel*/,{||(cIndex)->QUANT},"RIGHT")//"Quantidade"
oTotEmp:Cell("nQuantEmp"):HideHeader()
TRCell():New(oTotEmp,"nValUnit"     ,cIndex,STR0022,PesqPict("SD2","D2_VALDESC"  ),TamSX3("D2_VALDESC" )[1] ,/*lPixel*/,{||(cIndex)->PRCUNI},"RIGHT")//"Valor Unit."
oTotEmp:Cell("nValUnit"):HideHeader()
oTotEmp:Cell("nValUnit"):Hide()
TRCell():New(oTotEmp,"nTotEmp"     ,cIndex,STR0023,PesqPict("SD2","D2_TOTAL"    ),TamSX3("D2_TOTAL" )[1]  ,/*lPixel*/,{||(cIndex)->TOTAL},"RIGHT")//"Total Item"
oTotEmp:Cell("nTotEmp"):HideHeader()
TRCell():New(oTotEmp,"cLote"        ,cIndex,STR0024,PesqPict("SB2","B2_LOTE"     ),TamSX3("B2_LOTE" )[1]    ,/*lPixel*/,{||(cIndex)->LOTE},"LEFT")//"Lote"
oTotEmp:Cell("cLote"):HideHeader()
oTotEmp:Cell("cLote"):Hide()
TRCell():New(oTotEmp,"dDtFabri"     ,cIndex,STR0025,PesqPict("SB2","B2_DTFABRI" ),TamSX3("B2_DTFABRI" )[1] ,/*lPixel*/,{||(cIndex)->DTFABRI},"LEFT")//"Dt.Fabri"
oTotEmp:Cell("dDtFabri"):HideHeader()
oTotEmp:Cell("dDtFabri"):Hide()
TRCell():New(oTotEmp,"dDtValid"     ,cIndex,STR0026,PesqPict("SB2","B2_DTVALID" ),TamSX3("B2_DTVALID" )[1] ,/*lPixel*/,{||(cIndex)->DTVALID},"LEFT")//"Dt.Valid"
oTotEmp:Cell("dDtValid"):HideHeader()
oTotEmp:Cell("dDtValid"):Hide()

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
Local oSec1     := oReport:Section(1)
Local oSec2     := oReport:Section(2)
Local oSec3     := oReport:Section(3)
Local oTotFil   := oReport:Section(4)
Local oTotEmp   := oReport:Section(5)
Local cAgrEmp   := "" // Agrupamento da empresa
Local cAgrFil   := "" // Agrupamento da filial
Local cAgrup    := ""
Local nEmpBrut  := 0
Local nQuantEmp := 0
Local nTotEmp   := 0
Local nFilQtde  := 0
Local nValFil   := 0 
Local nFilTotal := 0
Local nFilBrut  := 0
Local cQuebra   := ""
Local cQuebra1  := ""
Local cPessoa   := ""
Local cChave    := ""
Local cCfop     := ""
Local cProc     :=  M1C220Temp(,.F.,oReport)

DbSelectArea(cIndex)
DbGoTop()

cAgrup := "(cIndex)->FILIAL"

cAgrEmp := ""
cQuebra := &cAgrup
While !oReport:Cancel() .And.  (cIndex)->( !Eof() ) .And.  cQuebra == &cAgrup

	oSec2:Init()		
	oSec3:Init()
	
	If MV_PAR12 == 2
		cPessoa := "(cIndex)->PESSOA+(cIndex)->FILIAL"
	Else
		cPessoa := "(cIndex)->PESSOA"
	EndIf
	
	cQuebra1 := &cPessoa
	While  (cIndex)->( !Eof()) .And.  &cPessoa == cQuebra1
		
		M1C220Fil(oReport,@cAgrEmp,@nQuantEmp,@nTotEmp,@cAgrFil,@nFilQtde,@nFilTotal,@nEmpBrut,@nFilBrut)
		TRPosition():New(oSec2,"SF2",1,{|| xFilial( "SF2" )+(cIndex)->(DOC+SERIE+PESSOA)})
		
		oSec2:PrintLine()
		oSec2:Finish()
		
		oSec3:SetRelation({|| (cIndex)->(PESSOA+DOC+SERIE) },cIndex,1,.T.)
		oSec3:SetParentFilter( {|cParam| (cIndex)->PESSOA+(cIndex)->FILIAL == cParam }, {||(cIndex)->PESSOA+(cIndex)->FILIAL } )
		TRPosition():New(oSec3,"SF2",1,{|| xFilial( "SF2" )+(cIndex)->(DOC+SERIE+PESSOA)})
		If cChave == (cIndex)->DOC+(cIndex)->SERIE+DTOC((cIndex)->EMISSAO)+cValToChar((cIndex)->VALBRUT)
			oSec3:Cell("cNF"):SetValue("")
			oSec3:Cell("cSerie"):SetValue("")
			oSec3:Cell("cEmissao"):SetValue("")
			If cCfop == (cIndex)->CFOP
				oSec3:Cell("cFop"):SetValue("")
			Else
				oSec3:Cell("cFop"):SetValue((cIndex)->CFOP)
			EndIf			
			oSec3:Cell("nValBrut"):SetValue("")
			oSec3:Cell("nValBrut"):SetPicture("")
			oSec3:Cell("cCondPag"):SetValue("")
		Else
			oSec3:Cell("cNF"):SetValue((cIndex)->DOC)
			oSec3:Cell("cSerie"):SetValue((cIndex)->SERIE)
			oSec3:Cell("cEmissao"):SetValue((cIndex)->EMISSAO)
			oSec3:Cell("cFop"):SetValue((cIndex)->CFOP)
			oSec3:Cell("nValBrut"):SetValue((cIndex)->VALBRUT)
			oSec3:Cell("nValBrut"):SetPicture(PesqPict("SF2","F2_VALBRUT"))
			oSec3:Cell("cCondPag"):SetValue((cIndex)->DESCCOND)
		EndIf
		oSec3:PrintLine()
		
		cCfop := (cIndex)->CFOP
		cChave := (cIndex)->DOC+(cIndex)->SERIE+DTOC((cIndex)->EMISSAO)+cValToChar((cIndex)->VALBRUT)
		(cIndex)->( DbSkip())
	EndDo	
	oSec3:Finish()	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ "Total Filial "              |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If MV_PAR12 == 2
		If !Empty(cAgrFil)
			If(cIndex)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cIndex)->FILIAL .And. (!Empty(nFilQtde) .Or. !Empty(nFilTotal)))
				oTotFil:Init()
				
				If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
					oTotFil:lEnabled:=.F.
				Else
					oReport:PrintText(STR0009 + cAgrFil )//"Total Filial "
				EndIf
				
				oReport:ThinLine()
				oTotFil:Cell("nFilBrut"   ):SetValue(nFilBrut )
				oTotFil:Cell("nQuantFil"  ):SetValue(nFilQtde )
				oTotFil:Cell("nTotFil"    ):SetValue(nFilTotal)
				oTotFil:PrintLine()
				oTotFil:Finish()
				nFilBrut  := 0
				nValFil   := 0
				nFilQtde  := 0
				nFilTotal := 0
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ "Total Empresa "             |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cAgrEmp <> Left((cIndex)->FILIAL,2)
			oTotEmp:Init()
			
			If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
				oTotEmp:lEnabled:=.F.
			Else
				oReport:PrintText(STR0010 + cAgrEmp)//"Total Empresa "
			EndIf		
			
			oReport:ThinLine()
			oTotEmp:Cell("nEmpBrut"   ):SetValue(nEmpBrut  )
			oTotEmp:Cell("nQuantEmp"  ):SetValue(nQuantEmp )
			oTotEmp:Cell("nTotEmp"    ):SetValue(nTotEmp   )
			oTotEmp:PrintLine()
			oTotEmp:Finish()
			nEmpBrut  := 0
			nTotEmp   := 0
			nQuantEmp := 0
			nFilBrut  := 0
			nFilQtde  := 0
			nFilTotal := 0			
		EndIf
	Else
		oTotFil:Disable()
		oTotEmp:Disable()
	EndIf
	cQuebra := (cIndex)->FILIAL
	If MV_PAR12 == 2
		cPessoa := (cIndex)->PESSOA+(cIndex)->FILIAL
	Else
		cPessoa := (cIndex)->PESSOA
	EndIf
EndDo

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M1C220Fil³ Autor ³ David Moraes          ³ Data ³22/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Empresa/Filial                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1C220Fil(oReport,cNovaPag,nQuantEmp,nTotEmp,cAgrFil,nFilQtde,nFilTotal,nEmpBrut,nFilBrut)
Local oSec1     := oReport:Section(1)
Local cAgrEmp   := cNovaPag

nEmpBrut  += (cIndex)->VALBRUT
nQuantEmp += (cIndex)->QUANT
nTotEmp   += (cIndex)->TOTAL
nFilBrut  += (cIndex)->VALBRUT
nFilQtde  += (cIndex)->QUANT
nFilTotal += (cIndex)->TOTAL

If MV_PAR12 == 2
	If cNovaPag <> Left((cIndex)->FILIAL,2)
		oReport:EndPage()//Fim da Página
		oReport:SetStartPage(.T.)//Nova Página
		cNovaPag := Left((cIndex)->FILIAL,2) 
	EndIf
	If cAgrEmp <> Left((cIndex)->FILIAL,2) .Or. cAgrEmp <> Right((cIndex)->FILIAL,2)
		oSec1:Init()
		oSec1:Cell("cFilial"):Enable()
		If cAgrEmp <> Left((cIndex)->FILIAL,2)
			oSec1:Cell("cEmpresa" ):Enable()
			cAgrEmp   := Left((cIndex)->FILIAL,2)
			cEmpAnt   := cAgrEmp //Altera empresa corrente
			cAgrFil   := ""
		
			oSec1:Cell("cEmpresa" ):SetValue(cAgrEmp + "-" +Posicione("XX1", 1,Left((cIndex)->FILIAL,2), "XX1_DESC"))					
		EndIf

		If !Empty(Right((cIndex)->FILIAL,2))
			If cAgrEmp+cAgrFil <> (cIndex)->FILIAL
				cAgrFil  := Right((cIndex)->FILIAL,2)	
				cFilAnt  := cEmpAnt+cAgrFil //Altera filial corrente
				DbSelectArea("XX2")
				DbSetOrder(1)
				If DbSeek((cIndex)->FILIAL)
					oSec1:Cell("cFilial" ):SetValue(cAgrFil + "-" + XX2_DSCFIL)
				EndIf
			Else
				oSec1:Cell("cFilial"):Disable()
			EndIf
			DbSelectArea(cIndex)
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
±±³Fun‡…o    ³ C220IMP  ³ Autor ³ Wellington A Santos   ³ Data ³10/02/2010³±±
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
Static Function M1C220Temp(lEnd,lSetPrint,oReport)
Local cAliasRel := ""
Local cFilter   := ""
Local cQuebra   := ""
Local cNota     := ""

cAliasRel := "SF2"

DbSelectarea("SF2")
SF2->( DbSetOrder(2) ) //F2_FILIAL+F2_PESSOA+F2_DOC+F2_SERIE#STR01286

If MV_PAR12 == 1//NAO
	cFilter := 	" F2_FILIAL == '" + xFilial("SF2") + "' .And. "
Else
	cFilter := SmFiltrFil(MV_PAR13, MV_PAR14, "SF2")
EndIf
cFilter +=  " DtoS(F2_EMISSAO) >= '" + Dtos(mv_par01) + "' .And. Dtos(F2_EMISSAO) <= '" + Dtos(mv_par02) + "' .And. "
cFilter +=  " F2_PESSOA  >= '" + mv_par03 + "' .And. F2_PESSOA  <= '" + mv_par04 + "' .And. "
cFilter +=  " F2_STATUS <> '2' " 
If mv_par11 == 1 // NF de venda?
	cFilter +=  " .And. F2_BASEDUP > 0 "
ElseIf mv_par11 == 2
	cFilter +=  " .And. F2_BASEDUP <= 0 "
EndIf
If !lSetPrint
	IF(!Empty(oReport:Section(2):GetAdvplExp('SF2')))
		cFilter+=" .And. "+oReport:Section(2):GetAdvplExp('SF2')
	EndIf
	IF(!Empty(oReport:Section(3):GetAdvplExp('SF2')))
		cFilter+=" .And. "+oReport:Section(3):GetAdvplExp('SF2')
	EndIf
EndIf

(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasRel)-> ( dbGoTop() )

cQuebra := SF2->F2_PESSOA

DbSelectArea("SD2") 
SD2->( DbSetOrder(1) ) //D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+D2_ITEM#STR00817

DbSelectArea("SE6")
SE6->( DbSetOrder(1) )

DbSelectArea("SB2")
SB2->( DbSetOrder(1) ) 
While (cAliasRel)-> ( !Eof() ) .And. !lEnd

	While (cAliasRel)-> ( !Eof() ) .And. cQuebra == SF2->F2_PESSOA .And. !lEnd
		
		cChave := SF2->( F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO )
		cNota  := AllTrim(SF2->F2_DOC)
		SD2->( MsSeek( cChave,.F. ) )

		While !lEnd .And. SD2->( !Eof()  .And. D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO == cChave )
                        
			SB1->( MsSeek( xFilial("SB1") + SD2->D2_CODPROD ) )
			If ( SB1->B1_CODGRP < mv_par07 .Or. SB1->B1_CODGRP > mv_par08 )
				SD2->( DbSkip() )
				Loop
			EndIf
              
			If ( SB1->B1_CODPROD < mv_par05 .Or. SB1->B1_CODPROD > mv_par06 )
				SD2->( DbSkip() )
				Loop
			EndIf

			If SB2->( MsSeek( xFilial("SB2") + SD2->( D2_CODPROD + D2_LOCAL + D2_LOTE ) ) ) .And. ( SB2->B2_LOTE < mv_par09 .Or. SB2->B2_LOTE > mv_par10 )
				SD2->( DbSkip() )
				Loop
			EndIf
			
			RecLock(cIndex,.T.)
			(cIndex)->FILIAL      := SF2->F2_FILIAL
			(cIndex)->PESSOA	  := SF2->F2_PESSOA
			(cIndex)->DOC		  := SF2->F2_DOC
			(cIndex)->SERIE       := SF2->F2_SERIE
			(cIndex)->EMISSAO     := SF2->F2_EMISSAO
			(cIndex)->CFOP        := SD2->D2_CFOP
			(cIndex)->VALBRUT     := SF2->F2_VALBRUT
			(cIndex)->DESCCOND    := Posicione("SE6",1,SF2->F2_COND,"E6_DESCRI")
			(cIndex)->CODPROD     := SD2->D2_CODPROD
			(cIndex)->DESCRI      := POSICIONE("SB1",1,SD2->D2_CODPROD,"B1_DESCRI")
			(cIndex)->QUANT       := SD2->D2_QUANT
			(cIndex)->PRCUNI      := SD2->D2_PRCUNI
			(cIndex)->TOTAL       := SD2->D2_TOTAL
			(cIndex)->LOTE        := SB2->B2_LOTE
			(cIndex)->DTFABRI     := SB2->B2_DTFABRI
			(cIndex)->DTVALID     := SB2->B2_DTVALID
			
			DbSelectArea(cIndex)
			MsUnlock()
			SD2->( DbSkip() )
		EndDo
		(cAliasRel)-> ( dbSkip() )
	EndDo
	cQuebra := SF2->F2_PESSOA
EndDo

(cAliasRel)->( DbClearFilter() )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1C220Set ºAutor  ³David Moraes        º Data ³    23/02/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatorio em SetPrint                             ³±±
±±³          ³                                                            ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M1C220Set(lEnd)
Local nLin       := 80             
Local oSetPrint := GetObjPrinter()
Local nTotClQtd := 0
Local nTotClVal := 0
Local nTotQtd   := 0
Local nTotVal   := 0
Local nTotClBru := 0
Local nTotal    := 0
Local lImpCli   := .F.
Local lTotCli   := .F.
Local lImpTot   := .F.
Local lTotal    := .F.
Local lNItem    := .T.
Local nEmpQtde  := 0 //Total da Quantidade empresa
Local nEmpTotal := 0 //Valor total do Item empresa
Local nEmpVal	  := 0 
Local nFilVal   := 0
Local nFilQtde  := 0 //Total da Quantidade Filial
Local nFilTotal := 0 //Valor total do Item Filial
Local cAgrEmp   := "" // Agrupamento da empresa
Local cAgrFil   := "" // Agrupamento da filial
Local cChave    := ""
Local cCfop     := ""
Local cEmpBak   := cEmpAnt
Local cFilBak   := cFilAnt

Local aAreaXX1  := XX1->( GetArea() )
Local aAreaXX2  := XX2->( GetArea() )

M1C220Temp(,.T.)//Grava o temporário

lImpCli := .T.

oSetPrint:SendPrtInfo()

DbSelectArea(cIndex)
DbGoTop()

If MV_PAR12 == 2
	cAgrup := "(cIndex)->PESSOA+(cIndex)->FILIAL"
Else
	cAgrup := "(cIndex)->PESSOA"
EndIf

cQuebra := (cIndex)->PESSOA	

While (cIndex)->(!Eof())
	
	lImpCli := .T.
	cQuebra := &cAgrup
	While  (cIndex)->( !Eof()) .And. cQuebra == &cAgrup
	
		If MV_PAR12 == 1	
		 	If nLin > 55
				nLin := Cabec(,STR0002,"","sm1c220")+1
			EndIf 
	    Else
			If (cIndex)->(!Eof()) .And. (cAgrEmp <> Left((cIndex)->FILIAL,2))
				nLin := Cabec(,STR0002,"","sm1c220")+1
			EndIf
			If cAgrEmp <> Left((cIndex)->FILIAL,2)
				cAgrEmp   := Left((cIndex)->FILIAL,2)
				cEmpAnt   := cAgrEmp //Altera empresa corrente
				nEmpQtde  := 0
				nEmpTotal := 0
				nEmpVal   := 0
				cAgrFil  	:= ""
	
				@ nLin,000 PSay STR0011 + cAgrEmp + "-" + Posicione("XX1", 1, Left((cIndex)->FILIAL,2), "XX1_DESC")
				nLin++
			EndIf
			If !Empty(Right((cIndex)->FILIAL,2))
				If cAgrEmp+cAgrFil <> (cIndex)->FILIAL
					If !Empty(nTotClBru) .And. !Empty(nTotClQtd) .And. !Empty(nTotClVal)
						@ nLin,000 Psay __PrtThinLine() 
						nLin++
					
						@ nLin,009 PSay AllTrim(cQuebra) + " - " + STR0007 // "Total Cliente"
						@ nLin,037 PSay Transform(nTotClBru,"@E 99,999,999,999.99")
						@ nLin,131 PSay Transform(nTotClQtd,"@E 999999.99")
						@ nLin,157 PSay Transform(nTotClVal,"@E 99,999,999,999.99")
						nLin++
						nLin++
						
						nTotClVal := 0
						nTotClQtd := 0
						nTotClBru := 0
					EndIf	
					cAgrFil  := Right((cIndex)->FILIAL,2)
					cFilAnt  := cEmpAnt+cAgrFil //Altera filial corrente 
					nFilQtde := 0
					nFilTotal:= 0
					nFilVal  := 0
					DbSelectArea("XX2")
					DbSetOrder(1)
					
					If DbSeek((cIndex)->FILIAL)
						@ nLin,004 PSay STR0012 + cAgrFil + "-" + XX2_DSCFIL
					EndIf
					nLin++
					DbSelectArea(cIndex)
				EndIf				
			EndIf				
		EndIf
		
		If 	lImpCli// .And. !Empty(Left((cIndex)->FILIAL,2))
					
			@ nLin,004 Psay STR0005 + ":  " + AllTrim((cIndex)->PESSOA) + "-" + POSICIONE("SA1",1,(cIndex)->PESSOA,"A1_NOME") // "Pessoa"
			nLin++
			@ nLin,000 Psay __PrtThinLine() 
			nLin++
			lImpCli := .F.
			lTotCli := .T.
			lTotal  := .T.
		EndIf			
		
		//N.F     Serie  Emissao     CFOP      Valor Total N.F.  Cond.Pgto              Produto                                            Quantidade    Valor Unit.   Valor total item   Lote       Dt.Fabri.  Dt.Valid  
		//XXXXXX    XXX  99/99/9999  XXXXXX   99,999,999,999.99  XXXXXXXXXXXXXXXXXXXX   XXXXXX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     999999.99  99,999,999.99  99,999,999,999.99  XXXXXXXXXX 99/99/9999 99/99/9999
		//12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		//         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16	   17        18        19
		If nLin > 60
			nLin := Cabec(,STR0002,"","sm1c220")+1
		EndIf
		lImpTot := .T.
		
		If cChave == (cIndex)->DOC+(cIndex)->SERIE+DTOC((cIndex)->EMISSAO)+cValToChar((cIndex)->VALBRUT)
			lNItem := .F.
			If cCfop <> (cIndex)->CFOP
				@ nLin,028 Psay (cIndex)->CFOP
			EndIf
		Else
			lNItem := .T.
			@ nLin,001 PSay (cIndex)->DOC
			@ nLin,011 Psay (cIndex)->SERIE
			@ nLin,016 PSay (cIndex)->EMISSAO
			@ nLin,028 Psay (cIndex)->CFOP
			@ nLin,037 PSay Transform((cIndex)->VALBRUT,"@E 99,999,999,999.99")
			@ nLin,056 PSay (cIndex)->DESCCOND
		EndIf
		@ nLin,079 Psay SubStr(AllTrim((cIndex)->CODPROD) + "-" + (cIndex)->DESCRI,1,48)
		@ nLin,131 PSay Transform((cIndex)->QUANT ,"@E 999999.99")
		@ nLin,143 Psay Transform((cIndex)->PRCUNI,"@E 99,999,999.99999")//"@E 99,999,999.99")
		@ nLin,157 Psay Transform((cIndex)->TOTAL ,"@E 99,999,999,999.99")
		@ nLin,176 PSay (cIndex)->LOTE
		@ nLin,189 Psay (cIndex)->DTFABRI
		@ nLin,200 PSay (cIndex)->DTVALID
				
		cCfop := (cIndex)->CFOP
		cChave := (cIndex)->DOC+(cIndex)->SERIE+DTOC((cIndex)->EMISSAO)+cValToChar((cIndex)->VALBRUT)
		
		nTotClQtd += (cIndex)->QUANT
		nTotClVal += (cIndex)->TOTAL
		nTotQtd   += (cIndex)->QUANT
		nTotVal   += (cIndex)->TOTAL
				
		//Total Empresa		
		nEmpQtde += (cIndex)->QUANT
		//Total Filial	
		If !Empty(cAgrFil)
			nFilQtde += (cIndex)->QUANT
		EndIf
		
		If lNItem
			nTotal    += (cIndex)->VALBRUT
			nTotClBru += (cIndex)->VALBRUT
		EndIf
		
		//Total Empresa
		nEmpTotal+= (cIndex)->TOTAL
		nEmpVal  += (cIndex)->VALBRUT
		
		//Total Filial		
		If !Empty(cAgrFil)
			nFilTotal+= (cIndex)->TOTAL
			nFilVal  += (cIndex)->VALBRUT
		EndIf
		
		nLin++
		(cIndex)->( DbSkip() )
	EndDo
			
	If lTotCli
		If nLin > 60
			nLin := Cabec(,STR0002,"","sm1c220")+1
		EndIf
		@ nLin,000 Psay __PrtThinLine() 
		nLin++
	
		@ nLin,009 PSay AllTrim(cQuebra) + " - " + STR0007 // "Total Cliente"
		@ nLin,037 PSay Transform(nTotClBru,"@E 99,999,999,999.99")
		@ nLin,131 PSay Transform(nTotClQtd,"@E 999999.99")
		@ nLin,157 PSay Transform(nTotClVal,"@E 99,999,999,999.99")
	
		nTotClVal := 0
		nTotClQtd := 0
		nTotClBru := 0	

		nLin := nLin + 2	
		lTotCli := .F.
	EndIf
	
	If MV_PAR12 == 2
		cAgrup := "(cIndex)->PESSOA+(cIndex)->FILIAL"
	Else
		cAgrup := "(cIndex)->PESSOA"
	EndIf
	
	If MV_PAR12 == 2 // SIM
	
		ImprTotal(cAgrEmp,cAgrFil,@nFilQtde,@nFilTotal,;
					 @nFilVal,@nEmpQtde,@nEmpTotal,@nEmpVal,@nLin)
	EndIf
	
EndDo
	
If lTotal
	If nLin > 60
		nLin := Cabec(,STR0002,"","sm1c220")+1
	EndIf
	nLin++
	
	@ nLin,000 Psay __PrtThinLine() 
	nLin++
	
	@ nLin,009 PSay STR0008 // "Total Geral"
	@ nLin,037 PSay Transform(nTotal,"@E 99,999,999,999.99")
	@ nLin,131 PSay Transform(nTotQtd,"@E 999999.99")
	@ nLin,157 PSay Transform(nTotVal,"@E 99,999,999,999.99")
	
	nLin := nLin + 2	
EndIf
	
Roda()

// Restaura o cEmpAnt e cFilAnt
cEmpAnt 	:= cEmpBak
cFilAnt 	:= cFilBak

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImprTotal³ Autor ³ David Moraes          ³ Data ³22/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime total da Empresa e Filial                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImprTotal(cAgrEmp,cAgrFil,nFilQtde,nFilTotal,nFilVal,nEmpQtde,nEmpTotal,nEmpVal,nLin)

If !Empty(cAgrFil) .And. (!Empty(nFilVal) .Or. !Empty(nFilQtde) .Or. !Empty(nFilTotal))
	If  (cIndex)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cIndex)->FILIAL .And. (!Empty(nFilQtde) ;
	                   .Or. !Empty(nFilTotal) .Or. !Empty(nFilVal)))  
		@ nLin,004 PSay STR0009 + cAgrFil 
		@ nLin,037 PSay Transform(nFilVal,"@E 99,999,999,999.99")
		@ nLin,123 PSay Transform(nFilQtde,"@E 99,999,999,999.99")				
		@ nLin,157 PSay Transform(nFilTotal,"@E 99,999,999,999.99")
		nLin++
		nLin++
		nFilQtde  := 0
		nFilTotal := 0
		nFilVal	:= 0	
	EndIf
EndIf
If !Empty(nEmpQtde) .Or. !Empty(nEmpTotal) .Or. !Empty(nEmpVal)
	If  (cIndex)->(Eof()) .Or. (cAgrEmp <> Left((cIndex)->FILIAL,2))
		@ nLin,000 PSay STR0010 + cAgrEmp
		@ nLin,037 PSay Transform(nEmpVal,"@E 99,999,999,999.99")
		@ nLin,123 PSay Transform(nEmpQtde,"@E 99,999,999,999.99")				
		@ nLin,157 PSay Transform(nEmpTotal,"@E 99,999,999,999.99")
		nLin++
		nEmpQtde  := 0
		nEmpTotal := 0
		nEmpVal   := 0
	EndIf
EndIf

Return