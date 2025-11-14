// …ÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕÕª
// ∫ Versao ∫ 33     ∫
// »ÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕÕº

#include "Protheus.ch"
#include "VEIVM130.CH"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥ VEIVM130 ≥ Autor ≥  Andre Luis Almeida   ≥ Data ≥ 15/09/09 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Consulta / Movimentacao de Tarefas                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Veiculos                                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function VEIVM130(_cNumAte,cFilAtend)
Local aObjects   := {} , aInfo := {}, aPos := {}, nCntFor
Local aSizeHalf  := MsAdvSize(.t.)
Local nTime      := 50 // Default 50 segundos
Private cNumAte  := ""
Private cStatus  := STR0003 // Em Aberto ( Pendente + Aprovado com restricoes )
Private aStatus  := {STR0002,STR0003,STR0004,STR0005,STR0006,STR0007,STR0008} // Todos / Em Aberto ( Pendente + Aprovado com restricoes ) / Pendente / Aprovado com restricoes / Aprovado / Rejeitado / Deletado pelo Usuario
Private cTipDat  := STR0009 // Solicitacao
Private aTipDat  := {STR0009,STR0010} // Solicitacao / Execucao
Private dDatIni  := ctod("")
Private dDatFin  := dDataBase
Private aTarefas := {}
Private oBR_BRAN := LoadBitmap( GetResources(), "BR_BRANCO")	// Vetor em branco
Private oBR_VERM := LoadBitmap( GetResources(), "BR_VERMELHO")	// Pendente
Private oBR_VERD := LoadBitmap( GetResources(), "BR_VERDE")		// Aprovado
Private oBR_AMAR := LoadBitmap( GetResources(), "BR_AMARELO")	// Aprovado com restricoes
Private oBR_PRET := LoadBitmap( GetResources(), "BR_PRETO")		// Rejeitado
Private oBR_LARA := LoadBitmap( GetResources(), "BR_LARANJA")	// Deletado pelo Usuario
Private oBR_PINK := LoadBitmap( GetResources(), "BR_PINK")		// Pre-Pendente
Private lBotExec := .f.
Private lVisualAte := .f. 
Private cFilAte := ""
Private lPrePen := GetNewPar("MV_TARPREP","N") == "S"

If lPrepen
	aStatus  := {STR0002,STR0003,STR0004,STR0047,STR0005,STR0006,STR0007,STR0008} // Todos / Em Aberto ( Pendente + Aprovado com restricoes ) / Pendente / Aprovado com restricoes / Aprovado / Rejeitado / Deletado pelo Usuario
Endif

Default _cNumAte := space(TamSx3("VV9_NUMATE")[1])
Default cFilAtend := space(TamSx3("VV9_FILIAL")[1])
                                                    
cNumAte := _cNumAte
cFilAte := cFilAtend
lVisualAte := !Empty(_cNumAte) // Deixa Alterar(EXECUTAR) o registro quando nao for visualizado apartir do Atendimento
If lVisualAte
	cStatus := STR0002 // Todos
EndIf
aInfo := { aSizeHalf[ 1 ], aSizeHalf[ 2 ],aSizeHalf[ 3 ] ,aSizeHalf[ 4 ], 3, 3 } // Tamanho total da tela
AAdd( aObjects, { 0, 13, .T., .f. } )
AAdd( aObjects, { 0,  0, .T., .T. } )
AAdd( aObjects, { 0, 10, .T., .f. } )
aPos := MsObjSize( aInfo, aObjects )
dyc := (aPos[1,4] - aPos[1,2])
dyc2 := (aPos[1,4] - aPos[1,2]) / 6 // step horizontal
dyc3 := dyc2
dyc4 := (aPos[1,4] - aPos[1,2]) // step horizontal
_nSpc := 40
_nLarg := dyc2 - _nSpc - 10
nBtnSize := 40
DbSelectArea("VAX")
DbSelectArea("VAY")
FS_FILTRO(0)
// ########################################################################
// # Montagem da tela com informacoes fixas                               #
// ########################################################################
DEFINE MSDIALOG oMovTarefas FROM aSizeHalf[7],0 TO aSizeHalf[6],aSizeHalf[5] TITLE STR0001 OF oMainWnd PIXEL // Consulta/Movimentacao de Tarefas
// Linha 1

oSay00 := TSay():New(aPos[1,1]+1,aPos[1,2]+3,{|| STR0046 },oMovTarefas,,,,,,.t.,CLR_BLUE,,_nSpc,8)  // Filial Atendimento
@ aPos[1,1],aPos[1,2]+32 MSGET oFilAte VAR cFilAte F3 "SM0_01" SIZE 43,8 OF oMovTarefas PIXEL WHEN !lVisualAte
oFilAte:bGotFocus   := {|| oTimeS:lActive := .f. }
oFilAte:bLostFocus  := {|| oTimeS:lActive := .t. }

oSay01 := TSay():New(aPos[1,1]+1,aPos[1,2]+83,{|| STR0011 },oMovTarefas,,,,,,.t.,CLR_BLUE,,_nSpc,8)  // Atendimento
@ aPos[1,1],aPos[1,2]+116 MSGET oNumAte VAR cNumAte F3 "VV0ATE" SIZE 43,8 OF oMovTarefas PIXEL WHEN !lVisualAte
oNumAte:bGotFocus   := {|| oTimeS:lActive := .f. }
oNumAte:bLostFocus  := {|| oTimeS:lActive := .t. }

oSay02 := TSay():New(aPos[1,1]+1,aPos[1,2]+170,{|| STR0012 },oMovTarefas,,,,,,.t.,CLR_BLUE,,_nSpc,8) // Status
@ aPos[1,1],aPos[1,2]+195 COMBOBOX oStatus VAR cStatus ITEMS aStatus SIZE 150,8 PIXEL OF oMovTarefas
oStatus:bGotFocus   := {|| oTimeS:lActive := .f. }
oStatus:bLostFocus  := {|| oTimeS:lActive := .t. }

oSay03 := TSay():New(aPos[1,1]+1,aPos[1,2]+355,{|| STR0013 },oMovTarefas,,,,,,.t.,CLR_BLUE,,_nSpc,8) // Periodo
@ aPos[1,1],aPos[1,2]+378 COMBOBOX oTipDat VAR cTipDat ITEMS aTipDat SIZE 45,8 PIXEL OF oMovTarefas
oTipDat:bGotFocus   := {|| oTimeS:lActive := .f. }
oTipDat:bLostFocus  := {|| oTimeS:lActive := .t. }

@ aPos[1,1],aPos[1,2]+430 MSGET oDatIni VAR dDatIni SIZE 40,8 OF oMovTarefas PIXEL
oDatIni:bGotFocus   := {|| oTimeS:lActive := .f. }
oDatIni:bLostFocus  := {|| oTimeS:lActive := .t. }   

oSay04 := TSay():New(aPos[1,1]+1,aPos[1,2]+477,{|| STR0014 },oMovTarefas,,,,,,.t.,CLR_BLUE,,_nSpc,8) // ate
@ aPos[1,1],aPos[1,2]+492 MSGET oDatFin VAR dDatFin SIZE 40,8 OF oMovTarefas PIXEL
oDatFin:bGotFocus   := {|| oTimeS:lActive := .f. }
oDatFin:bLostFocus  := {|| oTimeS:lActive := .t. }         

if cVersao == "P10"
	@ aPos[1,1],aPos[1,2]+dyc2+dyc2+dyc2+dyc2+dyc2 + _nSpc + _nLarg - nBtnSize + 15 BUTTON oBotFiltrar PROMPT (STR0015) OF oMovTarefas SIZE 30,10 PIXEL ACTION FS_FILTRO(1) // Filtrar
Else
	@ aPos[1,1],aPos[1,2]+dyc2+dyc2+dyc2+dyc2+dyc2 + _nSpc + _nLarg - nBtnSize + 30 BUTTON oBotFiltrar PROMPT (STR0015) OF oMovTarefas SIZE 20,10 PIXEL ACTION FS_FILTRO(1) // Filtrar
Endif
// Linha 2
// Atendimento / Tarefa / Status / Solicitante / Valor Solicitado / Executor / Valor Liberado / Observacao                                                                                                                                                                                                  

@ aPos[2,1],aPos[2,2] LISTBOX oLbTarefas FIELDS HEADER (""),STR0046,(STR0011),(STR0016),(STR0012),(STR0017),(STR0026),(STR0018),(STR0019),(STR0045),(STR0022) COLSIZES 0.015 * dyc, 0.06 * dyc, 0.25 * dyc, 0.20 * dyc, 0.20 * dyc, 0.10 * dyc, 0.20 * dyc, 0.10 * dyc ,0.10 * dyc , 0.40 * dyc , 0.40 * dyc  SIZE aPos[2,4] - aPos[2,2], aPos[2,3] - aPos[2,1] OF oMovTarefas ON CHANGE FS_BOTEXEC(left(aTarefas[oLbTarefas:nAt,4],1)) ON DBLCLICK ( IIf(!lVisualAte,FS_ATENDIM(aTarefas[oLbTarefas:nAt,2],aTarefas[oLbTarefas:nAt,12]),.t.) ) PIXEL
oLbTarefas:SetArray(aTarefas)
oLbTarefas:bLine := { || { aTarefas[oLbTarefas:nAt,1],;
aTarefas[oLbTarefas:nAt,12],;
aTarefas[oLbTarefas:nAt,2],;
aTarefas[oLbTarefas:nAt,3],;
substr(aTarefas[oLbTarefas:nAt,4],5),;
aTarefas[oLbTarefas:nAt,5],;
FG_AlinVlrs(Transform(aTarefas[oLbTarefas:nAt,6],"@E 999,999,999.99")),;
aTarefas[oLbTarefas:nAt,7],;
FG_AlinVlrs(Transform(aTarefas[oLbTarefas:nAt,8],"@E 999,999,999.99")),;
Transform(aTarefas[oLbTarefas:nAt,11],"@D"),;
aTarefas[oLbTarefas:nAt,9]}}
// Linha 3
If lPrePen
	@ aPos[3,1]+3,008 BITMAP oBran RESOURCE "BR_PINK" OF oMovTarefas NOBORDER SIZE 10,10 PIXEL
	oSay05 := TSay():New(aPos[3,1]+3,018,{|| STR0047 },oMovTarefas,,,,,,.t.,CLR_BLUE,,100,8) // PrÈ-Pendente
