#INCLUDE "Sm2c050_tipo2.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "ISAMQry.ch"
#INCLUDE "SDIC.CH"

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
Function RepoPedCom(cPerg)
Local oCab := TableHash():New("SC7")
Local oIte := TableHash():New("SC8")
Local oCell
Local oReport
Local oSecNumPed
Local oSecCli
Local oSecCPag
Local oSecItem
Local oSecTotal
Local oSecAssin
Local oSecRequis
Local oSecEntreg
Local oSecCobran
Local oSecMens

oReport:= TReport():New("SM4C150", STR0008, cPerg, {|oReport| ReportPrint(oReport)},STR0001,,,,,.F.)	//"Impressao do Pedido de Venda"
oReport:SetPortrait()	//Define a orientação de página do relatório como retrato.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.
oReport:lParamPage = .F.//Não imprime os parametros

//--------------------------------------------------------------------------
//			Número e data do Pedido
//--------------------------------------------------------------------------
oSecNumPed:= TRSection():New(oReport, STR0037,{oCab:cTable},,,,,,.T.)
oSecNumPed:SetTotalInLine(.T.)
oSecNumPed:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
oSecNumPed:SetLineBreak(.F.)

oCell := TRCell():New(oSecNumPed, "cPedido", oCab:cTable	,	STR0008								,							,60	,/*lPixel*/,{|| STR0008+" - "+oCab:Get("NUMPED")+" - "+DTOC(oCab:Get("EMISSAO"))	},"CENTER")//"Duplicatas"
oCell:HideHeader()
oCell := TRCell():New(oSecNumPed, "cLinhas", oCab:cTable	,	STR0052								,							,60	,/*lPixel*/,{|| 23	},"CENTER")//"Duplicatas"
oCell:Hide()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³"Cabec. Pedido"                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSecCli:= TRSection():New(oReport, STR0038,{oCab:cTable},)//"Cabec. Pedido"
oSecCli:SetTotalInLine(.F.)
oSecCli:SetLineBreak(.F.)
oSecCli:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

