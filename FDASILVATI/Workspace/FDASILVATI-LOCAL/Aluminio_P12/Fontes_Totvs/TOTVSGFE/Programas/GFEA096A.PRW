#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA096A
Lotes Provisão


@sample
GFEA096()

@author Siegklenes.Beulke 
@since 09/01/2014
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Static Function ViewDef()
	Local oView := FWFormView():New()
	
	Local oStructGXE := FWFormStruct(2, "GXE")
	Local oStructGXF := FWFormStruct(2, "GXF")
	Local oStructGXD := FWFormStruct(2, "GXD")
	Local oModel := FWLoadModel("GFEA096")
	Local oCalcGXF := FWCalcStruct( oModel:GetModel( 'CALCGXF_VLR') )
	
	oStructGXF:RemoveField("GXF_FILIAL")
	oStructGXF:RemoveField("GXF_CODLOT")
	oStructGXD:RemoveField("GXD_FILIAL")
	oStructGXD:RemoveField("GXD_CODLOT")
	
	oStructGXE:AddGroup("GrpId" , "Geral", "", 2)
	oStructGXE:AddGroup("GrpCon", "Controle", "", 2)
	
	oStructGXE:SetProperty("GXE_CODLOT"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_DTCRIA"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_FILDE"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_FILATE"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_PERIOD"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_CDEMIT"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_DTDE"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	oStructGXE:SetProperty("GXE_DTATE"	,MVC_VIEW_GROUP_NUMBER, "GrpId")
	
	oStructGXE:SetProperty("GXE_SIT"	,MVC_VIEW_GROUP_NUMBER, "GrpCon")
	oStructGXE:SetProperty("GXE_DTSIT"	,MVC_VIEW_GROUP_NUMBER, "GrpCon")
	oStructGXE:SetProperty("GXE_MOTIVO"	,MVC_VIEW_GROUP_NUMBER, "GrpCon")
	
	oView:SetModel(oModel)
	
	oView:AddField("GFEA096_GXE",oStructGXE)
	oView:AddGrid("GFEA096_GXD",oStructGXD)
	oView:AddGrid("GFEA096_GXF",oStructGXF)
	oView:AddField( 'VIEWCALC_GXF', oCalcGXF, 'CALCGXF_VLR' )
	
	oView:SetOnlyView('GFEA096_GXF')
	oView:SetOnlyView('GFEA096_GXD')
		
	oView:CreateHorizontalBox( 'MASTER', 40 ) 
	oView:CreateHorizontalBox( 'DETAIL', 60 ) 	
	
	oView:CreateFolder('IDFOLDER', 'DETAIL') 
	oView:AddSheet('IDFOLDER', 'IDSHEET01', "Cálculos de Frete") 
	oView:AddSheet('IDFOLDER', 'IDSHEET02', "Lançamentos de Provisão")  
	
	oView:CreateHorizontalBox('DET_GXD' , 100,,, 'IDFOLDER', 'IDSHEET01')
	oView:CreateHorizontalBox('DET_GXF', 90,,, 'IDFOLDER', 'IDSHEET02')
	oView:CreateHorizontalBox('DET_GXFCALC', 10,,, 'IDFOLDER', 'IDSHEET02')
	
	oView:SetOwnerView("GFEA096_GXE",'MASTER')
	oView:SetOwnerView("GFEA096_GXD",'DET_GXD')
	oView:SetOwnerView("GFEA096_GXF",'DET_GXF')
	oView:SetOwnerView("VIEWCALC_GXF",'DET_GXFCALC')
Return oView