Endif
@ aPos[3,1]+3,058 BITMAP oBran RESOURCE "BR_VERMELHO" OF oMovTarefas NOBORDER SIZE 10,10 PIXEL
oSay05 := TSay():New(aPos[3,1]+3,068,{|| STR0004 },oMovTarefas,,,,,,.t.,CLR_BLUE,,100,8) // Pendente
@ aPos[3,1]+3,098 BITMAP oAmar RESOURCE "BR_AMARELO" OF oMovTarefas NOBORDER SIZE 10,10 PIXEL
oSay06 := TSay():New(aPos[3,1]+3,108,{|| STR0005 },oMovTarefas,,,,,,.t.,CLR_BLUE,,100,8) // Aprovado com restricoes
@ aPos[3,1]+3,178 BITMAP oVerd RESOURCE "BR_VERDE" OF oMovTarefas NOBORDER SIZE 10,10 PIXEL
oSay07 := TSay():New(aPos[3,1]+3,188,{|| STR0006 },oMovTarefas,,,,,,.t.,CLR_BLUE,,100,8) // Aprovado
@ aPos[3,1]+3,228 BITMAP oPret RESOURCE "BR_PRETO" OF oMovTarefas NOBORDER SIZE 10,10 PIXEL
oSay08 := TSay():New(aPos[3,1]+3,238,{|| STR0007 },oMovTarefas,,,,,,.t.,CLR_BLUE,,100,8) // Rejeitado
@ aPos[3,1]+3,278 BITMAP oPret RESOURCE "BR_LARANJA" OF oMovTarefas NOBORDER SIZE 10,10 PIXEL
oSay09 := TSay():New(aPos[3,1]+3,288,{|| STR0008 },oMovTarefas,,,,,,.t.,CLR_BLUE,,100,8) // Deletado pelo Usuario

if cVersao == "P10"
	If VAX->(FieldPos("VAX_VOLTAR")) <> 0 // Verifica existencia do campo para poder VOLTAR a execucao da Tarefa
		@ aPos[3,1]+2,aPos[3,2]+dyc2+dyc2+dyc2+dyc2+ _nSpc + _nLarg - nBtnSize + 5 BUTTON oBotVolt PROMPT (STR0035) OF oMovTarefas SIZE nBtnSize,10 PIXEL ACTION FS_VOLTAR(aTarefas[oLbTarefas:nAt,10],aTarefas[oLbTarefas:nAt,12]) WHEN ( !lVisualAte .and. aTarefas[oLbTarefas:nAt,1] <> oBR_VERM ) // Volta Execucao
	EndIf
	@ aPos[3,1]+2,aPos[3,2]+dyc2+dyc2+dyc2+dyc2+(dyc2/2) + _nSpc + _nLarg - nBtnSize + 5 BUTTON oBotExec PROMPT (STR0020) OF oMovTarefas SIZE nBtnSize,10 PIXEL ACTION FS_EXECUTAR(aTarefas[oLbTarefas:nAt,10],aTarefas[oLbTarefas:nAt,12]) WHEN ( !lVisualAte .and. lBotExec ) // Executar
	@ aPos[3,1]+2,aPos[3,2]+dyc2+dyc2+dyc2+dyc2+dyc2 + _nSpc + _nLarg - nBtnSize + 5 BUTTON oBotSAIR PROMPT (STR0025) OF oMovTarefas SIZE nBtnSize,10 PIXEL ACTION oMovTarefas:End() // SAIR
Else
	If VAX->(FieldPos("VAX_VOLTAR")) <> 0 // Verifica existencia do campo para poder VOLTAR a execucao da Tarefa
		@ aPos[3,1]+2,aPos[3,2]+dyc2+dyc2+dyc2+dyc2+ _nSpc + _nLarg - nBtnSize + 20 BUTTON oBotExec PROMPT (STR0035) OF oMovTarefas SIZE 42,10 PIXEL ACTION FS_VOLTAR(aTarefas[oLbTarefas:nAt,10],aTarefas[oLbTarefas:nAt,12]) WHEN ( !lVisualAte .and. aTarefas[oLbTarefas:nAt,1] <> oBR_VERM ) // Volta Execucao
	EndIf
	@ aPos[3,1]+2,aPos[3,2]+dyc2+dyc2+dyc2+dyc2+(dyc2/2) + _nSpc + _nLarg - nBtnSize + 25 BUTTON oBotExec PROMPT (STR0020) OF oMovTarefas SIZE 31,10 PIXEL ACTION FS_EXECUTAR(aTarefas[oLbTarefas:nAt,10],aTarefas[oLbTarefas:nAt,12]) WHEN ( !lVisualAte .and. lBotExec ) // Executar
	@ aPos[3,1]+2,aPos[3,2]+dyc2+dyc2+dyc2+dyc2+dyc2 + _nSpc + _nLarg - nBtnSize + 20 BUTTON oBotSAIR PROMPT (STR0025) OF oMovTarefas SIZE 31,10 PIXEL ACTION oMovTarefas:End() // SAIR
Endif
@ aPos[3,1]-3,350 TO aPos[3,1]+15,408 LABEL (" "+STR0033+" ") OF oMovTarefas PIXEL // Refresh Tela
@ aPos[3,1]+3,359 MSGET oTime VAR nTime PICTURE("99") VALID(nTime>=1.and.nTime<=99,oTimeS:NINTERVAL:=(1000*nTime),oTimeS:lActive:=.t.) SIZE 15,06 OF oMovTarefas PIXEL COLOR CLR_BLUE
oSay04 := TSay():New(aPos[3,1]+5,375,{|| STR0034 },oMovTarefas,,,,,,.t.,CLR_BLUE,,_nSpc,8) // segundos
oTime:bGotFocus   := {|| oTimeS:lActive := .f. }
oTime:bLostFocus  := {|| oTimeS:lActive := .t. }
DEFINE TIMER oTimeS INTERVAL (1000*nTime) ACTION FS_FILTRO(1) OF oMovTarefas
oTimeS:lActive := .t.
ACTIVATE MSDIALOG oMovTarefas
DbSelectArea("VV9")
Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥FS_BOTEXEC≥ Autor ≥  Andre Luis Almeida   ≥ Data ≥ 15/09/09 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Refresh no Botao Executar                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_BOTEXEC(_cTp)
lBotExec := .f.
If _cTp $ "02" // 0-Pendente / 2-Aprovado com restricoes
	lBotExec := .t.
EndIf
oBotExec:Refresh()
oBotExec:SetFocus()
oLbTarefas:SetFocus()
oLbTarefas:Refresh()
Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥FS_FILTRO ≥ Autor ≥  Andre Luis Almeida   ≥ Data ≥ 15/09/09 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Filtra Tarefas                                             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_FILTRO(_nTp)
Local ni         := 0
Local cQuery     := ""
Local cQAlVAY    := "SQLVAYX"
Local oTp        := oBR_BRAN
Local cTarefas   := ""
Local cAuxStat   := ""
Local nCont      := 0
Local aFilAtu    := FWArrFilAtu() // carrega os dados da Filial logada ( Grupo de Empresa / Empresa / Filial ) 
Local aSM0       := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. ) // Levanta todas as Filiais da Empresa logada (vetor utilizado no FOR das Filiais)
Local cFilBkp    := cFilAnt
Local oSqlHlp    := DMS_SqlHelper():New()
aTarefas := {}
cConcat := oSqlHlp:Concat({"'%'", "VAY3.VAY_CODTAR", "'%'"})

