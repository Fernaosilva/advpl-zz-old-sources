#INCLUDE "SM4C200.ch"
#INCLUDE "SDIC.CH"
#INCLUDE "TOTVS.CH"

/*/{Protheus.doc} SM4C200
Relatório Faturamento/Venda Diária 
@author Raphael Augustos
@since 24/01/2013
/*/
Function SM4C200()
Local cPerg      := "M4C200"
Local aArqTemp   := {}
Local cTemp      := CriaTrab(,.F.)
Local aPerg      := 	{}  
Local aListaPor  := {STR0030,STR0031,STR0032,STR0033} //{"Produto","Cliente","Cli x Prod","Prod x Cli"}
Local aConsiPor  := {STR0034,STR0035} //{"Valor","Quantidade"}
Local aOrigPor   := {STR0036,STR0037} //{"NF de Saída","Pedido de Venda"}

//-------------------------------------------------------------------
//Fluxo Básico das funções do relatório
//SM4C200 -> ReportDef -> ReportPrint | (DisableSec) -> M4C160Proc -> (Section1|Section1|PrtTot12) -> ReportDef
//-------------------------------------------------------------------
aadd(aPerg,{cPerg,"01",STR0001,STR0001,STR0001,"mv_ch1","D",8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""}) // "De Data?"
aadd(aPerg,{cPerg,"02",STR0002,STR0002,STR0002,"mv_ch2","D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Até Data?"
aadd(aPerg,{cPerg,"03",STR0003,STR0003,STR0003,"mv_ch3","C",06,0,0,"G","","mv_par03","","",""," ","","","","","","","","","","","","","","","","","","","","","SAL"}) //"De Cliente?
aadd(aPerg,{cPerg,"04",STR0004,STR0004,STR0004,"mv_ch4","C",06,0,0,"G","","mv_par04","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAL"}) //"Até Cliente?"
aadd(aPerg,{cPerg,"05",STR0005,STR0005,STR0005,"mv_ch5","C",15,0,0,"G","","mv_par05","","","",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"}) //"De Produto?"
aadd(aPerg,{cPerg,"06",STR0006,STR0006,STR0006,"mv_ch6","C",15,0,0,"G","","mv_par06","","","","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})// "Até Produto?"
aadd(aPerg,{cPerg,"07",STR0007,STR0007,STR0007,"mv_ch7","N",01,0,1,"C","","mv_par07",aListaPor[1],aListaPor[1],aListaPor[1],"","",aListaPor[2],aListaPor[2],aListaPor[2],"","",aListaPor[3],aListaPor[3],aListaPor[3],"","",aListaPor[4],aListaPor[4],aListaPor[4],"","","","","","",""}) //"Listar Por?"
aadd(aPerg,{cPerg,"08",STR0008,STR0008,STR0008,"mv_ch8","N",01,0,1,"C","","mv_par08",aConsiPor[1],aConsiPor[1],aConsiPor[1],"","",aConsiPor[2],aConsiPor[2],aConsiPor[2],"","","","","","","","","","","","","","","","",""}) //"Considera Por?"
aadd(aPerg,{cPerg,"09",STR0009,STR0009,STR0009,"mv_ch9","N",01,0,1,"C","","mv_par09",aOrigPor[1],aOrigPor[1],aOrigPor[1],"","",aOrigPor[2],aOrigPor[2],aOrigPor[2],"","","","","","","","","","","","","","","","",""}) //"Origem Por?"
aadd(aPerg,{cPerg,"10",STR0010,STR0010,STR0010,"mv_cha","N",01,0,1,"C","","mv_par10","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""}) // "Valor com Imposto?"
aadd(aPerg,{cPerg,"11",STR0011,STR0011,STR0011,"mv_chb","C",06,0,0,"G","","mv_par11","","","","      ","","","","","","","","","","","","","","","","","","","","","SA9"}) //"De Região?"
aadd(aPerg,{cPerg,"12",STR0012,STR0012,STR0012,"mv_chc","C",06,0,0,"G","","mv_par12","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA9"}) //"Até Região?"
aadd(aPerg,{cPerg,"13",STR0013,STR0013,STR0013,"mv_chd","C",06,0,0,"G","","mv_par13","","","","      ","","","","","","","","","","","","","","","","","","","","","SAV"}) //"De Vendedor?"	
aadd(aPerg,{cPerg,"14",STR0014,STR0014,STR0014,"mv_che","C",06,0,0,"G","","mv_par14","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAV"}) //"Até Vendedor?"
aadd(aPerg,{cPerg,"15",STR0040,STR0040,STR0040,"mv_chf","C",01,0,1,"C","","mv_par15",STR0041,STR0041,STR0041,"","",STR0042,STR0042,STR0042,"","",STR0043,STR0043,STR0043,"","","","","","","","","","","",""}) //"Considerar pedidos?"	
aadd(aPerg,{cPerg,"16",STR0044,STR0044,STR0044,"mv_chg","N",1,0,1,"C","","mv_par16","Sim","Sim","Sim","","","Não","Não","Não","","","","","","","","","","","","","","","","",""}) //"Abate Devolucao? "
CreateSX1(aPerg)

If GetMv("MV_TREPORT", , 2) == 1
	Alert(STR0015)//"Relatório apenas em formato Personalizável. Verifique o parâmetro MV_TREPORT."
ElseIf GetMv("MV_TREPORT", , 2) == 3 .Or. GetMv("MV_TREPORT", , 2) == 2  
	If  FindFunction("TRepInUse") .And. TRepInUse() 
		Pergunte(cPerg,.T.)

		aAdd(aArqTemp,{"FILIAL"     ,"C",04,0})
		aAdd(aArqTemp,{"PESSOA"     ,"C",06,0})
		aAdd(aArqTemp,{"REGIAO"     ,"C",06,0})
		aAdd(aArqTemp,{"CODPROD"    ,"C",15,0})
		aAdd(aArqTemp,{"QUANT"      ,"N",14,5})
		aAdd(aArqTemp,{"VALOR"      ,"N",14,2})
		aAdd(aArqTemp,{"DIA1"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA2"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA3"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA4"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA5"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA6"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA7"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA8"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA9"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA10"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA11"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA12"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA13"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA14"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA15"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA16"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA17"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA18"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA19"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA20"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA21"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA22"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA23"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA24"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA25"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA26"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA27"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA28"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA29"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA39"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA30"        ,"N",14,2})
		aAdd(aArqTemp,{"DIA31"        ,"N",14,2})

		//-- Cria Arquivo de Trabalho
		DbCreate(cTemp,aArqTemp)
		DbUseArea(.T.,,cTemp,cTemp,.F.,.F.)

		// STR0007 - Lista por? 
		Do Case
			Case MV_PAR07 == 1
				IndRegua(cTemp,cTemp,"FILIAL+CODPROD",,,"Indice Temporário...")
			Case MV_PAR07 == 2
				IndRegua(cTemp,cTemp,"FILIAL+PESSOA",,,"Indice Temporário...")
			Case MV_PAR07 == 3				
				IndRegua(cTemp,cTemp,"FILIAL+PESSOA+CODPROD",,,"Indice Temporário...")
			Case MV_PAR07 == 4
				IndRegua(cTemp,cTemp,"FILIAL+CODPROD+PESSOA",,,"Indice Temporário...")
		EndCase
		
		oReport:= ReportDef(cPerg,cTemp)
		oReport:PrintDialog()
		
		DbSelectArea(cTemp)
		DbCloseArea()
		FErase(cTemp+GetDbExtension())
		FErase(cTemp+OrdBagExt())
	Else
		Alert(STR0015)//"Relatório apenas em formato Personalizável. Verifique o parâmetro MV_TREPORT."
	EndIf
EndIf

Return

/*/{Protheus} ReportDef
Definição do objeto do relatório personalizável e das seções que serão utilizadas 
@param cPerg
@param cTemp 

@author Raphael Augustos
@since 24/01/2013
/*/
Static Function ReportDef(cPerg,cTemp)
Local cAliasCab  := ""
Local cAliasItem := ""
Local cMascara   := ""
Local nQuebra1   := MV_PAR07
Local nX         := 1
Local oReport
Local oSec1
Local oSec11

oReport:= TReport():New("SM4C200",STR0016, If(.F.,Nil,cPerg), {|oReport| ReportPrint(oReport,nQuebra1,cTemp)},STR0016,,,,,.F.)//"Faturamento/Vendas Mensal"

oReport:SetTotalInLine(.F.)


Do Case
	Case MV_PAR07 == 1
		cAliasCab := "SB1"
		cAliasItem:= "SA1"
	Case MV_PAR07 == 2
		cAliasCab := "SA1"
		cAliasItem:= "SB1"
	Case MV_PAR07 == 3				
		cAliasCab := "SA1"
		cAliasItem:= "SB1"
	Case MV_PAR07 == 4
		cAliasCab := "SB1"
		cAliasItem:= "SA1"
EndCase

//Section 11
oSec1 := TRSection():New(oReport,STR0038,{cAliasCab})//Cabeçalho
oSec1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
TRCell():New(oSec1,"cEspaco"     ,cAliasCab,"Espaço",PesqPict("SEC","EC_DESCRI"  ),TamSX3("EC_DESCRI" )[1]      ,/*lPixel*/,)//"ESPACO"
oSec1:Cell("cEspaco"):SetCellBreak(.T.)	
TRCell():New(oSec1,"cQuebCod"    ,cAliasCab,STR0017,/*PesqPict("SED","ED_CODCAT"  )*/,TamSX3("B1_CODPROD" )[1]  ,/*lPixel*/,)//"Código"
TRCell():New(oSec1,"cQuebDesc"   ,cAliasCab,STR0018,/*PesqPict("SED","ED_CODCAT"  )*/,TamSX3("B1_DESCRI"  )[1]  ,/*lPixel*/,)//"Descricao"
oSec1:Cell("cQuebDesc"):SetCellBreak(.T.)
TRCell():New(oSec1,"cRegiao"     ,cAliasCab,STR0019,"!@"                             ,110  ,/*lPixel*/,)//"Região"


// Section 11
oSec11 := TRSection():New(oSec1,STR0039,{""},,,,,,.T.)//Itens
oSec11:SetTotalInLine(.F.)
TRCell():New(oSec11,"cQuebCod"    ,cAliasItem,STR0017,/*PesqPict("SED","ED_CODCAT" )*/,TamSX3("B1_CODPROD" )[1]+10,/*lPixel*/,)//"Código"
TRCell():New(oSec11,"cQuebDesc"   ,cAliasItem,STR0018,/*PesqPict("SED","ED_CODCAT" )*/,20,/*lPixel*/,,,,)//"Descricao"

//Colunas
TRCell():New(oSec11,"cDia1"         ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia2"         ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia3"         ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia4"         ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia5"         ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia6"         ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia7"         ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia8"         ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia9"         ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia10"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia11"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia12"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia13"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia14"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia15"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia16"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia17"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia18"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia19"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia20"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia21"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia22"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia23"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia24"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia25"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia26"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia27"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia28"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia29"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia30"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSec11,"cDia31"        ,cAliasItem,,PesqPict("SD2","D2_VALBRUT"),TamSX3("D2_VALBRUT" )[1]+6,,,"RIGHT",.T.,"RIGHT")

If MV_PAR07 == 04 .OR. MV_PAR07 == 03
	TRFunction():New(oSec11:Cell("cDia1")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia2")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia3")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia4")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia5")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia6")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia7")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia8")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia9")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia10")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia11")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia12")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia13")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia14")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia15")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia16")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia17")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia18")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia19")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia20")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia21")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia22")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia23")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia24")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia25")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia26")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia27")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia28")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia29")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia30")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
	TRFunction():New(oSec11:Cell("cDia31")	    ,,"SUM",,"",PesqPict("SD2","D2_VALBRUT"),,.T.,.T.,.F.,,)
