#INCLUDE "SM1C290.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM1C290  ³ Autor ³ Guilherme Spadaccia   ³ Data ³ 29/08/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Fluxo de Caixa Real por Categoria Financeira               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C290                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1C290()
Local aPerg      := {}
Local cTemp      := CriaTrab(,.F.)

Aadd(aPerg,{"M1C290","01",STR0001,STR0001,STR0001,"mv_ch1" ,"D",8 ,0,0,"G","","mv_par01"," "," "," ","'01/01/12'"  ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C290","02",STR0002,STR0002,STR0002,"mv_ch2" ,"D",8 ,0,0,"G","","mv_par02"," "," "," ","'31/12/12'"  ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C290","03",STR0003,STR0003,STR0003,"mv_ch3" ,"C",10,0,0,"G","","mv_par03"," "," "," ","          "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SED"}) //"De Cat. Financeira ?"
Aadd(aPerg,{"M1C290","04",STR0004,STR0004,STR0004,"mv_ch4" ,"C",10,0,0,"G","","mv_par04"," "," "," ","ZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SED"}) //"Até Cat. Financeira ?"
Aadd(aPerg,{"M1C290","05",STR0005,STR0005,STR0005,"mv_ch5" ,"C",9 ,0,0,"G","","mv_par05"," "," "," ","         " ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","CTT"}) //"De Centro de Custo ?"
Aadd(aPerg,{"M1C290","06",STR0006,STR0006,STR0006,"mv_ch6" ,"C",9 ,0,0,"G","","mv_par06"," "," "," ","ZZZZZZZZZ" ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","CTT"}) //"Ate Centro de Custo?"
Aadd(aPerg,{"M1C290","07",STR0007,STR0007,STR0007,"mv_ch7" ,"N",1 ,0,0,"C","","mv_par07","Realizado","Realizado","Realizado"," " ," ","Previsto" ,"Previsto" ,"Previsto" ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C290","08",STR0008,STR0008,STR0008,"mv_ch8" ,"N",1 ,0,0,"C","","mv_par08","Analítico","Analítico","Analítico"," " ," ","Sintético","Sintético","Sintético"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C290","09",STR0038,STR0038,STR0038,"mv_ch9" ,"N",1 ,0,0,"C","","mv_par09","Sim","Sim","Sim"," " ," ","Não","Não","Não"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C290","10",STR0039,STR0039,STR0039,"mv_ch10","N",1 ,0,3,"C","","mv_par10","Descrição","Descrição","Descrição"," " ," ","Código","Código","Código"," "," ","Ambos","Ambos","Ambos"," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C290","11",STR0050,STR0050,STR0050,"mv_ch11","N",1 ,0,2,"C","","mv_par11","Sim","Sim","Sim"," " ," ","Não","Não","Não"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M1C290","12",STR0051,STR0051,STR0051,"mv_ch12","C",10,0,1,"C","","mv_par12",GetMv("MV_MOEDA1"),GetMv("MV_MOEDA1"),GetMv("MV_MOEDA1")," "," ",GetMv("MV_MOEDA2"),GetMv("MV_MOEDA2"),GetMv("MV_MOEDA2")," "," ",GetMv("MV_MOEDA3"),GetMv("MV_MOEDA3"),GetMv("MV_MOEDA3")," "," ",GetMv("MV_MOEDA4"),GetMv("MV_MOEDA4"),GetMv("MV_MOEDA4")," "," ",GetMv("MV_MOEDA5"),GetMv("MV_MOEDA5"),GetMv("MV_MOEDA5")," "," "})

CreateSX1(aPerg)

If GetMv("MV_TREPORT", , 2) == 1
	Alert(STR0009)
Else
	If Pergunte("M1C290",.T.) .And. VldParams()
		oReport:= ReportDef("M1C290",cTemp)
		oReport:PrintDialog()
	
		If SELECT(ctemp) > 0
			(cTemp)->( DbCloseArea() )
			FErase(cTemp+GetDbExtension())
			FErase(cTemp+OrdBagExt())
		EndIf
	EndIf
EndIf 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  29/08/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição do objeto do relatório personalizável e das      º±±
±±º          ³ seções que serão utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg,cTemp)
Local oReport
Local oSection1
Local oSection2
Local oSection3

oReport:= TReport():New("SM1C290",STR0010,cPerg, {|oReport| ReportPrint(oReport,cTemp)},STR0010,,,,,.F.)//"Fluxo de Caixa por Categoria"

oReport:SetLandScape()     //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Saldo Inicial                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0011,{""},,,,,,.F.)//"Saldo Inicial"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
TRCell():New(oSection1,"nSaldoIni"     ,"",STR0011                    ,"@E 99,999,999,999.99"       ,17               ,/*lPixel*/,{|| })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Categorias                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2:= TRSection():New(oReport,STR0046,{"SED"},,,,,,.T.)//"Categorias"
oSection2:SetTotalInLine(.F.)
TRCell():New(oSection2,"cCatFin"      ,"SE1",STR0016                    ,"!@"                        ,40               ,/*lPixel*/,{|| })
TRCell():New(oSection2,"cCarte"       ,"SE1",STR0017                    ,"!@"                        ,2                ,/*lPixel*/,{|| })
TRCell():New(oSection2,"nData1"       ,"SE1",STR0024                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nData2"       ,"SE1",STR0025                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nData3"       ,"SE1",STR0026                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nData4"       ,"SE1",STR0027                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nData5"       ,"SE1",STR0028                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nData6"       ,"SE1",STR0029                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nData7"       ,"SE1",STR0030                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nData8"       ,"SE1",STR0031                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nData9"       ,"SE1",STR0032                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nData10"      ,"SE1",STR0033                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nData11"      ,"SE1",STR0034                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nData12"      ,"SE1",STR0035                    ,"@E 9,999,999,999.99"       ,16               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nTotal"       ,"SE1",STR0012                    ,"@E 9,999,999,999.99"       ,17               ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor  ³Guilherme Spadaccia º Data ³  29/08/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Imprime o relatório definido pelo usuario de acordo com as  º±±
±±º          ³seções/células criadas na função ReportDef definida acima.  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport,cTemp)
Local dDataIni   := mv_par01
Local dVencrea   := CTOD("  /  /  ")
Local nSaldoAnt  := 0
Local nTotDisp   := 0
Local nAuxMes	 := 0
Local nMes	     := 0
Local nTotValMes := 0
Local nX		 := 0					
Local aAuxImpVal := {}
Local cCarteira  := ""
Local cAuxCodCat := ""
Local cFiltro    := ""
Local cFiltSED   := oReport:Section(2):GetAdvplExp('SED')
Local cFilOrig		:= ""
Local aStruRD    := {}
Local lOk        := .F.

Local lRet

If lRet := VldParams()
	//Tabela temporaria que dividira os dados em Receitas e Despesas
	aAdd(aStruRD,{"FILIAL"     ,"C",4,0 })
	aAdd(aStruRD,{"CARTEIRA"   ,"C",1,0 })
	aAdd(aStruRD,{"CODCAT"     ,"C",10,0})
	aAdd(aStruRD,{"CODCATSUP"  ,"C",10,0})
	aAdd(aStruRD,{"CLASSE"     ,"C",1,0 })
	aAdd(aStruRD,{"VALORMES1"  ,"N",17,2})
	aAdd(aStruRD,{"VALORMES2"  ,"N",17,2})
	aAdd(aStruRD,{"VALORMES3"  ,"N",17,2})
	aAdd(aStruRD,{"VALORMES4"  ,"N",17,2})
	aAdd(aStruRD,{"VALORMES5"  ,"N",17,2})
	aAdd(aStruRD,{"VALORMES6"  ,"N",17,2})
	aAdd(aStruRD,{"VALORMES7"  ,"N",17,2})
	aAdd(aStruRD,{"VALORMES8"  ,"N",17,2})
	aAdd(aStruRD,{"VALORMES9"  ,"N",17,2})
	aAdd(aStruRD,{"VALORMES10" ,"N",17,2})
	aAdd(aStruRD,{"VALORMES11" ,"N",17,2})
	aAdd(aStruRD,{"VALORMES12" ,"N",17,2})
	
	//Temp. para Receitas
	DbCreate(cTemp,aStruRD)
	DbUseArea(.T.,,cTemp,cTemp,.F.,.F.)
	IndRegua(cTemp,cTemp,"FILIAL+CODCAT")
		
	//Filtra a tabela SDE-Rateio para verificar os Centros de Custos
	If !Empty(mv_par05) .Or. Upper(Left(mv_par06,1)) != "Z"
		cFiltro      +=	"SDE->DE_CC >= '"+mv_par05+"' .And. SDE->DE_CC <= '"+Rtrim(mv_par06)+"z'"
		
		SDE->( DbSetOrder( 1 ) )
		SDE->( dbSetFilter({|| &cFiltro },cFiltro)  ) 
		SDE->( dbGoTop() )
	EndIf
	
	If !Empty(cFiltSED)
		If !Empty(cFiltSED)
			cFiltro := "SED->" + cFiltSED
		EndIf
		
		SED->( DbSetOrder( 1 ) )
		SED->( dbSetFilter({|| &cFiltro },cFiltro)  ) 
		SED->( dbGoTop() )
	EndIf
	
	
	DbSelectArea("SED")
	
	//Calculo dos Saldos Iniciais
	DbSelectArea("SA6")
	DbGoTop()
	While SA6->( !Eof() )
		If SA6->A6_FLUXO == "1" .AND. LEFT(cFilAnt,2) == LEFT(SA6->A6_FILIAL,2)
			nSaldoAnt := SmSldBanco(SA6->A6_BANCO,SA6->A6_AGENCIA,SA6->A6_CONTA,dDataIni-1)
			nTotDisp += nSaldoAnt
		EndIf
		SA6->( DbSkip() )
	EndDo
	
	If mv_par07 == 2 //Previsto (verifica as tabelas SE1 e SE2)
		
		DbSelectArea("SE1")
		DbSetOrder(3)
		cFilOrig := xFilial("SE1")
		DbSeek(cFilOrig+mv_par03,.T.)
		
		SDE->( DbSetOrder(1) )
		
		While !SE1->(EOF()) .And. SE1->E1_CODCAT >= mv_par03 .And. SE1->E1_CODCAT <= mv_par04  .And. cFilOrig == SE1->E1_FILIAL
			
			If !Empty(SE1->E1_BANCO) .And. !Empty(SE1->E1_AGENCIA) .And. !Empty(SE1->E1_CONTA)
				If SA6->( DbSeek(xFilial("SA6")+SE1->E1_BANCO+SE1->E1_AGENCIA+SE1->E1_CONTA) )
					If SA6->A6_FLUXO == "2"
						SE1->(DbSkip())
						Loop
					EndIf
				EndIf
			EndIf
			//Títulos transferidos para cobrança descontada que ainda não foram baixados
			If(SE1->E1_STATUS=="B")
				SE1->(DbSkip())
				Loop
			EndIf
			If SE1->E1_CNAB == "1"
				dVencrea := DataValida(SE1->E1_VENCREA+1,"1")
			Else
				dVencrea := SE1->E1_VENCREA      
			EndIf
						
			If !(dVencrea >= mv_par01 .And. dVencrea <= mv_par02)
				SE1->(DbSkip())
				Loop
			EndIf
			
			If !Empty(mv_par05) .Or. Upper(Left(mv_par06,1)) != "Z"
				//DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE+DE_ITEM
				If !SDE->( DbSeek(xFilial("SDE")+SE1->(E1_NUM+E1_SERIE+E1_PESSOA+E1_TIPO)) )
					SE1->(DbSkip())
					Loop
				Else
					lOk := FindRateio(xFilial("SDE")+SE1->(E1_NUM+E1_SERIE+E1_PESSOA+E1_TIPO), SE1->E1_PARCELA)
					
					If  !lOk
						SE1->(DbSkip())
						Loop
					EndIf
				EndIf				
			EndIf
			
			If SE1->E1_STATUS == "1"
				SE1->(DbSkip())
				Loop
			EndIf
			
			If !Empty(cFiltSED)
				If !SED->(DbSeek(xFilial("SED")+SE1->E1_CODCAT))
					SE1->(DbSkip())
					Loop
				EndIf
			EndIf
			
			If (cTemp)->(DbSeek(SE1->E1_FILIAL+SE1->E1_CODCAT))
				
				C290AtuCS (cTemp, Posicione("SED",1,SE1->E1_CODCAT,"ED_CATSUP"), "SE1->E1", "R")
				
				RecLock(cTemp,.F.)
				C290AtuTRD(.F., "SE1->E1", "R", Posicione("SED",1,SE1->E1_CODCAT,"ED_CLASSE"),cTemp )
				MsUnlock()
			Else
				
				C290AtuCS (cTemp, Posicione("SED",1,SE1->E1_CODCAT,"ED_CATSUP"), "SE1->E1", "R")
				
				RecLock(cTemp,.T.)
				C290AtuTRD(.T., "SE1->E1", "R", Posicione("SED",1,SE1->E1_CODCAT,"ED_CLASSE"),cTemp )
				MsUnlock()
			EndIf
			SE1->( DbSkip() )
		EndDo
		
		DbSelectArea("SE2")
		DbSetOrder(3)
		cFilOrig := xFilial("SE2")
		DbSeek(cFilOrig+mv_par03,.T.)
			
		While !SE2->(EOF()) .And. SE2->E2_CODCAT >= mv_par03 .And. SE2->E2_CODCAT <= mv_par04 .And. cFilOrig == SE2->E2_FILIAL
			
			If !Empty(SE2->E2_BANCO) .And. !Empty(SE2->E2_AGENCIA) .And. !Empty(SE2->E2_CONTA)
				If SA6->( DbSeek(xFilial("SA6")+SE2->E2_BANCO+SE2->E2_AGENCIA+SE2->E2_CONTA) )
					If SA6->A6_FLUXO == "2"
						SE2->(DbSkip())
						Loop
					EndIf
				EndIf
			EndIf
			
			If !(SE2->E2_VENCREA >= mv_par01 .And. SE2->E2_VENCREA <= mv_par02)
				SE2->(DbSkip())
				Loop
			EndIf
			
			If !Empty(mv_par05) .Or. Upper(Left(mv_par06,1)) != "Z"
				//DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE+DE_ITEM
				If !SDE->( DbSeek(xFilial("SDE")+SE2->(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO)) )
					SE2->(DbSkip())
					Loop
				Else
					lOk := FindRateio(xFilial("SDE")+SE2->(E2_NUM+E2_SERIE+E2_PESSOA+E2_TIPO), SE2->E2_PARCELA)
					
					If  !lOk
						SE2->(DbSkip())
						Loop
					EndIf
				EndIf									
			EndIf
			
			If SE2->E2_STATUS == "1"
				SE2->(DbSkip())
				Loop
			EndIf
			
			If !Empty(cFiltSED)
				If !SED->(DbSeek(xFilial("SED")+SE2->E2_CODCAT))
					SE2->(DbSkip())
					Loop
				EndIf
			EndIf
			
			If (cTemp)->(DbSeek(SE2->E2_FILIAL+SE2->E2_CODCAT))
				
				C290AtuCS (cTemp, Posicione("SED",1,SE2->E2_CODCAT,"ED_CATSUP"), "SE2->E2", "D")
				
				RecLock(cTemp,.F.)
				C290AtuTRD(.F., "SE2->E2", "D", Posicione("SED",1,SE2->E2_CODCAT,"ED_CLASSE"),cTemp )
				MsUnlock()
			Else
			
				C290AtuCS (cTemp, Posicione("SED",1,SE2->E2_CODCAT,"ED_CATSUP"), "SE2->E2", "D")
			
				RecLock(cTemp,.T.)
				C290AtuTRD(.T., "SE2->E2", "D", Posicione("SED",1,SE2->E2_CODCAT,"ED_CLASSE"),cTemp )
				MsUnlock()
			EndIf
			SE2->( DbSkip() )
		EndDo
	
	ElseIf mv_par07 == 1 //Realizado (verifica a tabela SE5)
		
		DbSelectArea("SE5")
		DbSetOrder(6)
		cFilOrig := xFilial("SE5")
		DbSeek(cFilOrig+mv_par03,.T.)
		
		While !SE5->(EOF()) .And. SE5->E5_CODCAT >= mv_par03 .And. SE5->E5_CODCAT <= mv_par04 .And. cFilOrig == SE5->E5_FILIAL
			
			//Não considera movimentos bancários, exemplo: Saldo Inicial, Transferência bancária, etc.
			If MV_PAR11 == 1 .And. Empty(SE5->E5_PESSOA)
				SE5->(DbSkip())
				Loop
			EndIf
					
			//considera movimento de banco que considera fluxo 
			If SA6->( DbSeek(xFilial("SA6")+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA) )
				If SA6->A6_FLUXO == "2"
					SE5->(DbSkip())
					Loop
				EndIf
			EndIf
			
			//Não considera títulos compensados
			If SE5->E5_TIPODOC == "CMP"
				SE5->(DbSkip())
				Loop
			EndIf
					
			//Verificação quanto à cobrança descontada
			If( IsCobDesc() .And. SE5->E5_MOVBCO=="2")
				SE5->(DbSkip())
				Loop
			EndIf
			
			If !(SE5->E5_DTCRED >= mv_par01 .And. SE5->E5_DTCRED <= mv_par02)
				SE5->(DbSkip())
				Loop
			EndIf
			
			If !Empty(mv_par05) .Or. Upper(Left(mv_par06,1)) != "Z"

				//DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE+DE_ITEM
				If !SDE->( DbSeek(xFilial("SDE")+SE5->(E5_NUM+E5_SERIE+E5_PESSOA+E5_TIPO)) )
					SE5->(DbSkip())
					Loop
				Else
					lOk := FindRateio(xFilial("SDE")+SE5->(E5_NUM+E5_SERIE+E5_PESSOA+E5_TIPO), SE5->E5_PARCELA)

					If  !lOk
						SE5->(DbSkip())
						Loop
					EndIf
					
				EndIf
			EndIf
			
			If !Empty(cFiltSED)
				If !SED->(DbSeek(xFilial("SED")+SE5->E5_CODCAT))
					SE5->(DbSkip())
					Loop
				EndIf
			EndIf
			
			If SE5->E5_RECPAG == "R"
				If (cTemp)->(DbSeek(SE5->E5_FILIAL+SE5->E5_CODCAT))
					C290AtuCS (cTemp, Posicione("SED",1,SE5->E5_CODCAT,"ED_CATSUP"), "SE5->E5", "R")
					
					RecLock(cTemp,.F.)
					C290AtuTRD(.F., "SE5->E5", "R", Posicione("SED",1,SE5->E5_CODCAT,"ED_CLASSE"),cTemp )
					MsUnlock()
				Else
					C290AtuCS (cTemp, Posicione("SED",1,SE5->E5_CODCAT,"ED_CATSUP"), "SE5->E5", "R")
				
					RecLock(cTemp,.T.)
					C290AtuTRD(.T., "SE5->E5", "R", Posicione("SED",1,SE5->E5_CODCAT,"ED_CLASSE"),cTemp )
					MsUnlock()
				EndIf
			Else
				If (cTemp)->(DbSeek(SE5->E5_FILIAL+SE5->E5_CODCAT))
					C290AtuCS (cTemp, Posicione("SED",1,SE5->E5_CODCAT,"ED_CATSUP"), "SE5->E5", "D")
					
					RecLock(cTemp,.F.)
					C290AtuTRD(.F., "SE5->E5", "D", Posicione("SED",1,SE5->E5_CODCAT,"ED_CLASSE"),cTemp )
					MsUnlock()
				Else
					C290AtuCS (cTemp, Posicione("SED",1,SE5->E5_CODCAT,"ED_CATSUP"), "SE5->E5", "D")
				
					RecLock(cTemp,.T.)
					C290AtuTRD(.T., "SE5->E5", "D", Posicione("SED",1,SE5->E5_CODCAT,"ED_CLASSE"),cTemp )
					MsUnlock()
				EndIf
			EndIf
			SE5->(DBSkip())
		EndDo 
	EndIf
	
	If !Empty(cFiltSED)
		SED->(DbClearFilter())
	EndIf
	//Faz a impressão do relatório
	C290Imp(cTemp,nTotDisp,cFiltSED)
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³C290Imp   ³ Autor ³ Guilherme Spadaccia   ³ Data ³ 06/09/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza o valor da Categoria Analitica                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C290                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C290Imp(cTemp,nTotDisp,cFiltSED)
Local oSec1      := oReport:Section(1)
Local oSec2      := oReport:Section(2)
Local nNumMesIni := Month(mv_par01)
Local nNumMesCnt := CntMonths(mv_par01, mv_par02)
Local cDescCat   := ""
Local cUltCat	 := ""
Local nIdenta	 := 0
Local nX		 := 0
Local aTotal     := {0,0,0,0,0,0,0,0,0,0,0,0,0}
Local aTotalGr   := {0,0,0,0,0,0,0,0,0,0,0,0,0}
Local lBusca	 := .T.
Local dData      := MV_PAR01

//Altera o nome das colunas de acordo com o filtro
For nX := nNumMesIni To nNumMesIni+nNumMesCnt-1
	dData := Gomonth(mv_par01, nX - nNumMesIni)
	oSec2:Cell("nData"+cValToChar(nX - nNumMesIni + 1)):SetTitle(cValToChar(Month(dData)) + "/" + cValtoChar(Year(dData)))
Next nX

//Desabilitas as celulas que não serao impressas
For nX := nNumMesCnt+1 To 12
	oSec2:Cell("nData"+cValToChar(nX)):Disable()
Next nX

//verifica se imprime ou não os saldos iniciais
If mv_par09 == 1
	oSec1:Init()
	oSec1:Cell("nSaldoIni"):SetValue(nTotDisp)
	oSec1:PrintLine()
	oSec1:Finish()
else
	nTotDisp := 0
EndIf



(cTemp)->( DbGoTop() )
While !(cTemp)->(EOF())
	If mv_par08 == 2 //sintetico
		If (cTemp)->CLASSE == "1"
			//Verifica se imprime a Descricao da Categoria, o Codigo ou Ambos, conforme definido no parametro mv_par10
			If mv_par10 == 1
				cDescCat := Posicione("SED",1,(cTemp)->CODCAT,"ED_DESCRI")
			ElseIf mv_par10 == 2
				cDescCat := (cTemp)->CODCAT
			Else
				cDescCat := (cTemp)->CODCAT + "-" + Posicione("SED",1,(cTemp)->CODCAT,"ED_DESCRI")
			EndIf
			
			cUltCat := (cTemp)->CODCAT
			nIdenta := 0
			lBusca  := .T.
			While lBusca
				If !Empty(Posicione("SED",1,cUltCat,"ED_CATSUP"))
					nIdenta++
					cUltCat := Posicione("SED",1,cUltCat,"ED_CATSUP")
				Else
					lBusca := .F.
				EndIf
			EndDo
			oSec2:Cell("cCatFin"):SetValue(Replicate(" ",nIdenta) + cDescCat)//utiliza o char(160) para identar a categoria
			oSec2:Cell("cCarte"):SetValue((cTemp)->CARTEIRA)
			oSec2:Cell("nData1"):SetValue((cTemp)->VALORMES1)
			oSec2:Cell("nData2"):SetValue((cTemp)->VALORMES2)
			oSec2:Cell("nData3"):SetValue((cTemp)->VALORMES3)
			oSec2:Cell("nData4"):SetValue((cTemp)->VALORMES4)
			oSec2:Cell("nData5"):SetValue((cTemp)->VALORMES5)
			oSec2:Cell("nData6"):SetValue((cTemp)->VALORMES6)
			oSec2:Cell("nData7"):SetValue((cTemp)->VALORMES7)
			oSec2:Cell("nData8"):SetValue((cTemp)->VALORMES8)
			oSec2:Cell("nData9"):SetValue((cTemp)->VALORMES9)
			oSec2:Cell("nData10"):SetValue((cTemp)->VALORMES10)
			oSec2:Cell("nData11"):SetValue((cTemp)->VALORMES11)
			oSec2:Cell("nData12"):SetValue((cTemp)->VALORMES12)
			oSec2:Cell("nTotal"):SetValue((cTemp)->VALORMES1 + (cTemp)->VALORMES2 + (cTemp)->VALORMES3 + ;
			(cTemp)->VALORMES4 + (cTemp)->VALORMES5 + (cTemp)->VALORMES6 + (cTemp)->VALORMES7 +(cTemp)->VALORMES8 + ;
			(cTemp)->VALORMES9 + (cTemp)->VALORMES10 + (cTemp)->VALORMES11 + (cTemp)->VALORMES12)
			oSec2:Init()
			If !Empty(cFiltSED)//Caso haja filtro de usuario reposicione a tabela SED para nao entrar em fim de arquivo
				SED->(DbGoTop())
			EndIf
			oSec2:PrintLine()
		EndIf
	Else
		//Verifica se imprime a Descricao da Categoria, o Codigo ou Ambos, conforme definido no parametro mv_par10
		If mv_par10 == 1
			cDescCat := Posicione("SED",1,(cTemp)->CODCAT,"ED_DESCRI")
		ElseIf mv_par10 == 2
			cDescCat := (cTemp)->CODCAT
		Else
			cDescCat := (cTemp)->CODCAT + "-" + Posicione("SED",1,(cTemp)->CODCAT,"ED_DESCRI")
		EndIf
		
		cUltCat := (cTemp)->CODCAT
		nIdenta := 0
		lBusca := .T.
		While lBusca
			If !Empty(Posicione("SED",1,cUltCat,"ED_CATSUP"))
				nIdenta++
				cUltCat := Posicione("SED",1,cUltCat,"ED_CATSUP")
			Else
				lBusca := .F.
			EndIf
		EndDo
		oSec2:Cell("cCatFin"):SetValue(Replicate(" ",nIdenta)+cDescCat)
		oSec2:Cell("cCarte"):SetValue((cTemp)->CARTEIRA)
		oSec2:Cell("nData1"):SetValue((cTemp)->VALORMES1)
		oSec2:Cell("nData2"):SetValue((cTemp)->VALORMES2)
		oSec2:Cell("nData3"):SetValue((cTemp)->VALORMES3)
		oSec2:Cell("nData4"):SetValue((cTemp)->VALORMES4)
		oSec2:Cell("nData5"):SetValue((cTemp)->VALORMES5)
		oSec2:Cell("nData6"):SetValue((cTemp)->VALORMES6)
		oSec2:Cell("nData7"):SetValue((cTemp)->VALORMES7)
		oSec2:Cell("nData8"):SetValue((cTemp)->VALORMES8)
		oSec2:Cell("nData9"):SetValue((cTemp)->VALORMES9)
		oSec2:Cell("nData10"):SetValue((cTemp)->VALORMES10)
		oSec2:Cell("nData11"):SetValue((cTemp)->VALORMES11)
		oSec2:Cell("nData12"):SetValue((cTemp)->VALORMES12)
		oSec2:Cell("nTotal"):SetValue((cTemp)->VALORMES1 + (cTemp)->VALORMES2 + (cTemp)->VALORMES3 + ;
		(cTemp)->VALORMES4 + (cTemp)->VALORMES5 + (cTemp)->VALORMES6 + (cTemp)->VALORMES7 +(cTemp)->VALORMES8 + ;
		(cTemp)->VALORMES9 + (cTemp)->VALORMES10 + (cTemp)->VALORMES11 + (cTemp)->VALORMES12)
		oSec2:Init()
		If !Empty(cFiltSED)//Caso haja filtro de usuario reposicione a tabela SED para nao entrar em fim de arquivo
			SED->(DbGoTop())
		EndIf
		oSec2:PrintLine()
	EndIf
	(cTemp)->(DbSkip())
EndDo

oSec2:Finish()

//Suprime o total
If !(oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel)
	oReport:ThinLine()
	
	//imprime os totais das receitas
	(cTemp)->( DbGoTop() )
	While !(cTemp)->(EOF())
		If (cTemp)->CLASSE == "2" .And. (cTemp)->CARTEIRA == "R"
			aTotal[1]  += (cTemp)->VALORMES1
			aTotal[2]  += (cTemp)->VALORMES2
			aTotal[3]  += (cTemp)->VALORMES3
			aTotal[4]  += (cTemp)->VALORMES4
			aTotal[5]  += (cTemp)->VALORMES5
			aTotal[6]  += (cTemp)->VALORMES6
			aTotal[7]  += (cTemp)->VALORMES7
			aTotal[8]  += (cTemp)->VALORMES8
			aTotal[9]  += (cTemp)->VALORMES9
			aTotal[10] += (cTemp)->VALORMES10
			aTotal[11] += (cTemp)->VALORMES11
			aTotal[12] += (cTemp)->VALORMES12
			aTotal[13] += (cTemp)->VALORMES1 + (cTemp)->VALORMES2 + (cTemp)->VALORMES3 + ;
			(cTemp)->VALORMES4 + (cTemp)->VALORMES5 + (cTemp)->VALORMES6 + ;
			(cTemp)->VALORMES7 + (cTemp)->VALORMES8 + (cTemp)->VALORMES9 + ;
			(cTemp)->VALORMES10 + (cTemp)->VALORMES11 + (cTemp)->VALORMES12
		EndIf
		(cTemp)->(DbSkip())
	EndDo
	
	oSec2:Cell("cCatFin"):SetValue(STR0041)
	oSec2:Cell("cCarte"):SetValue()
	oSec2:Cell("nData1"):SetValue(aTotal[1])
	oSec2:Cell("nData2"):SetValue(aTotal[2])
	oSec2:Cell("nData3"):SetValue(aTotal[3])
	oSec2:Cell("nData4"):SetValue(aTotal[4])
	oSec2:Cell("nData5"):SetValue(aTotal[5])
	oSec2:Cell("nData6"):SetValue(aTotal[6])
	oSec2:Cell("nData7"):SetValue(aTotal[7])
	oSec2:Cell("nData8"):SetValue(aTotal[8])
	oSec2:Cell("nData9"):SetValue(aTotal[9])
	oSec2:Cell("nData10"):SetValue(aTotal[10])
	oSec2:Cell("nData11"):SetValue(aTotal[11])
	oSec2:Cell("nData12"):SetValue(aTotal[12])
	oSec2:Cell("nTotal"):SetValue(aTotal[13])
	
	oSec2:Init()
	If !Empty(cFiltSED)//Caso haja filtro de usuario reposicione a tabela SED para nao entrar em fim de arquivo
		SED->(DbGoTop())
	EndIf
	oSec2:PrintLine()
		
	aTotalGr := Aclone(aTotal)
	aTotal   := {0,0,0,0,0,0,0,0,0,0,0,0,0}
	
	//imprime os totais das Despesas
	(cTemp)->( DbGoTop() )
	While !(cTemp)->(EOF())
		If (cTemp)->CLASSE == "2" .And. (cTemp)->CARTEIRA == "D" 
			aTotal[1]  += (cTemp)->VALORMES1
			aTotal[2]  += (cTemp)->VALORMES2
			aTotal[3]  += (cTemp)->VALORMES3
			aTotal[4]  += (cTemp)->VALORMES4
			aTotal[5]  += (cTemp)->VALORMES5
			aTotal[6]  += (cTemp)->VALORMES6
			aTotal[7]  += (cTemp)->VALORMES7
			aTotal[8]  += (cTemp)->VALORMES8
			aTotal[9]  += (cTemp)->VALORMES9
			aTotal[10] += (cTemp)->VALORMES10
			aTotal[11] += (cTemp)->VALORMES11
			aTotal[12] += (cTemp)->VALORMES12
			aTotal[13] += (cTemp)->VALORMES1 + (cTemp)->VALORMES2 + (cTemp)->VALORMES3 + ;
			(cTemp)->VALORMES4 + (cTemp)->VALORMES5 + (cTemp)->VALORMES6 + ;
			(cTemp)->VALORMES7 + (cTemp)->VALORMES8 + (cTemp)->VALORMES9 + ;
			(cTemp)->VALORMES10 + (cTemp)->VALORMES11 + (cTemp)->VALORMES12
		EndIf
		(cTemp)->(DbSkip())
	EndDo
	
	aTotalGr[1]  += aTotal[1]
	aTotalGr[2]  += aTotal[2]
	aTotalGr[3]  += aTotal[3]
	aTotalGr[4]  += aTotal[4]
	aTotalGr[5]  += aTotal[5]
	aTotalGr[6]  += aTotal[6]
	aTotalGr[7]  += aTotal[7]
	aTotalGr[8]  += aTotal[8]
	aTotalGr[9]  += aTotal[9]
	aTotalGr[10] += aTotal[10]
	aTotalGr[11] += aTotal[11]
	aTotalGr[12] += aTotal[12]
	aTotalGr[13] += aTotal[13]
	
	oSec2:Cell("cCatFin"):SetValue(STR0042)
	oSec2:Cell("cCarte"):SetValue()
	oSec2:Cell("nData1"):SetValue(aTotal[1])
	oSec2:Cell("nData2"):SetValue(aTotal[2])
	oSec2:Cell("nData3"):SetValue(aTotal[3])
	oSec2:Cell("nData4"):SetValue(aTotal[4])
	oSec2:Cell("nData5"):SetValue(aTotal[5])
	oSec2:Cell("nData6"):SetValue(aTotal[6])
	oSec2:Cell("nData7"):SetValue(aTotal[7])
	oSec2:Cell("nData8"):SetValue(aTotal[8])
	oSec2:Cell("nData9"):SetValue(aTotal[9])
	oSec2:Cell("nData10"):SetValue(aTotal[10])
	oSec2:Cell("nData11"):SetValue(aTotal[11])
	oSec2:Cell("nData12"):SetValue(aTotal[12])
	oSec2:Cell("nTotal"):SetValue(aTotal[13])
	
	oSec2:PrintLine()
	
	oSec2:Cell("cCatFin"):SetValue(STR0043)
	oSec2:Cell("cCarte"):SetValue()
	
	If mv_par09 == 1
		nTot := aTotalGr[1] + nTotDisp
	Else 
		nTot := aTotalGr[1]
	EndIf
	oSec2:Cell("nData1"):SetValue(nTot)
	
	If mv_par09 == 1
		nTot += aTotalGr[2]
	Else
		nTot := aTotalGr[2]
	EndIf 
	oSec2:Cell("nData2"):SetValue(nTot)
	
	If mv_par09 == 1
		nTot += aTotalGr[3]
	Else
		nTot := aTotalGr[3]
	EndIf
	oSec2:Cell("nData3"):SetValue(nTot)
	
	If mv_par09 == 1
		nTot += aTotalGr[4]
	Else
		nTot := aTotalGr[4]
	EndIf
	oSec2:Cell("nData4"):SetValue(nTot)
	
	If mv_par09 == 1
		nTot += aTotalGr[5]
	Else
		nTot := aTotalGr[5]
	EndIf
	oSec2:Cell("nData5"):SetValue(nTot)
	
	If mv_par09 == 1
		nTot += aTotalGr[6]
	Else
		nTot := aTotalGr[6]
	EndIf
	oSec2:Cell("nData6"):SetValue(nTot)
	
	If mv_par09 == 1
		nTot += aTotalGr[7]
	Else
		nTot := aTotalGr[7]
	EndIf
	oSec2:Cell("nData7"):SetValue(nTot)
	
	If mv_par09 == 1
		nTot += aTotalGr[8]
	Else
		nTot := aTotalGr[8]
	EndIf
	oSec2:Cell("nData8"):SetValue(nTot)
	
	If mv_par09 == 1
		nTot += aTotalGr[9]
	Else
		nTot := aTotalGr[9]
	EndIf
	oSec2:Cell("nData9"):SetValue(nTot)
	
	If mv_par09 == 1
		nTot += aTotalGr[10]
	Else
		nTot := aTotalGr[10]
	EndIf
	oSec2:Cell("nData10"):SetValue(nTot)
	
	If mv_par09 == 1
		nTot += aTotalGr[11]
	Else
		nTot := aTotalGr[11]
	EndIf
	oSec2:Cell("nData11"):SetValue(nTot)
	
	If mv_par09 == 1
		nTot += aTotalGr[12]
	Else
		nTot := aTotalGr[12]
	EndIf
	oSec2:Cell("nData12"):SetValue(nTot)
	oSec2:Cell("nTotal"):SetValue(Iif(mv_par09 == 1,nTot,aTotalGr[13]))
	
	oSec2:PrintLine()
	oSec2:Finish()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³C290AtuTRD³ Autor ³ Guilherme Spadaccia   ³ Data ³ 06/09/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza o valor da Categoria Analitica                     ³±±
±±³          ³ Param.1 - Se sera um novo registro                          ³±±
±±³          ³ Param.2 - Tabela temporaria                                 ³±±
±±³          ³ Param.3 - Qual Carteira (R para Receitas e D para Despesas) ³±±
±±³          ³ Param.4 - Qual Classe da Categoria Financeira               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C290                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C290AtuTRD(lNovo, cTabela, cCarteira, cClasse,cTemp )
Local nPerc      := 0 //essa variavel sera incrementada apenas quando existir um filtro por centro de custo
Local nX         := 0
Local nValIt     := 0
Local nValTot    := 0
Local nValProp	 := 0
Local nRepres    := 0
Local nPercParc  := 0
Local cTpCart    := ""
Local dVencrea   := CTOD("  /  /  ")
Local nMesIni    := Month(MV_PAR01) - 1 + 12*Year(MV_PAR01)
Local nMoeda

//caso haja filtro de Centro de Custo o sistema buncara o valor correspondente as porcentagens dos centros de custos selecionados 
If !Empty(mv_par05) .Or. Upper(Left(mv_par06,1)) != "Z"
	If SDE->( DbSeek(xFilial("SDE")+&(cTabela+"_NUM")+&(cTabela+"_SERIE")+&(cTabela+"_PESSOA")) )
		While !SDE->(EOF()) .And. SDE->(DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA) == xFilial("SDE")+&(cTabela+"_NUM")+&(cTabela+"_SERIE")+&(cTabela+"_PESSOA")
			If SDE->DE_TIPO == &(cTabela+"_TIPO") .And. SDE->DE_PARCITE == &(cTabela+"_PARCELA")
				//caso haja rateio, verifica a origem o rateio para pegar o valor proporcional ao item rateado
				If Alltrim(SDE->DE_ORIGEM) $ "SM4M030"
					nValIt  := Posicione("SD2",1,SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DE_PARCITE),"D2_BASEDUP")
					nValTot := Posicione("SF2",1,SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO),"F2_BASEDUP")
				ElseIf Alltrim(SDE->DE_ORIGEM) $ "SM2M040"
					nValIt  := Posicione("SD1",1,SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DE_PARCITE),"D1_BASEDUP")
					nValTot := Posicione("SF1",1,SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO),"F1_BASEDUP")
				EndIf
				
				If nValIt > 0 .And. nValTot > 0 
					nValProp  := (nValIt / nValTot) * 100 
					nRepres   := (nValProp / 100) * Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO"))
					nPercParc := (SDE->DE_PERC / 100) * nRepres
					nPercParc := (nPercParc / Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO"))) * 100
					nPerc     += nPercParc
				Else
					nPerc     += SDE->DE_PERC
				EndIf
			
			EndIf
			SDE->(DbSkip())
		EndDo
		SDE->(DbSkip(-1)) //volta para o ultimo registro considerado para esse calculo
	EndIf
EndIf

If lNovo
	(cTemp)->FILIAL		:= &(cTabela+"_FILIAL")
	(cTemp)->CARTEIRA  	:= cCarteira
	(cTemp)->CODCAT		:= &(cTabela+"_CODCAT")
	(cTemp)->CODCATSUP  := Posicione("SED",1,&(cTabela+"_CODCAT"),"ED_CATSUP")
	(cTemp)->CLASSE		:= cClasse
EndIf

cTpCart := Posicione("SED",1,&(cTabela+"_CODCAT"),"ED_TPCART")

If Left(cTabela,3) == "SE1"
	If SE1->E1_CNAB == "1"
		dVencrea := DataValida(SE1->E1_VENCREA+1,"1")
	Else
		dVencrea := SE1->E1_VENCREA
	EndIf
ElseIf Left(cTabela,3) == "SE2"
	dVencrea := SE2->E2_VENCREA
EndIf
dVencrea := Iif(mv_par07 == 1,&(cTabela+"_DTCRED"),dVencrea)

nX := Month(dVencrea) + 12*Year(dVencrea) - nMesIni

nMoeda := Max(Val(&(cTabela+"_MOEDA")),1)

//Abaixo o módulo 12 é usado para fazer o mês inicial não ficar fixo em Janeiro
//mas sim no mês da data inicial selecionada
If cCarteira == "R" // cTpCart == "1"
	If nPerc != 0
		If Alltrim(SDE->DE_ORIGEM) $ "SM1M010"
			(cTemp)->&('VALORMES'+cValToChar(nX)) += xMoeda((Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")) * nPerc)/100, nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
		ElseIf Alltrim(SDE->DE_ORIGEM) $ "SM4M030"
			(cTemp)->&('VALORMES'+cValToChar(nX)) += xMoeda((Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")) * nPerc)/100, nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
		EndIf
	Else
		(cTemp)->&('VALORMES'+cValToChar(nX)) += xMoeda(Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")), nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
	EndIf	
ElseIf cCarteira == "D" //cTpCart == "2"
	If nPerc != 0
		If Alltrim(SDE->DE_ORIGEM) $ "SM1M020"
			(cTemp)->&('VALORMES'+cValToChar(nX)) -= xMoeda((Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")) * nPerc)/100, nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
		ElseIf Alltrim(SDE->DE_ORIGEM) $ "SM2M040"
			(cTemp)->&('VALORMES'+cValToChar(nX)) -= xMoeda((Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")) * nPerc)/100, nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
		EndIf
	Else
		(cTemp)->&('VALORMES'+cValToChar(nX)) -= xMoeda(Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")), nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
	EndIf
EndIf

If (cTemp)->&('VALORMES'+cValToChar(nX)) < 0 .And. (cTemp)->CARTEIRA == "R"
	(cTemp)->CARTEIRA := "D"
ElseIf (cTemp)->&('VALORMES'+cValToChar(nX)) > 0 .And. (cTemp)->CARTEIRA == "D"
	(cTemp)->CARTEIRA := "R"
EndIf

nValor := 0

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³C290AtuCS ³ Autor ³ Guilherme Spadaccia   ³ Data ³ 06/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza o valor da Categoria Sintetica                    ³±±
±±³          ³ Param.1 - Nome da pabela temporaria                        ³±±
±±³          ³ Param.2 - Codigo da categoria superior                     ³±±
±±³          ³ Param.3 - Alias analizado (E1 ou E2)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM1C290                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function C290AtuCS (cTemp, cCatSup, cTabela, cRecDesp)
Local aArea      := GetArea()
Local lNovo      := .F.
Local nPerc      := 0 //essa variavel sera incrementada apenas quando existir um filtro por centro de custo
Local nX         := 0
Local nValIt     := 0
Local nValTot    := 0
Local nValProp	 := 0
Local nRepres    := 0
Local nPercParc  := 0
Local nI         := 1
Local cTpCart    := ""
Local dVencrea   := CTOD("  /  /  ")
Local aCatSup    := {}
Local nMesIni    := Month(MV_PAR01) - 1 + 12*Year(MV_PAR01)
Local nMoeda

Aadd(aCatSup,cCatSup)//adiciona a categoria superior imediata
VerfCatSup(@aCatSup,cCatSup)//adiciona recurcivamente as categorias superiores

For nI := 1 To Len(aCatSup)
	
	lNovo := (cTemp)->(DbSeek((&(cTabela+"_FILIAL")+aCatSup[nI])))
	
	//caso haja filtro de Centro de Custo o sistema buscara o valor correspondente as porcentagens dos centros de custos selecionados 
	If !Empty(mv_par05) .Or. Upper(Left(mv_par06,1)) != "Z"
		If SDE->( DbSeek(xFilial("SDE")+&(cTabela+"_NUM")+&(cTabela+"_SERIE")+&(cTabela+"_PESSOA")) )
				
			While !SDE->(EOF()) .And. SDE->(DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA) == xFilial("SDE")+&(cTabela+"_NUM")+&(cTabela+"_SERIE")+&(cTabela+"_PESSOA")
				If SDE->DE_TIPO == &(cTabela+"_TIPO") .And. SDE->DE_PARCITE == &(cTabela+"_PARCELA")
					//caso haja rateio, verifica a origem o rateio para pegar o valor proporcional ao item rateado
					If Alltrim(SDE->DE_ORIGEM) $ "SM4M030"
						nValIt  := Posicione("SD2",1,SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DE_PARCITE),"D2_BASEDUP")
						nValTot := Posicione("SF2",1,SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO),"F2_BASEDUP")
					ElseIf Alltrim(SDE->DE_ORIGEM) $ "SM2M040"
						nValIt  := Posicione("SD1",1,SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DE_PARCITE),"D1_BASEDUP")
						nValTot := Posicione("SF1",1,SDE->(DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO),"F1_BASEDUP")
					EndIf
					
					If nValIt > 0 .And. nValTot > 0 
						nValProp  := (nValIt / nValTot) * 100 
						nRepres   := (nValProp / 100) * Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO"))
						nPercParc := (SDE->DE_PERC / 100) * nRepres
						nPercParc := (nPercParc / Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO"))) * 100
						nPerc     += nPercParc
					Else
						nPerc     := SDE->DE_PERC
					EndIf
				EndIf
				SDE->(DbSkip())
			EndDo
			SDE->(DbSkip(-1)) //volta para o ultimo registro considerado para esse calculo

		EndIf
	EndIf
	
	If !lNovo
		RecLock(cTemp,.T.)
		(cTemp)->FILIAL		:= &(cTabela+"_FILIAL")
		(cTemp)->CARTEIRA  	:= cRecDesp		
		(cTemp)->CODCAT		:= aCatSup[nI]
		(cTemp)->CODCATSUP  := Posicione("SED",1,aCatSup[nI],"ED_CATSUP")
		(cTemp)->CLASSE		:= "1"
	Else	
		RecLock(cTemp,.F.)
	EndIf
	
	cTpCart := Posicione("SED",1,&(cTabela+"_CODCAT"),"ED_TPCART")
	
	If Left(cTabela,3) == "SE1"
		If SE1->E1_CNAB == "1"
			dVencrea := DataValida(SE1->E1_VENCREA+1,"1")
		Else
			dVencrea := SE1->E1_VENCREA
		EndIf
	ElseIf Left(cTabela,3) == "SE2"
		dVencrea := SE2->E2_VENCREA
	EndIf
	dVencrea := Iif(mv_par07 == 1,&(cTabela+"_DTCRED"),dVencrea)

	nX := Month(dVencrea) + 12*Year(dVencrea) - nMesIni
	
	nMoeda := Max(Val(&(cTabela+"_MOEDA")),1)
	
	If cRecDesp == "R" //cTpCart == "1"
		If nPerc != 0
			If Alltrim(SDE->DE_ORIGEM) $ "SM1M010"
				(cTemp)->&('VALORMES'+cValToChar(nX)) += xMoeda((Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")) * nPerc)/100, nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
			ElseIf Alltrim(SDE->DE_ORIGEM) $ "SM4M030"
				(cTemp)->&('VALORMES'+cValToChar(nX)) += xModea((Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")) * nPerc)/100, nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
			EndIf
		Else
			(cTemp)->&('VALORMES'+cValToChar(nX)) += xMoeda(Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")), nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
		EndIf	
	ElseIf cRecDesp == "D" //cTpCart == "2"
		If nPerc != 0
			If Alltrim(SDE->DE_ORIGEM) $ "SM1M020"
				(cTemp)->&('VALORMES'+cValToChar(nX)) -= xMoeda((Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")) * nPerc)/100, nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
			ElseIf Alltrim(SDE->DE_ORIGEM) $ "SM2M040"
				(cTemp)->&('VALORMES'+cValToChar(nX)) -= xMoeda((Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")) * nPerc)/100, nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
			EndIf
		Else
			(cTemp)->&('VALORMES'+cValToChar(nX)) -= xMoeda(Iif(mv_par07 == 1,SE5->E5_VALPAG,&(cTabela+"_SALDO")), nMoeda, mv_par12, Iif(mv_par07 == 1, SE5->E5_DATA, dDataBase()))
		EndIf
	EndIf
	If (cTemp)->&('VALORMES'+cValToChar(nX)) < 0 .And. (cTemp)->CARTEIRA == "R"
		(cTemp)->CARTEIRA := "D"
	ElseIf (cTemp)->&('VALORMES'+cValToChar(nX)) > 0 .And. (cTemp)->CARTEIRA == "D"
		(cTemp)->CARTEIRA := "R"
	EndIf
Next nI

MsUnlock()
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} VerfCatSup
Retorna um array com todas as categorias superiores

@param cCatSup Código da categoria financeira

@return Array com as categorias superiores
@author Guilherme Spadaccia
@since 13/07/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VerfCatSup(aCatSup,cCatSup)
Local nCatAtu := ""

If !Empty(cCatSup)
	nCatAtu := cCatSup
	cCatSup := Posicione("SED",1,nCatAtu,"ED_CATSUP")
	If !Empty(cCatSup)
		Aadd(aCatSup,cCatSup)
		VerfCatSup(aCatSup,cCatSup)
	EndIf
EndIf

Return

/*/{Protheus.doc} VldParams
Valida os parâmetros informados

@return Array com as categorias superiores
@author Guilherme Spadaccia
@since 13/07/2013
@version 1.0

@return boolean, se os parâmetros são válidos
/*/
Static Function VldParams
Local lError     := .F.

If lError := (mv_par02 < mv_par01)
	Help("DATA",2,STR0048,STR0049)
ElseIf lError := (CntMonths(mv_par01, mv_par02) > 12)
	Help("DATA",2,STR0044,STR0045)
EndIf

Return !lError

/*/{Protheus.doc} FindRateio
Valida os parâmetros informados

@param cChave Chave do título(número, série, pessoa e tipo)
@param cParcela Parcela do título
@return boolean, se encontrar o rateio
@author Wilson Jorge Tedokon
@since 15/02/2014
@version 1.0

/*/
Static Function FindRateio(cChave, cParcela)
Local lRet      := .F.
Local aArea     := GetArea()

While 	!lRet .And. !SDE->( EOF() ) .And.;
		cChave ==	SDE->(DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO)
		
		If !(lRet := SDE->DE_PARCITE == cParcela)
		
			SDE->( DBSkip() )
			
		EndIf
EndDo

RestArea( aArea )					
Return lRet
