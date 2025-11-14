#Include "PROTHEUS.CH"
#Include "FWMVCDEF.CH"
#Include "RWMAKE.CH"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LOJA704  ³ Autor ³ Alan Oliveira         ³ Data ³ 11/04/18 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao de Reservas pelo EAI                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ INTEGRACAO EAI                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LOJA704(aCabReser, aGridReser, nOper,cXMLRet)

Local aCliente 		:= {} 
Local aReservas		:= {}
Local aLin			:= {}
Local dDataRes		:= ctod("  /  /    ")
Local dDtLimite   	:= ctod("  /  /    ")
Local cReserv		:= ""
Local nx			:= 1
Local aSldEst		:= {}
Local cMvLjGerSC    := cValToChar( SuperGetMv("MV_LJGERSC",,1) )//Permite Gerar Reserva para produtos sem saldo.
Default aCabReser	:= {}
Default aGridReser	:= {}
Default nOper		:= 1
Default cXMLRet		:= ""

For nx:=1 To Len(aGridReser)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazenas os dados do cliente em um array para enviar via RPC para cadas-³
	//³ tra-lo na outra loja se necessario                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aCliente,{"EAILOJA704",.T.				 , Nil })
	AAdd(aCliente,{"C0_DOCRES" , aCabReser[aScan(aCabReser,{|x| x[1] == "C0_DOCRES"})][2]	 , Nil })
	AAdd(aCliente,{"C0_SOLICIT", aCabReser[aScan(aCabReser,{|x| x[1] == "C0_SOLICIT"})][2]	 , Nil })
	AAdd(aCliente,{"C0_FILRES", aCabReser[aScan(aCabReser,{|x| x[1] == "C0_FILRES"})][2]	 , Nil })

	if nx == 1
		nPosItem   := aScan(aGridReser[nX],{|x| x[1] == "C0_PRODUTO"})
		nPosQtd	   := aScan(aGridReser[nX],{|x| x[1] == "C0_QUANT"})
		nPosLoc    := aScan(aGridReser[nX],{|x| x[1] == "C0_LOCAL"})
		nPosLote   := aScan(aGridReser[nX],{|x| x[1] == "C0_LOTECTL"})
		nPosSublot := aScan(aGridReser[nX],{|x| x[1] == "C0_NUMLOTE"})
		nPosSerie  := aScan(aGridReser[nX],{|x| x[1] == "C0_NUMSERI"})
		nPosLocal  := aScan(aGridReser[nX],{|x| x[1] == "C0_LOCALIZ"})
		nPosFil	   := aScan(aGridReser[nX],{|x| x[1] == "C0_FIL"})
		nPosDtLim  := aScan(aGridReser[nX],{|x| x[1] == "C0_VALIDA"})
	Endif
	
	aadd(aLin ,StrZero(nx,2)) 		  			//NÚMERO DO ITEM
	aadd(aLin ,aGridReser[nx][nPosItem][2])		//CÓDIGO DO PRODUTO
	aadd(aLin ,aGridReser[nx][nPosQtd][2])		//QUANTIDADE
	aadd(aLin ,{aGridReser[nx][nPosLoc][2],;	//LOCAL	
				0} )				 			//QUANTIDADE EM ESTOQUE
	aadd(aLin ,aGridReser[nx][nPosLoc][2])		//LOCAL ONDE SERA FEITA A RESERVA
	aadd(aLin ,{aGridReser[nx][nPosSublot][2],;	//SUBLOTE
				aGridReser[nx][nPosLote][2],;	//LOTE
				aGridReser[nx][nPosLocal][2],;//ENDERECO
				aGridReser[nx][nPosSerie][2]})//SERIE

	If nOper== 1 .OR. nOper == 2
		DbSelectArea("SB1")
		SB1->(DbSetOrder(1))
		If(SB1->(DbSeek(xFilial("SB1")+aGridReser[nx][nPosItem][2]+aGridReser[nx][nPosLoc][2])))
			If SB1->B1_RASTRO $ ("L/S")
				DbSelectArea("SB2")
				SB2->(DbSetOrder(1))
				If(SB2->(DbSeek(xFilial("SB2")+aGridReser[nx][nPosItem][2]+aGridReser[nx][nPosLoc][2]))) 
					aSldEst := SldPorLote(aGridReser[nx][nPosItem][2],;
										 aGridReser[nx][nPosLoc][2],;
										 aGridReser[nx][nPosQtd][2],;
										 0,;
										 aGridReser[nx][nPosLote][2],;
										 aGridReser[nx][nPosSublot][2],;
										 aGridReser[nx][nPosLocal][2],;
										 aGridReser[nx][nPosSerie][2])
					If Len(aSldEst) > 0 .AND. Alltrim(cMvLjGerSC) == "1"
						If !aSldEst[1][5] >= aGridReser[nx][nPosQtd][2] 
							cXMLRet := "Saldo do Lote "+Alltrim(aGridReser[nx][nPosLote][2])+ " e menor que a quantidade Solicitada."
							Exit
						Endif
					Else
						If !Empty(Alltrim(aGridReser[nx][nPosLote][2])) .AND. Alltrim(cMvLjGerSC) == "1"
							cXMLRet := "Não Existe o Lote Informado: "+Alltrim(aGridReser[nx][nPosLote][2])
							Exit
						Endif
					Endif
				Else
					If 	!Alltrim(cMvLjGerSC) == "1"			
						cXMLRet := "Não Existe o saldo para o Produto na SB2: "+aGridReser[nx][nPosItem][2]
						Exit
					Endif
				Endif
			Endif
		Endif
	Endif

	aadd(aReservas,aLin)
	
	dDtLimite := aGridReser[nx][nPosDtLim][2]
	
	LjGrvLog(Nil, "Conteudo da variavel aReservas enviado como parametro na funcao Lj7GeraSC0()", aReservas)
	LjGrvLog(Nil, "Conteudo da variavel aCliente enviado como parametro na funcao Lj7GeraSC0()", aCliente)
	cReserv := Lj7GeraSC0( aReservas, dDtLimite, aCliente, cFilAnt,.F.,.F.,,@cXMLRet)
	LjGrvLog(Nil, "Retorno da funcao Lj7GeraSC0 (Geracao da Reserva)", cReserv)
	
	If Empty(cReserv) .and. nOper == 1
		Exit
	Endif		
	aLin	 := {}
	aReservas:= {}
	aSldEst  := {}
	aCliente := {}
Next nx

Return cReserv


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º 	      ³ IntegDef º Autor ³ Alan Oliveira        º Data ³  08/03/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Funcao de tratamento para o recebimento/envio de mensagem    º±±
±±º           ³ unica de Reserva de produtos.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ LOJA704                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )
Local aRet := {}

aRet := LOJI704(cXml, nTypeTrans, cTypeMessage)

Return aRet
