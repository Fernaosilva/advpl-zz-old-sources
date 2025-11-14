#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'RU01XFUN.CH'

/*/{Protheus.doc} VldRelOKOF
(long_description)
@type function
@author Felipe Morais
@since 16/01/2017
@version 1.0
@return ${return}, ${return_description}
@see (links_or_references)
/*/

Function VldRelOKOF(cOKOF as Character, cGroup as Character)
Local lRet as Logical
Local aArea as Object
Local aAreaFM0 as Object
Local aAreaFM1 as Object
Local aAreaFM2 as Object

lRet := .T.
aArea := GetArea()
aAreaFM0 := FM0->(GetArea())
aAreaFM1 := FM1->(GetArea())
aAreaFM2 := FM2->(GetArea())

If (ReadVar() == "M->N1_OKOF")
	If !(Empty(cOKOF))
		lRet := ExistCpo("FM0", cOKOF)
	Endif
Endif

If (ReadVar() == "M->N1_DEPGRP")
	If !(Empty(cGroup))
		lRet := ExistCpo("FM1", cGroup)
	Endif	
Endif

If (!(Empty(cOKOF)) .And. !(Empty(cGroup)))
	DbSelectArea("FM2")
	FM2->(DbSetOrder(1))
	If !(FM2->(DbSeek(xFilial("FM2") + cGroup + cOKOF)))
		lRet := .F.
	Endif
Endif

RestArea(aAreaFM0)
RestArea(aAreaFM1)
RestArea(aAreaFM2)
RestArea(aArea)	
Return(lRet)

