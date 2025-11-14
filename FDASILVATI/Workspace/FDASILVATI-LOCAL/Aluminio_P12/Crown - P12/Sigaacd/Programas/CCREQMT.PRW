#include "apvt100.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CCREQMT   ³AUTOR: ³ Sandro                ³DATA: ³ 22/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Rotina chamada atraves de menu, utilizada para a Requisicao³±±
±±³          ³ de Pecas para  as maquinas. Este programa, efetua a chamada³±±
±±³          ³ a Rotina Padrao do ACD (T_ACDV130 - Movimentacao Interna de³±±
±±³          ³ produtos), enviando o parametro "Devolucao Pecas", persona-³±±
±±³          ³ lizando assim a interface com o usuario que esta efetuando ³±±
±±³          ³ a devida movimentacao.                                     ³±±
±±³          ³ OBSERVACOES:                                               ³±±
±±³          ³ - Atentar para a existencia ou manutencao nos pontos de en-³±±
±±³          ³ tradas existentes na func. padrao acima: I130TM (Utilizado,³±±
±±³          ³ para alimentar Turno Padrao), AI130TM, AI130DGR, AI130GMI, ³±± 
±±³          ³ AI130VCB                                                   ³±±
±±³          ³ - PARAMETROS:                                              ³±±
±±³          ³ MV_CCTMRMQ: TM utilizada para a Requisicao das Pecas       ³±±
±±³          ³ MV_TURNOTP: Tipo de Turno (1) - Turnos 1,2,3               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ SIGAACD                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Anderson      ³10062008³Cabecalho e Identacao                         ³±±
±±³               ³        ³                                              ³±±
±±³ Alberto       ³15/04/09³Desbloquear as etiquetas dos produtos que     ³±±
±±³               ³        ³que comecam com codigo 012 e 022.             ³±±
±±³               ³        ³Alteracao necessaria pois depois da aplicacao ³±±
±±³               ³        ³da ultima build o sistema passou a bloquear   ³±±
±±³               ³        ³a etiqueta apos a requisicao, nao permitindo  ³±±
±±³               ³        ³que uma etiqueta possa ser requisitada mais   ³±±
±±³               ³        ³de uma vez.                                   ³±±
±±³ Alberto       ³29/04/09³Criado parametro para informar os codigos dos ³±±
±±³               ³        ³produtos que deverao ser bloqueados.          ³±±
±±³ Alberto       ³07/07/09³Desabilitado o desbloqueio das etiquetas pois ³±±
±±³               ³        ³o desbloqueio passou a ser feito pelo ponto   ³±±
±±³               ³        ³de entrada AV130AVL no programa CRCXFUN.      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ³ÁÄÄÄÄÄÄÄ³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alex Borges   ³12/01/18³ Chamado 362811. Protheus 12. Alteração na    ³±±
±±³               ³        ³ chamada da função.                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
User Function CCREQMT() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama programa de movimentacao interna para RF³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACDV130("Requisicao Pecas")

Return