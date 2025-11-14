#INCLUDE "PROTHEUS.CH"
#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUCOM40 ³ Autor ³ Felipe Geraldo          ³ Data ³ 06/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Bloqueia a edicao de campos do pedido quando os mesmos forem   ³±±
±±³          ³ importados de uma tabela de preco                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ X3_WHEN dos campos: C7_PRODUTO /C7_DESCRI /C7_CRWMOED          ³±±
±±³          ³ /C7_CRWVLUS /C7_PRECO /C7_CODTAB /C7_A_TPCP /C7_A_TPTRA		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			 ³ PROJETO A033/10 - TABELA DE PRECOS - Chamado 268694		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista   ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³11/04/17³362350 ³bloqueia alteracao de descricao quando for   ³±±
±±³            ³        ³       ³pedido nacional com solicitacao de compra.   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM40()

//Variaveis Locais
Local _lRet     := .T.
Local _nPosItem := aScan(aHeader,{|x| Trim(x[2])=="C7_A_ITABP"})
Local _nPosSC   := aScan(aHeader,{|x| Trim(x[2])=="C7_NUMSC"})

//Se eh a rotina de atualizao de cotacao
If Alltrim(Funname()) == "MATA121" .AND. _nPosItem > 0
	
	//Se foi chamado pelos campos da acols
	If Alltrim(SX3->X3_CAMPO) $ "C7_PRODUTO/C7_DESCRI/C7_CRWMOED/C7_CRWVLUS/C7_PRECO/C7_CODTAB/C7_A_TPCP/C7_A_TPTRA"

		//Se o campo foi importado de uma tabela de precos
		If !Empty(aCols[n,_nPosItem])
			_lRet := .F.
		EndIf

        // Ricardo Lima - 11/04/17	
	 	If !Empty(aCols[n,_nPosSC]) .AND. aInfForn[6] <> 'EX' .AND. READVAR() = "M->C7_DESCRI"
	 		MsgBox("Pedido de Compra Nacional com Solicitação de Compra Não Permite Alteração da Descrição, Maiores Detalhes, Consulte o Setor de Suprimentos." , "ATENÇÃO")
			_lRet := .F.
		EndIf	 	 
	Else //Se foi chamado pelos campos do cabecalho 
			
		//Percorre todos os itens do PC
		For _ni:=1 To Len(aCols)
			//Nao verifica itens deletados
			If !aCols[_ni,Len(aHeader)+1] 
				//Se houver algum item importado de tabela de preco nao abre o campo condicao e moeda
				If !Empty(aCols[_ni,_nPosItem])
					_lRet := .F.
					Exit
				EndIf
			EndIf
		Next
		
	EndIf
	
EndIf

Return (_lRet)