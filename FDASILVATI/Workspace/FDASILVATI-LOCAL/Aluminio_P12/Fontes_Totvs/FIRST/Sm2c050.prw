#INCLUDE "SM2C050.CH" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "ISAMQry.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ SM2C050  ³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Emissao do Pedido de Compras                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function SM2C050(cAlias, nReg)

Local cTitulo := OemToAnsi(STR0001) //"Emissao dos pedidos de compras"
Local cPerg   := "M2C050"
Local Tamanho := "G"
Local lAuto   := (nReg != Nil)
Local aPerg   := {}
Local cExec	  := "U_IMPRPC"
Local nTipo   := GetMv("MV_RELPEDC")

If FindFunction(cExec)
	&cExec.(cAlias, nReg)
	Return
EndIf

Aadd(aPerg,{"M2C050","01","Do Pedido          ?","¨De Pedido         ?","From Order         ?","mv_ch1","C",6,0,0,"G"," ","mv_par01"," "," "," ","000001"," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C050","02","At‚ o Pedido       ?","¨A  Pedido         ?","To Order           ?","mv_ch2","C",6,0,0,"G"," ","mv_par02"," "," "," ","999999"," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C050","03","A partir da Data   ?","¨De Fecha          ?","From Date          ?","mv_ch3","D",8,0,0,"G"," ","mv_par03"," "," "," ","'01/01/02'"," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C050","04","At‚ a Data         ?","¨A  Fecha          ?","To Date            ?","mv_ch4","D",0,0,0,"G"," ","mv_par04"," "," "," ","'31/12/05'"," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C050","05","Numero de Vias     ?","¨Numero de Copias  ?","Number of Copies   ?","mv_ch5","N",2,0,0,"G"," ","mv_par05"," "," "," "," 1"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C050","06","Imprime Pedidos    ?","¨Imprime Pedidos   ?","Print Orders       ?","mv_ch6","N",1,0,4,"C"," ","mv_par06","Pendentes","Pendiente","Pending"," "," ","Atend. Parcial","Atend. Parcial","Attend. Partial"," "," ","Atendido","Atendido","Attended"," "," ","Todos","Todos","All"," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2C050","07","Unidade de Medida  ?","¨Unidade de Medida ?","Unidade de Medida  ?","mv_ch7","N",1,0,1,"C"," ","mv_par07","Primeira","Primeira","Primeira"," "," ","Segunda","Segunda","Segunda"," "," ","","",""," "," ","","",""," "," "," "," "," "," "," "})
If cPaisLoc != "BRA"
   Aadd(aPerg,{"M2C050","08","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch8","N",1,0,1,"C"," ","mv_par08","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
   Aadd(aPerg,{"M2C050","09","Outras moedas      ?","Otras monedas      ?","Other currencies   ?","mv_ch9","N",1,0,1,"C"," ","mv_par09","Converter","Convertir","Convert"," "," ","Nao Imprimir","No Imprimir","Do Not Print"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
EndIf

CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01               Do Pedido                             ³
//³ mv_par02               Ate o Pedido                          ³
//³ mv_par03               A partir da data de emissao           ³
//³ mv_par04               Ate a data de emissao                 ³
//³ mv_par05               Numero de vias                        ³
//³ mv_par06               Pedidos? (Pendente/Parcial/Atendido)  ³
//³ mv_par07               Qual unidade de medida será impressa  ³
//³ mv_par08               Qual moeda                            ³
//³ mv_par09               Outras moedas                         ³
//³ mv_par10               Local de cobranca alternativo         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("M2C050",.F.)

If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	If lAuto
		mv_par01 := (cAlias)->C7_NUMPED             //Do Pedido
		mv_par02 := (cAlias)->C7_NUMPED             //Ate o Pedido
		mv_par03 := (cAlias)->C7_EMISSAO            //A partir da data de emissao
		mv_par04 := (cAlias)->C7_EMISSAO            //Ate a data de emissao
		mv_par05 := 1							            //Numero de vias
		mv_par06 := 4											//Pedidos? (Pendente/Parcial/Atendido)
		If cPaisLoc != "BRA"
			mv_par08 := (cAlias)->C7_MOEDA	            //Qual moeda
			mv_par09 := 1              						//Outras moedas
		Else

		EndIf
	EndIf
ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	If lAuto
		mv_par01 := (cAlias)->C7_NUMPED             //Do Pedido
		mv_par02 := (cAlias)->C7_NUMPED             //Ate o Pedido
		mv_par03 := (cAlias)->C7_EMISSAO            //A partir da data de emissao
		mv_par04 := (cAlias)->C7_EMISSAO            //Ate a data de emissao
		mv_par05 := 1							            //Numero de vias
		mv_par06 := 4											//Pedidos? (Pendente/Parcial/Atendido)

		If cPaisLoc != "BRA"
			mv_par08 := (cAlias)->C7_MOEDA	            //Qual moeda
			mv_par09 := 1              						//Outras moedas
		Else
			mv_par08 := SA1->A1_PESSOA                  //Local de Cobranca alternativo
		EndIf
	EndIf
EndIF

If nTipo == 1 .or. nTipo == 2 .Or. FunName() $ "SM2C050"
	If FindFunction("TRepInUse") .And. TRepInUse()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressão                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nTipo == 1
			oReport:= ReportDef("M2C050")
		Else
			oReport:= RepoPedCom("M2C050")
		EndIf
		oReport:PrintDialog()
	Else
		wnRel:= SetPrint("SM2C050",cTitulo,If(lAuto,Nil,cPerg),Tamanho,.F.,.T.)
	
		SetDefault()
	
		RptStatus({|lEnd| SM2C050PC(@lEnd,cTitulo,wnRel,Tamanho)},cTitulo)
	
		EndPrint()
	EndIf
ElseIf nTipo >= 3
	SM2C053(MV_PAR01,MV_PAR02,MV_PAR03,MV_PAR04, 1)
EndIf

Return .T.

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
Local aInfo := GetCompInf()

oReport:= TReport():New("SM2C050",STR0001,cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)//"Emissao dos Pedidos de Compras"

oReport:SetLandscape()   //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.
oReport:lHeaderVisible := .F.
oReport:lParamPage     := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Titulo do Pedido de Compra                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection1:= TRSection():New(oReport,STR0022,{"SC7"},)//"Titulo do Pedido de Compra"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection1,"cEspaco1"   ,"SC7",STR0062       ,/*Picture*/                    ,54      ,/*lPixel*/,{|| "" })
TRCell():New(oSection1,"cTitulo"    ,"SC7",STR0063       ,"!@"                           ,32      ,/*lPixel*/,{|| STR0013 })
TRCell():New(oSection1,"cNumPed"    ,"SC7",STR0064       ,PesqPict("SC7","C7_NUMPED")    ,6       ,/*lPixel*/,{|| SC7->C7_NUMPED })
TRCell():New(oSection1,"cBarra"     ,"SC7",STR0065       ,/*Piciture*/                   ,1       ,/*lPixel*/,{|| "/" })  
TRCell():New(oSection1,"cPagina"    ,"SC7",STR0066       ,PesqPict("SC7","C7_NUMPED")    ,2       ,/*lPixel*/,{|| })
TRCell():New(oSection1,"cVia"       ,"SC7",STR0067       ,PesqPict("SC7","C7_NUMPED")    ,20      ,/*lPixel*/,{|| STR0014 })
TRCell():New(oSection1,"nPag"       ,"SC7",STR0068       ,"!@"                           ,10      ,/*lPixel*/,{|| STR0068}) //numero de paginas

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cabecalho do Pedido de Compra              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection11:= TRSection():New(oSection1,STR0023,{"SC7"},)//"Cabecalho do Pedido de Compra"
oSection11:SetTotalInLine(.F.)
oSection11:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection11,"cEmpresa"   ,"SC7",STR0029                       ,"!@"                           ,110     ,/*lPixel*/,{|| aInfo[1] })
oSection11:Cell("cEmpresa"):SetCellBreak(.T.)
TRCell():New(oSection11,"cEnd"       ,"SC7",STR0030                       ,"!@"                           ,50      ,/*lPixel*/,{|| AllTrim(aInfo[2])})
oSection11:Cell("cEnd"):SetCellBreak(.T.)
TRCell():New(oSection11,"cCep"       ,"SC7",Strtran(STR0004,":","")       ,"!@"                           ,9       ,/*lPixel*/,{|| AllTrim(aInfo[3]) + " - " + aInfo[4]})
oSection11:Cell("cCep"):SetCellBreak(.T.)
TRCell():New(oSection11,"cTel"       ,"SC7",Strtran(STR0016,":","")       ,"!@"                           ,20      ,/*lPixel*/,{|| aInfo[5]})
TRCell():New(oSection11,"cFax"       ,"SC7",Strtran(STR0017,":","")       ,"!@"                           ,20      ,/*lPixel*/,{|| aInfo[6]})
oSection11:Cell("cFax"):SetCellBreak(.T.)
TRCell():New(oSection11,"cCNPJ"      ,"SC7",Strtran(STR0018,":","")       ,"!@"                           ,20      ,/*lPixel*/,{|| aInfo[7]})
oSection11:Cell("cFax"):SetCellBreak(.T.)
TRCell():New(oSection11,"cIE"        ,"SC7",Strtran(STR0015,":","")       ,"!@"                           ,20      ,/*lPixel*/,{|| aInfo[8]})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados do Fornecedor                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection12:= TRSection():New(oSection1,STR0024,{"SC7"},)//"Dados do Fornecedor"
oSection12:SetTotalInLine(.F.)
oSection12:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection12,"cFornec"    ,"SA1",STR0025                  ,"!@"                           ,110     ,/*lPixel*/,{|| Alltrim(SC7->C7_PESSOA) + " - " + Posicione("SA1",1,SC7->C7_PESSOA,"A1_NOME")})
oSection12:Cell("cFornec"):SetCellBreak(.T.)
TRCell():New(oSection12,"cCNPJ"      ,"SA1",Strtran(STR0018,":","")  ,"!@"                           ,55      ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SC7->C7_PESSOA,"A1_CGC"))})
TRCell():New(oSection12,"cIE"        ,"SA1",Strtran(STR0015,":","")  ,"!@"                           ,20      ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SC7->C7_PESSOA,"A1_INSCR"))})
oSection12:Cell("cIE"):SetCellBreak(.T.)
TRCell():New(oSection12,"cEnd"       ,"SA1",STR0026                  ,"!@"                           ,50      ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SC7->C7_PESSOA,"A1_END")) + " - " + Alltrim(Posicione("SA1",1,SC7->C7_PESSOA,"A1_BAIRRO"))})
oSection12:Cell("cEnd"):SetCellBreak(.T.)
TRCell():New(oSection12,"cMun"       ,"SA1",STR0027                  ,"!@"                           ,50      ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SC7->C7_PESSOA,"A1_MUN"))})
TRCell():New(oSection12,"cCEP"       ,"SA1",STR0028                  ,PesqPict("SA1","A1_CEP")       ,9       ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SC7->C7_PESSOA,"A1_CEP"))})
oSection12:Cell("cCEP"):SetCellBreak(.T.)
TRCell():New(oSection12,"cTel"       ,"SA1",Strtran(STR0016,":","")  ,"!@"                           ,15      ,/*lPixel*/,{|| Alltrim(Posicione("SA1",1,SC7->C7_PESSOA,"A1_FONE"))})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Itens do Pedido                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection13:= TRSection():New(oSection1,STR0031,{"SC8"},)//"Itens do Pedido"
oSection13:SetTotalInLine(.F.)

