#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUGAT03 ³ Autor ³ William Rodrigues     ³ Data ³ 27/03/18 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gatilho para inclusao de TES Prioritaria e Triangular      ³±±
±±³ 	     ³ quando produtos forem TAMPA                             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gatilho disparado pelo campo C6_PRODUTO SEQ 013            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUGAT03()

	_aArea 	:= GetArea() 
	_aProd	:= {}

	_nPosCod   	:= aScan(aHeader,{|x| AllTrim(Upper(x[2])) == "C6_PRODUTO"	})
	_cTES		:= Ascan(aHeader,{|x| Alltrim(Upper(x[2])) == "C6_TES" 		})

	// Verifica a TES do produto quando for tipo Tampa
	AADD(_aProd, { 	aCols[N][_nPosCod]	,;
	M->C5_CRWTIPO		,;
	M->C5_TABELA		,;
	M->C5_CLIENTE		,;
	M->C5_LOJACLI		,;
	aCols[N][_cTES]		})

	// Verifica Tes Produto Tampa
	_cTEs := fTesPri(_aProd)

	RestArea(_aArea)

Return (_cTes)

Static Function fTesPri(_aProd)

	Local _cTesPri := ""

	// Verifica o codigo do grupo que esta amarrado ao produto da linha
	_cGrpPro 	:= POSICIONE("SB1",1,xFilial("SB1") + _aProd[1][1], "B1_GRUPO")

	// Verifica o Tipo do Grupo que estava amarrado no produto
	_cTpProd 	:= POSICIONE("SBM",1,xFilial("SBM") + _cGrpPro, "BM_A_TIPO")

	// Verifica a TES Prioritaria para Operacao Triangula para o Cliente de Produto TAMPA
	_cTesTri	:= POSICIONE("ZZG",1,xFilial("ZZG") + _aProd[1][4] + _aProd[1][5], "ZZG_TESTAM")

	// Verifica a TEs Prioritaria do produto na tabela
	_cTesPri	:= POSICIONE("SZS",1,xFilial("SZS") + _aProd[1][3] + _aProd[1][1], "ZS_TESPRIO")

	// Se o produto for TAMPA entra na regra
	IF _cTpProd == 'T'

		// Se Pedido for Operacao Triangular pega TES Triangula Prioritaria
		IF _aProd[1][2] == 'T'

			_cTesPri	:=  _cTesTri

		ENDIF

		// Senao pega a TES padrao do gatilho ou incluida manualmente no item
	ELSE

		_cTesPri 	:= 	_aProd[1][6]

	ENDIF

Return (_cTesPri)