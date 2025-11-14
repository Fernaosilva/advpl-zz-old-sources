#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

Main Function SmAcelAll()

If GetRemoteType() != -1
	StartJob("SmAcelAll", GetEnvServer(), .T.)
Else
	FWOpenCadFil()
	RPCSetEnv("01", "01")
	ChkFile("SX6")
	dbSelectArea("XX2")
	While !Eof()
		If XX2->XX2_ACCESS = "1"
			cEmpAnt := XX2->XX2_GRUPO
			cFilAnt := XX2->XX2_GRUPO+XX2_CODFIL
			ConOut("[" + GetEnvServer() + "] Processando acelerador para filial " + cFilAnt)
			CreateSX6()
			Acelerador()
			ConOut("[" + GetEnvServer() + "] Finalizado acelerador para filial " + cFilAnt)
		EndIf
		XX2->(dbSkip())
		Sleep(100)
	End
EndIf

Return