/*/{Protheus.doc} VldRelOKOF
(long_description)
@type function
@author Felipe Morais
@since 16/01/2017
@version 1.0
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/

Function FltRelOKOF()
Local lRet as Logical
Local aArea as Object
Local aAreaFM2 as Object

lRet := .T.
aArea := GetArea()
aAreaFM2 := FM2->(GetArea())

If (ReadVar() == "M->N1_OKOF")
	If !(Empty(M->N1_DEPGRP))
		DbSelectArea("FM2")
		FM2->(DbSetOrder(1))
		If !(FM2->(DbSeek(xFilial("FM2") + M->N1_DEPGRP + FM0->FM0_CODE)))
			lRet := .F.
		Endif
	Endif
Endif

If (ReadVar() == "M->N1_DEPGRP")
	If !(Empty(M->N1_OKOF))
		DbSelectArea("FM2")
		FM2->(DbSetOrder(1))
		If !(FM2->(DbSeek(xFilial("FM2") + FM1->FM1_CODE + M->N1_OKOF)))
			lRet := .F.
		Endif
	Endif
Endif

RestArea(aAreaFM2)
RestArea(aArea)	
Return(lRet)


//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01CHKOPE

Check if the fixed asset is in operation

@param		CHARACTER cFil - Branch of the fixed asset
@param		CHARACTER cBase - Base code of the fixed asset
@param		CHARACTER cItem - Item of the fixed asset
@param		CHARACTER cType - Item of the fixed asset
@return		LOGICAL
@author 	victor.rezende
@since 		11/05/2017
@version 	1.0
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01CHKOPE(cFil AS CHAR, cBase AS CHAR, cItem AS CHAR)
Local lRet		AS LOGICAL
Local cQuery	AS CHARACTER
Local cAlsTmp	AS CHARACTER

cQuery	:= " select n3_cbase "
cQuery	+= "   from " + RetSqlName("SN3")
cQuery	+= "  where d_e_l_e_t_ = ' ' "
cQuery	+= "    and n3_filial = '"+cFil+"' "
cQuery	+= "    and n3_cbase = '"+cBase+"' "
cQuery	+= "    and n3_item = '"+cItem+"' "
cQuery	+= "    and n3_oper = '1' "
cAlsTmp	:= RU01GETALS(cQuery)
lRet	:= (cAlsTmp)->(! EOF())
(cAlsTmp)->(dbCloseArea())

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01INCCHR

Incremental function

@param		CHARACTER cPar
@param		LOGICAL lAlphaNum
@return		CHARACTER cRet
@author 	victor.rezende
@since 		07/12/2017
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01INCCHR(cPar AS CHARACTER, lAlphaNum AS LOGICAL)
Local nPos		AS NUMERIC
Local nSize		AS NUMERIC
Local cRet		AS CHARACTER
Local cCurChar	AS CHARACTER
Local lExit		AS LOGICAL

Default lAlphaNum	:= .F.

nSize		:= Len(cPar)
cRet		:= cPar
For nPos := 1 To nSize
	cCurChar	:= SubStr(cRet, nSize - nPos + 1, 1)
	lExit		:= .F.

	If ! ( ;
		(lAlphaNum .And. ((cCurChar >= "0" .And. cCurChar <= "9") .Or. (cCurChar >= "A" .And. cCurChar <= "Z"))) .Or. ;
		(! lAlphaNum .And. (cCurChar >= "0" .And. cCurChar <= "9")) ;
	)
			cRet	:= ""
			Exit
	EndIf
	If 	( ! lAlphaNum .And. cCurChar >= "0" .And. cCurChar <= "8" ) .Or. ;
		( lAlphaNum .And. (cCurChar >= "0" .And. cCurChar <= "8" .Or. cCurChar >= "A" .And. cCurChar <= "Y") )
			cCurChar	:= CHR(ASC(cCurChar) + 1)
			lExit		:= .T.
	ElseIf lAlphaNum .And. cCurChar == "9"
		cCurChar	:= "A"
		lExit		:= .T.
	ElseIf ! lAlphaNum .And. cCurChar == "9"
		cCurChar	:= "0"
	ElseIf lAlphaNum .And. cCurChar == "Z"
		cCurChar	:= "0"
	EndIf
	cRet		:= SubStr(cRet, 1, nSize - nPos) + cCurChar + IIf(nPos > 1, SubStr(cRet, nSize - nPos + 2), "")
	If lExit
		Exit
	EndIf
	If nPos == nSize
		cRet	:= ""
	EndIf
Next nPos

Return cRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01UUIDV4

Return a Universally Unique IDentifier

@param		None
@return		CHARACTER cUuid
@author 	victor.rezende
@since 		07/12/2017
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01UUIDV4()
Return UPPER(FWUUIDV4())

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01QRY2MD

Generic function that load query results into a MVC model

@param		CHARACTER cQuery
@param		OBJECT oModel
@param		LOGICAL lGrid
@param		LOGICAL lAddFirstLine
@param		ARRAY aIgnoreFld
@param		BLOCK bPosInsert
@param		LOGICAL lInitPad
@param		CHARACTER cIncField
@param		ARRAY aAlsPosRec
@return		LOGICAL lRet
@author 	victor.rezende
@since 		07/12/2017
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01QRY2MD(cQuery AS CHARACTER, oModel AS OBJECT, lGrid AS LOGICAL, lAddFirstLine AS LOGICAL, aIgnoreFld AS ARRAY, bPosInsert AS BLOCK, lInitPad AS LOGICAL, cIncField AS CHARACTER, aAlsPosRec AS ARRAY)
Local nRecno	AS NUMERIC
Local cAliasQry	AS CHARACTER
Local lRet		AS LOGICAL
Local lFirstLn	AS LOGICAL
Local aFields	AS ARRAY

Default lGrid			:= .F.
Default lAddFirstLine	:= .T.
Default lInitPad		:= .F.
Default aIgnoreFld		:= {}
Default cIncField		:= ""
Default aAlsPosRec		:= {}

lRet		:= .T.

If lRet
	aFields		:= oModel:GetStruct():GetFields()
	cAliasQry	:= RU01GETALS(cQuery)
	lRet		:= (cAliasQry)->(! EOF())
EndIf

If lRet
	If lGrid
		lFirstLn	:= .T.
		While (cAliasQry)->(! EOF())
			If ! Empty(aAlsPosRec)
				nRecno	:= &("('"+cAliasQry+"')->"+aAlsPosRec[02])
				(aAlsPosRec[01])->(dbGoTo(nRecno))
			EndIf
			IIf(! lFirstLn .Or. lAddFirstLine, oModel:AddLine(), Nil)
			lFirstLn	:= .F.
			RU01QRY2MStaticCall(aFields, cAliasQry, oModel, aIgnoreFld, lInitPad, cIncField, aAlsPosRec)
			If ValType(bPosInsert) == "B"
				Eval(bPosInsert, oModel)
			EndIf
			(cAliasQry)->(dbSkip())
		EndDo
	ElseIf (cAliasQry)->(! EOF())
		RU01QRY2MStaticCall(aFields, cAliasQry, oModel, aIgnoreFld, lInitPad, Nil, aAlsPosRec)
	EndIf

	(cAliasQry)->(dbCloseArea())
EndIf

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01QRY2MStaticCall

Static function to support RU01QRY2MD and load data into model

@param		ARRAY aFields
@param		CHARACTER cAliasQry
@param		OBJECT oModel
@param		ARRAY aIgnoreFld
@param		LOGICAL lInitPad
@param		CHARACTER cIncField
@param		ARRAY aAlsPosRec
@return		LOGICAL lRet
@author 	victor.rezende
@since 		07/12/2017
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Static Function RU01QRY2MStaticCall(aFields AS ARRAY, cAliasQry AS CHARACTER, oModel AS OBJECT, aIgnoreFld AS ARRAY, lInitPad AS LOGICAL, cIncField AS CHARACTER, aAlsPosRec AS ARRAY)
Local nX		AS NUMERIC
Local cField	AS CHARACTER
Local cInit		AS CHARACTER
Local lRet		AS LOGICAL
Local xValue

lRet		:= .T.
For nX := 1 To Len(aFields)
	cField	:= AllTrim(aFields[nX, MODEL_FIELD_IDFIELD])
	If Empty(AScan(aIgnoreFld, {|x|x==cField}))
		xValue	:= &("('"+cAliasQry+"')->"+cField)
		If aFields[nX, MODEL_FIELD_TIPO] == 'D' .And. ValType(xValue) <> "D"
			xValue	:= SToD(xValue)
		EndIf
		oModel:LoadValue(cField, xValue)
	EndIf
	If ! Empty(aAlsPosRec)
		xValue	:= &("('"+cAliasQry+"')->"+aAlsPosRec[02])
		If (aAlsPosRec[01])->(Recno()) <> xValue
			(aAlsPosRec[01])->(dbGoTo(xValue))
		EndIf
	EndIf
	If lInitPad
		cInit	:= GetSx3Cache(cField, "X3_RELACAO")
		If ! Empty(cInit)
			If Empty(oModel:GetValue(cField))
				oModel:LoadValue(cField, &(cInit))
			EndIf
		EndIf
	EndIf
Next nX
If ! Empty(cIncField)
	oModel:LoadValue(cIncField, StrZero(oModel:GetLine(), GetSx3Cache(cIncField, "X3_TAMANHO")))
EndIf

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01MVCERR

Report MVC model error

@param		OBJECT oModel
@return		None
@author 	victor.rezende
@since 		07/12/2017
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01MVCERR(oModel AS OBJECT)
Local aError	AS ARRAY

aError	:= oModel:GetErrorMessage()
AutoGrLog( STR0001 + " [" + AllToChar( aError[1]  ) + "]" ) //"ID of sub-model: "
AutoGrLog( STR0002 + " [" + AllToChar( aError[2]  ) + "]" ) //"Field:           "
AutoGrLog( STR0003 + " [" + AllToChar( aError[3]  ) + "]" ) //"Error ID:        "
AutoGrLog( STR0004 + " [" + AllToChar( aError[4]  ) + "]" ) //"Error field:     "
AutoGrLog( STR0005 + " [" + AllToChar( aError[5]  ) + "]" ) //"Error code:      "
AutoGrLog( STR0006 + " [" + AllToChar( aError[6]  ) + "]" ) //"Error message:   "
AutoGrLog( STR0007 + " [" + AllToChar( aError[7]  ) + "]" ) //"Solution:        "
AutoGrLog( STR0008 + " [" + AllToChar( aError[8]  ) + "]" ) //"Current value:   "
AutoGrLog( STR0009 + " [" + AllToChar( aError[9]  ) + "]" ) //"Previous value:  "

If !IsBlind()
	MostraErro()
EndIf

Return Nil

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01GETALS

Return an alias for a given query

@param		CHARACTER cQuery
@return		CHARACTER cAliasQry
@author 	victor.rezende
@since 		07/12/2017
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01GETALS(cQuery AS CHARACTER)
Local cAliasQry	AS CHARACTER
cAliasQry	:= CriaTrab(Nil, .F.)
DbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasQry )
Return cAliasQry

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU0134STEN

Process standard transactions

@param		CHARACTER cStdEntry - Code of standard transaction (CT5_LANPAD)
@param		CHARACTER cRoutine - Code of the routine
@param		CHARACTER cBaseAlias - Main alias for processing
@param		ARRAY aRegisters - Pair alias-recno that should be positioned in every call of detprova (check RU01T01RUS-RU01T01STE)
@param		LOGICAL lDisplay - Display accounting entries?
@param		LOGICAL lGroup - Group accounting entries?
@param		LOGICAL lOffline - Off-line accounting?
@return		LOGICAL lRet
@author 	victor.rezende
@since 		07/12/2017
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU0134STEN(cStdEntry AS CHARACTER, cRoutine AS CHARACTER, cBaseAlias AS CHARACTER, aRegisters AS ARRAY, lDisplay AS LOGICAL, lGroup AS LOGICAL, lOffline AS LOGICAL)
Local nX        AS NUMERIC
Local nY		AS NUMERIC
Local nBaseRec	AS NUMERIC
Local nTotal    AS NUMERIC
Local nHdlPrv   AS NUMERIC
Local nValCtb   AS NUMERIC
Local cLAField	AS CHARACTER
Local cAlsTmp	AS CHARACTER
Local cFile     AS CHARACTER
Local cFALot    AS CHARACTER
Local cUnique	AS CHARACTER
Local cKey		AS CHARACTER
Local lFlagCTB  AS LOGICAL
Local lRet      AS LOGICAL
Local aAlsLA	AS ARRAY
Local aArea		AS ARRAY
Local aAreaALS	AS ARRAY
Local aTmpALS	AS ARRAY
Local aFlagCTB  AS ARRAY

Default lDisplay	:= .T.
Default lGroup		:= .F.
Default lOffline	:= .F.

aArea		:= GetArea()
lRet        := .T.
aTmpALS		:= {}
aAreaALS	:= {}
cUnique		:= ""
For nX := 1 To Len(aRegisters)
	For nY := 1 To Len(aRegisters[nX])
		cAlsTmp	:= aRegisters[nX,nY,01]
		If Empty(AScan(aTmpALS, cAlsTmp))
			dbSelectArea(cAlsTmp)
			aAdd(aAreaALS, GetArea())
			aAdd(aTmpALS, cAlsTmp)

			If cAlsTmp == cBaseAlias
				If SX2->(dbSeek(cBaseAlias))
					If ! Empty(SX2->X2_UNICO)
						cUnique	:= AllTrim(SX2->X2_UNICO)
					EndIf
				EndIf
			EndIf
		EndIf
	Next nY
Next nX

// Set standard transactions configurations
cFile		:= " "
nTotal		:= 0
aFlagCTB	:= {}
aAlsLA		:= {}
lFlagCTB	:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/ )
nHdlPrv     := 0
cFALot      := ""
cLAField	:= IIf(SubStr(cBaseAlias, 1, 1) == "S",;
	SubStr(cBaseAlias, 2, 2),;
	cBaseAlias) + "_LA"
If VerPadrao(cStdEntry)
    cFALot	:= LoteCont("ATF")
    nHdlPrv	:= HeadProva(cFALot, cRoutine, Substr(cUsername,1,6), @cFile)
EndIf

If nHdlPrv > 0
	For nX := 1 To Len(aRegisters)
		// Position all registers specified in aRegisters
		nBaseRec	:= 0
		cKey		:= Nil
		For nY := 1 To Len(aRegisters[nX])
			dbSelectArea(aRegisters[nX,nY,01])
			dbGoTo(aRegisters[nX,nY,02])
			If aRegisters[nX,nY,01] == cBaseAlias
				nBaseRec	:= aRegisters[nX,nY,02]
				If ! Empty(cUnique)
					cKey	:= &(cBaseAlias + "->("+cUnique+")")
				EndIf
			EndIf
		Next nY

		nValCtb	:= DetProva( ;
            nHdlPrv, ;
            cStdEntry, ;
            cRoutine, ;
            cFALot, ;
            /*nLinha*/, ;
            /*lExecuta*/, ;
            /*cCriterio*/, ;
            /*lRateio*/, ;
            cKey /*cChaveBusca*/, ;
            /*aCT5*/, ;
            /*lPosiciona*/, ;
            @aFlagCTB, ;
            {cBaseAlias, nBaseRec} /*aTabRecOri*/, ;
            /*aDadosProva*/)
		
		If nValCtb <> 0
            If lFlagCTB
                aAdd(aFlagCTB, {;
					cLAField,;
					"S",;
					cBaseAlias,;
					nBaseRec,0,0,0})
            Else
                aAdd(aAlsLA, nBaseRec)
            EndIf
            
            nTotal  += nValCtb
        EndIf
	Next nX