EndIf

Return oReport

/*/{Protheus} ReportPrint
Imprime o relatório definido pelo usuario de acordo com as seções/células criadas na função ReportDef definida acima. 
@param oReport
@param nQuebra1
@param cTemp 

@author Raphael Augustos
@since 24/01/2013
/*/
Static Function ReportPrint(oReport,nQuebra1,cTemp)
Local aTotal     := {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
Local oSec1      := oReport:Section(1)
Local oSec11     := oReport:Section(1):Section(1)
Local cQuebra    := ""
Local cMascara   := ""
Local cAliasCab  := ""
Local cAliasItem := ""
Local lProc      := M4C160Proc(oReport,cTemp,@aTotal)
Local lImprime   := .T.
Local lQuebra1   := .F.
Local nX         := 0
Local nY         := 0

//Valida MV_PARXX após configuração personalizada no Treport
ValidPerg(oReport)

DbSelectArea(cTemp)
DbGoTop()

//LISTA POR ?
If nQuebra1 <> MV_PAR07
	lImprime   := .F.
	lQuebra1   := .T.
EndIf


Do Case
	Case MV_PAR07 == 1
		cAliasCab := "SB1"
		cAliasItem:= "SA1"
	Case MV_PAR07 == 2
		cAliasCab := "SA1"
		cAliasItem:= "SB1"
	Case MV_PAR07 == 3				
		cAliasCab := "SA1"
		cAliasItem:= "SB1"
	Case MV_PAR07 == 4
		cAliasCab := "SB1"
		cAliasItem:= "SA1"
EndCase

//Data De > Data Até
If MV_PAR01 > MV_PAR02
	lProc := .F.
EndIf


If MV_PAR07 == 4 .Or. MV_PAR07 == 3
	oSec1:Cell("cQuebDesc"):SetTitle("")
	oSec1:Cell("cEspaco"  ):SetTitle("")
Else
	oSec1:Cell("cQuebDesc"):Disable()
	oSec1:Cell("cEspaco"  ):Disable()
EndIf

If lProc
DisableSec(oSec11)
	While !oReport:Cancel() .And. (cTemp)->( !Eof() ) .And. lImprime
		
		Do Case
			Case MV_PAR07 == 1
				cQuebra := cTemp + '->CODPROD'
			Case MV_PAR07 == 2
				cQuebra := cTemp + '->PESSOA'	
			Case MV_PAR07 == 3				
				cQuebra := cTemp + '->PESSOA'
			Case MV_PAR07 == 4
				cQuebra := cTemp + '->CODPROD'
		EndCase
		
		//Inicializado Section 1 e 11
		oSec1:Init()
		oSec11:Init()
		lImpCli := .T. // Controle da section 1
		cQuebra1 := &cQuebra // Validação do while
		While  (cTemp)->( !Eof()) .And.  &cQuebra == cQuebra1
		
			Section1(oSec1,oSec11,cAliasCab,cAliasCab,cQuebra,cTemp)
			Section11(oSec11,cAliasItem,cQuebra,cTemp)
			
			If lImpCli
				oSec1:PrintLine()
				lImpCli := .F.
			EndIf
			
			oSec11:PrintLine()	
			(cTemp)->( DbSkip())
		EndDo			
		oSec11:Finish()			
		If MV_PAR07 == 3
			cQuebra := (cTemp)->PESSOA
		ElseIf MV_PAR07 == 4
			cQuebra := (cTemp)->CODPROD
		EndIf
	EndDo
	oSec1:Finish()
	PrtTot12(oReport,oSec11,aTotal)
EndIf

If lQuebra1 // Não retirar
	MsgAlert(STR0020,STR0021)//"O parâmetro MV_PAR07 (Listar por) não pode ser alterado na tela de impressão!"
	oReport:CancelPrint()//Cancela a impressão do relatório
EndIf	

Return

/*/{Protheus} M4C160Proc
Executa o processamento do Faturamento Anual e grava no temporario
@param oReport
@param cTemp

@author Raphael Augustos
@since 24/01/2013
/*/
Static Function M4C160Proc(oReport,cTemp,aTotal)
Local cAlias    := ""
Local cPrefixo  := ""
Local cPessoa   := ""
Local cRegiao   := ""
Local cParam1   := ""
Local cParam2   := ""
Local cChave    := ""
Local cQuebra   := ""
Local nQuant    := 0
Local nTotal    := 0
Local nX        := 1
Local nDia      := 0
Local lFilCabec := .T.
Local lFilItem  := .T.
Local lRet      := .T.
Local dDataIni
Local dDataFim
Local aAbateDev := {}


DEFAULT aTotal := {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}

// STR0009 - Origem Por?
If MV_PAR09 == 1
	cAlias    := "SF2" 
	cPrefixo  := "F2"
	cAliasIt  := "SD2"
	cPrefixIt := "D2"
Else
	cAlias    := "SC5"
	cPrefixo  := "C5"
	cAliasIt  := "SC6"
	cPrefixIt := "C6"
EndIf

dDataIni := DtoS(MV_PAR01)
dDataFim := DtoS(MV_PAR02)

If MV_PAR09 == 1
	DbSelectArea("SF2")
	DbSetOrder(6)//EMISSAO
	cFilter    :=  " F2_FILIAL == '" + xFilial("SF2") + "' .And. "
	cFilter    +=  " DtoS(F2_EMISSAO) >= '" + dDataIni + "' .And. Dtos(F2_EMISSAO) <= '" + dDataFim + "' .And."
	cFilter    +=  " F2_PESSOA >= '" + MV_PAR03 + "' .And. F2_PESSOA <= '" + MV_PAR04 +  "' .And."
	cFilter    +=  " F2_STATUS == '1' "
	cFilter    +=  ".And. F2_TIPO == '1'" //Considerar apenas notas normais norelatório
Else
	DbSelectArea("SC5")
	DbSetOrder(4)//EMISSAO
	cFilter    :=  " C5_FILIAL == '" + xFilial("SC5") + "' .And. "
	cFilter    +=  " DtoS(C5_EMISSAO) >= '" + dDataIni + "' .And. Dtos(C5_EMISSAO) <= '" + dDataFim + "' .And."
	cFilter    +=  " C5_PESSOA >= '" + MV_PAR03 + "' .And. C5_PESSOA <= '" + MV_PAR04 + "' .And. "
	cFilter    +=  " C5_TIPO == '1'"
	If mv_par15 == 1
		cFilter    +=  " .And. C5_STATUS <> '7' .And. C5_STATUS  <> '8'"
		cFilter    +=  " .And. C5_STATUS <> '4' .And. C5_STATUS  <> '9'"
	ElseIf mv_par15 == 2
		cFilter    +=  " .And. (C5_STATUS == '4' .Or. C5_STATUS  == '9')"
	Else
		cFilter    +=  " .And. C5_STATUS <> '7' .And. C5_STATUS  <> '8'"
	Endif
EndIf

(cAlias)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAlias)->( dbGoTop() )

