#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "XMLXFUN.CH"

#DEFINE CRLF CHR(13)+CHR(10) // FINAL DE LINHA
#DEFINE _TAB CHR(09)
#DEFINE _TXT_BEGIN 1
#DEFINE _TXT_END 2

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEBI03
Geração de arquivo para BI (Freight LeadTime Fact)
Generico.

@sample
GFEBI03()

@author Felipe M.  
@since 19/12/11
@version 1.0
-------------------------------------------------------------------------------------------------/*/
Function GFEBI03()

	Local aParam:= {,} , cAlias, aFiles := {}
    Private cTxt , cArqLog , cTxtArq, cInfoLine
    //Carrega os dados do de/para de filiais;
    Private aArrFil := LoadFil()

	If !IsBlind()
		If !Pergunte("GFEBI01",.T.)
			Return
		EndIf
	EndIf
	//Analisa qual parametros foi escolhido para filtrar o periodo
	If MV_PAR01 = 1
		aParam := GFEBIXML(GetNewPar("MV_GFEBI03",""))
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
		cArqLog := MV_PAR07
	EndIf
	cArqLog := Alltrim(cArqLog) + "/DIS_DTS_Freight_LeadTime_Fact.txt"

  	cAlias := GFEProcPr(aParam)//Recebe o nome da tabela temporaria

  	nExistArq :=  ADIR(cArqLog, aFiles)

  	If nExistArq != 0
		FERASE ( cArqLog )
    EndIf


	cHead := "CD_Company" 		+ _TAB + ;
			"CD_Site" 			+ _TAB + ;
			"CD_City" 			+ _TAB + ;
			"CD_State" 			+ _TAB + ;
			"CD_Country" 		+ _TAB + ;
			"CD_Geography_Region" 		+ _TAB + ;
			"CD_Comercial_Territory" 	+ _TAB + ;
			"CD_MicroTerritory" 		+ _TAB + ;
			"CD_Operation_Nature" 		+ _TAB + ;
			"CD_ShipVia" 		+ _TAB + ;
			"CD_Representative" + _TAB + ;
			"CD_Carrier"  		+ _TAB + ;
			"CD_Emitter"  		+ _TAB + ;
			"CD_Emitter_Sender" + _TAB + ;
			"CD_NF_Type"  		+ _TAB + ;
			"CD_Broker"    		+ _TAB + ;
			"CD_Calc_Type"    	+ _TAB + ;
			"CD_Freight_Type"   + _TAB + ;
			"CD_Vehicle_Type"  	+ _TAB + ;
			"CD_Redispatch"     + _TAB + ;
			"CD_Sale_Forma_Bill_Series"   + _TAB + ;
			"CD_Sale_Forma_Bill_Number"   + _TAB + ;
			"CD_Romaneio" 		+ _TAB + ;
			"DT_Day"    		+ _TAB + ;
			"DT_NF_Create"    	+ _TAB + ;
			"DT_NF_Create_Time" + _TAB + ;
			"DT_Material_Out"   + _TAB + ;
			"DT_Material_Out_Time"    	+ _TAB + ;
			"DT_Material_Delivery"      + _TAB + ;
			"DT_Material_Delivery_Time" + _TAB + ;
			"DT_Material_Delivery_Prev" + _TAB + ;
			"DT_Material_Delivery_Prev_Time" 	+ _TAB + ;
			"DT_Material_Out_Prev"  			+ _TAB + ;
			"DT_Material_Out_Prev_Time"   		+ _TAB + ;
			"NM_Lead_Time_Internal"   			+ _TAB + ;
			"NM_Lead_Time"   					+ _TAB + ;
			"NM_Lead_Time_Prevision"    		+ _TAB + ;
			"NM_Lead_Time_Real"   				+ _TAB + ;
			"NM_Lead_Time_Prevision_Out"     	+ _TAB + ;
			"CD_TIPO_OPERACAO" 					+ CHR(13) + CHR(10)

	AddToTxtBI(cHead,_TXT_BEGIN)

	dbSelectArea(cAlias)
	dbGotop()
	While !(cAlias)->( Eof() )
		// -- 1 -----
		cLinha := (cAlias)->FILIAL                + _TAB // CD_Company
		cLinha += (cAlias)->GW1_FILIAL            + _TAB // CD_Site
		cLinha += POSICIONE("GU7",1,XFILIAL("GU7") + (cAlias)->GW_NRCIDD ,"GU7_NMCID")   + _TAB // CD_City
		cLinha += (cAlias)->GWU_UFD               + _TAB // CD_State
		cLinha += POSICIONE("SYA",1, XFILIAL("SYA") + (cAlias)->GW_PAIS, "YA_DESCR")     + _TAB // CD_Country
		cLinha += Replicate("_", 40)              + _TAB // CD_Geography_Region
		cLinha += (cAlias)->GW1_REGCOM            + _TAB // CD_Comercial_Territory
		cLinha += Replicate("_", 12)              + _TAB // CD_MicroTerritory
		cLinha += Replicate("_", 6)               + _TAB // CD_Operation_Nature
		
		// -- 10 -----
		cLinha += Replicate("_", 12)              + _TAB // CD_ShipVia 
		cLinha += "0"                             + _TAB // CD_Representative
		cLinha += (cAlias)->GW1_EMISDC            + _TAB // CD_Carrier
		cLinha += (cAlias)->GW1_CDDEST            + _TAB // CD_Emitter
		cLinha += (cAlias)->GW1_CDREM             + _TAB // CD_Emitter_Sender
		cLinha += RecNoGV5((cAlias)->GW1_CDTPDC)  + _TAB // CD_NF_Type
		cLinha += Replicate("_", 12)              + _TAB // CD_Broker
		cLinha += "0"                             + _TAB // CD_Calc_Type
		cLinha += (cAlias)->GW1_TPFRET            + _TAB // CD_Freight_Type
		
		If (RecNoGV3((cAlias)->GWN_CDTPVC) = "0") // CD_Vehicle_Type
			cLinha += Replicate("_", 12) 		 	+ _TAB
		Else
			cLinha += RecNoGV3((cAlias)->GWN_CDTPVC)
		EndIf
		
		// -- 20 -----
		cLinha += STR((cAlias)->GW_REDESP)        + _TAB // CD_Redispatch
		cLinha += (cAlias)->GW1_SERDC             + _TAB // CD_Sale_Forma_Bill_Series
		cLinha += (cAlias)->GW1_NRDC              + _TAB // CD_Sale_Forma_Bill_Number
		cLinha += (cAlias)->GW1_NRROM             + _TAB // CD_Romaneio
		cLinha += DtoC((cAlias)->GW1_DTIMPL)      + _TAB // DT_Day
		cLinha += DtoC((cAlias)->GW1_DTEMIS)      + _TAB // DT_NF_Create
		cLinha += PrintHora((cAlias)->GW1_HRIMPL) + _TAB // DT_NF_Create_Time
		cLinha += DtoC((cAlias)->GW1_DTSAI)       + _TAB // DT_Material_Out
		cLinha += PrintHora((cAlias)->GW1_HRSAI)  + _TAB // DT_Material_Out_Time
		
		// -- 30 -----
		cLinha += DtoC((cAlias)->GWU_DTENT)       + _TAB // DT_Material_Delivery
		cLinha += PrintHora((cAlias)->GWU_HRENT)  + _TAB // DT_Material_Delivery_Time
		cLinha += DtoC((cAlias)->GW1_DTPENT)      + _TAB // DT_Material_Delivery_Prev
		cLinha += PrintHora((cAlias)->GW1_HRPENT) + _TAB // DT_Material_Delivery_Prev_Time
		cLinha += DtoC((cAlias)->GW1_DTPSAI)      + _TAB // DT_Material_Out_Prev
		cLinha += PrintHora((cAlias)->GW1_HRPSAI) + _TAB // DT_Material_Out_Prev_Time
		
		If STR((cAlias)->TEMPOEFIC) = "0"		// NM_Lead_Time_Internal
			cLinha += "0,0000"        				+ _TAB
		Else
			cLinha += STR((cAlias)->TEMPOEFIC)		+ _TAB
		EndIf 
		
		If STR((cAlias)->TEMPO) = "0"			// NM_Lead_Time
			cLinha += "0,0000"           	 		+ _TAB
		Else
			cLinha += STR((cAlias)->TEMPO)			+ _TAB
		EndIf 
		
		If STR((cAlias)->TEMPOPREV) = "0"		// NM_Lead_Time_Prevision
			cLinha += "0,0000"        				+ _TAB
		Else
			cLinha += STR((cAlias)->TEMPOPREV)		+ _TAB
		EndIf
		
		// -- 40 -----
		If STR((cAlias)->TEMPOREAL) = "0"		// NM_Lead_Time_Real
			cLinha += "0,0000"        				+ _TAB
		Else
			cLinha += STR((cAlias)->TEMPOREAL)		+ _TAB
		EndIf
		
		If STR((cAlias)->TEMPOPRSAI) = "0"		// NM_Lead_Time_Prevision_Out		
			cLinha += "0,0000"       				+ _TAB
		Else
			cLInha += STR((cAlias)->TEMPOPRSAI)	+ _TAB
		EndIf
		
		cLinha += (cAlias)->GWN_CDTPOP  + CHR(13) + CHR(10)	// CD_TIPO_OPERACAO
		
		AddToTxtBI(cLinha)
		(cAlias)->( dbSkip() )

EndDo

	SaveLogBI()
	
	GFEDelTab(cAlias)
	
Return

/*--------------------------------------------------------/
Função que processa a regua de progressão


--------------------------------------------------------*/
Function GFEProcPr(aParam)
Local cAlias

