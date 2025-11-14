#INCLUDE "SM2C100.CH"
#INCLUDE "PROTHEUS.CH"
                                      
Static nSegundaUnid      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2C100  ³ Autor ³ Daniel A.M.Moreira ³ Data    ³29/10/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao das Cotacoes                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM2C100(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM2C100(cNumCota)

PRIVATE aCadFil := FWFilManut( cFilAnt )

SM2C100R( cNumCota )
                                               
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2C100R3³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 29/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao das Cotacoes                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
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
Function SM2C100R(cNumCota)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel
LOCAL cDesc1:=STR0001	//"Emissao das cotacoes de compras"
LOCAL cDesc2:=""
LOCAL cDesc3:=" "
LOCAL Tamanho:="M"
LOCAL cEndEnt:=""
LOCAL cEndCob:=""
LOCAL aPerg  :={}

PRIVATE titulo:=STR0002	//"Relacao de Cotacoes"
PRIVATE aReturn := { STR0003, 1,STR0004, 2, 2, 1, "",0 }		//"Zebrado"###"Administracao"
PRIVATE nomeprog:="SM2C100R",nLastKey := 0
PRIVATE cString :="SC4"

cPerg  := "M2C100"
wnrel  := "SM2C100R"

Aadd(aPerg,{cPerg,"01","Da Cotacao         ?","¿De Cotizacion        ?","From Quotation     ?","mv_ch1","C",6,0,0,"G"," ","mv_par01"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"02","Ate a Cotacao      ?","¿A  Cotizacion        ?","To Quotation       ?","mv_ch2","C",6,0,0,"G"," ","mv_par02"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"03","Do Fornecedor      ?","¿De Proveedor         ?","From Supplier      ?","mv_ch3","C",6,0,0,"G"," ","mv_par03"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"04","Ate o Fornecedor   ?","¿A Proveedor          ?","To Supplier        ?","mv_ch4","C",6,0,0,"G"," ","mv_par04"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"05","Ate Dt de Validade ?","¿A Fecha Validez      ?","To Date of Validity?","mv_ch5","D",8,0,0,"G"," ","mv_par05"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"06","Endereco Entrega   ?","¿Direccion Entrega    ?","Delivery Address   ?","mv_ch6","C",40,0,0,"G"," ","mv_par06"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"07","Endereco Cobrança  ?","¿Direccion Cobrança   ?","Cobrança Address   ?","mv_ch7","C",40,0,0,"G"," ","mv_par07"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
	
CreateSX1(aPerg)

Pergunte("M2C100",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01	     	  Do Numero                              ³
//³ mv_par02	     	  Ate o Numero 		                     ³
//³ mv_par03	     	  Do Fornecedor                          ³
//³ mv_par04              Ate o Fornecedor            	     	 ³
//³ mv_par05              Ate a data de validade      	   	     ³
//³ mv_par06              Endereco de Entrega ?                  ³
//³ mv_par07              Endereco de Cobrança ?                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M2C100")
	oReport:PrintDialog()
Else
	SetPrint("SM2C100R","Cotação de Compras","M2C100",Tamanho,.F.,.T.)
	
	If nLastKey = 27
		Set Filter To
		Return
	EndIf
	
	SetDefault()
	
	cEndEnt      := mv_par06
	cEndCob      := mv_par07
	
	RptStatus({|lEnd| R150Imp(@lEnd,wnrel,cString,cEndEnt,cEndCob)},Titulo)
	
	EndPrint()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  04/06/12   º±±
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
Local oSection11
Local oSection12
Local oSection13
Local oSection14
Local oSection15
Local oSection16
Local aCadFil    := FWFilManut( cFilAnt )

oReport:= TReport():New("SM2C100",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Emissao das cotacoes de compras"

oReport:SetPortrait()   //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.
oReport:lHeaderVisible := .F.
oReport:lParamPage := .F.
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Titulo da Cotacao de Compra                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0037,{"SC4"},)//"Titulo da Cotacao de Compra"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection1,"cEspaco1"   ,"SC4",STR0066       ,/*Picture*/                    ,54      ,/*lPixel*/,{|| "" })
TRCell():New(oSection1,"cCotacao"   ,"SC4",STR0006       ,PesqPict("SC4","C4_NUMCOT")    ,6       ,/*lPixel*/,{|| SC4->C4_NUMCOT })
TRCell():New(oSection1,"dVencto"    ,"SC4",STR0007       ,PesqPict("SC4","C4_VALIDA")    ,8       ,/*lPixel*/,{|| SC4->C4_VALIDA })
TRCell():New(oSection1,"cPag"       ,"SC4",STR0035       ,/*Piciture*/                   ,4       ,/*lPixel*/,{|| })  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados da Empresa                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection11:= TRSection():New(oSection1,STR0043,{"SC4"},)//"Dados da Empresa"
oSection11:SetTotalInLine(.F.)
oSection11:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection11,"cMsg"       ,"SC4",STR0063                       ,"!@"                           ,150     ,/*lPixel*/,{|| STR0008 + " " + STR0009})
oSection11:Cell("cMsg"):SetCellBreak(.T.)
TRCell():New(oSection11,"cMsg2"      ,"SC4",STR0064                       ,"!@"                           ,50      ,/*lPixel*/,{|| STR0011})
oSection11:Cell("cMsg2"):SetCellBreak(.T.)
TRCell():New(oSection11,"cEspaco1"   ,"SC4",STR0066                       ,/*Picture*/                    ,1       ,/*lPixel*/,{|| "" })
oSection11:Cell("cEspaco1"):SetCellBreak(.T.)
TRCell():New(oSection11,"cEmpresa"   ,"SC4",STR0044                       ,"!@"                           ,80      ,/*lPixel*/,{|| AllTrim(aCadFil[3][1][1]) })
oSection11:Cell("cEmpresa"):SetCellBreak(.T.)
TRCell():New(oSection11,"cEnd"       ,"SC4",STR0040                       ,"!@"                           ,150     ,/*lPixel*/,{|| AllTrim(aCadFil[3][1][3]) + " - " + Alltrim(aCadFil[3][1][9])})
oSection11:Cell("cEnd"):SetCellBreak(.T.)
TRCell():New(oSection11,"cCidade"    ,"SC4",STR0046                       ,"!@"                           ,50      ,/*lPixel*/,{|| AllTrim(aCadFil[3][1][7]) + " / " + AllTrim(aCadFil[3][1][8])})
oSection11:Cell("cCidade"):SetCellBreak(.T.)
TRCell():New(oSection11,"cTel"       ,"SC4",STR0047                       ,"!@"                           ,20      ,/*lPixel*/,{|| AllTrim(aCadFil[3][1][5]) })
TRCell():New(oSection11,"cFax"       ,"SC4",STR0048                       ,"!@"                           ,20      ,/*lPixel*/,{|| AllTrim(aCadFil[3][1][12])})
oSection11:Cell("cFax"):SetCellBreak(.T.)
TRCell():New(oSection11,"cEmail"      ,"SC4",STR0049                      ,"!@"                           ,50      ,/*lPixel*/,{|| AllTrim(POSICIONE("XX2",1,cFilAnt,"XX2_MAIL",.F.)) })
oSection11:Cell("cEmail"):SetCellBreak(.T.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Fornecedor                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection12:= TRSection():New(oSection1,STR0038,{"SC4"},)//"Dados do Fornecedor"
oSection12:SetTotalInLine(.F.)
oSection12:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection12,"cMsg"       ,"SC4",STR0063                  ,"!@"                           ,25      ,/*lPixel*/,{|| STR0005})
oSection12:Cell("cMsg"):SetCellBreak(.T.)
TRCell():New(oSection12,"cEspaco1"   ,"SC4",STR0066                  ,/*Picture*/                    ,1      ,/*lPixel*/,{|| "" })
oSection12:Cell("cEspaco1"):SetCellBreak(.T.)
TRCell():New(oSection12,"cCodFornec" ,"SC4",STR0039                  ,"!@"                           ,6       ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SC4->C4_FORNECE,"A1_PESSOA"))})
TRCell():New(oSection12,"cNomeForne" ,"SC4",STR0067                  ,"!@"                           ,40      ,/*lPixel*/,{|| Substr(Posicione("SA1",1,SC4->C4_FORNECE,"A1_NOME"),1,40)})
oSection12:Cell("cNomeForne"):SetCellBreak(.T.)
TRCell():New(oSection12,"cEnd"       ,"SC4",STR0040                  ,"!@"                           ,50      ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SC4->C4_FORNECE,"A1_END"))})
oSection12:Cell("cEnd"):SetCellBreak(.T.)
TRCell():New(oSection12,"cBairro"    ,"SC4",STR0041                  ,"!@"                           ,30      ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SC4->C4_FORNECE,"A1_BAIRRO"))})
oSection12:Cell("cBairro"):SetCellBreak(.T.)
TRCell():New(oSection12,"cFone"      ,"SC4",STR0042                  ,"!@"                           ,15      ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SC4->C4_FORNECE,"A1_FONE"))})
oSection12:Cell("cFone"):SetCellBreak(.T.)
TRCell():New(oSection12,"cEspaco2"   ,"SC4",STR0066                  ,/*Picture*/                    ,1      ,/*lPixel*/,{|| "" })
oSection12:Cell("cEspaco2"):SetCellBreak(.T.)
TRCell():New(oSection12,"cMsg2"      ,"SC4",STR0064                  ,/*Picture*/                    ,120    ,/*lPixel*/,{|| STR0013 + " " + STR0014 })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Itens                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection13:= TRSection():New(oSection1,STR0050,{"SC4"},)//"Itens"
oSection13:SetTotalInLine(.F.)

