#INCLUDE "sm1c020.ch"
#Include "Protheus.ch" 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C020  ³ Autor ³ Edson Maricate        ³ Data ³07.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Fluxo de Caixa                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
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
Function SM1C020()
Local cPerg := "M1C020"
Local aPerg := {}
    
aPerg := {;
{cPerg,"01",STR0032,STR0032,STR0032,"mv_ch1"	,"N",1,0,1 ,"C","Atu020Comb"		,"MV_PAR01","Próxima Semana","Proxima Semana","Next Week","","","Próx.15 dias","Prox.15 días","Next 15 days","","","Próx.30 dias","Prox.30 días","Next 30 days","","","Próx.60 dias","Prox.60 días","Next 60 days","","","","","","",""},;//"Considera          ?"
{cPerg,"02",STR0033,STR0033,STR0033,"mv_ch2"	,"N",1,0,1 ,"C","","MV_PAR02"	,"Todos","Todos","All","","","Vencidos","Vencidos","Expired","","","Previstos","Previstos","Predicteds","","","Programados","Programados","Programmeds","","","Prev. e Prog.","Prev. y Prog.","Pred. and Prog.","",""},; //Status
{cPerg,"03",STR0034,STR0034,STR0034,"mv_ch3"	,"D",8,0,0 ,"G","","MV_PAR03"	,"","","","01/01/02","","","","","","","","","","","","","","","","","","","","",""},;//"De Data            ?"
{cPerg,"04",STR0035,STR0035,STR0035,"mv_ch4"	,"D",8,0,0 ,"G","","MV_PAR04"	,"","","","31/12/05","","","","","","","","","","","","","","","","","","","","",""},;//"Até Data           ?"
{cPerg,"05",STR0036,STR0036,STR0036,"mv_ch5"	,"N",1,0,1 ,"C"," ","mv_par05"	,"","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""},;//"Qual moeda         ?"
{cPerg,"06",STR0037,STR0037,STR0037,"mv_ch6"	,"N",1,0,1 ,"C"," ","mv_par06"	,"Converter","Convertir","Convert"," "," ","Nao Imprimir","No Imprimir","Do Not Print"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "},;//"Outras moedas      ?"	
{cPerg,"07",STR0038,STR0038,STR0038,"mv_ch7"	,"N",1,0,2 ,"C","","mv_par07"	,"Pela Data Base","Por Fch. Base","By Base Date","","","Pelo Vencimento","Por Vencimiento","By Due Date","","","","","","","","","","","","","","","","",""},;//"Converter          ?"
{cPerg,"08",STR0039,STR0039,STR0039,"mv_ch8"	,"C",1,0,2 ,"C","","MV_PAR08"	,"Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""},;//"Considera Orçamento?"
{cPerg,"09",STR0041,STR0041,STR0041,"mv_cha"	,"N",1,0,4 ,"C","","MV_PAR09"	,"Compras/Vendas","Compra e Venda","Compra e Venda","","","Compras","Compras","Compras","","","Vendas","Vendas","Vendas","","","Nao","Nao","Nao","","","","","","",""},;//"Considera Pedidos  ?"
{cPerg,"10",STR0042,STR0042,STR0042,"mv_chb"	,"N",1,0,0 ,"C","","MV_PAR10"	,"Nao","No","No","","","Sim","Si","Yes","","","","","","","","","","","","","","","","",""},;//"¨Detalhar Documentos"
{cPerg,"11",STR0043,STR0043,STR0043,"mv_chc"	,"C",3,0,0 ,"G","","MV_PAR11"	,"","","","   ","","","","","","","","","","","","","","","","","","","","","A61"},;//"Banco De           ?"
{cPerg,"12",STR0044,STR0044,STR0044,"mv_chd"	,"C",3,0,0 ,"G","","MV_PAR12"	,"","","","ZZZ","","","","","","","","","","","","","","","","","","","","","A61"},;//"Banco Até          ?"
{cPerg,"13",STR0045,STR0045,STR0045,"mv_che"	,"C",5,0,1 ,"G","","MV_PAR13"	,"","","","   ","","","","","","","","","","","","","","","","","","","","",""},;//"Agencia De          ?"
{cPerg,"14",STR0046,STR0046,STR0046,"mv_chf"	,"C",5,0,1 ,"G","","MV_PAR14"	,"","","","ZZZ","","","","","","","","","","","","","","","","","","","","",""},;//"Agencia Até         ?"
{cPerg,"15",STR0047,STR0047,STR0047,"mv_chg"  ,"C",10,0,1,"G","","MV_PAR15"   ,"","","","          ","","","","","","","","","","","","","","","","","","","","",""},;//"Conta De            ?"
{cPerg,"16",STR0048,STR0048,STR0048,"mv_chh"  ,"C",10,0,1,"G","","MV_PAR16"   ,"","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""},;//"Conta Até           ?"
{cPerg,"17",STR0049,STR0049,STR0049,"mv_chi"  ,"N",1,0,1 ,"C","","MV_PAR17"  ,"Não","No","No","","","30 dias","30 días","30 days","","","60 dias","60 días","60 days","","","90 dias","90 días","90 days","","","","","","",""};//Buscar vencidos    ?
}		

CreateSX1(aPerg)

dbSelectArea("SX1")
dbSeek("M1C02009")
RecLock("SX1",.F.)
SX1->X1_CNT01 := "'"+Str(Day(MsDate()+1),2,0)+"/"+Str(Month(MsDate()+1),2,0)+"/"+Str(Year(MsDate()+1),4,0)+"'"
MsUnlock()

If FindFunction("TRepInUse") .And. TRepInUse()
	If Pergunte(cPerg,.T.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressão                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:= ReportDef(cPerg)
		oReport:PrintDialog()
	EndIf		
Else 
	If Pergunte(cPerg,.T.)
		SetPrint("SM1C020",STR0001,"M1C020",110,.F.,.T.)  //"Fluxo de Caixa"
	
		SetDefault()
	
		RptStatus({|lEnd| C020IMP(@lEnd)},STR0001)  //"Fluxo de Caixa"
	
		EndPrint()
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef  ºAutor  ³David Moraes         º Data ³  31/01/12 º±±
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
Local oSec1
Local oSecPag
Local oSecReceb
Local oSec31
Local oSec32
Local oSec33
Local oSecTotDis

oReport:= TReport():New("SM1C020",STR0001,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport)},STR0029,,,,,.F.)// "Fluxo de Caixa"
oReport:SetPortrait()       //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³"Saldo do Banco"              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:= TRSection():New(oReport,STR0011,{"SA6"},,,,,,.F.)
oSec1:SetTotalInLine(.F.)

oSec1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSec1,"dDispoAtu"         ,"SC7",STR0005,PesqPict("SC7","C7_EMISSAO"     ),TamSX3("C7_EMISSAO" )[1],/*lPixel*/,{||DTOC(dDataBase())})//"DISPONIBILIDADE ATUAIS"
oSec1:Cell("dDispoAtu"):SetCellBreak(.T.)
TRCell():New(oSec1,"cNomeBanco"        ,"SA6","",PesqPict("SA6","A6_NOME"     ),TamSX3("A6_NOME" )[1]      ,/*lPixel*/,{||SA6->A6_NOME})//"Banco"
TRCell():New(oSec1,"cCodBanco"         ,"SA6","",PesqPict("SA6","A6_BANCO"    ),TamSX3("A6_BANCO" )[1]+1  ,/*lPixel*/,{||SA6->A6_BANCO+"-"})//"Código"
TRCell():New(oSec1,"cAgencia"          ,"SA6","",PesqPict("SA6","A6_AGENCIA"  ),TamSX3("A6_AGENCIA" )[1]+1,/*lPixel*/,{||SA6->A6_AGENCIA+"/"})//"Agencia"
TRCell():New(oSec1,"cNroConta"         ,"SA6","",PesqPict("SA6","A6_CONTA"    ),TamSX3("A6_CONTA" )[1]+08 ,/*lPixel*/,{||SA6->A6_CONTA})//"Nro. Conta"
TRCell():New(oSec1,"nSaldoBco"         ,"SE1","",PesqPict("SE1","E1_VALOR"    ),TamSX3("E1_VALOR" )[1]    ,/*lPixel*/,)//"Saldo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total disponivel"           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSecTotDis:= TRSection():New(oReport,STR0006,{"SE2"},,,,,,.T.)
oSecTotDis:SetTotalInLine(.F.)

TRCell():New(oSecTotDis,"cTitulo"      ,"SC7","",PesqPict("SC7","C7_EMISSAO"   ),TamSX3("C7_EMISSAO" )[1]+10,/*lPixel*/,{|| STR0006},"LEFT",,"LEFT")//"DATA"
TRCell():New(oSecTotDis,"cEspaco"      ,"SC7","",PesqPict("SE1","E1_DESCRI"    ),TamSX3("E1_DESCRI" )[1 ]-5 ,/*lPixel*/,,"LEFT",,"LEFT")//"DESCRICAO"
TRCell():New(oSecTotDis,"cEspaco2"      ,"SC7","",PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1]-3  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"A PAGAR"
TRCell():New(oSecTotDis,"cEspaco3"      ,"SC7","",PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1]    ,/*lPixel*/,,"RIGHT",,"RIGHT")//"A RECEBER"
TRCell():New(oSecTotDis,"nTotalDisp"   ,"SC7","",PesqPict("SE2","E2_VALOR"    ),TamSX3("E2_VALOR" )[1 ]    ,/*lPixel*/,,"RIGHT",,"RIGHT")//"DISPONIVEL"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Previsão a Pagar"           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSecPag:= TRSection():New(oReport,STR0030,{"SE2"},,,,,,.T.)
oSecPag:SetTotalInLine(.F.)

TRCell():New(oSecPag,"dData"         ,"SC7",STR0017,PesqPict("SC7","C7_EMISSAO"   ),TamSX3("C7_EMISSAO" )[1]  ,/*lPixel*/,,"LEFT",,"LEFT")//"DATA"
TRCell():New(oSecPag,"cDescri"       ,"SC7",STR0018,PesqPict("SE1","E1_DESCRI"    ),TamSX3("E1_DESCRI" )[1 ]-1,/*lPixel*/,,"LEFT",,"LEFT")//"DESCRICAO"
TRCell():New(oSecPag,"nPagar"        ,"SC7",STR0019,PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1]+2  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"A PAGAR"
TRCell():New(oSecPag,"nReceb"        ,"SC7",STR0020,PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1]+1  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"A RECEBER"
TRCell():New(oSecPag,"nTotalDisp"    ,"SC7",STR0021,PesqPict("SE2","E2_VALOR"    ),TamSX3("E2_VALOR" )[1 ]    ,/*lPixel*/,,"RIGHT",,"RIGHT")//"DISPONIVEL"
TRCell():New(oSecPag,"nDias"         ,"SC7","DIAS PREVISTOS/ATRASADOS",PesqPict("SC7","C7_STATUS"   ),TamSX3("C7_STATUS" )[1]  ,/*lPixel*/,,"LEFT",,"LEFT")//"DIAS"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Previsão a Receber"         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSecReceb:= TRSection():New(oReport,STR0031,{"SE1"},,,,,,.T.)
oSecReceb:SetTotalInLine(.F.)

TRCell():New(oSecReceb,"dData"         ,"SC7",STR0017,PesqPict("SC7","C7_EMISSAO"   ),TamSX3("C7_EMISSAO" )[1],/*lPixel*/,,"LEFT",,"LEFT")//"DATA"
oSecReceb:Cell("dData"  ):HideHeader()
TRCell():New(oSecReceb,"cDescri"       ,"SC7",STR0018,PesqPict("SE1","E1_DESCRI"    ),TamSX3("E1_DESCRI" )[1 ]-1,/*lPixel*/,,"LEFT",,"LEFT")//"DESCRICAO"
oSecReceb:Cell("cDescri"):HideHeader()
TRCell():New(oSecReceb,"nPagar"        ,"SC7",STR0019,PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1]+2,/*lPixel*/,,"RIGHT",,"RIGHT")//"A RECEBER"
oSecReceb:Cell("nPagar" ):HideHeader()
TRCell():New(oSecReceb,"nReceb"        ,"SC7",STR0020,PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1]+1  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"A RECEBER"
oSecReceb:Cell("nReceb" ):HideHeader()
TRCell():New(oSecReceb,"nTotalDisp"   ,"SC7",STR0021,PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1 ],/*lPixel*/,,"RIGHT",,"RIGHT")//"DISPONIVEL"
oSecReceb:Cell("nTotalDisp" ):HideHeader()
TRCell():New(oSecReceb,"nDias"         ,"SC7","DIAS PREVISTOS/ATRASADOS",PesqPict("SC7","C7_STATUS"   ),TamSX3("C7_STATUS" )[1],/*lPixel*/,,"LEFT",,"LEFT")//"DIAS"
oSecReceb:Cell("nDias"  ):HideHeader()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Títulos"                    |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec31:= TRSection():New(oSecPag,STR0026,{},,,,,,.T.)
oSec31:SetTotalInLine(.F.)

