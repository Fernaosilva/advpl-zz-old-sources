#include "rwmake.ch"       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³ExecBlock ³ ALUFIS26 ³ Autor ³ Luis Alberto          ³ Data ³ 07/11/2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Este programa cadastra os registros de lancamento de apuracao ³±±
±±³          ³do ICMS-tabela CDA, quando o usuario nao incluir essa         ³±±
±±³          ³informacao na digitacao da nf de entrada.Chamado 254612       ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/     
User Function ALUFIS26()        

AxCadastro("CDA","Tabela CDA-Lancamento de apuracao do ICMS") 

Return