TRCell():New(oSection13,"cItem"      ,"SC4",STR0051                       ,PesqPict("SC4","C4_ITEM")      ,4       ,/*lPixel*/,{|| SC4->C4_ITEM   })
TRCell():New(oSection13,"cCodigo"    ,"SC4",STR0052                       ,PesqPict("SC4","C4_PRODUTO")   ,15      ,/*lPixel*/,{|| SC4->C4_PRODUTO})
TRCell():New(oSection13,"cDesc"      ,"SC4",STR0053                       ,PesqPict("SC4","C4_DESCRI")    ,30      ,/*lPixel*/,{|| Posicione("SB1",1,SC4->C4_PRODUTO,"B1_DESCRI")},,.T.)
TRCell():New(oSection13,"nQnt"       ,"SC4",STR0054                       ,PesqPict("SC4","C4_QUANT")     ,14      ,/*lPixel*/,{|| SC4->C4_QUANT  })
TRCell():New(oSection13,"cUni"       ,"SC4",STR0055                       ,PesqPict("SC4","C4_UM")        ,14      ,/*lPixel*/,{|| SC4->C4_UM     })
TRCell():New(oSection13,"nValUnit"   ,"SC4",STR0056                       ,/*Picture*/                    ,14      ,/*lPixel*/,{|| "______________" },"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nValTot"    ,"SC4",STR0057                       ,/*Picture*/                    ,14      ,/*lPixel*/,{|| "______________" },"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nValIpi"    ,"SC4",STR0058                       ,/*Picture*/                    ,5       ,/*lPixel*/,{|| "_____" },"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nValIcm"    ,"SC4",STR0059                       ,/*Picture*/                    ,5       ,/*lPixel*/,{|| "_____" },"RIGHT",,"RIGHT")
TRCell():New(oSection13,"cEntreg"    ,"SC4",STR0060                       ,/*Picture*/                    ,15      ,/*lPixel*/,{|| STR0031 + " " +  Dtoc(SC4->C4_DATPRF)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Observacao                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection14:= TRSection():New(oSection1,Strtran(STR0032,":",""),{"SC4"},)//"Observacao"
oSection14:SetTotalInLine(.F.)
oSection14:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection14,"cObs"       ,"SC4",Strtran(STR0032,":","")       ,PesqPict("SC4","C4_ITEM")      ,100     ,/*lPixel*/,{|| SC4->C4_OBS},,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rodape                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection15:= TRSection():New(oSection1,STR0061,{"SC4"},)//"Rodape"
oSection15:SetTotalInLine(.F.)
oSection15:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection15,"cEntreg"    ,"SC4",Strtran(STR0018,":","")       ,"!@"                           ,100     ,/*lPixel*/,{|| })
oSection15:Cell("cEntreg"):SetCellBreak(.T.)
TRCell():New(oSection15,"cCobr"      ,"SC4",Strtran(STR0022,":","")       ,"!@"                           ,100     ,/*lPixel*/,{|| })
oSection15:Cell("cCobr"):SetCellBreak(.T.)
TRCell():New(oSection15,"cContato"   ,"SC4",Strtran(STR0026,":","")       ,"!@"                           ,100     ,/*lPixel*/,{|| SC4->C4_CONTATO})
oSection15:Cell("cContato"):SetCellBreak(.T.)
TRCell():New(oSection15,"cEspaco1"   ,"SC4",STR0066                       ,/*Picture*/                    ,1       ,/*lPixel*/,{|| "" })
oSection15:Cell("cEspaco1"):SetCellBreak(.T.)
TRCell():New(oSection15,"cSubTot"    ,"SC4",Strtran(STR0019,":","")       ,"!@"                           ,50      ,/*lPixel*/,{|| })
TRCell():New(oSection15,"cCondPag"   ,"SC4",Strtran(STR0020,":","")       ,"!@"                           ,50      ,/*lPixel*/,{|| })
oSection15:Cell("cCondPag"):SetCellBreak(.T.)
TRCell():New(oSection15,"cDesc"      ,"SC4",Strtran(STR0021,":","")       ,"!@"                           ,50      ,/*lPixel*/,{|| })
oSection15:Cell("cDesc"):SetCellBreak(.T.)
TRCell():New(oSection15,"cTotIPIIMC" ,"SC4",Strtran(STR0023,":","")       ,"!@"                           ,50      ,/*lPixel*/,{|| })
oSection15:Cell("cTotIPIIMC"):SetCellBreak(.T.)
TRCell():New(oSection15,"cFrete"     ,"SC4",Strtran(STR0024,":","")       ,"!@"                           ,54      ,/*lPixel*/,{|| })
TRCell():New(oSection15,"cCondReaj"  ,"SC4",Strtran(STR0025,":","")       ,"!@"                           ,50      ,/*lPixel*/,{|| })
oSection15:Cell("cCondReaj"):SetCellBreak(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Total                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection16:= TRSection():New(oSection1,STR0062,{"SC4"},)//"Total"
oSection16:SetTotalInLine(.F.)
oSection16:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection16,"cTotal"     ,"SC4",STR0027 + "........"          ,"!@"                           ,50      ,/*lPixel*/,{|| })
oSection16:Cell("cTotal"):SetCellBreak(.T.)
TRCell():New(oSection16,"cEspaco2"   ,"SC4",STR0066                       ,/*Picture*/                    ,1       ,/*lPixel*/,{|| "" })
oSection16:Cell("cEspaco2"):SetCellBreak(.T.)
TRCell():New(oSection16,"dEmitido"   ,"SC4",Strtran(STR0030,":","")       ,"!@"                           ,50      ,/*lPixel*/,{|| SC4->C4_EMISSAO})

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  04/06/12   º±±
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
Local oSec11     := oReport:Section(1):Section(1)
Local oSec12     := oReport:Section(1):Section(2)
Local oSec13     := oReport:Section(1):Section(3)
Local oSec14     := oReport:Section(1):Section(4)
Local oSec15     := oReport:Section(1):Section(5)
Local oSec16     := oReport:Section(1):Section(6)
Local cEndEnt    := mv_par06
Local cEndCob    := mv_par07
Local nPag       := 1 
Local cNumero    := ""
Local cFornece   := ""
Local nNovo      := 0
Local lPriProd   := .F.

If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
	oSec16:Cell("cTotal"):Hide()
EndIf

oSec1:Cell("cEspaco1"):SetTitle("")
oSec11:Cell("cEspaco1"):SetTitle("")
oSec11:Cell("cMsg"):SetTitle("")
oSec11:Cell("cMsg2"):SetTitle("")
oSec12:Cell("cMsg"):SetTitle("")
oSec12:Cell("cMsg2"):SetTitle("")
oSec12:Cell("cEspaco1"):SetTitle("")
oSec12:Cell("cEspaco2"):SetTitle("")
oSec12:Cell("cNomeForne"):SetTitle("")
oSec15:Cell("cEspaco1"):SetTitle("")
oSec16:Cell("cEspaco2"):SetTitle("")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa Numero da Cotacao                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC4")
dbSetOrder(1)
dbSeek(xFilial("SC4")+mv_par01, .T.)

While xFilial() = C4_FILIAL .And. C4_NUMCOT >= mv_par01 .And. C4_NUMCOT <= mv_par02 .And. !Eof()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Fornecedor                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF C4_FORNECE < mv_par03 .OR. C4_FORNECE > mv_par04
		dbSkip()
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Data de Validade ou se ja tem pedido feito          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF C4_VALIDA > mv_par05 .OR. !Empty(C4_NUMPED)
		dbSkip()
		Loop
	Endif
	
	nPag     := 1 
	lPriProd := .T.
	
	If nNovo > 0
		oReport:EndPage()
		oReport:SetStartPage(.T.)
	EndIf
	
	oSec1:Cell("cPag"):SetValue(nPag)
	oSec1:Init()
	oSec1:PrintLine()
	oSec1:Finish()
	oSec11:Init()
	oSec11:PrintLine()
	oSec11:Finish()
	oReport:ThinLine()
	oSec12:Init()
	oSec12:PrintLine()
	oSec12:Finish()
	
	cNumero  := C4_NUMCOT
	cFornece := C4_FORNECE
	cDtValid := DTOC(SC4->C4_VALIDA) 
	
	nItem    := 0
	
	oSec13:Init()
	While !Eof() .And. C4_NUMCOT == cNumero .And. cFornece == C4_FORNECE
		IF nItem > 40
			oReport:SkipLine(1)
			oReport:ThinLine()
			oReport:SkipLine(1)
			oReport:PrintText(STR0015)
			oReport:SkipLine(1)
			oReport:ThinLine()
			oReport:EndPage()
			oReport:SetStartPage(.T.)
			oReport:ThinLine()
			oReport:SkipLine(1)
			oReport:PrintText(STR0017)
			oReport:SkipLine(1)
			nPag++
			oSec1:Cell("cPag"):SetValue(nPag)
			oSec1:Init()
			oSec1:PrintLine()
			oSec1:Finish()
			oReport:ThinLine()
			nItem := 0
		Endif
		
		nItem+=2 //incrementa dois pois a cada produto impresso pula-se uma linha
		cFilEnt := SC4->C4_FILENT
		
		If lPriProd 
			oSec13:PrintHeader() //imprime o cabeçalho manualmente
			lPriProd := .F.
		EndIf
		
		oReport:SkipLine(1)
		oSec13:lPrintHeader := .F. //não imprime o cabecalho automaticamente
		oSec13:PrintLine()
		
		SC4->( dbSkip() )
	EndDo
	oSec13:Finish()
	
	//Volta para cotacao anterior
	SC4->( dbSkip(-1) )
	
	oReport:SkipLine(40 - nItem)
	oReport:ThinLine()
	
	oSec14:Init()
	oSec14:PrintLine()
	oSec14:Finish()
	oReport:ThinLine()
	
	oSec15:Cell("cEntreg"):SetValue(cEndEnt)
	oSec15:Cell("cCobr"):SetValue(cEndCob)
	oSec15:Init()
	oSec15:PrintLine()
	oSec15:Finish()
	oReport:ThinLine()
	
	oSec16:Init()
	oSec16:PrintLine()
	oSec16:Finish()
	
	//caso haja mais uma cotacao para ser impressa e essa variavel for != de 0 havera uma quebra de pagina
	nNovo++
	
	//Passa para a proxima cotacao
	SC4->( DbSkip() )
EndDo

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R150IMP  ³ Autor ³ Cristina M. Ogura     ³ Data ³ 10.11.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR150                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R150Imp(lEnd,wnrel,cString,cEndEnt,cEndCob)

LOCAL cNumero  := ""
LOCAL cDtValid := ""
LOCAL cFornece := ""
LOCAL cLoja    := ""
LOCAL cDescri  := ""
LOCAL cabec1   := ""
LOCAL cabec2   := ""
LOCAL cabec3   := ""
LOCAL cContato := ""
LOCAL cObs01   := ""
LOCAL cObs02   := ""
LOCAL cObs03   := ""
LOCAL cObs04   := ""
LOCAL cVar     := ""
LOCAL cbCont   := 0
LOCAL nItem    := 0
LOCAL nLinObs  := 0
LOCAL dEmissao
Local nX       := 0
Local nRegistro:= 0
Local lC4FilEn := .F.
Local cFilEnt  := ""
LOCAL cFax
Local oSetPrint:= GetObjPrinter()

limite   := 80
li       := 80
m_pag    := 1
nPag     := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//³ Faz manualmente porque nao chama a funcao Cabec()                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 0,0 PSAY ""//AvalImp(Limite)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa Numero da Cotacao                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC4")
dbSetOrder(1)
Set SoftSeek On
dbSeek(xFilial("SC4")+mv_par01)
Set SoftSeek Off

SetRegua(RecCount())

oSetPrint:SendPrtInfo()

While xFilial() = C4_FILIAL .And. C4_NUMCOT >= mv_par01 .And. C4_NUMCOT <= mv_par02 .And. !Eof()
	
	IncRegua()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Fornecedor                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF C4_FORNECE < mv_par03 .OR. C4_FORNECE > mv_par04
		dbSkip()
		Loop
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica Data de Validade ou se ja tem pedido feito          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF C4_VALIDA > mv_par05 .OR. !Empty(C4_NUMPED)
		dbSkip()
		Loop
	Endif
	
	cContato := SC4->C4_CONTATO
	dEmissao := SC4->C4_EMISSAO
	
	IF li > 58
		nPag ++
		@0 ,  0 PSAY STR0005	//"PREZADOS SENHORES."
		@ 00,70 PSAY STR0006 + SC4->C4_NUMCOT + Space(5) + STR0007 + DTOC(SC4->C4_VALIDA) + Space(6) + STR0035 + STRZERO(nPag,4) 		//"COTACAO N. "###" Vencimento "###"Pagina  "
		dbSelectArea("SA1")
		dbSeek(xFilial("SA1")+SC4->C4_FORNECE)
		@1 ,  0 PSAY SubStr(A1_NOME,1,40)+" ("+A1_PESSOA+")"
		@1 , 58 PSAY "|"
		@2 ,  0 PSAY A1_END
		@2 , 58 PSAY "| " + STR0008	//"Por favor queira referenciar este numero para quaisquer troca de"
		@3 ,  0 PSAY A1_BAIRRO
		@3 , 58 PSAY "| " + STR0009	//"informacoes referentes a esta cotacao."
		@4 ,  0 PSAY STR0010+Substr(SA1->A1_FONE,1,15)		//"Fone: "
		@4 , 58 PSAY "|"+Space(28)+STR0011		//"Atenciosamente."
		@5 , 58 PSAY "| "+ ALLTRIM(ACADFIL[3][1][1])
		
		cEndere	:= ALLTRIM(ACADFIL[3][1][3])+' - '+ALLTRIM(ACADFIL[3][1][9])//MV_PAR06
		cCidEst	:= ALLTRIM(ACADFIL[3][1][7])+' / '+ALLTRIM(ACADFIL[3][1][8])//MV_PAR07
		cFax	:= ACADFIL[3][1][12]//MV_PAR08
		@6 , 58 PSAY "| "+ cEndere
		@7 ,  0 PSAY STR0013	//"Solicitamos de V Sas. cotacao de precos para os produtos"
		@7 , 58 PSAY "| "+ cCidEst
		@8 ,  0 PSAY STR0014	//"discriminados conforme os padroes abaixo estabelecidos:"
		@8 , 58 PSAY "| "+ STR0010 + ACADFIL[3][1][5] +	 "  "+STR0012	 + cFax		//"Fone : " "Fax : "
		@9 , 58 PSAY "| "+ STR0033 + " " + POSICIONE("XX2",1,cFilAnt,"XX2_MAIL",.F.) // "E-mail :"
		@10,  0 PSAY __PrtThinLine()
		@11,  0 PSAY STR0016	//"ITM   N/Vosso Codigo Descricao da Mercadoria        Quantidade UN Valor Unitario      Valor Total IPI  Valor do IPI Pz e Dt Prev Entrg"
		@12,  0 PSAY Replicate("-", 4)
		@12,  5 PSAY Replicate("-",15)
		@12, 21 PSAY Replicate("-",30)
		@12, 52 PSAY Replicate("-",20) 
		@12, 73 PSAY Replicate("-", 2) 
		@12, 76 PSAY Replicate("-",13) 
		@12, 91 PSAY Replicate("-",11) 
		@12,103 PSAY Replicate("-", 7) 
		@12,111 PSAY Replicate("-", 7) 
		@12,119 PSAY Replicate("-",13) 
		li:=12
		dbSelectArea("SC4")
		cNumero  := C4_NUMCOT
		cFornece := C4_FORNECE
		cDtValid := DTOC(SC4->C4_VALIDA) 
	Endif
	
	cObs01   := " "
	cObs02   := " "
	cObs03   := " "
	cObs04   := " "
	nLinObs  := 0
	nItem    := 0
	
	While !Eof() .And. C4_NUMCOT == cNumero .And. cFornece == C4_FORNECE
		IF li > 58
			li ++
			li ++
			nPag ++
			@ li,00 PSAY Replicate("-",limite-Len(STR0015))+STR0015 //" Continua ..."
			@ 00,00 PSAY STR0017+Replicate("-",53)		//"Continuacao ..."
			@ 00,70 PSAY STR0006 + cNumero + STR0007 + cDtValid + Space(13) + STR0035 + STRZERO(nPag,4) 		//"COTACAO N. "###" Vencimento "###"Pagina  "
			li := 1
		Endif
		
		IncRegua()
		
		li++
		nItem++
		@li,  0 PSAY StrZero(nItem,4)
		@li,  5 PSAY C4_PRODUTO
		ImpDescr()
		cFilEnt := SC4->C4_FILENT
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializacao da Observacao da Cotacao                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !EMPTY(SC4->C4_OBS) .And. nLinObs < 5
			nLinObs++
			cVar:="cObs"+StrZero(nLinObs,2)
			Eval(MemVarBlock(cVar),SC4->C4_OBS)
		Endif
		
		dbSelectArea("SC4")
		dbSkip()
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acessar o Endereco para Entrega do Arquivo de Empresa SM0.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lC4FilEnt := .F.
	If SC4->(Eof()) .Or. cFilEnt != SC4->C4_FILENT
		dbSkip(-1)        // Para ter Certeza que nao e Eof() ou trocou a filial
		lC4FilEnt := .T.  // de Entrega
	Endif
	
	//dbSelectArea("SM0")
	//dbSetOrder(1)   && forca o indice na ordem certa
	//nRegistro := Recno()
	//dbSeek(SUBS(cNumEmp,1,2)+SC4->C4_FILENT)
	
	If li > Iif(nLinObs > 0,45,50)
		li ++
		li ++
		nPag ++
		@ li,00 PSAY Replicate("-",limite-Len(STR0015))+STR0015	//" Continua ..."
		@ 00,00 PSAY STR0017+Replicate("-",53)					//" Continuacao ..."
		@ 00,70 PSAY STR0006 + cNumero + STR0007 + cDtValid + Space(13) + STR0035 + STRZERO(nPag,4) 		//"COTACAO N. "###" Vencimento "###"Pagina  "
		li := 1
	Endif
	If lC4FilEnt .and. !SC4->(Eof())
		SC4->(dbSkip())
	Endif
	
	If nLinObs > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializar campos de Observacoes.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(cObs02)
			If Len(cObs01) > 50
				cObs 	:= cObs01
				cObs01:= Substr(cObs,1,50)
				For nX := 2 To 4
					cVar  := "cObs"+StrZero(nX,2)
					&cVar := Substr(cObs,(50*(nX-1))+1,50)
				Next
			EndIf
		Else
			cObs01:= Substr(cObs01,1,IIf(Len(cObs01)<50,Len(cObs01),50))
			cObs02:= Substr(cObs02,1,IIf(Len(cObs02)<50,Len(cObs01),50))
			cObs03:= Substr(cObs03,1,IIf(Len(cObs03)<50,Len(cObs01),50))
			cObs04:= Substr(cObs04,1,IIf(Len(cObs04)<50,Len(cObs01),50))
		EndIf
		
		li:=45
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0032	 //Observacoes :
		@ li,054 PSAY "|"
		li++
		@ li,000 PSAY cObs01
		@ li,054 PSAY "|"
		li++
		@ li,000 PSAY cObs02
		@ li,054 PSAY "|"
		li++
		@ li,000 PSAY cObs03
		@ li,054 PSAY "|"
		li++
		@ li,000 PSAY cObs04
		@ li,054 PSAY "|"		
	Else
		li:=50
	Endif
	
	li++
	@li,  0 PSAY __PrtThinLine()
	li++
	@li,  0 PSAY STR0018			//"Local de Entrega:"
	@li, 47 PSAY "|  "+STR0019		//"Sub Total"
	@li, 97 PSAY "| "+STR0020		//"Condicao de Pagamento"
	li++
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Imprime o End de Entrega do SM0 somente quando cEndEnt  == " "     ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    @li,  0 PSAY cEndEnt        
	@li, 47 PSAY "|  "+STR0021		//"Descontos "
	@li, 97 PSAY "|"

	li++
	@li,  0 PSAY STR0022			//"Local de Pagamento:"       	
	@li, 47 PSAY "|  "+STR0023		//"Total do IPI"
	@li, 97 PSAY "|"
	
	li++
    @li,  0 PSAY cEndCob
	@li, 47 PSAY "|  "+STR0024		//"Frete"
	@li, 97 PSAY "| "+STR0025		//"Condicao de Reajuste"
	
	li++
	@li,  0 PSAY STR0026	 		//"Contato no Fornecedor"
	@li, 47 PSAY "|"+Replicate("-",23)
	@li, 97 PSAY "|"
	
	li++
	@li,  0 PSAY cContato
	@li, 47 PSAY "|  "+STR0027 + Replicate(".",11)   //"TOTAL DO PEDIDO"
	@li, 97 PSAY "|"
	
	li++
	@li,  0 PSAY __PrtThinLine()
	
	li++
	@li,108 PSAY STR0030		//"Emitido em :"
	@li,121 PSAY dEmissao
	
	li++
	@li, 0  PSAY __PrtThinLine()
	
	dbSelectArea("SC4")
	li := 80
	nPag := 0
EndDo

dbSelectArea("SC4")
Set Filter To
dbSetOrder(1)

dbSelectArea("SA5")
dbSetOrder(1)

MS_FLUSH()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ImpValores³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 29.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprimir Valores da Cotacao.	  							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpValores(Void) 		                        		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 					                    					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR150                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpValores()

dbSelectArea("SC4")

If nSegundaUnid == 2 .And. !Empty(SC4->C4_QTSEGUM)
	@li, 52 PSAY  SC4->C4_QTSEGUM Picture "@E 99,999,999,999.99999"
	@li, 73 PSAY  SC4->C4_SEGUM
Else
	@li, 52 PSAY  SC4->C4_QUANT Picture "@E 99,999,999,999.99999"
	@li, 73 PSAY  SC4->C4_UM
Endif

@li,119 PSAY  STR0031	//"dias"
@li,124 PSAY  SC4->C4_DATPRF
li++

dbSelectArea("SC4")
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpDescr ³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 29.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Montagem e Impressao(R3) da descricao do Produto.	 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpDescr(ExpC1,ExpL1)	                     			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = var. para ser atualizada com a descricao do produto³±±
±±³          ³ ExpL1 = Se .T. = chamado do relatorio Release 4			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatR150                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpDescr()

Local nBegin  := 0
Local nLinha  := 0
Local cDescri := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao da descricao do Produto SB1.		         		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB1")
dbSeek(xFilial("SB1")+SC4->C4_PRODUTO)
cDescri := Alltrim(B1_DESCRI)

dbSelectArea("SC4")

nLinha:= MLCount(cDescri,30)
@ li,021 PSAY MemoLine(cDescri,30,1)
ImpValores()
For nBegin := 2 To nLinha
	@ li,021 PSAY Memoline(cDescri,30,nBegin)
    If nBegin == 2
    	@ li,076 PSAY Replicate("-",42)
    EndIf
    li++
Next nBegin

dbSelectArea("SA5")
dbSetOrder(2)
If dbSeek(xFilial("SA5")+SC4->C4_PRODUTO+SC4->C4_FORNECE)
	If !Empty(SA5->A5_CODPRF)
		@li,3 PSAY Alltrim(SA5->A5_CODPRF)
	EndIf
Endif

If nLinha < 2
   	@ li,076 PSAY Replicate("-",42)
EndIf
	
Return Nil