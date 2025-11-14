#INCLUDE "SM1C170.CH"
#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C170  ³ Autor ³ Jorge Cury            ³ Data ³14.04.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Lancamentos por Centro de Custo e Cat. Financeira          ³±±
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
Function SM1C170()
Local aPerg   := {}

Private lRpInUse := .F.

AAdd( aPerg, {"M1C170","01",STR0001,STR0001,STR0001,"mv_ch1","D",08,0,0,"G","","MV_PAR01","","","","01/01/07","","","","","","","","","","","","","","","","","","","","",""} )  //"De Data            ?"
AAdd( aPerg, {"M1C170","02",STR0002,STR0002,STR0002,"mv_ch2","D",08,0,0,"G","","MV_PAR02","","","","31/12/08","","","","","","","","","","","","","","","","","","","","",""} )  //"Ate Data           ?"
AAdd( aPerg, {"M1C170","03",STR0003,STR0003,STR0003,"mv_ch3","C",09,0,0,"G","","MV_PAR03","","","","         ","","","","","","","","","","","","","","","","","","","","","CTT"} )  //"De Centro de Custo ?"
AAdd( aPerg, {"M1C170","04",STR0004,STR0004,STR0004,"mv_ch4","C",09,0,0,"G","","MV_PAR04","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CTT"} )  //"Ate Centro de Custo?"
AAdd( aPerg, {"M1C170","05",STR0005,STR0005,STR0005,"mv_ch5","C",10,0,0,"G","","MV_PAR05","","","","          ","","","","","","","","","","","","","","","","","","","","","SED"} )  //"De Cat. Financeira ?"
AAdd( aPerg, {"M1C170","06",STR0006,STR0006,STR0006,"mv_ch6","C",10,0,0,"G","","MV_PAR06","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SED"} )  //"Ate Cat. Financeira?"
AAdd( aPerg, {"M1C170","07",STR0007,STR0007,STR0007,"mv_ch7","N",01,0,0,"C","","MV_PAR07",STR0008,"Analítico","Analítico","","",STR0009,"Sintético","Sintético","","","","","","","","","","","","","","","","",""} )  //"Tipo               ?"###"Analítico"###"Sintético"
AAdd( aPerg, {"M1C170","08",STR0010,STR0010,STR0010,"mv_ch8","N",01,0,0,"C","","MV_PAR08",STR0011,"Por C.Custo","Por C.Custo","","",STR0012,"Por Cat.Fin.","Por Cat.Fin.","","",STR0013,"Ambos","Ambos","","","","","","","","","","","",""} )  //"Ordem              ?"###"Por C.Custo"###"Por Cat.Fin."###"Ambos"
AAdd( aPerg, {"M1C170","09",STR0033,STR0033,STR0033,"mv_ch9","N",01,0,0,"C","","MV_PAR09","Baixas+Mov.Banc","Baixas+Mov.Banc","Baixas+Mov.Banc","","","Titulos","Titulos","Titulos","","","Titulos abertos","Titulos abertos","Titulos abertos","","","","","","","","","","","",""} )
AAdd( aPerg, {"M1C170","10",STR0034,STR0034,STR0034,"mv_ch10","D",08,0,0,"G","","MV_PAR10","","","","01/01/10","","","","","","","","","","","","","","","","","","","","",""} )  //"De Data            ?"
AAdd( aPerg, {"M1C170","11",STR0035,STR0035,STR0035,"mv_ch11","D",08,0,0,"G","","MV_PAR11","","","","31/12/10","","","","","","","","","","","","","","","","","","","","",""} )  //"Ate Data           ?"
AAdd( aPerg, {"M1C170","12",STR0020,STR0020,STR0020,"mv_ch12","N",01,0,0,"C","","MV_PAR12","Nao","Nao","Nao","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""} )  // Detalhar Documentos ?
AAdd( aPerg, {"M1C170","13",STR0036,STR0036,STR0036,"mv_ch13","N",01,0,0,"C","","MV_PAR13","Nao","Nao","Nao","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""} )  // Imp. Mov. Interno ?

CreateSX1(aPerg)

Pergunte("M1C170",.F.) 

lRpInUse := TRepInUse()

PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI

//Carrega variaveis com a definicao default dos tipos de titulos financeiro
CarTpTit()


If FindFunction("TRepInUse") .And. lRpInUse
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M1C170")
	oReport:PrintDialog()
Else 
	SetPrint("SM1C170",STR0014,"M1C170",132,.F.,.T.)    //"Análise de Lançamentos por Centro de Custo"
	SetDefault()		
	RptStatus({|lEnd| C170IMP(@lEnd)},STR0014)  //"Análise de Lançamentos por Centro de Custo"
	EndPrint()
EndIf
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  07/03/12   º±±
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
Local oSection1
Local oSection2

oReport:= TReport():New("SM1C170",STR0014,cPerg, {|oReport| ReportPrint(oReport)},STR0014,,,,,.F.)//"Análise de Lançamentos por Centro de Custo"

oReport:SetPortrait()      //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Lanc C. Custo                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1)
oSection1 := TRSection():New(oReport,STR0014,{""},,,,,,.T.)//"Lanc C. Custo" 
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"cCentCusto1"     ,"",STR0021                     ,/*Picture*/             ,48                ,/*lPixel*/,{|| "" })
TRCell():New(oSection1,"cCatFin1"        ,"",STR0022                     ,/*Picture*/             ,48                ,/*lPixel*/,{|| "" })
TRCell():New(oSection1,"nReceita"        ,"",STR0023                     ,"@E 999,999,999.999"    ,16                ,/*lPixel*/,{|| "" },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nDespesa"        ,"",STR0024                     ,"@E 999,999,999.999"    ,16                ,/*lPixel*/,{|| "" },"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Detalhes                     |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(2)
oSection2 := TRSection():New(oReport,STR0032,{""},,,,,,.T.)//"Detalhes" 
oSection2:SetTotalInLine(.F.)

TRCell():New(oSection2,"cDocumen"        ,"",STR0025                     ,/*Picture*/             ,10                ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"cSerie"          ,"",STR0026                     ,/*Picture*/             ,4                 ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"cPessoa"         ,"",STR0027                     ,/*Picture*/             ,30                ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"nPorcRat"        ,"",STR0028                     ,"@E 999.99"             ,5                 ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"nValDoc"         ,"",STR0029                     ,"@E 999,999,999.99"     ,15                ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"dDataBaixa"      ,"",STR0030                     ,/*Picture*/             ,10                ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"nValBaixa"       ,"",STR0031                     ,"@E 999,999,999.99"     ,15                ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"nReceita"        ,"",STR0023                      ,"@E 999,999,999.999"    ,16                ,/*lPixel*/,{|| "" },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nDespesa"        ,"",STR0024                      ,"@E 999,999,999.999"    ,16                ,/*lPixel*/,{|| "" },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"dEmissao"        ,"",STR0037                     ,/*Picture*/             ,10                ,/*lPixel*/,{|| "" })
TRCell():New(oSection2,"dVencto"         ,"",STR0038                     ,/*Picture*/             ,10                ,/*lPixel*/,{|| "" })

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  07/03/12   º±±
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
Local cCCusAuxi  := ""
Local cCateAuxi  := ""
Local cIdent     := ""
Local lFirst     := .F.
Local cDataInic  := DToS(Mv_Par01)
Local cDataFina  := DToS(Mv_Par02)
Local cCCInic    := Mv_Par03
Local cCCFina    := Mv_Par04
Local cCFInic    := Mv_Par05
Local cCFFina    := Mv_Par06
Local nTipoRela  := Mv_Par07
Local nOrdeRela  := Mv_Par08
Private cArquTCC := ""
Private cArquTCF := ""
Private cArquTDT := ""
Private cArquSDE := CriaTrab("",.F.)

MovCC(cDataInic,cDataFina,cCCInic,cCCFina,cCFInic,cCFFina,nTipoRela,nOrdeRela)

dbSelectArea("TRBCC")
dbGoTop()

oSec2:Cell("nReceita"):HideHeader()
oSec2:Cell("nDespesa"):HideHeader()

If nOrdeRela == 1 .Or. nOrdeRela == 3

	If MV_PAR12 == 1
		oSec2:Disable()
	EndIf	
	
	While !Eof()
		TRPosition():New(oSec1,"SED",1,{|| xFilial("SED")+TRBCC->CCUSTO})
		oSec1:Init()
		If Empty(TRBCC->CODCAT)
			cIdent := IdentImp(TRBCC->CCUSTO)
			
			oSec1:Cell("cCentCusto1"):SetValue(cIdent + TRBCC->CCUSTO + " - " +TRBCC->DESCC)
			oSec1:Cell("nReceita"):SetValue(TRBCC->VALORR)
			oSec1:Cell("nDespesa"):SetValue(TRBCC->VALORD)
			oSec1:PrintLine()
		EndIf
		
		If TRBCC->CLASSECC == "2" .And. nTipoRela == 1
			cCCusAuxi := TRBCC->CCUSTO
			lFirst := .T.
			While !Eof() .And. TRBCC->CCUSTO  == cCCusAuxi
				
				oSec1:Cell("cCentCusto1"):SetValue(cIdent + TRBCC->CCUSTO + " - " +TRBCC->DESCC,30)
				oSec1:Cell("cCatFin1"):SetValue(Iif(TRBCC->CODCAT == "MovInterno","Movimento Interno",TRBCC->CODCAT + " - " +TRBCC->DESCAT),30)
				oSec1:Cell("nReceita"):SetValue(TRBCC->VALORR)
				oSec1:Cell("nDespesa"):SetValue(TRBCC->VALORD)
				oSec1:PrintLine()
				oSec1:Cell("cCatFin1"):SetValue("")
				
				If MV_PAR12 == 2
					dbSelectArea("TRBDT")
					dbGoTop()
					dbSeek(TRBCC->CCUSTO + TRBCC->CODCAT)
					
					While !Eof() .And.;
						TRBDT->CCUSTO == TRBCC->CCUSTO .And.;
						TRBDT->CODCAT == TRBCC->CODCAT

						oSec2:Init()
						oSec2:Cell("cDocumen"):SetValue(TRBDT->DOC )
						oSec2:Cell("cSerie"):SetValue(Padr(Alltrim(TRBDT->SERIE),3))
						oSec2:Cell("cPessoa"):SetValue(TRBDT->PESSOA + " - " + Left(Alltrim(POSICIONE("SA1",1,TRBDT->PESSOA,"A1_NOME")),20))
						oSec2:Cell("nPorcRat"):SetValue(TRBDT->RATEIO)
						oSec2:Cell("nValDoc"):SetValue(TRBDT->VALORDOC)
						
						oSec2:Cell("dDataBaixa"):SetValue(TRBDT->DT_BAIXA)
						oSec2:Cell("nValBaixa"):SetValue(TRBDT->VR_BAIXA)
						
						oSec2:Cell("nReceita"):SetValue(TRBDT->VALORR)
						oSec2:Cell("nDespesa"):SetValue(TRBDT->VALORD)		
						oSec2:Cell("dEmissao"):SetValue(TRBDT->EMISSAO)
						oSec2:Cell("dVencto"):SetValue(TRBDT->VENCTO)		

						oSec2:PrintLine()
						oSec2:Finish()
						DbSkip()
					End
				EndIf
				dbSelectArea("TRBCC")
				dbSkip()
			End
		Else
			DbSkip()
		EndIf
	End
	oSec1:Finish()
EndIf

oReport:EndPage()
oReport:SetStartPage(.T.)

If nOrdeRela == 2 .Or. nOrdeRela == 3
	
	oSec1:Cell("cCentCusto1"):SetTitle(STR0022)
	oSec1:Cell("cCatFin1"):SetTitle(STR0021)
	
	dbSelectArea("TRBCF")
	dbGoTop()
	
	If MV_PAR12 == 1
		oSec2:Disable()
	EndIf
	
	While !Eof()
		oSec1:Init()
		If Empty(TRBCF->CCUSTO)
			oSec1:Cell("cCentCusto1"):SetValue(TRBCF->CODCAT + " - " +TRBCF->DESCAT,30)
			oSec1:Cell("nReceita"):SetValue(TRBCF->VALORR)
			oSec1:Cell("nDespesa"):SetValue(TRBCF->VALORD)
			oSec1:PrintLine()
			
		EndIf
		
		If TRBCF->CLASSECC == "2" .And. nTipoRela == 1
			cCateAuxi := TRBCF->CODCAT
			lFirst := .T.
			While !Eof() .And. TRBCF->CODCAT  == cCateAuxi
				
				oSec1:Cell("cCentCusto1"):SetValue(Iif(TRBCF->CODCAT == "MovInterno","Movimento Interno",TRBCF->CODCAT + " - " +TRBCF->DESCAT),30)
				oSec1:Cell("cCatFin1"):SetValue(TRBCF->CCUSTO + " - " +TRBCF->DESCC,30)
				oSec1:Cell("nReceita"):SetValue(TRBCF->VALORR)
				oSec1:Cell("nDespesa"):SetValue(TRBCF->VALORD)
				oSec1:PrintLine()
				oSec1:Cell("cCatFin1"):SetValue("")
				
				If MV_PAR12 == 2
					dbSelectArea("TRBDT")
					dbGoTop()
					dbSeek(TRBCF->CCUSTO + TRBCF->CODCAT)
					
					While !Eof() .And.;
						TRBDT->CCUSTO == TRBCF->CCUSTO .And.;
						TRBDT->CODCAT == TRBCF->CODCAT
						oSec2:Init()
						oSec2:Cell("cDocumen"):SetValue(TRBDT->DOC )
						oSec2:Cell("cSerie"):SetValue(Padr(Alltrim(TRBDT->SERIE),3))
						oSec2:Cell("cPessoa"):SetValue(TRBDT->PESSOA + " - " + Left(Alltrim(POSICIONE("SA1",1,TRBDT->PESSOA,"A1_NOME")),20))
						oSec2:Cell("nPorcRat"):SetValue(TRBDT->RATEIO)
						oSec2:Cell("nValDoc"):SetValue(TRBDT->VALORDOC)
						
						If TRBDT->VR_BAIXA > 0 
							oSec2:Cell("dDataBaixa"):SetValue(TRBDT->DT_BAIXA)
							oSec2:Cell("nValBaixa"):SetValue(TRBDT->VR_BAIXA)
							oSec2:Cell("nReceita"):SetValue(TRBDT->VALORR)
							oSec2:Cell("nDespesa"):SetValue(TRBDT->VALORD)		
                        Else
							oSec2:Cell("nReceita"):SetValue(TRBCF->VALORR)
							oSec2:Cell("nDespesa"):SetValue(TRBCF->VALORD)					
						Endif
						oSec2:PrintLine()
						oSec2:Finish()
						DbSkip()
					End
				EndIf
				dbSelectArea("TRBCF")
				dbSkip()
			End
		Else
			DbSkip()
		EndIf
	End
	oSec1:Finish()
EndIf

Roda()                            

dbSelectArea("TRBCC")
dbCloseArea()
dbSelectArea("TRBCF")
dbCloseArea()

FErase(cArquTCC+".*")
FErase(cArquTCF+".*")

If MV_PAR12 == 2
	dbSelectArea("TRBDT")
	dbCloseArea()
	FErase(cArquTDT+".*")
Endif

dbSelectArea("SDE")
RetIndex("SDE")
FErase(cArquSDE+".*")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C020IMP  ³ Autor ³ Sergio Silveira       ³ Data ³10/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de rastreamento de compras por categoria         ³±±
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
Function  C170IMP()
Local nLin       := 60                   
Local oSetPrint  := GetObjPrinter()
Local cDataInic  := DToS(Mv_Par01)
Local cDataFina  := DToS(Mv_Par02)
Local cCCInic    := Mv_Par03
Local cCCFina    := Mv_Par04
Local cCFInic    := Mv_Par05
Local cCFFina    := Mv_Par06
Local nTipoRela  := Mv_Par07
Local nOrdeRela  := Mv_Par08
Local cCabec     := ""
Local cCabe2     := " "
Local cIdent     := ""
Local lFirst
Private cArquTCC := ""
Private cArquTCF := ""
Private cArquTDT := ""
Private cArquSDE := CriaTrab("",.F.)

MovCC(cDataInic,cDataFina,cCCInic,cCCFina,cCFInic,cCFFina,nTipoRela,nOrdeRela)

oSetPrint:SendPrtInfo()

If nOrdeRela == 1 .Or. nOrdeRela == 3

//                     o....o....1....o....2....o....3....o....4....o....5....o....6....o....7....o....8....o....9....o....O....o....1....o....2....o....3....o
	cCabec    := STR0015 //"Centro de Custo                    Categoria Financeira                                        Receita          Despesa
//                         Docum. Serie Pessoa                         % Rat. Valor Documento  99/99/99   999,999,999.99   999,999,999.99   999,999,999.99 
	cCabe2    := 	  "    Docum. Serie Pessoa                         % Rat. Valor Documento" + IIf(MV_PAR09 == 1,"  Dt Baixa  Valor da Baixa","")

	dbSelectArea("TRBCC")
	dbGoTop()
	
	While !Eof()
		                                                    
		If nLin >= 60
			If MV_PAR12 == 2
				nLin := Cabec(,cCabec,cCabe2,"SM1C170")+1  
			Else
				nLin := Cabec(,cCabec,,"SM1C170")+1  
			Endif
		EndIf
		
		If Empty(TRBCC->CODCAT)
			cIdent := IdentImp(TRBCC->CCUSTO)
			
			@ nLin, 00  PSAY Left(cIdent + TRBCC->CCUSTO + " - " +TRBCC->DESCC,30)
                    
			If MV_PAR09 == 1
				@ nLin, 099 PSAY Transform(TRBCC->VALORR,"@E 999,999,999.999")
				@ nLin, 116 PSAY Transform(TRBCC->VALORD,"@E 999,999,999.999")				
			Else
				@ nLin, 100 PSAY Transform(TRBCC->VALORR,"@E 999,999,999.999")
				@ nLin, 117 PSAY Transform(TRBCC->VALORD,"@E 999,999,999.999")			
			Endif
			
			nLin++
		EndIf	
		
		If TRBCC->CLASSECC == "2" .And. nTipoRela == 1
			cCCusAuxi := TRBCC->CCUSTO
			lFirst := .T.
			While !Eof() .And. TRBCC->CCUSTO  == cCCusAuxi
				
				If nLin >= 60
					If MV_PAR12 == 2
						nLin := Cabec(,cCabec,cCabe2,"SM1C170")+1  
					Else
						nLin := Cabec(,cCabec,,"SM1C170")+1  
					Endif
				EndIf
		      	
				@ nLin, 00 PSAY Left(cIdent + TRBCC->CCUSTO + " - " +TRBCC->DESCC,30)
				@ nLin, 35  PSAY Left(Iif(TRBCC->CODCAT == "MovInterno","Movimento Interno",TRBCC->CODCAT + " - " +TRBCC->DESCAT),30) 

				If MV_PAR09 == 1
					@ nLin, 099 PSAY Transform(TRBCC->VALORR,"@E 999,999,999.999")
					@ nLin, 116 PSAY Transform(TRBCC->VALORD,"@E 999,999,999.999")				
				Else
					@ nLin, 100 PSAY Transform(TRBCC->VALORR,"@E 999,999,999.999")
					@ nLin, 117 PSAY Transform(TRBCC->VALORD,"@E 999,999,999.999")				
				Endif
				
				nLin++

				If MV_PAR12 == 2
					dbSelectArea("TRBDT")
					dbGoTop()
					dbSeek(TRBCC->CCUSTO + TRBCC->CODCAT)
					
					While !Eof() .And.;
						TRBDT->CCUSTO == TRBCC->CCUSTO .And.;
						TRBDT->CODCAT == TRBCC->CODCAT
						
						If nLin >= 60
							If MV_PAR12 == 2
								nLin := Cabec(,cCabec,cCabe2,"SM1C170")+1  
							Else
								nLin := Cabec(,cCabec,,"SM1C170")+1  
							Endif
						EndIf
	
						@ nLin,03 PSAY TRBDT->DOC 
						@ nLin,13 PSAY Padr(Alltrim(TRBDT->SERIE),3)
						@ nLin,17 PSAY TRBDT->PESSOA + " - " + Left(Alltrim(POSICIONE("SA1",1,TRBDT->PESSOA,"A1_NOME")),20)
						@ nLin,48 PSAY Transform(TRBDT->RATEIO,"@E 999.99")				
						@ nLin,56 PSAY Transform(TRBDT->VALORDOC,"@E 999,999,999.99")				

						If TRBDT->VR_BAIXA > 0 
							@ nLin,72  PSAY TRBDT->DT_BAIXA
							@ nLin,83  PSAY Transform(TRBDT->VR_BAIXA,"@E 999,999,999.99")
							@ nLin,099 PSAY Transform(TRBDT->VALORR,"@E 999,999,999.999")				
							@ nLin,116 PSAY Transform(TRBDT->VALORD,"@E 999,999,999.999")				
                        Else
							@ nLin,100 PSAY Transform(TRBDT->VALORR,"@E 999,999,999.999")
							@ nLin,117 PSAY Transform(TRBDT->VALORD,"@E 999,999,999.999")				
						Endif

						nLin++  
	
						dbSkip()
					Enddo
				Endif  //If MV_PAR12 == 2

				dbSelectArea("TRBCC")
				dbSkip()
			EndDo	
		Else
			dbSkip()
		EndIf
	EndDo 

	nLin++
	@ nLin, 002 Psay __PrtFatLine()

EndIf

If nOrdeRela == 2 .Or. nOrdeRela == 3
	nLin      := 60
	cCabec    := STR0019 //"Categoria Financeira               Centro de Custo                             Receita         Despesa
	cCabe2    := 	  "    Docum. Serie Pessoa                         % Rat. Valor Documento  Dt Baixa Valor da Baixa"
	
	dbSelectArea("TRBCF")
	dbGoTop()
	
	While !Eof()
		                                                    
		If nLin >= 60
			If MV_PAR12 == 2
				nLin := Cabec(,cCabec,cCabe2,"SM1C170")+1  
			Else
				nLin := Cabec(,cCabec,,"SM1C170")+1  
			Endif
		EndIf
		
		If Empty(TRBCF->CCUSTO)
			@ nLin, 00  PSAY Left(Iif(TRBCF->CODCAT == "MovInterno","Movimento Interno",TRBCF->CODCAT + " - " +TRBCF->DESCAT) ,30)  
			
			If MV_PAR09 == 1
				@ nLin, 099 PSAY Transform(TRBCF->VALORR,"@E 999,999,999.999")
				@ nLin, 116 PSAY Transform(TRBCF->VALORD,"@E 999,999,999.999")				
			Else
				@ nLin, 100 PSAY Transform(TRBCF->VALORR,"@E 999,999,999.999")
				@ nLin, 117 PSAY Transform(TRBCF->VALORD,"@E 999,999,999.999")			
			Endif
			
			nLin++
		EndIf	
		
		If TRBCF->CLASSECC == "2" .And. nTipoRela == 1
			cCateAuxi := TRBCF->CODCAT
			lFirst := .T.
			While !Eof() .And. TRBCF->CODCAT  == cCateAuxi
				If nLin >= 60
					If MV_PAR12 == 2
						nLin := Cabec(,cCabec,cCabe2,"SM1C170")+1  
					Else
						nLin := Cabec(,cCabec,,"SM1C170")+1  
					Endif
				EndIf
				
				@ nLin, 00 PSAY Left(Iif(TRBCF->CODCAT == "MovInterno","Movimento Interno",TRBCF->CODCAT + " - " +TRBCF->DESCAT),30)
				@ nLin, 35  PSAY Left(TRBCF->CCUSTO + " - " +TRBCF->DESCC,30)
				
				If MV_PAR09 == 1
					@ nLin, 099 PSAY Transform(TRBCF->VALORR,"@E 999,999,999.999")
					@ nLin, 116 PSAY Transform(TRBCF->VALORD,"@E 999,999,999.999")				
				Else
					@ nLin, 100 PSAY Transform(TRBCF->VALORR,"@E 999,999,999.999")
					@ nLin, 117 PSAY Transform(TRBCF->VALORD,"@E 999,999,999.999")				
				Endif
		  		nLin++  

				If MV_PAR12 == 2
					dbSelectArea("TRBDT")
					dbGoTop()
					dbSeek(TRBCF->CCUSTO + TRBCF->CODCAT)
					
					While !Eof() .And.;
						TRBDT->CCUSTO == TRBCF->CCUSTO .And.;
						TRBDT->CODCAT == TRBCF->CODCAT
	
						If nLin >= 60
							If MV_PAR12 == 2
								nLin := Cabec(,cCabec,cCabe2,"SM1C170")+1  
							Else
								nLin := Cabec(,cCabec,,"SM1C170")+1  
							Endif
						EndIf
	
						@ nLin,03 PSAY TRBDT->DOC 
						@ nLin,13 PSAY Padr(Alltrim(TRBDT->SERIE),3)
						@ nLin,17 PSAY TRBDT->PESSOA + " - " + Left(Alltrim(POSICIONE("SA1",1,TRBDT->PESSOA,"A1_NOME")),20)
						@ nLin,48 PSAY Transform(TRBDT->RATEIO,"@E 999.99")				
						@ nLin,56 PSAY Transform(TRBDT->VALORDOC,"@E 999,999,999.99")				

						If TRBDT->VR_BAIXA > 0 
							@ nLin,72  PSAY TRBDT->DT_BAIXA
							@ nLin,83  PSAY Transform(TRBDT->VR_BAIXA,"@E 999,999,999.99")
							@ nLin,099 PSAY Transform(TRBDT->VALORR,"@E 999,999,999.999")				
							@ nLin,116 PSAY Transform(TRBDT->VALORD,"@E 999,999,999.999")				
                        Else        
							@ nLin,100 PSAY Transform(TRBCF->VALORR,"@E 999,999,999.99")
							@ nLin,117 PSAY Transform(TRBCF->VALORD,"@E 999,999,999.99")				
						Endif
						
						nLin++  
	
						dbSkip()
					Enddo
				Endif  //If MV_PAR12 == 2

				dbSelectArea("TRBCF")
				dbSkip()
			EndDo	
		Else
			dbSkip()
		EndIf
	EndDo 

	nLin++
	@ nLin, 002 Psay __PrtFatLine()

EndIf

Roda()                            

dbSelectArea("TRBCC")
dbCloseArea()
dbSelectArea("TRBCF")
dbCloseArea()

FErase(cArquTCC+".*")
FErase(cArquTCF+".*")

If MV_PAR12 == 2
	dbSelectArea("TRBDT")
	dbCloseArea()
	FErase(cArquTDT+".*")
Endif

dbSelectArea("SDE")
RetIndex("SDE")
FErase(cArquSDE+".*")
Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MovCC     ºAutor  ³Microsiga           º Data ³  06/18/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função MovCC                                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MovCC(cDataInic,cDataFina,cCCInic,cCCFina,cCFInic,cCFFina,nTipoRela,nOrdeRela)
Processa({|| ProcCC(cDataInic,cDataFina,cCCInic,cCCFina,cCFInic,cCFFina,nTipoRela,nOrdeRela),STR0016,STR0017}) //"Aguarde"###"Processando ..."

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProcCC    ºAutor  ³Microsiga           º Data ³  06/18/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função ProcCC                                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProcCC(cDataInic,cDataFina,cCCInic,cCCFina,cCFInic,cCFFina,nTipoRela,nOrdeRela)
Local nVal      := 0
Local cFiltSDE  := ""
Local nValor    := 0
Local cTipPg    := ""
Local nPerc     := 100
Local cTpPago   := ""
Local cFiltCli  := ""
Local lCompart  := .F.
Local aStruCC  := {	{"CCUSTO",		"C",09,0},;
				 	{"VALORD",			"N",14,3},;
					{"VALORR",			"N",14,3},;
					{"CCUSTOSUP",		"C",10,0},;
					{"CODCAT",			"C",10,0},;
					{"CLASSECC",		"C",1,0},;
					{"DESCAT",			"C",40,0},;
					{"TIPO",			"C",1,0},;
					{"DESCC",			"C",40,0}}

Local aStruDT  := {	{"CCUSTO",		"C",09,0},;
					{"CODCAT",			"C",10,0},;   
					{"DOC",			"C",TamSX3("E1_NUM")[1],0},;   
					{"SERIE",			"C",03,0},;   
					{"PESSOA",			"C",06,0},;   
					{"PARCELA",		"C",02,0},;
					{"EMISSAO",		"D",08,0},;   
					{"RATEIO",			"N",14,3},;
					{"VALORDOC",		"N",14,3},;
					{"VALORR",			"N",14,3},;
				 	{"VALORD",			"N",14,3},;
					{"DT_BAIXA",		"D",08,0},;   
					{"VR_BAIXA",		"N",14,3},;
					{"DTITEM",			"C", 3,0},;
					{"VENCTO",		 	"D",08,0}}


cArquTCC := CriaTrab(aStruCC,.T.)
cArquTCF := CriaTrab(aStruCC,.T.)

DbUseArea(.T.,,cArquTCC,"TRBCC",.F.,.F.)
IndRegua("TRBCC",cArquTCC,"CCUSTO+CODCAT",,,STR0018) //"Selecionando Registros..."

DbUseArea(.T.,,cArquTCF,"TRBCF",.F.,.F.)
IndRegua("TRBCF",cArquTCF,"CODCAT+CCUSTO",,,STR0018)  //"Selecionando Registros..."

If MV_PAR12 == 2
	cArquTDT := CriaTrab(aStruDT,.T.)
	DbUseArea(.T.,,cArquTDT,"TRBDT",.F.,.F.)
	IndRegua("TRBDT",cArquTDT,"CCUSTO+CODCAT+DOC+SERIE+PESSOA+PARCELA+DTITEM",,,STR0018) //"Selecionando Registros..."
Endif

dbSelectArea("CTT")
dbSetOrder(1)

dbSelectArea("SED")
dbSetOrder(1)

If lRpInUse
	cFiltCli += Iif(!Empty(oReport:Section(1):GetAdvplExp("SDE")),".And. " + oReport:Section(1):GetAdvplExp("SDE"),"")
	cFiltCli += Iif(!Empty(oReport:Section(2):GetAdvplExp("SDE")),".And. " + oReport:Section(2):GetAdvplExp("SDE"),"")
Else
	cFiltCli := ""
EndIf

If Len(Alltrim(xFilial("SE1"))) == 2 .And. Len(Alltrim(xFilial("SE2"))) == 2//se retornar 2 casas o financeiro é compartilhado
	lCompart := .T.
EndIf

If lCompart
	cFiltSDE := "Left(DE_FILORIG,2) == '"+Left(cFilAnt,2)+"' .And. "
Else
	cFiltSDE := "DE_FILORIG == '"+cFilAnt+"' .And. "
EndIf
cFiltSDE += "DToS(DE_EMISSAO) >= '"+cDataInic+"' .And. DToS(DE_EMISSAO) <= '"+cDataFina+"' .And. "
cFiltSDE += "DE_CC >= '"+cCCInic+"' .And. DE_CC <= '"+cCCFina+"' .And. "
cFiltSDE += "DE_CODCAT >= '"+cCFInic+"' .And. DE_CODCAT <= '"+cCFFina+"' .And. "
cFiltSDE += "AllTrim(DE_ORIGEM) $ 'SM1M010|SM1M020"
cFiltSDE += Iif(MV_PAR09 == 1,"|SM1M030","")+ Iif(MV_PAR13 == 2,"|SM3M040","") +"'"+ cFiltCli

dbSelectArea("SDE")
DbSetFilter({||&cFiltSDE},cFiltSDE)
dbGoTop()

While !Eof()
	IncProc(STR0017) //"Processando ..."    
    nVal:= 0
	If VeFilOri() .And. VeBxTit(@nVal)
		If mv_par09 == 1 .And. ALLTRIM(UPPER(SDE->DE_ORIGEM)) <> "SM3M040"
			cTipPg := VerTpPg()
			
			nValor := ValBx(SDE->DE_DOC,SDE->DE_SERIE,SDE->DE_PESSOA,SDE->DE_PARCITE,SDE->DE_TIPO,cTipPg,SDE->DE_ORIGEM, nVal)
			nValor -= nVal
		
			If nValor > 0
	        	nValor := ( SDE->DE_PERC / 100 ) * nValor
			Endif
		Else
			If ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM3M040"
				nValor := ( SDE->DE_PERC / 100 ) * Posicione("SD3",5,SDE->DE_DOC,"D3_CUSTO1")
			Else
			cTipPg := VerTpPg()
				If C170Reneg(SDE->DE_PESSOA,SDE->DE_DOC,SDE->DE_PARCITE,SDE->DE_TIPO,SDE->DE_SERIE,;
						 IIF(cTipPg == "R","SE1","SE2"))
					nValor := SDE->DE_CUSTO1
					ValBx(SDE->DE_DOC,SDE->DE_SERIE,SDE->DE_PESSOA,SDE->DE_PARCITE,SDE->DE_TIPO,cTipPg,SDE->DE_ORIGEM,nVal)
				Else
					dbSelectArea("SDE") 
					dbSkip()
					Loop
				EndIf
			EndIf
		EndIf
	
		If Iif(ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM3M040",.T.,nValor > 0)
			cTpPago := VerTpPg()
			If cTpPago == "R"
				cTpPago := "C"
			Else
				cTpPago := "D"
			EndIf
			
			//É estabelecida uma categoria financeira chamada "movinterno" para os Movimentos Internos apenas para o controle no relatório.
			Do Case
				Case nOrdeRela == 1
					FGrvCC(SDE->DE_CC,nValor,Iif(ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM3M040","MovInterno",SDE->DE_CODCAT),cTpPago,nVal)
				Case nOrdeRela == 2
					FGrvCF(SDE->DE_CC,nValor,Iif(ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM3M040","MovInterno",SDE->DE_CODCAT),cTpPago,nVal)
				OtherWise	
					FGrvCC(SDE->DE_CC,nValor,Iif(ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM3M040","MovInterno",SDE->DE_CODCAT),cTpPago,nVal)
					FGrvCF(SDE->DE_CC,nValor,Iif(ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM3M040","MovInterno",SDE->DE_CODCAT),cTpPago,nVal)
			EndCase
		EndIf
	Endif
	dbSelectArea("SDE")
	dbSkip()
EndDo

DbClearFilter()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FGrvCC    ºAutor  ³Microsiga           º Data ³  06/18/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função FGrvCC                                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FGrvCC(cCCusto,nValLanc,cCodCat,cTipo,nVal)
Local aSlvArea := GetArea()
Local nVrDoc   := 0
Local cVencto
CTT->(dbSeek(xFilial("CTT")+cCCusto))
SED->(dbSeek(xFilial("SED")+cCodCat))

dbSelectArea("TRBCC")
RecLock("TRBCC",!dbSeek(cCCusto))
TRBCC->CCUSTO    := cCCusto
If cTipo == "D"
	TRBCC->VALORD	  += nValLanc
Else	
	TRBCC->VALORR	  += nValLanc
EndIf	
TRBCC->CCUSTOSUP := CTT->CTT_CCSup
TRBCC->DESCC := CTT->CTT_Desc01
TRBCC->TIPO	:= "S"
MsUnLock()

dbSelectArea("TRBCC")
RecLock("TRBCC",!dbSeek(cCCusto+cCodCat))
TRBCC->CCUSTO   	:= cCCusto

If cTipo == "D"
	TRBCC->VALORD	+= nValLanc
Else
	TRBCC->VALORR	+= nValLanc
EndIf	

TRBCC->CLASSECC		:= CTT->CTT_ClASSE
TRBCC->CCUSTOSUP 		:= CTT->CTT_CCSUP
TRBCC->CODCAT 		:= cCodCat
TRBCC->DESCAT 		:= SED->ED_DESCRI
TRBCC->DESCC 			:= CTT->CTT_DESC01
TRBCC->TIPO			:= "A"
MsUnLock()

If MV_PAR12 == 2

	Do Case
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM1M010"
			// Posicionar Contas a Receber                  

			dbSelectArea("SE1")
			dbSetOrder(2)

			If dbSeek(xFilial("SE1") + SDE->DE_PESSOA + SDE->DE_DOC + SDE->DE_PARCITE)
				nVrDoc := E1_VALOR
				cVencto:= E1_VENCTO
			Endif
			
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM1M020"
			// Posicionar Contas a Pagar
			
			dbSelectArea("SE2")
			dbSetOrder(2)

			If dbSeek(xFilial("SE2") + SDE->DE_PESSOA + SDE->DE_DOC + SDE->DE_PARCITE)
				nVrDoc := E2_VALOR
				cVencto:= E2_VENCTO
			Endif
			     
			
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM1M030"
			// Posicionar no movimento bancario
			
			SE5->( dbSetOrder(12) )

			If SE5->( MsSeek(xFilial("SE5") + SDE->DE_DOC) )
				nVrDoc := SE5->E5_VALPAG
			Endif
		
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM3M040"
			//Posiciona no movimento interno
			SD3->(DbSetOrder(5))
			
			If SD3->(DbSeek(xFilial("SD3")+SDE->DE_DOC))
				nVrDoc := SD3->D3_CUSTO1
			EndIf
		
   	EndCase

	If MV_PAR12 == 2
		FGrvDt(SDE->DE_CC,SDE->DE_CODCAT,SDE->DE_DOC,SDE->DE_SERIE,nVrDoc,0,Ctod("  /  /  "),cTipo,"01",cVencto,nVal)
	Endif
Endif

While .T.
	cCCSup := CTT->CTT_CCSup
	If Empty(cCCSup)
		Exit
	EndIf
	CTT->(dbSeek(xFilial("CTT")+cCCSup))
	dbSelectArea("TRBCC")
	RecLock("TRBCC",!dbSeek(CTT->CTT_Custo))
	TRBCC->CCUSTO    := CTT->CTT_Custo
	If cTipo == "D"
		TRBCC->VALORD	  += nValLanc
	Else	
		TRBCC->VALORR	  += nValLanc
	EndIf		
	TRBCC->CLASSECC	:= CTT->CTT_Classe
	TRBCC->CCUSTOSUP := CTT->CTT_CCSup
	TRBCC->DESCC := CTT->CTT_Desc01
	TRBCC->TIPO	:= "S"
	MsUnLock()
EndDo	

RestArea(aSlvArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FGrvCF    ºAutor  ³Microsiga           º Data ³  06/18/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FGrvCF(cCCusto,nValLanc,cCodCat,cTipo)
Local aSlvArea := GetArea()

CTT->(dbSeek(xFilial("CTT")+cCCusto))
SED->(dbSeek(xFilial("SED")+cCodCat))

dbSelectArea("TRBCF")
RecLock("TRBCF",!dbSeek(cCodCat))
TRBCF->CODCAT := cCodCat
TRBCF->DESCAT := SED->ED_Descri
If cTipo == "D"
	TRBCF->VALORD += nValLanc
Else	
	TRBCF->VALORR += nValLanc
EndIf	
TRBCF->TIPO		  := "S"
MsUnLock()

dbSelectArea("TRBCF")
RecLock("TRBCF",!dbSeek(cCodCat+cCCusto))
TRBCF->CODCAT    	:= cCodCat
TRBCF->CCUSTO    	:= cCCusto
TRBCF->DESCC	  	:= CTT->CTT_Desc01
TRBCF->DESCAT    	:= SED->ED_Descri
If cTipo == "D"
	TRBCF->VALORD	+= nValLanc
Else	
	TRBCF->VALORR	+= nValLanc
EndIf	
TRBCF->CCUSTOSUP	:= CTT->CTT_CCSup
TRBCF->CLASSECC	:= CTT->CTT_Classe
TRBCF->TIPO		:= "A"
MsUnLock()

RestArea(aSlvArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValBx     ºAutor  ³Microsiga           º Data ³  06/18/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Veririca documentos baixados e totaliza                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValBx(cDoc,cSerie,cPessoa,cParcela,cTipo,cTipPg,cOrigem,nVal)
Local nValor   := 0
Local aAreaSE5 := SE5->( GetArea() )
Local cChave   := ""  
Local cTpPago  := ""
Local cKey     := ""
If Upper(AllTrim(cOrigem)) $ "SM1M010|SM1M020"
	cChave := xFilial("SE5") + cDoc + cParcela + cTipo + cPessoa + cTipPg + cSerie 
Else
	cChave := xFilial("SE5") + cDoc
EndIf

If Upper(AllTrim(cOrigem)) == "SM1M030"
	SE5->( DbSetOrder(12) )
Else
	SE5->( DbSetOrder(3) )
EndIf
cKey := SE5->( IndexKey() )
If SE5->( MsSeek(cChave ) )
	If Upper(AllTrim(cOrigem)) $ "SM1M010|SM1M020|SM1M030"
		Do While SE5->( !Eof() .And. cChave == &cKey )
			If SE5->E5_DATA >= mv_par10 .And. SE5->E5_DATA <= mv_par11
				If SE5->E5_TIPODOC == "CMP"
					nValor -= SE5->E5_VALPAG
				Else
					nValor += SE5->E5_VALPAG
				EndIf
				If MV_PAR12 == 2
					cTpPago := VerTpPg()
					If cTpPago == "R"
						cTpPago := "C"
					Else
						cTpPago := "D"
					EndIf
					FGrvDt(SDE->DE_CC,SDE->DE_CODCAT,SE5->E5_NUM,SE5->E5_SERIE,0,SE5->E5_VALPAG,SE5->E5_DATA,;
						cTpPago,SE5->E5_PARCELA,,nVal)
				Endif
			EndIf
			SE5->( Dbskip() )
		EndDo
	Else

		Do While SE5->( !Eof() .And. cChave == E5_FILIAL+E5_NUM )
			If 	SE5->(E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE ) == (cTipo + cPessoa + cTipPg + cSerie) .and.;
				SE5->E5_DATA >= mv_par10 .And. SE5->E5_DATA <= mv_par11
				If SE5->E5_TIPODOC == "CMP"
					nValor -= SE5->E5_VALPAG
				Else
					nValor += SE5->E5_VALPAG
				EndIf
				nValor += SE5->E5_VALPAG 

				cTpPago := VerTpPg()
				If cTpPago == "R"
					cTpPago := "C"
				Else
					cTpPago := "D"
				EndIf

				If MV_PAR12 == 2
					FGrvDt(SDE->DE_CC,SDE->DE_CODCAT,SE5->E5_NUM,SE5->E5_SERIE,0,SE5->E5_VALPAG,SE5->E5_DATA,;
							cTpPago,SE5->E5_PARCELA,,nVal)
				Endif
			EndIf
			SE5->( Dbskip() )
		EndDo
	EndIf
EndIf
RestArea(aAreaSE5)
Return nValor

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FGrvDt    ºAutor  ³Microsiga           º Data ³  06/18/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Gera registros com detalhes de documentos vinculados aos   º±±
±±º          ³ seus respectivos Centros de Custo                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FGrvDt(cCCusto,cCodCat,cDoc,cSerie,nVrDoc,nVrBx,dDataBx,cTipo,cParc,cVencto,nVal)
Local aArea := GetArea()
Local cChaveCab:= ""
Local cChaveIte:= ""
Local n1       := 0
Local nPerc    := 0

n1 := SDE->DE_PERC

If TRBDT->( !dbSeek(cCCusto+cCodCat+cDoc+cSerie+SDE->DE_PESSOA+SDE->DE_PARCITE+SDE->DE_ITEM) ) .or. nVrBx > 0
	RecLock("TRBDT",.T.)
	
	TRBDT->CCUSTO	:= cCCusto
	TRBDT->CODCAT	:= cCodCat
	TRBDT->DOC		:= SDE->DE_DOC
	TRBDT->SERIE	:= SDE->DE_SERIE
	TRBDT->PESSOA	:= SDE->DE_PESSOA
	TRBDT->EMISSAO	:= SDE->DE_EMISSAO
	TRBDT->RATEIO	:= n1
	TRBDT->VALORDOC	:= nVrDoc - nVal
	TRBDT->DTITEM   := SDE->DE_ITEM
	TRBDT->VENCTO	  := cVencto

	If cTipo == "D"   
		If nVrBx > 0 
			TRBDT->VALORD	:= n1 * (nVrBx - nVal) / 100
		Else
			TRBDT->VALORD	:= SDE->DE_CUSTO1
		Endif
	Else
		If nVrBx > 0 
			TRBDT->VALORR	:= n1 * (nVrBx - nVal) / 100
		Else
			TRBDT->VALORR	:= SDE->DE_CUSTO1
		Endif
	Endif
	
	TRBDT->DT_BAIXA	:= dDataBx
	TRBDT->VR_BAIXA	:= nVrBx - nVal
	TRBDT->PARCELA	:= cParc
	
	MsUnLock()
Else
	Do While TRBDT->( !Eof() .And. TRBDT->CCUSTO == cCCusto .And.;
									TRBDT->CODCAT == cCodCat .And.;
									TRBDT->DOC == cDoc .And.; 
									TRBDT->SERIE == cSerie .And.; 
									TRBDT->PESSOA == SDE->DE_PESSOA .And.;
									TRBDT->PARCELA == SDE->DE_PARCITE)
		RecLock("TRBDT",.F.)
		TRBDT->VALORDOC	:= nVrDoc
		MsUnLock()
		
		dbSelectArea("TRBDT")
		Dbskip()
	Enddo
Endif
RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerTpPg   ºAutor  ³Microsiga           º Data ³  30/05/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica os tipos de pagamento conforme a rotina que gerou º±±
±±º          ³ o registro                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function VerTpPg()
Local cTipoPg := ""
Local aAreaSE5 := SE5->( GetArea() )
Local aAreaSEP := SEP->( GetArea() )
Local cTpPgD3  := ""

If  ALLTRIM(SDE->DE_ORIGEM) == "SM1M010"
	cTipoPg := "R"
ElseIf ALLTRIM(SDE->DE_ORIGEM) == "SM1M030"
	DbSelectArea("SE5")
	DbSetOrder(12) // E5_FILIAL+E5_CTRCOM
	If DbSeek(xFilial("SE5") + SDE->DE_DOC)
		While !Eof() .And. xFilial("SE5")+SDE->DE_DOC == E5_FILIAL+E5_CTRCOM .and. Empty(cTipoPg)			
			If Empty(E5_NUM)
				cTipoPg := E5_RECPAG
			EndIf			
			DbSkip()		
		EndDo	
	EndIf
ElseIf ALLTRIM(SDE->DE_ORIGEM) == "SM3M040"
	cTpPgD3 := Posicione("CTT",1,SDE->DE_CC,"CTT_NORMAL")
	If cTpPgD3 == "1"
		cTipoPg := "P"
	ElseIf cTpPgD3 == "2"
		cTipoPg := "R"
	Else
		cTpPgD3 := Posicione("SD3",5,SDE->DE_DOC,"D3_CODTM")
		If cTpPgD3 == "999" .Or. cTpPgD3 == "510" 
			cTipoPg := "P"
		ElseIf cTpPgD3 == "499"
			cTipoPg := "R"
		Else
			cTpPgD3 := Posicione("SF5",1,cTpPgD3,"F5_TIPO")
			If cTpPgD3 $ "1|3"
				cTipoPg := "P"
			Else
				cTipoPg := "R"
			EndIf
		EndIf
	EndIf
Else
	cTipoPg := "P"
EndIf

RestArea(aAreaSE5)
RestArea(aAreaSEP)
Return cTipoPg

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VeFilOri  ºAutor  ³Sandro              º Data ³  12/12/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se a origem do registro é da filial corrente      º±±
±±º          ³                                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function VeFilOri()

Local aArea	:= GetArea()
Local lRet  := .F.
	
	
Do Case
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM1M010"
			// Posicionar Contas a Receber                  

			dbSelectArea("SE1")
			dbSetOrder(1)
			
           If dbSeek(xFilial("SE1") + SDE->DE_DOC + SDE->DE_PARCITE + SDE->DE_TIPO + SDE->DE_PESSOA + SDE->DE_SERIE )
					lRet := .T.	
			Endif                                     
			
						
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM1M020"
			// Posicionar Contas a Pagar
			
			dbSelectArea("SE2")
			dbSetOrder(1)

			If dbSeek(xFilial("SE2") + SDE->DE_DOC + SDE->DE_PARCITE + SDE->DE_TIPO + SDE->DE_PESSOA +SDE->DE_SERIE)
				lRet := .T.
			Endif
			     
			
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM1M030"
			// Posicionar no movimento bancario
			
			dbSelectArea("SE5")
			dbSetOrder(12)

			If dbSeek(xFilial("SE5") + SDE->DE_DOC)
				lRet := .T.
			Endif
			
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM3M040"
			// Posicionar no movimento interno

			dbSelectArea("SD3")
			dbSetOrder(5)

			If dbSeek(xFilial("SD3") + SDE->DE_DOC)
				lRet := .T.
			Endif
			
   	EndCase
RestArea(aArea)
Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} IdentImp
Faz a identação da impressão dos Centros de Custos

@author Guilherme Spadaccia
@since 16/05/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function IdentImp(cCodCC)
Local nX         := 0

CTT->(DbSetOrder(1))
CTT->(DbSeek(xFilial("CTT")+cCodCC))

While !Empty(CTT->CTT_CCSUP)
	nX++
	CTT->(DbSeek(xFilial("CTT")+CTT->CTT_CCSUP))
EndDo

Return Replicate(" ",nX)

//-----------------------------------------------------------------------
/*/{Protheus.doc} 
Verifica se o título foi renegociado

@author Mateus Boiani
@since 26/08/2015
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function C170Reneg(cPessoa,cNum,cParcela,cTipo,cSerie,cTab)
Local Status := ""
Local aArea := (&(cTab))->( GetArea() )

Status := POSICIONE(cTab,2,cPessoa + cNum + cParcela + cTipo + cSerie, RIGHT(cTab,2)+"_STATUS")

RestArea(aArea)
Return Status <> "4"

Static Function VeBxTit(nVal)

Local aAreas   := GetAreas({"SE1","SE2"})
Local lRet     := .T.

Default nVal   := 0
If MV_PAR09 == 3
	Do Case
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM1M010"
			// Posicionar Contas a Receber
	
			dbSelectArea("SE1")
			dbSetOrder(1)
	
			If dbSeek(xFilial("SE1") + SDE->DE_DOC + SDE->DE_PARCITE + SDE->DE_TIPO + SDE->DE_PESSOA + SDE->DE_SERIE )
				If SE1->E1_SALDO == 0
					lRet := .F.
				EndIf
			Endif
	
	
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM1M020"
			// Posicionar Contas a Pagar
	
			dbSelectArea("SE2")
			dbSetOrder(1)
	
			If dbSeek(xFilial("SE2") + SDE->DE_DOC + SDE->DE_PARCITE + SDE->DE_TIPO + SDE->DE_PESSOA +SDE->DE_SERIE)
				If SE2->E2_SALDO == 0
					lRet := .F.
				EndIf
			Endif
	EndCase
EndIf

Do Case
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM1M010"
			// Posicionar Contas a Receber
	
			dbSelectArea("SE1")
			dbSetOrder(1)
	
			If dbSeek(xFilial("SE1") + SDE->DE_DOC + SDE->DE_PARCITE + SDE->DE_TIPO + SDE->DE_PESSOA + SDE->DE_SERIE )
				If SE1->E1_TIPO == "A"
					cTab:= "SE1"
					nVal:= FiltraBx(nVal, cTab)
				EndIf
			Endif
	
	
		Case ALLTRIM(UPPER(SDE->DE_ORIGEM)) == "SM1M020"
			// Posicionar Contas a Pagar
	
			dbSelectArea("SE2")
			dbSetOrder(1)
	
			If dbSeek(xFilial("SE2") + SDE->DE_DOC + SDE->DE_PARCITE + SDE->DE_TIPO + SDE->DE_PESSOA +SDE->DE_SERIE)
				If SE2->E2_TIPO == "B"
					cTab:= "SE2"
					nVal:= FiltraBx(nVal, cTab)
				EndIf
			Endif
	EndCase

RestAreas(aAreas)

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} 
Verifica se possui baixa de titulo B(Pagamento Antecipado ou A(Recebimento Antecipado)

@param nVal, numerico
@param cTab, caracter, tabela que será executado o filtro

@return nVal, numerico, retorna o valor da baixa do titulo

@author Janaina de Jesus
@since 03/11/2015
@version 1.0 
/*/
//-----------------------------------------------------------------------
Function FiltraBx(nVal, cTab)
Local aAreas   := GetAreas({"SE1","SE2"})
Local cPrefLan	:= SubStr(cTab,2,2)

	dbSelectArea("SE5")
	dbSetOrder(3) //E5_FILIAL+E5_NUM+E5_PARCELA+E5_TIPO+E5_PESSOA+E5_RECPAG+E5_SERIE 
	cFiltro:= UnquotTran(	'E5_FILIAL == ?xFilial("'+cTab+'")? .And. ' ;
		+	'E5_NUM == ?'+cTab+'->'+cPrefLan+'_NUM? .And. ' ;
		+	'E5_PARCELA == ?'+cTab+'->'+cPrefLan+'_PARCELA? .And. ' ;
		+	'E5_TIPO == ?'+cTab+'->'+cPrefLan+'_TIPO? .And. ' ;
		+	'E5_PESSOA == ?'+cTab+'->'+cPrefLan+'_PESSOA? .And. ' ;
		+	'E5_RECPAG == ?Iif('+cTab+'->'+cPrefLan+'_TIPO==MVPAGANT .Or. '+cTab+'->'+cPrefLan+'_TIPO==MVCPNEG,"R","P")? .And. ' ;
		+	'E5_SERIE == ?'+cTab+'->'+cPrefLan+'_SERIE? .And.';
		+	'E5_FILORIG == ?'+cTab+'->'+cPrefLan+'_FILORIG? .And.';
		+	'E5_TIPODOC != "CMP" .And.';
		+	'E5_TIPODOC != "PA"')				
	
	Set Filter To &(cFiltro) //Filtra
	DBGoTop()
	Set Filter To
	nVal:= SE5->E5_VALPAG
	DBGoTop()
	
	RestAreas(aAreas)
Return nVal