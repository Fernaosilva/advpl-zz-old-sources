#Include 'Protheus.ch'
	
/*/{Protheus.doc} MonthInter
	Retorna a data inicial e a data final de um mês
@author thiago.santos
@since 12/11/2013
@version 1.0
		
@param uData, undefined, Uma data de onde será extraído o mês e o ano, ou um número de 1 a 12 indicando o mês
@param nYear, numérico, O ano. Informar somente se primeiro parâmetro for numérico

@return array, Posição 1: Data inicial, Posição 2: Data final.

/*/
Function MonthInter(uData, nYear)
Local nMonth
Local dFirstDay
Local dLastDay

If ValType(uData) == "N"
	nMonth := uData
	If Valtype(nYear) != "N"
		nYear  := YEAR(dDataBase)
	EndIf 
Else
	nMonth := MONTH(uData)
	If Valtype(nYear) != "N"
		nYear  := YEAR(uData)
	EndIf 
EndIf

dFirstDay := STOD(PADL(nYear, 4, "0")+PADL(nMonth, 2, "0")+"01")
nMonth += 1
If nMonth == 13
	nYear++
	nMonth := 1
EndIf
dLastDay := STOD(PADL(nYear, 4, "0")+PADL(nMonth, 2, "0")+"01")
dLastDay := dLastDay - 1

Return { dFirstDay, dLastDay }

/*/{Protheus.doc} SmLastDay
Retorna a última data do mês

@author thiago.santos
@since 03/04/2017
@version 1.0
		
@param uData, undefined, Uma data de onde será extraído o mês e o ano, ou um número de 1 a 12 indicando o mês
@param nYear, numérico, O ano. Informar somente se primeiro parâmetro for numérico

@return array, Posição 1: Data inicial, Posição 2: Data final.

/*/
Function SmLastDay(uData, nYear, p)

Return _getday(uData, nYear, .T.)

/*/{Protheus.doc} SmFirstDay
Retorna a última data do mês

@author thiago.santos
@since 03/04/2017
@version 1.0
		
@param uData, undefined, Uma data de onde será extraído o mês e o ano, ou um número de 1 a 12 indicando o mês
@param nYear, numérico, O ano. Informar somente se primeiro parâmetro for numérico

@return array, Posição 1: Data inicial, Posição 2: Data final.

/*/
Function SmFirstDay(uData, nYear)

Return _getday(uData, nYear, .F.)

//Obtém o primeiro ou último dia do mÊs
Static Function _getday(uData, nYear, lLast)
Local nMonth
Local dDay

If ValType(uData) == "N"
	nMonth := uData
	If Valtype(nYear) != "N"
		nYear  := YEAR(dDataBase)
	EndIf 
Else
	nMonth := MONTH(uData)
	If Valtype(nYear) != "N"
		nYear  := YEAR(uData)
	EndIf 
EndIf

If lLast
	nMonth += 1
	If nMonth == 13
		nYear++
		nMonth := 1
	EndIf
EndIf

dDay := STOD(PADL(nYear, 4, "0")+PADL(nMonth, 2, "0")+"01")

If lLast
	dDay := dDay - 1
EndIf

Return dDay


/*/{Protheus.doc} Bissextile
	Determina se ano é bissexto
@author thiago.santos
@since 12/11/2013
@version 1.0
		
@param uData, undefined, Uma data de onde será extraído o ano, ou um número indicando o ano
@param lBefore29, boolean, parâmetro de saída. Se o primeiro parâmetro for uma data de um ano bissexto, determina se esta data está antes do dia 29/02 do ano em questão

@return boolean, determinar se o ano é bissexto

/*/
Function Bissextile(uData, lBefore29)
Local nYear      := IIF(ValType(uData) == "D", Year(uData), uData)
Local dDate      := STOD(Padl(nYear, 4, "0")+"0229")
Local lRet       := Empty(dDate)

lBefore29 := (lRet .And. ValType(uData) == "D" .And. uData < dDate)

Return lRet

/*/{Protheus.doc} CntMonths
	Intervalo de meses entre duas datas
@author thiago.santos
@since 12/11/2013
@version 1.0
		
@param dData1, date, data inicial
@param dData2, date, data final

@return integer, Número de meses envolvidos entre as datas

/*/
Function CntMonths(dData1, dData2)

Return (Year(dData2) - Year(dData1))*12 - Month(dData1) + Month(dData2) + 1


