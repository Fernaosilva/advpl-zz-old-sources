#include "rwmake.ch"
#include "kexr360.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXR360   บAutor  ณTI1469 - Paulo Felixบ Data ณ  28/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ   Etiquetas de Registro de Inventario                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico projeto Kodak                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณPaulo Felix ณ06/09/00ณXXXXXXณO formato de etiquetas de inventario foi  ณฑฑ
ฑฑณ			   ณ		ณ	   ณsubstituido pelo formato de relatorio, comณฑฑ
ฑฑณ			   ณ		ณ	   ณimpressao sequencial disposto em colunas. ณฑฑ
ฑฑณ 		   ณ		ณ	   ณSupressao do campo data de saida e imple- ณฑฑ
ฑฑณ			   ณ		ณ	   ณmentacao do campo "valor de precificacao".ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณKelly Lopes ณ20/01/01ณXXXXXXณAcerto dos filtros; inclusao de Quebra porณฑฑ
ฑฑณ			   ณ		ณ	   ณfilial e total geral; inclusao do parame- ณฑฑ
ฑฑณ			   ณ		ณ	   ณtro "Salta Pag Por Filial?".o em colunas. ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFabio Fongarณ20/05/03ณXXXXXXณAcerto dos filtros: Apenas NAO considera oณฑฑ
ฑฑณ			   ณ		ณ	   ณstatus: AETCF.                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXR360()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณParametros do programa                       ณ
//ณ"Da Filial		?"		"MV_PAR01"        	ณ
//ณ"Ate a Filial	?"		"MV_PAR02"          ณ
//ณ"Do Envelope		?"		"MV_PAR03"          ณ
//ณ"Ate o Envelope  ?"		"MV_PAR04"			ณ
//ณ"Do Vendedor		?"		"MV_PAR05"          ณ
//ณ"Ate o Vendedor  ?"		"MV_PAR06"          ณ
//ณ"Do Cliente		?"		"MV_PAR07"          ณ
//ณ"Ate o Cliente	?"		"MV_PAR08"          ณ
//ณ"Da Loja			?"		"MV_PAR09"          ณ
//ณ"Ate a Loja		?"		"MV_PAR10"          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private ctitulo  := STR001
Private cDesc1   := STR002
Private cDesc2   := STR003
Private cDesc3   := " "
Private cabec1   := STR007
Private cabec2   := " "
Private cString  := "PA1"
Private tamanho  := "G"
Private nomeprog := "KEXR360"
Private cPerg    := "KEX360"
Private cwnrel   := "KEXR360"
Private lContinua:= .T.
Private lEnd     := .F.
Private nLastKey := 0
Private m_pag    := 1
Private li       := 70
Private limite   := 170
Private nTipo    := 15
Private aReturn  := {STR004, 1,STR005, 2, 2, 1, "", 1}
Private aRegs	  := 	{}
Private aTotais  :=	{}	// Matriz que Acumula os Totais

