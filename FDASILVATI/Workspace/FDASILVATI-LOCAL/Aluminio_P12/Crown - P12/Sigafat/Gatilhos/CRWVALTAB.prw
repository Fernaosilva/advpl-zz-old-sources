#include "rwmake.ch"

User Function CRWVALTAB()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CRWVALTAB ³ Autor ³ Felipe Geraldo        ³ Data ³ 06.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida tabela tabela de preco caso o cliente a exiga       ³±±
±±³ 	     ³ (PROJETO PRICELIST) 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gatilho disparado pelo campo C5_LOJACLI ou C5_CONDPAG      ³±±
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

_cAlias   := GetArea()
_cLojCli  := ""
_cCondPag := ""

IF SX7->X7_CDOMIN = "C5_LOJACLI"

	IF !(M->C5_TIPO) $ "B/D"
		IF SA1->A1_A_TABP <> 'S'
			_cLojCli := M->C5_LOJACLI
			RestArea(_cAlias)
			RETURN (_cLojCli)
		ELSE
			IF EMPTY(M->C5_TABELA)
				MsgStop("Cliente digitado exige utilizacao de tabela de preco, mas nao ha tabela cadastrada. Verifique cadastro do cliente!")
				_cLojCli := ""
				RestArea(_cAlias)
				RETURN (_cLojCli)
			ELSE
				_cLojCli := M->C5_LOJACLI
				RestArea(_cAlias)
				RETURN (_cLojCli)
			ENDIF
		ENDIF
	ENDIF

	_cLojCli := M->C5_LOJACLI         
	RestArea(_cAlias)
	RETURN (_cLojCli)

ELSEIF SX7->X7_CDOMIN = "C5_CONDPAG"
	
	IF !(M->C5_TIPO) $ "B/D"
		IF SA1->A1_A_TABP <> 'S'
			_cCondPag := M->C5_CONDPAG
			RestArea(_cAlias)
			RETURN (_cCondPag)
		ELSE
			IF EMPTY(M->C5_TABELA)
				MsgStop("Cliente exige utilizacao da tabela de preco. Verifique o campo Tabela!")
				_cCondPag := ""
				RestArea(_cAlias)
				RETURN (_cCondPag)
			ELSE
				_cCondPag := M->C5_CONDPAG
				RestArea(_cAlias)
				RETURN (_cCondPag)
			ENDIF
		ENDIF
	ENDIF
		
	_cCondPag := M->C5_CONDPAG
	RestArea(_cAlias)
	RETURN (_cCondPag)

ENDIF

RestArea(_cAlias)
RETURN
