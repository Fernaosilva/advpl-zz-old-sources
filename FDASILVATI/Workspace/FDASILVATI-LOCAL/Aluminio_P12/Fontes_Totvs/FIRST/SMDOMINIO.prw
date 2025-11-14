#INCLUDE "Protheus.ch"
#INCLUDE "sdic.ch"
#Include "TOTVS.CH"
#include "Fileio.ch"

/*/{Protheus.doc} SMDOMINIO
Gera o arquivo de exportação do software DOMINIO

@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Function SMDOMINIO()

Static nCodSequen := 0
Local cPerg := "DOMINI"
Local aPerg := SmPergunte(cPerg)
Local aContas := {}
Local aSequen := {}
Local aTemp := {}
Local nI := 0
Local cRet := ""
Local lOK := .F.
local nHandle
Local cName := "DOMINIO" + DTOS(DATE())+ SUBSTR(TIME(), 1, 2) + ;
					SUBSTR(TIME(), 4, 2) + SUBSTR(TIME(), 7, 2) + ".txt"
Local lFaz := .T.
Local lPerg := Pergunte(cPerg,.T.)
Local cFilDe := ""
Local cFilAte := ""

If lPerg
	DbSelectArea("CT2")
	If MV_PAR03 == 1
		ApplyFilter("DTOS(CT2_DATA) >= '" + DTOS(MV_PAR01) + ;
						"' .AND. DTOS(CT2_DATA) <= '" + DTOS(MV_PAR02) + "'")
	Else
		cFilDe := LEFT(MV_PAR04,2)
		cFilAte := LEFT(MV_PAR05,2)
		ApplyFilter("LEFT(CT2_FILIAL,2) >= '" + cFilDe + "' .And. LEFT(CT2_FILIAL,2) <= '";
				+ cFilAte + "' .And. DTOS(CT2_DATA) >= '" + DTOS(MV_PAR01) + ;
				"' .AND. DTOS(CT2_DATA) <= '" + DTOS(MV_PAR02) + "'")
	EndIf
	CT2->( DbSetOrder(1) )
	CT2->( DbGoTop() )
	If EOF()
		SMHELP(2,"FILTRO","Nenhum registro selecionado.","Por favor, altere os parâmetros de busca.")
		lFaz := .F.
	Else
		While !( EOF() )
			If !EMPTY(CT2_CHAVE) .AND. MV_PAR03 == 2
				IF LEN(ALLTRIM(LEFT(CT2_CHAVE,4))) > 2
					If LEFT(CT2_CHAVE,4) > MV_PAR05 .OR. LEFT(CT2_CHAVE,4) < MV_PAR04
						CT2->(DbSKip())
						Loop
					EndIf
				EndIF
			EndIf
			AADD(aContas, {CT2_DATA, CT2->( RECNO() ), CT2_DEBITO, CT2_CREDIT, Alltrim(TRANSFORM(CT2_VALOR,"@E 99,999,999,999,999.99 ")), CT2_SEQUEN, IIF(CT2_DC == "1", "Débito", "Crédito"), CT2_FILIAL ,TrataHist(Alltrim(CT2_HIST))} )
			DBSkip()
		End
		aContas := ShowSet(aContas, { "Data", "Número do Registro", "Conta Débito", "Conta Crédito", "Valor","Registro", "Tipo" ,"Filial" ,"Histórico" }, "Lançamento Contábil", 1)
		lOK := VerificaSaldos(aContas)
		If !EMPTY(aContas) .AND. lOK
			cRet := AddField1(aContas)
			For nI := 1 To Len(aContas)
				If ASCAN(aSequen,aContas[nI][6]) == 0
					AADD(aSequen,aContas[nI][6])
					cRet += AddField2(aContas,aContas[nI][6],aContas[nI][1])
					aTemp := SplitArray(aContas,aContas[nI][6])
					cRet += AddField3(aTemp[1], aContas)
					cRet += AddField5(aTemp)
				EndIf
			Next
			cRet += AddField99()
		Else
			If EMPTY(aContas)
				SMHELP(2,"FILTRO","Nenhum registro selecionado.","Por favor, verifique os arquivos selecionados.")
			EndIf
			lFaz := .F.
		EndIf
	EndIf
EndIf


If lFaz .AND. lPerg
	MakeDir2(ALLTRIM(MV_PAR11))
	nHandle := FCREATE(ALLTRIM(MV_PAR11) + cName)
	
	IF nHandle = -1
		SMHELP(2,"ARQERROR","Erro ao criar arquivo.","ERRO: " + ALLTRIM(Str(Ferror())))
	ELSE
		FWrite(nHandle, cRet)
		FClose(nHandle)
		MsgInfo("Arquivo " + ALLTRIM(MV_PAR11) + cName +" criado com sucesso. "+;
					"Verifique a pasta " + ALLTRIM(MV_PAR11))
	ENDIF
EndIf

Return

/*/{Protheus.doc} AddField1
Adiciona os dados do registro tipo 1

