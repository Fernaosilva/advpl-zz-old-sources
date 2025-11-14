#include "protheus.ch"
#INCLUDE "MATA929A.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATA929A  บAutor  ณMarcello            บFecha ณ 02/10/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณReverte o ultimo fechamenteo realizado.                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function MATA929A()
Local aArea	:= GetArea()
Local cMes	:= ""
Local cAno	:= ""

DbSelectArea("CDJ")
DbSetOrder(1)  
CDJ->(DbGoBottom())
If !(CDJ->(Eof()))
	cMes := Substr(CDJ->CDJ_FECHA,5,2)
	cAno := Substr(CDJ->CDJ_FECHA,1,4)
	If MsgYesNo(cMes + "/" + cAno + " - " + STR0001 + "?","IETU - " + STR0002) //"Deseja reverter o fechamento"###"Reversใo"
		MsgRun(cMes + "/" + cAno + " - " + STR0003 + ". " + STR0004 + "...","IETU - " + STR0002,{||M929ARever(cMes,cAno)}) //"Revertendo o fechamento"###"Aguarde"###"Reversใo"
	Endif
Else
	MsgAlert(STR0005 + ".","IETU - " + STR0002) //"Nใo hแ fechamentos para reverter"###"Reversใo"
Endif
RestArea(aArea)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณM929AReverบAutor  ณMarcello            บFecha ณ 02/10/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExecuta a reversao                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ IETU - Mexico                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function M929ARever(cMes,cAno,oPnl)
Local cFil		:= ""
Local cAnoMes	:= ""
Local oMsg

If oPnl <> Nil
	@01,01 Say oMsg Var " " + cMes + "/" + cAno + " - " + STR0003 + ". " + STR0004 + "..." Size 180,10 Pixel Of oPnl		//"Revertendo o fechamento"###Aguarde"
	oMsg:Align := CONTROL_ALIGN_TOP
	oMsg:nHeight := 40
	oPnl:Refresh()
	ProcessMessages()
Endif
//
cAnoMes := cAno + cMes
Begin Transaction
	// Reverte o movimento do arquivo CDJ
	CDJ->(DbSetORder(1))
	cFil := xFilial("CDJ")
	CDJ->(DbSeek(cFil + cAnoMes))
	While !(CDJ->(Eof())) .And. CDJ->CDJ_FILIAL == cFil .And. CDJ->CDJ_FECHA == cAnoMes
		RecLock( "CDJ",.F.)
		CDJ->(DbDelete())
		CDJ->(MsUnlock())
		CDJ->(DbSkip())
	EndDo
	// Reverte o movimento do arquivo CDK
	CDK->(DbSetORder(1))
	cFil := xFilial("CDK")
	CDK->(DbSeek(cFil + cAnoMes))
	While !(CDK->(Eof())) .And. CDK->CDK_FILIAL == cFil .And. CDK->CDK_FECHA == cAnoMes
		RecLock( "CDK",.F.)
		CDK->(DbDelete())
		CDK->(MsUnlock())
		CDK->(DbSkip())
	EndDo
End Transaction
If oPnl <> Nil
	oMsg:cCaption := " " + STR0006 //"Processo de reversใo encerrado"
	oPnl:Refresh()
	ProcessMessages()
Endif   

Return()