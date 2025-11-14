#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author thiago.santos

@since 12/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStr1:= FWFormStruct(1,'SER')
Local oStr2:= FWFormStruct(1, 'SE1')

oModel := MPFormModel():New('SMCHQSA1')
oModel:SetDescription('Cheque')

oStr1:SetProperty('ER_PESSOA',MODEL_FIELD_INIT,FWBuildFeature( STRUCT_FEATURE_INIPAD, "SE1->E1_PESSOA"))
oStr1:SetProperty('ER_VALOR',MODEL_FIELD_INIT,FWBuildFeature( STRUCT_FEATURE_INIPAD, "SE1->E1_SALDO"))
oStr1:SetProperty('ER_TIPO',MODEL_FIELD_INIT, FWBuildFeature( STRUCT_FEATURE_INIPAD, "'R'"))
oStr1:SetProperty('ER_FILORIG',MODEL_FIELD_INIT,FWBuildFeature( STRUCT_FEATURE_INIPAD, "cFilAnt"))
oStr1:SetProperty('ER_NOMINAL',MODEL_FIELD_INIT,FWBuildFeature( STRUCT_FEATURE_INIPAD, "Posicione('SA1', 1, SE1->E1_PESSOA, 'A1_NOME')"))
oStr1:SetProperty('ER_CIDADE',MODEL_FIELD_INIT,FWBuildFeature( STRUCT_FEATURE_INIPAD, "Posicione('SA1', 1, SE1->E1_PESSOA, 'A1_MUN')"))
oStr1:SetProperty('ER_STATUS',MODEL_FIELD_INIT,FWBuildFeature( STRUCT_FEATURE_INIPAD, "'3'"))
oModel:addFields('SERMASTER',,oStr1)

oModel:getModel('SERMASTER'):SetDescription('Cheque')


Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author thiago.santos

@since 12/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView
Local oModel := ModelDef()

 
Local oStr1:= FWFormStruct(2, 'SER')
oView := FWFormView():New()

oView:SetModel(oModel)
oView:SetCloseOnOK({|| .T. })
oView:AddField('VIEWSER' , oStr1,'SERMASTER' ) 
oStr1:SetProperty('ER_VALOR', MVC_VIEW_CANCHANGE,.F.)
oStr1:RemoveField( 'ER_PESSOA' )
oStr1:RemoveField( 'ER_DOC' )

oStr1:RemoveField( 'ER_TIPO' )

oStr1:RemoveField( 'ER_FILORIG' )



oStr1:RemoveField( 'ER_CIDADE' )

oStr1:RemoveField( 'ER_NOMINAL' )

oStr1:RemoveField( 'ER_DTBAIXA' )

oStr1:RemoveField( 'ER_EMISSAO' )
oView:CreateHorizontalBox( 'BOXFORM1', 100)
oView:SetOwnerView('VIEWSER','BOXFORM1')

Return oView

Function GetBankDes(cBanco)
Local cRet  := ""
Local aArea := GetArea()

DbSelectArea("Z11")
DbSetOrder(1)
If DbSeek(cBanco)
	cRet := Z11_NOME
EndIf

RestArea(aArea)
Return cRet