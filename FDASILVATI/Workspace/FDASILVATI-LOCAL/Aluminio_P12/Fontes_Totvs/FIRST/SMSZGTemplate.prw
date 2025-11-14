#Include 'Protheus.ch'

Function SmSZGTemplate()
Local aTemplate

If SmCanTemplate("SZG")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("SZG", aTemplate)
	Endif
EndIf

Return

Static Function template()
Local aRet  := {}

aAdd(aRet,{'ZG_ENTIDAD','ZG_SUBENTI','ZG_ORDEM','ZG_STATUS','ZG_NOME','ZG_ATRIBUT','ZG_FCAMPO','ZG_UTAG','ZG_TPCAMPO','ZG_XML'})
aAdd(aRet,{"001","001","010","1","CABECALHO","1","SC5","/******   Cabecalho do Orcamento   ******/","9",""})
aAdd(aRet,{"001","001","020","1","Cabecalho_1","2","C5_PESSOA","_activityHistory:_schedule:_serviceLocal:_alternativeIdentifier:TEXT","1",""})
aAdd(aRet,{"001","001","030","1","Cabecalho_1","2","C5_TIPO",""+'"'+"1"+'"'+"","2",""})
aAdd(aRet,{"001","001","040","1","Cabecalho_1","2","C5_STATUS",""+'"'+"7"+'"'+"","2",""})
aAdd(aRet,{"001","001","050","1","Cabecalho_1","2","C5_COND","SmXF(SmXF(_activityHistory:_sections:_section, {"+'"'+"alternativeidentifier=SC5COND"+'"'+"}):_items:_item:_fields:_field, {"+'"'+"alternativeidentifier=C5_COND"+'"'+"}):_fieldHistory:_value:TEXT","1",""})
aAdd(aRet,{"001","001","060","1","Cabecalho_1","2","C5_VEND1","_activityHistory:_schedule:_agent:_alternativeIdentifier:TEXT","1",""})
aAdd(aRet,{"001","001","070","1","Cabecalho_1","2","C5_VEND2","Space(6)","2",""})
aAdd(aRet,{"001","001","080","1","Cabecalho_1","2","C5_VEND3","Space(6)","2",""})
aAdd(aRet,{"001","001","100","1","Cabecalho_1","2","C5_VALDESC","(uValDesc := SmXF(SmXF(oXml:_activityHistory:_sections:_section, {"+'"'+"alternativeidentifier=SC5"+'"'+"}):_items:_item:_fields:_field, {"+'"'+"alternativeidentifier=C5_VALDESC"+'"'+"}), IIF(uValDesc == nil, "+'"'+"0"+'"'+", uValDesc:_fieldHistory:_value:TEXT))","2",""})
aAdd(aRet,{"001","001","110","1","Cabecalho_1","2","C5_OBS","(uValDesc := SmXF(SmXF(oXml:_activityHistory:_sections:_section, {"+'"'+"alternativeidentifier=SC5COND"+'"'+"}):_items:_item:_fields:_field, {"+'"'+"alternativeidentifier=C5_OBS"+'"'+"}), IIF(uValDesc == nil, "+'"'+""+'"'+", uValDesc:_fieldHistory:_value:TEXT))","2",""})
aAdd(aRet,{"001","002","010","1","ITEM","1","SC6","/******    Itens do Orcamento    ******/","9",""})
aAdd(aRet,{"001","002","020","1","Item_1","2","MATRIZ","SmXF(_activityHistory:_sections:_section, {"+'"'+"alternativeIdentifier=SC6"+'"'+"}):_items:_item","4",""})
aAdd(aRet,{"001","002","030","1","Item_11","2","C6_CODPROD","_alternativeIdentifier:TEXT","1",""})
aAdd(aRet,{"001","002","040","1","Item_11","2","MATRIZ","_fields:_field","4",""})
aAdd(aRet,{"001","002","050","1","Item_111","2","XCAMPOX","_alternativeIdentifier:TEXT","5",""})
aAdd(aRet,{"001","002","060","1","Item_112","2","XVALORX","_fieldHistory:_value:TEXT","5",""})
aAdd(aRet,{"001","002","070","1","Item_113","2","XORDEMX","_order:TEXT","2",""})
aAdd(aRet,{"001","003","010","1","FUNCAO","1","FUNCAO","Sm050Orcamto","7",""})
aAdd(aRet,{"001","009","010","1","CONFIRMACAO","3","XML","/******    Confirmacao da Importacao    ******/","3","<activityHistory>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"         <executionExportStatus>true</executionExportStatus>"+'"'+"+chr(13)+"+'"'+""+'"'+"+chr(10)+"+'"'+"</activityHistory>"})

Return aRet