Processa( {|| cAlias := GFEBIPRAZO(aParam) }, "Aguarde...", "Exportando Prazo de Entrega...",.F.)

Return cAlias
/*--------------------------------------------------------/
Função que cria a Tamp-table do Prazo de entrega


--------------------------------------------------------*/
Function GFEBITtPr()

// Criacao da tabela temporaria p/ imprimir o relat
aTT   :=  {         {"FILIAL"    	,"C",TamSX3("GW1_FILIAL")[1],0},;	//CD_Company
					{"GW1_FILIAL"   ,"C",TamSX3("GW1_FILIAL")[1],0},;	//CD_Site
					{"GW_NRCIDD"    ,"C",TamSX3("GU7_NRCID")[1] ,0},;	//CD_City
					{"GW_NMCIDD"    ,"C",TamSX3("GU7_NMCID")[1],0},;
					{"GWU_UFD"      ,"C",02,0},;	//CD_State
					{"GW_PAIS"      ,"C",TamSX3("GU7_CDPAIS")[1],0},;	//CD_Country
					{"GW1_REGCOM"   ,"C",TamSX3("GW1_REGCOM")[1],0},;	//CD_Comercial_Territory
					{"GW1_REPRES"   ,"C",TamSX3("GW1_REPRES")[1],0},;	//CD_Representative
					{"GW1_EMISDC"   ,"C",TamSX3("GW1_EMISDC")[1],0},;	//CD_Carrier
					{"GW_NMEMI"     ,"C",50,0},; 	//NOVO
					{"GW1_CDDEST"   ,"C",TamSX3("GW1_CDDEST")[1],0},;	//CD_Emitter
					{"GW1_NMDEST"   ,"C",TamSX3("GW1_NMDEST")[1],0},; 	//NOVO
					{"GW1_CDREM"    ,"C",TamSX3("GW1_CDREM")[1],0},;	//CD_Emitter_Sender
					{"GW1_NMREM"    ,"C",TamSX3("GW1_NMREM")[1],0},; 	//NOVO
					{"GW1_CDTPDC"   ,"C",TamSX3("GW1_CDTPDC")[1],0},;	//CD_NF_Type
					{"GV5_DSTPDC"   ,"C",TamSX3("GV5_DSTPDC")[1],0},; 	//NOVO
					{"GW1_TPFRET"   ,"C",TamSX3("GW1_TPFRET")[1],0},;	//CD_Freight_Type
					{"GWN_CDTPVC"   ,"C",TamSX3("GWN_CDTPVC")[1],0},;	//CD_Vehicle_Type
					{"GV3_DSTPVC"   ,"C",TamSX3("GV3_DSTPVC")[1],0},; 	//NOVO
					{"GW_REDESP"    ,"N",01,0},;	//CD_Redispatch
					{"GW1_SERDC"    ,"C",TamSX3("GW1_SERDC")[1],0},;	//CD_Sale_Forma_Bill_Series
					{"GW1_NRDC"     ,"C",TamSX3("GW1_NRDC")[1],0},;	//CD_Sale_Forma_Bill_Number
					{"GW1_NRROM"    ,"C",TamSX3("GW1_NRROM")[1],0},;	//CD_Romaneio
					{"GW1_DTIMPL"   ,"D",TamSX3("GW1_DTIMPL")[1],0},;	//DT_Day
					{"GW1_DTEMIS"   ,"D",TamSX3("GW1_DTEMIS")[1],0},;	//DT_NF_Create
					{"GW1_HRIMPL"   ,"C",TamSX3("GW1_HRIMPL")[1],0},;	//DT_NF_Create_Time
					{"GW1_DTSAI"    ,"D",TamSX3("GW1_DTSAI")[1],0},;	//DT_Material_Out
					{"GW1_HRSAI"    ,"C",TamSX3("GW1_HRSAI")[1],0},;	//DT_Material_Out_Time
					{"GWU_DTENT"    ,"D",TamSX3("GWU_DTENT")[1],0},;	//DT_Material_Delivery
					{"GWU_HRENT"    ,"C",TamSX3("GWU_HRENT")[1],0},;	//DT_Material_Delivery_Time
					{"GW1_DTPENT"	,"D",TamSX3("GW1_DTPENT")[1],0},;	//DT_Material_Delivery_Prev
					{"GW1_HRPENT"   ,"C",TamSX3("GW1_HRPENT")[1],0},;	//DT_Material_Delivery_Prev_Time
					{"GW1_DTPSAI"   ,"D",TamSX3("GW1_DTPSAI")[1],0},;	//DT_Material_Out_Prev
					{"GW1_HRPSAI"   ,"C",TamSX3("GW1_HRPSAI")[1],0},;	//DT_Material_Out_Prev_Time
					{"TEMPOEFIC"    ,"N",07,0},;	//NM_Lead_Time_Internal
					{"TEMPO"    	,"N",07,0},;	// NM_Lead_Time
					{"TEMPOPREV"    ,"N",07,0},;	// NM_Lead_Time_Prevision
					{"TEMPOREAL"    ,"N",07,0},;	// NM_Lead_Time_Real
					{"TEMPOPRSAI"   ,"N",07,0},;	//NM_Lead_Time_Prevision_Out
					{"GWN_CDTPOP"   ,"C",TamSX3("GWN_CDTPOP")[1],0},;	//CD_TIPO_OPERACAO
					{"GV4_DSTPOP"   ,"C",TamSX3("GV4_DSTPOP")[1],0},;
					{"PREVEXP"		,"N",15,0},;	//Prev Exp
					{"PREVTOT"		,"N",15,0},;	//Prev Tot
					{"REALTOT"		,"N",15,0},;	//Real Tot
					{"ATRTOT"		,"N",15,0},;	//Atr Tot
					{"GWN_CDTRP"    ,"C",TamSX3("GWN_CDTRP")[1],0},;
					{"GWN_DSTRP"    ,"C",TamSX3("GWN_DSTRP")[1],0},;
					{"GW_CIDREM"	,"C",TamSX3("GU7_NRCID")[1],0},;
					{"GW_DSCIREM"   ,"C",TamSX3("GU7_NMCID")[1],0},;
					{"GW_CDUFRE"	,"C",02,0} }