TRCell():New(oSection13,"cItem"      ,"SC8",STR0032                ,PesqPict("SC8","C8_ITEM")      ,2       ,/*lPixel*/,{|| SC8->C8_ITEM})
TRCell():New(oSection13,"cCodProd"   ,"SC8",STR0033                ,PesqPict("SC8","C8_CODPROD")   ,15      ,/*lPixel*/,{|| SC8->C8_CODPROD})
TRCell():New(oSection13,"cDescProd"  ,"SC8",STR0034                ,PesqPict("SC8","C8_DESCRI")    ,29      ,/*lPixel*/,{|| SC8->C8_DESCRI},,.T.)
TRCell():New(oSection13,"cUni"       ,"SC8",STR0035                ,PesqPict("SC8","C8_CODUM")     ,2       ,/*lPixel*/,{|| SC8->C8_CODUM})
TRCell():New(oSection13,"nQuant"     ,"SC8",STR0036                ,PesqPict("SC8","C8_QUANT")     ,14      ,/*lPixel*/,{|| SC8->C8_QUANT},"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nValUnit"   ,"SC8",STR0037                ,PesqPict("SC8","C8_PRCUNI")    ,14      ,/*lPixel*/,{|| SC8->C8_PRCUNI},"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nValTot"    ,"SC8",STR0038                ,PesqPict("SC8","C8_TOTAL")     ,14      ,/*lPixel*/,{|| SC8->C8_TOTAL},"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nDesc"      ,"SC8",STR0039                ,PesqPict("SC8","C8_VALDESC")   ,12      ,/*lPixel*/,{|| SC8->C8_VALDESC},"RIGHT",,"RIGHT")
TRCell():New(oSection13,"dEntreg"    ,"SC8",STR0040                ,PesqPict("SC8","C8_DATPRF")    ,8       ,/*lPixel*/,{|| SC8->C8_DATPRF})
TRCell():New(oSection13,"cSolCom"    ,"SC8",STR0041                ,PesqPict("SC8","C8_NUMSC")     ,6       ,/*lPixel*/,{|| SC8->C8_NUMSC})
TRCell():New(oSection13,"nPICM"      ,"SC8",STR0042                ,PesqPict("SC8","C8_PICM")      ,5       ,/*lPixel*/,{|| SC8->C8_PICM},"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nValICM"    ,"SC8",STR0043                ,PesqPict("SC8","C8_VALICM")    ,14      ,/*lPixel*/,{|| SC8->C8_VALICM},"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nIPI"       ,"SC8",STR0044                ,PesqPict("SC8","C8_IPI")       ,5       ,/*lPixel*/,{|| SC8->C8_IPI},"RIGHT",,"RIGHT")
TRCell():New(oSection13,"nValIPI"    ,"SC8",STR0045                ,PesqPict("SC8","C8_VALIPI")    ,14      ,/*lPixel*/,{|| SC8->C8_VALIPI},"RIGHT",,"RIGHT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Endereço Alternativo                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection14:= TRSection():New(oSection1,STR0046,{"SC7"},)//"Endereço Alternativo"
oSection14:SetTotalInLine(.F.)
oSection14:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection14,"cLocEnt"     ,"SA1",STR0047                ,PesqPict("SA1","A1_NOME")      ,100     ,/*lPixel*/,{||  })
oSection14:Cell("cLocEnt"):SetCellBreak(.T.)
TRCell():New(oSection14,"cEndE"       ,"SA2",STR0026                ,PesqPict("SA2","A2_END")       ,100     ,/*lPixel*/,{||  })
oSection14:Cell("cEndE"):SetCellBreak(.T.)
TRCell():New(oSection14,"cCEPE"       ,"SA2",Strtran(STR0004,":",""),"@R 99999-999"                 ,12      ,/*lPixel*/,{||  }) 
TRCell():New(oSection14,"cTelE"       ,"SA2",Strtran(STR0016,":",""),PesqPict("SA2","A2_FONE")      ,15      ,/*lPixel*/,{||  })
oSection14:Cell("cTelE"):SetCellBreak(.T.)
TRCell():New(oSection14,"cCNPJE"      ,"SA2",Strtran(STR0018,":",""),PesqPict("SA1","A1_CGC")       ,18      ,/*lPixel*/,{||  })
TRCell():New(oSection14,"cIEE"        ,"SA2",Strtran(STR0015,":",""),PesqPict("SA1","A1_INSCR")     ,18      ,/*lPixel*/,{||  })
oSection14:Cell("cIEE"):SetCellBreak(.T.)
TRCell():New(oSection14,"cEspaco1"    ,"SC7",STR0062                ,/*Picture*/                    ,25      ,/*lPixel*/,{|| ""})
oSection14:Cell("cEspaco1"):SetCellBreak(.T.)

TRCell():New(oSection14,"cLocCob"     ,"SA1",STR0048                ,PesqPict("SA1","A1_NOME")      ,100     ,/*lPixel*/,{||  })
oSection14:Cell("cLocCob"):SetCellBreak(.T.)
TRCell():New(oSection14,"cEndC"       ,"SA2",STR0026                ,PesqPict("SA2","A2_END")       ,100     ,/*lPixel*/,{||  })
oSection14:Cell("cEndC"):SetCellBreak(.T.)
TRCell():New(oSection14,"cCEPC"       ,"SA2",Strtran(STR0004,":",""),"@R 99999-999"                 ,12       ,/*lPixel*/,{||  })
TRCell():New(oSection14,"cTelC"       ,"SA2",Strtran(STR0016,":",""),PesqPict("SA2","A2_FONE")      ,15      ,/*lPixel*/,{||  })
oSection14:Cell("cTelC"):SetCellBreak(.T.)
TRCell():New(oSection14,"cCNPJC"      ,"SA2",Strtran(STR0018,":",""),PesqPict("SA1","A1_CGC")       ,18      ,/*lPixel*/,{||  })
TRCell():New(oSection14,"cIEC"        ,"SA2",Strtran(STR0015,":",""),PesqPict("SA1","A1_INSCR")     ,18      ,/*lPixel*/,{||  })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Totais                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection15:= TRSection():New(oSection1,STR0049,{"SC7"},)//"Totais"
oSection15:SetTotalInLine(.F.)
oSection15:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection15,"cCondPag"    ,"SC7",STR0050                ,PesqPict("SC7","C7_COND")      ,50      ,/*lPixel*/,{|| SC7->C7_COND + " - " +  Posicione("SE6",1,SC7->C7_COND,"E6_DESCRI")})
oSection15:Cell("cCondPag"):SetCellBreak(.T.)
TRCell():New(oSection15,"cPagto"      ,"SC7",STR0061                ,PesqPict("SC7","C7_COND")      ,50      ,/*lPixel*/,{|| Posicione("SE6",1,SC7->C7_COND,"E6_COND")})
oSection15:Cell("cPagto"):SetCellBreak(.T.)