TRCell():New(oSec31,"cNum"           ,"SE1",STR0022,PesqPict("SE1","E1_NUM"     ),TamSX3("E1_NUM" )[1]     ,/*lPixel*/,,"LEFT",,"LEFT")//"Docum.
TRCell():New(oSec31,"cParcela"      ,"SE1",STR0023,PesqPict("SE1","E1_PARCELA" ),TamSX3("E1_PARCELA" )[1],/*lPixel*/,,"LEFT",,"LEFT")//"Pc"
TRCell():New(oSec31,"cPessoa"       ,"SE1",STR0024,PesqPict("SE1","E1_PESSOA"  ),TamSX3("E1_PESSOA" )[1] ,/*lPixel*/,,"LEFT",,"LEFT")//"CODIGO"
TRCell():New(oSec31,"cNome"         ,"SE1",STR0025,PesqPict("SA1","A1_NOME"     ),TamSX3("A1_NOME" )[1]   ,/*lPixel*/,,"LEFT",,"LEFT")//"Razao Social"

If MV_PAR10 == 1
	oSec31:Cell("cNum"      ):HideHeader()
	oSec31:Cell("cParcela" ):HideHeader()
	oSec31:Cell("cPessoa"  ):HideHeader()
	oSec31:Cell("cNome"    ):HideHeader()	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total do Dia                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec32:= TRSection():New(oSecPag,STR0027,{},,,,,,.F.)
oSec32:SetTotalInLine(.F.)

oSec32:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSec32,"cTotDia"           ,"SE1",STR0007,PesqPict("SE1","E1_VALOR"),TamSX3("C7_EMISSAO" )[1],/*lPixel*/,,"LEFT",,"LEFT")//"Total Dia"
TRCell():New(oSec32,"cEspaco"           ,"SC7","",PesqPict("SE1","E1_DESCRI"    ),10  ,/*lPixel*/,,"LEFT",,"LEFT")//"DESCRICAO"
TRCell():New(oSec32,"cEspaco2"          ,"SC7","",/*Picture*/                    ,3   ,/*lPixel*/,,"LEFT",,"LEFT")//"Espaco"
TRCell():New(oSec32,"nTotPagar"         ,"SE1","",PesqPict("SE1","E1_VALOR"     ),17  ,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSec32,"nTotReceb"         ,"SE2","",PesqPict("SE2","E2_VALOR"     ),17  ,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSec32,"nTotalDisp"        ,"SE2","",PesqPict("SE2","E2_VALOR"     ),16  ,/*lPixel*/,,"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ "Total Geral"                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec33:= TRSection():New(oSecPag,STR0028,{},,,,,,)
oSec33:SetTotalInLine(.F.)

oSec33:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSec33,"cTotDia"           ,"SE1",STR0008,PesqPict("SE1","E1_VALOR"),TamSX3("C7_EMISSAO" )[1]+11,/*lPixel*/,,"LEFT",,"LEFT")//"TOTAL GERAL"
TRCell():New(oSec33,"cEspaco"           ,"SC7","",PesqPict("SE1","E1_DESCRI"    ),TamSX3("E1_DESCRI" )[1 ]-25,/*lPixel*/,,"LEFT",,"LEFT")//"DESCRICAO"
TRCell():New(oSec33,"nTotPagar"         ,"SE1","",PesqPict("SE1","E1_VALOR"     ),TamSX3("E1_VALOR" )[1]     ,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSec33,"nTotReceb"         ,"SE2","",PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1]     ,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSec33,"nTotalDisp"        ,"SE2","",PesqPict("SE2","E2_VALOR"     ),TamSX3("E2_VALOR" )[1]-1  ,/*lPixel*/,,"RIGHT",,"RIGHT")

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³David Moraes        º Data ³  31/01/12 º±±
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
Local oSec1       := oReport:Section(1)
Local oSecTotDis  := oReport:Section(2)
Local oSecPag     := oReport:Section(3)//A Pagar
Local oSecReceb   := oReport:Section(4)//A Receber
Local oSec31      := oReport:Section(3):Section(1)
Local oSec32      := oReport:Section(3):Section(2)
Local oSec33      := oReport:Section(3):Section(3)
Local nGoto       := 0
Local nLoop       := 0
Local nSaldo      := 0
Local nI          := 0
Local nX          := 0
Local nTotRecDia  := 0
Local nTotRecGer  := 0
Local nValParc    := 0
Local dDataIni	  := MV_PAR03
Local dVencRea    := CTOD("  /  /  ")
Local aVenc       := {}
Local aTotDatas   := {}
Local aSEC        := {}
Local aRecCNAB    := {}
Local nValAux     := 0
Local nMoeda      := 0
Local cMVPAR02    := Alltrim(Str(MV_PAR02))
Local dDtVenc
Local nPagVenc    := 0
Local nRecVenc    := 0
Local cFiltro     := 	" SA6->A6_FILIAL      =='" + xFilial("SA6") + "'" +;
						".And.SA6->A6_BANCO   >='" + MV_PAR11 + "'" +;
						".And.SA6->A6_BANCO   <='" + MV_PAR12 + "'" +;
						".And.SA6->A6_AGENCIA >='" + MV_PAR13 + "'" +;
						".And.SA6->A6_AGENCIA <='" + MV_PAR14 + "'" +;
						".And.SA6->A6_CONTA   >='" + MV_PAR15 + "'" +;
						".And.SA6->A6_CONTA   <='" + MV_PAR16 + "'"

oSec1:SetFilter(cFiltro)

Private nTotDisp		:= 0
Private nTotPagGer	:= 0
Private dDataParc

oSec1:Init()
oSec1:Cell("dDispoAtu"):SetValue(DTOC(dDataBase()))
oSec1:Cell("cNomeBanco"):Hide()
oSec1:Cell("cCodBanco" ):Hide()
oSec1:Cell("cAgencia"  ):Hide()
oSec1:Cell("cNroConta" ):Hide()
oSec1:Cell("nSaldoBco" ):Hide()
oSec1:PrintLine()
oSec1:Finish()
oReport:ThinLine()

dbSelectArea("SEP")
dbSeek(xFilial("SEP"))
While ( !EoF() .And. SEP->EP_FILIAL == xFilial("SEP") )
	RecLock('SEP',.F.)
	SEP->EP_PROXFLX	:= SEP->EP_PROXDAT
	SEP->EP_NPAGFLX	:= SEP->EP_NUMPAG
	MsUnlock()
	dbSkip()
End

DbSelectArea("SA6")
DbSeek(xFilial("SA6"))

While !Eof() 

	If cPaisLoc != "BRA"
		nMoeda := Max(Val(SA6->A6_MOEDA),1)
		IF MV_PAR06 == 2
			If nMoeda != MV_PAR05
				DbSkip()
				Loop
			EndIf
		EndIf
	Endif

	If SA6->A6_FLUXO $ ' 1'	// Sim ou branco

		nSaldo := SmSldBanco(SA6->A6_BANCO,SA6->A6_AGENCIA,SA6->A6_CONTA,dDataBase())
		nSaldo := xMoeda(nSaldo,nMoeda,MV_PAR05,dDataBase())
		
		oSec1:Init()
		oSec1:Cell("dDispoAtu"):Hide()
		oSec1:Cell("cNomeBanco"):Show()
		oSec1:Cell("cCodBanco" ):Show()
		oSec1:Cell("cAgencia"  ):Show()
		oSec1:Cell("cNroConta" ):Show()
		oSec1:Cell("nSaldoBco" ):Show()	
		oSec1:Cell("nSaldoBco" ):SetValue(nSaldo)
		
		oSec1:PrintLine()
		oSec1:Finish()		
		nTotDisp += nSaldo

	EndIf
	DbSelectArea('SA6')
	DbSkip()
EndDo
oReport:ThinLine()

oSecTotDis:Init()

oSecTotDis:Cell("nTotalDisp"):SetValue(nTotDisp)

oSecTotDis:PrintLine()
oSecTotDis:Finish()

If MV_PAR17 == 1 .And. MV_PAR02 == 2
	dDtVenc := dDataIni - 30
	MV_PAR17 := 2
ElseIf MV_PAR17 == 2
	dDtVenc := dDataIni - 30
ElseIf MV_PAR17 == 3
	dDtVenc := dDataIni - 60
ElseIf MV_PAR17 == 4
	dDtVenc := dDataIni - 90
Else
	dDtVenc := dDataIni
EndIf
	
DbSelectArea("SE1")
DbSetOrder(4)
DbSelectArea("SE2")
DbSetOrder(4)