oCell := TRCell():New(oSecCli,"cRazao"		,"SA1"			,	STR0024								,PesqPict("SA1","A1_NOME")	,TamSX3("A1_NOME"   )[1]	,/*lPixel*/	,{||SubStr(POSICIONE("SA1",1,oCab:Get("PESSOA"),"A1_NOME"),1,60)},"LEFT")//"Pedido de Venda"
oCell:SetCellBreak(.T.)
oCell := TRCell():New(oSecCli,"cEndereco"	,"SA1"			,	STR0025								,PesqPict("SA1","A1_END	")	,TamSX3("A1_END"     )[1]	,/*lPixel*/ ,{|| SA1->A1_END }		,"LEFT")//"Endereco: "
oCell:SetCellBreak(.T.)
oCell := TRCell():New(oSecCli,"cMun"		,"SA1"			,	STR0026								,PesqPict("SA1","A1_MUN")	,TamSX3("A1_MUN" )[1]+58	,/*lPixel*/ ,{|| SA1->A1_MUN }		,"LEFT")//"Município "
oCell := TRCell():New(oSecCli,"cCep"		,"SA1"			,	STR0027								,PesqPict("SA1","A1_CEP")	,TamSX3("A1_CEP" )[1]+88	,/*lPixel*/ ,{|| SA1->A1_CEP }		,"LEFT")//"Cep: "
oCell:SetCellBreak(.T.)
oCell := TRCell():New(oSecCli,"cTel"		,"SA1"			,	STR0028								,PesqPict("SA1","A1_FONE")	,TamSX3("A1_FONE" )[1]		,/*lPixel*/ ,{|| SA1->A1_FONE }		,"LEFT")//"Telefone: "
oCell := TRCell():New(oSecCli,"cFax"		,"SA1"			,	STR0029								,PesqPict("SA1","A1_FONE")	,TamSX3("A1_FAX" )[1]		,/*lPixel*/ ,{|| SA1->A1_FAX }		,"LEFT")//"Fax: "
oCell:SetCellBreak(.T.)
oCell := TRCell():New(oSecCli,"cContato"	,"SA1"			,	STR0030								,PesqPict("SA1","A1_CONTATO"),TamSX3("A1_CONTATO" )[1]	,/*lPixel*/ ,{|| SA1->A1_CONTATO }	,"LEFT")//"Contato"
oCell := TRCell():New(oSecCli,"cEmail"		,"SA1"			,	STR0031								,PesqPict("SA1","A1_EMAIL")	,TamSX3("A1_EMAIL" )[1]-15	,/*lPixel*/ ,{|| SA1->A1_EMAIL }	,"LEFT")//"email:"
oCell:SetCellBreak(.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cabeçalho 4: Cond. Pagamento, prazo, nº sol e frete                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSecCPag:= TRSection():New(oReport, STR0039,{},,,,,,.T.)
oSecCPag:SetTotalInLine(.T.)
oSecCPag:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
oSecCPag:SetLineBreak(.F.)

TRCell():New(oSecCPag,"cCondPag",oCab:cTable	,	STR0004								,PictSX3("E6_DESCRI")		,TamSX3("E6_DESCRI" )[1]+01	,/*lPixel*/,{|| Posicione("SE6",1,oCab:Get("COND"), "E6_DESCRI")	},"LEFT")//"Duplicatas"
TRCell():New(oSecCPag,"dPrazo"	,oCab:cTable	,	STR0005								,oIte:Pict("DATPRF")		,oIte:Tam("DATPRF")[1]+10	,/*lPixel*/,{|| oIte:Posicione(1, oCab:Get("NUMPED"), "DATPRF")		},"LEFT")//"Parcela"
TRCell():New(oSecCPag,"cSolic"	,oCab:cTable	,	STR0007								,PictSX3("C1_NUMSOL")		,oIte:Tam("DATPRF")[1]+10	,/*lPixel*/,{|| oIte:Posicione(1, oCab:Get("NUMPED"), "NUMSC")		},"LEFT")//"Parcela"
TRCell():New(oSecCPag,"nFrete"	,oCab:cTable	,	STR0053								,oIte:Pict("FRETE")		,oIte:Tam("FRETE")[1]+10,/*lPixel*/,{|| oIte:Soma(1, oCab:Get("NUMPED"), "FRETE") 			},"LEFT")//"Vencimento"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Itens do Pedido Compra                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSecItem:= TRSection():New(oReport, STR0040,{oIte:cTable},,,,,,)//"Itens do Pedido Venda"
oSecItem:SetTotalInLine(.T.) 
oSecItem:SetLineStyle(.F.)//Define se imprime as células da seção em linhas
oSecItem:SetLineBreak(.T.)

TRCell():New(oSecItem,"cCodigo"		,	oIte:cTable	,	STR0015	,oIte:Pict("CODPROD")		,oIte:Tam("CODPROD" )[1]		,/*lPixel*/,{|| oIte:Get("CODPROD")	},"LEFT")//"CODIGO"
TRCell():New(oSecItem,"cDescri"		,	oIte:cTable	,	STR0016	,oIte:Pict("DESCRI")		,30								,/*lPixel*/,{|| oIte:Get("DESCRI")	},"LEFT",.T.,)//"DESCRICAO"
TRCell():New(oSecItem,"cUniMed"		,	oIte:cTable	,	STR0017	,oIte:Pict("CODUM")			,oIte:Tam("CODUM" )[1]			,/*lPixel*/,{|| oIte:Get("CODUM")	},"RIGHT",,"RIGHT")//"UNIDADE DE MEDIDA"
TRCell():New(oSecItem,"nQuant"		,	oIte:cTable	,	STR0018	,oIte:Pict("QUANT")			,oIte:Tam("QUANT" )[1]			,/*lPixel*/,{|| oIte:Get("QUANT")	},"RIGHT",,"RIGHT")//"Quantidade"
TRCell():New(oSecItem,"nPrcUni"		,	oIte:cTable	,	STR0019	,oIte:Pict("PRCUNI")		,oIte:Tam("PRCUNI" )[1]			,/*lPixel*/,{|| oIte:Get("PRCUNI")	},"RIGHT",,"RIGHT")//"PRC.UNIT."
TRCell():New(oSecItem,"nValIpi"		,	oIte:cTable	,	STR0020	,oIte:Pict("VALIPI")		,oIte:Tam("VALIPI" )[1]			,/*lPixel*/,{||oIte:Get("VALIPI")	},"RIGHT",,"RIGHT")//"Valor IPI"
TRCell():New(oSecItem,"nTotMerc"	,	oIte:cTable	,	STR0021	,oIte:Pict("TOTAL")		,oIte:Tam("TOTAL" )[1]			,/*lPixel*/,{|| oIte:Get("TOTAL")	},"RIGHT",,"RIGHT")//"PRC.TOTAL"
TRCell():New(oSecItem,"cCentCust"	,	oIte:cTable	,	STR0022	,""						,50								,/*lPixel*/,{|| GetCC()				},"LEFT")//"PRC.TOTAL"

//----------------------------------------------------------------------
//Total
//----------------------------------------------------------------------
oSecTotal:= TRSection():New(oReport, STR0041,{"SB1"},,,,,,.F.) //"Total"

TRCell():New(oSecTotal,"nValTotal"		,	oCab:cTable,	STR0041,	oIte:Pict("TOTAL")	,100	,/*lPixel*/	,	{|| oCab:Get("VALBRUT") }	,	"RIGHT"	,		,	"RIGHT")//Valor Total

//----------------------------------------------------------------------
//Informações de comprador e autorização
//----------------------------------------------------------------------
oSecAssin:= TRSection():New(oReport, STR0042,{"SB1"},,,,,,.F.) //"Total"
oSecAssin:SetTotalInLine(.F.)
oSecAssin:SetLineBreak(.F.)
oSecAssin:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSecAssin,"cComprador"	, oCab:cTable	,	STR0023,/*Pict*/, 30,/*lPixel*/,{|| oCab:Get("USUARIO") }	,"LEFT")//"Comprador"
TRCell():New(oSecAssin,"cAutorizad"	, oCab:cTable	,	STR0032,/*Pict*/, 40,/*lPixel*/,{|| "______________________________" }	,"LEFT")//"Autorizado por"
TRCell():New(oSecAssin,"dData"		, oCab:cTable	,	STR0033,/*Pict*/, 30,/*lPixel*/,{|| oCab:Get("EMISSAO")  },"LEFT")//"Data"

