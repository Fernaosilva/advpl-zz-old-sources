#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACD150VE ³ Autor ³ Felipe Geraldo        ³ Data ³ 19/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ponto de entrada para validacao do endereco na transferencia³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada pela funcao ACDV150 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaACD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe     ³08/08/06³      ³ Retirada variavel publica, inclusao da   ³±±
±±³            ³        ³      ³ validacao do produto atraves de parametro³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe MRC ³20/10/11³      ³ Chamado 231068 - Permite a transferencia ³±±
±±³            ³        ³      ³ apenas de uma etiqueta por vez           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges³30/01/15³      ³ Chamado 313976 - Acrescentado algumas    ³±±
±±³            ³        ³      ³ validacoes para apresentar ao usuario    ³±±
±±³            ³        ³      ³ mensagens corretamente.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alex Borges³10/06/15³      ³Projeto A003/15. Chamado 324218 - Nao     ³±±
±±³            ³        ³      ³permitir transferencia de pallet fracionado±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alex Borges³10/08/15³      ³Projeto A016/15. Chamado 328540 - Permitir³±±
±±³            ³        ³      ³transferencia de pallet fracionado         ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ACD150VE()

Local _lRet := .T.
Local _cArm := PARAMIXB[1]
Local _cEnd := PARAMIXB[2]
Local _cCpo := PARAMIXB[3]
Local _aAreaAnt := GetArea()
Local _cProdEnd := ""
Local _cProdTra := GetMv("CE_PROTRAN")

If _cCpo == 1

	//Alex Borges - 30/01/2015 - Chamado 313976
	// Acrescentado algumas validacoes da etiqueta que esta sendo lida.
	aRet := CBRetEti(CB0->CB0_CODETI,"01")
	
	If Empty(aRet)
		aRet := AjustEti(CB0->CB0_CODETI)
	EndIf
	
	If Empty(aRet)
		VtBeep(3)
		VtAlert("Etiqueta Invalida.","Aviso",.t.,3000)
		VtKeyboard(Chr(20))
		Return .F.
	EndIf
	
	If ! Empty(aRet[13])
		VtBeep(3)
		VtAlert("Pallet pertence a nota "+aRet[13],"Aviso",.t.,3000)
		VtKeyboard(Chr(20))
		Return .F.
	EndIf
	
	If Empty(aRet[09])   // localizacao
		VtBeep(3)
		VtAlert("Pallet nao distribuido, localizacao em branco","Aviso",.t.,3000)
		VtKeyboard(Chr(20))
		Return .F.
	EndIf
	
	If Empty(aRet[10])  //  almox
		VtBeep(3)
		VtAlert("Pallet nao distribuido, almoxarifado em branco","Aviso",.t.,3000)
		VtKeyboard(Chr(20))
		Return .F.
	EndIf
	
	If aRet[10] == GetNewPar("MV_ALMOHFI","98") .or. aRet[10] == GetNewPar("MV_ALMOSUC","40")
		VtBeep(3)
		VtAlert("Pallet pertence ao HFI, retrabalho ou sucata","Aviso",.t.,4000)
		VtKeyboard(Chr(20))
		Return .F.
	EndIf
	// Fim - Alex Borges - 30/01/2015 - Chamado 313976
	
	//Alex Borges - 10/08/15 - Chamado 328540
	If (Alltrim(GetAdvFVal("SB1","B1_A_LFRAC",XFILIAL("SB1")+CB0->CB0_CODPRO,1,"")) = 'S')
		lLibFrac := .T.	
	Else
		lLibFrac := .F.	
	End
	
	If !lLibFrac
		// Alex Borges - 10/06/2015 - Chamado 324218 
		If aRet[10] == GetNewPar("CE_ALMOFRA","80")
			VtBeep(3)
			VtAlert("Pallet pertence ao Almoxarifado de Fracionados","Aviso",.t.,4000)
			VtKeyboard(Chr(20))
			Return .F.
		EndIf
    EndIf
	
	If Empty(_cProdTra)
		_cProdTra := CB0->CB0_CODPRO
		PutMv("CE_PROTRAN",_cProdTra)
	Else
		_lRet := .F.
		VTBEEP(2)
		CBAlert("So e permitido transferir uma etiqueta por vez. Informe o endereco destino do pallet lido!","Aviso",.T.,4000,2)
	EndIf

	RestArea(_aAreaAnt)
	Return _lRet

