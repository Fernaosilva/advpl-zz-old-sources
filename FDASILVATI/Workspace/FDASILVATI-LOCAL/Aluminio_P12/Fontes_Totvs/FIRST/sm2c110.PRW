#INCLUDE "sm2c110.ch"   
#INCLUDE "protheus.ch"   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³sm2c110   ³ Autor ³ Waldir de Oliveira    ³ Data ³ 09/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Acompanhamento de Produtos em Ponto de Pedido              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ sm2c110                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR     ³ DATA      ³ BOPS  ³  MOTIVO DA ALTERACAO            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³					³           ³       ³                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function SM2C110() 


Local cTitulo := OemToAnsi(STR0001) //"Acompanhamento de Solicitacao de Compras"
Local cPerg   := "PonPed"
Local Tamanho := "G"

//Local lAuto   := (nReg != Nil)

Local aPerg   := {}
Aadd(aPerg,{"PonPed","01","De produto         ?","De Producto        ?","From Product       ?","mv_ch1","C",15,0,0,"G"," ","mv_par01"," "," "," ","               "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{"PonPed","02","Ate produto        ?","A Producto         ?","To Product         ?","mv_ch2","C",15,0,0,"G"," ","mv_par02"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{"PonPed","03","De armazém         ?","De Deposito        ?","From Warehouse     ?","mv_ch3","C",02,0,0,"G"," ","mv_par03"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"PonPed","04","Ate armazém        ?","A Deposito         ?","To Warehouse       ?","mv_ch4","C",02,0,0,"G"," ","mv_par04"," "," "," ","ZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"PonPed","05","De Grupo Produtos  ?","De Grupo Produtos  ?","From Products Group?","mv_ch5","C",04,0,0,"G"," ","mv_par05"," "," "," ",SPACE(04) ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"})
Aadd(aPerg,{"PonPed","06","Ate Grupo Produtos ?","Ate Grupo Produtos ?","To Products Group  ?","mv_ch6","C",04,0,0,"G"," ","mv_par06"," "," "," ","ZZZZ"    ," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SBM"})
Aadd(aPerg,{"PonPed","07","De Tipo Produtos   ?","De Tipo Produtos   ?","From Products      ?","mv_ch7","C",01,0,0,"G"," ","mv_par07"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{"PonPed","08","Ate Tipo Produtos  ?","Ate Tipo Produtos  ?","To Products        ?","mv_ch8","C",01,0,0,"G"," ","mv_par08"," "," "," ","Z"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",""})
Aadd(aPerg,{"PonPed","09","Valores de Calculo ?","Valores de Calculo ?","Values Calculation ?","mv_ch9","N",01,0,1,"C"," ","mv_par09","Custo Medio","Custo Medio","Mediun Cost"," "," ","Ultima Compra","Custo Medio","Last Pushcase"," "," ","","",""," "," ","","",""," "," "," "," "," "," "," "})
CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01    Do produto                                       ³
//³ mv_par02    Ate produto                                      ³
//³ mv_par03    De armazem                                       ³
//³ mv_par04    ate armazem                                      ³
//³ mv_par05    de grupo de produtos                             ³
//³ mv_par06    ate grupo de produtos                            ³
//³ mv_par07    de tipo de produtos                              ³
//³ mv_par08    ate tipo de produtos                             ³
//³ mv_par09    valores para calculo do custo de reposicao.      |
//|             (Custo medio ou ultima compra)                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte("PonPed",.F.)

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("PonPed")
	oReport:PrintDialog()
Else
	//SetPrint(<nome do programa>,<titulo>,<pergunta>,<tamanho*>,<impressao sem interface>,<mostrar janela de impressao)
	wnRel:= SetPrint("sm2c110",cTitulo,cPerg,Tamanho,.F.,.T.)
	
	SetDefault()
	
	RptStatus({|lEnd| sm2c110Imp(@lEnd,wnRel,Tamanho)},cTitulo)
	
	EndPrint()
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  20/06/12   º±±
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

oReport:= TReport():New("SM2C110",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Boletim de Entrada"

oReport:SetLandScape()      //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acompanhamento de Produtos em Ponto de Pedido ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0001,{"SB1"},)//"Acompanhamento de Produtos em Ponto de Pedido"
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"cCodProd"   ,"SB1",STR0008       ,PesqPict("SB1","B1_CODPROD")     ,15      ,/*lPixel*/,{|| SB1->B1_CODPROD })
TRCell():New(oSection1,"cDescPro"   ,"SB1",STR0009       ,PesqPict("SB1","B1_DESCRI")      ,30      ,/*lPixel*/,{|| SB1->B1_DESCRI })  
TRCell():New(oSection1,"nSaldo"     ,"SB1",STR0010       ,"@E 9,999,999.9999"              ,14      ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nPontPed"   ,"SB1",STR0011       ,PesqPict("SB1","B1_EMIN")        ,14      ,/*lPixel*/,{|| SB1->B1_EMIN },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nDiferen"   ,"SB1",STR0012       ,"@E 9,999,999.9999"              ,14      ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nLotEcon"   ,"SB1",STR0013       ,PesqPict("SB1","B1_LE")          ,14      ,/*lPixel*/,{|| SB1->B1_LE },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nLotMin"    ,"SB1",STR0014       ,PesqPict("SB1","B1_LM")          ,14      ,/*lPixel*/,{|| SB1->B1_LM },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nCustMed"   ,"SB1",STR0015       ,"@E 99,999,999.99"               ,14      ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nUltComp"   ,"SB1",STR0016       ,PesqPict("SB1","B1_UPRC")        ,14      ,/*lPixel*/,{|| SB1->B1_UPRC },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nValLote"   ,"SB1",STR0017       ,"@E 99,999,999.99"               ,14      ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nValPed"    ,"SB1",STR0018       ,"@E 99,999,999.99"               ,14      ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection1,"nValLotEco" ,"SB1",STR0019       ,"@E 99,999,999.99"               ,14      ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")

oSection1:SetTotalText(STR0007)
TRFunction():New(oSection1:Cell("nSaldo")	    ,/* cID */,"SUM",,"","@E 9,999,999.9999"        ,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nPontPed")	    ,/* cID */,"SUM",,"",PesqPict("SB1","B1_EMIN")  ,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nDiferen")	    ,/* cID */,"SUM",,"","@E 9,999,999.9999"        ,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nLotEcon")	    ,/* cID */,"SUM",,"",PesqPict("SB1","B1_LE")    ,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nLotMin")	    ,/* cID */,"SUM",,"",PesqPict("SB1","B1_LM")    ,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nCustMed")	    ,/* cID */,"SUM",,"","@E 99,999,999.99"         ,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nUltComp")	    ,/* cID */,"SUM",,"",PesqPict("SB1","B1_UPRC")  ,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nValLote")	    ,/* cID */,"SUM",,"","@E 99,999,999.99"         ,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nValPed")	    ,/* cID */,"SUM",,"","@E 99,999,999.99"         ,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection1:Cell("nValLotEco")	,/* cID */,"SUM",,"","@E 99,999,999.99"         ,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  20/06/12   º±±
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
Local aArea 	 := GetArea()
Local nValProd	 := 0
Local nTotLotMin := 0
Local nTotLotEco := 0
Local nTotPonPed := 0
Local nQtdSB2    := 0
Local nCm1       := 0
Local nQtdAtu    := 0
Local nQtdEmi    := 0
Local nQtdLte    := 0
Local nQtdLm     := 0

oSec1:Init()

dbSelectArea("SB2")  	
dbSetOrder(1)

cAliasRel := "SB1"
DbSelectarea("SB1")
SB1->( DbSetOrder(2) ) //F2_FILIAL+F2_PESSOA+F2_DOC+F2_SERIE#STR01286

cFilter :=  " B1_FILIAL  ==  '" + xFilial("SB1") + "' .And. "
cFilter +=  " B1_TIPO    >= '" + mv_par07 + "' .And. B1_TIPO    <= '" + mv_par08 + "' .And. "
cFilter +=  " B1_CODGRP  >= '" + mv_par05 + "' .And. B1_CODGRP  <= '" + mv_par06 + "' .And. "
cFilter +=  " B1_CODPROD >= '" + mv_par01 + "' .And. B1_CODPROD <= '" + mv_par02 + "' .And. "
cFilter +=  " B1_EMIN    > 0 " 
If !Empty(oSec1:GetAdvplExp("SB1"))
	cFilter += " .And. " + oSec1:GetAdvplExp('SB1')
EndIf

(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasRel)-> ( dbGoTop() )

While !SB1->(Eof())
 	nQtdSB2 := 0
 	nCm1    := 0 
	SB2->(dbSeek(xFilial("SB2")+SB1->B1_CODPROD))
	If SB2->(!Eof()) 
		//Alterado para incluir no calculo os estoques da SB2 - ARMAZÉM.
		While 	SB2->(!Eof()) .And. ;
				SB2->( B2_FILIAL == xFilial("SB2") .And. B2_CODPROD == SB1->B1_CODPROD .And. B2_LOCAL  >= mv_par03 .And. B2_LOCAL   <=  mv_par04 ) 

			//busco o saldo em estoque e o custo medio			
			nQtdSB2 += SmSldLot(xFilial("SB2"),SB1->B1_CODPROD,SB2->B2_LOCAL,SB2->B2_LOTE,@nCm1)

			SB2->(dbSkip())

		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtro por produto, armazem, grupo e tipo dos produtos que estão em ponto de pedido           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !(nQtdSB2 < SB1->B1_EMIN)
			SB1->(dbSkip())
			Loop        		
		EndIf
			
	Else       
		SB1->(dbSkip())
		Loop        			
	EndIf
	
	oSec1:Cell("nSaldo"):SetValue(nQtdSB2)
	oSec1:Cell("nDiferen"):SetValue((SB1->B1_EMIN - nQtdSB2))
	oSec1:Cell("nCustMed"):SetValue(nCm1)
	If(MV_PAR09 == 1)
		oSec1:Cell("nUltComp"):Disable() // Desabilita o campo de Ultima Compra CUSTO MEDIO 
		nValProd := nCM1
	Else  
		oSec1:Cell("nCustMed"):Disable() // Desabilita o campo de Custo Medio
		nValProd := SB1->B1_UPRC
	EndIf	
	oSec1:Cell("nValLote"):SetValue(SB1->B1_LM * nValProd)
	oSec1:Cell("nValPed"):SetValue((SB1->B1_EMIN - nQtdSB2) * nValProd)
	oSec1:Cell("nValLotEco"):SetValue(SB1->B1_LE * nValProd)
	
	oSec1:PrintLine()
	
	SB1->(DBSKIP())	

Enddo    

oSec1:Finish()
											 
(cAliasRel)->( DbClearFilter() )
RestArea(aArea)   

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |PonPedImp | Autor ³ Waldir de Oliveira    ³ Data ³ 09/10/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ sm2c110(ExpL1,ExpC1,ExpC2)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC2 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PonPed                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function sm2c110Imp(lEnd,wnRel,Tamanho)

Local aArea 		:= GetArea()
Local cCabec1		:= "" 
Local cCabec2		:= ""
Local nLin   		:= 61
Local nValorProduto	:= 0
Local nTotLotMin	:= 0
Local nTotLotEco	:= 0
Local nTotPonPed	:= 0
Local lImpTot     := .F.
Local nQtdSB2     := 0
Local nCm1        := 0
Local nQtdAtu     := 0
Local nQtdEmi     := 0
Local nQtdLte     := 0
Local nQtdLm      := 0
Local nValProd    := 0

If 	(MV_PAR09 == 1)
	cCabec1:= OemToAnsi(STR0003)  // com custo medio
Else  
	cCabec1:= OemToAnsi(STR0004)  // com valor de ultima venda
EndIf

dbSelectArea("SB2")  	
dbSetOrder(1)

cAliasRel := "SB1"
DbSelectarea("SB1")
SB1->( DbSetOrder(2) ) //F2_FILIAL+F2_PESSOA+F2_DOC+F2_SERIE#STR01286

cFilter :=  " B1_FILIAL  == '" + xFilial("SB1") + "' .And. "
cFilter +=  " B1_TIPO    >= '" + mv_par07 + "' .And. B1_TIPO    <= '" + mv_par08 + "' .And. "
cFilter +=  " B1_CODGRP  >= '" + mv_par05 + "' .And. B1_CODGRP  <= '" + mv_par06 + "' .And. "
cFilter +=  " B1_CODPROD >= '" + mv_par01 + "' .And. B1_CODPROD <= '" + mv_par02 + "' .And. "
cFilter +=  " B1_EMIN    > 0 " 

(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasRel)-> ( dbGoTop() )

SetRegua((cAliasRel)->(RecCount())) // Total de Elementos da Regua

While !SB1->(Eof())
 	nQtdSB2 := 0
 	nCm1    := 0 
	SB2->(dbSeek(xFilial("SB2")+SB1->B1_CODPROD))
	If SB2->(!Eof())
		//Alterado para incluir no calculo os estoques da SB2 - ARMAZÉM.
		While 	SB2->(!Eof()) .And. ;
				SB2->( B2_FILIAL == xFilial("SB2") .And. B2_CODPROD == SB1->B1_CODPROD .And. B2_LOCAL  >= mv_par03 .And. B2_LOCAL   <=  mv_par04 ) 

			//busco o saldo em estoque e o custo medio
			nQtdSB2 += SmSldLot(xFilial("SB2"),SB1->B1_CODPROD,SB2->B2_LOCAL,SB2->B2_LOTE,@nCm1)

			SB2->(dbSkip())

		EndDo 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtro por produto, armazem, grupo e tipo dos produtos que estão em ponto de pedido           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !(nQtdSB2 < SB1->B1_EMIN)
			SB1->(dbSkip())
			Loop        		
		EndIf
			
	Else       
		SB1->(dbSkip())
		Loop        			
	EndIf
	
	If lEnd
		nLin++
		@ PROW()+1,001 PSAY OemToAnsi(STR0004) // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
         
  	If nLin > 60

		nLin := Cabec(,cCabec1,cCabec2,"sm2c110",Tamanho)+1
	
	EndIf                                                                
	
	// 1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	// 1		 10        20        30        40        50        60        70        80        90        100       110       120       130       140       150       160       170       180
	// "Codigo           Produto                                  Saldo      Pon. Ped.    Diferença       Lote Eco.         Lote Mín.   Custo Medio    Valor Lote Mín.    Valor P. Pedido    Valor Lot. Eco."
	lImpTot := .T.
	@ nLin,001 PSAY  SB1->B1_CODPROD 				// CODIGO
	@ nLin,018 PSAY  substr(SB1->B1_DESCRI,0, 30) // DESCRIÇÃO
	@ nLin,050 PSAY  nQtdSB2       picture "@E 9,999,999.9999"		// SALDO DO PRODUTO		
	@ nLin,065 PSAY  SB1->B1_EMIN  picture "@E 9,999,999.9999"		// PONTO DE PEDIDO
	@ nLin,080 PSAY  (SB1->B1_EMIN - nQtdSB2)   picture "@E 99,999,999.9999"		// DIFERENÇA ENTRE O SALDO E O PONTO DE PEDIDO        
	@ nLin,095 PSAY  SB1->B1_LE    picture "@E 99,999,999.9999"		// LOTE ECONOMICO
	@ nLin,111 PSAY  SB1->B1_LM    picture "@E 99,999,999.9999"   // LOTE MINIMO	
          
	If(MV_PAR09 == 1)
		@ nLin,128 PSAY nCM1  picture "@E 99,999,999.99"			// CUSTO MEDIO 
		nValorProduto := nCM1
	Else  
		@ nLin,128 PSAY SB1->B1_UPRC picture "@E 99,999,999.99"			// ULTIMA COMPRA
		nValorProduto := SB1->B1_UPRC
	EndIf	
            
	@ nLin,143 PSAY SB1->B1_LM * nValorProduto		picture "@E 99,999,999.99"     	// VALOR PELO LOTE MÍNIMO
	@ nLin,161 PSAY (SB1->B1_EMIN - nQtdSB2) * nValorProduto	   picture "@E 99,999,999.99"	    // VALOR   PELO PONTO DE PEDIDO
	@ nLin,180 PSAY SB1->B1_LE * nValorProduto		picture "@E 99,999,999.99"       	// VALOR LOTE ECONOMICO
                         
	nQtdAtu     += nQtdSB2
	nQtdEmi     += SB1->B1_EMIN
	nQtdLte     += SB1->B1_LE
	nQtdLm      += SB1->B1_LM

	nValProd    += nValorProduto

	nTotLotMin  += SB1->B1_LM     * nValorProduto
	nTotLotEco  += SB1->B1_LE     * nValorProduto
	nTotPonPed  += (SB1->B1_EMIN - nQtdSB2)  * nValorProduto
                           
    nLin++	
	IncRegua()	
	SB1->(DBSKIP())	

Enddo    
	 
If lImpTot

	@ nLin,000 PSAY __PrtThinLine()         
	nLin++
		
	// Calculando Totais         
	@ nLin,018 pSay STR0007		 //Total Custo de Compra: 

	@ nLin,050 PSAY  nQtdAtu  picture "@E 9,999,999.9999"		// SALDO DO PRODUTO		
	@ nLin,065 PSAY  nQtdEmi  picture "@E 9,999,999.9999"		// PONTO DE PEDIDO
	@ nLin,080 PSAY  (nQtdEmi - nQtdAtu)   picture "@E 99,999,999.9999"		// DIFERENÇA ENTRE O SALDO E O PONTO DE PEDIDO        
	@ nLin,095 PSAY  nQtdLte   picture "@E 99,999,999.9999"		// LOTE ECONOMICO
	@ nLin,111 PSAY  nQtdLm   picture "@E 99,999,999.9999" 		// LOTE MINIMO	
          
	@ nLin,128 PSAY nValProd picture "@E 99,999,999.99"			// CUSTO MEDIO 

	@ nLin,143 PSay nTotLotMin	Picture "@E 99,999,999.99" 
	@ nLin,161 pSay nTotPonPed	Picture "@E 99,999,999.99" 
	@ nLin,180 pSay nTotLotEco	Picture "@E 99,999,999.99"

	Roda()
EndIf  													 
(cAliasRel)->( DbClearFilter() )
RestArea(aArea)   
 
Return 
 

