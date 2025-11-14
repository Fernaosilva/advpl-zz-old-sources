#INCLUDE "SM1C100.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

#Define _nMinLin 10
#Define _nMaxLin 55

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM1C100  ³ Autor ³ Paulo Carnelossi      ³ Data ³ 12/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Orcado por Exercicio x Real                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C100                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM1C100()
Local cTitulo := OemToAnsi(STR0001) //"Orcamento por Exercicio  x Real"
Local cPerg   := "M1C100"
Local Tamanho := "G"
Local aPerg   := {}
Local wndRel
Local lImprime := .T.
Local nImpSaldo, nImpRate, nLayout  := 0
Local lImpSaldo, lImpRate, lLayout := .F.

Aadd(aPerg,{cPerg,"01","Exercicio          ?","¿Ejercicio         ?","Fisc. year         ?","mv_ch1","C",10,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SEB"} )
Aadd(aPerg,{cPerg,"02","De Categoria       ?","¿De Categoria      ?","To Category        ?","mv_ch2","C",10,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SED"})
Aadd(aPerg,{cPerg,"03","Ate Categoria      ?","¿A  Categoria      ?","From Category      ?","mv_ch3","C",10,0,0,"G","","mv_par03","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SED"})
Aadd(aPerg,{cPerg,"04","Moeda              ?","¿Que moneda        ?","Which currency     ?","mv_ch4","N", 1,0,1,"C","","mv_par04","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
Aadd(aPerg,{cPerg,"05","Periodo De         ?","Periodo De         ?","Periodo De         ?","mv_ch5","C",02,0,0,"G","","mv_par05","","","","","","","","","","" ,"","","","","","","","","","","","","","","SEC"})
Aadd(aPerg,{cPerg,"06","Periodo Ate        ?","Periodo Ate        ?","Periodo Ate        ?","mv_ch6","C",02,0,1,"G","","mv_par06","","","","ZZ","","","","","","" ,"","","","","","","","","","","","","","","SEC"} )
Aadd(aPerg,{cPerg,"07","Saldo              ?","Saldo              ?","Saldo              ?","mv_ch7","N", 1,0,1,"C","","mv_par07","Por Periodo","Por Periodo","Por Periodo","","","Acumulado","Acumulado","Acumulado","","","","","","","","","","","","","","","","",""} )
Aadd(aPerg,{cPerg,"08","Running Rate       ?","Running Rate       ?","Running Rate       ?","mv_ch8","N", 1,0,2,"C","","mv_par08","Imprimir","Imprimir","Imprimir","","","Não Imprimir","Não Imprimir","Não Imprimir","","","","","","","","","","","","","","","","",""} )
Aadd(aPerg,{cPerg,"09","Layout             ?","Layout             ?","Layout             ?","mv_ch9","N", 1,0,1,"C","","mv_par09","Padrão","Padrão","Padrão","","","Econômico","Econômico","Econômico","","","","","","","","","","","","","","","","",""} )
Aadd(aPerg,{cPerg,"10","Regime             ?","Regime             ?","Regime             ?","mv_chA","N", 1,0,1,"C","","mv_par10","De Caixa","De Caixa","De Caixa","","","De Competência","De Competência","De Competência","","","","","","","","","","","","","","","","",""} )

SX1->( dbSetOrder( 1 ) ) 
If SX1->( dbSeek( "M1C10A09" ) ) 
	
	If SX1->X1_VAR01 = "MV_PAR09" 
	
		SX1->( dbSeek( "M1C10A" ) ) 
		While !SX1->( Eof() ) .And. SX1->X1_GRUPO == "M1C10A" 
			Reclock( "SX1", .F. ) 
	   	SX1->( dbDelete() ) 
			SX1->( dbSkip() ) 		                                                          
		EndDo
	
	EndIf 	
EndIf 

CreateSX1(aPerg)                                             

NewMv("MV_MASCNAT","0","C", "Mascara do codigo da natureza do titulo financeiro. Devera ser informado o numero de digitos para cada nível. Ex.: '242' = '99.9999.99'",;      //PORTUGUES
							"Mascara del  codigo de la modalidad del titulo financiero, debe ser informado el numero de dígito para cada nivel. Ex.: '242' = '99.9999.99'",; //ESPANHOL
							"Mask of the class code of the financial bill, the number of digits for each level must be informed. Ex.: '242' = '99.9999.99'")                 //INGLES


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01    Exercicio                                        ³
//³ mv_par02    De Categoria                                     ³
//³ mv_par03    Ate Categoria                                    ³
//³ mv_par04    Moeda                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte(cPerg,.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte(cPerg,.T.)
	
	nImpSaldo:= MV_PAR07
	nImpRate := MV_PAR08
	nLayout  := MV_PAR09  

	wndRel := SetPrint("SM1C100",cTitulo,cPerg,Tamanho,.F.,.T.)
	
	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Os parametros MV_PAR07, MV_PAR08 e MV_PAR10 nao podem ser alterados na tela de impressao,        ³
	//³porque o layout e definido na primeira tela de parametros.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/
	If nImpSaldo <> MV_PAR07
		lImprime   := .F.
		lImpSaldo  := .T.
	ElseIf nImpRate <> MV_PAR08 .And. lImprime
		lImprime   := .F.
		lImpRate   := .T.
	ElseIf nLayout <> MV_PAR09 .And. lImprime
		lImprime   := .F.
		lLayout    := .T.
	EndIf
	
	If lImprime
		SetDefault()
	
		If mv_par09 == 1
			RptStatus({|lEnd| SM1C100Imp(@lEnd,cTitulo,wndRel,Tamanho)},cTitulo)
		Else                   
			RptStatus({|lEnd| SM1C101Imp(@lEnd,cTitulo,wndRel,Tamanho)},cTitulo)
		EndIf
		
		EndPrint()
	Else
		If lImpSaldo
			MsgAlert(STR0025,STR0028)//"O parâmetro MV_PAR07 (Saldo) não pode ser alterado na tela de impressão!"		
		ElseIf lImpRate
			MsgAlert(STR0026,STR0028)//"O parâmetro MV_PAR08 (Running Rate) não pode ser alterado na tela de impressão!"
		ElseIf lLayout
			MsgAlert(STR0027,STR0028)//"O parâmetro MV_PAR09 (Layout) não pode ser alterado na tela de impressão!"
		EndIf
	EndIf
EndIf		

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³David Moraes        º Data ³  20/03/12   º±±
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
Local aCabec    := {}
Local aCateg    := {}  
Local oSec1
Local oSec11
Local oSec2
Local oSec21
Local nImpSaldo:= MV_PAR07
Local nImpRate := MV_PAR08
Local nLayout  := MV_PAR09

oReport:= TReport():New("SM1C100",STR0001,If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport,nImpSaldo,nImpRate,nLayout)},STR0001,,,,,.F.)//"Orçamento X Exercício"
oReport:SetLandscape()  //Define orientação de página do relatório como paisagem
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

If MV_PAR09 == 1 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Categoria                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec1:= TRSection():New(oReport,STR0011,{"SED"},,,,,,.T.)
	oSec1:SetTotalInLine(.F.)
		
	TRCell():New(oSec1,"cCateg"         ,"SED",STR0011,/*PesqPict("SED","ED_CODCAT"  )*/,TamSX3("ED_CODCAT" )[1],/*lPixel*/,)//"CATEGORIA"
	TRCell():New(oSec1,"cDescri"        ,"SED",STR0012,PesqPict("SED","ED_DESCRI"  ),TamSX3("ED_DESCRI" )[1],/*lPixel*/,)//"DESCRICAO"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Previsto                                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec2:= TRSection():New(oReport,STR0024,{},,,,,,.F.)
	oSec2:SetTotalInLine(.F.)
		
	//Define se imprime as células da seção em linhas
	oSec2:SetLineStyle(.T.)
	
	TRCell():New(oSec2,"nCol"       ,"SED","",,12,/*lPixel*/)
	
	TRCell():New(oSec2,"cMes1"      ,"SED",STR0029,,30,/*lPixel*/,)//"Jan/Mai/Set"
	TRCell():New(oSec2,"cMes2"      ,"SED",STR0030,,30,/*lPixel*/,)//"Fev/Jun/Out"
	TRCell():New(oSec2,"cMes3"      ,"SED",STR0031,,30,/*lPixel*/,)//"Mar/Jul/Nov"
	TRCell():New(oSec2,"cMes4"      ,"SED",STR0032,,30,/*lPixel*/,)//"Abr/Ago/Dez"
	oSec2:Cell("cMes4"):SetCellBreak(.T.)

	TRCell():New(oSec2,"cPeriodo"       ,"SED",STR0014,,05,/*lPixel*/,,"RIGHT",,"RIGHT")//Periodo
	TRCell():New(oSec2,"cPeriodo1"      ,"SED",STR0033,,25,/*lPixel*/,)
	TRCell():New(oSec2,"cPeriodo2"      ,"SED",STR0034,,25,/*lPixel*/,)
	TRCell():New(oSec2,"cPeriodo3"      ,"SED",STR0035,,25,/*lPixel*/,)
	TRCell():New(oSec2,"cPeriodo4"      ,"SED",STR0036,,25,/*lPixel*/,)
	oSec2:Cell("cPeriodo4"):SetCellBreak(.T.)
	
	IF MV_PAR08 == 1
		TRCell():New(oSec2,"cRunnRate"      ,"SE9",STR0015,,03,/*lPixel*/,,"RIGHT",,"LEFT")//Running Rate
	Else
		TRCell():New(oSec2,"cRunnRate"      ,"SE9",STR0016,,03,/*lPixel*/,,"RIGHT",,"RIGHT")//Orçado
	EndIf

	TRCell():New(oSec2,"nRunnRate1"     ,"SE9",STR0037,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",,"LEFT")
	TRCell():New(oSec2,"nCol2"           ,"SE9","",,09,/*lPixel*/)
	TRCell():New(oSec2,"nRunnRate2"     ,"SE9",STR0038,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",,"LEFT")
	TRCell():New(oSec2,"nCol3"           ,"SE9","",,09,/*lPixel*/)
	TRCell():New(oSec2,"nRunnRate3"     ,"SE9",STR0039,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",,"LEFT")
	TRCell():New(oSec2,"nCol4"           ,"SE9","",,09,/*lPixel*/)
	TRCell():New(oSec2,"nRunnRate4"     ,"SE9",STR0040,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",,"LEFT")
	oSec2:Cell("nRunnRate4"):SetCellBreak(.T.)
	
	If MV_PAR08 == 1
		TRCell():New(oSec2,"cOrcado"        ,"SE9",STR0016,,06,/*lPixel*/,,"RIGHT",,"RIGHT")//Orcado
	Else
		TRCell():New(oSec2,"cOrcado"        ,"SE9",STR0017,,,/*lPixel*/,,"RIGHT",,"RIGHT")//Realizado
	EndIf
	
	TRCell():New(oSec2,"nOrcado1"       ,"SE9",STR0041,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",,"LEFT")
	TRCell():New(oSec2,"nCol5"          ,"SE9","",,09,/*lPixel*/)
	TRCell():New(oSec2,"nOrcado2"       ,"SE9",STR0042,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",,"LEFT")
	TRCell():New(oSec2,"nCol6"          ,"SE9","",,09,/*lPixel*/)
	TRCell():New(oSec2,"nOrcado3"       ,"SE9",STR0043,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",,"LEFT")
	TRCell():New(oSec2,"nCol7"          ,"SE9","",,09,/*lPixel*/)
	TRCell():New(oSec2,"nOrcado4"       ,"SE9",STR0044,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",,"LEFT")
	oSec2:Cell("nOrcado4"):SetCellBreak(.T.)
	
	If MV_PAR08 == 1
		TRCell():New(oSec2,"cDifere"        ,"SE9",STR0018,,03,/*lPixel*/,,"RIGHT",,"RIGHT")//Diferença
	Else 
		TRCell():New(oSec2,"cDifere"        ,"SE9",STR0018,,16,/*lPixel*/,,"RIGHT",,"RIGHT")//Diferença
	EndIf
		
	TRCell():New(oSec2,"nDifere1"       ,"SE9",STR0045,PesqPict("SE9","E9_VALOR")	,14,,,"RIGHT",,"LEFT")
	TRCell():New(oSec2,"nPerc1"         ,"SE9","",PesqPict("SA5","A5_PARTOPC")	,09,,,"RIGHT",,"RIGHT")
		
	TRCell():New(oSec2,"nDifere2"       ,"SE9",STR0046,PesqPict("SE9","E9_VALOR")	,14,,,"RIGHT",,"LEFT")
	TRCell():New(oSec2,"nPerc2"         ,"SE9","",PesqPict("SA5","A5_PARTOPC")	,09,,,"RIGHT",,"RIGHT")
	
	TRCell():New(oSec2,"nDifere3"       ,"SE9",STR0047,PesqPict("SE9","E9_VALOR")	,14,,,"RIGHT",,"LEFT")
	TRCell():New(oSec2,"nPerc3"         ,"SE9","",PesqPict("SA5","A5_PARTOPC")	,09,,,"RIGHT",,"RIGHT")
		
	TRCell():New(oSec2,"nDifere4"       ,"SE9",STR0048,PesqPict("SE9","E9_VALOR")	,14,,,"RIGHT",,"LEFT")
	TRCell():New(oSec2,"nPerc4"         ,"SE9","",PesqPict("SA5","A5_PARTOPC")	,09,,,"RIGHT",,"RIGHT")
	oSec2:Cell("nPerc4"):SetCellBreak(.T.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³SALDO - POR PERIODO                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec21:= TRSection():New(oSec2,STR0019,{},,,,,,.F.)
	oSec21:SetTotalInLine(.F.)
	
	//Define se imprime as células da seção em linhas
	oSec21:SetLineStyle(.T.)

	TRCell():New(oSec21,"nCol"        ,"SED","",,14,/*lPixel*/)
	TRCell():New(oSec21,"cMes1"       ,"SED",STR0049,,30,/*lPixel*/,)//"Total Mês"
	oSec21:Cell("cMes1"):SetCellBreak(.T.)
	
	TRCell():New(oSec21,"cPeriodo"    ,"SED",STR0051,,10,/*lPixel*/,,"RIGHT",,"RIGHT")//Periodo
	TRCell():New(oSec21,"cPeriodo1"   ,"SED",STR0050,,30,/*lPixel*/,)
	oSec21:Cell("cPeriodo1"):SetCellBreak(.T.)
	
	If MV_PAR08 == 1
		TRCell():New(oSec21,"cRunnRate"     ,"SE9",STR0015,,03,/*lPixel*/,,"RIGHT",,"RIGHT")//Running Rate
	Else
		TRCell():New(oSec21,"cRunnRate"     ,"SE9",STR0016,,03,/*lPixel*/,,"RIGHT",,"RIGHT")//Orcado
	EndIf

	TRCell():New(oSec21,"nRunnRate1"     ,"SE9",STR0052,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",,"LEFT")
	oSec21:Cell("nRunnRate1"):SetCellBreak(.T.)
		
	If MV_PAR08 == 1
		TRCell():New(oSec21,"cOrcado"        ,"SE9",STR0016,,22,/*lPixel*/,,"RIGHT",,"RIGHT")//Orcado
	Else
		TRCell():New(oSec21,"cOrcado"        ,"SE9",STR0017,,16,/*lPixel*/,,"RIGHT",,"RIGHT")//Realizado
	EndIf

	TRCell():New(oSec21,"nOrcado1"       ,"SE9","",PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",,"LEFT")
	oSec21:Cell("nOrcado1"):SetCellBreak(.T.)
	
	If MV_PAR08 == 1
		TRCell():New(oSec21,"cDifere"        ,"SE9",STR0018,,19,/*lPixel*/,,"RIGHT",,"RIGHT")//Diferença
	Else
		TRCell():New(oSec21,"cDifere"        ,"SE9",STR0018,,16,/*lPixel*/,,"RIGHT",,"RIGHT")//Diferença
	EndIf
	TRCell():New(oSec21,"nDifere1"       ,"SE9","",PesqPict("SE9","E9_VALOR")		,14,,,"RIGHT",,"LEFT")
	TRCell():New(oSec21,"nPerc1"         ,"SE9","",PesqPict("SA5","A5_PARTOPC")	,09,,,"RIGHT",,"LEFT")
	oSec21:Cell("nPerc1"):SetCellBreak(.T.)
Else
	aCateg := SM1C100Proc(.F.,oReport,.T.)

 	aCabec := RelCabec1( ,,,,aCateg, .F.)
 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³"Cabec Categoria"                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec1:= TRSection():New(oReport,STR0054,{},,,,,,.T.)
	oSec1:SetTotalInLine(.F.)

	TRCell():New(oSec1,"cCateg"         ,"SED",STR0011,/*PesqPict("SED","ED_CODCAT"  )*/,TamSX3("ED_CODCAT" )[1]+02,/*lPixel*/,)//"CATEGORIA"
	TRCell():New(oSec1,"nCol1"          ,"SED","",,1,/*lPixel*/)
	TRCell():New(oSec1,"nCol2"          ,"SED","",,2,/*lPixel*/)
	TRCell():New(oSec1,"cCabec1"        ,"SED",STR0056,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Janeiro
	TRCell():New(oSec1,"nCol3"          ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec2"        ,"SED",STR0057,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Feveiro
	TRCell():New(oSec1,"nCol4"          ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec3"        ,"SED",STR0058,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Marco
	TRCell():New(oSec1,"nCol5"          ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec4"        ,"SED",STR0059,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Abril
	TRCell():New(oSec1,"nCol6"          ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec5"        ,"SED",STR0060,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Maio
	TRCell():New(oSec1,"nCol7"          ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec6"        ,"SED",STR0061,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Junho
	TRCell():New(oSec1,"nCol8"          ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec7"        ,"SED",STR0062,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Julho
	TRCell():New(oSec1,"nCol9"          ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec8"        ,"SED",STR0063,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Agosto
	TRCell():New(oSec1,"nCol10"         ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec9"        ,"SED",STR0064,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Setembro
	TRCell():New(oSec1,"nCol11"         ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec10"       ,"SED",STR0065,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Outubro
	TRCell():New(oSec1,"nCol12"         ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec11"       ,"SED",STR0066,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Novembro
	TRCell():New(oSec1,"nCol13"         ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec12"       ,"SED",STR0067,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Dezembro
	TRCell():New(oSec1,"nCol14"         ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec1,"cCabec13"       ,"SED",STR0068,,10,/*lPixel*/,,"CENTER",.T.,"CENTER")//Total

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³"Cabec Descriçaõ"                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec2:= TRSection():New(oReport,STR0055,{},,,,,,.T.)
	oSec2:SetTotalInLine(.F.)
	
	TRCell():New(oSec2,"cDescri"           ,"SED",STR0023,/*PesqPict("SED","ED_CODCAT"  )*/,TamSX3("ED_CODCAT" )[1]+02,/*lPixel*/,)//"CATEGORIA"
	TRCell():New(oSec2,"nCol1"             ,"SED","",,1,/*lPixel*/)
	TRCell():New(oSec2,"nCol2"             ,"SED","",,2,/*lPixel*/)	
	TRCell():New(oSec2,"cCabec1"           ,"SED",STR0056,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Janeiro
	TRCell():New(oSec2,"nCol3"             ,"SED","",,3,/*lPixel*/)	
	TRCell():New(oSec2,"cCabec2"           ,"SED",STR0057,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Feveiro
	TRCell():New(oSec2,"nCol4"             ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec2,"cCabec3"           ,"SED",STR0058,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Marco
	TRCell():New(oSec2,"nCol5"             ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec2,"cCabec4"           ,"SED",STR0059,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Abril
	TRCell():New(oSec2,"nCol6"             ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec2,"cCabec5"           ,"SED",STR0060,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Maio
	TRCell():New(oSec2,"nCol7"             ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec2,"cCabec6"           ,"SED",STR0061,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Junho
	TRCell():New(oSec2,"nCol8"             ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec2,"cCabec7"           ,"SED",STR0062,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Julho
	TRCell():New(oSec2,"nCol9"             ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec2,"cCabec8"           ,"SED",STR0063,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Agosto
	TRCell():New(oSec2,"nCol10"            ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec2,"cCabec9"           ,"SED",STR0064,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Setembro
	TRCell():New(oSec2,"nCol11"            ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec2,"cCabec10"          ,"SED",STR0065,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Outubro
	TRCell():New(oSec2,"nCol12"            ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec2,"cCabec11"          ,"SED",STR0066,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Novembro
	TRCell():New(oSec2,"nCol13"             ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec2,"cCabec12"          ,"SED",STR0067,,11,/*lPixel*/,,"CENTER",.T.,"CENTER")//Dezembro
	TRCell():New(oSec2,"nCol14"            ,"SED","",,3,/*lPixel*/)
	TRCell():New(oSec2,"cCabec13"          ,"SED",STR0068,,10,/*lPixel*/,,"CENTER",.T.,"CENTER")//Total
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Previsto                                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec3:= TRSection():New(oReport,STR0024,{"SED"},,,,,,.T.)
	oSec3:SetTotalInLine(.F.)

	//Define se imprime as células da seção em linhas
	oSec3:SetLineStyle(.T.)

	If MV_PAR08 == 1
		TRCell():New(oSec3,"cRunnRate"     ,"SE9",STR0015,,,/*lPixel*/,,"RIGHT",,"RIGHT")//Running Rate
	Else
		TRCell():New(oSec3,"cRunnRate"     ,"SE9",STR0016,,03,/*lPixel*/,,"RIGHT",,"RIGHT")//Orcado
	EndIf
	TRCell():New(oSec3,"cRunRate1"      ,"SE9",STR0016,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate2"      ,"SE9",STR0057,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate3"      ,"SE9",STR0058,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate4"      ,"SE9",STR0059,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate5"      ,"SE9",STR0060,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate6"      ,"SE9",STR0061,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate7"      ,"SE9",STR0062,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate8"      ,"SE9",STR0063,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate9"      ,"SE9",STR0064,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate10"     ,"SE9",STR0065,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate11"     ,"SE9",STR0066,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate12"     ,"SE9",STR0067,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate
	TRCell():New(oSec3,"cRunRate13"     ,"SE9",STR0068,PesqPict("SE9","E9_VALOR"),14,/*lPixel*/,,"RIGHT",.T.,"RIGHT")//Running Rate

	If MV_PAR07 == 1
		oSec3:Cell("cRunRate13"):SetCellBreak(.T.)
	Else
		oSec3:Cell("cRunRate12"):SetCellBreak(.T.)	
	EndIf

	If MV_PAR08 == 1
		TRCell():New(oSec3,"cOrcado"        ,"SE9",STR0016,,03,/*lPixel*/,,"RIGHT",,"RIGHT")//Orcado
	Else
		TRCell():New(oSec3,"cOrcado"        ,"SE9",STR0017,,,/*lPixel*/,,"RIGHT",,"RIGHT")//Realizado
	EndIf

	TRCell():New(oSec3,"nOrcado1"        ,"SE9",STR0056,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado2"        ,"SE9",STR0057,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado3"        ,"SE9",STR0058,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado4"        ,"SE9",STR0059,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado5"        ,"SE9",STR0060,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado6"        ,"SE9",STR0061,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado7"        ,"SE9",STR0062,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado8"        ,"SE9",STR0063,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado9"        ,"SE9",STR0064,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado10"       ,"SE9",STR0065,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado11"       ,"SE9",STR0066,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado12"       ,"SE9",STR0067,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nOrcado13"       ,"SE9",STR0068,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	
	If MV_PAR07 == 1
		oSec3:Cell("nOrcado13"):SetCellBreak(.T.)
	Else
		oSec3:Cell("nOrcado12"):SetCellBreak(.T.)	
	EndIf
	
	TRCell():New(oSec3,"cDifVal"         ,"SE9",STR0021 ,,,/*lPixel*/,,"RIGHT",,"RIGHT")//Diferença Valor
	TRCell():New(oSec3,"nDifVal1"        ,"SE9",STR0056,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal2"        ,"SE9",STR0057,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal3"        ,"SE9",STR0058,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal4"        ,"SE9",STR0059,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal5"        ,"SE9",STR0060,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal6"        ,"SE9",STR0061,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal7"        ,"SE9",STR0062,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal8"        ,"SE9",STR0063,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal9"        ,"SE9",STR0064,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal10"       ,"SE9",STR0065,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal11"       ,"SE9",STR0066,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal12"       ,"SE9",STR0067,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifVal13"       ,"SE9",STR0068,PesqPict("SE9","E9_VALOR"),14,,,"RIGHT",.T.,"RIGHT")

	If MV_PAR07 == 1
		oSec3:Cell("nDifVal13"):SetCellBreak(.T.)
	Else
		oSec3:Cell("nDifVal12"):SetCellBreak(.T.)	
	EndIf

	TRCell():New(oSec3,"cDifPerc"        ,"SE9",STR0022,,,/*lPixel*/,,"RIGHT",,"RIGHT")//"Dif.Porcent"
	TRCell():New(oSec3,"nDifPerc1"       ,"SE9",STR0056,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc2"       ,"SE9",STR0057,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc3"       ,"SE9",STR0058,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc4"       ,"SE9",STR0059,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc5"       ,"SE9",STR0060,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc6"       ,"SE9",STR0061,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc7"       ,"SE9",STR0062,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc8"       ,"SE9",STR0063,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc9"       ,"SE9",STR0064,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc10"      ,"SE9",STR0065,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc11"      ,"SE9",STR0066,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc12"      ,"SE9",STR0067,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")
	TRCell():New(oSec3,"nDifPerc13"      ,"SE9",STR0068,PesqPict("SA5","A5_LOTEMIN"),14,,,"RIGHT",.T.,"RIGHT")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Categoria                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSec31:= TRSection():New(oSec3,STR0011,{"SED"},,,,,,.T.)
	oSec31:SetTotalInLine(.T.)

	//Define se imprime as células da seção em linhas
 	TRCell():New(oSec31,"cCateg"         ,"SED",STR0023,/*PesqPict("SED","ED_CODCAT"  )*/,TamSX3("ED_CODCAT" )[1]+4,/*lPixel*/,)//"CATEGORIA"
	oSec31:Cell("cCateg" ):SetCellBreak(.T.)
	
	TRCell():New(oSec31,"cDescri"        ,"SED",STR0011,/*PesqPict("SED","ED_CODCAT"  )*/,TamSX3("ED_DESCRI" )[1],/*lPixel*/,)//"DESCRICAO"
EndIf
 
Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³David Moraes      º Data ³ 05/03/12    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport,nImpSaldo,nImpRate,nLayout)
Local oSec1     := oReport:Section(1)
Local oSec11    := oReport:Section(1):Section(1)
Local oSec2     := oReport:Section(2)
Local oSec21    := oReport:Section(2):Section(1)
Local oSec3     := oReport:Section(3)
Local oSec31    := oReport:Section(3):Section(1)
Local aCateg    := SM1C100Proc(.F.,oReport,.F.)
Local nCateg    := 0
Local nX        := 0
Local nLoop     := 0
Local aRunRate  := {}
Local aOrcado   := {}
Local aDifVal   := {}
Local aDifPerc  := {}
Local lImprime  := .T.
Local lImpSaldo, lImpRate, lLayout := .F.
Local aCabec := RelCabec1( ,,,,aCateg, .F.)

If nImpSaldo <> MV_PAR07
	lImprime   := .F.
	lImpSaldo  := .T.
ElseIf nImpRate <> MV_PAR08 .And. lImprime
	lImprime   := .F.
	lImpRate   := .T.
ElseIf nLayout <> MV_PAR09 .And. lImprime
	lImprime   := .F.
	lLayout    := .T.
EndIf

If MV_PAR09 == 1 .And. lImprime

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Layout padrao                                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCateg := 1 To Len(aCateg)

		If !Empty(aCateg[nCateg][1])	
			oSec1:Init()	
			oSec1:Cell("cCateg" ):SetValue(SubStr(aCateg[nCateg][1],1,15))// categoria
			oSec1:Cell("cDescri"):SetValue(SubStr(aCateg[nCateg][2],1,28))// descricao
			TRPosition():New(oSec1,"SED",1,{||xFilial("SED")+aCateg[nCateg][1]})
			oSec1:PrintLine()
			oSec1:Finish()	 
		EndIf

		If !Empty(aCateg[nCateg][1]) .And. len(aCateg[nCateg][3]) > 0
			If MV_PAR07 == 2
				nLoop := 3
			Else
				nLoop := 4
			EndIf
			
			nY := 1	
			oSec2:Init() 
			For nX := 1 To nLoop
				
				If nY > len(aCateg[nCateg][3])
					// Não imprime a linha
					Exit 
				EndIf
				If MV_PAR08 == 2
					oSec2:Cell("nDifere1"):SetTitle("")
				Else
					oSec2:Cell("nDifere1"):lHeaderVisible:= .F.
				EndIf
				
				oSec2:Cell("nDifere2"):lHeaderVisible:= .F.
				oSec2:Cell("nDifere3"):lHeaderVisible:= .F.
				oSec2:Cell("nDifere4"):lHeaderVisible:= .F.

				oSec2:Cell("cMes1"):lHeaderVisible:= .F.
				oSec2:Cell("cMes2"):lHeaderVisible:= .F.
				oSec2:Cell("cMes3"):lHeaderVisible:= .F.
				oSec2:Cell("cMes4"):lHeaderVisible:= .F.
				
				oSec2:Cell("nRunnRate1"):lHeaderVisible:= .F.
				oSec2:Cell("nRunnRate2"):lHeaderVisible:= .F.
				oSec2:Cell("nRunnRate3"):lHeaderVisible:= .F.
				oSec2:Cell("nRunnRate4"):lHeaderVisible:= .F.					
				
				oSec2:Cell("cPeriodo1"):lHeaderVisible:= .F.
				oSec2:Cell("cPeriodo2"):lHeaderVisible:= .F.
				oSec2:Cell("cPeriodo3"):lHeaderVisible:= .F.
				oSec2:Cell("cPeriodo4"):lHeaderVisible:= .F.
				
				oSec2:Cell("nOrcado1"):lHeaderVisible:= .F.
				oSec2:Cell("nOrcado2"):lHeaderVisible:= .F.
				oSec2:Cell("nOrcado3"):lHeaderVisible:= .F.
				oSec2:Cell("nOrcado4"):lHeaderVisible:= .F.

				oSec2:Cell("cMes1"		):lVisible := .T.
				oSec2:Cell("cPeriodo1"	):lVisible := .T.
				oSec2:Cell("nRunnRate1"	):lVisible := .T.
				oSec2:Cell("nOrcado1"	):lVisible := .T.
				oSec2:Cell("nDifere1"	):lVisible := .T.
				oSec2:Cell("nPerc1"		):lVisible := .T.

				oSec2:Cell("cMes2"		):lVisible := .T.
				oSec2:Cell("cPeriodo2"	):lVisible := .T.
				oSec2:Cell("nRunnRate2"	):lVisible := .T.
				oSec2:Cell("nOrcado2"	):lVisible := .T.
				oSec2:Cell("nDifere2"	):lVisible := .T.
				oSec2:Cell("nPerc2"		):lVisible := .T.

				oSec2:Cell("cMes3"		):lVisible := .T.
				oSec2:Cell("cPeriodo3"	):lVisible := .T.
				oSec2:Cell("nRunnRate3"	):lVisible := .T.
				oSec2:Cell("nOrcado3"	):lVisible := .T.
				oSec2:Cell("nDifere3"	):lVisible := .T.
				oSec2:Cell("nPerc3"		):lVisible := .T.

				oSec2:Cell("cMes4"		):lVisible := .T.
				oSec2:Cell("cPeriodo4"	):lVisible := .T.
				oSec2:Cell("nRunnRate4"	):lVisible := .T.
				oSec2:Cell("nOrcado4"	):lVisible := .T.
				oSec2:Cell("nDifere4"	):lVisible := .T.
				oSec2:Cell("nPerc4"		):lVisible := .T.
				
				If nX == 4 .And. MV_PAR07 == 1
					If len(aCateg[nCateg][3]) >= nY
						oSec21:Init()
						
						oSec21:Cell("cMes1"		):lHeaderVisible:= .F.
						oSec21:Cell("cPeriodo1"	):lHeaderVisible:= .F.
						oSec21:Cell("nRunnRate1"	):lHeaderVisible:= .F.
						oSec21:Cell("nOrcado1"	):lHeaderVisible:= .F.
						oSec21:Cell("nDifere1"	):lHeaderVisible:= .F.
											
						oSec21:Cell("cMes1"		):SetValue(Alltrim(aCateg[nCateg][3][nY][1]))
						oSec21:Cell("cPeriodo1"	):SetValue(Alltrim(aCateg[nCateg][3][nY][2]))
						oSec21:Cell("nRunnRate1"	):SetValue(aCateg[nCateg][3][nY][3])
						oSec21:Cell("nOrcado1"	):SetValue(aCateg[nCateg][3][nY][4])
						oSec21:Cell("nDifere1"	):SetValue(aCateg[nCateg][3][nY][5])
						oSec21:Cell("nPerc1"		):SetValue(Transform(aCateg[nCateg][3][nY][6] ,"@R 99999.99%"))
						oSec21:PrintLine()
						oSec21:Finish()
					EndIf
				Else
					If len(aCateg[nCateg][3]) >= nY 
						oSec2:Cell("cMes1"		):SetValue(Alltrim(aCateg[nCateg][3][nY][1]))
						oSec2:Cell("cPeriodo1"	):SetValue(Alltrim(aCateg[nCateg][3][nY][2]))
						oSec2:Cell("nRunnRate1"	):SetValue(aCateg[nCateg][3][nY][3])
						oSec2:Cell("nOrcado1"	):SetValue(aCateg[nCateg][3][nY][4])
						oSec2:Cell("nDifere1"	):SetValue(aCateg[nCateg][3][nY][5])
						oSec2:Cell("nPerc1"		):SetValue(Transform(aCateg[nCateg][3][nY][6] ,"@R 99999.99%"))		
					Else
						oSec2:Cell("cMes1"		):lVisible := .F.
						oSec2:Cell("cPeriodo1"	):lVisible := .F.
						oSec2:Cell("nRunnRate1"	):lVisible := .F.
						oSec2:Cell("nOrcado1"	):lVisible := .F.
						oSec2:Cell("nDifere1"	):lVisible := .F.
						oSec2:Cell("nPerc1"		):lVisible := .F.
					EndIf
					nY++
					
					If len(aCateg[nCateg][3]) >= nY 
						oSec2:Cell("cMes2"		):SetValue(Alltrim(aCateg[nCateg][3][nY][1]))
						oSec2:Cell("cPeriodo2"	):SetValue(Alltrim(aCateg[nCateg][3][nY][2]))
						oSec2:Cell("nRunnRate2"	):SetValue(aCateg[nCateg][3][nY][3])
						oSec2:Cell("nOrcado2"	):SetValue(aCateg[nCateg][3][nY][4])
						oSec2:Cell("nDifere2"	):SetValue(aCateg[nCateg][3][nY][5])
						oSec2:Cell("nPerc2"		):SetValue(Transform(aCateg[nCateg][3][nY][6] ,"@R 99999.99%"))
					Else
						oSec2:Cell("cMes2"		):lVisible := .F.
						oSec2:Cell("cPeriodo2"	):lVisible := .F.
						oSec2:Cell("nRunnRate2"	):lVisible := .F.
						oSec2:Cell("nOrcado2"	):lVisible := .F.
						oSec2:Cell("nDifere2"	):lVisible := .F.
						oSec2:Cell("nPerc2"		):lVisible := .F.
					EndIf
					nY++
					
					If len(aCateg[nCateg][3]) >= nY 
						oSec2:Cell("cMes3"		):SetValue(Alltrim(aCateg[nCateg][3][nY][1]))
						oSec2:Cell("cPeriodo3" 	):SetValue(Alltrim(aCateg[nCateg][3][nY][2]))
						oSec2:Cell("nRunnRate3"	):SetValue(aCateg[nCateg][3][nY][3])
						oSec2:Cell("nOrcado3"	):SetValue(aCateg[nCateg][3][nY][4])
						oSec2:Cell("nDifere3"	):SetValue(aCateg[nCateg][3][nY][5])
						oSec2:Cell("nPerc3"		):SetValue(Transform(aCateg[nCateg][3][nY][6] ,"@R 99999.99%"))
					Else
						oSec2:Cell("cMes3"		):lVisible := .F.
						oSec2:Cell("cPeriodo3"	):lVisible := .F.
						oSec2:Cell("nRunnRate3"	):lVisible := .F.
						oSec2:Cell("nOrcado3"	):lVisible := .F.
						oSec2:Cell("nDifere3"	):lVisible := .F.
						oSec2:Cell("nPerc3"		):lVisible := .F.					
					EndIf
					nY++
					
					If len(aCateg[nCateg][3]) >= nY 
						oSec2:Cell("cMes4"		):SetValue(Alltrim(aCateg[nCateg][3][nY][1]))
						oSec2:Cell("cPeriodo4"	):SetValue(Alltrim(aCateg[nCateg][3][nY][2]))
						oSec2:Cell("nRunnRate4"	):SetValue(aCateg[nCateg][3][nY][3])
						oSec2:Cell("nOrcado4"	):SetValue(aCateg[nCateg][3][nY][4])
						oSec2:Cell("nDifere4"	):SetValue(aCateg[nCateg][3][nY][5])
						oSec2:Cell("nPerc4"		):SetValue(Transform(aCateg[nCateg][3][nY][6] ,"@R 99999.99%"))
					Else
						oSec2:Cell("cMes4"		):lVisible := .F.
						oSec2:Cell("cPeriodo4"	):lVisible := .F.
						oSec2:Cell("nRunnRate4"	):lVisible := .F.
						oSec2:Cell("nOrcado4"	):lVisible := .F.
						oSec2:Cell("nDifere4"	):lVisible := .F.
						oSec2:Cell("nPerc4"		):lVisible := .F.
					EndIf
					nY++
				
					oSec2:PrintLine()			
				EndIf		
			Next nX			
			oSec2:Finish()
		EndIf

	Next nCateg
ElseIf lImprime
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Layout enconomico                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aRunRate, "cRunRate1" )
	aAdd( aRunRate, "cRunRate2" )
	aAdd( aRunRate, "cRunRate3" )
	aAdd( aRunRate, "cRunRate4" )
	aAdd( aRunRate, "cRunRate5" )
	aAdd( aRunRate, "cRunRate6" )
	aAdd( aRunRate, "cRunRate7" )
	aAdd( aRunRate, "cRunRate8" )
	aAdd( aRunRate, "cRunRate9" )
	aAdd( aRunRate, "cRunRate10")
	aAdd( aRunRate, "cRunRate11")
	aAdd( aRunRate, "cRunRate12")
	aAdd( aRunRate, "cRunRate13")
       	             
    aAdd( aOrcado, "nOrcado1" )
    aAdd( aOrcado, "nOrcado2" )
    aAdd( aOrcado, "nOrcado3" )
    aAdd( aOrcado, "nOrcado4" )
    aAdd( aOrcado, "nOrcado5" )
    aAdd( aOrcado, "nOrcado6" )
    aAdd( aOrcado, "nOrcado7" )
    aAdd( aOrcado, "nOrcado8" )
    aAdd( aOrcado, "nOrcado9" )
    aAdd( aOrcado, "nOrcado10")
    aAdd( aOrcado, "nOrcado11")
    aAdd( aOrcado, "nOrcado12")
    aAdd( aOrcado, "nOrcado13")
    
    aAdd( aDifVal, "nDifVal1" )
    aAdd( aDifVal, "nDifVal2" )
    aAdd( aDifVal, "nDifVal3" )
    aAdd( aDifVal, "nDifVal4" )
    aAdd( aDifVal, "nDifVal5" )
    aAdd( aDifVal, "nDifVal6" )
    aAdd( aDifVal, "nDifVal7" )
    aAdd( aDifVal, "nDifVal8" )
    aAdd( aDifVal, "nDifVal9" )
    aAdd( aDifVal, "nDifVal10")
    aAdd( aDifVal, "nDifVal11")
    aAdd( aDifVal, "nDifVal12")
    aAdd( aDifVal, "nDifVal13")
    
    aAdd( aDifPerc, "nDifPerc1" )
    aAdd( aDifPerc, "nDifPerc2" )
    aAdd( aDifPerc, "nDifPerc3" )
    aAdd( aDifPerc, "nDifPerc4" )
    aAdd( aDifPerc, "nDifPerc5" )
    aAdd( aDifPerc, "nDifPerc6" )
    aAdd( aDifPerc, "nDifPerc7" )
    aAdd( aDifPerc, "nDifPerc8" )
    aAdd( aDifPerc, "nDifPerc9" )
    aAdd( aDifPerc, "nDifPerc10")
    aAdd( aDifPerc, "nDifPerc11")
    aAdd( aDifPerc, "nDifPerc12")
    aAdd( aDifPerc, "nDifPerc13")
	
	
	oSec1:Cell("cCabec1"):SetTitle(SubStr(aCabec[1][1],1,8))
	oSec1:Cell("cCabec2"):SetTitle(SubStr(aCabec[1][1],15,8))
	oSec1:Cell("cCabec3"):SetTitle(SubStr(aCabec[1][1],29,8))
	oSec1:Cell("cCabec4"):SetTitle(SubStr(aCabec[1][1],43,8))
	oSec1:Cell("cCabec5"):SetTitle(SubStr(aCabec[1][1],57,8))
	oSec1:Cell("cCabec6"):SetTitle(SubStr(aCabec[1][1],71,8))
	oSec1:Cell("cCabec7"):SetTitle(SubStr(aCabec[1][1],85,8))
	oSec1:Cell("cCabec8"):SetTitle(SubStr(aCabec[1][1],99,8))
	oSec1:Cell("cCabec9"):SetTitle(SubStr(aCabec[1][1],113,8))
	oSec1:Cell("cCabec10"):SetTitle(SubStr(aCabec[1][1],127,8))
	oSec1:Cell("cCabec11"):SetTitle(SubStr(aCabec[1][1],141,8))
	oSec1:Cell("cCabec12"):SetTitle(SubStr(aCabec[1][1],155,8))
	oSec1:Cell("cCabec13"):SetTitle(IIF(Empty(SubStr(aCabec[1][1],155,8)),"",SubStr(aCabec[1][1],1,8)))
	
	If MV_PAR07 == 2
		oSec1:Cell("cCabec13"):lHeaderVisible:= .F.
	EndIf
	
	oSec2:Cell("cCabec1"):SetTitle(SubStr(aCabec[1][2],1,8))
	oSec2:Cell("cCabec2"):SetTitle(SubStr(aCabec[1][2],15,8))
	oSec2:Cell("cCabec3"):SetTitle(SubStr(aCabec[1][2],29,8))
	oSec2:Cell("cCabec4"):SetTitle(SubStr(aCabec[1][2],43,8))
	oSec2:Cell("cCabec5"):SetTitle(SubStr(aCabec[1][2],57,8))
	oSec2:Cell("cCabec6"):SetTitle(SubStr(aCabec[1][2],71,8))
	oSec2:Cell("cCabec7"):SetTitle(SubStr(aCabec[1][2],85,8))
	oSec2:Cell("cCabec8"):SetTitle(SubStr(aCabec[1][2],99,8))
	oSec2:Cell("cCabec9"):SetTitle(SubStr(aCabec[1][2],113,8))
	oSec2:Cell("cCabec10"):SetTitle(SubStr(aCabec[1][2],127,8))
	oSec2:Cell("cCabec11"):SetTitle(SubStr(aCabec[1][2],141,8))
	oSec2:Cell("cCabec12"):SetTitle(SubStr(aCabec[1][2],155,8))
	oSec2:Cell("cCabec13"):SetTitle(SubStr(aCabec[1][2],155,8))
	
	If MV_PAR07 == 2
		oSec2:Cell("cCabec13"):lHeaderVisible:= .F.
	EndIf
	
 	For nCateg := 1 To Len(aCateg)
		If  !Empty(aCateg[nCateg][1])
			oSec31:Init()

			oSec31:Cell("cCateg"):lHeaderVisible:= .F.
			oSec31:Cell("cDescri"):lHeaderVisible:= .F.
							
			oSec31:Cell("cCateg" ):SetValue(SubStr(aCateg[nCateg][1],1,15))// categoria
			oSec31:Cell("cDescri"):SetValue(SubStr(aCateg[nCateg][2],1,28))// descricao
			
			TRPosition():New(oSec31,"SED",1,{||xFilial("SED")+aCateg[nCateg][1]})
			oSec31:PrintLine()
			oSec31:Finish()
		EndIf

		If !Empty(aCateg[nCateg][1])

			oSec3:Init()
			
			oSec3:Cell("cRunRate1"):SetTitle("")
			oSec3:Cell("cRunRate2"):SetTitle("")
			oSec3:Cell("cRunRate3"):SetTitle("")
			oSec3:Cell("cRunRate4"):SetTitle("")
			oSec3:Cell("cRunRate5"):SetTitle("")
			oSec3:Cell("cRunRate6"):SetTitle("")
			oSec3:Cell("cRunRate7"):SetTitle("")
			oSec3:Cell("cRunRate8"):SetTitle("")
			oSec3:Cell("cRunRate9"):SetTitle("")
			oSec3:Cell("cRunRate10"):SetTitle("")
			oSec3:Cell("cRunRate11"):SetTitle("")
			oSec3:Cell("cRunRate12"):SetTitle("")
			oSec3:Cell("cRunRate13"):SetTitle("")

			oSec3:Cell("nOrcado1"):SetTitle("")
			oSec3:Cell("nOrcado2"):SetTitle("")
			oSec3:Cell("nOrcado3"):SetTitle("")
			oSec3:Cell("nOrcado4"):SetTitle("")
			oSec3:Cell("nOrcado5"):SetTitle("")
			oSec3:Cell("nOrcado6"):SetTitle("")
			oSec3:Cell("nOrcado7"):SetTitle("")
			oSec3:Cell("nOrcado8"):SetTitle("")
			oSec3:Cell("nOrcado9"):SetTitle("")
			oSec3:Cell("nOrcado10"):SetTitle("")
			oSec3:Cell("nOrcado11"):SetTitle("")
			oSec3:Cell("nOrcado12"):SetTitle("")
			oSec3:Cell("nOrcado13"):SetTitle("")

			oSec3:Cell("nDifVal1"):SetTitle("")
			oSec3:Cell("nDifVal2"):SetTitle("")
			oSec3:Cell("nDifVal3"):SetTitle("")
			oSec3:Cell("nDifVal4"):SetTitle("")
			oSec3:Cell("nDifVal5"):SetTitle("")
			oSec3:Cell("nDifVal6"):SetTitle("")
			oSec3:Cell("nDifVal7"):SetTitle("")
			oSec3:Cell("nDifVal8"):SetTitle("")
			oSec3:Cell("nDifVal9"):SetTitle("")
			oSec3:Cell("nDifVal10"):SetTitle("")
			oSec3:Cell("nDifVal11"):SetTitle("")
			oSec3:Cell("nDifVal12"):SetTitle("")
			oSec3:Cell("nDifVal13"):SetTitle("")

			oSec3:Cell("nDifPerc1"):SetTitle("")
			oSec3:Cell("nDifPerc2"):SetTitle("")
			oSec3:Cell("nDifPerc3"):SetTitle("")
			oSec3:Cell("nDifPerc4"):SetTitle("")
			oSec3:Cell("nDifPerc5"):SetTitle("")
			oSec3:Cell("nDifPerc6"):SetTitle("")
			oSec3:Cell("nDifPerc7"):SetTitle("")
			oSec3:Cell("nDifPerc8"):SetTitle("")
			oSec3:Cell("nDifPerc9"):SetTitle("")
			oSec3:Cell("nDifPerc10"):SetTitle("")
			oSec3:Cell("nDifPerc11"):SetTitle("")
			oSec3:Cell("nDifPerc12"):SetTitle("")
			oSec3:Cell("nDifPerc13"):SetTitle("")

			If MV_PAR07 == 2
				oSec3:Cell("cRunRate13"  ):Disable()
				oSec3:Cell("nOrcado13"   ):Disable()
				oSec3:Cell("nDifVal13"   ):Disable()
				oSec3:Cell("nDifPerc13"  ):Disable()
			EndIf
			nY := 1
			For nX := 1 To Len(aCateg[nCateg][3])
				oSec3:Cell(aRunRate[nX]):SetValue(aCateg[nCateg][3][nX][3])
				oSec3:Cell(aOrcado[nX] ):SetValue(aCateg[nCateg][3][nX][4])
				oSec3:Cell(aDifVal[nX] ):SetValue(aCateg[nCateg][3][nX][5])
				oSec3:Cell(aDifPerc[nX]):SetValue(aCateg[nCateg][3][nX][6])
				TRPosition():New(oSec3,"SED",1,{||xFilial("SED")+aCateg[nCateg][1]})
			Next
			oSec3:PrintLine()
			oSec3:Finish()
		EndIf
	Next
EndIf

If lImpSaldo
	MsgAlert(STR0025,STR0028)//"O parâmetro MV_PAR07 (Saldo) não pode ser alterado na tela de impressão!"
	oReport:CancelPrint()//Cancela a impressão do relatório
ElseIf lImpRate
	MsgAlert(STR0026,STR0028)//"O parâmetro MV_PAR08 (Running Rate) não pode ser alterado na tela de impressão!"
	oReport:CancelPrint()//Cancela a impressão do relatório
ElseIf lLayout
	MsgAlert(STR0027,STR0028)//"O parâmetro MV_PAR09 (Layout) não pode ser alterado na tela de impressão!"
	oReport:CancelPrint()//Cancela a impressão do relatório
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM1C100Imp³ Autor ³ Reynaldo Miyashita    ³ Data ³ 13.01.2005±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1C100Imp(ExpL1,ExpC1,ExpC2,ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                ³±±
±±³          ³ ExpC2 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC3 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM1C100Imp(lEnd ,cTitulo, wndRel ,Tamanho)
Local aCateg    := {}
Local aColPer   := { { 70 ,107 ,144 ,181 };
                    ,{ 75 ,112 ,149 ,185 };
                    ,{ 75 ,112 ,149 ,185 };
                    ,{ 75 ,112 ,149 ,185 };
                    ,{ 75 ,112 ,149 ,185 };
                    } // Posicionamento das dos periodos a serem impressas
Local aColDescr := {}
Local nLinPer   := 0
Local nQtdPer   := 0
Local nPeriodo  := 0
Local nCateg    := 0
Local nLin      := 1
Local nCol      := 0
Local oSetPrint := GetObjPrinter()
Local lImpresso := .T. 

//
// monta os títulos das linhas de valores do periodo na categoria
//
aAdd( aColDescr , " ")
aAdd( aColDescr ,"Periodo" )
If mv_par08 == 1
	aAdd( aColDescr ,"Running Rate" )
EndIf
aAdd( aColDescr ,"Orçado" )
If mv_par08 <> 1
	aAdd( aColDescr ,"Realizado" )
EndIf
aAdd( aColDescr ,"Diferença" )


// 0        1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890 //
// CATEGORIA           DESCRICAO                              
// XXXXXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX             ----------PERIODO 01----------       ----------PERIODO 02----------       ----------PERIODO 03----------       ----------PERIODO 04----------  
//                                                  Período                  99/99/99 a 99/99/99                  99/99/99 a 99/99/99                  99/99/99 a 99/99/99                 99/99/99 a 99/99/99
//                                                  Running Rate             99,999,999,999.99                    99,999,999,999.99                    99,999,999,999.99                   99,999,999,999.99                 
//                                                  Orçado                   99,999,999,999.99                    99,999,999,999.99                    99,999,999,999.99                   99,999,999,999.99                 
//                                                  Realizado                99,999,999,999.99                    99,999,999,999.99                    99,999,999,999.99                   99,999,999,999.99                 
//                                                  Diferença                99,999,999,999.99  99999.99%         99,999,999,999.99                    99,999,999,999.99                   99,999,999,999.99                 

// processa os dados para impressao
aCateg := SM1C100Proc(.T.)


oSetPrint:SendPrtInfo()
SetRegua(Len(aCateg))
// varre as categoria financeiras
For nCateg := 1 to len(aCateg)

	IncRegua()
	
	lImpresso := .T. 
	
	//monta cabecalho
	RelCabec( @nLin ,cTitulo, wndRel ,Tamanho )
	
	// imprime codigo e descricao da categoria  
	If !Empty(aCateg[nCateg][1])	
		@ nLin , 01 PSAY Substr(mascara(aCateg[nCateg][1]),1,15) // categoria
		@ nLin , 21 PSAY Substr(OemToAnsi(aCateg[nCateg][2]),1,28) // descricao 
	EndIf	
	
	// varre os periodos da categoria financeira
	While len(aCateg[nCateg][3]) > 0
		// calcula a quantidade maxima de colunas(periodos) na folha
		nQtdPer := Iif( len(aCateg[nCateg][3])>4,4,len(aCateg[nCateg][3]))
		
		// varre as linhas dos periodos selecioandos( descricao, periodo, Orcado,realizado, % )
		For nLinPer := 1 to len(aColDescr)
			//monta cabecalho
			RelCabec( @nLin ,cTitulo, wndRel ,Tamanho )
                                      
			// Eh o total da categoria.
			If lImpresso .AND. nLinPer == 2 .AND. alltrim(aCateg[nCateg][1]+"Z") == alltrim(aCateg[nCateg][4]) 
				@ nLin ,21 PSAY OemToAnsi("TOTAL") 
				lImpresso := .F. 
			EndIf

			@ nLin ,50 PSAY OemToAnsi(aColDescr[nLinPer]) 
			
			// varre os periodos( periodo1 ,periodo 2 ,etc )
			For nPeriodo := 1 to nQtdPer
				// sao valores numericos
				If nLinPer > 2
					cMsg := TRANSFORM(aCateg[nCateg][3][nPeriodo][nLinPer] ,"@E 99,999,999,999.99")
					// se for a ultima linha, imprime o percentual de diferenca
					If nLinPer == len(aColDescr)                                                   
						cMsg += space(01)+TRANSFORM(aCateg[nCateg][3][nPeriodo][nLinPer+1] ,"@R 99999.99%")
					Endif
				Else
					IF Type( aCateg[nCateg][3][nPeriodo][nLinPer] ) ="C"
						cMsg := OemToAnsi(aCateg[nCateg][3][nPeriodo][nLinPer] )
					Else
						cMsg := aCateg[nCateg][3][nPeriodo][nLinPer]
					EndIf
				Endif
				
				nCol := aColPer[nLinPer][nPeriodo]
				@nLin ,nCol PSAY AllTrim(cMsg)
			Next nPeriodo
			
			// avanca uma linha
			PrnNextLine( @nLin ,1 ,cTitulo ,wndRel ,Tamanho )
			
		Next nLinPer
		// excluir os periodos processados
		For nPeriodo :=1 to nQtdPer
			aDel( aCateg[nCateg][3],1 )
		Next nPeriodo
		aSize(aCateg[nCateg][3],len(aCateg[nCateg][3])- nQtdPer)
		
		// avanca uma linha
		PrnNextLine( @nLin ,1 ,cTitulo ,wndRel ,Tamanho )
	End
	
Next nCateg

If nLin >= _nMinLin
	// rodape
	Roda()
EndIf

Return .T. 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM1C101Imp³ Autor ³ Thiago Cachello       ³ Data ³ 10.05.2005±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1C101Imp(ExpL1,ExpC1,ExpC2,ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                ³±±
±±³          ³ ExpC2 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC3 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM1C101Imp(lEnd ,cTitulo, wndRel ,Tamanho)
Local aCateg    := {}                       
Local aColPer   := { { 39, 53 ,67 ,81 ,95, 109, 123, 137, 151, 165, 179, 193, 207 };
                    ,{ 39, 53 ,67 ,81 ,95, 109, 123, 137, 151, 165, 179, 193, 207 };
                    ,{ 39, 53 ,67 ,81 ,95, 109, 123, 137, 151, 165, 179, 193, 207 };
                    ,{ 39, 53 ,67 ,81 ,95, 109, 123, 137, 151, 165, 179, 193, 207 };
                    ,{ 39, 53 ,67 ,81 ,95, 109, 123, 137, 151, 165, 179, 193, 207 };  
                    ,{ 39, 53 ,67 ,81 ,95, 109, 123, 137, 151, 165, 179, 193, 207 };                      
                    ,{ 39, 53 ,67 ,81 ,95, 109, 123, 137, 151, 165, 179, 193, 207 };                                      
                    } // Posicionamento das dos periodos a serem impressas
Local aColDescr := {}
Local nLinPer   := 0
Local nQtdPer   := 0
Local nPeriodo  := 0
Local nCateg    := 0
Local nLin      := 1
Local nCol      := 0
Local oSetPrint := GetObjPrinter()
Local lImpresso := .T. 

//
// monta os títulos das linhas de valores do periodo na categoria
//

If mv_par08 == 1 
	aAdd( aColDescr ,"Inicial")
	aAdd( aColDescr ,"Final" )
	aAdd( aColDescr ,"Running Rate" ) 
	aAdd( aColDescr ,"Orçado" )
	aAdd( aColDescr ,"Dif. Valor" )  
	aAdd( aColDescr ,"Dif. Porcent." )
Else 
	aAdd( aColDescr ,"Inicial")
	aAdd( aColDescr ,"Final" )     
	aAdd( aColDescr ,"Orçado" )		
	aAdd( aColDescr ,"Realizado" )
	aAdd( aColDescr ,"Dif. Valor" )  
	aAdd( aColDescr ,"Dif. Porcent." )
EndIf

// 0        1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890 //
// CATEGORIA			PERIODO			   99/99/99		99/99/99     99/99/99		99/99/99   99/99/99		99/99/99     99/99/99		99/99/99   99/99/99		99/99/99     99/99/99		99/99/99   99/99/99
// DESCRICAO                       		   99/99/99		99/99/99	 99/99/99		99/99/99   99/99/99		99/99/99     99/99/99		99/99/99   99/99/99		99/99/99     99/99/99		99/99/99   99/99/99
// XXXXXXXXXXXXXXXXXX               				
// XXXXXXXXXXXXXXXXXXXX Running Rate       99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99           
//                      Orcado             99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99
//                      Diferenca Valor    99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99
//                      Diferenca %        99999.99%     99999.99%	   99999.99%     99999.99%     99999.99%     99999.99%	   99999.99%     99999.99%     99999.99%     99999.99%	   99999.99%     99999.99%     99999.99%

// processa os dados para impressao
aCateg := SM1C100Proc(.T.)


oSetPrint:SendPrtInfo()
SetRegua(Len(aCateg))
// varre as categoria financeiras
For nCateg := 1 to len(aCateg)

	IncRegua()
	
	lImpresso := .T.                                        

	//monta cabecalho  
	RelCabec1( @nLin ,cTitulo, wndRel ,Tamanho ,aCateg, .T. )

	// imprime codigo e descricao da categoria
	If !Empty(aCateg[nCateg][1])
 		@ nLin , 01 PSAY Substr(mascara(aCateg[nCateg][1]),1,15) // categoria	
 	EndIf
	
	// varre os periodos da categoria financeira
	While len(aCateg[nCateg][3]) > 0
		// calcula a quantidade maxima de colunas(periodos) na folha
		nQtdPer := Iif( len(aCateg[nCateg][3])>13,13,len(aCateg[nCateg][3]))
		
		// varre as linhas dos periodos selecioandos( descricao, periodo, Orcado,realizado, % )
		For nLinPer := 3 to len(aColDescr)
			//monta cabecalho
			RelCabec1( @nLin ,cTitulo, wndRel ,Tamanho ,aCateg, .T. )
				                                       			        
			If nLinPer == 4
				@ nLin , 01 PSAY Substr(OemToAnsi(aCateg[nCateg][2]),1,20) // descricao 				
			EndIf			               
			    
			// Eh o total da categoria.
			If lImpresso .AND. nLinPer == 5 .AND. alltrim(aCateg[nCateg][1]+"Z") == alltrim(aCateg[nCateg][4]) 
				@ nLin ,01 PSAY OemToAnsi("TOTAL") 
				lImpresso := .F. 
			EndIf			
			
			@ nLin ,24 PSAY OemToAnsi(aColDescr[nLinPer]) // Periodo, Orcado, Realizado, Diferenca...  
			
			// varre os periodos( periodo1 ,periodo 2 ,etc )
			For nPeriodo := 1 to nQtdPer
				// sao valores numericos
				cMsg := TRANSFORM(aCateg[nCateg][3][nPeriodo][nLinPer] ,"@E 99,999,999,999.99")
				// se for a ultima linha, imprime o percentual de diferenca
				If nLinPer == len(aColDescr)                                                   
					cMsg := TRANSFORM(aCateg[nCateg][3][nPeriodo][nLinPer] ,"@R 99999.99%")
				Endif
				nCol := aColPer[nLinPer][nPeriodo]
				@nLin ,nCol PSAY AllTrim(cMsg)
			Next nPeriodo
			
			// avanca uma linha
			PrnNextLine( @nLin ,1 ,cTitulo ,wndRel ,Tamanho )
			
		Next nLinPer
		// excluir os periodos processados
		For nPeriodo :=1 to nQtdPer
			aDel( aCateg[nCateg][3],1 )
		Next nPeriodo
		aSize(aCateg[nCateg][3],len(aCateg[nCateg][3])- nQtdPer)
		
		// avanca uma linha
		PrnNextLine( @nLin ,1 ,cTitulo ,wndRel ,Tamanho )
	End
	
Next nCateg

If nLin >= _nMinLin
	// rodape
	Roda()
EndIf

Return .T. 
    
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³prnNextLine³ Autor ³ Reynaldo Miyashita ³ Data ³ 14.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Faz o avanco de n linha(s) no relatorio.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1C100Proc()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PrnNextLine( nLin ,nLinhas ,cTitulo ,wndRel ,Tamanho )

	nLin := nLin + nLinhas
	If nLin > _nMaxLin
		// rodape
		Roda()
		nLin := 1
	EndIf
	
Return( .T. )	


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³RelCabec   ³ Autor ³ Reynaldo Miyashita ³ Data ³ 14.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o cabecalho do relatorio.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RelCabec()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RelCabec( nLin ,cTitulo, wndRel ,nTamanho )
Local cSubTit := ""

	If nLin == 1
		dbSelectArea("SED")
		cSubTit := padr("CATEGORIA",(len(SED->ED_CODCAT)*2)+1) + "DESCRICAO"
		Cabec(cTitulo,cSubTit ,,wndRel,nTamanho)
		nLin := _nMinLin
	EndIf
	
Return( .T. )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³RelCabec1 ³ Autor ³ Thiago Cachello       ³ Data ³10.05.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o cabecalho do relatorio.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RelCabec1()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function RelCabec1( nLin ,cTitulo, wndRel ,nTamanho ,aCateg, lImprime)
Local nLinPer   := 0
Local nQtdPer   := 0
Local nPeriodo  := 0
Local nCateg    := 0
Local cMsg1		:= "" 
Local cMsg2		:= "" 
Local aMsg         := {}                  

For nCateg := 1 to len(aCateg)	
	IncRegua()		
	If !Empty(aCateg[nCateg][1])
		If len(aCateg[nCateg][3]) > 0
			nQtdPer := Iif( len(aCateg[nCateg][3])>13,13,len(aCateg[nCateg][3]))				
		 	For nLinPer := 1 to 2
		 		For nPeriodo := 1 to nQtdPer
		 			If nLinPer == 1
		 				cMsg1 += Substr(aCateg[nCateg][3][nPeriodo][nLinPer+1],1,8) + "      "
		 			Else
		 				cMsg2 += Substr(aCateg[nCateg][3][nPeriodo][nLinPer],12,8) + "      "
		 			EndIf			 			
		 		Next nPeriodo
		 	Next nLinPer
			Exit
		EndIf
 	EndIf
Next nCateg

//Grava o array para ser usado no TReport
aAdd(aMsg,{cMsg1,cMsg2})

If lImprime
	If nLin == 1	
		dbSelectArea("SED")
		Cabec(cTitulo,STR0002+cMsg1,STR0004+cMsg2,wndRel,nTamanho)
		nLin := _nMinLin
		nLin++
	EndIf
EndIf

Return aMsg

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM1C100Proc³ Autor ³ Reynaldo Miyashita ³ Data ³ 14.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ gera os dados para o relatorio.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM1C100Proc()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM1C100Proc(lSetPrint,oReport,lLayEco)
Local nVlrReal    := 0
Local nVlrOrc     := 0
Local nTotOrc     := 0
Local nTotReal    := 0
Local cMoeda      := alltrim(str(MV_PAR04))
Local cDescr      := ""
Local nTam        := 0
Local dIni        := ctod("  /  /  ")
Local dFim        := ctod("  /  /  ")
Local aCateg      := {}
Local lAcumulado  := (mv_par07==2)
Local nTotRunRate := 0
Local nPerOrc     := 0
Local nPerReal    := 0
Local lFilSED     := .F.
Local aArea       := GetArea()
Local nLenCat     := 0
Private cFilSED   := ""
Private cFilSEC   := ""
Private cFilSE5   := ""
Private cFilSE1   := ""
Private cFilSE2   := ""

//
// busca as categorias financeiras que foi informado nos parametros
//
dbSelectArea("SED") 
SetRegua(RecCount())
dbSetOrder(1)
dbSeek(xFilial("SED")+mv_par02,.T.)
cFilSED := xFilial("SED")
While SED->ED_FILIAL == cFilSED .And. !Eof() .And. SED->ED_CODCAT >= mv_par02 .And. SED->ED_CODCAT <= mv_par03
	//Filtro TReport
	If !lSetPrint
		If !lLayEco
			lFilSED := IIF(!Empty(oReport:Section(1):GetAdvplExp("SED")),&("SED->("+oReport:Section(1):GetAdvplExp("SED")+")"),.T.)
			If !lFilSED
				SED->(DbSkip())
				Loop
			EndIf
		EndIf
	EndIf
	
	//Filtro TReport
	If !lSetPrint
		If !lLayEco			
			lFilSED := IIF(!Empty(oReport:Section(3):GetAdvplExp("SED")),&("SED->("+oReport:Section(3):GetAdvplExp("SED")+")"),.T.)
			If !lFilSED
				SED->(DbSkip())
				Loop
			EndIf			
		EndIf
	EndIf
	IncRegua()

	aItPeriodos := {}
	nTotOrc   := 0
	nTotReal  := 0
	
	//
	// busca os periodos do exercicio informado
	//
	dbSelectArea("SEC") 
	dbSetOrder(1)
	dbSeek(xFilial("SEC")+mv_par01,.T.)
	cFilSEC := xFilial("SEC")
	While SEC->EC_FILIAL == cFilSEC .And. !Eof() .And. SEC->EC_CODIGO == mv_par01
		// limpa os valores para o proximo periodo		
		nVlrReal := 0
		nVlrOrc  := 0
		
		//
		// busca o orcamento da categoria financeira
		//
		dbSelectArea("SEF")
		dbSetOrder(1)
		If dbSeek(xFilial("SEF")+SEC->EC_CODIGO+SEC->EC_ITEM+cMoeda+SED->ED_CODCAT)
			If SED->ED_TPCART $ "1/7"
				nVlrOrc += xMoeda(SEF->EF_VALOR ,val(SEF->EF_MOEDA) ,val(cMoeda) ,dDataBase() )
			Else
				nVlrOrc -= xMoeda(SEF->EF_VALOR ,val(SEF->EF_MOEDA) ,val(cMoeda) ,dDataBase() )
			EndIf
			
		EndIf
		
		//
		// busca os lançamentos referente ao periodo
		//
		If mv_par10 == 1
		
		nLenCat := LEN(Alltrim(SED->ED_CODCAT))
			dbSelectArea("SE5")
			dbSetOrder(1)
			dbSeek(xFilial("SE5")+dTos(SEC->EC_INICIO),.T.)
			cFilSE5 := xFilial("SE5")
			While SE5->E5_FILIAL == cFilSE5 .And. !Eof() ;
				.AND. ( SE5->E5_DTCRED >= SEC->EC_INICIO .AND. SE5->E5_DTCRED <= SEC->EC_FINAL )
				
				IF Left(Alltrim(SE5->E5_CODCAT),nLenCat) == Alltrim(SED->ED_CODCAT) .And. nLenCat > 0
					// se for a receber
					If SE5->E5_RECPAG = "R"
						nVlrReal += xMoeda(SE5->E5_VALPAG ,1 ,val(cMoeda) ,SE5->E5_DTCRED )
					Else
						nVlrReal -= xMoeda(SE5->E5_VALPAG ,1 ,val(cMoeda) ,SE5->E5_DTCRED )
					EndIf
				EndIf
				
				dbSelectArea("SE5")
				dbSkip()
			EndDo
			
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CONTAS A RECEBER                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			dbSelectArea("SE1")
			dbSetOrder(5)
			dbSeek(xFilial("SE1")+dTos(SEC->EC_INICIO),.T.)
			cFilSE1 := xFilial("SE1")
			
			While SE1->E1_FILIAL == cFilSE1 .And. !Eof() ;
				.AND. ( SE1->E1_EMISSAO >= SEC->EC_INICIO .AND. SE1->E1_EMISSAO <= SEC->EC_FINAL )
					If SE1->E1_CODCAT == SED->ED_CODCAT
						nVlrReal += xMoeda(SE1->E1_VALOR ,1 ,val(cMoeda) ,SE1->E1_EMISSAO )
					EndIf
				dbSelectArea("SE1")
				SE1->(dbSkip())
			EndDo		

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ CONTAS A PAGAR                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			dbSelectArea("SE2")
			dbSetOrder(6)
			dbSeek(xFilial("SE2")+dTos(SEC->EC_INICIO)+SED->ED_CODCAT,.T.)
			cFilSE2 := xFilial("SE2")
			
			While SE2->E2_FILIAL == cFilSE2 .And. !Eof() ;
				.AND. ( SE2->E2_EMISSAO >= SEC->EC_INICIO .AND. SE2->E2_EMISSAO <= SEC->EC_FINAL )
					If SE2->E2_CODCAT == SED->ED_CODCAT
						nVlrReal -= xMoeda(SE2->E2_VALOR ,1 ,val(cMoeda) ,SE2->E2_EMISSAO )
					EndIf
		
				dbSelectArea("SE2")
				SE2->(dbSkip())
			EndDo		
			
		EndIf
		
		cDescr := AllTrim( SEC->EC_DESCRI )
		nTam   := len(SEC->EC_DESCRI)-len(cDescr)
		cDescr := replicate("-",nTam/2) + cDescr + replicate("-",nTam/2)
		
		If empty(dIni) .OR. SEC->EC_INICIO < dIni
			dIni := SEC->EC_INICIO 
		Endif
		
		If SEC->EC_FINAL > dFim
			dFim := SEC->EC_FINAL
		Endif
		    
		// os periodos anteriores do selecionado, deve totalizar 
		// os valores de realizado
		If SEC->EC_ITEM < MV_PAR05 
			nTotRunRate += nVlrReal
		EndIf
		
		// acumula os valores
		nPerOrc  += nVlrOrc
		nPerReal += nVlrReal
		
		If lAcumulado
			// totais de orcado e realizado no exercicio 
			nTotOrc  += nVlrOrc 
			nTotReal += nVlrReal
	
			// adicona os valores orcados para o exercicio
			nTotRunRate += nVlrOrc
		EndIf
		
		// filtra os periodos
		If SEC->EC_ITEM >= MV_PAR05 .AND. SEC->EC_ITEM <= MV_PAR06 
			
			If!lAcumulado
				// totais de orcado e realizado no exercicio 
				nTotOrc  += nVlrOrc 
				nTotReal += nVlrReal
		
				// adicona os valores orcados para o exercicio
				nTotRunRate += nVlrOrc
			EndIf
			
			// valores por periodo
			If mv_par07 == 1
				nPerOrc  := nVlrOrc 
				nPerReal := nVlrReal
			EndIf                   
			
			//
			// MV_PAR08 == 1 (Imprime Running Rate) 
			//  Deve calcular a diferenca entre running rate com o orcado
			// Caso contrario, realizado com o orcado
			If mv_par08 == 1
				//
				// Valores do running rate e orcado no periodo do exercicio.
				//
				aAdd( aItPeriodos ,{ cDescr ;
				                    ,iIf( lAcumulado ,dIni ,SEC->EC_INICIO ) ;
				                    ,SEC->EC_FINAL  ;
				                    ,nTotRunRate ;
				                    ,nPerOrc  ;
				                    ,nTotRunRate-nPerOrc ;
				                    ,Iif(nPerOrc<>0,((nTotRunRate/nPerOrc)-1)*100,100) } )
			Else
				//
				// Valores do orcado e realizado no periodo do exercicio.
				//
				aAdd( aItPeriodos ,{ cDescr ;
				                    ,iIf( lAcumulado ,dIni ,SEC->EC_INICIO ) ;
				                    ,SEC->EC_FINAL  ;
				                    ,nPerOrc ;
				                    ,nPerReal  ;
				                    ,nPerReal-nPerOrc ;
									,Iif(nPerOrc<>0,((nPerReal/nPerOrc)-1)*100,100) } )
			EndIf
						
		EndIf
		
		dbSelectArea("SEC")
		dbSkip()
	
	EndDo
	
	nPerReal := 0
	nPerOrc  := 0

	If ( nTotOrc <> 0 .OR. nTotReal <> 0 ) .OR. ( nTotRunRate > 0 .AND. mv_par08 == 1)
		If ! lAcumulado
			//
			// MV_PAR08 == 1 (Imprime Running Rate) 
			//  Deve calcular a diferenca entre running rate com o orcado
			// Caso contrario, realizado com o orcado
			If mv_par08 == 1
				//
				// Valores do orcado e realizado no periodo do exercicio.
				//
				aAdd( aItPeriodos ,{ replicate("-",12)+" Total "+replicate("-",11) ;
				                    ,dIni ;
				                    ,dFim ;
				                    ,nTotRunRate ;
				                    ,nTotOrc  ;
				                    ,nTotRunRate-nTotOrc ;
				                    ,Iif(nTotOrc<>0,((nTotRunRate/nTotOrc)-1)*100,100) } )
			Else
				//
				// Valores do orcado e realizado no periodo do exercicio.
				//
				aAdd( aItPeriodos ,{ replicate("-",12)+" Total "+replicate("-",11) ;
				                    ,dIni ;
				                    ,dFim ;
				                    ,nTotOrc  ;
				                    ,nTotReal ;
				                    ,nTotReal-nTotOrc ;
									,Iif(nTotOrc<>0,((nTotReal/nTotOrc)-1)*100,100) } )

			EndIf
			
		EndIf
		
		//
		// categoria financeria com os valores e orcados separado por periodo do exercicio
		//
		aAdd( aCateg ,{ SED->ED_CODCAT ,SED->ED_DESCRI ,aItPeriodos ,SED->ED_CODCAT })
		
	EndIf
	
	nTotRunRate := 0
	
	dbSelectArea("SED")
	dbSkip()
	
EndDo

// totaliza as categorias
aCatFin := c100TotLvl( aCateg )

RestArea(aArea)

Return aCatFin

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³c100TotLvl ³ Autor ³ Reynaldo Miyashita ³ Data ³ 14.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Esta rotina tem a finalidade de processar os totais por    ³±±
±±³          ³ categoria.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ c100TotLvl( aCateg )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aCateg - Categorias financeiras com valor orcado e         ³±±
±±³          ³ realizado.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function c100TotLvl( aCateg )

Local cMascNat  := GetMv("MV_MASCNAT")
Local nPosMasc  := 0
Local nTamMasc  := 0
Local nCateg    := 0
Local cCodCat   := ""
Local nBusca    := 0
Local nPeriodo  := 0
Local aPerValor := {}
Local aCatFin   := {}
Local aPeriodo  := {}
Local aArea     := GetArea()
Local aAreaSED  := {}

// acrescentado para indicar que eh ultima categoria financeira
aAdd( aCateg, {"","",{},"" })

// loop nos niveis das categorias
For nPosMasc := 1 to len(cMascNat)               
	// tamanho para mascara
	nTamMasc +=  val(substr( cMascnat,nPosMasc,1))
		                       
	SetRegua(Len(aCateg))
	// loop nas categorias com valor orcado e/ou realizado
	For nCateg := 1 To Len(aCateg)
	
		IncRegua()
		
	    // se houve troca de categoria
		If allTrim(cCodCat) != alltrim(left( aCateg[nCateg][1] ,nTamMasc))
			// Senao foi totalizado a categoria, inclui
			If ! Empty( cCodCat ) .AND. aScan( aCatFin,{|aCateg|aCateg[4] == alltrim(cCodCat)+"Z" }) == 0
				// Ira somente adicionar a categoria financeira 
				// se existir categoria financeira abaixo dela.
				dbSelectArea("SED")
				dbSetOrder(1)
				If dbSeek(xFilial("SED")+ cCodCat+" " )
					dbSkip()
					If alltrim(cCodCat) == left(SED->ED_CODCAT,len(alltrim(cCodCat)))
						aAreaSED := GetArea()
						dbSeek(xFilial("SED")+ cCodCat+" " )
						aAdd( aCatFin ,{ cCodCat ;
						                ,SED->ED_DESCRI ;
						                ,aPerValor ;
						                ,alltrim(cCodCat)+"Z"} )
						restArea(aAreaSED)

					EndIf
				EndIf
			EndIf
			cCodCat := left(aCateg[nCateg][1],nTamMasc)
			aPerValor := {}
			nCatSub := 0
		EndIf

		aPeriodo := {}
		
		For nPeriodo := 1 To len(aCateg[nCateg][3])
			// faz a busca do periodo
			nBusca := aScan( aPerValor,{ |aElem| aElem[1] == aCateg[nCateg][3][nPeriodo][1] })
			If nBusca > 0
				//
				// Valores do orcado e realizado no periodo do exercicio.
				//
				aPerValor[nBusca][3] += aCateg[nCateg][3][nPeriodo][4]
				aPerValor[nBusca][4] += aCateg[nCateg][3][nPeriodo][5]
				aPerValor[nBusca][5] += aCateg[nCateg][3][nPeriodo][6]    				
				// se for running rate, calcula a porcentagem de diferenca
				If mv_par08 == 1
					aPerValor[nBusca][6] := Iif(aPerValor[nBusca][4]<>0,((aPerValor[nBusca][3]/aPerValor[nBusca][4])-1)*100,100) 
				Else
					aPerValor[nBusca][6] := Iif(aPerValor[nBusca][3]<>0,((aPerValor[nBusca][4]/aPerValor[nBusca][3])-1)*100,100) 
				Endif
				
			Else
				//
				// Valores do orcado e realizado no periodo do exercicio.
				//
				aAdd( aPerValor ,{ aCateg[nCateg][3][nPeriodo][1] ;
				                  ,dtoc(aCateg[nCateg][3][nPeriodo][2]) + " a " ;
				                  +dtoc(aCateg[nCateg][3][nPeriodo][3]) ;
				                  ,aCateg[nCateg][3][nPeriodo][4] ;
				                  ,aCateg[nCateg][3][nPeriodo][5] ;
				                  ,aCateg[nCateg][3][nPeriodo][6] ;
				                  ,aCateg[nCateg][3][nPeriodo][7] ;
				                 })
				                  
            Endif
            
			//
			// Valores do orcado e realizado no periodo do exercicio.
			//
			aAdd( aPeriodo ,{ aCateg[nCateg][3][nPeriodo][1] ;
			                 ,dtoc(aCateg[nCateg][3][nPeriodo][2]) + " a " ;
			                 +dtoc(aCateg[nCateg][3][nPeriodo][3]) ;
			                 ,aCateg[nCateg][3][nPeriodo][4] ;
			                 ,aCateg[nCateg][3][nPeriodo][5] ;
		                     ,aCateg[nCateg][3][nPeriodo][6] ;
		                     ,aCateg[nCateg][3][nPeriodo][7] ;
		                    })
			
		Next nPeriodo                         
		
		// senao encontrar a conta, acrescenta
		If aScan( aCatFin,{|aConta| alltrim(aConta[4]) == alltrim(aCateg[nCateg][4])}) == 0
			aAdd( aCatFin ,{ aCateg[nCateg][1] ;
					        ,aCateg[nCateg][2] ;
					        ,aPeriodo          ;
					        ,aCateg[nCateg][4] } )
		EndIf
		
	Next nCount          
	
Next nPosMasc

// ordena pelo codigo da categoria
aSort( aCatFin,,,{|x,y|x[4]<y[4]})

restArea( aArea ) 

Return aCatFin
