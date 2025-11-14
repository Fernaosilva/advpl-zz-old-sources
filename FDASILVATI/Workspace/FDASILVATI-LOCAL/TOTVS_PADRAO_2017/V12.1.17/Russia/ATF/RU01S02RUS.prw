#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'RU01S02RUS.CH'

//-----------------------------------------------------------------------
/*/{Protheus.doc} RU01S02RUS

Accounting tracker screen

@param		CHARACTER cAlias - Alias of the header journal table
@param		CHARACTER cAliasDet - Alias of the detail journal table
@param		NUMERIC nIndex - Header index order to join with child table
@param		NUMERIC nIndexDet - Child index order to join with header table
@return		LOGICAL lRet
@author 	victor.rezende
@since 		11/01/2018
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Function RU01S02RUS(cAlias AS CHARACTER, cAliasDet AS CHARACTER, nIndex AS NUMERIC, nIndexDet AS NUMERIC)
Local nX            AS NUMERIC
Local lRet          AS LOGICAL
Local aIndex        AS ARRAY
Local aIndexDet     AS ARRAY
Default cAliasDet   := Soma1(cAlias)
Default nIndex      := 1
Default nIndexDet   := 1

Private cAlsRuAcTr  := cAlias
Private cAlsChild   := cAliasDet
Private cAlsJoin    := ""

lRet        := .T.
aIndex      := {}
aIndexDet   := {}

If lRet
    lRet := SIX->(dbSeek(cAlias+AllTrim(Str(nIndex))))  //INDICE+ORDEM
    If lRet
        aIndex      := Separa(AllTrim(SIX->CHAVE), "+")
    Else
        Help("",1,"RU01S02INE1",,STR0004,1,0)	//"Cannot find header index for the specified order"
    EndIf
EndIf

If lRet
    lRet := SIX->(dbSeek(cAliasDet+AllTrim(Str(nIndexDet))))  //INDICE+ORDEM
    If lRet
        aIndexDet   := Separa(AllTrim(SIX->CHAVE), "+")
    Else
        Help("",1,"RU01S02INE2",,STR0005,1,0)	//"Cannot find details index for the specified order"
    EndIf
EndIf

If lRet
    cAlsJoin        := ""
    For nX := 1 To Len(aIndex)
        cAlsJoin    += " and "+aIndexDet[nX]+" = '"+&(cAlias + "->" + aIndex[nX])+"' "
    Next nX
EndIf

If lRet
    FWExecView(STR0001, "RU01S02", MODEL_OPERATION_VIEW, /* [ oDlg ] */, { || .T. } /* [ bCloseOnOK ] */, /* [ bOk ] */, /* [ nPercReducao ] */, /* [ aEnableButtons ] */, Nil, Nil, Nil, /* [ oModel ] */)	//"Accounting Tracker"
EndIf

Return Nil

//-----------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef

Browse defition (not applicable)

@param		None
@return		None
@author 	victor.rezende
@since 		11/01/2018
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Static Function BrowseDef()
Return Nil

//-----------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Menu defition (not applicable)

@param		None
@return		ARRAY aRotina
@author 	victor.rezende
@since 		11/01/2018
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Static Function MenuDef()
Local aRotina	:= {}
Return aRotina

//-----------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

MVC model defition

@param		None
@return		OBJECT oModel MPFormModel()
@author 	victor.rezende
@since 		11/01/2018
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Static Function ModelDef()
Local oStruHead		AS OBJECT
Local oStruGrid		AS OBJECT
Local oModel		AS OBJECT

oStruHead	:= FWFormStruct(1, cAlsRuAcTr)
oStruGrid	:= FWFormStruct(1, "CT2")

oModel		:= MPFormModel():New("RU01S02", /* Pre-valid */, /* Pos-Valid */, /* Commit */)
oModel:AddFields("MVCMASTER", /*cOwner*/, oStruHead)
oModel:GetModel("MVCMASTER"):SetDescription(STR0002) // "Journal Information"
oModel:AddGrid("CT2DETAIL", "MVCMASTER", oStruGrid, /* bLinePre */, /* bLinePost */, /* bPre */, /* bLinePost */, {|oMdl| LoadCT2Rec(oMdl) } /* bLoadGrid */)
oModel:GetModel("CT2DETAIL"):SetDescription(STR0003) // "Accounting registers"
oModel:GetModel("CT2DETAIL"):SetOptional(.T.)
oModel:GetModel("CT2DETAIL"):SetNoInsertLine(.T.)
oModel:SetDescription(STR0001) // "Accounting Tracker"