While dDataIni <= MV_PAR04
	nTotRecDia	:= 0
	nTotPagDia	:= 0
	
	DbSelectArea("SE1")
	oSecReceb:Init()
	If dDataIni == MV_PAR03 .And. cMVPAR02 $ "12"
		ApplyFilter("E1_FILIAL == '" + xFilial('SE1') + "' .And. E1_SALDO > 0 .And. DtoS(E1_VENCREA) >= '"+ DtoS(dDtVenc)+ "' .And. DtoS(E1_VENCREA) <= '"+ DtoS(dDataIni-1)+ "' .And. E1_FLUXO <> '2'")
	Else
		ApplyFilter("E1_FILIAL == '" + xFilial('SE1') + "' .And. E1_SALDO > 0 .And. DtoS(E1_VENCREA) == '"+ DtoS(dDataIni-1)+ "' .And. E1_FLUXO <> '2'")
	EndIf

	While (!Eof()) .And. cMVPAR02 $ "1235"

		If MV_PAR02 == 2 .And. SE1->E1_VENCREA >= dDatabase()
			DbSkip()
			Loop
		ElseIf cMVPAR02 $ "345" .And. SE1->E1_VENCREA < dDatabase()
			DbSkip()
			Loop
		EndIf
		
		If SE1->E1_BANCO < MV_PAR11 .Or.; 
		   SE1->E1_BANCO > MV_PAR12
			DbSkip()
			Loop
		EndIf

		If SE1->E1_AGENCIA < MV_PAR13 .Or.; 
		   SE1->E1_AGENCIA > MV_PAR14
			DbSkip()
			Loop
		EndIf

		If SE1->E1_CONTA < MV_PAR15 .Or.; 
		   SE1->E1_CONTA > MV_PAR16
			DbSkip()
			Loop
		EndIf
		
		If E1_FLUXO == "2"
			DbSkip()
			Loop
		EndIf
		
		If E1_SALDO == 0
			DbSkip()
			Loop
		EndIf
		
		//Não apresenta títulos que foram transferidos para cob. descontada
		If E1_STATUS=="B"
			DbSkip()
			Loop
		EndIf
		
		nMoeda := Max(Val(SE1->E1_MOEDA),1)
		If MV_PAR06 == 2
			If nMoeda != MV_PAR05
				DbSkip()
				Loop
			EndIf
		EndIf
				
		If SE1->E1_CNAB == "1"
			dVencRea := DataValida(E1_VENCREA+1,"1")
		Else
			dVencRea := E1_VENCREA
		EndIf
		
		If mv_par07 == 1  
			nValAux	:= xMoeda(E1_SALDO,nMoeda,MV_PAR05,dDataBase())
		Else                   
			nValAux	:= xMoeda(E1_SALDO,nMoeda,MV_PAR05,dVencRea)
		EndIf                                                     
		If AllTrim(SE1->E1_TIPO) $ "A|B|C|M|N|O|P"
			nValAux := nValAux * (-1)
		EndIf

		If SE1->E1_VENCREA < dDataBase()
			nRecVenc += nValAux
			oSecReceb:Cell("dData"      ):SetValue(DtoC(dDataIni))			
			oSecReceb:Cell("cDescri"    ):SetValue("Ctas a Rec "+SE1->E1_NUM+" "+AllTrim(left(E1_DESCRI,25)))
			oSecReceb:Cell("nReceb"     ):SetValue(nValAux)
			oSecReceb:Cell("nPagar"     ):SetValue()
			oSecReceb:Cell("nTotalDisp"):SetValue(nTotDisp)
			oSecReceb:Cell("nDias"		):SetValue(SPACE(5) + Str(dDataIni-SE1->E1_VENCREA))
			oSecReceb:PrintLine()
		ElseIf SE1->E1_CNAB == "1"
			If SE1->E1_VENCREA == dDataIni-1
				aAdd(	aRecCNAB,	{	dDataIni,;
										AllTrim(left(E1_DESCRI,25)),;
										nValAux,;
										SE1->E1_NUM,;
										SE1->E1_PARCELA,;
										Alltrim(SE1->E1_PESSOA),;
										Left(Alltrim(POSICIONE("SA1",1,SE1->E1_PESSOA,"A1_NOME")),30);
									})
			EndIf
								
			If Len(aRecCNAB) > 0 .And. (aRecCNAB[1][1] == dDataIni .Or. aRecCNAB[1][1] == dDataIni-1)  

				For nI := 1 to Len(aRecCNAB)
					If aRecCNAB[nI][1] == dDataIni .Or. aRecCNAB[nI][1] == dDataIni-1 
						nTotDisp += aRecCNAB[nI][3]				
						oSecReceb:Cell("dData"      ):SetValue(DTOC(aRecCNAB[nI][1]))
						oSecReceb:Cell("cDescri"    ):SetValue("Ctas a Rec  "+aRecCNAB[nI][4]+" "+aRecCNAB[nI][2])
						oSecReceb:Cell("nReceb"     ):SetValue(aRecCNAB[nI][3])
						oSecReceb:Cell("nPagar"     ):SetValue()
						oSecReceb:Cell("nTotalDisp"):SetValue(nTotDisp)
						oSecReceb:PrintLine()
			
						If MV_PAR10 == 2	
							oSecPag:Init()
							oSec31:Init()	
							oSec31:Cell("cNum"      ):SetValue(aRecCNAB[nI][4])
							
							oSecPag:Cell("dData"      ):SetValue(DTOC(aRecCNAB[nI][1]))
							oSecPag:Cell("cDescri"    ):SetValue(aRecCNAB[nI][2])
							oSecPag:Cell("nReceb"     ):SetValue(aRecCNAB[nI][3])
							oSecPag:Cell("nPagar"     ):SetValue()
							oSecPag:Cell("nTotalDisp"):SetValue(nTotDisp)
							
							oSec31:Cell("cParcela"  ):SetValue(aRecCNAB[nI][5])
							oSec31:Cell("cPessoa"   ):SetValue(aRecCNAB[nI][6])
							oSec31:Cell("cNome"     ):SetValue(aRecCNAB[nI][7])
							If oReport:nDevice == 4 .And. oReport:lXlsTable
								oSecPag:PrintLine()
							EndIf
							oSec31:PrintLine()			
							oSec31:Finish()
							oSecPag:Finish()
						EndIf
			
						nTotRecDia += aRecCNAB[nI][3]		
						nTotRecGer += aRecCNAB[nI][3]					
					EndIf
				Next nI
				
				aRecCNAB := {}
				
			EndIf
			
		ElseIf SE1->E1_VENCREA == dDataIni
			nTotDisp += nValAux				
			oSecReceb:Cell("dData"      ):SetValue(DTOC(dVencRea))
			oSecReceb:Cell("cDescri"    ):SetValue("Ctas a Rec "+SE1->E1_NUM+" "+AllTrim(left(E1_DESCRI,25)))
			oSecReceb:Cell("nReceb"     ):SetValue(nValAux)
			oSecReceb:Cell("nPagar"     ):SetValue()
			oSecReceb:Cell("nTotalDisp"):SetValue(nTotDisp)
			oSecReceb:Cell("nDias"      ):SetValue(SPACE(5) + Str(dDataIni-dDataBase()))
			oSecReceb:PrintLine()

			If MV_PAR10 == 2	
				oSecPag:Init()
				oSec31:Init()	
				oSec31:Cell("cNum"      ):SetValue(SE1->E1_NUM)
				
				oSecPag:Cell("dData"      ):SetValue(DTOC(dVencRea))
				oSecPag:Cell("cDescri"    ):SetValue(AllTrim(left(E1_DESCRI,25)))
				oSecPag:Cell("nReceb"     ):SetValue(nValAux)
				oSecPag:Cell("nPagar"     ):SetValue()
				oSecPag:Cell("nTotalDisp"):SetValue(nTotDisp)
				
				oSec31:Cell("cParcela"  ):SetValue(SE1->E1_PARCELA)
				oSec31:Cell("cPessoa"   ):SetValue(Alltrim(SE1->E1_PESSOA))
				oSec31:Cell("cNome"     ):SetValue(Left(Alltrim(POSICIONE("SA1",1,SE1->E1_PESSOA,"A1_NOME")),30))
				If oReport:nDevice == 4 .And. oReport:lXlsTable
					oSecPag:PrintLine()
				EndIf
				oSec31:PrintLine()
				oSec31:Finish()
				oSecPag:Finish()
			Endif
			
			nTotRecDia += nValAux
			nTotRecGer += nValAux				
		Endif			
		
		DbSkip()			
	End
	
	DbClearFilter()
	
	oSecReceb:Finish()

	If MV_PAR08 == 1 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa os orçamentos       |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aSEC := {}
		While ( SEC->(!EoF()) .And. SEC->EC_FILIAL == xFilial("SEC") )
			If SEC->EC_INICIO >= dDataINI

				aAdd(aSEC,SEC->EC_CODIGO+SEC->EC_ITEM)
					
			EndIf
			SEC->(dbSkip())
		End

		For nX := 1 to Len(aSEC)
			DbSelectArea("SEF")
			If DbSeek(xFilial("SEF")+aSec[nx]+Str(MV_PAR05,1,0))
				oSecReceb:Init()
				While  (!EoF() .And. SEF->EF_FILIAL == xFilial("SEF") .And. ;
				        aSec[nx]+Str(MV_PAR05,1,0) == SEF->EF_CODIGO+SEF->EF_ITEM+SEF->EF_MOEDA )
				    
				    DbSelectArea("SED")    
					DbSetOrder(1)
					DbSeek(xFilial("SEF")+SEF->EF_CODCAT)
					If !(SED->ED_TPCART $ "1/7")
						nTotDisp +=	SEF->EF_VALOR
					Else
						nTotDisp -=	SEF->EF_VALOR
					EndIf
					
					oSecReceb:Cell("dData"      ):SetValue(DTOC(dDataIni))
					oSecReceb:Cell("cDescri"    ):SetValue(AllTrim(left("ORC:"+SED->ED_DESCRI,25)))
					If !(SED->ED_TPCART $ "1/7")
						oSecReceb:Cell("nPagar"     ):SetValue()
						oSecReceb:Cell("nReceb"     ):SetValue(SEF->EF_VALOR)
					Else
						oSecReceb:Cell("nPagar"     ):SetValue(SEF->EF_VALOR)
						oSecReceb:Cell("nReceb"     ):SetValue()
					EndIf
					oSecReceb:Cell("nTotalDisp"):SetValue(nTotDisp)
					oSecReceb:Cell("nDias"      ):SetValue(SPACE(5) + Str(dDataIni-dDataBase()))
					oSecReceb:PrintLine()
					
					If !(SED->ED_TPCART $ "1/7")
						nTotRecDia += SEF->EF_VALOR
						nTotRecGer += SEF->EF_VALOR
					Else
						nTotPagDia += SEF->EF_VALOR
						nTotPagGer += SEF->EF_VALOR
					EndIf
					SEF->(dbSkip())
				EndDo
				oSecReceb:Finish()
			EndIf
		Next
	EndIf

	If cMVPAR02 $ "145"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa as previsoes de receitas     |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SEP")
		DbSetOrder(3)
		If DbSeek(xFilial("SEP")+DTOS(dDataIni))
			oSecReceb:Init()			
			While ( !EoF() .And. SEP->EP_FILIAL == xFilial("SEP") .And. SEP->EP_PROXFLX == dDataIni )    //MV_PAR03
				nMoeda := Max(Val(SEP->EP_MOEDA),1)
				If MV_PAR06 == 2
					If nMoeda != MV_PAR05
						dbSkip()
						Loop
					EndIf
				EndIf
				
				If SEP->EP_BANCO < MV_PAR11 .Or.; 
				   SEP->EP_BANCO > MV_PAR12
					DbSkip()
					Loop
				EndIf
	
				If SEP->EP_AGENCIA < MV_PAR13 .Or.; 
				   SEP->EP_AGENCIA > MV_PAR14
					DbSkip()
					Loop
				EndIf
	
				If SEP->EP_CONTA < MV_PAR15 .Or.; 
				   SEP->EP_CONTA > MV_PAR16
					DbSkip()
					Loop
				EndIf
				
				If SEP->EP_TPCART == '1' .And. SEP->EP_NPAGFLX > 0
					If mv_par07 == 1
						nTotDisp += xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
					Else
						nTotDisp += xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
					EndIf
		
					oSecReceb:Cell("dData"      ):SetValue(DTOC(EP_PROXFLX))
					oSecReceb:Cell("cDescri"    ):SetValue("Trans prog - "+AllTrim(left(EP_DESCRI,25)))
					If mv_par07 == 1
						
						oSecReceb:Cell("nPagar"     ):SetValue()
						oSecReceb:Cell("nReceb"     ):SetValue(xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase()))
						oSecReceb:Cell("nTotalDisp" ):SetValue(nTotDisp)
						nTotRecDia += xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
						nTotRecGer += xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
					Else
						oSecReceb:Cell("dData"      ):SetValue(dDataParc)
						oSecReceb:Cell("nPagar"     ):SetValue()
						oSecReceb:Cell("nReceb"     ):SetValue(xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX))
						oSecReceb:Cell("nTotalDisp" ):SetValue(nTotDisp)
						nTotRecDia += xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
						nTotRecGer += xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
					EndIf
					oSecReceb:Cell("nDias"      ):SetValue(SPACE(5) + Str(dDataIni-dDataBase()))
					oSecReceb:PrintLine()

					// obtem a posicao atual
					nRecno := SEP->(recno())
					
					//obtem a proxima posicao, caso nao seja fim de arquivo
					SEP->(dbSkip())
					If ! SEP->(EoF())
						nGoto := SEP->(Recno())
					Endif
					
					// retorna a posicao atual
					SEP->(dbGoto(nRecno))

					//Atualiza a data de controle do fluxo
					RecLock("SEP",.F.)
					SEP->EP_NPAGFLX		:= SEP->EP_NPAGFLX - 1
					SEP->EP_PROXFLX		:= SEPProxData(SEP->EP_PROXFLX,SEP->EP_FREQUEN,SEP->EP_PROXDAT)
					MsUnlock()
					
				EndIf           
			
				If nGoto > 0
					// retorna a posicao atual
					SEP->(dbGoto(nGoto))
				Else
					SEP->(dbSkip())
				Endif    
				nGoto := 0
		
			End
			oSecReceb:Finish()
		EndIf 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa as previsoes de pagamentos    |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SEP")
		DbSetOrder(3)
		If DbSeek(xFilial("SEP")+DTOS(dDataIni))
		    oSecPag:Init()
			While ( !EoF() .And. SEP->EP_FILIAL == xFilial("SEP") .And. SEP->EP_PROXFLX == dDataIni )
				nMoeda := Max(Val(SEP->EP_MOEDA),1)
				IF MV_PAR06 == 2
					If nMoeda != MV_PAR05
						dbSkip()
						Loop
					EndIf
				EndIf
				
				If SEP->EP_BANCO < MV_PAR11 .Or.; 
				   SEP->EP_BANCO > MV_PAR12
					DbSkip()
					Loop
				EndIf
	
				If SEP->EP_AGENCIA < MV_PAR13 .Or.; 
				   SEP->EP_AGENCIA > MV_PAR14
					DbSkip()
					Loop
				EndIf
	
				If SEP->EP_CONTA < MV_PAR15 .Or.; 
				   SEP->EP_CONTA > MV_PAR16
					DbSkip()
					Loop
				EndIf
				
				If SEP->EP_TPCART == '2' .And. SEP->EP_NPAGFLX > 0
					If mv_par07 == 1
						nTotDisp -= xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
					Else
						nTotDisp -= xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
					EndIf
		
					oSecPag:Cell("dData"      ):SetValue(DTOC(EP_PROXFLX))
					oSecPag:Cell("cDescri"      ):SetValue(AllTrim(left(EP_DESCRI,25)))
					If mv_par07 == 1
						oSecPag:Cell("nPagar"     ):SetValue(xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase()))
						oSecPag:Cell("nReceb"     ):SetValue()
						oSecPag:Cell("nTotalDisp" ):SetValue(nTotDisp)
						nTotPagDia += xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
						nTotPagGer += xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
					Else
						oSecPag:Cell("nPagar"     ):SetValue(xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX))
						oSecPag:Cell("nReceb"     ):SetValue()
						oSecPag:Cell("nTotalDisp" ):SetValue(nTotDisp)
						nTotPagDia += xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
						nTotPagGer += xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
					EndIf   
					oSecPag:Cell("nDias"      ):SetValue(SPACE(5) + Str(dDataIni-dDataBase()))
					oSecPag:Printline()
					// obtem a posicao atual
					nRecno := SEP->(recno())
					
					//obtem a proxima posicao, caso nao seja fim de arquivo
					SEP->(dbSkip())            
					If ! SEP->(eof())       
						nGoto := SEP->(recno())
					Endif
					
					// retorna a posicao atual
					SEP->(dbGoto(nRecno))
					
					//Atualiza a data de controle do fluxo
					RecLock("SEP",.F.)
						SEP->EP_NPAGFLX		:= SEP->EP_NPAGFLX - 1
						SEP->EP_PROXFLX		:= SEPProxData(SEP->EP_PROXFLX,SEP->EP_FREQUEN,SEP->EP_PROXDAT)
					MsUnlock() 
					
				EndIf           
			
				If nGoto > 0
					// retorna a posicao atual
					SEP->(dbGoto(nGoto))
				Else
					SEP->(dbSkip())
				Endif    
				nGoto := 0
			EndDo
			oSecPag:Finish()
		EndIf
	EndIf
	
	nValAux := 0
	oSecPag:Init()
	DbSelectArea('SE2')
	DbSetOrder(4)
	If dDataIni == MV_PAR03 .And. cMVPAR02 $ "12"
		ApplyFilter("E2_FILIAL == '" + xFilial('SE2') + "' .And. E2_SALDO > 0 .And. DtoS(E2_VENCREA) >= '"+ DtoS(dDtVenc)+ "' .And. DtoS(E2_VENCREA) <= '"+ DtoS(dDataIni)+ "' .And. E2_FLUXO <> '2'")
	Else
		ApplyFilter("E2_FILIAL == '" + xFilial('SE2') + "' .And. E2_SALDO > 0 .And. DtoS(E2_VENCREA) == '"+ DtoS(dDataIni)+ "' .And. E2_FLUXO <> '2'")
	EndIf
	
	While SE2->(!Eof()) .And. SE2->E2_FILIAL == xFilial("SE2") .And. cMVPAR02 $ "1235"//MV_PAR03
		
		If MV_PAR02 == 2 .And. SE2->E2_VENCREA >= dDatabase()
			DbSkip()
			Loop
		ElseIf cMVPAR02 $ "345" .And. SE2->E2_VENCREA < dDatabase()
			DbSkip()
			Loop
		EndIf
		
		If SE2->E2_BANCO < MV_PAR11 .Or.; 
		   SE2->E2_BANCO > MV_PAR12
				DbSkip()
				Loop
			EndIf

		If SE2->E2_AGENCIA < MV_PAR13 .Or.; 
		   SE2->E2_AGENCIA > MV_PAR14
				DbSkip()
				Loop
			EndIf

		If SE2->E2_CONTA < MV_PAR15 .Or.; 
		   SE2->E2_CONTA > MV_PAR16
				DbSkip()
				Loop
			EndIf
			
			If E2_FLUXO == "2"
				dbSkip()
				Loop
			EndIf
			
			If E2_SALDO == 0
				dbSkip()
				Loop
			EndIf
			
			nMoeda := Max(Val(SE2->E2_MOEDA),1)
			IF MV_PAR06 == 2
				If nMoeda != MV_PAR05
					dbSkip()
					Loop
				EndIf
			EndIf

			If mv_par07 == 1
				nValAux := xMoeda(E2_SALDO,nMoeda,MV_PAR05,dDataBase())
			Else
				nValAux := xMoeda(E2_SALDO,nMoeda,MV_PAR05,E2_VENCREA)
			EndIf                  
			
			If AllTrim(SE2->E2_TIPO) $ "A|B|C|M|N|O|P"
				nValAux := nValAux * (-1)
			EndIf
		
		If SE2->E2_VENCREA < dDataIni
			nPagVenc += nValAux
			oSecPag:Cell("dData"       ):SetValue(DTOC(dDataIni))
		Else
			nTotDisp -= nValAux
			oSecPag:Cell("dData"       ):SetValue(DTOC(E2_VENCREA))
		EndIf
			oSecPag:Cell("cDescri"     ):SetValue(AllTrim(left(E2_DESCRI,25)))
			oSecPag:Cell("nPagar"      ):SetValue(nValAux)
			oSecPag:Cell("nReceb"      ):SetValue()
			oSecPag:Cell("nTotalDisp" ):SetValue(nTotDisp)
		If SE2->E2_VENCREA < dDataIni
			oSecPag:Cell("nDias"       ):SetValue(SPACE(5) + Str(dDataIni-SE2->E2_VENCREA))
		Else
			oSecPag:Cell("nDias"       ):SetValue(SPACE(5) + Str(SE2->E2_VENCREA-dDataBase()))
		EndIf
			oSecPag:PrintLine()
			
		If MV_PAR10 == 2
				oSec31:Init()
				oSec31:Cell("cNum"      ):SetValue(SE2->E2_NUM)
				oSec31:Cell("cParcela"  ):SetValue(SE2->E2_PARCELA)
				oSec31:Cell("cPessoa"   ):SetValue(Alltrim(SE2->E2_PESSOA))
				oSec31:Cell("cNome"     ):SetValue(Left(Alltrim(POSICIONE("SA1",1,SE2->E2_PESSOA,"A1_NOME")),30))
				oSec31:PrintLine()			
				//oSec31:Finish()
			Endif
			
			nTotPagDia += nValAux
			nTotPagGer += nValAux

			dbSkip()
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ "Total do Dia                |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSecPag:Finish()
	If nRecVenc <> 0 .Or. nPagVenc <> 0
		oSec32:Init()
		//Suprime o total
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec32:lEnabled:=.F.
		EndIf
		oSec32:Cell("cTotDia"    ):SetValue()
		oSec32:Cell("nTotPagar"  ):SetValue(nPagVenc)
		oSec32:Cell("nTotReceb"  ):SetValue(nRecVenc)
		oSec32:Cell("nTotalDisp" ):SetValue(nTotDisp)
		oSec32:PrintLine()
		oSec32:Finish()
		nRecVenc := 0
		nPagVenc := 0
	EndIf
	
	If nTotPagDia <> 0 .Or. nTotRecDia <> 0		
		oSec32:Init()
		//Suprime o total
		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec32:lEnabled:=.F.
		EndIf
		oSec32:Cell("cTotDia"    ):SetValue()
		oSec32:Cell("nTotPagar"  ):SetValue(nTotPagDia)
		oSec32:Cell("nTotReceb"  ):SetValue(nTotRecDia)
		oSec32:Cell("nTotalDisp" ):SetValue(nTotDisp)
		oSec32:PrintLine()
		oSec32:Finish()
	EndIf
	dDataini++	