if Empty(cFilAte)
	For nCont := 1 to Len(aSM0)
	    cFilAnt := aSM0[nCont]

		If !lPrePen

			cQuery := "SELECT VAY.VAY_STATUS , VAY.VAY_NUMIDE , VAY.VAY_CODTAR , "
			cQuery += "VAY.VAY_DATSOL , VAY.VAY_HORSOL , VAY.VAY_USUSOL , VAY.VAY_VALSOL , "
			cQuery += "VAY.VAY_DATEXE , VAY.VAY_HOREXE , VAY.VAY_USUEXE , VAY.VAY_VALLIB , "
			cQuery += "VAY.VAY_OBSTAR , VAY.VAY_SEQTAR , VAY.VAY_DATREA , VAX.VAX_DESTAR   "
			cQuery += "FROM "+RetSqlName("VAY")+" VAY "
			cQuery += "INNER JOIN "+RetSqlName("VAX")+" VAX ON ( VAX.VAX_FILIAL='"+xFilial("VAX")+"' AND VAY.VAY_CODTAR=VAX.VAX_CODTAR AND VAX.D_E_L_E_T_=' ' ) "
			cQuery += "WHERE VAY.VAY_FILIAL='"+xFilial("VAY")+"' AND "
  
		Else

			cQuery := "SELECT VAX_REQTAR, VAY_NUMIDE, VAY.VAY_STATUS , VAY.VAY_NUMIDE , VAY.VAY_CODTAR , "
			cQuery += "VAY.VAY_DATSOL , VAY.VAY_HORSOL , VAY.VAY_USUSOL , VAY.VAY_VALSOL , "
			cQuery += "VAY.VAY_DATEXE , VAY.VAY_HOREXE , VAY.VAY_USUEXE , VAY.VAY_VALLIB , VAY.VAY_OBSTAR , VAY.VAY_SEQTAR , VAY.VAY_DATREA , VAX.VAX_DESTAR , "
			cQuery += "( SELECT CASE WHEN MIN(VAY3.VAY_DATEXE) is null THEN 'ERRADO' ELSE MIN(VAY3.VAY_DATEXE) END FROM "+RetSqlName("VAY")+" VAY3 WHERE VAY_FILIAL = VAY.VAY_FILIAL AND VAY3.VAY_NUMIDE = VAY.VAY_NUMIDE AND VAY3.VAY_STATUS <> '4' AND VAX_REQTAR like "+cConcat+" ) as PREPEN "
			cQuery += "FROM "+RetSqlName("VAX")+" VAX "
			cQuery += "INNER JOIN "+RetSqlName("VAY")+" VAY ON VAY_FILIAL = '"+xFilial("VAY")+"' AND VAY_CODTAR = VAX_CODTAR AND VAY.D_E_L_E_T_ = ' '  "
			cQuery += "WHERE VAX_FILIAL = '"+xFilial("VAX")+"' AND VAX.D_E_L_E_T_ = ' ' AND "
	
        Endif
        
		If !Empty(cNumAte)
			cQuery += 	"VAY.VAY_NUMIDE='"+left(cNumAte+space(20),TamSx3("VAY_NUMIDE")[1])+"' AND "
		EndIf
		If !lVisualAte // Se nao estiver visualizando o atendimento, filtra somente as tarefas referentes ao usuario
			If VAI->(FieldPos("VAI_TAREXE")) <> 0
				VAI->(dbSetOrder(4))
				VAI->(dbSeek(xFilial("VAI")+__cUserID))
				If left(VAI->VAI_TAREXE,1) <> "*"
					cTarefas += "'*'"
					For ni := 1 to (len(VAI->VAI_TAREXE)/7)
						cTarefas += ",'"+substr(VAI->VAI_TAREXE,(ni*7)-6,6)+"'"
					Next
					cQuery += "VAY.VAY_CODTAR IN ("+cTarefas+") AND "
				EndIf
			EndIf
		EndIf
		If cStatus <> STR0002 // Todos
			Do Case
				Case lPrePen .and. cStatus == STR0047 // PrÈ-Pendente
					cQuery += "VAY.VAY_STATUS='0' AND ( SELECT CASE WHEN MIN(VAY3.VAY_DATEXE) is null THEN 'ERRADO' ELSE MIN(VAY3.VAY_DATEXE) END FROM "+RetSqlName("VAY")+" VAY3 WHERE VAY_FILIAL = VAY.VAY_FILIAL AND VAY3.VAY_NUMIDE = VAY.VAY_NUMIDE  AND VAY3.VAY_STATUS <> '4' AND VAX_REQTAR like "+cConcat+" ) = ' ' AND "
				Case lPrePen .and. cStatus == STR0003 // Em Aberto ( Pendente + Aprovado com restricoes )
					cQuery += "VAY.VAY_STATUS IN ('0','2') AND ( SELECT CASE WHEN MIN(VAY3.VAY_DATEXE) is null THEN 'ERRADO' ELSE MIN(VAY3.VAY_DATEXE) END FROM "+RetSqlName("VAY")+" VAY3 WHERE VAY_FILIAL = VAY.VAY_FILIAL AND VAY3.VAY_NUMIDE = VAY.VAY_NUMIDE  AND VAY3.VAY_STATUS <> '4' AND VAX_REQTAR like "+cConcat+" ) <> ' ' AND "
				Case cStatus == STR0003 // Em Aberto ( Pendente + Aprovado com restricoes )
					cQuery += "VAY.VAY_STATUS IN ('0','2') AND "
				Case lPrePen .and. cStatus == STR0004 // Pendente
					cQuery += "VAY.VAY_STATUS='0' AND ( SELECT CASE WHEN MIN(VAY3.VAY_DATEXE) is null THEN 'ERRADO' ELSE MIN(VAY3.VAY_DATEXE) END FROM "+RetSqlName("VAY")+" VAY3 WHERE VAY_FILIAL = VAY.VAY_FILIAL AND VAY3.VAY_NUMIDE = VAY.VAY_NUMIDE  AND VAY3.VAY_STATUS <> '4' AND VAX_REQTAR like "+cConcat+" ) <> ' ' AND "
				Case cStatus == STR0004 // Pendente
					cQuery += "VAY.VAY_STATUS='0' AND "
				Case cStatus == STR0006 // Aprovado
					cQuery += "VAY.VAY_STATUS='1' AND "
				Case cStatus == STR0005 // Aprovado com restricoes
					cQuery += "VAY.VAY_STATUS='2' AND "
				Case cStatus == STR0007 // Rejeitado
					cQuery += "VAY.VAY_STATUS='3' AND "
				Case cStatus == STR0008 // Deletado pelo Usuario
					cQuery += "VAY.VAY_STATUS='4' AND "
			EndCase
		EndIf
		If cTipDat == STR0009 // Solicitacao
			cQuery += "VAY.VAY_DATSOL>='"+dtos(dDatIni)+"' AND VAY.VAY_DATSOL<='"+dtos(dDatFin)+"' AND "
		ElseIf cTipDat == STR0010 // Execucao
			cQuery += "VAY.VAY_DATEXE>='"+dtos(dDatIni)+"' AND VAY.VAY_DATEXE<='"+dtos(dDatFin)+"' AND "
		EndIf
		cQuery += "VAY.D_E_L_E_T_=' ' ORDER BY VAY.VAY_NUMIDE , VAY.VAY_CODTAR"

		If Select(cQAlVAY) > 0
		  ( cQAlVAY )->( DbCloseArea() )
		EndIf
		
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVAY , .F., .T. )
		While !( cQAlVAY )->( Eof() )
			oTp      := oBR_BRAN
			cAuxStat := ""
			Do Case
				Case lPrePen .and. ( cQAlVAY )->( VAY_STATUS ) == "0"	.and. Empty( ( cQAlVAY )->PREPEN )	// PrÈ-Pendente
					oTp      := oBR_PINK
					cAuxStat := STR0047 // PrÈ-Pendente
				Case ( cQAlVAY )->( VAY_STATUS ) == "0"	// Pendente
					oTp      := oBR_VERM
					cAuxStat := STR0004 // Pendente
				Case ( cQAlVAY )->( VAY_STATUS ) == "1"	// Aprovado
					oTp      := oBR_VERD
					cAuxStat := STR0006 // Aprovado
				Case ( cQAlVAY )->( VAY_STATUS ) == "2"	// Aprovado com restricoes
					oTp      := oBR_AMAR
					cAuxStat := STR0005 // Aprovado com restricoes
				Case ( cQAlVAY )->( VAY_STATUS ) == "3"	// Rejeitado
					oTp      := oBR_PRET
					cAuxStat := STR0007 // Rejeitado
				Case ( cQAlVAY )->( VAY_STATUS ) == "4"	// Deletado pelo Usuario
					oTp      := oBR_LARA
					cAuxStat := STR0008 // Deletado pelo Usuario
			EndCase
			AAdd( aTarefas , { oTp , ;
			( cQAlVAY )->( VAY_NUMIDE ) , ;
			( cQAlVAY )->( VAY_CODTAR )+" - "+( cQAlVAY )->( VAX_DESTAR ) , ;
			( cQAlVAY )->( VAY_STATUS )+" - "+cAuxStat , ;
			Transform(stod(( cQAlVAY )->( VAY_DATSOL )),"@D")+" "+Transform(( cQAlVAY )->( VAY_HORSOL ),"@R 99:99")+STR0027+" - "+( cQAlVAY )->( VAY_USUSOL ),( cQAlVAY )->( VAY_VALSOL ) , ;
			Transform(stod(( cQAlVAY )->( VAY_DATEXE )),"@D")+" "+Transform(( cQAlVAY )->( VAY_HOREXE ),"@R 99:99")+STR0027+" - "+( cQAlVAY )->( VAY_USUEXE ) , ; 
			( cQAlVAY )->( VAY_VALLIB ) , ;
			( cQAlVAY )->( VAY_OBSTAR ) , ;
			( cQAlVAY )->( VAY_SEQTAR ) ,;
			transform(stod(( cQAlVAY )->( VAY_DATREA )),"@D"), cFilAnt })
			( cQAlVAY )->( DbSkip() )
		EndDo
		( cQAlVAY )->( dbCloseArea() )
	Next