//----------------------------------------------------------------------
//Requisitante
//----------------------------------------------------------------------
oSecRequis:= TRSection():New(oReport, STR0043,{},,,,,,.F.)
oSecRequis:SetTotalInLine(.F.)
oSecRequis:SetLineBreak(.F.)
oSecRequis:SetLineStyle(.T.)

oCell := TRCell():New(oSecRequis,"cRequisi"	,	oCab:cTable,	STR0034,	,	30,/*lPixel*/	,{|| Posicione("SC0", 1, oIte:Posicione(1, oCab:Get("NUMPED"), "NUMSC"), "C0_SOLICIT") }	,"LEFT")

//----------------------------------------------------------------------
//Local da Entrega
//----------------------------------------------------------------------
oSecEntreg:= TRSection():New(oReport, STR0044,{},,,,,,.F.)
oSecEntreg:SetTotalInLine(.F.)
oSecEntreg:SetLineBreak(.F.)
oSecEntreg:SetLineStyle(.T.)

oCell := TRCell():New(oSecEntreg,"cEntrega"	,	oCab:cTable,	STR0035,	,	200,/*lPixel*/	,{|| CHR(160)+CHR(160)+GetEnde(, oCab:Get("ENTREG"), oCab:Get("SEQUEN"), .T.) }	,"LEFT")

