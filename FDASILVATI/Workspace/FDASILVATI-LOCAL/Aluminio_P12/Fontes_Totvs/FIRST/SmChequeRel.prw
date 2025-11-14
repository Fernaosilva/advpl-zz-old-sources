#Include 'Protheus.ch'
#Include 'SmChequeRel.ch'

/*/{Protheus.doc} SmChequeR
Relatório do controle de cheques

@author Paulo Barbosa
@since 04/07/2017
@version 1.0
/*/
Function SmChequeR()
Local cPerg      := "CHQREL"

SMPergunte(cPerg)

oReport:= ReportDef(cPerg)
oReport:PrintDialog()

Return

/*/{Protheus.doc} ReportDef
Definição do objeto do relatório personalizável e das seções que serão utilizadas.

@author Paulo Barbosa
@since 04/07/2017
@version 1.0
/*/
Static Function ReportDef(cPerg)
Local oReport
Local oSec1
Local oSec11
Local oSec12
Local oSec13

oReport:= TReport():New("SmChequeR", STR0001, If(.F., Nil, cPerg), {|oReport| ReportPrint(oReport, cPerg)}, STR0001, , , , , .F.) //"Relatório de controle de cheques"

//Cabeçalho do cheque
oSec1:= TRSection():New(oReport, STR0002, {"Z28"})//"Cabeç. Cheque"
oSec1:SetTotalInLine(.F.)
//oSec1:SetLineStyle(.T.)//Define se imprime as células da seção em linhas

TRCell():New(oSec1, "cRegistro" , "Z28", STR0003,                    , TamSX3("Z28_DOC")[1]+20   , /*lPixel*/, {|| Z28->Z28_DOC               }, "LEFT") //"Registro"
TRCell():New(oSec1, "cChequeNum", "Z28", STR0004,                    , TamSX3("Z28_NUMCHK")[1]+10, /*lPixel*/, {|| Z28->Z28_NUMCHK            }, "LEFT") //"Num. Cheque"
TRCell():New(oSec1, "cValor"    , "Z28", STR0007, "@E 999,999,999.99", TamSX3("Z28_VALOR")[1]    , /*lPixel*/, {|| Z28->Z28_VALOR             }, "LEFT") //"Valor"
oSec1:Cell("cValor"):SetCellBreak(.T.)
TRCell():New(oSec1, "cPessoa"   , "Z28", STR0005,                    , TamSX3("Z28_PESSOA")[1]+10, /*lPixel*/, {|| Z28->Z28_PESSOA            }, "LEFT") //"Pessoa"
TRCell():New(oSec1, "cNome"     , "Z28", STR0006,                    , TamSX3("Z28_NOMPES")[1]   , /*lPixel*/, {|| ChqRelNome()               }, "LEFT") //"Nome"
TRCell():New(oSec1, "cStatus"   , "Z28", STR0009,                    , 30                        , /*lPixel*/, {|| ChqRelStat(Z28->Z28_STATUS)}, "LEFT") //"Status"
oSec1:Cell("cStatus"):SetCellBreak(.T.)
TRCell():New(oSec1, "cHistorico", "Z28", STR0015,                    , 200                       , /*lPixel*/, {|| Z28->Z28_HIST              }, "LEFT") //"Historico"
oSec1:Cell("cHistorico"):SetCellBreak(.T.)

//"Títulos a receber do cheque"
oSec11:= TRSection():New(oSec1, STR0010, {"Z29"})//"Títulos a receber do cheque"
oSec11:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
oSec11:SetTotalInLine(.F.)
//oSec11:lHeaderSection := .T.

