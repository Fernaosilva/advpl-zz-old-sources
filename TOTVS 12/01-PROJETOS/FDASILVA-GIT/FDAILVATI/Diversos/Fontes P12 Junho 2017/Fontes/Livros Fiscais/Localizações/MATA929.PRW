#include "protheus.ch"
#include "rwmake.ch"
#include "Fileio.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³REPIETU  º Autor: J. Mendoza Fecha:  				04/01/2008 ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ 	Efectúa el cierre de IETU calculando la base de egresos e  ±±
±±ingresos efectivamente pagados y cobrados respectivamente                ±±
±±y almacenando dichos datos en la tabla CDI para reportar.				   ±±
±±El almacenamiento se hace por grupo IETU.								   ±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10 - Totvs												   ±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATA929()
cQRY := "SELECT Max(CDK_FECHA) as Fecha FROM "+RetSqlName("CDK")+" CDK "
cQRY += " WHERE CDK.D_E_L_E_T_ = ' ' AND CDK_RP='P' "
cQRY += " AND CDK_FILIAL = '"+xFilial("CDK")+"'"

cQry := ChangeQuery(cQry)
MemoWrite("C:\QryRev.sql",cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QRY",.T.,.T.)

DbSelectArea("CDK")
DbSetOrder(1)
If !QRY->(Eof()) .And. !Empty(QRY->FECHA)
	If MsgYesNo("¿Desea Revertir el cierre del mes "+SubStr(QRY->(FECHA),5,2) +" de "+SubStr(QRY->(FECHA),1,4)+"?")
		IF DbSeek(xFilial("CDK")+QRY->(FECHA))
			While !CDK->(Eof()) .AND. CDK->CDK_FILIAL = xFilial("CDK") .AND. CDK->CDK_FECHA = QRY->(FECHA)
				RecLock( "CDK",.f.,.t.)
				DbDelete()
				MsUnlock()
				CDK->(DbSkip())
			EndDo
			DbSelectArea("CDJ")
			DbSetOrder(1)
			IF DbSeek(xFilial("CDJ")+QRY->(FECHA))
				While !CDJ->(Eof()) .AND. CDJ->CDJ_FILIAL = xFilial("CDJ") .AND. CDJ->CDJ_FECHA = QRY->(FECHA)
					RecLock( "CDJ",.f.,.t.)
					DbDelete()
					MsUnlock()
					CDJ->(DbSkip())
				EndDo
			EndIF
		EndIf
	EndIf
Else
	MsgAlert("No Existe Ningun Cierre que revertir")
EndIf

QRY->(dbCloseArea())

Return
