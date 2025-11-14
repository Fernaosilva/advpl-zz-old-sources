#include "Protheus.ch"                               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MT150OK  ³ Autor ³ Felipe Geraldo        ³ Data ³ 03/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de entrada na confirmacao da atualizacao da cotacao que³±±
±±³          ³ impede a alteracao dos campos que foram importados de uma	³±±
±±³          ³ tabela de precos												³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A033/10 - TABELA DE PRECOS - Chamado 268694			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±³Bruno Silva³27/07/16³346924 ³ Validação do tipo de frete.                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function MT150OK()

//Variaveis Locais
Local _aAreaAtu  := GetArea()
Local _aAreaAIB  := AIB->(GetArea())
Local _aAreaSA5  := SA5->(GetArea())
Local _nPosCdTab := aScan(aHeader,{|x| Trim(x[2])=="C8_CODTAB"})
Local _nPosItTab := aScan(aHeader,{|x| Trim(x[2])=="C8_A_ITABP"})
Local _nPosProdu := aScan(aHeader,{|x| Trim(x[2])=="C8_PRODUTO"})
Local _nOpcao    := PARAMIXB[1]
Local _cCodTab   := ""
Local _cItTab    := ""
Local _lRet      := .T.

//Se eh a rotina de atualizao de cotacao e a opcao eh atualizar
If Alltrim(Funname()) == "MATA150" .AND. _nOpcao = 3 .AND. _nPosCdTab > 0 .AND. _nPosItTab > 0

	//Verifica todos os itens utilizados da tabela
	For _ni:=1 To Len(aCols)

		//Atualiza as variaveis conforme o item
		_cCodTab := aCols[_ni,_nPosCdTab]
		_cItTab  := aCols[_ni,_nPosItTab]
		
		//Se a linha nao esta deletada e o sistema puxou os dados de uma tabela de precos
		If !aCols[_ni,Len(aHeader)+1] .AND. !Empty(_cCodTab) .AND. !Empty(_cItTab)
		
			//Posiciona no item da tabela de precos
			dbSelectArea("AIB")
			dbSetOrder(1)
			If dbSeek( xFilial("AIB") + cA150Forn + cA150Loj + _cCodTab + _cItTab )
	
				//Se a cond pagto do cabecalho eh diferente do item da tabela de precos
				If Alltrim(cCondicao) <> Alltrim(AIB->AIB_A_COND)
					_lRet := .F.
					MsgInfo( "A Condição de Pagamento informada no cabeçalho da cotação é diferente da condição cadastrada no item " + _cItTab + ;
					         " da tabela de preços " + _cCodTab + ". Atualização não será permitida!!!" , "Não Permitido" )
					Exit
	
				//Se a moeda do cabecalho eh diferente do item da tabela de precos
				ElseIf nMoedacot <> AIB->AIB_MOEDA
					_lRet := .F.
					MsgInfo( "A moeda informada no cabeçalho da cotação é diferente da moeda cadastrada no item " + _cItTab + ;
					         " da tabela de preços " + _cCodTab + ". Atualização não será permitida!!!" , "Não Permitido" )
					Exit
	
				//Se o tipo de frete da aba Frete/Despesas eh diferente do item da tabela de precos
				ElseIf Upper(Substr(c150Frete,1,1)) <> AIB->AIB_A_TPFR
					_lRet := .F.
					MsgInfo( "O tipo de frete informado na aba Frete/Despesas da cotação é diferente do tipo de frete cadastrado no item " + _cItTab + ;
					         " da tabela de preços " + _cCodTab + ". Atualização não será permitida!!!" , "Não Permitido" )
					Exit					
				EndIf
			
			EndIf
		
		EndIf
		        
	Next

//Se eh a rotina de atualizao de cotacao e a opcao eh novo participante
ElseIf Alltrim(Funname()) == "MATA150" .AND. _nOpcao = 2 .AND. _nPosItTab > 0

	//Abre cadastro produto x fornecedor
	dbSelectArea("SA5")
	dbSetOrder(1)
	
	//Percorre todos os itens da cotacao
	For _ni:=1 To Len(aCols)
		//Verifica se existe tabela cadastrada para o produto x fornecedor
		If dbSeek( xFilial("SA5") + cA150Forn + cA150Loj + aCols[_ni,_nPosProdu] ) .AND. !Empty(SA5->A5_CODTAB)
			_lRet := .F.
			MsgInfo( "Existe tabela de preço informada no relacionamento produto x fornecedor e por isso o novo participante não poderá ser cadastrado!!!" , "Não Permitido" )
			Exit
		Else
			//Zera o campo especifico item da tabela de precos
			aCols[_ni,_nPosItTab] := ""
		EndIf
	Next

EndIf

//Bruno Silva - 27/07/16 - Validação do tipo de frete.
If  vazio(c150frete)	
	_lRet := .F.
	MsgInfo( "Campo tipo de frete esta em branco" , "Não Permitido" )
	
EndIf

RestArea(_aAreaSA5)
RestArea(_aAreaAIB)
RestArea(_aAreaAtu)

Return _lRet