Else

 	If !lPrePen
 	
		cQuery := "SELECT VAY.VAY_STATUS , VAY.VAY_NUMIDE , VAY.VAY_CODTAR , "
		cQuery += "VAY.VAY_DATSOL , VAY.VAY_HORSOL , VAY.VAY_USUSOL , VAY.VAY_VALSOL , "
		cQuery += "VAY.VAY_DATEXE , VAY.VAY_HOREXE , VAY.VAY_USUEXE , VAY.VAY_VALLIB , "
		cQuery += "VAY.VAY_OBSTAR , VAY.VAY_SEQTAR , VAY.VAY_DATREA , VAX.VAX_DESTAR "
		cQuery += "FROM "+RetSqlName("VAY")+" VAY "
		cQuery += "INNER JOIN "+RetSqlName("VAX")+" VAX ON ( VAX.VAX_FILIAL='"+xFilial("VAX")+"' AND VAY.VAY_CODTAR=VAX.VAX_CODTAR AND VAX.D_E_L_E_T_=' ' ) "
		cQuery += "WHERE VAY.VAY_FILIAL='"+cFilAte+"' AND "
	
	Else
	
		cQuery := "SELECT VAX_REQTAR, VAY_NUMIDE, VAY.VAY_STATUS , VAY.VAY_NUMIDE , VAY.VAY_CODTAR , "
		cQuery += "VAY.VAY_DATSOL , VAY.VAY_HORSOL , VAY.VAY_USUSOL , VAY.VAY_VALSOL , "
		cQuery += "VAY.VAY_DATEXE , VAY.VAY_HOREXE , VAY.VAY_USUEXE , VAY.VAY_VALLIB , VAY.VAY_OBSTAR , VAY.VAY_SEQTAR , VAY.VAY_DATREA , VAX.VAX_DESTAR , "
		cQuery += "( SELECT CASE WHEN MIN(VAY3.VAY_DATEXE) is null THEN 'ERRADO' ELSE MIN(VAY3.VAY_DATEXE) END FROM "+RetSqlName("VAY")+" VAY3 WHERE VAY_FILIAL = VAY.VAY_FILIAL AND VAY3.VAY_NUMIDE = VAY.VAY_NUMIDE AND VAY3.VAY_STATUS <> '4' AND VAX_REQTAR like "+cConcat+" ) as PREPEN "
		cQuery += "FROM "+RetSqlName("VAX")+" VAX "
		cQuery += "INNER JOIN "+RetSqlName("VAY")+" VAY ON VAY_FILIAL = '"+xFilial("VAY")+"' AND VAY_CODTAR = VAX_CODTAR AND VAY.D_E_L_E_T_ = ' '  "
		cQuery += "WHERE VAX_FILIAL = '"+xFilial("VAX")+"' AND VAX.D_E_L_E_T_ = ' ' AND "

    Endif
    
	If !Empty(cNumAte)
		cQuery += 	"VAY.VAY_NUMIDE='"+left(cNumAte+space(20),TamSx3("VAY_NUMIDE")[1])+"' AND "
	EndIf
	If !lVisualAte // Se nao estiver visualizando o atendimento, filtra somente as tarefas referentes ao usuario
		If VAI->(FieldPos("VAI_TAREXE")) <> 0
			VAI->(dbSetOrder(4))
			VAI->(dbSeek(xFilial("VAI")+__cUserID))
			If left(VAI->VAI_TAREXE,1) <> "*"
				cTarefas += "'*'"
				For ni := 1 to (len(VAI->VAI_TAREXE)/7)
					cTarefas += ",'"+substr(VAI->VAI_TAREXE,(ni*7)-6,6)+"'"
				Next
				cQuery += "VAY.VAY_CODTAR IN ("+cTarefas+") AND "
			EndIf
		EndIf
	EndIf
	If cStatus <> STR0002 // Todos
		Do Case
			Case lPrePen .and. cStatus == STR0047 // PrÈ-Pendente
				cQuery += "VAY.VAY_STATUS='0' AND ( SELECT CASE WHEN MIN(VAY3.VAY_DATEXE) is null THEN 'ERRADO' ELSE MIN(VAY3.VAY_DATEXE) END FROM "+RetSqlName("VAY")+" VAY3 WHERE VAY_FILIAL = VAY.VAY_FILIAL AND VAY3.VAY_NUMIDE = VAY.VAY_NUMIDE  AND VAY3.VAY_STATUS <> '4' AND VAX_REQTAR like "+cConcat+" ) = ' ' AND "
			Case lPrePen .and. cStatus == STR0003 // Em Aberto ( Pendente + Aprovado com restricoes )
				cQuery += "VAY.VAY_STATUS IN ('0','2') AND ( SELECT CASE WHEN MIN(VAY3.VAY_DATEXE) is null THEN 'ERRADO' ELSE MIN(VAY3.VAY_DATEXE) END FROM "+RetSqlName("VAY")+" VAY3 WHERE VAY_FILIAL = VAY.VAY_FILIAL AND VAY3.VAY_NUMIDE = VAY.VAY_NUMIDE  AND VAY3.VAY_STATUS <> '4' AND VAX_REQTAR like "+cConcat+" ) <> ' ' AND "
			Case cStatus == STR0003 // Em Aberto ( Pendente + Aprovado com restricoes )
				cQuery += "VAY.VAY_STATUS IN ('0','2') AND "
			Case lPrePen .and. cStatus == STR0004 // Pendente
				cQuery += "VAY.VAY_STATUS='0' AND ( SELECT CASE WHEN MIN(VAY3.VAY_DATEXE) is null THEN 'ERRADO' ELSE MIN(VAY3.VAY_DATEXE) END FROM "+RetSqlName("VAY")+" VAY3 WHERE VAY_FILIAL = VAY.VAY_FILIAL AND VAY3.VAY_NUMIDE = VAY.VAY_NUMIDE  AND VAY3.VAY_STATUS <> '4' AND VAX_REQTAR like "+cConcat+" ) <> ' ' AND "
			Case cStatus == STR0004 // Pendente
				cQuery += "VAY.VAY_STATUS='0' AND "
			Case cStatus == STR0006 // Aprovado
				cQuery += "VAY.VAY_STATUS='1' AND "
			Case cStatus == STR0005 // Aprovado com restricoes
				cQuery += "VAY.VAY_STATUS='2' AND "
			Case cStatus == STR0007 // Rejeitado
				cQuery += "VAY.VAY_STATUS='3' AND "
			Case cStatus == STR0008 // Deletado pelo Usuario
				cQuery += "VAY.VAY_STATUS='4' AND "
		EndCase
	EndIf
	If cTipDat == STR0009 // Solicitacao
		cQuery += "VAY.VAY_DATSOL>='"+dtos(dDatIni)+"' AND VAY.VAY_DATSOL<='"+dtos(dDatFin)+"' AND "
	ElseIf cTipDat == STR0010 // Execucao
		cQuery += "VAY.VAY_DATEXE>='"+dtos(dDatIni)+"' AND VAY.VAY_DATEXE<='"+dtos(dDatFin)+"' AND "
	EndIf
	cQuery += "VAY.D_E_L_E_T_=' '"   
	If Select(cQAlVAY) > 0
	  ( cQAlVAY )->( DbCloseArea() )
	EndIf
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVAY , .F., .T. )
	While !( cQAlVAY )->( Eof() )
		oTp      := oBR_BRAN
		cAuxStat := ""
		Do Case
			Case lPrePen .and. ( cQAlVAY )->( VAY_STATUS ) == "0"	.and. Empty( ( cQAlVAY )->( PREPEN ) )	// PrÈ-Pendente
				oTp      := oBR_PINK
				cAuxStat := STR0047 // PrÈ-Pendente
			Case ( cQAlVAY )->( VAY_STATUS ) == "0"	// Pendente
				oTp      := oBR_VERM
				cAuxStat := STR0004 // Pendente
			Case ( cQAlVAY )->( VAY_STATUS ) == "1"	// Aprovado
				oTp      := oBR_VERD
				cAuxStat := STR0006 // Aprovado
			Case ( cQAlVAY )->( VAY_STATUS ) == "2"	// Aprovado com restricoes
				oTp      := oBR_AMAR
				cAuxStat := STR0005 // Aprovado com restricoes
			Case ( cQAlVAY )->( VAY_STATUS ) == "3"	// Rejeitado
				oTp      := oBR_PRET
				cAuxStat := STR0007 // Rejeitado
			Case ( cQAlVAY )->( VAY_STATUS ) == "4"	// Deletado pelo Usuario
				oTp      := oBR_LARA
				cAuxStat := STR0008 // Deletado pelo Usuario
		EndCase
		AAdd( aTarefas , { oTp , ;
		( cQAlVAY )->( VAY_NUMIDE ) , ;
		( cQAlVAY )->( VAY_CODTAR )+" - "+( cQAlVAY )->( VAX_DESTAR ) , ;
		( cQAlVAY )->( VAY_STATUS )+" - "+cAuxStat , ;
		Transform(stod(( cQAlVAY )->( VAY_DATSOL )),"@D")+" "+Transform(( cQAlVAY )->( VAY_HORSOL ),"@R 99:99")+STR0027+" - "+( cQAlVAY )->( VAY_USUSOL ),( cQAlVAY )->( VAY_VALSOL ) , ;
		Transform(stod(( cQAlVAY )->( VAY_DATEXE )),"@D")+" "+Transform(( cQAlVAY )->( VAY_HOREXE ),"@R 99:99")+STR0027+" - "+( cQAlVAY )->( VAY_USUEXE ) , ; 
		( cQAlVAY )->( VAY_VALLIB ) , ;
		( cQAlVAY )->( VAY_OBSTAR ) , ;
		( cQAlVAY )->( VAY_SEQTAR ) ,;
		transform(stod(( cQAlVAY )->( VAY_DATREA )),"@D"), cFilAte })
		( cQAlVAY )->( DbSkip() )
	EndDo
	( cQAlVAY )->( dbCloseArea() )
Endif		
If len(aTarefas) <= 0
	AAdd( aTarefas , {oTp,"","",space(10),"",0,"",0,"","",stod(""),""} )
EndIf
If _nTp > 0
	oLbTarefas:nAt := 1
	oLbTarefas:SetArray(aTarefas)
	oLbTarefas:bLine := { || { aTarefas[oLbTarefas:nAt,1],;
	aTarefas[oLbTarefas:nAt,12],;
	aTarefas[oLbTarefas:nAt,2],;
	aTarefas[oLbTarefas:nAt,3],;
	substr(aTarefas[oLbTarefas:nAt,4],5),;
	aTarefas[oLbTarefas:nAt,5],;
	FG_AlinVlrs(Transform(aTarefas[oLbTarefas:nAt,6],"@E 999,999,999.99")),;
	aTarefas[oLbTarefas:nAt,7],;
	FG_AlinVlrs(Transform(aTarefas[oLbTarefas:nAt,8],"@E 999,999,999.99")),;
	Transform(aTarefas[oLbTarefas:nAt,11],"@D"),;
	aTarefas[oLbTarefas:nAt,9]}}
	FS_BOTEXEC(left(aTarefas[1,4],1))
EndIf           

cFilAnt := cFilBkp

Return()

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥FS_ATENDIM≥ Autor ≥  Andre Luis Almeida   ≥ Data ≥ 15/09/09 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Visualiza Atendimento                                      ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_ATENDIM(_cAtend,cFilAtend)  
Local cFilBkp   := cFilAnt
Private Inclui  := .f. // Variavel INTERNA utilizada no VEIVM011
Private Altera  := .f. // Variavel INTERNA utilizada no VEIVM011
Private lEmiNfi := .t. // Variavel INTERNA utilizada no VEIVM011
Private lNegPag := .t. // Variavel INTERNA utilizada no VEIVM011
Private lLibVei := .f. // Variavel INTERNA utilizada no VEIVM011
Private lAutFat := .f. // Variavel INTERNA utilizada no VEIVM011
Private _lVerBotoes := .f. // Variavel INTERNA utilizada no VEIVM011
Private cCampo := ""
Private nOpc := 2
Private bFiltraBrw := {|| Nil}
Private aCampos := {}
Private cCadastro := (STR0011) //  Atendimento
Private aNewBot := {}
Private aRotina := {{"","PesqV011", 0, 1},;
{"","ATEND011", 0, 2},;
{"","ATEND011", 0, 3},;
{"","ATEND011", 0, 4},;
{"","ATEND011", 0, 5}}
If !Empty(_cAtend)
	cFilAnt := cFilAtend
	DbSelectArea("VV9")
	DbSetOrder(1)
	If DbSeek( xFilial("VV9") + left(_cAtend,TamSx3("VV9_NUMATE")[1]) )
		If !FM_PILHA("VEIXX002") .and. !FM_PILHA("VEIXX030")
			VEIXX002(NIL,NIL,NIL,2,)
		EndIf
	EndIf
	cFilAnt := cFilBkp
