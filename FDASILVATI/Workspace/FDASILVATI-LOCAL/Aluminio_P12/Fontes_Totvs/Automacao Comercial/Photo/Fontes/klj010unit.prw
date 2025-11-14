#Include "PROTHEUS.Ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KLj010Unitº Autor ³ Fernando Machima   º Data ³  16/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Para produto que nao seja Vale, nao permitir preco diferenteº±±
±±º          ³do preco de tabela nem valor negativo. Chamado da validacao º±±
±±º          ³do usuario do campo L2_VRUNIT (Loc. El Salvador)            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KLj010Unit()

Local lRet		   := .T.
Local _lTrocaOut   := IIf(Type("lTrocaOut")=="L",lTrocaOut,.F.)
Local nPrecoTabela := 0
Local cAlias	   := Alias()
Local cTabela    
Local _cCodProd  
Local nPosTabela := ASCAN( aHeader,{ |x| TRIM( x[2] ) == "L2_TABELA" } )
Local nPosProd   := ASCAN( aHeader,{ |x| TRIM( x[2] ) == "L2_PRODUTO" } )
Local _aArea     := GetArea()
Local cKVale := IIf( cPaisLoc # "BRA" , Alltrim(GetMV("MV_KVALE")) , "" )

If !Empty(aCols) .And. nPosTabela > 0 .And. nPosProd > 0
	cTabela := aCols[n][nPosTabela]
	_cCodProd  := AllTrim(aCols[n][nPosProd])
	
	If Empty(cTabela) .Or. Empty(aCols[n][nPosProd])
		Help(" ",1,"A010VAZ")
		Return .F.
	EndIf
	
	If _cCodProd != cKVale
	   dbSelectArea( "SB0" )
	   dbSeek(xFilial()+_cCodProd)
	   dbSelectArea( cAlias )
	
	   nPrecoTabela := &("SB0->B0_PRV" + cTabela)
	   If nPrecoTabela != 0 .And. nPrecoTabela != M->L2_VRUNIT .And. !(FunName()$"LOJA020|LOJA021") .And. !_lTrocaOut
		  Help( " ", 1, "LJ010NOVAL" )
		  lRet = .F.
	   EndIf
	   	
	   If M->L2_VRUNIT <= 0
		  lRet := .F.
	   EndIf	  
	EndIf
EndIF

RestArea(_aArea)

Return lRet
