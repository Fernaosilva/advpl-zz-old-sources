#include "Protheus.ch"
#include "ISAMQry.ch"

Function SmIdleSlave()
Local aInfo := GetUserInfoArray()
/*

aInfo[x][01] = (C) Nome de usuario

aInfo[x][02] = (C) Nome da maquina local

aInfo[x][03] = (N) ID da Thread

aInfo[x][04] = (C) Servidor (caso esteja usando Balance; caso contrario é vazio)

aInfo[x][05] = (C) Nome da funcao que esta sendo executada

aInfo[x][06] = (C) Ambiente(Environment) que esta sendo executado

aInfo[x][07] = (C) Data e hora da conexão

aInfo[x][08] = (C) Tempo em que a thread está ativa (formato hh:mm:ss)

aInfo[x][09] = (N) NÃºmero de instruções

aInfo[x][10] = (N) NÃºmero de instruções por segundo

aInfo[x][11] = (C) Observações

aInfo[x][12] = (N) (*) Memoria consumida pelo processo atual, em bytes

aInfo[x][13] = (C) (**) SID - ID do processo em uso no TOPConnect/TOTVSDBAccess, caso utilizado

*/
Local aBalance := { {}, {} } //1 - Acumuladores de server, 2 - Acum. de Client
Local aSlvs    := StrToKArr(AllTrim(GetPvProfString("ServerNetwork","servers","",GetADV97())), ",")
Local aSlaves  := XSELECT #(Upper(AllTrim(GetPvProfString(pTab1,"Server","",GetADV97()))) ;
						+ ":"+AllTrim(GetPvProfString(pTab1,"Port","",GetADV97()))), #(0) ;
					FROM (ARR aSlvs)
Local nI, nJ
Local nAux
Local cSlave
Local cClient
Local cRet

If Empty(aSlaves)
	cSlave := "localhost:" + GetPvProfString("TCP", "PORT", "",GetADV97())
	ConOut("NO SLAVES: " + cSlave)
Else
	cSlave := aSlaves[1]
	XSELECT #(Alltrim(pTab1[1])) ;
			, #(Alltrim(pTab1[4])) ;
		FROM (ARR aInfo) ;
	PROC (CntSrvCli(aBalance, aLine))
	
	For nI := 1 To Len(aSlaves)
		If (nJ := aScan(aBalance[2], {|aItem| Upper(aItem[1]) == Upper(aSlaves[nI,1]) })) > 0
			aSlaves[nI,2] := aBalance[2,nJ,2]
		EndIf
	Next
	
	aSlaves := aSort(aSlaves,1, Len(aSlaves), {|x, y| x[2] < y[2] })
	
	cSlave := Upper(aSlaves[1,1])
EndIf

Return StrtoKArr(cSlave, ":")

Static Function CntSrvCli(aBalance, aLine)
Local nAux
Local nAux2
Local nI, nj

nI := Rat(aLine[1], "#")
If nI > 0 //Para pegar corretamente o usuÃ¡rio
	aLine[1] := Left(aLine[1], nI)
EndIf

For nI := 1 To 2
	nAux := aScan(aBalance[nI], {|aItem| Upper(aItem[1]) == Upper(aLine[nI]) })
	If nAux > 0
		aBalance[nI,nAux,2] += 1
	Else
		aAdd(aBalance[nI], { aLine[nI], 1 })
	EndIf
Next

Return