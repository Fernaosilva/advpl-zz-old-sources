#INCLUDE "SM2C040.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM2C040  ³ Autor ³ Eduardo de Souza      ³ Data ³ 12/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Emissao do Boletim de Entrada                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C040                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM2C040(cAlias, nReg)

Local cTitulo:= OemToAnsi(STR0001) // "Boletim de Entrada"
Local cPerg  := "M2C040"
Local Tamanho:= "M"
Local aPerg  := {}
Local nTamDoc:= FieldDic("F1_DOC",SD_FSIZE,"SF1")

Private nRegAuto	:= nReg
Private lAuto  	:= (nReg != Nil)
Private cAuxLinha:= Space(132)

Aadd(aPerg,{"M2C040","01",STR0024,STR0024,STR0024,"mv_ch1","D",8,0,0,"G","","mv_par01"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C040","02",STR0025,STR0025,STR0025,"mv_ch2","D",8,0,0,"G"," ","mv_par02"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C040","03",STR0026,STR0026,STR0026,"mv_ch3","C",nTamDoc,0,0,"G"," ","mv_par03"," "," "," ","000000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C040","04",STR0027,STR0027,STR0027,"mv_ch4","C",nTamDoc,0,0,"G"," ","mv_par04"," "," "," ","999999999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
If cPaisLoc != "BRA"
   Aadd(aPerg,{"M2C040","05",STR0028,STR0028,STR0028,"mv_ch5","N",1,0,1,"C"," ","mv_par05","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
   Aadd(aPerg,{"M2C040","06",STR0029,STR0029,STR0029,"mv_ch6","N",1,0,1,"C"," ","mv_par06","Converter","Convertir","Convert"," "," ","Nao Imprimir","No Imprimir","Do Not Print"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
EndIf   
CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utiLizadas para parametros                         ³
//³ mv_par01             // da Data                              ³
//³ mv_par02             // ate a Data                           ³
//³ mv_par03             // Nota De                              ³
//³ mv_par04             // Nota Ate                             ³
//³ mv_par05             // Qual moeda                           ³
//³ mv_par06             // Outras moedas                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lAuto
	mv_par01 := (cAlias)->F1_EMISSAO            // da Data
	mv_par02 := (cAlias)->F1_EMISSAO            // ate a Data
	mv_par03 := (cAlias)->F1_DOC                // Nota De
	mv_par04 := (cAlias)->F1_DOC                // Nota Ate
	If cPaisLoc != "BRA"
		mv_par05 := (cAlias)->F1_MOEDA           // Qual moeda
		mv_par06 := 1										// Outras moedas
	EndIf	
EndIf

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M2C040")
	oReport:PrintDialog()
Else
	wnRel:= SetPrint("SM2C040",cTitulo,If(lAuto,Nil,cPerg),Tamanho,.F.,.T.)
	
	SetDefault()
	
	RptStatus({|lEnd| SM2C040Imp(@lEnd,cTitulo,wnRel,Tamanho)},cTitulo)
	
	EndPrint()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  30/05/12   º±±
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
Local oSection11
Local oSection12
Local oSection13

oReport:= TReport():New("SM2C040",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Boletim de Entrada"

oReport:SetPortrait()      //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cabececalho do Boletim de Entreda          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0020,{"SF1"},)//"Cabececalho do Boletim de Entreda"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas  

TRCell():New(oSection1,"cTitulo"    ,"SF1",STR0061       ,"!@"                           ,25      ,/*lPixel*/,{|| STR0032 })
oSection1:Cell("cTitulo"):SetCellBreak(.T.)
TRCell():New(oSection1,"cDocEntr"   ,"SF1",STR0021       ,PesqPict("SF1","F1_DOC")       ,18      ,/*lPixel*/,{|| SF1->F1_DOC },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cEspaco1"   ,"SF1",STR0062       ,/*Picture*/                    ,20      ,/*lPixel*/,{|| "" })
TRCell():New(oSection1,"cSerie"     ,"SF1",STR0059       ,PesqPict("SF1","F1_SERIE")     ,4       ,/*lPixel*/,{|| SF1->F1_SERIE },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cEspaco2"   ,"SF1",STR0062       ,/*Picture*/                    ,20      ,/*lPixel*/,{|| "" })
TRCell():New(oSection1,"dEmissao"   ,"SF1",STR0022       ,PesqPict("SF1","F1_EMISSAO")   ,9       ,/*lPixel*/,{|| SF1->F1_EMISSAO })
oSection1:Cell("dEmissao"):SetCellBreak(.T.)
TRCell():New(oSection1,"cTpNota"    ,"SF1",STR0023       ,PesqPict("SF1","F1_DOC")       ,17      ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cEspaco3"   ,"SF1",STR0062       ,/*Picture*/                    ,20      ,/*lPixel*/,{|| "" })
TRCell():New(oSection1,"cVencto"    ,"SF1",STR0030       ,/*Picture*/                    ,10      ,/*lPixel*/,{||  })
oSection1:Cell("cVencto"):SetCellBreak(.T.)
TRCell():New(oSection1,"nValTot"    ,"SF1",STR0031       ,PesqPict("SF1","F1_VALBRUT")   ,18      ,/*lPixel*/,{|| SF1->F1_VALBRUT })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Fornecedor                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2:= TRSection():New(oReport,STR0033,{"SF1"},)//"Dados do Fornecedor"
oSection2:SetTotalInLine(.F.)
oSection2:SetLineStyle(.T.)//Define se imprime as células da seção em linhas  

TRCell():New(oSection2,"cTitulo"    ,"SF1",STR0061       ,"!@"                           ,25      ,/*lPixel*/,{|| STR0033})
oSection2:Cell("cTitulo"):SetCellBreak(.T.)
TRCell():New(oSection2,"cCodFornec" ,"SF1",STR0034       ,PesqPict("SF1","F1_PESSOA")    ,6       ,/*lPixel*/,{|| SF1->F1_PESSOA })
TRCell():New(oSection2,"cNomFornec" ,"SA1",STR0063       ,PesqPict("SA1","A1_NOME")      ,50      ,/*lPixel*/,{|| " - " + Posicione("SA1",1,SF1->F1_PESSOA,"A1_NOME") })
oSection2:Cell("cNomFornec"):SetCellBreak(.T.)
TRCell():New(oSection2,"cEndere"    ,"SA1",STR0035       ,PesqPict("SA1","A1_END")       ,50       ,/*lPixel*/,{|| Posicione("SA1",1,SF1->F1_PESSOA,"A1_END") })
oSection2:Cell("cEndere"):SetCellBreak(.T.)
TRCell():New(oSection2,"cMunEst"    ,"SA1",STR0036       ,PesqPict("SA1","A1_MUN")       ,50       ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SF1->F1_PESSOA,"A1_MUN")) + " / " + Alltrim(Posicione("SA1",1,SF1->F1_PESSOA,"A1_EST"))})
oSection2:Cell("cMunEst"):SetCellBreak(.T.)
TRCell():New(oSection2,"cCNPJ"      ,"SA1",STR0060       ,PesqPict("SA1","A1_CGC")       ,18       ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SF1->F1_PESSOA,"A1_CGC"))})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Itens da Nota Fiscal                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection11:= TRSection():New(oSection1,STR0033,{"SD1"},)//"Itens da Nota Fiscal"
oSection11:SetTotalInLine(.F.) 
oSection11:SetLineStyle(.F.)//Define se imprime as células da seção em linhas
oSection11:SetLineBreak(.T.)

TRCell():New(oSection11,"cCodProd"  ,"SD1",STR0037       ,PesqPict("SD1","D1_CODPROD")    ,15      ,/*lPixel*/,{|| SD1->D1_CODPROD})
TRCell():New(oSection11,"cUnidade"  ,"SD1",STR0038       ,PesqPict("SD1","D1_CODUM")      ,2       ,/*lPixel*/,{|| SD1->D1_CODUM})
TRCell():New(oSection11,"cDescProd" ,"SD1",STR0039       ,PesqPict("SD1","D1_DESCRI")     ,30      ,/*lPixel*/,{|| Substr(SD1->D1_DESCRI,1,30)})
TRCell():New(oSection11,"nQuant"    ,"SD1",STR0040       ,PesqPict("SD1","D1_QUANT")      ,14      ,/*lPixel*/,{|| SD1->D1_QUANT},"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nVlUnit"   ,"SD1",STR0041       ,PesqPict("SD1","D1_PRCUNI")     ,14      ,/*lPixel*/,{|| SD1->D1_PRCUNI},"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nVlTotal"  ,"SD1",STR0042       ,PesqPict("SD1","D1_TOTAL")      ,14      ,/*lPixel*/,{|| SD1->D1_TOTAL},"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nIPI"      ,"SD1",STR0043       ,PesqPict("SD1","D1_IPI")        ,5       ,/*lPixel*/,{|| SD1->D1_IPI},"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nIPI"      ,"SD1",STR0044       ,PesqPict("SD1","D1_PICM")       ,5       ,/*lPixel*/,{|| SD1->D1_PICM},"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nTES"      ,"SD1",STR0045       ,PesqPict("SD1","D1_TES")        ,3       ,/*lPixel*/,{|| SD1->D1_TES},"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nCFOP"     ,"SD1",STR0046       ,PesqPict("SD1","D1_CFOP")       ,5       ,/*lPixel*/,{|| SD1->D1_CFOP})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Totais da Nota Fiscal 1                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection12:= TRSection():New(oSection1,STR0047,{"SF1"},)//"Totais da Nota Fiscal 1"
oSection12:SetTotalInLine(.F.) 
oSection12:SetLineStyle(.F.)//Define se imprime as células da seção em linhas
oSection12:SetLineBreak(.T.)

TRCell():New(oSection12,"nBaseICM"  ,"SF1",STR0048       ,PesqPict("SF1","F1_BASEICM")    ,14      ,/*lPixel*/,{|| SF1->F1_BASEICM},"RIGHT",,"RIGHT")
TRCell():New(oSection12,"nValICM"   ,"SF1",STR0049       ,PesqPict("SF1","F1_VALICM")     ,14      ,/*lPixel*/,{|| SF1->F1_VALICM},"RIGHT",,"RIGHT")
TRCell():New(oSection12,"nBaseICMST","SF1",STR0050       ,PesqPict("SF1","F1_BRICMS")     ,14      ,/*lPixel*/,{|| SF1->F1_BRICMS},"RIGHT",,"RIGHT")
TRCell():New(oSection12,"nICMSRet"  ,"SF1",STR0051       ,PesqPict("SF1","F1_ICMSRET")    ,14      ,/*lPixel*/,{|| SF1->F1_ICMSRET},"RIGHT",,"RIGHT")
TRCell():New(oSection12,"nValTot"   ,"SF1",STR0052       ,PesqPict("SF1","F1_VALMERC")    ,14      ,/*lPixel*/,{|| SF1->F1_VALMERC},"RIGHT",,"RIGHT")
TRCell():New(oSection12,"nDesconto" ,"SF1",STR0053       ,PesqPict("SF1","F1_VALDESC")    ,14      ,/*lPixel*/,{|| SF1->F1_VALDESC},"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Totais da Nota Fiscal 2                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection13:= TRSection():New(oSection1,STR0054,{"SF1"},)//"Totais da Nota Fiscal 2"
oSection13:SetTotalInLine(.F.) 
oSection13:SetLineStyle(.F.)//Define se imprime as células da seção em linhas
oSection13:SetLineBreak(.T.)

TRCell():New(oSection13,"nValFrete" ,"SF1",STR0055       ,PesqPict("SF1","F1_FRETE")    ,14      ,/*lPixel*/,{|| SF1->F1_FRETE},"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nDespesas" ,"SF1",STR0056       ,PesqPict("SF1","F1_DESPESA")  ,14      ,/*lPixel*/,{|| SF1->F1_DESPESA},"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nIPI"      ,"SF1",STR0057       ,PesqPict("SF1","F1_VALIPI")   ,14      ,/*lPixel*/,{|| SF1->F1_VALIPI},"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nValBrut"  ,"SF1",STR0058       ,PesqPict("SF1","F1_VALBRUT")  ,14      ,/*lPixel*/,{|| SF1->F1_VALBRUT},"RIGHT",,"RIGHT")

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  30/05/12   º±±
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
Local oSec11     := oReport:Section(1):Section(1)
Local oSec12     := oReport:Section(1):Section(2)
Local oSec13     := oReport:Section(1):Section(3)
Local cQuery     := " "
Local cArqInd    := " "
Local nIndex     := 0
Local cFilCod    := xFilial("SF1")
Local cFilSD1    := xFilial("SD1")
Local cTipoNF    := ""
Local nDocAnt    := ""
Local cForAnt    := ""
Local aVencto    := {}
Local aCombo1	 := {OemToAnsi(STR0013),;	 //"Normal"
                     OemToAnsi(STR0014),; //"Devolucao"
                     OemToAnsi(STR0015),; //"Complemento"
                     OemToAnsi(""),; //
                     OemToAnsi(""),; //
                     OemToAnsi("Complemento de ICMS"),; 
                     OemToAnsi("Complemento de IPI")}
Local nPrimeiro  := 0
                     
If lAuto
	SF1->(dbGoto(nRegAuto))
Else
	If !Empty(mv_par03)
		SF1->(DbSeek(xFilial("SF1")+mv_par03,.T.))
	Else
		cArqInd:= CriaTrab(,.F.)
		cQuery := "F1_FILIAL == '"+xFilial("SF1")+"'.AND."
		cQuery += "DTOS(F1_EMISSAO)>='"	+DTOS(MV_PAR01)	+"'.AND."
		cQuery += "DTOS(F1_EMISSAO)<='"	+DTOS(MV_PAR02)	+"'.AND."
		cQuery += "F1_DOC >= '" +MV_PAR03+"'.AND."
		cQuery += "F1_DOC <= '" +MV_PAR04+"'"
		DbSelectArea("SF1")
		DbSetOrder(1)
		IndRegua("SF1",cArqInd,IndexKey(),,cQuery)	
		nIndex := RetIndex("SD1")
		#IFNDEF TOP
			SF1->(dbSetIndex(cArqInd+OrdBagExt()))
		#ENDIF
		dbSetOrder(nIndex+1)		
	EndIf			
EndIf

oSec1:Cell("cTitulo"):SetTitle("")
oSec1:Cell("cEspaco1"):SetTitle("")
oSec1:Cell("cEspaco2"):SetTitle("")
oSec1:Cell("cEspaco3"):SetTitle("")
oSec2:Cell("cTitulo"):SetTitle("")
oSec2:Cell("cNomFornec"):SetTitle("")

While SF1->(!Eof()) .And. SF1->F1_FILIAL == cFilCod .And. SF1->F1_DOC <= mv_par04
	
	DbSelectArea("SF1")
	
	cTipoNF	:= aCombo1[Val(SF1->F1_TIPO)]
	
	If SF1->F1_EMISSAO < mv_par01 .Or. SF1->F1_EMISSAO > mv_par02
		dbSkip()
		Loop
	EndIf

	If SF1->F1_DOC < mv_par03 .Or. SF1->F1_DOC > mv_par04
		dbSkip()
		Loop
	EndIf
	
	If lAuto .And. SF1->(RecNo())!= nRegAuto
		dbSkip()
		Loop
	EndIf

	If cPaisLoc != "BRA"
       nMoeda := Max(Val(SF1->F1_MOEDA),1)
       If mv_par06 == 2
          If nMoeda != mv_par05
             dbSkip()
             Loop
          EndIf
       EndIf       
       
	   If SF1->F1_TIPO $"4|5"  //Filtrar remito
	     dbSkip()
		 Loop
	   EndIf       
    EndIf
	
	DbSelectArea("SA1")
	DbSetOrder(1)
	
	DbSelectArea("SE2")
	DbSetOrder(2)
	If SE2->(DbSeek(cFilCod+SF1->F1_PESSOA+SF1->F1_DOC))
		While !Eof() .And. SE2->E2_FILIAL+SE2->E2_PESSOA+SE2->E2_NUM == cFilCod+SF1->F1_PESSOA+SF1->F1_DOC
			aADD(aVencto,SE2->E2_VENCREA)
		   DbSkip()
		EndDo
	EndIf
	
	DbSelectArea("SD1")
	DbSetOrder(1)
	DbSeek(cFilSD1+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO)
	
	nDocAnt := SD1->D1_DOC+SD1->D1_SERIE
	cForAnt := SD1->D1_PESSOA
	
	oSec1:Cell("cTpNota"):SetValue(cTipoNF)
	oSec1:Cell("cVencto"):SetValue(IIf( Len(aVencto) == 1, DTOC(aVencto[1]),OemToAnsi(STR0008)))
	
	If cPaisLoc != "BRA"
	   oSec1:Cell("nValFrete"):SetValue(xMoeda(SF1->F1_FRETE,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0)))
	   oSec1:Cell("nDespesas"):SetValue(xMoeda(SF1->F1_DESPESA,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0)))		
	   oSec1:Cell("nValBrut"):SetValue(xMoeda(SF1->F1_VALBRUT,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0)))
	   oSec1:Cell("nVlUnit"):SetValue(xMoeda(SD1->D1_PRCUNI,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0)))
       oSec1:Cell("nVlTotal"):SetValue(xMoeda(SD1->D1_TOTAL,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0)))	
	EndIf
	
	cTipoNF := SD1->D1_TIPO
	
	If nPrimeiro > 0
		oReport:EndPage()	
		oReport:StartPage()
	EndIf
	nPrimeiro++
	oSec1:Init()
	oSec1:PrintLine()
	oSec1:Finish()
	oSec2:Init()
	oSec2:PrintLine()
	oSec2:Finish()
	oSec11:Init()
	While !Eof() .And. SD1->D1_FILIAL == cFilSD1 .And. SD1->D1_DOC + SD1->D1_SERIE == nDocAnt;
		.And. cForAnt == SD1->D1_PESSOA;
		.And. cTipoNF == SD1->D1_TIPO
		
		SB1->(DbSeek(xFilial("SB1")+SD1->D1_CODPROD))
		oSec11:PrintLine()
		
		SD1->( DbSkip() )
	EndDo
	oSec11:Finish()
	oSec12:Init()
	oSec12:PrintLine()
	oSec12:Finish()
	oSec13:Init()
	oSec13:PrintLine()
	oSec13:Finish()
	
	aVencto    := {} 
	SF1->( DbSkip() )
