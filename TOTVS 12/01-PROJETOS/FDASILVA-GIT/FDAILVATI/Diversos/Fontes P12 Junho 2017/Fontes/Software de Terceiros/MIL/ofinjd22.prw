// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º  09    º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "OFINJD22.CH"
#include "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ OFINJD22 ³ Autor ³ Thiago 							³ Data ³ 16/10/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Criacao do Processo de envio e retorno de dados da Nota fiscal de      ³±±
±±³			 ³ Entrada JD para atualização do Pedido de Compras. 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Auto Pecas                                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFINJD22(cNumNF,cSerNF, cForn, cLoja,aVetPed)
Local aParamBox := {}
Local aRet      := {}
Local i         := 0   
Local nQtdItem  := 0     
Local lAchou    := .t.  
Local lAchouPed := .f.  
Local cAliasSC7 := "SQLSC7"
Local cAliasSD1 := "SQLSD1"
Default cNumNF  := ""
Default cSerNF  := ""
Default aVetPed  := {}

if Empty(cNumNF)
	AADD(aParamBox,{1,STR0001,space(TamSX3("F1_DOC"  )[1]),"@!","","SF1PRE",".T.",80,.T.})
	AADD(aParamBox,{1,STR0002,space(TamSX3("F1_SERIE")[1]),"@!","",      "",".T.",30,.F.})
	aAdd(aParamBox,{1,STR0011,SPACE(tamsx3('A2_COD'  )[1]),"@!","",   "SA2",".T.",40,.T.})// Fornecedor
	aAdd(aParamBox,{1,STR0012,SPACE(tamsx3('A2_LOJA' )[1]),"@!","",      "",".T.",20,.T.})// Loja

	If !ParamBox(aParamBox,STR0010,@aRet,,,,,,,,.f.)
		Return(.f.)
	Endif
	cNumNF := aRet[1]
	cSerNF := aRet[2]
	cForn  := aRet[3]
	cLoja  := aRet[4]
Endif

cNumNF := PADR(cNumNF, TamSX3("F1_DOC"  )[1])
cSerNF := PADR(cSerNF, TamSX3("F1_SERIE")[1])
cForn  := PADR(cForn, TamSX3("A2_COD")[1])
cLoja  := PADR(cLoja, tamsx3("A2_LOJA")[1])

// Conecta no Web Service

oWS := WSJohnDeereJDPointNF():New()
If oWS:ERRO
	Return(.f.)
EndIf
oWS:SetDebug()
oWS:oWSInput:cinvSequenceNumber := AllTrim(strzero(val(cNumNF),6))
//oWS:oWSInput:cinvoiceSeriesNumber   := alltrim(cSerNF)
oWS:oWSInput:csoldByUnitCode := "2003"
oWS:oWSInput:caccountID := alltrim(GetNewPar("MV_MIL0005",""))
lProcessado:= .f.
MsgRun(STR0006,STR0007,{|| lProcessado := oWS:getAdvanceShipNotice() })
If !lProcessado
	oWS:ExibeErro()
	Return(.f.)                                                             
EndIf              

If oWS:oWSgetAdvanceShipNoticeReturn:creturnCode == "0"
	MsgInfo(STR0009 +oWS:oWSgetAdvanceShipNoticeReturn:cresponseMessage )
