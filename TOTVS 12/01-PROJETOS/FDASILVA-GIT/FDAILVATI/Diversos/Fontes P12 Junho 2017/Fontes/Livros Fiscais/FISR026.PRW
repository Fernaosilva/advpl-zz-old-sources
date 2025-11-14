#Include "Protheus.ch"
#Include "REPORT.ch"
#Include "FISR026.ch"
//-------------------------------------------------------------------
/*/ {Protheus.doc} FISR026
Relatorio CAT207

@author Flavio Luiz Vicco
@since 03/02/2015
@version 11.80
/*/
//-------------------------------------------------------------------
Function FISR026()
Local oReport
Local lProcessa := .T.

AjustaSX1()

If !TRepInUse()
	Alert(STR0001) //"A impressão em TREPORT deverá estar habilitada. Favor verificar o parâmetro MV_TREPORT."
	lProcessa := .F.
EndIf

If lProcessa
	oReport:= ReportDef()
	oReport:PrintDialog()
EndIf

Return

//-------------------------------------------------------------------
/*/ {Protheus.doc} ReportDef
Interface de impressao

@author Flavio Luiz Vicco
@since 03/02/2015
@version 11.80
/*/
//-------------------------------------------------------------------
Static Function ReportDef()

Local oReport
Local oEmpresa
Local oPrcMd1
Local oPrcMd2
Local oPrcMd3
Local oPrcMd4
Local oPrcMd5
Local oPrcMd6
Local oEnqLeg
Local oLivros
Local cAliasSF3 := GetNextAlias()
Local cAliasPr1 := GetNextAlias()
Local cAliasPr2 := GetNextAlias()
Local cAliasPr3 := GetNextAlias()
Local cAliasPr4 := GetNextAlias()
Local cAliasPr5 := GetNextAlias()
Local cAliasPr6 := GetNextAlias()

/*Private VALICMENT := 0
Private VALICMSAI := 0
Private VALCONTENT:= 0
Private BASEICMENT:= 0
Private VALCONTSAI:= 0
Private BASEICMSAI:= 0
*/
oReport:=TReport():New("FISR026","CAT207","FISR026",{|oReport| ReportPrint(oReport,cAliasSF3,cAliasPr1,cAliasPr2,cAliasPr3,cAliasPr4,cAliasPr5,cAliasPr6)},STR0002) //"Este relatório tem como objetivo apresentar os dados gerados para conferencia da CAT207."
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()
oReport:HideParamPage()
oReport:DisableOrientation()
oReport:SetUseGC(.T.)

Pergunte(oReport:uParam,.F.)

oEmpresa:= TRSection():New(oReport,"Informações da empresa",{"SM0"})
oEmpresa:SetReadOnly()
oEmpresa:SetNoFilter("SM0")

