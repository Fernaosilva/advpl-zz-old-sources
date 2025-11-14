#INCLUDE "protheus.ch"
#INCLUDE "dbstruct.ch"

/*//
developed by Andrey Filatov
21.10.2016
Программа для представления числа прописью
Program to represent the number of words
/*/
//nNumber - значение для представления прописью, firstUpper = .t. или .f. - для изменения первой буквы в заглавную
// nNumber - value to represent words, firstUpper = .t. or .f. - To change the first letter to uppercase
Function RU99X01(nNumber as numeric,firstUpper as logical,cGender as character)//cGender CTO->CTO_UNIGEN
	Local nQuantity	as numeric
	Local cExt as character
	nQuantity	:= 0
	cExt 		:= ""
	If noround(nNumber,0) == 0
		cExt:= AddString(cExt, "Ноль") //для 0 рублей / 0 for rubles
		Return cExt
	Else
		nNumber :=noround(nNumber,0)
		
		If nNumber < 0     // число по модулю / Number of modulo
			nNumber = ABS(nNumber)
		EndIf
		
		If nNumber >= 1000000000000000 // если больше квадраллиона / If more quadrillion
			cExt:= AddString(cExt, "Больше квадриллиона")
			Return cExt
		EndIf
		
		If nNumber >= 1000000000000
			nQuantity := noRound(nNumber/1000000,0)// при делении на больше 10000000 возникает ошибка округления / Division by more than a rounding error 10000000
			nQuantity := noRound(nQuantity/1000000,0)
			cExt := AddString(cExt,NumStringH(nQuantity,.F.)) //прописью сколько триллионов / How many trillions of words
			If Mod(nQuantity,10) == 1 .And. Mod(nQuantity,100)!=11
				cExt := AddString(cExt, "триллион") //trillion - singular (1)
			ElseIf Mod(nQuantity,10) == 2 .And. Mod(nQuantity,100)!=12 .Or. Mod(nQuantity,10) == 3.And. Mod(nQuantity,100)!=13;
					.Or. Mod(nQuantity,10) == 4.And. Mod(nQuantity,100)!=14
				cExt := AddString(cExt, "триллиона") //trillion - plural (from 2 ~ to 4)
			Else
				cExt := AddString(cExt, "триллионов") //trillion - plural (from 5 ~ to 9)
			EndIf
			nNumber := round(nNumber - nQuantity * 1000000000000,0)
		EndIf
		
		If nNumber >= 1000000000
			nQuantity :=  noRound(nNumber/ 1000000,0)
			nQuantity := noRound(nQuantity/1000,0)
			cExt := AddString(cExt,NumStringH(nQuantity,.F.)) //прописью сколько миллиардов / How many billions of words
			If Mod(nQuantity,10) == 1 .And. Mod(nQuantity,100)!=11
				cExt := AddString(cExt, "миллиард") // billion - singular (1)
			ElseIf Mod(nQuantity,10) == 2 .And. Mod(nQuantity,100)!=12 .Or. Mod(nQuantity,10) == 3.And. Mod(nQuantity,100)!=13;
					.Or. Mod(nQuantity,10) == 4.And. Mod(nQuantity,100)!=14
				cExt := AddString(cExt, "миллиарда") // billions - plural (from 2 ~ to 4)
			Else
				cExt := AddString(cExt, "миллиардов") // billions - plural (from 5 ~ to 9)
			EndIf
			nNumber := round(nNumber - nQuantity * 1000000000,0)
		EndIf
		
		If nNumber >= 1000000
			nQuantity :=  noRound(nNumber/1000000,0)  //сколько миллионов	/ How many millions
			cExt := AddString(cExt,NumStringH(nQuantity,.F.)) //прописью сколько миллионов	/ How many millions of words
			If Mod(nQuantity,10) == 1 .And. Mod(nQuantity,100)!=11
				cExt := AddString(cExt, "миллион") // million - singular (1)
			ElseIf Mod(nQuantity,10) == 2 .And. Mod(nQuantity,100)!=12 .Or. Mod(nQuantity,10) == 3.And. Mod(nQuantity,100)!=13;
					.Or. Mod(nQuantity,10) == 4.And. Mod(nQuantity,100)!=14
				cExt := AddString(cExt, "миллиона") // millions - plural (from 2 ~ to 4)
			Else
				cExt := AddString(cExt, "миллионов") // millions - plural (from 5 ~ to 9)
			EndIf
			nNumber := round(nNumber - noRound(nNumber / 1000000,0) * 1000000,0) // для миллионов все сделали, далее нужно определить nQuantity тысяч / For millions all done, then you need to determine nQuantity
		EndIf
		
		If nNumber >= 1000
			nQuantity :=  noRound(nNumber/1000,0) //определить nQuantity тысяч	/ Define nQuantity thousands
			cExt := AddString(cExt,NumStringH(nQuantity,.T.)) //прописью тысячи	 / Thousands of words
			If Mod(nQuantity,10) == 1 .And. Mod(nQuantity,100)!=11
				cExt := AddString(cExt, "тысяча") // one thousand - singular (1)
			ElseIf Mod(nQuantity,10) == 2 .And. Mod(nQuantity,100)!=12 .Or. Mod(nQuantity,10) == 3.And. Mod(nQuantity,100)!=13;
					.Or. Mod(nQuantity,10) == 4.And. Mod(nQuantity,100)!=14
				cExt := AddString(cExt, "тысячи") // thousands - plural (from 2 ~ to 4)
			Else
				cExt := AddString(cExt, "тысяч") // thousands - plural (from 5 ~ to 9)
			EndIf
			nNumber := round(nNumber - noRound(nNumber / 1000,0) * 1000,0)
		EndIf
		
		If nNumber >= 0
			If cGender == "1"
				cExt := AddString(cExt, NumStringH(nNumber,.F.))
			ElseIf cGender == "2"
				cExt := AddString(cExt, NumStringH(nNumber,.T.))
			EndIf
		EndIf
	EndIf
	
	If firstUpper == .t.
		cExt :=  (UPPER(SUBSTR(cExt, 1, 1))+ SUBSTR(cExt, 2))//делает первую букву заглавной //makes the first letter uppercase
	EndIf