@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function AddField1(aContas)
Local cRet := ""
Local aArea := GetArea()
Local aCadFil := FWFilManut( cFilAnt )
Local cFilCnpj := smJustDig(AllTrim(aCadFil[3][1][4]))
Local cDtInic := DTOS(aContas[1][1])
Local cDtFinal := DTOS(aContas[Len(aContas)][1])

cRet += "01" 						//Identificador
cRet += SmJustDig(MV_PAR06)		//Código da Empresa
cRet += cFilCnpj					//CNPJ
cRet += FormataData(cDtInic)	//Dt Inicial dos Lançamentos
cRet += FormataData(cDtFinal)	//Dt Final dos Lançamentos
cRet += "N"						//Valor Fixo N
cRet += SmJustDig(MV_PAR07)		//Tipo de Nota
cRet += "00000"					//Constante 00000
cRet += SmJustDig(MV_PAR08)		//Sistema
cRet += "17"						//Constante 17
cRet += CRLF

RestArea(aArea)

Return cRet

/*/{Protheus.doc} FormataData
Formata a data para o tipo aceito no arquivo

@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function FormataData(uData)
If VALTYPE(uData) == 'D'
	uData := DTOS(uData)
EndIf

Return RIGHT(uData,2) + "/" + SUBSTR(uData,5,2) + "/" + LEFT(uData,4)

/*/{Protheus.doc} AddField2
Adiciona os dados do registro tipo 2

@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function AddField2(aContas, nSequen, dData)
Local cRet := ""

cRet += "02"									//Identificador
cRet += AddSequencial()						//Número Sequencial
cRet += AnalisaConta(aContas, nSequen)		//Tipo
cRet += FormataData(dData)					//Data
cRet += MV_PAR09								//Usuário
cRet += Space(100)							//Brancos
cRet += CRLF

Return cRet

/*/{Protheus.doc} AddSequencial
Número sequencial dos registros

@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function AddSequencial()
nCodSequen++

Return STRZERO(nCodSequen,7)

/*/{Protheus.doc} AnalisaContas
Retorna o tipo dos dado do lote

@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function AnalisaContas(aContas, nSequen)
Local cRet := "X"
Local nI := 0
Local nCredit := 0
Local nDebit := 0

For nI := 1 To Len(aContas)
	If aContas[nI][6] == nSequen
		If aContas[nI][7] == "Débito"
			nDebit++
		Else
			nCredit++
		EndIf
	EndIf
Next

If nDebit == 1 .and. nCredit > 1
	cRet := "D"
ElseIf nDebit > 1 .and. nCredit == 1
	cRet := "C"
ElseIf nDebit > 1 .and. nCredit > 1
	cRet := "V"
EndIf

Return cRet

/*/{Protheus.doc} SplitArray
Quebra o array com todas as contas em um sub-array
@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function SplitArray(aArray, cReg)
Local aRet := {}
Local nI := 0

For nI := 1 to Len(aArray)
	If aArray[nI][6] == cReg
		AADD(aRet, {aArray[nI][1], aArray[nI][2], aArray[nI][3], aArray[nI][4], aArray[nI][5], aArray[nI][6], aArray[nI][7], aArray[nI][8]})
	EndIf
Next

Return aRet

/*/{Protheus.doc} AddField3
Adiciona os dados do registro tipo 3

@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function AddField3(aContas, aSelect)
Local cRet := ""
Local aArea := GetArea()
Local nX := 0
Local nZ := 0
Local aDebitos := {}
Local aCreditos := {}

DbSelectArea("CT2")
DbSetOrder(1)
DBGoTop()
ApplyFilter("CT2_FILIAL == '" + aContas[8] + "' .And. CT2_SEQUEN == '" + aContas[6] + ;
			"' .AND. DTOS(CT2_DATA) == '" + DTOS(aContas[1]) + "'")