EndIf
Return()

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥FS_EXECUTAR≥ Autor ≥  Andre Luis Almeida  ≥ Data ≥ 15/09/09 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Executa Tarefa                                             ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_EXECUTAR(cSeqTar,cFilAtend)
Local cRStatus    := STR0006 // Aprovado
Local aRStatus    := {STR0006,STR0005,STR0007} // Aprovado / Aprovado com restricoes / Rejeitado
Local nRValLib    := 0
Local nRValSol    := 0
Local cRObsTar    := space(TamSX3("VAY_OBSTAR")[1])
Local dDtRealiz   := ctod("")
Local nPos        := 0
Local ni          := 0
Local cTp         := "0"
Local lOk         := .f.
Local nRecVVA     := 0
Local cQuery      := ""
Local cSQLVVA     := "SQLVVA"
Local cQAlVAY     := "SQLVAY"
Local aTarAtend   := {} // Tarefas do Atendimento
Local lVAX_BLQAPR := ( VAX->(FieldPos("VAX_BLQAPR")) > 0 )   
Local cBkpFil     := cFilAnt
Local lW_DATREA   := .t.
Local dR_DATREA   := ctod("")
Default cFilAtend := xFilial("VAY")

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("VAY_DATREA") 
	If !Empty(SX3->X3_WHEN)
		lW_DATREA := &(SX3->X3_WHEN)
	EndIf
	If !Empty(SX3->X3_RELACAO)
		dR_DATREA := &(SX3->X3_RELACAO)
	EndIf
EndIf
DbSelectArea("VAY")

if !Empty(cFilAtend)
	cFilAnt := cFilAtend
Endif

If !Empty(cSeqTar)
	DbSelectArea("VAY")
	DbSetOrder(1)
	If DbSeek( xFilial("VAY") + cSeqTar ) // Posciona na Tarefa a ser executada
		nRValSol :=	VAY->VAY_VALSOL
		If VAY->VAY_STATUS == "2"
			cRStatus := STR0005 // Aprovado com restricoes
			nRValLib :=	VAY->VAY_VALLIB
		EndIf
		cRObsTar  := VAY->VAY_OBSTAR
		dDtRealiz := VAY->VAY_DATREA
		If Empty(dDtRealiz) .and. !Empty(dR_DATREA)
			dDtRealiz := dR_DATREA
		EndIf
		// Levantar Tarefas no Atendimento //
		If lVAX_BLQAPR
			cQuery := "SELECT VAY.VAY_CODTAR , VAY.VAY_STATUS , VAY.VAY_VALSOL , VAY.VAY_VALLIB , VAX.VAX_TARBLQ , VAX.VAX_TIPPAG , VAX.VAX_REQTAR , VAX.VAX_BLQENT , VAX.VAX_BLQAPR FROM "+RetSqlName("VAY")+" VAY , "+RetSqlName("VAX")+" VAX "
		Else
			cQuery := "SELECT VAY.VAY_CODTAR , VAY.VAY_STATUS , VAY.VAY_VALSOL , VAY.VAY_VALLIB , VAX.VAX_TARBLQ , VAX.VAX_TIPPAG , VAX.VAX_REQTAR , VAX.VAX_BLQENT FROM "+RetSqlName("VAY")+" VAY , "+RetSqlName("VAX")+" VAX "
		EndIf		
		cQuery += "WHERE VAY.VAY_FILIAL='"+xFilial("VAY")+"' AND VAY.VAY_NUMIDE='"+VAY->VAY_NUMIDE+"' AND VAY.VAY_STATUS<>'4' AND VAX.VAX_FILIAL='"+xFilial("VAX")+"' AND VAY.VAY_CODTAR=VAX.VAX_CODTAR AND VAY.D_E_L_E_T_=' ' AND VAX.D_E_L_E_T_=' '"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVAY , .F., .T. )
		While !( cQAlVAY )->( Eof() )
			aadd(aTarAtend,{ ( cQAlVAY )->( VAY_CODTAR ) , ( cQAlVAY )->( VAY_STATUS ) , ( cQAlVAY )->( VAX_TARBLQ ) , ( cQAlVAY )->( VAX_TIPPAG ) , ( cQAlVAY )->( VAX_REQTAR ) , ( cQAlVAY )->( VAY_VALSOL ) , ( cQAlVAY )->( VAY_VALLIB ) , ( cQAlVAY )->( VAX_BLQENT ) , IIf(lVAX_BLQAPR,( cQAlVAY )->( VAX_BLQAPR ),"") })
			( cQAlVAY )->( DbSkip() )
		EndDo
		( cQAlVAY )->( dbCloseArea() )
		DbSelectArea("VAX")
		DbSetOrder(1)
		DbSeek( xFilial("VAX") + VAY->VAY_CODTAR )
		If !Empty(left(VAX->VAX_REQTAR,6))
			// Verificar se a tarefa possui pre requisito //
			For ni := 1 to (len(VAX->VAX_REQTAR)/7)
				If !Empty(substr(VAX->VAX_REQTAR,(ni*7)-6,6))
					nPos := aScan(aTarAtend,{|x| x[1] == substr(VAX->VAX_REQTAR,(ni*7)-6,6) })
					If nPos == 0 .or. !aTarAtend[nPos,2] $ "12" // Diferente de Aprovado / Aprovado com restricoes
						MsgStop(STR0042,STR0032) // Impossivel executar a Tarefa! Existe(m) pre-requisito(s) nao aprovado(s). / Atencao
						cFilAnt := cBkpFil
						Return()
					EndIf
				EndIf
			Next
		EndIf
		If !Empty(VAX->VAX_FUNCAO) // Executa FUNCAO do cadastro de Tarefa
			If "(" $ VAX->VAX_FUNCAO
				&(Alltrim(VAX->VAX_FUNCAO))
			Else
				&(Alltrim(VAX->VAX_FUNCAO)+"()")
			EndIf
		EndIf
		If VAX->VAX_EXEPAD == "1" // Tela Padrao de Tarefa a executar
			DbSelectArea("VAY")
			DbSetOrder(1)
			DbSeek( xFilial("VAY") + cSeqTar )
			DEFINE MSDIALOG oExecPrad FROM 000,000 TO 009,070 TITLE (STR0024+": "+VAX->VAX_CODTAR+" - "+Alltrim(VAX->VAX_DESTAR)) OF oMainWnd // Tarefa a Executar
			@ 004,007 TO 060,270 LABEL (" "+Alltrim(UPPER(UsrRetName(__CUSERID)))+" - "+STR0011+": "+Alltrim(VAY->VAY_NUMIDE)+" ") OF oExecPrad PIXEL // Atendimento
			@ 016,014 SAY STR0021 SIZE 50,08 OF oExecPrad PIXEL COLOR CLR_BLUE // Novo Status
			@ 015,055 COMBOBOX oRStatus VAR cRStatus ITEMS aRStatus VALID IIf(cRStatus<>STR0005,nRValLib:=0,.t.) SIZE 100,8 PIXEL OF oExecPrad // Aprovado com restricoes
			@ 016,157 SAY STR0044 SIZE 50,08 OF oExecPrad PIXEL COLOR CLR_BLUE // Data Realizacao
			@ 015,205 MSGET oDtRealiz VAR dDtRealiz PICTURE "@D" SIZE 60,08 OF oExecPrad PIXEL COLOR CLR_BLUE WHEN lW_DATREA
			@ 030,013 SAY STR0022 SIZE 50,08 OF oExecPrad PIXEL COLOR CLR_BLUE // Observacao
			@ 029,055 MSGET oRObsTar VAR cRObsTar PICTURE "@!" SIZE 209,08 OF oExecPrad PIXEL COLOR CLR_BLUE
			@ 044,013 SAY STR0026 SIZE 50,08 OF oExecPrad PIXEL COLOR CLR_BLUE // Valor Solicitado
			@ 043,055 MSGET oRValSol VAR nRValSol PICTURE "@E 999,999,999.99" SIZE 50,08 OF oExecPrad PIXEL COLOR CLR_BLUE WHEN .f.
			@ 044,115 SAY STR0019 SIZE 50,08 OF oExecPrad PIXEL COLOR CLR_BLUE // Valor Liberado
			@ 043,158 MSGET oRValLib VAR nRValLib VALID ( nRValLib > 0 ) PICTURE "@E 999,999,999.99" SIZE 50,08 OF oExecPrad PIXEL COLOR CLR_BLUE WHEN ( cRStatus == STR0005 )
			@ 044,223 BUTTON oOK PROMPT STR0023 OF oExecPrad SIZE 40,10 PIXEL ACTION (lOk:=.t.,oExecPrad:End()) // OK
			ACTIVATE MSDIALOG oExecPrad CENTER
			If lOk
				If cRStatus == STR0006 // Aprovado
					cTp := "1"
					If VAX->(FieldPos("VAX_LIBERA")) <> 0
						If VAX->VAX_LIBERA <> "0"
							nRecVVA := VVA->(RecNo())
							cQuery := "SELECT VVA.R_E_C_N_O_ VVARECNO FROM "+RetSQLName("VVA")+" VVA WHERE "
							cQuery += "VVA.VVA_FILIAL='"+xFilial("VVA")+"' AND VVA.VVA_NUMTRA='"+left(VAY->VAY_NUMIDE+space(20),TamSx3("VVA_NUMTRA")[1])+"' AND VVA.D_E_L_E_T_=' '"
							dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLVVA , .F. , .T. )
							While !( cSQLVVA )->( Eof() )
								DbSelectArea("VVA")
								DbGoTo(( cSQLVVA )->( VVARECNO ))
								RecLock("VVA",.F.)
								If VAX->VAX_LIBERA == "1" // Liberar para Faturamento
									VVA->VVA_DTLIBF := dDataBase // Data da Liberacao
								ElseIf VAX->VAX_LIBERA == "2" // Liberar para Entrega
									VVA->VVA_DTLIBE := dDataBase // Data da Liberacao
								EndIf
								MsUnlock()
								( cSQLVVA )->( DbSkip() )
							EndDo
							( cSQLVVA )->( dbCloseArea() )
							If nRecVVA > 0
								VVA->(DbGoTo(nRecVVA))
							EndIf
							DbSelectArea("VAY")
						EndIf
					EndIf
				ElseIf cRStatus == STR0005 // Aprovado com restricoes
					cTp := "2"
				ElseIf cRStatus == STR0007 // Rejeitado
					cTp := "3"
				EndIf
				DbSelectArea("VAY")
				RecLock("VAY",.f.)
				VAY->VAY_STATUS := cTp
				VAY->VAY_VALLIB := nRValLib
				VAY->VAY_OBSTAR := cRObsTar   
				if !Empty(dDtRealiz)
					VAY->VAY_DATREA := dDtRealiz
				Else
					VAY->VAY_DATREA := dDatabase
				Endif	
				VAY->VAY_USUEXE := __cUserID
				VAY->VAY_DATEXE := dDataBase
				VAY->VAY_HOREXE := Val(Substr(Time(),1,2)+Substr(Time(),4,2))
				MsUnLock()
			
				// PONTO DE ENTRADA no final depois execuÁ„o da tarefa (aprovaÁ„o ou n„o).
				If ExistBlock("VM130DET")
					ExecBlock("VM130DET",.f.,.f.)
				EndIf
			
			EndIf
		EndIf
		FS_FILTRO(1)
	EndIf
