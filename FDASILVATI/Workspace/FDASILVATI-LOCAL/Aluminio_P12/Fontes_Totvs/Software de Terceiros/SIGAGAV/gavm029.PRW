#INCLUDE "gavm029.ch"
#include "protheus.ch"
#include "gavm001a.ch" // Include com defines

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GAVM029      ³Autor ³  Alexandre B. Silva  ³Data³ 30/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela para retificacao de apontamentos em aberto            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
//ATENCAO: Utiliza a funcao GVM001Ret (GAVM001)
//         Cuidado ao fazer alteracoes (fonte e gavm001a.ch)

Function GAVM029

Local cPerg := "GVM29A"

Private cFiltroFSL	:= ""
Private cFiltroFSI	:= ""
Private cFiltroFSR	:= ""

Private aIndFSL	  := {}
Private aIndFSI	  := {}
Private aIndFSR	  := {}

Private bFiltroFSL  := {|| FilBrowse( "FSL", @aIndFSL, @cFiltroFSL ) }
Private bFiltroFSI  := {|| FilBrowse( "FSI", @aIndFSI, @cFiltroFSI ) }
Private bFiltroFSR  := {|| FilBrowse( "FSR", @aIndFSR, @cFiltroFSR ) }

Private cCadastro := STR0001 //"Retificação de Apontamentos"
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Variaveis utilizadas para parametros                         ³
³ mv_par01        //  Contrato                                 ³
³ mv_par02        //  Assunto                                  ³  
³ mv_par03        //  Timekeeper De                            ³
³ mv_par04        //  Timekeeper Ate                           ³
³ mv_par05        //  Data De                                  ³
³ mv_par06        //  Data Ate                                 ³  
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
If Pergunte(cPerg,.T.)

	If Empty(mv_par01) .and. Empty(mv_par02)
	
		MsgStop(STR0002) //"Informe um contrato ou um assunto"
		
	ElseIf !Empty(mv_par01) .and. !Empty(mv_par02) .and. mv_par01 != GavRecAssu(mv_par02)[2]
		
		MsgStop(STR0003) //"O Assunto indicado não pertence ao contrato."
	
	Else
	
		cFiltroFSL := MontaFilt("FSL")
		cFiltroFSI := MontaFilt("FSI")
		cFiltroFSR := MontaFilt("FSR")
		
		MsAguarde( { || Eval(bFiltroFSL), Eval(bFiltroFSI), Eval(bFiltroFSR) },STR0004) //"Aguarde... Filtrando apontamentos."

		INCLUI := .F. // Para nao ter problemas com inicializadores padrao

		GVM001Ret(" ")
		
		EndFilBrw("FSL",aIndFSL)
		EndFilBrw("FSI",aIndFSI)
		EndFilBrw("FSR",aIndFSR)
		
	EndIf

EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaFilt    ³Autor ³  Alexandre B. Silva  ³Data³ 30/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta expressão de filtro de acordo com os parametros      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function MontaFilt(cAlias)

Local cFiltro := ""

cFiltro := "Empty("+cAlias+"_IDPFAT)" 

If !Empty(mv_par01)
	cFiltro += " .and. " + cAlias + "_CONTRA == '" + mv_par01 + "'"
EndIf

If !Empty(mv_par02)
	cFiltro += " .and. " + cAlias + "_ASSUNT == '" + mv_par02 + "'"
EndIf

cFiltro += " .and. " + cAlias + "_TIMEK >= '" + mv_par03 + "'"
cFiltro += " .and. " + cAlias + "_TIMEK <= '" + mv_par04 + "'"

cFiltro += " .and. dtos(" + cAlias + "_DATA) >= '" + dtos(mv_par05) + "'"
cFiltro += " .and. dtos(" + cAlias + "_DATA) <= '" + dtos(mv_par06) + "'"

Return cFiltro