While ( !EOF() )
	IF CT2_DC == "1"
		For nZ := 1 to LEN(aSelect)
			If CT2->( RECNO() ) == aSelect[nZ][2]
				AADD(aDebitos,{CT2_VALOR, CT2_DEBITO, CT2_HIST})
				Exit
			EndIf
		Next
	Else
		For nZ := 1 to LEN(aSelect)
			If CT2->( RECNO() ) == aSelect[nZ][2]
				AADD(aCreditos,{CT2_VALOR,CT2_CREDITO,CT2_HIST})
				Exit
			EndIf
		Next
	EndIf
	CT2->( DbSkip() )
End

If LEN(aDebitos) != Len(aCreditos)
	ArrayFix(@aDebitos, @aCreditos)
EndIf

ASORT(aCreditos, , , { | x,y | x[1] > y[1] } )
ASORT(aDebitos , , , { | x,y | x[1] > y[1] } )

//Neste momento, espera-se que LEN(aCreditos) = LEN(aDebitos)
For nX := 1 to LEN(aCreditos)
	cRet += "03"															//Identificador
	cRet += AddSequencial()												//Número Sequencial
	cRet += STRZERO(VAL(smJustDig(Alltrim(aDebitos[nX][2]))),7)		//Conta Débito
	cRet += STRZERO(VAL(smJustDig(Alltrim(aCreditos[nX][2]))),7)	//Conta Crédito
	cRet += StrZero(aDebitos[nX][1] * 100,15)							//Valor do lançamento
	cRet += "0000000"
	If Alltrim(aDebitos[nX][3]) != Alltrim(aCreditos[nX][3])
		cRet += TrataHist(ALLTRIM(aDebitos[nX][3])) + " / " + TrataHist(ALLTRIM(aCreditos[nX][3]))
		cRet += Space(509 - ( LEN(TrataHist(ALLTRIM(aDebitos[nX][3]))) + LEN(TrataHist(ALLTRIM(aCreditos[nX][3]))) ))
	Else
		cRet += TrataHist(ALLTRIM(aDebitos[nX][3]))
		cRet += Space(512 - LEN(TrataHist(ALLTRIM(aDebitos[nX][3]))))
	EndIf
	cRet += MV_PAR10														//Código da Matriz ou Filial
	cRet += Space(100)													//Brancos
	cRet += CRLF
Next

RestArea(aArea)
Return cRet

/*/{Protheus.doc} VerificaSaldos
Verifica se os saldos de Débito e Crédito.
@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function VerificaSaldos(aContas)
Local lRet := .T.
Local nX := 0
Local nValor := 0

For nX := 1 to LEN(aContas)
	IF aContas[nX][7] == "Débito"
		nValor += VAL(STRTRAN(StrTran(aContas[nX][5],".",""),",","."))
	Else
		nValor -= VAL(STRTRAN(StrTran(aContas[nX][5],".",""),",","."))
	EndIf
Next

If !EMPTY(nValor)
	SMHELP(2,"TOTAIS","Os Totais de Débito e Crédito não conferem","Por favor, verifique os arquivos selecionados.")
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} AddField99
Adiciona os dados do registro tipo 99
@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function AddField99()
Local cRet := ""

cRet += "99"					//Identificador
cRet += REPLICATE("9",98)	//Finalizador
cRet += CRLF

Return cRet

/*/{Protheus.doc} AddField5
Adiciona os dados do registro tipo 5
@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function AddField5(aTemp)
Local cRet := ""
Local nVal := ValorTemp(aTemp)
Local nVal2 := nVal
Local nValor := 0
Local aArea := GetArea()
Local aAreaSDE := SDE->(GetArea())
Local lRat	:= .F.
Local cChave := ""
Local aRat := {}
Local nX := 0

ASORT(aTemp, , , { | x,y | x[2] < y[2] } )
DbSelectArea("CT2")
DbGoTop()
DbGoTo(aTemp[1][2])
While CT2->(RECNO()) < aTemp[LEN(aTemp)][2]
	If !EMPTY(CT2->CT2_CHAVE)
		lRat := .T.
		cChave := CT2->CT2_CHAVE
		Exit
	EndIf
	CT2->(DbSkip())
End

If !lRat
	cRet += "05"											//Identificador
	cRet += AddSequencial()								//Sequencial
	cRet += REPLICATE("0",14)							//Centro de Custo. Não tem no FIRST, enviamos apenas zero
	cRet += StrZero(nVal * 100,15)		//Valor total da movimentação
	cRet += Space(100)									//Brancos
	cRet += CRLF