EndIf        

cFilAnt := cBkpFil

Return()

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥ FS_VOLTAR ≥ Autor ≥  Andre Luis Almeida  ≥ Data ≥ 15/09/09 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Volta Execucao da Tarefa                                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_VOLTAR(cSeqTar,cFilAtend)
Local ni      := 0
Local nRecVAX := 0
Local cQuery  := ""
Local cSQLVAX := "SQLVAX"
Local cSQLVAY := "SQLVAY"
Local lVAX_BLQAPR := ( VAX->(FieldPos("VAX_BLQAPR")) > 0 )  
Local cBkpFil     := cFilAnt
Default cFilAtend := xFilial("VAY")

if !Empty(cFilAtend)
	cFilAnt := cFilAtend
Endif

If !Empty(cSeqTar)
	DbSelectArea("VAY")
	DbSetOrder(1)
	If DbSeek( xFilial("VAY") + cSeqTar ) // Posciona na Tarefa a ser executada (VOLTA)
		DbSelectArea("VAX")
		DbSetOrder(1)
		DbSeek( xFilial("VAX") + VAY->VAY_CODTAR )
		If VAX->VAX_VOLTAR <> "1"
			MsgStop(STR0036+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0038,STR0032) // Impossivel voltar a execucao da Tarefa! / Esta tarefa n„o permite voltar a execucao! / Atencao
			cFilAnt := cBkpFil
			Return()
		EndIf
		If lVAX_BLQAPR .and. VAX->VAX_BLQAPR == "1" // Tarefa Bloqueia Faturamento
			VV9->(DbSetOrder(1))
			VV9->(DbSeek(xFilial("VV9")+VAY->VAY_NUMIDE))
			If VV9->VV9_STATUS == "L"
				MsgStop(STR0036+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0043,STR0032) // Impossivel voltar a execucao da Tarefa! / Esta tarefa bloqueia a aprovacao de um Atendimento que ja foi aprovado! / Atencao
				cFilAnt := cBkpFil
				Return()
			EndIf
		EndIf
		If VAX->VAX_TARBLQ == "1" // Tarefa Bloqueia Faturamento
			VV9->(DbSetOrder(1))
			VV9->(DbSeek(xFilial("VV9")+VAY->VAY_NUMIDE))
			If VV9->VV9_STATUS == "F"
				MsgStop(STR0036+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0039,STR0032) // Impossivel voltar a execucao da Tarefa! / Esta tarefa bloqueia a finalizacao de um Atendimento que ja foi finalizado! / Atencao
				cFilAnt := cBkpFil
				Return()
			EndIf
		EndIf
		If VAX->VAX_BLQENT == "1" // Tarefa Bloqueia Entrega
			VVA->(DbSetOrder(1))
			VVA->(DbSeek(xFilial("VVA")+VAY->VAY_NUMIDE))
			While !VVA->(Eof()) .and. VVA->VVA_FILIAL == xFilial("VVA") .and. VVA->VVA_NUMTRA == VAY->VAY_NUMIDE
				If !Empty(VVA->VVA_DTEREA)
					MsgStop(STR0036+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0040,STR0032) // Impossivel voltar a execucao da Tarefa! /	Esta tarefa bloqueia a entrega de um Veiculo que ja foi entregue! / Atencao
					cFilAnt := cBkpFil
					Return()
				EndIf
				VVA->(DbSkip())
			EndDo
		EndIf
		If VAY->VAY_STATUS $ "1/2" // 1=Aprovado / 2=Aprovado com restricoes
			nRecVAX := VAX->(RecNo())
			// Verifica em quais tarefas existe como pre-requisito a Tarefa em questao
			cQuery := "SELECT VAX.R_E_C_N_O_ RECVAX FROM "+RetSqlName("VAX")+" VAX WHERE VAX.VAX_FILIAL='"+xFilial("VAX")+"' AND VAX.VAX_REQTAR LIKE '%"+ VAY->VAY_CODTAR +"%' AND VAX.D_E_L_E_T_=' '"
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLVAX , .F. , .T. )
			While !( cSQLVAX )->( Eof() )
				VAX->(DbGoTo(( cSQLVAX )->( RECVAX )))
				// Verifica se as tarefas que precisam do pre-requisito nao esta Aprovada ou Aprovada com restricoes
				cQuery := "SELECT VAY.R_E_C_N_O_ RECVAY FROM "+RetSqlName("VAY")+" VAY WHERE VAY.VAY_FILIAL='"+xFilial("VAY")+"' AND "
				cQuery += "VAY.VAY_CODTAR='"+VAX->VAX_CODTAR+"' AND VAY.VAY_NUMIDE='"+VAY->VAY_NUMIDE+"' AND VAY.VAY_STATUS IN ('1','2') AND VAY.D_E_L_E_T_=' '"
				If FM_SQL(cQuery) > 0
					VAX->(DbGoTo(nRecVAX))
					MsgStop(STR0036+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0041,STR0032) // Impossivel voltar a execucao da Tarefa! / Existe(m) tarefa(s) Aprovada(s), a(s) qual(is) esta tarefa È pre-requisito. / Atencao
					cFilAnt := cBkpFil
					( cSQLVAX )->( dbCloseArea() )
					Return()
				EndIf
				( cSQLVAX )->( DbSkip() )
			EndDo
			( cSQLVAX )->( dbCloseArea() )
			VAX->(DbGoTo(nRecVAX))
		EndIf
		If !Empty(VAX->VAX_FUNVOL) // Executa (VOLTA) FUNCAO do cadastro de Tarefa
			If "(" $ VAX->VAX_FUNVOL
				&(Alltrim(VAX->VAX_FUNVOL))
			Else
				&(Alltrim(VAX->VAX_FUNVOL)+"()")
			EndIf
		EndIf
		DbSelectArea("VAY")
		RecLock("VAY",.f.)
		VAY->VAY_STATUS := "0" // 0=Pendente
		VAY->VAY_VALLIB := 0
		VAY->VAY_OBSTAR := ""
		VAY->VAY_USUEXE := ""
		VAY->VAY_DATEXE := ctod("")
		VAY->VAY_HOREXE := 0
		MsUnLock()
		FS_FILTRO(1)
	EndIf
EndIf
cFilAnt := cBkpFil

Return()

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥VEIVM130TAR≥ Autor ≥  Andre Luis Almeida  ≥ Data ≥ 15/09/09 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Funcao chamada de dentro do Atendimento                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ _cAtend  = Nro do Atendimento                              ≥±±
±±≥          ≥ _cMoment = 0A - Verifica/Valida Aprovacao                  ≥±±
±±≥          ≥          = 0F - Verifica/Valida Finalizacao                ≥±±
±±≥          ≥          = E  - Verifica/Valida Entrega Veiculo            ≥±±
±±≥          ≥          = 1  - Cria Tarefa na Gravacao do Atendimento     ≥±±
±±≥          ≥          = 2  - Cria Tarefa na Finalizacao do Atendimento  ≥±±
±±≥          ≥          = 3  - Cria Tarefa chamada pelo Usuario (menu F10)≥±±
±±≥          ≥          = 4  - Cria Tarefa no status Pendente Aprovacao   ≥±±
±±≥          ≥          = 5  - Cria Tarefa no status Pre-Aprovado         ≥±±
±±≥          ≥          = 6  - Cria Tarefa no status Aprovado             ≥±±
±±≥          ≥          = 7  - Cria Tarefa na Reserva                     ≥±±
±±≥          ≥          = 8  - Cria Tarefa no Cancelamento da Reserva     ≥±±
±±≥          ≥          = 9  - Cria Tarefa no Cancelamento do Atendimento ≥±±
±±≥          ≥ _cOrigem = 1  - Atendimento Normal 						  ≥±±
±±≥          ≥ 			= 2  - Faturamento Direto                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function VEIVM130TAR(_cAtend,_cMoment,_cOrigem,cFilAtend)
Local aTarAtend := {} // Tarefas do Atendimento
Local aControle := {} // Controle de Tarefas a serem chamadas
Local aVS9SeqTar:= {} // Sequencia Tarefa no VS9
Local oBran   := LoadBitmap( GetResources(), "BR_BRANCO" )
Local oVerd   := LoadBitmap( GetResources(), "BR_VERDE" )
Local oAzul   := LoadBitmap( GetResources(), "BR_AZUL" )
Local lRet    := .t.
Local cTip    := "0"
Local nVlr    := 0
Local nRecVS9 := 0
Local ni      := 0
Local nPos    := 0
Local lOk     := .t.
Local cTSqTar := "" // Todas as Seq.Tarefas
Local cVV1_ESTVEI := "2"
Local lVAX_ESTVEI := ( VAX->(FieldPos("VAX_ESTVEI")) > 0 )
Local lVAX_BLQAPR := ( VAX->(FieldPos("VAX_BLQAPR")) > 0 )
Local cQuery  := ""
Local cQAlVAY := "SQLVAY"
Local cQAlVAX := "SQLVAX"
Local cQAlVV1 := "SQLVV1"
Private aTarPoss := {} // Tarefas Possiveis
Private lMarcarT := .f.
Default _cAtend  := VV0->VV0_NUMTRA // Nro do Atendimento
Default _cMoment := "0F"
Default _cOrigem := "1"
Default cFilAtend := xFilial("VAY")