TRCell():New(oSection15,"cEspaco1"    ,"SC7",STR0062                ,/*Picture*/                    ,25      ,/*lPixel*/,{|| ""})
oSection15:Cell("cEspaco1"):SetCellBreak(.T.)

TRCell():New(oSection15,"dDataEmi"    ,"SC7",STR0051                ,PesqPict("SC7","C7_EMISSAO")   ,25      ,/*lPixel*/,{|| SC7->C7_EMISSAO})
oSection15:Cell("dDataEmi"):SetCellBreak(.T.)

TRCell():New(oSection15,"cEspaco2"    ,"SC7",STR0062               ,/*Picture*/                    ,25      ,/*lPixel*/,{|| ""})
oSection15:Cell("cEspaco2"):SetCellBreak(.T.)

TRCell():New(oSection15,"cTotMerc"    ,"SC8",STR0052                ,PesqPict("SC8","C8_TOTAL")     ,14      ,/*lPixel*/,{|| })
TRCell():New(oSection15,"cEspaco3"    ,"SC7",STR0062                ,/*Picture*/                    ,6       ,/*lPixel*/,{|| ""})
TRCell():New(oSection15,"cTotDesp"    ,"SC7",STR0053                ,PesqPict("SC7","C7_VALBRUT")   ,14      ,/*lPixel*/,{|| })
TRCell():New(oSection15,"cEspaco4"    ,"SC7",STR0062                ,/*Picture*/                    ,6       ,/*lPixel*/,{|| ""})
TRCell():New(oSection15,"cTotICMS"    ,"SC7",STR0054                ,PesqPict("SC7","C7_VALBRUT")   ,14      ,/*lPixel*/,{|| SC7->C7_VALICM})
TRCell():New(oSection15,"cEspaco5"    ,"SC7",STR0062                ,/*Picture*/                    ,6       ,/*lPixel*/,{|| ""})
TRCell():New(oSection15,"cTotDesc"    ,"SC8",STR0055                ,PesqPict("SC8","C8_TOTAL")     ,14      ,/*lPixel*/,{|| })
oSection15:Cell("cTotDesc"):SetCellBreak(.T.)
TRCell():New(oSection15,"cTotFrete"   ,"SC7",STR0056                ,PesqPict("SC7","C7_VALBRUT")   ,14      ,/*lPixel*/,{|| })
TRCell():New(oSection15,"cEspaco6"    ,"SC7",STR0062                ,/*Picture*/                    ,6       ,/*lPixel*/,{|| ""})
TRCell():New(oSection15,"cTotIPI"     ,"SC7",STR0057                ,PesqPict("SC7","C7_VALBRUT")   ,14      ,/*lPixel*/,{|| SC7->C7_VALIPI})
TRCell():New(oSection15,"cEspaco7"    ,"SC7",STR0062                ,/*Picture*/                    ,6       ,/*lPixel*/,{|| ""})
TRCell():New(oSection15,"cTotPed"     ,"SC7",STR0058                ,PesqPict("SC7","C7_VALBRUT")   ,14      ,/*lPixel*/,{|| SC7->C7_VALBRUT})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Observações                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSection16:= TRSection():New(oSection1,STR0059,{"SC7"},)//"Observações"
oSection16:SetTotalInLine(.F.)
oSection16:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSection16,"cObs"        ,"SC7",STR0059                ,"!@"                           ,155     ,/*lPixel*/,{|| })
oSection16:Cell("cObs"):SetCellBreak(.T.)
oSection16:Cell("cObs"):SetLineBreak(.T.)
TRCell():New(oSection16,"cEspaco1"    ,"SC7",STR0062                ,/*Picture*/                    ,25      ,/*lPixel*/,{|| ""})
oSection16:Cell("cEspaco1"):SetCellBreak(.T.)
TRCell():New(oSection16,"cNota"       ,"SC7",STR0060                ,"!@"                           ,170     ,/*lPixel*/,{|| SC7->C7_MENNOTA })
oSection16:Cell("cNota"):SetLineBreak(.T.)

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
Local cFilCod    := xFilial("SC7")
Local cFilSC8    := xFilial("SC8")
Local nMoeda	 := 1
Local nCw 		 := 0
Local aObs       := {}
Local nI 		 := 0
Local nTotDesp   := 0
Local nTotFrete  := 0
Local nTotal     := 0
Local nTotDesc   := 0
Local cObs       := ""
Local cEnd       := ""
Local nItens     := 0
Local nPrUnit    := 0
Local nPrTotal   := 0
Local cEnderEnt  := alltrim(CompanyInfo("M0_LE_END"))
Local cBairroEnt := ""
Local cCidEnt    := ""
Local cEstadoEnt := alltrim(CompanyInfo("M0_LE_EST"))
Local cCEPEnt    := CompanyInfo("M0_LE_CEP")
Local cEnderCob  := CompanyInfo("M0_LC_END")
Local cBairroCob := ""
Local cCidCob    := ""
Local cEstadoCob := CompanyInfo("M0_LC_EST")
Local cCEPCob    := CompanyInfo("M0_LC_CEP")
Local aFilialEnt := FWFilManut(SC7->C7_FILENT)
Local aFilialCob := FWFilManut(SC7->C7_FILCOB)
Local cBusca     := ""
Local nPages     := 1
Local cPedido    := ""
Local nCurrent   := 1

DbSelectArea("SC7")
DbSetOrder(1)
SC7->(DbSeek(cFilCod+mv_par01,.t.))

DbSelectArea("SC8")
DbSetOrder(1)

SetRegua(RecCount())

oSec1:Cell("cEspaco1"):SetTitle("")
oSec1:Cell("cTitulo"):SetTitle("")
oSec1:Cell("cNumPed"):SetTitle("")
oSec1:Cell("cBarra"):SetTitle("")
oSec1:Cell("cPagina"):SetTitle("")
oSec1:Cell("cVia"):SetTitle("")
oSec1:Cell("nPag"):SetTitle("Folha ")

oSec14:Cell("cEspaco1"):SetTitle("")

oSec15:Cell("cEspaco1"):SetTitle("")
oSec15:Cell("cEspaco2"):SetTitle("")
oSec15:Cell("cEspaco3"):SetTitle("")
oSec15:Cell("cEspaco4"):SetTitle("")
oSec15:Cell("cEspaco5"):SetTitle("")
oSec15:Cell("cEspaco6"):SetTitle("")
oSec15:Cell("cEspaco7"):SetTitle("")

oSec16:Cell("cEspaco1"):SetTitle("")

