#INCLUDE "sm1c210.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1c210  ³ Autor ³ Wellington A Santos   ³ Data ³29/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Media Quantidade faturada                                  ³±±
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
Function sm1c210()

Local aPerg := {;
{"m1c210","01",STR0026,STR0026,STR0026,"mv_ch1","D",8,0,0,"G","","mv_par01","","","","01/01/10","","","","","","","","","","","","","","","","","","","","",""},;
{"m1c210","02",STR0027,STR0027,STR0027,"mv_ch2","D",8,0,0,"G","","mv_par02","","","","31/12/10","","","","","","","","","","","","","","","","","","","","",""},;
{"m1c210","03",STR0028,STR0028,STR0028,"mv_ch3","C",15,0,0,"G"," ","mv_par03"," "," "," ","               "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"},;
{"m1c210","04",STR0029,STR0029,STR0029,"mv_ch4","C",15,0,0,"G"," ","mv_par04"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"},;
{"m1c210","05",STR0030,STR0030,STR0030,"mv_ch5","C",04,0,0,"G"," ","mv_par05"," "," "," ",SPACE(04) ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"},;
{"m1c210","06",STR0031,STR0031,STR0031,"mv_ch6","C",04,0,0,"G"," ","mv_par06"," "," "," ","ZZZZ"    ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"},;
{"m1c210","07",STR0032,STR0032,STR0032,"mv_ch7","N",1,0,1,"C","","mv_par07","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""},;
{"m1c210","08",STR0035,STR0035,STR0035,"mv_ch8","N",1,0,1,"C","","mv_par08","Fatura","Fatura","Fatura","Fatura","","Remessa","Remessa","Remessa","","","Ambas","Ambas","Ambas","","","","","","","","","","","",""}}

CreateSX1(aPerg)

If FindFunction("TRepInUse") .And. TRepInUse()
 			 
	If Pergunte("m1c210",.T.) .And. ValPer()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressão                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:= ReportDef("m1c210")
		oReport:PrintDialog()
	EndIf
	
Else
	If Pergunte("m1c210",.T.) .And. ValPer()
		SetPrint("sm1c210",STR0001+ Space(2) + STR0006 + DtoC(mv_par01) + "  -  " + DtoC(mv_par02) ,"m1c210",220,.F.,.T.)
		
		If ValPer()
			SetDefault()
			
			RptStatus({|lEnd| CIMP(@lEnd,1)},STR0001+ Space(2) + STR0006 + DtoC(mv_par01) + "  -  " + DtoC(mv_par02) ) //'Consumo Mensal'
				
			EndPrint()
		EndIf
	EndIf
EndIf                         

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  18/07/12   º±±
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
Local oSection11

oReport:= TReport():New("SM1C210",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Consumo mensal"

oReport:SetLandScape()     //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Produto                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0025,{"SB1"},,,,,,.T.)//"Dados do Produto"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
TRCell():New(oSection1,"cProduto"     ,"SD2",STR0008                    ,/*Picture*/                 ,15               ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cDescri"      ,"SD2",STR0009                    ,/*Picture*/                 ,50               ,/*lPixel*/,{|| },,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consumo mensal                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection11:= TRSection():New(oSection1,STR0001,{"SB1"},,,,,,.T.)//"Consumo mensal"
oSection11:SetTotalInLine(.F.)
TRCell():New(oSection11,"cEspaco"      ,"SB1",STR0024                    ,""                          ,15               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData1"       ,"SD2",STR0010                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData2"       ,"SD2",STR0011                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData3"       ,"SD2",STR0012                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData4"       ,"SD2",STR0013                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData5"       ,"SD2",STR0014                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData6"       ,"SD2",STR0015                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData7"       ,"SD2",STR0016                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData8"       ,"SD2",STR0017                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData9"       ,"SD2",STR0018                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData10"      ,"SD2",STR0019                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData11"      ,"SD2",STR0020                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nData12"      ,"SD2",STR0021                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nConsMed"     ,"SD2",STR0022                    ,"@E 99,999,999,999.99"      ,17               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection11,"nEstAtual"    ,"SD2",STR0023                    ,"@E 99,999,999,999.99"      ,17               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  18/07/12   º±±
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
Local oSec11     := oReport:Section(1):Section(1)
Local nCount     := 1
Local nCnt_Mes   := 1
Local nCnt_Grp   := 1
Local aTotProd   := {}
Local aMesTot    := {}
Local aGrpPrd    := {}
Local aCabMes    := {}
Local cProd      := ""
Local cGrpPrd    := ""
Local cGrpQbr    := ""
Local nPosProd   := 0
Local nPosMes    := 0
Local nTotQtd    := 0
Local nTotMes    := 0
Local nI         := 0
Local nColMes    := 056
Local nMes		 := 1

If ValPer()
	cAliasRel := "SD2"
	
	oTotal1    := TRFunction():New(oSec11:Cell("nData1")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotal2    := TRFunction():New(oSec11:Cell("nData2")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotal3    := TRFunction():New(oSec11:Cell("nData3")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotal4    := TRFunction():New(oSec11:Cell("nData4")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotal5    := TRFunction():New(oSec11:Cell("nData5")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotal6    := TRFunction():New(oSec11:Cell("nData6")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotal7    := TRFunction():New(oSec11:Cell("nData7")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotal8    := TRFunction():New(oSec11:Cell("nData8")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotal9    := TRFunction():New(oSec11:Cell("nData9")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotal10   := TRFunction():New(oSec11:Cell("nData10")	,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotal11   := TRFunction():New(oSec11:Cell("nData11")	,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotal12   := TRFunction():New(oSec11:Cell("nData12")	,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotalCons := TRFunction():New(oSec11:Cell("nConsMed")	,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	oTotalEst  := TRFunction():New(oSec11:Cell("nEstAtual")	,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
	
	DbSelectArea("SF4")
	SF4->( DbSetOrder(1) ) 
	
	DbSelectArea("SF5")
	SF5->( DbSetOrder(1) )                   
	
	dbSelectArea(cAliasRel)
	(cAliasRel)->( dbSetOrder(1) )
	
	cFilter := 	" D2_FILIAL == '" + xFilial(cAliasRel) + "' .And. "
	cFilter +=  " DtoS(D2_EMISSAO) >= '" + Dtos(mv_par01) + "' .And. Dtos(D2_EMISSAO) <= '" + Dtos(mv_par02) + "' .And. "
	cFilter +=  " D2_CODPROD >= '" + mv_par03 + "' .And. D2_CODPROD <= '" + mv_par04 + "'  "
	If mv_par08 == 1 
		cFilter +=  ".And. D2_BASEDUP > 0"
	ElseIf mv_par08 == 2
		cFilter +=  ".And. D2_BASEDUP == 0"
	EndIf
	
	(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
	(cAliasRel)-> ( dbGoTop() )
	DbSelectArea("SF2")
	SF2->( DbSetOrder(1) ) 	
	
	DbSelectArea("SB2")
	SB2->( DbSetOrder(1) )
	DbSelectArea("SB1")
	SB1->(DbSetOrder(1) )
	
	Feed_array(cAliasRel,@aTotProd,@aMesTot,@aCabMes,@aGrpPrd,.T.)
	
	cAliasRel := "SD3"
	
	dbSelectArea(cAliasRel)
	(cAliasRel)->( dbSetOrder(1) )
	
	cFitUsrD3 := IIF(!Empty(oReport:Section(1):GetAdvplExp('SD3')),".And." + ("SD3->("+oReport:Section(1):GetAdvplExp('SD3')+")"),"")
	
	cFilter := 	" D3_FILIAL == '" + xFilial(cAliasRel) + "' .And. "
	cFilter +=  " DtoS(D3_EMISSAO) >= '" + Dtos(mv_par01) + "' .And. Dtos(D3_EMISSAO) <= '" + Dtos(mv_par02) + "' .And. "
	cFilter +=  " D3_CODPROD >= '" + mv_par03 + "' .And. D3_CODPROD <= '" + mv_par04 + "'  .And. "
	cFilter +=  " D3_OP <> ' ' " + cFitUsrD3
	
	(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
	(cAliasRel)-> ( dbGoTop() )
	
	Feed_array(cAliasRel,@aTotProd,@aMesTot,@aCabMes,@aGrpPrd,.T.)
	
	If mv_par07 == 1
		ASort(aTotProd,,,{|x,y| x[4]+x[1]< y[4]+y[1] })
	Else
		ASort(aTotProd,,,{|x,y| x[1]< y[1] })
	EndIf
	
	ASort(aCabMes,,,{|x,y| x[1]< y[1] })
	
	ASort(aGrpPrd,,,{|x,y| x[1]+x[2]< y[1]+y[2] })
	ASort(aMesTot,,,{|x,y| x[1]+x[2]< y[1]+y[2] })
	
	oSec11:Cell("cEspaco"):SetTitle("")
	
	For nCount := 1 To Len(aCabMes)
		If aCabMes[nCount,1] <> 'zEstoque'
			oSec11:Cell("nData"+cValToChar(nMes)):SetTitle(Substr(aCabMes[nCount,1],6,2) + "/" + Substr(aCabMes[nCount,1],1,4))
			nTotMes++
			nMes++
		EndIf
	Next nCount
	
	For nI := nMes To 12
		oSec11:Cell("nData"+cValToChar(nI)):Disable()
	Next nI
	nMes = 1
	
	nCount := 1
	
	If mv_par07 == 2
		oSec11:SetTotalText(Strtran(STR0003,":",""))
		oReport:aFunction[1]:lEndSection  := .F.
		oReport:aFunction[2]:lEndSection  := .F.
		oReport:aFunction[3]:lEndSection  := .F.
		oReport:aFunction[4]:lEndSection  := .F.
		oReport:aFunction[5]:lEndSection  := .F.
		oReport:aFunction[6]:lEndSection  := .F.
		oReport:aFunction[7]:lEndSection  := .F.
		oReport:aFunction[8]:lEndSection  := .F.
		oReport:aFunction[9]:lEndSection  := .F.
		oReport:aFunction[10]:lEndSection := .F.
		oReport:aFunction[11]:lEndSection := .F.
		oReport:aFunction[12]:lEndSection := .F.
		oReport:aFunction[13]:lEndSection := .F.
		oReport:aFunction[14]:lEndSection := .F.
	EndIf
	
	(cAliasRel)->( DbGoTop() )
	SB1->(DbGoTop())
	
	Do While nCount <= Len(aTotProd)
		
		cGrpPrd := aTotProd[nCount,4]
		
		oSec1:Init()
		oSec1:Cell("cProduto"):SetValue(aTotProd[nCount,1])
		oSec1:Cell("cDescri"):SetValue(aTotProd[nCount,3])
		
		
		SB1->( DbSeek(xFilial("SB1")+aTotProd[nCount,1]) )
		
		oReport:SkipLine(1)
		oSec1:PrintLine()
		oSec11:Init()
		
		nPosMes := Ascan( aMesTot, { |x| x[1] == aTotProd[nCount,1]  } )
		If nPosMes > 0
			nCnt_Mes := 0
			cProd    := aMesTot[nPosMes,1]
			Do While cProd == aMesTot[nPosMes,1]
				If aMesTot[nPosMes+nCnt_Mes,2] <> "zEstoque"
					oSec11:Cell("nData" + cValToChar(nCnt_Mes+1)):SetValue(aMesTot[nPosMes+nCnt_Mes,3])
					nTotQtd += aMesTot[nPosMes+nCnt_Mes,3]
				EndIf
				nCnt_Mes++
				If nPosMes+nCnt_Mes <= Len(aMesTot)
					cProd := aMesTot[nPosMes+nCnt_Mes,1]
				Else
					cProd := ''
				EndIf
			EndDo
		EndIf
		nCnt_Mes--
		oSec11:Cell("nConsMed"):SetValue(nTotQtd/nTotMes)
	
		nCnt_Mes++
		nPosProd := Ascan( aMesTot, { |x| x[1] == aMesTot[nPosMes,1] .And. X[2] == 'zEstoque' } )
		oSec11:Cell("nEstAtual"):SetValue(aMesTot[nPosprod,3])
		
		nTotQtd := 0
		nCount++
		If mv_par07 == 1 .And. ( nCount > Len(aTotProd) .Or. cGrpPrd <> aTotProd[nCount,4] )
			nPosMes := Ascan( aGrpPrd, { |x| x[1] == cGrpPrd } )
			If nPosMes > 0
				nCnt_Grp := 0
				cGrpQbr  := aGrpPrd[nPosMes,1]
				
				oSec11:PrintLine()
				oSec11:SetTotalText(STR0007 + Iif(Empty(cGrpQbr),STR0005,cGrpQbr) + " - " + Strtran(STR0003,":",""))
				oSec11:Finish()
	
				Do While cGrpQbr == aGrpPrd[nPosMes,1]
					If aGrpPrd[nPosMes+nCnt_Grp,2] <> "zEstoque"
						oSec11:Cell("nData" + cValToChar(nCnt_Grp+1)):SetValue(aGrpPrd[nPosMes+nCnt_Grp,3])
						nTotQtd += aGrpPrd[nPosMes+nCnt_Grp,3]
					EndIf
					nCnt_Grp++
					If nPosMes+nCnt_Grp <= Len(aGrpPrd)
						cGrpQbr := aGrpPrd[nPosMes+nCnt_Grp,1]
					Else
						cGrpQbr := ''
					EndIf
				EndDo
				nCnt_Grp--
				oSec11:Cell("nConsMed"):SetValue(nTotQtd/nTotMes)
				nCnt_Grp++
				nTotQtd := 0
				nPosMes := Ascan( aGrpPrd, { |x| x[1] == cGrpPrd .And. x[2] == 'zEstoque' } )
				oSec11:Cell("nEstAtual"):SetValue(aGrpPrd[nPosMes,3])
			Else
				oSec11:PrintLine()
			EndIf
		Else
			oSec11:PrintLine()
		EndIf
		
	
	EndDo
	oSec11:Finish()
	oSec1:Finish()
	
	SD2->( DbClearFilter() )
	SD3->( DbClearFilter() )
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1c210  ³ Autor ³ Wellington A Santos   ³ Data ³29/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Media Quantidade faturada                                  ³±±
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
Static Function CIMP(lEnd)

Local nLin      := 80             
Local nCount    := 1
Local nCnt_Mes  := 1
Local nCnt_Grp  := 1
Local aTotProd  := {}
Local aMesTot   := {}
Local aGrpPrd   := {}
Local cProd     := ""
Local nPosProd  := 0
Local nPosMes   := 0
Local cCabc     := ""
Local aCabMes   := {}
Local cGrpPrd   := ""
Local nColMes   := 011
Local nTotQtd   := 0
Local nTotMes   := 0
Local nSpaco    := 15
local nI        := 0

cAliasRel := "SD2"

DbSelectArea("SF4")
SF4->( DbSetOrder(1) )                   

dbSelectArea(cAliasRel)
(cAliasRel)->( dbSetOrder(1) )

cFilter := 	" D2_FILIAL == '" + xFilial(cAliasRel) + "' .And. "
cFilter +=  " DtoS(D2_EMISSAO) >= '" + Dtos(mv_par01) + "' .And. Dtos(D2_EMISSAO) <= '" + Dtos(mv_par02) + "' .And. "
cFilter +=  " D2_CODPROD >= '" + mv_par03 + "' .And. D2_CODPROD <= '" + mv_par04 + "'  "
If mv_par08 == 1 
	cFilter +=  ".And. D2_BASEDUP > 0"
ElseIf mv_par08 == 2
	cFilter +=  ".And. D2_BASEDUP == 0"
EndIf

(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasRel)-> ( dbGoTop() )
DbSelectArea("SF2")
SF2->( DbSetOrder(1) ) 	

DbSelectArea("SB2")
SB2->( DbSetOrder(1) )
DbSelectArea("SB1")
SB1->(DbSetOrder(1) )

Feed_array(cAliasRel,@aTotProd,@aMesTot,@aCabMes,@aGrpPrd)

If !lEnd
	cAliasRel := "SD3"
	
	dbSelectArea(cAliasRel)
	(cAliasRel)->( dbSetOrder(1) )
	
	cFilter := 	" D3_FILIAL == '" + xFilial(cAliasRel) + "' .And. "
	cFilter +=  " DtoS(D3_EMISSAO) >= '" + Dtos(mv_par01) + "' .And. Dtos(D3_EMISSAO) <= '" + Dtos(mv_par02) + "' .And. "
	cFilter +=  " D3_CODPROD >= '" + mv_par03 + "' .And. D3_CODPROD <= '" + mv_par04 + "'  .And. "
	cFilter +=  " D3_OP <> ' ' "
	
	(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
	(cAliasRel)-> ( dbGoTop() )
	
	Feed_array(cAliasRel,@aTotProd,@aMesTot,@aCabMes,@aGrpPrd)
EndIf

If mv_par07 == 1
	ASort(aTotProd,,,{|x,y| x[4]+x[1]< y[4]+y[1] })
Else
	ASort(aTotProd,,,{|x,y| x[1]< y[1] })
EndIf

ASort(aCabMes,,,{|x,y| x[1]< y[1] })

ASort(aGrpPrd,,,{|x,y| x[1]+x[2]< y[1]+y[2] })
ASort(aMesTot,,,{|x,y| x[1]+x[2]< y[1]+y[2] })


For nCount := 1 To Len(aCabMes)
	If aCabMes[nCount,1] <> 'zEstoque'
		cCabc  += Space(8) + Substr(aCabMes[nCount,1],6,2) + "/" + Substr(aCabMes[nCount,1],1,4)
		nTotMes++
	EndIf
Next nCount

nCount := 1
Do While nCount <= Len(aTotProd) .And. !lEnd
	cGrpPrd := aTotProd[nCount,4]
	If nLin > 60
		nLin := Cabec(,Space(8)+cCabc+STR0004,,"sm1c210")+1
	EndIf
	//Produto        Descricao                                                                                               99/9999    99/9999  Cons.Medio  Est.Atual
	//XXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  99999,999  99999,999   99999,999  99999,999
	//12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	//         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20
	
	@ nLin,001 PSay STR0008+":"
	@ nLin,010 PSay aTotProd[nCount,1]
	@ nLin,027 PSay STR0009+":"
	@ nLin,038 PSay aTotProd[nCount,3]
	nLin+=2

	nPosMes := Ascan( aMesTot, { |x| x[1] == aTotProd[nCount,1]  } )
	If nPosMes > 0
		nCnt_Mes := 0
		cProd    := aMesTot[nPosMes,1]
		Do While cProd == aMesTot[nPosMes,1]
			If aMesTot[nPosMes+nCnt_Mes,2] <> "zEstoque"
				@ nLin,nColMes + ( nCnt_Mes * nSpaco ) PSay Transform(aMesTot[nPosMes+nCnt_Mes,3],"@E 99,999,999.99")
				nTotQtd += aMesTot[nPosMes+nCnt_Mes,3]
			EndIf
			nCnt_Mes++
			If nPosMes+nCnt_Mes <= Len(aMesTot)
				cProd := aMesTot[nPosMes+nCnt_Mes,1]
			Else
				cProd := ''
			EndIf
		EndDo
	EndIf
	nCnt_Mes--
	@ nLin, nColMes + ( nCnt_Mes * nSpaco ) Psay Transform(nTotQtd/nTotMes,"@E 999,999,999.99")

	nCnt_Mes++
	nPosProd := Ascan( aMesTot, { |x| x[1] == aMesTot[nPosMes,1] .And. X[2] == 'zEstoque' } )
	@ nLin, nColMes + ( nCnt_Mes * nSpaco ) Psay Transform(aMesTot[nPosprod,3],"@E 999,999,999.99")
	nLin++
	nCount++
	nTotQtd := 0
	If nLin > 60
		nLin := Cabec(,Space(8)+cCabc+STR0004,,"sm1c210")+1
	EndIf
	If mv_par07 == 1 .And. ( nCount > Len(aTotProd) .Or. cGrpPrd <> aTotProd[nCount,4] )
		nPosMes := Ascan( aGrpPrd, { |x| x[1] == cGrpPrd } )
		If nPosMes > 0
			nCnt_Grp := 0
			cGrpQbr  := aGrpPrd[nPosMes,1]

			@ nLin,000 Psay __PrtThinLine() 
			nLin++
			@ nLin,000 PSay STR0007 + Iif(Empty(cGrpQbr),STR0005,SubStr(cGrpQbr,1,5))// + " - " + STR0003   // "Total:"

			Do While cGrpQbr == aGrpPrd[nPosMes,1]
				If aGrpPrd[nPosMes+nCnt_Grp,2] <> "zEstoque"
					@ nLin,nColMes + ( nCnt_Grp * nSpaco ) PSay Transform(aGrpPrd[nPosMes+nCnt_Grp,3],"@E 99,999,999.99")
					nTotQtd += aGrpPrd[nPosMes+nCnt_Grp,3]
				EndIf
				nCnt_Grp++
				If nPosMes+nCnt_Grp <= Len(aGrpPrd)
					cGrpQbr := aGrpPrd[nPosMes+nCnt_Grp,1]
				Else
					cGrpQbr := ''
				EndIf
			EndDo
			nCnt_Grp--
			@ nLin, nColMes  + ( nCnt_Grp * nSpaco ) Psay Transform(nTotQtd/nTotMes,"@E 999,999,999.99")
			nCnt_Grp++
			nTotQtd := 0
			nPosMes := Ascan( aGrpPrd, { |x| x[1] == cGrpPrd .And. x[2] == 'zEstoque' } )			
			@ nLin, nColMes + ( nCnt_Grp * nSpaco ) Psay Transform(aGrpPrd[nPosMes,3],"@E 999,999,999.99")
			nLin++
			nLin++
		EndIf
	EndIf
	nLin++
EndDo
If Len(aCabMes) > 0
	If nLin > 60
		nLin := Cabec(,Space(8)+cCabc+STR0004,,"sm1c210")+1
	EndIf
	nCnt_Grp := 0
	@ nLin,000 Psay __PrtThinLine() 
	nLin++
	@ nLin,001 PSay STR0003   // "Total:"
	nPosMes := 1
	Do While nCnt_Grp < Len(aCabMes)
		If aCabMes[nPosMes+nCnt_Grp,1] <> "zEstoque"
			@ nLin,nColMes + ( nCnt_Grp * nSpaco ) PSay Transform(aCabMes[nPosMes+nCnt_Grp,2],"@E 99,999,999.99")
			nTotQtd += aCabMes[nPosMes+nCnt_Grp,2]
		EndIf
		nCnt_Grp++
	EndDo
	nCnt_Grp--
	@ nLin, nColMes + ( nCnt_Grp * nSpaco ) Psay Transform(nTotQtd/nTotMes,"@E 999,999,999.99")
	nCnt_Grp++
	
	nPosMes := Ascan( aCabMes, { |x| x[1] == 'zEstoque' } )			
	@ nLin, nColMes + ( nCnt_Grp * nSpaco ) Psay Transform(aCabMes[nPosMes,2],"@E 999,999,999.99")

EndIf
SD2->( DbClearFilter() )
SD3->( DbClearFilter() )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…ao    ³Feed_array³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…ao ³ Cria os arrays para serem utilizados nas fucoes CIMP       ³±±
±±³          ³ e ReportPrint                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Feed_array(cAliasRel,aTotProd,aMesTot,aCabMes,aGrpPrd,lTReport)
Local nPosProd := 0
Local nPosMes  := 0
Local cData    := ''
Local cCodPro  := ''
Local nQtd     := ''
Local cDesPro  := ''
Local cGrpPrd  := ''
Local nCount   := 0
Local nCnt_mes := 0	
Local nQtdAtu  := 0
Local lNewProd := .F.

Default lTReport := .F.

Do While (cAliasRel)-> ( !Eof() ) 
	//nao permite que o numero de meses exceta 12 ( esta 13 pois a coluna de estoque e gravada no mesmo array
	If Len(aCabMes) <= 13
		If cAliasRel == "SD2"
			If SF2->( MsSeek(xFilial("SF2")+(cAliasRel)->(D2_DOC+D2_SERIE+D2_PESSOA) ) ) .And. SF2->F2_STATUS == "2"
				(cAliasRel)->( DbSkip() )
				Loop
			EndIf
			If SF4->( MsSeek(xFilial("SF4") + SD2->D2_TES ) .And. F4_ESTOQUE == "2" )
				(cAliasRel)->( DbSkip() )
				Loop
			EndIf
			
			cData   := AllTrim(Str(Year(SD2->D2_EMISSAO))) + "/" + AllTrim(StrZero(Month(SD2->D2_EMISSAO),2))
			cCodPro := SD2->D2_CODPROD
			nQtd    := SD2->D2_QUANT
			cDesPro := Substr(SD2->D2_DESCRI,1,40)
		ElseIf cAliasRel == "SD3"
			If SD3->D3_ESTORNO == "1" .Or. (SF5->(DBSeek(xFilial("SF5") + SD3->D3_CODTM)) .And. !("2"$SF5->F5_TIPO))
				(cAliasRel)->( DbSkip() )
				Loop
			EndIf
			
			cData   := AllTrim(Str(Year(SD3->D3_EMISSAO))) + "/" + AllTrim(StrZero(Month(SD3->D3_EMISSAO),2))
			cCodPro := SD3->D3_CODPROD
			nQtd    := SD3->D3_QUANT
			cDesPro := Substr(SD3->D3_DESCRI,1,40)
			
		EndIf
	
	   If SB1->( MsSeek(xFilial("SB1") + cCodPro ) )
			If lTReport
				lReport := IIF(!Empty(oReport:Section(1):GetAdvplExp('SB1')),&('SB1->('+oReport:Section(1):GetAdvplExp('SB1')+')'),.T.)
			EndIf
			If SB1->B1_CODGRP < mv_par05 .Or. SB1->B1_CODGRP > mv_par06 
				(cAliasRel)->( DbSkip() )
				Loop
			EndIf
			If lTReport .And. !lReport
				(cAliasRel)->( DbSkip() )
				Loop
			EndIf
		EndIf
		
		//busco o saldo em estoque e o custo medio
		nQtdAtu := SmSldLot(xFilial("SB2"),SB1->B1_CODPROD,,,)
		cGrpPrd := SB1->B1_CODGRP
	
		//guardo total por produto
		nPosProd := Ascan( aTotProd, { |x| x[1] == cCodPro  } )
		If nPosProd == 0
			Aadd( aTotProd, { cCodPro, nQtd, cDesPro, cGrpPrd} )
		Else
			aTotProd[nPosProd,2] += nQtd
		EndIf
	
		//guardo o total por produto e por mes
		nPosMes := Ascan( aMesTot, { |x| x[1] == cCodPro .And. X[2] == cData } )
		If nPosMes == 0
			Aadd( aMesTot, { cCodPro, cData, nQtd  } )
		Else
			aMesTot[nPosMes,3] += nQtd
		EndIf
		
		//guardo o total por produto e por mes de estoque
		nPosMes := Ascan( aMesTot, { |x| x[1] == cCodPro .And. X[2] == 'zEstoque' } )
		If nPosMes == 0
			Aadd( aMesTot, { cCodPro, 'zEstoque', nQtdAtu  } )

			//guardo o total por produto e por mes de estoque
			nPosMes := Ascan( aCabMes, { |x| x[1] == 'zEstoque' } )
			If nPosMes == 0
				Aadd( aCabMes, { 'zEstoque', nQtdAtu  } )
			Else
				aCabMes[nPosMes,2] += nQtdAtu
			EndIf	
			lNewProd := .T.
		Else
			lNewProd := .F.
		EndIf
	
		//guardo o total dos meses
		nPosMes := Ascan( aCabMes, { |x| x[1] == cData } )
		If nPosMes == 0
			Aadd( aCabMes, { cData,nQtd } )
		Else
			aCabMes[nPosMes,2] += nQtd
		EndIf
		
		//caso haja quebra por grupo de produtos guardo o total do grupo/mes
		If mv_par07 == 1
			//guardo o total por produto e por mes
			nPosProd := Ascan( aGrpPrd, { |x| x[1] == cGrpPrd .And. X[2] == cData } )
			If nPosProd == 0
				Aadd( aGrpPrd, { cGrpPrd, cData, nQtd  } )
			Else
				aGrpPrd[nPosProd,3] += nQtd
			EndIf
	
			If lNewProd
				nPosProd := Ascan( aGrpPrd, { |x| x[1] == cGrpPrd .And. X[2] == 'zEstoque' } )
				If nPosProd == 0
					Aadd( aGrpPrd, { cGrpPrd, 'zEstoque', nQtdAtu } )
				Else
					aGrpPrd[nPosProd,3] += nQtdAtu
				EndIf
			EndIf
		EndIf
	EndIf
	(cAliasRel)->( DbSkip() )

EndDo                               

For nCount := 1 To Len(aTotProd)

	For nCnt_mes := 1 To Len(aCabMes)
		nPosMes := Ascan( aMesTot, { |x| x[1] == aTotProd[nCount,1] .And. X[2] == aCabMes[nCnt_mes,1] } )
		If nPosMes == 0
			Aadd( aMesTot, { aTotProd[nCount,1], aCabMes[nCnt_mes,1] ,  0 } )	
		EndIf

		nPosMes := Ascan( aGrpPrd, { |x| x[1] == aTotProd[nCount,4] .And. X[2] == aCabMes[nCnt_mes,1] } )
		If nPosMes == 0
			Aadd( aGrpPrd, { aTotProd[nCount,4], aCabMes[nCnt_mes,1] ,  0 } )	
		EndIf
	Next nCnt_mes

	nPosMes := Ascan( aMesTot, { |x| x[1] == aTotProd[nCount,1] .And. X[2] == 'zEstoque' } )
	If nPosMes == 0
		Aadd( aMesTot, { aTotProd[nCount,1], 'zEstoque' ,  0 } )	
	EndIf

	nPosMes := Ascan( aGrpPrd, { |x| x[1] == aTotProd[nCount,4] .And. X[2] == 'zEstoque' } )
	If nPosMes == 0
		Aadd( aGrpPrd, { aTotProd[nCount,4], 'zEstoque' ,  0 } )	
	EndIf

Next nCount
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ValPer
Função que verifica se o período do relatório é maior que 365 dias (12 meses)

@return nil
@author rodrigo.simoes
@since 24/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ValPer()
Local lRet       := .T.

If mv_par02 - mv_par01 > 365  
	lRet := .F.
	Help(2,"PERIODO",STR0033,STR0034) // 'O período informado não pode ser maior  que 12 meses.' ## 'Informe um período de até 12 meses.'
EndIf

Return lRet
