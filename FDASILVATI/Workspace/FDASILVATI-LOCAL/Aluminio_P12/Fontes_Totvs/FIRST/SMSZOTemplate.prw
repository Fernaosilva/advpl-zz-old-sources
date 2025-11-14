#Include 'Protheus.ch'

/*/{Protheus.doc} SmSZOTemplate
Programa que executa template da tabela SZO - Template de exportação de registros - Integração PDV.
Disponivel apenas para bancos TOPCONNECT

@author paulo.barbosa
@since 30/11/2016
@version 1.0
/*/
Function SmSZOTemplate()
Local aTemplate
Local cLock := "TemplateSZO" + xFilial("SZO")

#IFDEF TOP
	FwBeginCritical(cLock)
#ENDIF
	aTemplate := template()
	If !Empty(aTemplate) .And. Len(aTemplate) > 1
		SmArrTemplate("SZO", aTemplate, .T.)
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

aAdd(aRet,{'ZO_ENTIDAD','ZO_ORDEM','ZO_STATUS','ZO_OPMANUT','ZO_FCAMPO','ZO_UTAG','ZO_TPCAMPO','ZO_EXPRESS','ZO_MSAPPI','ZO_MSAPPA','ZO_MSUSRI','ZO_MSUSRA'})
aAdd(aRet,{"001","010","A","13","","</codigo>","2","xChave","","","",""})
aAdd(aRet,{"001","020","A","13","A1_NOME","</nome>","1","","","","",""})
aAdd(aRet,{"001","900","A","1","A1_IPDVATV","</ativo>","1","","","","",""})
aAdd(aRet,{"002","010","A","13","","</codigo>","2","xChave","","","",""})
aAdd(aRet,{"002","020","A","1","A1_NOME","</nome>","1","","","","",""})
aAdd(aRet,{"002","030","A","1","A1_TPCGC","</tipopessoa>","1","","","","",""})
aAdd(aRet,{"002","040","A","1","A1_CGC","</cnpjcpf>","1","","","","",""})
aAdd(aRet,{"002","050","A","1","A1_INSCR","</inscricaoestadual>","1","","","","",""})
aAdd(aRet,{"002","070","A","1","A1_CEP","</cep>","1","","","","",""})
aAdd(aRet,{"002","080","A","1","","</endereco>","2","SmIPDVEndr(A1_END,1)","","","",""})
aAdd(aRet,{"002","090","A","1","","</numero>","2","SmIPDVEndr(A1_END,2)","","","",""})
aAdd(aRet,{"002","100","A","1","","</complemento>","2","SmIPDVEndr(A1_END,3)","","","",""})
aAdd(aRet,{"002","110","A","1","A1_BAIRRO","</bairro>","1","","","","",""})
aAdd(aRet,{"002","120","A","1","A1_EST","</uf>","1","","","","",""})
aAdd(aRet,{"002","130","A","1","A1_COD_MUN","</codigomunicipio>","1","","","","",""})
aAdd(aRet,{"002","140","A","1","A1_MUN","</municipio>","1","","","","",""})
aAdd(aRet,{"002","900","A","1","A1_IPDVATV","</ativo>","1","","","","",""})
aAdd(aRet,{"003","010","A","13","A1_PESSOA","</codigo>","1","","","","",""})
aAdd(aRet,{"003","020","A","1","A1_NOME","</nome>","1","","","","",""})
aAdd(aRet,{"003","030","A","1","A1_TPCGC","</tipopessoa>","1","","","","",""})
//aAdd(aRet,{"003","040","A","1","A1_CGC","</cnpjcpf>","1","","","","",""})
//Alterado em 10/03/2017
aAdd(aRet,{"003","040","A","1","A1_CGC","</cnpjcpf>","2","IIF(Empty(JustChars(A1_CGC,'1234567890')),'',A1_CGC)","","","",""})
aAdd(aRet,{"003","900","A","1","A1_IPDVATV","</ativo>","1","","","","",""})
aAdd(aRet,{"004","010","A","13","","<cabecalho_produto>","9","","","","",""})
aAdd(aRet,{"004","020","A","13","","</codigo>","2","xChave","","","",""})
aAdd(aRet,{"004","030","A","13","B1_DESCRI","</descricao>","1","","","","",""})
aAdd(aRet,{"004","050","A","1","B1_CODUM","</unidademedida>","1","","","","",""})
aAdd(aRet,{"004","060","A","1","B1_UPRC","</precoaquisicao>","1","","","","",""})
aAdd(aRet,{"004","070","A","1","","</situacaotributariaipi>","2","Posicione("+'"'+"SF4"+'"'+",1,SB1->B1_TS,"+'"'+"F4_CSTIPI"+'"'+")","","","",""})
aAdd(aRet,{"004","080","A","1","","</classificacaofiscal>","2","SB1->B1_ORIGEM + SF4->F4_SITTRIB","","","",""})
aAdd(aRet,{"004","090","A","1","B1_NCM","</codigoncm>","1","","","","",""})
aAdd(aRet,{"004","100","A","1","B1_IPI","</porcentagemipi>","1","","","","",""})
aAdd(aRet,{"004","110","A","1","B1_PICM","</porcentagemicms>","1","","","","",""})
aAdd(aRet,{"004","120","A","1","B1_IPDVATV","</ativo>","2","IIF(B1_IPDVATV == "+'"'+"1"+'"'+".And.B1_ATIVO=="+'"'+"1"+'"'+","+'"'+"1"+'"'+","+'"'+"2"+'"'+")","","","",""})
aAdd(aRet,{"004","121","A","13","","</cst>","2","POSICIONE("+'"'+"SF4"+'"'+",1,SB1->B1_TS,"+'"'+"F4_SITTRIB"+'"'+")","","","",""})
aAdd(aRet,{"004","122","A","13","","</cstpis>","2","POSICIONE("+'"'+"SF4"+'"'+",1,SB1->B1_TS,"+'"'+"F4_CSTPIS"+'"'+")","","","",""})
aAdd(aRet,{"004","123","A","13","","</cstcof>","2","POSICIONE("+'"'+"SF4"+'"'+",1,SB1->B1_TS,"+'"'+"F4_CSTCOF"+'"'+")","","","",""})
aAdd(aRet,{"004","124","A","13","","</cfop>","2","POSICIONE("+'"'+"SF4"+'"'+",1,SB1->B1_TS,"+'"'+"F4_CF"+'"'+")","","","",""})
aAdd(aRet,{"004","125","A","13","","</percpis>","2","SB1->B1_PPIS","","","",""})
aAdd(aRet,{"004","126","A","13","","</perccof>","2","SB1->B1_PCOFINS","","","",""})
aAdd(aRet,{"004","130","A","13","","</cabecalho_produto>","9","","","","",""})
aAdd(aRet,{"004","300","A","13","","<item_produto>","9","","","","",""})
aAdd(aRet,{"004","310","A","13","","</codigo>","2","xChave","","","",""})
aAdd(aRet,{"004","320","A","1","","</codigocor>","2",""+'"'+" "+'"'+"","","","",""})
aAdd(aRet,{"004","330","A","1","","</tamanho>","2",""+'"'+" "+'"'+"","","","",""})
aAdd(aRet,{"004","340","A","1","B1_CODBAR","</codbarras_fornecedor>","1","","","","",""})
aAdd(aRet,{"004","360","A","1","B1_CODPRF","</referencia>","1","","","","",""})
aAdd(aRet,{"004","370","A","1","","</estoque>","2","SB1->( Sm520Estq(B1_CODPROD, B1_LOCAL) )","","","",""})
aAdd(aRet,{"004","380","A","1","B1_PRV1","</precounitario>","1","","","","",""})
aAdd(aRet,{"004","385","A","1","B1_CODGRP","</codigogrupoprod>","1","","","","",""})
aAdd(aRet,{"004","390","A","13","","</item_produto>","9","","","","",""})
aAdd(aRet,{"006","010","A","13","","<cabecalho_tabelapreco>","9","Sm520TabPreco(xIPDVEntid, @aXDados)","","","",""})
aAdd(aRet,{"006","020","A","13","","</codigo>","2","xChave","","","",""})
aAdd(aRet,{"006","030","A","13","DA0_DESCRI","</descricao>","1","","","","",""})
aAdd(aRet,{"006","040","A","1","DA0_DATDE","</datainicio>","1","","","","",""})
aAdd(aRet,{"006","050","A","1","DA0_HORADE","</horainicio>","1","","","","",""})
aAdd(aRet,{"006","060","A","1","DA0_DATATE","</datafim>","1","","","","",""})
aAdd(aRet,{"006","070","A","1","DA0_HORATE","</horafim>","1","","","","",""})
aAdd(aRet,{"006","080","A","1","DA0_IPDVAT","</ativo>","1","","","","",""})
aAdd(aRet,{"006","090","A","1","","</cabecalho_tabelapreco>","9","","","","",""})
aAdd(aRet,{"006","100","A","1","","<itens_tabelapreco>","9","","","","",""})
aAdd(aRet,{"006","110","A","1","","<item_tabelapreco>","8","aXDados","","","",""})
aAdd(aRet,{"006","120","A","1","","</produto>","2","aXDados[xx][1]","","","",""})
aAdd(aRet,{"006","130","A","1","","</codigocor>","2",""+'"'+" "+'"'+"","","","",""})
aAdd(aRet,{"006","140","A","1","","</tamanho>","2",""+'"'+" "+'"'+"","","","",""})
aAdd(aRet,{"006","150","A","1","","</precounitario>","2","aXDados[xx][2]","","","",""})
aAdd(aRet,{"006","160","A","1","","</estado>","2","aXDados[xx][3]","","","",""})
aAdd(aRet,{"006","170","A","1","","</qtdemaxima>","2","aXDados[xx][4]","","","",""})
aAdd(aRet,{"006","180","A","1","","</item_tabelapreco>","8","","","","",""})
aAdd(aRet,{"006","190","A","1","","</itens_tabelapreco>","9","","","","",""})
aAdd(aRet,{"007","010","A","13","","<cabecalho_condpagto>","9","Sm520Cond(@aXDados)","","","",""})
aAdd(aRet,{"007","020","A","13","","</codigo>","2","xChave","","","",""})
aAdd(aRet,{"007","030","A","1","E6_DESCRI","</descricao>","1","","","","",""})
aAdd(aRet,{"007","040","A","1","E6_CARTAO","</cartao>","1","","","","",""})
aAdd(aRet,{"007","050","A","1","","</totalparcelas>","2","CValToChar(Len(aXDados))","","","",""})
aAdd(aRet,{"007","060","A","1","E6_IPDVATV","</ativo>","1","","","","",""})
aAdd(aRet,{"007","070","A","13","","</cabecalho_condpagto>","9","","","","",""})
aAdd(aRet,{"007","080","A","1","","<itens_condpagto>","9","","","","",""})
aAdd(aRet,{"007","090","A","1","","<item_condpagto>","8","aXDados","","","",""})
aAdd(aRet,{"007","100","A","1","","</parcela>","2","aXDados[xx][1]","","","",""})
aAdd(aRet,{"007","110","A","1","","</dias>","2","aXDados[xx][2]","","","",""})
aAdd(aRet,{"007","120","A","1","","</porcentvalor>","2","aXDados[xx][3]","","","",""})
aAdd(aRet,{"007","130","A","1","","</item_condpagto>","8","","","","",""})
aAdd(aRet,{"007","140","A","1","","</itens_condpagto>","9","","","","",""})
aAdd(aRet,{"012","010","A","13","","</chave>","2","xChave","","","",""})
aAdd(aRet,{"012","020","A","1","BM_CODGRP","</codigogrupoprod>","1","","","","",""})
aAdd(aRet,{"012","030","A","1","BM_DESCRI","</descricao>","1","","","","",""})

