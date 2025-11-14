#INCLUDE "SMXLOT.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "SDIC.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmIncLote บAutor  ณRafael Almeida    บ Data ณ  03/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณInclusao de regitros na tabela de controle de lote.         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpA1 = Array com dados do lote                          บฑฑ
ฑฑณ                      1 - Filial,                                      ณฑฑ
ฑฑณ                      2 - Codigo do Produto,                           ณฑฑ
ฑฑณ                      3 - Tipo de Rastreabilidade,(F=FIFO,L=LOTE)      ณฑฑ
ฑฑณ                      4 - Data da movimenta็ใo,                        ณฑฑ
ฑฑณ                      5 - Data de Validade,                            ณฑฑ
ฑฑณ                      6 - Tipo de movimento(E=Entrada,S=Saida,         ณฑฑ
ฑฑณ												P=Produ็ใo,I=Inventแrio)  ณฑฑ
ฑฑณ												M=Movimentacao interna)   ณฑฑ
ฑฑณ                      7 - Quantidade,                                  ณฑฑ
ฑฑณ                      8 - Unidade de medida,                           ณฑฑ  
ฑฑณ                      9 - Numero do documento,                         ณฑฑ 
ฑฑณ                     10 - Serie,                                       ณฑฑ
ฑฑณ                     11 - Pessoa,                                      ณฑฑ
ฑฑณ                     12 - Lote(N๚mero do lote ou controle FIFO)        ณฑฑ
ฑฑณ                     13 - Local                                        ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           

Function SMIncLote(aDadosLote)

Local aAreaOld := GetArea()
Local nXi := 1

Default aDadosLote := {}

If Len(aDadosLote) == 13 .And. !(SmUseLote(aDadosLote[2]) $ "N/E")

	Select("SBY")
	If Empty(aDadosLote[1])
		aDadosLote[1] := xFilial("SBY")
	EndIf

	Begin Transaction 
		dbSelectArea("SBY")
		dbSetOrder(1)
		RecLock("SBY",.T.)
		For nXi := 1 TO FCount()
			FieldPut(nXi,aDadosLote[nXi])
		Next nXi   
		
		SBY->(MsUnlock())
	End Transaction	

EndIf
	
RestArea(aAreaOld)

Return Nil                                                                   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmUseLot บAutor  ณRafael Almeida    บ Data ณ  03/02/09      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณIdentifica se o produto usa controle de lote ou FIFO.       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณExpC1 = Codigo do produto                                   ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณRetorno   ณExpc1 = Tipo do controle                                    ณฑฑ
ฑฑณ          ณ        N = Nao controla                         			  ณฑฑ
ฑฑณ          ณ        L = Lote                              			  ณฑฑ
ฑฑณ          ณ        F = FIFO                              			  ณฑฑ
ฑฑณ          ณ        E = Produto nใo existe                   			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
                                                                   
Function SmUseLote(cProduto, lPosicao)

Local aAreaOld := GetArea()
Local aAreaSB1 := SB1->(GetArea())
Local cTipUso := "E"

Default lPosicao := .F.
Default cProduto := ""

dbSelectArea("SB1")
dbSetOrder(1)
SMSeek(xFilial("SB1")+cProduto)   
If SB1->(!Eof())   
	cTipUso := SB1->B1_RASTRO
EndIf                      

If lPosicao
	RestArea(aAreaSB1)
EndIf
RestArea(aAreaOld)

Return(cTipUso)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmExcLot บAutor  ณRafael Almeida    บ Data ณ  03/02/09      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExclui um registro na tabela de rastreabilidade.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpA1 = Array com dados do lote                          บฑฑ
ฑฑณ                      1 - Filial,                                      ณฑฑ
ฑฑณ                      2 - Numero do documento,                         ณฑฑ
ฑฑณ                      3 - Serie,                                       ณฑฑ
ฑฑณ                      4 - Pessoa,                                      ณฑฑ
ฑฑณ                      5 - Produto,                                     ณฑฑ
ฑฑณ                      6 - Armazem,                                     ณฑฑ
ฑฑณ                      7 - Lote,                                        ณฑฑ
ฑฑณ                      8 - Tipo de movimento(E=Entrada,S=Saida,         ณฑฑ
ฑฑณ												P=Produ็ใo,I=Inventแrio)  ณฑฑ
ฑฑณ												M=Movimentacao interna)   ณฑฑ
ฑฑณRetorno   ณExpL1 = .T.(Registro excluํdo)                              ณฑฑ
ฑฑณ          ณ        .F.(Registro nใo excluํdo)                          ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
Function SmExcLot(aDadosLote)

Local aAreaOld := GetArea()
Local lRetorno := .F.

Default aDadosLote := {}

If Len(aDadosLote) == 8 .And. !(SmUseLote(aDadosLote[5]) $ "N/E")
	If Empty(aDadosLote[1])
		aDadosLote[1] := xFilial("SBY")
	EndIf

    dbSelectArea("SBY")
    dbSetOrder(1)
    SMSeek(aDadosLote[1]+aDadosLote[2]+aDadosLote[3]+aDadosLote[4]+aDadosLote[5]+aDadosLote[6]+aDadosLote[7]+aDadosLote[8])    
    If SBY->(!Eof())   
		Begin Transaction 
			RecLock("SBY",.F.)
			SBY->(dbDelete())		
			SBY->(MsUnlock())
			lRetorno := .T.
		End Transaction	
	EndIf
	
EndIf

RestArea(aAreaOld)