Return cExt

//возвращает строкове представление числа с разрядностью 3
// Returns a string representation of the number with the digit 3
Function NumStringH( nQuantity as numeric,lGender as logical)
	Local cNumber as character
	
	cNumber := ""
	
	If nQuantity >= 100
		cNumber := NumString(noRound(nQuantity/100,0)*100,lGender)
		nQuantity := nQuantity - noRound(nQuantity / 100,0) * 100
	EndIf
	
	If nQuantity >= 20
		cNumber     := addString(cNumber, NumString(noRound(nQuantity/10,0) * 10,lGender))
		nQuantity := nQuantity - noRound(nQuantity / 10,0) * 10
	EndIf
	
	cNumber := addString(cNumber, NumString(nQuantity,lGender))
	
Return cNumber

//возвращает строковое представление числа
// Returns a string representation of the number
Function NumString(nNum as numeric,lGender as logical)
	Local cNumStr as character
	If nNum == 100
		cNumStr := "сто"
	ElseIf nNum == 200
		cNumStr := "двести"
	ElseIf nNum == 300
		cNumStr := "триста"
	ElseIf nNum == 400
		cNumStr := "четыреста"
	ElseIf nNum == 500
		cNumStr := "пятьсот"
	ElseIf nNum == 600
		cNumStr := "шестьсот"
	ElseIf nNum == 700
		cNumStr := "семьсот"
	ElseIf nNum == 800
		cNumStr := "восемьсот"
	ElseIf nNum == 900
		cNumStr := "девятьсот"
	ElseIf nNum == 11
		cNumStr := "одиннадцать"
	ElseIf nNum == 12
		cNumStr := "двенадцать"
	ElseIf nNum == 13
		cNumStr := "тринадцать"
	ElseIf nNum == 14
		cNumStr := "четырнадцать"
	ElseIf nNum == 15
		cNumStr := "пятнадцать"
	ElseIf nNum == 16
		cNumStr := "шестнадцать"
	ElseIf nNum == 17
		cNumStr := "семнадцать"
	ElseIf nNum == 18
		cNumStr := "восемнадцать"
	ElseIf nNum == 19
		cNumStr := "девятнадцать"
	ElseIf nNum == 20
		cNumStr := "двадцать"
	ElseIf nNum == 30
		cNumStr := "тридцать"
	ElseIf nNum == 40
		cNumStr := "сорок"
	ElseIf nNum == 50
		cNumStr := "пятьдесят"
	ElseIf nNum == 60
		cNumStr := "шестьдесят"
	ElseIf nNum == 70
		cNumStr := "семьдесят"
	ElseIf nNum == 80
		cNumStr := "восемьдесят"
	ElseIf nNum == 90
		cNumStr := "девяносто"
	ElseIf nNum == 10
		cNumStr := "десять"
	ElseIf nNum == 9
		cNumStr := "девять"
	ElseIf nNum == 8
		cNumStr := "восемь"
	ElseIf nNum == 7
		cNumStr := "семь"
	ElseIf nNum == 6
		cNumStr := "шесть"
	ElseIf nNum == 5
		cNumStr := "пять"
	ElseIf nNum == 4
		cNumStr := "четыре"
	ElseIf nNum == 3
		cNumStr := "три"
	ElseIf nNum == 2
		cNumStr := IIf(lGender,"две","два")
	ElseIf nNum == 1
		cNumStr := IIf(lGender,"одна","один")
	ElseIf	nNum == 0
		cNumStr := ""
	EndIf
	