DbSelectArea("SA1") 
DbSetOrder(1)

DbSelectArea("SB1") 
DbSetOrder(1)

DbSelectArea("SD2") 
DbSetOrder(1)

DbSelectArea("SC6")
DbSetOrder(1)

While (cAlias)->(!Eof())

	If MV_PAR09 == 1//Documento de Saída
		cChave := (cAlias)->(&(cPrefixo+'_DOC')+&(cPrefixo+'_SERIE')+&(cPrefixo+'_PESSOA'))
		cQuebra:= "SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_PESSOA) == SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA)"					
		
	Else//Pedido de Venda
		cChave := (cAlias)->(&(cPrefixo+'_NUM'))
		cQuebra:= "SC5->(C5_FILIAL+C5_NUM) == SC6->(C6_FILIAL+C6_NUM)"
	EndIf
	
	(cAliasIt)->(Dbseek(xFilial(cAliasIt)+ cChave))
	While (cAliasIt)->(!Eof()) .And. &cQuebra
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetua o filtro manual do TReport   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If MV_PAR09 == 1//Documento de Saída
			cPessoa := (cAliasIt)->(&(cPrefixIt+"_PESSOA"))
			cRegiao := Posicione("SA1",1,cPessoa,"A1_REGIAO")
			
			Do Case
			 Case MV_PAR07 == 1
				SB1->( MsSeek(xFilial("SB1") +(cAliasIt)->(&(cPrefixIt+"_CODPROD"))) )
				lFilCabec := IIF(!Empty(oReport:Section(1):GetAdvplExp("SB1")),&('SB1->('+oReport:Section(1):GetAdvplExp('SB1')+')'),.T.)	
			Case MV_PAR07 == 2
				SA1->( MsSeek(xFilial("SA1") +(cAliasIt)->(&(cPrefixIt+"_PESSOA"))) )
				lFilCabec  := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&('SA1->('+oReport:Section(1):GetAdvplExp('SA1')+')'),.T.)				
			Case MV_PAR07 == 3
				SA1->( MsSeek(xFilial("SA1") +(cAliasIt)->(&(cPrefixIt+"_PESSOA"))) )
				lFilCabec  := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&('SA1->('+oReport:Section(1):GetAdvplExp('SA1')+')'),.T.)			
			Case MV_PAR07 == 4
				SB1->( MsSeek(xFilial("SB1") +(cAliasIt)->(&(cPrefixIt+"_CODPROD"))) )
				lFilCabec := IIF(!Empty(oReport:Section(1):GetAdvplExp("SB1")),&('SB1->('+oReport:Section(1):GetAdvplExp('SB1')+')'),.T.)
			EndCase
			
			If !lFilCabec
				(cAlias)->(DbSkip())
		   		Loop
		   	EndIf
		Else//Pedido de Venda
			cPessoa := (cAlias)->C5_PESSOA
			cRegiao := Posicione("SA1",1,cPessoa,"A1_REGIAO")
			
			Do Case
			 Case MV_PAR07 == 1
				SB1->( MsSeek(xFilial("SB1") +(cAliasIt)->(&(cPrefixIt+"_CODPROD"))) )
				lFilCabec := IIF(!Empty(oReport:Section(1):GetAdvplExp("SB1")),&('SB1->('+oReport:Section(1):GetAdvplExp('SB1')+')'),.T.)	
			Case MV_PAR07 == 2
				SA1->( MsSeek(xFilial("SA1") +cPessoa) )
				lFilCabec  := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&('SA1->('+oReport:Section(1):GetAdvplExp('SA1')+')'),.T.)				
			Case MV_PAR07 == 3
				SA1->( MsSeek(xFilial("SA1") + cPessoa ) )
				lFilCabec  := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&('SA1->('+oReport:Section(1):GetAdvplExp('SA1')+')'),.T.)			
			Case MV_PAR07 == 4
				SB1->( MsSeek(xFilial("SB1") +(cAliasIt)->(&(cPrefixIt+"_CODPROD"))) )
				lFilCabec := IIF(!Empty(oReport:Section(1):GetAdvplExp("SB1")),&('SB1->('+oReport:Section(1):GetAdvplExp('SB1')+')'),.T.)
			EndCase
			
			If !lFilCabec
				(cAliasIt)->(DbSkip())
		   		Loop
		   	EndIf		
		EndIf
		// Região De/até
		If !(cRegiao >= mv_par11 .And. cRegiao <= mv_par12)
			(cAliasIt)->(DbSkip())
			Loop
		EndIf
		
		// Vendedtor De/Até
		If !((cAlias)->&(cPrefixo+"_VEND1") >= mv_par13 .And. (cAlias)->&(cPrefixo+"_VEND1") <= mv_par14)
			(cAliasIt)->(DbSkip())
			Loop
		EndIf		
		// Produto De/Até
		If (cAliasIt)->(&(cPrefixIt+"_CODPROD")) < MV_PAR05 .Or. (cAliasIt)->(&(cPrefixIt+"_CODPROD"))  > MV_PAR06
			(cAliasIt)->(DbSkip())
			Loop
		EndIf
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Somente itens que geram financeiro  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		SF4->( MsSeek(xFilial("SF4")+(cAliasIt)->(&(cPrefixIt+"_TES")) ))
		If 	SF4->F4_DUPLIC <> "1"
			(cAliasIt)->(DbSkip())
			Loop
		EndIf

		dEmissao := (cAlias)->(&(cPrefixo+"_EMISSAO"))
		nDia     := Day(dEmissao)
		
		If dEmissao >= MV_PAR01 .AND. dEmissao <= MV_PAR02
			If MV_PAR08 == 1 //Considera por? Valor ou Quantidade
				If mv_par10 == 1 //Valor com Imposto??
					nTotal := (cAliasIt)->(&(cPrefixIt+"_VALBRUT"))
				Else
					nTotal := (cAliasIt)->(&(cPrefixIt+"_TOTAL"))
				EndIf
			ElseIf MV_PAR08 == 2 // //Considera por? Valor ou Quantidade
				nTotal := (cAliasIt)->(&(cPrefixIt+"_QUANT"))					
			EndIf
			
			If MV_PAR16 == 1 .And. MV_PAR09 == 1
				aAbateDev := SmAbateDev(	(cAliasIt)->(&(cPrefixIt+"_DOC")), ;
						(cAliasIt)->(&(cPrefixIt+"_SERIE")),;	
						(cAliasIt)->(&(cPrefixIt+"_PESSOA")),;
						(cAliasIt)->(&(cPrefixIt+"_CODPROD")),;
						(cAliasIt)->(&(cPrefixIt+"_ITEM")),;
						mv_par10 == 1)
								 		
				If !Empty(aAbateDev)//Subtrai o valor e a quantidade devolvida
					If MV_PAR08 == 2
						nTotal  -= aAbateDev[1][2]
						nQuant  -= aAbateDev[1][1] 
					Else
						nTotal  -= aAbateDev[1][1]
						nQuant  -= aAbateDev[1][2]
					EndIf				
				EndIf
				
			EndIf

			If MV_PAR07 == 1 // Lista por?
				cParam1 := (cAliasIt)->(&(cPrefixIt+'_CODPROD'))	
				cParam2 := "" 
			ElseIf MV_PAR07 == 2
				cParam1 := cPessoa
				cParam2 := ""
			ElseIf MV_PAR07 == 3
				cParam1 := cPessoa	
				cParam2 := (cAliasIt)->(&(cPrefixIt+'_CODPROD')) 
			ElseIf MV_PAR07 == 4
				cParam1 := (cAliasIt)->(&(cPrefixIt+'_CODPROD'))
				cParam2 := cPessoa			
			EndIf
			
			If (cTemp)->(DbSeek((cAliasIt)->(&(cPrefixIt+'_FILIAL'))+cParam1+cParam2))
				RecLock(cTemp,.F.)					
				For nX := 1 To 31
					If nDia == nX
						(cTemp)->&("Dia"+AllTrim(Str(nX))) += nTotal
						 aTotal[nX] += nTotal
					EndIf					
				 Next nX															
				(cTemp)->QUANT += nQuant
				(cTemp)->VALOR += nTotal
			
				DbSelectArea(cTemp)
				MsUnlock()				
			Else
				RecLock(cTemp,.T.)
				(cTemp)->FILIAL     := (cAliasIt)->(&(cPrefixIt+"_FILIAL"))
				(cTemp)->PESSOA     := cPessoa	
				(cTemp)->CODPROD    := (cAliasIt)->(&(cPrefixIt+"_CODPROD"))
				(cTemp)->REGIAO     := cRegiao
				
		 		For nX := 1 To 31
		 			If nDia == nX
		 				(cTemp)->&("Dia"+AllTrim(Str(nX))) += nTotal
		 				aTotal[nX] += nTotal
		 			EndIf
		 		Next nX		
				
				DbSelectArea(cTemp)
				MsUnlock()
			EndIf
		EndIf

		DbSelectArea(cAliasIt)
		(cAliasIt)->( DbSkip() )
	EndDo
	(cAlias)->(DbSkip())
