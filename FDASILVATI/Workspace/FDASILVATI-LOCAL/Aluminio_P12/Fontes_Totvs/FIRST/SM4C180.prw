#include 'PROTHEUS.CH'
#include 'SM4C180.CH'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…ao    ³ SM4C180  ³ Autor ³Guilherme Spadaccia    ³ Data ³06/11/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡a…o ³ RESUMO FISCAL DO FATURAMENTO                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM4C180()
Local cPerg      := "M4C180"
Local aPerg      := {;
					{cPerg,"01",STR0001,STR0001,STR0001,"mv_ch1","D",8,0,0,"G","","mv_par01","","","","01/01/10"/*dDataBase()-30*/,"","","","","","","","","","","","","","","","","","","","",""},;
					{cPerg,"02",STR0002,STR0002,STR0002,"mv_ch2","D",8,0,0,"G","","mv_par02","","","","01/01/10"/*dDataBase()*/,"","","","","","","","","","","","","","","","","","","","",""},;
					{cPerg,"03",STR0003,STR0003,STR0003,"mv_ch3","C",4,0,0,"G","","mv_par03","","","","    ","","","","","","","","","","","","","","","","","","","","","SFF"},;
					{cPerg,"04",STR0004,STR0004,STR0004,"mv_ch4","C",4,0,0,"G","","mv_par04","","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","SFF"},;
					{cPerg,"05",STR0005,STR0005,STR0005,"mv_ch5","C",2,0,0,"G","","mv_par05","","","","  ","","","","","","","","","","","","","","","","","","","","","SA8"},;
					{cPerg,"06",STR0010,STR0010,STR0010,"mv_ch6","N",1,0,3,"C","","mv_par06",STR0011,STR0011,STR0011,"","",STR0012,STR0012,STR0012,"","",STR0013,STR0013,STR0013,"","","","","","","","","","","",""},;
					{cPerg,"07",STR0032,STR0032,STR0032,"mv_ch7","N",1,0,0,"C","","mv_par07","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""};
					}

CreateSX1(aPerg)

If GetMv("MV_TREPORT", , 2) == 1
	Alert(STR0014)
Else
	Pergunte(cPerg,.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  06/11/12   º±±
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

oReport:= TReport():New("SM4C180",STR0015,cPerg, {|oReport| ReportPrint(oReport)},STR0015,,,,,.F.)//"Nf emitidas por período"
oReport:SetLandscape()  //Define orientação de página do relatório como paisagem
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados das NFs             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSec1:= TRSection():New(oReport,STR0016,{""},,,,,,.T.)
oSec1:SetTotalInLine(.F.)

TRCell():New(oSec1,"cNF"        ,"SF3",STR0017,PesqPict("SF3","F3_NFISCAL") ,9  ,/*lPixel*/, {|| SF3->F3_NFISCAL})
TRCell():New(oSec1,"cSerie"     ,"SF3",STR0018,PesqPict("SF3","F3_SERIE")   ,3  ,/*lPixel*/, {|| SF3->F3_SERIE})
TRCell():New(oSec1,"dEmis"      ,"SF3",STR0019,PesqPict("SF3","F3_EMISSAO") ,8  ,/*lPixel*/, {|| SF3->F3_EMISSAO})
TRCell():New(oSec1,"nVlrCont"   ,"SF3",STR0020,PesqPict("SF3","F3_VALCONT") ,14 ,/*lPixel*/, {|| SF3->F3_VALCONT},"RIGHT",,"RIGHT")
TRCell():New(oSec1,"nBaseICM"   ,"SF3",STR0021,PesqPict("SF3","F3_BASEICM") ,14 ,/*lPixel*/, {|| SF3->F3_BASEICM},"RIGHT",,"RIGHT")
TRCell():New(oSec1,"nValICM"    ,"SF3",STR0022,PesqPict("SF3","F3_VALICM")  ,14 ,/*lPixel*/, {|| SF3->F3_VALICM} ,"RIGHT",,"RIGHT")
TRCell():New(oSec1,"nBaseIPI"   ,"SF3",STR0023,PesqPict("SF3","F3_BASEIPI") ,14 ,/*lPixel*/, {|| SF3->F3_BASEIPI},"RIGHT",,"RIGHT")
TRCell():New(oSec1,"nValIPI"    ,"SF3",STR0024,PesqPict("SF3","F3_VALIPI")  ,14 ,/*lPixel*/, {|| SF3->F3_VALIPI} ,"RIGHT",,"RIGHT")
TRCell():New(oSec1,"nBaseST"    ,"SF3",STR0025,PesqPict("SF3","F3_BASERET") ,14 ,/*lPixel*/, {|| SF3->F3_BASERET},"RIGHT",,"RIGHT")
TRCell():New(oSec1,"nVlrST"     ,"SF3",STR0026,PesqPict("SF3","F3_ICMSRET") ,14 ,/*lPixel*/, {|| SF3->F3_ICMSRET},"RIGHT",,"RIGHT")
TRCell():New(oSec1,"nVlrDesp"   ,"SF3",STR0027,PesqPict("SF3","F3_DESPESA") ,14 ,/*lPixel*/, {|| SF3->F3_DESPESA},"RIGHT",,"RIGHT")
TRCell():New(oSec1,"nVlrDesc"   ,"SF3",STR0028,PesqPict("SF3","F3_VALOBSE") ,14 ,/*lPixel*/, {|| SF3->F3_VALOBSE},"RIGHT",,"RIGHT")
TRCell():New(oSec1,"cCFOP"      ,"SF3",STR0029,PesqPict("SF3","F3_CFO")     ,4  ,/*lPixel*/, {|| SF3->F3_CFO})
TRCell():New(oSec1,"cCodCli"    ,"SF3",STR0030,PesqPict("SF3","F3_CLIEFOR") ,6  ,/*lPixel*/, {|| SF3->F3_CLIEFOR})
TRCell():New(oSec1,"cNomeCli"   ,"SF3",STR0031,PesqPict("SF3","F3_CLIEFOR") ,30 ,/*lPixel*/, {|| Posicione("SA1",1,SF3->F3_CLIEFOR,"A1_NOME")})

TRFunction():New(oSec1:Cell("nVlrCont") ,/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF3","F3_VALCONT"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec1:Cell("nBaseICM") ,/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF3","F3_BASEICM"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec1:Cell("nValICM")  ,/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF3","F3_VALICM") ,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec1:Cell("nBaseIPI") ,/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF3","F3_BASEIPI"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec1:Cell("nValIPI")  ,/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF3","F3_VALIPI") ,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec1:Cell("nBaseST")  ,/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF3","F3_BASERET"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec1:Cell("nVlrST")   ,/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF3","F3_ICMSRET"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec1:Cell("nVlrDesp") ,/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF3","F3_DESPESA"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)
TRFunction():New(oSec1:Cell("nVlrDesc") ,/*cName*/,"SUM",/*oBreak*/,"",PesqPict("SF3","F3_VALOBSE"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,/*oParent*/,)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  06/11/12   º±±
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
Local oSec1      := oReport:Section(1) 

oSec1:Cell("cNomeCli"):SetTitle("")

DbSelectArea("SF3")
DbSetOrder(1)
DbSeek(xFilial("SF3")+DTOS(mv_par01),.T.)

oSec1:Init()

While 	!SF3->( Eof() ) .And. SF3->F3_FILIAL == xFilial("SF3") .And.;
		SF3->F3_ENTRADA >= mv_par01 .And. SF3->F3_ENTRADA <= mv_par02
		
	If !(SF3->F3_CFO >= mv_par03 .And. SF3->F3_CFO <= mv_par04)
		DbSkip()
		Loop
	EndIf
	
	If !Empty(mv_par05)
		If SF3->F3_ESTADO != mv_par05
			DbSkip()
			Loop
		EndIf
	EndIf
	
	If mv_par06 == 1
		If Posicione("SF2",1,SF3->F3_NFISCAL+SF3->F3_SERIE+SF3->F3_CLIEFOR,"F2_STATUS") != "2"
			DbSkip()
			Loop
		EndIf
	ElseIf mv_par06 == 2
		If Posicione("SF2",1,SF3->F3_NFISCAL+SF3->F3_SERIE+SF3->F3_CLIEFOR,"F2_STATUS") == "2"
			DbSkip()
			Loop
		EndIf
	EndIf
	
	If !(Left(SF3->F3_CFO,1) $ "5|6|7")
		DbSkip()
		Loop
	EndIf
	
	If mv_par07 == 1 //Imprime somente registros com TES que gera duplicata
		If VerfDupli(SF3->F3_NFISCAL+SF3->F3_SERIE+F3_CLIEFOR)
			oSec1:PrintLine()
		EndIf
	Else
		oSec1:PrintLine()
	EndIf
	
	DbSelectArea("SF3")
	DbSkip()
	
EndDo

oSec1:Finish()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerfDupli ºAutor  ³Guilherme Spadaccia º Data ³  08/11/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Verifica se existe TES que gera duplicata.                  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerfDupli(cChave)
Local lRet       := .F.

If SD2->( DbSeek(xFilial("SD2")+cChave) )
	While SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA == cChave
		If Posicione("SF4",1,SD2->D2_TES,"F4_DUPLIC") == "1"
			lRet := .T.
		EndIf
		SD2->(DbSkip())
	EndDo
EndIf

Return lRet