EndIf

// Commit standard entry
If nHdlPrv > 0 .And. nTotal <> 0
    cA100Incl(cFile, nHdlPrv, 3, cFALot, lDisplay, lGroup)
	dbSelectArea(cBaseAlias)
    For nX := 1 To Len(aAlsLA)
		dbGoTo(aAlsLA[nX])
        RecLock(cBaseAlias, .F.)
        &(cBaseAlias + '->'+cLAField+' := "S"')
        MsUnLock()
    Next nX
	RodaProva(nHdlPrv, nTotal)
EndIf

For nX := 1 To Len(aAreaALS)
	RestArea(aAreaALS[nX])
Next nX
RestArea(aArea)

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01NEXTNU

Get the next available FA num for a given SNG group

@param		CHARACTER cNGGroup
@return		CHARACTER cNextNum
@author 	victor.rezende
@since 		07/12/2017
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01NEXTNU(cNGGroup AS CHARACTER)
Local cNextNum      AS CHARACTER
Local aArea         AS ARRAY
Local aAreaSNG      AS ARRAY

cNextNum    := ""

aArea       := GetArea()
aAreaSNG    := SNG->(GetArea())

SNG->(dbSetOrder(1))    //NG_FILIAL+NG_GRUPO
If SNG->(dbSeek(xFilial("SNG") + cNGGroup))
    If ! Empty(SNG->NG_NUMBSER)
        cNextNum    := RU09D03Nmb("FACARD", SNG->NG_NUMBSER, cFilAnt)
    EndIf