// Inicializa Matriz aTotais
AADD(aTotais,{0,0,0})	//	Totais por Filial - Valor Precificado / Sinal / Qtde. Envelopes
AADD(aTotais,{0,0,0})	//	Totais Gerais     - Valor Precificado / Sinal / Qtde. Envelopes

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AAdd(aRegs,{cPerg,"01",OemToAnsi(STR018),OemToAnsi(STR018),OemToAnsi(STR018),"MV_CH1","C",2,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"02",OemToAnsi(STR019),OemToAnsi(STR019),OemToAnsi(STR019),"MV_CH2","C",2,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","ZZ","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"03",OemToAnsi(STR020),OemToAnsi(STR020),OemToAnsi(STR020),"MV_CH3","C",10,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","PA1",""})
AAdd(aRegs,{cPerg,"04",OemToAnsi(STR021),OemToAnsi(STR021),OemToAnsi(STR021),"MV_CH4","C",10,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","ZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","PA1",""})
AAdd(aRegs,{cPerg,"05",OemToAnsi(STR024),OemToAnsi(STR024),OemToAnsi(STR024),"MV_CH5","C",6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AAdd(aRegs,{cPerg,"06",OemToAnsi(STR025),OemToAnsi(STR025),OemToAnsi(STR025),"MV_CH6","C",6,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","","SA3",""})
AAdd(aRegs,{cPerg,"07",OemToAnsi(STR026),OemToAnsi(STR026),OemToAnsi(STR026),"MV_CH7","C",6,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AAdd(aRegs,{cPerg,"08",OemToAnsi(STR028),OemToAnsi(STR028),OemToAnsi(STR028),"MV_CH8","C",2,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"09",OemToAnsi(STR027),OemToAnsi(STR027),OemToAnsi(STR027),"MV_CH9","C",6,0,0,"G","(mv_par09>=mv_par07)","mv_par09","","","","999999","","","","","","","","","","","","","","","","","","","","","SA1",""})
AAdd(aRegs,{cPerg,"10",OemToAnsi(STR029),OemToAnsi(STR029),OemToAnsi(STR029),"MV_CHA","C",2,0,0,"G","(mv_par10>=mv_par08)","mv_par10","","","","01","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"11",OemToAnsi(STR023),OemToAnsi(STR023),OemToAnsi(STR023),"MV_CHB","N",01,0,0,"C","","mv_par11",OemToAnsi(STR030),OemToAnsi(STR030),OemToAnsi(STR030),"","",OemToAnsi(STR031),OemToAnsi(STR031),OemToAnsi(STR031),"","","","","","","","","","","","","","","","","",""})

ValidPerg(aRegs,cPerg)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros    ณ
//ณ mv_par01	  //	Filial De           ณ
//ณ mv_par02	  //	Filial Ate          ณ
//ณ mv_par03	  //	Envelope De         ณ
//ณ mv_par04	  //	Envelope Ate        ณ
//ณ mv_par05	  //	Vendedor De         ณ
//ณ mv_par06	  //	Vendedor Ate        ณ
//ณ mv_par07	  //	Do Cliente          ณ
//ณ mv_par08	  //	Da Loja             ณ
//ณ mv_par09	  //	Ate o Cliente       ณ
//ณ mv_par10	  //	Ate a Loja          ณ
//ณ mv_par11     //  Salta Pag por Fil.?    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica as perguntas selecionadasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte(cPerg,.F.)               // Pergunta no SX1
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEnvia controle para a funcao SETPRINTณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F., ,.F.,tamanho, , )

If nLastKey == 27
   Return
Endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica Posicao do Formulario na Impressoraณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

RptStatus({|| Kx360Det()})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKX360DET  บAutor  ณTI1469 - Paulo Felixบ Data ณ  03/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ   Impressao dos detalhes do relatorio                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico projeto Kodak                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑณ                         ATUALIZACOES SOFRIDAS                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ           Motivo da Alteracao            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณMagh Moura  ณ17.06.05ณ082583ณNao devera ser impresso no relatorio enve-ณฑฑ
ฑฑณ            ณ        ณ      ณlopes de terceiros que nao estejam mais   ณฑฑ
ฑฑณ            ณ        ณ      ณna loja. (devolvidos)                     ณฑฑ
ฑฑณDanilo Calilณ11.09.06ณ102710ณRetirado o campo PA1_DTAPRE (previsao) e  ณฑฑ
ฑฑณ            ณ        ณ      ณincluido o campo PA1_DTPREC (precificacao)ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Kx360Det()

Local cSitEnv
Local nValor
Local	lPriVez			:=	.T.
Local lPossuiDados	:=	.F.
Private cFilAtu

DbSelectArea("PA1")
DbSetOrder(1)
MsSeek(mv_par01, .T.)
     
SetRegua(LastRec())

While !Eof() .AND. PA1->PA1_FILIAL <= mv_par02   // Filtra Filial

   IncRegua()

	// Filtra Envelope e Vendedor
	If (PA1->PA1_ENVELO 	< 	mv_par03	.OR. 	PA1->PA1_ENVELO 	> 	mv_par04)	.OR.;
		(PA1->PA1_VEND 	< 	mv_par05	.OR. 	PA1->PA1_VEND 		> 	mv_par06)	
		DbSkip()
		Loop
	Endif
   
	// Filtra Cliente
	If	 PA1->PA1_CODCLI+PA1->PA1_LOJA 	< 	mv_par07+mv_par08	.OR.	;
		 PA1->PA1_CODCLI+PA1->PA1_LOJA	> 	mv_par09+mv_par10
		 DbSkip()
		 Loop
	Endif
	
   //
   // Se ja tiver impresso 3 linhas de etiquetas, pula para a proxima pagina
   //
   If li >=50
      cabec(ctitulo, cabec1, cabec2, nomeprog, tamanho, nTipo)
   ENDIF
   
   If lEnd
      // CANCELADO PELO OPERADOR
      @PROW()+1,001 PSAY OemToAnsi(STR022)	 // "Operacao Cancelada pelo Operador"
      Exit
   EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ- A  (faltante)          ณ
	//ณ- E  (enviado a terceiro)ณ
	//ณ- U  (entregue)          ณ
	//ณ- C  (cancelado)         ณ
	//ณ- F  (faturado)          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   If (PA1->PA1_FLGSTA $ "AETCF") .OR. (!Empty(PA1_CLIORG) .AND. PA1_FLGSTA == "N")
      DbSkip()
      LOOP
   Else
      cSitEnv := Posicione("PC6",1,xFilial("PC6")+PA1->PA1_FLGSTA,"PC6_DESCRI")
   ENDIF

	If	lPriVez
		cFilAtu	:=	PA1->PA1_FILIAL	
		lPriVez	:=	.F.
	Endif
   
   nValor := Kx360Val()

//*****************************************************************************************************************************************************************************************************************************
//Fl     Envelope       Cliente                           Situacao              Vl.Precificado     Valor do Sinal     Captacao     Precific.    Data do Inventario     Verificacao                     Visto             
//*****************************************************************************************************************************************************************************************************************************
//00     1234567890     123456 - 12345678901234567890     12345678901234567     999.999.999,99     999.999.999,99     00/00/00     00/00/00     _____/_____/______     [] AUSENTE     [] PRESENTE      ________________________
//
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22

   @ li, 000 PSAY PA1->PA1_FILIAL 		PICTURE "@!"
   @ li, 004 PSAY PA1->PA1_ENVELO 		PICTURE "@!"
   @ li, 015 PSAY PA1->PA1_CODCLI 		PICTURE "@!"
   @ li, 022 PSAY "-"
   @ li, 024 PSAY LEFT(PA1->PA1_NOMCLI,20) PICTURE "@!"
   @ li, 046 PSAY cSitEnv
   @ li, 065 PSAY PA1->PA1_VEND				PICTURE "@!"
   @ li, 078 PSAY nValor         			PICTURE "@E 999,999,999.99"
   @ li, 097 PSAY PA1->PA1_SINAL 			PICTURE "@E 999,999,999.99"
   @ li, 116 PSAY DTOC(PA1->PA1_DTAINC) 	PICTURE "99/99/99"
   @ li, 129 PSAY DTOC(PA1->PA1_DTPREC) PICTURE "99/99/99"
   @ li, 142 PSAY "_____/_____/______     []"
   @ li, 168 PSAY STR016 // ausente
   @ li, 180 PSAY "[]"
   @ li, 183 PSAY STR017 // presente
   @ li, 197 PSAY "_______________________"
   li++
   
   // Totaliza Filial
   aTotais[1,1]	:=	aTotais[1,1]	+	nValor	
   aTotais[1,2]	:=	aTotais[1,2]	+	PA1->PA1_SINAL
	aTotais[1,3]	:=	aTotais[1,3]  	+ 	1
   
	// Total Geral
   aTotais[2,1]	:=	aTotais[2,1]	+	nValor	
   aTotais[2,2]	:=	aTotais[2,2]	+	PA1->PA1_SINAL
	aTotais[2,3]	:=	aTotais[2,3]	+	1

   DbSkip()
   
	If	PA1->PA1_FILIAL	<>		cFilAtu	// Imprime Totais da Filial
		KxSubTot()	// Imprime Total Por Filial
		cFilAtu	:=	PA1->PA1_FILIAL

		If	MV_PAR11	==	1	// Salta Pagina por Filial              
	      cabec(ctitulo, cabec1, cabec2, nomeprog, tamanho, nTipo)
	 	Endif
	Endif		

	lPossuiDados	:=	.T.
End

If	lPossuiDados

	// Imprime Total Geral
	li++
	li++
	If li >=50
	   cabec(ctitulo, cabec1, cabec2, nomeprog, tamanho, nTipo)
	ENDIF
	@ li, 000 PSAY		OemToAnsi(STR034) 	
	@ li, 020 PSAY		OemToAnsi(STR033) 	// Total Envelopes
	@ li, 040 PSAY		aTotais[2,3]			PICTURE "@E 999,999,999"
	@ li, 078 PSAY 	aTotais[2,1]			PICTURE "@E 999,999,999.99"
	@ li, 097 PSAY 	aTotais[2,2]			PICTURE "@E 999,999,999.99"
	
	Roda(0," ",tamanho)
	
Endif

Set Filter To

If aReturn[5] == 1
   Set Printer To
   Commit
   ourspool(cWnrel) //Chamada do Spool de Impressao
Endif

MS_FLUSH() //Libera fila de relatorios em spool

Return

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx360Val |Autor  TI1469 - Paulo Felix | Data   06/09/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Recupera valor do envelope                                 |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Static Function Kx360Val()
Local nVal
Local aArea

nVal  := 0
aArea := GetArea()

//
// Localiza itens do envelope impresso
//
DbSelectArea("PA2")
DbSetOrder(1)
DbGoTop()
MsSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)

While !EOF() .AND. 	PA2->PA2_FILIAL == PA1->PA1_FILIAL .AND. ;
						   PA2->PA2_ENVELO == PA1->PA1_ENVELO .AND. ;
						   PA2->PA2_CLIENT == PA1->PA1_CODCLI .AND. ;
						   PA2->PA2_LOJA   == PA1->PA1_LOJA 

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณQuando o envelope estiver Reutilizado por Cortesia, o valor TOTAL do envelope sera apenas a somatoria ณ
	//ณdos itens referente a Reutilizacao, visto que os demais itens ja foram entregues quando do Faturamentoณ
	//ณdeste envelope. - Kelly, 07/08/03.                                                                                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If PA1->PA1_FLGSTA $ "U|D" // Reutilizado e Producao
		If PA2->PA2_NOTA == "REUTIL"              
		   nVal += (PA2->PA2_VRUNIT) * (PA2->PA2_QUANT)
		Endif
	Else
	   nVal += (PA2->PA2_VRUNIT) * (PA2->PA2_QUANT)
	EndIf

   DbSkip()
End         

//
// Recupera a แrea de trabalho anterior
//                                     
RestArea(aArea)

Return(nVal)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKxSubTot  บAutor  ณKelly Christine     บ Data ณ  20/01/2001 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao para Imprimir Sub Total                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico projeto Kodak                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function KxSubTot()

li++
@ li, 000 PSAY		OemToAnsi(STR032) 	
@ li, 015 PSAY		cFilAtu 					PICTURE "@!"
@ li, 020 PSAY		OemToAnsi(STR033) 											// Total Envelopes
@ li, 040 PSAY		aTotais[1,3]				PICTURE "@E 999,999,999"
@ li, 078 PSAY 		aTotais[1,1]				PICTURE "@E 999,999,999.99"
@ li, 097 PSAY 		aTotais[1,2]				PICTURE "@E 999,999,999.99"

aTotais[1,1]	:=	0
aTotais[1,2]	:=	0
aTotais[1,3]	:=	0

li++
li++

Return