#Include 'Protheus.ch'

Function SmCT5Template()
/*Local oLic := SmGetLicense()
Local aTemplate

If oLic:nProdId == 18 .And. SmCanTemplate("CT5")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("CT5", aTemplate)
	Endif
EndIf
*/


Return

Static Function template()
Local cRamo := SmRamoAtiv()
Local aRet  := {}

aAdd(aRet,{'CT5_LANPAD','CT5_SEQUEN','CT5_DESC','CT5_DC','CT5_DEBITO','CT5_CREDIT','CT5_MOEDAS','CT5_VLR01','CT5_VLR02','CT5_VLR03','CT5_VLR04','CT5_VLR05','CT5_HIST','CT5_CCD','CT5_CCC','CT5_ORIGEM'})
aAdd(aRet,{"001","001","LANCAMENTO DA NOTA FISCAL","2","","Pessoa","","{Valor Total}","","","","",""+'"'+"VALOR REF. A CUSTO DE MERCADORIA COMPRADA"+'"'+"","","",""})
aAdd(aRet,{"001","002","LANCAMENTO DE MERCADORIA","1","10405","","","{Cst. REAL}","","","","",""+'"'+"VALOR REF. COMPRA DE MERCADORIA"+'"'+"","","",""})
aAdd(aRet,{"001","003","ICMS A RECUPERAR","1","10201","","","{Vlr. ICMS}","","","","",""+'"'+"VALOR REF. A ICMS DA NF ENTRADA N "+'"'+" + {Documento}","","",""})
aAdd(aRet,{"001","004","IPI A RECUPERAR","1","10202","","","{Vlr. IPI}","","","","",""+'"'+"VALOR REF. A NF "+'"'+" + {Documento} + "+'"'+" DE "+'"'+" + {Pessoa}","","",""})
aAdd(aRet,{"002","001","LANCAMENTO DA NOTA FISCAL","1","10101","","","{Valor Total}","","","","",""+'"'+"VALOR REF. A NOTA FISCAL N "+'"'+" + {Documento} + "+'"'+" DE "+'"'+" + {Pessoa}","","",""})
aAdd(aRet,{"002","002","LANCAMENTO DA MERCADORIA","2","","10405","","{Cst. REAL}","","","","",""+'"'+"VALOR REF. A MERCADORIA ADQUIRIDA"+'"'+"","","",""})
aAdd(aRet,{"002","003","ICMS A RECOLHER","2","","20201","","{Vlr. ICMS}","","","","",""+'"'+"VALOR REF. A ICMS A RECOLHER"+'"'+"","","",""})
aAdd(aRet,{"002","004","IPI A RECOLHER","2","","20202","","{Vlr. IPI}","","","","",""+'"'+"VALOR REF A IPI A RECOLHER"+'"'+"","","",""})
aAdd(aRet,{"002","005","RECEITA DE VENDA","2","","40001","","{Valor Total}","","","","",""+'"'+"VALOR REF. A RECEITA DE VENDA"+'"'+"","","",""})
aAdd(aRet,{"002","006","CMV","1","32001001","","","{Cst. REAL}","","","","",""+'"'+"VALOR REF. A CUSTOP DE MERCADORIA VENDIDA"+'"'+"","","",""})
aAdd(aRet,{"002","007","IMPOSTOS A PAGAR","1","30221","","","{Vlr. IPI} + {Aliq.ICMS}","","","","",""+'"'+"VALOR REF. A IMPOSTOS A RECOLHER"+'"'+"","","",""})
aAdd(aRet,{"003","001","PROVISAO DE DESPESA","2","","PESSOA","","{Valor}","","","","",""+'"'+"VALOR REF. A PROVISAO DE TITULO N "+'"'+" + {Numero} + "+'"'+" DE "+'"'+" + {Nome}","","",""})
aAdd(aRet,{"003","002","PROVISAO DE DESPESA","1","30303","","","{Valor}","","","","",""+'"'+"VALOR REF. A PROVISAO DE DESPESA N "+'"'+" + {Numero} + "+'"'+" DE "+'"'+" + {Nome}","","",""})
aAdd(aRet,{"004","001","PROVISAO DE RECEITA","1","10002","","","{Valor}","","","","",""+'"'+"VALOR REF. A PROVISAO DE RECEITA N "+'"'+" + {Numero} + "+'"'+" DE "+'"'+" + {Nome}","","",""})
aAdd(aRet,{"004","002","PROVISAO DE RECEITA","2","","40001","","{Valor}","","","","",""+'"'+"VALOR REF. A PROVISAO DE RECEITA N "+'"'+" + {Numero} + "+'"'+" DE "+'"'+" + {Nome}","","",""})
aAdd(aRet,{"005","001","PAGAMENTO DE TITULO","1","20002","","","{Valor}","","","","",""+'"'+"BAIXA DE TITULO DE "+'"'+" + {Cod.Pessoa}","","",""})
aAdd(aRet,{"005","002","PAGAMENTO DE TITULO","2","","10002","","{Valor}","","","","",""+'"'+"PAGAMENTO DE TITULO N "+'"'+" + {Documento} + "+'"'+" DE "+'"'+" + {Cod.Pessoa}","","",""})
aAdd(aRet,{"006","001","RECEBIMENTO DE TITULOS","1","10002","","","{Valor}","","","","",""+'"'+"RECEBIMENTO DE TITULO DE "+'"'+" + {Cod.Pessoa}","","",""})
aAdd(aRet,{"006","002","RECEBIMENTO DE TITULOS","2","","10401","","{Valor}","","","","",""+'"'+"RECEBIMENTO DE TITULO DE "+'"'+" + {Cod.Pessoa}","","",""})

Return aRet