EndDo

(cAlias)->( DbClearFilter() )//Limpa o filtro

Return lRet

/*/{Protheus} Section1
Impressão da section1 cabeçalho
@author Raphael Augustos
@since 24/01/2013
/*/
Static Function Section1(oSec1,oSec11,cAliasCab,cAliasCab,cQuebra,cTemp)

If MV_PAR07 == 1
	TRPosition():New(oSec11,cAliasCab,1,{||xFilial(cAliasCab)+&cQuebra})
	If oReport:nDevice != 4
		oSec1:Cell("cQuebCod"):Disable()
		oSec1:Cell("cQuebDesc"):Disable()
		oSec1:Cell("cRegiao"):Disable()
	EndIf
ElseIf MV_PAR07 == 2
	TRPosition():New(oSec11,cAliasCab,1,{||xFilial(cAliasCab)+&cQuebra})
	If oReport:nDevice != 4
		oSec1:Cell("cQuebCod"):Disable()
		oSec1:Cell("cQuebDesc"):Disable()
		oSec1:Cell("cRegiao"):Disable()
	EndIf
ElseIf MV_PAR07 == 3
	TRPosition():New(oSec11,cAliasCab,1,{||xFilial(cAliasCab)+&cQuebra})
	oSec1:Cell("cQuebCod"):SetTitle(STR0022)//Pessoa
	oSec1:Cell("cQuebCod"):SetValue(&cQuebra)
	oSec1:Cell("cQuebDesc"):SetValue(POSICIONE("SA1",1,&cQuebra,"A1_NOME"))
	oSec1:Cell("cRegiao"):SetValue((cTemp)->REGIAO + " - " + POSICIONE("SA9",1,(cTemp)->REGIAO,"A9_DESCRI"))
