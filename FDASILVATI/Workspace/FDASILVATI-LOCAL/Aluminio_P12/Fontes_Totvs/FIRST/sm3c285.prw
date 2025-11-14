#INCLUDE "sm3c285.ch"
#include "SDIC.CH"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM3C285  ³ Autor ³WILSON JORGE TEDOKON   ³ Data ³ 11/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Listagem dos itens inventariados                           ³±±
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
Function SM3C285()
Local cPerg := "M3C285"
Local aPerg := {;
{cPerg,"01",STR0005,STR0005,STR0005,"mv_ch1","C",15,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
{cPerg,"02",STR0006,STR0006,STR0006,"mv_ch2","C",15,0,0,"G","","mv_par02","","","","ZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","SB1"},;
{cPerg,"03",STR0007,STR0007,STR0007,"mv_ch3","C",04,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},;
{cPerg,"04",STR0008,STR0008,STR0008,"mv_ch4","C",04,0,0,"G","","mv_par04","","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","SBM"},;
{cPerg,"05",STR0009,STR0009,STR0009,"mv_ch5","C",02,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SAG"},;
{cPerg,"06",STR0010,STR0010,STR0010,"mv_ch6","C",02,0,0,"G","","mv_par06","","","","ZZ","","","","","","","","","","","","","","","","","","","","","SAG"},;
{cPerg,"07",STR0011,STR0011,STR0011,"mv_ch7","D",08,0,0,"G","","mv_par07","","","","01/01/01","","","","","","","","","","","","","","","","","","","","",""},;
{cPerg,"08",STR0012,STR0012,STR0012,"mv_ch8","N",01,0,1,"C","","mv_par08","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""}}

CreateSX1(aPerg)
 
Pergunte(cPerg,.F.)

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
Else
	
	SetPrint("SM3C285",STR0004,cPerg,220,.F.,.T.) //'Inventário'
	
	SetDefault()
	
	RptStatus({|lEnd| M3285IMP(@lEnd)},STR0004) //'Inventário'
	
	EndPrint()
EndIf
                 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³David Moraes        º Data ³  06/08/12   º±±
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
Local oTotal1
Local oTotal2
Local oTotal3

oReport:= TReport():New("SM3C285",STR0001, If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport,oTotal1,oTotal2,oTotal3)},STR0001,,,,,.F.)//"Relatório de Conferência de inventário"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

oSec1 := TRSection():New(oReport,STR0013,{"SB1"},,,,,,.T.)//"Inventário"
oSec1:SetLineStyle(.F.)//Define se imprime as células da seção em linhas

TRCell():New(oSec1,"cCodigo"    ,"SB1",STR0014,PesqPict("SB1","B1_CODPROD" ),TamSX3("B1_CODPROD" )[1],/*lPixel*/,,"LEFT",,"LEFT")//"CODIGO"
TRCell():New(oSec1,"cDesc"      ,"SB1",STR0015,PesqPict("SB1","B1_DESCRI"  ),40                      ,/*lPixel*/,,"LEFT",.T.,"LEFT")//"DESCRICAO"
TRCell():New(oSec1,"cCodUm"     ,"SB1",STR0016,PesqPict("SB1","B1_CODUM"   ),TamSX3("B1_CODUM" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"UNIDADE DE MEDIDA
TRCell():New(oSec1,"cGrupProd"  ,"SB1",STR0017,PesqPict("SB1","B1_CODGRP"  ),TamSX3("B1_CODGRP" )[1] ,/*lPixel*/,,"RIGHT",,"RIGHT")//"GRUPO"
TRCell():New(oSec1,"cLocal"     ,"SB1",STR0018,PesqPict("SB2","B2_LOCAL"   ),TamSX3("B2_LOCAL" )[1]  ,/*lPixel*/,)//"ARMAZEM"
TRCell():New(oSec1,"cQuantEst"  ,"SB1",STR0019,PesqPict("SB7","B7_QTDEST"  ),TamSX3("B7_QTDEST" )[1] ,/*lPixel*/,,"RIGHT",,"RIGHT")//"QUANT EM ESTOQUE"
TRCell():New(oSec1,"cQuantInve" ,"SB1",STR0020,PesqPict("SB7","B7_QUANT"   ),TamSX3("B7_QUANT" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"QUANT INVENTARIADA"
TRCell():New(oSec1,"cDiferenca" ,"SB1",STR0021,PesqPict("SB7","B7_QUANT"   ),TamSX3("B7_QUANT" )[1]  ,/*lPixel*/,,"RIGHT",,"RIGHT")//"DIFERENCA"

oTotal1 := TRFunction():New(oSec1:Cell("cQuantEst") ,/* cID */,"SUM",,"",PesqPict("SB7","B7_QUANT"  ),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
oTotal2 := TRFunction():New(oSec1:Cell("cQuantInve"),/* cID */,"SUM",,"",PesqPict("SB7","B7_QUANT"  ),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
oTotal3 := TRFunction():New(oSec1:Cell("cDiferenca"),/* cID */,"SUM",,"",PesqPict("SB7","B7_QUANT"  ),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

Return oReport
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³David Moraes      º Data ³ 06/08/12    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport,oTotal1,oTotal2,oTotal3)
Local oSec1     := oReport:Section(1)
Local nTotQtdEst:= 0
Local nTotQtdInv:= 0
Local nTotQtdDif:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processos de Inicia‡„o dos Arquivos Utilizados               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SB1")
DbSetOrder(1) //B1_FILIAL+B1_CODPROD

DbSelectArea("SB7")
DbSetOrder(2) //B7_FILIAL+DTOS(B7_DATA)+B7_COD+B7_LOCAL+B7_LOTE
DbSeek(xFilial("SB7")+DTOS(MV_PAR07)+MV_PAR01, .T.)

oSec1:Init()
While 	SB7->( !Eof() ).And. SB7->B7_FILIAL == xFilial("SB7") .And. ;
		SB7->B7_DATA == MV_PAR07 .And. ;
		SB7->B7_COD >= MV_PAR01 .And. SB7->B7_COD <= MV_PAR02
        
	If 	SB1->( DbSeek(xFilial("SB1")+SB7->B7_COD) ) .And. ;
		(SB1->B1_CODGRP < MV_PAR03 .Or. SB1->B1_CODGRP > MV_PAR04)
		SB7->( dbSkip() )
		Loop
	EndIf
	
	If 	SB7->B7_LOCAL < MV_PAR05 .Or. SB7->B7_LOCAL > MV_PAR06
		SB7->( dbSkip() )
		Loop
	EndIf

	If	MV_PAR08 == 1
		If Empty(SB7->B7_DTPROC)
			SB7->( dbSkip() )
			Loop
		EndIf
	Else
		If !Empty(SB7->B7_DTPROC)
			SB7->( dbSkip() )
			Loop
		EndIf
	EndIf
		
	nTotQtdEst  += SB7->B7_QTDEST
	nTotQtdInv  += SB7->B7_QUANT
	nTotQtdDif  += SB7->(B7_QTDEST - B7_QUANT)
	
	If !Empty(SB1->B1_CODPROD)
		oSec1:Cell("cCodigo"   ):SetValue(SB1->B1_CODPROD)
		oSec1:Cell("cDesc"     ):SetValue(SB1->B1_DESCRI)
		oSec1:Cell("cCodUm"    ):SetValue(SB1->B1_CODUM)
		oSec1:Cell("cGrupProd" ):SetValue(SB1->B1_CODGRP)
		oSec1:Cell("cLocal"    ):SetValue(SB2->B2_LOCAL)
		oSec1:Cell("cQuantEst" ):SetValue(SB7->B7_QTDEST)
		oSec1:Cell("cQuantInve"):SetValue(SB7->B7_QUANT)
		oSec1:Cell("cDiferenca"):SetValue(SB7->(B7_QTDEST - B7_QUANT))
		oSec1:PrintLine()
	EndIf

	
	SB7->(DbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desabilita o total                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If Empty(nTotQtdEst) .And. Empty(nTotQtdInv) .And. Empty(nTotQtdDif)
	oTotal1:Disable()
	oTotal2:Disable()
	oTotal3:Disable()
EndIf

oSec1:Finish()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M3285IMP ³ Autor ³WILSON JORGE TEDOKON   ³ Data ³ 11/04/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inventario                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ M3285IMP()    							                  ³±±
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
Function  M3285IMP()
Local nLin 		 := 80
Local oSetPrint  := GetObjPrinter()
Local nI         := 0
Local aDescPro   := {}
Local nTotQtdEst := 0
Local nTotQtdInv := 0
Local nTotQtdDif := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processos de Inicia‡„o dos Arquivos Utilizados               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SB1")
DbSetOrder(1) //B1_FILIAL+B1_CODPROD

DbSelectArea("SB7")
DbSetOrder(2) //B7_FILIAL+DTOS(B7_DATA)+B7_COD+B7_LOCAL+B7_LOTE
DbSeek(xFilial("SB7")+DTOS(MV_PAR07)+MV_PAR01, .T.)

oSetPrint:SendPrtInfo()

While 	SB7->( !Eof() ).And. SB7->B7_FILIAL == xFilial("SB7") .And. ;
		SB7->B7_DATA == MV_PAR07 .And. ;
		SB7->B7_COD >= MV_PAR01 .And. SB7->B7_COD <= MV_PAR02
        
	If 	SB1->( DbSeek(xFilial("SB1")+SB7->B7_COD) ) .And. ;
		(SB1->B1_CODGRP < MV_PAR03 .Or. SB1->B1_CODGRP > MV_PAR04)
		SB7->( dbSkip() )
		Loop
	EndIf
	
	If 	SB7->B7_LOCAL < MV_PAR05 .Or. SB7->B7_LOCAL > MV_PAR06
		SB7->( dbSkip() )
		Loop
	EndIf

	If	MV_PAR08 == 1
		If Empty(SB7->B7_DTPROC)
			SB7->( dbSkip() )
			Loop
		EndIf
	Else
		If !Empty(SB7->B7_DTPROC)
			SB7->( dbSkip() )
			Loop
		EndIf
	EndIf

	If nLin > 55
		nLin := Cabec(STR0001,STR0002,"","SM3C285") //"Relatório Conferência de Inventário" //" CODIGO          DESCRICAO                 	            UM GRUPO ARM  QUANT EM ESTOQUE  QUANT INVENTARIADA   DIFERENÇA"
   	EndIf

	aDescPro := QuebraTexto(SB1->B1_DESCRI, 40, Space(1))

	nLin++
	@ nLin, 001 PSay SB1->B1_CODPROD
	@ nLin, 017 PSay aDescPro[1]
	@ nLin, 058 PSay SB1->B1_CODUM
	@ nLin, 062 PSay SB1->B1_CODGRP
	@ nLin, 067 Psay SB2->B2_LOCAL
	
	nTotQtdEst  += SB7->B7_QTDEST
	@ nLin, 071 PSay Transform(SB7->B7_QTDEST,FieldDIC("B7_QTDEST",SD_FPICTURE,"SB7" ))
	
	nTotQtdInv  += SB7->B7_QUANT 
	@ nLin, 091 PSay Transform(SB7->B7_QUANT,FieldDIC("B7_QUANT",SD_FPICTURE,"SB7" ))

	nTotQtdDif  += SB7->(B7_QTDEST - B7_QUANT)
	@ nLin, 111 PSay Transform(SB7->B7_QTDEST - SB7->B7_QUANT ,FieldDIC("B7_QUANT",SD_FPICTURE,"SB7" ))

	For nI := 2 to Len(aDescPro)
		nLin++
		@ nLin, 017 PSay aDescPro[nI]
	Next nI

	SB7->(DbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe total por produto             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If nTotQtdEst > 0 .Or. nTotQtdInv > 0 .Or. nTotQtdDif > 0
	nLin+=2
 		
	@nLin,001 PSAY OemToAnsi(STR0003) //"TOTAL GERAL"
	@nLin,071 PSAY nTotQtdEst Picture FieldDIC("B7_QTDEST",SD_FPICTURE,"SB7" )
	@nLin,091 PSAY nTotQtdInv Picture FieldDIC("B7_QTDEST",SD_FPICTURE,"SB7" )
	@nLin,111 PSAY nTotQtdDif Picture FieldDIC("B7_QTDEST",SD_FPICTURE,"SB7" )

	nLin++                                                                		
	@nLin,000 PSAY __PrtThinLine()                      
EndIf
      
Roda()

Return