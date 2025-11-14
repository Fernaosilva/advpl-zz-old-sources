#Include 'Protheus.ch'

/*/{Protheus.doc} SmSA7Template
Programa que executa template da tabela SA7 - Feriados.
Disponivel apenas para bancos TOPCONNECT

@author paulo.barbosa
@since 13/10/2016
@version 1.0
/*/
Function SmSA7Template()
Local aTemplate
Local cLock := "TemplateSA7" + xFilial("SA7")

#IFDEF TOP
	FwBeginCritical(cLock)
		aTemplate := template()
		If !Empty(aTemplate) .And. Len(aTemplate) > 1
			SmArrTemplate("SA7", aTemplate, .T.)
		Endif
	FwEndCritical(cLock)
#ENDIF

Return .T.

Static Function template()
Local nSelect    := Select()
Local aRet       := {}
Local nLen       := 0
Local lAux       := .F.
Local cWhere     := ""
Local nI         := 0

//Não colocar ano para feriados com data fixa. deixar espaços para que o tamanho do campo esteja correto na hora da comparação
aAdd(aRet,{'A7_DIA','A7_MES','A7_ANO','A7_DESCRI'})
aAdd(aRet,{"01","01","    ","REVEILLON"})
aAdd(aRet,{"27","02","2017","CARNAVAL"})
aAdd(aRet,{"28","02","2017","CARNAVAL"})
aAdd(aRet,{"12","02","2018","CARNAVAL"})
aAdd(aRet,{"13","02","2018","CARNAVAL"})
aAdd(aRet,{"04","03","2019","CARNAVAL"})
aAdd(aRet,{"05","03","2019","CARNAVAL"})
aAdd(aRet,{"24","02","2020","CARNAVAL"})
aAdd(aRet,{"25","02","2020","CARNAVAL"})
aAdd(aRet,{"15","02","2021","CARNAVAL"})
aAdd(aRet,{"16","02","2021","CARNAVAL"})
aAdd(aRet,{"28","02","2022","CARNAVAL"})
aAdd(aRet,{"01","03","2022","CARNAVAL"})
aAdd(aRet,{"20","02","2023","CARNAVAL"})
aAdd(aRet,{"21","02","2023","CARNAVAL"})
aAdd(aRet,{"14","04","2017","PAIXAO DE CRISTO"})
aAdd(aRet,{"30","03","2018","PAIXAO DE CRISTO"})
aAdd(aRet,{"19","04","2019","PAIXAO DE CRISTO"})
aAdd(aRet,{"10","04","2020","PAIXAO DE CRISTO"})
aAdd(aRet,{"02","04","2021","PAIXAO DE CRISTO"})
aAdd(aRet,{"15","04","2022","PAIXAO DE CRISTO"})
aAdd(aRet,{"07","04","2023","PAIXAO DE CRISTO"})
aAdd(aRet,{"21","04","    ","TIRADENTES"})
aAdd(aRet,{"01","05","    ","DIA DO TRABALHADOR"})
aAdd(aRet,{"15","06","2017","CORPUS CHRISTI"})
aAdd(aRet,{"31","05","2018","CORPUS CHRISTI"})
aAdd(aRet,{"20","06","2019","CORPUS CHRISTI"})
aAdd(aRet,{"11","06","2020","CORPUS CHRISTI"})
aAdd(aRet,{"03","06","2021","CORPUS CHRISTI"})
aAdd(aRet,{"16","06","2022","CORPUS CHRISTI"})
aAdd(aRet,{"08","06","2023","CORPUS CHRISTI"})
aAdd(aRet,{"07","09","    ","INDEPENDENCIA DO BRASIL"})
aAdd(aRet,{"12","10","    ","NOSSA SR.A APARECIDA - PADROEI"})
aAdd(aRet,{"02","11","    ","FINADOS"})
aAdd(aRet,{"15","11","    ","PROCLAMACAO DA REPUBLICA"})
aAdd(aRet,{"25","12","    ","NATAL"})

cWhere := SmSubRegFil("SA7", xFilial("SA7"))
cWhere += " and ("
nLen := Len(aRet)
For nI := 2 to nLen
	If lAux
		cWhere += " or "
	Else
		lAux := .T.
	EndIf
	cWhere += "(A7_DIA = " + Any2DbStr(aRet      [nI,1]) + " and A7_MES = " + Any2DbStr(aRet[nI,2]) + " and A7_ANO = " + Any2DbStr(aRet[nI,3]) + ")"
Next nI

cWhere += ")"

SmSqlExec("SELECT * FROM SA7 WHERE " + cWhere)
While !Eof()
	nPos := aScan(aRet, {|a| a[1] == A7_DIA .And. a[2] == A7_MES .And. a[3] == A7_ANO })
	If nPos > 0
		aDel(aRet, nPos)
		nLen--
		aSize(aRet, nLen)
	EndIf
	dbSkip()
EndDo

DbCloseArea()
DbSelectArea(nSelect)

Return aRet