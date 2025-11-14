#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCYINVA15  บ Autor ณCarlos A. Gomes Jr. บ Data ณ  17/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro de Cartorios                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Loteamento                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function CYINVA15

Local cVldAlt  := ".T." // Validacao para permitir a alteracao. Pode-se utilizar ExecBlock.
Local cVldExc  := ".T." // Validacao para permitir a exclusao. Pode-se utilizar ExecBlock.
Local cLG4Name := AllTrim(RetSQLName("LG4"))
Local cQry     := ""

Private cString := "LEJ"

ChkTemplate("LOT")

dbSelectArea("LEJ")
dbSetOrder(1)
If !DbSeek(xFilial("LEJ"))
	If !Empty(cLG4Name)
		cQry := "SELECT * FROM " + cLG4Name + " LG4"
		cQry += "WHERE LG4.D_E_L_E_T_ <> '*' AND "
		cQry += "(LG4.LG4_FILIAL = '"+cFilAnt+"' OR "
		cQry += "LG4.LG4_FILIAL = '  ')"
		cQry := ChangeQuery(cQry)

	 	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "LG4TMP", .F., .T.)
	 	
	 	LG4TMP->(DbGoTOP())
		Do While !LG4TMP->(Eof())
			RecLock("LEJ",.T.)
			LEJ->LEJ_FILIAL := xFilial("LEJ")
			LEJ->LEJ_CODIGO := LG4TMP->LG4_CODIGO
			LEJ->LEJ_NOME   := LG4TMP->LG4_NOME
			MsUnLock()
			LG4TMP->(DbSkip())
		EndDo
		
		LG4TMP->(DbCloseArea())
		
	EndIf
EndIf

AxCadastro(cString,"Cadastro de Cartorios.",cVldAlt,cVldExc)

Return