cTTBIPrazo := GFECriaTab({aTT,{"FILIAL+GW1_FILIAL+GW_NRCIDD+GW1_SERDC+GW1_NRDC"}})

Return cTTBIPrazo

/*/--------------------------------------------------------------------------------------------------
Função responsavel por buscar os registro e retornar o nome da tabela temporaria com os registros
Generico.

@sample
GFEBIPRAZO(aParam)

@author Felipe M.
@since 19/12/11
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEBIPRAZO(aParam)
Local aTT, nContGWU := 0
Local aCampos := Array(50)
Local cFiltro := ""
Local aStruct := geraStruct("GW1")
Local cQuery := ""

Private cAliGW1N := GetNextAlias()

cAliGW1N := GFECriaTab({aStruct, {"GW1_NRDC"}})

cQuery += "SELECT * FROM " + RetSqlName("GW1") + " GW1 "
cQuery += " WHERE GW1.GW1_DTEMIS >= '" + DtoS(aParam[1]) + "' AND GW1.GW1_DTEMIS <= '" + DToS(aParam[2]) + "' "

SqlToTrb(cQuery, aStruct, cAliGW1N)

// verifica se a função de relatorio está no stack, se estiver não executa a função de cração da tabela, pois a mesma já foi criada
If !IsInCallStack("GFER060")
	cAliasPr := GFEBITtPr()
EndIf

dbSelectArea(cAliGW1N)
dbSetOrder(1)
dbGoTop()
ProcRegua(RecCount())
While !(cAliGW1N)->( Eof() )

	IncProc()
	aCampos    := Array(50)
    If IsInCallStack("GFER060")
    	aCampos[1] := cEmpAnt
	    aCampos[2] := (cAliGW1N)->GW1_FILIAL
    Else
	    aCampos[1] := Iif(Empty(RetEmpFil(cEmpAnt, (cAliGW1N)->GW1_FILIAL)), cEmpAnt, RetEmpFil(cEmpAnt, (cAliGW1N)->GW1_FILIAL)[1] )
	    aCampos[2] := Iif(Empty(RetEmpFil(cEmpAnt, (cAliGW1N)->GW1_FILIAL)), (cAliGW1N)->GW1_FILIAL, RetEmpFil(cEmpAnt, (cAliGW1N)->GW1_FILIAL)[2] )
    EndIf
    cFiltro    := ""

    cFiltro :=       " GWU->GWU_FILIAL='" +  (cAliGW1N)->GW1_FILIAL + "'"
    cFiltro += " .AND. GWU->GWU_CDTPDC='" +  (cAliGW1N)->GW1_CDTPDC + "'"
    cFiltro += " .AND. GWU->GWU_EMISDC='" +  (cAliGW1N)->GW1_EMISDC + "'"
    cFiltro +=  " .AND. GWU->GWU_SERDC='" +  (cAliGW1N)->GW1_SERDC  + "'"
    cFiltro +=   " .AND. GWU->GWU_NRDC='" +  (cAliGW1N)->GW1_NRDC   + "'"
     
    SeekLast("GWU",1,cFiltro)
 
    If EMPTY((cAliGW1N)->GW1_ENTNRC)
        aCampos[3] := GWU->GWU_NRCIDD
        aCampos[4] := Posicione("GU7",1,xFilial("GU7")+GWU->GWU_NRCIDD,"GU7_NMCID")
        aCampos[5] := Posicione("GU7",1,XFILIAL("GU7")+GWU->GWU_NRCIDD,"GU7_CDUF")
        aCampos[6] := Posicione("GU7",1,XFILIAL("GU7")+GWU->GWU_NRCIDD,"GU7_CDPAIS")
	Else
		aCampos[3] := (cAliGW1N)->GW1_ENTNRC
	    aCampos[4] := Posicione("GU7",1,xFilial("GU7")+(cAliGW1N)->GW1_ENTNRC,"GU7_NMCID")
	    aCampos[5] := Posicione("GU7",1,XFILIAL("GU7")+(cAliGW1N)->GW1_ENTNRC,"GU7_CDUF")
	    aCampos[6] := Posicione("GU7",1,XFILIAL("GU7")+(cAliGW1N)->GW1_ENTNRC,"GU7_CDPAIS")
    EndIf

    aCampos[29] := GWU->GWU_DTENT
    aCampos[30] := GWU->GWU_HRENT

    DBCLEARALLFILTER()

    aCampos[7]  := (cAliGW1N)->GW1_REGCOM
    aCampos[8]  := (cAliGW1N)->GW1_REPRES
	aCampos[9]  := (cAliGW1N)->GW1_EMISDC
	aCampos[10] := POSICIONE("GU3",1,xFilial("GU3")+(cAliGW1N)->GW1_EMISDC,"GU3_NMEMIT")
	aCampos[11] := (cAliGW1N)->GW1_CDDEST
	aCampos[12] := POSICIONE("GU3",1,xFilial("GU3")+(cAliGW1N)->GW1_CDDEST,"GU3_NMEMIT")
	aCampos[13] := (cAliGW1N)->GW1_CDREM
    aCampos[14] := POSICIONE("GU3",1,xFilial("GU3")+(cAliGW1N)->GW1_CDREM,"GU3_NMEMIT")
    aCampos[48] := GU3->GU3_NRCID
 	aCampos[49] := Posicione("GU7",1,xFilial("GU7")+GU3->GU3_NRCID,"GU7_NMCID")
	aCampos[50] := Posicione("GU7",1,XFILIAL("GU7")+GU3->GU3_NRCID,"GU7_CDUF")
    aCampos[15] := (cAliGW1N)->GW1_CDTPDC
    aCampos[16] := POSICIONE("GV5",1,xFilial("GV5")+(cAliGW1N)->GW1_CDTPDC,"GV5_DSTPDC")
    aCampos[17] := (cAliGW1N)->GW1_TPFRET

	dbSelectArea("GWN")
	dbSetOrder(1)
	If dbSeek((cAliGW1N)->GW1_FILIAL+(cAliGW1N)->GW1_NRROM)
		aCampos[18] := GWN->GWN_CDTPVC
		aCampos[19] := Posicione("GV3",1,XFILIAL("GV3")+GWN->GWN_CDTPVC,"GV3_DSTPVC")
		aCampos[40] := GWN->GWN_CDTPOP
		aCampos[41] := Posicione("GV4",1,XFILIAL("GV4")+GWN->GWN_CDTPOP,"GV4_DSTPOP")
		aCampos[46] := GWN->GWN_CDTRP
		aCampos[47] := POSICIONE("GU3",1,xFilial("GU3")+GWN->GWN_CDTRP,"GU3_NMEMIT")
	EndIf
  	aCampos[20] := If((cAliGW1N)->GW1_TPFRET $ "2/4/6",1,0)
	aCampos[21] := (cAliGW1N)->GW1_SERDC
	aCampos[22] := (cAliGW1N)->GW1_NRDC
	aCampos[23] := (cAliGW1N)->GW1_NRROM
    aCampos[24] := (cAliGW1N)->GW1_DTIMPL
	aCampos[25] := (cAliGW1N)->GW1_DTEMIS
	aCampos[26] := (cAliGW1N)->GW1_HRIMPL
	aCampos[27] := (cAliGW1N)->GW1_DTSAI
	aCampos[28] := (cAliGW1N)->GW1_HRSAI
	aCampos[31] := GWU->GWU_DTPENT
	aCampos[32] := GWU->GWU_HRPENT
	aCampos[33] := (cAliGW1N)->GW1_DTPSAI
	aCampos[34] := (cAliGW1N)->GW1_HRPSAI
	aCampos[35] := If(Empty((cAliGW1N)->GW1_DTSAI)	.OR.Empty((cAliGW1N)->GW1_DTEMIS)	,0,(cAliGW1N)->GW1_DTSAI 	- (cAliGW1N)->GW1_DTEMIS)
	aCampos[36] := If(Empty(aCampos[29])	.OR.Empty(GWU->GWU_DTPENT)	,0,aCampos[29] 		- GWU->GWU_DTPENT)
	aCampos[37] := If(Empty(GWU->GWU_DTPENT).OR.Empty((cAliGW1N)->GW1_DTPSAI)	,0,GWU->GWU_DTPENT 	- (cAliGW1N)->GW1_DTPSAI)
	aCampos[38] := If(Empty(aCampos[29])	.OR.Empty((cAliGW1N)->GW1_DTSAI)	,0,aCampos[29] 		- (cAliGW1N)->GW1_DTSAI)
	aCampos[39] := If(Empty((cAliGW1N)->GW1_DTSAI)	.OR.Empty((cAliGW1N)->GW1_DTPSAI)	,0,(cAliGW1N)->GW1_DTSAI 	- (cAliGW1N)->GW1_DTPSAI)
    aCampos[42] := If(Empty((cAliGW1N)->GW1_DTPSAI).OR.Empty((cAliGW1N)->GW1_DTEMIS)	,0,(cAliGW1N)->GW1_DTPSAI 	- (cAliGW1N)->GW1_DTEMIS) //Prev Expedição - Prev Exp
    aCampos[43] := If(Empty(GWU->GWU_DTPENT).OR.Empty((cAliGW1N)->GW1_DTEMIS)	,0,GWU->GWU_DTPENT 	- (cAliGW1N)->GW1_DTEMIS) //Previsto Total - Prev Tot
    aCampos[44] := If(Empty(aCampos[29])	.OR.Empty((cAliGW1N)->GW1_DTEMIS)	,0,aCampos[29]    	- (cAliGW1N)->GW1_DTEMIS) //Realizado Total - Real Tot
    aCampos[45] := If(Empty(aCampos[43])	.OR.Empty(aCampos[44])		,0,aCampos[43] 		- aCampos[44]    ) //Atraso Total  - Atr Tot

    RecLock( (cAliasPr), .T. )
		(cAliasPr)->FILIAL      :=  If(!Empty(aCampos[1]), aCampos[1], PADC( "",02,"_"))
		(cAliasPr)->GW1_FILIAL  :=  If(!Empty(aCampos[2]), aCampos[2], PADC( "",02,"_"))
		(cAliasPr)->GW_NRCIDD   :=  If(!Empty(aCampos[3]), aCampos[3], PADC( "",07,"_"))
		(cAliasPr)->GW_NMCIDD   :=  If(!Empty(aCampos[4]), aCampos[4], PADC( "",50,"_"))
		(cAliasPr)->GWU_UFD     :=  If(!Empty(aCampos[5]), aCampos[5], PADC( "",02,"_"))
		(cAliasPr)->GW_PAIS     :=  If(!Empty(aCampos[6]), aCampos[6], PADC( "",03,"_"))
		(cAliasPr)->GW1_REGCOM  :=  If(!Empty(aCampos[7]), aCampos[7], PADC( "",12,"_"))
		(cAliasPr)->GW1_REPRES  :=  If(!Empty(aCampos[8]), aCampos[8], "0")
		(cAliasPr)->GW1_EMISDC  :=  If(!Empty(aCampos[9]), aCampos[9], PADC( "",14,"_"))
		(cAliasPr)->GW_NMEMI    :=  If(!Empty(aCampos[10]), aCampos[10], PADC( "",50,"_"))
		(cAliasPr)->GW1_CDDEST  :=  If(!Empty(aCampos[11]), aCampos[11], PADC( "",14,"_"))
		(cAliasPr)->GW1_NMDEST  :=  If(!Empty(aCampos[12]), aCampos[12], PADC( "",50,"_"))
		(cAliasPr)->GW1_CDREM   :=  If(!Empty(aCampos[13]), aCampos[13], PADC( "",14,"_"))
		(cAliasPr)->GW1_NMREM   :=  If(!Empty(aCampos[14]), aCampos[14], PADC( "",50,"_"))
		(cAliasPr)->GW1_CDTPDC  :=  If(!Empty(aCampos[15]), aCampos[15], PADC( "",05,"_"))
		(cAliasPr)->GV5_DSTPDC  :=  If(!Empty(aCampos[16]), aCampos[16], PADC( "",50,"_"))
		(cAliasPr)->GW1_TPFRET  :=  If(!Empty(aCampos[17]), aCampos[17], PADC( "",08,"_"))
		(cAliasPr)->GWN_CDTPVC  :=  If(!Empty(aCampos[18]), aCampos[18], PADC( "",10,"_"))
		(cAliasPr)->GV3_DSTPVC  :=  If(!Empty(aCampos[19]), aCampos[19], PADC( "",50,"_"))
		(cAliasPr)->GW_REDESP   :=  aCampos[20]
		(cAliasPr)->GW1_SERDC   :=  If(!Empty(aCampos[21]), aCampos[21], PADC( "",0,"_"))
		(cAliasPr)->GW1_NRDC    :=  If(!Empty(aCampos[22]), aCampos[22], PADC( "",05,"_"))
		(cAliasPr)->GW1_NRROM   :=  If(!Empty(aCampos[23]), aCampos[23], "0"             )
		(cAliasPr)->GW1_DTIMPL  :=  If(!Empty(aCampos[24]), aCampos[24], CtoD("01/01/1800"))
		(cAliasPr)->GW1_DTEMIS  :=  If(!Empty(aCampos[25]), aCampos[25], CtoD("01/01/1800"))
		(cAliasPr)->GW1_HRIMPL  :=  If(!Empty(aCampos[26]), aCampos[26], PADC( "",05,"_"))
		(cAliasPr)->GW1_DTSAI   :=  If(!Empty(aCampos[27]), aCampos[27], CtoD("01/01/1800"))
		(cAliasPr)->GW1_HRSAI   :=  If(!Empty(aCampos[28]), aCampos[28], PADC( "",05,"_"))
		(cAliasPr)->GWU_DTENT   :=  If(!Empty(aCampos[29]), aCampos[29], CtoD("01/01/1800"))
		(cAliasPr)->GWU_HRENT   :=  If(!Empty(aCampos[30]), aCampos[30], PADC( "",05,"_"))
		(cAliasPr)->GW1_DTPENT  :=  If(!Empty(aCampos[31]), aCampos[31], CtoD("01/01/1800"))
		(cAliasPr)->GW1_HRPENT  :=  If(!Empty(aCampos[32]), aCampos[32], PADC( "",05,"_"))
		(cAliasPr)->GW1_DTPSAI  :=  If(!Empty(aCampos[33]), aCampos[33], CtoD("01/01/1800"))
		(cAliasPr)->GW1_HRPSAI  :=  If(!Empty(aCampos[34]), aCampos[34], PADC( "",05,"_"))
		(cAliasPr)->TEMPOEFIC   :=  aCampos[35]
		(cAliasPr)->TEMPO       :=  aCampos[36]
		(cAliasPr)->TEMPOPREV   :=  aCampos[37]
		(cAliasPr)->TEMPOREAL   :=  aCampos[38]
		(cAliasPr)->TEMPOPRSAI  :=  aCampos[39]
		(cAliasPr)->GWN_CDTPOP  :=  If(!Empty(aCampos[40]), aCampos[40], PADC( "",10,"_"))
		(cAliasPr)->GV4_DSTPOP  :=  If(!Empty(aCampos[41]), aCampos[41], PADC( "",50,"_"))
		(cAliasPr)->PREVEXP		:=  aCampos[42]
		(cAliasPr)->PREVTOT		:=	aCampos[43]
		(cAliasPr)->REALTOT		:=	aCampos[44]
		(cAliasPr)->ATRTOT		:=	aCampos[45]
		(cAliasPr)->GWN_CDTRP   :=	If(!Empty(aCampos[46]), aCampos[46], PADC( "",14,"_"))
		(cAliasPr)->GWN_DSTRP   :=	If(!Empty(aCampos[47]), aCampos[47], PADC( "",50,"_"))
		(cAliasPr)->GW_CIDREM   :=	If(!Empty(aCampos[48]), aCampos[48], PADC( "",07,"_"))
		(cAliasPr)->GW_DSCIREM  :=	If(!Empty(aCampos[49]), aCampos[49], PADC( "",50,"_"))
		(cAliasPr)->GW_CDUFRE   :=	If(!Empty(aCampos[50]), aCampos[50], PADC( "",02,"_"))
	MsUnLock(cAliasPr)

    (cAliGW1N)->( dbSkip() )
EndDo

Return cAliasPr


//-------------------------------------------------------
//Função PrintHora
//-------------------------------------------------------

Static Function PrintHora(cHora)
	If Empty(cHora) .OR. cHora == "_____"
		cHora := "00:00"
	EndIf

	If At(":", cHora) == 0
		If Len(cHora) < 4
			cHora := "0" + cHora
		EndIf

		cHora := Substr(cHora, 1, 2) + ":" + Substr(cHora, 3, 4)
	EndIf

Return ("01/01/1800 " + cHora)



//-------------------------------------------------------
//Função SeekLast
//-------------------------------------------------------

Function SeekLast(cTabela,nOrder,cFiltro)
	dbSelectArea(cTabela)
	dbSetOrder(nOrder)
	DbSetFilter( {|| &cFiltro }, cFiltro )
	DBGoBottom()
Return

//-------------------------------------------------------
//Função RecNoGV5
//-------------------------------------------------------

Static Function RecNoGV5(cTipo)
	dbSelectArea("GV5")
	dbSetOrder(1)
	If dbSeek(xFilial("GV5") + cTipo)
		Return AllTrim(Str(GV5->( RecNo() )))
	EndIf

Return ("0")

//-------------------------------------------------------
//Função RecNoGV3 - Tipo de Veículo
//-------------------------------------------------------

Static Function RecNoGV3(cTipo)
	dbSelectArea("GV3")
	dbSetOrder(1)
	If dbSeek(xFilial("GV3") + cTipo)
		Return AllTrim(Str(GV3->( RecNo() )))
	EndIf

Return ("0")


//-------------------------------------------------------
//Função SchedDef
//-------------------------------------------------------

Static Function SchedDef()
Local aParam := {}
Local aOrd   := {}

aParam := {;
"P"                                     ,;  // Tipo: R para relatorio P para processo
PadR( "GFEBI01", Len(SX1->X1_GRUPO) )  ,;  // Pergunte do relatorio, caso nao use passar "PARAMDEF"
"GW1"                                   ,;  // Alias
aOrd                                    ,;  // Array de ordens
}

Return aParam
