#INCLUDE "sm4c270.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM4C270  ³ Autor ³ Wellington A Santos   ³ Data ³29/10/2009³±±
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
Function SM4C270()
Local cPerg      := "M4C270"
Local aPerg := 		{;
					{cPerg,"01",STR0026,STR0026,STR0026,"mv_ch1","D",08,0,0,"G","","mv_par01","","","","01/01/10","","","","","","","","","","","","","","","","","","","","",""},;
					{cPerg,"02",STR0027,STR0027,STR0027,"mv_ch2","D",08,0,0,"G","","mv_par02","","","","31/12/10","","","","","","","","","","","","","","","","","","","","",""},;
					{cPerg,"03",STR0038,STR0038,STR0038,"mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SAL"},; //"Do Cliente         ?"
					{cPerg,"04",STR0039,STR0039,STR0039,"mv_ch4","C",6,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAL"},; //"Ate o Cliente      ?"
					{cPerg,"05",STR0028,STR0028,STR0028,"mv_ch5","C",15,0,0,"G","","mv_par05"," "," "," ","               "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"},;
					{cPerg,"06",STR0029,STR0029,STR0029,"mv_ch6","C",15,0,0,"G","","mv_par06"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"},;
					{cPerg,"07",STR0037,STR0037,STR0037,"mv_ch7","N",1,0,1, "C","" ,"mv_par07","Valor","Valor","Valor","","","Quantidade","Quantidade","Quantidade","","","","","","","","","","","","","","","","",""},; //"Curva Por          ?"
					{cPerg,"08",STR0040,STR0040,STR0040,"mv_ch8","C",2,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""},; //"Do Armazem         ?"
					{cPerg,"09",STR0041,STR0041,STR0041,"mv_ch9","C",2,0,0,"G","","mv_par09","","","","ZZ","","","","","","","","","","","","","","","","","","","","",""},; //"Ate Armazem         ?"
					{cPerg,"10",STR0030,STR0030,STR0030,"mv_cha","C",04,0,0,"G","","mv_par10"," "," "," ",SPACE(04) ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"},;
					{cPerg,"11",STR0031,STR0031,STR0031,"mv_chb","C",04,0,0,"G","","mv_par11"," "," "," ","ZZZZ"    ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"},;
					{cPerg,"12",STR0042,STR0042,STR0042,"mv_chc","N",1,0,1, "C","" ,"mv_par12","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""},; //"Valor Bruto        ?"
					{cPerg,"13",STR0036,STR0036,STR0036,"mv_chd","N",1,0,1,"C","" ,"mv_par13","Sim","Sim","Sim","Sim","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""},; //"Abate Devolucao    ?"
					{cPerg,"14",STR0043,STR0043,STR0043,"mv_che","C",30,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","SF4"},; //"Informe o TES  ?"
					{cPerg,"15",STR0045,STR0045,STR0045,"mv_chf","C",04,0,0,"G","","mv_par15"," "," "," ",SPACE(04) ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""},;
					{cPerg,"16",STR0046,STR0046,STR0046,"mv_chg","C",04,0,0,"G","","mv_par16"," "," "," ","ZZZZ"    ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""},;
					{cPerg,"17",STR0047,STR0047,STR0047,"mv_chh","N",1,0,1,"C","" ,"mv_par17","Não","Não","Não","Não","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""};
					} 

CreateSX1(aPerg)
If Pergunte(cPerg,.T.) .And. ValPer()
	//ÚÄÄCIÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M4C270")
	oReport:PrintDialog()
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

//oReport:= TReport():New("SM4C270",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,)//"Consumo mensal"
oReport:= TReport():New("SM4C270",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Consumo mensal"


oReport:SetLandScape()     //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consumo mensal                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//oSection1:= TRSection():New(oReport,,{"SB1"},,,.F.,,,)//"Consumo mensal"
oSection1:= TRSection():New(oReport,STR0001,{"SB1"},,,,,,.T.)//"Consumo mensal"
oSection1:SetTotalInLine(.F.)
TRCell():New(oSection1,"cProduto"     ,"SD2",STR0008                    ,/*Picture*/                 ,15               ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cDescri"      ,"SD2",STR0009                    ,/*Picture*/                 ,50               ,/*lPixel*/,{|| },,.T.)
TRCell():New(oSection1,"nData1"       ,"SD2",STR0010                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nData2"       ,"SD2",STR0011                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nData3"       ,"SD2",STR0012                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nData4"       ,"SD2",STR0013                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nData5"       ,"SD2",STR0014                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nData6"       ,"SD2",STR0015                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nData7"       ,"SD2",STR0016                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nData8"       ,"SD2",STR0017                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nData9"       ,"SD2",STR0018                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nData10"      ,"SD2",STR0019                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nData11"      ,"SD2",STR0020                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nData12"      ,"SD2",STR0021                    ,"@E 99,999,999.99"          ,13               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nQtdTotal"    ,"SD2",STR0044                    ,"@E 99,999,999,999.99"      ,17               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nConsMed"     ,"SD2",STR0022                    ,"@E 99,999,999,999.99"      ,17               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nEstAtual"    ,"SD2",STR0023                    ,"@E 99,999,999,999.99"      ,17               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")

TRFunction():New(oSection1:Cell("nData1")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nData2")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nData3")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nData4")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nData5")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nData6")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nData7")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nData8")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nData9")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nData10")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nData11")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nData12")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nQtdTotal")	,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nConsMed")		,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nEstAtual")	,/* cID */,"SUM",,"",/*Picture*/,/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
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
Local oSec1     := oReport:Section(1)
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
	
	DbSelectArea("SF4")
	SF4->( DbSetOrder(1) ) 
	
	DbSelectArea("SF5")
	SF5->( DbSetOrder(1) )                   
	
	dbSelectArea(cAliasRel)
	(cAliasRel)->( dbSetOrder(1) )
	
	cFilter    := " D2_FILIAL == '" + xFilial("SD2") + "' .And. "
	cFilter    += " DtoS(D2_EMISSAO) >= '" + Dtos(mv_par01) + "' .And. Dtos(D2_EMISSAO) <= '" + Dtos(mv_par02) + "' .And. "
	cFilter    += " D2_PESSOA  >= '" + mv_par03 + "' .And. D2_PESSOA  <= '" + mv_par04 + "' .And. "
	cFilter    += " D2_CODPROD >= '" + mv_par05 + "' .And. D2_CODPROD <= '" + mv_par06 + "' .And. "
	cFilter    += " D2_LOCAL   >= '" + mv_par08 + "' .And. D2_LOCAL   <= '" + mv_par09 + "' .And. "
	cFilter    += " D2_FILORIG   >= '" + mv_par15 + "' .And. D2_FILORIG   <= '" + mv_par16 + "' .And. "
	If !Empty(mv_par14)
		cFilter    += " D2_TES     $ '" + mv_par14 + "' .And. "
	EndIf
	If mv_par17 == 1
		cFilter    += " D2_TIPO == '1'"
	Else
		cFilter    += " (D2_TIPO == '1' .OR. D2_TIPO == '3' .OR. D2_TIPO >= '6')"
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
	
	ASort(aTotProd,,,{|x,y| x[6] > y[6] })
	
	ASort(aCabMes,,,{|x,y| x[1]< y[1] })
	
	ASort(aGrpPrd,,,{|x,y| x[1]+x[2]< y[1]+y[2] })
	ASort(aMesTot,,,{|x,y| x[1]+x[2]< y[1]+y[2] })

	For nCount := 1 To Len(aCabMes)
		If aCabMes[nCount,1] <> 'zEstoque'
			oSec1:Cell("nData"+cValToChar(nMes)):SetTitle(Substr(aCabMes[nCount,1],6,2) + "/" + Substr(aCabMes[nCount,1],1,4))
			nTotMes++
			nMes++
		EndIf
	Next nCount

	If MV_PAR07 == 1// por valor
		oSec1:Cell("nQtdTotal"):SetTitle("Valor Total")
	EndIf
	
	For nI := nMes To 12
		oSec1:Cell("nData"+cValToChar(nI)):Disable()
	Next nI
	nMes = 1
	
	nCount := 1
	
	(cAliasRel)->( DbGoTop() )
	SB1->(DbGoTop())
	
	Do While nCount <= Len(aTotProd)
		
		cGrpPrd := aTotProd[nCount,4]

		oSec1:Init()
		oSec1:Cell("cProduto"):SetValue(aTotProd[nCount,1])
		oSec1:Cell("cDescri"):SetValue(aTotProd[nCount,3])
		
		
		SB1->( DbSeek(xFilial("SB1")+aTotProd[nCount,1]) )

		nPosMes := Ascan( aMesTot, { |x| x[1] == aTotProd[nCount,1]  } )
		If nPosMes > 0
			nCnt_Mes := 0
			cProd    := aMesTot[nPosMes,1]
			Do While cProd == aMesTot[nPosMes,1]
				If aMesTot[nPosMes+nCnt_Mes,2] <> "zEstoque"
					oSec1:Cell("nData" + cValToChar(nCnt_Mes+1)):SetValue(aMesTot[nPosMes+nCnt_Mes,3])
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
		
		oSec1:Cell("nConsMed"):SetValue(nTotQtd/nTotMes)
	
		nCnt_Mes++
		nPosProd := Ascan( aMesTot, { |x| x[1] == aMesTot[nPosMes,1] .And. X[2] == 'zEstoque' } )

		oSec1:Cell("nQtdTotal"):SetValue(nTotQtd)
		oSec1:Cell("nEstAtual"):SetValue(aMesTot[nPosprod,3])
		
		nTotQtd := 0
		nCount++

		oSec1:PrintLine()
	
	EndDo
	oSec1:Finish()
	
	SD2->( DbClearFilter() )
	SD3->( DbClearFilter() )
EndIf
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
Local nTotFat  := 0
Local nTotQtd  := 0
Local cData    := ''
Local cCodPro  := ''
Local nQtd     := ''
Local cDesPro  := ''
Local cGrpPrd  := ''
Local nCount   := 0
Local nCnt_mes := 0	
Local nQtdAtu  := 0
Local nValBrut := 0
Local aAbateDev := {}

Local lNewProd := .F.

Default lTReport := .F.

Do While (cAliasRel)-> ( !Eof() ) 
	//nao permite que o numero de meses exceta 12 ( esta 13 pois a coluna de estoque e gravada no mesmo array
	If Len(aCabMes) <= 13
		If cAliasRel == "SD2"
			cCodPro := SD2->D2_CODPROD
			If SF2->( MsSeek(xFilial("SF2")+(cAliasRel)->(D2_DOC+D2_SERIE+D2_PESSOA) ) ) .And. SF2->F2_STATUS == "2"
				(cAliasRel)->( DbSkip() )
				Loop
			EndIf

			If SF4->( MsSeek(xFilial("SF4") + SD2->D2_TES ) .And. SF4->F4_DUPLIC <> "1" )
				(cAliasRel)->( DbSkip() )
				Loop
			EndIf
			
		   If SB1->( MsSeek(xFilial("SB1") + cCodPro ) )
				If lTReport
					lReport := IIF(!Empty(oReport:Section(1):GetAdvplExp('SB1')),&('SB1->('+oReport:Section(1):GetAdvplExp('SB1')+')'),.T.)
				EndIf
				If SB1->B1_CODGRP < mv_par10 .Or. SB1->B1_CODGRP > mv_par11
					(cAliasRel)->( DbSkip() )
					Loop
				EndIf
				If lTReport .And. !lReport
					(cAliasRel)->( DbSkip() )
					Loop
				EndIf
			EndIf
			
			cData   := AllTrim(Str(Year(SD2->D2_EMISSAO))) + "/" + AllTrim(StrZero(Month(SD2->D2_EMISSAO),2))
			cDesPro := Substr(SD2->D2_DESCRI,1,40)
		
			If MV_PAR07 == 1// por valor
				If mv_par12 == 1 //valores com impostos?
					nQtd := (cAliasRel)->D2_VALBRUT
				ElseIf mv_par12 == 2
					nQtd := (cAliasRel)->D2_TOTAL
				EndIf
				
			ElseIf MV_PAR07 == 2// por quantidade
				nQtd    := SD2->D2_QUANT
			EndIf
			
			If mv_par13 == 1 //Abate devolução
				aAbateDev := SmAbateDev((cAliasRel)->D2_DOC, ;
										(cAliasRel)->D2_SERIE,;
										(cAliasRel)->D2_PESSOA,;
										(cAliasRel)->D2_CODPROD,;
										(cAliasRel)->D2_ITEM)
			EndIf
			
			If !Empty(aAbateDev) //Subtrai o valor devolvido
				If MV_PAR07 == 1// por valor
					nQtd	  -= aAbateDev[1][1]				
				ElseIf MV_PAR07 == 2// por quantidade
					nQtd      -= aAbateDev[1][2]				
				EndIf
			EndIf
	
			nTotQtd += nQtd
		EndIf		
	
		//busco o saldo em estoque e o custo medio
		nQtdAtu := SmSldLot(xFilial("SB2"),SB1->B1_CODPROD,,,)
		cGrpPrd := SB1->B1_CODGRP
	
		//guardo total por produto
		nPosProd := Ascan( aTotProd, { |x| x[1] == cCodPro  } )
		If nPosProd == 0
			Aadd( aTotProd, { cCodPro, nQtd, cDesPro, cGrpPrd, nValBrut, 0} )
		Else
			aTotProd[nPosProd,2] += nQtd
			aTotProd[nPosProd,5] += nValBrut
		EndIf
	
		//guardo o total por produto e por mes
		nPosMes := Ascan( aMesTot, { |x| x[1] == cCodPro .And. X[2] == cData } )
		If nPosMes == 0
			Aadd( aMesTot, { cCodPro, cData, nQtd, nValBrut } )
		Else
			aMesTot[nPosMes,3] += nQtd
			aMesTot[nPosMes,4] += nValBrut
		EndIf
		
		//guardo o total por produto e por mes de estoque
		nPosMes := Ascan( aMesTot, { |x| x[1] == cCodPro .And. X[2] == 'zEstoque' } )
		If nPosMes == 0
			Aadd( aMesTot, { cCodPro, 'zEstoque', nQtdAtu, nQtd, nValBrut  } )

			//guardo o total por produto e por mes de estoque
			nPosMes := Ascan( aCabMes, { |x| x[1] == 'zEstoque' } )
			If nPosMes == 0
				Aadd( aCabMes, { 'zEstoque', nQtdAtu, nQtd, nValBrut   } )
			Else
				aCabMes[nPosMes,2] += nQtdAtu
				aCabMes[nPosMes,3] += nQtd
				aCabMes[nPosMes,4] += nValBrut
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

For nCount := 1 To Len(aTotProd)
	aTotProd[nCount,6] := ( aTotProd[nCount,2] /  nTotQtd) * 100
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
