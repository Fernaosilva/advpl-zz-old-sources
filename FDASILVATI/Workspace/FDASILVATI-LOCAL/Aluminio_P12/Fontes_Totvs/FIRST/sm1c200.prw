#INCLUDE "sm1c200.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1c200  ³ Autor ³ Wellington A Santos   ³ Data ³29/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Curva ABC                                                  ³±±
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
Function sm1c200()
Local cPerg      := "m1c200"
Local aPerg      := 	{;
						{cPerg,"01",STR0007,STR0007,STR0007,"mv_ch1","D",8,0,0,"G","","mv_par01","","","","01/01/09","","","","","","","","","","","","","","","","","","","","",""},; //"De Emissao         ?"
						{cPerg,"02",STR0008,STR0008,STR0008,"mv_ch2","D",8,0,0,"G","","mv_par02","","","","31/12/09","","","","","","","","","","","","","","","","","","","","",""},; //"Ate Emissao        ?"
						{cPerg,"03",STR0009,STR0009,STR0009,"mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SAL"},; //"Do Cliente         ?"
						{cPerg,"04",STR0010,STR0010,STR0010,"mv_ch4","C",6,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAL"},; //"Ate o Cliente      ?"
						{cPerg,"05",STR0011,STR0011,STR0011,"mv_ch5","C",15,0,0,"G"," ","mv_par05"," "," "," ","               "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"},; //"De Produto         ?"
						{cPerg,"06",STR0012,STR0012,STR0012,"mv_ch6","C",15,0,0,"G"," ","mv_par06"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"},; //"Ate Produto        ?"
						{cPerg,"07",STR0013,STR0013,STR0013,"mv_ch7","N",1,0,1, "C","" ,"mv_par07","Valor","Valor","Valor","","","Quantidade","Quantidade","Quantidade","","","","","","","","","","","","","","","","",""},; //"Curva Por          ?"
						{cPerg,"08",STR0014,STR0014,STR0014,"mv_ch8","C",2,0,0,"G","","mv_par08","","","","01","","","","","","","","","","","","","","","","","","","","",""},; //"Do Armazem         ?"
						{cPerg,"09",STR0015,STR0015,STR0015,"mv_ch9","C",2,0,0,"G","","mv_par09","","","","01","","","","","","","","","","","","","","","","","","","","",""},; //"Ate Armazem         ?"
						{cPerg,"10",STR0016,STR0016,STR0016,"mv_cha","C",04,0,0,"G"," ","mv_par10"," "," "," ",SPACE(04) ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"},; //"De Grupo Produtos  ?"
						{cPerg,"11",STR0017,STR0017,STR0017,"mv_chb","C",04,0,0,"G"," ","mv_par11"," "," "," ","ZZZZ"    ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"},; //"Ate Grupo Produtos  ?"
						{cPerg,"12",STR0018,STR0018,STR0018,"mv_chc","N",1,0,1, "C","" ,"mv_par12","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""},; //"Valor Bruto        ?"
						{cPerg,"13",STR0019,STR0019,STR0019,"mv_chd","N",1,0,1,"C","" ,"mv_par13","Sim","Sim","Sim","Sim","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""},; //"Abate Devolucao    ?"
						{cPerg,"14",STR0020,STR0020,STR0020,"mv_che","C",30,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","SF4"},; //"Informe o TES  ?"
						{cPerg,"15",STR0021,STR0021,STR0021,"mv_chf","N",1,0,1,"C","" ,"mv_par15","Não","Não","Não","","","Sim","Sim","Sim","","","","","","","","","","","","","","","","",""}; //"Abate Devolucao    ?"
						}

CreateSX1(aPerg)

Pergunte(cPerg,.F.) 

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
Else
	sm1c200R3(cPerg)
EndIf
                
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Wilson Jorge Tedokon ³ Data ³31.01.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatorio                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef(cPerg)
Local oReport 
Local oSection1

oReport:= TReport():New("SM1C200",STR0001, cPerg, {|oReport| ReportPrint(oReport)},STR0001)
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

// Sintetico
oSection1 := TRSection():New(oReport,STR0001,{"SB1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,.F., StrTran(STR0003, ":",""))
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"cCod"		,"SB1",RetTitle("B1_CODPROD")	,PesqPict("SB1","B1_CODPROD")	,TamSX3("B1_CODPROD")[1]	+10		,/*lPixel*/,)
TRCell():New(oSection1,"cNome"		,"SB1",RetTitle("B1_DESCRI")	,PesqPict("SB1","B1_DESCRI")	,TamSX3("B1_DESCRI")[1]	+50		,/*lPixel*/,)
TRCell():New(oSection1,"cArm"		,"SB1",RetTitle("B1_LOCAL")		,PesqPict("SB1","B1_LOCAL")		,TamSX3("B1_LOCAL")[1]	+10		,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nVal"		,"SB1",STR0004					,PesqPict("SD2","D2_VALBRUT")	,TamSX3("D2_VALBRUT")[1]	+12		,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nQtd"		,"SB1",STR0005					,PesqPict("SD2","D2_QUANT")		,TamSX3("D2_QUANT")[1]	+10		,/*lPixel*/,,"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nPer"		,"SB1",STR0006					,PesqPict("SD2","D2_VALBRUT")	,TamSX3("D2_VALBRUT")[1]			,/*lPixel*/,,"RIGHT",,"RIGHT")

//Soma o valor faturado.
TRFunction():New(oSection1:Cell("nVal")	,/* cID */,"SUM",,"",PesqPict("SF2","F2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  
TRFunction():New(oSection1:Cell("nQtd")	,/* cID */,"SUM",,"",PesqPict("SD2","D2_QUANT"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)  

Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Wilson Jorge Tedokon   ³ Data ³31.01.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport)
Private nI         := 1
Private aTotCli   := ProcData(,.F.,oReport)

oReport:Section(1):Init()

While !oReport:Cancel() .And. nI <= Len(aTotCli)

	TRPosition():New(oReport:Section(1),"SB1",1,{|| xFilial( "SB1" )+aTotCli[nI][1]})
			
	oReport:Section(1):Cell("cCod"):SetValue(aTotCli[nI][1])
	oReport:Section(1):Cell("nVal"):SetValue(aTotCli[nI][2])
	oReport:Section(1):Cell("nQtd"):SetValue(aTotCli[nI][3])
	oReport:Section(1):Cell("nPer"):SetValue(aTotCli[nI][4])
	oReport:Section(1):Cell("cNome"):SetValue(aTotCli[nI][5])
	oReport:Section(1):Cell("cArm"):SetValue(aTotCli[nI][6])

	oReport:Section(1):PrintLine()

	nI++
EndDo

oReport:Section(1):Finish()
 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm4c130R3³ Autor ³ Wilson Jorge Tedokon  ³ Data ³31/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Curva ABC SetPrint                                         ³±±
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
Static Function sm1c200R3(cPerg)
Local lEnd       := .F.

SetPrint("sm1c200",STR0001,cPerg,220,.F.,.T.)

SetDefault()

RptStatus({|lEnd| C200IMP(@lEnd,1)},STR0001) //' Curva ABC '

EndPrint()
                 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm1c200  ³ Autor ³ Wellington A Santos   ³ Data ³29/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Curva ABC                                                  ³±±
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
Static Function C200IMP(lEnd)
Local nLin      := 80             
Local nTotFat   := 0
Local nTotQtd   := 0
Local nCount    := 0                                  
Local aTotProd  := ProcData(lEnd,.T.)

For nCount := 1 To Len(aTotProd)
	If nLin > 60
		nLin := Cabec(,STR0002,,"sm1c200")+1
	EndIf

	//Produto          Descricao                                                                                             Arm  Valor Faturamento  Quantidade       %          
	//XXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   99  99,999,999,999.99  99,999,999  999,99
	//12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	//         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20

	@ nLin,001 PSay aTotProd[nCount,1]
	@ nLin,018 PSay aTotProd[nCount,5]
	@ nLin,121 PSay aTotProd[nCount,6]
	@ nLin,125 Psay Transform(aTotProd[nCount,2],"@E 99,999,999,999.99")
	@ nLin,145 PSay Transform(aTotProd[nCount,3],"@E 99,999,999.99999")
	@ nLin,166 PSay Transform(aTotProd[nCount,4],"@E 999.99")

	nTotFat += aTotProd[nCount,2]
	nTotQtd += aTotProd[nCount,3]
	 
	nLin++
Next nCount

@ nLin,000 Psay __PrtThinLine() 
nLin++
@ nLin,100 PSay STR0003 // "Total....."
@ nLin,125 PSay Transform(nTotFat,"@E 99,999,999,999.99")
@ nLin,145 PSay Transform(nTotQtd,"@E 99,999,999.99999")
Roda()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProcData ³ Autor ³Wilson Jorge Tedokon   ³ Data ³31/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa os dados para impressao                           ³±±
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
Static Function ProcData(lEnd,lSetPrint,oReport)
Local nTotFat   := 0
Local nTotQtd   := 0
Local nCount    := 0                                  
Local aRet       := {}
Local nTotal    := 0
Local nPosProd  := 0
Local nPosLoc   := 0
Local lFilReport:= .T.
Local nQuant	:= 0
Local aAbateDev := {}
Local nValIPI   := 0

Default lEnd       := .F.

cAliasRel := "SD2"

dbSelectArea(cAliasRel)
(cAliasRel)->( dbSetOrder(1) )

cFilter    := " D2_FILIAL == '" + xFilial("SD2") + "' .And. "
cFilter    += " DtoS(D2_EMISSAO) >= '" + Dtos(mv_par01) + "' .And. Dtos(D2_EMISSAO) <= '" + Dtos(mv_par02) + "' .And. "
cFilter    += " D2_PESSOA  >= '" + mv_par03 + "' .And. D2_PESSOA  <= '" + mv_par04 + "' .And. "
cFilter    += " D2_CODPROD >= '" + mv_par05 + "' .And. D2_CODPROD <= '" + mv_par06 + "' .And. "
cFilter    += " D2_LOCAL   >= '" + mv_par08 + "' .And. D2_LOCAL   <= '" + mv_par09 + "' .And. "
If !Empty(mv_par14)
	cFilter    += " D2_TES     $ '" + mv_par14 + "' .And. "
EndIf
If mv_par15 == 1
	cFilter    += " D2_TIPO == '1'"
Else
	cFilter    += " (D2_TIPO == '1' .OR. D2_TIPO == '3' .OR. D2_TIPO >= '6')"
EndIf

(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasRel)->( dbGoTop() )

DbSelectArea("SF4")
SF4->( DbSetOrder(1) )
DbSelectArea("SF2")
SF2->( DbSetOrder(1) ) 	
DbSelectArea("SB1")
SB1->( DbSetOrder(1) )

Do While (cAliasRel)-> ( !Eof() ) .And. !lEnd

	If SF2->( MsSeek(xFilial("SF2")+(cAliasRel)->(D2_DOC+D2_SERIE+D2_PESSOA) ) ) .And. ( SF2->F2_STATUS == "2" .Or. SF2->F2_BASEDUP == 0 )
		(cAliasRel)->( DbSkip() )
		Loop 
	EndIf
	If SB1->( MsSeek(xFilial("SB1") + SD2->D2_CODPROD ) ) .And. ( SB1->B1_CODGRP < mv_par10 .Or. SB1->B1_CODGRP > mv_par11 )
		(cAliasRel)->( DbSkip() )
		Loop 
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Somente itens que geram financeiro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	SF4->( MsSeek(xFilial("SF4")+(cAliasRel)->D2_TES))
	If 	SF4->F4_DUPLIC <> "1"
		(cAliasRel)->(DbSkip())
		Loop
	EndIf   
	
	nQuant := (cAliasRel)->D2_QUANT
	nValIPI := (cAliasRel)->D2_VALIPI

	If mv_par12 == 1 //valores com impostos?
		nTotal := (cAliasRel)->D2_VALBRUT
	ElseIf mv_par12 == 2
		nTotal := (cAliasRel)->D2_TOTAL
	EndIf
	
	If mv_par13 == 1 //Abate devolução
		aAbateDev := SmAbateDev(	(cAliasRel)->D2_DOC, ;
								(cAliasRel)->D2_SERIE,;
								(cAliasRel)->D2_PESSOA,;
								(cAliasRel)->D2_CODPROD,;
								(cAliasRel)->D2_ITEM,;
								 mv_par12 == 1)
								 		
		If !Empty(aAbateDev)//Subtrai o valor e a quantidade devolvida
			nTotal  -= aAbateDev[1][1]
			nQuant  -= aAbateDev[1][2]
			nValIPI -= aAbateDev[1][3]
		EndIf
		
	EndIf	
	
	nTotFat += nTotal
	nTotQtd += nQuant

	nPosProd := Ascan( aRet, { |x| x[1] == (cAliasRel)->D2_CODPROD .And. x[6] == (cAliasRel)->D2_LOCAL} )

	SB1->( MsSeek(xFilial("SB1") + (cAliasRel)->D2_CODPROD ) )
	
	If !lSetPrint
		lFilReport := IIF(!Empty(oReport:Section(1):GetAdvplExp("SB1")),&(oReport:Section(1):GetAdvplExp("SB1")),.T.)
	EndIf
	
	If lFilReport
		If ( nPosProd ) == 0
			Aadd( aRet, { (cAliasRel)->D2_CODPROD, nTotal, nQuant, 0 , SB1->B1_DESCRI, (cAliasRel)->D2_LOCAL, nValIPI} )
		Else
			aRet[nPosProd,2] += nTotal
			aRet[nPosProd,3] += nQuant
			aRet[nPosProd,7] += nValIPI
		EndIf
	EndIf

	(cAliasRel)->( DbSkip() )

EndDo
If mv_par07 == 1 // por valor
	For nCount := 1 To Len(aRet)
		aRet[nCount,4] := ( aRet[nCount,2] / nTotFat ) * 100
	Next nCount
ElseIf mv_par07 == 2 // por quantidade
	For nCount := 1 To Len(aRet)
		aRet[nCount,4] := ( aRet[nCount,3] /  nTotQtd) * 100
	Next nCount
EndIf

ASort(aRet,,,{|x,y| x[4]> y[4]})

(cAliasRel)->( DbClearFilter() )

Return aRet