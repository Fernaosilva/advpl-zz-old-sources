#Include 'Protheus.ch'

/*/{Protheus.doc} SmSZTTemplate
Programa que executa template da tabela SZT - Template de exportação de registros - Integração PDV.

@author paulo.barbosa
@since 30/11/2016
@version 1.0
/*/
Function SmSZTTemplate()
Local aTemplate
Local cLock := "TemplateSZT" + xFilial("SZT")

#IFDEF TOP
	FwBeginCritical(cLock)
#ENDIF
	aTemplate := template()
	If !Empty(aTemplate) .And. Len(aTemplate) > 1
		SmArrTemplate("SZT", aTemplate, .T.)
	Endif
#IFDEF TOP
	FwEndCritical(cLock)
#ENDIF

Return .T.

Static Function template()
Local nSelect    := 0
Local aRet       := {}
Local nLen       := 0
Local lAux       := .F.
Local cWhere     := ""
Local nI         := 0
Local aArea      := {}
Local aDelReg    := {}

aAdd(aRet,{'ZT_ENTIDAD','ZT_SUBENTI','ZT_ORDEM','ZT_STATUS','ZT_NOME','ZT_ATRIBUT','ZT_FCAMPO','ZT_UTAG','ZT_TPCAMPO','ZT_MSAPPI','ZT_MSAPPA','ZT_MSUSRI','ZT_MSUSRA'})
aAdd(aRet,{"008","CAB","010","1","CABECALHO NOTA","1","SF2","","9","","","",""})
aAdd(aRet,{"008","CAB","020","1","Tipo da Nota","2","F2_TIPO",""+'"'+"1"+'"'+"","1","","","",""})
aAdd(aRet,{"008","CAB","030","1","Cliente","2","F2_PESSOA","SubStr(oXML:_vendas:_cabecalho:_cliente:text,12)","1","","","",""})
aAdd(aRet,{"008","CAB","040","1","Condicao de Pagamto","2","FIN_COND","Substr(oXML:_vendas:_cabecalho:_condicao:text, 12)","1","","","",""})
aAdd(aRet,{"008","CAB","050","1","Data Emissao","2","F2_EMISSAO","SmANSIDate(oXML:_vendas:_cabecalho:_emissao:text+"+'"'+"T"+'"'+",, 2)[1]","1","","","",""})
aAdd(aRet,{"008","CAB","060","1","Especie","2","F2_ESPECIE",""+'"'+"PDV"+'"'+"","1","","","",""})
aAdd(aRet,{"008","CAB","070","1","Cupom","2","F2_CUPOM","oXML:_vendas:_cabecalho:_cupom:text","1","","","",""})
aAdd(aRet,{"008","CAB","080","1","Categoria","2","FIN_CODCAT","SmGetPerg("+'"'+"IMP_NF"+'"'+", 9)","1","","","",""})
aAdd(aRet,{"008","CAB","090","1","Vendedor","2","F2_VEND1","SubStr(oXML:_vendas:_cabecalho:_vendedor:text,12)","1","","","",""})
aAdd(aRet,{"008","CAB","100","1","Cancelado","2","Cancelado","oXML:_vendas:_cabecalho:_cancelado:text","1","","","",""})
aAdd(aRet,{"008","CAB","110","1","Numero do ECF","2","F2_NUMECF","SmXmlText(oXML:_vendas:_cabecalho, '_numecf', '')","1","","","",""})
aAdd(aRet,{"008","CAB","120","1","Tipo de Venda","2","F2_TPVENDA","SmXmlText(oXML:_vendas:_cabecalho, '_tpvenda', '')","1","","","",""})
aAdd(aRet,{"008","CAB","130","1","Modelo ECF","2","F2_MODECF","SmXmlText(oXML:_vendas:_cabecalho, '_mod', '')","1","","","",""})
aAdd(aRet,{"008","CAB","140","1","Refenrencia","2","F2_REFNFE","SmXmlText(oXML:_vendas:_cabecalho, '_ref', '')","1","","","",""})
aAdd(aRet,{"008","CAB","150","1","Numero NFCe","2","F2_CUPOM","IIF(oXML:_vendas:_cabecalho:_cupom:text != '0' .And. !Empty(oXML:_vendas:_cabecalho:_cupom:text), oXML:_vendas:_cabecalho:_cupom:text, IIF(SmXmlText(oXML:_vendas:_cabecalho, '_numNFCe', '0') != '0', SmXmlText(oXML:_vendas:_cabecalho, '_numNFCe', ''), SmXmlText(oXML:_vendas:_cabecalho, '_numExSAT', '')))","1","","","",""})
aAdd(aRet,{"008","CAB","160","1","Numero Extrado SAT","2","F2_CUPOM","IIF(oXML:_vendas:_cabecalho:_cupom:text != '0' .And. !Empty(oXML:_vendas:_cabecalho:_cupom:text), oXML:_vendas:_cabecalho:_cupom:text, IIF(SmXmlText(oXML:_vendas:_cabecalho, '_numNFCe', '0') != '0', SmXmlText(oXML:_vendas:_cabecalho, '_numNFCe', ''), SmXmlText(oXML:_vendas:_cabecalho, '_numExSAT', '')))","1","","","",""})
aAdd(aRet,{"008","CAB","170","1","Sigla do Operador de","2","F2_SIGLOPE","SmXmlText(oXML:_vendas:_cabecalho, '_operador', '')","1","","","",""})
aAdd(aRet,{"008","CAB","180","1","Nome do Operador de","2","F2_NOMEOPE","SmXmlText(oXML:_vendas:_cabecalho, '_noperador', '')","1","","","",""})
aAdd(aRet,{"008","ITE","410","1","ITEM NOTA","1","SD2","","9","","","",""})
aAdd(aRet,{"008","ITE","415","1","Item","2","D2_ITEM","xItem","1","","","",""})
aAdd(aRet,{"008","ITE","420","1","Produto","2","D2_CODPROD","SubStr(oItem:_produto:text,12)","1","","","",""})
aAdd(aRet,{"008","ITE","430","1","Unidade Medida","2","D2_CODUM","Posicione("+'"'+"SB1"+'"'+",1,SubStr(oItem:_produto:text,12),"+'"'+"B1_CODUM"+'"'+")","1","","","",""})
aAdd(aRet,{"008","ITE","440","1","Quantidade","2","D2_QUANT","Val(oItem:_quantidade:text)","1","","","",""})
aAdd(aRet,{"008","ITE","450","1","Preco Unitario","2","D2_PRCUNI","Val(oItem:_precounitario:text)","1","","","",""})
aAdd(aRet,{"008","ITE","460","1","Preco Total","2","D2_TOTAL","Val(oItem:_precototal:text)","1","","","",""})
aAdd(aRet,{"008","ITE","470","1","Valor IPI","2","D2_VALIPI","Val(oitem:_ipivalor:text)","1","","","",""})
aAdd(aRet,{"008","ITE","480","1","Aliquota IPI","2","D2_IPI","Val(oitem:_ipialiquota:text)","1","","","",""})
aAdd(aRet,{"008","ITE","490","1","Base IPI","2","D2_BASEIPI","Val(oItem:_ipibase:text)","1","","","",""})
aAdd(aRet,{"008","ITE","500","1","Valor ICMS","2","D2_VALICM","Val(oItem:_icmsvalor:text)","1","","","",""})
aAdd(aRet,{"008","ITE","510","1","Aliquota ICMS","2","D2_PICM","Val(oItem:_icmsaliquota:text)","1","","","",""})
aAdd(aRet,{"008","ITE","520","1","Base ICMS","2","D2_BASEICM","Val(oItem:_icmsbase:text)","1","","","",""})
aAdd(aRet,{"008","ITE","530","1","Valor Desconto","2","D2_VALDESC","Val(oItem:_descontovalor:text)","1","","","",""})
aAdd(aRet,{"008","ITE","540","1","Porc Desconto","2","D2_DESCONT","Val(oItem:_descontoporc:text)","1","","","",""})
aAdd(aRet,{"008","ITE","550","1","Valor ICMS Solidario","2","D2_ICMSRET","Val(oItem:_icmssolidvalor:text)","1","","","",""})
aAdd(aRet,{"008","ITE","560","1","Aliquota ICMS Solida","2","D2_PICMSRE","Val(oItem:_icmssolidaliquota:text)","1","","","",""})
aAdd(aRet,{"008","ITE","570","1","Base ICMS Solidario","2","D2_BRICMS","Val(oItem:_icmssolidbase:text)","1","","","",""})
aAdd(aRet,{"008","ITE","580","1","Valor ISS","2","D2_VALISS","Val(oItem:_issvalor:text)","1","","","",""})
aAdd(aRet,{"008","ITE","590","1","Aliquota ISS","2","D2_ALIQISS","Val(oItem:_issaliquota:text)","1","","","",""})
aAdd(aRet,{"008","ITE","600","1","Base ISS","2","D2_BASEISS","Val(oItem:_issbase:text)","1","","","",""})
aAdd(aRet,{"008","ITE","610","1","Valor Cofins","2","D2_VALCOF","Val(oItem:_cofinsvalor:text)","1","","","",""})
aAdd(aRet,{"008","ITE","620","1","Aliquota Cofins","2","D2_ALIQCOF","Val(oItem:_cofinsaliquota:text)","1","","","",""})
aAdd(aRet,{"008","ITE","630","1","Base Cofins","2","D2_BASECOF","Val(oItem:_cofinsbase:text)","1","","","",""})
aAdd(aRet,{"008","ITE","640","1","Valor PIS","2","D2_VALPIS","Val(oItem:_pisvalor:text)","1","","","",""})
aAdd(aRet,{"008","ITE","650","1","Aliquota PIS","2","D2_ALIQPIS","Val(oItem:_pisaliquota:text)","1","","","",""})
aAdd(aRet,{"008","ITE","660","1","Base PIS","2","D2_BASEPIS","Val(oItem:_pisbase:text)","1","","","",""})
aAdd(aRet,{"008","ITE","670","1","Cancelado","2","Cancelado","oItem:_cancelado:text","1","","","",""})
aAdd(aRet,{"008","PAR","800","1","PARCELAS","1","SDE","","9","","","",""})
aAdd(aRet,{"008","PAR","810","1","Item","2","Item","oParcela:_sequencia:text","1","","","",""})
aAdd(aRet,{"008","PAR","820","1","Data","2","Data","CtoD(oParcela:_vencimento:text)","1","","","",""})
aAdd(aRet,{"008","PAR","830","1","Valor","2","Valor","Val(oParcela:_valor:text)","1","","","",""})
aAdd(aRet,{"008","PAR","840","1","Condicao","2","Condicao","SubStr(oParcela:_condicao:text,12)","1","","","",""})

