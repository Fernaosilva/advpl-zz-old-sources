#include "rwmake.ch" 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FA050DEL ³ Autor ³ Felipe Geraldo (MRC)          ³ Data ³ 13.02.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada que valida a exclusao de uma PA gerada            ³±±
±±³          ³ pelo EIC, se encontrar o "XXX" nao permite a exclusao da PA        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Criado pelo chamado 236343				 		                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFin					                          		  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL               	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³CHAMADO³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³11/01/16³338820 ³ BLOQUEIA EXCLUSAO DE TITULO COM DATA DE      ³±±
±±³               ³        ³       ³ EMISSAO MENOR QUE A DATA DO PARAMETRO        ³±±
±±³               ³        ³       ³ MV_DATAFIN                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FA050DEL()

Local _aAreaAtu := GetArea()
Local _aAreaSE2 := SE2->(GetArea())
Local _lRet     := .T.
Local _cPrefixo := SE2->E2_PREFIXO
Local _cNum     := SE2->E2_NUM
Local _cParcela := SE2->E2_PARCELA
Local _cFornece := SE2->E2_FORNECE
Local _cLoja    := SE2->E2_LOJA
Local _cTipo    := GetMv("CE_TIPOPA")

private dDatafin := GetMv("MV_DATAFIN") // RICARDO LIMA - 11/01/16

If Alltrim(SE2->E2_TIPO) == "PA" .AND. Alltrim(SE2->E2_ORIGEM) = "SIGAEIC"
	dbSelectArea("SE2")
	dbSetOrder(6)
	If dbSeek( xFilial("SE2") + _cFornece + _cLoja + _cPrefixo + _cNum + _cParcela + _cTipo )
		_lRet := .F.
		Aviso( "Não Permitido" , "Título " + Alltrim(_cTipo) + " de pagamento ao despachante deve ser excluído antes de excluir a PA!!!" , {"Ok"} )
	Endif
Endif

// RICARDO LIMA - 11/01/16
IF SE2->E2_EMISSAO < dDatafin
 _lRet := .F.
 Aviso( "Não Permitido" , "Não é Permitido Excluir Título com data de Emissão Menor que a data do Parametro MV_DATAFIN, Consulte a Controladoria." , {"Ok"} )
ENDIF

RestArea(_aAreaSE2)
RestArea(_aAreaAtu)

Return _lRet