Return  cNumStr

//конкатенация двух строк
// Concatenation of two strings
Function addString(cString1 as character, cString2 as character)
	
	If cString1 == ""
		cFString := cString2
	ElseIf cString2 == ""
		cFString := cString1
	Else
		cFString := cString1 + " " + cString2
	EndIf
	
Return cFString

// примеры для тестовой программы
// Examples for the test program
User Function tdPropis()
	nStart = Seconds()
	
	/*tddPropis0(1201, "Одна тысяча двести один рубль 00 копеек","01")
	tddPropis0(1205, "Одна тысяча двести пять рублей 00 копеек","01")
	tddPropis0(10000005, "Десять миллионов пять рублей 00 копеек","01")
	tddPropis0(14, "Четырнадцать рублей 00 копеек","01")
	tddPropis0(12000, "Двенадцать тысяч рублей 00 копеек","01")
	tddPropis0(22000, "Двадцать две тысячи рублей 00 копеек","01")
	tddPropis0(22000.99, "Двадцать две тысячи рублей 99 копеек","01")
	tddPropis0(22001.99, "Двадцать две тысячи один рубль 99 копеек","01")
	tddPropis0(14000000, "Четырнадцать миллионов долларов 00 центов","02")
	tddPropis0(14654321, "Четырнадцать миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 00 копеек","01")
	tddPropis0(14654321.26, "Четырнадцать миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 26 копеек","01")
	tddPropis0(312300001, "Триста двенадцать миллионов триста тысяч один рубль 00 копеек","01")
	tddPropis0(422000002, "Четыреста двадцать два миллиона два рубля 00 копеек","01")
	tddPropis0(13000004, "Тринадцать миллионов четыре рубля 00 копеек","01")
	tddPropis0(33000002, "Тридцать три миллиона два рубля 00 копеек","01")
	tddPropis0(113000400301, "Сто тринадцать миллиардов четыреста тысяч триста один рубль 00 копеек","01")
	tddPropis0(33000000001, "Тридцать три миллиарда один рубль 00 копеек","01")
	tddPropis0(33000000001.99, "Тридцать три миллиарда один рубль 99 копеек","01")
	tddPropis0(9999991.99, "Девять миллионов девятьсот девяносто девять тысяч девятьсот девяносто один рубль 99 копеек","01")
	tddPropis0(104001, "Сто четыре тысячи один рубль 00 копеек","01")
	tddPropis0(331023014011, "Триста тридцать один миллиард двадцать три миллиона четырнадцать тысяч одиннадцать рублей 00 копеек","01")
	tddPropis0(121012, "Сто двадцать одна тысяча двенадцать рублей 00 копеек","01")
	tddPropis0(11011011011011, "Одиннадцать триллионов одиннадцать миллиардов одиннадцать миллионов одиннадцать тысяч одиннадцать рублей 00 копеек","01")
	tddPropis0(101101101010010, "Сто один триллион сто один миллиард сто один миллион десять тысяч десять рублей 00 копеек","01")
	tddPropis0(155122121133144, "Сто пятьдесят пять триллионов сто двадцать два миллиарда сто двадцать один миллион сто тридцать три тысячи сто сорок четыре доллара 00 центов","02")
	tddPropis0(999999, "Девятьсот девяносто девять тысяч девятьсот девяносто девять рублей 00 копеек","01")
	tddPropis0(999876543219991, "Девятьсот девяносто девять триллионов восемьсот семьдесят шесть миллиардов пятьсот сорок три миллиона двести девятнадцать тысяч девятьсот девяносто один рубль 00 копеек","01")
	tddPropis0(999999999991, "Девятьсот девяносто девять миллиардов девятьсот девяносто девять миллионов девятьсот девяносто девять тысяч девятьсот девяносто один рубль 00 копеек","01")
	tddPropis0(999999999991.21, "Девятьсот девяносто девять миллиардов девятьсот девяносто девять миллионов девятьсот девяносто девять тысяч девятьсот девяносто один рубль 21 копейка","01")
	tddPropis0(999987654321, "Девятьсот девяносто девять миллиардов девятьсот восемьдесят семь миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 00 копеек","01")
	tddPropis0(999987654321.32, "Девятьсот девяносто девять миллиардов девятьсот восемьдесят семь миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 32 копейки","01")
	tddPropis0(999999999999999, "Девятьсот девяносто девять триллионов девятьсот девяносто девять миллиардов девятьсот девяносто девять миллионов девятьсот девяносто девять тысяч девятьсот девяносто девять рублей 00 копеек","01")
	tddPropis0(14999999999999999.01, "Больше квадриллиона рублей 00 копеек","01")
	tddPropis0(1111111111111111999999999999999, "Больше квадриллиона рублей 00 копеек","01")
	tddPropis0(0.23, "Ноль рублей 23 копейки","01")
	tddPropis0(123.41 , "Сто двадцать три рубля 41 копейка","01")
	tddPropis0(999987654321.01, "Девятьсот девяносто девять миллиардов девятьсот восемьдесят семь миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 01 копейка","01")
	tddPropis0(99987654321.01, "Девяносто девять миллиардов девятьсот восемьдесят семь миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 01 копейка","01")
	tddPropis0(9987654321.01, "Девять миллиардов девятьсот восемьдесят семь миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 01 копейка","01")
	tddPropis0(987654321.01, "Девятьсот восемьдесят семь миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 01 копейка","01")
	tddPropis0(999987654321.91, "Девятьсот девяносто девять миллиардов девятьсот восемьдесят семь миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 91 копейка","01")
	tddPropis0(99987654321.91, "Девяносто девять миллиардов девятьсот восемьдесят семь миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 91 копейка","01")
	tddPropis0(9987654321.91, "Девять миллиардов девятьсот восемьдесят семь миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 91 копейка","01")
	tddPropis0(987654321.91, "Девятьсот восемьдесят семь миллионов шестьсот пятьдесят четыре тысячи триста двадцать один рубль 91 копейка","01")*/
	
	tddPropis0(1.01, "Один рубль 01 копейка","01")
	tddPropis0(2.02, "Два рубля 02 копейки","01")
	tddPropis0(5.07, "Пять рублей 07 копеек","01")
	tddPropis0(12, "Двенадцать рублей 00 копеек","01")
	tddPropis0(53, "Пятьдесят три рубля 00 копеек","01")
	tddPropis0(100, "Сто рублей 00 копеек","01")
	tddPropis0(271, "Двести семьдесят один рубль 00 копеек","01")
	tddPropis0(281, "Двести восемьдесят один рубль 00 копеек","01")
	tddPropis0(1281, "Одна тысяча двести восемьдесят один рубль 00 копеек","01")
	tddPropis0(7281, "Семь тысяч двести восемьдесят один рубль 00 копеек","01")
	
	tddPropis0(1.01, "Один доллар 01 цент","02")
	tddPropis0(2.02, "Два доллара 02 цента","02")
	tddPropis0(5.07, "Пять долларов 07 центов","02")
	tddPropis0(12, "Двенадцать долларов 00 центов","02")
	tddPropis0(53, "Пятьдесят три доллара 00 центов","02")
	tddPropis0(100, "Сто долларов 00 центов","02")
	
	tddPropis0(1.01, "Одна крона 01 эре","06")
	tddPropis0(2.02, "Две кроны 02 эре","06")
	tddPropis0(5.07, "Пять крон 07 эре","06")
	tddPropis0(12, "Двенадцать крон 00 эре","06")
	tddPropis0(53, "Пятьдесят три кроны 00 эре","06")
	tddPropis0(100, "Сто крон 00 эре","06")
	
	nElapsed = Seconds() - nStart
	
	conout( "Process time: " + LTrim( Str( nElapsed ) ) + " seconds" )
	