Else
	aRat := {}
	aRat := ArrayRateio(cChave,Alltrim(CT2->CT2_ROTINA))	
	If EMPTY(aRat)
		cRet += "05"											//Identificador
		cRet += AddSequencial()								//Sequencial
		cRet += REPLICATE("0",14)							//Centro de Custo. Não tem no FIRST, enviamos apenas zero
		cRet += StrZero(nVal * 100,15)						//Valor total da movimentação
		cRet += Space(100)									//Brancos
		cRet += CRLF
	Else
		For nX := 1 TO LEN(aRat)
			cRet += "05"
			cRet += AddSequencial()
			cRet += Alltrim(aRat[nX][3]) + REPLICATE("0",7 - LEN(Alltrim(aRat[nX][3])))
			cRet += Alltrim(aRat[nX][3]) + REPLICATE("0",7 - LEN(Alltrim(aRat[nX][3])))
			If nX != LEN(aRat)
				nVal -= (nVal2 * (aRat[nX][2] / 100) )
				cRet += StrZero((nVal2 * (aRat[nX][2] / 100) ) * 100,15)
			Else
				cRet += StrZero(nVal * 100,15)
			EndIf
			cRet += Space(100)					
			cRet += CRLF
		Next
	EndIf
EndIf

RestArea(aAreaSDE)
RestArea(aArea)
Return cRet

/*/{Protheus.doc} ValorTemp
Valor total dos registros selecionados.
@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function ValorTemp(aTemp)
Local nX := 0
Local nValor := 0

For nX := 1 to LEN(aTemp)
	IF aTemp[nX][7] == "Débito"
		nValor += VAL(STRTRAN(STRTRAN(aTemp[nX][5],"."),",","."))
	EndIf
Next

Return nValor

/*/{Protheus.doc} ArrayFix
Ajusta o sub-array.
@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function ArrayFix(aDebitos, aCreditos)
/*
CASO 1) N para 1

			input												output
Debitos			Créditos			--->   Débitos				Créditos
150 reais A		250 reais C				150 reais A			150 reais C
100 reais B									100 reais B			100 reais C


CASO 2) N para N
			
			input												output
Debitos			Créditos			--->   Débitos				Créditos
150 reais A		250 reais C				150 reais A			150 reais C
100 reais B		350 reias F				100 reais B			100 reais C
300 reais D									300 reais D			300 reais F
 50 reais E									 50 reais E			 50 reais F
*/

If LEN(aDebitos) > LEN(aCreditos)
	ArrayFix2(@aDebitos, @aCreditos)
Else
	ArrayFix2(@aCreditos, @aDebitos)
EndIf

Return

/*/{Protheus.doc} ArrayFix2
Ajusta o sub-array.
@author Mateus Boiani
@since 04/07/2016
@version 1.0
/*/
Static Function ArrayFix2(aMaior, aMenor)
Local nX := 0
Local nK := 1
Local nY := 0
Local nN := 0
Local aTemp := {}
Local aAuxMaior := {}
Local aAuxMenor := {}
Local lAlt := .F.
//[1] CT2_VALOR
//[2] CT2_DEBITO
//[3] CT2_HIST

ASORT(aMaior, , , { | x,y | x[1] > y[1] } )
ASORT(aMenor, , , { | x,y | x[1] > y[1] } )
	
//Primeiro, adiciona as posições no Array menor até ele ficar do mesmo tamanho do maior
While LEN(aMenor) < LEN(aMaior)
	AADD(aMenor, {0,"",""})
End

//Agora é necessário agrupar o valor por Conta no array menor.
For nX := 1 to LEN(aMenor)
	IF ASCAN(aTemp,aMenor[nX][2]) == 0
		AADD(aTemp,{aMenor[nX][1],aMenor[nX][2],aMenor[nX][3]})
	Else
		aTemp[(ASCAN(aTemp,aMenor[nX][2]))][1] += aMenor[nX][1]
	EndIf
Next

//Replicar os valores
For nX := 1 TO LEN(aMaior)
	aMenor[nX][1] := aMaior[nX][1]
Next

