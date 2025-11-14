#Include 'Protheus.ch'
#Include 'Sm1c010.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSM1C010   บAutor  ณDavid Moraes        บ Data ณ  23/03/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fluxo de Caixa Realizado                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SM1C010()
Local cPerg     := "M1C010"
Local aPerg     := {}
Local aStru     := {}

Static cIndex	:= CriaTrab(,.F.)
Private cTabela := cIndex
    
aPerg := {;
			{cPerg,"01",STR0024,STR0024,STR0024,"mv_ch1"	,"D",8,0,0 ,"G","","MV_PAR01"	,"","","",DtoC(dDataBase()-30),"","","","","","","","","","","","","","","","","","","","",""},;//"Data De             ?"
			{cPerg,"02",STR0025,STR0025,STR0025,"mv_ch2"	,"D",8,0,0 ,"G","","MV_PAR02"	,"","","",DtoC(dDataBase())   ,"","","","","","","","","","","","","","","","","","","","",""},;//"Data At้            ?"
			{cPerg,"03",STR0026,STR0026,STR0026,"mv_ch3"	,"C",3,0,0 ,"G","","MV_PAR03"	,"","","","   ","","","","","","","","","","","","","","","","","","","","","A61"},;//"Banco De            ?"
			{cPerg,"04",STR0027,STR0027,STR0027,"mv_ch4"	,"C",3,0,0 ,"G","","MV_PAR04"	,"","","","ZZZ","","","","","","","","","","","","","","","","","","","","","A61"},;//"Banco At้           ?"
			{cPerg,"05",STR0028,STR0028,STR0028,"mv_ch5"	,"C",5,0,1 ,"G","","MV_PAR05"	,"","","","   ","","","","","","","","","","","","","","","","","","","","",""},;//"Agencia De          ?"
			{cPerg,"06",STR0029,STR0029,STR0029,"mv_ch6"	,"C",5,0,1 ,"G","","MV_PAR06"	,"","","","ZZZ","","","","","","","","","","","","","","","","","","","","",""},;//"Agencia At้         ?"
			{cPerg,"07",STR0030,STR0030,STR0030,"mv_ch7"  ,"C",10,0,1,"G","","MV_PAR07"   ,"","","","          ","","","","","","","","","","","","","","","","","","","","",""},;//"Conta De            ?"
			{cPerg,"08",STR0031,STR0031,STR0031,"mv_ch8"  ,"C",10,0,1,"G","","MV_PAR08"   ,"","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""},;//"Conta At้           ?"		
			{cPerg,"09",STR0032,STR0032,STR0032,"mv_cha"	,"N",1,0,0 ,"C","","MV_PAR09"	,"Nao","No","No","","","Sim","Si","Yes","","","","","","","","","","","","","","","","",""}}//"Detalhar Documentos ?"

CreateSX1(aPerg)

If GetMv("MV_TREPORT", , 2) == 1
	Alert(STR0033)
Else
	Pergunte(cPerg,.F.)
	
	aAdd(aStru,{"FILIAL"    , "C",  4, 0})
	aAdd(aStru,{"NUMERO"    , "C",  9, 0})
	aAdd(aStru,{"SERIE"     , "C",  3, 0})
	aAdd(aStru,{"TIPO"      , "C",  1, 0})
	aAdd(aStru,{"PARCELA"   , "C",  2, 0})
	aAdd(aStru,{"PESSOA"    , "C",  6, 0})
	aAdd(aStru,{"RECEBE"    , "N", 14, 2})
	aAdd(aStru,{"PAGTO"     , "N", 14, 2})
	aAdd(aStru,{"DATABAIXA" , "D",  8, 0})
	aAdd(aStru,{"RECNO"     , "N", 10, 0})
	aAdd(aStru,{"FILORIG"   , "C",  4, 0})
	
	DbCreate(cIndex,aStru)
	DbUseArea(.T.,,cIndex,cIndex,.F.,.F.)
	IndRegua(cIndex,cIndex,"FILIAL+DTOS(DATABAIXA)+NUMERO+PESSOA")
	
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
	
	DbSelectArea(cIndex)
	DbCloseArea()
	FErase(cIndex+GetDbExtension())
	FErase(cIndex+OrdBagExt())
EndIf 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บAutor  ณDavid Moraes        บ Data ณ  31/01/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Defini็ใo do objeto do relat๓rio personalizแvel e das      บฑฑ
ฑฑบ          ณ se็๕es que serใo utilizadas                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportDef(cPerg)
Local oReport

DbSelectArea("SF1")
DbSetOrder(1)

oReport:= TReport():New("SM1C010",STR0001,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)// "Fluxo de Caixa Realizado"
oReport:SetPortrait()       //Define a orienta็ใo de pแgina do relat๓rio como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador serแ impresso em linhas.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Tํtulos a Pagar              |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSecPag:= TRSection():New(oReport,STR0011,{"SE5"},,,,,,.T.)
oSecPag:SetTotalInLine(.F.)

TRCell():New(oSecPag,"dData"         ,"SE2",STR0009,PesqPict("SC7","C7_EMISSAO"   ),TamSX3("C7_EMISSAO" )[1],/*lPixel*/,{||SF1->F1_EMISSAO},"LEFT",,"LEFT")//"DATA"
TRCell():New(oSecPag,"nSpace"        ,"SE2","",,2,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSecPag,"cDescri"       ,"SE2",STR0010,PesqPict("SE1","E1_DESCRI"    ),TamSX3("E1_DESCRI" )[1 ],/*lPixel*/,,"LEFT",,"LEFT")//"DESCRICAO"
TRCell():New(oSecPag,"nPagar"        ,"SE2",STR0011,PesqPict("SE1","E1_VALOR"     ),TamSX3("E1_VALOR" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"A PAGAR"
TRCell():New(oSecPag,"nSpace1"       ,"SF2","",,3,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSecPag,"nReceb"        ,"SE2",STR0012,PesqPict("SE1","E1_VALOR"     ),TamSX3("E1_VALOR" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"A RECEBER"
TRCell():New(oSecPag,"nSpace2"       ,"SE2","",,3,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSecPag,"nTotalDisp"   ,"SE2",STR0013,PesqPict("SE1","E1_VALOR"    ),TamSX3("E1_VALOR" )[1 ] ,/*lPixel*/,,"RIGHT",,"RIGHT")//"DISPONIVEL"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ"Saldo do Banco"              |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSec2:= TRSection():New(oReport,STR0007,{"SA6"},,,,,,.T.)
oSec2:SetTotalInLine(.F.)

TRCell():New(oSec2,"cNomeBanco"        ,"SA6","BANCO",PesqPict("SA6","A6_NOME"     ),TamSX3("A6_NOME" )[1]+06 ,/*lPixel*/,{||SA6->A6_NOME})//"Banco"
oSec2:Cell("cNomeBanco"):HideHeader()
TRCell():New(oSec2,"nSpace"            ,"SA6","",,1,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSec2,"cCodBanco"         ,"SA6","",PesqPict("SA6","A6_BANCO"    ),TamSX3("A6_BANCO" )[1]+1      ,/*lPixel*/,{||SA6->A6_BANCO})//"C๓digo"
TRCell():New(oSec2,"cAgencia"          ,"SA6","",PesqPict("SA6","A6_AGENCIA"  ),TamSX3("A6_AGENCIA" )[1]+1    ,/*lPixel*/,{||SA6->A6_AGENCIA})//"Agencia"
TRCell():New(oSec2,"cNroConta"         ,"SA6","",PesqPict("SA6","A6_CONTA"    ),TamSX3("A6_CONTA" )[1]+10     ,/*lPixel*/,{||SA6->A6_CONTA})//"Nro. Conta"
TRCell():New(oSec2,"nSpace1"           ,"SA6","",,1,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSec2,"nSpace2"           ,"SA6","",,2,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSec2,"nSaldoBco"         ,"SA6","",PesqPict("SE1","E1_VALOR"    ),TamSX3("E1_VALOR" )[1]        ,/*lPixel*/,)//"Saldo"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTํtulos a Receber             |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSecReceb:= TRSection():New(oReport,STR0012,{"SE5"},,,,,,.T.)
oSecReceb:SetTotalInLine(.F.)

TRCell():New(oSecReceb,"dData"         ,"SE1",STR0009,PesqPict("SC7","C7_EMISSAO"   ),TamSX3("C7_EMISSAO" )[1],/*lPixel*/,{||SF2->F2_EMISSAO},"LEFT",,"LEFT")//"DATA"
oSecReceb:Cell("dData"  ):HideHeader()
TRCell():New(oSecReceb,"nSpace"        ,"SE1","",,2,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSecReceb,"cDescri"       ,"SE1",STR0010,PesqPict("SE2","E2_DESCRI"    ),TamSX3("E2_DESCRI" )[1] ,/*lPixel*/,,"LEFT",,"LEFT")//"DESCRICAO"
oSecReceb:Cell("cDescri"):HideHeader()
TRCell():New(oSecReceb,"nPagar"        ,"SE1",STR0011,PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"A PAGAR"
oSecReceb:Cell("nPagar" ):HideHeader()
TRCell():New(oSecReceb,"nSpace1"       ,"SE1","",,3,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSecReceb,"nReceb"        ,"SE1",STR0012,PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"A RECEBER"
oSecReceb:Cell("nReceb" ):HideHeader()
TRCell():New(oSecReceb,"nSpace2"       ,"SE1","",,3,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSecReceb,"nTotalDisp"    ,"SE1",STR0013,PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"DISPONIVEL"
oSecReceb:Cell("nTotalDisp" ):HideHeader()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ "Tํtulos"                    |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSecTitSE1:= TRSection():New(oReport,STR0019,{"SE1"},,,,,,.T.) //Tํtulos a Receber
oSecTitSE2:= TRSection():New(oReport,STR0034,{"SE2"},,,,,,.T.) //Tํtulos a Pagar
oSecTitSE1:SetTotalInLine(.F.)
oSecTitSE2:SetTotalInLine(.F.)
oSecTitSE1:SetHeaderSection(.F.)
oSecTitSE1:SetHeaderPage(.F.)
oSecTitSE1:SetHeaderBreak(.F.)

//Tit. A Receber
TRCell():New(oSecTitSE1,"cNum"          ,"SE1","",PesqPict("SE1","E1_NUM"     ),TamSX3("E1_NUM" )[1]       ,/*lPixel*/,{||(cIndex)->NUMERO},"LEFT",,"LEFT")//"Docum.
TRCell():New(oSecTitSE1,"cParcela"     ,"SE1","",PesqPict("SE1","E1_PARCELA" ),TamSX3("E1_PARCELA" )[1]  ,/*lPixel*/,{||(cIndex)->PARCELA},"LEFT",,"LEFT")//"Pc"
TRCell():New(oSecTitSE1,"cPessoa"      ,"SE1","",PesqPict("SE1","E1_PESSOA"  ),TamSX3("E1_PESSOA" )[1]   ,/*lPixel*/,{||(cIndex)->PESSOA},"LEFT",,"LEFT")//"CODIGO"
TRCell():New(oSecTitSE1,"cNome"        ,"SE1","",PesqPict("SA1","A1_NOME"     ),TamSX3("A1_NOME" )[1]     ,/*lPixel*/,{||Left(Alltrim(POSICIONE("SA1",1,(cIndex)->PESSOA,"A1_NOME")),30)},"LEFT",,"LEFT")//"Razao Social"

//Tit. A pagar
TRCell():New(oSecTitSE2,"cNum"          ,"SE2",STR0015,PesqPict("SE2","E2_NUM"     ),TamSX3("E2_NUM" )[1]       ,/*lPixel*/,{||(cIndex)->NUMERO},"LEFT",,"LEFT")//"Docum.
TRCell():New(oSecTitSE2,"cParcela"     ,"SE2",STR0016,PesqPict("SE2","E2_PARCELA" ),TamSX3("E2_PARCELA" )[1]  ,/*lPixel*/,{||(cIndex)->PARCELA},"LEFT",,"LEFT")//"Pc"
TRCell():New(oSecTitSE2,"cPessoa"      ,"SE2",STR0017,PesqPict("SE2","E2_PESSOA"  ),TamSX3("E2_PESSOA" )[1]   ,/*lPixel*/,{||(cIndex)->PESSOA},"LEFT",,"LEFT")//"CODIGO"
TRCell():New(oSecTitSE2,"cNome"        ,"SE2",STR0018,PesqPict("SA1","A1_NOME"     ),TamSX3("A1_NOME" )[1]     ,/*lPixel*/,{||Left(Alltrim(POSICIONE("SA1",1,(cIndex)->PESSOA,"A1_NOME")),30)},"LEFT",,"LEFT")//"Razao Social"


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ "Total do Dia"               |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSec5:= TRSection():New(oReport,STR0020,{},,,,,,.F.)
oSec5:SetTotalInLine(.F.)
oSec5:SetEditCell(.F.)//Desabilita Edicao
oSec5:SetLineStyle(.T.)//Define se imprime as c้lulas da se็ใo em linhas

TRCell():New(oSec5,"cTotDia"           ,"SE1",STR0020,PesqPict("SE2","E2_DESCRI"),09                         ,/*lPixel*/,,"LEFT",,"LEFT")//"Total Dia"
TRCell():New(oSec5,"nSpace"            ,"SE1","",,1,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSec5,"cDescri"           ,"SF2","",PesqPict("SE2","E2_DESCRI"     ),16                          ,/*lPixel*/,,"LEFT",,"LEFT")//"DESCRICAO"
TRCell():New(oSec5,"nTotPagar"         ,"SE1","",PesqPict("SE2","E2_VALOR"      ),TamSX3("E2_VALOR" )[1]   ,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSec5,"nSpace1"           ,"SF2","",,1,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSec5,"nTotReceb"         ,"SE2","",PesqPict("SE1","E1_VALOR"      ),TamSX3("E1_VALOR" )[1]   ,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSec5,"nSpace2"           ,"SF2","",,1,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSec5,"nTotalDisp"        ,"SE2","",PesqPict("SE2","E2_VALOR"      ),TamSX3("E2_VALOR" )[1]   ,/*lPixel*/,,"RIGHT",,"RIGHT")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ "Total Geral"                |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSecTotal:= TRSection():New(oReport,STR0021,{},,,,,,)
oSecTotal:SetTotalInLine(.F.)
oSecTotal:SetEditCell(.F.)//Desabilita Edicao
oSecTotal:SetLineStyle(.T.)//Define se imprime as c้lulas da se็ใo em linhas

TRCell():New(oSecTotal,"cTotDia"         ,"SE1",STR0021,PesqPict("SE2","E2_DESCRI"),09                      ,/*lPixel*/,          ,"LEFT",,"LEFT")//"TOTAL GERAL"
TRCell():New(oSecTotal,"nSpace"          ,"SE1","",,1,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSecTotal,"cDescri"         ,"SF2","",PesqPict("SE2","E2_DESCRI"     ),14                       ,/*lPixel*/,,"LEFT",,"LEFT")//"DESCRICAO"
TRCell():New(oSecTotal,"nTotPagar"       ,"SE1","",PesqPict("SE1","E1_VALOR"     ) ,TamSX3("E1_VALOR" )[1],/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSecTotal,"nSpace1"         ,"SF2","",,1,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSecTotal,"nTotReceb"       ,"SE2","",PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1] ,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSecTotal,"nSpace2"         ,"SF2","",,1,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSecTotal,"nTotalDisp"     ,"SE2","",PesqPict("SE2","E2_VALOR"     ), TamSX3("E2_VALOR" )[1] ,/*lPixel*/,,"RIGHT",,"RIGHT")

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ "Total disponivel"           |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSecTotDis:= TRSection():New(oReport,STR0008,{})
oSecTotDis:SetLineStyle(.T.)//Define se imprime as c้lulas da se็ใo em linhas
oSecTotDis:SetTotalInLine(.T.)
oSecTotDis:SetEditCell(.F.)//Desabilita Edicao

TRCell():New(oSecTotDis,"cTitulo"          ,"",STR0008,PesqPict("SA6","A6_NOME"),TamSX3("A6_NOME" )[1]-5 ,/*lPixel*/,{||})//"SALDO DISPONIVEL"
TRCell():New(oSecTotDis,"nSpace"           ,"","",,30,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSecTotDis,"nSpace1"          ,"","",,1,/*lPixel*/,,"RIGHT",,"RIGHT")//"ESPACO"
TRCell():New(oSecTotDis,"nTotalDisp"       ,"","",PesqPict("SE1","E1_VALOR"    ),TamSX3("E1_VALOR" )[1]         ,/*lPixel*/,,"RIGHT",,"RIGHT")//"DISPONIVEL"

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportPrintบAutor ณDavid Moraes        บ Data ณ  26/03/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescri็ใo ณImprime o relat๓rio definido pelo usuario de acordo com as  ณฑฑ
ฑฑณ          ณse็๕es/c้lulas criadas na fun็ใo ReportDef definida acima.  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ReportPrint(oReport)
Local oSec2      := oReport:Section(2)
Local oSecPag    := oReport:Section(1)//A PAGAR
Local oSecReceb  := oReport:Section(3)//A RECEBER
Local oSecTitSE1 := oReport:Section(4)
Local oSecTitSE2 := oReport:Section(5)
Local oSec5      := oReport:Section(6)
Local oSecTotal  := oReport:Section(7)//Total geral
Local oSecTotDis := oReport:Section(8)//Total Disponivel do Banco
Local dDataIni	   := MV_PAR01
Local nSaldoAnt  := 0
Local nRecebidos := 0
Local nTotDisp    := 0
Local nPagos      := 0
Local nTotPagGer := 0
Local nTotRecGer := 0
Local cFiltro    := 	" SA6->A6_FILIAL      =='" + xFilial("SA6") + "'" +;
						".And.SA6->A6_BANCO   >='" + MV_PAR03 + "'" +;
						".And.SA6->A6_BANCO   <='" + MV_PAR04 + "'" +;
						".And.SA6->A6_AGENCIA >='" + MV_PAR05 + "'" +;
						".And.SA6->A6_AGENCIA <='" + MV_PAR06 + "'" +;
						".And.SA6->A6_CONTA   >='" + MV_PAR07 + "'" +;
						".And.SA6->A6_CONTA   <='" + MV_PAR08 + "'" 

oSec2:SetFilter(cFiltro)

If MV_PAR09 == 1
	oSecTitSE2:Cell("cNum"      ):SetTitle("")
	oSecTitSE2:Cell("cParcela"  ):SetTitle("")
	oSecTitSE2:Cell("cPessoa"   ):SetTitle("")
	oSecTitSE2:Cell("cNome"     ):SetTitle("")

EndIf

While !Eof()

	If SA6->A6_FLUXO $ ' 1'	// Sim ou branco

		nSaldoAnt := SmSldBanco(SA6->A6_BANCO,SA6->A6_AGENCIA,SA6->A6_CONTA,dDataIni-1)
		
		oSec2:Init()
		oSec2:Cell("nSaldoBco" ):SetValue(nSaldoAnt)
		nTotDisp += nSaldoAnt

		oSec2:PrintLine()
		oSec2:Finish()		

	EndIf
	
	DbSelectArea('SA6')
	DbSkip()
	
EndDo

// ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
// ณFiltra os registros do SE5 e grava no temporแrio                                                              ณ
// ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
M1C010Fil()

oReport:ThinLine()

oSecTotDis:Init()
oSecTotDis:Cell("nTotalDisp" ):SetValue(nTotDisp)
oSecTotDis:PrintLine()
oSecTotDis:Finish()

oReport:ThinLine()

SE1->(dbSetOrder(1))
SE2->(dbSetOrder(1))

DbSelectArea(cIndex)
DbGoTop()

While (cIndex)->(!EOF())
	
	dDataIni := (cIndex)->DATABAIXA
	While (cIndex)->(!EOF()) .And. (cIndex)->DATABAIXA == dDataIni
		If !Empty((cIndex)->PAGTO)
			// ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			// ณ Titulos a Pagar                                                                                              ณ
			// ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nPagos     += (cIndex)->PAGTO
			nTotPagGer+=  (cIndex)->PAGTO
			nTotDisp  += ((cIndex)->RECEBE - (cIndex)->PAGTO)

			oSecPag:Init()
			SE5->(dbGoto((cIndex)->RECNO))
			oSecPag:Cell("dData"  ):SetValue((cIndex)->DATABAIXA)
			oSecPag:Cell("nPagar" ):SetValue((cIndex)->PAGTO)
			oSecPag:Cell("nReceb" ):SetValue()
			oSecPag:Cell("nTotalDisp" ):SetValue(nTotDisp)
			oSecPag:PrintLine()
			oSecPag:Finish()
								
		Else
			// ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			// ณ Titulos a Receber                                                                                            ณ
			// ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nRecebidos += (cIndex)->RECEBE
			nTotRecGer += (cIndex)->RECEBE
			nTotDisp   += ((cIndex)->RECEBE - (cIndex)->PAGTO)
													
			oSecReceb:Init()
			SE5->(dbGoto((cIndex)->RECNO))
			oSecReceb:Cell("dData"  ):SetValue((cIndex)->DATABAIXA)
			oSecReceb:Cell("nPagar" ):SetValue()
			oSecReceb:Cell("nReceb" ):SetValue((cIndex)->RECEBE)
			oSecReceb:Cell("nTotalDisp" ):SetValue(nTotDisp)								
			oSecReceb:PrintLine()
			oSecReceb:Finish()

		EndIf
		
		If MV_PAR09 == 2 .And. !Empty((cIndex)->NUMERO)
			If((cIndex)->RECEBE>0) //Se for um tํtulo a receber	
				oSecTitSE1:Enable()
				oSecTitSE2:Disable()
				oSecTitSE1:Init()

				SE1->(dbSeek((cIndex)->(FILIAL+NUMERO+PARCELA+TIPO+PESSOA+SERIE+FILORIG)))
				oSecTitSE1:PrintLine()
				oSecTitSE1:Finish()
			Else
				oSecTitSE2:Enable()
				oSecTitSE1:Disable()
				oSecTitSE2:Init()

				SE2->(dbSeek((cIndex)->(FILIAL+NUMERO+PARCELA+TIPO+PESSOA+SERIE)))
				oSecTitSE2:PrintLine()
				oSecTitSE2:Finish()
			EndIf
				
		Endif	
		(cIndex)->(DbSkip())
	EndDo

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ "Total do Dia                |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nPagos <> 0 .Or. nRecebidos <> 0		
		oSec5:Init()
		
		//Suprime o total
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec5:lEnabled:=.F.
		EndIf
		
		oSec5:Cell("cTotDia"    ):SetValue()
		oSec5:Cell("nTotPagar"  ):SetValue(nPagos)
		oSec5:Cell("nTotReceb"  ):SetValue(nRecebidos)
		oSec5:Cell("nTotalDisp" ):SetValue(nTotDisp)
		
		nRecebidos	:= 0
		nPagos		:= 0
		oSec5:PrintLine()
		oSec5:Finish()
	EndIf

EndDo

oReport:ThinLine()
oSecTotal:Init()

//Suprime o total
If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
	oSecTotal:lEnabled:=.F.
EndIf

oSecTotal:Cell("cTotDia"   ):SetValue()
oSecTotal:Cell("nTotPagar" ):SetValue(nTotPagGer)
oSecTotal:Cell("nTotReceb" ):SetValue(nTotRecGer)
oSecTotal:Cell("nTotalDisp"):SetValue(nTotDisp)
oSecTotal:PrintLine()
oSecTotal:Finish()
oReport:ThinLine()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM1C010Fil ณDavid Moraes                บ Data ณ  13/04/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescri็ใo ณFiltra os registros do SE5 e grava no temporแrio.           ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function M1C010Fil()
Local dDataAnt
Local nRecebidos  := 0
Local nPagos       := 0
Local lReport      := .F.
Local cFiltro      :=	" SE5->E5_FILIAL   =='" + xFilial("SE5") + "'" +;
						".And.DTOS(E5_DTCRED)>='" + DTOS(MV_PAR01) + "'" +;
						".And.DTOS(E5_DTCRED)<='" + DTOS(MV_PAR02) + "'" +;
						".And.E5_BANCO     >='" + MV_PAR03 + "'" +;
						".And.E5_BANCO     <='" + MV_PAR04 + "'" +;
						".And.E5_AGENCIA   >='" + MV_PAR05 + "'" +;
						".And.E5_AGENCIA   <='" + MV_PAR06 + "'" +;
						".And.E5_CONTA     >='" + MV_PAR07 + "'" +;
						".And.E5_CONTA     <='" + MV_PAR08 + "'" +;
						".And.( !Alltrim(E5_TIPODOC)$'"+GetCobDes()+"' .Or. E5_MOVBCO=='1')" //Filtro referente เ cobran็a descontada.

SE5->( DbSetOrder( 1 ) )
SE5->( dbSetFilter({|| &cFiltro },cFiltro)  ) 
SE5->( dbGoTop() )

While ! SE5->( EOF())

	SA6->(DbSetOrder(1))
	SA6->(DbSeek(xFilial("SA6")+SE5->(E5_BANCO+E5_AGENCIA+E5_CONTA)))
	If SA6->A6_FLUXO == '2'
		SE5->( DbSkip() )
		Loop
	EndIf
	
	//Nใo considera tํtulos compensados
	If SE5->E5_TIPODOC == "CMP"
		SE5->(DbSkip())
		Loop
	EndIf
				
	//Verifica็ใo quanto เ cobran็a descontada
	If( IsCobDesc() .And. SE5->E5_MOVBCO=="2")
		SE5->(DbSkip())
		Loop
	EndIf
	
	If SE5->E5_RECPAG == "R" 
    	lReport := IIF(!Empty(oReport:Section(3):GetAdvplExp('SE5')),&("SE5->("+oReport:Section(3):GetAdvplExp('SE5')+")"),.T.)
		If !lReport
			SE5->(DbSkip())
			Loop
		EndIf
	Else
        lReport := IIF(!Empty(oReport:Section(1):GetAdvplExp('SE5')),&('SE5->('+oReport:Section(1):GetAdvplExp('SE5')+')'),.T.)
		If !lReport
			SE5->(DbSkip())
			Loop
		EndIf
		
	EndIf

	RecLock(cIndex,.T.)
	
	(cIndex)->FILIAL    := SE5->E5_FILIAL
	(cIndex)->NUMERO    := SE5->E5_NUM
	(cIndex)->SERIE     := SE5->E5_SERIE
	(cIndex)->PARCELA   := SE5->E5_PARCELA
	(cIndex)->TIPO      := SE5->E5_TIPO
	(cIndex)->PESSOA    := SE5->E5_PESSOA
	(cIndex)->DATABAIXA := SE5->E5_DTCRED
	(cIndex)->RECNO     := SE5->(RECNO())
	If SE5->E5_RECPAG == "R"
		(cIndex)->RECEBE    := SE5->E5_VALPAG
		(cIndex)->FILORIG   := SE5->E5_FILORIG
	Else
		(cIndex)->PAGTO     := SE5->E5_VALPAG
	EndIf
					
	MsUnlock()

	SE5->( DbSkip() )

EndDo

SE5->( DbClearFilter() )

Return	