DbSelectArea("VAX")
If lVAX_ESTVEI
	DbSelectArea("VV1")
	// Levanta o Estado do Veiculo ( Novo / Usado ) //
	cVV1_ESTVEI := "0"
	cQuery := "SELECT VV1.VV1_ESTVEI FROM "+RetSqlName("VV1")+" VV1 , "+RetSqlName("VVA")+" VVA WHERE "
	cQuery += "VVA.VVA_FILIAL='"+xFilial("VVA")+"' AND VVA.VVA_NUMTRA='"+left(_cAtend+space(20),TamSx3("VVA_NUMTRA")[1])+"' AND VVA.D_E_L_E_T_=' ' AND "
	cQuery += "VV1.VV1_FILIAL='"+xFilial("VV1")+"' AND VV1.VV1_CHAINT=VVA.VVA_CHAINT AND VV1.D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVV1 , .F., .T. )
	If !( cQAlVV1 )->( Eof() )
		cVV1_ESTVEI := ( cQAlVV1 )->( VV1_ESTVEI )
	EndIf
	( cQAlVV1 )->( dbCloseArea() )
EndIf

DbSelectArea("VAY")
// Levantar Tarefas no Atendimento //
If lVAX_BLQAPR
	cQuery := "SELECT VAY.VAY_CODTAR , VAY.VAY_STATUS , VAY.VAY_VALSOL , VAY.VAY_VALLIB , VAX.VAX_TARBLQ , VAX.VAX_TIPPAG , VAX.VAX_REQTAR , VAX.VAX_BLQENT , VAX.VAX_BLQAPR FROM "+RetSqlName("VAY")+" VAY , "+RetSqlName("VAX")+" VAX "
Else
	cQuery := "SELECT VAY.VAY_CODTAR , VAY.VAY_STATUS , VAY.VAY_VALSOL , VAY.VAY_VALLIB , VAX.VAX_TARBLQ , VAX.VAX_TIPPAG , VAX.VAX_REQTAR , VAX.VAX_BLQENT FROM "+RetSqlName("VAY")+" VAY , "+RetSqlName("VAX")+" VAX "
EndIf
cQuery += "WHERE VAY.VAY_FILIAL='"+cFilAtend+"' AND VAY.VAY_NUMIDE='"+left(_cAtend+space(20),TamSx3("VAY_NUMIDE")[1])+"' AND VAY.VAY_STATUS<>'4' AND VAX.VAX_FILIAL='"+xFilial("VAX")+"' AND 
if !Empty(_cOrigem)
	cQuery += "VAX.VAX_ORIGEM = '"+_cOrigem+"' AND "
Endif
cQuery += "VAY.VAY_CODTAR=VAX.VAX_CODTAR AND VAY.D_E_L_E_T_=' ' AND VAX.D_E_L_E_T_=' '"
 
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVAY , .F., .T. )
While !( cQAlVAY )->( Eof() )           
   	aadd(aTarAtend,{ ( cQAlVAY )->( VAY_CODTAR ) , ( cQAlVAY )->( VAY_STATUS ) , ( cQAlVAY )->( VAX_TARBLQ ) , ( cQAlVAY )->( VAX_TIPPAG ) , ( cQAlVAY )->( VAX_REQTAR ) , ( cQAlVAY )->( VAY_VALSOL ) , ( cQAlVAY )->( VAY_VALLIB ) , ( cQAlVAY )->( VAX_BLQENT ) , IIf(lVAX_BLQAPR,( cQAlVAY )->( VAX_BLQAPR ),"0") })
	( cQAlVAY )->( DbSkip() )
EndDo
( cQAlVAY )->( dbCloseArea() )
//
If _cMoment == "0A" .or. _cMoment == "0F" .or. _cMoment == "E"
//////////////////////////////////////////////////////////////////////////////
// Verifica/Valida: 0A - Aprovacao / 0F - Finalizacao / E - Entrega Veiculo //
//////////////////////////////////////////////////////////////////////////////
// Validar todas as tarefas do Atendimento quando existem Tarefas com restricoes ( BLOQUEIA Aprovacao ou Finalizacao? 1=SIM )
	For ni := 1 to len(aTarAtend)
		// Tarefa:   BLOQUEIA Aprovacao?   ou   BLOQUEIA Finalizacao?   ou   BLOQUEIA Entrega?    1=SIM
		If ( _cMoment == "0A" .and. aTarAtend[ni,9] == "1" ) .or. ( _cMoment == "0F" .and. aTarAtend[ni,3] == "1" ) .or. ( _cMoment == "E" .and. aTarAtend[ni,8] == "1" ) 
			If aTarAtend[ni,2] $ "03" .or. ( aTarAtend[ni,2]=="2" .and. aTarAtend[ni,6]<aTarAtend[ni,7] ) // Pendente / Rejeitado / Aprovado com restricoes
				lRet := .f.
				MsgStop(STR0031,STR0032) // Existe(m) tarefa(s) NAO Aprovada(s) para o Atendimento. Impossivel continuar! / Atencao
				VEIVM130(_cAtend,cFilAtend)
				Exit
			EndIf
		EndIf
	Next