EndDo

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Apura os pedidos de compras                                                                                  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
If (MV_PAR09 == 1 .Or. MV_PAR09 == 2) .And. cMVPAR02 $ "135"
	aTotDatas := ProcPedCom(aVenc,aTotDatas)
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Descarrega os acumulados no relatorio                                                                        ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( aTotDatas )
	
		oReport:PrintText("PEDIDO DE COMPRAS (PREV.) ") 
		oReport:ThinLine()
	
		oSecPag:Init()
		For nLoop := 1 to Len( aTotDatas ) 
	
			dDataParc := aTotDatas[ nLoop, 1 ]
			nValParc  := aTotDatas[ nLoop, 2 ] 
	
			nTotPagGer	+= nValParc
			nTotDisp	-= nValParc
			
			oSecPag:Cell("dData"      ):SetValue(dDataParc)
			oSecPag:Cell("nPagar"     ):SetValue(nValParc)
			oSecPag:Cell("nReceb"     ):SetValue()
			oSecPag:Cell("nTotalDisp" ):SetValue(nTotDisp)
			oSecPag:Cell("nDias"      ):SetValue(SPACE(5) + Str(Iif(dDataBase() - dDataParc < 0, dDataParc - dDataBase(), dDataBase() - dDataParc)))
			oSecPag:Printline()
	
		Next nLoop
		oSecPag:Finish()
		oSecPag:Init()
		oReport:PrtLeft(STR0006)// "TOTAL DISPONIVEL"
		oSecPag:Cell("nTotalDisp" ):SetValue(nTotDisp)
		oSecPag:Cell("dData"  ):SetValue()
		oSecPag:Cell("nPagar" ):SetValue()
		oSecPag:PrintLine()
		oSecPag:Finish()
	EndIf
