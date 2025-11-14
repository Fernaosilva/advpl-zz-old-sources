#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXFA20.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXFA20   ºAutor  ³Fernando Machima    º Data ³  25/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada para gravar o valor do desconto fidelidade º±±
±±º		     ³como desconto financeiro                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS - Localizacoes                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function KEXFA20(cNumOrc,_lFechaVenda)

Local _nL
Local _nDel 		:= 0
Local nPosBrinde 	:= Ascan(aHeader, { |x| Upper (Alltrim (x[2])) == "L2_BRINDE"})
Local _nI
Local _aNewParc
Local lRet 			:= .T.



//Gravando o valor do desconto fidelidade em aDadosJur[9], o padrao considera este valor
//como desconto financeiro e rateia nos itens
If AllTrim(FunName()) == "LOJA010" .And. _lFechaVenda	//somente qdo for finalizar a venda
	If cPaisLoc != "BRA" .And. _lApliFid
		aDadosJur[9]  := _nValFid
	EndIf
EndIf

//Se utilizou fidelidade volta os valores
If FunName() $ "LOJA010" .And. !_lFechaVenda .And. _nValFid > 0
	nValorBase := nValorBase + _nValFid + nVlrDesc
	If cPaisLoc # "BRA"
		nVlrLiq	  := nVlrLiq + _nValFid + nVlrDesc
	EndIf
	_aNewParc  := Condicao(nVlrLiq-nVlrDesc,SE4->E4_CODIGO)
	For _nI := 1 to Len(aPgtos)
		aPgtos[_nI,2] := IIF(Len(_aNewParc) >= _nI,_aNewParc[_nI,2],aPgtos[_nI,2])
	Next _nI
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existem itens que foram marcados para delecao para remontar a³
//³numeracao dos brindes, no caso de cancelar a venda para em seguida fechar³
//³esta mesma venda.													    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For _nL := 1 to Len(aCols)
	//Verifica se o item esta marcado para delecao
	If aCols[_nL][Len(aHeader)+1]
		_nDel := _nDel + 1
	EndIf
	//Se tiver excluido algum item altera o numeracao dos brindes
	If _nDel # 0 .And. !Empty(aCols[_nL,nPosBrinde]) .And. !aCols[_nL][Len(aHeader)+1]
		aCols[_nL,nPosBrinde] := SubStr(aCols[_nL,nPosBrinde],1,15)+StrZero(Val(SubStr(aCols[_nL,nPosBrinde],16,3))-_nDel,3) + "S"
	EndIf
Next _nL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Somente executa o LjEstoqKit se no aCols tiver ³
//³KIT com explode itens igual a "Não"            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SuperGetMV( "MV_ESTNEG" ) == "N" .AND. SuperGetMV("MV_FATKITS",,"N") == "N"
	lRet := LjEstoqKit()
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³LjEstoqKit³ Autor ³ Danilo Calil  		³ Data ³ 18.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se existe saldo em estoque para validar a venda.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SigaLoja													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Danilo Calil³18/12/06³113760³Realizado tratamento no aCols para o      ³±±
±±³            ³        ³      ³Ap7 Photo (KRMS) quando trabalhar com Kit ³±±
±±³            ³        ³      ³e para nao explodir itens (MV_FATKITS = N)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LjEstoqKit()

Local lRet	  		:= .T.								// Retorno da funcao
Local nX 	  		:= 0								// Controle de For
Local cCodigo 		:= CriaVar("L2_PRODUTO")			// Produto
Local cMens 		:= ""                           	// Mensagem
Local cMensDisp     := ""								// Mensagem 
Local nPosQuant  	:= aPosicoes[11][2] 				// L2_QUANT
Local nPosProd   	:= aPosicoes[09][2] 				// L2_PRODUTO
Local nPosTes		:= aPosicoes[05][2] 				// L2_TES
Local nPosLocal 	:= aPosicoes[14	][2] 				// L2_LOCAL
Local nPosReserva   := GdFieldPos( "L2_RESERVA" ) 		// Posicao do campo de reserva 
Local nSaldoEst     := 0                 				// Saldo do Estoque
Local aCopyaCols    := {}                				// Copia do aCols
Local aProds        := {}                				// Produtos para verificacao do estoque
Local nPosBkp		:= 0								// Posicao no array

aCopyaCols := aSort(aCols,,, { |x, y| x[nPosProd]+x[nPosLocal] < y[nPosProd]+y[nPosLocal] })

For nX := 1 to Len( aCopyaCols )
	DbSelectArea("PB5")
	DbSetOrder(1)
	If DbSeek( xFilial("PB5") + aCopyaCols[nX][nPosProd] )
		While !EOF() .AND. ( xFilial("PB5") == PB5->PB5_FILIAL .AND. PB5->PB5_CODKIT == aCopyaCols[nX][nPosProd] )
			
			DbSelectArea("SB1")
			DbSetOrder(1)
			If DbSeek(xFilial("SB1") + PB5->PB5_CODPRO)
			
				DbSelectArea("SF4")
				DbSetOrder(1)
				If DbSeek(xFilial("SF4") + SB1->B1_TS)

					If SF4->F4_ESTOQUE == "S"					
		
						nPosBkp := Ascan( aProds , { |x| x[1] == SB1->B1_COD } )
						
						If nPosBkp > 0
							aProds[nPosBkp][4] += PB5->PB5_QUANT * aCopyaCols[nX][nPosQuant]
						Else
							AAdd( aProds, { SB1->B1_COD, SB1->B1_LOCPAD,, PB5->PB5_QUANT * aCopyaCols[nX][nPosQuant]} )
						EndIf
	                EndIf    
	            EndIf        
	        EndIf        
	    	PB5->(DbSkip())
	    	Loop
	    End
	EndIf
Next nX
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Iniciando verificacao de saldo junto ao arquivo SB2.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len( aProds )
	
	If (SB2->(DbSeek(xFilial("SB2")+aProds[nX][1]+aProds[nX][2])))
		nSaldoEst := SaldoSB2()
		If SldBlqSB2(,,,.F.)
			If nSaldoEst < aProds[nX][4]
				lRet := .F.      
				cMens += Alltrim(aProds[nX][1]) + " - " + Alltrim(Posicione("SB1",1,xFilial("SB1")+aProds[nX][1],"B1_DESC")) + Chr(10)
			Endif
		Else
			cMensDisp += Trim(cCodigo) + " - " + Trim(Posicione("SB1",1,xFilial("SB1")+cCodigo,"B1_DESC")) + CHR(13) + CHR(10)
		Endif
	Else
		lRet := .F.      
		cMens += Alltrim(aProds[nX][1]) + " - " + Alltrim(Posicione("SB1",1,xFilial("SB1")+aProds[nX][1],"B1_DESC")) + Chr(10)
	Endif

Next nX

If !Empty( cMensDisp )
	MsgInfo( STR0002 + CHR(13) + CHR(10) + CHR(13) +  CHR(10) + cMensDisp, STR0003 )
	lRet := .F.
Endif

If !Empty( cMens )
	MsgInfo( cMens, STR0001 )	//"Produto com estoque negativo"
	lRet := .F.
Endif

Return lRet