TRCell():New(oSec11, "cNumSE1"  , "Z29", STR0013,                    , TamSX3("Z29_NUM")[1]+20   , /*lPixel*/, {|| Z29->Z29_NUM               }, "LEFT") //"Título"
TRCell():New(oSec11, "cParcSE1" , "Z29", STR0014,                    , TamSX3("Z29_PARCEL")[1]+5 , /*lPixel*/, {|| Z29->Z29_PARCEL            }, "LEFT") //"Parcela"
TRCell():New(oSec11, "cValorSE1", "Z29", STR0007, "@E 999,999,999.99", TamSX3("Z29_VALOR")[1]    , /*lPixel*/, {|| Z29->Z29_VALOR             }, "LEFT") //"Valor"

//"Títulos a pagar do cheque"
oSec12:= TRSection():New(oSec1, STR0011, {"Z29"})//"Títulos a pagar do cheque"
oSec12:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
//oSec12:lHeaderSection := .T.

TRCell():New(oSec12, "cNumSE2"  , "Z29", STR0013,                    , TamSX3("Z29_NUM")[1]+20   , /*lPixel*/, {|| Z29->Z29_NUM               }, "LEFT") //"Título"
TRCell():New(oSec12, "cParcSE2" , "Z29", STR0014,                    , TamSX3("Z29_PARCEL")[1]+5 , /*lPixel*/, {|| Z29->Z29_PARCEL            }, "LEFT") //"Parcela"
TRCell():New(oSec12, "cValorSE2", "Z29", STR0007, "@E 999,999,999.99", TamSX3("Z29_VALOR")[1]    , /*lPixel*/, {|| Z29->Z29_VALOR             }, "LEFT") //"Valor"

//Detalhes da movimentação do cheque
oSec13:= TRSection():New(oSec1, STR0017, {"Z29"})//"Movimentação"
oSec13:SetLineStyle(.T.)//Define se imprime as células da seção em linhas
//oSec13:lHeaderSection := .T.

TRCell():New(oSec13, "cDescri"  , "Z29", STR0018,                    , 20                        , /*lPixel*/, {|| ChqRelStat(Z29->Z29_RECPAG)}, "LEFT") //"Descrição"
TRCell():New(oSec13, "cData"    , "Z29", STR0019,                    , 10                        , /*lPixel*/, {|| DtoC(Z29->Z29_DATA)        }, "LEFT") //"Data"
TRCell():New(oSec13, "cHora"    , "Z29", STR0020,                    , 10                        , /*lPixel*/, {|| Z29->Z29_HORA              }, "LEFT") //"Hora"

Return oReport

/*/{Protheus.doc} ReportPrint
Imprime o relatório definido pelo usuário de acordo com as seções criadas na função ReportDef.

@author Paulo Barbosa
@since 04/07/2017
@version 1.0
/*/
Static Function ReportPrint(oReport, cPerg)
Local oSec1      := oReport:Section(1)
Local oSec11     := oReport:Section(1):Section(1)
Local oSec12     := oReport:Section(1):Section(2)
Local oSec13     := oReport:Section(1):Section(3)
Local cFilter    := ""
Local lHeadR     := .T.
Local lHeadP     := .T.
Local lHeadD     := .T.

Pergunte(cPerg, .F.)
DbSelectArea("SE1")
DbSetOrder(1)

DbSelectArea("SE2")
DbSetOrder(1)

DbSelectArea("Z28")
DbSetOrder(1)

cFilter := "Z28_FILIAL == '" + xFilial('Z28') + "' .And. DTOS(Z28_DTCHK) >= '" + DTOS(MV_PAR01) + "' .And. DTOS(Z28_DTCHK) <= '" + DTOS(MV_PAR02) + "'"
cFilter += " .And. Z28_DOC >= '" + MV_PAR05 + IIF(!Empty(MV_PAR06), "' .And. Z28_DOC <= '" + MV_PAR06 + "'", "'")
cFilter += " .And. Z28_NUMCHK >= '" + MV_PAR07 + IIF(!Empty(MV_PAR08), "' .And. Z28_NUMCHK <= '" + MV_PAR08 + "'", "'")
If !Empty(MV_PAR03)
	cFilter += " .And. Z28_PESSOA == '" + MV_PAR03 + "'"