ElseIf MV_PAR07 == 4
	TRPosition():New(oSec11,cAliasCab,1,{||xFilial(cAliasCab)+(cTemp)->CODPROD })
	oSec1:Cell("cQuebCod"):SetTitle(STR0023)//Produto
	oSec1:Cell("cQuebCod"):SetValue((cTemp)->CODPROD)
	oSec1:Cell("cQuebDesc"):SetValue(POSICIONE("SB1",1,(cTemp)->CODPROD,"B1_DESCRI"))
	oSec1:Cell("cRegiao"):SetValue((cTemp)->REGIAO + " - " + POSICIONE("SA9",1,(cTemp)->REGIAO,"A9_DESCRI"))				
EndIf

Return

/*/{Protheus} Section11
Impressão da section11 Itens
@author Raphael Augustos
@since 24/01/2013
/*/
Static Function Section11(oSec11,cAliasItem,cQuebra,cTemp)
Local nX         := 1

Do Case
Case MV_PAR07 == 1
	TRPosition():New(oSec11,cAliasItem,1,{||xFilial(cAliasItem)+(cTemp)->PESSOA}) 
	oSec11:Cell("cQuebCod"):SetValue(&cQuebra)
	oSec11:Cell("cQuebDesc"):SetValue(POSICIONE("SB1",1,(cTemp)->CODPROD,"B1_DESCRI"))
