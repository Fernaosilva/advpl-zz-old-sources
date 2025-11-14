#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "XMLXFUN.CH"

#DEFINE _TAB CHR(09)
#DEFINE _TXT_BEGIN 1
#DEFINE _TXT_END 2
 
/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEBI01
Geração de arquivo para BI (Freight Expenses Fact)
Generico.
    
@sample
GFEBI01()     

@author Felipe M.
@since 19/12/11
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEBI01()

	Local aParam := {,}, aFiles := {}
    Private cTxt, cArqLog, cTxtArq, cInfoLine
    //Carrega os dados do de/para de filiais;
    Private aArrFil := LoadFil()
    Private cAliasBI
    Private aCachePict := {}
    Private aCacheGV3 := LoadGV3()
    Private aCacheGV5 := LoadGV5()
    
	If !IsBlind()
		If !Pergunte("GFEBI01", .T.)
			Return
		EndIf  
	EndIf

	AAdd(aCachePict, PesqPict("GW8", "GW8_QTDE"  ))
	AAdd(aCachePict, PesqPict("GW8", "GW8_PESOR" ))
	AAdd(aCachePict, PesqPict("GW8", "GW8_VOLUME"))
	AAdd(aCachePict, PesqPict("GW8", "GW8_PESOC" ))
	AAdd(aCachePict, PesqPict("GW8", "GW8_VALOR" ))
	AAdd(aCachePict, PesqPict("GWI", "GWI_VLFRET"))
	AAdd(aCachePict, PesqPict("GWF", "GWF_VLPIS" ))
	AAdd(aCachePict, PesqPict("GWF", "GWF_VLICMS"))
	AAdd(aCachePict, PesqPict("GW2", "GW2_VLINSS"))

	//Analisa qual parametros foi escolhido para filtrar o periodo
	If MV_PAR01 = 1

		GFEConout("INFO",GetNewPar("MV_GFEBI01",""))

		aParam := GFEBIXML(GetNewPar("MV_GFEBI01",""))

		If aParam == NIL
			Help( ,, 'HELP',, "O arquivo de parâmetros informado não foi encontrado.", 1, 0,)
			Return
		EndIf

		cArqLog := aParam[3]
    Else

    	If MV_PAR02 == 1
			aParam[1] := MV_PAR03
			aParam[2] := MV_PAR04
		Else
			aParam[1] := date() - MV_PAR05
			aParam[2] := date() + MV_PAR06
		EndIf

		cArqLog := Alltrim(MV_PAR07)
	EndIf

	cArqLog += "/" + U_GFEBI01F()

	cAliasBI := GFEProcDF( {{"", Replicate("z", 12)}, aParam}) //Recebe o nome da tabela temporaria

	nExistArq :=  ADIR(cArqLog, aFiles)

   	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf

	/*
	cHead := "CD_Company"                     + _TAB
	cHead += "CD_Site"                        + _TAB
	cHead += "CD_Business_Unit"               + _TAB
	cHead += "CD_Currency"                    + _TAB
	cHead += "CD_City"                        + _TAB
	cHead += "CD_State"                       + _TAB
	cHead += "CD_Country"                     + _TAB
	cHead += "CD_Geography_Region"            + _TAB
	cHead += "CD_Comercial_Territory"         + _TAB
	cHead += "CD_MicroTerritory"              + _TAB //10
	cHead += "CD_Operation_Nature"            + _TAB
	cHead += "CD_ShipVia"                     + _TAB
	cHead += "CD_Representative"              + _TAB
	cHead += "CD_Vendors"                     + _TAB
	cHead += "CD_Item"                        + _TAB
	cHead += "CD_Commercial_Product"          + _TAB
	cHead += "CD_Carrier"                     + _TAB
	cHead += "CD_Emitter"                     + _TAB
	cHead += "CD_Emitter_Sender"              + _TAB
	cHead += "CD_NF_Type"                     + _TAB //20
	cHead += "CD_Broker"                      + _TAB
	cHead += "CD_Calc_Type"                   + _TAB
	cHead += "CD_Freight_Type"                + _TAB
	cHead += "CD_Vehicle_Type"                + _TAB
	cHead += "CD_Redispatch"                  + _TAB
	cHead += "CD_Sale_Forma_Bill_Series"      + _TAB
	cHead += "CD_Sale_Forma_Bill_Number"      + _TAB
	cHead += "CD_Freight_Document"            + _TAB
	cHead += "CD_Romaneio"                    + _TAB
	cHead += "CD_Freight_Item"                + _TAB //30
	cHead += "DT_Day"                         + _TAB
	cHead += "DT_NF_Create"                   + _TAB
	cHead += "DT_NF_Create_Time"              + _TAB
	cHead += "DT_Material_Out"                + _TAB
	cHead += "DT_Material_Out_Time"           + _TAB
	cHead += "DT_Material_Delivery"           + _TAB
	cHead += "DT_Material_Delivery_Time"      + _TAB
	cHead += "DT_Material_Delivery_Prev"      + _TAB
	cHead += "DT_Material_Delivery_Prev_Time" + _TAB
	cHead += "DT_Material_Out_Prev"           + _TAB //40
	cHead += "DT_Material_Out_Prev_Time"      + _TAB
	cHead += "NM_Freight_Value"               + _TAB
	cHead += "NM_Daily_Value"                 + _TAB
	cHead += "NM_Delivery_Value"              + _TAB
	cHead += "NM_Freight_Weight"              + _TAB
	cHead += "NM_Val_Freight_Value"           + _TAB
	cHead += "NM_Freight_Unit_Value"          + _TAB
	cHead += "NM_Toll_Value"                  + _TAB
	cHead += "NM_GRIS_Value"                  + _TAB
	cHead += "NM_ITR_Value"                   + _TAB //50
	cHead += "NM_Suframa_Value"               + _TAB
	cHead += "NM_Insurance_Value"             + _TAB
	cHead += "NM_Collect_Tax"                 + _TAB
	cHead += "NM_Delivery_Tax"                + _TAB
	cHead += "NM_Dispatch_Tax"                + _TAB
	cHead += "NM_Freight_Document_Tax"        + _TAB
	cHead += "NM_ICMS_Value"                  + _TAB
	cHead += "NM_PIS_Value"                   + _TAB
	cHead += "NM_COFINS_Value"                + _TAB
	cHead += "NM_ISS_Value"                   + _TAB //60
	cHead += "NM_Total_Product_Quantity"      + _TAB
	cHead += "NM_Total_Product_Brute_Weight"  + _TAB
	cHead += "NM_Total_Product_Cubage"        + _TAB
	cHead += "NM_Total_Product_Weight_Cubed"  + _TAB
	cHead += "NM_Total_Product_Value"         + _TAB
	cHead += "NM_Freight_Document_Value"      + _TAB
	cHead += "NM_Discharge_Value"             + _TAB
	cHead += "NM_IRRF_Value"                  + _TAB
	cHead += "NM_SEST_SENAT_Value"            + _TAB
	cHead += "NM_INSS_Partner_Value"          + _TAB //70
	cHead += "NM_Anticipation_Value"          + _TAB
	cHead += "NM_ISS_Partner_Value"           + _TAB
	cHead += "NM_PIS_COFINS_Tot_Prev"         + _TAB
	cHead += "NM_Freight_Normal_Prev"         + _TAB
	cHead += "NM_ICMS_Normal_Prev"            + _TAB
	cHead += "NM_PIS_COFINS_Normal_Prev"      + _TAB
	cHead += "NM_Freight_Redesp_Prev"         + _TAB
	cHead += "NM_ICMS_Redesp_Prev"            + _TAB
	cHead += "NM_PIS_COFINS_Redesp_Prev"      + _TAB
	cHead += "NM_Qtd_Redesp_Prev"             + _TAB //80
	cHead += "NM_ICMS_Daily_Prev"             + _TAB
	cHead += "NM_PIS_COFINS_Daily_Prev"       + _TAB
	cHead += "NM_Qtd_Daily_Prev"              + _TAB
	cHead += "NM_Freight_Reent_Prev"          + _TAB
	cHead += "NM_ICMS_Reent_Prev"             + _TAB
	cHead += "NM_PIS_COFINS_Reent_Prev"       + _TAB
	cHead += "NM_Qtd_Reent_Prev"              + _TAB
	cHead += "NM_Freight_Devol_Prev"          + _TAB
	cHead += "NM_ICMS_Devol_Prev"             + _TAB
	cHead += "NM_PIS_COFINS_Devol_Prev"       + _TAB //90
	cHead += "NM_Qtd_Devol_Prev"              + _TAB
	cHead += "NM_Freight_Auton_Prev"          + _TAB
	cHead += "NM_Freight_Tot_Real"            + _TAB
	cHead += "NM_ICMS_Tot_Real"               + _TAB
	cHead += "NM_PIS_COFINS_Tot_Real"         + _TAB
	cHead += "NM_Freight_Normal_Real"         + _TAB
	cHead += "NM_ICMS_Normal_Real"            + _TAB
	cHead += "NM_PIS_COFINS_Normal_Real"      + _TAB
	cHead += "NM_Freight_Redesp_Real"         + _TAB
	cHead += "NM_ICMS_Redesp_Real"            + _TAB //100
	cHead += "NM_PIS_COFINS_Redesp_Real"      + _TAB
	cHead += "NM_Qtd_Redesp_Real"             + _TAB
	cHead += "NM_Daily_Real"                  + _TAB
	cHead += "NM_ICMS_Daily_Real"             + _TAB
	cHead += "NM_PIS_COFINS_Daily_Real"       + _TAB
	cHead += "NM_Qtd_Daily_Real"              + _TAB
	cHead += "NM_Freight_Reent_Real"          + _TAB
	cHead += "NM_ICMS_Reent_Real"             + _TAB
	cHead += "NM_PIS_COFINS_Reent_Real"       + _TAB
	cHead += "NM_Qtd_Reent_Real"              + _TAB //110
	cHead += "NM_Freight_Devol_Real"          + _TAB
	cHead += "NM_ICMS_Devol_Real"             + _TAB
	cHead += "NM_PIS_COFINS_Devol_Real"       + _TAB
	cHead += "NM_Qtd_Devol_Real"              + _TAB
	cHead += "NM_Freight_Auton_Real"          + _TAB
	cHead += "NM_Taxes_Auton_Real"            + _TAB
	cHead += "NM_INSS_Auton_Real"             + CRLF //117
	*/
	
	cHead := U_GFEBI01H()

	AddToTxtBI(cHead, _TXT_BEGIN)

	dbSelectArea(cAliasBI)
	(cAliasBI)->( dbGotop() )
	While !(cAliasBI)->( Eof() )
		/*
		
		// -- 1 -----
        cLinha := Iif( Empty(RetEmpFil((cAlias)->FILIAL, (cAlias)->GW1_FILIAL)), (cAlias)->FILIAL, RetEmpFil((cAlias)->FILIAL, (cAlias)->GW1_FILIAL)[1] ) + _TAB // CD_Company
		cLinha += Iif( Empty(RetEmpFil((cAlias)->FILIAL, (cAlias)->GW1_FILIAL)), (cAlias)->GW1_FILIAL, RetEmpFil((cAlias)->FILIAL, (cAlias)->GW1_FILIAL)[2] ) + _TAB // CD_Site
		cLinha += (cAlias)->GW8_UNINEG                           + _TAB // CD_Business_Unit
		cLinha += Replicate("_", 8)                              + _TAB // CD_Currency
		cLinha += (cAlias)->GW_NMCIDD                            + _TAB // CD_City
		cLinha += (cAlias)->GWU_UFD                              + _TAB // CD_State
		cLinha += POSICIONE("SYA",1, XFILIAL("SYA") + (cAlias)->GW_PAIS,"YA_DESCR") + _TAB // CD_Country
		cLinha += (cAlias)->GW_DSREDS                            + _TAB // CD_Geography_Region
		cLinha += (cAlias)->GW1_REGCOM                           + _TAB // CD_Comercial_Territory
		cLinha += Replicate("_", 12)                             + _TAB // CD_MicroTerritory
		// -- 10 -----
		cLinha += (cAlias)->GW8_INFO1                            + _TAB // CD_Operation_Nature
		cLinha += Replicate("_", 12)                             + _TAB // CD_ShipVia
		cLinha += "0"                                            + _TAB // CD_Representative
		cLinha += (cAlias)->GW8_INFO2                            + _TAB // CD_Vendors
		cLinha += (cAlias)->GW8_ITEM                             + _TAB // CD_Item
		cLinha += Replicate("_", 16)                             + _TAB // CD_Commercial_Product
		cLinha += (cAlias)->GW1_TRANSP                           + _TAB // CD_Carrier
		cLinha += (cAlias)->GW1_CDDEST                           + _TAB // CD_Emitter
		cLinha += (cAlias)->GW1_CDREM                            + _TAB // CD_Emitter_Sender
		cLinha += RecnoGV5((cAlias)->GW1_CDTPDC)	             + _TAB // CD_NF_Type
		// -- 20 -----
		cLinha += Replicate("_", 12)                             + _TAB // CD_Broker
		cLinha += (cAlias)->GWF_TPCALC                           + _TAB // CD_Calc_Type
		cLinha += (cAlias)->GW1_TPFRET                           + _TAB // CD_Freight_Type 
		cLinha += RecNoGV3((cAlias)->GWN_CDTPVC)                 + _TAB // CD_Vehicle_Type
		cLinha += (cAlias)->GW_REDESP                            + _TAB // CD_Redispatch
		cLinha += (cAlias)->GW1_SERDC                            + _TAB // CD_Sale_Forma_Bill_Series
		cLinha += (cAlias)->GW1_NRDC                             + _TAB // CD_Sale_Forma_Bill_Number
		cLinha += "Documento não disponível"                     + _TAB // CD_Freight_Document
		cLinha += (cAlias)->GW1_NRROM                            + _TAB // CD_Romaneio
		cLinha += (cAlias)->GW_CDCLFR                            + _TAB // CD_Freight_Item
		// -- 30 -----
		cLinha += DToC((cAlias)->GW1_DTIMPL)                     + _TAB // DT_Day
		cLinha += DToC((cAlias)->GW1_DTEMIS)                     + _TAB // DT_NF_Create
		cLinha += PrintHora((cAlias)->GW1_HRIMPL)                + _TAB // DT_NF_Create_Time
		cLinha += DToC((cAlias)->GW1_DTSAI)                      + _TAB // DT_Material_Out
		cLinha += PrintHora((cAlias)->GW1_HRSAI)                 + _TAB // DT_Material_Out_Time
		cLinha += DToC((cAlias)->GWU_DTENT)                      + _TAB // DT_Material_Delivery
		cLinha += PrintHora((cAlias)->GWU_HRENT)                 + _TAB // DT_Material_Delivery_Time
		cLinha += DToC((cAlias)->GW1_DTPENT)                     + _TAB // DT_Material_Delivery_Prev
		cLinha += PrintHora((cAlias)->GW1_HRPENT)                + _TAB // DT_Material_Delivery_Prev_Time
		cLinha += DToC((cAlias)->GW1_DTPSAI)                     + _TAB // DT_Material_Out_Prev
		// -- 40 -----
		cLinha += PrintHora((cAlias)->GW1_HRPSAI)                + _TAB // DT_Material_Out_Prev_Time
		cLinha += FormataValor((cAlias)->GW_VLFRET , aPict[6])   + _TAB // NM_Freight_Value
		cLinha += FormataValor((cAlias)->GW_VLDIAR , aPict[6])   + _TAB // NM_Daily_Value
		cLinha += "0,00"										 + _TAB // NM_Delivery_Value
		cLinha += "0,0000"										 + _TAB // NM_Freight_Weight
		cLinha += "0,00"										 + _TAB // NM_Val_Freight_Value
		cLinha += "0,00"										 + _TAB // NM_Freight_Unit_Value
		cLinha += "0,00"										 + _TAB // NM_Toll_Value
		cLinha += "0,00"										 + _TAB // NM_GRIS_Value
		cLinha += "0,00"										 + _TAB // NM_ITR_Value		
		// -- 50 -----
		cLinha += "0,00"										 + _TAB // NM_Suframa_Value
		cLinha += "0,00"										 + _TAB // NM_Insurance_Value
		cLinha += "0,00"										 + _TAB // NM_Collect_Tax
		cLinha += "0,0000"										 + _TAB // NM_Delivery_Tax
		cLinha += "0,0000"										 + _TAB // NM_Dispatch_Tax
		cLinha += "0,0000"										 + _TAB // NM_Freight_Document_Tax
		cLinha += FormataValor((cAlias)->GW_VLICMS , aPict[8])   + _TAB // NM_ICMS_Value
		cLinha += "0,00"										 + _TAB // NM_PIS_Value 
		cLinha += "0,00"										 + _TAB // NM_COFINS_Value
		cLinha += "0,00"										 + _TAB // NM_ISS_Value
		// -- 60 -----
		cLinha += FormataValor((cAlias)->GW8_QTDE  , aPict[1])   + _TAB // NM_Total_Product_Quantity
		cLinha += FormataValor((cAlias)->GW8_PESOR , aPict[2])   + _TAB // NM_Total_Product_Brute_Weight
		cLinha += FormataValor((cAlias)->GW8_VOLUME, aPict[3])   + _TAB // NM_Total_Product_Cubage
		cLinha += FormataValor((cAlias)->GW8_PESOC , aPict[4])   + _TAB // NM_Total_Product_Weight_Cubed
		cLinha += FormataValor((cAlias)->GW8_VALOR , aPict[5])   + _TAB // NM_Total_Product_Value
		cLinha += "0,00"										 + _TAB // NM_Freight_Document_Value
		cLinha += 												 + _TAB // NM_Discharge_Value
		cLinha +=												 + _TAB // NM_IRRF_Value
		cLinha +=												 + _TAB // NM_SEST_SENAT_Value
		cLinha +=												 + _TAB // NM_INSS_Partner_Value		
		// -- 70 ----
		cLinha +=												 + _TAB // NM_Anticipation_Value
		cLinha +=												 + _TAB // NM_ISS_Partner_Value
		cLinha += FormataValor((cAlias)->Pr_TotPisC, aPict[7]) 	 + _TAB // NM_PIS_COFINS_Tot_Prev
		cLinha += FormataValor((cAlias)->Pr_VlFrtNr, aPict[6])   + _TAB // NM_Freight_Normal_Prev
		cLinha += FormataValor((cAlias)->Pr_ICMSnr , aPict[8])   + _TAB // NM_ICMS_Normal_Prev
		cLinha += FormataValor((cAlias)->Pr_PISNorm, aPict[7]) 	 + _TAB // NM_PIS_COFINS_Normal_Prev
		cLinha += FormataValor((cAlias)->Pr_Redesp , aPict[6]) 	 + _TAB // NM_Freight_Redesp_Prev
		cLinha += FormataValor((cAlias)->Pr_ICMSRed, aPict[8])   + _TAB // NM_ICMS_Redesp_Prev
		cLinha += FormataValor((cAlias)->Pr_PISRed , aPict[7]) 	 + _TAB // NM_PIS_COFINS_Redesp_Prev
		cLinha += AllTrim(Str((cAlias)->Pr_TotRed))              + _TAB // NM_Qtd_Redesp_Prev		
		// -- 80 -----
		cLinha += FormataValor((cAlias)->Pr_ICMSDia, aPict[8]) 	 + _TAB // NM_ICMS_Daily_Prev
		cLinha += FormataValor((cAlias)->Pr_PISDia , aPict[7]) 	 + _TAB // NM_PIS_COFINS_Daily_Prev
		cLinha += AllTrim(Str((cAlias)->Pr_TotDia))        		 + _TAB // NM_Qtd_Daily_Prev
		cLinha += FormataValor((cAlias)->Pr_VlReen , aPict[6]) 	 + _TAB // NM_Freight_Reent_Prev
		cLinha += FormataValor((cAlias)->Pr_ICMSRee, aPict[8]) 	 + _TAB // NM_ICMS_Reent_Prev
		cLinha += FormataValor((cAlias)->Pr_PISRee , aPict[7]) 	 + _TAB // NM_PIS_COFINS_Reent_Prev
		cLinha += AllTrim(Str((cAlias)->Pr_TotReen))       		 + _TAB // NM_Qtd_Reent_Prev
		cLinha += FormataValor((cAlias)->Pr_VlDevol, aPict[6]) 	 + _TAB // NM_Freight_Devol_Prev
		cLinha += FormataValor((cAlias)->Pr_ICMSDev, aPict[8]) 	 + _TAB // NM_ICMS_Devol_Prev
		cLinha += FormataValor((cAlias)->Pr_PISDev , aPict[7]) 	 + _TAB // NM_PIS_COFINS_Devol_Prev
		// -- 90 -----		
		cLinha += AllTrim(Str((cAlias)->Pr_TotDev))        		 + _TAB // NM_Qtd_Devol_Prev
		cLinha += FormataValor((cAlias)->Pr_VlAuton, aPict[6]) 	 + _TAB // NM_Freight_Auton_Prev
		cLinha += FormataValor((cAlias)->Re_TotFrt , aPict[6])   + _TAB // NM_Freight_Tot_Real
		cLinha += FormataValor((cAlias)->Re_TotICMS, aPict[8])   + _TAB // NM_ICMS_Tot_Real
		cLinha += FormataValor((cAlias)->Re_TotPisC, aPict[7])   + _TAB // NM_PIS_COFINS_Tot_Real
		cLinha += FormataValor((cAlias)->Re_FrtNorm, aPict[6])   + _TAB // NM_Freight_Normal_Real
		cLinha += FormataValor((cAlias)->Re_ICMSNr , aPict[6])   + _TAB // NM_ICMS_Normal_Real
		cLinha += FormataValor((cAlias)->Re_PISNor , aPict[7])   + _TAB // NM_PIS_COFINS_Normal_Real
		cLinha += FormataValor((cAlias)->Re_VlRedes, aPict[6]) 	 + _TAB // NM_Freight_Redesp_Real
		cLinha += FormataValor((cAlias)->Re_VlICRed, aPict[8]) 	 + _TAB // NM_ICMS_Redesp_Real
		// -- 100 -----		
		cLinha += FormataValor((cAlias)->Re_VlPisRe, aPict[7])   + _TAB // NM_PIS_COFINS_Redesp_Real
		cLinha += AllTrim(Str((cAlias)->Re_TotRede))             + _TAB // NM_Qtd_Redesp_Real
		cLinha += FormataValor((cAlias)->Re_VlDiari, aPict[6])   + _TAB // NM_Daily_Real
		cLinha += FormataValor((cAlias)->Re_ICMSDia, aPict[8])   + _TAB // NM_ICMS_Daily_Real
		cLinha += FormataValor((cAlias)->Re_PISDia , aPict[7])   + _TAB // NM_PIS_COFINS_Daily_Real
		cLinha += AllTrim(Str((cAlias)->Re_TotDia))              + _TAB // NM_Qtd_Daily_Real
		cLinha += FormataValor((cAlias)->Re_VlTotRe, aPict[6])   + _TAB // NM_Freight_Reent_Real
		cLinha += FormataValor((cAlias)->Re_ICMSRe , aPict[8])   + _TAB // NM_ICMS_Reent_Real
		cLinha += FormataValor((cAlias)->Re_PISRee , aPict[7]) 	 + _TAB // NM_PIS_COFINS_Reent_Real
		cLinha += AllTrim(Str((cAlias)->Re_TotRee))         	 + _TAB // NM_Qtd_Reent_Real
		// -- 110 -----
		cLinha += FormataValor((cAlias)->Re_VlTotDe, aPict[6]) 	 + _TAB // NM_Freight_Devol_Real
		cLinha += FormataValor((cAlias)->Re_ICMSDev, aPict[8]) 	 + _TAB // NM_ICMS_Devol_Real
		cLinha += FormataValor((cAlias)->Re_PISDev , aPict[7]) 	 + _TAB // NM_PIS_COFINS_Devol_Real
		cLinha += AllTrim(Str((cAlias)->Re_TotDev))         	 + _TAB // NM_Qtd_Devol_Real
		cLinha += FormataValor((cAlias)->Re_VlAuto , aPict[6]) 	 + _TAB // NM_Freight_Auton_Real
		cLinha += FormataValor((cAlias)->Re_TaxAuto, aPict[9]) 	 + _TAB // NM_Taxes_Auton_Real
		cLinha += FormataValor((cAlias)->Re_INSSAut, aPict[9]) 	 + CRLF // NM_INSS_Auton_Real
		
		*/
		
		cLinha := U_GFEBI01L();

		AddToTxtBI(cLinha)
		(cAliasBI)->( dbSkip() )
	EndDo

	SaveLogBI()

	If !IsInCallStack("GFER080")
		GFEDelTab(cAliasBI)
	EndIf