Return (lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmDataLot บAutor  ณRafael Almeida    บ Data ณ  03/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna data de validade do lote.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpA1 = Array com dados do lote                          บฑฑ
ฑฑณ                      1 - Filial,                                      ณฑฑ
ฑฑณ                      2 - Produto,                                     ณฑฑ
ฑฑณ                      3 - Lote,                                        ณฑฑ
ฑฑณ              ExpN1 = Op็ใo 1- Retorna data de validade                ณฑฑ
ฑฑณ                            2- Retorna data de fabrica็ใo              ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณRetorno   ณExpD1 = Data de validade ou fabrica็ใo do lote              ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
                                                                   
Function SmDataLot(aDadosLote,nOpc)

Local aAreaOld := GetArea()
Local dRetorno := StoD("")

Default aDadosLote	:= {}          
Default nOpc 		:= 1

If !(SmUseLote(aDadosLote[2]) $ "N/E")
	If Empty(aDadosLote[1])
		aDadosLote[1] := xFilial("SB2")
	EndIf
	
	dbSelectArea("SB2")
	dbSetOrder(2)
	//Condi็ใo criada para manter compatibilidade caso aDadosLote tenha apenas 3 posi็๕es
	If len(aDadosLote) > 3
		SMSeek(aDadosLote[1]+aDadosLote[2]+aDadosLote[3]+aDadosLote[4])
	Else
		SMSeek(aDadosLote[1]+aDadosLote[2]+aDadosLote[3])
	EndIf
	If SB2->(!Eof())
		If nOpc == 1      
			dRetorno := SB2->B2_DTVALID
		Else                           
			dRetorno := SB2->B2_DTFABRI
		EndIf
			
	EndIf
EndIf
	                        
RestArea(aAreaOld)

Return(dRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmVldDtLot บAutor  ณRafael Almeida    บ Data ณ  03/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna data de validade do lote.                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpA1 = Array com dados do lote                          บฑฑ
ฑฑณ                      1 - Filial,                                      ณฑฑ
ฑฑณ                      2 - Produto,                                     ณฑฑ
ฑฑณ                      3 - Armazem,                                     ณฑฑ
ฑฑณ                      4 - Lote,                                        ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณRetorno   ณExpD1 = Data de validade do lote                            ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
                                                                   
Function SmVldDtLot(cAlias,oGetDados,cLocal,nCount, oHM, cMsgComp, lRest, lm3m120, aInfo)

Local aAreaOld 		:= GetArea() 	

Local cCmpProd 		:= ""
Local cProduto 		:= ""
Local cLote			:= "" 
Local cTes			:= ""  
Local cAliasVal 	:= "SD2"
Local nQtd			:= 0
Local nQtdAcum 		:= 0//Quantidade acumulada nas linhas do getdados para um mesmo produto local e lote.

Local dValidade 	:= StoD("")
Local dValidSb2 	:= StoD("")
Local dFabrica		:= StoD("")
Local dFabriSb2 	:= StoD("")
Local dEntrega  	:= StoD("")


Local lUseLote		:= .F.
Local nXi := 1
Local lVLotPed  	:= GetMV("MV_VLOTPED") == "S"


Default cAlias 		:= ""
Default oGetDados 	:= Nil
Default cLocal 	 	:= ""
Default cMsgComp 	:= ""
Default nCount  	:= 0
Default lRest 		:= .F.
Default lm3m120	:= .F.
Default aInfo		:= {}

If lVLotPed
	cAliasVal += "|SC6"
EndIf

If Type("oGetDados:nAT") == "N" .And. nCount == 0
	nCount := oGetDados:nAT
EndIf
If ValType(oGetDados) == "U"
	Default oHM     := MemHashMap():New(cAlias)
Else
	Default oHM     := HeaderHashMap():New(oGetDados:aHeader, oGetDados:aCols[nCount])
EndIf

cCmpProd 	:= IIF(cAlias != "SB7", "CODPROD", "COD")
cProduto	:= oHM:Get(cCmpProd)
cLote 		:= oHM:Get("LOTE")
dValidade	:= oHM:Get("DTVALID")
dFabrica	:= oHM:Get("DTFABRI")
If !IsInCallStack("SM3M120") //cLocal ้ uma variแvel private passada pela rotina de inventแrio.
	cLocal		:= oHM:Get("LOCAL")
EndIf
nQtd		:= oHM:Get("QUANT")
cTes		:= oHM:Get("TES")
dValidSb2	:= SmDataLot({"",cProduto,cLote,cLocal})
dFabriSb2	:= SmDataLot({"",cProduto,cLote,cLocal},2)
 
Do Case
Case cAlias == "SD4"	
	dEntrega	:= POSICIONE("SC2",1,M->D4_OP,"C2_DATPRF")
Case cAlias == "SC2"	
	dEntrega	:= M->C2_DATPRF
EndCase

lUseLote := SmUseLote(cProduto) $ "L/F"

If !lUseLote .And. (!Empty(dValidade) .Or. !Empty(cLote) .Or. !Empty(dFabrica)) 
	Help(2,STR0001,cMsgComp+STR0002,STR0003) //"CTRL_LOTE"###"Este produto nใo possue controle de lote ou FIFO."###"A data de fabrica็ใo, data de validade e c๓digo do lote devem ser preenchido."
	RestArea(aAreaOld)
	Return .F.
EndIf

If lUseLote .And. (Empty(dValidade) .Or. Empty(cLote) .Or. Empty(dFabrica)) .And. !(cAlias $ "SC6")
	Help(2,STR0001,cMsgComp+STR0004,STR0005) //"VALIDADE"###"Este produto possue controle de lote ou FIFO."###"A data de movimenta็ใo ou vencimento e n๚mero do lote deve ser preenchido."
	RestArea(aAreaOld)
	Return .F.

EndIf

If lUseLote .And. !Empty(dValidSb2) .And. dValidSb2 <> dValidade                   
	Help(2,STR0001,cMsgComp+STR0006,STR0007+cLote+STR0008+DtoC(dValidSb2)) //"VALIDADE"###"A data de validade incorreta para este lote."###"Lote: "###" Validade: "
	RestArea(aAreaOld)
	Return .F.
	
EndIF         

If cAlias $ "SC2/SD4"
	If lUseLote .And.!Empty(dFabrica) .And. dFabrica > dEntrega
		Help(2,"FABRICA", cMsgComp+STR0033, STR0034)
		RestArea(aAreaOld)
		Return .F.
	EndIf
ElseIf lUseLote .And.!Empty(dFabrica) .And. dFabrica > dDataBase
	Help(2,"FABRICA", cMsgComp+STR0035, STR0036)
	RestArea(aAreaOld)
	Return .F.
    
EndIf

If lUseLote .And. !Empty(dFabriSb2) .And. dFabriSb2 <> dFabrica
	Help(2,"FABRICACAO", cMsgComp+STR0037, STR0038+cLote+STR0039+DtoC(dFabriSb2))
	RestArea(aAreaOld)
	Return .F.
	
EndIF                        

If lUseLote .And. dFabrica == dValidade
	Help(2,"DATA LOTE", cMsgComp+STR0040, STR0041)
	RestArea(aAreaOld)
	Return .F.
	
EndIF
                        
If lUseLote .And.!Empty(dFabrica) .And. dFabrica >= dValidade            
	Help(2,"FABRICA", cMsgComp+STR0042, STR0043)
	RestArea(aAreaOld)
	Return .F.
	
EndIf

If cAlias $ "SC6/SD2" .And. lUseLote 
	nSldLotEst	:= SmSldLot(xFilial("SB2"),cProduto,cLocal,cLote)
EndIf

If !(cAlias $ "SD3/SC2/SD4/SB9/SB7/SZ4") .And. lUseLote

	If ValType(oGetDados) != "U"
		For nXi := 1 To Len(oGetDados:aCols)  
			oHM:aValues := oGetDados:aCols[nXi]
	
			If oHM:Get(cCmpProd) == cProduto .And. oHM:Get("LOTE") == cLote ;
			 	.And. !oHM:IsDeleted()
			 	//
				If	oHM:Get("DTVALID") <> dValidade
					Help(2,STR0001, cMsgComp+STR0006,STR0009+DTOC(oHM:Get("DTVALID"))) //"VALIDADE"###"A data de validade incorreta para este lote."###"Corrija a data de validade."
					RestArea(aAreaOld)
			   		Return .F.
				EndIf      	   
	
				If oHM:Get("DTFABRI") <> dFabrica
					Help(2,"FABRICACAO", cMsgComp+STR0044, STR0045+DTOC(oHM:Get("DTFABRI"))) 
					RestArea(aAreaOld)
			   		Return .F.
				EndIf   		
	
				If cAlias $ cAliasVal .And. oHM:Get("LOCAL") == cLocal
					nQtdAcum += oHM:Get("QUANT") 
					If nQtdAcum > nSldLotEst
						Help(2, cMsgComp+STR0010, STR0011,; //"QUANTIDADE"###"A quantidade acumulada para este produto,armazem e lote ้ maior que a quantidade disponํvel em estoque."
						STR0012) //"Corrija a quantidade do produto."
						RestArea(aAreaOld)
				   		Return .F.
					EndIf
				EndIf
			EndIf
		Next
	EndIf
	nQtdAcum := 0
	
	dbSelectArea("SF4")
	dbSetOrder(1)
	SMSeek(xFilial("SF4")+cTes)
	If SF4->(!Eof()) .And. SF4->F4_ESTOQUE == "2"
		Help(2, cMsgComp+STR0013, STR0014, STR0015) //"TES_LOTE"###"O produto escolhido possue controle de lote. Deve ser usada uma TES com controle de estoque."###"Altere a TES ou escolha outro produto!."
		RestArea(aAreaOld)
		Return .F.
	EndIf
EndIf   

If !lRest
	If dValidade <= dDatabase .And. lUseLote
		If !lm3m120
			If !MsgYesNo(cMsgComp+STR0016+Chr(13)+Chr(10)+; //"A data de validade deste lote ้ menor ou igual a data de hoje."
						STR0017) //"Deseja continuar?"
				RestArea(aAreaOld)
		   		Return .F.
			EndIf
		Else
			AADD(aInfo, Alltrim(cProduto))
		EndIf
	EndIf
EndIf
	
RestArea(aAreaOld)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmExcLote บAutor  ณRafael Almeida    บ Data ณ  03/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณExclusao de regitros na tabela de controle de lote.         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpA1 = Array com dados do lote                          บฑฑ
ฑฑณ                      1 - Filial,                                      ณฑฑ
ฑฑณ                      2 - Numero do documento                          ณฑฑ
ฑฑณ                      3 - Serie                                        ณฑฑ
ฑฑณ                      4 - Pessoa                                       ณฑฑ
ฑฑณ                      5 - Produto                                      ณฑฑ
ฑฑณ                      6 - Local                                        ณฑฑ
ฑฑณ                      7 - Lote                                         ณฑฑ
ฑฑณ                      8 - Tipo de movimento(E=Entrada,S=Saida,P=Produ็ใo)
ฑฑณ                                                                       ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
Function SmExcLote(aDadosLote)   

Local aAreaOld := GetArea()

Default aDadosLote := {}            


If Len(aDadosLote) == 8 .And. !(SmUseLote(aDadosLote[5]) $ "N/E")

	Select("SBY")
	If Empty(aDadosLote[1])
		aDadosLote[1] := xFilial("SBY")
	EndIf

	
	dbSelectArea("SBY")
	dbSetOrder(1)       
	SMSeek(aDadosLote[1]+aDadosLote[2]+aDadosLote[3]+aDadosLote[4]+aDadosLote[5]+aDadosLote[6]+aDadosLote[7]+aDadosLote[8])
	If SBY->(!Eof())
		RecLock("SBY",.F.)
		SBY->(dbDelete())
		SBY->(MsUnlock())
	EndIf
EndIf

RestArea(aAreaOld)

Return Nil

/*/{Protheus.doc} SmOldLote
	
	Retorna o lote e a data mais antiga de um produto.
	Se o parโmetro nNeceMin for informado trarแ o lote mais antigo que atenda a necessidade discriminada
	
@author thiago.santos
@since 16/08/2013
@version 1.0
		
@param aDadosLote, array, Array com dados do produto (filial, c๓digo), se filial estiver em branco, assume a atual
@param aLotUse, array, Array com informa็ใo de lotes em uso por outros pedidos
@param cArmazem, character, C๓digo do armaz้m. Se informado, serใo considerados apenas registros do armaz้m especํfico
@param nNeceMin, num้rico, quantidade necessaria para produ็ใo. S๓ trarแ o lote mais antigo que atenda a essa necessidade
@param cLote, character, Lote, caso queira-se filtrar por ele

@return array, Array com as informa็๕es de produto retornadas.
				1 - Codigo do lote.
				2 - Armazem.
				3 - Data de validade do lote.
				4 - Data de fabrica็ใo do lote.
/*/
Function SmOldLote(aDadosLote, aLotUse, cArmazem, nNeceMin, cLote, lLoadCQ)
Local aAreaOld   := GetArea()
Local aLoteOld   := {Space(Len(SB2->B2_LOTE)),Space(Len(SB2->B2_LOCAL)),StoD(""),StoD(""),0}
Local nSaldo     := 0
Local nI         := 0
Local lVLotPed   := GetMV("MV_VLOTPED") == "S"
Local cTipoSaldo := GETMV("MV_PVSALDO", .F., "1") //"Utiliza saldo em estoque no pedido de venda (1=Saldo Atual, 2=Saldo Atual - Empenho)"
Local oModel

Default aLotUse := {}
Default aDadosLote := {} 
Default cArmazem := ""
Default nNeceMin := 0
Default cLote    := ""
Default lLoadCQ  := .T.

If Len(aDadosLote) == 2 .And. !(SmUseLote(aDadosLote[2]) $ "N/E")
	If Empty(aDadosLote[1])
		aDadosLote[1] := xFilial("SB2")
	EndIf
	
	dbSelectArea("SB2")
	dbSetOrder(3)
	SMSeek(aDadosLote[1]+aDadosLote[2])
	While SB2->(!Eof()) .And. xFilial("SB2") == aDadosLote[1] .And. SB2->B2_CODPROD == aDadosLote[2]
		If (Empty(cArmazem) .Or. cArmazem == SB2->B2_LOCAL) ;
			.And. (Empty(cLote) .Or. cLote == SB2->B2_LOTE) ;
			.And. (lLoadCQ .Or. SB2->B2_LOCAL != "CQ")
			//
			If lVLotPed 
				nSaldo := SMSaldoSB2()
				
				If Len(aLotUse) > 0
		
					For nI := 1 to Len(aLotUse)
						If 	aLotUse[nI][1] == SB2->B2_CODPROD .And.;
							aLotUse[nI][2] == SB2->B2_LOCAL .And.;
							aLotUse[nI][3] == SB2->B2_LOTE .And.;
							aLotUse[nI][4] == SB2->B2_DTFABRI .And.;
							aLotUse[nI][5] == SB2->B2_DTVALID
	
							nSaldo -= aLotUse[nI][6] // Quantidade utilizada
						EndIf
					Next nI
				EndIf
			Else
				oModel := FWModelActive()
				If cTipoSaldo == "1" .Or. Empty(oModel) .Or. oModel:GetID() != "SM4M010"
					nSaldo := SB2->B2_QATU
				ElseIf cTipoSaldo == "2" .Or. cTipoSaldo == "3"
					nSaldo := SB2->(B2_QATU - B2_SALOPS - B2_SALPV)
				EndIf
			EndIf
					
			If !Empty(SB2->B2_DTVALID) .And. nSaldo > 0 .And. nSaldo >=  nNeceMin
				aLoteOld := {SB2->B2_LOTE,SB2->B2_LOCAL,SB2->B2_DTVALID,SB2->B2_DTFABRI, nSaldo}
				Exit
			EndIf
		EndIf
		SB2->(dbSkip())
	EndDo
EndIf
	                        
RestArea(aAreaOld)

Return(aLoteOld)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmInfLote บAutor  ณRafael Almeida    บ Data ณ  06/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInforma que existe um lote mais antigo do que o lote        บฑฑ
ฑฑบ          ณescolhido.                                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpA1 = Array com dados do lote                          บฑฑ
ฑฑณ                      1 - Filial.                                      ณฑฑ
ฑฑณ                      2 - Produto.                                     ณฑฑ
ฑฑณ                      3 - Lote.                                        ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณRetorno   ณ   ExpL1 = Caso escolha continuar .T. senao .F.          	  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
                                                                   
Function SmInfLote(aDadosLote)                                               

Local aLoteOld := {}

Local cFilLot := ""
Local cProduto:= ""    
Local cLoteAtu:= ""

Local lRetorno := .T.


Default aDadosLote := {}

If !Empty(aDadosLote)
	cFilLot 	:= aDadosLote[1]
	cProduto	:= aDadosLote[2]
	cLoteAtu	:= AllTrim(aDadosLote[3])
	aLoteOld	:= SmOldLote({cFilLot,cProduto})
	
	If  cLoteAtu <> AllTrim(aLoteOld[1])
		lRetorno := MsgYesNo(STR0018+AllTrim(aLoteOld[1])+STR0008+DtoC(aLoteOld[2])+Chr(13)+Chr(10)+; //"Existe um lote mais antigo para este produto! Lote: "###" Validade: "
							 STR0017) //"Deseja continuar?"
	EndIf
	
EndIf


Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmTrigLote บAutor  ณRafael Almeida    บ Data ณ  06/02/09    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para preencher atrav้s de gatilho os campo referentesบฑฑ
ฑฑบ          ณao lote.                                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpC1 = Alias da tabela                                  บฑฑ
ฑฑณ              ExpC2 = Tipo do retorno                                  ณฑฑ
ฑฑณ                      "LOCAL" - Retorna o armazem do lote.             ณฑฑ
ฑฑณ                      "LOTE" - Retorna o lote mais antigo do produto.  ณฑฑ
ฑฑณ                      "VALIDADE" - Retorna o lote mais antigo do produto.
ฑฑณ                      "QTD" - Retorna a quantidade atual  do lote.     ณฑฑ
ฑฑณ                      "FABRICA" - Retorna a data de fabrica็ใo do lote.ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณRetorno   ณ   ExpX1 = Conteudo para preencher o campo.            	  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                 
Function SMTrigLote(cAlias,cTipRet, cCodProd, cLocal, cLote, lLoadCQ)

Local aAreaOld   := GetArea()
Local aProduto   := {}
Local cCmpValid  := ""
Local cCmpFabri  := ""
Local nSldSb2    := 0
Local aLotUse    := {}
Local lVLotPed   := GetMV("MV_VLOTPED") == "S"
Local cTipoSaldo := GETMV("MV_PVSALDO", .F., "1") //"Utiliza saldo em estoque no pedido de venda (1=Saldo Atual, 2=Saldo Atual - Empenho)"

Default cAlias  := ""      
Default cTipRet := ""
Default cLote   := ""
Default lLoadCQ := !(cAlias $ "SD2|SC6") .Or. IIF(cAlias == "SD2", M->F2_TIPO, M->C5_TIPO) == "2"

If !Empty(cAlias) .And. !Empty(cTipRet)
	If ValType(cCodProd) == "U"
		cCodProd  := M->(&(FPrefix(cAlias)+"_CODPROD"))
	EndIf

	cCmpLocal := "M->"+FPrefix(cAlias)+"_LOCAL"
	If ValType(cLocal) == "U"
		cLocal    := &(cCmpLocal)
	EndIf

	If lVLotPed .And. !(cAlias $ "SD3") .and. !Empty(SmModelActive())
		aLotUse   := LotPedUse(cCodProd, cAlias)
	EndIf

	If SmUseLote(cCodProd) $ "L/F"
		IF Upper(cTipRet) == "LOCAL"
			//Se estiver pedindo o local, deixar o Sistema escolher o local a partir do estoque 
			aProduto := SmOldLote({"",cCodProd}, aLotUse,,, cLote, lLoadCQ)
		Else
			If Upper(cTipRet) == "QTD" .And. Empty(cLote)
				cLote := M->(&(FPrefix(cAlias)+"_LOTE"))
			EndIf
			//Se estiver pedindo outro campo, usar o local jแ informado.
			aProduto := SmOldLote({"",cCodProd}, aLotUse, cLocal,, cLote, lLoadCQ)
		EndIf
	    
		Do Case
			Case cTipRet == "LOTE"
				RestArea(aAreaOld)
				Return aProduto[1]
				
			Case cTipRet == "LOCAL"
				RestArea(aAreaOld)
				Return Iif(Empty(aProduto[2]),SB1->B1_LOCAL,aProduto[2])
				
			Case cTipRet == "VALIDADE"
				RestArea(aAreaOld)
				Return aProduto[3]      
			Case cTipRet == "QTD"      
				If Empty(cLocal)
					dbSelectArea("SB1")
					dbSetOrder(1)
					SMSeek(xFilial("SB1")+cCodProd)
					cLocal := Iif(AllTrim(SB1->B1_LOCAL)=="CQ","",SB1->B1_LOCAL)
					&cCmpLocal := cLocal                                                                                            
				EndIf
				dbSelectArea("SB2")                       
				dbSetOrder(1)
				SMSeek(xFilial("SB2")+cCodProd+aProduto[2]+aProduto[1])
				RestArea(aAreaOld)
				Return aProduto[5]    
			Case cTipRet == "FABRICA"
				RestArea(aAreaOld)
				Return aProduto[4]
			Case cTipRet == "*"
				If Empty(aProduto[2])
					aProduto[2] := SB1->B1_LOCAL
				EndIf
				Return aProduto
		EndCase   
	Else
	    Do Case
			Case Upper(cTipRet) == "LOCAL"
				dbSelectArea("SB1")
				dbSetOrder(1)
				SMSeek(xFilial("SB1")+cCodProd)
				RestArea(aAreaOld)
				Return Iif(AllTrim(SB1->B1_LOCAL)=="CQ","",SB1->B1_LOCAL)
				
			Case Upper(cTipRet) == "LOTE"
		        RestArea(aAreaOld)
				Return ("")
					
			Case Upper(cTipRet) == "VALIDADE"
				RestArea(aAreaOld)
				Return Stod("")
				
			Case Upper(cTipRet) == "QTD"   
				If Empty(cLocal)
					dbSelectArea("SB1")
					dbSetOrder(1)
					SMSeek(xFilial("SB1")+cCodProd)
					cLocal := Iif(AllTrim(SB1->B1_LOCAL)=="CQ","",SB1->B1_LOCAL)
					&cCmpLocal := cLocal
				EndIf

				dbSelectArea("SB2")
				dbSetOrder(1)
				SMSeek(xFilial("SB2")+cCodProd+cLocal)
				RestArea(aAreaOld)
				If cTipoSaldo == "1"
					Return SB2->B2_QATU
				ElseIf cTipoSaldo == "2" .Or. cTipoSaldo == "3"
					Return SB2->(B2_QATU - B2_SALOPS - B2_SALPV)
				EndIf
				
			Case Upper(cTipRet) == "FABRICA"
				RestArea(aAreaOld)
				Return Stod("")
			Case cTipRet == "*"
				dbSelectArea("SB1")
				dbSetOrder(1)
				SMSeek(xFilial("SB1") + cCodProd)
				cLocal := Iif(AllTrim(B1_LOCAL) == "CQ", "", B1_LOCAL)
				aAdd(aProduto, "")
				aAdd(aProduto, cLocal)
				aAdd(aProduto, Stod(""))
				aAdd(aProduto, Stod(""))
				dbSelectArea("SB2")
				dbSetOrder(1)
				SMSeek(xFilial("SB2") + cCodProd + cLocal)
				If cTipoSaldo == "1"
					aAdd(aProduto, B2_QATU)
				ElseIf cTipoSaldo == "2" .Or. cTipoSaldo == "3"
					aAdd(aProduto, B2_QATU - B2_SALOPS - B2_SALPV)
				EndIf
				RestArea(aAreaOld)
				Return aProduto
		End Case
		         
	

	EndIf
	
EndIf

RestArea(aAreaOld)
Return Nil    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmMovLote บAutor  ณRafael Almeida    บ Data ณ  10/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInforma se existe uma movimenta็ใo no Saldos em estoque     บฑฑ
ฑฑบ          ณpara um produto.                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpC1 = Produto.                                         บฑฑ
ฑฑณ          ณ   ExpL1 = Mostra mensagem.                      			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณRetorno   ณ   ExpL1 = .T. ou .F.                                 	  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
Function SmMovLote(cProduto,lMsg)
Local lRet       := .T.
Local aAreaOld
Default cProduto := ""    
Default lMsg	 := .T.    

If SmGlobalPar("XZ_LOTE") == "2" .And. M->B1_RASTRO == "L" //Se nใo houver controle de lote mas se o usuแrio tentar setar rastro
	SmHelp(2, STR0019, STR0046, STR0047)
	lRet := .F.
ElseIf Empty(cProduto)
	SmHelp(2, STR0019, STR0020, STR0021) //"MOVSB2"###"Erro na fun็ใo SMMOVLOTE."###"Produto nใo informado."
	lRet := .F.
Else
	aAreaOld:= GetArea()
	dbSelectArea("SB2")
	dbSetOrder(1)
	SMSeek(xFilial("SB2")+cProduto)
	While SB2->(!Eof()) .And. SB2->B2_CODPROD == cProduto 
		If SB2->B2_QATU <> 0
			If lMSg .Or. GetRemoteType() == -1
				Help(2,STR0019,STR0022,STR0023) //"MOVSB2"###"Este produto possue movimenta็ใo no Saldos em Estoque."###"Para utilizar este produto no controle de lote os Saldos em Estoque do mesmo devem ser igual a zero."
			EndIf
			lRet := .F.
			Exit     
		EndIf
		
		SB2->(dbSkip())
	EndDo
	RestArea(aAreaOld)
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmLoteNeg บAutor  ณRafael Almeida    บ Data ณ  12/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInforma se existe saldo em estoque para um determinado lote.บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpC1 = Produto.                                         บฑฑ
ฑฑณ          ณ   ExpC2 = Local.                              			  ณฑฑ
ฑฑณ          ณ   ExpC3 = Lote.                              			  ณฑฑ
ฑฑณ          ณ   ExpC4 = Quantidade.                           			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณRetorno   ณ   ExpL1 = .T. ou .F.                                 	  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			     ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
Function SmLoteNeg(cProduto,cLocal,cLote,nQtd)

Local aAreaOld := GetArea()
Local nQtdEstq := 0
Default cProduto	:= ""
Default cLocal		:= ""
Default cLote		:= CriaVar("SB2","B2_LOTE")
Default nQtd		:= 0


If !SmUseLote(cProduto) $ "L/F"
	RestArea(aAreaOld)
	Return .T.
EndIf

If Empty(cProduto) .Or. Empty(cLocal) .Or. Empty(nQtd) .Or.;
	ValType(cProduto) <> "C"  .Or. ValType(cLocal) <> "C"  .Or. ValType(cLote) <> "C"  .Or. ValType(nQtd) <> "N"  
	
	Help(2,STR0024,STR0025,STR0026) //"LOTENEG"###"Erro na fun็ใo SMLOTENEG."###"Erro ao informar os parametros. Entre em contato com o suporte."
	RestArea(aAreaOld)
	Return .F.
	
EndIf            

nQtdEstq := SmSldLot(xFilial("SB2"),cProduto,cLocal,cLote)
If nQtdEstq < nQtd
	Help(2,STR0024,STR0027,STR0028+Str(nQtdEstq)+Chr(10)+Chr(13)+; //"LOTENEG"###"Saldo em estoque menor que o saldo solicitado."###"Saldo em estoque: "
		STR0029+Str(nQtd)) //"Quantidade solicitada: "
	RestArea(aAreaOld)
	Return .F.           
	
EndIf

RestArea(aAreaOld)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmBrwLote บAutor  ณRafael Almeida    บ Data ณ  12/02/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณApresenta uma janela para o usuแrio escolher o lote.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpC1 = Produto.                                         บฑฑ
ฑฑณ          ณ   ExpC2 = Local.                              			  ณฑฑ
ฑฑณ          ณ   ExpC3 = Lote.                              			  ณฑฑ
ฑฑณ          ณ   ExpC4 = Alias.                             			  ณฑฑ
ฑฑณ          ณ   ExpA4 = Array que deve ser passado por referencia e serแ ณฑฑ
ณฑฑ                      prenchido com os dados do lote.       			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณRetorno   ณ   ExpL1 = .T.                                         	  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑณ          ณ                                              			  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
Function SmBrwLote(cProduto,cLocal,cLote,cAlias,aDadosLote)

Local aAreaOld	:= GetArea()               
Local aHeader	:= {}
Local aCols		:= {}
Local nXi		:= 0
Local nQtdCol	:= 0  
Local nPosLote	:= 0
Local nPosLocal	:= 0
Local nPosDtVal	:= 0
Local nPosDtFbr	:= 0
Local nPosQATU  := 0
Local oModel    := FwModelActive()
Local oView    	:= FwViewActive()
Local lRet      := .T.
Local lSaldo    := GetMV("MV_PVSALDO") == "2".Or. GetMV("MV_PVSALDO") == "3"
Local lVLotPed  := GetMV("MV_VLOTPED") == "S"
Local lCQ
Local nQtd
Local lOk       := .F.
Local cTes			:= ""
Local lMVLotDays		:= GetMV("MV_DATALOT") == "1"

Private aSize    	:= {}
Private aInfo    	:= {}
Private aObjects 	:= {}
Private aPosObj  	:= {}  
Private oGetDados
Private oDlg
Private aLote 	:= {"","",0,"",StoD(""),StoD(""),.F.}

Default cProduto 	:= ""         
Default cLocal	 	:= ""                  
Default cLote	 	:= CriaVar("SB2","B2_LOTE")
Default cAlias	 	:= ""       
Default aDadosLote	:= {}

If Empty(cLote) .AND. (SmUseLote(cProduto) $ "L/F")   
	
	If ( Valtype(oView) == "O" .AND. oView:lActivate	) .OR. ;
			(Valtype(oView) == "U" .AND. (IsInCallStack("M080CQ") .OR.;
				 IsInCallStack("M080DArmOrig")) .AND. cAlias == "SD3")
		aSize    	:= MsAdvSize()
		aInfo    	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
		aObjects 	:= {}
		aPosObj  	:= {}  
	
		If lMVLotDays
			If !EMPTY(cAlias) .AND. ValType(oModel) == "O" .AND. Len(oModel:AmodelStruct[1]) == 4 .AND.;
					!EMPTY(cProduto) .AND. EMPTY(aDadosLote)
				If cAlias == "SC6" .AND. oModel:AModelStruct[1][2] == "SC5MASTER"
					cTes := Alltrim(POSICIONE("SF4", 1, oModel:GetValue("SC6DETAIL","C6_TES"), "F4_ESTOQUE")) 
				ElseIf cAlias == "SD2" .AND. oModel:AModelStruct[1][2] == "SF2MASTER"
					cTes := Alltrim(POSICIONE("SF4", 1, oModel:GetValue("SD2DETAIL","D2_TES"), "F4_ESTOQUE"))
				ElseIf cAlias == "SD1" .AND. ValType(oModel) == "O" .And. oModel:AModelStruct[1][2] == "SF1MASTER"
					cTes := Alltrim(POSICIONE("SF4", 1, oModel:GetValue("SD1DETAIL","D1_TES"), "F4_ESTOQUE"))
				EndIf
			EndIf
			If cTes != "2"
				lMVLotDays := !lMVLotDays
			EndIf
		EndIf
		
		AADD(aObjects,{100,050,.T.,.F.,.F.})
		AADD(aObjects,{100,100,.T.,.T.,.F.})
		
		aPosObj:=MsObjSize(aInfo,aObjects)   
		
		aHeader := CriaAhead2("SB2","B2_CODPROD/B2_LOCAL/B2_LOTE/B2_DTFABRI/B2_DTVALID/B2_QATU",)  
		
		nPosLote	:= aScan(aHeader,{|x|Alltrim(x[2])=="B2_LOTE"})
		nPosLocal	:= aScan(aHeader,{|x|Alltrim(x[2])=="B2_LOCAL"})
		nPosDtVal	:= aScan(aHeader,{|x|Alltrim(x[2])=="B2_DTVALID"})
		nPosDtFbr	:= aScan(aHeader,{|x|Alltrim(x[2])=="B2_DTFABRI"})
		nPosQATU	:= aScan(aHeader,{|x|Alltrim(x[2])=="B2_QATU"})
		
		aCols	:= {}//MontaAcLot()
		
		nQtdCol := Len(aHeader)
		
		dbSelectArea("SB2")
		dbSetOrder(1)
		SMSeek(xFilial("SB2")+cProduto+cLocal)
		If SB2->(Eof())
			RestArea(aAreaOld)	
			If cAlias $ "SD3"
				Return (aLote) 
			Else
				Return .T.
			EndIf
		EndIf
		While SB2->(!Eof()) .And. SB2->B2_CODPROD == cProduto .And. (cLocal == "" .Or. SB2->B2_LOCAL == cLocal)
			If SB2->B2_QATU > 0 .OR. lMVLotDays
				lCQ := !(cAlias $ "SD2|SC6")
			    lCQ := lCQ .Or. IIF(cAlias == "SD2", oModel:GetValue("SF2MASTER", "F2_TIPO") == "2", .F.)
			    lCQ := lCQ .Or. IIF(cAlias == "SC5", oModel:GetValue("SC5MASTER", "C5_TIPO") == "2", .F.)
			    If lCQ .Or. SB2->B2_LOCAL != "CQ"
					AAdd(aCols,Array(nQtdCol+1))       
					aCols[Len(aCols)][nQtdCol+1] := .F.
					For nXi := 1 To nQtdCol  
						If  (lSaldo .Or. FunName() == "SM4M030") .And. lVLotPed
							lRet :=	aHeader[nXi][2] == "B2_QATU"
					    Else
					    	lRet := .F.
					    EndIf
						aCols[Len(aCols)][nXi] :=IIF(lRet, ;
								SMTrigLote(cAlias, "QTD", cProduto, SB2->B2_LOCAL, SB2->B2_LOTE, lCQ), &("SB2->"+aHeader[nXi][2]))
					Next
				EndIf
			EndIf
		
			SB2->(dbSkip())
		EndDo      
		
		If Empty(aCols)
			aadd(aCols,aLote)
		EndIf  
		
		Define MsDialog oDlg Title STR0030 From 9,0 To 28,80 Of oMainWnd //"Saldo por Lote"
		
			oGetDados  := MsGetDados():New(32,1,133,315,aHeader,2,,,'AllWaysTrue()','AllWaysTrue()',,,,,Len(aCols),,,,)                                            
			
			oGetDados:aCols := aCols
			oGetDados:Refresh()
		                                       
		Activate MsDialog oDlg On Init ( EnchoiceBar(oDlg,{|| lOk := (SmLoadLote(@aLote) .And. !Empty(aLote[4]) .And. (If(cAlias $ "SC6",SmSaldPvEm(,aLote[nPosLocal],,aLote[nPosQATU]),.T.)))},{||oDlg:End()}),;
										AlignObject(oDlg,{oGetDados:oBrowse},1))
		
		RestArea(aAreaOld)    
		
		If !Empty(aLote[4]) .And. lOk
		
			Do Case          
				Case cAlias $ "SD3"
					Return (aLote) 
				Case cAlias $ "SD1"
					If ValType(oModel) == "O" .And. oModel:GetID() == "SM2M040"
						oModel:LoadValue("SD1DETAIL", "D1_LOCAL", 	aLote[nPosLocal])
						oModel:LoadValue("SD1DETAIL", "D1_LOTE", 	aLote[nPosLote])
						oModel:LoadValue("SD1DETAIL", "D1_DTVALID", aLote[nPosDtVal])
						oModel:LoadValue("SD1DETAIL", "D1_DTFABRI", aLote[nPosDtFbr])
					Else
						M->D1_LOTE := aLote[nPosLote]
					EndIf
					aAdd(aDadosLote,{aLote[nPosLote],aLote[nPosLocal],aLote[nPosDtVal],aLote[nPosDtFbr]})//Lote,Local,Validade,Fabrica็ใo
				Case cAlias $ "SD2"       
					oModel:LoadValue("SD2DETAIL", "D2_LOCAL", 	aLote[nPosLocal])
					oModel:LoadValue("SD2DETAIL", "D2_LOTE", 	aLote[nPosLote])
					oModel:LoadValue("SD2DETAIL", "D2_DTVALID", aLote[nPosDtVal])
					oModel:LoadValue("SD2DETAIL", "D2_DTFABRI", aLote[nPosDtFbr])
					oModel:LoadValue("SD2DETAIL", "D2_QATU", 	aLote[nPosQATU])
		
					aAdd(aDadosLote,{aLote[nPosLote],aLote[nPosLocal],aLote[nPosDtVal],aLote[nPosDtFbr]})//Lote,Local,Validade,Fabrica็ใo
				Case cAlias $ "SC6"       
					oModel:LoadValue("SC6DETAIL", "C6_LOCAL", 	aLote[nPosLocal])
					oModel:LoadValue("SC6DETAIL", "C6_LOTE", 	aLote[nPosLote])
					oModel:LoadValue("SC6DETAIL", "C6_DTVALID", aLote[nPosDtVal])
					oModel:LoadValue("SC6DETAIL", "C6_DTFABRI", aLote[nPosDtFbr])
					oModel:LoadValue("SC6DETAIL", "C6_QATU", 	SMTrigLote("SC6","QTD",	oModel:GetValue("SC6DETAIL", "C6_CODPROD"), aLote[nPosLocal], aLote[nPosLote]))
					oModel:LoadValue("SC6DETAIL", "C6_QATU2",	oModel:GetValue("SC6DETAIL", "C6_QATU"))
		
					aAdd(aDadosLote,{aLote[nPosLote],aLote[nPosLocal],aLote[nPosDtVal],aLote[nPosDtFbr]})//Lote,Local,Validade,Fabrica็ใo
				Case cAlias $ "SD4"       
					M->D4_LOTE := aLote[nPosLote]     
					aAdd(aDadosLote,{aLote[nPosLote],aLote[nPosLocal],aLote[nPosDtVal],aLote[nPosDtFbr]})//Lote,Local,Validade,Fabrica็ใo
				Case cAlias $ "AB8"       
					oModel:LoadValue("AB8GRID", "AB8_LOCAL", 	aLote[nPosLocal])
					oModel:LoadValue("AB8GRID", "AB8_LOTE", 	aLote[nPosLote])
					oModel:LoadValue("AB8GRID", "AB8_DVALID", aLote[nPosDtVal])
					oModel:LoadValue("AB8GRID", "AB8_DFABRI", aLote[nPosDtFbr])
		
					aAdd(aDadosLote,{aLote[nPosLote],aLote[nPosLocal],aLote[nPosDtVal],aLote[nPosDtFbr]})//Lote,Local,Validade,Fabrica็ใo
				OtherWise
					aAdd(aDadosLote,{aLote[nPosLote],aLote[nPosLocal],aLote[nPosDtVal],aLote[nPosDtFbr]})//Lote,Local,Validade,Fabrica็ใo
			EndCase
		EndIf           
		If cAlias == "SD3"         
			Return (aLote) 
		EndIf
	
	EndIf	
EndIf

RestArea(aAreaOld)
	
Return lRet

Function SmLoadLote(aLote)

Default aLote 	:= {"","",0,"",StoD(""),.F.}

If !Empty(oGetDados:nAT) //.And. ValType(oGetDados:aCols[oGetDados:nAT]) <> Nil
	aLote := oGetDados:aCols[oGetDados:nAT]    
EndIf

oDlg:End()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmSldLot  บAutor  ณ                    บ Data ณ  12/02/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInforma o saldo/custo e quantidades do estoque de um produtoบฑฑ
ฑฑบ          ณarmazem e local                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑณParametrosณ   ExpC1 = Filial.                                          บฑฑ
ฑฑณ          ณ   ExpC2 = Produto.                              			  ณฑฑ
ฑฑณ          ณ   ExpC3 = Armazem.                              			  ณฑฑ
ฑฑณ          ณ   ExpC4 = Lote.                                            ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณ   ExpL1 = nSaldo                                           ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
                               
Function SmSldLot(cFilAtu,cProduto,cLocal,cLote,nCM1,lReserv)
Local cLoop    := ""
Local aAreaSB2	:= SB2->( GetArea() )
Local aAreaSB1	:= SB1->( GetArea() )
Local nSldAtu	:= 0
Local nTipo    := 0
Local lRastro  := .F.
Local nItens   := 0
Local cChave   := ""
/* nTipo == 1 sem lote e com local
	nTipo == 2 sem local e sem lote
	nTipo == 3 com lote e com local
*/

Default cFilAtu      := xFilial("SB2")
Default cProduto     := ""
Default cLocal 		:= ""
Default cLote        := CriaVar("SB2","B2_LOTE")
Default nCM1         := 0
Default lReserv      := .F.
SB1->( DbSetOrder(1) )
If SB1->( SMSeek(xFilial("SB1")+cProduto) )
	lRastro := SB1->B1_RASTRO == "L"
EndIf

If Empty(cLote)
	cChave := cFilAtu+cProduto+cLocal
	nTipo  := 1
	cLoop  := SB2->( B2_FILIAL + B2_CODPROD + B2_LOCAL )
EndIf
If Empty(cLocal)
	nTipo  := 2
	cChave := cFilAtu+cProduto
	cLoop  := SB2->( B2_FILIAL + B2_CODPROD)
EndIf

If Empty(cChave)
	cChave := cFilAtu+cProduto+cLocal+cLote
	nTipo  := 3
	cLoop  := SB2->( B2_FILIAL + B2_CODPROD + B2_LOCAL + B2_LOTE )
EndIf
SB2->( dbSetOrder(1) )
SB2->( SMSeek(cChave) )

If nTipo == 1
	cLoop  := SB2->( B2_FILIAL + B2_CODPROD + B2_LOCAL )
ElseIf nTipo == 2
	cLoop  := SB2->( B2_FILIAL + B2_CODPROD)
ElseIf nTipo == 3
	cLoop  := SB2->( B2_FILIAL + B2_CODPROD + B2_LOCAL + B2_LOTE )
EndIf

Do While SB2->(!Eof()) .And. cChave == cLoop

	If lRastro .And. Empty(SB2->B2_LOTE)//se o produto controla rastro, ignoro registros que nao possuem lote
		SB2->( DbSkip() )

		If nTipo == 1
			cLoop := SB2->( B2_FILIAL + B2_CODPROD + B2_LOCAL )
		ElseIf nTipo == 2
			cLoop := SB2->( B2_FILIAL + B2_CODPROD )
		ElseIf nTipo == 3
			cLoop := SB2->( B2_FILIAL + B2_CODPROD + B2_LOCAL + B2_LOTE )
		EndIf

		Loop
	EndIf

	nItens++
	If nTipo == 3 .OR. EMPTY(SB2->B2_LOTE)
		If !lReserv //parametro que indica se deve trazer quantidade em estoque considerando a quantidade em reserva ou nao
			nSldAtu += SB2->B2_QATU
		Else
			nSldAtu += SMSaldoSB2()
		EndIf
	EndIf
	nCM1    += SB2->B2_CM1
	SB2->( DbSkip() )

	If !lRastro//se o produto nใo controla rastro, saio do loop
		Exit       
	EndIf
	
	If nTipo == 1
		cLoop := SB2->( B2_FILIAL + B2_CODPROD + B2_LOCAL )
	ElseIf nTipo == 2
		cLoop := SB2->( B2_FILIAL + B2_CODPROD )
	ElseIf nTipo == 3
		cLoop := SB2->( B2_FILIAL + B2_CODPROD + B2_LOCAL + B2_LOTE )
	EndIf

EndDo
nCM1 := nCM1 / nItens

RestArea(aAreaSB2)
RestArea(aAreaSB1)

Return nSldAtu

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLotPedUse บAutor  ณWILSON JORGE TEDOKONบ Data ณ  28/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe outros itens com o mesmo produto e       บฑฑ
ฑฑบ          ณretorna um array com o produto, local, lote, data de        บฑฑ
ฑฑบ          ณfabricacao, data de validade e quantidade                   บฑฑ
ฑฑณParametrosณ   ExpC1 = Codigo do produto                                บฑฑ
ฑฑณ          ณ   ExpC2 = Alias                                 			  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณRetorno   ณ   ExpL1 = Array com produto e lotes                        ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                           
Static Function LotPedUse(cProduto, cAlias)
Local nI         := 0
Local cCmpProd   := ""
Local cCmpLocal  := ""
Local cCmpLote   := ""
Local cCmpVld	 := ""
Local cCmpFbr    := ""
Local cCmpQtd    := ""
Local aRet       := {}
Local oModel     := FwModelActive()
Local cModel
Local oView

If oModel:GetID() == "SM4M010"
	cModel := "SC6DETAIL"
	
ElseIf oModel:GetID() == "SMOS"
	cModel := "AB8GRID"
Else                                            
	cModel := "SD2DETAIL"
EndIf
oModelDet := oModel:GetModel(cModel)
IF Type("N") == "U"
	oView := FwViewActive()
	N := oModel:GetModel(cModel):GetLine()
EndIf
oGetDados         := GetDadosFirst():New()
oGetDados:aCols   := oModelDet:aCols
oGetDados:aHeader := oModelDet:aHeader	

If cAlias == "SD2"
	cCmpProd	:= "D2_CODPROD"
	cCmpLocal	:= "D2_LOCAL"
	cCmpLote	:= "D2_LOTE"
	cCmpFbr		:= "D2_DTFABRI"    
	cCmpVld		:= "D2_DTVALID"    
	cCmpQtd		:= "D2_QUANT"	
ElseIf cAlias == "SC6"
	cCmpProd 	:= "C6_CODPROD"
	cCmpLocal	:= "C6_LOCAL"
	cCmpLote	:= "C6_LOTE"
	cCmpFbr		:= "C6_DTFABRI"    
	cCmpVld		:= "C6_DTVALID"
	cCmpQtd		:= "C6_QUANT"	
ElseIf cAlias == "AB8"
	cCmpProd 	:= "AB8_CODPRO"
	cCmpLocal	:= "AB8_LOCAL"
	cCmpLote	:= "AB8_LOTE"
	cCmpFbr	:= "AB8_DFABRI"    
	cCmpVld	:= "AB8_DVALID"
	cCmpQtd	:= "AB8_QUANT"	
EndIf

For nI := 1 To Len(oGetDados:aCols)  
	// Verifica se existe o mesmo produto em outras linhas do item.
	If 	GdFieldGet(cCmpProd,nI,,oGetDados:aHeader,oGetDados:aCols) == cProduto .And.;
		!(oGetDados:aCols[nI][Len(oGetDados:aHeader)+1]) .And.;
		N <> nI

		aAdd(aRet, {	GdFieldGet(cCmpProd,nI,,oGetDados:aHeader,oGetDados:aCols),;	// Produto
						GdFieldGet(cCmpLocal,nI,,oGetDados:aHeader,oGetDados:aCols),;	// Local
						GdFieldGet(cCmpLote,nI,,oGetDados:aHeader,oGetDados:aCols),;	// Lote
						GdFieldGet(cCmpFbr,nI,,oGetDados:aHeader,oGetDados:aCols),;		// Fabricacao
						GdFieldGet(cCmpVld,nI,,oGetDados:aHeader,oGetDados:aCols),;		// Validade
						GdFieldGet(cCmpQtd,nI,,oGetDados:aHeader,oGetDados:aCols);		// Quantidade
						})						
	EndIf
Next nI

Return aRet


	
/*/{Protheus.doc} VldLocLote

Valida o lote para o produto

@author thiago.santos
@since 15/08/2013
@version 1.0
		
@param cCodProd, character, C๓digo do produto
@param cLote, character, C๓digo do lote

@return Logic, Verdadeiro se ้ vแlido, falso senใo

/*/
Function VldLote(cCodProd, cLote)
Local lRet := Empty(cCodProd)

If !lRet
	If Posicione("SB1", 1, cCodProd, "B1_RASTRO") == "L" ;
		.And. Empty(cLote)
		//
		Help(2,STR0001,STR0031,STR0032) //"Lote nใo informado!"#"Acesse A็๕es Relacionadas \ Lote e escolha o Lote do produto"
	Else
		lRet := .T.
	EndIf
EndIf


Return lRet
	