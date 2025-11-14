#include 'protheus.ch'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFATA3 ³ Autor ³ Felipe Geraldo        ³ Data ³ 20/10/2014  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Habilita ou desabilita os campos C5_MOEDA e C6_PRCVEN		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A010/14 - Atualizacao da PTAX na tabela de preco de   ³±±
±±³          ³ exportacao - Chamado 306119 - C5_MOEDA/C6_PRCVEN - X3_WHEN	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista  ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges³14/01/16³336948 ³Retornar .F. somente para pedido N-Normal    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³Andre      ³09/12/16³354665 ³Liberar digitação de preco e total           ³±±
±±³           ³        ³       ³somente quando operacao crown for            ³±±
±±³           ³        ³       ³V-VENDA, D-DEPOSITO FECHADO,                 ³±±
±±³           ³        ³       ³P-DEPOSITO EXTERNO, T-TRIANGULARVENDA        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ±±
±±³ Andre (MRC)   ³17/01/17³359557 ³ Ajuste da condição da tabela de preço   ³±±
±±³               ³        ³       ³ Verificar se o mesmo necessita de       ³±±
±±³               ³        ³       ³ tabela                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFATA3()

//VARIAVEIS LOCAIS
Local _aAreaAtu := GetArea()
Local _aAreaSA1 := SA1->(GetArea())
Local _cCliente := M->C5_CLIENTE
Local _cLojaCli := M->C5_LOJACLI
Local _lRet		:= .T.

//If ALLTRIM(FUNNAME()) == "MATA410" .AND. !M->C5_TIPO $ "D/B" .AND. !Empty(_cCliente) //NAO EXECUTA PARA DEVOLUCAO OU BENEFICIAMENTO //Alex Borges - 14/01/16 - Chamado 336948
If ALLTRIM(FUNNAME()) == "MATA410" .AND. M->C5_TIPO = "N" .AND. !Empty(_cCliente)

	dbSelectArea("SA1")
	dbSetOrder(1)
	If dbSeek( xFilial("SA1") + _cCliente + _cLojaCli ) .AND. SA1->A1_A_TABP == "S"

		If SA1->A1_A_PTXD1 == "S" .OR. SA1->A1_A_PTXD1 == "M" //Usa PTAX D-1 ou PTAX D-1 Medio
			_lRet := .F.
		EndIf

	EndIf

	//Andre (MRC) 17/01/17
	//	Chamado: 359557
	//	Projeto: A003/15 Carteira de Pedido
	//	Descric: Não Libera digitação do campos : Preço de venda e Total quando Operações CROWN =  V-VENDA, D-DEPOSITO FECHADO, P-DEPOSITO EXTERNO, T-TRIANGULAR
	//           e verifica se Cliente EXIGE VALIDACAO DE TABELA DE PRECO
	If M->C5_CRWTIPO $ "VDPT" .AND. SA1->A1_A_TABP == "S"
		_lRet := .F.
	Endif

EndIf

RestArea(_aAreaSA1)
RestArea(_aAreaAtu)

Return _lRet