#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH" 
#INCLUDE "FWMVCDEF.CH"
			
//-------------------------------------------------------------------
/*/{Protheus.doc} JURAZ08
Parâmetros para sincronização

@author André Spirigoni Pinto
@since 12/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURAZ08()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( "Parâmetros Gerais BPO" )
oBrowse:SetAlias( "Z08" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "Z08" )
JurSetBSize( oBrowse )

oBrowse:Activate()

JZ08Carga()

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura

@author André Spirigoni Pinto
@since 12/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

//aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { "Visualizar", "VIEWDEF.JURAZ08", 0, 2, 0, NIL } ) // "Visualizar"
                                              	
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de parâmetros que serão sincronizados

@author André Spirigoni Pinto
@since 12/03/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel  := FWLoadModel( "JURAZ08" )
Local oStructZ08
Local oView

oStructZ08 := FWFormStruct( 2, "Z08" )

JurSetAgrp( 'Z08',, oStructZ08 )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "Z08MASTER", oStructZ08, "Z08MASTER"  )   
                                                   
oView:CreateHorizontalBox( "PRINCIPAL" , 100 )

oView:SetOwnerView( "Z08MASTER" , "PRINCIPAL" )

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados da lista de parâmetros que serão sincronizados

@author André Spirigoni Pinto
@since 06/03/14
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oStructZ08 := NIL
Local oModel     := NIL

//-----------------------------------------
//Monta a estrutura do formulário com base no dicionário de dados
//-----------------------------------------
oStructZ08 := FWFormStruct(1,"Z08")

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURAZ08", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)

oModel:AddFields( "Z08MASTER", /*cOwner*/, oStructZ08,/*Pre-Validacao*/,/*Pos-Validacao*/)
oModel:GetModel( "Z08MASTER" ):SetDescription( "Parâmetros Gerais BPO" ) //"Parâmetros Gerais BPO"

JurSetRules( oModel, "Z08MASTER",, 'Z08' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JZ08PConte
Retorna o conteúdo do parâmetro

@author André Spirigoni Pinto
@since 10/03/14
@version 1.0

/*/
//-------------------------------------------------------------------
Function JZ08PConte(cParam)
Local cRet := ''

cRet := SuperGetMv(cParam,.F.,'-')

If valtype(cRet) != 'C'
	cRet := AllTrim(cValToChar(cRet))
Endif

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JZ08PDesc
Retorna a descrição do parâmetro

@author André Spirigoni Pinto
@since 12/03/14
@version 1.0

/*/
//-------------------------------------------------------------------
Function JZ08PDesc(cParam)
Local cRet := ''
Local aArea := GetArea()

dbSelectArea("SX6")
dbSetOrder(1)

If dbSeek( xFilial("SX6")+cParam )   
	cRet := AllTrim(X6Descric()) + AllTrim(X6Desc1()) + AllTrim(X6Desc2())
EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JZ08PTipo
Retorna o tipo do parâmetro

@author André Spirigoni Pinto
@since 12/03/14
@version 1.0

/*/
//-------------------------------------------------------------------
Function JZ08PTipo(cParam)
Local cRet := ''
Local aArea := GetArea()

dbSelectArea("SX6")
dbSetOrder(1)

If dbSeek( xFilial("SX6")+cParam )   
	cRet := SX6->X6_TIPO
EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JZ08Carga
Carga Inicial dos parâmetros que devem ficar disponíveis para sincronização

@author André Spirigoni Pinto
@since 20/03/14
@version 1.0

/*/
//-------------------------------------------------------------------
Function JZ08Carga()
Local lRet := .T.
Local oModelZ08
Local aArea := GetArea()
Local aAreaZ08 := Z08->( GetArea() )
Local aZ08 := {}
Local nCt := 0

//Lista de parâmetros que devem ser incluídos por padrão
aAdd( aZ08, "MV_ZURVIST" )
aAdd( aZ08, "MV_ZURVIDI" )
aAdd( aZ08, "MV_ZTOKENT" )

//Valida se os parâmetros já existem e inclui o restante
For nCt := 1 To Len(aZ08)
	Z08->( dbSetOrder( 1 ) )
	
	If !Z08->( dbSeek( xFilial( 'Z08' ) + aZ08[nCt] ) )   
		
		oModelZ08 := FWLoadModel( 'JURAZ08' )
		oModelZ08:SetOperation( 3 )
		oModelZ08:Activate()
		oModelZ08:SetValue("Z08MASTER","Z08_PARAM",aZ08[nCt])
		
		If oModelZ08:VldData()
			oModelZ08:CommitData()
		Else
			lRet := .F.	
		Endif
		
		oModelZ08:DeActivate()
	EndIf
Next

RestArea( aAreaZ08 )
RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JZ08PVld
Valida se o parâmetro existe

@author André Spirigoni Pinto
@since 06/06/14
@version 1.0

/*/
//-------------------------------------------------------------------
Function JZ08PVld(cParam)
Local lRet := .F.
Local aArea := GetArea()

dbSelectArea("SX6")
dbSetOrder(1)

If dbSeek( xFilial("SX6")+cParam )   
	lRet := .T.
EndIf

RestArea(aArea)

Return lRet