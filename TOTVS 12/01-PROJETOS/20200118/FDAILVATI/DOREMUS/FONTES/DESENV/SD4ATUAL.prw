#include 'protheus.ch'
#include 'parmtype.ch'

user function SD4ATUAL()

Local aArea	:= GetArea()
Local aAreaSD4 := SD4->(GetArea())
Local cNumOrd := 'A0000601001'	
Local cCodPro := 'MP01'
Local nQtdEmp := 40
Local cLocEmp := ''
Local cLotEmp := 'MP01/001'
Local cEndEmp := ''

SD4->(DbSetOrder(1)) //Filial + Produto + OP
cCodPro:=Stuff( Space(TamSX3("D4_COD")[1]) , 1 , Len(cCodPro) , cCodPro )
cNumOrd	:=	Stuff( Space(TamSX3("D4_OP")[1]) , 1 , Len(cNumOrd) , cNumOrd )

IF SD4->(DbSeek(xFilial("SD4")+cCodPro+cNumOrd),.T.)
	ConOut("RecLock")
	Reclock("SD4",.F.)
	
	SD4->D4_QUANT := nQtdEmp
	SD4->D4_QTDEORI := nQtdEmp
	SD4->D4_LOTECTL := 'MP01/001'
	
	
	SD4->(MSUNLOCK())
	msgalert("Atualização realizada.")
	Else
	msgalert("Empenho não encontrado.")
EndIF


return