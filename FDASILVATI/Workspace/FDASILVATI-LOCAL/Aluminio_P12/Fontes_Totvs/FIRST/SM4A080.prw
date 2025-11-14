#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'ISAMQRY.CH'
#INCLUDE 'SM4A080.CH'



	
/*/{Protheus.doc} SM4A080
	Rotina de exportação genérica, baseada no xml /system/GenExport.xml
@author thiago.santos
@since 27/08/2013
@version 1.0

/*/
Function SM4A080()
Local cError     := ""
Local cWarning   := ""
Local oXmlStru   := XmlParserFile("/system/GenExport.xml", "", @cError, @cWarning)
Local aStru      := {}
Local aHeader    := { { STR0002 } }
Local aQuestions
Local aTypeTreat
Local oDlg
Local cWorkTable
Local aRegs
Local nCurrent := 1

If ValType(oXmlStru) != "O"
	Help(2,"XMLERROR", cError,"")
Else
	oXmlStru := oXmlStru:_GenExport
	aQuestions := TagArray(oXmlStru:_Questions:_Question)
	aTypeTreat := TagArray(oXmlStru:_TypeTreats:_TypeTreat)
	
	aAdd(aStru, {"Name", "C", 60,0 })
	aAdd(aStru, {"Layout", "C", 120, 0 })
	aAdd(aStru, {"Question", "C", 60, 0 })
	aAdd(aStru, {"TypeTreat", "C", 60, 0})
	aAdd(aStru, {"Identacao", "C", 60, 0})
	aAdd(aStru, {"Quebra", "C", 60, 0})
	
	cWorktable := CriaTrab(aStru, .T.)
	DbSelectArea(0)
	DbUseArea(.T.,,cWorkTable,cWorkTable,.F.,.F.)
	
	XmlFillTab(cWorkTable, oXmlStru:_Records:_Record, aStru)
	
	aRegs := XSELECT #({ Name }) FROM (TAB &cWorkTable)
	oDlg := GetDlgSet(aRegs, aHeader, STR0001,{ |nLine| nCurrent := nLine } )
	
	DEFINE SBUTTON FROM 205,335 TYPE 2 ACTION (oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 205,365 TYPE 1 ACTION (DoExport(cWorktable, aQuestions, aTypeTreat, nCurrent)) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER
	
	DbSelectArea(cWorkTable)
	DbCloseArea()
	FErase(cWorkTable)
EndIf

Return NIL

/*/{Protheus} DoExport
	Executa a exportação informada
@author thiago.santos
@since 27/08/2013
@version 1.0

@param cWorkTable, character, Alias da tabela de trabalho
@param aQuestions, array, Array com perguntas
@param aTypeTreat, array, Array com tratamentos de tipo
@param nCurrent, numeric, Posição da exportação a executar

/*/
Static Function DoExport(cWorkTable, aQuestions, aTypeTreat, nCurrent)
Local aIniPerg   := {}
Local aHeader    := {}
Local uQuestion
Local aQuestion
Local aItem
Local aTreat
Local nType
Local nI

Private cFilter

dbSelectArea(cWorkTable)
DbGoTo(nCurrent)
uQuestion := Alltrim((cWorktable)->Question)
uQuestion := aScan(aQuestions, {|aLine| aLine:_ID:TEXT == uQuestion })

If uQuestion > 0
	aQuestion := aQuestions[uQuestion]
	aItem := TagArray(aQuestion:_Item)
	For nI := 1 To Len(aItem)
		If aItem[nI]:_Type:TEXT == "1"
			aAdd(aIniPerg,{	1,;								//-> Tipo do parâmetro (1-Msget)
						aItem[nI]:_Name:TEXT,;			//-> Descrição
						&(aItem[nI]:_Default:TEXT),;	//-> String contendo o inicializador do campo
						aItem[nI]:_Picture:TEXT,;		//-> String contendo a Picture do campo
						aItem[nI]:_Valid:TEXT,;			//-> String contendo a validação
						aItem[nI]:_LookUp:TEXT,;		//-> Consulta F3
						aItem[nI]:_When:TEXT,;			//-> String contendo a validação When
						&(aItem[nI]:_Length:TEXT),;		//-> Tamanho do MsGet
						aItem[nI]:_Required:TEXT $ "TVSYtvsy";		//-> Flag .T./.F. Parâmetro Obrigatório ?
			})
		EndIf
	Next
	aItem := TagArray(aQuestion:_Header)
	For nI := 1 To Len(aItem)
		aAdd(aHeader,{	aItem[nI]:_Name:TEXT, aItem[nI]:_Exp:TEXT })
	Next
	cFilter := aQuestion:_Filter:TEXT

	If (nI := aScan(aTypeTreat, {|aLine| aLine:_ID:TEXT == Alltrim((cWorkTable)->TypeTreat) })) > 0
		aItem := TagArray(aTypeTreat[nI]:_Convert)
		aTreat := {}
		For nI := 1 To Len(aItem)
			aAdd(aTreat, { aItem[nI]:_Type:TEXT, &("{ |VALUE, SIZE| "+aItem[nI]:_Expr:TEXT+" }") })
		Next
	EndIf
	
	XMLExport(	aIniPerg ;
		,	aHeader ;
		,	aQuestion:_BaseTable:TEXT ;
		,	cFilter ;
		,	Val(aQuestion:_Order:TEXT) ;
		,	FunName()+(cWorkTable)->Question ;
		,	"/System/XmlLayouts/"+(cWorktable)->Layout ;
		,	aTreat ;
		,	&((cWorkTable)->Identacao) ;
		,	&((cWorkTable)->Quebra) ;
		,	(cWorkTable)->Name ;
	)
Else
	Help(2, "PERGUNTAS", STR0003, "")
Endif

Return

/*/{Protheus} TagArray
	Para tratamento padronizado de xml: se o nó não for uma array,
	é retornado uma array de uma posição contendo o nó
@author thiago.santos
@since 27/08/2013
@version 1.0

@param uNode, undefined, Nó do xml a ser analisado
/*/
Static Function TagArray(uNode)
Return IIf(Valtype(uNode) == "A", uNode, { uNode })