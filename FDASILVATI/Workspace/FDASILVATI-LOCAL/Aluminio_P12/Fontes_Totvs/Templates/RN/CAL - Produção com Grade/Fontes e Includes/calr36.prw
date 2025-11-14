#INCLUDE "calr36.ch"
#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/
+---------------------------------------------------------------------------+
|  Programa  | Rótulo de Expedição |Autor | José Orfeu | Data |  07/01/03   |
+---------------------------------------------------------------------------+
|  Descricao | Emissão de Rótulo de Expedição                               |
+---------------------------------------------------------------------------+
|  Uso       | Faturamento                                                  |
+---------------------------------------------------------------------------+
/*/


Template Function CalR36()

Local cTitulo := STR0001 //"Rotulo de Expedicao"
Local cPerg   := "CALR36"

CHKTEMPLATE("CAL")

GeraXB()
GeraX1(cPerg)
IF !Pergunte(cPerg, .T.)
	return()
ENDIF

RptStatus({|| CalR36Imp()}, cTitulo)
Return

Static Function CalR36Imp()      
Local cTab_Cor := GetMv("MV_TABCOR")
Local oFontEmp := TFont():New("Arial Black"      , 09, 09,, .T.,,,,, .F.) // Nome da Empresa
Local oFontCli := TFont():New("Arial"            , 09, 09,, .F.,,,,, .F.) // Dados Do CLiente e Do Pedido
Local oFontIte := TFont():New("Courier New Black", 09, 20,, .T.,,,,, .F.) // Dados do Item
Local oFontObs := TFont():New("Arial"            , 09, 14,, .T.,,,,, .F.) // Observacao
Local nRotulo := 0, nLinBox := 0, nColQtd := 0, nFor := 0, nVolume := 0, cNumAtu := "XXXXXX"
Local cLac_TQtd := "", cLac_TCod := "", cTQtd := "", cTCod := ""

oPrn:=TMSPrinter():New()

cSql := "SELECT * FROM " + RetSQLName("LAC") + " "
cSql += "WHERE LAC_NUM BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' AND "
cSql += "LAC_FILIAL = '" + xFilial("LAC") + "' AND D_E_L_E_T_ <> '*' "
cSql += "ORDER BY LAC_FILIAL, LAC_NUM, LAC_ITEM, LAC_PRODUT"
TCQUERY cSql NEW ALIAS "LACTMP"
DbSelectArea("LACTMP")
DbGoTop()

oPrn:Setup()

Do While !Eof()
	If LACTMP->LAC_NUM <> cNumAtu
		DbSelectArea("LAB")
		DbSetOrder(1)
		DbSeek(xFilial("LAB") + LACTMP->LAC_NUM)
		
		DbSelectArea("SA1")
		DbSetOrder(1)
		DbSeek(xFilial("SA1") + LAB->LAB_CLIENT + LAB->LAB_LOJACL)
		
		nVolume := 1
		cNumAtu := LACTMP->LAC_NUM
	EndIf
	
	DbSelectArea("SB4")
	DbSetOrder(1)
	DbSeek(xFilial("SB4") + LACTMP->LAC_PRODUT)
	
	DbSelectArea("SBV")
	DbSetOrder(1)
	DbSeek(xFilial("SBV") + cTab_Cor + LACTMP->LAC_COR)
	
	DbSelectArea("LAC")
	
	For nFor := 1 To LACTMP->LAC_QTEGRA
		If nRotulo == 0
			nLinBox := 0025
			oPrn:StartPage()
		End
		
		oPrn:Box (nLinBox       , 0030, nLinBox + 0580, 2380)
		
		oPrn:Say (nLinBox + 0030, 0060, SM0->M0_NOMECOM                                                        , oFontEmp, 100)
		oPrn:Say (nLinBox + 0030, 1000, STR0002 + Left(SA1->A1_NOME,30)                                   , oFontCli, 100) //"CLIENTE : "
		oPrn:Say (nLinBox + 0030, 1900, STR0003 + StrZero(nVolume, 4) + "/" + StrZero(LAB->LAB_VOLUM1,4), oFontCli, 100) //"RELATORIO : "
		
		oPrn:Say (nLinBox + 0080, 0060, STR0004 + LAB->LAB_NUM                                             , oFontCli, 100) //"PEDIDO : "
		oPrn:Say (nLinBox + 0080, 1000, STR0005 + LACTMP->LAC_PEDCLI                            , oFontCli, 100) //"PEDIDO DO CLIENTE : "
		
		oPrn:Say (nLinBox + 0130, 0060, STR0006 + LACTMP->LAC_PRODUT + " - " + SB4->B4_DESC               , oFontCli, 100) //"PRODUTO : "
		oPrn:Say (nLinBox + 0130, 1000, STR0007 + LACTMP->LAC_COR + " - " + SBV->BV_DESCRI                    , oFontCli, 100) //"COR : "
		
		oPrn:Line(nLinBox + 0200, 0030, nLinBox + 0200, 2380)
		
		oPrn:Say (nLinBox + 0230, 0060, STR0008 + MV_PAR03+MV_PAR04                                          , oFontObs, 100) //"OBS. : "
		oPrn:Say (nLinBox + 0280, 0060, "           " + MV_PAR05+MV_PAR06                                          , oFontObs, 100)
		
		cLac_TQtd := LACTMP->LAC_TQTD
		cLac_TCod := LACTMP->LAC_TCOD
		
		oPrn:Say (nLinBox + 0350, 0060, STR0009                                                               , oFontIte, 100) //"TAM. :"
		oPrn:Say (nLinBox + 0450, 0060, STR0010                                                               , oFontIte, 100) //"QTDE.:"
		nColQtd := 150
		While !Empty(cLac_TQtd)
			cTQtd     := SubStr(cLac_TQtd, 1, At("/", cLac_TQtd) - 1)
			cLac_TQtd := SubStr(cLac_TQtd, Len(cTQtd) + 2)
			
			cTCod     := SubStr(cLac_TCod, 1, At("/", cLac_TCod) - 1)
			cLac_TCod := SubStr(cLac_TCod, Len(cTCod) + 2)
			
			oPrn:Say (nLinBox + 0350, nColQtd + 0145, PadL(cTCod, Len(cTQtd)), oFontIte, 100)
			oPrn:Say (nLinBox + 0450, nColQtd + 0145, PadL(cTQtd, Len(cTQtd)), oFontIte, 100)
			nColQtd += 145
		End
		
		oPrn:Say (nLinBox + 0350, 2180, STR0011                                           , oFontIte, 100) //"TOT."
		oPrn:Say (nLinBox + 0450, 2160, PadL(AllTrim(Str(LACTMP->LAC_QUANT)), Len(cTQtd)), oFontIte, 100)
		
		nRotulo++
		nVolume++
		
		If nRotulo == 5
			nRotulo := 0
			oprn:endpage()
		Else
			oPrn:Line(nLinBox + 0610, 0030, nLinBox + 0610, 2380)
			nLinBox += 0640
		EndIf
	Next
	
	DbSelectArea("LACTMP")
	DbSkip()
End

oprn:PREVIEW()
//oPrn:Print()
oprn:end()
Ms_Flush()
DbSelectArea("LACTMP")
DbCloseArea()
Return

Static Function GeraX1(cPerg)
Local i, j
Local _sAlias := Alias()
Local aRegs   := {}

dbSelectArea("SX1")
dbSetOrder(1)

AADD(aRegs,{cPerg,"01",STR0012,STR0012,STR0012,"mv_ch1","C",006,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","LAC",""}) //"Do Pedido          ?"
AADD(aRegs,{cPerg,"02",STR0013,STR0013,STR0013,"mv_ch2","C",006,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","LAC",""}) //"Ate o Pedido       ?"
AADD(aRegs,{cPerg,"03",STR0014,STR0014,STR0014,"mv_ch3","C",040,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",   "",""}) //"Observacao 1       ?"
AADD(aRegs,{cPerg,"04",STR0015,STR0015,STR0015,"mv_ch4","C",040,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",   "",""}) //"Observacao 2       ?"
AADD(aRegs,{cPerg,"05",STR0016,STR0016,STR0016,"mv_ch5","C",040,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","",   "",""}) //"Observacao 3       ?"
AADD(aRegs,{cPerg,"06",STR0017,STR0017,STR0017,"mv_ch6","C",040,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",   "",""}) //"Observacao 4       ?"

For i := 1 to Len(aRegs)
	RecLock("SX1", !dbSeek(cPerg + aRegs[i, 2]))
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Endif
	Next
	MsUnlock()
Next
dbSelectArea(_sAlias)
Return(Nil)

Static Function GeraXB()
Local i, j
Local _sAlias := Alias()
Local aRegs   := {}

dbSelectArea("SXB")
dbSetOrder(1)

AADD(aRegs,{"LAC", "1", "01", "DB", STR0018, STR0018, STR0018, "LAC"            }) //"Itens do Pedido  "###"Itens do Pedido  "###"Itens do Pedido  "
AADD(aRegs,{"LAC", "2", "01", "01", STR0019, STR0019, STR0019, ""               }) //"Numero do Pedido "###"Numero do Pedido "###"Numero do Pedido "
AADD(aRegs,{"LAC", "2", "02", "02", STR0020, STR0020, STR0020, ""               }) //"Codigo do Produto"###"Codigo do Produto"###"Codigo do Produto"
AADD(aRegs,{"LAC", "4", "01", "01", STR0019, STR0019, STR0019, "LAC->LAC_NUM"   }) //"Numero do Pedido "###"Numero do Pedido "###"Numero do Pedido "
AADD(aRegs,{"LAC", "4", "01", "02", STR0020, STR0020, STR0020, "LAC->LAC_PRODUT"}) //"Codigo do Produto"###"Codigo do Produto"###"Codigo do Produto"
AADD(aRegs,{"LAC", "4", "02", "01", STR0019, STR0019, STR0019, "LAC->LAC_NUM"   }) //"Numero do Pedido "###"Numero do Pedido "###"Numero do Pedido "
AADD(aRegs,{"LAC", "4", "02", "02", STR0020, STR0020, STR0020, "LAC->LAC_PRODUT"}) //"Codigo do Produto"###"Codigo do Produto"###"Codigo do Produto"
AADD(aRegs,{"LAC", "5", "01", "01", ""                 , ""                 , ""                 , "LAC->LAC_NUM"   })

For i := 1 to Len(aRegs)
	RecLock("SXB", !dbSeek(aRegs[i, 1] + aRegs[i, 2] + aRegs[i, 3] + aRegs[i, 4]))
	For j := 1 to FCount()
		If j <= Len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Endif
	Next
	MsUnlock()
Next
dbSelectArea(_sAlias)
Return(Nil)
