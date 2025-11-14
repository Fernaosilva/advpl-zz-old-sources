#Include "Protheus.ch"
#Include "FwMVCDef.ch"
#Include "RU09D01.ch"

/*/{Protheus.doc} RU09D01
VAT Rates
@author felipe.morais
@since 02/06/2017
@version P12.1.16

@type function
/*/
//////////
Function RU09D01()
Local lRet as Logical
Local oBrowse as Object

Private aRotina as Array

PreLoad()

lRet := .T.
aRotina := MenuDef()

oBrowse := FwMBrowse():New()
oBrowse:SetAlias("F30")
oBrowse:SetDescription(STR0001)
oBrowse:Activate()
Return(lRet)

/*/{Protheus.doc} ModelDef
VAT Rates - Model
@author felipe.morais
@since 02/06/2017
@version P12.1.16

@type function
/*/

Static Function ModelDef()
Local oModel as Object
Local oStrF30 as Object

oStrF30 := FWFormStruct(1, "F30")
oModel := MPFormModel():New("RU09D01", , , , )

oModel:AddFields("F30MASTER", Nil, oStrF30)
oModel:SetPrimaryKey({"F30_FILIAL", "F30_CODE"})
Return(oModel)

/*/{Protheus.doc} ViewDef
VAT Rates - View
@author felipe.morais
@since 02/06/2017
@version P12.1.16

@type function
/*/

Static Function ViewDef()
Local oView as Object
Local oModel as Object
Local oStrF30 as Object

oModel := ModelDef()
oStrF30 := FWFormStruct(2, "F30")

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField("F30", oStrF30, "F30MASTER")
Return(oView)

/*/{Protheus.doc} MenuDef
VAT Rates - View
@author felipe.morais
@since 02/06/2017
@version P12.1.16

@type function
/*/

Static Function MenuDef()
Local aRet as Array

aRet := {{STR0002, "VIEWDEF.RU09D01", 0, 2, 0, Nil}}
Return(aRet)

/*/{Protheus.doc} PreLoad
VAT Rates - Load default records.
@author felipe.morais
@since 02/06/2017
@version P12.1.16

@type function
/*/

Static Function PreLoad()
Local lRet as Logical
Local aArea as Array
Local aAreaF30 as Array

lRet := .T.
aArea := GetArea()
aAreaF30 := F30->(GetArea())

DbSelectArea("F30")
F30->(DbSetOrder(1))
If !(F30->(DbSeek(xFilial("F30"))))
	// 18 %
	RecLock("F30", .T.)
	F30->F30_FILIAL := xFilial("F30")
	F30->F30_CODE := "0001"
	F30->F30_DESC := "18 %"
	F30->F30_RATE := "18"
	F30->F30_EXEMPT := "2"
	F30->(MsUnlock())
	
	// 10 %
	RecLock("F30", .T.)
	F30->F30_FILIAL := xFilial("F30")
	F30->F30_CODE := "0002"
	F30->F30_DESC := "10 %"
	F30->F30_RATE := "10"
	F30->F30_EXEMPT := "2"
	F30->(MsUnlock())
	
	// 18 / 118
	RecLock("F30", .T.)
	F30->F30_FILIAL := xFilial("F30")
	F30->F30_CODE := "0003"
	F30->F30_DESC := "18 / 118"
	F30->F30_RATE := "18/118"
	F30->F30_EXEMPT := "2"
	F30->(MsUnlock())
	
	// 10 / 110
	RecLock("F30", .T.)
	F30->F30_FILIAL := xFilial("F30")
	F30->F30_CODE := "0004"
	F30->F30_DESC := "10 / 110"
	F30->F30_RATE := "10/110"
	F30->F30_EXEMPT := "2"
	F30->(MsUnlock())
	
	// 0 %
	RecLock("F30", .T.)
	F30->F30_FILIAL := xFilial("F30")
	F30->F30_CODE := "0005"
	F30->F30_DESC := "0 %"
	F30->F30_RATE := "0"
	F30->F30_EXEMPT := "2"
	F30->(MsUnlock())
	
	// No VAT
	RecLock("F30", .T.)
	F30->F30_FILIAL := xFilial("F30")
	F30->F30_CODE := "0006"
	F30->F30_DESC := "No VAT"
	F30->F30_RATE := "0"
	F30->F30_EXEMPT := "1"
	F30->(MsUnlock())
Endif

RestArea(aAreaF30)
RestArea(aArea)
Return(lRet)
//merge branch 12.1.19