oPrcMd1:=TRSection():New(oReport,"A. ICMS Entradas",{cAliasPr1})
oPrcMd1:SetTotalInLine(.F.)
oPrcMd1:SetReadOnly()
TRCell():New(oPrcMd1,"F3_NFISCAL","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"F3_SERIE"  ,"SF3","Serie"  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"F3_CLIEFOR","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"F3_LOJA"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"F3_ENTRADA","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"F3_CFO"    ,"SF3","CFOP"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"F3_TIPO"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"A1_NOME"   ,"SA1",/*Title*/,/*Picture*/,         20,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"A1_CGC"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"A1_INSCR"  ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"A1_EST"    ,"SA1","UF"     ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"A1_CEP"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"A1_CODPAIS","SA1","Pais"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"DESC"      ,     ,/*Title*/,/*Picture*/,         15,/*lPixel*/,  {|| Posicione("SYA",1,xFilial("SYA")+SA1->A1_PAIS,"YA_DESCR") })
TRCell():New(oPrcMd1,"F3_BASEICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"F3_ALIQICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"F3_VALICM" ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd1,"F3_VALCONT","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oBreak1 := TRBreak():New(oPrcMd1,{|| },"A. ICMS Entradas",.F.)
TRFunction():New(oPrcMd1:Cell("F3_VALICM"),"VALICMENT","SUM",oBreak1,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

oPrcMd2:=TRSection():New(oReport,"B. ICMS Saidas",{cAliasPr2})
oPrcMd2:SetTotalInLine(.F.)
oPrcMd2:SetReadOnly()
TRCell():New(oPrcMd2,"F3_NFISCAL","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"F3_SERIE"  ,"SF3","Serie"  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"F3_CLIEFOR","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"F3_LOJA"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"F3_ENTRADA","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"F3_CFO"    ,"SF3","CFOP"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"F3_TIPO"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"A1_NOME"   ,"SA1",/*Title*/,/*Picture*/,         20,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"A1_CGC"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"A1_INSCR"  ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"A1_EST"    ,"SA1","UF"     ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"A1_CEP"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"A1_CODPAIS","SA1","Pais"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"DESC"      ,     ,/*Title*/,/*Picture*/,         15,/*lPixel*/,  {|| Posicione("SYA",1,xFilial("SYA")+SA1->A1_PAIS,"YA_DESCR") })
TRCell():New(oPrcMd2,"F3_BASEICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"F3_ALIQICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"F3_VALICM" ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd2,"F3_VALCONT","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oBreak2 := TRBreak():New(oPrcMd2,{|| },"B. ICMS Saidas",.F.)
TRFunction():New(oPrcMd2:Cell("F3_VALICM" ),"VALICMSAI","SUM",oBreak2,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

oPrcMd3:=TRSection():New(oReport,"C. Valor Contabil Entradas",{cAliasPr3})
oPrcMd3:SetTotalInLine(.F.)
oPrcMd3:SetReadOnly()
TRCell():New(oPrcMd3,"F3_NFISCAL","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"F3_SERIE"  ,"SF3","Serie"  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"F3_CLIEFOR","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"F3_LOJA"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"F3_ENTRADA","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"F3_CFO"    ,"SF3","CFOP"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"F3_TIPO"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"A1_NOME"   ,"SA1",/*Title*/,/*Picture*/,         20,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"A1_CGC"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"A1_INSCR"  ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"A1_EST"    ,"SA1","UF"     ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"A1_CEP"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"A1_CODPAIS","SA1","Pais"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"DESC"      ,     ,/*Title*/,/*Picture*/,         15,/*lPixel*/,  {|| Posicione("SYA",1,xFilial("SYA")+SA1->A1_PAIS,"YA_DESCR") })
TRCell():New(oPrcMd3,"F3_BASEICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"F3_ALIQICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"F3_VALICM" ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd3,"F3_VALCONT","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oBreak3 := TRBreak():New(oPrcMd3,{|| },"C. Valor Contabil Entradas",.F.)
TRFunction():New(oPrcMd3:Cell("F3_VALCONT"),"VALCONTENT","SUM",oBreak3,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

oPrcMd4:=TRSection():New(oReport,"D. Base calculo Entradas",{cAliasPr4})
oPrcMd4:SetTotalInLine(.F.)
oPrcMd4:SetReadOnly()
TRCell():New(oPrcMd4,"F3_NFISCAL","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"F3_SERIE"  ,"SF3","Serie"  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"F3_CLIEFOR","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"F3_LOJA"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"F3_ENTRADA","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"F3_CFO"    ,"SF3","CFOP"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"F3_TIPO"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"A1_NOME"   ,"SA1",/*Title*/,/*Picture*/,         20,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"A1_CGC"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"A1_INSCR"  ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"A1_EST"    ,"SA1","UF"     ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"A1_CEP"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"A1_CODPAIS","SA1","Pais"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"DESC"      ,     ,/*Title*/,/*Picture*/,         15,/*lPixel*/,  {|| Posicione("SYA",1,xFilial("SYA")+SA1->A1_PAIS,"YA_DESCR") })
TRCell():New(oPrcMd4,"F3_BASEICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"F3_ALIQICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"F3_VALICM" ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd4,"F3_VALCONT","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oBreak4 := TRBreak():New(oPrcMd4,{|| },"D. Base calculo Entradas",.F.)
TRFunction():New(oPrcMd4:Cell("F3_BASEICM"),"BASEICMENT","SUM",oBreak4,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

oPrcMd5:=TRSection():New(oReport,"E. Valor Contabil Saidas",{cAliasPr5})
oPrcMd5:SetTotalInLine(.F.)
oPrcMd5:SetReadOnly()
TRCell():New(oPrcMd5,"F3_NFISCAL","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"F3_SERIE"  ,"SF3","Serie"  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"F3_CLIEFOR","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"F3_LOJA"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"F3_ENTRADA","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"F3_CFO"    ,"SF3","CFOP"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"F3_TIPO"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"A1_NOME"   ,"SA1",/*Title*/,/*Picture*/,         20,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"A1_CGC"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"A1_INSCR"  ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"A1_EST"    ,"SA1","UF"     ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"A1_CEP"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"A1_CODPAIS","SA1","Pais"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"DESC"      ,     ,/*Title*/,/*Picture*/,         15,/*lPixel*/,  {|| Posicione("SYA",1,xFilial("SYA")+SA1->A1_PAIS,"YA_DESCR") })
TRCell():New(oPrcMd5,"F3_BASEICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"F3_ALIQICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"F3_VALICM" ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd5,"F3_VALCONT","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oBreak5 := TRBreak():New(oPrcMd5,{|| },"E. Valor Contabil Saidas",.F.)
TRFunction():New(oPrcMd5:Cell("F3_VALCONT"),"VALCONTSAI","SUM",oBreak5,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

oPrcMd6:=TRSection():New(oReport,"F. Base calculo saidas",{cAliasPr6})
oPrcMd6:SetTotalInLine(.F.)
oPrcMd6:SetReadOnly()
TRCell():New(oPrcMd6,"F3_NFISCAL","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"F3_SERIE"  ,"SF3","Serie"  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"F3_CLIEFOR","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"F3_LOJA"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"F3_ENTRADA","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"F3_CFO"    ,"SF3","CFOP"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"F3_TIPO"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"A1_NOME"   ,"SA1",/*Title*/,/*Picture*/,         20,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"A1_CGC"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"A1_INSCR"  ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"A1_EST"    ,"SA1","UF"     ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"A1_CEP"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"A1_CODPAIS","SA1","Pais"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"DESC"      ,     ,/*Title*/,/*Picture*/,         15,/*lPixel*/,  {|| Posicione("SYA",1,xFilial("SYA")+SA1->A1_PAIS,"YA_DESCR") })
TRCell():New(oPrcMd6,"F3_BASEICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"F3_ALIQICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"F3_VALICM" ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oPrcMd6,"F3_VALCONT","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oBreak6 := TRBreak():New(oPrcMd6,{|| },"F. Base calculo saidas",.F.)
TRFunction():New(oPrcMd6:Cell("F3_BASEICM"),"BASEICMSAI","SUM",oBreak6,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

oEnqLeg:=TRSection():New(oReport,"Enq.Legal",{cAliasSF3})
oEnqLeg:SetReadOnly()
oEnqLeg:SetLineStyle()
TRCell():New(oEnqLeg,"CFF_CODLEG","CFF",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnqLeg,"CFF_CODIGO","CFF",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnqLeg,"CFF_ANEXO" ,"CFF",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnqLeg,"CFF_ART"   ,"CFF",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnqLeg,"CFF_INC"   ,"CFF",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnqLeg,"CFF_ALIN"  ,"CFF",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnqLeg,"CFF_PRG"   ,"CFF",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnqLeg,"CFF_ITM"   ,"CFF",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnqLeg,"CFF_LTR"   ,"CFF",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oEnqLeg,"CFF_OBS"   ,"CFF",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
  
oLivros:=TRSection():New(oEnqLeg,"Livros Fiscais",{cAliasSF3})
oLivros:SetTotalInLine(.F.)
oLivros:SetReadOnly()
TRCell():New(oLivros,"F3_NFISCAL","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"F3_SERIE"  ,"SF3","Serie"  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"F3_CLIEFOR","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"F3_LOJA"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"F3_ENTRADA","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"F3_CFO"    ,"SF3","CFOP"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"F3_TIPO"   ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"A1_NOME"   ,"SA1",/*Title*/,/*Picture*/,         20,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"A1_CGC"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"A1_INSCR"  ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"A1_EST"    ,"SA1","UF"     ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"A1_CEP"    ,"SA1",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"A1_CODPAIS","SA1","Pais"   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"DESC"      ,     ,/*Title*/,/*Picture*/,         15,/*lPixel*/,  {|| Posicione("SYA",1,xFilial("SYA")+SA1->A1_PAIS,"YA_DESCR") })
TRCell():New(oLivros,"F3_BASEICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"F3_ALIQICM","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"F3_VALICM" ,"SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oLivros,"F3_VALCONT","SF3",/*Title*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

TRFunction():New(oLivros:Cell("F3_BASEICM"),/*cID*/,"SUM",/*oBreak*/,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)
TRFunction():New(oLivros:Cell("F3_VALICM" ),/*cID*/,"SUM",/*oBreak*/,/*cTitulo*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,/*lEndPage*/)

Return(oReport)

//-------------------------------------------------------------------
/*/ {Protheus.doc} ReportPrint
Impressao do relatorio

@author Flavio Luiz Vicco
@since 03/02/2015
@version 11.80
/*/
//-------------------------------------------------------------------
Static Function ReportPrint(oReport,cAliasSF3,cAliasPr1,cAliasPr2,cAliasPr3,cAliasPr4,cAliasPr5,cAliasPr6)
Local oEmpresa  := oReport:Section(1)
Local oPrcMd1   := oReport:Section(2)
Local oPrcMd2   := oReport:Section(3)
Local oPrcMd3   := oReport:Section(4)
Local oPrcMd4   := oReport:Section(5)
Local oPrcMd5   := oReport:Section(6)
Local oPrcMd6   := oReport:Section(7)
Local oEnqLeg   := oReport:Section(8)
Local oLivros   := oReport:Section(8):Section(1)
Local oTFont    := TFont():New('Arial',,11,,.T.)
Local cFilBak   := cFilAnt
Local aFilsCalc := {}
Local nForFilial:= 0
Local aAreaSM0  := SM0->(GetArea())
Local dDataDe   := ctod("01/"+substr(MV_PAR01,1,2)+"/"+substr(MV_PAR01,3,4))
Local dDataAte  := LastDate(dDataDe)
Local cNrLivro  := MV_PAR02
Local cPic      := PesqPict("SF3","F3_VALICM")
Local nPercMed  := 0
Local cCFOPSom  := "1101','1102','1116','1117','1118','1120','1121','1122','1126','1917','1151','1152','1153','1154','1251','1252','1253','1254','1255','1256','1257','1301','1302','1303','1304','1305','1306','1351','1352','1353','1354','1355','1356','1360','1931','1932','1401','1403','1651','1652','1408','1409','1658','1659','1653','1910','1124','1125','2101','2102','2116','2117','2118','2120','2121','2122','2126','2917','2151','2152','2153','2154','2251','2252','2253','2254','2255','2256','2257','2301','2302','2303','2304','2305','2306','2351','2352','2353','2354','2355','2356','2931','2932','2401','2403','2651','2652','2408','2409','2658','2659','2653','2910','2124','2125','3101','3102','3126','3127','3651','3652','3251','3301','3351','3352','3353','3354','3355','3356','3653','3930"
Local cCFOPSub  := "5201','5202','5205','5206','5207','5208','5209','5210','5918','5410','5411','5660','5661','5662','6201','6202','6205','6206','6207','6208','6209','6210','6918','6410','6411','6660','6661','6662','7201','7202','7205','7206','7207','7210','7211','7930"
Local cValContEn:= "1101','1102','1116','1117','1118','1120','1121','1122','1126','1917','1151','1152','1153','1154','1351','1352','1353','1354','1355','1356','1360','1931','1932','1401','1403','1651','1652','1408','1409','1658','1659','1910','1124','1125','2101','2102','2116','2117','2118','2120','2121','2122','2126','2917','2151','2152','2153','2154','2351','2352','2353','2354','2355','2356','2931','2932','2401','2403','2651','2652','2408','2409','2658','2659','2910','2124','2125','3101','3102','3126','3127','3651','3652','3351','3352','3353','3354','3355','3356','3930"
Local cBasCalcEn:= "1251','1252','1253','1254','1255','1256','1257','1301','1302','1303','1304','1305','1306','1653','2251','2252','2253','2254','2255','2256','2257','2301','2302','2303','2304','2305','2306','2653','3251','3301','3653"
Local cValContSa:= "5201','5202','5205','5206','5207','5208','5209','5210','5918','5410','5411','5660','5661','6201','6202','6205','6206','6207','6208','6209','6210','6918','6410','6411','6660','6661','7201','7202','7205','7206','7207','7210','7211','7930"
Local cBasCalcSa:= "5662','6662"
Local dDtIni    := dDataDe
Local dDtFin    := dDataAte
Local VALICMENT := 0
Local VALICMSAI := 0
Local VALCONTENT:= 0
Local BASEICMENT:= 0
Local VALCONTSAI:= 0
Local BASEICMSAI:= 0
/*
Consultoria Tributaria - TRBQAU
Entendemos que para obter os valores de "Saida" e "Entrada" aplicadas nas formulas de obtencao do Percentual Medio de Credito devera obedecer a regra determinada no o item 7,item 2o, art. 30 da DDTT do RICMS SP conforme descrito a seguir:
Para a geracao do credito acumulado do imposto deverao ser consideradas as operacoes de:
Se o pedido de apropriacao do credito for solicitado no ano posterior, de Janeiro a Dezembro do ano da apropriacao.
Se o pedido de apropriacao do credito for solicitado ate  junho,       de Janeiro a Dezembro do ano anterior.
Se o pedido de apropriacao do credito for solicitado apos junho,       de Janeiro a mes anterior do ano da apropriacao.
*/
If Year(dDataBase) > Year(dDataDe)
	dDtIni := ctod("01/01/"+StrZero(Year(dDataAte),4))
	dDtFin := ctod("31/12/"+StrZero(Year(dDataAte),4))
Else
	If Month(dDataBase) <= 6
		dDtIni := ctod("01/01/"+StrZero(Year(dDataAte)-1,4))
		dDtFin := ctod("31/12/"+StrZero(Year(dDataAte)-1,4))
	Else
		dDtIni := ctod("01/01/"+StrZero(Year(dDataAte),4))
		dDtFin := LastDate(ctod("01/"+StrZero(Month(dDataAte)-1,2)+"/"+StrZero(Year(dDataAte),4)))
	EndIf
EndIf

SF3->(DbSetOrder(1))

//-- Seleciona Filiais
If MV_PAR03==1
	aFilsCalc := MatFilCalc(.T.)
Else
	aFilsCalc := {{.T.,cFilAnt}}
EndIf

For nForFilial := 1 To Len(aFilsCalc)
	If aFilsCalc[ nForFilial, 1 ]
		cFilAnt := aFilsCalc[ nForFilial, 2 ]
		SM0->(DbSetOrder(1))
		SM0->(DbSeek(cEmpAnt + cFilAnt))
		MakeSqlExpr(oReport:uParam)
		//-- ICMS Entradas
		oPrcMd1:BeginQuery()
		BeginSql Alias cAliasPr1
			SELECT
				SF3.F3_FILIAL,  SF3.F3_ENTRADA, SF3.F3_ESPECIE, SF3.F3_NFISCAL, SF3.F3_SERIE,
				SF3.F3_CLIEFOR, SF3.F3_LOJA,    SF3.F3_DTCANC,  SF3.F3_TIPO,    SF3.F3_ESTADO,
				SF3.F3_BASEICM, SF3.F3_ALIQICM, SF3.F3_VALICM,  SF3.F3_VALCONT, SF3.F3_CFO
			FROM 
				%Table:SF3% SF3 
			WHERE 
				SF3.F3_FILIAL=%xFilial:SF3% AND 
				SF3.F3_ENTRADA>=%Exp:dDtIni% AND
				SF3.F3_ENTRADA<=%Exp:dDtFin% AND
				SF3.F3_DTCANC = %Exp:Dtos(Ctod(''))% AND  
				SF3.F3_CFO IN(%Exp:cCFOPSom%) AND
				SF3.%NotDel%
		EndSql
		oPrcMd1:EndQuery()
		//-- ICMS Saidas
		oPrcMd2:BeginQuery()
		BeginSql Alias cAliasPr2
			SELECT
				SF3.F3_FILIAL,  SF3.F3_ENTRADA, SF3.F3_ESPECIE, SF3.F3_NFISCAL, SF3.F3_SERIE,
				SF3.F3_CLIEFOR, SF3.F3_LOJA,    SF3.F3_DTCANC,  SF3.F3_TIPO,    SF3.F3_ESTADO,
				SF3.F3_BASEICM, SF3.F3_ALIQICM, SF3.F3_VALICM,  SF3.F3_VALCONT, SF3.F3_CFO
			FROM 
				%Table:SF3% SF3 
			WHERE 
				SF3.F3_FILIAL=%xFilial:SF3% AND 
				SF3.F3_ENTRADA>=%Exp:dDtIni% AND
				SF3.F3_ENTRADA<=%Exp:dDtFin% AND
				SF3.F3_DTCANC = %Exp:Dtos(Ctod(''))% AND  
				SF3.F3_CFO IN(%Exp:cCFOPSub%) AND
				SF3.%NotDel%
		EndSql
		oPrcMd2:EndQuery()
		//-- Valor Contabil Entradas
		oPrcMd3:BeginQuery()
		BeginSql Alias cAliasPr3
			SELECT
				SF3.F3_FILIAL,  SF3.F3_ENTRADA, SF3.F3_ESPECIE, SF3.F3_NFISCAL, SF3.F3_SERIE,
				SF3.F3_CLIEFOR, SF3.F3_LOJA,    SF3.F3_DTCANC,  SF3.F3_TIPO,    SF3.F3_ESTADO,
				SF3.F3_BASEICM, SF3.F3_ALIQICM, SF3.F3_VALICM,  SF3.F3_VALCONT, SF3.F3_CFO
			FROM 
				%Table:SF3% SF3 
			WHERE 
				SF3.F3_FILIAL=%xFilial:SF3% AND 
				SF3.F3_ENTRADA>=%Exp:dDtIni% AND
				SF3.F3_ENTRADA<=%Exp:dDtFin% AND
				SF3.F3_DTCANC = %Exp:Dtos(Ctod(''))% AND  
				SF3.F3_CFO IN(%Exp:cValContEn%) AND
				SF3.%NotDel%
		EndSql
		oPrcMd3:EndQuery()
		//-- Base calculo Entradas
		oPrcMd4:BeginQuery()
		BeginSql Alias cAliasPr4
			SELECT
				SF3.F3_FILIAL,  SF3.F3_ENTRADA, SF3.F3_ESPECIE, SF3.F3_NFISCAL, SF3.F3_SERIE,
				SF3.F3_CLIEFOR, SF3.F3_LOJA,    SF3.F3_DTCANC,  SF3.F3_TIPO,    SF3.F3_ESTADO,
				SF3.F3_BASEICM, SF3.F3_ALIQICM, SF3.F3_VALICM,  SF3.F3_VALCONT, SF3.F3_CFO
			FROM 
				%Table:SF3% SF3 
			WHERE 
				SF3.F3_FILIAL=%xFilial:SF3% AND 
				SF3.F3_ENTRADA>=%Exp:dDtIni% AND
				SF3.F3_ENTRADA<=%Exp:dDtFin% AND
				SF3.F3_DTCANC = %Exp:Dtos(Ctod(''))% AND  
				SF3.F3_CFO IN(%Exp:cBasCalcEn%) AND
				SF3.%NotDel%
		EndSql
		oPrcMd4:EndQuery()
		//-- Valor Contabil Saidas
		oPrcMd5:BeginQuery()
		BeginSql Alias cAliasPr5
			SELECT
				SF3.F3_FILIAL,  SF3.F3_ENTRADA, SF3.F3_ESPECIE, SF3.F3_NFISCAL, SF3.F3_SERIE,
				SF3.F3_CLIEFOR, SF3.F3_LOJA,    SF3.F3_DTCANC,  SF3.F3_TIPO,    SF3.F3_ESTADO,
				SF3.F3_BASEICM, SF3.F3_ALIQICM, SF3.F3_VALICM,  SF3.F3_VALCONT, SF3.F3_CFO
			FROM 
				%Table:SF3% SF3 
			WHERE 
				SF3.F3_FILIAL=%xFilial:SF3% AND 
				SF3.F3_ENTRADA>=%Exp:dDtIni% AND
				SF3.F3_ENTRADA<=%Exp:dDtFin% AND
				SF3.F3_DTCANC = %Exp:Dtos(Ctod(''))% AND  
				SF3.F3_CFO IN(%Exp:cValContSa%) AND
				SF3.%NotDel%
		EndSql
		oPrcMd5:EndQuery()
		//-- Base calculo saidas
		oPrcMd6:BeginQuery()
		BeginSql Alias cAliasPr6
			SELECT
				SF3.F3_FILIAL,  SF3.F3_ENTRADA, SF3.F3_ESPECIE, SF3.F3_NFISCAL, SF3.F3_SERIE,
				SF3.F3_CLIEFOR, SF3.F3_LOJA,    SF3.F3_DTCANC,  SF3.F3_TIPO,    SF3.F3_ESTADO,
				SF3.F3_BASEICM, SF3.F3_ALIQICM, SF3.F3_VALICM,  SF3.F3_VALCONT, SF3.F3_CFO
			FROM 
				%Table:SF3% SF3 
			WHERE 
				SF3.F3_FILIAL=%xFilial:SF3% AND 
				SF3.F3_ENTRADA>=%Exp:dDtIni% AND
				SF3.F3_ENTRADA<=%Exp:dDtFin% AND
				SF3.F3_DTCANC = %Exp:Dtos(Ctod(''))% AND  
				SF3.F3_CFO IN(%Exp:cBasCalcSa%) AND
				SF3.%NotDel%
		EndSql
		oPrcMd6:EndQuery()
		//-- Doctos Fiscais por Codigo Enquadramento Legal
		oEnqLeg:BeginQuery()
		BeginSql Alias cAliasSF3
			SELECT
				SF3.F3_FILIAL,  SF3.F3_ENTRADA, SF3.F3_ESPECIE, SF3.F3_NFISCAL, SF3.F3_SERIE,
				SF3.F3_CLIEFOR, SF3.F3_LOJA,    SF3.F3_DTCANC,  SF3.F3_TIPO,    SF3.F3_ESTADO,
				SF3.F3_BASEICM, SF3.F3_ALIQICM, SF3.F3_VALICM,  SF3.F3_CFO,     SF3.F3_VALCONT,
				CFF_FILIAL,     CFF.CFF_CODLEG, CFF.CFF_CODIGO, CFF.CFF_ANEXO,  CFF.CFF_ART,
				CFF.CFF_INC,    CFF.CFF_ALIN,   CFF.CFF_PRG,    CFF.CFF_ITM,    CFF.CFF_LTR,
				CFF.CFF_OBS
			FROM
				%Table:SF3% SF3
			INNER JOIN
				%Table:CFF% CFF
			ON
				CFF.CFF_NUMDOC=SF3.F3_NFISCAL AND 
				CFF.CFF_SERIE =SF3.F3_SERIE AND 
				CFF.CFF_CLIFOR=SF3.F3_CLIEFOR AND 
				CFF.CFF_LOJA  =SF3.F3_LOJA AND
				CFF.%NotDel%
			WHERE
				SF3.F3_FILIAL=%xFilial:SF3% AND
				SF3.F3_ENTRADA>=%Exp:dDataDe% AND
				SF3.F3_ENTRADA<=%Exp:dDataAte% AND
				SF3.F3_DTCANC = %Exp:Dtos(Ctod(''))% AND
				SF3.F3_TIPO<>"D" AND
				SF3.%NotDel%
			ORDER BY CFF.CFF_CODLEG,%Order:SF3%
		EndSql
		oEnqLeg:EndQuery()
		oLivros:SetParentQuery()
		oLivros:SetParentFilter({|cParam| xFilial("CFF")+CFF_CODLEG == cParam },{|| (cAliasSF3)->(CFF_FILIAL+CFF_CODLEG)})
		//-- Tabela Livros Fiscais (SF3) -> Relac Tabela Compl.Enq.Legal (CFF)
		TRPosition():New(oLivros,"SA1",1,{|| xFilial("SA1")+(cAliasSF3)->(F3_CLIEFOR+F3_LOJA)})
		oEmpresa:Init()
		oReport:EndPage() //Reinicia Paginas
		oReport:Say(300,20,"Razão Social: "+SM0->M0_NOMECOM,oTFont)
		oReport:Say(350,20,"Endereco: "+AllTrim(SM0->M0_ENDENT)+" Cidade: "+AllTrim(SM0->M0_CIDENT)+" - UF: "+SM0->M0_ESTENT,oTFont)
		oReport:Say(400,20,"CNPJ: "+Transform(SM0->M0_CGC,"@R 99.999.999./9999-99"),oTFont)
		oReport:Say(450,20,"Inscr. Estadual: "+SM0->M0_INSC,oTFont)
		oEmpresa:Finish()
		oReport:SkipLine(10)
		oReport:FatLine()
		oReport:SkipLine(01)
		oPrcMd1:Print()
		oReport:EndPage()
		//
		oPrcMd2:Print()
		oReport:EndPage()
		//
		oPrcMd3:Print()
		oReport:EndPage()
		//
		oPrcMd4:Print()
		oReport:EndPage()
		//
		oPrcMd5:Print()
		oReport:EndPage()
		//
		oPrcMd6:Print()
		oReport:EndPage()
		//
		oReport:SkipLine(01)
		oReport:PrintText( "Percentual medio = ((A - B) / (C + D) - (E + F)) * 100 " )
		oReport:SkipLine(01)
		VALICMENT := oPrcMd1:GetFunction("VALICMENT" ):SectionValue()
		VALICMSAI := oPrcMd2:GetFunction("VALICMSAI" ):SectionValue()
		VALCONTENT:= oPrcMd3:GetFunction("VALCONTENT"):SectionValue()
		BASEICMENT:= oPrcMd4:GetFunction("BASEICMENT"):SectionValue()
		VALCONTSAI:= oPrcMd5:GetFunction("VALCONTSAI"):SectionValue()
		BASEICMSAI:= oPrcMd6:GetFunction("BASEICMSAI"):SectionValue()
		nPercMed := (((VALICMENT) - (VALICMSAI)) / (((VALCONTENT) +(BASEICMENT)) - ((VALCONTSAI) + (BASEICMSAI)))) * 100
		oReport:PrintText(	"((("+AllTrim(Transform(VALICMENT, cPic))+") - ("+AllTrim(Transform(VALICMSAI, cPic))+")) / "+;
		 					"((("+AllTrim(Transform(VALCONTENT,cPic))+") + ("+AllTrim(Transform(BASEICMENT,cPic))+")) - "+;
		 					" (("+AllTrim(Transform(VALCONTSAI,cPic))+") + ("+AllTrim(Transform(BASEICMSAI,cPic))+")))) * 100 = "+AllTrim(Transform(nPercMed,cPic)))
		oReport:EndPage() //Reinicia Paginas
		oEnqLeg:Print()
	EndIf
Next nForFilial

cFilAnt := cFilBak
RestArea(aAreaSM0)
Return

//-------------------------------------------------------------------
/*/ {Protheus.doc} AjustaSX1
Atualiza dicionario (Pergunte)

@author Flavio Luiz Vicco
@since 03/02/2015
@version 11.80
/*/
//-------------------------------------------------------------------
Static Function AjustaSX1()
Local aHelpPor := {}

// PutSX1(cGrupo  ,cOrdem,cPergunt         ,cPerSpa,cPerEng,cVar    ,cTipo,nTamanho           ,nDecimal,nPresel,cGSC,cValid,cF3   ,cGrpSxg,cPyme,cVar01    ,cDef01         ,cDefSpa1,cDefEng1,cCnt01,cDef02 ,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4,cDef05,cDefSpa5,cDefEng5,aHelpPor)
// ----- MV_PAR01 -> Periodo
aHelpPor := {"Periodo de Vendas considerado para","geração do relatório.","Formato MMAAAA. Ex.: 022014 para 02/2014."}
PutSx1("FISR026","01","Periodo de Vendas?"	,"","","mv_ch1","C",6,0,1,"G","","","","","mv_par01",""   ,""   ,""   ,"",""   ,""   ,""   ,"","","","","","","","","",aHelpPor)

// ----- MV_PAR02 -> Livro
aHelpPor := {"Informe numero do livro a ser processado" }
PutSx1("FISR026","02","Livro Selecionado"	,"","","mv_ch2","C",3,0,0,"G","","","","","mv_par02",""   ,""   ,""   ,"",""   ,""   ,""   ,"","","","","","","","","",aHelpPor)

// ----- MV_PAR03 -> Seleciona Filiais
aHelpPor := {"Selecione as filiais desejadas."    ,"Se NAO apenas a filial corrente sera listada."}
PutSx1("FISR026","03","Seleciona filiais?"	,"","","mv_ch3","N",1,0,2,"C","","","","","mv_par03","Sim","Si" ,"Yes","","Nao","No" ,"No" ,"","","","","","","","","",aHelpPor)

Return