Return nil

//программа для тестироadminвания
//Function for testing
Function tddPropis0(nNumber as numeric,sPropis as character,cCurCode as character )
	Local cPropis0 as character
	Local aAreaCTO as array
	Local cGender as character
	
	aAreaCTO := CTO->(GetArea())
	dbSelectArea("CTO")
	CTO->(dbSetOrder(1))
	If  dbSeek ( xFilial("CTO")+cCurCode, .T.)
		cGender:=CTO->CTO_UNIGEN
	EndIf
	cPropis0 := RU99X01(nNumber,.t.,cGender)+ " "+ Currency(nNumber,1,cCurCode)+" "+IIf(Decimal(nNumber)<10,"0"+STR(Decimal(nNumber),1),STR(Decimal(nNumber),2))+" "+ Currency(nNumber,2,cCurCode)
	conout(IIf(cPropis0==sPropis,"OK  :","FAIL:") + STR(nNumber) + "=[" + cPropis0  + "]")
	If cPropis0!=sPropis
		conout("GOOD:"+ STR(nNumber) + "=[" + sPropis + "]")
		
	EndIf
	RestArea( aAreaCTO )	
Return nil

//склонение валюты(Curren = рубли[1],копейки[2])
//currency decline(Curren = рубли[1],копейки[2])
Function Currency(nNumber as numeric,nCurren as numeric, cCurCode as character )//CTO->CTO_MOEDA
	Local cCurRub as character
	Local cCurKop as character
	Local cResult as character
	Local cUnisin as character
	Local cUniplu as character
	Local cUnplu2 as character
	Local aAreaCTO as array
	
	aAreaCTO := CTO->(GetArea())
	dbSelectArea("CTO")
	CTO->(dbSetOrder(1))
	If  dbSeek ( xFilial("CTO")+cCurCode, .T.)
		cUnisin:= CTO->CTO_UNISIN
		cUniplu:= CTO->CTO_UNIPLU
		cUnplu2:= CTO->CTO_UNPLU2
		cDecsin:= CTO->CTO_DECSIN
		cDecplu:= CTO->CTO_DECPLU
		cDeplu2:= CTO->CTO_DEPLU2
	EndIf
	cCurRub 		:= ""
	cCurKop 		:= ""
	cResult			:= ""
	
	If nCurren == 1
		nNumber := DEC_CREATE(nNumber,20,2)
		If noround(DEC_Mod(nNumber,DEC_CREATE( 10, 20, 2 )),0) == 1.And. noround(Mod(nNumber,DEC_CREATE( 100, 20, 2 )),0)!=11
			cCurRub += AllTrim(cUnisin)//"рубль"  // 1 ruble CTO->CTO_UNISIN
		ElseIf noround(Mod(nNumber,DEC_CREATE( 10, 20, 2 )),0) == 2 .And. noround(Mod(nNumber,DEC_CREATE( 100, 20, 2 )),0)!=12;
				.Or. noround(Mod(nNumber,DEC_CREATE( 10, 20, 2 )),0) == 3.And. noround(Mod(nNumber,DEC_CREATE( 100, 20, 2 )),0)!=13;
				.Or. noround(Mod(nNumber,DEC_CREATE( 10, 20, 2 )),0) == 4.And. noround(Mod(nNumber,DEC_CREATE( 100, 20, 2 )),0)!=14
			cCurRub += AllTrim(cUniplu)//"рубля" // rubles - from 2 to 4 CTO->CTO_UNIPLU
		Else
			cCurRub += AllTrim(cUnplu2)//"рублей" // rubles - from 5 to 9 CTO->CTO_UNPLU2
		EndIf
		cResult:= cCurRub
	ElseIf nCurren == 2
		nNumber := DEC_CREATE(nNumber*100,20,2)
		If noround(DEC_Mod(nNumber,DEC_CREATE( 10, 20, 2 )),0) == 1.And. noround(Mod(nNumber,DEC_CREATE( 100, 20, 2 )),0)!=11
			cCurKop += AllTrim(cDecsin)//"копейка" // 1 penny CTO->CTO_DECSIN
		ElseIf noround(Mod(nNumber,DEC_CREATE( 10, 20, 2 )),0) == 2 .And. noround(Mod(nNumber,DEC_CREATE( 100, 20, 2 )),0)!=12;
				.Or. noround(Mod(nNumber,DEC_CREATE( 10, 20, 2 )),0) == 3.And. noround(Mod(nNumber,DEC_CREATE( 100, 20, 2 )),0)!=13;
				.Or. noround(Mod(nNumber,DEC_CREATE( 10, 20, 2 )),0) == 4.And. noround(Mod(nNumber,DEC_CREATE( 100, 20, 2 )),0)!=14
			cCurKop += AllTrim(cDecplu)//"копейки" // penny from 2 to 4 CTO->CTO_DECPLU
		Else
			cCurKop += AllTrim(cDeplu2)//"копеек" // penny from 5 to 9 CTO->CTO_DEPLU2
		EndIf
		cResult:= cCurKop
	EndIf
	RestArea( aAreaCTO )
Return cResult

//считает копейки
//He considers penny (cents)
Function Decimal(nNumber as numeric)
	Local nPenny as numeric
	nPenny := 0
	nNumber := nNumber*100
	nPenny := round(Mod(nNumber,100),0)
	If nPenny==100
		nPenny:=0
	EndIf
Return nPenny

//merge branch 12.1.19