#IFDEF TOP
	nSelect := Select()

	cWhere := SmSubRegFil("SZT", xFilial("SZT"))
	cWhere += " and ("
	nLen := Len(aRet)
	For nI := 2 to nLen
		If lAux
			cWhere += " or "
		Else
			lAux := .T.
		EndIf
		cWhere += "(ZT_ENTIDAD = " + Any2DbStr(aRet[nI,1]) + " and ZT_SUBENTI = " + Any2DbStr(aRet[nI,2]) + " and ZT_ORDEM = " + Any2DbStr(aRet[nI,3]) + ")"
	Next nI
	
	cWhere += ")"
	
	SmSqlExec("SELECT * FROM SZT WHERE " + cWhere)
	While !Eof()
		nPos := aScan(aRet, {|a| a[1] == ZT_ENTIDAD .And. a[2] == ZT_SUBENTI .And. a[3] == ZT_ORDEM })
		If nPos > 0
			aDel(aRet, nPos)
			nLen--
			aSize(aRet, nLen)
		EndIf
		dbSkip()
	EndDo

	DbCloseArea()
	DbSelectArea(nSelect)
#ELSE
	aArea := GetArea()
	
	DbSelectArea("SZT")
	DbSetOrder(1)
	DbGoTop()
	
	nLen := Len(aRet)
	For nI := 2 to nLen
		If DbSeek(xFilial("SZT") + aRet[nI,1] + aRet[nI,2] + aRet[nI,3])
			aAdd(aDelReg, aRet[nI,1] + aRet[nI,2] + aRet[nI,3])
		EndIf
	Next nI
	
	For nI := 1 to Len(aDelReg)
		nPos := aScan(aRet, {|a| a[1]+a[2]+a[3] == aDelReg[nI] })
		If nPos > 0
			aDel(aRet, nPos)
			nLen--
			aSize(aRet, nLen)
		EndIf
	Next nI
	
	RestArea(aArea)
#ENDIF

Return aRet