#INCLUDE "sm3c050.ch"
#include "SDIC.CH"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM3C050  ³ Autor ³ Wanderley Goncalves   ³ Data ³19.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Saldos em estoque                                          ³±±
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
Function SM3C050()

Local aPerg := {;
{"M3C050","01",STR0045,STR0045,STR0045,"mv_ch1","N", 1,0,1,"C","","mv_par01","Produto","Producto","Product","","","Tipo","Tipo","Type","","","Descrição","Descripcion","Description","","","Grupo","Grupo","Group","","","","","","",""},;
{"M3C050","02",STR0046,STR0046,STR0046,"mv_ch2","C",15,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
{"M3C050","03",STR0047,STR0047,STR0047,"mv_ch3","C",15,0,0,"G","","mv_par03","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;
{"M3C050","04",STR0048,STR0048,STR0048,"mv_ch4","C", 4,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},;
{"M3C050","05",STR0049,STR0049,STR0049,"mv_ch5","C", 4,0,0,"G","","mv_par05","","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","SBM"},;
{"M3C050","06",STR0050,STR0050,STR0050,"mv_ch6","C", 1,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"M3C050","07",STR0051,STR0051,STR0051,"mv_ch7","C", 1,0,0,"G","","mv_par07","","","","Z","","","","","","","","","","","","","","","","","","","","",""},;
{"M3C050","08",STR0052,STR0052,STR0052,"mv_ch8","C", 2,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SAG"},;
{"M3C050","09",STR0053,STR0053,STR0053,"mv_ch9","C", 2,0,0,"G","","mv_par09","","","","ZZ","","","","","","","","","","","","","","","","","","","","","SAG"},;
{"M3C050","10",STR0054,STR0054,STR0054,"mv_chA","N", 1,0,1,"C","","mv_par10","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""},;
{"M3C050","11",STR0055,STR0055,STR0055,"mv_chB","N", 1,0,1,"C","","mv_par11","Atual","Actual","Current","","","Fechamento","Cierre","Closing","","","Movimento","Movimiento","Transaction","","","","","","","","","","","",""},;
{"M3C050","12",STR0056,STR0056,STR0056,"mv_chC","N", 1,0,1,"C","","mv_par12","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""},;
{"M3C050","13",STR0057,STR0057,STR0057,"mv_chD","N", 1,0,1,"C"," ","mv_par13","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""},;
{"M3C050","14",STR0058,STR0058,STR0058,"mv_chE","N", 1,0,1,"C","","mv_par14","Médio","Médio","Médio","","","Final","Final","Final","","","Atual","Atual","Atual","","","","","","","","","","","",""} ,;
{"M3C050","15",STR0059,STR0059,STR0059,"mv_chF","C", 1,0,1,"C"," ","mv_par15","Sim","Si","Yes","","","Nao","No","No",'',"","","","",'',"","","","",'',"","","","",'',""},;
{"M3C050","16",STR0060,STR0060,STR0060,"mv_chg","C",20,0,0,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"M3C050","17",STR0061,STR0061,STR0061,"mv_chh","C",20,0,0,"G","","mv_par17","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","",""},;
{"M3C050","18",STR0062,STR0062,STR0062,"mv_chi","D",8,0,0,"G","","mv_par18","","","","01/01/01","","","","","","","","","","","","","","","","","","","","",""},;
{"M3C050","19",STR0063,STR0063,STR0063,"mv_chj","D",8,0,0,"G","","mv_par19","","","","31/12/30","","","","","","","","","","","","","","","","","","","","",""},;
{"M3C050","20",STR0064,STR0064,STR0064,"mv_chk","D",8,0,0,"G","","mv_par20","","","","01/01/01","","","","","","","","","","","","","","","","","","","","",""},;
{"M3C050","21",STR0065,STR0065,STR0065,"mv_chl","D",8,0,0,"G","","mv_par21","","","","31/12/30","","","","","","","","","","","","","","","","","","","","",""}}

Private cFilSB2 := xFilial("SB2")

CreateSX1(aPerg)  

AjustaSX1()

Pergunte("M3C050",.F.) 

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M3C050")
	oReport:PrintDialog()
Else
	SetPrint("SM3C050",STR0026,"M3C050",220,.F.,.T.) //'Saldos em Estoque'
	
	SetDefault()
	
	RptStatus({|lEnd| M3050IMP(@lEnd)},STR0026) //'Saldos em Estoque'
	
	EndPrint()
EndIf
                 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  12/07/12   º±±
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

oReport:= TReport():New("SM3C050",STR0026,cPerg, {|oReport| ReportPrint(oReport)},STR0026,,,,,.F.)//"Saldos em Estoque"

oReport:SetLandScape()     //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Produto                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0026,{"SB1","SB2"},,,,,,.T.)//"Saldos em Estoque"
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"cCodigo"     ,"SB1",STR0028           ,PesqPict("SB1","B1_CODPROD")       ,15              ,/*lPixel*/,{|| SB1->B1_CODPROD})
TRCell():New(oSection1,"cTipo"       ,"SB1",STR0029           ,PesqPict("SB1","B1_TIPO")          ,1               ,/*lPixel*/,{|| SB1->B1_TIPO})
TRCell():New(oSection1,"cGrupo"      ,"SB1",STR0007           ,PesqPict("SB1","B1_CODGRP")        ,4               ,/*lPixel*/,{|| SB1->B1_CODGRP})
TRCell():New(oSection1,"cDesc"       ,"SB1",STR0030           ,PesqPict("SB1","B1_DESCRI")        ,40              ,/*lPixel*/,{|| SB1->B1_DESCRI},,.T.)
TRCell():New(oSection1,"cUm"         ,"SB1",STR0031           ,PesqPict("SB1","B1_CODUM")         ,2               ,/*lPixel*/,{|| SB1->B1_CODUM})
TRCell():New(oSection1,"cArm"        ,"SB2",STR0032           ,PesqPict("SB2","B2_LOCAL")         ,2               ,/*lPixel*/,{|| SB2->B2_LOCAL})
TRCell():New(oSection1,"cQuant"      ,"SB2",STR0033           ,PesqPict("SB2","B2_QATU")          ,14              ,/*lPixel*/,{|| SB2->B2_QATU},"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nCusto"      ,"SB2",STR0034           ,PesqPict("SB2","B2_QFIM")          ,14              ,/*lPixel*/,{|| SB2->B2_QFIM},"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cLote"       ,"SB2",STR0038           ,PesqPict("SB2","B2_LOTE")          ,20              ,/*lPixel*/,{|| SB2->B2_LOTE})
TRCell():New(oSection1,"cDtFabri"    ,"SB2",STR0039           ,PesqPict("SB2","B2_DTFABRI")       ,10              ,/*lPixel*/,{|| SB2->B2_DTFABRI})
TRCell():New(oSection1,"cDtValid"    ,"SB2",STR0040           ,PesqPict("SB2","B2_DTVALID")       ,10              ,/*lPixel*/,{|| SB2->B2_DTVALID})
TRCell():New(oSection1,"cQtdTer"     ,"SB2",STR0042           ,PesqPict("SB2","B2_QTNP")          ,14              ,/*lPixel*/,{|| SB2->B2_QTNP},"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cQtdPd"      ,"SB2",STR0043           ,PesqPict("SB2","B2_QNPT")          ,14              ,/*lPixel*/,{|| SB2->B2_QNPT},"RIGHT",,"RIGHT")
TRCell():New(oSection1,"cQtdReser"   ,"SB2",STR0041           ,PesqPict("SB2","B2_SALPV")         ,14              ,/*lPixel*/,{|| SB2->B2_SALPV},"RIGHT",,"RIGHT")
			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Totais                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2:= TRSection():New(oSection1,STR0044,{"SB1"},,,,,,.T.)//"Totais"
oSection2:SetTotalInLine(.F.)
oSection2:SetLineStyle(.T.)

TRCell():New(oSection2,"cTotSald"    ,"SB2",Strtran(STR0035,":","")   ,"@E 999,999,999.99999"     ,17              ,/*lPixel*/,{|| })
oSection2:Cell("cTotSald"):SetCellBreak(.T.)
TRCell():New(oSection2,"cCustTot"    ,"SB2",Strtran(STR0036,":","") + "/" + Strtran(STR0037,":","")   ,"@E 999,999,999.99999"     ,22              ,/*lPixel*/,{|| })

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  12/07/12   º±±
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
Local oSec2      := oReport:Section(1):Section(1)
Local oSetPrint  := GetObjPrinter()
Local cFiltroB1  := ""
Local cIndB1     := ""
Local cNomArq 	 := ""
Local cGrpCpo    := ""
Local cGrupo     := ""
Local lTot       := .F.
Local nTot       := 0
Local nCustTot   := 0
Local nValorAux  := 0
Local nI         := 0
Local nVFim 	 := 0
Local nValAux    := 0
Local nIndB1     := 0
Local nSalProd   := 0
Local aDescPro   := {}
Local aSaldoPrd  := {}
Local dDtFechto  := GETMV("MV_ULMES")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processos de Inicia‡„o dos Arquivos Utilizados               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SB2")
DbSetOrder(1)

dbSelectArea('SB1')
dbSetOrder(1)

cFiltroB1 := 'SB1->B1_CODPROD>="'+mv_par02+'" .And. SB1->B1_CODPROD<="'+mv_par03+'" .And. '
cFiltroB1 += 'SB1->B1_CODGRP>="'+mv_par04+'" .And. SB1->B1_CODGRP<="'+mv_par05+'" .And. '
cFiltroB1 += 'SB1->B1_TIPO>="'+mv_par06+'" .And. SB1->B1_TIPO<="'+mv_par07+'" .And. '
cFiltroB1 += 'SB1->B1_FILIAL=="'+xFilial("SB1")+'"'

If mv_par01 == 4
	cIndB1 := 'B1_CODGRP'
ElseIf mv_par01 == 3
	cIndB1 := 'B1_DESCRI'
ElseIf mv_par01 == 2
	cIndB1 := 'B1_TIPO'
Else
	cIndB1 := 'B1_CODPROD'
EndIf

cNomArq := Left(CriaTrab('',.F.),7) + 'a'

IndRegua('SB1',cNomArq,cIndB1,,cFiltroB1,STR0027) //"Selecionando Registros..."
nIndB1 := RetIndex('SB1')

#IFNDEF TOP
	dbSetIndex(cNomArq + OrdBagExt())
#ENDIF

dbSetOrder(nIndB1 + 1)

dbGoTop()

SetRegua(LastRec())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totaliza Saldo                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTot := 0

oSec1:Init()

Do While !SB1->(Eof())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Localiza produto no Cadastro de ACUMULADOS DO ESTOQUE        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SB2')
	dbGoTop()
	DbSetOrder(1)
	DbSeek(xFilial("SB2")+SB1->B1_CODPROD)
	
	lTot := .F.//Nao exibe total
	nTot := 0
	nCustTot :=0
		
	Do while !Eof() .And. cFilSB2 == SB2->B2_Filial .And. SB1->B1_CODPROD == SB2->B2_CODPROD	
	        
		If 	SB2->B2_LOCAL < Mv_Par08 .Or. SB2->B2_LOCAL > Mv_Par09
			dbSkip()
			Loop
		EndIf

		If SB1->B1_RASTRO == 'L'
			If SB2->B2_LOTE < mv_par16 .Or.	SB2->B2_LOTE > mv_par17
				dbSkip()
				Loop
			EndIf
	
			If SB2->B2_DTFABRI < mv_par18 .Or. SB2->B2_DTFABRI > mv_par19
				dbSkip()
				Loop
			EndIf
	
			If SB2->B2_DTVALID < mv_par20 .Or. SB2->B2_DTVALID > mv_par21 
				dbSkip()
				Loop
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega array com dados do produto na data base.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF mv_par11 == 3
			aSaldoPrd   := SMCalEst(SB1->B1_CODPROD,SB2->B2_LOCAL,dDataBase()+1,SB2->B2_LOTE)
			nSalProd 	:= aSaldoPrd[1]  //quantidade
		EndIf
		
 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se devera ser impressa o produto zerado             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If If(mv_par11==1,SB2->B2_QATU,If(mv_par11==2,SB2->B2_QFIM,nSalProd)) == 0 .And. mv_par10 == 2 .Or. ;
			If(mv_par11==1,SB2->B2_QATU,If(mv_par11==2,SB2->B2_QFIM,nSalProd)) > 0  .And. mv_par12 == 1
			SB2->(DbSkip())
			Loop
		EndIf
    	//caso o tipo do relatorio seja para fechamento e esse produto/armazem/lote nao tiver tido fechamento considero que seus valores devem sair
    	//no relatório
		If mv_par11 == 2 .And. SB9->( !MsSeek( xFilial("SB9")+SB2->B2_CODPROD+SB2->B2_LOCAL+SB2->B2_LOTE+Dtos( dDtFechto ) ) )
			SB2->(DbSkip())
			Loop
		EndIf

		aDescPro := QuebraTexto(SB1->B1_DESCRI, 40, Space(1))
		
		lTot := .T.//Exibe total
		
		If mv_par11 == 1
			nTot   += SB2->B2_QATU
			oSec1:Cell("cQuant"):SetValue(SB2->B2_QATU)
			oSec1:Cell("cQuant"):SetPicture(PesqPict("SB2","B2_QATU"))
		ElseIf mv_par11 == 2
			nTot   += SB2->B2_QFIM
			oSec1:Cell("cQuant"):SetValue(SB2->B2_QFIM)
			oSec1:Cell("cQuant"):SetPicture(PesqPict("SB2","B2_QFIM"))
		Else
			nTot   += nSalProd
			oSec1:Cell("cQuant"):SetValue(nSalProd)
			oSec1:Cell("cQuant"):SetPicture(PesqPict("SB2","B2_QATU"))
		EndIf
		
		If mv_par14 == 1//custo medio
			nValAux  := SB2->( &("B2_VFIM" + AllTrim(Str(MV_PAR13))) )
			nVFim    := If(mv_par13==1,SB2->B2_CM1,If(mv_par13==2,SB2->B2_CM2,If(mv_par13==3,SB2->B2_CM3,If(mv_par13==4,SB2->B2_CM4,If(mv_par13==5,SB2->B2_CM5,SB2->B2_CM1)))))
			oSec1:Cell("nCusto"):SetValue(nVFim)
			oSec1:Cell("nCusto"):SetPicture("@E 999,999,999.99999")
		ElseIf mv_par14 == 2//Final
			nValAux  := SB2->( &("B2_VFIM" + AllTrim(Str(MV_PAR13))) )
			nVFim    := If(mv_par13==1,SB2->B2_VFIM1,If(mv_par13==2,SB2->B2_VFIM2,If(mv_par13==3,SB2->B2_VFIM3,If(mv_par13==4,SB2->B2_VFIM4,If(mv_par13==5,SB2->B2_VFIM5,SB2->B2_VFIM1)))))
			oSec1:Cell("nCusto"):SetValue(nVFim)
			oSec1:Cell("nCusto"):SetPicture("@E 999,999,999.99999")
		ElseIf mv_par14 == 3//Atual
			nValAux  := SB2->( B2_QATU * &("B2_CM" + AllTrim(Str(MV_PAR13)) ) )
			nVFim    := If(mv_par13==1,(SB2->B2_QATU *SB2->B2_CM1),If(mv_par13==2,(SB2->B2_QATU *SB2->B2_CM2),If(mv_par13==3,(SB2->B2_QATU *SB2->B2_CM3),If(mv_par13==4,(SB2->B2_QATU *SB2->B2_CM4),If(mv_par13==5,(SB2->B2_QATU *SB2->B2_CM5),(SB2->B2_QATU *SB2->B2_CM1))))))
			oSec1:Cell("nCusto"):SetValue(nVFim)
			oSec1:Cell("nCusto"):SetPicture("@E 999,999,999.99999")
		EndIf
		
		If MV_PAR15 == 1//quantidade reservada
			oSec1:Cell("cQtdReser"):Enable()
		Else
			oSec1:Cell("cQtdReser"):Disable()
		EndIf
						
		nCustTot += nValAux	
						
		If MV_PAR15 == 1
			nTot    -= SB2->B2_SALPV
		EndIf
		
		oSec1:PrintLine()
		
		SB2->(DbSkip())

	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe total por produto             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If lTot
 		If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
			oSec2:Disable()
		EndIf
		oSec2:Cell("cTotSald"):SetValue(nTot)

		If MV_PAR14 <> 1//Custo medio 
			oSec2:Cell("cCustTot"):SetTitle(Strtran(STR0036,":","")) //"CUSTO TOTAL:"
			oSec2:Cell("cCustTot"):SetValue(nCustTot)
		Else 
			oSec2:Cell("cCustTot"):SetTitle(Strtran(STR0037,":","")) //"CUSTO MEDIO:"
			oSec2:Cell("cCustTot"):SetValue(nCustTot/nTot)
		EndIf		
		
		oSec2:Init()
		oSec2:PrintLine()
		oSec2:Finish()
		oReport:ThinLine()

	EndIf

	SB1->(dbSkip())
	
EndDo

oSec1:Finish()

SC6->( DbClearFilter() )
      
Roda()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB1")
RetIndex("SB1")
Set Filter to
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cNomArq + OrdBagExt())
	fErase(cNomArq+OrdBagExt())
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M3050IMP ³ Autor ³ Wanderley Goncalves   ³ Data ³20.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Saldos em estoque                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M3050IMP()    							                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Parametros (perguntas)                             ³±±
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
Function  M3050IMP()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis locais exclusivas deste programa                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         
Local nLin 		 := 80
Local cFiltroB1 := ''
Local cIndB1    := ''
Local cNomArq 	 := ''
Local nIndB1    := 0
Local nSalProd  := 0
Local aSaldoPrd
Local oSetPrint := GetObjPrinter()
Local cGrpCpo   := ""
Local cGrupo    := ""
Local lTot      := .F.
Local nTot      := 0
Local nCustTot  := 0
Local nValorAux := 0
Local nI        := 0
Local aDescPro  := {}
Local dDtFechto := GETMV("MV_ULMES")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processos de Inicia‡„o dos Arquivos Utilizados               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SB2")
DbSetOrder(1)

dbSelectArea('SB1')
dbSetOrder(1)

cFiltroB1 := 'SB1->B1_CODPROD>="'+mv_par02+'" .And. SB1->B1_CODPROD<="'+mv_par03+'" .And. '
cFiltroB1 += 'SB1->B1_CODGRP>="'+mv_par04+'" .And. SB1->B1_CODGRP<="'+mv_par05+'" .And. '
cFiltroB1 += 'SB1->B1_TIPO>="'+mv_par06+'" .And. SB1->B1_TIPO<="'+mv_par07+'" .And. '
cFiltroB1 += 'SB1->B1_FILIAL=="'+xFilial("SB1")+'"'

If mv_par01 == 4
	cIndB1 := 'B1_CODGRP'
ElseIf mv_par01 == 3
	cIndB1 := 'B1_DESCRI'
ElseIf mv_par01 == 2
	cIndB1 := 'B1_TIPO'
Else
	cIndB1 := 'B1_CODPROD'
EndIf

cNomArq := Left(CriaTrab('',.F.),7) + 'a'

IndRegua('SB1',cNomArq,cIndB1,,cFiltroB1,STR0027) //"Selecionando Registros..."
nIndB1 := RetIndex('SB1')

#IFNDEF TOP
	dbSetIndex(cNomArq + OrdBagExt())
#ENDIF

dbSetOrder(nIndB1 + 1)

dbGoTop()

SetRegua(LastRec())

oSetPrint:SendPrtInfo()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totaliza Saldo                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTot := 0

Do While !SB1->(Eof())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Localiza produto no Cadastro de ACUMULADOS DO ESTOQUE        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SB2')
	dbGoTop()
	DbSetOrder(1)
	DbSeek(xFilial("SB2")+SB1->B1_CODPROD)
	
	lTot := .F.//Nao exibe total
	nTot := 0
	nCustTot :=0	
	Do while !Eof() .And. cFilSB2 == SB2->B2_Filial .And. SB1->B1_CODPROD == SB2->B2_CODPROD	
	        
		If 	SB2->B2_LOCAL < Mv_Par08 .Or. SB2->B2_LOCAL > Mv_Par09
			dbSkip()
			Loop
		EndIf

		If SB1->B1_RASTRO == 'L'
			If  SB2->B2_LOTE < mv_par16 .Or. SB2->B2_LOTE > mv_par17
				dbSkip()
				Loop
			EndIf
	
			If SB2->B2_DTFABRI < mv_par18 .Or. SB2->B2_DTFABRI > mv_par19
				dbSkip()
				Loop
			EndIf
	
			If SB2->B2_DTVALID < mv_par20 .Or. SB2->B2_DTVALID > mv_par21
				dbSkip()
				Loop
			EndIf
		EndIf

		If nLin > 55
			nLin := Cabec(,{||M3C050CB()},"","SM3C050")+1
    	EndIf
    	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega array com dados do produto na data base.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF mv_par11 == 3
			aSaldoPrd   := SMCalEst(SB1->B1_CODPROD,SB2->B2_LOCAL,dDataBase()+1,SB2->B2_LOTE)
			nSalProd 	:= aSaldoPrd[1]  //quantidade
		EndIf
		
 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se devera ser impressa o produto zerado             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If If(mv_par11==1,SB2->B2_QATU,If(mv_par11==2,SB2->B2_QFIM,nSalProd)) == 0 .And. mv_par10 == 2 .Or. ;
			If(mv_par11==1,SB2->B2_QATU,If(mv_par11==2,SB2->B2_QFIM,nSalProd)) > 0  .And. mv_par12 == 1
			SB2->(DbSkip())
			Loop
		EndIf
    	//caso o tipo do relatorio seja para fechamento e esse produto/armazem/lote nao tiver tido fechamento considero que seus valores devem sair
    	//no relatório
		If mv_par11 == 2 .And. SB9->( !MsSeek( xFilial("SB9")+SB2->B2_CODPROD+SB2->B2_LOCAL+SB2->B2_LOTE+Dtos( dDtFechto ) ) )
			SB2->(DbSkip())
			Loop
		EndIf

		aDescPro := QuebraTexto(SB1->B1_DESCRI, 40, Space(1))
		
		lTot := .T.//Exibe total
		nLin++
		@ nLin, 001 PSay SB1->B1_CODPROD
		@ nLin, 020 PSay SB1->B1_TIPO
		@ nLin, 026 PSay SB1->B1_CODGRP
		@ nLin, 035 PSay aDescPro[1]
		@ nLin, 079 PSay SB1->B1_CODUM
		@ nLin, 086 Psay SB2->B2_LOCAL

		If mv_par11 == 1
			nTot   += SB2->B2_QATU
			@ nLin, 090 PSay Transform(SB2->B2_QATU,FieldDIC("B2_QATU",SD_FPICTURE,"SB2" ))
		ElseIf mv_par11 == 2
			nTot   += SB2->B2_QFIM
			@ nLin, 090 Psay Transform(SB2->B2_QFIM,FieldDIC("B2_QFIM",SD_FPICTURE,"SB2" ))
		Else
			nTot   += nSalProd
			@ nLin, 090 PSay Transform(nSalProd,FieldDIC("B2_QATU",SD_FPICTURE,"SB2" ))
		EndIf

		If mv_par14 == 1//custo medio
			nValAux  := SB2->( &("B2_VFIM" + AllTrim(Str(MV_PAR13))) )
			@ nLin, 109 PSay Transform(If(mv_par13==1,SB2->B2_CM1,If(mv_par13==2,SB2->B2_CM2,If(mv_par13==3,SB2->B2_CM3,If(mv_par13==4,SB2->B2_CM4,If(mv_par13==5,SB2->B2_CM5,SB2->B2_CM1))))),FieldDIC("B2_CM"+Str(mv_par13,1),SD_FPICTURE,"SB2" ))
		ElseIf mv_par14 == 2//Final
			nValAux  := SB2->( &("B2_VFIM" + AllTrim(Str(MV_PAR13))) )
			@ nLin, 109 PSay Transform(If(mv_par13==1,SB2->B2_VFIM1,If(mv_par13==2,SB2->B2_VFIM2,If(mv_par13==3,SB2->B2_VFIM3,If(mv_par13==4,SB2->B2_VFIM4,If(mv_par13==5,SB2->B2_VFIM5,SB2->B2_VFIM1))))),FieldDIC("B2_VFIM"+Str(mv_par13,1),SD_FPICTURE,"SB2" ))
		ElseIf mv_par14 == 3//Atual
			nValAux  := SB2->( B2_QATU * &("B2_CM" + AllTrim(Str(MV_PAR13)) ) )
			@ nLin, 109 PSay Transform(If(mv_par13==1,SB2->(B2_QATU *B2_CM1),If(mv_par13==2,(B2_QATU *B2_CM2),If(mv_par13==3,(B2_QATU *B2_CM3),If(mv_par13==4,(B2_QATU *B2_CM4),If(mv_par13==5,(B2_QATU *B2_CM5),SB2->(B2_QATU *B2_CM1)))))),FieldDIC("B2_VATU"+Str(mv_par13,1),SD_FPICTURE,"SB2" ))
		EndIf
		
		@ nLin, 128 Psay SB2->B2_LOTE
		@ nLin, 141 Psay DTOC(SB2->B2_DTFABRI)
		@ nLin, 153 Psay DTOC(SB2->B2_DTVALID)
		@ nLin, 165 PSay Transform(SB2->B2_QTNP,FieldDIC("B2_QTNP",SD_FPICTURE,"SB2" ))
		@ nLin, 184 PSay Transform(SB2->B2_QNPT,FieldDIC("B2_QNPT",SD_FPICTURE,"SB2" ))

		If MV_PAR15 == 1//quantidade reservada
			@ nLin, 203 Psay Transform(SB2->B2_SALPV,FieldDIC("B2_SALPV",SD_FPICTURE,"SB2" ))
		EndIf

						
		nCustTot += nValAux	

		For nI := 2 to Len(aDescPro)
			nLin++
			@ nLin, 035 PSay aDescPro[nI]
		Next nI
						
		If MV_PAR15 == 1
			nTot    -= SB2->B2_SALPV
		EndIf
		
		SB2->(DbSkip())

	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe total por produto             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If lTot
		nLin+=2
 		
		@nLin,001 PSAY OemToAnsi(STR0035) //"SALDO EM ESTOQUE:"
		@nLin,020 PSAY nTot Picture FieldDIC("B2_QATU",SD_FPICTURE,"SB2" )
		nLin++
	   //	@nLin,134 PSAY OemToAnsi(STR0036) //"CUSTO TOTAL:"
	//	@nLin,143 PSAY nCustTot Picture FieldDIC("B2_VATU1",SD_FPICTURE,"SB2" )

		If MV_PAR14 <> 1//Custo medio 
			@nLin,001 PSAY OemToAnsi(STR0036) //"CUSTO TOTAL:"
			@nLin,020 PSAY nCustTot Picture FieldDIC("B2_VATU1",SD_FPICTURE,"SB2" )
		Else
			@nLin,001 PSAY OemToAnsi(STR0037) //"CUSTO MEDIO:"
			@nLin,020 PSAY nCustTot / nTot Picture FieldDIC("B2_VATU1",SD_FPICTURE,"SB2" )
		EndIf		
		nLin++                                                                		
 		@nLin,000 PSAY __PrtThinLine()                      

		
		nLin+=2
	EndIf

	SB1->(dbSkip())
	
EndDo
SC6->( DbClearFilter() )
      
Roda()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB1")
RetIndex("SB1")
Set Filter to
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indices de trabalho                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File(cNomArq + OrdBagExt())
	fErase(cNomArq+OrdBagExt())
EndIf
 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ M3C050CB ³ Autor ³ Wanderley Goncalves Jr³ Data ³ 20.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime linha detalhe                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ M3C050CB()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function M3C050CB()

If MV_PAR15 == 1
	cString := 	" "+STR0028 + Space(18-Len(STR0028))+; //"Código"
					STR0029 + Space(07-Len(STR0029))+; //"TP"
					STR0007 + Space(09-Len(STR0007))+; //"Grupo"
					STR0030 + Space(44-Len(STR0030))+; //"Descricao"
					STR0031 + Space(07-Len(STR0031))+; //"UM"
					STR0032 + Space(10-Len(STR0032))+; //"Arm."
					STR0033 + Space(24-Len(STR0033))+; //"Quantidade"
					STR0034 + Space(7-Len(STR0034))+; //"Custo"
					STR0038 + Space(12-Len(STR0038))+; //"Lote"
					STR0039 + Space(12-Len(STR0039))+; //"Dt.Fabri."
					STR0040 + Space(13-Len(STR0040))+; //"Dt.Valid."				
					STR0042 + Space(19-Len(STR0042))+; //"Qt.Ter.Nos.Poder"
					STR0043 + Space(23-Len(STR0043))+; //"Qt.Nos.Poder Ter."
					STR0041	                           //"QTD Reservada:"
Else
	cString := 	" "+STR0028 + Space(18-Len(STR0028))+; //"Código"
					STR0029 + Space(07-Len(STR0029))+; //"TP"
					STR0007 + Space(09-Len(STR0007))+; //"Grupo"
					STR0030 + Space(44-Len(STR0030))+; //"Descricao"
					STR0031 + Space(07-Len(STR0031))+; //"UM"
					STR0032 + Space(10-Len(STR0032))+; //"Arm."
					STR0033 + Space(24-Len(STR0033))+; //"Quantidade"
					STR0034 + Space(7-Len(STR0034))+; //"Custo"
					STR0038 + Space(12-Len(STR0038))+; //"Lote"
					STR0039 + Space(12-Len(STR0039))+; //"Dt.Fabri."
					STR0040 + Space(13-Len(STR0040))+; //"Dt.Valid."				
					STR0042 + Space(19-Len(STR0042))+; //"Qt.Ter.Nos.Poder"
					STR0043                            //"Qt.Nos.Poder Ter."
EndIf


Return (cString)    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Fabio Alves Silva   º Data ³ 11/04/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SM3C050                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aArea := GetArea()

dbSelectArea("SX1")
dbSetOrder(1)

If dbSeek("M3C05008")
	RecLock("SX1")
	Replace X1_F3 with 'SAG'	
	MsUnlock()
EndIf

If dbSeek("M3C05009")
	RecLock("SX1")
	Replace X1_F3 with 'SAG'	
	MsUnlock()
EndIf

RestArea( aArea ) 

Return     