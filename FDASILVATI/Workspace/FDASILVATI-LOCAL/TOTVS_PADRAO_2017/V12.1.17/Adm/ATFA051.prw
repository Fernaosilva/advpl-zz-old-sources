#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWADAPTEREAI.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณATFA051   บAutor  ณWilson P. Godoi      บ Dataณ 13/11/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescrio ณRegra da Msg de Calculo Mensal Integra็ใo PIMS X Protheus   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDesc.     ณFonte criado para portar a IntegDef de Calculo Mensal       บฑฑ
ฑฑบ          ณIntegra็ใo Protheus X PIMS                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
//Funcao criara o processo de Mensagem Unica do Calculo Mensal de Deprecia็ใo
Function ATFA051()   

Local cEvent 		:= 'upsert'
Local cXmlRet		:= ''
Local nCount		:= 0
Local dDataIni		:= FirstDay(dDataBase)
Local dDataFim		:= 	LastDay(dDataBase) 
Local cDataIni 		:= Substr(DtoS(dDataIni),1,4) + '-' + Substr(DtoS(dDataIni),5,2) + '-' +  Substr(DtoS(dDataIni),7,2)
Local cDataFim      := Substr(DtoS(dDataFim),1,4) + '-' + Substr(DtoS(dDataFim),5,2) + '-' +  Substr(DtoS(dDataFim),7,2)
Local cAliasQry 	:= ""
Local nMax			:= 100
Local aDados		:= {}
Local nY			:= 0
Local lRet			:= .T.	

// Select do Calculo Mensal de Deprecia็ใo com Ocorr๊ncia = 06 e Tipo = 3 
DBSelectArea("SN4")
SN4->(DbSetOrder(1))

cAliasQry := GetNextAlias()
cQry :=	" SELECT "
cQry +=		" SN4.N4_CBASE,SN4.N4_ITEM,SN4.N4_CCUSTO,SN4.N4_VLROC1 "
cQry +=	" FROM "
cQry +=		RetSQLName("SN4") + " SN4 "
cQry +=		" INNER JOIN "+RetSQLName("SN3")+" SN3 ON "
cQry +=		" SN3.N3_FILIAL			= '" + XFilial("SN3") + "' "
cQry +=		" AND SN3.N3_CBASE		= SN4.N4_CBASE "
cQry +=		" AND SN3.N3_ITEM		= SN4.N4_ITEM "
cQry +=		" AND SN3.N3_TIPO		= SN4.N4_TIPO "
cQry +=		" AND SN3.N3_TPSALDO	= SN4.N4_TPSALDO "
cQry +=		" AND SN3.N3_SEQ		= SN4.N4_SEQ "
cQry +=		" AND SN3.N3_SEQREAV	= SN4.N4_SEQREAV "
cQry +=		" AND SN3.N3_INTP		= '1' "
cQry +=		" AND SN3.D_E_L_E_T_	= ' ' "
cQry +=	" WHERE "
cQry +=		" SN4.N4_FILIAL			= '" + XFilial("SN4") + "' "
cQry +=		" AND SN4.N4_DATA		Between '" + DToS(dDataIni) + "' AND '" + DToS(dDataFim) + "' "
cQry +=		" AND SN4.N4_OCORR		= '06' "
cQry +=		" AND SN4.N4_TIPOCNT	= '3' "
cQry +=		" AND SN4.D_E_L_E_T_	= ' ' "
cQry +=	" GROUP BY SN4.N4_CBASE,SN4.N4_ITEM,SN4.N4_TIPO,SN4.N4_TPSALDO,SN4.N4_SEQ,SN4.N4_SEQREAV,SN4.N4_CCUSTO,SN4.N4_VLROC1 "
cQry +=	" ORDER BY SN4.N4_CBASE,SN4.N4_ITEM,SN4.N4_TIPO,SN4.N4_TPSALDO,SN4.N4_SEQ,SN4.N4_SEQREAV "

cQry := ChangeQuery( cQry ) 
dbUseArea( .T., "TOPCONN", TcGenQry( , , cQry ), cAliasQry, .F., .T. )
(cAliasQry)->( dbGoTop() )      

While (cAliasQry)->( !Eof() )		
	aAdd(aDados,{(cAliasQry)->N4_CBASE,(cAliasQry)->N4_ITEM,(cAliasQry)->N4_CCUSTO,Str((cAliasQry)->N4_VLROC1)})	
	(cAliasQry)->( dbSkip() )	
EndDo