Function MonthName(uData)
Local dData := IIF(ValType(uData) == "D", uData, STOD("2013"+Padl(uData, 2, 0)+"01"))

Return CMONTH(dData)

/*/{Protheus.doc} Gomonth
	Projeta uma data para frente ou para trás
@author thiago.santos
@since 12/11/2013
@version 1.0
		
@param dData, date, Data base do cálculo
@param nMonths, integer, Quantidade de meses a projetar. Se positivo, para frente, se negativo para trás

@return date, data projetada

/*/
Function Gomonth(dData, nMonths)
Local nMonth := Month(dData) + nMonths
Local nYear := Year(dData)
Local nDay := Day(dData)
Local dRet
nYear += INT((nMonth - 1) / 12)

nMonth := ((nMonth - 1) % 12) + 1
If nMonth < 0
	nMonth += 12
EndIf

While Empty(dRet := STOD(Padl(nYear, 4, "0")+Padl(nMonth, 2, "0")+Padl(nDay, 2, "0"))) .And. nDay > 1
	nDay--
End

Return dRet

/*/{Protheus.doc} YearInter
	Retorna a data inicial e a data final de um ano
@author thiago.santos
@since 12/11/2013
@version 1.0
		
@param uData, undefined, Uma data de onde será extraído o ano, ou um ano numérico

@return array, Posição 1: Data inicial, Posição 2: Data final.

/*/
Function YearInter(uData)
Local cYear

If ValType(uData) == "N"
	cYear := Padl(uData, 4, "0")
Else
	cYear := Padl(Year(uData), 4, "0") 
EndIf

Return { stod(cYear+"0101"), stod(cYear+"1231") }

/*/{Protheus.doc} SmANSIDate
	Retorna a data no formato ANSI (AAAAMMDDhhmmss ou AAAAMMDD, dependendo dos parâmetros passados)
@author thiago.santos
@since 20/02/2014
@version 1.0
		
@param uDate, date, Data, padrão Date(). É possível informar uma data no formato de json/rss (aaaa-MM-ddThh:mm:ss)
@param cTime, character, hora, padrão Time(). Se passado "", a hora é desconsiderada
@param nType, numeric, tipo do retorno: 1 - string ansi, 2 - Array (posição 1 data, 2 hora)

@return character, a strign de data no padrão ANSI

/*/
Function SmANSIDate(uDate, cTime, nType)
Local uRet       := ""
Local aTime
Local nI
Default uDate := Date()
Default nType := 1

If ValType(uDate) == "C"
	Default cTime := ""
	uRet := uDate
	If (nI := At("T", Upper(uRet))) > 0
		If nI < Len(uRet)
			cTime := SubStr(uRet, nI+1)
		EndIf
		uRet := Left(uRet, nI - 1)
		If At("-", uRet) > 0
			aTime := StrToKArr(uRet, "-")
			uRet := Padl(aTime[1], 4, "0")+Padl(aTime[2], 2, "0")+Padl(aTime[3], 2, "0")
		EndIf
	EndIf
Else
	Default cTime := Time()
	uRet := DTOS(uDate)
EndIf

If !Empty(cTime)
	If At(":", cTime) > 0
		aTime := StrToKArr(cTime, ":")
		cTime := ""
		For nI := 1 to 3
			cTime += Padl(GetPos(aTime, nI, "00"), 2, "0")
		Next
	EndIf
EndIf
If nType == 1
	uRet += cTime
Else
	uRet := {STOD(uRet), cTime}
EndIf

Return uRet

/*/{Protheus.doc} SmCompDt
Compara duas data/hora
		
@param aData1, array, primeira posição: data, segunda: hora
@param aData2, array, primeira posição: data, segunda: hora

@return numeric, se aData1 for maior: 1. Se aData2 for maior, -1. Se forem iguais: 0

@since 22/06/2016
@version 1.0

/*/
Function SmCompDt(aData1, aData2)
Local cData1
Local cData2
Local nRet   := 0

cData1 := IIF(ValType(aData1) == "C", aData1, SmJSONDate(aData1))
cData2 := IIF(ValType(aData2) == "C", aData2, SmJSONDate(aData2))

If cData1 > cData2
	nRet := 1
ElseIf cData2 > cData1
	nRet := -1
EndIf

Return nRet