EndIf

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Apura os pedidos de vendas                                                                                   ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (MV_PAR09 == 1 .Or. MV_PAR09 == 3) .And. cMVPAR02 $ "135"
	aTotDatas := ProcPedVen(aVenc,aTotDatas)
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Descarrega os acumulados no fluxo                                                                            ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( aTotDatas )
		oReport:PrintText("PEDIDO DE VENDAS (PREV.) ") 
		oReport:ThinLine()
	
		oSecReceb:Init()
		For nLoop := 1 to Len( aTotDatas ) 
	
			dDataParc := aTotDatas[ nLoop, 1 ]
			nValParc  := aTotDatas[ nLoop, 2 ]
	
			nTotRecGer	+= nValParc	 
			nTotDisp	+= nValParc
					
			oSecReceb:Cell("dData"      ):SetValue(dDataParc)
			oSecReceb:Cell("nPagar"     ):SetValue()
			oSecReceb:Cell("cDescri", "Ped Ven "+aTotDatas[ nLoop, 3 ])
			oSecReceb:Cell("nReceb"     ):SetValue(nValParc)
			oSecReceb:Cell("nTotalDisp" ):SetValue(nTotDisp)
			oSecReceb:Cell("nDias"      ):SetValue(SPACE(5) + Str(Iif(dDataBase() - dDataParc < 0, dDataParc - dDataBase(), dDataBase() - dDataParc)))
			oSecReceb:Printline()
		Next nLoop
		
		oSecReceb:Finish()
		oSecReceb:Init()
		oReport:PrtLeft(STR0006)//" TOTAL DISPONIVEL   "
		oSecReceb:Cell("nTotalDisp" ):SetValue(nTotDisp)
		oSecReceb:Cell("dData"       ):SetValue()
		oSecReceb:Cell("nReceb"      ):SetValue()
		//oSecReceb:Cell("cDescri", "")
		oSecReceb:PrintLine()
		oSecReceb:Finish()
	EndIf
EndIf


oReport:ThinLine()
oSec33:Init()
//Suprime o total
If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
	oSec33:lEnabled:=.F.
EndIf
oSec33:Cell("cTotDia"   ):SetValue()
oSec33:Cell("nTotPagar" ):SetValue(nTotPagGer)
oSec33:Cell("nTotReceb" ):SetValue(nTotRecGer)
oSec33:Cell("nTotalDisp"):SetValue(nTotDisp)
oSec33:PrintLine()
oSec33:Finish()
oReport:ThinLine()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C020IMP  ³ Autor ³ Edson Maricate        ³ Data ³21.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de fluxo de Caixa                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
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
Function C020IMP()
Local nI			 := 0
Local nx			 := 0
Local nTotRecDia	 := 0
Local nTotPagDia	 := 0
Local nTotRecGer	 := 0
Local nLin   		 := 80
Local dDataIni	 := MV_PAR03
Local dVencRea	 := CTOD("  /  /  ")
Local nMoeda		 := 1
Local oSetPrint	 := GetObjPrinter()
Local nGoto		 := 0
Local nRecno		 := 0
Local aSEC			 := {}
Local aTotDatas	 := {} 
Local aRecCNAB	 := {}
Local nValAux		 := 0
Local aVenc		 := {}
Local cCabec		 := "     Docum.     Pc  Codigo - Razão Social"
Local nLoop		 := 0
Local cMVPAR02    := Alltrim(Str(MV_PAR02))
Local dDtVenc
Local cFiltro		 := 	" SA6->A6_FILIAL      =='" + xFilial("SA6") + "'" +;	
						".And.SA6->A6_BANCO   >='" + MV_PAR11 + "'" +;
						".And.SA6->A6_BANCO   <='" + MV_PAR12 + "'" +;
						".And.SA6->A6_AGENCIA >='" + MV_PAR13 + "'" +;
						".And.SA6->A6_AGENCIA <='" + MV_PAR14 + "'" +;
						".And.SA6->A6_CONTA   >='" + MV_PAR15 + "'" +;
						".And.SA6->A6_CONTA   <='" + MV_PAR16 + "'"
Local nRecVenc	 := 0
Local nPagVenc	 := 0

SA6->( DbSetOrder( 1 ) )
SA6->( dbSetFilter({|| &cFiltro },cFiltro)  ) 
SA6->( dbGoTop() )

Private nTotDisp		:= 0
Private nTotPagGer	:= 0
Private dDataParc 

dbSelectArea("SEP")
dbSeek(xFilial("SEP"))
While ( !EoF() .And. SEP->EP_FILIAL == xFilial("SEP") )
	RecLock('SEP',.F.)
	SEP->EP_PROXFLX	:= SEP->EP_PROXDAT
	SEP->EP_NPAGFLX	:= SEP->EP_NUMPAG
	MsUnlock()
	dbSkip()
End

oSetPrint:SendPrtInfo()

If nLin > 60 
	If MV_PAR10 == 2
		nLin := Cabec(,STR0004,cCabec,"SM1C020")+1  
	Else
		nLin := Cabec(,STR0004,"","SM1C020")+1
	Endif
EndIf

@ nLin, 002 PSay STR0005 +DTOC(dDataBase()) //" DISPONIBILIDADES ATUAIS "
nLin++
@ nLin, 002 PSay __PrtThinLine()
nLin++

nDisp := 0
dbSelectArea("SA6")
dbSeek(xFilial("SA6"))
While  SA6->(!Eof())

	If cPaisLoc != "BRA"
		nMoeda := Max(Val(SA6->A6_MOEDA),1)
		IF MV_PAR06 == 2
			If nMoeda != MV_PAR05
				dbSkip()
				Loop
			EndIf
		EndIf
	Endif

	If SA6->A6_FLUXO $ ' 1'		// Sim ou branco
		If nLin > 60  
			If MV_PAR10 == 2
				nLin := Cabec(,STR0004,cCabec,"SM1C020")+1  
			Else
				nLin := Cabec(,STR0004,"","SM1C020")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
			Endif
		EndIf

		nSaldo := SmSldBanco(SA6->A6_BANCO,SA6->A6_AGENCIA,SA6->A6_CONTA,dDataBase())
		nSaldo := xMoeda(nSaldo,nMoeda,MV_PAR05,dDataBase())
		@ nLin, 003 PSay SA6->A6_NOME+' '+SA6->A6_BANCO+'-'+SA6->A6_AGENCIA+'/'+SA6->A6_CONTA
		@ nLin, 052 PSay "                "
		@ nLin, 088 PSay Transform(nSaldo,"@E 9,999,999,999.99")
		nLin++
		nTotDisp += nSaldo
	EndIf
	dbSelectArea('SA6')
	dbSkip()
EndDo

@ nLin, 002 PSay __PrtThinLine()
nLin ++
@ nLin, 002 PSAy STR0006 //" TOTAL DISPONIVEL                                               "
@ nLin, 070 PSay "                "
@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99") 

nLin += 2
//@ nLin, 002 PSay " DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
//nLin++
//@ nLin, 002 PSay __PrtThinLine()
//nLin++

If MV_PAR17 == 1 .And. MV_PAR02 == 2
	dDtVenc := dDataIni - 30
	MV_PAR17 := 2
ElseIf MV_PAR17 == 2
	dDtVenc := dDataIni - 30
ElseIf MV_PAR17 == 3
	dDtVenc := dDataIni - 60
ElseIf MV_PAR17 == 4
	dDtVenc := dDataIni - 90
Else
	dDtVenc := dDataIni
EndIf

dbSelectArea("SE1")
dbSetOrder(4)
dbSelectArea("SE2")
dbSetOrder(4)

