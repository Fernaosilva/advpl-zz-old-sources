#Include 'Protheus.ch'

/*/{Protheus.doc} SmSZNTemplate
Programa que executa template da tabela SZT - Template de exportação de registros - Integração PDV.

@author paulo.barbosa
@since 30/11/2016
@version 1.0
/*/
Function SmSZNTemplate()
Local oLic := SmGetLicense()
Local aTemplate

If oLic:nProdId == 18
	If SmCanTemplate("SZN")
		aTemplate := template()
		If !Empty(aTemplate)
			SmArrTemplate("SZN", aTemplate)
		Endif
	EndIf
EndIf


Return .T.

Static Function template()
Local aRet       := {}

aAdd(aRet,{'ZN_ORDEM','ZN_CODIGO','ZN_VERSAO','ZN_STATUS','ZN_TABELA','ZN_CLASSE','ZN_TAG','ZN_INDICE','ZN_INDEXP','ZN_UBUSCA','ZN_UCONDIC'})
aAdd(aRet,{"010","001","A","A","SA1","Vendedores","</vendedor>",1,13,"xFilial("+'"'+"SA1"+'"'+")+"+'"'+"1        NS"+'"'+"","SA1->( (A1_IPDV == "+'"'+"1"+'"'+") .And. Empty(A1_MSEXP) .And. (A1_CLIENTE == "+'"'+"N"+'"'+") .And. (A1_VEND == "+'"'+"S"+'"'+") )"})
aAdd(aRet,{"020","001","B","A","SA1","Vendedores","</vendedor>",1,13,"xFilial("+'"'+"SA1"+'"'+")+"+'"'+"1        SS"+'"'+"","SA1->( (A1_IPDV == "+'"'+"1"+'"'+") .And. Empty(A1_MSEXP) .And. (A1_CLIENTE == "+'"'+"S"+'"'+") .And. (A1_VEND == "+'"'+"S"+'"'+") )"})
aAdd(aRet,{"030","002","A","A","SA1","Clientes","</cliente>",1,13,"xFilial("+'"'+"SA1"+'"'+")+"+'"'+"1        SN"+'"'+"","SA1->( (A1_IPDV == "+'"'+"1"+'"'+") .And. Empty(A1_MSEXP) .And. (A1_CLIENTE == "+'"'+"S"+'"'+") .And. (A1_VEND == "+'"'+"N"+'"'+") )"})
aAdd(aRet,{"040","003","A","I","SA1","Fornecedores","</fornecedor>",1,13,"xFilial("+'"'+"SA1"+'"'+")+"+'"'+"1        NN"+'"'+"","SA1->( (A1_IPDV == "+'"'+"1"+'"'+") .And. Empty(A1_MSEXP) .And. (A1_CLIENTE == "+'"'+"N"+'"'+") .And. (A1_VEND == "+'"'+"N"+'"'+") .And. (A1_FORNEC == "+'"'+"S"+'"'+") )"})
aAdd(aRet,{"050","004","A","A","SB1","Produtos","</produto>",1,9,"xFilial("+'"'+"SB1"+'"'+")+"+'"'+"1        "+'"'+"","SB1->( (B1_IPDV == "+'"'+"1"+'"'+") .And. Empty(B1_MSEXP) )"})
aAdd(aRet,{"060","006","A","A","DA0","Tabela de Preco","</tabelapreco>",1,0,"","DA0->( (DA0_IPDV == "+'"'+"1"+'"'+") .And. Empty(DA0_MSEXP) )"})
aAdd(aRet,{"070","007","A","A","SE6","Condicao de Venda","</condicaovenda>",1,0,"","SE6->( (E6_IPDV == "+'"'+"1"+'"'+") .And. Empty(E6_MSEXP) )"})
aAdd(aRet,{"080","008","A","I","SB2","Estoque","</estoque>",1,0,"","SB2->( (B2_IPDV == "+'"'+"1"+'"'+") .And. Empty(B2_MSEXP) )"})
aAdd(aRet,{"090","012","A","A","SBM","Grupo de Produto","</grupodeproduto>",1,0,"","SBM->( (BM_IPDV == "+'"'+"1"+'"'+") .And. Empty(BM_MSEXP) )"})

Return aRet