/*/{Protheus.doc} SmAddSecs
Adiciona segundos à data e hora informada
		
@param aData1, array, primeira posição: data, segunda: hora
@param nSecs, numeric, n´mero de segundos a adicionar

@return array, referência para aData1

@since 22/06/2016
@version 1.0

/*/
Function SmAddSecs(aData1, nSecs)
Local aData := aData1
Local aHora
Local aData0
Local nDiv
If Valtype(aData) == "A"
	aHora := { Left(aData[2], 2), SubStr(aData[2], 3, 2), SubStr(aData[2], 5, 2) }
	aHora[3] := Val(aHora[3]) + nSecs
	nDiv := int(aHora[3] / 60)
	aHora[3] := Padl(int(aHora[3] % 60), 2, "0")
	aHora[2] := Val(aHora[2]) + nDiv
	nDiv := int(aHora[2] / 60)
	aHora[2] := Padl(int(aHora[2] % 60), 2, "0")
	aHora[1] := Val(aHora[1]) + nDiv
	nDiv := int(aHora[1] / 24)
	aHora[1] := Padl(int(aHora[1] % 24), 2, "0")
	aData[2] := aHora[1] + aHora[2] + aHora[3]
	//
	If nDiv > 0 .And. nDiv < 28 //Por enquanto, n trata se a sobra foi mais que 28 dias
		aData0 := DTOS(aData[1])
		adata0 := { Left(aData0, 4), SubStr(aData0, 5, 2), SubStr(aData0, 7, 2) }
		aData0[1] := Val(aData0[1])
		aData0[2] := Val(aData0[2])
		aData0[3] := Val(aData0[3]) + nDiv
		If aData0[3] > Day(LastDay(aData1[1]))
			nDiv := 1
			aData0[3] := aData0[3] - Day(LastDay(aData1[1]))
			aData0[2]++
			If aData0[2] > 12
				aData0[2] := 1
				aData0[1]++
			EndIf
		EndIf
		aData[1] := STOD(Padl(aData0[1], 4) + Padl(aData0[2], 2) + Padl(aData0[3], 2))
	EndIf
EndIf

Return aData

Main Function TstSumDt()

Local aData := { STOD("20141231"), "235959" }
aData := SmAddSecs(aData, 1)

Return

/*/{Protheus.doc} SmTime
Hora atual corrigida pelo fuso horário
		
@return character, hora atual corrigida pelo fuso horário

@since 22/06/2016
@version 1.0

/*/
Function SmTime()
Local cHora  := Time()
Local cMVUTC := GetMv("MV_UTC")
Local nHora  := Val(SubStr(cHora,1,2))
Local cMin   := SubStr(cHora,4,2)
Local cSeg   := SubStr(cHora,7,2)
Local cRet

//Ajusta o horário de acordo com o fuso horário do estado.
If cMVUTC != "3"
	If cMVUTC == "4"
		nHora -= 1
	ElseIf cMVUTC == "5"
		nHora -= 2
	EndiF
EndIf

cRet := STRZERO(nHora,2,0)+":"+cMin+":"+cSeg

Return(Alltrim(cRet))

/*/{Protheus.doc} SmFusoUTC
Função preenche parâmetro UTF para controle de fuso horário de clientes SAAS.
		
@param cEstado, character, Estado a avaliar

@return character, fuso horário do estado

@since 22/06/2016
@version 1.0
/*/
Function SmFusoUTC(cEstado)
Local cUTF3     := "AL/AP/BA/CE/DF/ES/GO/MA/MG/PA/PB/PE/PI/PR/RJ/RN/RS/SC/SE/SP/TO"
Local cUTF4     := "AM/MS/MT/RO/RR"
Local cUTF5     := "AC"
Local cRet		  := ""

Do Case
	Case cEstado $ cUTF3
	     cRet := "3"
	Case cEstado $ cUTF4
	     cRet := "4"     
	Case cEstado $ cUTF5
	     cRet := "5"
	Otherwise
	     cRet := "3" 
EndCase
	       
Return(cRet)

/*/{Protheus.doc} SmDatetime
	Retorna data e hora no formato aaaaMMddhhmmss
		
@param dDate, date, Data a converter (padrão date())
@param ctime, character, Hora a converter (padrão time())

@return character, data e hora no formato aaaaMMddhhmmss

@author thiago.santos
@since 22/06/2016
@version 1.0

/*/
Function SmDatetime(dDate, cTime)
Default dDate := date()
Default cTime := time()

return DTOS(dDate) + StrTran(cTime, ":", "")
