#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA540.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLOJA540   บAutor  ณGuilherme Santos    บ Data ณ  10/07/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Depuracao automatica de Reservas                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpL1  : Execucao via Job                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGALOJA                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Loja540(lBatch)
Local cAlias	:= "SC0"			//Alias da Tabela de Reservas
Local lContinua	:= .T.				//Controla a exibicao da tela inicial
Local nOpcao	:= 0				//Opcao selecionada na tela inicial
Local oDlg							//Objeto da Tela Inicial
DEFAULT lBatch := .F.				//Processamento via Job

dbSelectArea(cAlias)
If !lBatch
	While lContinua
		DEFINE MSDIALOG oDlg FROM  96,   9 TO 240,592 TITLE STR0001 PIXEL		//"Rec lculo dos Saldos"
		@ 11, 6 TO 52, 287 LABEL "" OF oDlg  PIXEL
		@ 24, 15 SAY STR0002 SIZE 268, 8 OF oDlg PIXEL		//"Este programa tem como objetivo eliminar automaticamente as reservas com prazo de validade vencida."
		DEFINE SBUTTON FROM 55, 224 TYPE 1 ACTION (oDlg:End(), nOpcao := 1) ENABLE OF oDlg
		DEFINE SBUTTON FROM 55, 254 TYPE 2 ACTION (oDlg:End()) ENABLE OF oDlg
		ACTIVATE MSDIALOG oDlg
		If nOpcao == 1
			Processa({|lEnd| FA430Process(@lEnd, cAlias, lBatch)}, STR0003, STR0004,.F.)	//"Depuracao de Reservas"###"Depurando reservas ..."
		EndIf
		lContinua := .F.
	End
Else
	ConOut(STR0004)		//"Depurando reservas ..."
	FA430Process(.F., cAlias, lBatch)
	ConOut(STR0005)		//"Depura็ใo de reservas efetuada com sucesso."
EndIf

Return Nil