Else
	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Criacao ( 1-Gravacao / 2-Finalizacao / 3-Pelo Usuario / 4-Pendente Aprovacao / 5-Pre-Aprovado / 6-Aprovado / 7-Reserva / 8-Cancela Reserva / 9-Cancela Atendimento ) //
	//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Levanta todas as Tarefas Possiveis //
	cQuery := "SELECT VAX.VAX_CODTAR , VAX.VAX_CONDCH , VAX.VAX_REQTAR, VAX.VAX_OBRIGA , VAX.VAX_TIPPAG , VAX.VAX_DESTAR , VAX.VAX_BLQENT "
	If lVAX_BLQAPR
		cQuery += ", VAX.VAX_BLQAPR "
	EndIf
	cQuery += "FROM "+RetSqlName("VAX")+" VAX WHERE VAX.VAX_FILIAL='"+xFilial("VAX")+"' AND VAX.VAX_CHAMAD='"+_cMoment+"' AND "
	if !Empty(_cOrigem)
		cQuery += "VAX.VAX_ORIGEM = '"+_cOrigem+"' AND "
	Endif
	If lVAX_ESTVEI
		cQuery += "VAX.VAX_ESTVEI IN ('"+cVV1_ESTVEI+"','2') AND "
	EndIf
	cQuery += "VAX.D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVAX , .F., .T. )
	While !( cQAlVAX )->( Eof() )
		nPos := aScan(aTarAtend,{|x| x[1] == ( cQAlVAX )->( VAX_CODTAR ) })
		If nPos == 0
			aadd(aControle,{ ( cQAlVAX )->( VAX_CODTAR ) })
		EndIf
		( cQAlVAX )->( DbSkip() )
	EndDo
	( cQAlVAX )->( dbGoTop() )
	While !( cQAlVAX )->( Eof() )
		If !Empty( ( cQAlVAX )->( VAX_CONDCH ) ) // Verifica se existe a funcao ( Condicao da Chamada )
			If "(" $ ( cQAlVAX )->( VAX_CONDCH )
				If !(&(Alltrim(( cQAlVAX )->( VAX_CONDCH ))))// Executa Funcao de Condicao da Chamada para geracao da Tarefa
					( cQAlVAX )->( DbSkip() )
					Loop
				EndIf
			Else
				If !(&(Alltrim(( cQAlVAX )->( VAX_CONDCH ))+"()")) // Executa Funcao de Condicao da Chamada para geracao da Tarefa
					( cQAlVAX )->( DbSkip() )
					Loop
				EndIf
			EndIf
		EndIf
		nPos := aScan(aTarAtend,{|x| x[1] == ( cQAlVAX )->( VAX_CODTAR ) })
		If nPos == 0
			lOk := .t.
			If !Empty(left(( cQAlVAX )->( VAX_REQTAR ),6))
				// Verificar se a tarefa possui pre requisito, caso todos os pre requisitos estiverem ok, colocar no vetor //
				For ni := 1 to (len(( cQAlVAX )->( VAX_REQTAR ))/7)
					nPos := aScan(aTarAtend,{|x| x[1] == substr(( cQAlVAX )->( VAX_REQTAR ),(ni*7)-6,6) })
					If nPos > 0
						If !aTarAtend[nPos,2] $ "12" // Diferente de Aprovado / Aprovado com restricoes
							lOk := .f.
							Exit
						EndIf
					Else // Valida se ainda vai ser chamada a TAREFA //
						nPos := aScan(aControle,{|x| x[1] == substr(( cQAlVAX )->( VAX_REQTAR ),(ni*7)-6,6) })
						If nPos > 0
							lOk := .f.
							Exit
						EndIf
					EndIf
				Next
			EndIf
			If lOk
				cTip := "0"
				If ( cQAlVAX )->( VAX_OBRIGA ) == "1" // Obrigatorio
					cTip := "2"
				EndIf
				nVlr := 0
				nRecVS9 := 0 // Verificar VS9 ---> "2" Obrigatorio (quando relacionado ao VS9) //
				dbSelectArea("VS9")
				dbSetOrder(1)
				if dbSeek(xFilial("VS9")+left(_cAtend+space(30),len(VS9->VS9_NUMIDE))+"V"+( cQAlVAX )->( VAX_TIPPAG ))
					nVlr := VS9->VS9_VALPAG
					nRecVS9 := VS9->(RecNo())
				EndIf
				If Empty((cQAlVAX )->( VAX_TIPPAG )) .or. (!Empty((cQAlVAX )->( VAX_TIPPAG)) .and. nRecVS9 > 0)
					aadd(aTarPoss,{ cTip , ( cQAlVAX )->( VAX_CODTAR ) , ( cQAlVAX )->( VAX_DESTAR ) , nVlr , nRecVS9 })
					aadd(aTarAtend,{ ( cQAlVAX )->( VAX_CODTAR ) , cTip , "0" , "  " , "" , nVlr , nVlr , ( cQAlVAX )->( VAX_BLQENT ) , IIf(lVAX_BLQAPR,( cQAlVAX )->( VAX_BLQAPR ),"") })
				EndIf
			EndIf
		EndIf
		( cQAlVAX )->( DbSkip() )
	EndDo
	( cQAlVAX )->( dbCloseArea() )
	If len(aTarPoss) > 0
		lOk := .f.
		DEFINE MSDIALOG oTarPossiv FROM 000,000 TO 025,090 TITLE STR0024 OF oMainWnd // Tarefa a Executar
		@ 003,003 LISTBOX oLbTarPossi FIELDS HEADER (""),(STR0024) COLSIZES 10,200 SIZE 350,165 OF oTarPossiv ON DBLCLICK ( FS_DBLCLICK(oLbTarPossi:nAt) ) PIXEL
		oLbTarPossi:SetArray(aTarPoss)
		oLbTarPossi:bLine := { || { IIf(aTarPoss[oLbTarPossi:nAt,1]=="0",oBran,IIf(aTarPoss[oLbTarPossi:nAt,1]=="1",oVerd,oAzul)),aTarPoss[oLbTarPossi:nAt,2]+" - "+aTarPoss[oLbTarPossi:nAt,3] }}
		oLbTarPossi:bHeaderClick := {|oObj,nCol| IIf( nCol==1 , ( lMarcarT := !lMarcarT , FS_DBLCLICK(0) ) ,Nil) , }
		@ 168,003 TO 186,283 LABEL (" "+STR0016+" ") OF oTarPossiv PIXEL // Tarefa
		@ 176,015 BITMAP oBranLeg RESOURCE "BR_BRANCO" OF oTarPossiv NOBORDER SIZE 10,10 PIXEL
		@ 176,025 SAY STR0028 SIZE 110,08 OF oTarPossiv PIXEL COLOR CLR_BLUE // Nao selecionada
		@ 176,110 BITMAP oVerdLeg RESOURCE "BR_VERDE" OF oTarPossiv NOBORDER SIZE 10,10 PIXEL
		@ 176,120 SAY STR0029 SIZE 110,08 OF oTarPossiv PIXEL COLOR CLR_BLUE // Selecionada
		@ 176,205 BITMAP oAzulLeg RESOURCE "BR_AZUL" OF oTarPossiv NOBORDER SIZE 10,10 PIXEL
		@ 176,215 SAY STR0030 SIZE 110,08 OF oTarPossiv PIXEL COLOR CLR_BLUE // Obrigatoria
		DEFINE SBUTTON FROM 173,290 TYPE 1 ACTION (lOk:=.t.,oTarPossiv:End()) ENABLE OF oTarPossiv PIXEL // OK
		DEFINE SBUTTON FROM 173,324 TYPE 2 ACTION (oTarPossiv:End()) ENABLE OF oTarPossiv PIXEL // Cancela
		ACTIVATE MSDIALOG oTarPossiv CENTER
		For ni := 1 to len(aTarPoss)
			If ( lOk .and. aTarPoss[ni,1] == "1" ) .or. aTarPoss[ni,1] == "2" // 1-Selecionado pelo usuario / 2-Obrigatorio (relacionado ao VS9)
				DbSelectArea("VAY")
				RecLock("VAY",.t.)
				VAY->VAY_FILIAL := xFilial("VAY")
				VAY->VAY_SEQTAR := GetSXENum("VAY","VAY_SEQTAR")
				VAY->VAY_CODTAR := aTarPoss[ni,2]
				VAY->VAY_NUMIDE := _cAtend
				VAY->VAY_STATUS := "0" // Pendente
				VAY->VAY_VALSOL := aTarPoss[ni,4]
				VAY->VAY_USUSOL := __cUserID
				VAY->VAY_DATSOL := dDataBase
				VAY->VAY_HORSOL := Val(Substr(Time(),1,2)+Substr(Time(),4,2))
				ConfirmSx8()
				MsUnLock()
				cTSqTar += VAY->VAY_SEQTAR+"/"
				If VS9->(FieldPos("VS9_SEQTAR")) <> 0
					If aTarPoss[ni,5] > 0 // Alterar o VS9 (Relacionamento com o VAY)
						DbSelectArea("VS9")
						DbGoto(aTarPoss[ni,5])
						RecLock("VS9",.f.)
						VS9->VS9_SEQTAR := VAY->VAY_SEQTAR
						MsUnLock()
					EndIf
				EndIf
			EndIf
		Next
	Else
		If _cMoment == "3"//chamada pelo usuario. - Atendimento Novo.
			MsgInfo(STR0037,STR0032) // N„o existe tarefa cadastrada para o usuario! / Atencao
		EndIf
	EndIf
	If VS9->(FieldPos("VS9_SEQTAR")) <> 0
		dbSelectArea("VS9")
		dbSetOrder(1)
		dbSeek(xFilial("VS9")+left(_cAtend+space(30),len(VS9->VS9_NUMIDE))+"V")
		While !Eof() .and. xFilial("VS9") == VS9->VS9_FILIAL .and. left(_cAtend+space(30),len(VS9->VS9_NUMIDE)) == VS9->VS9_NUMIDE .and. "V" == VS9->VS9_TIPOPE
			If !Empty(VS9->VS9_SEQTAR)
				aAdd(aVS9SeqTar,{VS9->VS9_SEQTAR})
			EndIf
			DbSkip()
		EndDo
		dbSelectArea("VAY")
		dbSetOrder(3)
		dbSeek(xFilial("VAY")+left(_cAtend+space(30),len(VAY->VAY_NUMIDE)))
		While !Eof() .and. xFilial("VAY") == VAY->VAY_FILIAL .and. left(_cAtend+space(30),len(VAY->VAY_NUMIDE)) == VAY->VAY_NUMIDE
			If !Empty(VAY->VAY_SEQTAR) .and. !( VAY->VAY_SEQTAR $ cTSqTar )
				dbSelectArea("VAX")
				dbSetOrder(1)
				dbSeek(xFilial("VAX")+VAY->VAY_CODTAR)
				If !Empty(VAX->VAX_TIPPAG)
					If aScan(aVS9SeqTar,{|x| x[1] == VAY->VAY_SEQTAR }) <= 0
						DbSelectArea("VAY")
						RecLock("VAY",.f.)
						VAY->VAY_STATUS := "4" // Deletado pelo Usuario
						MsUnLock()
					EndIf
				EndIf
				DbSelectArea("VAY")
			EndIf
			DbSkip()
		EndDo
	EndIf
EndIf
DbSelectArea("VS9")
if lRet 
	// PONTO DE ENTRADA logo apÛs ter inserido nova tarefa.
	If ExistBlock("VM130AIT")
		ExecBlock("VM130AIT",.f.,.f.)
	EndIf
Endif	
Return(lRet)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥FS_DBLCLICK≥ Autor ≥  Andre Luis Almeida  ≥ Data ≥ 15/09/09 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Marcar/Desmarcar registros no ListBox das possiveis Tarefas≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Static Function FS_DBLCLICK(nPos)
Local ni := 0
If nPos <> 0 // Individual ( Duplo Click no ListBox )
	If aTarPoss[nPos,1] == "0"
		aTarPoss[nPos,1] := "1"
	ElseIf aTarPoss[nPos,1] == "1"
		aTarPoss[nPos,1] := "0"
	EndIf
Else // Todos ( Marcar/Desmarcar )
	For ni := 1 to len(aTarPoss)
		If aTarPoss[ni,1] <> "2"
			If lMarcarT
				aTarPoss[ni,1] := "1"
			Else
				aTarPoss[ni,1] := "0"
			EndIf
		EndIf
	Next
EndIf
oLbTarPossi:Refresh()
Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funcao    ≥VEIVM130DEL≥ Autor ≥  Andre Luis Almeida  ≥ Data ≥ 05/07/12 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descricao ≥ Funcao chamada de dentro do Atendimento                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ _cAtend  = Nro do Atendimento                              ≥±±
±±≥          ≥ _cStatus = A - Atendimento voltou para Em Aberto           ≥±±
±±≥          ≥          = L - Atendimento voltou para Aprovado            ≥±±
±±≥          ≥          = C - Atendimento foi Cancelado                   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function VEIVM130DEL(_cAtend,_cStatus,cFilAtend)
Local aTarAtend  := {} // Tarefas do Atendimento
Local ni         := 0
Local cQuery     := ""
Local cQAlVAY    := "SQLVAY"
Local cChamadas  := ""
Default _cAtend  := VV9->VV9_NUMATE // Nro do Atendimento
Default _cStatus := ""
Default cFilAtend := xFilial("VAY")

DbSelectArea("VAY")
// Levantar Tarefas do Atendimento //
cQuery := "SELECT VAY.R_E_C_N_O_ AS RECVAY , VAX.VAX_CHAMAD FROM "+RetSqlName("VAY")+" VAY , "+RetSqlName("VAX")+" VAX "
cQuery += "WHERE VAY.VAY_FILIAL='"+cFilAtend+"' AND VAY.VAY_NUMIDE='"+left(_cAtend+space(20),TamSx3("VAY_NUMIDE")[1])+"' AND VAY.VAY_STATUS<>'4' AND VAX.VAX_FILIAL='"+xFilial("VAX")+"' AND VAY.VAY_CODTAR=VAX.VAX_CODTAR AND VAY.D_E_L_E_T_=' ' AND VAX.D_E_L_E_T_=' '"
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVAY , .F., .T. )
While !( cQAlVAY )->( Eof() )
	aadd(aTarAtend,{ ( cQAlVAY )->( VAX_CHAMAD ) , ( cQAlVAY )->( RECVAY ) })
	( cQAlVAY )->( DbSkip() )
EndDo
( cQAlVAY )->( dbCloseArea() )
//
cChamadas := ""
If _cStatus == "A" // Atendimento voltou para Em Aberto
	cChamadas := "1/2/3/4/5/6/7/8/" // 1-Gravacao / 2-Finalizacao / 3-Pelo Usuario / 4-Pendente Aprovacao / 5-Pre-Aprovado / 6-Aprovado / 7-Reserva / 8-Cancela Reserva
ElseIf _cStatus == "L" // Atendimento voltou para Aprovado
	cChamadas := "2/" // 2-Finalizacao
ElseIf _cStatus == "C" // Atendimento foi Cancelado
	cChamadas := "1/2/3/4/5/6/7/8/" // 1-Gravacao / 2-Finalizacao / 3-Pelo Usuario / 4-Pendente Aprovacao / 5-Pre-Aprovado / 6-Aprovado / 7-Reserva / 8-Cancela Reserva
EndIf
If !Empty(cChamadas)
	For ni := 1 to len(aTarAtend)
		If aTarAtend[ni,1] $ cChamadas
			DbSelectArea("VAY")
			DbGoTo(aTarAtend[ni,2])
			RecLock("VAY",.F.)
				VAY->VAY_STATUS := "4" // Deletado pelo Usuario
			MsUnlock()
		EndIf		
	Next
EndIf
Return()