#IFDEF TOP
	nSelect := Select()

	cWhere := SmSubRegFil("SZO", xFilial("SZO"))
	cWhere += " and ("
	nLen := Len(aRet)
	For nI := 2 to nLen
		If lAux
			cWhere += " or "
		Else
			lAux := .T.
		EndIf
		cWhere += "(ZO_ENTIDAD = " + Any2DbStr(aRet[nI,1]) + " and ZO_ORDEM = " + Any2DbStr(aRet[nI,2]) + ")"
	Next nI
	
	cWhere += ")"
	
	SmSqlExec("SELECT * FROM SZO WHERE " + cWhere)
	While !Eof()
		nPos := aScan(aRet, {|a| a[1] == ZO_ENTIDAD .And. a[2] == ZO_ORDEM })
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
	
	DbSelectArea("SZO")
	DbSetOrder(1)
	DbGoTop()
	
	nLen := Len(aRet)
	For nI := 2 to nLen
		If DbSeek(xFilial("SZO") + aRet[nI,1] + aRet[nI,2])
			aAdd(aDelReg, aRet[nI,1] + aRet[nI,2])
		EndIf
	Next nI
	
	For nI := 1 to Len(aDelReg)
		nPos := aScan(aRet, {|a| a[1]+a[2] == aDelReg[nI] })
		If nPos > 0
			aDel(aRet, nPos)
			nLen--
			aSize(aRet, nLen)
		EndIf
	Next nI
	
	RestArea(aArea)
#ENDIF

Return aRet