EndDo

DbSelectArea("SF1")
RetIndex("SF1")
If File(cArqInd+ OrdBagExt())
	FErase(cArqInd+ OrdBagExt() )
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM2C040Imp³ Autor ³ Eduardo de Souza      ³ Data ³ 12/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM2C040Imp(ExpL1,ExpC1,ExpC2,ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                ³±±
±±³          ³ ExpC2 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC3 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM2C040Imp(lEnd,cTitulo,wnRel,Tamanho)

Local nLin			:= 80
Local cForAnt		:= 0
Local nDocAnt		:= 0
Local nCt			:= 0
Local nMoeda        := 1
Local nPrUnit       := 0
Local nTotal        := 0
Local nValMerc      := 0
Local nValDesc      := 0
Local nValFrete     := 0
Local nValDespesa   := 0
Local nValBrut      := 0  
Local aInfImps      := {}  //Array com as Informacoes dos Impostos "amarrados" a TES
Local cArray        := " " //Variavel que contera o nome do array a ser utilizado
Local cQuery		:= " "
Local cArqInd		:= " "
Local cTipoNF		:= ""
Local nI			:= 0
Local oSetPrint     := GetObjPrinter()
Local cFilCod       := xFilial("SF1")
Local cFilSD1       := xFilial("SD1")
Local nIndex		:= 0
Private aImpsInc     := {0,0,0}  //Array dos Impostos Incluidos
Private aImpsDisc    := {0,0,0}  //Array dos Impostos Discriminidos
//Descricao dos Arrays
//1 - Total da Base
//2 - Total do Impos
//3 - Aliquota
                            
DbSelectArea("SB1")
DbSetOrder(1)

DbSelectArea("SC7")
DbSetOrder(1)

DbSelectArea("SF1")
DbSetOrder(1)

If lAuto
	SF1->(dbGoto(nRegAuto))
Else
	If !Empty(mv_par03)
		SF1->(DbSeek(xFilial("SF1")+mv_par03,.T.))
	Else
		cArqInd:= CriaTrab(,.F.)
		cQuery := "F1_FILIAL == '"+xFilial("SF1")+"'.AND."
		cQuery += "DTOS(F1_EMISSAO)>='"	+DTOS(MV_PAR01)	+"'.AND."
		cQuery += "DTOS(F1_EMISSAO)<='"	+DTOS(MV_PAR02)	+"'.AND."
		cQuery += "F1_DOC >= '" +MV_PAR03+"'.AND."
		cQuery += "F1_DOC <= '" +MV_PAR04+"'"
		IndRegua("SF1",cArqInd,IndexKey(),,cQuery)	
		nIndex := RetIndex("SD1")
		#IFNDEF TOP
			SF1->(dbSetIndex(cArqInd+OrdBagExt()))
		#ENDIF
		dbSetOrder(nIndex+1)		
	EndIf			
EndIf
	
SetRegua(LastRec())

oSetPrint:SendPrtInfo()

While SF1->(!Eof()) .And. SF1->F1_FILIAL == cFilCod .And. SF1->F1_DOC <= mv_par04

	IncRegua()

	If lEnd
		@PROW()+1,001 PSAY  OemToAnsi(STR0002) //"CANCELADO PELO OPERADOR"
		Exit
	Endif

	If SF1->F1_EMISSAO < mv_par01 .Or. SF1->F1_EMISSAO > mv_par02
		dbSkip()
		Loop
	EndIf

	If SF1->F1_DOC < mv_par03 .Or. SF1->F1_DOC > mv_par04
		dbSkip()
		Loop
	EndIf
	
	If lAuto .And. SF1->(RecNo())!= nRegAuto
		dbSkip()
		Loop
	EndIf

    If cPaisLoc != "BRA"
       nMoeda := Max(Val(SF1->F1_MOEDA),1)
       If mv_par06 == 2
          If nMoeda != mv_par05
             dbSkip()
             Loop
          EndIf
       EndIf       
       
	   If SF1->F1_TIPO $"4|5"  //Filtrar remito
	     dbSkip()
		 Loop
	   EndIf       
    EndIf
    
	DbSelectArea("SD1")
	DbSetOrder(1)
	DbSeek(cFilSD1+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do Cabecalho.                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    DbSelectArea("SF1")	
	If nLin > 20
		nLin:= R170Cabec()
	EndIf              

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao dos itens da Nota de Entrada.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	DbSelectArea("SD1")	
	nCt     := 1
	nDocAnt := D1_DOC+D1_SERIE
	cForAnt := D1_PESSOA
	cTipoNF := D1_TIPO
    aImpsInc     := {0,0,0}	
    aImpsDisc    := {0,0,0}    
	//          1         2         3         4         5         6         7         8         9        10        11        12        13
	//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
	//Codigo Material|UN|Descr.da Mercadoria           |Quantidade     |Vlr. Unitario  | Valor Total     |IPI|ICMS|TES|CFOP "
	        //999999999999999|XX|XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX|99999999999999.99999|99999999999999.99999|99999999999999.99| 99|  99|999|99999
	cLinha :="               |  |                              |                    |                    |                 |   |    |   |     "

	@ nLin,000 PSAY __PrtThinLine()
    nLin++
	@ nLin,000 PSAY OemToAnsi(STR0003) // "------------------------------------------------------- DADOS DA NOTA FISCAL -------------------------------------------------------"
	nLin++
	@ nLin,000 PSAY OemToansi(If(cPaisLoc=="BRA",STR0004,STR0017)) //"Codigo Material|UN|Descr.da Mercadoria           |Quantidade     |Vlr. Unitario  | Valor Total     |IPI|ICMS|TES|CFOP "
	nLin++

	While !Eof() .And. SD1->D1_FILIAL == cFilSD1 .And. SD1->D1_DOC + SD1->D1_SERIE == nDocAnt .And. cForAnt == SD1->D1_PESSOA;
	    .And. cTipoNF == SD1->D1_TIPO
		If cPaisLoc <> "BRA"
			aInfImps := TesImpInf(SD1->D1_TES)
			//A aliquota eh impressa por produto, por isso eh zerada.
			aImpsDisc[3] := 0
			aImpsInc[3]  := 0
			For nI := 1 To Len(aInfImps)
				cArray := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
				&(cArray)[01] += xMoeda(&("SD1->D1_BASIMP"+aInfImps[nI][5]),Val(SF1->F1_MOEDA),mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
				&(cArray)[02] += xMoeda(&("SD1->D1_VALIMP"+aInfImps[nI][5]),Val(SF1->F1_MOEDA),mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))						
				&(cArray)[03] += &("SD1->D1_ALQIMP"+aInfImps[nI][5])
			Next nI
		EndIf
		If nLin >= 60
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao do Cabecalho Padrao                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Cabec(OemToAnsi(STR0016)+DToC(SF1->F1_EMISSAO)," " ," ","SM2C040","M")
			nLin:= 6
			@ nLin,000 PSAY OemToAnsi(STR0007) //"------------------------------------------------------- ITENS DA NOTA FISCAL -------------------------------------------------------"
			nLin++
			@ nLin,000 PSAY OemToansi(If(cPaisLoc=="BRA",STR0004,STR0017)) //"Codigo Material|UN|Descr.da Mercadoria|Quantidade |Vlr. Unitario| Valor Total  |IPI|ICMS|TES|CFOP "
			nLin++
			@ nLin,000 PSAY __PrtThinLine()
			nLin++
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona Todos os Arquivos Ref. ao Itens                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SB1->(DbSeek(xFilial("SB1")+SD1->D1_CODPROD))

        nPrUnit  :=  SD1->D1_PRCUNI
        nTotal   :=  SD1->D1_TOTAL
		If cPaisLoc != "BRA"
	       nPrUnit  :=  xMoeda(SD1->D1_PRCUNI,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
	       nTotal   :=  xMoeda(SD1->D1_TOTAL,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))		
		EndIf
				
		R170Load(0,cLinha)
		R170Load(000,SD1->D1_CODPROD)
        R170Load(016,SD1->D1_CODUM)
        R170Load(019,Subs(SD1->D1_DESCRI,1,30))
        R170Load(050,Transform(SD1->D1_QUANT,PesqPict("SD1","D1_QUANT"))) 
        R170Load(071,TransForm(nPrUnit,PesqPict("SD1","D1_PRCUNI"))) 
	    R170Load(092,Transform(nTotal,PesqPict("SD1","D1_TOTAL",14)))
		If cPaisLoc == "BRA"
			R170Load(111,Transform(SD1->D1_IPI,"99")) 
			R170Load(116,Transform(SD1->D1_PICM,"99")) 
		Else
			R170Load(102,Transform(aImpsDisc[3],"99")) 
			R170Load(107,Transform(aImpsInc[3],"99"))
		EndIf
        R170Load(119,SD1->D1_TES) 
        R170Load(123,SD1->D1_CFOP)
		R170Say(nLin)
		nLin++         
        SD1->(DbSkip())
    EndDo

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Imprime Totais da Nota Fiscal                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If nLin >= 60
		nLin:= 1
    Endif

    DbSelectArea("SF1")
    @ nLin,000 PSAY __PrtThinLine()
    nLin++
    @ nLin,000 PSAY OemToAnsi(STR0010) //"------------------------------------------------------- TOTAIS DA NOTA FISCAL ------------------------------------------------------"
    nLin++

	//          1         2         3         4         5         6         7         8         9        10        11        12        13
	//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
	//999,999,999,999.99    999,999,999,999.99    999,999,999,999.99    999,999,999,999.99      999,999,999,999.99   999,999,999,999.99
	If cPaisLoc == "BRA"
		cLinha :="                     |                     |                     |                      |                        |                  "
		@ nLin,000 PSAY OemToAnsi(STR0011) //" BASE DE CALCULO ICMS|  VALOR DO ICMS      |BASE CALC.ICMS SUBST.|  VALOR ICMS SUBST.   |VALOR TOTAL DOS PRODUTOS|    DESCONTOS     "
	Else
		cLinha := "                                           |                                            |                        |                  "
		@ nLin,000 PSAY OemToAnsi(STR0018) //" BASE DOS IMPOSTOS INCLUIDOS               |VALOR DOS IMPOSTOS INCLUIDOS                |VALOR TOTAL DOS PRODUTOS|    DESCONTOS     "
	EndIf
	nLin++
	
    nValMerc  := SF1->F1_VALMERC
    nValDesc  := SF1->F1_VALDESC
	If cPaisLoc != "BRA"
	   nValMerc  := xMoeda(SF1->F1_VALMERC,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
	   nValDesc  := xMoeda(SF1->F1_VALDESC,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))		
	EndIf
	
    R170Load(0,cLinha)
	If cPaisLoc == "BRA"
		R170Load(003,Transform(SF1->F1_BASEICM,"@E 999,999,999,999.99"))
		R170Load(025,Transform(SF1->F1_VALICM, "@E 999,999,999,999.99"))
		R170Load(047,Transform(SF1->F1_BRICMS, "@E 999,999,999,999.99"))
		R170Load(070,Transform(SF1->F1_ICMSRET,"@E 999,999,999,999.99"))
	Else 
		R170Load(003,Transform(aImpsInc[1],FieldDic("F1_BASIMP1",SD_FPICTURE,"SF1")))
		R170Load(048,Transform(aImpsInc[2],FieldDic("F1_VALIMP1",SD_FPICTURE,"SF1")))	
	EndIf
    R170Load(095,Transform(nValMerc,"@E 999,999,999,999.99"))
    R170Load(114,Transform(nValDesc,"@E 999,999,999,999.99"))
    R170Say(nLin)
	nLin++
    @ nLin,000 PSAY __PrtThinLine()
    nLin++     
    cLinha := "                        |                         |                         |                             "
    If cPaisLoc == "BRA"
	    @ nLin,000 PSAY OemToAnsi(STR0012) //"  VALOR DO FRETE        | OUTRAS DESPESAS ACESSO. |   VALOR TOTAL DO IPI    |   VALOR TOTAL DA NOTA       "
	Else
	    @ nLin,000 PSAY OemToAnsi(STR0019) //"  VALOR DO FRETE        | OUTRAS DESPESAS ACESSO. | VALOR DOS IMPS. DISCRI. |   VALOR TOTAL DA NOTA       "
	EndIf
	nLin++
	
    nValFrete    := SF1->F1_FRETE
    nValDespesa  := SF1->F1_DESPESA
    nValBrut     := SF1->F1_VALBRUT
	If cPaisLoc != "BRA"
	   nValFrete    := xMoeda(SF1->F1_FRETE,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
	   nValDespesa  := xMoeda(SF1->F1_DESPESA,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))		
	   nValBrut     := xMoeda(SF1->F1_VALBRUT,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))	
	EndIf
		
    R170Load(0,cLinha)
    R170Load(003,Transform(nValFrete,  "@E 99,999,999,999,999.99"))
    R170Load(029,Transform(nValDespesa,"@E 99,999,999,999,999.99"))
    If cPaisLoc == "BRA"
    	R170Load(055,Transform(SF1->F1_VALIPI, "@E 99,999,999,999,999.99"))
    Else 
    	R170Load(055,Transform(aImpsDisc[2],FieldDic("F1_VALIMP1",SD_FPICTURE,"SF1")))    
    EndIf
    R170Load(085,Transform(nValBrut,"@E 99,999,999,999,999.99"))   
    R170Say(nLin)
    nLin++
    @ nLin,000 PSAY __PrtThinLine()
    nLin++
    SF1->(DbSkip())
EndDo

If nLin <> 80
	Roda()
EndIf

DbSelectArea("SF1")
RetIndex("SF1")
If File(cArqInd+ OrdBagExt())
	FErase(cArqInd+ OrdBagExt() )
EndIf


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ R170Cabec() ³ Autor ³ Eduardo de Souza   ³ Data ³ 12/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o cabecalho do Boletim.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R170Cabec()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function R170Cabec()

Local nLin      := 001
Local aVencto   := {}     
Local aCombo1	 := {OemToAnsi(STR0013),;	 //"Normal"
                     OemToAnsi(STR0014),; //"Devolucao"
                     OemToAnsi(STR0015),; //"Complemento"
                     OemToAnsi(""),; //
                     OemToAnsi(""),; //
                     OemToAnsi("Complemento de ICMS"),; 
                     OemToAnsi("Complemento de IPI")}  
Local nValBrut  := 0
Local nMoeda    := IIf(cPaisLoc == "BRA",1,Max(Val(SF1->F1_MOEDA),1))
Local cTipoNF   := ""
Local cFilCod   := xFilial("SE2")

DbSelectArea("SA1")
DbSetOrder(1)

DbSelectArea("SE2")
DbSetOrder(2)
If SE2->(DbSeek(cFilCod+SF1->F1_PESSOA+SF1->F1_DOC))
	While !Eof() .And. E2_FILIAL+E2_PESSOA+E2_NUM == cFilCod+SF1->F1_PESSOA+SF1->F1_DOC
		aADD(aVencto,E2_VENCREA)
	   DbSkip()
	EndDo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do Cabecalho Padrao                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Cabec(OemToAnsi(STR0016)+DToC(SF1->F1_EMISSAO)," " ," ","SM2C040","M")
nLin:= 6

@ nLin,000 PSAY OemToAnsi(STR0009) //"Dados do Fornecedor                                                  |Nota Fiscal|Tipo da Nota          | Emissao  | Vencto"
nLin++

SA1->(DbSeek(xFilial("SA1")+SF1->F1_PESSOA))
cTipoNF	:= aCombo1[Val(SF1->F1_TIPO)]

@ nLin,000 PSAY SA1->A1_PESSOA+" - "+SubStr(SA1->A1_NOME,1,50)
@ nLin,061 PSAY "| "+SF1->F1_SERIE+" "+SF1->F1_DOC 
@ nLin,080 PSAY "|"+cTipoNF                     
@ nLin,109 PSAY "| "+DTOC(SF1->F1_EMISSAO)+" |" 
@ nLin,121 PSAY IIf( Len(aVencto) == 1, DTOC(aVencto[1]),OemToAnsi(STR0008)) //"Diversos"  //121
nLin++

nValBrut     := SF1->F1_VALBRUT
If cPaisLoc != "BRA"
   nValBrut     := xMoeda(SF1->F1_VALBRUT,nMoeda,mv_par05,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))	
EndIf
   
@ nLin,000 PSAY SA1->A1_END
@ nLin,080 PSAY OemToAnsi(STR0006)+"              "+transform((nValBrut),PesqPict("SF1","F1_VALBRUT")) //"| Valor Total   "
nLin++
@ nLin,000 PSAY SA1->A1_MUN+" "+SA1->A1_EST+" "+transform(SA1->A1_CGC,PesqPict("SA1","A1_CGC"))
nLin++

Return(nLin)

Function R170Load(nPos,cTexto)
cAuxLinha := Substr(cAuxLinha,1,nPos)+cTexto+Substr(cAuxLinha,nPos+Len(cTexto)+1,132-nPos+Len(cTexto))
Return

Function R170Say(nLinha)
@ nLinha,000 PSAY cAuxLinha
cAuxLinha := SPACE(132)
Return 