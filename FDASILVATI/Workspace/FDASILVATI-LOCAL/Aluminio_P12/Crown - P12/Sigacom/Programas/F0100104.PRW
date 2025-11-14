#INCLUDE 'Protheus.ch'
#INCLUDE 'TOPConn.ch'
#INCLUDE "FWMVCDEF.CH"         
#INCLUDE "FWCOMMAND.CH"         
#INCLUDE "FILEIO.CH"

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo : SIGACOM
// Fonte  : F0100104
// Param  : NIL
// Return : cProduto
// Ponto Entrada :
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 11/05/15 | eduardo.hubsch    | Ponto de entrada para amarracao do produto x| 365934
//          | TOTVS             | fornecedor                                  | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
USER Function F0100104()
	Local aArea		:= GetArea()
	Local lGrv		:= .F.	
	Local cProduto	:= ""
	Local cQuery	:= ""
	Local aCampos	:= {}
	Local cCodigo	:= PARAMIXB[1]
	Local cLoja		:= PARAMIXB[2]
	Local cProdXML	:= PARAMIXB[3]
	Local oDetItem	:= PARAMIXB[4]
	Local cAlias	:= PARAMIXB[5]
	Local cPed		:= ""
	Local cItem		:= ""

	ConOut("","[F0100104] - " + Time()  +  " - INICIANDO ROTINA DE AMARRACAO","")

	If ValType(XmlChildEx(oDetItem:_Prod,"_XPED")) == "O"
		cPed 	:= oDetItem:_Prod:_xPed:text
		If Len(cPed) > TamSx3("DT_PEDIDO")[1]
			cPed := RIGHT(cPed,TamSx3("DT_PEDIDO")[1])
		Else
			cPed := PADR(cPed,TamSx3("DT_PEDIDO")[1])
		EndIf
	EndIf
	If ValType(XmlChildEx(oDetItem:_Prod,"_NITEMPED")) == "O"
		cItem	:= oDetItem:_Prod:_nItemPed:text
		If Len(cItem) > TamSx3("DT_ITEMPC")[1]
			cItem := RIGHT(cItem,TamSx3("DT_ITEMPC")[1])
		Else
			cItem := PADL(cItem,TamSx3("DT_ITEMPC")[1],"0")
		EndIf	
	EndIf

	If cAlias == "SA7"
		aCampos	:= {"A7_PRODUTO", "A7_FILIAL", "A7_CLIENTE", "A7_LOJA", "A7_CODCLI"}
	Else                                        
		aCampos	:= {"A5_PRODUTO", "A5_FILIAL", "A5_FORNECE", "A5_LOJA", "A5_CODPRF"}
	EndIf	

	cQuery := "SELECT " +aCampos[1] + " FROM " +RetSqlName(cAlias)
	cQuery += " WHERE D_E_L_E_T_ <> '*' AND "
	cQuery += aCampos[2] +" = '" + FWXFilial(cAlias) + "' AND "
	cQuery += aCampos[3] +" = '" + cCodigo + "' AND "
	cQuery += aCampos[4] +" = '" + cLoja + "' AND "
	cQuery += aCampos[5] +" = '" + cProdXML + "' AND "
	cQuery += aCampos[1] +" <> ' '"
						
	If Select("TRB") > 0
		TRB->(dbCloseArea())
	EndIf        
	TcQuery cQuery new Alias "TRB"
	If !TRB->(EOF())
		cProduto := TRB->(&(aCampos[1]))
	EndIf
	TRB->(dbCloseArea())

	If Empty(cProduto) .And. !Empty(cPed) .And. !Empty(cItem) 
		cQuery := "SELECT C7_PRODUTO FROM " +RetSqlName("SC7")
		cQuery += " WHERE D_E_L_E_T_ <> '*' AND "
		cQuery += " C7_FILIAL  = '" + FWXFilial("SC7") +"' AND "
		cQuery += " LTRIM(C7_NUM, '0') = '" + AllTrim(Str(Val(cPed))) + "' AND "
		cQuery += " LTRIM(C7_ITEM, '0') = '" + AllTrim(Str(Val(cItem))) + "' AND "
		cQuery += " C7_PRODUTO <> ' '"
							
		If Select("TRB") > 0
			TRB->(dbCloseArea())
		EndIf        
		TcQuery cQuery new Alias "TRB"
		If !TRB->(EOF())
			cProduto := TRB->C7_PRODUTO
		EndIf
		TRB->(dbCloseArea())
		If !Empty(cProduto)
			lGrv := GrvPrd(cAlias, cCodigo,cLoja,cProduto, cProdXML)
		EndIf
		
	EndIf
	RestArea(aArea)
