#include 'protheus.ch'


//validation OGRN. By SA

function RU99X01OGRN(cInput,cType)
local lRet as logical
local nSize as integer

nSize := len(allTrim(cInput))
lRet := .f.

if cType == "1" .and. nSize == 13
	lRet := .t.
endif

if cType == "2" .and. nSize == 15
	lRet := .t.
endif

return lRet

//validation OKPO. By SA

function RU99X01OKPO(cInput,cType)
local lRet as logical
local nSize as integer

nSize := len(allTrim(cInput))
lRet := .f.

if cType == "1" .and. nSize == 8
	lRet := .t.
endif

if cType == "2" .and. nSize == 10
	lRet := .t.
endif

return lRet


//validation inn. 07.09.2017 b4. autor Nikitenko Artem.

function RU99X01INN(sInputInn,sFaceUG)

local aInn as array 
local nLongInn as integer 
local nModChek as integer 
local nCount1 as integer 
local nCount2 as integer 
local nValAmount as integer 
local aValidList as array 
local nAmountTFV as integer 
local lRet as logical

nLongInn := 0
nModChek := 0
nValAmount := 0
nAmountTFV := 0
aInn := array(12)
aValidList := {0,3,7,2,4,10,3,5,9,4,6,8,0}

nLongInn := (len(allTrim(sInputInn)))
if sFaceUG=="3"
	lRet := .T.
else
	if nLongInn != 0
		if nLongInn < 10 .or. nLongInn == 11 .or. nLongInn > 12
			Help( " ", 1, "FLRU99X01_VINN" ) //"False inn- bed long inn."
			lRet := .F.
			nModChek:=2
		else
			if nLongInn<=10 .and. sFaceUG=="2"
				nAmountTFV:=1
				nModChek:=1
			else
				if nLongInn=12 .and. sFaceUG=="1"
					nAmountTFV:=1
					nModChek:=0
				else
   					Help( " ", 1, "FLRU99X01_VINN" ) //"False inn - The specified type inn does not match the possible inn.")
					nModChek:=2
					lRet :=  .F.
				endif
			endif
			for nCount1:=1+nModChek to 2 step +1
				
				nValAmount:=0
		
				for nCount2 := 1 to nLongInn step +1 
					aInn [nCount2] := (NOROUND(val(alltrim(Substr(sInputInn,nCount2,1))), 0)) 
					if nCount2<(nLongInn) 
						nValAmount := nValAmount + int(aInn[nCount2]) * aValidList[nCount2-nCount1+3+nModChek*2]
					endif
					if nCount2=nLongInn+nCount1-2 
						if  aInn[nCount2] == ((nValAmount%11)%10) 
							nAmountTFV:=nAmountTFV+1
						else
							nAmountTFV:=nAmountTFV-1 
						ENDIF
					Endif
				Next nCount2
			Next nCount1
			if (nAmountTFV < 2) .and. (nModChek != 2)
 				Help( " ", 1, "FLRU99X01_VINN" ) //"False inn"
				lRet := .F.
			endif
		endif
		if nAmountTFV==3 .and. nLongInn==12 //"True inn"
			lRet := .T.
		else
			if nAmountTFV==2 .and. nLongInn==10 //"True inn"
				lRet :=  .T.
			endif
		endif
	else
		lRet :=  .T.
	endif
endif

return lRet

//merge branch 12.1.19