//Agora é necessário informar a Conta e o Histórico corretamente, salvos no aTemp
For nX := 1 TO LEN(aMenor)
	aTemp[nK][1] -= aMenor[nX][1]
	If aTemp[nK][1] < 0
		For nN := 1 to LEN(aMaior)
			If aMaior[nN][1] - aTemp[nK][1] > 0
				aMaior[nN][1] += aTemp[nK][1]
				AADD(aMaior, {(aTemp[nK][1] * (-1)),aMaior[nN][2],aMaior[nN][3]})
				For nY := 1 to LEN(aMenor)
					If aMenor[nY][1] - aTemp[nK][1] > 0
						aMenor[nY][1] += aTemp[nK][1]
						AADD(aMenor, {(aTemp[nK][1] * (-1)),aMenor[nY][2],aMenor[nY][3]})
						Exit
					EndIf
				Next
				nK++
				Exit
			EndIf
		Next
	EndIf
	aMenor[nX][2] := aTemp[nK][2]
	aMenor[nX][3] := aTemp[nK][3]
	If EMPTY(aTemp[nK][1]) .AND. LEN(aTemp) >= (nK + 1) .AND. !EMPTY(aTemp[(nK + 1)][2])
		nK++
	EndIf
Next

For nX := 1 TO LEN(aMenor)
	If aMenor[nX][1] < 0
		lAlt := .T.
		For nK := 1 TO LEN(aMenor)
			If (aMenor[nK][1] + aMenor[nX][1]) > 0 .AND. aMenor[nK][3] == aMenor[nX][3]
				aMenor[nK][1] += aMenor[nX][1]
				aMenor[nX][1] := 0
			EndIf
		Next
	EndIf
Next

For nX := 1 TO LEN(aMaior)
	If aMaior[nX][1] < 0
		lAlt := .T.
		For nK := 1 TO LEN(aMaior)
			If (aMaior[nK][1] + aMaior[nX][1]) > 0 .AND. aMaior[nK][3] == aMaior[nX][3]
				aMaior[nK][1] += aMaior[nX][1]
				aMaior[nX][1] := 0
			EndIf
		Next
	EndIf
Next


If lAlt
	ASORT(aMaior, , , { | x,y | x[1] > y[1] } )
	ASORT(aMenor, , , { | x,y | x[1] > y[1] } )
	For nX := 1 TO LEN(aMaior)
		If aMaior[nX][1] != 0
			AADD(aAuxMaior, aMaior[nX])
		EndIf
	Next
	For nX := 1 TO LEN(aMenor)
		If aMenor[nX][1] != 0
			AADD(aAuxMenor, aMenor[nX])
		EndIf
	Next
	aMaior := {}
	aMenor := {}
	aMaior := ACLONE(aAuxMaior)
	aMenor := ACLONE(aAuxMenor)
EndIf

Return

/*/{Protheus.doc} ArrayRateio
Monta o array com os rateios da SDE.
@author Mateus Boiani
@since 22/02/2017
@version 1.0
/*/
Static Function ArrayRateio(cChave,cRotina)
Local aRat := {}
Local nRat := 0
Local aArea := GetArea()

cChave :=  LEFT(cChave,2) + "  " + SUBSTR(cChave,5) //SDE não está em nenhum compartilhamento >:(

DBSelectArea("SDE")
DBSetOrder(1) //DE_FILIAL+DE_DOC+DE_SERIE+DE_PESSOA+DE_TIPO+DTOS(DE_EMISSAO)+DE_PARCITE+DE_ITEM

If cRotina == "SM4M030"
	DbSeek(LEFT(cChave,22),.T.)
	While SDE->DE_FILIAL == LEFT(cChave,4) .AND. SDE->DE_PESSOA == SUBSTR(cChave,17,6) .AND.;
			SDE->DE_DOC == SUBSTR(cChave,5,9) .AND. SDE->DE_SERIE == SUBSTR(cChave,14,3)
		IF Alltrim(SDE->DE_ORIGEM) == "SM4M030"
			If EMPTY(aRat)
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			ElseIf aScan(aRat, { |X| X[1] == SDE->DE_ITEM}) == 0
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			EndIf
			SDE->(DbSkip())
			If nRat >= 100
				Exit
			EndIf
		Else
			SDE->(DbSkip())
		EndIf
	End
