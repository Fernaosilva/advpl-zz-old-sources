#Include 'Protheus.ch'

Main Function SmAbreTudo()
Local aTables := {"SB2","SB6","SC6","SD2","SD1","SD3","AB8","SB7","SB9","SBY","SC2","SD4","SZ4","SZR"}
Local nlen := Len(aTables)
Local nI

RPCSETEnv("01", "01")
CONOUT("Entrou no SmAbreTudo")
CONOUT("O valor de nLen é: " + cvaltochar(nLen))
For nI := 1 to nLen
	If File("\data\" + aTables[nI] + ".dtc")
		dbSelectArea(aTables[nI])
		dbCloseArea()
		ConOut("[" + FWEnvServer() + "] Tabela " + aTables[nI] + " verificada")
		Sleep(1)
	EndIf
Next
ConOut("[" + FWEnvServer() + "] Verificação de estrutura concluída")

Return .T.