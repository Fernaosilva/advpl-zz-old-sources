#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'RU01T06.CH'

#DEFINE RU01T06_SN3_FIELDS "N3_FILIAL|N3_CBASE|N3_ITEM|N3_TIPO|N3_VORIG1|N3_AMPLIA1|N3_PERDEPR"



//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01T06_R1MonthModernization

Return array with modernizations performed on current month

@param		None
@return		ARRAY aRet
@author 	victor.rezende
@since 		15/11/2017
@version 	1.0
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01T06_R1MonthModernization()
Local cQuery	AS CHARACTER
Local cAliasTrb	AS CHARACTER
Local cAtfCur	AS CHARACTER
Local nX		AS NUMERIC
Local lCalcDep	AS LOGICAL
Local aTmp		AS ARRAY
Local aRet		AS ARRAY
Local aAmplia	AS ARRAY
Local aArea		AS ARRAY

aArea	:= GetArea()
lCalcDep:= GetNewPar("MV_CALCDEP", "1") == "1"
cAtfCur	:= GetNewPar("MV_ATFMOED", "")

aAmplia	:= AtfMultMoe(,,{|x| 0})

cQuery	:= " select N4_FILIAL, "
cQuery	+= "        N4_CBASE, "
cQuery	+= "        N4_ITEM, "
cQuery	+= "        N4_TIPO, "
cQuery	+= "        N4_TPSALDO, "
cQuery	+= "        SUM(N4_TXDEPR) AS N4_TXDEPR "
For nX := 1 To Len(aAmplia)
	cQuery	+= "        , SUM(N4_VLROC"+AllTrim(Str(nX))+") as N4_VLROC"+AllTrim(Str(nX))+" "
Next nX
cQuery	+= "   from " + RetSqlName("SN4") + " sn4 "
cQuery	+= "  where sn4.d_e_l_e_t_ = ' ' "
cQuery	+= "    and n4_ocorr = '09' "
cQuery	+= "    and n4_origem = 'RU01T06 ' "
cQuery	+= "    and n4_data like '"+StrZero(Year(dDataBase),4)+StrZero(Month(dDataBase),2)+"%' "
cQuery	+= " group by N4_FILIAL, N4_CBASE, N4_ITEM, N4_TIPO, N4_TPSALDO "

cQuery	:= ChangeQuery(cQuery)

cAliasTrb	:= CriaTrab(Nil, .F.)
DbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasTrb )
aRet	:= {}
While (cAliasTrb)->(!EOF())
	aTmp	:= { ;
		(cAliasTrb)->N4_FILIAL, ;
		(cAliasTrb)->N4_CBASE, ;
		(cAliasTrb)->N4_ITEM, ;
		(cAliasTrb)->N4_TIPO, ;
		(cAliasTrb)->N4_TPSALDO, ;
		(cAliasTrb)->N4_TXDEPR, ;
		{}}
	
	For nX := 1 To Len(aAmplia)
		aAdd(aTmp[7], &("('"+cAliasTrb+"')->N4_VLROC"+AllTrim(Str(nX))))
	Next nX
	
	aAdd(aRet, aTmp)
	(cAliasTrb)->(dbSkip())
EndDo
(cAliasTrb)->(dbCloseArea())

RestArea(aArea)

Return aRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01T06_R2PreviousValues

Return array with accumulated values for FA

@param		DATE dMaxDate
@return		ARRAY aRet
@author 	victor.rezende
@since 		15/11/2017
@version 	1.0
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01T06_R2PreviousValues(dMaxDate AS DATE)
Local nX		AS NUMERIC
Local cQuery	AS CHARACTER
Local cAliasTrb	AS CHARACTER
Local cAtfCur	AS CHARACTER
Local aCurren	AS ARRAY
Local aArea		AS ARRAY
Local aRet		AS ARRAY

Default dMaxDate	:= dDataBase

aArea	:= GetArea()
aCurren	:= AtfMultMoe(,,{|x| 0})

cQuery	:= " select COUNT(DISTINCT(SUBSTR(N4_DATA, 1, 6))) as NDEPR "
For nX := 1 To Len(aCurren)
	cQuery	+= "        ,COALESCE(SUM(N4_VLROC"+AllTrim(Str(nX))+"), 0) as N4_VLROC"+AllTrim(Str(nX))+" "
Next nX
cQuery	+= "   from "+RetSqlName("SN4")+" sn4 "
cQuery	+= "  where sn4.d_e_l_e_t_ = ' ' "
cQuery	+= "    and n4_filial = '"+SN3->N3_FILIAL+"' "
cQuery	+= "    and n4_cbase = '"+SN3->N3_CBASE+"' "
cQuery	+= "    and n4_item = '"+SN3->N3_ITEM+"' "
cQuery	+= "    and n4_tipo = '"+SN3->N3_TIPO+"' "
cQuery	+= "    and n4_seq = '"+SN3->N3_SEQ+"' "
cQuery	+= "    and n4_tpsaldo = '"+SN3->N3_TPSALDO+"' "
cQuery	+= "    and n4_tipocnt = '4' "
cQuery	+= "    and n4_data < '"+DToS(LastDay(dMaxDate) + 1)+"' "
cQuery	+= "    and n4_ocorr in ('06','07','08','10','11','12','17','18','20') "

cQuery	:= ChangeQuery(cQuery)

cAliasTrb	:= CriaTrab(Nil, .F.)
DbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasTrb )
aRet	:= {(cAliasTrb)->NDEPR, {}}
For nX := 1 To Len(aCurren)
	aAdd(aRet[2], &("('"+cAliasTrb+"')->N4_VLROC"+AllTrim(Str(nX))))
Next nX
(cAliasTrb)->(dbCloseArea())

RestArea(aArea)

Return aRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01T06_R3LastModernization

Return accumulated depreciation until most recent modernization

@param		None
@return		ARRAY aRet
@author 	victor.rezende
@since 		15/11/2017
@version 	1.0
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01T06_R3LastModernization()
Local cQuery	AS CHARACTER
Local cAliasTrb	AS CHARACTER
Local dLastMod	AS DATE
Local aArea		AS ARRAY
Local aRet		AS ARRAY

aArea	:= GetArea()

cQuery	:= " select COALESCE(MAX(N4_DATA), '        ') as N4_DATA "
cQuery	+= "   from "+RetSqlName("SN4")+" sn4 "
cQuery	+= "  where sn4.d_e_l_e_t_ = ' ' "
cQuery	+= "    and n4_filial = '"+xFilial("SN4")+"' "
cQuery	+= "    and n4_cbase = '"+SN3->N3_CBASE+"' "
cQuery	+= "    and n4_item = '"+SN3->N3_ITEM+"' "
cQuery	+= "    and n4_tipo = '"+SN3->N3_TIPO+"' "
cQuery	+= "    and n4_seq = '"+SN3->N3_SEQ+"' "
cQuery	+= "    and n4_tpsaldo = '"+SN3->N3_TPSALDO+"' "
cQuery	+= "    and n4_data < '"+DToS(FirstDay(dDataBase) - 1)+"' "
cQuery	+= "    and n4_ocorr = '09' "

cQuery	:= ChangeQuery(cQuery)

cAliasTrb	:= CriaTrab(Nil, .F.)
DbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cAliasTrb )
dLastMod	:= SToD((cAliasTrb)->(N4_DATA))
(cAliasTrb)->(dbCloseArea())

If ! Empty(dLastMod)
	aRet	:= RU01T06_R2PreviousValues(dLastMod)[2]
Else
	aRet	:= AtfMultMoe(,,{|x| 0})
EndIf

RestArea(aArea)

Return aRet
