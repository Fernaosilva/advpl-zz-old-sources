#INCLUDE "SM4C120.CH" 
#INCLUDE "SDIC.CH"
#INCLUDE "ISAMQry.ch"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM4C120  ³ Autor ³ Fluvio                ³ Data ³ 09/11/23 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relacao de Pedidos de Venda                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C120                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM4C120()
Local cPerg   := "M4C120"
Local aPerg   := {}

Private cST        := ""
Private aPSalProd  := {}
Private nPPosProd  := 0
Private cPCodFil := cPCodEmp := ""

Aadd(aPerg,{cPerg,"01","Data Entrega de    ?","¨De Fecha          ?","From Date          ?","mv_ch1","D",8,0,0,"G"," ","mv_par01"," "," "," ","'01/01/08'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"02","Data Entrega ate   ?","¨A  Fecha          ?","To Date            ?","mv_ch2","D",8,0,0,"G"," ","mv_par02"," "," "," ","'31/12/09'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"03","Cliente de         ?","¨De Proveedor      ?","From Supplier      ?","mv_ch3","C",6,0,0,"G"," ","mv_par03"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAL"})
Aadd(aPerg,{cPerg,"04","Cliente ate        ?","¨A  Proveedor      ?","To Supplier        ?","mv_ch4","C",6,0,0,"G"," ","mv_par04"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAL"})
Aadd(aPerg,{cPerg,"05","Produto de         ?","¨De Producto       ?","From Product       ?","mv_ch5","C",15,0,0,"G"," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{cPerg,"06","Produto ate        ?","¨A  Producto       ?","To Product         ?","mv_ch6","C",15,0,0,"G"," ","mv_par06"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{cPerg,"07","Transportadora de  ?","¨De Entrega        ?","From Carrier       ?","mv_ch7","C",6,0,0,"G"," ","mv_par07"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAO"})
Aadd(aPerg,{cPerg,"08","Transportadora ate ?","¨A  Entrega        ?","To Carrier         ?","mv_ch8","C",6,0,0,"G"," ","mv_par08"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAO"})
Aadd(aPerg,{cPerg,"09","Imprime Pedidos    ?","¨Imprime Pedidos   ?","Print Orders       ?","mv_ch9","N",1,0,3,"C"," ","mv_par09","Pendentes","Pendiente","Pending"," "," ","Faturado"      ,"Facturado"     ,"Billed"         ," "," ","Todos"   ,"Todos"    ,"All"   ," "," ",""     ,""     ,""   ," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"10","Cons Emissão NF    ?","Cons Emissão NF    ?","Cons Emissão NF    ?","mv_cha","N",1,0,2,"C"," ","mv_par10","Sim","Sim","Sim"," "," "                ,"Não"           ,"Não"           ,"Não"            ," "," ",""        ,""         ,""     ," "," ",""      ,""     ,""   ," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"11","Data Emissão NF De ?","¨De Fecha          ?","From Date          ?","mv_chb","D",8,0,0,"G"," ","mv_par11"," "," "," ","'01/01/08'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"12","Data Emissão NF ate?","¨A  Fecha          ?","To Date            ?","mv_chc","D",8,0,0,"G"," ","mv_par12"," "," "," ","'31/12/20'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"13","Considera filtro Empresa?","Considera filtro Empresa?","Considera filtro Empresa?","mv_chd","N",1,0,0,"C"," ","mv_par13","Nao","Nao","Nao"," "," ","Sim","Sim","Sim"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"14","Empresa/Filial De  ?","Empresa/Filial De  ?","Empresa/Filial De  ?","mv_che","C",4,0,0,"G"," ","mv_par14"," ","mv_par14 "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","CAD"})
Aadd(aPerg,{cPerg,"15","Empresa/Filial Até ?","Empresa/Filial Até ?","Empresa/Filial Até ?","mv_chf","C",4,0,0,"G"," ","mv_par15"," ","mv_par15 "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","CAD"})
Aadd(aPerg,{cPerg,"16","Cons filtro de pend?","Cons filtro de pend?","Cons filtro de pend?","mv_chg","N",1,0,2,"C"," ","mv_par16","Por Item","Por Item","Por Item"," "," ","Por Cabeçalho"      ,"Por Cabeçalho"     ,"Por Cabeçalho" ," "," ",""   ,""    ,""   ," "," ",""     ,""     ,""   ," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"17","Emissão Pedido De ?","¨De Fecha          ?","From Date          ?","mv_chh","D",8,0,0,"G"," ","mv_par17"," "," "," ","'01/01/08'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"18","Emissão Pedido ate?","¨A  Fecha          ?","To Date            ?","mv_chi","D",8,0,0,"G"," ","mv_par18"," "," "," ","'31/12/20'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"19","Vendedor De       ?","Vendedor De        ?","Vendedor De        ?","mv_chj","C",06,0,0,"G","","mv_par19","","","","      ","","","","","","","","","","","","","","","","","","","","","SAV"}) //"De Vendedor?"	
Aadd(aPerg,{cPerg,"20","Vendedor Até      ?","Vendedor Até       ?","Vendedor Até       ?","mv_chk","C",06,0,0,"G","","mv_par20","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SAV"}) //"Até Vendedor?"

CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Data de Entrega de                               ³
//³ mv_par02 // Data de Entrega ate                              ³
//³ mv_par03 // Cliente de                                       ³
//³ mv_par04 // Cliente ate                                      ³
//³ mv_par05 // Produto de                                       ³
//³ mv_par06 // Produto ate                                      ³
//³ mv_par07 // Transportadora de                                ³
//³ mv_par08 // Transportadora ate                               ³
//³ mv_par09 // Imprime Pedidos                                  ³
//³ mv_par10 // Considera Emissão NF                             ³
//³ mv_par11 // Data de Emissao NF de                            ³
//³ mv_par12 // Data de Emissao NF ate                           ³
//³ mv_par13 // Considera filtro Empresa                         ³
//³ mv_par14 // Empresa/Filial De		                         ³
//³ mv_par15 // Empresa/Filial Ate		                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef(cPerg)
	oReport:PrintDialog()
Else
	SM4C120R3(cPerg)
EndIf

Return ()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Wilson Jorge Tedokon   ³ Data ³10.01.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…ção ³Definição do objeto do relatório personalizável e das       ³±±
±±³          ³secões que serão utilizadas                                 ³±±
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
Local oSection2
Local oSection3
Local oSection4
Local oSection5
Local oSection6
Local cCod       := ""
Local cDesc		 := ""
Local nQuant	 := 0

oReport:= TReport():New("SM4C120",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001)

oReport:SetLandScape()//Paisagem
oReport:SetTotalInLine(.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Empresa                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1)
oSection1 := TRSection():New(oReport,STR0007,{"SC6"},,,,,,.F.)//"Empresa"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)

TRCell():New(oSection1,"cEmpresa"      ,"SC6","Empresa"                   ,PesqPict("SC6","C6_FILIAL")   ,TamSX3("C6_FILIAL")[1]+30    ,/*lPixel*/,{|| GetName(1) })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filial                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1):section(1)
oSection2 := TRSection():New(oReport,STR0008,{"SC6"},,,,,,.F.)//"Filial"
oSection2:SetTotalInLine(.F.)
oSection2:SetLineStyle(.T.)

TRCell():New(oSection2,"cFilial"       ,"SC6",RetTitle("E5_FILIAL")        ,PesqPict("SC6","C6_FILIAL")   ,TamSX3("C6_FILIAL")[1]+30    ,/*lPixel*/,{|| GetName(2) })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pedidos de Venda             |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection3 := TRSection():New(oReport,STR0001,{"SC6", "SC5", "SA1"},,,.T.,STR0006,,.T.)//Total
oSection3:SetTotalInLine(.F.)

TRCell():New(oSection3, "cEntreg"	, "SC6", STR0009, PesqPict("SC6","C6_ENTREG")	, TamSX3("C6_ENTREG")[1]  		,/*lPixel*/,{|| SC6->C6_ENTREG })
TRCell():New(oSection3, "cPessoa"	, "SC6", STR0010, PesqPict("SC5","C5_PESSOA")	, TamSX3("C5_PESSOA")[1]+21		,/*lPixel*/,{|| Posicione("SC5", 1, SC6->C6_NUM, "C5_PESSOA") + " " + SubStr(Posicione("SA1", 1, Posicione("SC5", 1, SC6->C6_NUM, "C5_PESSOA"), "A1_NOME"), 1, 27) })
TRCell():New(oSection3, "cNum"		, "SC6", STR0011, PesqPict("SC6","C6_NUM")		, TamSX3("C6_NUM")[1]  			,/*lPixel*/,{|| SC6->C6_NUM })
TRCell():New(oSection3, "cStatus"	, "SC6", STR0012, PesqPict("SC5","C5_STATUS")	, TamSX3("C5_STATUS")[1]  		,/*lPixel*/,{|| cST })         
TRCell():New(oSection3, "cCodProd"	, "SC6", STR0013, PesqPict("SC6","C6_CODPROD")	, TamSX3("C6_CODPROD")[1]+19 	,/*lPixel*/,{|| SC6->C6_CODPROD + " " +SC6->C6_DESCRI})
TRCell():New(oSection3, "cUn"		, "SC6", STR0014, PesqPict("SC6","C6_CODUM")   	, TamSX3("C6_CODUM")[1]			,/*lPixel*/,{|| SC6->C6_CODUM })
TRCell():New(oSection3, "nSaldoEst"	, "SC6", STR0021, PesqPict("SC6","C6_QUANT")  	, TamSX3("C6_QUANT")[1]			,/*lPixel*/,{|| aPSalProd[nPPosProd,2]  },,,"RIGHT")
TRCell():New(oSection3, "nQuant"	, "SC6", STR0015, PesqPict("SC6","C6_QUANT")  	, TamSX3("C6_QUANT")[1]			,/*lPixel*/,{|| SC6->C6_QUANT  },,,"RIGHT")
TRCell():New(oSection3, "nQtdFat"	, "SC6", STR0016, PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| SC6->C6_QTDFAT },,,"RIGHT")
TRCell():New(oSection3, "nSaldo"	, "SC6", STR0017, PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| IIF( SC5->C5_STATUS == "2", 0, SC6->C6_QUANT - SC6->C6_QTDFAT) },,,"RIGHT")
TRCell():New(oSection3, "nFalta"	, "SC6", STR0018, PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| aPSalProd[nPPosProd,3] },,,"RIGHT")
TRCell():New(oSection3, "nAFat"		, "SC6", STR0019, PesqPict("SC6","C6_TOTAL") 	, TamSX3("C6_TOTAL")[1]			,/*lPixel*/,{|| IIF(SC5->C5_STATUS $ "23", 0, (SC6->C6_PRCUNI * (SC6->C6_QUANT - SC6->C6_QTDFAT))) },,,"RIGHT")
TRCell():New(oSection3, "nValMerc"	, "SC5", STR0022, PesqPict("SC5","C5_VALMERC") 	, TamSX3("C5_VALMERC")[1]       ,/*lPixel*/,{|| Posicione("SC5", 1, SC6->C6_NUM, "C5_VALMERC")  },,,)
TRCell():New(oSection3, "cTrans"	, "SC5", STR0020, PesqPict("SC5","C5_TRANSP") 	, 35                       		,/*lPixel*/,{|| Posicione("SC5", 1, SC6->C6_NUM, "C5_TRANSP") + " " + SubStr(Posicione("SA1", 1, Posicione("SC5", 1, SC6->C6_NUM, "C5_TRANSP"), "A1_NOME"),1,25)},,,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totalizador Filial           |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection4 := TRSection():New(oReport,STR0005,{"SC6"},,,,,,.T.)//"Filial"
oSection4:SetTotalInLine(.F.)

TRCell():New(oSection4, "cEspaco1"	, "SC6",""      , PesqPict("SC6","C6_ENTREG")	, TamSX3("C6_ENTREG")[1]  		,/*lPixel*/,{|| })
TRCell():New(oSection4, "cTitulo"	, "SC6",""      , PesqPict("SC5","C5_PESSOA")	, TamSX3("C5_PESSOA")[1]+22		,/*lPixel*/,{|| STR0005+ " - " + cPCodFil})
TRCell():New(oSection4, "cEspaco2"	, "SC6",""      , PesqPict("SC6","C6_NUM")		, TamSX3("C6_NUM")[1]  			,/*lPixel*/,{|| })
TRCell():New(oSection4, "cEspaco3"	, "SC6",""      , PesqPict("SC5","C5_STATUS")	, TamSX3("C5_STATUS")[1]  		,/*lPixel*/,{|| })         
TRCell():New(oSection4, "cEspaco4"	, "SC6",""      , PesqPict("SC6","C6_CODPROD")	, TamSX3("C6_CODPROD")[1]+19 	,/*lPixel*/,{|| })
TRCell():New(oSection4, "cEspaco5"	, "SC6",""      , PesqPict("SC6","C6_CODUM")   	, TamSX3("C6_CODUM")[1]			,/*lPixel*/,{|| })
TRCell():New(oSection4, "cEspaco6"	, "SC6",""      , PesqPict("SC6","C6_QUANT")  	, TamSX3("C6_QUANT")[1]+2			,/*lPixel*/,{|| })
TRCell():New(oSection4, "nFTotQnt"	, "SC6",""      , PesqPict("SC6","C6_QUANT")  	, TamSX3("C6_QUANT")[1]			,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection4, "nFTotFat"	, "SC6",""      , PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection4, "nFTotSald"	, "SC6",""      , PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection4, "nFTotFalt"	, "SC6",""      , PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection4, "nFTotAFt"	, "SC6",""      , PesqPict("SC6","C6_TOTAL") 	, TamSX3("C6_TOTAL")[1]			,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection4, "nEspaco8"	, "SC5",""      , PesqPict("SC5","C5_VALMERC") 	, TamSX3("C5_VALMERC")[1] ,/*lPixel*/,{|| })
TRCell():New(oSection4, "cEspaco7"	, "SC5",""      , PesqPict("SC5","C5_TRANSP") 	, 20                       		,/*lPixel*/,{|| })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totalizador Empresa          |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection5 := TRSection():New(oReport,STR0006,{"SC6"},,,,,,.T.)//"Empresa"
oSection5:SetTotalInLine(.F.)

TRCell():New(oSection5, "cEspaco1"	, "SC6",""      , PesqPict("SC6","C6_ENTREG")	, TamSX3("C6_ENTREG")[1]  		,/*lPixel*/,{|| })
TRCell():New(oSection5, "cTitulo"	, "SC6",""      , PesqPict("SC5","C5_PESSOA")	, TamSX3("C5_PESSOA")[1]+22		,/*lPixel*/,{|| STR0006 + " - " + cPCodEmp})
TRCell():New(oSection5, "cEspaco2"	, "SC6",""      , PesqPict("SC6","C6_NUM")		, TamSX3("C6_NUM")[1]  			,/*lPixel*/,{|| })
TRCell():New(oSection5, "cEspaco3"	, "SC6",""      , PesqPict("SC5","C5_STATUS")	, TamSX3("C5_STATUS")[1]  		,/*lPixel*/,{|| })         
TRCell():New(oSection5, "cEspaco4"	, "SC6",""      , PesqPict("SC6","C6_CODPROD")	, TamSX3("C6_CODPROD")[1]+19 	,/*lPixel*/,{|| })
TRCell():New(oSection5, "cEspaco5"	, "SC6",""      , PesqPict("SC6","C6_CODUM")   	, TamSX3("C6_CODUM")[1]			,/*lPixel*/,{|| })
TRCell():New(oSection5, "cEspaco6"	, "SC6",""      , PesqPict("SC6","C6_QUANT")  	, TamSX3("C6_QUANT")[1]+2			,/*lPixel*/,{|| })
TRCell():New(oSection5, "nETotQnt"	, "SC6",""      , PesqPict("SC6","C6_QUANT")  	, TamSX3("C6_QUANT")[1]			,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection5, "nETotFat"	, "SC6",""      , PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection5, "nETotSald"	, "SC6",""      , PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection5, "nETotFalt"	, "SC6",""      , PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection5, "nETotAFt"	, "SC6",""      , PesqPict("SC6","C6_TOTAL") 	, TamSX3("C6_TOTAL")[1]			,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection5, "nEspaco8"	, "SC5",""      , PesqPict("SC5","C5_VALMERC") 	, TamSX3("C5_VALMERC")[1] ,/*lPixel*/,{|| })
TRCell():New(oSection5, "cEspaco7"	, "SC5",""      , PesqPict("SC5","C5_TRANSP") 	, 20                       		,/*lPixel*/,{|| })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totalizador Geral            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection6 := TRSection():New(oReport,STR0004,{"SC6"},,,,,,.T.)//"Total Geral"
oSection6:SetTotalInLine(.F.)

TRCell():New(oSection6, "cEspaco1"	, "SC6",""      , PesqPict("SC6","C6_ENTREG")	, TamSX3("C6_ENTREG")[1]  		,/*lPixel*/,{|| })
TRCell():New(oSection6, "cTitulo"	, "SC6",""      , PesqPict("SC5","C5_PESSOA")	, TamSX3("C5_PESSOA")[1]+22		,/*lPixel*/,{|| STR0004 })
TRCell():New(oSection6, "cEspaco"	, "SC6",""      , PesqPict("SC6","C6_NUM")		, TamSX3("C6_NUM")[1]  			,/*lPixel*/,{|| })
TRCell():New(oSection6, "cEspaco2"	, "SC6",""      , PesqPict("SC5","C5_STATUS")	, TamSX3("C5_STATUS")[1]  		,/*lPixel*/,{|| })         
TRCell():New(oSection6, "cEspaco3"	, "SC6",""      , PesqPict("SC6","C6_CODPROD")	, TamSX3("C6_CODPROD")[1]+19 	,/*lPixel*/,{|| })
TRCell():New(oSection6, "cEspaco4"	, "SC6",""      , PesqPict("SC6","C6_CODUM")   	, TamSX3("C6_CODUM")[1]			,/*lPixel*/,{|| })
TRCell():New(oSection6, "cEspaco5"	, "SC6",""      , PesqPict("SC6","C6_QUANT")  	, TamSX3("C6_QUANT")[1]+2			,/*lPixel*/,{|| })
TRCell():New(oSection6, "nGTotQnt"	, "SC6",""      , PesqPict("SC6","C6_QUANT")  	, TamSX3("C6_QUANT")[1]			,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection6, "nGTotFat"	, "SC6",""      , PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection6, "nGTotSald"	, "SC6",""      , PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection6, "nGTotFalt"	, "SC6",""      , PesqPict("SC6","C6_QTDFAT") 	, TamSX3("C6_QTDFAT")[1]		,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection6, "nGTotAFt"	, "SC6",""      , PesqPict("SC6","C6_TOTAL") 	, TamSX3("C6_TOTAL")[1]			,/*lPixel*/,{|| },,,"RIGHT")
TRCell():New(oSection6, "nEspaco8"	, "SC5",""      , PesqPict("SC5","C5_VALMERC") 	, TamSX3("C5_VALMERC")[1] ,/*lPixel*/,{|| })
TRCell():New(oSection6, "cEspaco6"	, "SC5",""      , PesqPict("SC5","C5_TRANSP") 	, 20                       		,/*lPixel*/,{|| })

oReport:Section(1):SetUseQuery(.F.) // Novo compomente tReport para adcionar campos de usuario no relatorio qdo utiliza query    

Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Guilherme Spadaccia    ³ Data ³14.03.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport)
Local oSec1     := oReport:Section(1)
Local oSec2     := oReport:Section(2)
Local oSec3     := oReport:Section(3)
Local oSec4     := oReport:Section(4)
Local oSec5     := oReport:Section(5)
Local oSec6     := oReport:Section(6)
Local cNomeprog	:= "SM4C120"
Local nTGQATU	:= 0
Local nTGQUANT	:= 0
Local nTGQTDFAT	:= 0
Local nTGSalPed	:= 0
Local nTGFalta	:= 0
Local nTGFatura	:= 0
Local cStatus	:= ""
Local nFalta    := 0
Local cFilFilial:= "" // Filtro da filial 
Local cAgrEmp   := "" // Agrupamento da empresa
Local cAgrFil   := "" // Agrupamento da filial
Local cEmpBak   := cEmpAnt
Local cFilBak   := cFilAnt
Local cPedNum   := ""
Local lPendCab  := .F.
Local nEmpPed   := 0 //Quatidade total pedida da empresa
Local nEmpQtd   := 0 //Quantidade total atendidada da empresa 
Local nEmpSal   := 0 //Saldo total da empresa
Local nEmpFat   := 0 //Falta total da empresa
Local nEmpVal   := 0 //A Faturar total da empresa
Local nFilPed   := 0 //Quatidade total pedida da filial
Local nFilQtd   := 0 //Quantidade total atendidada da filial
Local nFilSal 	:= 0 //Saldo total da filial
Local nFilFat   := 0 //Falta total da filial
Local nFilVal   := 0 //A Faturar total da filial
Local nTotMercs := 0
Local nToEMercs := 0
Local nToFMercs := 0
Local cTotContr := ""
Local aAreaXX1  := XX1->( GetArea() )
Local aAreaXX2  := XX2->( GetArea() )

DbSelectArea("SC6")
DbSetOrder(4)
If MV_PAR13 == 1 // NAO 
	SC6->(DbSeek(xFilial("SC6"),.T.))
Else //Considera empresa e filial.
	If SmModCent(mv_par14, "FATURAMENTO")
		SC6->(DbSeek(SubStr(mv_par14,1,2) + "  ",.T.))
	Else
		SC6->(DbSeek(mv_par14,.T.))
	EndIf
EndIf

If mv_par09 == 1
	cStatus := "16" 
ElseIf mv_par09 == 2
	If mv_par16 == 2
		cStatus := "23"
	Else
		cStatus := "236"
	EndIf
EndIf 

If MV_PAR13 == 1 // NAO
	cFilFilial := "SC6->C6_FILIAL == xFilial('SC6')"
Else //SIM
	cFilFilial := SmFiltrFil(MV_PAR14, MV_PAR15, "SC6", , .F.)
EndIf

oSec3:Init()
While SC6->(!Eof()) .And. &cFilFilial

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Data de Entrega  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SC6->C6_ENTREG < mv_par01 .Or. SC6->C6_ENTREG > mv_par02
		SC6->(DbSkip())
		Loop
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Produto          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SC6->C6_CODPROD < mv_par05 .Or. SC6->C6_CODPROD > mv_par06
		SC6->(DbSkip())
		Loop
	EndIf	
	
	If mv_par16 == 1
		If mv_par09 == 1 .And. SC6->C6_QUANT == SC6->C6_QTDFAT
			SC6->(DbSkip())
			Loop
		EndIf	
	
		If mv_par09 == 2 .And. SC6->C6_QUANT <> SC6->C6_QTDFAT
			SC6->(DbSkip())
			Loop
		EndIf
	EndIf

	//Imprime Cabecalho multi-empresa com o nome da empresa e da Filial.
	If MV_PAR13 == 2 // SIM
	 
		If !Empty(cAgrEmp)
			If SC6->(!Eof()) .And. (cAgrEmp <> Left(SC6->C6_FILIAL,2))
				oReport:EndPage()
				oReport:SetStartPage(.T.)
			EndIf
		EndIf
		If cAgrEmp <> Left(SC6->C6_FILIAL,2)
			cAgrEmp   := Left(SC6->C6_FILIAL,2)
			cEmpAnt   := cAgrEmp //Altera empresa corrente
			cAliasEsp := GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
			nEmpPed   := 0
			nEmpQtd   := 0
			nEmpSal   := 0
			nEmpFat   := 0
			nToEMercs := 0
			nEmpVal	  := 0
			cAgrFil	  := ""

			oSec1:Init()
			oSec1:PrintLine()
			oSec1:Finish()
		EndIf
		
		If !Empty(Right(SC6->C6_FILIAL,2))
			If cAgrEmp+cAgrFil <> SC6->C6_FILIAL
				cAgrFil  := Right(SC6->C6_FILIAL,2)
				cFilAnt  := cEmpAnt+cAgrFil //Altera filial corrente
				nFilPed  := 0
				nFilQtd  := 0
				nFilSal  := 0
				nFilFat  := 0
				nFilVal	 := 0
				nToFMercs  := 0
				DbSelectArea("XX2")
				DbSetOrder(1)
				
				oSec2:Init()
				oSec2:PrintLine()
				oSec2:Finish()
			EndIf
			DbSelectArea("SC6")
		EndIf
	EndIf

	DbSelectArea("SC5")
	DbSetOrder(1)
	If SC5->(DbSeek(xFilial("SC5")+SC6->C6_NUM))
		While SC5->(!Eof()) .And. SC5->C5_FILIAL == SC6->C6_FILIAL .And. SC5->C5_NUM == SC6->C6_NUM
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Status     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		If SC5->C5_STATUS == "7" .Or. SC5->C5_STATUS == "8"
				SC5->(DbSkip())
				Loop
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Pessoa     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SC5->C5_PESSOA < mv_par03 .Or. SC5->C5_PESSOA > mv_par04
				SC5->(DbSkip())
				Loop
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Transportadora     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SC5->C5_TRANSP < mv_par07 .Or. SC5->C5_TRANSP > mv_par08
				SC5->(DbSkip())
				Loop
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Filtra Status do Pedido de Venda	   			    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If mv_par09 <> 3 .And. ;
				SC5->(!(C5_STATUS $ cStatus) .Or. GetPendCab(@cPedNum, @lPendCab)) ; //( todos )
				//
				SC5->(DbSkip())
				Loop
			Endif


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Data de Emissao Pedido  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SC5->C5_EMISSAO < mv_par17 .Or. SC5->C5_EMISSAO > mv_par18
				SC5->(DbSkip())
				Loop
			EndIf	
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Vendedor 1 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SC5->C5_VEND1 < mv_par19 .Or. SC5->C5_VEND1 > mv_par20
				SC5->(DbSkip())
				Loop
			EndIf	
            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Filtra por data de emissão do Documento de Saída³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If mv_par10 == 1 // Considera data de emissão do documento de saída no relatório       
				// Se NÃO estiver no intervalo da data emissão
				DbSelectArea("SC9")
				DbSetOrder(2)
				If DbSeek(xFilial("SC9")+SC6->(C6_NUM+C6_ITEM))
					DbSelectArea("SF2")
					DbSetOrder(1)
					If DbSeek(xFilial("SF2")+SC9->(C9_DOC+C9_SERIE))
						If SF2->F2_EMISSAO < MV_PAR11 .Or. SF2->F2_EMISSAO > MV_PAR12
							SC5->(DbSkip())
							Loop
						EndIf
					EndIf
				EndIf
			EndIf

			Do Case
				Case SC5->C5_STATUS = "1"
		     		cST := "PE"
				Case SC5->C5_STATUS = "3"
		     		cST := "FA"
				Case SC5->C5_STATUS = "6"
		     		cST := "PF"
			End Case
			
			nPPosProd := Ascan( aPSalProd, { |x| x[1] == SC6->C6_CODPROD  } )
			If nPPosProd == 0
				nQtdEst := SmSldLot(xFilial("SB2"),SC6->C6_CODPROD ,,,)

            If nQtdEst >= 0
				nFalta := nQtdEst - ( SC6->C6_QUANT - SC6->C6_QTDFAT)
			Else
				nFalta := ( ( nQtdEst * -1 ) + ( SC6->C6_QUANT - SC6->C6_QTDFAT) ) * -1
			EndIf
			If nFalta > 0
				nFalta := 0
			Else 
				nFalta := nFalta * -1
			EndIf
			If SC5->C5_STATUS $ '23'
				nFalta := 0
			EndIf
			Aadd( aPSalProd, { SC6->C6_CODPROD , nQtdEst ,  nFalta } )
			Else
				nQtdEst := aPSalProd[nPPosProd,2]
            If nQtdEst >= 0
				nFalta := nQtdEst - ( SC6->C6_QUANT - SC6->C6_QTDFAT)
			Else
				nFalta := ( ( nQtdEst * -1 ) + ( SC6->C6_QUANT - SC6->C6_QTDFAT) ) * -1
			EndIf
			If nFalta > 0
				nFalta := 0
			Else
				nFalta := nFalta * -1
			EndIf
			If SC5->C5_STATUS $ '23'
				nFalta := 0
			EndIf
			aPSalProd[nPPosProd,3] := nFalta
			EndIf
			If nPPosProd == 0
				nPPosProd := Ascan( aPSalProd, { |x| x[1] == SC6->C6_CODPROD  } )			
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime a linha do Pedido de Venda                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			oSec3:PrintLine()
			
			If !(SC5->C5_STATUS $ '23')
				aPSalProd[nPPosProd,2] -= ( SC6->C6_QUANT - SC6->C6_QTDFAT)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Incrementa totalizadores   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//nTGQATU 	+= SC6->C6_QATU
			nTGQUANT 	+= SC6->C6_QUANT
			nTGQTDFAT 	+= SC6->C6_QTDFAT
			If (cTotContr != SC6->C6_NUM .OR. EMPTY(cTotContr))
				cTotContr := SC6->C6_NUM
				nTotMercs += SC5->C5_VALMERC
			EndIf
			If SC5->C5_STATUS <> '2'
				nTGSalPed 	+= (SC6->C6_QUANT - SC6->C6_QTDFAT)
			EndIf
			nTGFalta    += aPSalProd[nPPosProd,3]
			nTGFatura 	+= IIF(SC5->C5_STATUS $ "23", 0, (SC6->C6_PRCUNI * (SC6->C6_QUANT - SC6->C6_QTDFAT)))
			
  			//Total empresa
			nEmpPed   += SC6->C6_QUANT
			nEmpQtd   += SC6->C6_QTDFAT
			nEmpSal   += (SC6->C6_QUANT - SC6->C6_QTDFAT)
			nEmpFat   += aPSalProd[nPPosProd,3]
			nEmpVal   += IIF(SC5->C5_STATUS $ "23", 0, (SC6->C6_PRCUNI * (SC6->C6_QUANT - SC6->C6_QTDFAT)))
			If (cTotContr != SC6->C6_NUM .OR. EMPTY(cTotContr))
				cTotContr := SC6->C6_NUM
				nToEMercs += SC5->C5_VALMERC
			EndIf		                 
			//Total Filial
			If !Empty(cAgrFil)			
				nFilPed   += SC6->C6_QUANT
				nFilQtd   += SC6->C6_QTDFAT
				nFilSal   += (SC6->C6_QUANT - SC6->C6_QTDFAT)
				nFilFat   += aPSalProd[nPPosProd,3]
				nFilVal   += IIF(SC5->C5_STATUS $ "23", 0, (SC6->C6_PRCUNI * (SC6->C6_QUANT - SC6->C6_QTDFAT)))
				If (cTotContr != SC6->C6_NUM .OR. EMPTY(cTotContr))
					cTotContr := SC6->C6_NUM
					nToFMercs += SC5->C5_VALMERC
				EndIf	
			EndIf
			        
			SC5->(dbSkip())			
			Loop
		EndDo
	EndIf
	SC6->(dbSkip())	
	//Imprime total empresa e total filial, opcao multi-empresa.
	If MV_PAR13 == 2 // SIM
	
		If !Empty(cAgrFil)
			If SC6->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> SC6->C6_FILIAL .And. (!Empty(nFilPed) .Or. !Empty(nFilQtd);
							 .Or. !Empty(nFilSal) .Or. !Empty(nFilFat) .Or. !Empty(nFilVal) .Or. !Empty(nToFMercs) ))
				
				oSec4:Cell("nFTotQnt"):SetValue(nFilPed)
				oSec4:Cell("nFTotFat"):SetValue(nFilQtd)
				oSec4:Cell("nFTotSald"):SetValue(nFilSal)
				oSec4:Cell("nFTotFalt"):SetValue(nFilFat)
				oSec4:Cell("nFTotAFt"):SetValue(nFilVal)
				oSec4:Cell("nEspaco8"):SetValue(nToFMercs)
				
				oSec4:Init()
				If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
					oSec4:lEnabled:=.F.
				EndIf
				oSec4:PrintLine()
				oSec4:Finish()
				
				nFilPed := 0
				nFilQtd := 0 
				nFilSal := 0
				nFilFat := 0
				nFilVal := 0
				nToFMercs := 0
			EndIf
		EndIf
			
		If (!Empty(nEmpPed) .Or. !Empty(nEmpQtd) .Or. !Empty(nEmpSal) .Or. !Empty(nEmpFat) .Or. !Empty(nEmpVal) .Or. !Empty(nToEMercs))
			If SE1->(Eof()) .Or. (cAgrEmp <> Left(SC6->C6_FILIAL,2))
				
				oSec5:Cell("nETotQnt"):SetValue(nEmpPed)
				oSec5:Cell("nETotFat"):SetValue(nEmpQtd)
				oSec5:Cell("nETotSald"):SetValue(nEmpSal)
				oSec5:Cell("nETotFalt"):SetValue(nEmpFat)
				oSec5:Cell("nETotAFt"):SetValue(nEmpVal)
				oSec5:Cell("nEspaco8"):SetValue(nToEMercs)
				
				oSec5:Init()
				If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
					oSec5:lEnabled:=.F.
				EndIf
				oSec5:PrintLine()
				oSec5:Finish()

				nEmpPed := 0
				nEmpQtd := 0 
				nEmpSal := 0
				nEmpFat := 0
				nEmpVal := 0
				nToEMercs := 0
			EndIf
		EndIf	
	EndIf
	Loop
EndDo
oSec3:Finish()

oSec6:Cell("nGTotQnt"):SetValue(nTGQUANT)
oSec6:Cell("nGTotFat"):SetValue(nTGQTDFAT)
oSec6:Cell("nGTotSald"):SetValue(nTGSalPed)
oSec6:Cell("nGTotFalt"):SetValue(nTGFalta)
oSec6:Cell("nGTotAFt"):SetValue(nTGFatura)
oSec6:Cell("nEspaco8"):SetValue(nTotMercs)

oReport:ThinLine()
oSec6:Init()
If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
	oSec6:lEnabled:=.F.
EndIf
oSec6:PrintLine()
oSec6:Finish()
oReport:ThinLine()

// Restaura o cEmpAnt e cFilAnt
cEmpAnt 	:= cEmpBak
cFilAnt 	:= cFilBak
cAliasEsp 	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM4C120R3 ³ Autor ³Wilson Jorge Tedokon   ³ Data ³ 07/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relacao de Pedidos de Venda                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C120                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM4C120R3(cPerg)
Local cTitulo := OemToAnsi(STR0001) //"Relação de Pedidos de Venda"
Local Tamanho := "G"

//SetPrint(<nome do programa>,<titulo>,<pergunta>,<tamanho*>,<impressao sem interface>,<mostrar janela de impressao)
wnRel:= SetPrint("SM4C120",cTitulo,cPerg,Tamanho,.F.,.T.)

SetDefault()

RptStatus({|lEnd| SM4C120Imp(@lEnd,cTitulo,wnRel,Tamanho)},cTitulo)

EndPrint()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM4C120Imp³ Autor ³ Flúvio                ³ Data ³ 09/11/23 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM4C120Imp(ExpL1,ExpC1,ExpC2,ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                ³±±
±±³          ³ ExpC2 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC3 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM4C120Imp(lEnd,cTitulo,wnRel,Tamanho)

ImpPedVen(@lEnd,cTitulo,wnRel,Tamanho)

Return ()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpPedVen³ Autor ³ Flúvio                ³ Data ³ 09/11/23 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime os Pedidos de Venda      		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpPedVen(Void)                               	   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM4C120.PRW                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC Function ImpPedVen(lEnd,cTitulo,wnRel,Tamanho)
Local cCabec	:= " "
Local oSetPrint	:= GetObjPrinter()
Local lOper		:= .T.  
Local nLin		:= 060
Local cNomeprog	:= "SM4C120"
Local nTGQATU	:= 0
Local nTGQUANT	:= 0
Local nTGQTDFAT	:= 0
Local nTGSalPed	:= 0
Local nTGFalta	:= 0
Local nTGFatura	:= 0
Local cStatus	:= ""
Local cSiglaST	:= ""
Local aSalProd  := {}
Local nFalta    := 0
Local cFilFilial:= "" // Filtro da filial 
Local cAgrEmp   := "" // Agrupamento da empresa
Local cAgrFil   := "" // Agrupamento da filial
Local cEmpBak   := cEmpAnt
Local cFilBak   := cFilAnt
Local cPedNum   := ""
Local lPendCab  := .F.
Local nEmpPed   := 0 //Quatidade total pedida da empresa
Local nEmpQtd   := 0 //Quantidade total atendidada da empresa 
Local nEmpSal   := 0 //Saldo total da empresa
Local nEmpFat   := 0 //Falta total da empresa
Local nEmpVal   := 0 //A Faturar total da empresa
Local nFilPed   := 0 //Quatidade total pedida da filial
Local nFilQtd   := 0 //Quantidade total atendidada da filial
Local nFilSal 	:= 0 //Saldo total da filial
Local nFilFat   := 0 //Falta total da filial
Local nFilVal   := 0 //A Faturar total da filial
Local aAreaXX1  := XX1->( GetArea() )
Local aAreaXX2  := XX2->( GetArea() )

cCabec:= OemToAnsi(STR0002) //"D.ENTREGA CLIENTE                      PEDIDO ST PRODUTO                            UND     SALDO ESTOQUE     QTDE PEDIDA    QTDE ATENDIDA     SALDO PEDIDO           FALTA        A FATURAR TRANSPORTADORA"
DbSelectArea("SC6")
DbSetOrder(4)
If MV_PAR13 == 1 // NAO 
	SC6->(DbSeek(xFilial("SC6"),.T.))
Else //Considera empresa e filial.
	If SmModCent(mv_par14, "FATURAMENTO")
		SC6->(DbSeek(SubStr(mv_par14,1,2) + "  ",.T.))
	Else
		SC6->(DbSeek(mv_par14,.T.))
	EndIf
EndIf

SetRegua(RecCount()) // Total de Elementos da regua

oSetPrint:SendPrtInfo()

If mv_par09 == 1
	cStatus := "16" 
ElseIf mv_par09 == 2
	If mv_par16 == 2
		cStatus := "23"
	Else
		cStatus := "236"
	EndIf
EndIf 

If MV_PAR13 == 1 // NAO
	cFilFilial := "SC6->C6_FILIAL == xFilial('SC6')"
Else //SIM
	cFilFilial := SmFiltrFil(MV_PAR14, MV_PAR15, "SC6", , .F.)
EndIf

While SC6->(!Eof()) .And. &cFilFilial

	IncRegua()				// Incrementa a regua

	If lEnd
		@PROW()+1,001 PSAY STR0003 // "CANCELADO PELO OPERADOR"
		loper:= .F.
		Exit
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Data de Entrega  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SC6->C6_ENTREG < mv_par01 .Or. SC6->C6_ENTREG > mv_par02
		SC6->(DbSkip())
		Loop
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Produto          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SC6->C6_CODPROD < mv_par05 .Or. SC6->C6_CODPROD > mv_par06
		SC6->(DbSkip())
		Loop
	EndIf	
	
	If mv_par16 == 1 //Considera pendência por item
		If mv_par09 == 1 .And. SC6->C6_QUANT == SC6->C6_QTDFAT
			SC6->(DbSkip())
			Loop
		EndIf	
	
		If mv_par09 == 2 .And. SC6->C6_QUANT <> SC6->C6_QTDFAT
			SC6->(DbSkip())
			Loop
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e nova pagina                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 56 
		nLin:=Cabec(cTitulo,cCabec,"",cNomeProg,Tamanho)
		nLin++
	EndIf
	//Imprime Cabecalho multi-empresa com o nome da empresa e da Filial.
	If MV_PAR13 == 2 // SIM 
	 
		If !Empty(cAgrEmp)
			If SC6->(!Eof()) .And. (cAgrEmp <> Left(SC6->C6_FILIAL,2))
				nLin:=Cabec(cTitulo,cCabec,"",cNomeProg,Tamanho)
				nLin++
			EndIf
		EndIf
		If cAgrEmp <> Left(SC6->C6_FILIAL,2)
			cAgrEmp   := Left(SC6->C6_FILIAL,2)
			cEmpAnt   := cAgrEmp //Altera empresa corrente
			cAliasEsp := GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First 
			nEmpPed   := 0
			nEmpQtd   := 0
			nEmpSal   := 0
			nEmpFat   := 0
			nEmpVal	  := 0
			cAgrFil	  := ""

			@ nLin,000 PSay STR0007 + cAgrEmp + "-" + Posicione("XX1", 1, Left(SC6->C6_FILIAL,2), "XX1_DESC")
			nLin++
		EndIf
		
		If !Empty(Right(SC6->C6_FILIAL,2))
			If cAgrEmp+cAgrFil <> SC6->C6_FILIAL	
				cAgrFil  := Right(SC6->C6_FILIAL,2)
				cFilAnt  := cEmpAnt+cAgrFil //Altera filial corrente 
				nFilPed  := 0
				nFilQtd  := 0
				nFilSal  := 0
				nFilFat  := 0
				nFilVal	 := 0
				DbSelectArea("XX2")
				DbSetOrder(1)
				
				If DbSeek(SC6->C6_FILIAL)
					@ nLin,004 PSay STR0008 + cAgrFil + "-" + XX2_DSCFIL
				EndIf
				nLin++
			EndIf
			DbSelectArea("SC6")
		EndIf			
	EndIf	

	DbSelectArea("SC5")
	DbSetOrder(1)
	If SC5->(DbSeek(xFilial("SC5")+SC6->C6_NUM))
		While SC5->(!Eof()) .And. SC5->C5_FILIAL == SC6->C6_FILIAL .And. SC5->C5_NUM == SC6->C6_NUM 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Status     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		If SC5->C5_STATUS == "7" .Or. SC5->C5_STATUS == "8"
				SC5->(DbSkip())
				Loop
			EndIf   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Pessoa     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SC5->C5_PESSOA < mv_par03 .Or. SC5->C5_PESSOA > mv_par04
				SC5->(DbSkip())
				Loop
			EndIf   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Transportadora     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SC5->C5_TRANSP < mv_par07 .Or. SC5->C5_TRANSP > mv_par08
				SC5->(DbSkip())
				Loop
			EndIf 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Filtra Status do Pedido de Venda	   			    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If mv_par09 <> 3 .And. ;
				SC5->(!(C5_STATUS $ cStatus) .Or. GetPendCab(@cPedNum, @lPendCab)) ; //( todos )
				//
				SC5->(DbSkip())
				Loop
			Endif			
            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Filtra por data de emissão do Documento de Saída³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If mv_par10 == 1 // Considera data de emissão do documento de saída no relatório       
				// Se NÃO estiver no intervalo da data emissão
				DbSelectArea("SC9")
				DbSetOrder(2) 
				If DbSeek(xFilial("SC9")+SC6->(C6_NUM+C6_ITEM))
					DbSelectArea("SF2")
					DbSetOrder(1)
					If DbSeek(xFilial("SF2")+SC9->(C9_DOC+C9_SERIE))
						If SF2->F2_EMISSAO < MV_PAR11 .Or. SF2->F2_EMISSAO > MV_PAR12
							SC5->(DbSkip())
							Loop
						EndIf
					EndIf
				EndIf
			EndIf

			Do Case
				Case SC5->C5_STATUS = "1"
		     		cSiglaST := "PE"
				Case SC5->C5_STATUS = "3"
		     		cSiglaST := "FA"
				Case SC5->C5_STATUS = "6"
		     		cSiglaST := "PF"
			End Case
			
			nPosProd := Ascan( aSalProd, { |x| x[1] == SC6->C6_CODPROD  } )
			If nPosProd == 0
				nQtdEst := SmSldLot(xFilial("SB2"),SC6->C6_CODPROD ,,,)

            If nQtdEst >= 0
				nFalta := nQtdEst - ( SC6->C6_QUANT - SC6->C6_QTDFAT)
			Else
				nFalta := ( ( nQtdEst * -1 ) + ( SC6->C6_QUANT - SC6->C6_QTDFAT) ) * -1
			EndIf
			If nFalta > 0
				nFalta := 0
			Else 
				nFalta := nFalta * -1
			EndIf
			If SC5->C5_STATUS == '3'
				nFalta := 0
			EndIf
			Aadd( aSalProd, { SC6->C6_CODPROD , nQtdEst ,  nFalta } )
			Else
				nQtdEst := aSalProd[nPosProd,2]
            If nQtdEst >= 0
				nFalta := nQtdEst - ( SC6->C6_QUANT - SC6->C6_QTDFAT)
			Else
				nFalta := ( ( nQtdEst * -1 ) + ( SC6->C6_QUANT - SC6->C6_QTDFAT) ) * -1
			EndIf
			If nFalta > 0
				nFalta := 0
			Else
				nFalta := nFalta * -1
			EndIf
			If SC5->C5_STATUS $ '23'
				nFalta := 0
			EndIf
			aSalProd[nPosProd,3] := nFalta
			EndIf
			If nPosProd == 0
				nPosProd := Ascan( aSalProd, { |x| x[1] == SC6->C6_CODPROD  } )			
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime a linha do Pedido de Venda                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@nLin,000 PSAY SC6->C6_ENTREG
			@nLin,010 PSAY SC5->C5_PESSOA
			@nLin,017 PSAY SubStr(Posicione("SA1",1,SC5->C5_PESSOA,"A1_NOME"),1,20)
			@nLin,039 PSAY SC6->C6_NUM
			@nLin,046 PSAY cSiglaST
			@nLin,049 PSAY SC6->C6_CODPROD
			@nLin,066 PSAY SubStr(SC6->C6_DESCRI,1,17)
			@nLin,085 PSAY SC6->C6_CODUM
			@nLin,089 PSAY aSalProd[nPosProd,2] Picture PesqPict("SC6","C6_QATU")
			@nLin,105 PSAY SC6->C6_QUANT Picture PesqPict("SC6","C6_QUANT")
			@nLin,121 PSAY SC6->C6_QTDFAT Picture PesqPict("SC6","C6_QTDFAT")	
			@nLin,139 PSAY IIF(SC5->C5_STATUS == "2", 0, (SC6->C6_QUANT - SC6->C6_QTDFAT)) Picture PesqPict("SC6","C6_QUANT")
			@nLin,155 PSAY aSalProd[nPosProd,3] Picture PesqPict("SC6","C6_QUANT") 
			@nLin,171 PSAY IIF(SC5->C5_STATUS $ "23", 0, (SC6->C6_PRCUNI * (SC6->C6_QUANT - SC6->C6_QTDFAT))) Picture PesqPict("SC6","C6_TOTAL")
			@nLin,189 PSAY SC5->C5_TRANSP
			@nLin,204 PSAY SubStr(Posicione("SA1",1,SC5->C5_TRANSP,"A1_NOME"),1,16)
			If !(SC5->C5_STATUS $ '23')
				aSalProd[nPosProd,2] -= ( SC6->C6_QUANT - SC6->C6_QTDFAT)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Incrementa totalizadores   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//nTGQATU 	+= SC6->C6_QATU
			nTGQUANT 	+= SC6->C6_QUANT
			nTGQTDFAT 	+= SC6->C6_QTDFAT
			If SC5->C5_STATUS <> "2"
				nTGSalPed 	+= (SC6->C6_QUANT - SC6->C6_QTDFAT)
			EndIf
			nTGFalta    += aSalProd[nPosProd,3]
			nTGFatura 	+= IIF( SC5->C5_STATUS $ "23", 0, (SC6->C6_PRCUNI * (SC6->C6_QUANT - SC6->C6_QTDFAT)))
			
  			//Total empresa
			nEmpPed   += SC6->C6_QUANT
			nEmpQtd   += SC6->C6_QTDFAT
			nEmpSal   += IIF(SC5->C5_STATUS == "2", 0, (SC6->C6_QUANT - SC6->C6_QTDFAT))
			nEmpFat   += aSalProd[nPosProd,3]
			nEmpVal   += IIF(SC5->C5_STATUS $ "23", 0, (SC6->C6_PRCUNI * (SC6->C6_QUANT - SC6->C6_QTDFAT)))
					                 
			//Total Filial
			If !Empty(cAgrFil)			
				nFilPed   += SC6->C6_QUANT
				nFilQtd   += SC6->C6_QTDFAT
				nFilSal   += IIF(SC5->C5_STATUS == "2", 0, (SC6->C6_QUANT - SC6->C6_QTDFAT))
				nFilFat   += aSalProd[nPosProd,3]
				nFilVal   += IIF(SC5->C5_STATUS $ "23", 0, (SC6->C6_PRCUNI * (SC6->C6_QUANT - SC6->C6_QTDFAT)))
			EndIf
			        
			nLin++
			SC5->(dbSkip())			
			Loop
		EndDo
	EndIf
	SC6->(dbSkip())	
	//Imprime total empresa e total filial, opcao multi-empresa.
	If MV_PAR13 == 2 // SIM
	
		If !Empty(cAgrFil)
			If SC6->(Eof()) .Or. ((cAgrEmp+cAgrFil) <> SC6->C6_FILIAL .And. (!Empty(nFilPed) .Or. !Empty(nFilQtd);
							 .Or. !Empty(nFilSal) .Or. !Empty(nFilFat) .Or. !Empty(nFilVal) ))
				@ nLin,004 PSay STR0005 + cAgrFil 	
				@nLin,105 PSAY Val(Right(Str(nFilPed),16)) Picture PesqPict("SC6","C6_QUANT")
				@nLin,121 PSAY Val(Right(Str(nFilQtd),16)) Picture PesqPict("SC6","C6_QTDFAT")	
				@nLin,139 PSAY Val(Right(Str(nFilSal),16)) Picture PesqPict("SC6","C6_QUANT")
				@nLin,155 PSAY Val(Right(Str(nFilFat),16)) Picture PesqPict("SC6","C6_QUANT") 
				@nLin,171 PSAY Val(Right(Str(nFilVal),16)) Picture PesqPict("SC6","C6_TOTAL")
				nLin++
				nLin++
				nFilPed := 0
				nFilQtd := 0 
				nFilSal := 0
				nFilFat := 0
				nFilVal := 0
			EndIf
		EndIf
			
		If (!Empty(nEmpPed) .Or. !Empty(nEmpQtd) .Or. !Empty(nEmpSal) .Or. !Empty(nEmpFat) .Or. !Empty(nEmpVal))
			If SE1->(Eof()) .Or. (cAgrEmp <> Left(SC6->C6_FILIAL,2))
				@ nLin,000 PSay STR0006 + cAgrEmp				
				@nLin,105 PSAY Val(Right(Str(nEmpPed),16)) Picture PesqPict("SC6","C6_QUANT")
				@nLin,121 PSAY Val(Right(Str(nEmpQtd),16)) Picture PesqPict("SC6","C6_QTDFAT")	
				@nLin,139 PSAY Val(Right(Str(nEmpSal),16)) Picture PesqPict("SC6","C6_QUANT")
				@nLin,155 PSAY Val(Right(Str(nEmpFat),16)) Picture PesqPict("SC6","C6_QUANT") 
				@nLin,171 PSAY Val(Right(Str(nEmpVal),16)) Picture PesqPict("SC6","C6_TOTAL")
				nLin++
				nEmpPed := 0
				nEmpQtd := 0 
				nEmpSal := 0
				nEmpFat := 0
				nEmpVal := 0
			EndIf
		EndIf	
	EndIf
	Loop
EndDo

If lOper
	nLin++
	@nLin,000 PSAY __PrtThinLine()
	nLin++
	@nLin,025 PSAY OemToAnsi(STR0004)	//"T O T A L  G E R A L : "
	//@nLin,089 PSAY Val(Right(Str(nTGQATU),16)) Picture PesqPict("SC6","C6_QATU")
	@nLin,105 PSAY Val(Right(Str(nTGQUANT),16)) Picture PesqPict("SC6","C6_QUANT")
	@nLin,121 PSAY Val(Right(Str(nTGQTDFAT),16)) Picture PesqPict("SC6","C6_QTDFAT")	
	@nLin,139 PSAY Val(Right(Str(nTGSalPed),16)) Picture PesqPict("SC6","C6_QUANT")
	@nLin,155 PSAY Val(Right(Str(nTGFalta),16)) Picture PesqPict("SC6","C6_QUANT") 
	@nLin,171 PSAY Val(Right(Str(nTGFatura),16)) Picture PesqPict("SC6","C6_TOTAL")
	
	nLin++
	@nLin,000 PSAY __PrtThinLine()
Endif

// Restaura o cEmpAnt e cFilAnt
cEmpAnt 	:= cEmpBak
cFilAnt 	:= cFilBak
cAliasEsp 	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )
	
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetName   ºAutor  ³Guilherme Spadaccia º Data ³  29/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Atualiza o nome da filial conforme o registro posicionado   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetName(nEmpFil)
Local cRet       := ""
Local cAgrEmp    := ""
Local cAgrFil    := ""
Local aAreaXX1   := XX1->( GetArea() )
Local aAreaXX2   := XX2->( GetArea() )

If nEmpFil == 1
	DbSelectArea("XX1")
	DbSetOrder(1)
	If DbSeek(Left(SE5->E5_FILIAL,2))
		cAgrEmp := Left(SC6->C6_FILIAL,2)
		cRet    := cAgrEmp + "-" + XX1_DESC
	EndIf
Else
	DbSelectArea("XX2")
	DbSetOrder(1)
	If DbSeek(SC6->C6_FILIAL)
		cAgrFil :=  Right(SC6->C6_FILIAL,2)
		cRet    :=  cAgrFil +"-"+XX2_DSCFIL
	EndIf
EndIf

cPCodFil := Right(SC6->C6_FILIAL,2)
cPCodEmp := Left(SC6->C6_FILIAL,2)

RestArea( aAreaXX2 )
RestArea( aAreaXX1 )

Return cRet

/*/{Protheus.doc} GetPendCab
Analisa se o pedido não foi faturado parcialmente de acordo com a regra de pendencia
isto é, se é para olhar para pendencia no cabeçalho ou no item.
Esta validação só é necessária quando o status do pedido é 2 (eliminar resíduo). Caso não seja 2,
a função sempre retornará .F.

@author Paulo Vinicius Santos Barbosa
@since 10/06/2014
@version 1.0
		
@param cPedNum, character, numéro do último pedido validado. Parâmnetro de saída, para evitar checagens desnecessárias
@param lPendCab, boolean, último retorno. Parâmetro de saída, apra evitar checagens desnecessárias

@return boolean, se o pedido não é parcialmente faturado de acordo com a regra de pendencia
/*/
Static Function GetPendCab(cPedNum, lPendCab)

If SC5->C5_STATUS != "2" //Se o Status não for 2, sempre retornará .F., pois não há necessidade de checagem adicional
	lPendCab := .F.
ElseIf Empty(cPedNum) .Or. cPedNum != SC6->C6_NUM //Se o último pedido (cPedNum) estiver em branco ou for igual ao pedido atual, ignorar checagem e manter último resultado 
	If mv_par16 == 1 //Se A checagem de pendência for por item, basta checar se o item atual tem quantidade faturada zero. Neste caso o item não foi parcialmente faturado
		lPendCab := SC6->C6_QTDFAT == 0
	Else //Do contrário, é necessário checar se todos os itens do pedido tem quantidade faturada igual a zero.
		//Se um deles tiver maior que zero, então o pedido foi parcialmente faturado e a função deve retornar .F. 
		lPendCab := !(XSELECT #(.T.) FROM (TAB SC6 ;
										WHERE C6_FILIAL == ?SC6->C6_FILIAL? ;
											.And. C6_NUM == ?SC6->C6_NUM? ;
											.And. C6_QTDFAT > 0 ;
										ORDER 1) ;
						TOP 1)
		cPedNum := SC6->C6_NUM
	EndIf
Endif
Return lPendCab