While SC7->(!Eof()) .And. SC7->C7_FILIAL == cFilCod .And. SC7->C7_NUMPED >= mv_par01 .And. SC7->C7_NUMPED <= mv_par02
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra Data de Emissao              		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SC7->C7_EMISSAO < mv_par03) .Or. (SC7->C7_EMISSAO > mv_par04)
		SC7->(DbSkip())
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra Status do Pedido de Compra			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SC7->C7_STATUS <> AllTrim(Str(mv_par06)) .And. mv_par06 <> 4
		SC7->(DbSkip())
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra pela moeda                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc != "BRA"
       nMoeda := Max(Val(SC7->C7_MOEDA),1)
       If mv_par09 == 2
          If nMoeda != mv_par08
             SC7->(dbSkip())
             Loop
          EndIf
       EndIf       
	Endif
	nPages := Ceiling( (XSELECT #COUNT(.T.) ;
					FROM (TAB SC8 ;
						WHERE C8_FILIAL == ?cFilSC8? ;
							.And. C8_NUMPED == ?cPedido? ;
						ORDER 1 ;
					) PARAMS { ;
						{ "cFilSC8", cFilSC8 } ;
					,	{ "cPedido", SC7->C7_NUMPED } ;
					}) / 25) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime o numero de vias informadas				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	For nCw := 1 To mv_par05				
		nCurrent:= 1
		If !Empty(GetMv("MV_LOGPDC")) //imprime logo
			oReport:SayBitMap(oReport:Row(),05,GetMv("MV_LOGPDC"),360,260)
		EndIf
		oReport:SkipLine(6)						
		oSec1:Cell("cPagina"):SetValue(nCw)
		oSec1:Cell("nPag"):SetValue(cValToChar(nCurrent)+"/"+cValToChar(nPages))
		oSec1:Init()
		oSec1:PrintLine()
		oSec1:Finish()
		oSec11:Init()
		oSec11:PrintLine()
		oSec11:Finish()
		oSec12:Init()
		oSec12:PrintLine()
		oSec12:Finish()
		nTotal    := 0
		nTotDesc  := 0
		nTotDesp  := 0
		nTotFrete := 0

		If SC8->(DbSeek(cFilSC8+SC7->C7_NUMPED))
			oSec13:Init()
			While SC8->(!Eof()) .And. SC8->C8_FILIAL == cFilSC8 .And. SC8->C8_NUMPED == SC7->C7_NUMPED
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se havera salto de formulario                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nItens++
				If nItens > 25
					oSec13:Finish()
					oReport:ThinLine()
					oReport:SkipLine(1)
					oReport:PrintText(STR0011)
					oReport:SkipLine(1)
					oReport:ThinLine()
					oReport:EndPage()
					nCurrent++
					oSec1:Cell("nPag"):SetValue(cValToChar(nCurrent)+"/"+cValToChar(nPages))
					oReport:SetStartPage(.T.)
					oSec1:Init()
					If !Empty(GetMv("MV_LOGPDC"))
					oReport:SayBitMap(oReport:Row(),05,GetMv("MV_LOGPDC"),360,260)
					EndIf
					oReport:SkipLine(6)
					oSec1:PrintLine()
					oSec1:Finish()
					oSec11:Init()
					oSec11:PrintLine()
					oSec11:Finish()
					oSec12:Init()
					oSec12:PrintLine()
					oSec12:Finish()
					oSec13:Init()
					nItens  := 0
				EndIf
				
				If cPaisLoc == "BRA"
				   	nTotal    += SC8->C8_TOTAL
				   	nTotDesc  += SC8->C8_VALDESC
					nTotDesp  += SC8->C8_DESPESA
					nTotFrete += SC8->C8_FRETE
				Else
				   	nPrUnit  := xMoeda(nPrUniAux,nMoeda,mv_par08,SC8->C8_DATPRF,,nTxMoeda)
				   	nPrTotal := xMoeda(SC8->C8_TOTAL,nMoeda,mv_par08,SC8->C8_DATPRF,,nTxMoeda)   
				   	nTotal   := nTotal + xMoeda(SC8->C8_TOTAL,nMoeda,mv_par08,SC8->C8_DATPRF,,nTxMoeda)
				   	nTotDesc := nTotDesc + xMoeda(SC8->C8_VALDESC,nMoeda,mv_par08,SC8->C8_DATPRF,,nTxMoeda)
				EndIf
				
				If mv_par07 == 2 .And. !Empty(Posicione("SB1",1,SC8->C8_CODPROD,"B1_SEGUM"))
					oSec13:Cell("cUni"):SetValue(Posicione("SB1",1,SC8->C8_CODPROD,"B1_SEGUM"))
					If Posicione("SB1",1,SC8->C8_CODPROD,"B1_TIPCONV") == "M"	                              
						oSec13:Cell("nValUnit"):SetValue(SC8->C8_PRCUNI/Posicione("SB1",1,SC8->C8_CODPROD,"B1_CONV"))
					Else
						oSec13:Cell("nValUnit"):SetValue(SC8->C8_PRCUNI*Posicione("SB1",1,SC8->C8_CODPROD,"B1_CONV"))
					EndIf
					oSec13:Cell("nQuant"):SetValue(SC8->C8_UNSVEN)
				Else
					oSec13:Cell("cUni"):SetValue(SC8->C8_CODUM)
					oSec13:Cell("nValUnit"):SetValue(SC8->C8_PRCUNI)
					oSec13:Cell("nQuant"):SetValue(SC8->C8_QUANT)
				EndIf
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprime Descricao do Produto                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oSec13:PrintLine()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inicializacao da Observacao do Pedido.                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(SC8->C8_OBS)
					If Empty(aObs)
						aAdd(aObs, "It"+SC8->C8_ITEM+":"+alltrim(SC8->C8_OBS)+". ")
					Else        
						nPos := Len(aObs)
						If Len(aObs[nPos]+"It"+SC8->C8_ITEM+":"+alltrim(SC8->C8_OBS)+". ") > 828
							aAdd(aObs, "It"+SC8->C8_ITEM+":"+alltrim(SC8->C8_OBS)+". ")
						Else
							aObs[nPos] += "It"+SC8->C8_ITEM+":"+alltrim(SC8->C8_OBS)+". "
						EndIf
					EndIf
				EndIf
				SC8->(DbSkip())
			EndDo
			oSec13:Finish()
			oReport:SkipLine(25 - nItens)
			nItens := 0 
			oReport:ThinLine()
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados complementares do PC		  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//reinicia as vaqriaveis refetentes ao endereço alternativo
		cEnderEnt  := alltrim(CompanyInfo("M0_LE_END"))
		cBairroEnt := ""
		cCidEnt    := ""
		cEstadoEnt := alltrim(CompanyInfo("M0_LE_EST"))
		cCEPEnt    := CompanyInfo("M0_LE_CEP")
		cEnderCob  := CompanyInfo("M0_LC_END")
		cBairroCob := ""
		cCidCob    := ""
		cEstadoCob := CompanyInfo("M0_LC_EST")
		cCEPCob    := CompanyInfo("M0_LC_CEP")
		aFilialEnt := FWFilManut(SC7->C7_FILENT)
		aFilialCob := FWFilManut(SC7->C7_FILCOB)
		
		// Pega os endereços informados nos campos FILENT e FILCOB
		If !Empty(SC7->C7_FILENT)
			
			cEnderEnt  := aFilialEnt[3,1,3]   
			cBairroEnt := aFilialEnt[3,1,9]
			cCidEnt    := aFilialEnt[3,1,7]
			cEstadoEnt := aFilialEnt[3,1,8]
			cCEPEnt    := Strtran(aFilialEnt[3,1,10],"-","")
			If !Empty(SC7->C7_FILCOB)
				cEnderCob  := aFilialCob[3,1,3]
				cBairroCob := aFilialCob[3,1,9]
				cCidCob    := aFilialCob[3,1,7]
				cEstadoCob := aFilialCob[3,1,8]
				cCEPCob    := Strtran(aFilialCob[3,1,10],"-","")
			EndIf	
		EndIf
		
		If Empty( SC7->C7_ENTREG )
			oSec14:Cell("cLocEnt"):SetValue()
			oSec14:Cell("cEndE"):SetValue(substr(AllTrim(cEnderEnt),1,60) + " - " + Alltrim(cBairroEnt) + " - " + Alltrim(cCidEnt) + "/" + cEstadoEnt)
			oSec14:Cell("cCEPE"):SetValue(cCEPEnt)
			oSec14:Cell("cTelE"):SetValue()
			oSec14:Cell("cCNPJE"):SetValue()
			oSec14:Cell("cIEE"):SetValue()
		Else
			SA2->( dbSetOrder( 1 ))
			If Empty(SC7->C7_SEQUEN)
				cBusca := "SC7->C7_ENTREG+'2'"
			Else
				cBusca := "SC7->C7_ENTREG+'2'+SC7->C7_SEQUEN"
			EndIf
			If SA2->( MsSeek( xFilial("SA2")+&(cBusca)) )
			
				SA1->( dbSetOrder( 1 ))
				SA1->( MsSeek( xFilial("SA1")+SC7->C7_ENTREG) )
				
				If !Empty(SA2->A2_END)
					cEnd := Alltrim(SA2->A2_END)
				EndIf
				If !Empty(SA2->A2_BAIRRO)
					cEnd += " - " + Alltrim(SA2->A2_BAIRRO)
				EndIf
				If !Empty(SA2->A2_MUN)
					cEnd += " - " + Alltrim(SA2->A2_MUN)
				EndIf
				If !Empty(SA2->A2_EST)
					cEnd += "/" + Alltrim(SA2->A2_EST)
				EndIf
				oSec14:Cell("cLocEnt"):SetValue(Posicione("SA1",1,SA2->A2_PESSOA,"A1_NOME"))
				oSec14:Cell("cEndE"):SetValue(cEnd)
				oSec14:Cell("cCEPE"):SetValue(SA2->A2_CEP)
				oSec14:Cell("cTelE"):SetValue(SA2->A2_FONE)
				oSec14:Cell("cCNPJE"):SetValue(Posicione("SA1",1,SA2->A2_PESSOA,"A1_CGC"))
				oSec14:Cell("cIEE"):SetValue(Posicione("SA1",1,SA2->A2_PESSOA,"A1_INSCR"))	
			EndIf	
		EndIf
		
		If Empty(SC7->C7_COBRAN)
			oSec14:Cell("cLocCob"):SetValue()
			oSec14:Cell("cEndC"):SetValue(substr(AllTrim(cEnderCob),1,60) + " - " + Alltrim(cBairroCob) + " - " + Alltrim(cCidCob) + "/" + cEstadoCob)
			oSec14:Cell("cCEPC"):SetValue(cCEPCob)
			oSec14:Cell("cTelC"):SetValue()
			oSec14:Cell("cCNPJC"):SetValue()
			oSec14:Cell("cIEC"):SetValue()
		Else
			SA2->( dbSetOrder( 1 ))
			If SA2->( MsSeek( xFilial("SA2")+SC7->C7_COBRAN+"1" ) )
			
				SA1->( dbSetOrder( 1 ))
				SA1->( MsSeek( xFilial("SA1")+SC7->C7_COBRAN ))
				
				If !Empty(SA2->A2_END)
					cEnd := Alltrim(SA2->A2_END)
				EndIf
				If !Empty(SA2->A2_BAIRRO)
					cEnd += " - " + Alltrim(SA2->A2_BAIRRO)
				EndIf
				If !Empty(SA2->A2_MUN)
					cEnd += " - " + Alltrim(SA2->A2_MUN)
				EndIf
				If !Empty(SA2->A2_EST)
					cEnd += "/" + Alltrim(SA2->A2_EST)
				EndIf
				oSec14:Cell("cLocCob"):SetValue(Posicione("SA1",1,SA2->A2_PESSOA,"A1_NOME"))
				oSec14:Cell("cEndC"):SetValue(cEnd)
				oSec14:Cell("cCEPC"):SetValue(SA2->A2_CEP)
				oSec14:Cell("cTelC"):SetValue(SA2->A2_FONE)
				oSec14:Cell("cCNPJC"):SetValue(Posicione("SA1",1,SA2->A2_PESSOA,"A1_CGC"))
				oSec14:Cell("cIEC"):SetValue(Posicione("SA1",1,SA2->A2_PESSOA,"A1_INSCR"))
			EndIf	
		EndIf	
		
		oSec14:Init()
		oSec14:PrintLine()
		oSec14:Finish()
		
		//|------------------------------------------------------|
		//| Apaga o conteudo das celulas de endereco alternativo |
		//|------------------------------------------------------|
		oSec14:Cell("cLocCob"):SetValue()
		oSec14:Cell("cEndC"):SetValue()
		oSec14:Cell("cCEPC"):SetValue()
		oSec14:Cell("cTelC"):SetValue()
		oSec14:Cell("cCNPJC"):SetValue()
		oSec14:Cell("cIEC"):SetValue()
		oSec14:Cell("cLocEnt"):SetValue()
		oSec14:Cell("cEndE"):SetValue()
		oSec14:Cell("cCEPE"):SetValue()
		oSec14:Cell("cTelE"):SetValue()
		oSec14:Cell("cCNPJE"):SetValue()
		oSec14:Cell("cIEE"):SetValue()
		
		oSec15:Cell("cTotDesp"):SetValue(nTotDesp)
		oSec15:Cell("cTotFrete"):SetValue(nTotFrete)
		oSec15:Cell("cTotMerc"):SetValue(nTotal)
		oSec15:Cell("cTotDesc"):SetValue(nTotDesc)
		
		oReport:ThinLine()
		oSec15:Init()
		oSec15:PrintLine()
		oSec15:Finish()
		oReport:ThinLine()
		
		If Empty(aObs)
			aAdd(aObs, "")
		EndIf
		For nI := 1 to Len(aObs)
			/*/
			If nI > 1
				nOrdem++
			Endif
			/*/
			cObs += aObs[nI] + CRLF 
		Next nI
		oSec16:Cell("cObs"):SetValue(cObs)
		oSec16:Init()
		oSec16:PrintLine()
		oSec16:Finish()
		
		//Limpa variavis
		nTotDesp  := 0
		nTotFrete := 0
		nTotal    := 0
		nTotDesc  := 0
		cObs      := ""
		aObs      := {}
		oReport:EndPage()
		oReport:SetStartPage(.T.)
	Next nCw
	SC7->(DbSkip())