While dDataIni <= MV_PAR04
	nTotRecDia	:= 0
	nTotPagDia	:= 0
	
	dbSelectArea("SE1")

	If dDataIni == MV_PAR03 .And. cMVPAR02 $ "12"
		ApplyFilter("E1_FILIAL == '" + xFilial('SE1') + "' .And. E1_SALDO > 0 .And. DtoS(E1_VENCREA) >= '"+ DtoS(dDtVenc)+ "' .And. DtoS(E1_VENCREA) <= '"+ DtoS(dDataIni)+ "' .And. E1_FLUXO <> '2'")
	Else
		ApplyFilter("E1_FILIAL == '" + xFilial('SE1') + "' .And. E1_SALDO > 0 .And. DtoS(E1_VENCREA) == '"+ DtoS(dDataIni)+ "' .And. E1_FLUXO <> '2'")
	EndIf	
		
	While (!Eof()) .And. cMVPAR02 $ "1235"
	
		If MV_PAR02 == 2 .And. SE1->E1_VENCREA >= dDatabase()
			DbSkip()
			Loop
		ElseIf cMVPAR02 $ "345" .And. SE1->E1_VENCREA < dDatabase()
			DbSkip()
			Loop
		EndIf
		
		If SE1->E1_BANCO < MV_PAR11 .Or.; 
		   SE1->E1_BANCO > MV_PAR12
			DbSkip()
			Loop
		EndIf

		If SE1->E1_AGENCIA < MV_PAR13 .Or.; 
		   SE1->E1_AGENCIA > MV_PAR14
			DbSkip()
			Loop
		EndIf

		If SE1->E1_CONTA < MV_PAR15 .Or.; 
		   SE1->E1_CONTA > MV_PAR16
			DbSkip()
			Loop
		EndIf
	
		If E1_FLUXO == "2"
			dbSkip()
			Loop
		EndIf
		
		If E1_SALDO == 0
			dbSkip()
			Loop
		EndIf
		
		//Não apresenta títulos que foram transferidos para cob. descontada
		If E1_STATUS=="B"
			DbSkip()
			Loop
		EndIf
		
		nMoeda := Max(Val(SE1->E1_MOEDA),1)
		IF MV_PAR06 == 2
			If nMoeda != MV_PAR05
				dbSkip()
				Loop
			EndIf
		EndIf

		If SE1->E1_CNAB == "1"
			dVencRea := DataValida(E1_VENCREA+1,"1")
		Else
			dVencRea := E1_VENCREA
		EndIf

		If mv_par07 == 1  
			nValAux	:= xMoeda(E1_SALDO,nMoeda,MV_PAR05,dDataBase())
		Else                   
			nValAux	:= xMoeda(E1_SALDO,nMoeda,MV_PAR05,dVencRea)
		EndIf
		                                                     
		If AllTrim(SE1->E1_TIPO) $ "A|B|C|M|N|O|P"
			nValAux := nValAux * (-1)
		EndIf

		If SE1->E1_VENCREA < dDataBase()
			nRecVenc += nValAux
			nLin++
			If nLin > 60 
				If MV_PAR10 == 2
					nLin := Cabec(,STR0004,cCabec,"SM1C020")+1  
				Else
					nLin := Cabec(,STR0004,"","SM1C020")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
				Endif
			EndIf

			@ nLin, 002 PSay DTOC(dVencRea)+" "+AllTrim(left(E1_DESCRI,25))			
			@ nlin, 070 PSay Transform(nValAux,"@E 9,999,999,999.99")
			@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99")
			@ nLin, 104 PSay dDataIni-SE1->E1_VENCREA
			
			If MV_PAR10 == 2
				nLin++
				@ nLin, 005 PSay E1_NUM + "  " + E1_PARCELA + "  " +;
								 Alltrim(E1_PESSOA) + " - " + Left(Alltrim(POSICIONE("SA1",1,SE1->E1_PESSOA,"A1_NOME")),30)
			Endif

			nTotRecDia += nValAux
			nTotRecGer += nValAux
		ElseIf SE1->E1_CNAB == "1"
			If SE1->E1_VENCREA == dDataIni-1
				aAdd(	aRecCNAB,	{	dDataIni,;
										AllTrim(left(E1_DESCRI,25)),;
										nValAux,;
										SE1->E1_NUM,;
										SE1->E1_PARCELA,;
										Alltrim(SE1->E1_PESSOA),;
										Left(Alltrim(POSICIONE("SA1",1,SE1->E1_PESSOA,"A1_NOME")),30);
									})
			EndIf
			
			If Len(aRecCNAB) > 0 .And. (aRecCNAB[1][1] == dDataIni .Or. aRecCNAB[1][1] == dDataIni-1)   
	
				For nI := 1 to Len(aRecCNAB)
					If aRecCNAB[nI][1] == dDataIni .Or. aRecCNAB[nI][1] == dDataIni-1 
						nTotDisp += aRecCNAB[nI][3]				
			
						nLin++
						If nLin > 60 
							If MV_PAR10 == 2
								nLin := Cabec(,STR0004,cCabec,"SM1C020")+1  
							Else
								nLin := Cabec(,STR0004,"","SM1C020")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
							Endif
						EndIf
		
						@ nLin, 002 PSay DTOC(aRecCNAB[nI][1])+" "+aRecCNAB[nI][2]			
						@ nlin, 070 PSay Transform(aRecCNAB[nI][3],"@E 9,999,999,999.99")
						@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99")
						
						If MV_PAR10 == 2
							nLin++
							@ nLin, 005 PSay aRecCNAB[nI][4] + "  " + aRecCNAB[nI][5] + "  " +;
											 Alltrim(aRecCNAB[nI][6]) + " - " + aRecCNAB[nI][7]
						Endif
			
						nTotRecDia += aRecCNAB[nI][3]
						nTotRecGer += aRecCNAB[nI][3]
					Endif
				Next nI
				
				aRecCNAB := {}
			
			EndIf
			
		ElseIf SE1->E1_VENCREA == dDataIni
			nTotDisp += nValAux

			nLin++
			If nLin > 60 
				If MV_PAR10 == 2
					nLin := Cabec(,STR0004,cCabec,"SM1C020")+1  
				Else
					nLin := Cabec(,STR0004,"","SM1C020")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
				Endif
			EndIf

			@ nLin, 002 PSay DTOC(dVencRea)+" "+AllTrim(left(E1_DESCRI,25))			
			@ nlin, 070 PSay Transform(nValAux,"@E 9,999,999,999.99")
			@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99")
			@ nLin, 104 PSay dDataIni-dDataBase()
			
			If MV_PAR10 == 2
				nLin++
				@ nLin, 005 PSay E1_NUM + "  " + E1_PARCELA + "  " +;
								 Alltrim(E1_PESSOA) + " - " + Left(Alltrim(POSICIONE("SA1",1,SE1->E1_PESSOA,"A1_NOME")),30)
			Endif

			nTotRecDia += nValAux
			nTotRecGer += nValAux
		EndIf

		dbSkip()
	End
		
	DbClearFilter()

	If MV_PAR08 == 1 
		// Processa os orçamentos
		aSEC := {}
		While ( SEC->(!EoF()) .And. SEC->EC_FILIAL == xFilial("SEC") )
			If SEC->EC_INICIO == dDataINI .And. SEC->EC_INICIO >= MV_PAR03

				aAdd(aSEC,SEC->EC_CODIGO+SEC->EC_ITEM)
					
			EndIf
			SEC->(dbSkip())
		End

		For nx := 1 to Len(aSEC)
			dbSelectArea("SEF")
			If dbSeek(xFilial("SEF")+aSec[nx]+Str(MV_PAR05,1,0))
				While  (!EoF() .And. SEF->EF_FILIAL == xFilial("SEF") .And. ;
				        aSec[nx]+Str(MV_PAR05,1,0) == SEF->EF_CODIGO+SEF->EF_ITEM+SEF->EF_MOEDA )
				    
				    dbSelectArea("SED")    
					dbSetOrder(1)
					dbSeek(xFilial("SEF")+SEF->EF_CODCAT)
					If !(SED->ED_TPCART $ "1/7")
						nTotDisp +=	SEF->EF_VALOR
					Else
						nTotDisp -=	SEF->EF_VALOR
					EndIf
					nLin++
					
					If nLin > 60  
						If MV_PAR10 == 2
							nLin := Cabec(,STR0004,cCabec,"SM1C020")+1  
						Else
							nLin := Cabec(,STR0004,"","SM1C020")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
						Endif
					EndIf
					
					@ nLin, 002 PSay DTOC(dDataIni)+" "+AllTrim(left("ORC:"+SED->ED_DESCRI,25))
					If !(SED->ED_TPCART $ "1/7")
						@ nLin, 070 PSay Transform(SEF->EF_VALOR,"@E 9,999,999,999.99")
					Else
						@ nLin, 053 PSay Transform(SEF->EF_VALOR,"@E 9,999,999,999.99")
					EndIf
					@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99")
					@ nLin, 104 PSay dDataIni-dDataBase()

					If !(SED->ED_TPCART $ "1/7")
						nTotRecDia += SEF->EF_VALOR
						nTotRecGer += SEF->EF_VALOR
					Else
						nTotPagDia += SEF->EF_VALOR
						nTotPagGer += SEF->EF_VALOR
					EndIf
					SEF->(dbSkip())
				End			
			EndIf
		Next
	EndIf
	
	If cMVPAR02 $ "145"
		// Processa as previsoes de receitas
		dbSelectArea('SEP')
		dbSetOrder(3)
		If dbSeek(xFilial("SEP")+DTOS(dDataIni))          //MV_PAR03))
			While ( !EoF() .And. SEP->EP_FILIAL == xFilial("SEP") .And. SEP->EP_PROXFLX == dDataIni )    //MV_PAR03
				nMoeda := Max(Val(SEP->EP_MOEDA),1)
				IF MV_PAR06 == 2
					If nMoeda != MV_PAR05
						dbSkip()
						Loop
					EndIf
				EndIf

				If SEP->EP_BANCO < MV_PAR11 .Or.; 
				   SEP->EP_BANCO > MV_PAR12
					DbSkip()
					Loop
				EndIf
	
				If SEP->EP_AGENCIA < MV_PAR13 .Or.; 
				   SEP->EP_AGENCIA > MV_PAR14
					DbSkip()
					Loop
				EndIf
	
				If SEP->EP_CONTA < MV_PAR15 .Or.; 
				   SEP->EP_CONTA > MV_PAR16
					DbSkip()
					Loop
				EndIf
				
				If SEP->EP_TPCART == '1' .And. SEP->EP_NPAGFLX > 0
					If mv_par07 == 1
						nTotDisp += xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
					Else
						nTotDisp += xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
					EndIf
					nLin++
					If nLin > 60
						If MV_PAR10 == 2
							nLin := Cabec(,STR0004,cCabec,"SM1C020")+1  
						Else
							nLin := Cabec(,STR0004,"","SM1C020")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
						Endif
					EndIf
					@ nLin, 002 PSay DTOC(EP_PROXFLX)+" "+AllTrim(left(EP_DESCRI,25))
					If mv_par07 == 1
						@ nLin, 070 PSay Transform(xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase()),"@E 9,999,999,999.99")
						@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99")
						nTotRecDia += xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
						nTotRecGer += xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
					Else
						@ nLin, 070 PSay Transform(xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX),"@E 9,999,999,999.99")
						@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99")
						nTotRecDia += xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
						nTotRecGer += xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
					EndIf
					@ nLin, 104 PSay dDataIni-dDataBase()
					
					// obtem a posicao atual
					nRecno := SEP->(recno())
					
					//obtem a proxima posicao, caso nao seja fim de arquivo
					SEP->(dbSkip())
					If ! SEP->(EoF())
						nGoto := SEP->(Recno())
					Endif
					
					// retorna a posicao atual
					SEP->(dbGoto(nRecno))

					//Atualiza a data de controle do fluxo
					RecLock("SEP",.F.)
					SEP->EP_NPAGFLX		:= SEP->EP_NPAGFLX - 1
					SEP->EP_PROXFLX		:= SEPProxData(SEP->EP_PROXFLX,SEP->EP_FREQUEN,SEP->EP_PROXDAT)
					MsUnlock()
					
				EndIf           
			
				If nGoto > 0
					// retorna a posicao atual
					SEP->(dbGoto(nGoto))
				Else
					SEP->(dbSkip())
				Endif    
				nGoto := 0
			End
		EndIf
		// Processa as previsoes de pagamentos
		dbSelectArea('SEP')
		dbSetOrder(3)
		If dbSeek(xFilial("SEP")+DTOS(dDataIni))   
			While ( !EoF() .And. SEP->EP_FILIAL == xFilial("SEP") .And. SEP->EP_PROXFLX == dDataIni )
				nMoeda := Max(Val(SEP->EP_MOEDA),1)
				IF MV_PAR06 == 2
					If nMoeda != MV_PAR05
						dbSkip()
						Loop
					EndIf
				EndIf

				If SEP->EP_BANCO < MV_PAR11 .Or.; 
				   SEP->EP_BANCO > MV_PAR12
					DbSkip()
					Loop
				EndIf
	
				If SEP->EP_AGENCIA < MV_PAR13 .Or.; 
				   SEP->EP_AGENCIA > MV_PAR14
					DbSkip()
					Loop
				EndIf
	
				If SEP->EP_CONTA < MV_PAR15 .Or.; 
				   SEP->EP_CONTA > MV_PAR16
					DbSkip()
					Loop
				EndIf
				
				If SEP->EP_TPCART == '2' .And. SEP->EP_NPAGFLX > 0
					If mv_par07 == 1
						nTotDisp -= xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
					Else
						nTotDisp -= xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
					EndIf
					nLin++
					If nLin > 60
						If MV_PAR10 == 2
							nLin := Cabec(,STR0004,cCabec,"SM1C020")+1  
						Else
							nLin := Cabec(,STR0004,"","SM1C020")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
						Endif
					EndIf
					@ nLin, 002 PSay DTOC(EP_PROXFLX)+" "+AllTrim(left(EP_DESCRI,25))
					If mv_par07 == 1
						@ nLin, 053 PSay Transform(xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase()),"@E 9,999,999,999.99")
						@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99")
						nTotPagDia += xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
						nTotPagGer += xMoeda(EP_VALOR,nMoeda,MV_PAR05,dDataBase())
					Else
						@ nLin, 053 PSay Transform(xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX),"@E 9,999,999,999.99")
						@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99")
						nTotPagDia += xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
						nTotPagGer += xMoeda(EP_VALOR,nMoeda,MV_PAR05,SEP->EP_PROXFLX)
					EndIf   
					@ nLin, 104 PSay dDataIni-dDataBase()
					                        
					// obtem a posicao atual
					nRecno := SEP->(recno())
					
					//obtem a proxima posicao, caso nao seja fim de arquivo
					SEP->(dbSkip())            
					If ! SEP->(eof())       
						nGoto := SEP->(recno())
					Endif
					
					// retorna a posicao atual
					SEP->(dbGoto(nRecno))
					
					//Atualiza a data de controle do fluxo
					RecLock("SEP",.F.)
						SEP->EP_NPAGFLX		:= SEP->EP_NPAGFLX - 1
						SEP->EP_PROXFLX		:= SEPProxData(SEP->EP_PROXFLX,SEP->EP_FREQUEN,SEP->EP_PROXDAT)
					MsUnlock() 
					
				EndIf           
			
				If nGoto > 0
					// retorna a posicao atual
					SEP->(dbGoto(nGoto))
				Else
					SEP->(dbSkip())
				Endif    
				nGoto := 0	
			End
		EndIf
	EndIf

	nValAux := 0
	dbSelectArea('SE2')
	DbSetOrder(4)
	If dDataIni == MV_PAR03 .And. cMVPAR02 $ "12"
		ApplyFilter("E2_FILIAL == '" + xFilial('SE2') + "' .And. E2_SALDO > 0 .And. DtoS(E2_VENCREA) >= '"+ DtoS(dDtVenc)+ "' .And. DtoS(E2_VENCREA) <= '"+ DtoS(dDataIni)+ "' .And. E2_FLUXO <> '2'")
	Else
		ApplyFilter("E2_FILIAL == '" + xFilial('SE2') + "' .And. E2_SALDO > 0 .And. DtoS(E2_VENCREA) == '"+ DtoS(dDataIni)+ "' .And. E2_FLUXO <> '2'")
	EndIf
	
	While SE2->(!Eof()) .And. SE2->E2_FILIAL == xFilial("SE2") .And. cMVPAR02 $ "1235"
			
		If MV_PAR02 == 2 .And. SE2->E2_VENCREA >= dDatabase()
			DbSkip()
			Loop
		ElseIf cMVPAR02 $ "345" .And. SE2->E2_VENCREA < dDatabase()
			DbSkip()
			Loop
		EndIf
		
		If SE2->E2_BANCO < MV_PAR11 .Or.; 
		   SE2->E2_BANCO > MV_PAR12
				DbSkip()
				Loop
			EndIf

		If SE2->E2_AGENCIA < MV_PAR13 .Or.; 
		   SE2->E2_AGENCIA > MV_PAR14
				DbSkip()
				Loop
			EndIf

		If SE2->E2_CONTA < MV_PAR15 .Or.; 
		   SE2->E2_CONTA > MV_PAR16
				DbSkip()
				Loop
			EndIf
			
			If E2_FLUXO == "2"
				dbSkip()
				Loop
			EndIf
			
			If E2_SALDO == 0
				dbSkip()
				Loop
			EndIf
			
			nMoeda := Max(Val(SE2->E2_MOEDA),1)
			IF MV_PAR06 == 2
				If nMoeda != MV_PAR05
					dbSkip()
					Loop
				EndIf
			EndIf
			
			If mv_par07 == 1
				nValAux := xMoeda(E2_SALDO,nMoeda,MV_PAR05,dDataBase())
			Else
				nValAux := xMoeda(E2_SALDO,nMoeda,MV_PAR05,E2_VENCREA)
			EndIf                  
			

			If AllTrim(SE2->E2_TIPO) $ "A|B|C|M|N|O|P"
				nValAux := nValAux * (-1)
			EndIf

			nLin++
			If nLin > 60
			If MV_PAR10 == 2
					nLin := Cabec(,STR0004,cCabec,"SM1C020")+1  
				Else
					nLin := Cabec(,STR0004,"","SM1C020")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
				Endif
			EndIf

		If SE2->E2_VENCREA < dDataIni
			nPagVenc -= nValAux
			@ nLin, 002 PSay DTOC(dDataIni)+" "+AllTrim(left(E2_DESCRI,25))
		Else
			nTotDisp -= nValAux
			@ nLin, 002 PSay DTOC(E2_VENCREA)+" "+AllTrim(left(E2_DESCRI,25))
		EndIf
			@ nLin, 053 PSay Transform(nValAux,"@E 9,999,999,999.99")
			@ nLin, 070 PSay "                "
			@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99")
		If SE2->E2_VENCREA < dDataIni
			@ nLin, 104 PSay dDataIni-SE2->E2_VENCREA
		Else
			@ nLin, 104 PSay dDataIni-dDataBase()
		EndIf
		If MV_PAR10 == 2
				nLin++
				@ nLin, 005 PSay E2_NUM + "  " + E2_PARCELA + "  " +;
								 Alltrim(E2_PESSOA) + " - " + Left(Alltrim(POSICIONE("SA1",1,SE2->E2_PESSOA,"A1_NOME")),30)
			Endif
			
			nTotPagDia += nValAux
			nTotPagGer += nValAux

			dbSkip()
	EndDo
	
	If nPagVenc <> 0 .Or. nRecVenc <> 0
		nLin++
		@ nLin,002 PSay STR0007 //"TOTAL DO DIA                            "
		@ nlin,053 PSay Transform(nPagVenc,"@E 9,999,999,999.99")
		@ nLin,070 PSay Transform(nRecVenc,"@E 9,999,999,999.99")
		@ nLin,087 Psay Transform(nTotDisp,"@E 9,999,999,999.99") 
		nLin++
		nRecVenc := 0
		nPagVenc := 0
	ElseIf nTotPagDia <> 0 .Or. nTotRecDia <> 0
		nLin++
		@ nLin,002 PSay STR0007 //"TOTAL DO DIA                            "
		@ nlin,053 PSay Transform(nTotPagDia,"@E 9,999,999,999.99")
		@ nLin,070 PSay Transform(nTotRecDia,"@E 9,999,999,999.99")
		@ nLin,087 Psay Transform(nTotDisp,"@E 9,999,999,999.99") 
		nLin++
	EndIf
	dDataini++		