Else
	nQtdItem := oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem
	If Len(nQtdItem) == 0 //nota fiscal sem itens, provavelmente não existe a NF
		MsgStop(STR0019 + chr(13) + chr(10) + STR0020 + cNumNF + " - " + cSerNF,STR0018) // A nota fiscal não foi encontrada pelo Webservice da John Deere. Por favor, verifique!  // Número da nota fiscal e série:  // Atenção!
		Return(.f.)
	EndIf
	For i := 1 to Len(nQtdItem)
		cProduto := oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:cpartNumber
		cItePed  := substr(oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:cMoveOrderID,11,4)
		cQuant   := oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:cquantity
		cPedFab  := oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:corderID

		IF FM_SQL("SELECT COUNT(*) FROM "+RetSqlName( "SC7" )+" SC7 WHERE SC7.C7_FILIAL  = '" +xFilial("SC7")+"' AND SC7.C7_PEDFAB  = '"+cPedFab+"' AND SC7.C7_PRODUTO = '"+cProduto+"' AND SC7.C7_ITEPED  = '"+cItePed+"' AND SC7.D_E_L_E_T_ = ''") > 1
			lAchouPed := .t.
		Endif			   
		nQTot := FM_SQL("SELECT SUM(SC7.C7_QUANT-SC7.C7_QUJE) FROM "+RetSqlName( "SC7" )+" SC7 WHERE SC7.C7_FILIAL  = '" +xFilial("SC7")+"' AND SC7.C7_PEDFAB  = '"+cPedFab+"' AND SC7.C7_PRODUTO = '"+cProduto+"' AND SC7.C7_ITEPED  = '"+cItePed+"' AND SC7.D_E_L_E_T_ = ''")

		nQuantidade   := Val(oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:cquantity)
		if nQTot < nQuantidade
			if nQTot == 0 
				lAchou := .f.
			Else
				cProduto := oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:cpartNumber
				cItePed  := substr(oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:cMoveOrderID,11,4)
				cQuant   := oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:cquantity
				Alert(STR0013 /*"Não foi possível localizar Pedido com quantidade suficiente para baixar. Produto: "*/ + cProduto + STR0014 /*" Item do Pedido: "*/ + cItePed + STR0015/*" Quantidade: "*/ + cQuant)
				lAchou := .f.
			Endif
		Endif		                       
		if lAchou
			cQuery := "  SELECT SC7.R_E_C_N_O_ SC7RECNO , SC7.C7_NUM , SC7.C7_ITEM , SC7.C7_PRODUTO, SC7.C7_PEDFAB, SC7.C7_ITEPED ,SC7.C7_QUANT , SC7.C7_QUJE , SC7.C7_QTDACLA "
			cQuery += "  FROM "
			cQuery += RetSqlName( "SC7" ) + " SC7 " 
			cQuery += "  WHERE " 
			cQuery += "  SC7.C7_FILIAL  = '" + xFilial("SC7") + "' AND "
			cQuery += "  SC7.C7_PEDFAB  = '" + cPedFab        + "' AND "
			cQuery += "  SC7.C7_PRODUTO = '" + cProduto       + "' AND "
			cQuery += "  SC7.C7_ITEPED  = '" + cItePed        + "' AND "           
			cQuery += "  SC7.C7_QUJE+SC7.C7_QTDACLA < SC7.C7_QUANT AND " 
			if !lAchouPed
				cQuery += " (SC7.C7_QUANT-SC7.C7_QUJE-SC7.C7_QTDACLA) >= " + cQuant + " AND "
			Endif
			cQuery += " SC7.C7_RESIDUO <> 'S' AND SC7.C7_ENCER <> 'E' AND "
			cQuery += "  SC7.D_E_L_E_T_ = ' ' "
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasSC7, .T., .T. )
			nBaixa := 0 
			While !( cAliasSC7 )->( Eof() ) 

				nPosPed := aScan(aVetPed,{|x| x[7] == ( cAliasSC7 )->SC7RECNO } )
				if nPosPed > 0 
					dbSelectArea(cAliasSC7)
					( cAliasSC7 )->(dbSkip())
				Endif		
				
				if lAchouPed
					if (( cAliasSC7 )->C7_QUANT-( cAliasSC7 )->C7_QUJE-( cAliasSC7 )->C7_QTDACLA) <= nQuantidade
						nQuant := (( cAliasSC7 )->C7_QUANT-( cAliasSC7 )->C7_QUJE-( cAliasSC7 )->C7_QTDACLA)
						nQuantidade -= (( cAliasSC7 )->C7_QUANT-( cAliasSC7 )->C7_QUJE-( cAliasSC7 )->C7_QTDACLA)
					Else            
						if nQuantidade == 0 
							lAchou := .f.
						Else
							nQuant := Val(oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:cquantity)
							nQuantidade := 0 
						Endif	
					Endif
				Else
					nQuant := Val(oWS:oWSgetAdvanceShipNoticeReturn:oWSinvoice:oWSinvoiceitem[i]:cquantity)
				Endif
				If FunName() $ "U_IMPXML.COMXCOL"
					if lAchou
						aAdd(aVetPed,{( cAliasSC7 )->C7_PEDFAB,;
						( cAliasSC7 )->C7_PRODUTO,;
						( cAliasSC7 )->C7_ITEPED,;
						( cAliasSC7 )->C7_NUM,;
						( cAliasSC7 )->C7_ITEM,;
						Alltrim(Str(nQuant)),( cAliasSC7 )->SC7RECNO, "naousado" })
					Endif
				EndIf
				dbSelectArea(cAliasSC7)
				( cAliasSC7 )->(dbSkip())
			Enddo	
			(cAliasSC7)->(dbCloseArea())   
		Endif     
		lAchou := .t.
    Next

Endif	

Return(.t.)
