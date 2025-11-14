#INCLUDE "SM2C060.CH"
#INCLUDE "SDIC.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM2C060  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relacao de Notas Fiscais                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C060                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM2C060()

Local cTitulo := OemToAnsi(STR0001) //"Relacao de Notas Fiscais"
Local cPerg   := "M2C060"
Local Tamanho := "M"
Local aPerg   := {}
Local nTamDoc := FieldDic("F1_DOC",SD_FSIZE,"SF1")
Local cNumDoc := ""

cNumDoc  := Padl(cNumDoc,nTamDoc,"Z")

Aadd(aPerg,{"M2C060","01","Produto de         ?","¨De Producto       ?","From Product       ?","mv_ch1","C",15,0,0,"G"," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{"M2C060","02","Produto ate        ?","¨A  Producto       ?","To Product         ?","mv_ch2","C",15,0,0,"G"," ","mv_par02"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{"M2C060","03","Data Emiss de      ?","¨De Fecha          ?","From Date          ?","mv_ch3","D",8,0,0,"G"," ","mv_par03"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C060","04","Data Emiss ATe     ?","¨A  Fecha          ?","To Date            ?","mv_ch4","D",8,0,0,"G"," ","mv_par04"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C060","05","Lista os Itens     ?","¨Listar los Items  ?","List the items     ?","mv_ch5","N",1,0,1,"C"," ","mv_par05","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C060","06","Fornecedor de      ?","¨De Proveedor      ?","From Supplier      ?","mv_ch6","C",6,0,0,"G"," ","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAE"})
Aadd(aPerg,{"M2C060","07","Fornecedor ate     ?","¨A  Proveedor      ?","To Supplier        ?","mv_ch7","C",6,0,0,"G"," ","mv_par07"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SAE"})
Aadd(aPerg,{"M2C060","08","De  Nota Fiscal    ?","¨De Factura        ?","From Invoice       ?","mv_ch8","C",nTamDoc,0,0,"G"," ","mv_par08"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C060","09","Ate Nota Fiscal    ?","¨A  Factura        ?","To Invoice         ?","mv_ch9","C",nTamDoc,0,0,"G"," ","mv_par09"," "," "," ",cNumDoc," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C060","10","De  Serie          ?","¨De Serie          ?","From Series        ?","mv_chA","C",3,0,0,"G"," ","mv_par10"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C060","11","Ate Serie          ?","¨A  Serie          ?","To Series          ?","mv_chB","C",3,0,0,"G"," ","mv_par11"," "," "," ","ZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C060","12","Do  TES            ?","¨De TES            ?","From TIO           ?","mv_chC","C",3,0,0,"G"," ","mv_par12"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SF4"})
Aadd(aPerg,{"M2C060","13","Ate TES            ?","¨A  TES            ?","To TIO             ?","mv_chD","C",3,0,0,"G"," ","mv_par13"," "," "," ","999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SF4"})
Aadd(aPerg,{"M2C060","14","De Categoria       ?","¿De Categoria      ?","To Category        ?","mv_chE","C",10,0,0,"G"," ","mv_par14"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SED"})
Aadd(aPerg,{"M2C060","15","Até Categoria      ?","¿A  Categoria      ?","From Category      ?","mv_chF","C",10,0,0,"G"," ","mv_par15"," "," "," ","ZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SED"})
Aadd(aPerg,{"M2C060","16","Mostra Devoluçao   ?","¨Mostra Devolucion ?","Show Devolution    ?","mv_chG","N",1,0,1,"C"," ","mv_par16","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
If cPaisLoc != "BRA"
	Aadd(aPerg,{"M2C060","17","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_chH","N",1,0,1,"C"," ","mv_par17","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
	Aadd(aPerg,{"M2C060","18","Outras moedas      ?","Otras monedas      ?","Other currencies   ?","mv_chI","N",1,0,1,"C"," ","mv_par18","Converter","Convertir","Convert"," "," ","Nao Imprimir","No Imprimir","Do Not Print"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
	Aadd(aPerg,{"M2C060","19","Data Digit de      ?","¨De Fecha          ?","From Date          ?","mv_chJ","D",8,0,0,"G"," ","mv_par19"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
	Aadd(aPerg,{"M2C060","20","Data Digit Ate     ?","¨A  Fecha          ?","To Date            ?","mv_chL","D",8,0,0,"G"," ","mv_par20"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Else
	Aadd(aPerg,{"M2C060","17","Data Digit de     ?","¨De Fecha          ?","From Date          ?","mv_chH","D",8,0,0,"G"," ","mv_par17"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
	Aadd(aPerg,{"M2C060","18","Data Digit Ate    ?","¨A  Fecha          ?","To Date            ?","mv_chI","D",8,0,0,"G"," ","mv_par18"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
	Aadd(aPerg,{"M2C060","19","Agrupar por Fornec.?","Agrupar por Fornec.?","Agrupar por Fornec.?","mv_chJ","N",1,0,2,"C"," ","mv_par19","Sim","Si","Yes"," "," ","Nao","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
EndIf
CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01 // Produto de                                       ³
//³ mv_par02 // Produto ate                                      ³
//³ mv_par03 // Data de                                          ³
//³ mv_par04 // Data ate                                         ³
//³ mv_par05 // Lista os itens da nota                           ³
//³ mv_par06 // Fornecedor de                                    ³
//³ mv_par07 // Fornecedor ate                                   ³
//³ mv_par08 // De  Nota                                         ³
//³ mv_par09 // Ate Nota                                         ³
//³ mv_par10 // De  Serie                                        ³
//³ mv_par11 // Ate Serie                                        ³
//³ mv_par12 // Do  Tes                                          ³
//³ mv_par13 // Ate Tes                                          ³
//³ mv_par14 // De Categoria                                     ³
//³ mv_par15 // Ate Categoria                                    ³
//³ mv_par16 // Mostra Devoluçao                                 ³
//³ mv_par17 // Qual moeda                                       ³
//³ mv_par18 // Outras moedas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If FindFunction("TRepInUse") .And. TRepInUse()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressão                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M2C060")
	oReport:PrintDialog()
Else
//SetPrint(<nome do programa>,<titulo>,<pergunta>,<tamanho*>,<impressao sem interface>,<mostrar janela de impressao)
	wnRel:= SetPrint("SM2C060",cTitulo,cPerg,Tamanho,.F.,.T.)
	
		SetDefault()
	
		RptStatus({|lEnd| SM2C060Imp(@lEnd,cTitulo,wnRel,Tamanho)},cTitulo)
	
	EndPrint()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  13/06/12   º±±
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
	Local oSection3
	Local oSection4
	Local oSection5
	Local oSection6

	oReport:= TReport():New("M2C060",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Relacao de Notas Fiscais"

oReport:SetPortrait()      //Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cabecalho da NF Listando Itens|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1 := TRSection():New(oReport,STR0033,{"SD1"},,,,,,.F.)//"Cabecalho da NF Listando Itens"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)

TRCell():New(oSection1,"cNumero"    ,"SD1",Strtran(STR0019,":","")    ,PesqPict("SD1","D1_DOC")     ,9         ,/*lPixel*/,{|| SD1->D1_DOC})
TRCell():New(oSection1,"cSerie"     ,"SD1",STR0061                    ,PesqPict("SD1","D1_SERIE")   ,5         ,/*lPixel*/,{|| SD1->D1_SERIE})
TRCell():New(oSection1,"dEmissao"   ,"SD1",Strtran(STR0020,":","")    ,PesqPict("SD1","D1_EMISSAO") ,10        ,/*lPixel*/,{|| SD1->D1_EMISSAO})
TRCell():New(oSection1,"dDigit"     ,"SD1",Strtran(STR0021,":","")    ,PesqPict("SD1","D1_DTDIGIT") ,10        ,/*lPixel*/,{|| SD1->D1_DTDIGIT})
TRCell():New(oSection1,"cTipo"      ,"SD1",Strtran(STR0022,":","")    ,PesqPict("SD1","D1_TIPO")    ,5         ,/*lPixel*/,{|| SD1->D1_TIPO})
TRCell():New(oSection1,"cPessoa"    ,"SD1",Strtran(STR0023,":","")    ,PesqPict("SD1","D1_PESSOA")  ,8         ,/*lPixel*/,{|| SD1->D1_PESSOA + " -"})
TRCell():New(oSection1,"cNomPes"    ,"SD1",STR0062                    ,PesqPict("SA1","A1_NOME")    ,40        ,/*lPixel*/,{|| Posicione("SA1",1,SD1->D1_PESSOA,"A1_NOME")})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Relação dos Itens            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection2 := TRSection():New(oReport,STR0034,{"SD1"},,,,,,.T.)//"Relação dos Itens"
oSection2:SetTotalInLine(.F.)

TRCell():New(oSection2,"cCodProd"   ,"SD1",STR0035            ,PesqPict("SD1","D1_CODPROD")  ,18        ,/*lPixel*/,{|| SD1->D1_CODPROD})
TRCell():New(oSection2,"cDoescProd" ,"SD1",STR0036            ,PesqPict("SD1","D1_DESCRI")   ,29        ,/*lPixel*/,{|| SD1->D1_DESCRI})
TRCell():New(oSection2,"cCFOP"      ,"SD1",STR0037            ,PesqPict("SD1","D1_CFOP")     ,5         ,/*lPixel*/,{|| SD1->D1_CFOP})
TRCell():New(oSection2,"cTES"       ,"SD1",STR0038            ,PesqPict("SD1","D1_TES")      ,5         ,/*lPixel*/,{|| SD1->D1_TES})
TRCell():New(oSection2,"nICMS"      ,"SD1",STR0039            ,PesqPict("SD1","D1_PICM")     ,5         ,/*lPixel*/,{|| SD1->D1_PICM},"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nIPI"       ,"SD1",STR0040            ,PesqPict("SD1","D1_IPI")      ,5         ,/*lPixel*/,{|| SD1->D1_IPI},"RIGHT",,"RIGHT")
TRCell():New(oSection2,"cArmazem"   ,"SD1",STR0041            ,PesqPict("SD1","D1_LOCAL")    ,5         ,/*lPixel*/,{|| SD1->D1_LOCAL})
TRCell():New(oSection2,"nQuant"     ,"SD1",STR0042            ,PesqPict("SD1","D1_QUANT")    ,14        ,/*lPixel*/,{|| SD1->D1_QUANT},"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nValUnit"   ,"SD1",STR0043            ,PesqPict("SD1","D1_PRCUNI")   ,14        ,/*lPixel*/,{|| SD1->D1_PRCUNI},"RIGHT",,"RIGHT")
TRCell():New(oSection2,"nValTot"    ,"SD1",STR0044            ,PesqPict("SD1","D1_TOTAL")    ,14        ,/*lPixel*/,{|| SD1->D1_TOTAL},"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totais da NF                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection3 := TRSection():New(oReport,STR0045,{"SF1"},,,,,,.F.)//"Totais da NF"
oSection3:SetTotalInLine(.F.)
oSection3:SetLineStyle(.T.)

TRCell():New(oSection3,"cCndPagto"  ,"SF1",STR0046            ,PesqPict("SF1","F1_COND")    ,14        ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection3,"cTotalICM"  ,"SF1",STR0047            ,PesqPict("SF1","F1_VALICM")  ,14        ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection3,"cTotalIPI"  ,"SF1",STR0048            ,PesqPict("SF1","F1_VALIPI")  ,14        ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
oSection3:Cell("cTotalIPI"):SetCellBreak(.T.)
TRCell():New(oSection3,"cTotFrete"  ,"SF1",STR0049            ,PesqPict("SF1","F1_FRETE")   ,14        ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection3,"cTotDesp"   ,"SF1",STR0050            ,PesqPict("SF1","F1_DESPESA") ,14        ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection3,"cTotDesc"   ,"SF1",STR0051            ,PesqPict("SF1","F1_VALDESC") ,14        ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection3,"cTotNota"   ,"SF1",STR0052            ,PesqPict("SF1","F1_VALMERC") ,14        ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cabecalho da NF Sem Listar Itens|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection4 := TRSection():New(oReport,STR0053,{"SD1"},,,,,,.T.)//"Cabecalho da NF Sem Listar Itens"
oSection4:SetTotalInLine(.F.)

TRCell():New(oSection4,"cNumero"    ,"SD1",Strtran(STR0019,":","")    ,PesqPict("SD1","D1_DOC")     ,9         ,/*lPixel*/,{|| SD1->D1_DOC})
TRCell():New(oSection4,"cSerie"     ,"SD1",STR0054                    ,PesqPict("SD1","D1_SERIE")   ,3         ,/*lPixel*/,{|| SD1->D1_SERIE})
TRCell():New(oSection4,"dEmissao"   ,"SD1",STR0055                    ,PesqPict("SD1","D1_EMISSAO") ,12        ,/*lPixel*/,{|| SD1->D1_EMISSAO})
TRCell():New(oSection4,"cCodPes"    ,"SD1",STR0058                    ,PesqPict("SD1","D1_PESSOA")  ,15        ,/*lPixel*/,{|| SD1->D1_PESSOA},,.T.)
TRCell():New(oSection4,"cPessoa"    ,"SD1",STR0060                    ,PesqPict("SD1","D1_PESSOA")  ,50        ,/*lPixel*/,{|| Posicione("SA1",1,SD1->D1_PESSOA,"A1_NOME")},,.T.)
TRCell():New(oSection4,"cCndPagto"  ,"SF1",STR0056                    ,PesqPict("SF1","F1_COND")    ,3         ,/*lPixel*/,{|| SF1->F1_COND })
TRCell():New(oSection4,"cValICMS"   ,"SF1",STR0039                    ,PesqPict("SF1","F1_VALICM")  ,14        ,/*lPixel*/,{|| SF1->F1_VALICM },"RIGHT",,"RIGHT")
TRCell():New(oSection4,"cValIPI"    ,"SF1",STR0040                    ,PesqPict("SF1","F1_VALIPI")  ,15        ,/*lPixel*/,{|| SF1->F1_VALIPI },"RIGHT",,"RIGHT")
TRCell():New(oSection4,"cTotal"     ,"SF1",STR0057                    ,PesqPict("SF1","F1_VALMERC") ,15        ,/*lPixel*/,{|| SF1->F1_VALBRUT},"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Totais Gerais                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection5 := TRSection():New(oReport,STR0059,{"SF1"},,,,,,.F.)//"Totais Gerais"
oSection5:SetTotalInLine(.F.)
oSection5:SetLineStyle(.T.)

TRCell():New(oSection5,"cTitulo"    ,"SF1",STR0059            ,"!@"                         ,14        ,/*lPixel*/,{|| })
TRCell():New(oSection5,"cTotalICM"  ,"SF1",STR0047            ,PesqPict("SF1","F1_VALICM")  ,14        ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection5,"cEspaco1"   ,"SF1",STR0063            ,/*Picture*/                  ,3         ,/*lPixel*/,{||  })
TRCell():New(oSection5,"cTotalIPI"  ,"SF1",STR0048            ,PesqPict("SF1","F1_VALIPI")  ,14        ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection5,"cEspaco2"   ,"SF1",STR0063            ,/*Picture*/                  ,3         ,/*lPixel*/,{||  })
TRCell():New(oSection5,"cTotDesc"   ,"SF1",STR0051            ,PesqPict("SF1","F1_VALDESC") ,14        ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")
TRCell():New(oSection5,"cEspaco3"   ,"SF1",STR0063            ,/*Picture*/                  ,3         ,/*lPixel*/,{||  })
TRCell():New(oSection5,"cTotNota"   ,"SF1",STR0052            ,PesqPict("SF1","F1_VALMERC") ,14        ,/*lPixel*/,{||  },"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fornecedores                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection6 := TRSection():New(oReport,STR0045,{"SD1"},,,,,,.F.)//"Fornecedores"
oSection6:SetTotalInLine(.F.)
oSection6:SetLineStyle(.T.)

TRCell():New(oSection6,"cFornec"  ,"SD1",STR0064           ,"!@"                         ,100       ,/*lPixel*/,{|| SD1->D1_PESSOA + " - " + ALLTRIM(Posicione("SA1",1,SD1->D1_PESSOA,"A1_NOME"))})

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  13/06/12   º±±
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
Local oSec1      := oReport:Section(1) //Cabecalho da NF Listando Itens
Local oSec2      := oReport:Section(2) //Relação dos Itens
Local oSec3      := oReport:Section(3) //Totais da NF
Local oSec4      := oReport:Section(4) //Cabecalho da NF Sem Listar Itens
Local oSec5      := oReport:Section(5) //Totais Gerais
Local oSec6      := oReport:Section(6) //Fornecedores
Local cFilCod    := xFilial("SF1")
Local cFilSD1    := xFilial("SD1")
Local nMoeda     := 1
Local nValMerc   := 0
Local nValIcm    := 0
Local nValIpi    := 0
Local nImpInc	 := 0
Local nImpNoInc  := 0
Local cNotAnt    := ""
Local aInfImps   := {}
Local nI         := 0
Local cQuery     := ""
Local cIndex 	 := CriaTrab("",.F.)
Local nFirst     := 0
Local nTgerIcm   := 0
Local nTgerIpi   := 0
Local nTotGeral  := 0
Local nValDesc   := 0
Local nValFrete  := 0
Local nValDesp   := 0
Local nTotDesco  := 0
Local nTotal     := 0
Local aImpsInc   := {0,0,0}
Local aImpsDisc  := {0,0,0}
Local nTotalNF	 := 0
Local cUltDoc	 := ""
Local cDocAnt    := ""
Local lImprime	 := .T.
Local cKey       := ""
Local cForAnt    := ""

DbSelectArea("SB1")
DbSetOrder(1)

Dbselectarea("SF1")
Dbsetorder(1)
               
DbSelectArea("SF4")
DbSetOrder(1)

DbSelectArea("SD1")
DbSetOrder(1)

If MV_PAR19 == 1
	cKey := "D1_FILIAL+D1_PESSOA+D1_DOC+D1_SERIE+D1_TIPO+D1_ITEM"
Else
	cKey := IndexKey()
EndIf

cQuery 	+= "D1_FILIAL == '"+xFilial("SD1")+"'.And. D1_DOC >= '"+mv_par08+"'.And. D1_DOC <= '"+mv_par09+"'"
cQuery	+= " .And. D1_SERIE>='"+mv_par10+"'.And. D1_SERIE<='"+mv_par11+"'.And."
cQuery 	+= " D1_CODPROD >= '"+mv_par01+"' .And. D1_CODPROD <= '"+mv_par02+"'.And."
cQuery 	+= " DTOS(D1_EMISSAO)>='"+DTOS(mv_par03)+"'.And. DTOS(D1_EMISSAO)<='"+DTOS(mv_par04)+"'"
If cPaisLoc != "BRA"
	cQuery 	+= " .And. DTOS(D1_DTDIGIT)>='"+DTOS(mv_par19)+"'.And. DTOS(D1_DTDIGIT)<='"+DTOS(mv_par20)+"'"
Else
	cQuery 	+= " .And. DTOS(D1_DTDIGIT)>='"+DTOS(mv_par17)+"'.And. DTOS(D1_DTDIGIT)<='"+DTOS(mv_par18)+"'"
EndIf

IndRegua("SD1",cIndex,cKey,,cQuery)
nIndex := RetIndex("SD1")
#IFNDEF TOP
	DbSetIndex(cIndex+OrdBagExt())
#ENDIF
DbSetOrder(nIndex+1)
DbGotop()

If MV_PAR05 == 1
	oSec4:Disable()
	If MV_PAR19 == 1
		oSec1:Cell("cPessoa"):Disable()
		oSec1:Cell("cNomPes"):Disable()
	EndIf
Else
	oSec1:Disable()
	oSec2:Disable()
	oSec3:Disable()
	oSec5:Cell("cTotDesc"):Disable()
	oSec5:Cell("cTotalICM"):SetTitle("")
	oSec5:Cell("cTotalIPI"):SetTitle("")
	oSec5:Cell("cTotNota"):SetTitle("")
	oSec5:Cell("cTitulo"):SetSize(75)
	oSec5:Cell("cEspaco1"):Disable()
	oSec5:Cell("cEspaco2"):Disable()
	oSec5:Cell("cEspaco3"):Disable()
	If MV_PAR19 == 1
		oSec4:Cell("cCodPes"):Disable()
		oSec4:Cell("cPessoa"):Disable()
	EndIf
EndIf

oSec1:Cell("cSerie"):SetTitle("")
oSec1:Cell("cNomPes"):SetTitle("")
oSec5:Cell("cEspaco1"):SetTitle("")
oSec5:Cell("cEspaco2"):SetTitle("")
oSec5:Cell("cEspaco3"):SetTitle("")

While SD1->(!Eof())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Fornecedor                                	         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SD1->D1_PESSOA < mv_par06 .Or. SD1->D1_PESSOA > mv_par07
		SD1->(DbSkip())
		Loop
	Endif

	If MV_PAR19 == 1 .And. cForAnt != SD1->D1_PESSOA
		cForAnt := SD1->D1_PESSOA
		oReport:ThinLine()
		oSec6:Init()
		oSec6:Printline()
		oSec6:Finish()
		oReport:ThinLine()
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Tes                  				 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SD1->D1_TES < mv_par12 .Or. SD1->D1_TES > mv_par13
		SD1->(DbSkip())
		Loop
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se mostra devolucao        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par16 == 2
		SF1->(DbSetOrder(3))
		If SF1->(DbSeek(xFilial("SF1")+SD1->D1_TIPO+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA))
			If SF1->F1_TIPO == "2"  //Devolucao
				SD1->(dbSkip())
				Loop
			EndIf
		EndIf
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se mostra cancelados       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (GetMv("MV_IMPNFC") == "2")
		SF1->(DbSetOrder(3))
		If SF1->(DbSeek(xFilial("SF1")+SD1->D1_TIPO+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA))
			If SF1->F1_STATUS =="2" //Cancelado
				SD1->(dbSkip())
				Loop
			EndIf
		EndIf
	EndIf

	If cPaisLoc != "BRA"
		SF1->(DbSetOrder(3))
		If SF1->(DbSeek(xFilial("SF1")+SD1->D1_TIPO+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA))
			If SF1->F1_TIPO != "1"
				SD1->(dbSkip())
				Loop
			EndIf

			nMoeda := Max(Val(SF1->F1_MOEDA),1)
			If mv_par18 == 2
				If nMoeda != mv_par17
					SD1->(dbSkip())
					Loop
				EndIf
			EndIf
		EndIf
	EndIf

	dDtDig := SD1->D1_DTDIGIT

	nValIpi     := 0
	nValMerc    := 0
	nValDesc    := 0
	nValIcm     := 0
	nValFrete  	:= 0
	nValDesp   	:= 0
	nTotal      := 0

	cDocAnt := SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_PESSOA + SD1->D1_TIPO

	SF1->(DbSetOrder(1))//F1_FILIAL+F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO
	SF1->(DbSeek(xFilial("SF1")+cDocAnt))

	If MV_PAR05 == 1
		oSec2:Init()
	EndIf

	While SD1->(!Eof()) .And. SD1->D1_FILIAL == cFilCod .And. SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO == cDocAnt
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Para impressoes que nao liste os itens verifica se a nota ja ³
	//³ foi impressa para nao haver notas duplicadas                 ³           
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If MV_PAR05 == 2
			If cUltDoc == SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_PESSOA + SD1->D1_TIPO
				cUltDoc  := SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_PESSOA + SD1->D1_TIPO
				lImprime := .F. //nao permite imprimir os dados mas faz os calculos dos totais
			EndIf
		EndIf
	
		If Empty(cUltDoc) .Or. cUltDoc != SD1->D1_DOC
			cUltDoc := SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_PESSOA + SD1->D1_TIPO
		EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a Faixa Do Codigo do Produto               		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD1->D1_CODPROD < mv_par01 .Or. SD1->D1_CODPROD > mv_par02
			SD1->(DbSkip())
			Loop
		Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a Faixa De Data de Emissao                 	     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD1->D1_EMISSAO < mv_par03 .Or. SD1->D1_EMISSAO > mv_par04
			SD1->(DbSkip())
			Loop
		Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a Faixa De Data de Digitacao               	     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD1->D1_DTDIGIT < mv_par17 .Or. SD1->D1_DTDIGIT > mv_par18
			SD1->(DbSkip())
			Loop
		Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Tes                  				 				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD1->D1_TES < mv_par12 .Or. SD1->D1_TES > mv_par13
			SD1->(DbSkip())
			Loop
		EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Código da Categoria  				 				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If SD1->D1_CODCAT < mv_par14 .Or. SD1->D1_CODCAT > mv_par15
			SD1->(DbSkip())
			Loop
		EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se mostra cancelados       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (GetMv("MV_IMPNFC") == "2") .And. (SF1->F1_STATUS =="2")
			SD1->(dbSkip())
			Loop
		EndIf
	
		If cPaisLoc <> "BRA"
			aInfImps := TesImpInf(SD1->D1_TES)
			For nI := 1 To Len(aInfImps)
				cArray := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
				&(cArray)[01] += xMoeda(&("SD1->D1_VALIMP"+aInfImps[nI][5]),Val(SF1->F1_MOEDA),mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
				&(cArray)[02] += xMoeda(&("SD1->D1_VALIMP"+aInfImps[nI][5]),Val(SF1->F1_MOEDA),mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
				&(cArray)[03] += &("SD1->D1_ALQIMP"+aInfImps[nI][5])
			Next nI
		EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e nova pagina                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If MV_PAR05 == 1 .And. lImprime
			If nFirst == 0
				nFirst := 1
				oSec1:Init()
				oSec1:PrintLine()
				oSec1:Finish()
			Endif
		EndIf
	
		If MV_PAR05 == 1
			oSec2:PrintLine()
		EndIf
	
		nValIpi  += SD1->D1_VALIPI
		If cPaisLoc == "BRA"
			nValMerc := nValMerc + SD1->D1_TOTAL + SD1->D1_ICMSRET
		Else
			nValMerc := nValMerc + xMoeda(SD1->D1_TOTAL,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
		EndIf
		nValIcm  += SD1->D1_VALICM
		
		nTgerIcm += SD1->D1_VALICM
		nTgerIpi += SD1->D1_VALIPI
		If cPaisLoc == "BRA"
			nTotGeral := nTotGeral + SD1->D1_TOTAL - SD1->D1_VALDESC + SD1->D1_ICMSRET+SD1->D1_FRETE+SD1->D1_DESPESA
			nValDesc += SD1->D1_VALDESC
			nTotDesco+= SD1->D1_VALDESC
			nTotalNF += SD1->D1_VALBRUT
			nTotal += SD1->D1_VALBRUT
		Else
			nTotGeral := nTotGeral + xMoeda(SD1->D1_TOTAL,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0));
				- xMoeda(SD1->D1_VALDESC,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
			nValDesc += xMoeda(SD1->D1_VALDESC,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
			nTotDesco+= xMoeda(SD1->D1_VALDESC,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
			nTotalNF += xMoeda(SD1->D1_VALBRUT, nMoeda, mv_par17, SF1->F1_EMISSAO,, IIf(SF1->F1_TXMOEDA>0, SF1->F1_TXMOEDA, 0))
			nTotal += xMoeda(SD1->D1_VALBRUT, nMoeda, mv_par17, SF1->F1_EMISSAO,, IIf(SF1->F1_TXMOEDA>0, SF1->F1_TXMOEDA, 0))
		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Soma valor do IPI caso a nota nao seja compl. de IPI    	 ³
	//³ e o TES Calcula IPI nao seja "R"                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF1->F1_TIPO <> "7"
			If SF4->(DbSeek(xFilial("SF4")+SD1->D1_TES))
				nValMerc += SD1->D1_VALIPI
				nTotGeral+= SD1->D1_VALIPI
			EndIf
		EndIf
	
		If MV_PAR05 == 2 .And. lImprime
			oSec4:Init()
			oSec4:PrintLine()
			oSec4:Finish()
		EndIf
		
		SD1->(DbSkip())
		aImpsInc[3] := 0
		aImpsDisc[3]:= 0
	EndDo
	nFirst   := 0

	If (nValIcm + nValMerc + nValIpi + aImpsInc[1] + aImpsDisc[1]) > 0
	        
		SF1->(DbSetOrder(1))
		SF1->(DbSeek(xFilial("SF1")+cDocAnt))
	
		If cPaisLoc == "BRA"
			nValFrete  := SF1->F1_FRETE
			nValDesp   := SF1->F1_DESPESA
		Else
			nValFrete  := xMoeda(SF1->F1_FRETE,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
			nValDesp   := xMoeda(SF1->F1_DESPESA,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
		EndIf
	
		If MV_PAR05 == 1 .And. lImprime
			oSec3:Cell("cCndPagto"):SetValue(SF1->F1_COND)
			oSec3:Cell("cTotalICM"):SetValue(nValIcm)
			oSec3:Cell("cTotalIPI"):SetValue(nValIpi)
			oSec3:Cell("cTotFrete"):SetValue(nValFrete)
			oSec3:Cell("cTotDesp" ):SetValue(nValDesp)
			oSec3:Cell("cTotDesc" ):SetValue(nValDesc)
			oSec3:Cell("cTotNota" ):SetValue(nTotal)
			oSec3:Init()
			oSec3:PrintLine()
			oSec3:Finish()
			oReport:ThinLine()
		EndIf
	
			
	Endif
	aImpsInc[1] := 0
	aImpsDisc[1]:= 0
	lImprime    := .T.
EndDo

If MV_PAR05 == 1
	oSec2:Finish()
EndIf

If (nTgerIcm + nTgerIpi + nTotGeral + aImpsInc[2] + aImpsDisc[2]) > 0

	If MV_PAR05 == 2
		oReport:ThinLine()
		oReport:SkipLine()
	EndIf
	
	oSec5:Cell("cTitulo"):SetTitle(Strtran(STR0006,":",""))
	oSec5:Cell("cTotalICM"):SetValue(nTgerIcm)
	oSec5:Cell("cTotalIPI"):SetValue(nTgerIpi)
	oSec5:Cell("cTotDesc" ):SetValue(nTotDesco)
	oSec5:Cell("cTotNota" ):SetValue(nTotalNF)
	oSec5:Init()
	If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
		oSec5:lEnabled:=.F.
	EndIf
	oSec5:PrintLine()
	oSec5:Finish()

	If MV_PAR05 == 2
		oReport:ThinLine()
		oReport:SkipLine()
	EndIf

Endif

dbSelectArea("SD1")
RetIndex("SD1")

	If File(cIndex+OrdBagExt())
		Ferase(cIndex+OrdBagExt())
	Endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM2C060Imp³ Autor ³ Eduardo de Souza      ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM2C060Imp(ExpL1,ExpC1,ExpC2,ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                ³±±
±±³          ³ ExpC2 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC3 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM2C060Imp(lEnd,cTitulo,wnRel,Tamanho)

	If mv_par05 == 2
		ImpSintet(@lEnd,cTitulo,wnRel,Tamanho)
	Else
		ImpAnalit(@lEnd,cTitulo,wnRel,Tamanho)
	EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpSintet³ Autor ³ Eduardo de Souza      ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime as Notas sem Itens						                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImprSintet(Void)                               	   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C060.PRW                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC Function ImpSintet(lEnd,cTitulo,wnRel,Tamanho)

	Local cCabec1    := " "
Local cCabec2    := " "
Local nLin       := 080
Local cNomeprog  := "SM2C060"
Local nTotGeral  := 0
Local nTotGerIcm := 0
Local nTGerIpi   := 0
Local nValIcm    := 0
Local nValIpi    := 0
Local nValMerc   := 0
Local nImpInc    := 0
Local nImpNoInc  := 0
Local lOper      := .T.
Local nTgerIcm   := 0
Local nMoeda     := 1
Local nValFrete  := 0
Local nValDesp   := 0
Local aInfImps   := {}  //Array com as Informacoes dos Impostos "amarrados" a TES
Local cArray     := " " //Variavel que contera o nome do array a ser utilizado
Local nI		 := 0
Local oSetPrint  := GetObjPrinter()
Local cFilCod    := xFilial("SF1")
Local cFilSD1    := xFilial("SD1")
Local aDescPro   := {}
Local nX
Local nTam       := 0

Private aImposto := {}
Private aImpsInc := {0,0}  //Array dos Impostos Incluidos
Private aImpsDisc:= {0,0}  //Array dos Impostos Discriminidos
//Descricao dos Arrays
//1 - Total do Imposto (por item)
//2 - Total do Imposto (geral)

cCabec1:= OemToAnsi(If(cPaisLoc=="BRA",STR0002,STR0025)) //"NUMERO       SER DATA      FORNECEDOR                                     PGTO              ICM              IPI     TOTAL"
cCabec2:= OemToAnsi(STR0003) //                 EMISSAO  CODIGO RAZAO

// 0        1         2         3         4         5         6         7         8         9        10        11        12        13
//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012//
//NUMERO       SER DATA      FORNECEDOR                                      PGTO             ICM              IPI     TOTAL MERCADORIA
//                 EMISSAO  CODIGO RAZAO

DbSelectArea("SA1")
DbSetOrder(1)
	
DbselectArea("SF4")
DbSetOrder(1)

DbSelectArea("SD1")
DbSetOrder(1)

DbselectArea("SF1")
DbSetOrder(1)
SF1->(DbSeek(xFilial("SF1")+mv_par08,.T.)) // Nota + Serie

SetRegua(RecCount()) // Total de Elementos da regua

oSetPrint:SendPrtInfo()

While SF1->(!Eof()) .And. SF1->F1_FILIAL == cFilCod .And. SF1->F1_DOC <= mv_par09

	IncRegua()				// Incrementa a regua

	If lEnd
		@PROW()+1,001 PSAY STR0004 // "CANCELADO PELO OPERADOR"
		loper:= .F.
		Exit
	Endif

	If SF1->F1_SERIE < mv_par10 .Or. SF1->F1_SERIE > mv_par11
		SF1->(DbSkip())
		Loop
	Endif

	If SF1->F1_PESSOA < mv_par06 .Or. SF1->F1_PESSOA > mv_par07
		SF1->(DbSkip())
		Loop
	EndIf

	If SF1->F1_EMISSAO < mv_par03 .Or. SF1->F1_EMISSAO > mv_par04
		SF1->(DbSkip())
		Loop
	EndIf

	If cPaisLoc != "BRA"
		If SF1->F1_DTDIGIT < mv_par19 .And. SF1->F1_DTDIGIT > mv_par20
			SF1->(DbSkip())
			Loop
		EndIf
	Else
		If  SF1->F1_DTDIGIT < mv_par17 .Or. SF1->F1_DTDIGIT > mv_par18
			SF1->(DbSkip())
			Loop
		EndIf
	EndIf

	If cPaisLoc != "BRA"
		If SF1->F1_TIPO != "1"  //Mostrar somente NFs normais
			SF1->(dbSkip())
			Loop
		EndIf

		nMoeda := Max(Val(SF1->F1_MOEDA),1)
		If mv_par18 == 2
			If nMoeda != mv_par17
				SF1->(dbSkip())
				Loop
			EndIf
		EndIf
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se mostra devolucao        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par16 == 2
		If SF1->F1_TIPO == "2"  //Devolucao
			SF1->(dbSkip())
			Loop
		EndIf
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se mostra cancelados       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (GetMv("MV_IMPNFC") == "2") .And. (SF1->F1_STATUS =="2")
		SF1->(dbSkip())
		Loop
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se e nova pagina           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLin > 56
		nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)
		nlin++
	Endif

	nValMerc := 0
	nValIcm  := 0
	nValIpi  := 0
	nImpInc	:= 0
	nImpNoInc:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incluido para acumular valores considerando parametros  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SD1")
	dbSetOrder(1)

	If SD1->(DbSeek(cFilSD1+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO))
		cNotAnt := SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO
		While SD1->(!Eof()) .And. SD1->D1_FILIAL == cFilSD1 .And. cNotAnt == SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO

			If lEnd
				@PROW()+1,001 PSAY OemToAnsi(STR0004) //"CANCELADO PELO OPERADOR"
				loper:= .F.
				Exit
			Endif
		
			IF SD1->D1_PESSOA < mv_par06 .Or. SD1->D1_PESSOA > mv_par07
				SD1->(DbSkip())
				Loop
			Endif

			If SD1->D1_CODPROD < mv_par01 .Or. SD1->D1_CODPROD > mv_par02
				SD1->(DbSkip())
				Loop
			Endif

			If SD1->D1_EMISSAO < mv_par03 .Or. SD1->D1_EMISSAO > mv_par04
				SD1->(DbSkip())
				Loop
			Endif

			If SD1->D1_TES < mv_par12 .Or. SD1->D1_TES > mv_par13
				SD1->(DbSkip())
				Loop
			EndIf
	    
			If SD1->D1_CODCAT < mv_par14 .Or. SD1->D1_CODCAT > mv_par15
				SD1->(DbSkip())
				Loop
			EndIf
		
			If cPaisLoc == "BRA"
				nValMerc := nValMerc + SD1->D1_TOTAL - SD1->D1_VALDESC + SD1->D1_ICMSRET + SD1->D1_FRETE +  SD1->D1_DESPESA
			Else
				nValMerc := nValMerc + xMoeda(SD1->D1_TOTAL,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0));
					- xMoeda(SD1->D1_VALDESC,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))

				aInfImps := TesImpInf(SD1->D1_TES)
				For nI := 1 To Len(aInfImps)
					cArray := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
					&(cArray)[01] += xMoeda(&("SD1->D1_VALIMP"+aInfImps[nI][5]),Val(SF1->F1_MOEDA),mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
					&(cArray)[02] += xMoeda(&("SD1->D1_VALIMP"+aInfImps[nI][5]),Val(SF1->F1_MOEDA),mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
				Next nI
			EndIf
			nValIcm  += SD1->D1_VALICM
			nValIpi  += SD1->D1_VALIPI
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Soma valor do IPI caso a nota nao seja compl. de IPI    	 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF SF1->F1_TIPO <> "7"
				If SF4->(DbSeek(xFilial("SF4")+SD1->D1_TES))
					nValMerc+= SD1->D1_VALIPI
				EndIf
			EndIf
			dbSelectArea("SD1")
			SD1->(DbSkip())
		End
	EndIf

	If (nValMerc+nValipi+nValicm+nImpInc+nImpNoInc) > 0
		If cPaisLoc == "BRA"
			nValFrete  := SF1->F1_FRETE
			nValDesp   := SF1->F1_DESPESA
		Else
			nValFrete  := xMoeda(SF1->F1_FRETE,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
			nValDesp   := xMoeda(SF1->F1_DESPESA,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime a linha da nota fiscal                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@nLin,000 PSAY SF1->F1_DOC
		@nLin,013 PSAY SF1->F1_SERIE
		@nLin,017 PSAY SF1->F1_EMISSAO
		@nLin,026 PSAY SF1->F1_PESSOA
	
		SA1->(DbSeek(xFilial("SA1")+SF1->F1_PESSOA))
		aDescPro := QuebraTexto(SA1->A1_NOME, 40, Space(1))
		nX := 1
	
		@ nLin,033 PSay aDescPro[nX]

		@nLin,074 PSAY SF1->F1_COND
		If cPaisLoc == "BRA"
			@nLin,077 PSAY Val(Right(Str(nValIcm),16)) Picture pesqpict("SF1","F1_VALICM")
			@nLin,094 PSAY Val(Right(Str(nValIpi),16)) Picture pesqpict("SF1","F1_VALIPI")
		Else
			@nLin,077 PSAY Val(Right(Str(aImpsDisc[1]),16)) Picture pesqpict("SF1","F1_VALIMP1")
			@nLin,094 PSAY Val(Right(Str(aImpsInc[1]),16)) Picture pesqpict("SF1","F1_VALIMP1")
		EndIf
		@nLin,115 PSAY Val(Right(Str(nValMerc),16)) Picture pesqpict("SD1","D1_TOTAL")
		nLin++
		nTgerIcm += nValIcm
		nTgerIpi += nValIpi
		If cPaisLoc == "BRA"
			nTotGeral:= nTotGeral + nValMerc
		Else
			nTotGeral:= nTotGeral + nValMerc
		EndIf

		For nX := 2 To Len (aDescPro)
			If nLin > 56
				nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,Tamanho)
				nlin++
			Endif

			@ nLin,033 PSay aDescPro[nX]
			nLin++
		Next nX
	EndIf

	dbSelectArea("SF1")
	SF1->(DbSkip())
	aImpsDisc[01]:= 0
	aImpsInc[01] := 0
EndDo

If lOper
	nLin++
	@nLin,000 PSAY __PrtThinLine()
	nLin++
	@nLin,025 PSAY OemToAnsi(STR0006)	//"T O T A L  G E R A L : "
	If cPaisLoc == "BRA"
		@nLin,077 PSAY Val(Right(Str(nTgerIcm) ,16)) Picture pesqpict("SF1","F1_VALICM")
		@nLin,094 PSAY Val(Right(Str(nTgerIpi) ,16)) Picture pesqpict("SF1","F1_VALIPI")
	Else
		@nLin,077 PSAY Val(Right(Str(aImpsDisc[2]) ,16)) Picture pesqpict("SF1","F1_VALIMP1")
		@nLin,094 PSAY Val(Right(Str(aImpsInc[2]) ,16)) Picture pesqpict("SF1","F1_VALIMP1")
	EndIf
	@nLin,115 PSAY Val(Right(Str(nTotGeral),16)) Picture pesqpict("SD1","D1_TOTAL" )
		nLin++
		@nLin,000 PSAY __PrtThinLine()
	Endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpAnalit³ Autor ³ Eduardo de Souza      ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime as notas com os itens				  	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpAnalit( Void )                              		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC Function ImpAnalit(lEnd,cTitulo,wnRel,Tamanho)

	Local nFirst      := 0
	Local nTotGeral   := 0
	Local nTotDesco   := 0
	Local nTGerIcm    := 0
	Local nTGerIpi    := 0
	Local cCabec1     := ""
Local cCabec2     := " "
Local cNomeProg   := "SM2C060"
Local nSavOrder   := 0
Local loper		   := .T.
Local nValIpi     := 0
Local nValMerc    := 0
Local nValDesc    := 0
Local nValIcm     := 0
Local cQuery	   := " "
Local cIndex 	   := CriaTrab("",.F.)
Local nIndex	   := 0
Local nLin        := 80
Local nMoeda      := 1
Local nValUnit    := 0
Local nTotal      := 0
Local nValFrete   := 0
Local nValDesp    := 0
Local cDocAnt     := ""
Local aInfImps    := {}  //Array com as Informacoes dos Impostos "amarrados" a TES
Local cArray      := " " //Variavel que contera o nome do array a ser utilizado
Local nI		  := 0
Local oSetPrint   := GetObjPrinter()
Local cFilCod     := xFilial("SD1")

Private aImpostos :={}
Private dDtDig    := CTOD("  /  /  ")
Private aImpsInc := {0,0,0}  //Array dos Impostos Incluidos
Private aImpsDisc:= {0,0,0}  //Array dos Impostos Discriminidos
//Descricao dos Arrays
//1 - Total do Imposto (por item)
//2 - Total do Imposto (geral)
//3 - Aliquota do Imposto

cCabec1     := OemToAnsi(If(cPaisLoc=="BRA",STR0031,STR0032)) //"CODIGO DO MATERIAL   DESCRICAO                     CFO  TES   ICM   IPI  LOCAL        QUANTIDADE      VALOR UNITARIO      VALOR TOTAL"

DbSelectArea("SB1")
DbSetOrder(1)

Dbselectarea("SF1")
Dbsetorder(1)
               
DbSelectArea("SF4")
DbSetOrder(1)

DbSelectArea("SD1")
DbSetOrder(1)

cQuery 	+= "D1_FILIAL == '"+xFilial("SD1")+"'.And. D1_DOC >= '"+mv_par08+"'.And. D1_DOC <= '"+mv_par09+"'"
cQuery	+= " .And. D1_SERIE>='"+mv_par10+"'.And. D1_SERIE<='"+mv_par11+"'.And."
cQuery 	+= " D1_CODPROD >= '"+mv_par01+"' .And. D1_CODPROD <= '"+mv_par02+"'.And."
cQuery 	+= " DTOS(D1_EMISSAO)>='"+DTOS(mv_par03)+"'.And. DTOS(D1_EMISSAO)<='"+DTOS(mv_par04)+"'"
If cPaisLoc != "BRA"
	cQuery 	+= " .And. DTOS(D1_DTDIGIT)>='"+DTOS(mv_par19)+"'.And. DTOS(D1_DTDIGIT)<='"+DTOS(mv_par20)+"'"
Else
	cQuery 	+= " .And. DTOS(D1_DTDIGIT)>='"+DTOS(mv_par17)+"'.And. DTOS(D1_DTDIGIT)<='"+DTOS(mv_par18)+"'"
EndIf

IndRegua("SD1",cIndex,IndexKey(),,cQuery)
nIndex := RetIndex("SD1")
#IFNDEF TOP
	DbSetIndex(cIndex+OrdBagExt())
#ENDIF
DbSetOrder(nIndex+1)
DbGotop()

SetRegua(RecCount())		// Total de Elementos da regua

oSetPrint:SendPrtInfo()

While SD1->(!Eof())
	IncRegua()			// Incrementa a Regua de processamento
	If lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0004) //"CANCELADO PELO OPERADOR"
		loper:= .F.
		Exit
	Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Fornecedor                                	         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SD1->D1_PESSOA < mv_par06 .Or. SD1->D1_PESSOA > mv_par07
		SD1->(DbSkip())
		Loop
	Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Tes                  				 				 		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SD1->D1_TES < mv_par12 .Or. SD1->D1_TES > mv_par13
		SD1->(DbSkip())
		Loop
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se mostra devolucao        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par16 == 2
		SF1->(DbSetOrder(3))
		If SF1->(DbSeek(xFilial("SF1")+SD1->D1_TIPO+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA))
			If SF1->F1_TIPO == "2"  //Devolucao
				SD1->(dbSkip())
				Loop
			EndIf
		EndIf
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se mostra cancelados       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (GetMv("MV_IMPNFC") == "2")
		SF1->(DbSetOrder(3))
		If SF1->(DbSeek(xFilial("SF1")+SD1->D1_TIPO+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA))
			If SF1->F1_STATUS =="2" //Cancelado
				SD1->(dbSkip())
				Loop
			EndIf
		EndIf
	EndIf

	If cPaisLoc != "BRA"
		SF1->(DbSetOrder(3))
		If SF1->(DbSeek(xFilial("SF1")+SD1->D1_TIPO+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA))
			If SF1->F1_TIPO != "1"
				SD1->(dbSkip())
				Loop
			EndIf

			nMoeda := Max(Val(SF1->F1_MOEDA),1)
			If mv_par18 == 2
				If nMoeda != mv_par17
					SD1->(dbSkip())
					Loop
				EndIf
			EndIf
		EndIf
	EndIf

	dDtDig := SD1->D1_DTDIGIT

	nValIpi     := 0
	nValMerc    := 0
	nValDesc    := 0
	nValIcm     := 0
	nValFrete  	:= 0
	nValDesp   	:= 0


	cDocAnt := SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_PESSOA + SD1->D1_TIPO

	While SD1->(!Eof()) .And. SD1->D1_FILIAL == cFilCod .And. SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO == cDocAnt
	
		If lEnd
			@PROW()+1,001 PSAY OemToAnsi(STR0004) //"CANCELADO PELO OPERADOR"
			loper:= .F.
			Exit
		Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a Faixa Do Codigo do Produto               		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD1->D1_CODPROD < mv_par01 .Or. SD1->D1_CODPROD > mv_par02
			SD1->(DbSkip())
			Loop
		Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a Faixa De Data de Emissao                 	     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD1->D1_EMISSAO < mv_par03 .Or. SD1->D1_EMISSAO > mv_par04
			SD1->(DbSkip())
			Loop
		Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a Faixa De Data de Digitacao               	     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD1->D1_DTDIGIT < mv_par17 .Or. SD1->D1_DTDIGIT > mv_par18
			SD1->(DbSkip())
			Loop
		Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Tes                  				 				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SD1->D1_TES < mv_par12 .Or. SD1->D1_TES > mv_par13
			SD1->(DbSkip())
			Loop
		EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Código da Categoria  				 				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If SD1->D1_CODCAT < mv_par14 .Or. SD1->D1_CODCAT > mv_par15
			SD1->(DbSkip())
			Loop
		EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se mostra cancelados       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (GetMv("MV_IMPNFC") == "2") .And. (SF1->F1_STATUS =="2")
			SD1->(dbSkip())
			Loop
		EndIf
	
		If cPaisLoc <> "BRA"
			aInfImps := TesImpInf(SD1->D1_TES)
			For nI := 1 To Len(aInfImps)
				cArray := If(aInfImps[nI][2]=="1","aImpsDisc","aImpsInc")
				&(cArray)[01] += xMoeda(&("SD1->D1_VALIMP"+aInfImps[nI][5]),Val(SF1->F1_MOEDA),mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
				&(cArray)[02] += xMoeda(&("SD1->D1_VALIMP"+aInfImps[nI][5]),Val(SF1->F1_MOEDA),mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
				&(cArray)[03] += &("SD1->D1_ALQIMP"+aInfImps[nI][5])
			Next nI
		EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se e nova pagina                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLin > 56
			nLin:=Cabec(cTitulo,cCabec1,cCabec2,cNomeProg,Tamanho)
			If nFirst != 0
				nLin++
			EndIf
		Endif
	
		If nFirst == 0
			nFirst := 1
			ImprNota(@nLin)
			nLin++
		Endif

		@nLin,000 PSay SD1->D1_CODPROD
	
		If SB1->(DbSeek(xFilial("SB1")+SD1->D1_CODPROD))
			If SD1->D1_DESCRI <> SB1->B1_DESCRI
				@nLin,021 PSAY SubStr(SD1->D1_DESCRI,1,29)
			Else
				@nLin,021 PSAY SubStr(SB1->B1_DESCRI,1,29)
			EndIf
		Endif
	
		If cPaisLoc == "BRA"
			nValUnit  := SD1->D1_PRCUNI
			nTotal    := SD1->D1_TOTAL
		Else
			nValUnit  := xMoeda(SD1->D1_PRCUNI,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
			nTotal    := xMoeda(SD1->D1_TOTAL,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
		EndIf
		@nLin,051 PSAY SD1->D1_CFOP
		@nLin,056 PSAY SD1->D1_TES
		If cPaisLoc == "BRA"
			@nLin,064 PSAY SD1->D1_PICM  Picture PesqPict("SD1","D1_PICM")
			@nLin,069 PSAY SD1->D1_IPI   Picture PesqPict("SD1","D1_IPI")
			@nLin,075 PSAY SD1->D1_LOCAL
		Else
			@nLin,064 PSAY aImpsInc[3]  Picture PesqPict("SD1","D1_ALQIMP1")
			@nLin,069 PSAY aImpsDisc[3] Picture PesqPict("SD1","D1_ALQIMP1")
			@nLin,074 PSAY SD1->D1_LOCAL
		EndIf
		@nLin,077 PSAY SD1->D1_QUANT Picture PesqPict("SD1","D1_QUANT")
		@nLin,094 PSAY nValUnit      Picture Pesqpict("SD1","D1_PRCUNI")
		@nLin,111 PSAY nTotal        Picture Pesqpict("SD1","D1_TOTAL")
		nLin++
	
		nValIpi  += SD1->D1_VALIPI
		If cPaisLoc == "BRA"
			nValMerc := nValMerc + SD1->D1_TOTAL + SD1->D1_ICMSRET
		Else
			nValMerc := nValMerc + xMoeda(SD1->D1_TOTAL,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
		EndIf
		nValIcm  += SD1->D1_VALICM
		
		nTgerIcm += SD1->D1_VALICM
		nTgerIpi += SD1->D1_VALIPI
		If cPaisLoc == "BRA"
			nTotGeral := nTotGeral + SD1->D1_TOTAL - SD1->D1_VALDESC + SD1->D1_ICMSRET+SD1->D1_FRETE+SD1->D1_DESPESA
			nValDesc += SD1->D1_VALDESC
			nTotDesco+= SD1->D1_VALDESC
		Else
			nTotGeral := nTotGeral + xMoeda(SD1->D1_TOTAL,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0));
				- xMoeda(SD1->D1_VALDESC,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
			nValDesc += xMoeda(SD1->D1_VALDESC,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
			nTotDesco+= xMoeda(SD1->D1_VALDESC,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
		EndIf
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Soma valor do IPI caso a nota nao seja compl. de IPI    	 ³
	//³ e o TES Calcula IPI nao seja "R"                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SF1->F1_TIPO <> "7"
			If SF4->(DbSeek(xFilial("SF4")+SD1->D1_TES))
				nValMerc += SD1->D1_VALIPI
				nTotGeral+= SD1->D1_VALIPI
			EndIf
		EndIf
		SD1->(DbSkip())
		aImpsInc[3] := 0
		aImpsDisc[3]:= 0
	EndDo
	nFirst   := 0

	If (nValIcm + nValMerc + nValIpi + aImpsInc[1] + aImpsDisc[1]) > 0
		nLin++
    
		SF1->(DbSetOrder(1))
		SF1->(DbSeek(xFilial("SF1")+cDocAnt))
	
		If cPaisLoc == "BRA"
			nValFrete  := SF1->F1_FRETE
			nValDesp   := SF1->F1_DESPESA
		Else
			nValFrete  := xMoeda(SF1->F1_FRETE,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
			nValDesp   := xMoeda(SF1->F1_DESPESA,nMoeda,mv_par17,SF1->F1_EMISSAO,,IIf(SF1->F1_TXMOEDA>0,SF1->F1_TXMOEDA,0))
		EndIf
	
		@nLin,000 PSAY OemToAnsi(STR0008)+SF1->F1_COND		//"COND. PAGTO : "
		If cPaisLoc == "BRA"
			@nLin,029 PSAY OemToAnsi(STR0009) //"TOTAL ICM :"
			@nLin,040 PSAY Val(Right(Str(nValIcm),16)) Picture PesqPict("SF1","F1_VALICM")
			@nLin,058 PSAY OemToAnsi(STR0010) //"TOTAL IPI :"
			@nLin,072 PSAY nValIpi Picture PesqPict("SF1","F1_VALIPI")
		Else
			@nLin,029 PSAY OemToAnsi(STR0026) //"TOTAL INCL.:"
			@nLin,040 PSAY Val(Right(Str(aImpsInc[1]),16)) Picture PesqPict("SF1","F1_VALIMP1")
			@nLin,058 PSAY OemToAnsi(STR0027) //"TOTAL DISC.:"
			@nLin,072 PSAY aImpsDisc[1] Picture PesqPict("SF1","F1_VALIMP1")
		EndIf
		nLin++
		@nLin,000 PSAY OemToAnsi(STR0011) //"FRETE :"
		@nLin,010 PSAY nValFrete Picture pesqpict("SF1","F1_FRETE")
		@nLin,029 PSAY OemToAnsi(STR0012) //"DESP.:"
		@nLin,040 PSAY nValDesp Picture pesqpict("SF1","F1_DESPESA")
		@nLin,058 PSAY OemToAnsi(STR0013) //"DESC.:"
		@nLin,072 PSAY nValDesc Picture pesqpict("SF1","F1_VALDESC")
		@nLin,096 PSAY OemToAnsi(STR0014) //"TOTAL NOTA   :"
		@nLin,115 PSAY (nValMerc-nValDesc)+nValDesp+nValFrete+aImpsDisc[1] Picture pesqpict("SF1","F1_VALMERC")
	
		nTotGeral := nTotGeral
	
		nLin++
		@nLin,000 PSAY __PrtThinLine()
	Endif
	aImpsInc[1] := 0
	aImpsDisc[1]:= 0
EndDo

If (nTgerIcm + nTgerIpi + nTotGeral + aImpsInc[2] + aImpsDisc[2]) > 0 .and. lOper
	nLin+=2
	@nLin,000 PSAY OemToAnsi(STR0015) //"TOTAL GERAL - "
	If cPaisLoc == "BRA"
		@nLin,027 PSAY OemToAnsi(STR0016) //"ICM :"
		@nLin,036 PSAY Val(Right(Str(nTgerIcm),16)) Picture PesqPict("SF1","F1_VALICM")
		@nLin,054 PSAY OemToAnsi(STR0017) //"IPI :"
		@nLin,063 PSAY nTgerIpi Picture PesqPict("SF1","F1_VALIPI")
	Else
		@nLin,027 PSAY OemToAnsi(STR0028) //"INCL.:"
		@nLin,036 PSAY Val(Right(Str(aImpsInc[2]),16)) Picture PesqPict("SF1","F1_VALIMP1")
		@nLin,054 PSAY OemToAnsi(STR0029) //"DISC.:"
		@nLin,063 PSAY aImpsDisc[2] Picture PesqPict("SF1","F1_VALIMP1")
	EndIf
	@nLin,081 PSAY OemToAnsi(STR0013) //"DESC.:"
	@nLin,087 PSAY nTotDesco Picture pesqpict("SF1","F1_VALDESC")
	@nLin,105 PSAY OemToAnsi(STR0018) //"TOTAL :"
	@nLin,115 PSAY nTotGeral Picture pesqpict("SF1","F1_VALMERC")
Endif

roda()

dbSelectArea("SD1")
RetIndex("SD1")

	If File(cIndex+OrdBagExt())
		Ferase(cIndex+OrdBagExt())
	Endif

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImprNota ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o Corpo da Nota 				  					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImprNota(ExpN1)                  		             	     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Posicao da Linha         		             	     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC Function ImprNota(nLin)

	DbSelectArea("SA1")
DbSetOrder(1)

nLin++
@nLin,000 PSAY OemToAnsi(STR0019)+SD1->D1_DOC+" "+SD1->D1_SERIE //"NUMERO : "
@nLin,026 PSAY OemToAnsi(STR0020)+Dtoc(SD1->D1_EMISSAO) //"EMISSAO:"
@nLin,045 PSAY OemToAnsi(STR0021)+Dtoc(SD1->D1_DTDIGIT) //"DIG.:"
@nLin,061 PSAY OemToAnsi(STR0022)+SD1->D1_TIPO //"TIPO: "
@nLin,068 PSAY OemToAnsi(STR0023)+SD1->D1_PESSOA //" FORNECEDOR : "
SA1->(DbSeek(xFilial("SA1")+SD1->D1_PESSOA))
	@nLin,092 PSAY SubStr(SA1->A1_NOME,1,40)

Return .T.