For nY := 1 to Len(aDados)

	If nCount == 0
		cXmlRet	:= ''
		cXMLRet := '<BusinessEvent>'
		cXMLRet +=     '<Entity>AssetDepreciation</Entity>'
		cXMLRet +=     '<Event>' + cEvent + '</Event>'
		cXMLRet +=     '<Identification>'
		cXMLRet +=         '<key name="InternalId">'	+ cFilAnt + aDados[nY][1] + aDados[nY][2] +	'</key>'
		cXMLRet +=     '</Identification>'
		cXMLRet += '</BusinessEvent>'
		cXMLRet += 	'<BusinessContent>'
	  	cXMLRet +=		'<SelectionInformation>'
		cXMLRet +=		    '<AssetInformation>'
		cXMLRet +=		    	'<AssetIni></AssetIni>'
		cXMLRet +=			 	'<AssetFin></AssetFin>'
		cXMLRet +=			'</AssetInformation>'
		cXMLRet +=			'<CostCenterInformation>'
		cXMLRet +=			   	'<CostCenterIni></CostCenterIni>'
		cXMLRet +=			   	'<CostCenterFin></CostCenterFin>'
		cXMLRet +=			'</CostCenterInformation>'
		cXMLRet +=			'<ListOfRuleInformation>'
		cXMLRet +=			   	'<RuleInformation>'
		cXMLRet +=			    	'<RuleType></RuleType>'
		cXMLRet +=			       	'<InitialValue>0</InitialValue>'
		cXMLRet +=			       	'<FinalValue>0</FinalValue>'
		cXMLRet +=				'</RuleInformation>'
		cXMLRet +=			'</ListOfRuleInformation>'
		cXMLRet +=	 	'</SelectionInformation>'
		cXMLRet +=		'<ParametersInformation>'
		cXMLRet +=			'<PeriodInformation>'
		cXMLRet +=			     '<DateIni>' + cDataIni + '</DateIni>'
		cXMLRet +=			     '<DateFin>' + cDataFim + '</DateFin>'
		cXMLRet +=			'</PeriodInformation>'
		cXMLRet +=			     '<FirstPart>.T.</FirstPart>'
		cXMLRet +=		'</ParametersInformation>'
		cXMLRet +=		'<ListOfAssetDepreciation>' 
   	EndIf
	cXMLRet +=			'<AssetDepreciation>
	cXMLRet +=				'<AssetInformation>
	cXMLRet +=			    	'<CompanyId>' + cEmpAnt + '</CompanyId>'
	cXMLRet +=			        '<BranchId>' + cFilAnt + '</BranchId>'
	cXMLRet +=			        '<CompanyInternalId>' + cEmpAnt + "|" + cFilAnt + '</CompanyInternalId>'
	cXMLRet +=			        '<AssetCode>' + _NoTags( AllTrim( aDados[nY][1] ) ) + _NoTags( Alltrim( aDados[nY][2] ) ) + '</AssetCode>'
	cXMLRet +=			        '<CostCenterCode>' + _NoTags( AllTrim( aDados[nY][3] ) ) + '</CostCenterCode>'
	cXMLRet +=			 	'</AssetInformation>'
	cXMLRet +=			  	'<ListOfDepreciation>'
	cXMLRet +=			    	'<Depreciation>'
	cXMLRet +=			        	'<PeriodDepreciationAmount>' + AllTrim( aDados[nY][4] ) + '</PeriodDepreciationAmount>'
	cXMLRet +=			          	'<PeriodAmortizationAmount>0</PeriodAmortizationAmount>'
	cXMLRet +=			        '</Depreciation>'
	cXMLRet +=				'</ListOfDepreciation>'
	cXMLRet +=			'</AssetDepreciation>'

	nCount++

	If nCount >= nMax .Or. ( (nY) >= Len(aDados) )
		cXMLRet +=		'</ListOfAssetDepreciation>'
		cXMLRet +=	'</BusinessContent>'
		nCount 	:= 0

		FwIntegDef( 'ATFA051',,,cXMLRET )
	Endif

Next nY

dbSelectArea(cAliasQry)
Set Filter To
dbCloseArea()
Ferase((cAliasQry)+GetDBExtension())
FErase((cAliasQry)+OrdBagExt())

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIntegDef  บAutor  ณWilson P. Godoi     บ Data ณ 13/11/2013  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescrio ณ Calculo Mensal Deprec- PIMS X PROTHEUS    		          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ IntegDef(cXml, nType, cTypeMsg)                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDesc.     ณFun็ใo para a intera็ใo com EAI                             บฑฑ
ฑฑบ          ณrecebimento da mensagem de financiamento da integra็ใo      บฑฑ
ฑฑบ          ณProtheus X PIMS                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION IntegDef( cXml, nType, cTypeMsg )  
	Local aRet := {}
	aRet:= ATFI051( cXml, nType, cTypeMsg )
Return aRet