ElseIf _cCpo == 2 .AND. !Empty(_cProdTra)

	//Alex Borges 02/02/2015 - Chamado 313976 
	// Verifica se o endereço permite pallets fracionados
	nQtdProd  := 0
	nQtdPall  := 0
	lContFrac := GETMV("CE_CONTFRA")// Parametro que diz se a filial controla endereço com pallets fracionados
	cEndFrac  := GETMV("CE_ENDFRAC")// Lista dos enderecos de pallets fracionados
	
	// Identifica se o destino é almox fracionado
	If _cArm == GetNewPar("CE_ALMOFRA","80") // Alex Borges - 10/08/15 - Chamado 328540
   		For i:= 1 To Len(aLista)
			// Busca a quantidade de latas do produto e do pallet
			nQtdProd := Posicione("SB5",1,xFilial("SB5")+aLista[i][1],"B5_QPA")
			nQtdPall := aLista[i][2]
			//Se nao for fracionado não permite transferencia
			If nQtdProd = nQtdPall
				VtBeep(3)
				VtAlert("O pallet não é fracionado!","Aviso",.t.,4000)
				VtKeyboard(Chr(20))
				Return .F.
			EndIf
			
			//Verifica se o produto possui saldo em estoque
			Dbselectarea("SB2")
			Dbsetorder(1)
			If Dbseek(xfilial("SB2")+aLista[i][1]+_cArm) 
				//Verifica se o Saldo do produto + a etiqueta possui quantidade para formar um Pallet.
				If SB2->B2_QATU+nQtdPall >= nQtdProd  
					VtBeep(3)
					VTALERT("O Saldo Estoque + esta Etiqueta, é possivel formar um pallet completo." ) 
					VtKeyboard(Chr(20))
					Return .F.	
				EndIf
			EndIf	
			
		Next i 
	EndIf
	
	If SBE->BE_ENDEXCL == '2' // Bloqueado para entrada

		_lRet := .F.
		VTBEEP(2)
		VTALERT("O endereco digitado esta bloqueado para entrada. Favor verificar.","AVISO",.T.,5000)
		RestArea(_aAreaAnt)
		Return _lRet

	ElseIf SBE->BE_ENDEXCL == '0'  //Nao e exclusivo por produto

		RestArea(_aAreaAnt)
		Return _lRet

	Else // Exclusivo por produto

		DbSelectArea("SBF")
		DbSetOrder(1)
		If SBF->(DbSeek(xFilial("SBF")+_cArm+_cEnd))
			While SBF->(!Eof()) .AND. xFilial("SBF") == SBF->BF_FILIAL .AND. _cArm == SBF->BF_LOCAL .AND. _cEnd == SBF->BF_LOCALIZ
				If SBF->BF_QUANT > 0
					_cProdEnd := SBF->BF_PRODUTO
					If ALLTRIM(_cProdEnd) <> ALLTRIM(_cProdTra)					
						_lRet := .F.
						VTBEEP(2)
						CBAlert("O endereco "+AllTrim(_cEnd)+" esta alocado exclusivamente para o produto "+AllTrim(_cProdEnd)+"!","Aviso",.T.,4000,2)
						RestArea(_aAreaAnt)
						Return _lRet
					EndIf
				Else
					SBF->(Reclock("SBF",.F.))
					SBF->(dbDelete())
					SBF->(MsUnlock())
				EndIf
				SBF->(dbSkip())
			End				
		Else
			RestArea(_aAreaAnt)
			Return _lRet
		Endif

	EndIf

Else

	_lRet := .F.
	VTBEEP(2)
	CBAlert("Transferencia nao sera efetuada. Parametro (CE_PROTRAN) vazio!","Aviso",.T.,4000,2)
	RestArea(_aAreaAnt)
	Return _lRet

EndIf

RestArea(_aAreaAnt)

Return _lRet