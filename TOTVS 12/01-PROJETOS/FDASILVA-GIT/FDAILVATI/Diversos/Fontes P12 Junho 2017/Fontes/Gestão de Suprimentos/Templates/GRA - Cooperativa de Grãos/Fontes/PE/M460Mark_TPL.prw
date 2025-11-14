#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ M460MARK บAutor  ณ Julio Cesar        บ Data ณ 23/02/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria array publico __aSC9, para que posteriormente seja    บฑฑ
ฑฑบ          ณ determinado qual pedido foi gerado atraves de Romaneio de  บฑฑ
ฑฑบ          ณ Saida.                                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Cooperativa de Graos                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function M460MARK()

Local aAreaAtu := GetArea()
Local cQuery   := ""

Public __aSC9  := {}

If HasTemplate("COL")

	cQuery := "SELECT SC9.R_E_C_N_O_ AS NUMREG, C9_PEDIDO "
	cQuery += "FROM "+RetSqlName("SC9")+" SC9 "
	cQuery += "WHERE C9_FILIAL = '"+xFilial("SC9")+"' AND "
	cQuery += "C9_OK = '"+ParamIxb[1]+"' AND "
	cQuery += "D_E_L_E_T_ <> '*' "
	cQuery += "ORDER BY C9_PEDIDO"
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "SC9TMP", .F., .T.)
	While !Eof()        
		AAdd(__aSC9, SC9TMP->NUMREG)
		dbSkip()
	End
	// Fecha area utilizada pelo TopConnect
	dbCloseArea()                         
	
	// Restaura a area original
	RestArea(aAreaAtu)
	
EndIf	

Return(.T.)