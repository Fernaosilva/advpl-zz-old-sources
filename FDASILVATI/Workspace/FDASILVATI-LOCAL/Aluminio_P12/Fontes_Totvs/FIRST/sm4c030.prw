#INCLUDE "SM4C030.CH"
#INCLUDE "SDIC.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM4C030  ³ Autor ³ Wanderley Goncalves   ³ Data ³ 12/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relacao de Notas Fiscais Saida                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C030                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM4C030()

Local aStru		:= {}
Local cPerg		:= "M4C030"
Static cIndex	:= CriaTrab(,.F.)
Static cIndex1	:= CriaTrab(,.F.)

SmPergunte(cPerg)
aAdd(aStru,{"FILIAL"     ,"C",4,0})
aAdd(aStru,{"DOC"        ,"C",9,0})
aAdd(aStru,{"SERIE"      ,"C",3,0})
aAdd(aStru,{"EMISSAO"    ,"D",8,0})
aAdd(aStru,{"DTDIGIT"    ,"D",8,0})
aAdd(aStru,{"TIPO"       ,"C",1,0})
aAdd(aStru,{"PESSOA"     ,"C",6,0})
aAdd(aStru,{"DESCNOME"   ,"C",100,0})
aAdd(aStru,{"CONDPGTO"   ,"C",3,0})
aAdd(aStru,{"VALICM"     ,"N",14,2})
aAdd(aStru,{"VALIPI"     ,"N",14,2})
aAdd(aStru,{"TOTMERC"    ,"N",14,2})
aAdd(aStru,{"STATUS"     ,"C",1,0})
aAdd(aStru,{"CODPROD"    ,"C",15,0})
aAdd(aStru,{"CODCAT"     ,"C",10,0})
aAdd(aStru,{"CFOP"       ,"C",5,0})
aAdd(aStru,{"TES"        ,"C",3,0})
aAdd(aStru,{"LOCAL"      ,"C",2,0})
aAdd(aStru,{"QUANT"      ,"N",14,2})
aAdd(aStru,{"VALUNIT"    ,"N",14,2})
aAdd(aStru,{"VALTOTAL"   ,"N",14,2})
aAdd(aStru,{"ALIQICM"    ,"N",14,2})
aAdd(aStru,{"ALIQIPI"    ,"N",14,2})
aAdd(aStru,{"FRETE"      ,"N",14,2})
aAdd(aStru,{"DESPESAS"   ,"N",14,2})
aAdd(aStru,{"DESCONTO"   ,"N",14,2})
aAdd(aStru,{"TOTNOTA"    ,"N",14,2})
aAdd(aStru,{"ITEM"       ,"C",2,0})

DbCreate(cIndex,aStru)
DbUseArea(.T.,,cIndex,cIndex,.F.,.F.)
IndRegua(cIndex,cIndex,"FILIAL+DOC+SERIE+PESSOA")
IndRegua(cIndex,cIndex1,"FILIAL+DtoS(EMISSAO)+DOC+SERIE+PESSOA") 
SET INDEX TO (cIndex+OrdBagExt()),(cIndex1+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressão                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:= ReportDef(cPerg)
oReport:PrintDialog()

DbSelectArea(cIndex)
DbCloseArea()
FErase(cIndex+GetDbExtension())
FErase(cIndex+OrdBagExt())
FErase(cIndex1+OrdBagExt())

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³David Moraes        º Data ³  27/02/12   º±±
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
Local oSec22
Local oSec23
Local oTotEmp
Local oTotFil
Local oTotDia
Local cProc    := ""

oReport:= TReport():New("SM4C030",STR0001,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport)},"Impressão do Relatório de NF de Saída",,,,,.F.)//"Relacao de Notas Fiscais Saída"
oReport:SetPortrait()       //Define a orientação de página do relatório como retrato.

oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Cabeçalho Empresa/Filial"   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:= TRSection():New(oReport,STR0051,{cIndex},,,,,,.T.)//"Cabeçalho Empresa/Filial"
oSec1:SetTotalInLine(.F.)
oSec1:SetEditCell(.F.)//Desabilita Edicao
oSec1:SetLineStyle(.T.)

