#include "rwmake.ch"   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ F290FIL  ³ Autor ³ Luiz Cesar            ³ Data ³ 07.11.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada para filtrar titulos na geracao de        ³±±
±±³          ³ fatura de pagamentos.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFIN                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ BOPS ³  Motivo da Alteracao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov   ³29/09/08 ³ BOPS ³ Nao considerar divergencias.          ³±±
±±³***********************************************************************³±±
±±³Michele Silva *05/01/12 *233766* Exclusão do tratamento por prefixo    ³±±
±±³									deixando apenas o tratamento da		  ³±±
±±³									divergencia.						  ³±± 
±±³***********************************************************************³±±
±±³ Alex Borges  *16/01/14 *286189* Melhoria atraves do projeto CNAB      ³±± 
±±³				 *         *      * impostos para que o usuario possa     ³±± 
±±³				 *         *      * filtrar tambem por Data Vencimento.   ³±± 
±±³***********************************************************************³±±
±±³ Luis Alberto *23/12/14 *279402* Correcao no filtro apos atualizacao  ³±± 
±±³				 *         *      * da build.                             ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

User Function F290fil()

Local    _cfiltro    := " "
Local   nOpc         := 0
Private oVenctoDe 
Private dVenctoDe    := Ctod(Space(8))
Private oVenctoAte 
Private dVenctoAte   := Ctod(Space(8))

//Abre tela para filtrar por data de vencimento - Alex Borges MRC - Chamado 286189.
@ 150,10 to 260,250 DIALOG oDlg TITLE "Filtrar por Data de Vencimento"
@ 010,010 SAY "Data Vencto De:  "
@ 025,010 SAY "Data Vencto Ate: "
@ 010,070 GET dVenctoDe
@ 025,070 GET dVenctoAte

@ 40,40  BUTTON "&Filtrar"        SIZE 40,14 ACTION (nOpc:=1, oDlg:End()) 
@ 40,82  BUTTON "&Ignorar Filtro" SIZE 40,14 ACTION ( oDlg:End())         

ACTIVATE DIALOG oDlg CENTERED
//Filtra por vencimento ou nao
If nOpc = 1
    //Alberto 23/12/14-Correcao no filtro apos atualizacao da build
	_cfiltro := "E2_DIVERG <> 'S' AND E2_VENCTO >= '"+dtos(dVenctoDe)+"' AND E2_VENCTO <= '"+dtos(dVenctoAte)+"' " 
Else
	_cfiltro := "E2_DIVERG <> 'S'"
EndIf

  
                                
//Local _cPrefixo := Getmv("CE_PREFTES")    //MLS20120105.e

//if cTipo="RC"		//MLS20120105.e
   //_cfiltro := "SE2->E2_DIVERG <> 'S'"    ////MLS20120105.a    //Comentado - Alex Borges MRC - Projeto CNAB Impostos Chamado 286189.
//elseif cTipo="FT"			//MLS20120105.e
//   _cfiltro :="!E2_PREFIXO$"+"'"+_cPrefixo+"'.and. SE2->E2_DIVERG <> 'S'"  //MLS20120105.e
//endif   						//MLS20120105.e

Return(_cFiltro)  