//----------------------------------------------------------------------
//Local da Cobrança
//----------------------------------------------------------------------
oSecCobran := TRSection():New(oReport,STR0045,{},,,,,,.F.)//"Mensagem da Nota"
oSecCobran:SetTotalInLine(.F.)
oSecCobran:SetLineBreak(.F.)
oSecCobran:SetLineStyle(.T.)

oCell := TRCell():New(oSecCobran,"cCobranca"	,	oCab:cTable,	STR0036,	,	200,/*lPixel*/	,{|| CHR(160)+CHR(160)+GetEnde(, oCab:Get("COBRAN")) }	,"LEFT")

//----------------------------------------------------------------------
//Mensagem da NOTA
//----------------------------------------------------------------------
oSecMens:= TRSection():New(oReport,STR0046,{},,,,,,.F.)
oSecMens:SetTotalInLine(.F.)

oCell := TRCell():New(oSecMens,"cMensNota"	,	oCab:cTable,	STR0001,	oCab:Pict("MENNOTA"),oCab:Tam("MENNOTA" )[1],/*lPixel*/	,{|| oCab:Get("MENNOTA") }	,	"LEFT"	,	.T.	,	"LEFT")

//----------------------------------------------------------------------
//Assinaturas
//----------------------------------------------------------------------
oSecAssin:= TRSection():New(oReport, STR0050,{},,,,,,.F.) //"Total"
oSecAssin:SetTotalInLine(.F.)
oSecAssin:SetLineBreak(.F.)
oSecAssin:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

oCell := TRCell():New(oSecAssin,"cAssina1"	, oCab:cTable	,	STR0023,/*Pict*/, 40,/*lPixel*/,{|| "______________________________" }	,"CENTER")
oCell:HideHeader()
oCell := TRCell():New(oSecAssin,"cAssina2"	, oCab:cTable	,	STR0032,/*Pict*/, 40,/*lPixel*/,{|| "______________________________" }	,"CENTER")
oCell:HideHeader()
oCell := TRCell():New(oSecAssin,"cAssina3"	, oCab:cTable	,	STR0033,/*Pict*/, 40,/*lPixel*/,{|| "______________________________" }	,"CENTER")
oCell:SetCellBreak(.T.)
oCell:HideHeader()
oCell := TRCell():New(oSecAssin,"cAssina4"	, oCab:cTable	,	STR0047,/*Pict*/, 40,/*lPixel*/,{|| PADC(STR0047, 30) }	,"CENTER")
oCell:HideHeader()
oCell := TRCell():New(oSecAssin,"cAssina5"	, oCab:cTable	,	STR0048,/*Pict*/, 40,/*lPixel*/,{|| PADC(STR0048, 30) }	,"CENTER")
oCell:HideHeader()
oCell := TRCell():New(oSecAssin,"cAssina6"	, oCab:cTable	,	STR0049,/*Pict*/, 40,/*lPixel*/,{|| PADC(STR0049, 30) }	,"CENTER")
oCell:HideHeader()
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
Local aAreas     := GetAreas({"SC8", "SC7"}, .T.)
Local oSecNumPed := oReport:Section(1)
Local oSecCli    := oReport:Section(2)
Local oSecCPag   := oReport:Section(3)
Local oSecItem   := oReport:Section(4)
Local oSecTotal  := oReport:Section(5)
Local oSecAssin  := oReport:Section(6)
Local oSecMens
Local aSecRodape := { oReport:Section(7), oReport:Section(8), oReport:Section(9), oSecMens := oReport:Section(10) }
Local aSecAssin  := { oReport:Section(11) }
Local cFilSC8    := xFilial("SC8")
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
Local cWhere     := "C7_FILIAL == ?xFilial('SC7')? .And. C7_NUMPED >= ?mv_par01? .And. C7_NUMPED <= ?mv_par02?"
Local cWhere2    := "C8_FILIAL == ?SC7->C7_FILIAL? .And. C8_NUMPED == ?SC7->C7_NUMPED?"
Local nTotalItens := 18
Local lSkipLine := .T.

