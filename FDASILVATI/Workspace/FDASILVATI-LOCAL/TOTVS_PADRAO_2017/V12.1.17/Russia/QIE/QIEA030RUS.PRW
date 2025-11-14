#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/{Protheus.doc} QIEA030RUS
Units of Measure master data (Russia)

@author Flavio Lopes
@since 21/02/2016
@version MA3 - Russia
/*/
Function QIEA030RUS(xRotAuto)
Local oBrowse as object
Private lQ030Auto as logical

lQ030Auto := (xRotAuto <> Nil)

oBrowse := BrowseDef()
oBrowse:Activate()

Return Nil

/*/{Protheus.doc} BrowseDef
Browse definition

@author Flavio Lopes
@since 21/02/2016
@version MA3 - Russia
/*/
//-------------------------------------------------------------------
Static Function BrowseDef()
Local oBrowse as object

oBrowse := FWLoadBrw("QIEA030")

Return oBrowse 

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu definition

@author Flavio Lopes
@since 21/02/2016
@version MA3 - Russia
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina :=  FWLoadMenuDef("QIEA030")
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de dados
@author 	Flavio Lopes
@since 		16/01/2016
@version 	1.0
@project	MA3
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oModel as object

oModel 	:= FwLoadModel('QIEA030')

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface
@author 	Flavio Lopes
@since 		16/01/2016
@version 	1.0
@project MA3
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel 	as object
Local oView		as object

oView	:= FWLoadView("QIEA030")

Return oView

//-----------------------------------------------------------------------
/*/{Protheus.doc} A207UMRUS
Load data in table SAH - Unit of Meassures. (specific for Russia)

@author 	Flavio Lopes
@since 		16/01/2016
@version 	1.0
@project	MA3
/*/
//-----------------------------------------------------------------------
Function A207UMRUS() 
Local aSAHData	as Array 
Local nX		as Numeric

aSAHData	:= {}

aAdd(aSAHData,{"ØÒ"	,"ØÒÓÊÀ"				,"COSA"					,"PIECE"				,"ØÒÓÊÀ"				})
aAdd(aSAHData,{"ÅÄ"	,"ÅÄÈÍÈÖÀ"				,"UNIDAD"				,"UNIT"					,"ÅÄÈÍÈÖÀ"				})
aAdd(aSAHData,{"ÑÌ"	,"ÑÀÍÒÈÌÅÒÐ"			,"CENTIMETRO"			,"CENTIMETER"			,"ÑÀÍÒÈÌÅÒÐ"			})
aAdd(aSAHData,{"M"	,"ÌÅÒÐ"					,"METRO"				,"METER"				,"ÌÅÒÐ"					})
aAdd(aSAHData,{"ÄÌ"	,"ÄÅÖÈÌÅÒÐ"				,"DECIMETRO"			,"DECIMETER"			,"ÄÅÖÈÌÅÒÐ"				})
aAdd(aSAHData,{"ÊÌ"	,"ÊÈËÎÌÅÒÐ"				,"KILOMETRO"			,"KILOMETER"			,"ÊÈËÎÌÅÒÐ"				})
aAdd(aSAHData,{"ÌÌ"	,"ÌÈËËÈÌÅÒÐ"			,"MILIMETRO"			,"MILLIMETER"			,"ÌÈËËÈÌÅÒÐ"			})
aAdd(aSAHData,{"ÌÃ"	,"ÌÈËËÈÃÐÀÌ"			,"MILIGRAMO"			,"MILLIGRAM"			,"ÌÈËËÈÃÐÀÌ"			})
aAdd(aSAHData,{"Ã"	,"ÃÐÀÌÌ"				,"GRAMO"				,"GRAM"					,"ÃÐÀÌÌ"				})
aAdd(aSAHData,{"ÊÃ"	,"ÊÈËÎÃÐÀÌÌ"			,"KILOGRAMO"			,"KILOGRAM"				,"ÊÈËÎÃÐÀÌÌ"			})
aAdd(aSAHData,{"Ò"	,"ÒÎÍÍÀ"				,"TON"					,"TON"					,"ÒÎÍÍÀ"				})
aAdd(aSAHData,{"Ë"	,"ËÈÒÐ"					,"LITRO"				,"LITER"				,"ËÈÒÐ"					})
aAdd(aSAHData,{"Ñ3"	,"ÑÀÍÒÈÌÅÒÐ ÊÓÁÈ×ÅÑÊÈÉ"	,"CENTIMETRO CUBICO"	,"CUBIC CENTIMETER"		,"ÑÀÍÒÈÌÅÒÐ ÊÓÁÈ×ÅÑÊÈÉ"	})
aAdd(aSAHData,{"Ì3"	,"ÊÓÁÎÌÅÒÐ"				,"METRO CUBICO"			,"CUBIC METER"			,"ÊÓÁÎÌÅÒÐ"				})
aAdd(aSAHData,{"ÌË"	,"ÌÈËËÈËÈÒÐ"			,"MILILITRO"			,"MILLILITER"			,"ÌÈËËÈËÈÒÐ"			})
aAdd(aSAHData,{"Ì2"	,"ÌÅÒÐ ÊÂÀÄÐÀÒÍÛÉ"		,"METRO CUADRADO"		,"SQUARE METER"			,"ÌÅÒÐ ÊÂÀÄÐÀÒÍÛÉ"		})
aAdd(aSAHData,{"Ä2"	,"ÄÅÖÈÌÅÒÐ ÊÂÀÄÐÀÒÍÛÉ"	,"DECIMETRO CUADRADO"	,"SQUARE DECIMETER"		,"ÄÅÖÈÌÅÒÐ ÊÂÀÄÐÀÒÍÛÉ"	})
aAdd(aSAHData,{"Ñ2"	,"ÑÀÍÒÈÌÅÒÐ ÊÂÀÄÐÀÒÍÛÉ"	,"CENTIMETRO CUADRADO"	,"SQUARE CENTIMETER"	,"ÑÀÍÒÈÌÅÒÐ ÊÂÀÄÐÀÒÍÛÉ"	})
aAdd(aSAHData,{"×Ñ"	,"×ÀÑ"					,"HORA"					,"HOUR"					,"×ÀÑ"					})
aAdd(aSAHData,{"ÄÍ"	,"ÄÅÍÜ"					,"DIA"					,"DAY"					,"ÄÅÍÜ"					})
aAdd(aSAHData,{"ÌÍ"	,"ÌÈÍÓÒÀ"				,"MINUTO"				,"MINUTE"				,"ÌÈÍÓÒÀ"				})
aAdd(aSAHData,{"ÑÊ"	,"ÑÅÊÓÍÄÀ"				,"SEC"					,"SECOND"				,"ÑÅÊÓÍÄÀ"				})

DbSelectArea("SAH") 
 
If !dbSeek(xFilial("SAH")) 
	For nX:=1 To Len(aSAHData)
		Reclock("SAH",.T.)
		SAH->AH_FILIAL	:= xFilial("SAH")
		SAH->AH_UNIMED	:= aSAHData[nX][1]
		SAH->AH_DESCPO	:= aSAHData[nX][2]
		SAH->AH_DESCES	:= aSAHData[nX][3]
		SAH->AH_DESCIN	:= aSAHData[nX][4]
		SAH->AH_UMRES	:= aSAHData[nX][5]
		MsUnlock()
	Next nX
EndIf

Return .T.

//merge branch 12.1.19