Case MV_PAR07 == 2
	TRPosition():New(oSec11,cAliasItem,1,{||xFilial(cAliasItem)+(cTemp)->CODPROD}) 
	oSec11:Cell("cQuebCod"):SetValue(&cQuebra)
	oSec11:Cell("cQuebDesc"):SetValue(POSICIONE("SA1",1,(cTemp)->PESSOA,"A1_NOME")) 
Case MV_PAR07 == 3				
	TRPosition():New(oSec11,cAliasItem,1,{||xFilial(cAliasItem)+(cTemp)->CODPROD}) 
	oSec11:Cell("cQuebCod"):SetValue((cTemp)->CODPROD)
	oSec11:Cell("cQuebDesc"):SetValue(POSICIONE("SB1",1,(cTemp)->CODPROD,"B1_DESCRI"))
Case MV_PAR07 == 4 
	TRPosition():New(oSec11,cAliasItem,1,{||xFilial(cAliasItem)+(cTemp)->PESSOA}) // Produto
	oSec11:Cell("cQuebCod"):SetValue((cTemp)->PESSOA) // Código Pessoa
	oSec11:Cell("cQuebDesc"):SetValue(POSICIONE("SA1",1,(cTemp)->PESSOA,"A1_NOME")) // Nome da pessoa