EndDo

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³SM2C050PC ³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SM2C050PC(ExpL1,ExpC1,ExpC2,ExpC3)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 - lEnd                                               ³±±
±±³          ³ ExpC1 - Titulo do Relatorio                                ³±±
±±³          ³ ExpC2 - Nome do Relatorio                                  ³±±
±±³          ³ ExpC3 - Tamanho do Relatorio (P/M/G)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SM2C050PC(lEnd,cTitulo,wnRel,Tamanho)

Local nMoeda	:= 1
Local nCw 		:= 0
Local nI        := 0
Local nPos      := 0
Local aObs      := {}
Local cFilCod   := xFilial("SC7")
Local cFilSC8   := xFilial("SC8")

Private nTotal := 0
Private nLin   := 80
Private nLimite:= 172
Private nOrdem := 1
Private nTotDesc := 0

Private nTotDesp := 0
Private nTotFrete := 0



DbSelectArea("SC7")
DbSetOrder(1)
SC7->(DbSeek(cFilCod+mv_par01,.t.))

DbSelectArea("SC8")
DbSetOrder(1)

SetRegua(RecCount())

While SC7->(!Eof()) .And. SC7->C7_FILIAL == cFilCod .And. SC7->C7_NUMPED >= mv_par01 .And. SC7->C7_NUMPED <= mv_par02
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra Data de Emissao             			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SC7->C7_EMISSAO < mv_par03) .Or. (SC7->C7_EMISSAO > mv_par04)
		SC7->(DbSkip())
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra Status do Pedido de Compra					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SC7->C7_STATUS <> AllTrim(Str(mv_par06)) .And. mv_par06 <> 4
		SC7->(DbSkip())
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra pela moeda                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc != "BRA"
       nMoeda := Max(Val(SC7->C7_MOEDA),1)
       If mv_par09 == 2
          If nMoeda != mv_par08
             SC7->(dbSkip())
             Loop
          EndIf
       EndIf       
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime o numero de vias informadas					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCw := 1 To mv_par05

		ImpCabec( nCw )
		nTotal   := 0
		nTotDesc	:= 0
		nTotDesp := 0
		nTotFrete := 0

		If SC8->(DbSeek(cFilSC8+SC7->C7_NUMPED))
			While SC8->(!Eof()) .And. SC8->C8_FILIAL == cFilSC8 .And. SC8->C8_NUMPED == SC7->C7_NUMPED
	
				If lEnd
					nLin++
					@PROW()+1,001 PSAY OemToAnsi(STR0002) //"CANCELADO PELO OPERADOR"
					Exit
				Endif
				
				IncRegua()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se havera salto de formulario                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nLin > 60
					nOrdem++
					ImpRodape()			// Imprime rodape do formulario e salta para a proxima folha
					ImpCabec( nCw )
				Endif
				
				nLin++
				@ nLin,001 PSAY "|"
				@ nLin,002 PSAY SC8->C8_ITEM Picture PesqPict("SC8","C8_ITEM")
				@ nLin,005 PSAY "|"
				@ nLin,006 PSAY SC8->C8_CODPROD Picture PesqPict("SC8","C8_CODPROD")
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Imprime Descricao do Produto                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ImpProd()
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inicializacao da Observacao do Pedido.                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ! empty(SC8->C8_OBS)
					If Empty(aObs)
						aAdd(aObs, "It"+SC8->C8_ITEM+":"+alltrim(SC8->C8_OBS)+". ")
					Else        
						nPos := Len(aObs)
						If Len(aObs[nPos]+"It"+SC8->C8_ITEM+":"+alltrim(SC8->C8_OBS)+". ") > 828
							aAdd(aObs, "It"+SC8->C8_ITEM+":"+alltrim(SC8->C8_OBS)+". ")
						Else
							aObs[nPos] += "It"+SC8->C8_ITEM+":"+alltrim(SC8->C8_OBS)+". "
						EndIf
					EndIf
				EndIf
				
				SC8->(DbSkip())
			EndDo
		EndIf
      
		If nLin > 42
			nOrdem++
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Imprime rodape do formulario e salta para a proxima folha³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ImpRodape()
			ImpCabec( nCw )
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime os dados complementares do PC			  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aObs)
			aAdd(aObs, "")
		EndIf
		For nI := 1 to Len(aObs)
			If nI > 1
				nOrdem++
				ImpCabec( nCw )
			Endif
			FinalPed( aObs[nI] )
		Next nI
	Next nCw
	SC7->(DbSkip())
