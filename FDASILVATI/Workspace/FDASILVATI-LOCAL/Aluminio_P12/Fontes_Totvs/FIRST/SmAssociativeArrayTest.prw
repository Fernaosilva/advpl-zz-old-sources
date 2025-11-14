//#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Main Function SmAsocArrTst()
Local tst := .Array(#)
Local cJson
Local cJson2
Local oJson
Local nSecs

.tst[#"PROP1"] := 1


ConOut( .tst[#"PROP1"] )


.tst[#"PROP1"] -= 1

ConOut( .tst[#"PROP1"] )

.tst[#"PROP1"]++

.tst[#"PROP1"]+= 3

ConOut( .tst[#"PROP1"] )

.tst[#"PROP2"] := .Array(#)

.tst[#"PROP2", "SUBPROP1"] := .Array(#)

.tst[#"PROP2", "SUBPROP1", "SUBSUBPROP1"] := 0

.tst[#"PROP2", "SUBPROP1", "SUBSUBPROP1"] += 4

ConOut(.tst[#"PROP2", "SUBPROP1", "SUBSUBPROP1"])

cJson := '{"teste": {"prop1": "val1", "prop2": "val2"}}'
nSecs := Seconds()

SmJson2Obj(cJson, @oJson)

ConOut("JSON2OBJ: " + cvalToChar(Seconds() - nSecs))

nSecs := Seconds()
cJson2 := SmObj2Json(oJson)

ConOut("OBJ2JSON: " + cvalToChar(Seconds() - nSecs))
nSecs := Seconds()

SmJson2AS(cJson, @oJson)
ConOut("JSON2AS: " + cvalToChar(Seconds() - nSecs))

nSecs := Seconds()
cJson2 := SmAS2Json(oJson)

ConOut("AS2JSON: " + cvalToChar(Seconds() - nSecs))
ConOut("JSON: " + cJson2)

Return

