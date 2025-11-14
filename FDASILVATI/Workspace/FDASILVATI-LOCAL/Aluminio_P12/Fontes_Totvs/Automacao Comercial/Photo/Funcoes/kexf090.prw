#include "KEXF090.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FA100TOK  ºAutor  ³Andre Schwartz      º Data ³  10/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para indagar a senha do supervisor para    º±±
±±º          ³troco e sangria caso seje exigido pelo parametro na         º±±
±±º          ³configuracao do caixa                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF090
Local aArea := GetArea()
Local cSangria := ""
Local lRet := .T.

DbSelectArea("SED")
dbSetOrder(1)
If dbSeek(xFilial("SED")+M->E5_NATUREZ)
	If Upper(Trim(SED->ED_CODIGO)) $ "SANGRIA|TROCO|VUELTO"

		//Verificar se permite informar a sangria
		cSangria     := SubStr(cStrAcesso,5,1)
		
		If	cSangria == "N"
			MsgInfo(OemToAnsi(STR031),OemToAnsi(STR029))	//"Usuario sem permissao informar troco." ### "Atencao!"	
			lRet := .F.
		ElseIf cSangria == "X" 
			If !KSenhaU(STR032,.T.)	//"E necessario informar a senha do superior do caixa"
				lRet := .F.
			EndIf 
		Endif			
	EndIf
EndIf

RestArea(aArea)                 

// Ponto de entrada equivalente ao KEXF090 para validacao de inclusao na movimentacao bancaria
If 	ExistBlock("KF100TOK") .And. lRet
	lRet := ExecBlock("KF100TOK", .F., .F., {lRet})
Endif

Return(lRet)