EndDo

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpProd  ³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Pesquisar e imprimir  dados Cadastrais do Produto.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpProd(Void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpProd()

Local nBegin  := 0
Local aDescri 
Local cDescri := Alltrim(SC8->C8_DESCRI)
Local nLinha  := 0//MLCount(cDescri,29)

If Empty(cDescri)			//carrega descricao do produto,se vazio do pedido
	dbSelectArea("SB1")
	dbSeek(xFilial("SB1")+SC8->C8_CODPROD)
	cDescri := Alltrim(SB1->B1_DESCRI)
	dbSelectArea("SC8")
Endif

aDescri := QuebraTexto(cDescri, 29, Space(1))
nLinha:=len(aDescri)
@ nLin,021 PSAY "|"
@ nLin,022 PSAY aDescri[1]  //MemoLine(cDescri,29,1)

ImpCampos()
For nBegin := 2 To nLinha
	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,005 PSAY "|"
	@ nLin,021 PSAY "|"
	@ nLin,022 PSAY aDescri[nBegin]//Memoline(cDescri,38,nBegin)
	@ nLin,051 PSAY "|"
	@ nLin,054 PSAY "|"
	@ nLin,072 PSAY "|"
	@ nLin,089 PSAY "|"
	@ nLin,104 PSAY "|"
	@ nLin,117 PSAY "|"
	@ nLin,128 PSAY "|"
	@ nLin,136 PSAY "|"
	@ nLin,142 PSAY "|"         
	@ nLin,155 PSAY "|"         
	@ nLin,161 PSAY "|"         
	@ nLin,174 PSAY "|"         
Next nBegin

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpCampos³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprimir dados Complementares do Produto no Pedido.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpCampos(Void)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpCampos()

Local aAreaOld	:= GetArea()
Local nMoeda   := IIf(cPaisLoc=="BRA",1,Max(Val(SC7->C7_MOEDA),1))
Local nTxMoeda := IIf(cPaisLoc=="BRA",0,IIf(SC7->C7_TXMOEDA > 0,SC7->C7_TXMOEDA,0))
Local nPrUnit  := 0
Local nPrTotal := 0          
Local cCodUm	:= ""
Local nPrUniAux	:= 0                       
Local nQuant	:= 0

dbSelectArea("SB1")
dbSetOrder(1)              
dbSeek(xFilial("SB1")+SC8->C8_CODPROD)

If MV_PAR07 == 2 .And. !Empty(SB1->B1_SEGUM)
	cCodUm		:= SC8->C8_SEGUM              
	If SB1->B1_TIPCONV == "M"	                              
		nPrUniAux	:= SC8->C8_PRCUNI/SB1->B1_CONV
	Else
		nPrUniAux	:= SC8->C8_PRCUNI*SB1->B1_CONV
	EndIf                  
	nQuant	:= SC8->C8_UNSVEN
	
Else
	cCodUm		:= SC8->C8_CODUM
	nPrUniAux	:= SC8->C8_PRCUNI
	nQuant		:= SC8->C8_QUANT
EndIf

If cPaisLoc == "BRA"
   nPrUnit  := nPrUniAux
   nPrTotal := SC8->C8_TOTAL
   nTotal  := nTotal + SC8->C8_TOTAL
   nTotDesc	:= nTotDesc + SC8->C8_VALDESC
   
	nTotDesp +=  SC8->C8_DESPESA
	nTotFrete += SC8->C8_FRETE

Else
   nPrUnit  := xMoeda(nPrUniAux,nMoeda,mv_par08,SC8->C8_DATPRF,,nTxMoeda)
   nPrTotal := xMoeda(SC8->C8_TOTAL,nMoeda,mv_par08,SC8->C8_DATPRF,,nTxMoeda)   
   nTotal   := nTotal + xMoeda(SC8->C8_TOTAL,nMoeda,mv_par08,SC8->C8_DATPRF,,nTxMoeda)
   nTotDesc	:= nTotDesc + xMoeda(SC8->C8_VALDESC,nMoeda,mv_par08,SC8->C8_DATPRF,,nTxMoeda)

EndIf

@ nLin,051 PSAY "|"
@ nLin,052 PSAY cCodUm Picture PesqPict("SC8","C8_CODUM")
@ nLin,054 PSAY "|"
@ nLin,055 PSay nQuant Picture "@E 99,999,999.99999" //54
@ nLin,072 PSAY "|"
@ nLin,073 PSay nPrUnit Picture "@E 99,999,999.99999" //@ nLin,06768
@ nLin,089 PSAY "|"
@ nLin,090 PSay nPrTotal Picture "@E 999,999,999.99" //@ nLin,08285
@ nLin,104 PSAY "|"
@ nLin,105 PSAY SC8->C8_VALDESC Picture "@E 9,999,999.99" //@ nLin,098
@ nLin,117 PSAY "|"
@ nLin,119 PSAY SC8->C8_DATPRF Picture PesqPict("SC8","C8_DATPRF",8) //@ nLin,110
@ nLin,128 PSAY "|"
@ nLin,129 PSAY SC8->C8_NUMSC  //@ nLin,117
@ nLin,136 PSAY "|"         
@ nLin,137 PSAY SC8->C8_PICM Picture "@E 99.99" //@ nLin,098
@ nLin,142 PSAY "|"         
@ nLin,143 PSAY SC8->C8_VALICM Picture "@E 9,999,999.99" //@ nLin,098
@ nLin,155 PSAY "|"         
@ nLin,156 PSAY SC8->C8_IPI Picture "@E 99.99" //@ nLin,098
@ nLin,161 PSAY "|"         
@ nLin,162 PSAY SC8->C8_VALIPI Picture "@E 9,999,999.99" //@ nLin,098
@ nLin,174 PSAY "|"         

RestArea(aAreaOld)
Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ FinalPed ³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime os dados complementares do Pedido de Compra        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FinalPed(Void)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FinalPed(cObs)
Local nk 		 := 1
Local cEnderEnt  := alltrim(CompanyInfo("M0_LE_END"))
Local cBairroEnt := ""
Local cCidEnt    := ""
Local cEstadoEnt := alltrim(CompanyInfo("M0_LE_EST"))
Local cCEPEnt    := CompanyInfo("M0_LE_CEP")
Local cEnderCob  := CompanyInfo("M0_LC_END")
Local cBairroCob := ""
Local cCidCob    := ""
Local cEstadoCob := CompanyInfo("M0_LC_EST")
Local cCEPCob    := CompanyInfo("M0_LC_CEP")
Local aFilialEnt := FWFilManut(SC7->C7_FILENT)
Local aFilialCob := FWFilManut(SC7->C7_FILCOB)
Local cBusca	 := ""
Local aMenNota	 := QuebraTexto(SC7->C7_MENNOTA, 101,Space(1))
Local nI		 := 0

Default cObs := ""

DbSelectArea("SE6")
DbSetOrder(1)

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,174 PSAY "|"
nLin++

While nLin < 39
	@ nLin,001 PSAY "|"
	@ nLin,005 PSAY "|"
	@ nLin,021 PSAY "|"
	@ nLin,021 + nk PSAY "*"
	nk := If(nk == 42,1,nk+1)
	@ nLin,051 PSAY "|"
	@ nLin,054 PSAY "|"
	@ nLin,072 PSAY "|"
	@ nLin,089 PSAY "|"
	@ nLin,104 PSAY "|"
	@ nLin,117 PSAY "|"
	@ nLin,128 PSAY "|"
	@ nLin,136 PSAY "|"		
	@ nLin,142 PSAY "|"         
	@ nLin,155 PSAY "|"         
	@ nLin,161 PSAY "|"         
	@ nLin,174 PSAY "|"         
	nLin++
EndDo

@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,174 PSAY "|"

// Pega os endereços informados nos campos FILENT e FILCOB
If !Empty(SC7->C7_FILENT)

	cEnderEnt  := aFilialEnt[3,1,3]   
	cBairroEnt := aFilialEnt[3,1,9]
	cCidEnt    := aFilialEnt[3,1,7]
	cEstadoEnt := aFilialEnt[3,1,8]
	cCEPEnt    := aFilialEnt[3,1,10]
	If !Empty(SC7->C7_FILCOB)
		cEnderCob  := aFilialCob[3,1,3]
		cBairroCob := aFilialCob[3,1,9]
		cCidCob    := aFilialCob[3,1,7]
		cEstadoCob := aFilialCob[3,1,8]
		cCEPCob    := aFilialCob[3,1,10]
	EndIf	
EndIf

If Empty( SC7->C7_ENTREG )
	nLin++
	@ nLin,001 PSAY "|"
	If Len(AllTrim(cEnderEnt)) > 60
		@ nLin,003 PSAY OemToAnsi(STR0003) + left( cEnderEnt ,60)
		@ nLin,174 PSAY "|"
		nLin++
		@ nLin,001 PSAY "|"
		@ nLin,023 PSAY substr(AllTrim(cEnderEnt),61,60) + " - " + AllTrim(cBairroEnt) + " - " + AllTrim(cCidEnt) + "/" + AllTrim(cEstadoEnt)
	Else
		@ nLin,003 PSAY OemToAnsi(STR0003) + substr(AllTrim(cEnderEnt),1,60) + " - " + AllTrim(cBairroEnt) + " - " + AllTrim(cCidEnt) + "/" + AllTrim(cEstadoEnt) //"Local de Entrega  : "
	Endif
	@ nLin,174 PSAY "|"
	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,023 PSAY OemToAnsi(STR0004) + " " + cCEPEnt	//"CEP :"
	@ nLin,174 PSAY "|"
Else
	SA2->( dbSetOrder( 1 ))
	If Empty(SC7->C7_SEQUEN)
		cBusca := "SC7->C7_ENTREG+'2'"
	Else
		cBusca := "SC7->C7_ENTREG+'2'+SC7->C7_SEQUEN"
	EndIf
	If SA2->( MsSeek( xFilial("SA2")+&(cBusca)) )
	
		SA1->( dbSetOrder( 1 ))
		SA1->( MsSeek( xFilial("SA1")+SC7->C7_ENTREG) )
		
		nLin++
		@ nLin,001 PSAY "|"
		@ nLin,003 PSAY OemToAnsi(STR0003) + SA1->A1_NOME //"Local de Entrega  : "
		@ nLin,174 PSAY "|"
		nLin++
		@ nLin,001 PSAY "|"
		@ nLin,023 PSAY Alltrim(SA2->A2_END) + " - " + Alltrim(SA2->A2_BAIRRO) + " - " + Alltrim(SA2->A2_MUN) + "/" + SA2->A2_EST
		@ nLin,174 PSAY "|"
		nLin++
		@ nLin,001 PSAY "|"
		@ nLin,023 PSAY OemToAnsi(STR0004) + SA2->A2_CEP + " - " + OemToAnsi(STR0016) + SA2->A2_FONE
		@ nLin,174 PSAY "|"
		nLin++
		@ nLin,001 PSAY "|"						
		@ nLin,023 PSAY OemToAnsi(STR0018) + SA1->A1_CGC + " - " + OemToAnsi(STR0015) + SA1->A1_INSCR
		@ nLin,174 PSAY "|"		
	EndIf	
EndIf
	
nLin++
@ nLin,001 PSAY "|"
If Empty(SC7->C7_COBRAN)
	If Len(AllTrim(cEnderCob)) > 60
		@ nLin,003 PSAY OemToAnsi(STR0005) + left( cEnderCob ,60)
		@ nLin,174 PSAY "|"
		nLin++         
		@ nLin,001 PSAY "|"
		@ nLin,023 PSAY substr(AllTrim(cEnderCob),61,60) + " - " + AllTrim(cBairroCob) + " - " + AllTrim(cCidCob) + "/" + AllTrim(cEstadoCob)
	Else
		@ nLin,003 PSAY OemToAnsi(STR0005) + substr(AllTrim(cEnderCob),1,60) + " - " + AllTrim(cBairroCob) + " - " + AllTrim(cCidCob) + "/" + AllTrim(cEstadoCob) //"Local de Cobranca : "
	EndIf
	@ nLin,174 PSAY "|"
	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,023 PSAY OemToAnsi(STR0004) + " " + cCEPCob	//"CEP :"
	@ nLin,174 PSAY "|"
Else
	SA2->( dbSetOrder( 1 ))
	If SA2->( MsSeek( xFilial("SA2")+SC7->C7_COBRAN+"1" ) )
	
		SA1->( dbSetOrder( 1 ))
		SA1->( MsSeek( xFilial("SA1")+SC7->C7_COBRAN ))
		
		nLin++
		@ nLin,001 PSAY "|"
		@ nLin,003 PSAY OemToAnsi(STR0005) + SA1->A1_NOME //"Local de Cobranca  : "
		@ nLin,174 PSAY "|"
		nLin++
		@ nLin,001 PSAY "|" 
		@ nLin,023 PSAY Alltrim(SA2->A2_END) + " - " + Alltrim(SA2->A2_BAIRRO) + " - " + Alltrim(SA2->A2_MUN) + "/" + SA2->A2_EST
		@ nLin,174 PSAY "|"
		nLin++
		@ nLin,001 PSAY "|"
		@ nLin,023 PSAY OemToAnsi(STR0004) + SA2->A2_CEP + " - " + OemToAnsi(STR0016) + SA2->A2_FONE
		@ nLin,174 PSAY "|"
		nLin++
		@ nLin,001 PSAY "|"						
		@ nLin,023 PSAY OemToAnsi(STR0018) + SA1->A1_CGC + " - " + OemToAnsi(STR0015) + SA1->A1_INSCR
		@ nLin,174 PSAY "|"		
	EndIf	
EndIf

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,174 PSAY "|"

SE6->(DbSeek(xFilial("SE6")+SC7->C7_COND))
nLin++
@ nLin,001 PSAY "|"
@ nLin,003 PSAY OemToAnsi(STR0006)+SubStr(SE6->E6_COND,1,15)		//"Condicao de Pagto "
@ nLin,038 PSAY OemToAnsi(STR0007) //"|Data de Emissao|"


@ nLin,056 PSAY OemToAnsi(STR0008)	//"Total das Mercadorias : "
@ nLin,078 PSAY nTotal Picture PesqPict("SC8","C8_TOTAL")


@ nLin,098 PSAY "Total Despesas :"
@ nLin,114 PSAY nTotDesp Picture PesqPict("SC7","C7_VALBRUT")

@ nLin,133 PSAY "Total ICM :"
@ nLin,143 PSAY SC7->C7_VALICM Picture PesqPict("SC7","C7_VALBRUT")
                                            
@ nLin,173 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,003 PSAY SubStr(SE6->E6_DESCRI,1,34)
@ nLin,038 PSAY "|"
@ nLin,043 PSAY SC7->C7_EMISSAO
@ nLin,054 PSAY "|"

@ nLin,056 PSAY OemToAnsi(STR0020)	//"Total dos Descontos   : "
@ nLin,078 PSAY  nTotDesc Picture PesqPict("SC8","C8_TOTAL")

@ nLin,098 PSAY "Total do Frete :"
@ nLin,114 PSAY nTotFrete Picture PesqPict("SC7","C7_VALBRUT")

@ nLin,133 PSAY "Total IPI :"
@ nLin,143 PSAY SC7->C7_VALIPI Picture PesqPict("SC7","C7_VALBRUT")
@ nLin,173 PSAY "|"             
    

nLin++
@ nLin,001 PSAY "|"
@ nLin,038 PSAY "|"
@ nLin,054 PSAY "|"


@ nLin,98 PSAY "Total do Pedido:"	//"Total do Pedido       : "
@ nLin,114 PSAY SC7->C7_VALBRUT Picture PesqPict("SC7","C7_VALBRUT")
@ nLin,174 PSAY "|"






/*
nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,170 PSAY "|"

SE6->(DbSeek(xFilial("SE6")+SC7->C7_COND))
nLin++
@ nLin,001 PSAY "|"
@ nLin,003 PSAY OemToAnsi(STR0006)+SubStr(SE6->E6_COND,1,15)		//"Condicao de Pagto "
@ nLin,038 PSAY OemToAnsi(STR0007) //"|Data de Emissao|"


@ nLin,057 PSAY OemToAnsi(STR0008)	//"Total das Mercadorias : "
@ nLin,07 PSAY nTotal Picture PesqPict("SC8","C8_TOTAL")


@ nLin,098 PSAY "Total Despesas :"
@ nLin,114 PSAY nTotDesp Picture PesqPict("SC7","C7_VALBRUT")

@ nLin,133 PSAY "Total ICM :"
@ nLin,143 PSAY SC7->C7_VALICM Picture PesqPict("SC7","C7_VALICM")
@ nLin,171 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,003 PSAY SubStr(SE6->E6_DESCRI,1,34)
@ nLin,038 PSAY "|"
@ nLin,043 PSAY SC7->C7_EMISSAO
@ nLin,054 PSAY "|"

@ nLin,056 PSAY OemToAnsi(STR0020)	//"Total dos Descontos   : "
@ nLin,078 PSAY  nTotDesc Picture PesqPict("SC8","C8_TOTAL")

@ nLin,098 PSAY "Total do Frete :"
@ nLin,114 PSAY nTotFrete Picture PesqPict("SC7","C7_VALBRUT")

@ nLin,133 PSAY "Total IPI :"
@ nLin,143 PSAY SC7->C7_VALIPI Picture PesqPict("SC7","C7_VALIPI")
@ nLin,171 PSAY "|"             
    

nLin++
@ nLin,001 PSAY "|"
@ nLin,038 PSAY "|"
@ nLin,054 PSAY "|"


@ nLin,98 PSAY "Total do Pedido:"	//"Total do Pedido       : "
@ nLin,114 PSAY SC7->C7_VALBRUT Picture PesqPict("SC7","C7_VALBRUT")
@ nLin,171 PSAY "|"
  */

//-----


nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",36)
@ nLin,038 PSAY "|"
@ nLin,039 PSAY Replicate("-",15)
@ nLin,054 PSAY "|"
@ nLin,055 PSAY Replicate("-",119)
@ nLin,174 PSAY "|"

cObs:=Padr(cObs,828)

nLin++
@ nLin,001 PSAY OemToAnsi(STR0009)+space(01)+left(cObs,155)	//"| Observacoes"
@ nLin,174 PSAY "|" 		

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY substr(AllTrim(cObs),156,168)
@ nLin,174 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY substr(AllTrim(cObs),324,168)
@ nLin,174 PSAY "|"

nLin++
@ nLin,001 PSAY "|" 
@ nLin,002 PSAY substr(AllTrim(cObs),492,168)
@ nLin,174 PSAY "|"

nLin++
@ nLin,001 PSAY "|" 
@ nLin,002 PSAY substr(AllTrim(cObs),660,168)
@ nLin,174 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,174 PSAY "|"

nLin++
@ nLin,001 PSAY "|   NOTA: "
@ nLin,011 PSAY Iif(Empty(aMenNota[1]),"",aMenNota[1])//"So aceitaremos a mercadoria se na sua Nota Fiscal constar o numero do nosso Pedido de Compras."
@ nLin,174 PSAY "|"

For nI := 2 To Len(aMenNota)
	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,011 PSAY aMenNota[nI]
	@ nLin,174 PSAY "|"
Next nI

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,174 PSAY "|"	

@ 0,0 PSAY ""//Salta pagina

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ImpRodape³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o rodape do formulario e salta para a proxima folha³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpRodape(Void)   			         					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpRodape()

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,174 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,070 PSAY OemToAnsi(STR0011) //"Continua ..."
@ nLin,174 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,174 PSAY "|"

nLin:= 0

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ImpCabec ³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Imprime o Cabecalho do Pedido de Compra                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ImpCabec( nCw )                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nCw - Numero da via impressa                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2C050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpCabec( nCw )
Local aInfo := GetCompInf()
Local cNomeEmp  := aInfo[1]
Local cEndereco := aInfo[2] 
Local cCEP      := aInfo[3]
Local cUF       := aInfo[4]
Local cTelefone := aInfo[5]
Local cFax      := aInfo[6]
Local cCNPJ     := aInfo[7]
Local cIE       := aInfo[8]

DEFAULT nCW := 1

DbSelectArea("SA2")
DbSetOrder(1)

DbSelectArea("SA1")
DbSetOrder(1)

If(nOrdem == 1)
   SetPrc(0,0)
EndIf

@ 001,001 PSAY "|"
@ 001,002 PSAY Replicate("-",nLimite)
@ 001,174 PSAY "|"

@ 002,001 PSAY "|" 
If(nOrdem > 1)
	@ 002,003 PSAY Left(cNomeEmp, 27)
	@ 002,029 PSAY OemToAnsi(STR0012) //" - Continuacao"
Else
	@ 002,003 PSAY PadR(cNomeEmp,40)
EndIf
@ 002,045 PSAY "|" + OemToAnsi(STR0013) //" P E D I D O  D E  C O M P R A S"
@ 002,096 PSAY "|"
@ 002,101 PSAY SC7->C7_NUMPED Picture PesqPict("SC7","C7_NUMPED")
@ 002,107 PSAY "/"+Str(nOrdem,1)
@ 002,112 PSAY Str(nCw,2)+OemToAnsi(STR0014) // "a.VIA"
@ 002,174 PSAY "|"

nLin := 3
@ nLin,001 PSAY "|"

@ nLin,003 PSAY Left(cEndereco ,41 )
@ nLin,045 PSAY "|" + Replicate("-",128)
@ nLin,174 PSAY "|"

nLin++

If len(cEndereco) > 41
	@ nLin,001 PSAY "|"	
	@ nLin,003 PSAY SubStr( cEndereco ,42,41)
	@ nLin,045 PSAY "|" 
	@ nLin,174 PSAY "|" 

	nLin++	
EndIf

If len(cEndereco) > 82

	@ nLin,001 PSAY "|"	
	@ nLin,003 PSAY SubStr( cEndereco ,83,41)
	@ nLin,045 PSAY "| " 
	
	SA1->(DbSeek(xFilial("SA1")+SC7->C7_PESSOA))
	@ nLin,047 PSAY Substr(SA1->A1_NOME,1,35)+" - "+SA1->A1_PESSOA+"   "+OemToAnsi(STR0015)+" "+ SA1->A1_INSCR // " I.E.: "
	@ nLin,174 PSAY "|"
	
	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,003 PSAY (STR0004) + " " + cCEP + " - " + cUF  //"CEP :"
	@ nLin,045 PSAY "|"

	@ nLin,047 PSAY SA1->A1_END Picture PesqPict("SA1","A1_END")
	@ nLin,099 PSAY "-  "+Trim(SA1->A1_BAIRRO)	Picture "@!"
	@ nLin,174 PSAY "|"
     
	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,003 PSAY OemToAnsi(STR0016) + cTelefone  //"TEL: "
	@ nLin,023 PSAY OemToAnsi(STR0017) + cFax //"FAX: "
	@ nLin,045 PSAY "|"
	@ nLin,174 PSAY "|"
	
Else
	@ nLin,001 PSAY "|"
	@ nLin,003 PSAY (STR0004) + " " + cCEP + " - " + cUF  //"CEP :"
	@ nLin,045 PSAY "|"

	SA1->(DbSeek(xFilial("SA1")+SC7->C7_PESSOA))
	@ nLin,047 PSAY Substr(SA1->A1_NOME,1,35)+" - "+SA1->A1_PESSOA+"   "+OemToAnsi(STR0015)+" "+ SA1->A1_INSCR // " I.E.: "
	@ nLin,174 PSAY "|"

	nLin++
	@ nLin,001 PSAY "|"
	@ nLin,003 PSAY OemToAnsi(STR0016) + cTelefone  //"TEL: "
	@ nLin,023 PSAY OemToAnsi(STR0017) + cFax //"FAX: "
	@ nLin,045 PSAY "|"

	@ nLin,047 PSAY SA1->A1_END Picture PesqPict("SA1","A1_END")
	@ nLin,099 PSAY "-  "+Trim(SA1->A1_BAIRRO)	Picture "@!"
	@ nLin,174 PSAY "|"
     
EndIf

nLin++
@ nLin,001 PSAY "|"
@ nLin,003 PSAY OemToAnsi(STR0018)               // "CNPJ: "
@ nLin,008 PSAY cCNPJ
@ nLin,045 PSAY "|" 

@ nLin,047 PSAY Padr(SA1->A1_MUN,22) Picture "@!"
@ nLin,069 PSAY SA1->A1_EST Picture PesqPict("SA1","A1_EST")
@ nLin,074 PSAY OemToAnsi(STR0004) //"CEP.:"
@ nLin,080 PSAY SA1->A1_CEP Picture PesqPict("SA1","A1_CEP")
@ nLin,094 PSAY OemToAnsi(STR0018) // "CNPJ: "
@ nLin,100 PSAY SA1->A1_CGC Picture PesqPict("SA1","A1_CGC")
@ nLin,174 PSAY "|"
     
nLin++
@ nLin,001 PSAY "|"     
@ nLin,003 PSAY OemToAnsi(STR0015) // "I.E.: "
@ nLin,009 PSAY cIE

@ nLin,045 PSAY "|" 
@ nLin,047 PSAY SC7->C7_CONTATO
@ nLin,094 PSAY OemToAnsi(STR0016) // "TEL: "
@ nLin,100 PSAY Substr(SA1->A1_FONE,1,15) Picture PesqPict("SA1","A1_FONE")
@ nLin,174 PSAY "|"
     
nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,174 PSAY "|"

nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY OemToAnsi(STR0019) //"Itm|Codigo         |Descricao do Material        |UM| Quantidade  | Valor Unitario | Valor Total  |  Desconto  | Entrega  |Sol Com|% ICM| Valor ICM  |% IPI| Valor IPI  |"
     
nLin++
@ nLin,001 PSAY "|"
@ nLin,002 PSAY Replicate("-",nLimite)
@ nLin,174 PSAY "|"


//nLin:= 10

Return( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} GetCompInf
Retorna um array com os dados da filial

@return  aRet  Um array com o Nome, Endereço, CEP, UF, Telefone, FAX, CNPJ e IE da filial
@author Thiago Oliveira Santos
@since 07/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetCompInf()

Local aRet
Local aCadFil
aCadFil := FWFilManut( cFilAnt )	//Array com dados da filial.
aRet := {;
		AllTrim(aCadFil[3][1][1]),; //Nome empresa
		AllTrim(aCadFil[3][1][3]),; //Endereço
		AllTrim(aCadFil[3][1][10]),;//CEP
		AllTrim(aCadFil[3][1][8]),; //UF
		AllTrim(aCadFil[3][1][5]),; //Telefone
		AllTrim(aCadFil[3][1][12]),;//Fax 
		AllTrim(aCadFil[3][1][4]),; //CNPJ
		AllTrim(aCadFil[3][1][11]); //IE
}

return aRet