EndIf
If !Empty(MV_PAR04)
	cFilter += " .And. Z28_DEST == '" + MV_PAR04 + "'"
EndIf

ApplyFilter(cFilter)

oSec1:Init()
While !oReport:Cancel() .And. Z28->(!Eof())
	
	If MV_PAR09 == 1
		oSec1:PrintLine()
		DbSelectArea("Z29")
		DbSetOrder(1)
		If SmSeek(xFilial("Z29")+Z28->Z28_DOC)
			oSec11:Init()
			oSec12:Init()
			oSec13:Init()
			oReport:ThinLine()
			While Z29->(!EOF() .And. Z29_DOC == Z28->Z28_DOC)
				If Z29->Z29_RECPAG == "R"
					If lHeadR
						oReport:PrintText(STR0010 + ":")
						lHeadR := .F.
					EndIf
					If Empty(Z29->Z29_NUM)
						oSec11:Cell("cNumSE1"):SetValue(STR0021)
					Else
						SE1->(SmSeek(xFilial("SE1")+Z29->(Z29_NUM+Z29_PARCELA+Z29_TIPO+Z29_PESSOA+Z29_SERIE+Z29_FILORI)))
						oSec11:Cell("cNumSE1"):SetValue(Z29->Z29_NUM)
					EndIf
					oSec11:PrintLine()
				ElseIf Z29->Z29_RECPAG == "P"
					If lHeadP
						oReport:PrintText(STR0011 + ":")
						lHeadP := .F.
					EndIf
					If Empty(Z29->Z29_NUM)
						oSec12:Cell("cNumSE2"):SetValue(STR0022)
					Else
						SE2->(SmSeek(xFilial("SE2")+Z29->(Z29_NUM+Z29_PARCELA+Z29_TIPO+Z29_PESSOA+Z29_SERIE)))
						oSec12:Cell("cNumSE2"):SetValue(Z29->Z29_NUM)
					EndIf
					oSec12:PrintLine()
				Else
					If lHeadD
						oReport:PrintText(STR0017 + ":")
						lHeadD := .F.
					EndIf
					oSec13:PrintLine()
				EndIf
				Z29->(DbSkip())
			EndDo
			oReport:ThinLine()
			oSec11:Finish()
			oSec12:Finish()
			oSec13:Finish()
			lHeadR     := .T.
			lHeadP     := .T.
			lHeadD     := .T.
		Else
			oReport:PrintText(STR0016)
		EndIf
	Else
		oSec1:SetLineStyle(.T.)
		oSec1:PrintLine()
		oReport:ThinLine()
	EndIf
	Z28->(DbSkip())
EndDo
oSec1:Finish()

Return

/*/{Protheus.doc} ChqRelNome
Retorna o nome da pessoa do cheque

@author Paulo Barbosa
@since 04/07/2017
@version 1.0
/*/
Function ChqRelNome()
Local cRet       := ""

If !Empty(Z28->Z28_PESSOA)
	cRet := Posicione("SA1",1,Z28->Z28_PESSOA,"A1_NOME")
Else
	cRet := STR0008
EndIf

Return cRet

/*/{Protheus.doc} ChqRelStat
Retorna a descrição do status do cheque

@author Paulo Barbosa
@since 04/07/2017
@version 1.0
/*/
Function ChqRelStat(cStatus)
Local cRet       := ""

Do Case
	Case cStatus == "1"
		cRet       := "Lançado"
	Case cStatus == "2"
		cRet       := "Descontado"
	Case cStatus == "3"
		cRet       := "Depositado"
	Case cStatus == "4"
		cRet       := "Repassado"
	Case cStatus == "5"
		cRet       := "Devolvido"
	Case cStatus == "6"
		cRet       := "Reapresentado"
	Case cStatus == "7"
		cRet       := "Compensado"
	Case cStatus == "8"
		cRet       := "Trocado"
EndCase

Return cRet