EndIf

RestArea(aAreaSNG)
RestArea(aArea)

Return cNextNum

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01SEEK

Return a value for a given record search

@param		CHARACTER cAlias
@param		NUMERIC nIndexOrd
@param		CHARACTER cKey
@param		CHARACTER cContent
@param		LOGICAL lPrePendBr
@return		MIXED xRet
@author 	victor.rezende
@since 		07/12/2017
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01SEEK(cAlias AS CHARACTER, nIndexOrd AS NUMERIC, cKey AS CHARACTER, cContent AS CHARACTER, lPrePendBr AS LOGICAL)
Local nRecno		AS NUMERIC
Local cRet			AS CHARACTER
Local aArea			AS ARRAY
Local aAreaAls		AS ARRAY
Local xRet

Default lPrePendBr	:= .T.

nRecno		:= 0
xRet		:= Nil

If lPrePendBr
	cKey	:= xFilial(cAlias) + cKey
EndIf

If (cAlias)->&( (cAlias)->(IndexKey(nIndexOrd)) ) == cKey
	xRet	:= (cAlias)->&(cContent)
EndIf

If Empty(xRet)
	aArea		:= GetArea()
	aAreaAls	:= (cAlias)->(GetArea())

	dbSelectArea(cAlias)
	dbSetOrder(nIndexOrd)
	If dbSeek(cKey)
		nRecno	:= Recno()
	EndIf

	RestArea(aAreaAls)
	RestArea(aArea)
EndIf

If Empty(xRet) .And. ! Empty(nRecno)
	(cAlias)->(dbGoTo(nRecno))
	xRet	:= (cAlias)->&(cContent)
EndIf

Return xRet