EndCase

For nX := 1 To 31
	If 	nX >= Day(MV_PAR01) .Or. nX <= Day(MV_PAR02)
		If !Empty((cTemp)->&("DIA"+AllTrim(Str(nX))))
			oSec11:Cell("cDia"+AllTrim(Str(nX))):SetValue((cTemp)->&("DIA"+AllTrim(Str(nX))))
		Else
			oSec11:Cell("cDia"+AllTrim(Str(nX))):SetValue(0)//Limpa a Variavel
		EndIf			
		oSec11:cell("cDia"+AllTrim(Str(nX))):SetTitle(AllTrim(Str(nX)))
	EndIf
Next nX
				
If MV_PAR07 == 3
	oSec11:SetTotalText(STR0024)//"Total Cliente"
ElseIf MV_PAR07 == 4
	oSec11:SetTotalText(STR0025)//"Total Produto"
EndIf

Return			
		
/*/{Protheus} DisableSec
@author Raphael Augustos
@since 24/01/2013
/*/
Static Function DisableSec(oSec11)
Local nX         := 1

For nX := 1 To 31
	If 	nX < Day(MV_PAR01) .Or. nX > Day(MV_PAR02)
		oSec11:Cell("cDia"+AllTrim(Str(nX))):Disable()
	EndIf
