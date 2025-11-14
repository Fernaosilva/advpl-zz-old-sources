#include "GCPA310.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author Flavio Lopes Rasta

@since 22/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStruCAB:= FWFormStruct(1,'CO3')
Local oStruCO3:= FWFormStruct(1,'CO3')

oModel := MPFormModel():New('GCPA310')


oModel:addFields('CO3MASTER',,oStruCAB)
oModel:addGrid('CO3DETAIL','CO3MASTER',oStruCO3)

oModel:GetModel( 'CO3MASTER' ):SetOnlyView ( .T. )

oModel:SetRelation('CO3DETAIL', { { 'CO3_FILIAL','xFilial("CO3")' },;
					 { 'CO3_CODEDT', 'CO3_CODEDT' },;
					 { 'CO3_NUMPRO', 'CO3_NUMPRO' },;
					 { 'CO3_TIPO', 'CO3_TIPO' },;
					 { 'CO3_CODIGO', 'CO3_CODIGO' },;
					 { 'CO3_LOJA', 'CO3_LOJA' }}, CO3->(IndexKey(1)) )

oModel:GetModel( 'CO3DETAIL' ):SetNoDeleteLine(.T.)
oModel:SetPrimaryKey({})

oModel:GetModel('CO3DETAIL'):SetLoadFilter({{'CO3_STATUS',"'5'",MVC_LOADFILTER_EQUAL}})
oModel:SetActivate({|oModel|A310AtPrcs(oModel) })


oModel:SetDescription(STR0001)	//'Repacturação de Preços'
Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author Flavio Lopes Rasta

@since 22/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView
Local oModel := ModelDef()
Local oStruCAB:= FWFormStruct(2,'CO3',{|cCampo|  AllTrim(cCampo) $ "CO3_FILIAL,CO3_CODIGO,CO3_LOJA,CO3_NOME"})
Local oStruCO3:= FWFormStruct(2,'CO3',{|cCampo|  AllTrim(cCampo) $ "CO3_CODPRO,CO3_VLUNIT,CO3_VALATU,CO3_VLRPRE,CO3_PERCRJ,CO3_VALRRJ"})

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('VIEW_CAB' , oStruCAB,'CO3MASTER' )
oView:AddGrid('VIEW_CO3' , oStruCO3,'CO3DETAIL')
    
oModel:GetModel( 'CO3DETAIL' ):SetNoInsertLine(.T.)    

oView:CreateHorizontalBox( 'SUPERIOR', 20)
oView:CreateHorizontalBox( 'INFERIOR', 80)


oView:SetOwnerView('VIEW_CAB','SUPERIOR')
oView:SetOwnerView('VIEW_CO3','INFERIOR')

oView:EnableTitleView('VIEW_CAB')
oStruCO3:SetProperty('*', 	MVC_VIEW_CANCHANGE,.F.)
oStruCO3:SetProperty('CO3_PERCRJ', 	MVC_VIEW_CANCHANGE,.T.)

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} A310Reaj()
Gatilho para calculo do percentual de reajuste do preço

@author Flavio Lopes Rasta

@since 22/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function A310Reaj()
Local oModel 		:= FwModelActive()
Local nValAtu 	
Local nValPerc	
Local nValReaj	
oModel := oModel:GetModel('CO3DETAIL')
nValReaj := oModel:GetValue('CO3_VALRRJ')

If IsInCallStack("GCPA300")
	nValAtu 	:= oModel:GetValue('CO3_VALATU')
	nValPerc 	:= oModel:GetValue('CO3_PERCRJ')
	nValReaj 	:= nValAtu + (nValAtu * (nValPerc/100))
Endif
	 
Return nValReaj	

//-------------------------------------------------------------------
/*/{Protheus.doc} GCP310Atu(oModel)
Gravação do preço atual

@author Flavio Lopes Rasta

@since 22/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GCP310Atu(oModel300)
Local aSaveLines := FWSaveRows()
Local aAtuProd		:= {}
Local aLChanged		:= {}
Local oModel    		:= FWModelActive()
Local oModelCO2A		:= oModel300:GetModel('CO2DETAIL')
Local oModelCO3A 	:= oModel300:GetModel('CO3DETAIL')
Local oModelCO3 		:= oModel:GetModel('CO3DETAIL')
Local oModelCAB		:= oModel:GetModel('CO3MASTER')
Local nX,nY,nZ

aLChanged := oModelCO3:GetLinesChanged()

For nX := 1 To Len(aLChanged)
	oModelCO3:GoLine(aLChanged[nX])
	Aadd(aAtuProd,{oModelCO3:GetValue('CO3_CODPRO'),oModelCO3:GetValue('CO3_VALRRJ'), oModelCO3:GetValue('CO3_PERCRJ')})		
Next
oModelCO3A:SetNoUpdateLine(.F.)
For nX:=1 To Len(aAtuProd)
	For nY := 1 To oModelCO2A:Length()
		oModelCO2A:GoLine(nY)
		If aAtuProd[nX][1] == oModelCO2A:GetValue('CO2_CODPRO') 
			For nZ := 1 To oModelCO3A:Length()
				oModelCO3A:GoLine(nZ)
				If oModelCO3A:GetValue('CO3_CODIGO') == oModelCAB:GetValue('CO3_CODIGO') .And. oModelCO3A:GetValue('CO3_LOJA') == oModelCAB:GetValue('CO3_LOJA');
					.And. oModelCO3A:GetValue('CO3_STATUS') == '5'  
					oModelCO3A:SetValue('CO3_VALATU',aAtuProd[nX][2])					
					oModelCO3A:SetValue('CO3_PERCRJ',aAtuProd[nX][3])
				Endif
			Next
		Endif
	Next 
Next
oModelCO3A:SetNoUpdateLine(.T.)
FWRestRows( aSaveLines )

Return .T.



//-------------------------------------------------------------------
/*/{Protheus.doc} A310AtPrcs(oModel)
Função que atualiza o percentual dos produtos

@author Matheus Lando

@since 22/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function A310AtPrcs(oModel)
Local oCO3Detail 	:= oModel:GetModel( 'CO3DETAIL' )
Local nI 			:= 0
Local aPrcs 		:= A300GetPrcs()

For nI := 1 To Len(aPrcs)	
	oCO3Detail:GoLine(nI)
	If oCO3Detail:GetValue('CO3_CODPRO') == aPrcs[nI, 1]
		oCO3Detail:SetValue('CO3_PERCRJ', aPrcs[nI, 2])								
	EndIf
Next nI	

Return Nil