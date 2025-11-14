/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPLPCL03  บ Autor ณ Pricila Premici    บ Data ณ  25/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Execblock acionado a partir do campo L2_BICO, para preen-  บฑฑ
ฑฑบ          ณ chimento de campos do SL2 automaticamente.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function TPLPCL03()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local nPosPRODUTO := 0
Local nPosDESCRI  := 0
Local nPosLOCAL   := 0
Local nPosUM      := 0
Local nPosTES     := 0
Local nPosTABELA  := 0
Local nPosBICO    := 0
Local cCodigo     := M->LR_PRODUTO
//Local cTabela    := ""
Private cString   := "LEI"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao a Autorizacao de Uso de Template                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CHKTEMPLATE("PCL")

If Upper(FunName()) <> "LOJA701" // Quando utilizado Venda Balcao
	nPosPRODUTO := aScan(aHeader,{|x| UPPER(AllTrim(x[2]))=="L2_PRODUTO" })
	nPosDESCRI  := aScan(aHeader,{|x| UPPER(AllTrim(x[2]))=="L2_DESCRI" })
	nPosLOCAL   := aScan(aHeader,{|x| UPPER(AllTrim(x[2]))=="L2_LOCAL" })
	nPosUM      := aScan(aHeader,{|x| UPPER(AllTrim(x[2]))=="L2_UM" })
	nPosTES     := aScan(aHeader,{|x| UPPER(AllTrim(x[2]))=="L2_TES" })
	
	M->L1_BICO := M->L2_BICO
	
	aCols[n,nPosPRODUTO] := Posicione("LEI",1,xFilial("LEI")+M->L2_BICO,"LEI->LEI_PROD")
	aCols[n,nPosDESCRI]  := Posicione("LEI",1,xFilial("LEI")+M->L2_BICO,"LEI->LEI_DESCPR")
	aCols[n,nPosUM]      := Posicione("SB1",1,xFilial("SB1")+aCols[n,nPosPRODUTO],"B1_UM")
	aCols[n,nPosTES]     := Posicione("SB1",1,xFilial("SB1")+aCols[n,nPosPRODUTO],"B1_TS")
	nTabela := VAL(LEI->LEI_TABELA)
	
	// Armazena o conteudo das acols em variaveis
	M->L2_PRODUTO := aCols[n,nPosPRODUTO]
	M->L2_DESCRI  := aCols[n,nPosDESCRI]
	M->L2_UM      := aCols[n,nPosUM]
	M->L2_TES     := aCols[n,nPosTES]
	
	// Executa os gatilhos
	If ExistTrigger("L2_PRODUTO")
		RunTrigger(2,N,,"L2_PRODUTO")
	Endif
	If ExistTrigger("L2_DESCRI")
		RunTrigger(2,N,,"L2_DESCRI")
	Endif
	If ExistTrigger("L2_UM")
		RunTrigger(2,N,,"L2_UM")
	Endif
	If ExistTrigger("L2_TES")
		RunTrigger(2,N,,"L2_TES")
	Endif
	
	// Armazena o conteudo da acols de local padrใo
	aCols[n,nPosLOCAL]   := Posicione("LEI",1,xFilial("LEI")+M->L2_BICO,"LEI->LEI_TANQUE")
	M->L2_LOCAL := aCols[n,nPosLOCAL]
	
	If ExistTrigger("L2_LOCAL")
		RunTrigger(2,N,,"L2_LOCAL")
	Endif
	
	Return(M->L2_BICO)
	
Else // Quando utilizado Venda Assistida
	
    DbSelectArea("LEI")
    DBSetOrder(2)
    If DbSeek(xFilial("LEI")+ cCodigo)     	
		nPosPRODUTO := aScan(aHeader   ,{|x| UPPER(AllTrim(x[2]))=="LR_PRODUTO" })
		nPosDESCRI  := aScan(aHeader   ,{|x| UPPER(AllTrim(x[2]))=="LR_DESCRI"  })
		nPosUM      := aScan(aHeader   ,{|x| UPPER(AllTrim(x[2]))=="LR_UM"      })
		nPosBICO    := aScan(aHeader   ,{|x| UPPER(AllTrim(x[2]))=="LR_BICO"    })
		
		M->LQ_BICO  := aCols[n,nPosBICO]
		
		aCols[n,nPosPRODUTO]  := Posicione("LEI",1,xFilial("LEI")+aCols[n,nPosBICO],"LEI->LEI_PROD")
		aCols[n,nPosDESCRI]   := Posicione("LEI",1,xFilial("LEI")+aCols[n,nPosBICO],"LEI->LEI_DESCPR")
		aCols[n,nPosUM]       := Posicione("SB1",1,xFilial("SB1")+aCols[n,nPosPRODUTO],"B1_UM")
	Else
		nPosBICO    := aScan(aHeader   ,{|x| UPPER(AllTrim(x[2]))=="LR_BICO"    })
		aCols[n,nPosBICO]	:= ""
		M->LR_BICO 			:= ""
	EndIf
	Lj7Prod( .T. )
	Return(M->LR_BICO)	 	
Endif