TRCell():New(oSec1,"cEmpresa"         ,cIndex,StrTran(STR0039,":",""),PesqPict("XX1","XX1_DESC"     ),TamSX3("XX1_DESC" )[1],/*lPixel*/,)//"Empresa"
oSec1:Cell("cEmpresa"  ):SetCellBreak(.T.)
TRCell():New(oSec1,"cFilial"          ,cIndex,StrTran(STR0040,":",""),PesqPict("XX2","XX2_DSCFIL"   ),TamSX3("XX2_DSCFIL" )[1],/*lPixel*/,)//"Filial"
oSec1:Cell("cFilial"  ):SetCellBreak(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Relacão de NF sem Itens       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec2:= TRSection():New(oReport,STR0069,{"SF2"},,,,,,.T.)
oSec2:SetTotalInLine(.F.)

TRCell():New(oSec2,"cDoc"             ,cIndex,STR0041,PesqPict("SF2","F2_DOC"       ),TamSX3("F2_DOC" )[1]+2    ,/*lPixel*/,{||(cIndex)->DOC},"LEFT")//"NUMERO"
TRCell():New(oSec2,"cSituacao"        ,cIndex,STR0042,PesqPict("SF2","F2_STATUS"    ),TamSX3("F2_STATUS" )[1] ,/*lPixel*/,{||IIF((cIndex)->STATUS == "2","C","")},"LEFT")//"ST"
TRCell():New(oSec2,"cSerie"           ,cIndex,STR0043,PesqPict("SF2","F2_SERIE"     ),TamSX3("F2_SERIE" )[1]  ,/*lPixel*/,{||(cIndex)->SERIE },"LEFT")//"SERIE"
TRCell():New(oSec2,"dEmissao"         ,cIndex,STR0044,PesqPict("SF2","F2_EMISSAO"   ),TamSX3("F2_EMISSAO" )[1],/*lPixel*/,{||(cIndex)->EMISSAO},"LEFT")//"DATA EMISSAO"
TRCell():New(oSec2,"cCodigo"          ,cIndex,STR0045,PesqPict("SF2","F2_PESSOA"    ),TamSX3("F2_PESSOA" )[1] ,/*lPixel*/,{||(cIndex)->PESSOA},"LEFT")//"CODIGO"
TRCell():New(oSec2,"cCliente"         ,cIndex,STR0046,PesqPict("SA1","A1_NOME"      ),TamSX3("A1_NOME" )[1],/*lPixel*/,{||Alltrim((cIndex)->DESCNOME)},"LEFT")//"CLIENTE"
TRCell():New(oSec2,"cPgto"            ,cIndex,STR0047,PesqPict("SF2","F2_COND"      ),TamSX3("F2_COND" )[1]   ,/*lPixel*/,{||(cIndex)->CONDPGTO},"LEFT")//"PGTO"
TRCell():New(oSec2,"nIcms"            ,cIndex,STR0048,PesqPict("SF2","F2_VALICM"    ),TamSX3("F2_VALICM" )[1] ,/*lPixel*/,{||(cIndex)->VALICM},"RIGHT",,"RIGHT")//"ICMS"
TRCell():New(oSec2,"nIpi"             ,cIndex,STR0049,PesqPict("SF2","F2_VALIPI"    ),TamSX3("F2_VALIPI" )[1] ,/*lPixel*/,{||(cIndex)->VALIPI},"RIGHT",,"RIGHT")//"IPI"
TRCell():New(oSec2,"nTotTot"          ,cIndex,STR0067,PesqPict("SF2","F2_VALIPI"    ),TamSX3("F2_VALIPI" )[1]+2 ,/*lPixel*/,{||(cIndex)->(TOTMERC+FRETE+DESPESAS)},"RIGHT",,"RIGHT")//"TOTAL

//*******************************
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Relacão de NF com Itens       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec3:= TRSection():New(oReport,STR0052,{"SF2"},,,,,,.F.)
oSec3:SetTotalInLine(.F.)

oSec3:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
TRCell():New(oSec3,"cCodigo"          ,cIndex,STR0046,PesqPict("SF2","F2_PESSOA"    ),TamSX3("F2_PESSOA" )[1],/*lPixel*/,{||(cIndex)->PESSOA},"LEFT")//"CODIGO"	
TRCell():New(oSec3,"cCliente"         ,cIndex,"",PesqPict("SA1","A1_NOME"      ),TamSX3("A1_NOME" )[1],/*lPixel*/,{||Alltrim((cIndex)->DESCNOME)},"LEFT")//"CLIENTE"
oSec3:Cell("cCliente"):SetCellBreak(.T.)
TRCell():New(oSec3,"cNumSerie"       ,cIndex,StrTran(STR0019,":",""),PesqPict("SD2","D2_SERIE"      ),TamSX3("D2_SERIE"    )[1]+11,/*lPixel*/,{||(cIndex)->DOC+" "+(cIndex)->SERIE },"LEFT")//"NUMERO/SERIE"
TRCell():New(oSec3,"nColuna1"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec3,"dEmissao"        ,cIndex,StrTran(STR0020,":",""),PesqPict("SD2","D2_EMISSAO"    ),TamSX3("D2_EMISSAO"  )[1]   ,/*lPixel*/,{||Dtoc((cIndex)->EMISSAO)  }        ,"LEFT") //"EMISSAO: "
TRCell():New(oSec3,"nColuna2"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec3,"dDtDigit"        ,cIndex,StrTran(STR0021,":",""),PesqPict("SD2","D2_DTDIGIT"    ),TamSX3("D2_DTDIGIT"  )[1]   ,/*lPixel*/,{||Dtoc((cIndex)->DTDIGIT)  }        ,"LEFT") //"DIGITACAO: "
TRCell():New(oSec3,"nColuna3"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec3,"cTipo"           ,cIndex,StrTran(STR0022,":",""),PesqPict("SD2","D2_TIPO"        ),TamSX3("D2_TIPO"     )[1]+30,/*lPixel*/,{||(cIndex)->TIPO+If((cIndex)->TIPO=="1",STR0031,If(SD2->D2_TIPO=="2",STR0032,STR0033))  },"LEFT")//"TIPO: " //"-Normal"###"-Devolucao"###"-Complemento"
TRCell():New(oSec3,"nColuna4"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec3,"cCancela"        ,cIndex,"",,20,/*lPixel*/,{||IIF(POSICIONE("SF2",1,(cIndex)->(DOC+SERIE+PESSOA),"F2_STATUS") == "2",OemToAnsi(STR0035),"")},"LEFT")//"CANCELADO"
oSec3:Cell("cCancela"):HideHeader()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Itens                         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ																																										  	
oSec31:= TRSection():New(oSec3,STR0070,{"SD2"},,,,,,.T.)
oSec31:SetTotalInLine(.F.)
oSec31:SetLineStyle(.F.)//Define se imprime as células da seção em linhas

TRCell():New(oSec31,"cCodProd"        ,cIndex,STR0055,PesqPict("SD2","D2_CODPROD"    ),TamSX3("D2_CODPROD" )[1]  ,/*lPixel*/,{||(cIndex)->CODPROD},"RIGHT",,"RIGHT")//"CODIGO"
TRCell():New(oSec31,"cDescri"         ,cIndex,STR0053,PesqPict("SB1","B1_DESCRI"     ),23                           ,/*lPixel*/,{|| POSICIONE("SB1",1,(cIndex)->CODPROD,"B1_DESCRI")},"LEFT",.T.,"LEFT")//"DESCRICAO"
TRCell():New(oSec31,"cCodCat"         ,cIndex,STR0054,PesqPict("SD2","D2_CODCAT"     ),TamSX3("D2_CODCAT" )[1]+5 ,/*lPixel*/,{||(cIndex)->CODCAT},"RIGHT",,"RIGHT")//"CATEGORIA
TRCell():New(oSec31,"cCfop"           ,cIndex,STR0056,PesqPict("SD2","D2_CFOP"        ),TamSX3("D2_CFOP" )[1]     ,/*lPixel*/,{||(cIndex)->CFOP},"RIGHT",,"RIGHT")//"CFOP"
TRCell():New(oSec31,"cTes"            ,cIndex,STR0057,PesqPict("SD2","D2_TES"         ),TamSX3("D2_TES" )[1]      ,/*lPixel*/,{||(cIndex)->TES},"RIGHT",,"RIGHT")//"TES"
TRCell():New(oSec31,"nIcms"           ,cIndex,STR0048,PesqPict("SD2","D2_PICM"       ),TamSX3("D2_PICM" )[1]      ,/*lPixel*/,{||(cIndex)->ALIQICM},"RIGHT",,"RIGHT")//"ICMS"
TRCell():New(oSec31,"nIpi"            ,cIndex,STR0049,PesqPict("SD2","D2_IPI"        ),TamSX3("D2_IPI" )[1]       ,/*lPixel*/,{||(cIndex)->ALIQIPI },"RIGHT",,"RIGHT")//"IPI"
TRCell():New(oSec31,"cLocal"          ,cIndex,STR0058,PesqPict("SD2","D2_LOCAL"     ),TamSX3("D2_LOCAL" )[1]     ,/*lPixel*/,{||(cIndex)->LOCAL },"RIGHT",,"RIGHT")//"ARMAZEM"
TRCell():New(oSec31,"nQuant"          ,cIndex,STR0059,PesqPict("SD2","D2_QUANT"     ),TamSX3("D2_QUANT" )[1]     ,/*lPixel*/,{||(cIndex)->QUANT},"RIGHT",,"RIGHT")//"QUANTIDADE"
TRCell():New(oSec31,"nValUnit"        ,cIndex,STR0060,PesqPict("SD2","D2_QUANT"     ),TamSX3("D2_QUANT" )[1]     ,/*lPixel*/,{||(cIndex)->VALUNIT},"RIGHT",,"RIGHT")//"VALOR UNITARIO"
TRCell():New(oSec31,"nValTot"         ,cIndex,STR0061,PesqPict("SD2","D2_TOTAL"     ),TamSX3("D2_TOTAL" )[1]    ,/*lPixel*/,{||(cIndex)->VALTOTAL},"RIGHT",,"RIGHT")//"VALOR TOTAL"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totais da NF                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
oSec32:= TRSection():New(oSec3,STR0071,{cIndex},,,,,,.F.)
oSec32:SetTotalInLine(.F.)
oSec32:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
oSec32:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSec32,"cCondPag"        ,cIndex,STR0062,PesqPict("SF2","F2_COND"     ),TamSX3("F2_COND" )[1]+5  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"COND. PAGTO"
TRCell():New(oSec32,"nColuna1"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec32,"nTotIcms"        ,cIndex,STR0063,PesqPict("SD2","D2_VALICM"   ),TamSX3("D2_VALICM" )[1]+2,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL ICMS"
TRCell():New(oSec32,"nColuna2"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec32,"nTotIpi"         ,cIndex,STR0064,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL IPI"
oSec32:Cell("nTotIpi"):SetCellBreak(.T.)
TRCell():New(oSec32,"nFrete"         ,cIndex,STR0065,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]   ,/*lPixel*/,,"RIGHT",,)//"FRETE"
TRCell():New(oSec32,"nColuna3"       ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec32,"nDespesa"       ,cIndex,STR0066,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+4,/*lPixel*/,,"RIGHT",,"RIGHT")//"DESPESAS"
TRCell():New(oSec32,"nColuna4"       ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec32,"nDescont"       ,cIndex,STR0068,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"DESCONTO"
TRCell():New(oSec32,"nColuna5"       ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec32,"nTotNota"       ,cIndex,STR0067,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL NOTA"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Geral                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
oSec33:= TRSection():New(oSec3,STR0072,{cIndex},,,,,,.T.)
oSec33:SetTotalInLine(.F.)
oSec33:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
oSec33:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSec33,"nTotIcms"        ,cIndex,STR0063,PesqPict("SD2","D2_VALICM"   ),TamSX3("D2_VALICM" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL ICMS"
TRCell():New(oSec33,"nColuna1"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec33,"nTotIpi"         ,cIndex,STR0064,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL IPI"
TRCell():New(oSec33,"nColuna2"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec33,"nDescont"        ,cIndex,StrTran(STR0013,":",""),PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"DESCONTO"
TRCell():New(oSec33,"nColuna3"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oSec33,"nTotNota"        ,cIndex,STR0067,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+5  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL NOTA"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Empresa "             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_PAR05 == 1 //Lista Itens = Sim
//oSection(4)
oTotEmp1:= TRSection():New(oReport,STR0038,{cIndex},,,,,,.T.)
oTotEmp1:SetTotalInLine(.F.)
oTotEmp1:SetEditCell(.F.)//Desabilita Edicao
oTotEmp1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oTotEmp1,"nEmpIcms"        ,cIndex,STR0063,PesqPict("SD2","D2_VALICM"   ),TamSX3("D2_VALICM" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL ICMS"
TRCell():New(oTotEmp1,"nColuna1"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oTotEmp1,"nEmpIpi"         ,cIndex,STR0064,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL IPI"
TRCell():New(oTotEmp1,"nColuna2"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oTotEmp1,"nEmpDesc"        ,cIndex,StrTran(STR0013,":",""),PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"DESCONTO"
TRCell():New(oTotEmp1,"nColuna3"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oTotEmp1,"nEmpNota"        ,cIndex,STR0067,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+5  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL NOTA"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Empresa "             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_PAR05 == 2 //Lista Itens = Nao
//oSection(5)
oTotEmp2:= TRSection():New(oReport,STR0038,{cIndex},,,,,,.T.)
oTotEmp2:SetTotalInLine(.F.)
oTotEmp2:SetEditCell(.F.)//Desabilita Edicao
oTotEmp2:HideHeader()

TRCell():New(oTotEmp2,"nTamEmp1"      ,cIndex,"",,84,/*lPixel*/,,"RIGHT")//"Total Empresa"
oTotEmp2:Cell("nTamEmp1"):Hide()
TRCell():New(oTotEmp2,"nEmpIcm"       ,cIndex,""      ,PesqPict("SF2","F2_VALICM"    ),TamSX3("F2_VALICM" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"Total ICMS"
TRCell():New(oTotEmp2,"nEmpIpi"       ,cIndex,""      ,PesqPict("SF2","F2_VALIPI"    ),TamSX3("F2_VALIPI" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL IPI"
TRCell():New(oTotEmp2,"nEmpMerc"      ,cIndex,STR0050,PesqPict("SF2","F2_VALIPI"    ),TamSX3("F2_VALIPI" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL MERCADORIA"
oTotEmp2:Cell("nEmpMerc"):HideHeader()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Filial"                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_PAR05 == 1 //Lista Itens = Sim  
//oSection(6)
oTotFil:= TRSection():New(oReport,STR0037,{cIndex},,,,,,.T.)
oTotFil:SetTotalInLine(.F.)
oTotFil:SetEditCell(.F.)//Desabilita Edicao
oTotFil:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oTotFil,"nFilIcms"        ,cIndex,STR0063,PesqPict("SD2","D2_VALICM"   ),TamSX3("D2_VALICM" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL ICMS"
TRCell():New(oTotFil,"nColuna1"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oTotFil,"nFilIpi"         ,cIndex,STR0064,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL IPI"
TRCell():New(oTotFil,"nColuna2"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oTotFil,"nFilDesc"        ,cIndex,StrTran(STR0013,":",""),PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"DESCONTO"
TRCell():New(oTotFil,"nColuna3"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oTotFil,"nFilNota"        ,cIndex,STR0067,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+5  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL NOTA"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Filial"               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_PAR05 == 2 //Lista Itens = Nao
//oSection(7)
oTotFil:= TRSection():New(oReport,STR0037,{cIndex},,,,,,.T.)
oTotFil:SetTotalInLine(.F.)
oTotFil:SetEditCell(.F.)//Desabilita Edicao
oTotFil:HideHeader()

TRCell():New(oTotFil,"nTamFil1"      ,cIndex,"",,84,/*lPixel*/,,"RIGHT")//"Total Empresa"
oTotFil:Cell("nTamFil1"):Hide()
TRCell():New(oTotFil,"nFilIcm"       ,cIndex,""      ,PesqPict("SF2","F2_VALICM"    ),TamSX3("F2_VALICM" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL ICMS"
TRCell():New(oTotFil,"nFilIpi"       ,cIndex,""       ,PesqPict("SF2","F2_VALIPI"    ),TamSX3("F2_VALIPI" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL IPI"
TRCell():New(oTotFil,"nFilMerc"      ,cIndex,STR0050 ,PesqPict("SF2","F2_VALIPI"    ),TamSX3("F2_VALIPI" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL MERCADORIA"
oTotFil:Cell("nFilMerc"):HideHeader()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Dia"                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_PAR05 == 1 //Lista Itens = Sim  
//oSection(8)
oTotDia:= TRSection():New(oReport,STR0073,{cIndex},,,,,,.T.)
oTotDia:SetTotalInLine(.F.)
oTotDia:SetEditCell(.F.)//Desabilita Edicao
oTotDia:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oTotDia,"nDiaIcm"        ,cIndex,STR0063,PesqPict("SD2","D2_VALICM"   ),TamSX3("D2_VALICM" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL ICMS"
TRCell():New(oTotDia,"nColuna1"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oTotDia,"nDiaIpi"         ,cIndex,STR0064,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL IPI"
TRCell():New(oTotDia,"nColuna2"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oTotDia,"nDiaDesc"        ,cIndex,StrTran(STR0013,":",""),PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+10 ,/*lPixel*/,,"RIGHT",,"RIGHT")//"DESCONTO"
TRCell():New(oTotDia,"nColuna3"        ,cIndex,"",,2,/*lPixel*/,,,,)
TRCell():New(oTotDia,"nDiaNota"        ,cIndex,STR0067,PesqPict("SD2","D2_VALIPI"   ),TamSX3("D2_VALIPI" )[1]+5  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL NOTA"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Dia"                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MV_PAR05 == 2 //Lista Itens = Não  
//oSection(9)
oTotDia:= TRSection():New(oReport,STR0073,{cIndex},,,,,,.T.)
oTotDia:SetTotalInLine(.F.)
oTotDia:SetEditCell(.F.)//Desabilita Edicao
oTotDia:HideHeader()

TRCell():New(oTotDia,"nTamDia1"      ,cIndex,"",,84,/*lPixel*/,,"RIGHT")
oTotDia:Cell("nTamDia1"):Hide()
TRCell():New(oTotDia,"nDiaIcm"       ,cIndex,""      ,PesqPict("SF2","F2_VALICM"    ),TamSX3("F2_VALICM" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL ICMS"
TRCell():New(oTotDia,"nDiaIpi"       ,cIndex,""       ,PesqPict("SF2","F2_VALIPI"    ),TamSX3("F2_VALIPI" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL IPI"
TRCell():New(oTotDia,"nDiaTot"      ,cIndex,STR0050 ,PesqPict("SF2","F2_VALIPI"    ),TamSX3("F2_VALIPI" )[1]-5  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"TOTAL MERCADORIA"
oTotDia:Cell("nDiaTot"):HideHeader()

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
Local oSec21    := oReport:Section(2):Section(1)
Local oSec22
Local oSec23
Local oSec3     := oReport:Section(3)
Local oSec31    := oReport:Section(3):Section(1)
Local oSec32    := oReport:Section(3):Section(2)
Local oSec33    := oReport:Section(3):Section(3)
Local oTotDia
Local nEmpIcm   := 0
Local nEmpIpi   := 0
Local nEmpMerc  := 0
Local nEmpDesc  := 0  
Local nFilIcm   := 0
Local nFilIpi   := 0
Local nFilMerc  := 0
Local nFilDesc  := 0
Local nTotIcms  := 0 //Total ICMS da NF
Local nTotIpi   := 0 //Total IPI da NF
Local nTotDesc  := 0 //Total DESCONTO da NF
Local nTotGeral := 0 //Total da NF
Local nIcms     := 0
Local nIpi      := 0
Local nFrete    := 0
Local nDespesa  := 0
Local nDescont  := 0
Local nTotalNota:= 0
Local cCondPag  := ""
Local cAgrFil   := ""
Local cQuebra   := ""
Local cQuery    := ""
Local dDatQbr
Local nDiaIcm   := 0
Local nDiaIpi   := 0
Local nDiaTot   := 0
Local nDiaDesc  := 0

Private cConsEmp := MV_PAR20

If MV_PAR05 == 1
	cProc := C030Anal(,.F.,oReport)
Else
	cProc := C030Sint(,.F.,oReport)
EndIf

If MV_PAR05 == 2
	oSec31:Disable() // Desabilita a Section não usada
	oSec2:SetTotalText(STR0006)//"T O T A L  G R A L. : "
	TRFunction():New(oSec2:Cell("nICMS"    ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF2","F2_VALICM"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)//ICMS
	TRFunction():New(oSec2:Cell("nIPI"     ),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF2","F2_VALIPI"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)//IPI
	TRFunction():New(oSec2:Cell("nTotTot"),/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF2","F2_VALIPI"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)//TOTAL
Else
	oSec2:Disable()
	oSec2  := oSec3 //Desabilita a section não usada
	oSec21 := oSec31
	oSec22 := oSec32
	oSec23 := oSec33
EndIf

DbSelectArea(cIndex)

If MV_PAR24 == 1
	DbSetOrder(1)
Else
	DbSetOrder(2)
EndIf

DbGoTop()

dDatQbr := (cIndex)->EMISSAO
If MV_PAR05 == 2 //Lista Item = NAO
	
	cAgrup := "(cIndex)->FILIAL"	
	cAgrEmp := ""
	While  !oReport:Cancel() .And.  (cIndex)->(!EOF())
		
		cQuebra := &cAgrup
		oSec2:Init()
		While (cIndex)->(!EOF())  .And.  &cAgrup == cQuebra
			While (cIndex)->(!EOF()) .And. (cIndex)->EMISSAO == dDatQbr
				CabecEmp(oReport,@cAgrEmp,@cAgrFil,@nEmpIcm,@nEmpIpi,@nEmpMerc,@nFilIcm,@nFilIpi,@nFilMerc,@nTotDesc)
				
				SF2->(dbSeek((cIndex)->(FILIAL+DOC+SERIE)))
				oSec2:PrintLine()
				nDiaIcm	+= (cIndex)->VALICM
				nDiaIpi	+= (cIndex)->VALIPI
				nDiaTot	+= (cIndex)->(TOTMERC+FRETE+DESPESAS)
				(cIndex)->(DbSkip())
			EndDo
			If MV_PAR24 == 2
				TotDia(oReport, @nDiaIcm, @nDiaIpi, @nDiaToT, @nDiaDesc, dDatQbr)
			EndIf
			dDatQbr := (cIndex)->EMISSAO
		EndDo
		oSec2:Finish()
		If cConsEmp == 2
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime Total Empresa/Filial  |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TotEmpFil(oReport,@cAgrFil,@cAgrEmp,@nFilIcm,@nFilIpi,@nFilMerc,@nEmpIcm,@nEmpIpi,@nEmpMerc)
		EndIf
	EndDo
Else

	cAgrup := "(cIndex)->FILIAL"		
	cAgrEmp := ""
	cQuebra := &cAgrup
	While (cIndex)->(!EOF())  .And.  &cAgrup == cQuebra
		While (cIndex)->(!EOF()) .And. (cIndex)->EMISSAO == dDatQbr
			oSec2:Init()
			oSec21:Init()
			oSec22:Init()
			CabecEmp(oReport,@cAgrEmp,@cAgrFil,@nEmpIcm,@nEmpIpi,@nEmpMerc,@nFilIcm,@nFilIpi,@nFilMerc,@nEmpDesc,@nFilDesc)
			
			//Posiciona na SF2 para o usuário poder incluir células.			
			If POSICIONE("SF2",1,(cIndex)->(DOC+SERIE+PESSOA),"F2_STATUS") <> "2"
				oSec2:Cell("cCancela"):Hide()
			Else
				oSec2:Cell("cCancela"):Show()
			EndIf  
			oSec2:PrintLine()
			cDocAnt := (cIndex)->(DOC+SERIE+PESSOA+TIPO)
			While (cIndex)->(!Eof()) .And. (cIndex)->(DOC+SERIE+PESSOA+TIPO) == cDocAnt
				nIcms     += (cIndex)->VALICM
				nIpi      += (cIndex)->VALIPI
				nFrete    += (cIndex)->FRETE
				nDespesa  += (cIndex)->DESPESAS
				nDescont  += (cIndex)->DESCONTO

				//Posiciona na SD2 para o usuário poder incluir células.
				SD2->(dbSeek((cIndex)->(FILIAL+DOC+SERIE+PESSOA+TIPO+ITEM)))
							
				oSec21:PrintLine()
				
				nDiaIcm   += (cIndex)->VALICM
				nDiaIpi   += (cIndex)->VALIPI
				nDiaTot   += (cIndex)->TOTNOTA
				nDiaDesc  += (cIndex)->DESCONTO
				
				nTotIcms  += (cIndex)->VALICM  //nEmpIcm
				nTotIpi   += (cIndex)->VALIPI  //nEmpIpi
				nTotDesc  += (cIndex)->DESCONTO//nEmpDesc
				nTotGeral += (cIndex)->TOTNOTA //nEmpMerc
				
				nEmpIcm   += (cIndex)->VALICM //nTotIcms 
				nEmpIpi   += (cIndex)->VALIPI //nTotIpi 
				nEmpDesc  += (cIndex)->DESCONTO
				nEmpMerc  += (cIndex)->TOTNOTA
				
				nFilIcm   += (cIndex)->VALICM
				nFilIpi   += (cIndex)->VALIPI
				nFilDesc  += (cIndex)->DESCONTO
				nFilMerc  += (cIndex)->TOTNOTA
				
				nTotalNota:= POSICIONE("SF2",1,(cIndex)->(DOC+SERIE+PESSOA+TIPO),"F2_VALBRUT")
				cCondPag  := POSICIONE("SF2",1,(cIndex)->(DOC+SERIE+PESSOA+TIPO),"F2_COND")
							
				(cIndex)->(DbSkip())
			EndDo
				
			oSec22:Cell("cCondPag"    ):SetValue(cCondPag)
			oSec22:Cell("nTotIpi"     ):SetValue(nIpi)
			oSec22:Cell("nTotIcms"    ):SetValue(nIcms)
			oSec22:Cell("nFrete"      ):SetValue(nFrete)
			oSec22:Cell("nDescont"    ):SetValue(nDescont)
			oSec22:Cell("nDespesa"    ):SetValue(nDespesa)
			oSec22:Cell("nTotNota"    ):SetValue(nTotalNota)
	
			//Limpa as variaveis
			nIcms     := 0
			nIpi      := 0
			nFrete    := 0
			nDespesa  := 0
			nDescont  := 0
			nTotalNota:= 0
			cCondPag  := ""
			
			oSec22:PrintLine()			
			oReport:SkipLine()
			oReport:ThinLine()
	
			oSec2:Finish()
			oSec21:Finish()
			oSec22:Finish()
		EndDo
		If MV_PAR24 == 2
			TotDia(oReport, @nDiaIcm, @nDiaIpi, @nDiaToT, @nDiaDesc, dDatQbr)
		EndIf
		dDatQbr := (cIndex)->EMISSAO
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime Total Empresa/Filial e Total da Nota |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If cConsEmp == 2
	TotEmpFil(oReport,cAgrFil,@cAgrEmp,@nFilIcm,@nFilIpi,@nFilMerc,@nEmpIcm,@nEmpIpi,@nEmpMerc,@nEmpDesc,@nFilDesc)
EndIf
cQuebra := (cIndex)->FILIAL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Total Geral                                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec23:Init()

//Suprime o total
If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
	oSec23:lEnabled:=.F.
Else
	oReport:PrintText(STR0072)//"Total Geral"
EndIf
oReport:ThinLine()
oSec23:Cell("nTotIcms"    ):SetValue(nTotIcms )
oSec23:Cell("nTotIpi"     ):SetValue(nTotIpi  )
oSec23:Cell("nDescont"    ):SetValue(nTotDesc )
oSec23:Cell("nTotNota"    ):SetValue(nTotGeral )
oSec23:PrintLine()
oSec23:Finish()	
EndIf
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CabecEmp³ Autor ³ David Moraes          ³ Data ³22/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Empresa/Filial                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CabecEmp(oReport,cNovaPag,cAgrFil,nEmpIcm,nEmpIpi,nEmpMerc,nFilIcm,nFilIpi,nFilMerc,nEmpDesc,nFilDesc)
Local oSec1     := oReport:Section(1)
Local cAgrEmp   := cNovaPag

If MV_PAR05 == 2//Lista Itens == Nao
	nEmpIcm   += (cIndex)->VALICM
	nEmpIpi   += (cIndex)->VALIPI
	nEmpMerc  += (cIndex)->(TOTMERC+FRETE+DESPESAS)
	nFilIcm   += (cIndex)->VALICM
	nFilIpi   += (cIndex)->VALIPI
	nFilMerc  += (cIndex)->(TOTMERC+FRETE+DESPESAS)
EndIf
		
If cConsEmp == 2
	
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
				DbSelectArea(cIndex)	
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
±±³Fun‡…o    ³ TotEmpFil³ Autor ³ David Moraes          ³ Data ³22/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime total Empresa/Filial                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TotEmpFil(oReport,cAgrFil,cAgrEmp,nFilIcm,nFilIpi,nFilMerc,nEmpIcm,nEmpIpi,nEmpMerc,nEmpDesc,nFilDesc)
Local oTotFil
Local oTotEmp

If MV_PAR05 == 2
	oTotEmp   := oReport:Section(5)
	oTotFil   := oReport:Section(7)
Else
	oTotEmp   := oReport:Section(4)
	oTotFil   := oReport:Section(6)
EndIf

If cConsEmp == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Lista Itens = Nao                            |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MV_PAR05 == 2
		If !Empty(cAgrFil)
			If (cIndex)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <>(cIndex)->FILIAL)
				If !Empty(nFilIcm) .Or. !Empty(nFilIpi) .Or. !Empty(nFilMerc)
					oTotFil:Init()
					oReport:SkipLine()
					//Suprime o total
					If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
						oTotFil:lEnabled:=.F.
					Else
						oReport:PrintText(STR0037 + cAgrFil)//"Total Filial "
					EndIf					 
					oReport:ThinLine()					
					oTotFil:Cell("nFilIcm"    ):SetValue(nFilIcm )
					oTotFil:Cell("nFilIpi"    ):SetValue(nFilIpi )
					oTotFil:Cell("nFilMerc"   ):SetValue(nFilMerc)	
					nFilIcm  := 0
					nFilIpi  := 0
					nFilMerc := 0				
					oTotFil:PrintLine()
					oTotFil:Finish()
					
				EndIf
			EndIf
		EndIf
		
		If cAgrEmp <> Left((cIndex)->FILIAL,2)
			oTotEmp:Init()
			oReport:SkipLine()
			//Suprime o total
			If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
				oTotEmp:lEnabled:=.F.
			Else
				oReport:PrintText(STR0038 + cAgrEmp)//"Total Empresa "
			EndIf			
			oReport:ThinLine()
			oTotEmp:Cell("nEmpIcm"    ):SetValue(nEmpIcm )
			oTotEmp:Cell("nEmpIpi"    ):SetValue(nEmpIpi )
			oTotEmp:Cell("nEmpMerc"   ):SetValue(nEmpMerc)			
			oTotEmp:PrintLine()
			oTotEmp:Finish()
			nEmpIcm  := 0
			nEmpIpi  := 0
			nEmpMerc := 0 
			nFilIcm  := 0
			nFilIpi  := 0
			nFilMerc := 0
		EndIf
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Lista Itens = SIM                            |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cAgrFil)
			If (cIndex)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <>(cIndex)->FILIAL)
				If !Empty(nFilIcm) .Or. !Empty(nFilIpi) .Or. !Empty(nFilMerc)
				oTotFil:Init()
				oReport:SkipLine()
				If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
					oTotFil:lEnabled:=.F.
				Else
					oReport:PrintText(STR0037 + cAgrFil)//"Total Filial "
				EndIf
				oReport:ThinLine()
				oTotFil:Cell("nFilIcms"    ):SetValue(nFilIcm )
				oTotFil:Cell("nFilIpi"     ):SetValue(nFilIpi )
				oTotFil:Cell("nFilDesc"    ):SetValue(nFilDesc)
				oTotFil:Cell("nFilNota"    ):SetValue(nFilMerc)	
				nFilIcm  := 0
				nFilIpi  := 0
				nFilDesc := 0
				nFilMerc := 0					
				oTotFil:PrintLine()
				oTotFil:Finish()					
				EndIf
			EndIf
		EndIf
		
		If cAgrEmp <> Left((cIndex)->FILIAL,2)
			oTotEmp:Init()
			oReport:SkipLine()
			If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
				oTotEmp:lEnabled:=.F.
			Else
				oReport:PrintText(STR0038 + cAgrEmp)//"Total Empresa "
			EndIf			
			oReport:ThinLine()
			oTotEmp:Cell("nEmpIcms"   ):SetValue(nEmpIcm )
			oTotEmp:Cell("nEmpIpi"    ):SetValue(nEmpIpi )
			oTotEmp:Cell("nEmpDesc"   ):SetValue(nEmpDesc)
			oTotEmp:Cell("nEmpNota"   ):SetValue(nEmpMerc)			
			oTotEmp:PrintLine()
			oTotEmp:Finish()
			nEmpIcm  := 0
			nEmpIpi  := 0
			nEmpMerc := 0
			nEmpDesc := 0 
			nFilIcm  := 0
			nFilIpi  := 0
			nFilMerc := 0
		EndIf
	EndIf
EndIf
	
Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM4C030Imp³ Autor ³ Wanderley Goncalves   ³ Data ³ 12/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Direciona para relatorio analitico ou sintetico   .        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM4C030Imp(ExpL1,ExpC1,ExpC2,ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM4C030Imp(lEnd)

If mv_par05 == 2
	C030Sint(@lEnd,.T.)
Else
	C030Anal(@lEnd,.T.)
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C030Sint ³ Autor ³ David Moraes          ³ Data ³22/02/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime a nota sem listar os itens                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C030Sint(lEnd,lSetPrint)

Local cCabec1    := " "
Local cCabec2    := " "
Local nLin       := 080

Local nTotGeral  := 0
Local nTotGerIcm := 0
Local nTGerIpi   := 0
Local nValIcm    := 0
Local nValIpi    := 0
Local nValMerc   := 0
Local lOper      := .T.
Local nTgerIcm   := 0
Local nMoeda     := 1
Local nValFrete  := 0
Local nValDesp   := 0
Local aInfImps   := {}  //Array com as Informacoes dos Impostos "amarrados" a TES
Local cArray     := " " //Variavel que contera o nome do array a ser utilizado
Local nI		 := 0
Local oSetPrint  := GetObjPrinter()
Local cFilFilial := "" // Filtro da filial
Local cAgrEmp    := "" // Agrupamento da empresa
Local cAgrFil    := "" // Agrupamento da filial
Local cEmpBak    := cEmpAnt
Local cFilBak    := cFilAnt
Local nEmpIcm	 := 0
Local nEmpIpi 	 := 0
Local nEmpVal    := 0 // Saldo total da empresa
Local nFilIcm    := 0 //valor total do Icms
Local nFilIpi	 := 0 //Valor total do Ipi
Local nFilSal	 := 0 //Saldo Total da empresa
Local aAreaXX1   := XX1->( GetArea() )
Local aAreaXX2   := XX2->( GetArea() )
Local cCancela   := ""
Local lRet       := .F.
Local cListaItem := "2"//Sintético
Local cAlias     := "SF2"
Local cPref      := "F2"
Local lReport    := .T.
Local cFil       := ""

Private aImposto := {}
Private aImpsInc := {0,0}  //Array dos Impostos Incluidos
Private aImpsDisc:= {0,0}  //Array dos Impostos Discriminidos
//Descricao dos Arrays
//1 - Total do Imposto (por item)
//2 - Total do Imposto (geral)


cCabec1:= OemToAnsi(If(cPaisLoc=="BRA",STR0002,STR0025)) //"NUMERO       SER DATA      CLIENTE                                        PGTO              ICM              IPI     TOTAL MERCADORIA"
cCabec2:= OemToAnsi(STR0003) //                 EMISSAO  CODIGO RAZAO

// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
//NUMERO       SER DATA      CLIENTE                                         PGTO             ICM              IPI     TOTAL MERCADORIA
//                 EMISSAO  CODIGO RAZAO

DbSelectArea("SA1")
DbSetOrder(1)

DbselectArea("SF4")
DbSetOrder(1)

DbSelectArea("SD2")
DbSetOrder(1)

DbselectArea("SF2")
DbSetOrder(1)

If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	cEmissaDe  := MV_PAR18
	cEmissaAte := MV_PAR19
	cConsEmp   := MV_PAR20
	cEmpFilDe  := MV_PAR21
	cEmpFilAte := MV_PAR22
	cCancela   := MV_PAR23
ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() $ "ST"
	cEmissaDe  := MV_PAR16
	cEmissaAte := MV_PAR17
	cConsEmp   := MV_PAR18
	cEmpFilDe  := MV_PAR19
	cEmpFilAte := MV_PAR20
	cCancela   := MV_PAR21
EndIf

If cConsEmp == 1
	SF2->(DbSeek(xFilial("SF2")+MV_PAR08+MV_PAR10,.T.)) // Nota + Serie
Else 
	SF2->(DbSeek(cEmpFilDe+MV_PAR08+MV_PAR10,.T.)) // Nota + Serie
EndIf

SetRegua(RecCount()) // Total de Elementos da regua

If lSetPrint
	oSetPrint:SendPrtInfo()
EndIf
	
cFilSF2 := xFilial("SF2")

If cConsEmp == 1// NAO
	cFilFilial := "SF2->F2_FILIAL == cFilSF2 "
Else //SIM
	cFilFilial := SmFiltrFil(cEmpFilDe, cEmpFilAte, "SF2", , .F.)
EndIf

While SF2->(!Eof()) .And. SF2->F2_DOC <= mv_par09 .And. &cFilFilial
	IncRegua()				// Incrementa a regua
	

	//Filtro da personalização do TReport
	If !lSetPrint
		lReport := IIF(!Empty(oReport:Section(2):GetAdvplExp("SF2")), &("SF2->("+oReport:Section(2):GetAdvplExp("SF2")+")"),.T.)
		If !lReport
			SF2->(DbSkip())
			Loop
		EndIf
	EndIf
	
	
	If lEnd
		@PROW()+1,001 PSAY STR0004 // "CANCELADO PELO OPERADOR"
		loper:= .F.
		Exit
	Endif
	
	IF SF2->F2_DOC < mv_par08 .Or. SF2->F2_DOC >  mv_par09
		SF2->(DbSkip())
		If cConsEmp == 2 // SIM	
			ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
   		 		    @nEmpVal,	@nLin,		cListaItem,,)
	  	EndIf
		Loop
	Endif
	
	If SF2->F2_SERIE < mv_par10 .Or. SF2->F2_SERIE > mv_par11
		SF2->(DbSkip())
		If cConsEmp == 2 // SIM	
			ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
   		 		    @nEmpVal,	@nLin,		cListaItem,,)
	  	EndIf
		Loop
	Endif
	
	If SF2->F2_DTDIGIT < mv_par03 .Or. SF2->F2_DTDIGIT > mv_par04
		SF2->(DbSkip())
		If cConsEmp == 2 // SIM	
			ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
   		 		    @nEmpVal,	@nLin,		cListaItem,,)
	  	EndIf
		Loop
	EndIf
	

	If SF2->F2_EMISSAO < cEmissaDe .Or. SF2->F2_EMISSAO > cEmissaAte
		SF2->(DbSkip())
		If cConsEmp == 2 // SIM	
			ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		   @nEmpVal,	@nLin,		cListaItem,,)
		EndIf
		Loop
	EndIf   

	If SF2->F2_PESSOA < mv_par06 .Or. SF2->F2_PESSOA > mv_par07
		SF2->(DbSkip())
		If cConsEmp == 2 // SIM	
			ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		   @nEmpVal,	@nLin,		cListaItem,,)
		EndIf
		Loop
	EndIf    
		
	If cPaisLoc != "BRA"
		If SF2->F2_TIPO != "1"  //Selecionar somente NFs normais
			SF2->(dbSkip())
			If cConsEmp == 2 // SIM	
				ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		   @nEmpVal,	@nLin,		cListaItem,,)
			EndIf
			Loop
		EndIf

		nMoeda := Max(Val(SF2->F2_MOEDA),1)
		If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
			
			If mv_par19 == 2
				If nMoeda != mv_par18
					SF2->(dbSkip())
					If cConsEmp == 2 // SIM	
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	     				@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		   				@nEmpVal,	@nLin,		cListaItem,,)
					EndIf
					Loop
				EndIf
			EndIf

		ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
			
			If mv_par17 == 2
				If nMoeda != mv_par16
					SF2->(dbSkip())
					If cConsEmp == 2 // SIM	
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	     			@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		   			@nEmpVal,	@nLin,		cListaItem,,)
					EndIf
					Loop
				EndIf
			EndIf
		
		EndIf
		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se mostra devolucao        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		If mv_par16 == 2
			If SF2->F2_TIPO == "2"  //Devolucao
				SF2->(dbSkip())
				If cConsEmp == 2 // SIM	
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	    		 	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		   			@nEmpVal,	@nLin,		cListaItem,,)
				EndIf
				Loop
			EndIf
		EndIf
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		If mv_par14 == 2
			If SF2->F2_TIPO == "2"  //Devolucao
				SF2->(dbSkip())
				If cConsEmp == 2 // SIM	
					ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		 		    @nEmpVal,	@nLin,		cListaItem,,)
			  	EndIf
				Loop
			EndIf
		EndIf	
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se mostra cancelado        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	   	If mv_par17 == 2
			If SF2->F2_STATUS == "2"  //Mostra Cancelado? = Não
				SF2->(dbSkip())	
				If cConsEmp == 2 // SIM	
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		 		    @nEmpVal,	@nLin,		cListaItem,,)
				  	EndIf
				Loop
			EndIf
   		Else
			If cCancela == 3 //Imp. NF? = Cancelados
				If SF2->F2_STATUS == "1"
					SF2->(dbSkip())
				  	If cConsEmp == 2 // SIM	
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		 		    @nEmpVal,	@nLin,		cListaItem,,)
				  	EndIf
					Loop
				EndIf
			ElseIf cCancela == 2 //Imp. NF? = Não Cancelados
		 		If SF2->F2_STATUS == "2"
					SF2->(dbSkip())
					If cConsEmp == 2 // SIM	
					 	ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 		 	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		 			@nEmpVal,	@nLin,		cListaItem,,)
					EndIf
					Loop
				EndIf
			EndIf 
		EndIf     
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	  	If mv_par15 == 2
			If SF2->F2_STATUS == "2" //Mostra Cancelado? = Não
				SF2->(dbSkip())
				Loop
			EndIf
		Else
			If cCancela == 3 //Imp. NF? = Cancelados
				If SF2->F2_STATUS == "1"
					SF2->(dbSkip())
					If cConsEmp == 2 // SIM	
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 		 	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		 			@nEmpVal,	@nLin,		cListaItem,,)
					EndIf
					Loop
				EndIf
			ElseIf cCancela == 2 //Imp. NF? = Não Cancelados
				If SF2->F2_STATUS == "2"
					SF2->(dbSkip())
					If cConsEmp == 2 // SIM	
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 		 	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		 			@nEmpVal,	@nLin,		cListaItem,,)
					EndIf
					Loop
				EndIf
			EndIf
		EndIf	
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e nova pagina           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 56
		nLin := Cabec(STR0001,cCabec1,cCabec2,"SM4C030") //"Relacao de Notas Fiscais Saída"
		nLin++
	Endif
	
	nValMerc := 0
	nValIcm  := 0
	nValIpi  := 0
	
	If cConsEmp == 2 // SIM
  
	  	If !Empty(cAgrEmp)    	
	 	 	If SF2->(!Eof()) .And. (cAgrEmp <> Left(SF2->F2_FILIAL,2))
	 	 	nLin := Cabec(STR0001,cCabec1,cCabec2,"SM4C030") //"Relacao de Notas Fiscais Saída"
	 	 	nLin++
	 	 	Endif
	 	 EndIf		           

		If cAgrEmp <> Left(SF2->F2_FILIAL,2)
			cAgrEmp 	:= Left(SF2->F2_FILIAL,2)
			cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
			cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
			nEmpIcm		:= 0
			nEmpIpi		:= 0
			nEmpSal		:= 0
			cAgrFil		:= ""

			@ nLin,000 PSay STR0039 + cAgrEmp + "-" + Posicione("XX1", 1, Left(SF2->F2_FILIAL,2), "XX1_DESC")
			nLin++
		EndIf
		
		If !Empty(Right(SF2->F2_FILIAL,2))
			If cAgrEmp+cAgrFil <> SF2->F2_FILIAL
				cAgrFil := Right(SF2->F2_FILIAL,2)
				cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
				nFilIcm := 0
				nFilIpi := 0
				nFilSal := 0
				DbSelectArea("XX2")
				DbSetOrder(1)
				
				If DbSeek(SF2->F2_FILIAL)
					@ nLin,004 PSay STR0040 + cAgrFil + "-" + XX2_DSCFIL
				EndIf
				nLin++
			EndIf
			DbSelectArea("SF2")
		EndIf
				
  	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Incluido para acumular valores considerando parametros  	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SD2->(DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO))
		cNotAnt := SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO
		While SD2->(!Eof()) .And. cNotAnt == SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO .And. ;
									xFilial("SD2") == SF2->F2_FILIAL
			
			If lEnd
				@PROW()+1,001 PSAY OemToAnsi(STR0004) //"CANCELADO PELO OPERADOR"
				loper:= .F.
				Exit
			Endif
			
			IF SD2->D2_PESSOA < mv_par06 .Or. SD2->D2_PESSOA > mv_par07
				SD2->(DbSkip())
				If cConsEmp == 2 // SIM	
					ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		 		    @nEmpVal,	@nLin,		cListaItem,,)
			  	EndIf
				Loop
			Endif
			
			If SD2->D2_CODPROD < mv_par01 .Or. SD2->D2_CODPROD > mv_par02
				SD2->(DbSkip())
				If cConsEmp == 2 // SIM	
					ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		 		    @nEmpVal,	@nLin,		cListaItem,,)
			  	EndIf
				Loop
			Endif
			
			If SD2->D2_DTDIGIT < mv_par03 .Or. SD2->D2_DTDIGIT > mv_par04
				SD2->(DbSkip())
				If cConsEmp == 2 // SIM	
					ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		 		    @nEmpVal,	@nLin,		cListaItem,,)
			  	EndIf
				Loop
			Endif
			//----------WALDIR
			If SD2->D2_EMISSAO < cEmissaDe .Or. SD2->D2_EMISSAO > cEmissaAte
				SD2->(DbSkip())
				If cConsEmp == 2 // SIM	
					ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		 		    @nEmpVal,	@nLin,		cListaItem,,)
			  	EndIf
				Loop
			Endif
			//-------------
			
			
			If SD2->D2_TES < mv_par12 .Or. SD2->D2_TES > mv_par13
				SD2->(DbSkip())
				If cConsEmp == 2 // SIM	
					ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		 		    @nEmpVal,	@nLin,		cListaItem,,)
			  	EndIf
				Loop
			EndIf
			//Verifica Categoria
			If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
				If SD2->D2_CODCAT < mv_par14 .Or. SD2->D2_CODCAT > mv_par15
					SD2->(DbSkip())
					If cConsEmp == 2 // SIM	
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 	     	@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
		   		 		  		  @nEmpVal,	@nLin,		cListaItem,,)
			 	 	EndIf
					Loop
				EndIf
			EndIf
			
			If cPaisLoc == "BRA"
				nValMerc := nValMerc + SD2->D2_TOTAL - SD2->D2_VALDESC + SD2->D2_ICMSRET
			Else
				
				If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
					nValMerc := nValMerc + xMoeda(SD2->D2_TOTAL,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0)) ;
					- xMoeda(SD2->D2_VALDESC,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
					nValMerc := nValMerc + xMoeda(SD2->D2_TOTAL,nMoeda,mv_par1,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0)) ;
					- xMoeda(SD2->D2_VALDESC,nMoeda,mv_par17,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				
				EndIf
				
				aInfImps := TesImpInf(SD2->D2_TES)
				
				If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
					For nI := 1 To Len(aInfImps)
						cArray := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
						&(cArray)[01] += xMoeda(&("SD2->D2_VALIMP"+aInfImps[nI][5]),Val(SF2->F2_MOEDA),mv_par18,SF2->F2_EMISSAO,,If(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
						&(cArray)[02] += xMoeda(&("SD2->D2_VALIMP"+aInfImps[nI][5]),Val(SF2->F2_MOEDA),mv_par18,SF2->F2_EMISSAO,,If(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
					Next nI
				ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
					For nI := 1 To Len(aInfImps)
						cArray := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
						&(cArray)[01] += xMoeda(&("SD2->D2_VALIMP"+aInfImps[nI][5]),Val(SF2->F2_MOEDA),MV_PAR17,SF2->F2_EMISSAO,,If(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
						&(cArray)[02] += xMoeda(&("SD2->D2_VALIMP"+aInfImps[nI][5]),Val(SF2->F2_MOEDA),MV_PAR17,SF2->F2_EMISSAO,,If(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
					Next nI
				EndIf
				
			EndIf
			nValIcm  += SD2->D2_VALICM
			nValIpi  += SD2->D2_VALIPI
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Soma valor do IPI caso a nota nao seja compl. de IPI ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/
			IF SD2->D2_TIPO <> "7"	
				If SF4->(DbSeek(xFilial("SF4")+SD2->D2_TES))
					nValMerc+= SD2->D2_VALIPI
				EndIf
				If SF4->(DbSeek(xFilial("SF4")+SD2->D2_TES)) .And. SF4->F4_AGREG == "I"
					nValMerc+= SD2->D2_VALICM
				EndIf
			EndIf
			SD2->(DbSkip())
		End
	EndIf
	

	If (nValMerc+nValipi+nValicm+aImpsInc[1]+aImpsDisc[1]) > 0
		
		If cPaisLoc == "BRA"
			nValFrete  := SF2->F2_FRETE
			nValDesp   := SF2->F2_DESPESA
		Else
			If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
				nValFrete  := xMoeda(SF2->F2_FRETE,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				nValDesp   := xMoeda(SF2->F2_DESPESA,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
			ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
				nValFrete  := xMoeda(SF2->F2_FRETE,nMoeda,mv_par17,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				nValDesp   := xMoeda(SF2->F2_DESPESA,nMoeda,mv_par17,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
			EndIf
			
		EndIf
		
		RecLock(cIndex,.T.)
		(cIndex)->FILIAL      := SF2->F2_FILIAL
		(cIndex)->PESSOA	    := SF2->F2_PESSOA
		(cIndex)->DOC		    := SF2->F2_DOC
		(cIndex)->DESCNOME    := POSICIONE("SA1",1,(cIndex)->PESSOA,"A1_NOME")	
		(cIndex)->SERIE       := SF2->F2_SERIE
		(cIndex)->EMISSAO     := SF2->F2_EMISSAO
		(cIndex)->TOTMERC     := nValMerc
		(cIndex)->DESPESAS    := nValDesp
		(cIndex)->FRETE       := nValFrete
		(cIndex)->CONDPGTO    := SF2->F2_COND
		(cIndex)->VALICM      := nValIcm
		(cIndex)->VALIPI      := nValIpi
		(cIndex)->STATUS      := SF2->F2_STATUS 
				
		DbSelectArea(cIndex)
		MsUnlock()
		
		If lSetPrint
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime a linha da nota fiscal                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@nLin,000 PSAY SF2->F2_DOC
			
			//CANCELADO
			If SF2->F2_STATUS == "2" 
		    	@nLin,009 PSAY OemToAnsi(STR0036)//"CANCELADO"		132
		    EndIf
		    
		    
			@nLin,013 PSAY SF2->F2_SERIE
			@nLin,017 PSAY SF2->F2_EMISSAO
			@nLin,026 PSAY SF2->F2_PESSOA
			
			SA1->(DbSeek(xFilial("SA1")+SF2->F2_PESSOA))
			@nLin,033 PSAY Alltrim(SA1->A1_NOME)
			
			@nLin,074 PSAY SF2->F2_COND
			If cPaisLoc == "BRA"
				@nLin,077 PSAY Val(Right(Str(nValIcm),16)) Picture FieldDIC("F2_VALICM",SD_FPICTURE,"SF2" )
				@nLin,094 PSAY Val(Right(Str(nValIpi),16)) Picture FieldDIC("F2_VALIPI",SD_FPICTURE,"SF2" )
			Else
				@nLin,077 PSAY Val(Right(Str(aImpsInc[1]),16)) Picture FieldDIC("F2_VALIMP1",SD_FPICTURE,"SF2" )
				@nLin,094 PSAY Val(Right(Str(aImpsDisc[1]),16)) Picture FieldDIC("F2_VALIMP1",SD_FPICTURE,"SF2" )
			EndIf
			@nLin,114 PSAY Val(Right(Str((nValMerc+nValFrete+nValDesp)),16)) Picture FieldDIC("D2_TOTAL",SD_FPICTURE,"SD2" )
			
		  
			nLin++
			nTgerIcm += nValIcm
			nTgerIpi += nValIpi
			nTotGeral:= nTotGeral + nValMerc + nValFrete + nValDesp
	
		 	nEmpIcm += nValIcm
			nEmpIpi += nValIpi
			nEmpVal += Val(Right(Str((nValMerc+nValFrete+nValDesp)),16))
			
			If !Empty(cAgrFil)
				nFilIcm += nValIcm
				nFilIpi += nValIpi
				nFilSal += Val(Right(Str((nValMerc+nValFrete+nValDesp)),16))
			EndIf
		Endif
		
		
		aImpsDisc[01]:= 0
		aImpsInc[01] := 0                                                                                                
		
		If cConsEmp == 2 // SIM	
	   		ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
					 @nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
					 @nEmpVal,	@nLin,		cListaItem,,)
		EndIf
	EndIf 
	SF2->(DbSkip())                                                                                                
EndDo

If lOper .And. lSetPrint
	nLin++
	@nLin,000 PSAY __PrtThinLine()
	nLin++
	@nLin,025 PSAY OemToAnsi(STR0006)	//"T O T A L  G E R A L : "
	If cPaisLoc == "BRA"
		@nLin,077 PSAY Val(Right(Str(nTgerIcm) ,16)) Picture FieldDIC("F2_VALICM",SD_FPICTURE,"SF2" )
		@nLin,094 PSAY Val(Right(Str(nTgerIpi) ,16)) Picture FieldDIC("F2_VALIPI",SD_FPICTURE,"SF2" )
	Else
		@nLin,077 PSAY Val(Right(Str(aImpsInc[2]) ,16)) Picture FieldDIC("F2_VALIMP1",SD_FPICTURE,"SF2" )
		@nLin,094 PSAY Val(Right(Str(aImpsDisc[2]) ,16)) Picture FieldDIC("F2_VALIMP1",SD_FPICTURE,"SF2" )
	EndIf
	@nLin,114 PSAY Val(Right(Str(nTotGeral),16)) Picture FieldDIC("D2_TOTAL",SD_FPICTURE,"SD2" )
	nLin++
	@nLin,000 PSAY __PrtThinLine()
Endif

Roda()

// Restaura o cEmpAnt e cFilAnt
cEmpAnt 	:= cEmpBak
cFilAnt 	:= cFilBak
cAliasEsp 	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ C030Anal ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime as notas com os itens                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ C030Anal( Void )                             		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC Function C030Anal(lEnd,lSetPrint,oReport)

Local nFirst      := 0
Local nTotGeral   := 0
Local nTotDesco   := 0
Local nTGerIcm    := 0
Local nTGerIpi    := 0
Local cCabec1     := OemToAnsi(If(cPaisLoc=="BRA",STR0024,STR0026)) //"CODIGO DO MATERIAL   DESCRICAO                     CFO  TES   ICM   IPI  LOCAL        QUANTIDADE      VALOR UNITARIO      VALOR TOTAL"
Local cCabec2     := ""
Local nSavOrder   := 0
Local loper		  := .T.
Local nValIpi     := 0
Local nValMerc    := 0
Local nValDesc    := 0
Local nValIcm     := 0
Local nValImpInc  := 0
Local nValImpNoInc:= 0
Local cQuery	  := " "
Local cTrab  	  := CriaTrab("",.F.)
Local nIndex	  := 0
Local nLin        := 80
Local nMoeda      := 1
Local nValFrete   := 0
Local nValDesp    := 0
Local nValUnit    := 0
Local nTotal      := 0
Local aInfImps    := {}  //Array com as Informacoes dos Impostos "amarrados" a TES
Local cArray      := " " //Variavel que contera o nome do array a ser utilizado
Local nI          := 0
Local oSetPrint   := GetObjPrinter()

Local cFilFilial  := "" // Filtro da filial
Local cAgrEmp     := "" // Agrupamento da empresa
Local cAgrFil     := "" // Agrupamento da filial
Local cEmpBak     := cEmpAnt
Local cFilBak     := cFilAnt
Local nEmpIcm	  := 0
Local nEmpIpi 	  := 0
Local nEmpVal     := 0 // Saldo total da empresa
Local nEmpDesc    := 0
Local nFilIcm     := 0 //valor total do Icms
Local nFilIpi	  := 0 //Valor total do Ipi
Local nFilSal	  := 0 //Saldo Total da empresa
Local nFilDesc    := 0
Local aAreaXX1    := XX1->( GetArea() )
Local aAreaXX2    := XX2->( GetArea() )
Local cCancela    := ""
Local cListaItem  := "1"//Analítico
Local cAlias      := "SD2"
Local cPref       := "D2"
Local aDescPro    := {}
Local lFilSF2     := .F.
Local lFilSD2     := .F.

Private aImpostos := {}
Private dDtDig    := CTOD("  /  /  ")
Private aImpsInc  := {0,0,0}  //Array dos Impostos Incluidos
Private aImpsDisc := {0,0,0}  //Array dos Impostos Discriminidos

//Descricao dos Arrays
//1 - Total do Imposto (por item)
//2 - Total do Imposto (da nota)
//3 - Aliquota

If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	cConsEmp   := MV_PAR20
	cEmpFilDe  := MV_PAR21
	cEmpFilAte := MV_PAR22
	cCancela   := MV_PAR23
ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() $ "ST"
	cConsEmp   := MV_PAR18
	cEmpFilDe  := MV_PAR19
	cEmpFilAte := MV_PAR20
	cCancela   := MV_PAR21
EndIf

DbSelectArea("SB1")
DbSetOrder(1)

Dbselectarea("SF2")
Dbsetorder(1)

DbSelectArea("SF4")
DbSetOrder(1)

DbSelectArea("SD2")
DbSetOrder(1)

cQuery 	+= "D2_DOC >= '"+mv_par08+"'.And.D2_DOC <= '"+mv_par09+"'"
cQuery	+= " .And. D2_SERIE>='"+mv_par10+"'.And.D2_SERIE<='"+mv_par11+"'.And."
cQuery 	+= "D2_CODPROD >= '"+mv_par01+"' .And. D2_CODPROD <= '"+mv_par02+"'.And."
cQuery 	+= "DTOS(D2_DTDIGIT)>='"+DTOS(mv_par03)+"'.And.DTOS(D2_DTDIGIT)<='"+DTOS(mv_par04)+"' .And. "
If cConsEmp == 1// NAO
	cQuery += "D2_FILIAL == '"+xFilial("SD2")+"'"
Else //SIM
	cQuery += SmFiltrFil(cEmpFilDe, cEmpFilAte, "SD2", , .F.)
EndIf

IndRegua("SD2",cTrab,IndexKey(),,cQuery)
nIndex := RetIndex("SD2")
#IFNDEF TOP
	DbSetIndex(cTrab+OrdBagExt())
#ENDIF
DbSetOrder(nIndex+1)
DbGotop()

SetRegua(RecCount())		// Total de Elementos da regua

If lSetPrint
	oSetPrint:SendPrtInfo()
EndIf

cFilSD2    := xFilial("SD2")

If cConsEmp == 1 // NAO
	cFilFilial := "SD2->D2_FILIAL == cFilSD2"
Else //SIM
	cFilFilial := SmFiltrFil(cEmpFilDe, cEmpFilAte, "SD2", , .F.)
EndIf

While SD2->(!Eof()) .And. &cFilFilial

	IncRegua()			// Incrementa a Regua de processamento
	If lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0004) //"CANCELADO PELO OPERADOR"
		loper:= .F.
		Exit
	Endif
	
	//Filtro da personalização do TReport
	If !lSetPrint
		SF2->(DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO))
		lFilSF2 := IIF(!Empty(oReport:Section(3):GetAdvplExp("SF2")),&("SF2->("+oReport:Section(3):GetAdvplExp("SF2")+")"),.T.)
		If !lFilSF2
			SD2->(DbSkip())
			Loop
		EndIf
				
		lFilSD2 := IIF(!Empty(oReport:Section(3):GetAdvplExp("SD2")),&("SD2->("+oReport:Section(3):GetAdvplExp("SD2")+")"),.T.)	
		If !lFilSD2
			SD2->(DbSkip())
			Loop
		EndIf		
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Cliente                          	         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SD2->D2_PESSOA < mv_par06 .Or. SD2->D2_PESSOA > mv_par07
		SD2->(DbSkip())
		If cConsEmp == 2 // SIM	
			ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
					@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
		EndIf
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Tes                  				 				 		  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SD2->D2_TES < mv_par12 .Or. SD2->D2_TES > mv_par13
		SD2->(DbSkip())
		If cConsEmp == 2 // SIM	
			ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
					@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
		EndIf
		Loop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se mostra devolucao        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		If mv_par16 == 2
			If SF2->(DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO))
				If SF2->F2_TIPO == "2"  //Devolucao
					SD2->(dbSkip())
					If cConsEmp == 2 // SIM	
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
								@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   					@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
					EndIf
					Loop
				EndIf
			EndIf
		EndIf
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		If mv_par14 == 2
			If SF2->(DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO))
				If SF2->F2_TIPO == "2"  //Devolucao
					SD2->(dbSkip())
					If cConsEmp == 2 // SIM	
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
								@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   					@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
					EndIf
					Loop
				EndIf
			EndIf
		EndIf	
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se mostra cancelado        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
		If mv_par17 == 2
			If SF2->(DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO))
				If SF2->F2_STATUS == "2"  //Mostra Cancelado? = Não
					SD2->(dbSkip())
					If cConsEmp == 2 // SIM
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 			@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		 			@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
					EndIf
					Loop
				EndIf
			EndIf
		Else
			If cCancela == 3 //Imp. NF? = Cancelados
				If  SF2->(DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO) )
					If  SF2->F2_STATUS == "1"
						SD2->(dbSkip())
						If cConsEmp == 2 // SIM	
					  		ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 		  		@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		 				@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
						EndIf
						Loop
					EndIf
				EndIf
			ElseIf cCancela == 2 //Imp. NF? = Não Cancelados
				If SF2->(DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO))
					If SF2->F2_STATUS == "2"
						SD2->(dbSkip())
						If cConsEmp == 2 // SIM	
							ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 				@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		 				@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
						EndIf
						Loop
					EndIf
				EndIf
			EndIf
		EndIf
	ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		If mv_par15 == 2
			If SF2->(DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO))
				If SF2->F2_STATUS == "2"  //Mostra Cancelado? = Não
					SD2->(dbSkip())
					If cConsEmp == 2 // SIM	
						ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 			@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		 			@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
					EndIf
					Loop
				EndIf
			EndIf
		Else
			If cCancela == 3 //Imp. NF? = Cancelados
				If SF2->(DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO))
					If SF2->F2_STATUS == "1"
						SD2->(dbSkip())
						If cConsEmp == 2 // SIM	
							ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
				   		 			@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
				   		 			@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
						EndIf
						Loop
					EndIf
				EndIf
			ElseIf cCancela == 2 //Imp. NF? = Não Cancelados
				If SF2->(DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO))
					If SF2->F2_STATUS == "2"
						SD2->(dbSkip())
						If cConsEmp == 2 // SIM	
							ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
				   		 			@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
				   		 			@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
						EndIf
						Loop
					EndIf
				EndIf
			EndIf
		EndIf	
	EndIf	
		
	If cPaisLoc != "BRA"
		If SF2->(DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO))
			If SF2->F2_TIPO != "1"
				SD2->(dbSkip())
				If cConsEmp == 2 // SIM	
					ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 		@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		 		@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
				EndIf
				Loop
			EndIf
			
			nMoeda := Max(Val(SF2->F2_MOEDA),1)
			
			If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
				If mv_par19 == 2
					If nMoeda != mv_par18
						SD2->(dbSkip())
						If cConsEmp == 2 // SIM	
							ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
				   		 		@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
				   		 		@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
						EndIf
						Loop
					EndIf
				EndIf

			ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
				
				If mv_par17 == 2
					If nMoeda != mv_par16
						SD2->(dbSkip())
						If cConsEmp == 2 // SIM	
							ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
			   		 				@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		 				@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
						EndIf
						Loop
					EndIf
				EndIf
			
			EndIf
	
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e nova pagina                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 56
		nLin := Cabec(STR0001,cCabec1,cCabec2,"SM4C030") //"Relacao de Notas Fiscais Saída"
		nLin++		
	Endif
	
	If cConsEmp == 2 // SIM
  
	  	If !Empty(cAgrEmp)    	
	 	 	If SD2->(!Eof()) .And. (cAgrEmp <> Left(SD2->D2_FILIAL,2))
	 	 	nLin := Cabec(STR0001,cCabec1,cCabec2,"SM4C030") //"Relacao de Notas Fiscais Saída"
	 	 	nLin++
	 	 	Endif
	 	EndIf		           

		If cAgrEmp <> Left(SD2->D2_FILIAL,2)
			cAgrEmp 	:= Left(SD2->D2_FILIAL,2)
			cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
			cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
			nEmpIcm  	:= 0
			nEmpIpi  	:= 0
			nEmpDesc 	:= 0
			nEmpSal  	:= 0
			cAgrFil	  	:= ""

			@ nLin,000 PSay STR0039 + cAgrEmp + "-" + Posicione("XX1", 1, Left(SD2->D2_FILIAL,2), "XX1_DESC")
			nLin++
		EndIf
		
		If !Empty(Right(SD2->D2_FILIAL,2))
			If cAgrEmp+cAgrFil <> SD2->D2_FILIAL
				cAgrFil  := Right(SD2->D2_FILIAL,2)
				cFilAnt  := cEmpAnt+cAgrFil //Altera filial corrente 
				nFilIcm  := 0
				nFilIpi  := 0
				nFilDesc := 0
				nFilSal  := 0
				DbSelectArea("XX2")
				DbSetOrder(1)
				
				If DbSeek(SD2->D2_FILIAL)
					@ nLin,004 PSay STR0040 + cAgrFil + "-" + XX2_DSCFIL
				EndIf
				nLin++
			EndIf
			DbSelectArea("SD2")
		EndIf	
  	EndIf

	dDtDig := SD2->D2_DTDIGIT
	
	nValIpi     := 0
	nValMerc    := 0
	nValDesc    := 0
	nValIcm     := 0
	nValImpInc	:= 0
	nValImpNoInc:= 0
	
	cDocAnt := SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO
	
	While SD2->(!Eof()) .And. SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO == cDocAnt .And. ;
								SD2->D2_FILIAL == xFilial("SD2") 		
		If lEnd
			@PROW()+1,001 PSAY OemToAnsi(STR0004) //"CANCELADO PELO OPERADOR"
			loper:= .F.
			Exit
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a Faixa Do Codigo do Produto               		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD2->D2_CODPROD < mv_par01 .Or. SD2->D2_CODPROD > mv_par02
			SD2->(DbSkip())
			If cConsEmp == 2 // SIM	
				ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	   			 @nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		  	 @nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
  			EndIf				
			Loop
		Endif    
		
    		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica a Faixa De Data de Digitacao               	     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD2->D2_DTDIGIT < mv_par03 .Or. SD2->D2_DTDIGIT > mv_par04
			SD2->(DbSkip())
			If cConsEmp == 2 // SIM	
				ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	   			@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		   	@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
  			EndIf
			Loop
		Endif
		
		If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
			//--------------WALDIR
			If SD2->D2_EMISSAO < mv_par18 .Or. SD2->D2_EMISSAO > mv_par19
				SD2->(DbSkip())
				If cConsEmp == 2 // SIM	
					ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	   				@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		  	 	@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
  				EndIf				
				Loop
			Endif   
			//--------------WALDIR
		ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
			//--------------WALDIR
			If SD2->D2_EMISSAO < mv_par16 .Or. SD2->D2_EMISSAO > mv_par17
				SD2->(DbSkip())
				If cConsEmp == 2 // SIM	
					ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	   				@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		  	 	@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
  				EndIf				
				Loop
			Endif   
			//--------------WALDIR
		EndIf	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica Tes                  				 				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD2->D2_TES < mv_par12 .Or. SD2->D2_TES > mv_par13
			SD2->(DbSkip())
			If cConsEmp == 2 // SIM	
				ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	   			@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		   	@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
  			EndIf
			Loop
		EndIf 

		If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Código da Categoria                  				 				 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SD2->D2_CODCAT < mv_par14 .Or. SD2->D2_CODCAT > mv_par15
				SD2->(DbSkip())
				If cConsEmp == 2 // SIM	
					ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
		   	   				@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   		  	 	@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
  				EndIf				
				Loop
			EndIf   
				
			If cPaisLoc <> "BRA"
				aInfImps := TesImpInf(SD2->D2_TES)
				For nI := 1 To Len(aInfImps)
					cArray := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
					&(cArray)[01] += xMoeda(&("SD2->D2_VALIMP"+aInfImps[nI][5]),Val(SF2->F2_MOEDA),mv_par18,SF2->F2_EMISSAO,,If(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
					&(cArray)[02] += xMoeda(&("SD2->D2_VALIMP"+aInfImps[nI][5]),Val(SF2->F2_MOEDA),mv_par18,SF2->F2_EMISSAO,,If(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
					&(cArray)[03] += xMoeda(&("SD2->D2_ALQIMP"+aInfImps[nI][5]),Val(SF2->F2_MOEDA),mv_par18,SF2->F2_EMISSAO,,If(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				Next nI
			EndIf
				
			If nFirst == 0
				nFirst := 1
					ImprNota(@nLin)
				nLin++
			Endif
		
	
		ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST"
				
			If cPaisLoc <> "BRA"
				aInfImps := TesImpInf(SD2->D2_TES)
				For nI := 1 To Len(aInfImps)
					cArray := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
					&(cArray)[01] += xMoeda(&("SD2->D2_VALIMP"+aInfImps[nI][5]),Val(SF2->F2_MOEDA),MV_PAR17,SF2->F2_EMISSAO,,If(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
					&(cArray)[02] += xMoeda(&("SD2->D2_VALIMP"+aInfImps[nI][5]),Val(SF2->F2_MOEDA),MV_PAR17,SF2->F2_EMISSAO,,If(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
					&(cArray)[03] += xMoeda(&("SD2->D2_ALQIMP"+aInfImps[nI][5]),Val(SF2->F2_MOEDA),MV_PAR17,SF2->F2_EMISSAO,,If(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				Next nI
			EndIf
		EndIf
		//Salta página se tiver mais itens do que o espaço permite	
		If nLin > 56
			nLin := Cabec(STR0001,cCabec1,cCabec2,"SM4C030") //"Relacao de Notas Fiscais Saída"
			nLin++		
		Endif
	 
		@nLin,000 PSay SD2->D2_CODPROD
		
		
		
		If SB1->(DbSeek(xFilial("SB1")+SD2->D2_CODPROD))
			aDescPro := QuebraTexto(SB1->B1_DESCRI, 24, Space(1))
			@ nLin, 016 PSay aDescPro[1]			
		EndIf			
					
		If cPaisLoc == "BRA"
			nValUnit  := SD2->D2_PRCUNI
			nTotal    := SD2->D2_TOTAL
		Else
			If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
				nValUnit  := xMoeda(SD2->D2_PRCUNI,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				nTotal    := xMoeda(SD2->D2_TOTAL,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
			ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
				nValUnit  := xMoeda(SD2->D2_PRCUNI,nMoeda,mv_par17,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				nTotal    := xMoeda(SD2->D2_TOTAL,nMoeda,mv_par17,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
			EndIf
		EndIf
		
		If MV_PAR05 == 1
			//Grava a tabela temporária para o TREPORT
			RecLock(cIndex,.T.)
			(cIndex)->FILIAL      := SD2->D2_FILIAL
			(cIndex)->PESSOA      := SD2->D2_PESSOA
			(cIndex)->DESCNOME    := POSICIONE("SA1",1,SD2->D2_PESSOA,"A1_NOME")
			(cIndex)->EMISSAO     := SD2->D2_EMISSAO
			(cIndex)->DTDIGIT     := SD2->D2_DTDIGIT
			(cIndex)->TIPO        := SD2->D2_TIPO
			(cIndex)->DOC         := SD2->D2_DOC
			(cIndex)->SERIE       := SD2->D2_SERIE
			(cIndex)->TIPO        := SD2->D2_TIPO
			(cIndex)->CODPROD     := SD2->D2_CODPROD
			(cIndex)->CODCAT      := SD2->D2_CODCAT
			(cIndex)->CFOP        := SD2->D2_CFOP
			(cIndex)->TES         := SD2->D2_TES
			(cIndex)->ALIQICM     := SD2->D2_PICM
			(cIndex)->ALIQIPI     := SD2->D2_IPI
			(cIndex)->LOCAL       := SD2->D2_LOCAL
			(cIndex)->QUANT       := SD2->D2_QUANT
			(cIndex)->ITEM        := SD2->D2_ITEM
			(cIndex)->VALUNIT     := nValUnit
			(cIndex)->VALTOTAL    := nTotal		
		EndIf
		
		If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
			
			@nLin,041 PSAY SD2->D2_CODCAT
			@nLin,052 PSAY SD2->D2_CFOP
			@nLin,058 PSAY SD2->D2_TES
			If cPaisLoc == "BRA"
				@nLin,062 PSAY SD2->D2_PICM  Picture FieldDIC("D2_PICM",SD_FPICTURE,"SD2" )
				@nLin,069 PSAY SD2->D2_IPI   Picture FieldDIC("D2_IPI",SD_FPICTURE,"SD2" )
			    @nLin,076 PSAY SD2->D2_LOCAL			
			Else
				@nLin,069 PSAY aImpsInc[3]   Picture FieldDIC("D2_ALQIMP1",SD_FPICTURE,"SD2" )
				@nLin,075 PSAY aImpsDisc[3]  Picture FieldDIC("D2_ALQIMP1",SD_FPICTURE,"SD2" )
			    @nLin,083 PSAY SD2->D2_LOCAL			
			EndIf
			@nLin,080 PSAY SD2->D2_QUANT Picture FieldDIC("D2_QUANT",SD_FPICTURE,"SD2" )
			@nLin,096 PSAY nValUnit       Picture FieldDIC("D2_PRCUNI",SD_FPICTURE,"SD2" )
			@nLin,115 PSAY nTotal         Picture FieldDIC("D2_TOTAL",SD_FPICTURE,"SD2" )		
			nLin++

		ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST"
			
			@nLin,050 PSAY SD2->D2_CFOP
			@nLin,056 PSAY SD2->D2_TES
			If cPaisLoc == "BRA"
				@nLin,060 PSAY SD2->D2_PICM  Picture FieldDIC("D2_PICM",SD_FPICTURE,"SD2" )
				@nLin,066 PSAY SD2->D2_IPI   Picture FieldDIC("D2_IPI",SD_FPICTURE,"SD2" )
			    @nLin,072 PSAY SD2->D2_LOCAL			
			Else
				@nLin,059 PSAY aImpsInc[3]   Picture FieldDIC("D2_ALQIMP1",SD_FPICTURE,"SD2" )
				@nLin,065 PSAY aImpsDisc[3]  Picture FieldDIC("D2_ALQIMP1",SD_FPICTURE,"SD2" )
			    @nLin,073 PSAY SD2->D2_LOCAL			
			EndIf
			@nLin,084 PSAY SD2->D2_QUANT Picture FieldDIC("D2_QUANT",SD_FPICTURE,"SD2" )
			@nLin,101 PSAY nValUnit      Picture FieldDIC("D2_PRCUNI",SD_FPICTURE,"SD2" )
			@nLin,115 PSAY nTotal        Picture FieldDIC("D2_TOTAL",SD_FPICTURE,"SD2" )

			nLin++
			
			If nFirst == 0 .And. lSetPrint
				nFirst := 1
				ImprNota(@nLin)
			Endif
		
		EndIf
		
		If Len(aDescPro) > 1
			For nI := 2 To Len(aDescPro)
			@ nLin, 016 PSay aDescPro[nI]
			nLin++
			Next nI			
		EndIf	
		
		nValIpi  += SD2->D2_VALIPI
		If cPaisLoc == "BRA"
			nValMerc := nValMerc + SD2->D2_TOTAL + SD2->D2_ICMSRET
		Else
			If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
				nValMerc := nValMerc + xMoeda(SD2->D2_TOTAL,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
			ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
				nValMerc := nValMerc + xMoeda(SD2->D2_TOTAL,nMoeda,mv_par17,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
			EndIf

		EndIf
		nValIcm  += SD2->D2_VALICM
		nTgerIcm += SD2->D2_VALICM
		nTgerIpi += SD2->D2_VALIPI
		If cPaisLoc == "BRA"
			nTotGeral := nTotGeral + SD2->D2_TOTAL - SD2->D2_VALDESC + SD2->D2_ICMSRET
			nValDesc += SD2->D2_VALDESC
			nTotDesco+= SD2->D2_VALDESC
		Else
		
			If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
				nTotGeral := nTotGeral + xMoeda(SD2->D2_TOTAL,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0));
				- xMoeda(SD2->D2_VALDESC,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				nValDesc += xMoeda(SD2->D2_VALDESC,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				nTotDesco+= xMoeda(SD2->D2_VALDESC,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
			ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
				nTotGeral := nTotGeral + xMoeda(SD2->D2_TOTAL,nMoeda,mv_par17,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0));
				- xMoeda(SD2->D2_VALDESC,nMoeda,mv_par17,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				nValDesc += xMoeda(SD2->D2_VALDESC,nMoeda,mv_par17,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
				nTotDesco+= xMoeda(SD2->D2_VALDESC,nMoeda,mv_par17,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
			EndIf

		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Soma valor do IPI caso a nota nao seja compl. de IPI    	 ³
		//³ e o TES Calcula IPI nao seja "R"                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF SD2->D2_TIPO <> "7"	
			If SF4->(DbSeek(xFilial("SF4")+SD2->D2_TES))
				nValMerc += SD2->D2_VALIPI
				nTotGeral+= SD2->D2_VALIPI
			EndIf
		EndIf		
		SD2->(DbSkip())
		aImpsInc[3] := 0
		aImpsDisc[3]:= 0
				
	EndDo
	nFirst   := 0
	
	If (nValIcm + nValMerc + nValIpi + aImpsInc[1] + aImpsDisc[1]) > 0
		SF2->(DbSetOrder(1))
		SF2->(DbSeek(xFilial("SF2")+cDocAnt))
		If cPaisLoc == "BRA"
			nValFrete  := SF2->F2_FRETE
			nValDesp   := SF2->F2_DESPESA
		Else
			nValFrete  := xMoeda(SF2->F2_FRETE,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
			nValDesp   := xMoeda(SF2->F2_DESPESA,nMoeda,mv_par18,SF2->F2_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
		EndIf
		
		@nLin,000 PSAY OemToAnsi(STR0008) //"COND. PAGTO :"
		@nLin,027 PSAY SF2->F2_COND Picture FieldDIC("F2_COND",SD_FPICTURE,"SF2" )		//"COND. PAGTO : "
		If cPaisLoc == "BRA"
			@nLin,031 PSAY OemToAnsi(STR0009) //"TOTAL ICM :"
			@nLin,042 PSAY Val(Right(Str(nValIcm),16)) Picture FieldDIC("F2_VALICM",SD_FPICTURE,"SF2" )
			@nLin,060 PSAY OemToAnsi(STR0010) //"TOTAL IPI :"
			@nLin,071 PSAY nValIpi Picture FieldDIC("F2_VALIPI",SD_FPICTURE,"SF2" )
		Else
			@nLin,029 PSAY OemToAnsi(STR0027) //"TOTAL INCL:"
			@nLin,040 PSAY Val(Right(Str(aImpsInc[1]),16)) Picture FieldDIC("F2_VALIMP1",SD_FPICTURE,"SF2" )
			@nLin,058 PSAY OemToAnsi(STR0028) //"TOTAL DISC:"
			@nLin,069 PSAY aImpsDisc[1] Picture FieldDIC("F2_VALIMP1",SD_FPICTURE,"SF2" )
		EndIf
		nLin++
		@nLin,000 PSAY OemToAnsi(STR0011) //"FRETE :"
		@nLin,013 PSAY nValFrete Picture FieldDIC("F2_FRETE",SD_FPICTURE,"SF2" )
		@nLin,031 PSAY OemToAnsi(STR0012) //"DESP.:"
		@nLin,042 PSAY nValDesp Picture FieldDIC("F2_DESPESA",SD_FPICTURE,"SF2" )
		@nLin,061 PSAY OemToAnsi(STR0013) //"DESC.:"
		@nLin,071 PSAY nValDesc Picture FieldDIC("F2_VALDESC",SD_FPICTURE,"SF2" )
		@nLin,096 PSAY OemToAnsi(STR0014) //"TOTAL NOTA   :"
		@nLin,115 PSAY (nValMerc-nValDesc)+nValDesp+nValFrete+aImpsDisc[1] Picture FieldDIC("F2_VALMERC",SD_FPICTURE,"SF2" )
		nTotGeral := nTotGeral + nValDesp + nValFrete
		nLin++
		@nLin,000 PSAY __PrtThinLine()
		nLin++
		
		If MV_PAR05 == 1
			(cIndex)->CONDPGTO  := SF2->F2_COND
			(cIndex)->VALICM    := nValIcm
			(cIndex)->VALIPI    := nValIpi
			(cIndex)->FRETE     := nValFrete
			(cIndex)->DESPESAS := nValDesp
			(cIndex)->DESCONTO := nValDesc
			(cIndex)->TOTNOTA  := (nValMerc-nValDesc)+nValDesp+nValFrete+aImpsDisc[1]
			DbSelectArea(cIndex)
			MsUnlock()
		EndIf
	EndIf
		
	aImpsInc[1] := 0
	aImpsDisc[1]:= 0
	
	nEmpIcm  += nValIcm
	nEmpIpi  += nValIpi
	nEmpDesc += nValDesc
	nEmpVal  += (nValMerc-nValDesc)+nValDesp+nValFrete+aImpsDisc[1] 
	
	If !Empty(cAgrFil)
		nFilIcm  += nValIcm
		nFilIpi  += nValIpi
		nFilDesc += nValDesc
		nFilSal  += (nValMerc-nValDesc)+nValDesp+nValFrete+aImpsDisc[1] 
	EndIf
	If cConsEmp == 2 // SIM	
		ImprTotal(cAlias,	cPref,		cFilFilial,		cAgrEmp,	cAgrFil,;
				@nFilIcm,	@nFilIpi,	@nFilSal,		@nEmpIcm,	@nEmpIpi,;
			   	@nEmpVal,	@nLin,		cListaItem,		@nFilDesc,  @nEmpDesc)
	EndIf
	
EndDo
If lSetPrint
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se estourou a pagina       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 54
		nLin := Cabec(STR0001,cCabec1,cCabec2,"SM4C030") //"Relacao de Notas Fiscais Saída"
	Endif
	
	If (nTgerIcm + nTgerIpi + nTotGeral + aImpsInc[2] + aImpsDisc[2]) > 0 .and. lOper
		nLin+=2
		@nLin,000 PSAY OemToAnsi(STR0015) //"TOTAL GERAL - "
		If cPaisLoc == "BRA"
			@nLin,020 PSAY OemToAnsi(STR0016) //"ICM :"
			@nLin,027 PSAY Val(Right(Str(nTgerIcm),16)) Picture FieldDIC("F2_VALICM",SD_FPICTURE,"SF2" )
		 	@nLin,045 PSAY OemToAnsi(STR0017) //"IPI :"
			@nLin,053 PSAY nTgerIpi Picture FieldDIC("F2_VALIPI",SD_FPICTURE,"SF2" )
		Else
			@nLin,027 PSAY OemToAnsi(STR0029) //"INCL.:"
			@nLin,036 PSAY Val(Right(Str(aImpsInc[2]),16)) Picture FieldDIC("F2_VALIMP1",SD_FPICTURE,"SF2" )
			@nLin,054 PSAY OemToAnsi(STR0030) //"DISC.:"
			@nLin,062 PSAY aImpsDisc[2] Picture FieldDIC("F2_VALIMP1",SD_FPICTURE,"SF2" )
		EndIf
		@nLin,071 PSAY OemToAnsi(STR0013) //"DESCONTO:"
		@nLin,081 PSAY  Transform(nTotDesco,"@E 99,999,999,999.99")//nTotDesco Picture FieldDIC("F2_VALDESC",SD_FPICTURE,"SF2" )
		@nLin,099 PSAY OemToAnsi(STR0018) //"TOTAL :"
		@nLin,114 PSAY Transform(nTotGeral,"@E 99,999,999,999.99")//nTotGeral Picture FieldDIC("F2_VALMERC",SD_FPICTURE,"SF2" )
	Endif
EndIf

Roda()

dbSelectArea("SD2")
RetIndex("SD2")
dbSetOrder(1)

If File(cTrab+OrdBagExt())
	Ferase(cTrab+OrdBagExt())
Endif

// Restaura o cEmpAnt e cFilAnt
cEmpAnt		:= cEmpBak
cFilAnt		:= cFilBak
cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImprNota ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o Corpo da Nota 				  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImprNota(ExpN1)                  		             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Posicao da Linha         		             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC Function ImprNota(nLin)

DbSelectArea("SA1")
DbSetOrder(1)

@nLin,000 PSAY OemToAnsi(STR0023)+SD2->D2_PESSOA //" CLIENTE:"
SA1->(DbSeek(xFilial("SA1")+SD2->D2_PESSOA))
@nLin,021 PSAY Alltrim(SA1->A1_NOME)

DbselectArea("SF2")
DbSetOrder(1)        
dbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO) 
If SF2->(!Eof()) .And. SF2->F2_STATUS=="2"
  @nLin,123 PSAY OemToAnsi(STR0035)//"CANCELADO"
EndIf
nLin++

@nLin,000 PSAY OemToAnsi(STR0019)+SD2->D2_DOC+" "+SD2->D2_SERIE //"NUMERO/SERIE: "
@nLin,032 PSAY OemToAnsi(STR0020)+Dtoc(SD2->D2_EMISSAO) //"EMISSAO: "
@nLin,059 PSAY OemToAnsi(STR0021)+Dtoc(SD2->D2_DTDIGIT) //"DIGITACAO: "
@nLin,107 PSAY OemToAnsi(STR0022)+SD2->D2_TIPO+If(SD2->D2_TIPO=="1",STR0031,If(SD2->D2_TIPO=="2",STR0032,STR0033)) //"TIPO: " //"-Normal"###"-Devolucao"###"-Complemento"
nLin++
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM4AjuSX1 ³ Autor ³ Marcelo Custodio      ³ Data ³ 19/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Corrige descricao das perguntas 03 e 04                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM4AjuSX1()

dbSelectArea("SX1")
dbSetOrder(1)
If dbSeek("M4C03003") .And. X1_PERGUNT == "Data de            ?"
	RecLock("SX1",.F.)
	SX1->X1_PERGUNT := "Entrada de         ?"
	SX1->X1_PERSPA  := "¿De Entrada        ?"
	SX1->X1_PERENG  := "From Inflow Date   ?"
	MsUnlock()
	
	If dbSeek("M4C03004")
		RecLock("SX1",.F.)
		SX1->X1_PERGUNT := "Entrada ate        ?"
		SX1->X1_PERSPA  := "¿A  Entrada        ?"
		SX1->X1_PERENG  := "To Inflow Date     ?"		
		MsUnlock()		
	EndIf
EndIf 
Return                                                                        

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ImprTotal  ³ Autor ³ David Moraes         ³ Data ³ 07/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime total da Empresa e Filial.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ImprTotal(cAlias,cPref,cFilFilial,cAgrEmp,cAgrFil,nFilIcm,nFilIpi,nFilSal,nEmpIcm,nEmpIpi,nEmpVal,nLin,cListaItem,nFilDesc,nEmpDesc)

If cListaItem == "2" //Lista Itens = Não
	If !Empty(cAgrFil) .And. (!Empty(nFilIpi) .Or. !Empty(nFilSal) .Or. !Empty(nFilIcm))
		If !((cAlias)->(!Eof()) .And. (cAlias)->&(cPref+"_DOC") <= mv_par09 .And. &cFilFilial);
			.Or. (cAlias)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cAlias)->&(cPref+"_FILIAL"))
			@ nLin,004 PSay STR0037 + cAgrFil
			@ nLin,077 PSay Transform(nFilIcm,"@E 99,999,999,999.99")
			@ nLin,094 PSay Transform(nFilIpi,"@E 99,999,999,999.99")
			@ nLin,114 PSay Transform(nFilSal,"@E 99,999,999,999.99")
			nLin++
			nLin++
			nFilSal := 0
			nFilIpi := 0
			nFilIcm := 0 
		EndIf
	EndIf

	If (!Empty(nEmpIpi) .Or. !Empty(nEmpVal) .Or. !Empty(nEmpIcm))
		If !((cAlias)->(!Eof()) .And. (cAlias)->&(cPref+"_DOC") <= mv_par09 .And. &cFilFilial);
			.Or. (cAlias)->(Eof()) .Or. (cAgrEmp <> Left((cAlias)->&(cPref+"_FILIAL"),2))  
			@ nLin,000 PSay STR0038 + cAgrEmp
			@ nLin,077 PSay Transform(nEmpIcm,"@E 99,999,999,999.99")
			@ nLin,094 PSay Transform(nEmpIpi,"@E 99,999,999,999.99")
			@ nLin,114 PSay Transform(nEmpVal,"@E 99,999,999,999.99")
			nLin++
			nEmpVal := 0
			nEmpIpi := 0
			nEmpIcm := 0 
		EndIf
	EndIf
Else
	If !Empty(cAgrFil) .And. !Empty(nFilSal) .Or. !Empty(nFilIcm) .Or.!Empty(nFilDesc) .Or. !Empty(nFilIpi)
		If (cAlias)->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> (cAlias)->&(cPref+"_FILIAL"))
			@ nLin,004 PSay STR0037 + cAgrFil
			@ nLin,020 PSAY OemToAnsi(STR0016) //"ICM :" 
			@ nLin,027 PSay Transform(nFilIcm,"@E 99,999,999,999.99")
		 	@ nLin,045 PSAY OemToAnsi(STR0017) //"IPI :"
			@ nLin,053 PSay Transform(nFilIpi,"@E 99,999,999,999.99")
			@nLin, 071 PSAY OemToAnsi(STR0013) //"DESC.:"
			@ nLin,081 PSay Transform(nFilDesc,"@E 99,999,999,999.99")
			@nLin, 099 PSAY OemToAnsi(STR0018) //"TOTAL :"
			@ nLin,114 PSay Transform(nFilSal,"@E 99,999,999,999.99")
			nLin+=3
			nFilSal  := 0
			nFilDesc := 0
			nFilIpi  := 0
			nFilIcm  := 0
		EndIf
	EndIf

	If (!Empty(nEmpIpi) .Or. !Empty(nEmpVal) .Or. !Empty(nEmpIcm).Or.!Empty(nEmpDesc))
		If (cAlias)->(Eof()) .Or. (cAgrEmp <> Left((cAlias)->&(cPref+"_FILIAL"),2)) 
			@ nLin,000 PSay STR0038 + cAgrEmp
			@ nLin,020 PSAY OemToAnsi(STR0016) //"ICM :"
			@ nLin,027 PSay Transform(nEmpIcm,"@E 99,999,999,999.99")
		 	@ nLin,045 PSAY OemToAnsi(STR0017) //"IPI :"
			@ nLin,053 PSay Transform(nEmpIpi,"@E 99,999,999,999.99")
			@nLin, 071 PSAY OemToAnsi(STR0013) //"DESC.:"
			@ nLin,081 PSay Transform(nEmpDesc,"@E 99,999,999,999.99")
			@nLin, 099 PSAY OemToAnsi(STR0018) //"TOTAL :"
			@ nLin,114 PSay Transform(nEmpVal,"@E 99,999,999,999.99")
			nLin++
			nEmpVal  := 0
			nEmpDesc := 0
			nEmpIpi  := 0
			nEmpIcm  := 0
		EndIf
	EndIf
EndIf

Return

Static Function TotDia(oReport, nDiaIcm, nDiaIpi, nDiaToT, nDiaDesc, dDatQbr)
Local oTotDia

If MV_PAR05 == 1
	oTotDia   := oReport:Section(8)
Else
	oTotDia   := oReport:Section(9)
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lista Itens = Nao                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR05 == 2
	oTotDia:Init()
	oReport:SkipLine()
	//Suprime o total
	If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
		oTotDia:lEnabled:=.F.
	Else
		oReport:PrintText("Total " + DTOC(dDatQbr))//"Total Filial "
	EndIf					 
	oReport:ThinLine()					
	oTotDia:Cell("nDiaIcm"    ):SetValue(nDiaIcm )
	oTotDia:Cell("nDiaIpi"    ):SetValue(nDiaIpi )
	oTotDia:Cell("nDiaTot"    ):SetValue(nDiaTot)	
	nDiaIcm  := 0
	nDiaIpi  := 0
	nDiaTot := 0	
	oTotDia:PrintLine()
	oTotDia:Finish()
	If (cIndex)->(!Eof())
		oReport:SkipLine(2)
	EndIf
Else
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Lista Itens = SIM                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTotDia:Init()
	oReport:SkipLine()
	If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
		oTotDia:lEnabled:=.F.
	Else
		oReport:PrintText("Total " + DTOC(dDatQbr))//"Total Filial "
	EndIf
	oReport:ThinLine()
	oTotDia:Cell("nDiaIcm"    ):SetValue(nDiaIcm)
	oTotDia:Cell("nDiaIpi"     ):SetValue(nDiaIpi )
	oTotDia:Cell("nDiaDesc"    ):SetValue(nDiaDesc)
	oTotDia:Cell("nDiaNota"    ):SetValue(nDiaTot)	
	nDiaIcm  := 0
	nDiaIpi  := 0
	nDiaDesc := 0
	nDiaTot := 0					
	oTotDia:PrintLine()
	oTotDia:Finish()					
EndIf