Next nX

Return

/*/{Protheus} PrtTot12
Imprime totalizador quando o mv_par07 for 1 ou 2
@author Raphael Augustos
@since 24/01/2013
/*/
Static Function PrtTot12(oReport,oSec11,aTotal)
Local nX         := 1
	If MV_PAR07 == 1 .Or. MV_PAR07 == 2
		oSec11:init()
		If MV_PAR07 == 1 
			oSec11:Cell("cQuebCod"):SetValue(STR0025)
			oSec11:Cell("cQuebDesc"):SetValue("")			
		EndIf
		If MV_PAR07 == 2
			oSec11:Cell("cQuebCod"):SetValue(STR0024)
			oSec11:Cell("cQuebDesc"):SetValue("")
		EndIf
		
		For nX := 1 To 31
			If 	nX >= Day(MV_PAR01) .Or. nX <= Day(MV_PAR02)
					oSec11:Cell("cDia"+AllTrim(Str(nX))):SetValue(aTotal[nX])
			EndIf
		Next nX
		
		oReport:ThinLine()
		oSec11:PrintLine()
		oSec11:Finish()
	EndIf
Return

/*/{Protheus} ValidPerg
Valida o MV_PARXX após a Exibição da tela do TReport
@author Raphael Augustos
@since 24/01/2013
/*/
Static Function ValidPerg(oReport)

If Year(MV_PAR01) <> Year(MV_PAR02) // Não retirar
	MsgAlert(STR0028,STR0027)	//"O ano informado no parâmetro MV_PAR01 (Data de?) deve ser igual ao do parâmetro MV_PAR02 (Data Até?)"
	oReport:CancelPrint()		//"Ajustar o parâmetro MV_PAR01 (Data de?) e MV_PAR02 (Data Até?)"
EndIf

If Month(MV_PAR01) <> Month(MV_PAR02) // Não retirar
	MsgAlert(STR0026,STR0027)	//"O mês informado no parâmetro MV_PAR01 (Data de?) deve ser igual ao do parâmetro MV_PAR02 (Data Até?)"
	oReport:CancelPrint()		//"Ajustar o parâmetro MV_PAR01 (Data de?) e MV_PAR02 (Data Até?)"
EndIf

If oReport:nDevice <> 4 .And. (Day(MV_PAR02) - Day(MV_PAR01)) >= 10 // Não retirar
	MsgAlert(STR0029,STR0027)	//"O periodo de impressão do relatório deve ser decendial. Escolha a opção planilha para utilizar um período superior a 10 dias."
	oReport:CancelPrint()		//"Ajustar o parâmetro MV_PAR01 (Data de?) e MV_PAR02 (Data Até?)"
EndIf

Return