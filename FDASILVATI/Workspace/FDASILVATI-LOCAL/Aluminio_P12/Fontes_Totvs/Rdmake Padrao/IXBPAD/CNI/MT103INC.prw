#INCLUDE "PROTHEUS.CH"

/*/
______________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+------------------------------------------------------------------------+¦¦
¦¦¦Funcao    ¦  MT103INC    ¦ Autor ¦ Bruna Paola      ¦ Data ¦ 10/06/2011 ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦Descricao ¦ Ponto de entrada para validar a classificacao da nota.      ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Exclusivo TOTVS.								   			   ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
User Function MT103INC()

Local lClass
Local lRet    := .T. 
Local lAtesto
Local lPrjCni    := FindFunction("PRJCNI") .Or. GetRpoRelease("R6")

If lPrjCni
	lClass := PARAMIXB
	lAtesto := GETMV("MV_XATESTO")
	//Se for classificacao
	If (lAtesto == .T. .And.  lClass == .T.)

		If (AllTrim(SF1->F1_XATESTO) == '1')
			lRet := .F.
			MsgAlert("Nota fiscal aguardando atesto do solicitante.","ATENCAO")
		EndIf

	EndIf
EndIf

Return lRet