EndDo

nLin+= 2

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Apura os pedidos de compras                                                                                  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
If (MV_PAR09 == 1 .Or. MV_PAR09 == 2) .And. cMVPAR02 $ "135"
	aTotDatas := ProcPedCom(aVenc,aTotDatas)
	
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Descarrega os acumulados no relatorio                                                                        ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( aTotDatas )
	      
		@ nLin, 002 PSay " PEDIDO DE COMPRAS (PREV.) "
		nLin++
		@ nLin, 002 PSay __PrtThinLine()
		nLin++	
	
		For nLoop := 1 to Len( aTotDatas ) 
		
			dDataParc := aTotDatas[ nLoop, 1 ]
			nValParc  := aTotDatas[ nLoop, 2 ] 
							
			If nLin > 60  
				If MV_PAR10 == 2
					nLin := Cabec(,STR0004,cCabec,"SM1C020")+1  
				Else
					nLin := Cabec(,STR0004,"","SM1C020")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
				Endif
			EndIf
	
			nTotPagGer	+= nValParc
			nTotDisp	-= nValParc
			
			@ nLin, 002 PSay DTOC(dDataParc)
			@ nLin, 053 PSay Transform(nValParc,"@E 9,999,999,999.99")
			@ nLin, 070 PSay "                "			
			@ nLin, 087 Psay Transform(nTotDisp,"@E 9,999,999,999.99")
			@ nLin, 104 Psay Iif(dDataBase() - dDataParc < 0, dDataParc - dDataBase(), dDataBase() - dDataParc)
			nLin++		
								
		Next nLoop 	
	
	    	@ nLin, 002 PSAy STR0006 //" TOTAL DISPONIVEL                                               "
			@ nLin, 070 PSay "                "
			@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99") 
		nLin += 2		
	EndIf
EndIf

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Apura os pedidos de vendas                                                                                   ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (MV_PAR09 == 1 .Or. MV_PAR09 == 3) .And. cMVPAR02 $ "135"
	aTotDatas := ProcPedVen(aVenc,aTotDatas)

	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Descarrega os acumulados no fluxo                                                                            ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( aTotDatas )
		@ nLin, 002 PSay " PEDIDO DE VENDAS (PREV.) "
		nLin++
		@ nLin, 002 PSay __PrtThinLine()
		nLin++	
	
		For nLoop := 1 to Len( aTotDatas ) 
		
			dDataParc := aTotDatas[ nLoop, 1 ]
			nValParc  := aTotDatas[ nLoop, 2 ]			 
							
			If nLin > 60 
				If MV_PAR10 == 2
					nLin := Cabec(,STR0004,cCabec,"SM1C020")+1  
				Else
					nLin := Cabec(,STR0004,"","SM1C020")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
				Endif
			EndIf
		                  
			nTotRecGer	+= nValParc	 
			nTotDisp	+= nValParc
			
			@ nLin, 002 PSay DTOC(dDataParc)                          
			@ nLin, 070 PSay Transform(nValParc,"@E 9,999,999,999.99")
			@ nLin, 087 Psay Transform(nTotDisp,"@E 9,999,999,999.99")
			@ nLin, 104 Psay Iif(dDataBase() - dDataParc < 0, dDataParc - dDataBase(), dDataBase() - dDataParc)
			nLin++								
		
		Next nLoop 	
	             
	    @ nLin, 002 PSAy STR0006 //" TOTAL DISPONIVEL                                               "
		@ nLin, 070 PSay "                "
		@ nLin, 087 PSay Transform(nTotDisp,"@E 9,999,999,999.99") 
		nLin += 2
	EndIf 	