ElseIf cRotina == "SM2M040"
	DbSeek(LEFT(cChave,22),.T.)
	While SDE->DE_FILIAL == LEFT(cChave,4) .AND. SDE->DE_PESSOA == SUBSTR(cChave,17,6) .AND.;
			SDE->DE_DOC == SUBSTR(cChave,5,9) .AND. SDE->DE_SERIE == SUBSTR(cChave,14,3)
		IF Alltrim(SDE->DE_ORIGEM) == "SM2M040"
			If EMPTY(aRat)
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			ElseIf aScan(aRat, { |X| X[1] == SDE->DE_ITEM}) == 0
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			EndIf
			SDE->(DbSkip())
			If nRat >= 100
				Exit
			EndIf
		Else
			SDE->(DbSkip())
		EndIf
	End
ElseIf cRotina == "SM1M010"
	DBseek(LEFT(cChave,13) + SUBSTR(cChave,23,3) + SUBSTR(cChave,17,6), .T.)
	While SDE->DE_FILIAL == LEFT(cChave,4) .AND. SDE->DE_PESSOA == SUBSTR(cChave,17,6) .AND.;
			SDE->DE_DOC == SUBSTR(cChave,5,9) .AND. SDE->DE_SERIE == SUBSTR(cChave,23,3)
		IF Alltrim(SDE->DE_ORIGEM) == "SM1M010"
			If EMPTY(aRat)
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			ElseIf aScan(aRat, { |X| X[1] == SDE->DE_ITEM}) == 0
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			EndIf
			SDE->(DbSkip())
			If nRat >= 100
				Exit
			EndIf
		Else
			SDE->(DbSkip())
		EndIf
	End
ElseIf cRotina == "SM1M020"
	DBseek(LEFT(cChave,13) + SUBSTR(cChave,23,3) + SUBSTR(cChave,17,6), .T.)
	While SDE->DE_FILIAL == LEFT(cChave,4) .AND. SDE->DE_PESSOA == SUBSTR(cChave,17,6) .AND.;
			SDE->DE_DOC == SUBSTR(cChave,5,9) .AND. SDE->DE_SERIE == SUBSTR(cChave,23,3)
		IF Alltrim(SDE->DE_ORIGEM) == "SM1M020"
			If EMPTY(aRat)
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			ElseIf aScan(aRat, { |X| X[1] == SDE->DE_ITEM}) == 0
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			EndIf
			SDE->(DbSkip())
			If nRat >= 100
				Exit
			EndIf
		Else
			SDE->(DbSkip())
		EndIf
	End
ElseIf cRotina == "SM1M030"
	DbSeek(LEFT(cChave,13), .T.)
	While SDE->DE_FILIAL == LEFT(cChave,4) .AND. SDE->DE_PESSOA == "      " .AND.;
			SDE->DE_DOC == SUBSTR(cChave,5,9) .AND. SDE->DE_SERIE == "   "
		IF Alltrim(SDE->DE_ORIGEM) == "SM1M030" .AND. DE_TIPO == " "
			If EMPTY(aRat)
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			ElseIf aScan(aRat, { |X| X[1] == SDE->DE_ITEM}) == 0
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			EndIf
			SDE->(DbSkip())
			If nRat >= 100
				Exit
			EndIf
		Else
			SDE->(DbSkip())
		EndIf
	End
ElseIf cRotina == "SM1M090"
	DBseek(LEFT(cChave,13) + SUBSTR(cChave,23,3) + SUBSTR(cChave,17,6), .T.)
	While SDE->DE_FILIAL == LEFT(cChave,4) .AND. SDE->DE_PESSOA == SUBSTR(cChave,17,6) .AND.;
			SDE->DE_DOC == SUBSTR(cChave,5,9) .AND. SDE->DE_SERIE == SUBSTR(cChave,23,3)
		IF Alltrim(SDE->DE_ORIGEM) == "SM1M010|SM1M020" .AND. DE_TIPO == "A"
			If EMPTY(aRat)
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			ElseIf aScan(aRat, { |X| X[1] == SDE->DE_ITEM}) == 0
				AADD(aRat,{SDE->DE_ITEM, SDE->DE_PERC, LEFT(SDE->DE_CC,7)})
				nRat += SDE->DE_PERC
			EndIf
			SDE->(DbSkip())
			If nRat >= 100
				Exit
			EndIf
		Else
			SDE->(DbSkip())
		EndIf
	End
EndIf

RestArea(aArea)
Return aRat

Static Function TrataHist(cHist)
Local cRet := cHist

While (AT("  ",cRet) > 0)
	cRet := STRTRAN(cRet, "  ", " ")
End
Return cRet