Return

/*--------------------------------------------------------
Função que processa a regua de progressão
--------------------------------------------------------*/
Function GFEProcDF(aParam)

	Local cAliasRet

	Processa( {|| cAliasRet := GFEBIDISPF(aParam) }, "Aguarde...", "Exportando Despesas de Frete...",.F.)

Return cAliasRet

/*--------------------------------------------------------/
Função que cria a Tamp-table da despesa de frete
--------------------------------------------------------*/
Function GFEBITtDF()

	Local aTT
	Local cTTBIDisp

	// Criacao da tabela temporaria p/ imprimir o relat
	aTT := {{"EMPRESA"   , "C", Len(FWCodFil()), 0},;
	        {"FILIAL"	 , "C", TamSX3("GW1_FILIAL")[1], 0},;
			{"CANALVENDA", "C", TamSX3("GW8_INFO2" )[1], 0},;
			{"GW_CDCIDD" , "C", TamSX3("GU7_NRCID" )[1], 0},;
			{"CIDADE"    , "C", TamSX3("GU7_NMCID" )[1], 0},;
			{"UF"   	 , "C", TamSX3("GU7_CDUF"  )[1], 0},;
			{"PAIS"   	 , "C", TamSX3("YA_DESCR")[1]  , 0},;
			{"REGIAOCOM" , "C", TamSX3("GW1_REGCOM")[1], 0},;
			{"REGIAO" 	 , "C", 40					   , 0},;
			{"NATUOPER"  , "C", TamSX3("GW8_INFO1" )[1], 0},;
			{"GW1_REPRES", "C", TamSX3("GW1_REPRES")[1], 0},;
			{"GW8_INFO5" , "C", TamSX3("GW8_INFO5" )[1], 0},;
			{"ITEM"  	 , "C", TamSX3("GW8_ITEM"  )[1], 0},;
			{"SEQUENCIA" , "C", TamSX3("GW8_SEQ"   )[1], 0},;
			{"GW1_EMISDC", "C", TamSX3("GW1_EMISDC")[1], 0},;
			{"TRANSP"	 , "C", TamSX3("GWU_CDTRP" )[1], 0},;
			{"GW_NMEMI"  , "C", TamSX3("GU3_NMEMIT")[1], 0},;
			{"DESTINATA" , "C", TamSX3("GW1_CDDEST")[1], 0},;
			{"GW1_NMDEST", "C", TamSX3("GW1_NMDEST")[1], 0},;
			{"REMETENTE" , "C", TamSX3("GW1_CDREM" )[1], 0},;						//20
			{"GW1_NMREM" , "C", TamSX3("GW1_NMREM" )[1], 0},;
			{"TIPO_DC"	 , "C", TamSX3("GW1_CDTPDC")[1], 0},;
			{"GV5_DSTPDC", "C", TamSX3("GV5_DSTPDC")[1], 0},;
			{"TIPOFRETE" , "C", 1                      , 0},;
			{"VEICULO"   , "C", TamSX3("GWN_CDTPVC")[1], 0},;
			{"GV3_DSTPVC", "C", TamSX3("GV3_DSTPVC")[1], 0},;
			{"REDESPACHO", "C", 1, 0},;
			{"GW1_SERDC" , "C", TamSX3("GW1_SERDC" )[1], 0},;
			{"GW1_NRDC"  , "C", TamSX3("GW1_NRDC"  )[1], 0},;
			{"ROMANEIO" , "C", TamSX3("GW1_NRROM" )[1], 0},;						//30
			{"CLASSFRETE" , "C", TamSX3("GW8_CDCLFR")[1], 0},;
			{"GUB_DSCLFR", "C", TamSX3("GUB_DSCLFR")[1], 0},;
			{"GW1_DTIMPL", "D", TamSX3("GW1_DTIMPL")[1], 0},;
			{"GW1_DTEMIS", "D", TamSX3("GW1_DTEMIS")[1], 0},;
			{"GW1_HRIMPL", "C", TamSX3("GW1_HRIMPL")[1], 0},;
			{"GW1_DTSAI" , "D", TamSX3("GW1_DTSAI" )[1], 0},;
			{"GW1_HRSAI" , "C", TamSX3("GW1_HRSAI" )[1], 0},;
			{"GWU_DTENT" , "D", TamSX3("GWU_DTENT" )[1], 0},;
			{"GWU_HRENT" , "C", TamSX3("GWU_HRENT" )[1], 0},;
			{"GW1_DTPENT", "D", TamSX3("GW1_DTPENT")[1], 0},;						//40
			{"GW1_HRPENT", "C", TamSX3("GW1_HRPENT")[1], 0},;
			{"GW1_DTPSAI", "D", TamSX3("GW1_DTPSAI")[1], 0},;
			{"GW1_HRPSAI", "C", TamSX3("GW1_HRPSAI")[1], 0},;
			{"VALORFRETE", "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"VL_DIARIA" , "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"VL_ICMS"   , "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
		   	{"GW8_QTDE"  , "N", TamSX3("GW8_QTDE"  )[1], TamSX3("GW8_QTDE"  )[2]},;
			{"GW8_PESOR" , "N", TamSX3("GW8_PESOR" )[1], TamSX3("GW8_PESOR" )[2]},;
			{"GW8_VOLUME", "N", TamSX3("GW8_VOLUME")[1], TamSX3("GW8_VOLUME")[2]},;
			{"GW8_PESOC" , "N", TamSX3("GW8_PESOC" )[1], TamSX3("GW8_PESOC" )[2]},;//50
			{"GW8_VALOR" , "N", TamSX3("GW8_VALOR" )[1], TamSX3("GW8_VALOR" )[2]},;
			{"GWN_CDTPOP", "C", TamSX3("GWN_CDTPOP")[1], 0},;
			{"GV4_DSTPOP", "C", TamSX3("GV4_DSTPOP")[1], 0},;
			{"GV5_SENTID", "C", TamSX3("GV5_SENTID")[1], 0},;
			{"GW1_USO"   , "C", TamSX3("GW1_USO"   )[1], 0},;
			{"Pr_TotPisC", "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;
			{"Pr_VlFrtNr", "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"Pr_ICMSnr" , "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
			{"Pr_PISNorm", "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;//60
			{"Pr_Redesp" , "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"Pr_ICMSRed", "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
			{"Pr_PISRed" , "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;
			{"Pr_TotRed" , "N", TamSX3("GWU_SEQ"   )[1], 0},;
			{"Pr_ICMSDia", "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
			{"Pr_PISDia" , "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;
			{"Pr_TotDia" , "N", 4, 0},;
			{"Pr_VlReen" , "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"Pr_ICMSRee", "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
			{"Pr_PISRee" , "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;//70
			{"Pr_TotReen", "N", 4, 0},;
			{"Pr_VlDevol", "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"Pr_ICMSDev", "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
			{"Pr_PISDev" , "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;
			{"Pr_TotDev" , "N", 4, 0},;
			{"Pr_VlAuton", "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_TotFrt" , "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_TotICMS", "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
			{"Re_TotPisC", "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_FrtNorm", "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;//80
			{"Re_ICMSNr" , "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
			{"Re_PISNor" , "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_VlRedes", "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_VlICRed", "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
			{"Re_VlPisRe", "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_TotRede", "N", 4, 0},;
			{"Re_VlDiari", "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_ICMSDia", "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
			{"Re_PISDia" , "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_TotDia" , "N", 4, 0},;												//90
			{"Re_VlTotRe", "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_ICMSRe" , "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
			{"Re_PISRee" , "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_TotRee" , "N", 4, 0},;
			{"Re_VlTotDe", "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_ICMSDev", "N", TamSX3("GWF_VLICMS")[1], TamSX3("GWF_VLICMS")[2]},;
			{"Re_PISDev" , "N", TamSX3("GWF_VLPIS" )[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_TotDev" , "N", 4, 0},;
			{"Re_VlAuto" , "N", TamSX3("GWI_VLFRET")[1], TamSX3("GWI_VLFRET")[2]},;
			{"Re_TaxAuto", "N", TamSX3("GW2_VLINSS")[1], TamSX3("GW2_VLINSS")[2]},;//100
			{"Re_INSSAut", "N", TamSX3("GW2_VLINSS")[1], TamSX3("GW2_VLINSS")[2]},;
			{"UNINEG"    , "C", TamSX3("GW8_UNINEG")[1], 0}}

	cTTBIDisp := GFECriaTab({aTT, {"FILIAL+TIPO_DC+GW1_EMISDC+GW1_SERDC+GW1_NRDC+ITEM+SEQUENCIA"}})

Return cTTBIDisp

/*--------------------------------------------------------------------------------------------------
Função responsavel por buscar os registro e retornar o nome da tabela temporaria com os registros
Generico.

@sample
GFEBIDISPF(aParam)

@author Felipe M.
@since 19/12/11
@version 1.0
--------------------------------------------------------------------------------------------------*/

Function GFEBIDISPF(aParam,aParamGW1)
	Local cQuery := ""
	Local cMV_CriRat := SuperGetMv("MV_CRIRAT", .F., "1")
	Local cFilAux := {}
	
	Private cAliGWM := GetNextAlias()
	
	If !IsInCallStack("GFER080")
		cAliasDf := GFEBITtDF()
	EndIf
	
	If !IsInCallStack("GFEWSGETDATA")
		If Empty(aParam[1][1])
			cFilAux := GFEGETFIL(cEmpAnt)
			aParam[1][1] := cFilAux[1][1]
		EndIf
	EndIf
	
	cQuery += "SELECT '' AS FILIAL, GWM_FILIAL, GWM_CDTPDC, GWM_EMISDC, GWM_SERDC, GWM_NRDC, GWM_ITEM, GWM_NRDOC, GWM_TPDOC, "
	cQuery += " GW1_REGCOM AS REGIAOCOM, GW1_REPRES, GW1_CDREM AS REMETENTE, GW1_CDDEST AS DESTINATA, GW1_ENTNRC, GW1_CDTPDC AS TIPO_DC, GW1_TPFRET AS TIPOFRETE, GW1_SERDC, GW1_NRDC, GW1_NRROM AS ROMANEIO, "
	cQuery += " GW1_DTIMPL, GW1_DTEMIS, GW1_HRIMPL, GW1_DTSAI, GW1_HRSAI, GW1_DTPENT, GW1_HRPENT, GWN_CDCLFR, "
	cQuery += " GW1_DTPSAI, GW1_USO, GW1_EMISDC, GW8_QTDE, GW8_PESOR, GW8_VOLUME, GW8_PESOC, GW8_UNINEG AS UNINEG, "
	cQuery += " GW8_INFO1 AS NATUOPER, GW8_INFO2 AS CANALVENDA, GW8_ITEM AS ITEM, GW8_SEQ AS SEQUENCIA, GW8_VALOR, GW1_HRPSAI, GWN_CDTPOP, GWN_CDTPVC AS VEICULO, GWM.GWM_CDTRP AS GWN_CDTRP, "
	cQuery += " CASE GWM.GWM_TPDOC "
	cQuery += " WHEN '1' THEN GWF.GWF_TPCALC || ';' || GWF.GWF_FINCAL "
	cQuery += " WHEN '2' THEN GW3.GW3_TPDF || ';0' "
	cQuery += " ELSE '0;0' "
	cQuery += " END AS TPCALC, "
	cQuery += " GW8_INFO2 AS CANALVENDA, "
	cQuery += " 0 AS TOT_PISCOF, "
	If cMV_CriRat == "2"
		cQuery += " GWM_VLFRE1 AS VL_FRETE, "
		cQuery += " (GWM_VLPIS1 + GWM_VLCOF1) AS VL_PISCOF, "
		cQuery += " GWM_VLICM1 AS VL_ICMS, "
		cQuery += " GWM_VLINA1 AS VL_INAU, "
		cQuery += " GWM_VLINE1 AS VL_INEM, "
		cQuery += " GWM_VLIRR1 AS VL_IRRF, "
		cQuery += " GWM_VLSES1 AS VL_SEST "
	ElseIf cMV_CriRat == "3"
		cQuery += " GWM_VLFRE3 AS VL_FRETE, "
		cQuery += " (GWM_VLPIS3 + GWM_VLCOF3) AS VL_PISCOF, "
		cQuery += " GWM_VLICM3 AS VL_ICMS, "
		cQuery += " GWM_VLINA3 AS VL_INAU, "
		cQuery += " GWM_VLINE3 AS VL_INEM, "
		cQuery += " GWM_VLIRR3 AS VL_IRRF, "
		cQuery += " GWM_VLSES3 AS VL_SEST "
	ElseIf cMV_CriRat == "4"
		cQuery += " GWM_VLFRE2 AS VL_FRETE, "
		cQuery += " (GWM_VLPIS2 + GWM_VLCOF2) AS VL_PISCOF, "
		cQuery += " GWM_VLICM2 AS VL_ICMS, "
		cQuery += " GWM_VLINA2 AS VL_INAU, "
		cQuery += " GWM_VLINE2 AS VL_INEM, "
		cQuery += " GWM_VLIRR2 AS VL_IRRF, "
		cQuery += " GWM_VLSES2 AS VL_SEST "
	Else
		// Critério padrão: Peso
		cQuery += " GWM_VLFRET AS VL_FRETE, "
		cQuery += " (GWM_VLPIS + GWM_VLCOFI) AS VL_PISCOF, "
		cQuery += " GWM_VLICMS AS VL_ICMS, "
		cQuery += " GWM_VLINAU AS VL_INAU, "
		cQuery += " GWM_VLINEM AS VL_INEM, "
		cQuery += " GWM_VLIRRF AS VL_IRRF, "
		cQuery += " GWM_VLSEST AS VL_SEST "	
	EndIf 
	cQuery += " FROM " + RetSQLName("GWM") + " GWM "
	cQuery += "	LEFT JOIN " + RetSQLName("GW1") + " GW1 ON "
	cQuery += " 	      GW1_FILIAL = GWM_FILIAL AND "
	cQuery += "       	  GW1_CDTPDC = GWM_CDTPDC AND "
	cQuery += "      	  GW1_EMISDC = GWM_EMISDC AND " 
	cQuery += "     	  GW1_SERDC  = GWM_SERDC  AND "
	cQuery += "     	  GW1_NRDC   = GWM_NRDC   AND "
	cQuery += "     	  GW1.D_E_L_E_T_ = ''  "
	cQuery += " LEFT JOIN " + RetSQLName("GW8") + " GW8 ON "
	cQuery += "     	  GW8_FILIAL = GWM_FILIAL AND "
	cQuery += "      	  GW8_CDTPDC = GWM_CDTPDC AND "
	cQuery += "     	  GW8_EMISDC = GWM_EMISDC AND "
	cQuery += "    		  GW8_SERDC  = GWM_SERDC  AND "
	cQuery += "      	  GW8_NRDC   = GWM_NRDC   AND "
	cQuery += "     	  GW8_ITEM   = GWM_ITEM   AND " 
	cQuery += "     	  GW8_SEQ    = GWM_SEQGW8 AND " 
	cQuery += "     	  GW8.D_E_L_E_T_ = '' "
	cQuery += " LEFT JOIN " + RetSQLName("GWN") + " GWN ON "
	cQuery += "     	  GWN_FILIAL = GW1_FILIAL AND "
	cQuery += "      	  GWN_NRROM = GW1_NRROM AND "
	cQuery += "     	  GWN.D_E_L_E_T_ = '' "
	cQuery += "LEFT JOIN " + RetSQLName("GWF") + " GWF ON (GWF.GWF_FILIAL = GWM.GWM_FILIAL AND GWF.GWF_NRCALC = GWM.GWM_NRDOC AND GWF.D_E_L_E_T_ = ' ') "
	cQuery += "LEFT JOIN " + RetSQLName("GW3") + " GW3 ON (GW3.GW3_FILIAL = GWM.GWM_FILIAL  "
	cQuery += "          AND    GW3.GW3_CDESP = GWM.GWM_CDESP  "
	cQuery += "          AND    GW3.GW3_EMISDF = GWM.GWM_CDTRP  "
	cQuery += "          AND    GW3.GW3_SERDF = GWM.GWM_SERDOC  "
	cQuery += "          AND    GW3.GW3_NRDF = GWM.GWM_NRDOC  "
	cQuery += "          AND    GW3.GW3_DTEMIS = GWM.GWM_DTEMIS " 
	cQuery += "          AND    GW3.D_E_L_E_T_ = ' ') "

	cQuery += " WHERE "
	If Len(aParam) > 1
		cQuery += " GW1.GW1_FILIAL >= '" + Alltrim(aParam[1][1]) + "' AND GW1.GW1_FILIAL <= '" + Alltrim(aParam[1][2]) + "'"
		cQuery += " AND GW1.GW1_DTEMIS >= '" + DtoS(aParam[2][1]) + "' AND GW1.GW1_DTEMIS <= '" + DToS(aParam[2][2]) + "' "
	ElseIf !Empty(aParamGW1)
		cQuery += " GW1.GW1_FILIAL = '" + Alltrim(aParamGW1[1][1]) + "'"
		cQuery += " AND GW1.GW1_CDTPDC = '" + Alltrim(aParamGW1[1][2]) + "'"
		cQuery += " AND GW1.GW1_EMISDC = '" + Alltrim(aParamGW1[1][3]) + "'"
		cQuery += " AND GW1.GW1_SERDC = '"  + Alltrim(aParamGW1[1][4]) + "'"
		cQuery += " AND GW1.GW1_NRDC = '"   + Alltrim(aParamGW1[1][5]) + "'"
	EndIf
	cQuery += " AND GWM.D_E_L_E_T_ = ''"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliGWM, .F., .T.)	
	
	dbSelectArea(cAliGWM)
	(cAliGWM)->( dbGoTop() )
	
	ProcRegua(RecCount())
	While !(cAliGWM)->( Eof() )
	
	 	If IsInCallStack("GFEWSGETDATA")
	 		GravaTTRES()
	 	Else
	 		GravaTT()
	 	EndIf
	
	 	(cAliGWM)->( dbSkip() )
	EndDo
	
	GFEDelTab(cAliGWM)
	
Return cAliasDf

Static Function GravaTT()
	Local cChavAli  
	Local cRecNoGWU := 0
	Local cSerDC := IIf(Empty((cAliGWM)->GWM_SERDC), "_____", (cAliGWM)->GWM_SERDC)
	Local nPos
	Local cCDPais
	Local aRetEmpFil

	cChavAli := (cAliGWM)->GWM_FILIAL+(cAliGWM)->GWM_CDTPDC+(cAliGWM)->GWM_EMISDC+cSerDC+(cAliGWM)->GWM_NRDC+(cAliGWM)->GWM_ITEM+(cAliGWM)->SEQUENCIA
	
	dbSelectArea(cAliasDf)
	(cAliasDf)->( dbSetOrder(1) )
	If (cAliasDf)->( DbSeek(cChavAli) )
		// Alteração
		RecLock(cAliasDf, .F.)
			PreencheValores()
		(cAliasDf)->( MsUnlock() )
		
	Else //Cria um novo registro para ser gravado.
		
	    RecLock(cAliasDf, .T.)
	    	If IsInCallStack("GFEBI01")
		    	aRetEmpFil := RetEmpFil(cEmpAnt, (cAliGWM)->GWM_FILIAL)	
	    		(cAliasDf)->EMPRESA	:= aRetEmpFil[1]
	    		(cAliasDf)->FILIAL	:= aRetEmpFil[2]
	    	Else 
	    		(cAliasDf)->EMPRESA	:= cEmpAnt
	    		(cAliasDf)->FILIAL	:= (cAliGWM)->GWM_FILIAL
    		EndIf
    		
			(cAliasDf)->REGIAOCOM     := (cAliGWM)->REGIAOCOM
			(cAliasDf)->GW1_REPRES    := Iif(Empty((cAliGWM)->GW1_REPRES), "0", (cAliGWM)->GW1_REPRES) 
			(cAliasDf)->TRANSP    	  := POSICIONE("GWU", 1, (cAliGWM)->GWM_FILIAL+(cAliGWM)->GWM_CDTPDC+(cAliGWM)->GWM_EMISDC+(cAliGWM)->GWM_SERDC+ (cAliGWM)->GWM_NRDC, "GWU_CDTRP")
			(cAliasDf)->DESTINATA  	  := (cAliGWM)->DESTINATA
			(cAliasDf)->GW1_NMDEST    := TrataCampo(POSICIONE("GU3", 1, xFilial("GU3") + (cAliGWM)->DESTINATA, "GU3_NMEMIT"), 50)
			(cAliasDf)->REMETENTE     := (cAliGWM)->REMETENTE
			(cAliasDf)->GW1_NMREM     := TrataCampo(POSICIONE("GU3", 1, xFilial("GU3") + (cAliGWM)->REMETENTE, "GU3_NMEMIT"), 50)
			(cAliasDf)->TIPO_DC    	  := (cAliGWM)->TIPO_DC
			(cAliasDf)->TIPOFRETE     := Iif(Empty((cAliGWM)->TIPOFRETE), "0", (cAliGWM)->TIPOFRETE)
			(cAliasDf)->GW1_SERDC     := cSerDC //TrataCampo((cAliGWM)->GW1_SERDC, 5) 
			(cAliasDf)->GW1_NRDC      := TrataCampo((cAliGWM)->GW1_NRDC, 16)
			(cAliasDf)->ROMANEIO      := Iif(Empty((cAliGWM)->ROMANEIO), "0", (cAliGWM)->ROMANEIO)
			(cAliasDf)->GW1_DTIMPL    := If(!Empty((cAliGWM)->GW1_DTIMPL),STOD((cAliGWM)->GW1_DTIMPL),CtoD("01/01/1800") )
			(cAliasDf)->GW1_DTEMIS    := If(!Empty((cAliGWM)->GW1_DTEMIS),STOD((cAliGWM)->GW1_DTEMIS),CtoD("01/01/1800") )
			(cAliasDf)->GW1_HRIMPL    := TrataCampo((cAliGWM)->GW1_HRIMPL, 5)
			(cAliasDf)->GW1_DTSAI     := If(!Empty((cAliGWM)->GW1_DTSAI),STOD((cAliGWM)->GW1_DTSAI),CtoD("01/01/1800") )
			(cAliasDf)->GW1_HRSAI     := TrataCampo((cAliGWM)->GW1_HRSAI, 5)
			(cAliasDf)->GW1_DTPENT    := If(!Empty((cAliGWM)->GW1_DTPENT),STOD((cAliGWM)->GW1_DTPENT),CtoD("01/01/1800") ) //20
			(cAliasDf)->GW1_HRPENT    := TrataCampo((cAliGWM)->GW1_HRPENT, 5)
			(cAliasDf)->GW1_DTPSAI    := If(!Empty((cAliGWM)->GW1_DTPSAI),STOD((cAliGWM)->GW1_DTPSAI),CtoD("01/01/1800") )
			(cAliasDf)->GW1_HRPSAI    := TrataCampo((cAliGWM)->GW1_HRPSAI, 5)
			(cAliasDf)->GW1_USO       := TrataCampo(GFEFldInfo("GW1_USO", (cAliGWM)->GW1_USO, 2), 15) 
			(cAliasDf)->GW1_EMISDC    := (cAliGWM)->GWM_EMISDC
			(cAliasDf)->SEQUENCIA     := (cAliGWM)->SEQUENCIA
			(cAliasDf)->GW8_QTDE      := (cAliGWM)->GW8_QTDE
			(cAliasDf)->GW8_PESOR     := (cAliGWM)->GW8_PESOR
			(cAliasDf)->GW8_VOLUME    := (cAliGWM)->GW8_VOLUME
			(cAliasDf)->GW8_PESOC     := (cAliGWM)->GW8_PESOC//30
			(cAliasDf)->UNINEG    	  := (cAliGWM)->UNINEG
			(cAliasDf)->NATUOPER      := (cAliGWM)->NATUOPER
			(cAliasDf)->CANALVENDA 	  := (cAliGWM)->CANALVENDA
			(cAliasDf)->ITEM      	  := (cAliGWM)->ITEM
			(cAliasDf)->GW8_VALOR     := (cAliGWM)->GW8_VALOR
			
			(cAliasDf)->GWN_CDTPOP    := TrataCampo((cAliGWM)->GWN_CDTPOP, 10) //40
			(cAliasDf)->VEICULO       := (cAliGWM)->VEICULO
			
			(cAliasDf)->GV3_DSTPVC    := TrataCampo(Posicione("GV3", 1, xFilial("GV3") + (cAliGWM)->VEICULO, "GV3_DSTPVC"), 10) 
			
			(cAliasDf)->GV4_DSTPOP    := TrataCampo(POSICIONE("GV4", 1, xFilial("GV4") + (cAliGWM)->GWN_CDTPOP, "GV4_DSTPOP"), 50)
			
			nPos := aScan(aCacheGV5, {|x| Alltrim(x[2]) == Alltrim((cAliGWM)->TIPO_DC)})
			If nPos > 0
				(cAliasDf)->GV5_SENTID  := TrataCampo(aCacheGV5[nPos][4], 15)
				(cAliasDf)->GV5_DSTPDC  := TrataCampo(aCacheGV5[nPos][3], 50)
			EndIf
			
			(cAliasDf)->GUB_DSCLFR    := TrataCampo(POSICIONE("GUB", 1, xFilial("GUB") + (cAliGWM)->GWN_CDCLFR, "GUB_DSCLFR"), 50)
			
			// (cAliasDf)->GU9_NMREG     := TrataCampo(POSICIONE("GU9",1,XFILIAL("GU9")+(cAliGWM)->REGIAOCOM,"GU9_NMREG"), 50)

			dbSelectArea("GWG")
			GWG->( dbSetOrder(01) )
			If GWG->( dbSeek((cAliGWM)->GWM_FILIAL+(cAliGWM)->GWM_NRDOC ) ) //GWG_FILIAL+GWG_NRCALC+GWG_CDCLFR+GWG_CDTPOP
				//Posiciona a GV8
				dbSelectArea("GV8")
				GV8->( dbSetOrder(01) )
				If GV8->( dbSeek(xFilial("GV8")+GWG->GWG_CDEMIT+GWG->GWG_NRTAB+GWG->GWG_NRNEG+GWG->GWG_NRROTA)) //GV8_FILIAL+GV8_CDEMIT+GV8_NRTAB+GV8_NRNEG+GV8_NRROTA
					If GV8->GV8_TPDEST == "3"
						(cAliasDf)->REGIAO	  := SubStr(POSICIONE("GU9",1,xFilial("GU9")+GV8->GV8_NRREDS,"GU9_NMREG"), 1, 40)
					EndIf
				EndIf
			EndIf
			/*
			If Empty((cAliasDf)->REGIAO)
				(cAliasDf)->REGIAO := Replicate("_", 40)
			EndIf
			*/
			
			//Busca o ultimo trecho
			dbSelectArea("GWU")
			GWU->( dbSetOrder(1) )
			GWU->( dbSeek((cAliGWM)->GWM_FILIAL + (cAliGWM)->TIPO_DC + (cAliGWM)->GW1_EMISDC + (cAliGWM)->GW1_SERDC + (cAliGWM)->GW1_NRDC) )
			While !GWU->( Eof() ) .And. (cAliGWM)->GWM_FILIAL + (cAliGWM)->TIPO_DC + (cAliGWM)->GW1_EMISDC + (cAliGWM)->GW1_SERDC + (cAliGWM)->GW1_NRDC == ;
				  GWU->GWU_FILIAL + GWU->GWU_CDTPDC + GWU->GWU_EMISDC + GWU->GWU_SERDC + GWU->GWU_NRDC
	
				cRecNoGWU := GWU->( RecNo() )
	
				GWU->( dbSkip() )
			EndDo
	
			If cRecNoGWU > 0

				GWU->( dbGoTo(cRecNoGWU) )

				(cAliasDf)->GWU_DTENT     := Iif(!Empty(GWU->GWU_DTENT),GWU->GWU_DTENT,CtoD("01/01/1800") )
				(cAliasDf)->GWU_HRENT     := TrataCampo(GWU->GWU_HRENT, 5)

			EndIf

			cCDPais := ""
			If Empty((cAliGWM)->GW1_ENTNRC)
				dbselectArea("GU3")
	        	dbSetorder(1)
		        If dbSeek(xFilial("GU3")+(cAliGWM)->DESTINATA)
				    (cAliasDf)->GW_CDCIDD     := GU3->GU3_NRCID
					(cAliasDf)->UF       	  := POSICIONE("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_CDUF")
					(cAliasDf)->CIDADE    	  := POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_NMCID")
					cCDPais          		  := POSICIONE("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_CDPAIS")
		    	EndIf
			Else
				(cAliasDf)->GW_CDCIDD 	:= (cAliGWM)->GW1_ENTNRC
				(cAliasDf)->UF   		:= POSICIONE("GU7",1,xFilial("GU7")+(cAliGWM)->GW1_ENTNRC,"GU7_CDUF")
				(cAliasDf)->CIDADE   	:= POSICIONE("GU7",1,XFILIAL("GU7")+(cAliGWM)->GW1_ENTNRC,"GU7_NMCID")
				cCDPais   				:= POSICIONE("GU7",1,XFILIAL("GU7")+(cAliGWM)->GW1_ENTNRC,"GU7_CDPAIS")
			EndIf
			
			(cAliasDf)->PAIS			:= POSICIONE("SYA",1, XFILIAL("SYA") + cCDPais, "YA_DESCR")

			(cAliasDf)->GW_NMEMI      := TrataCampo(POSICIONE("GU3", 1, xFilial("GU3") + (cAliGWM)->GWN_CDTRP, "GU3_NMEMIT"), 50)
			(cAliasDf)->REDESPACHO    := TrataCampo(If((cAliGWM)->TIPOFRETE $ "2/4/6", "1", "0"), 1)
			(cAliasDf)->CLASSFRETE    := TrataCampo((cAliGWM)->GWN_CDCLFR, 0)
			
			//Valores provisão.
			(cAliasDf)->VALORFRETE    := 0  
			(cAliasDf)->VL_DIARIA     := 0 
			(cAliasDf)->VL_ICMS       := 0 
			(cAliasDf)->Pr_TotPisC    := 0 
			(cAliasDf)->Pr_VlFrtNr    := 0 
			(cAliasDf)->Pr_ICMSnr     := 0 //60 
			(cAliasDf)->Pr_PISNorm    := 0 
			(cAliasDf)->Pr_Redesp     := 0 
			(cAliasDf)->Pr_ICMSRed    := 0 
			(cAliasDf)->Pr_PISRed     := 0 
			(cAliasDf)->Pr_TotRed     := 0 
			(cAliasDf)->Pr_ICMSDia    := 0 
			(cAliasDf)->Pr_PISDia     := 0 
			(cAliasDf)->Pr_TotDia     := 0 
			(cAliasDf)->Pr_VlReen     := 0 
			(cAliasDf)->Pr_ICMSRee    := 0 //70
			(cAliasDf)->Pr_PISRee     := 0 
			(cAliasDf)->Pr_TotReen    := 0 
			(cAliasDf)->Pr_VlDevol    := 0 
			(cAliasDf)->Pr_ICMSDev    := 0 
			(cAliasDf)->Pr_PISDev     := 0 
			(cAliasDf)->Pr_TotDev     := 0 
			(cAliasDf)->Pr_VlAuton    := 0 
			
			//Valores realização.
			(cAliasDf)->Re_TotFrt     := 0 
			(cAliasDf)->Re_TotICMS    := 0 
			(cAliasDf)->Re_TotPisC    := 0 //80
			(cAliasDf)->Re_FrtNorm    := 0 
			(cAliasDf)->Re_ICMSNr     := 0 
			(cAliasDf)->Re_PISNor     := 0 
			(cAliasDf)->Re_VlRedes    := 0 
			(cAliasDf)->Re_VlICRed    := 0 
			(cAliasDf)->Re_VlPisRe    := 0 
			(cAliasDf)->Re_TotRede    := 0 
			(cAliasDf)->Re_VlDiari    := 0 
			(cAliasDf)->Re_ICMSDia    := 0 
			(cAliasDf)->Re_PISDia     := 0 //90
			(cAliasDf)->Re_TotDia     := 0 
			(cAliasDf)->Re_VlTotRee   := 0 
			(cAliasDf)->Re_ICMSRe     := 0 
			(cAliasDf)->Re_PISRee     := 0 
			(cAliasDf)->Re_TotRee     := 0 
			(cAliasDf)->Re_VlTotDev   := 0 
			(cAliasDf)->Re_ICMSDev    := 0 
			(cAliasDf)->Re_PISDev     := 0 
			(cAliasDf)->Re_TotDev     := 0 
			(cAliasDf)->Re_VlAuto     := 0 //100
			(cAliasDf)->Re_TaxAuto    := 0 
			(cAliasDf)->Re_INSSAut    := 0
			
			PreencheValores()
		(cAliasDf)->( MsUnlock() )
		
	EndIf
Return

Static Function PreencheValores()

	//GWM_TPDOC => 1=Calculo Frete;2=CTRC/NFS;3=Contrato Autonomo;4=Estimativa Frete
	
	/* Previsto - CALCULO DE FRETE */
	If (cAliGWM)->GWM_TPDOC == "1"
		// GWF_TPCALC => 1=Normal;2=Compl Valor;3=Compl Imposto;4=Reentrega;5=Devolucao;6=Redespacho;7=Servico;8=Estimativa
		
		//Total de PIS/COFINS
		(cAliasDf)->Pr_TotPisC    += (cAliGWM)->VL_PISCOF 
		
		If SubStr((cAliGWM)->TPCALC, 3, 1) == "3"
			(cAliasDf)->Pr_VlAuton    += (cAliGWM)->VL_FRETE 
		EndIf
		
		// Normal
		If SubStr((cAliGWM)->TPCALC, 1, 1) == "1" .Or. SubStr((cAliGWM)->TPCALC, 1, 1) == "2" .Or. SubStr((cAliGWM)->TPCALC, 1, 1) == "3"
			(cAliasDf)->Pr_VlFrtNr    += (cAliGWM)->VL_FRETE
			(cAliasDf)->Pr_ICMSnr     += (cAliGWM)->VL_ICMS
			(cAliasDf)->Pr_PISNorm    += (cAliGWM)->VL_PISCOF
		EndIf
		
		//Reentrega
		If SubStr((cAliGWM)->TPCALC, 1, 1) == "4"
			(cAliasDf)->Pr_VlReen    += (cAliGWM)->VL_FRETE
			(cAliasDf)->Pr_ICMSRee   += (cAliGWM)->VL_ICMS
			(cAliasDf)->Pr_PISRee    += (cAliGWM)->VL_PISCOF
			(cAliasDf)->Pr_TotReen   += 1
		EndIf
		
		//Devolução
		If SubStr((cAliGWM)->TPCALC, 1, 1) == "5"
			(cAliasDf)->Pr_VlDevol   += (cAliGWM)->VL_FRETE
			(cAliasDf)->Pr_ICMSDev   += (cAliGWM)->VL_ICMS
			(cAliasDf)->Pr_PISDev    += (cAliGWM)->VL_PISCOF
			(cAliasDf)->Pr_TotDev    += 1
		EndIf
		
		// Redespacho
		If SubStr((cAliGWM)->TPCALC, 1, 1) == "6"
			(cAliasDf)->Pr_Redesp    += (cAliGWM)->VL_FRETE
			(cAliasDf)->Pr_ICMSRed   += (cAliGWM)->VL_ICMS
			(cAliasDf)->Pr_PISRed    += (cAliGWM)->VL_PISCOF
			(cAliasDf)->Pr_TotRed	 += 1
		EndIf
		
		//Serviço
		If SubStr((cAliGWM)->TPCALC, 1, 1) == "7"
			(cAliasDf)->VL_DIARIA    += (cAliGWM)->VL_FRETE
			(cAliasDf)->Pr_ICMSDia   += (cAliGWM)->VL_ICMS
			(cAliasDf)->Pr_PISDia    += (cAliGWM)->VL_PISCOF
			(cAliasDf)->Pr_TotDia  	 += 1
		EndIf
		
		(cAliasDf)->VALORFRETE    := (cAliasDf)->Pr_VlFrtNr + (cAliasDf)->Pr_Redesp + (cAliasDf)->Pr_VlReen + (cAliasDf)->Pr_VlDevol
		(cAliasDf)->VL_ICMS       := (cAliasDf)->Pr_ICMSnr + (cAliasDf)->Pr_ICMSRed + (cAliasDf)->Pr_ICMSRee + (cAliasDf)->Pr_ICMSDev

	EndIf

	/* Realizado - DOCUMENTO DE FRETE */
	If (cAliGWM)->GWM_TPDOC == "2"
		// Normal
		If SubStr((cAliGWM)->TPCALC, 1, 1) == "1" .Or. SubStr((cAliGWM)->TPCALC, 1, 1) == "2" .Or. SubStr((cAliGWM)->TPCALC, 1, 1) == "3"
			(cAliasDf)->Re_FrtNorm   += (cAliGWM)->VL_FRETE
			(cAliasDf)->Re_ICMSNr    += (cAliGWM)->VL_ICMS
			(cAliasDf)->Re_PISNor    += (cAliGWM)->VL_PISCOF
		EndIf
		
		//Reentrega
		If SubStr((cAliGWM)->TPCALC, 1, 1) == "4"	
			(cAliasDf)->Re_VlTotRee   += (cAliGWM)->VL_FRETE
			(cAliasDf)->Re_ICMSRe   += (cAliGWM)->VL_ICMS
			(cAliasDf)->Re_PISRee    += (cAliGWM)->VL_PISCOF
			(cAliasDf)->Re_TotRee    += 1	
		EndIf
		
		//Devolução
		If SubStr((cAliGWM)->TPCALC, 1, 1) == "5"	
			(cAliasDf)->Re_VlTotDev  += (cAliGWM)->VL_FRETE
			(cAliasDf)->Re_ICMSDev   += (cAliGWM)->VL_ICMS
			(cAliasDf)->Re_PISDev    += (cAliGWM)->VL_PISCOF
			(cAliasDf)->Re_TotDev    += 1
		EndIf
		
		//Redespacho
		If SubStr((cAliGWM)->TPCALC, 1, 1) == "6"	
			(cAliasDf)->Re_VlRedes    += (cAliGWM)->VL_FRETE
			(cAliasDf)->Re_VlICRed   += (cAliGWM)->VL_ICMS
			(cAliasDf)->Re_VlPisRe    += (cAliGWM)->VL_PISCOF
			(cAliasDf)->Re_TotRede   += 1
		EndIf
		
		//Serviço
		If SubStr((cAliGWM)->TPCALC, 1, 1) == "7"	
			(cAliasDf)->Re_VlDiari   += (cAliGWM)->VL_FRETE
			(cAliasDf)->Re_ICMSDia   += (cAliGWM)->VL_ICMS
			(cAliasDf)->Re_PISDia    += (cAliGWM)->VL_PISCOF
			(cAliasDf)->Re_TotDia    += 1
		EndIf
		
		//Totais
		(cAliasDf)->Re_TotFrt     := (cAliasDf)->Re_FrtNorm  + (cAliasDf)->Re_VlRedes + (cAliasDf)->Re_VlTotRee + (cAliasDf)->Re_VlTotDev + (cAliasDf)->Re_VlDiari 
		(cAliasDf)->Re_TotICMS    := (cAliasDf)->Re_ICMSNr + (cAliasDf)->Re_VlICRed + (cAliasDf)->Re_ICMSRe + (cAliasDf)->Re_ICMSDev + (cAliasDf)->Re_ICMSDia
		(cAliasDf)->Re_TotPisC    := (cAliasDf)->Re_PISNor + (cAliasDf)->Re_VlPisRe + (cAliasDf)->Re_PISRee + (cAliasDf)->Re_PISDev + (cAliasDf)->Re_PISDia
		
	EndIf
	
	/* Realizado - CONTRATO AUTONOMO */
	If (cAliGWM)->GWM_TPDOC == "3" 
	
		//Autonomo
		(cAliasDf)->Re_VlAuto     += (cAliGWM)->VL_FRETE
		(cAliasDf)->Re_TaxAuto    += (cAliGWM)->VL_INEM + (cAliGWM)->VL_IRRF + (cAliGWM)->VL_SEST
		(cAliasDf)->Re_INSSAut    += (cAliGWM)->VL_INAU
	
	EndIf
	
Return
		
//Tratamento dos valores
Static Function TrataCampo(cValor, nTam, xType)
	Local xRet := ""
	Default xType := "C"
	
	If Empty(cValor)
		xRet :=  Replicate("_", nTam)
	EndIf
	
	If xType == "N"
		xRet := cValToChar(cValor)
	Else
		xRet := cValor
	EndIf

Return(xRet)


//-------------------------------------------------------
//Função Sentido do Documento
//-------------------------------------------------------

Function LoadGV5()
	
	Local aReg := {}
	Local aComboBox := StrTokArr(Posicione("SX3",2,"GV5_SENTID","X3_CBOX"),';')
	Local nPos
	Local cDscSentid
	
	dbSelectArea("GV5")
	dbSetOrder(1)
	While !GV5->( EOF() )
		nPos := aScan(aComboBox, GV5->GV5_SENTID)
		If nPos > 0
			cDscSentid := aComboBox[nPos]
		EndIf
	
		Aadd(aReg, {GV5->( Recno() ), GV5->GV5_CDTPDC, GV5->GV5_DSTPDC, GV5->GV5_SENTID, cDscSentid})
		
		GV5->(dbSkip())
	EndDo

Return aReg

//-------------------------------------------------------
//Função Tipo de Veículo
//-------------------------------------------------------

Function LoadGV3()

	Local aReg := {}
	
	dbSelectArea("GV3")
	dbSetOrder(1)
	While !GV3->( EOF() )
	
		Aadd(aReg, {GV3->( Recno() ), GV3->GV3_CDTPVC, GV3->GV3_DSTPVC})
		
		GV3->(dbSkip())
	EndDo

Return aReg

//-------------------------------------------------------
//Função FormataValor
//-------------------------------------------------------

Static Function FormataValor(nValor, cPic)
	Local cRet := Transform(nValor, cPic)
	cRet = AllTrim(Replace(cRet, ".", ""))
Return cRet


//-------------------------------------------------------
//Função SchedDef
//-------------------------------------------------------

Static Function SchedDef()
	Local aParam := {}
	Local aOrd   := {}

	aParam := {;
			   "P"                                   ,;  // Tipo: R para relatorio P para processo
			   PadR( "GFEBI01", Len(SX1->X1_GRUPO) ) ,;  // Pergunte do relatorio, caso nao use passar "PARAMDEF"
			   "GW1"                                 ,;  // Alias
			   aOrd                                  ,;  // Array de ordens
			  }

Return aParam

/**/

Static Function GravaTTRES()
	Local cChavAli  
	Local cSerDC := IIf(Empty((cAliGWM)->GWM_SERDC), "_____", (cAliGWM)->GWM_SERDC)

	cChavAli := (cAliGWM)->GWM_FILIAL+(cAliGWM)->GWM_CDTPDC+(cAliGWM)->GWM_EMISDC+cSerDC+(cAliGWM)->GWM_NRDC
	
	dbSelectArea(cAliasDf)
	(cAliasDf)->( dbSetOrder(1) )
	If (cAliasDf)->( DbSeek(cChavAli) )
		// Alteração
		RecLock(cAliasDf, .F.)
		PreencheValores()
		(cAliasDf)->( MsUnlock() )
		
	Else //Cria um novo registro para ser gravado.
		
	    RecLock(cAliasDf, .T.)
	    
			(cAliasDf)->EMPRESA	:= cEmpAnt
			(cAliasDf)->FILIAL	:= (cAliGWM)->GWM_FILIAL
			(cAliasDf)->TIPO_DC    	  := (cAliGWM)->TIPO_DC
			(cAliasDf)->TIPOFRETE     := Iif(Empty((cAliGWM)->TIPOFRETE), "0", (cAliGWM)->TIPOFRETE)
			(cAliasDf)->GW1_SERDC     := cSerDC //TrataCampo((cAliGWM)->GW1_SERDC, 5) 
			(cAliasDf)->GW1_NRDC      := TrataCampo((cAliGWM)->GW1_NRDC, 16)
			(cAliasDf)->GW1_EMISDC    := (cAliGWM)->GWM_EMISDC

			//Valores provisão.
			(cAliasDf)->VALORFRETE    := 0  
			(cAliasDf)->VL_DIARIA     := 0 
			(cAliasDf)->VL_ICMS       := 0 
			(cAliasDf)->Pr_TotPisC    := 0 
			(cAliasDf)->Pr_VlFrtNr    := 0 
			(cAliasDf)->Pr_ICMSnr     := 0 //60 
			(cAliasDf)->Pr_PISNorm    := 0 
			(cAliasDf)->Pr_Redesp     := 0 
			(cAliasDf)->Pr_ICMSRed    := 0 
			(cAliasDf)->Pr_PISRed     := 0 
			(cAliasDf)->Pr_TotRed     := 0 
			(cAliasDf)->Pr_ICMSDia    := 0 
			(cAliasDf)->Pr_PISDia     := 0 
			(cAliasDf)->Pr_TotDia     := 0 
			(cAliasDf)->Pr_VlReen     := 0 
			(cAliasDf)->Pr_ICMSRee    := 0 //70
			(cAliasDf)->Pr_PISRee     := 0 
			(cAliasDf)->Pr_TotReen    := 0 
			(cAliasDf)->Pr_VlDevol    := 0 
			(cAliasDf)->Pr_ICMSDev    := 0 
			(cAliasDf)->Pr_PISDev     := 0 
			(cAliasDf)->Pr_TotDev     := 0 
			(cAliasDf)->Pr_VlAuton    := 0 
			
			//Valores realização.
			(cAliasDf)->Re_TotFrt     := 0 
			(cAliasDf)->Re_TotICMS    := 0 
			(cAliasDf)->Re_TotPisC    := 0 //80
			(cAliasDf)->Re_FrtNorm    := 0 
			(cAliasDf)->Re_ICMSNr     := 0 
			(cAliasDf)->Re_PISNor     := 0 
			(cAliasDf)->Re_VlRedes    := 0 
			(cAliasDf)->Re_VlICRed    := 0 
			(cAliasDf)->Re_VlPisRe    := 0 
			(cAliasDf)->Re_TotRede    := 0 
			(cAliasDf)->Re_VlDiari    := 0 
			(cAliasDf)->Re_ICMSDia    := 0 
			(cAliasDf)->Re_PISDia     := 0 //90
			(cAliasDf)->Re_TotDia     := 0 
			(cAliasDf)->Re_VlTotRee   := 0 
			(cAliasDf)->Re_ICMSRe     := 0 
			(cAliasDf)->Re_PISRee     := 0 
			(cAliasDf)->Re_TotRee     := 0 
			(cAliasDf)->Re_VlTotDev   := 0 
			(cAliasDf)->Re_ICMSDev    := 0 
			(cAliasDf)->Re_PISDev     := 0 
			(cAliasDf)->Re_TotDev     := 0 
			(cAliasDf)->Re_VlAuto     := 0 //100
			(cAliasDf)->Re_TaxAuto    := 0 
			(cAliasDf)->Re_INSSAut    := 0
			
			PreencheValores()
		(cAliasDf)->( MsUnlock() )
		
	EndIf
Return