EndIf

If nLin >= 58
   nLin := Cabec(,STR0004,"","SM1C020")+1 //"Numero Nome //" DATA      DESCRICAO                        A PAGAR     A RECEBER    DISPONIVEL "
EndIf

@ nLin, 002 Psay __PrtFatLine()
nLin++
@ nLin, 002 PSay STR0008 //"TOTAL GERAL                             "
@ nlin, 053 Psay Transform(nTotPagGer,"@E 9,999,999,999.99")
@ nLin, 070 PSay Transform(nTotRecGer,"@E 9,999,999,999.99")
@ nLin, 087 Psay Transform(nTotDisp,"@E 9,999,999,999.99") 
nLin++
@ nLin, 002 Psay __PrtFatLine()

Roda()

dbSelectArea("SE1")
dbSetOrder(1)

dbSelectArea("SE2")
dbSetOrder(1)

dbSelectArea("SEP")
dbSetOrder(1)

SA6->( DbClearFilter() )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Atu020Comb³ Autor ³ Edson Maricate        ³ Data ³21.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Sugere data final, conforme selecao da pergunta 1          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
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
Function Atu020Comb(aPerg)

MV_PAR03 := dDatabase()

Do Case
	Case MV_PAR01 == 1
		MV_PAR04	:= dDataBase() + 7
	case MV_PAR01 == 2
		MV_PAR04	:= dDataBase() + 15	
	Case MV_PAR01 == 3
		MV_PAR04	:= dDataBase() + 30
	Case MV_PAR01 == 4
		MV_PAR04	:= dDataBase() + 60
EndCase


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcPedComºAutor  ³David Moraes        º Data ³    08/03/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apura os pedidos de compras                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcPedCom(nLin,aVenc,aTotDatas)
Local nLoop         := 0
Local lProcessa    := .F.
Local nValParc     := 0

aTotDatas := {}

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Varre a tabela de pedidos                                                                                    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC7")                               
dbSeek(xFilial("SC7"))
While ( !Eof() .And. SC7->C7_FILIAL == xFilial("SC7") )

	nValTot := 0
	aVenc	:= {}
	
	// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	// ³ Varre os itens do pedido                                                                                     ³
	// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dbSelectArea("SC8")	   
	dbSetOrder(1) 	
	dbSeek(xFilial("SC8")+SC7->C7_NUMPED)

	While  ( !EoF() .And. SC8->C8_FILIAL == xFilial("SC8") .And. SC8->C8_NUMPED==SC7->C7_NUMPED )
		
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ Considera apenas os pedidos com quantidade a entregar                                                        ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SC8->C8_QUJE < SC8->C8_QUANT 
		
			lProcessa := .T. 

			// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			// ³ Verifica o item quanto a tes ( duplicata )                                                                   ³
			// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SB1")
			dbSetOrder(1)
			If DbSeek(xFilial("SB1")+ SC8->C8_CODPROD ) // Posiciona Produto
				If ( SF4->( DbSeek(xFilial("SF4")+ SC8->C8_TES ) ) ) .Or. ( !Empty( SB1->B1_TE ) .And. SF4->( DbSeek(xFilial("SF4")+ SB1->B1_TE ) ) )  // Posiciona TES
					lProcessa := ( SF4->F4_DUPLIC == "1" ) 
				EndIf 
			Else
				lProcessa := .F. 					
			EndIf			 								
				
			If lProcessa 	                    
			
				// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				// ³ Data de referencia                                                                                           ³
				// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dDataRef   := If( SC8->C8_DATPRF < dDataBase, dDataBase, DataValida(SC8->C8_DATPRF,"1"))

				nPrcCompra := Iif(!Empty(SC8->C8_BASEDUP),SC8->C8_BASEDUP,SC8->C8_TOTAL)
		
				If nPrcCompra > 0 .And. SC8->C8_QUJE > 0 
					nValTot := (nPrcCompra/SC8->C8_QUANT)*(SC8->C8_QUANT-SC8->C8_QUJE)
				Else
					nValTot := nPrcCompra
				EndIf				                
                  
				// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				// ³ Processa a condicao de pagamento                                                                             ³
				// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aVenc := Condicao(nValTot, SC7->C7_COND,,dDataRef)

				If !Empty( aVenc )
				
					// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					// ³ Varre as parcelas                                                                                            ³
					// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nLoop := 1 To Len(aVenc)        
					
						dDataParc := DataValida( aVenc[ nLoop, 1 ], "1" ) 
					
						If dDataParc <= MV_PAR04 
						
							// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							// ³ Cria os acumulados por data                                                                                  ³
							// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						
							If Empty( nScanDatas := AScan( aTotDatas, { |x| x[1] == dDataParc } ) )
								AAdd( aTotDatas, { dDataParc, aVenc[ nLoop, 2 ] } )
							Else 										
								aTotDatas[ nScanDatas, 2 ] += aVenc[ nLoop, 2 ]
							EndIf								
						
						EndIf 										
					
					Next nLoop  
					
				Endif
				
			EndIf 					
				
		EndIf

		dbSelectArea("SC8")
		dbSkip()
		
	Enddo
		
	dbSelectArea("SC7")
	dbSkip()

EndDo

ASort(aTotDatas,,,{|x,y| x[1]< y[1] })

Return aTotDatas

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M1C020Ped ºAutor  ³David Moraes        º Data ³    08/03/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apura os pedidos de vendas                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcPedVen(aVenc,aTotDatas)
Local nLoop         := 0
Local dDataRef      := CToD( "" ) 
Local dRefCabec     := CToD( "" )
Local nPrcCompra    := 0        
Local nValTot       := 0
Local nValParc      := 0
Local lProcessa     := .T.

aTotDatas := {}
nValParc  := 0

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Ordena por numero de NF                                                                                      ³
// ³ Varre a tabela de pedidos                                                                                    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
DbSelectArea("SC5")
DbSetOrder(4)
DbSeek(xFilial("SC5"))

While ( !Eof() .And. SC5->C5_FILIAL == xFilial("SC5") .And. Dtos(SC5->C5_EMISSAO) <= Dtos(MV_PAR04)/*.And. Empty( SC5->C5_NUMNF)*/ )

		If SC5->C5_STATUS == "2"
		// Não considera pedido encerrado pela função Eliminar Residuo.
		dbSelectArea("SC5")
		dbSkip()
		Loop
	EndIf
	
	If SC5->C5_STATUS == "3"
		// Não considera pedido faturado
		dbSelectArea("SC5")
		dbSkip()
		Loop
	EndIf
	
	If MV_PAR08 == 2
		If C5_STATUS $ "7|8"
	                // Nao considerar Orçamentos
			dbSkip() 
			Loop
		Endif
	Else
		If C5_STATUS == "8"
			// Orçamento Cancelado
			dbSkip() 
			Loop
		Endif
	Endif		
	
	nValTot := 0
	aVenc	:= {}

	If SC5->C5_REVENC == "1"
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ Varre os itens do pedido                                                                                     ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SC6")
		dbSetOrder(1)
		dbSeek(xFilial("SC6")+ SC5->C5_NUM )
		
		dRefCabec := If( SC5->C5_EMISSAO < dDataBase(), dDataBase(), DataValida(SC5->C5_EMISSAO, "1"))
	
		While !SC6->( Eof() ) .And. SC6->C6_NUM==SC5->C5_NUM .And. SC6->C6_FILIAL == xFilial("SC6")
			
			nValTot := 0 	                    
	
			// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			// ³ Considera apenas os pedidos nao totalmente faturados³
			// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SC6->C6_QTDFAT < SC6->C6_QUANT
					
				// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				// ³ Data de referencia                                                                                           ³
				// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dDataRef   := If( SC6->C6_ENTREG < dRefCabec, dRefCabec, DataValida(SC6->C6_ENTREG, "1"))
				
				// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				// ³ Verifica se ja possuia os campos de controle do valor bruto e base de duplicata                              ³
				// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty( SC6->C6_BASEDUP ) .And. Empty( SC6->C6_VALBRUT )
		
					// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					// ³ Verifica o item quanto a tes ( duplicata )                                                                   ³
					// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SF4->( MsSeek(xFilial("SF4")+ SC6->C6_TES ) )  // Posiciona TES
						If SF4->F4_DUPLIC == "1"
							If SC6->C6_QTDFAT == 0
								nValTot := SC6->C6_BASEDUP
							Else
								// Calcula a proporção se tiver faturamento parcial.
								nValTot := SC6->C6_BASEDUP * (1 - (SC6->C6_QTDFAT / SC6->C6_QUANT))
							EndIf
						EndIf 							
					Else
						nValTot := 0 
					EndIf 								
	
				Else 	
					// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					// ³ Obtem diretamente o valor da duplicata                                                                       ³
					// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If SC6->C6_QTDFAT == 0
						nValTot := SC6->C6_BASEDUP
					Else
						// Calcula a proporção se tiver faturamento parcial.
						nValTot := SC6->C6_BASEDUP * (1 - (SC6->C6_QTDFAT / SC6->C6_QUANT))
					EndIf
				EndIf 					                
				
				If !Empty( nValTot )
				                   
					// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					// ³ Processa a condicao de pagamento                                                                             ³
					// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aVenc := Condicao(nValTot, SC5->C5_COND,,dDataRef)
		
					If !Empty( aVenc )
					
						// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						// ³ Varre as parcelas                                                                                            ³
						// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						For nLoop := 1 To Len(aVenc)        
						
							dDataParc := DataValida( aVenc[ nLoop, 1 ], "1" ) 
						
							If dDataParc <= MV_PAR04
							
								// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								// ³ Cria os acumulados por data                                                                                  ³
								// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							
								If Empty( nScanDatas := AScan( aTotDatas, { |x| x[1] == dDataParc } ) )
									AAdd( aTotDatas, { dDataParc, aVenc[ nLoop, 2 ], SC5->C5_NUM } )
								Else 										
									aTotDatas[ nScanDatas, 2 ] += aVenc[ nLoop, 2 ]
								EndIf								
							
							EndIf 										
						
						Next nLoop  
						
					EndIf 					
					
				EndIf 					
		
			EndIf
	
			dbSelectArea("SC6")				
			dbSkip()
			
		Enddo
	Else
		// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		// ³ Pesquisar na tabela SAE os vencimentos e valores das parcelas informadas do pedido de venda                  ³
		// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SEA")
		dbSetOrder(1)
		dbSeek(xFilial("SEA")+ SC5->C5_NUM)
	
		While ( !Eof() .And. SEA->EA_FILIAL == xFilial("SEA") .And. SEA->EA_NUM == SC5->C5_NUM )
			If SEA->EA_VENCREA >= MV_PAR03 .And. SEA->EA_VENCREA <= MV_PAR04
				AAdd( aTotDatas, { SEA->EA_VENCREA, SEA->EA_VALOR, SC5->C5_NUM } )
			EndIf
			dbSkip()
		Enddo
	EndIf
	
	dbSelectArea("SC5")			
	dbSkip()
EndDo 		

ASort(aTotDatas,,,{|x,y| x[1]< y[1] })

Return aTotDatas