cWhere += " .And. DTOS(C7_EMISSAO) >= ?MV_PAR03? .And. DTOS(C7_EMISSAO) <= ?MV_PAR04?"
If mv_par06 <> 4
	cWhere += " .And. C7_STATUS == ?AllTrim(Str(mv_par06))?"
EndIf

oSecNumPed:Cell("cPedido"):SetTitle("")
aSecAssin[1]:Cell("cAssina1"):SetTitle("")
aSecAssin[1]:Cell("cAssina2"):SetTitle("")
aSecAssin[1]:Cell("cAssina3"):SetTitle("")
aSecAssin[1]:Cell("cAssina4"):SetTitle("")
aSecAssin[1]:Cell("cAssina5"):SetTitle("")
aSecAssin[1]:Cell("cAssina6"):SetTitle("")

DbSelectArea("SC7")
DbSetOrder(1)
SC7->(ApplyFilter(UnquotTran(cWhere)))
dbGoTop()

DbSelectArea("SC8")
DbSetOrder(1)

SetRegua(XSELECT #COUNT(.T.) FROM (TAB SC7 WHERE &cWhere))

While SC7->(!Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime o numero de vias informadas				³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SC8->(ApplyFilter(UnquotTran(cWhere2)))
	For nCw := 1 To mv_par05
		SC8->(dbGoTop())
		nItens := 0
		oReport:SetCustomText( SmPrtCab(nCw, mv_par05) )
		//Imprime o logo
		oReport:SayBitMap(25,20, GetLogoFst(),190,135)
		oSecNumPed:Init()
		oSecNumPed:PrintLine()
		oSecNumPed:Finish()
		//------
		oReport:ThinLine()
		//------
		oSecCli:Init()
		oSecCli:PrintLine()
		oSecCli:Finish()
		//------
		oReport:ThinLine()
		//------
		oSecCPag:Init()
		oSecCPag:PrintLine()
		oSecCPag:Finish()
		//------
		oReport:ThinLine()
		//------
		oSecItem:Init()
		cObs := ""
		While SC8->(!Eof())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se havera salto de formulario                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nItens++
			If nItens > nTotalItens
				oSecItem:Finish()
				oReport:ThinLine()
				oReport:SkipLine(1)
				oReport:PrintText(STR0011)
				oReport:SkipLine(1)
				oReport:ThinLine()
				oReport:EndPage()
				oReport:SetStartPage(.T.)
				oSecCli:Init()
				oSecCli:PrintLine()
				oSecCli:Finish()
				oSecItem:Init()
				nItens  := 0
			EndIf
			
			If lSkipLine
				lSkipLine := .F.
				oSecItem:Cell("cCodigo"):SetValue()
				oSecItem:Cell("cDescri"):SetValue()
				oSecItem:Cell("cUniMed"):SetValue()
				oSecItem:Cell("nQuant"):SetValue()
				oSecItem:Cell("nPrcUni"):SetValue()
				oSecItem:Cell("nValIpi"):SetValue()
				oSecItem:Cell("nTotMerc"):SetValue()
				oSecItem:Cell("cCentCust"):SetValue()
				oSecItem:PrintLine()
			EndIf
			
			oSecItem:Cell("cCodigo"):SetValue(SC8->C8_CODPROD)
			oSecItem:Cell("cDescri"):SetValue(SC8->C8_DESCRI)
			oSecItem:Cell("nValIpi"):SetValue(SC8->C8_VALIPI)
			oSecItem:Cell("nTotMerc"):SetValue(SC8->C8_TOTAL)
			oSecItem:Cell("cCentCust"):SetValue(GetCC())
			
			If mv_par07 == 2 .And. !Empty(Posicione("SB1",1,SC8->C8_CODPROD,"B1_SEGUM"))
				oSecItem:Cell("cUniMed"):SetValue(Posicione("SB1",1,SC8->C8_CODPROD,"B1_SEGUM"))
				If Posicione("SB1",1,SC8->C8_CODPROD,"B1_TIPCONV") == "M"	                              
					oSecItem:Cell("nPrcUni"):SetValue(SC8->C8_PRCUNI/Posicione("SB1",1,SC8->C8_CODPROD,"B1_CONV"))
				Else
					oSecItem:Cell("nPrcUni"):SetValue(SC8->C8_PRCUNI*Posicione("SB1",1,SC8->C8_CODPROD,"B1_CONV"))
				EndIf
				oSecItem:Cell("nQuant"):SetValue(SC8->C8_UNSVEN)
			Else
				oSecItem:Cell("cUniMed"):SetValue(SC8->C8_CODUM)
				oSecItem:Cell("nPrcUni"):SetValue(SC8->C8_PRCUNI)
				oSecItem:Cell("nQuant"):SetValue(SC8->C8_QUANT)
			EndIf
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Descricao do Produto                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oSecItem:PrintLine()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializacao da Observacao do Pedido.                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(SC8->C8_OBS)
				cObs += "It"+SC8->C8_ITEM+":"+alltrim(SC8->C8_OBS)+". "+CRLF
			EndIf
			SC8->(DbSkip())
		EndDo
		oSecItem:Finish()
		
		oSecTotal:Init()
		oSecTotal:PrintLine()
		oSecTotal:Finish()
		//------
		oReport:ThinLine()
		//------
		oSecAssin:Init()
		oSecAssin:PrintLine()
		oSecAssin:Finish()
		oSecMens:Cell("cMensNota"):SetValue(CRLF+SC7->C7_MENNOTA+CRLF+cObs)
		AEval(aSecRodape, {|aSec| aSec:Init(), aSec:PrintLine(), aSec:Finish() })
		//------
		oReport:ThinLine()
		//------
		AEval(aSecAssin, {|aSec| aSec:Init(), aSec:PrintLine(), aSec:Finish() })
		//------
		oReport:ThinLine()
		//------
		oReport:EndPage()
		//oReport:SetStartPage(.T.)
	Next nCw
	SC7->(DbSkip())
EndDo

RestAreas(aAreas)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SmPrtCab  ºAutor  ³ David Moraes       º Data ³    02/03/12 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cabeçalho customizado                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SmPrtCab(nVia, nTotalVias)
Local aCabec     :={}
Local cChar	     := chr(160)  // caracter dummy para alinhamento do cabeçalho
Local aCadFil    := FWFilManut( cFilAnt )
Local cEmpresa   := AllTrim(aCadFil[3][1][1])
Local cEnd       := AllTrim(aCadFil[3][1][3])
Local cBairro    := AllTrim(aCadFil[3][1][9])
Local cCpf       := Alltrim(aCadFil[3][1][4])
Local cCidade    := AllTrim(aCadFil[3][1][7])+"/"+AllTrim(aCadFil[3][1][8])
Local cCep       := AllTrim(aCadFil[3][1][10])
Local cInscEst   := Alltrim(aCadFil[3][1][11])
Local cStrCpf    := cCpf +" " + STR0011 + cInscEst
	            
aCabec:= {	    Replicate(cChar,15) + Space(1) + cEmpresa              +  cChar, ;
	            Replicate(cChar,15) + Space(1) + STR0009 + " " + cEnd + "-" +cBairro +", " + cCidade + "  CEP: " +cCep  +  cChar,;
	            Replicate(cChar,15) + Space(1) + STR0010 + " " + cStrCpf + cChar,;
	            "",;
	            "",;
	            Replicate(cChar,15) + Space(1) + IIF(nTotalVias > 1, "VIA: "+Alltrim(Str(nVia, 10,0)), "") ;
			} 

Return aCabec

/*/{Protheus} GetCC

Retorna os centros de custo do cliente concatenados

@return character, Os centros de custos concatenados
@author Thiago Oliveira Santos
@since 10/10/2013

/*/
Static Function GetCC()
Local cWhere    := "DE_FILIAL == ?xFilial('SDE')? .And. DE_DOC == ?Padr(SC7->C7_NUMPED, Len(SDE->DE_DOC))?";
				+	" .And. DE_SERIE == ?Space(Len(SDE->DE_SERIE))? .And. DE_PESSOA == ?SC7->C7_PESSOA?";
				+	" .And. DE_TIPO == '1' .And. DTOS(DE_EMISSAO) == ?SC7->C7_EMISSAO?";
				+	" .And. DE_PARCITE == ?SC8->C8_ITEM? .And. DE_ORIGEM == 'SM2M030   '" ;
				+	Iif(Len(Alltrim(xFilial("SC7"))) == 4, " .And. DE_FILORIG == '"+cFilAnt+"'", "")

Return Join(XSELECT #(DE_CC+Alltrim(Posicione("CTT", 1, DE_CC, "CTT_DESC01"))) ;
						FROM (TAB SDE ;
							WHERE &cWhere ;
							ORDER 3), ", ")

/*/{Protheus.doc} GetEnde
Retorna o endereço solicitado

@param cPessoa, character, O código da pessoa
@param cCodEnde, character, O código do endereço. Se estiver em branco, pega do cadastro, senão busca por um endereço alternativo
@param cSeq, character, Código de sequência do endereço. Se informado, procura pela sequencia solicitada. Se omitido, procura pelo endereço de cobrança
@param lFilEnt, boolean, .T. para quando se referencia ao campo FILENT

@return character, o endereço concatenado.

@author Thiago Oliveira Santos
@since 10/10/2013

/*/
Function GetEnde(cPessoa, cCodEnde, cSeq, lFilEnt)
Local cRet
Local cEmpFilial := ""
Local cSeekIni := ""
Local cSeekFim := ""
Default lFilEnt := .F.

IIF(lFilEnt, cEmpFilial := SC7->C7_FILENT, cEmpFilial := SC7->C7_FILCOB)
cSeekIni := "POSICIONE('XX2',1,'" + cEmpFilial + "', 'XX2_"
cSeekFim := "', .F.)"

If ValType(cCodEnde) != "C" .Or. Empty(cCodEnde)
	If ValType(cPessoa) != "C" .Or. Empty(cPessoa)
		cRet := Alltrim(&(cSeekIni + "ENDERE" + cSeekFim))+ ", " 
		cRet += Alltrim(&(cSeekIni + "BAIRRO" + cSeekFim))+ ", "
		cRet += Alltrim(&(cSeekIni + "CIDADE" + cSeekFim))+ " - "
		cRet += Alltrim(&(cSeekIni + "EST" + cSeekFim))
	Else
		cRet := Alltrim(Posicione("SA1", 1, cPessoa, "A1_END"))+', '+SA1->(Alltrim(A1_BAIRRO)+', '+Alltrim(A1_MUN)+' - '+Alltrim(A1_EST))
	EndIf
ElseIf ValType(cSeq) == "C"
	cRet := Alltrim(Posicione("SA2", 1, cCodEnde+"2"+cSeq, "A2_END"))+', '+SA2->(Alltrim(A2_BAIRRO)+', '+Alltrim(A2_MUN)+' - '+Alltrim(A2_EST))
Else
	cRet := Alltrim(Posicione("SA2", 1, cCodEnde+"1", "A2_END"))+', '+SA2->(Alltrim(A2_BAIRRO)+', '+Alltrim(A2_MUN)+' - '+Alltrim(A2_EST))
EndIf

Return cRet