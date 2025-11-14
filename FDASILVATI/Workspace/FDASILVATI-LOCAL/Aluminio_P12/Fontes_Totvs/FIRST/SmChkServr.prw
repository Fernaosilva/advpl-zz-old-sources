#include 'totvs.ch'
#include 'Protheus.ch'

Main Function SmMonitor ()

Local cAddress := GetPvProfString("General","MASTERADDRESS","",GetADV97())
Local oRpcSrv := TRpc():New( GetEnvServer() ) 
Local aAddress := {}
Local aInfo := {}
Local aTeste := {"Usuário","Estação","Rotina em Execução","Hora da Conexão","Tempo de execução"}
Local cTitulo := "Monitor de Conexões"
Local lRefresh := .T.
Local aButtons := { ;
						{"Sair", {|oDlg| lRefresh := .F., oDlg:End()}}, ;
						{"Atualizar", {|oDlg| lRefresh := .T., oDlg:End()}} ;
                  }
If !SmIsSaas()
	lRefresh = .F.
EndIf

If EMPTY(cAddress) .OR. cAddress == "187.94.63.63:8081"
	cAddress := "127.1.0.0:8081"
	WritePPros("General", "MASTERADDRESS", cAddress, "\appserver\" + GetAdv97())
EndIf

aAddress := StrToKArr(GetPvProfString("General","MASTERADDRESS","",GetADV97()), ":")
While lRefresh
	If oRpcSrv:Connect(aAddress[1], Val(aAddress[2]))
		If IsInCallStack("FIRSTSESSION")
			FwMSGRun(, {|| aInfo := oRpcSrv:CallProc("ListSrv", GetEnvServer()) }, "Aguarde, atualizando dados...")
		Else
			aInfo := oRpcSrv:CallProc("ListSrv", GetEnvServer())
		EndIf 
		ShowSet(aInfo, aTeste, cTitulo,,,,aButtons)
		aSize(aInfo, 0)
		oRpcSrv:Disconnect()
	Else
		MsgInfo("Conexão não estabelecida","")
		lRefresh := .F.
	EndIf	
End

Return