Return oModel

//-----------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

MVC view defition

@param		None
@return		OBJECT oView FWFormView()
@author 	victor.rezende
@since 		11/01/2018
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Static Function ViewDef()
Local oStruHead		AS OBJECT
Local oStruGrid		AS OBJECT
Local oModel		AS OBJECT
Local oView			AS OBJECT

oModel		:= FWLoadModel("RU01S02")
oStruHead	:= FWFormStruct(2, cAlsRuAcTr)
oStruGrid	:= FWFormStruct(2, "CT2")

oView 		:= FWFormView():New()
oView:SetModel(oModel)
oView:AddField("VIEW_HEAD", oStruHead, "MVCMASTER")
oView:AddGrid("VIEW_GRID", oStruGrid, "CT2DETAIL")
oView:CreateHorizontalBox("MAIN", 25)
oView:CreateHorizontalBox("GRID", 75)
oView:SetOwnerView("VIEW_HEAD", "MAIN")
oView:SetOwnerView("VIEW_GRID", "GRID")

Return oView

//-----------------------------------------------------------------------
/*/{Protheus.doc} LoadCT2Rec

Load CT2 grid.

Requirements:
- Must have a 
- Must have a relationship in SX9 with the lot contained in SIX as first order index

@param		OBJECT oModel
@return		ARRAY aRet
@author 	victor.rezende
@since 		11/01/2018
@version 	1.3
@project	MA3
@see        None
/*/
//-----------------------------------------------------------------------
Static Function LoadCT2Rec(oModel AS OBJECT)
Local nX        AS NUMERIC
Local cQuery    AS CHARACTER
Local cAliasTrb AS CHARACTER
Local aRet      AS ARRAY
Local aTmp      AS ARRAY
Local aFields   AS ARRAY
Local oStruct   AS OBJECT
Local xValue

aRet        := {}
oStruct     := oModel:GetStruct()
aFields     := oStruct:GetFields()

cQuery  := " select ct2.r_e_c_n_o_ as ct2recno "
For nX := 1 To Len(aFields)
    If  ! aFields[nX, MODEL_FIELD_VIRTUAL] .And. ;
        aFields[nX, MODEL_FIELD_TIPO] $ "C|N|D|L"
            cQuery  += "," + aFields[nX, MODEL_FIELD_IDFIELD]
    EndIf
Next nX
cQuery  += "   from "+RetSqlName(cAlsChild)+" "+cAlsChild+" "
cQuery  += "   join "+RetSqlName("CV3")+" cv3 on cv3_recori = cast("+cAlsChild+".r_e_c_n_o_ as bpchar(17)) "
cQuery  += "   join "+RetSqlName("CT2")+" ct2 on ct2.r_e_c_n_o_ = cast(cv3_recdes as int4) "
cQuery  += "  where "+cAlsChild+".d_e_l_e_t_ = ' ' "
cQuery  += "    and cv3.d_e_l_e_t_ = ' ' "
cQuery  += "    and ct2.d_e_l_e_t_ = ' ' "
cQuery  += "    and cv3_filial = '"+xFilial("CV3")+"' "
cQuery  += "    and ct2_filial = '"+xFilial("CT2")+"' "
cQuery  += "    and cv3_recdes <> ' ' "
cQuery  += "    and cv3_tabori = '"+cAlsChild+"' "
cQuery  += cAlsJoin
cQuery  := ChangeQuery(cQuery)
cAliasTrb   := RU01GETALS(cQuery)
While (cAliasTrb)->(! EOF())
    aTmp    := {(cAliasTrb)->CT2RECNO, {}}
    For nX := 1 To Len(aFields)
        xValue  := Nil
        If  ! aFields[nX, MODEL_FIELD_VIRTUAL] .And. ;
            aFields[nX, MODEL_FIELD_TIPO] $ "C|N|D"
                xValue  := &("('"+cAliasTrb+"')->" + aFields[nX, MODEL_FIELD_IDFIELD])
                If aFields[nX, MODEL_FIELD_TIPO] == "D"
                    xValue  := SToD(xValue)
                EndIf
        EndIf
        aAdd(aTmp[2], xValue)
    Next nX
    aAdd(aRet, aTmp)
    (cAliasTrb)->(dbSkip())
EndDo
(cAliasTrb)->(dbCloseArea())

Return aRet