Return cProduto



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo : SIGACOM
// Fonte  : GrvPrd
// Param  : cAlias, cFornec,cLoja, cProduto, cProdXML
// Return : lRet
// Ponto Entrada : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 30/05/14 | eduardo.hubsch    | Funcao para gravar                          | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function GrvPrd(cAlias, cFornec,cLoja, cProduto, cProdXML)
	Local aArea		:= GetArea()
	Local aAreaSA7	:= SA7->(GetArea())
	Local aAreaSA5	:= SA5->(GetArea())
	Local aAreaSA2	:= SA2->(GetArea())
	Local aAreaSB1	:= SB1->(GetArea())
	Local lRet		:= .T.
	Local cNomeFor	:= ""
	Local cDescrPrd	:= ""

	 If cAlias=="SA7"  //SA7
		dbSelectArea("SA7")//Cliente + Loja + Cod.Prod.Cli                                         
		SA7->(dbSetOrder(1))
		If !MsSeek(xFilial("SA7") + cFornec + cLoja + cProduto)
			ConOut("","[F0100104] - " + Time()  +  " - GRAVANDO AMARRACAO NA SA7","")
			Begin Transaction
				Reclock("SA7", .T.)
				SA7->A7_CLIENTE		:= cFornec
				SA7->A7_LOJA			:= cLoja
				SA7->A7_PRODUTO		:= cProduto
				SA7->A7_CODCLI		:= cProdXML		
				SA7->(MsUnlock())
			End Transaction
		Else
			If Empty(SA7->A7_CODCLI)
				ConOut("","[F0100104] - " + Time()  +  " - ALTERANDO AMARRACAO NA SA7","")		
				Begin Transaction
					Reclock("SA7", .F.)
					SA7->A7_CODCLI		:= cProdXML		
					SA7->(MsUnlock())
				End Transaction
			EndIf		
		EndIf 

	 Else //SA5
		cNomeFor 	:= Posicione("SA2",1,xFilial("SA2")+cFornec+cLoja,"A2_NOME")    	
		cDescrPrd	:= Posicione("SB1",1,xFilial("SB1")+ cProduto,"B1_DESC")
		dbSelectArea("SA5")
		SA5->(dbSetOrder(1)) //Fornecedor + Loja + Produto                                      )
		If !MsSeek(xFilial("SA5") + cFornec +  cLoja + cProduto)
			ConOut("","[F0100104] - " + Time()  +  " - GRAVANDO AMARRACAO NA SA5","")
			lret := GravaSA5(cFornec, cLoja, cNomeFor, cProduto, cDescrPrd, cProdXML, 3)
		Else
			If Empty(SA5->A5_CODPRF)
				ConOut("","[F0100104] - " + Time()  +  " - ALTERANDO AMARRACAO NA SA5","")
				lRet := GravaSA5(cFornec, cLoja, cNomeFor, cProduto, cDescrPrd, cProdXML, 4)
			EndIf 	
		EndIf 
	 EndIf

	RestArea(aAreaSB1)
	RestArea(aAreaSA2)
	RestArea(aAreaSA7)
	RestArea(aAreaSA5)
	RestArea(aArea)

Return lRet



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo : SIGACOM
// Fonte  : GravaSA5
// Param  : (cFornec, cLoja, cNomeFor, cProduto, cNomeProd, cCodPrF, nOpca)
// Return : lMsErroAuto
// Ponto Entrada : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 30/05/14 | eduardo.hubsch    | Realiza a inserçao de novo registro na      | 365934
//          | TOTVS             | tabela SA5                                  | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function GravaSA5(cFornec, cLoja, cNomeFor, cProduto, cNomeProd, cCodPrF, nOpca)

	Local aCpos := {}
	Private lMsErroAuto := .F.

	Begin Transaction 	
		aCpos := {}	
		AAdd(aCpos,{"A5_FORNECE",cFornec,})	
		AAdd(aCpos,{"A5_LOJA",cLoja,})	
		AAdd(aCpos,{"A5_NOMEFOR",cNomeFor,})	
		AAdd(aCpos,{"A5_PRODUTO",cProduto,})	
		AAdd(aCpos,{"A5_NOMPROD",cNomeProd,})	 
		AAdd(aCpos,{"A5_CODPRF",cCodPrF,})       
		MSExecAuto({|x,y| mata060(x,y)},aCpos,nOpca)
		
	End Transaction

Return !lMsErroAuto	