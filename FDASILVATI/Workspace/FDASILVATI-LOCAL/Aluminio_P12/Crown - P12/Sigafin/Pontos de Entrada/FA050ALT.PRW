#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FA050ALT ³ Autor ³ Felipe Geraldo - MRC  ³ Data ³ 09/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de Entrada para validacao da alteracao do titulo do  ³±±
±±³          ³ contas a pagar. Nao permite alterar o Centro de Custo	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ponto de entrada padrao.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIN - PROJETO A009/13 SEA - CHAMADO 275364             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³ Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex B.(MRC)³15/01/14³ Chamado 286189 - Projeto Cnab Impostos.         ³±±
±±³            ³        ³ Validação do campos E2_A_MESRF para obrigar o   ³±±
±±³            ³        ³ preenchimento quando foi titulo de imposto.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges ³20/01/15³ Chamado 308922 - Validar a data de vencimento   ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³19/05/15³ Gravacao do campo de vencimento real na         ³±±
±±³            ³        ³ Divergencia, CHAMADO: 322010                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³11/06/15³ Nao altera quando for liberacao de divergencia  ³±±
±±³            ³        ³ CHAMADO: 324010                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FA050ALT()

Local _lRet  := .T.
Local _aArea := GetArea()

If Alltrim(SE2->E2_A_CC) <> Alltrim(M->E2_A_CC)
	_lRet := .F.
	MsgInfo("Não é permitido alterar o Centro de Custo !!!" , "CC - Não Permitido " )
Endif

If (ALLTRIM(M->E2_FORNECE) $ ALLTRIM(GETMV("CE_FORNIMP"))) // Alex Borges - Chamado 286189 - Validações de preenchimento de Campos 
	If Empty(M->E2_A_PERAP)
		_lRet := .F.
		MsgInfo("O campo 'Periodo de Apuração' do Imposto esta em Banco. Favor preencher!!!" , "Periodo de Apuração em Branco" )
	EndIf
	
	If Empty(ALLTRIM(M->E2_A_CODIM))
		_lRet := .F.
		MsgInfo("O campo 'Cod Imposto' esta em Banco. Favor preencher!!!" , "Codigo Imposto em Branco" )
	EndIf
	
	If ALLTRIM(M->E2_FORNECE) = 'ESTADO' .AND. Empty(M->E2_A_TPGAR)
		_lRet := .F.
		MsgInfo("O campo 'Tipo GARE' do Imposto esta em Banco. Favor selecionar uma opção!!!" , "Tipo GARE em Branco" )
	EndIf
EndIf

// Alex Borges - 20/01/15 - 308922
_lRet := u_chkVenc("F",M->E2_VENCTO)

//  RICARDO LIMA - 19/05/15
IF ALTERA .AND. !ALLTRIM(FUNNAME())$ ALLTRIM(GetMv("CE_PROGIMP"))  // RICARDO LIMA - 11/06/15
		DbSelectArea("SZD")
		DbSetOrder(3)
		If DbSeek(xFilial("SZD") + M->E2_NUM + M->E2_PREFIXO + M->E2_PARCELA + M->E2_TIPO + M->E2_FORNECE + M->E2_LOJA) 
			RecLock("SZD",.f.)
				SZD->ZD_VENCREA := M->E2_VENCREA  //  RICARDO LIMA - 19/05/15
			SZD->(MsUnlock())
		endif
ENDIF


RestArea(_aArea)

Return(_lRet)
