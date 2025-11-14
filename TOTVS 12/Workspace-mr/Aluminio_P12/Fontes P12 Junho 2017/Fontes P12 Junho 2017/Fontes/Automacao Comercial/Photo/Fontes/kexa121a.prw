#Include "Kexa121A.ch"
#Include "FiveWin.ch"
#Include "Font.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Kexa121A ³ Autor ³ Ronaldo			    ³ Data ³ 23.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de archiving									      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Kexa121A(void)										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja - Especifico Kodak								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Funcionamento: Esta rotina ira limpar os registros dos arquivos sele- ³±±
±±³ 	 cionados e arquiva-los em copias no diretorio informado.         ³±±
±±³    A estrutura do arquivo de copia e Alias+filial+dia. Ex: PA10123.ARQ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alteracao³ Sigaloja 												  ³±±
±±³  DATA    ³ BOPS ³Prograd.³ALTERACAO                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 		 ³      ³	     ³      									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Kexa121A()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nOpca 	:= 0
Local oFont, oDlgRegua, oDlgTrans
Local nX
Local lOpca  := .T.

Private oAllAcesso
Private lAllAcesso:=.T.
Private oDataIni,oDir

Private cVariavel:=""
Private nCHECKBOX:= 22      // Esta variavel contem o total de CHECKBOX que estao na Tela.
Private oVariavel

Private oCheck1 ,oCheck2 ,oCheck3 ,oCheck4 ,oCheck5 ,oCheck6 ,oCheck7 ,oCheck8
Private oCheck9 ,oCheck10,oCheck11,oCheck12,oCheck13,oCheck14,oCheck15,oCheck16
Private oCheck17,oCheck18,oCheck19,oCheck20,oCheck21,oCheck22

Private lCheck1  := .T.,lCheck2	 := .T.,lCheck3  := .T.,lCheck4	:= .T.,lCheck5  := .T.
Private lCheck6  := .T.,lCheck7	 := .T.,lCheck8  := .T.,lCheck9	:= .T.,lCheck10 := .T.
Private lCheck11 := .T.,lCheck12 := .T.,lCheck13 := .T.,lCheck14 := .T.,lCheck15 := .T.
Private lCheck16 := .T.,lCheck17 := .T.,lCheck18 := .T.,lCheck19 := .T.,lCheck20 := .T.
Private lCheck21 := .T.,lCheck22 := .T.

Private dDataIni := dDatabase-60
Private cDir     := Space(6)
Private cSufixo
Private lAbortPrint := .F.
Private dUlMes := GETMV("MV_ULMES")

Private cRotina := ""
Private aEnvelope := {}
Private cPerg := "KX121A"
Private aRegs := {}
Private nCont := 1, nTam := 1

lCheck21 := IIF(CPAISLOC == "BRA",.F.,lCheck21)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o nivel do usuario, so permitindo se o nivel for 9   ³
//³ou com senha do Administrador ou do superior						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cNivel <> 9
	If MsgYesNo(OemToAnsi(STR001+CHR(13)+STR002),OemToAnsi(STR000))
		//	#DEFINE STR001 "E necessario que o usuario tenha nivel 9 para utilizar esta rotina."
		//	#DEFINE STR002 "Deseja informar a senha do superior ou do Administrador ?"
		//	#DEFINE STR000 "Atenção"	
		IF !KSENHAU(STR003,.F.)		//"Para liberar a utilizacao desta rotina, a senha dever ser do Superior ou do Administrador"
			Return
		EndIf
	Else
		Return
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as Perguntas Selecionadas                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05/f3

AADD(aRegs,{cPerg,"01",STR004,STR004,STR004,"mv_ch1","N",01,0,0,"C","","mv_par01",STR008,STR008,STR008,"","",STR009,STR009,STR009,"","",STR010,STR010,STR010,"","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR005,STR005,STR005,"mv_ch2","N",01,0,0,"C","","mv_par02",STR008,STR008,STR008,"","",STR009,STR009,STR009,"","",STR010,STR010,STR010,"","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",STR006,STR006,STR006,"mv_ch3","N",01,0,0,"C","","mv_par03",STR008,STR008,STR008,"","",STR009,STR009,STR009,"","",STR010,STR010,STR010,"","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04",STR007,STR007,STR007,"mv_ch4","N",01,0,0,"C","","mv_par04",STR011,STR011,STR011,"","",STR009,STR009,STR009,"","",STR010,STR010,STR010,"","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05",STR084,STR084,STR084,"mv_ch5","N",01,0,0,"C","","mv_par05",STR008,STR008,STR008,"","",STR009,STR009,STR009,"","",STR010,STR010,STR010,"","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"06",STR085,STR085,STR085,"mv_ch6","N",01,0,0,"C","","mv_par06",STR008,STR008,STR008,"","",STR009,STR009,STR009,"","",STR010,STR010,STR010,"","","","","","","","","","","","",""})
If cPaisLoc # "BRA"
	AADD(aRegs,{cPerg,"07",STR012,STR012,STR012,"mv_ch7","N",1,0,0,"C","","mv_par07",STR013,STR013,STR013,"","",STR009,STR009,STR009,"","",STR010,STR010,STR010,"","","","","","","","","","","","",""})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01        - Solic. de Compra   ?³	//Baixados, Em aberto, Ambos
//³mv_par02        - Pedidos de Compra  ?³	//Baixados, Em aberto, Ambos
//³mv_par03        - Pedidos de Venda   ?³	//Baixados, Em aberto, Ambos
//³mv_par04        - Comissoes de Venda ?³	//Geradas,  Em aberto, Ambos
//³mv_par05        - Contas a Receber   ?³	//Baixados, Em aberto, Ambos
//³mv_par06        - Contas a Pagar     ?³	//Baixados, Em aberto, Ambos
//³mv_par07        - Guias de Despacho  ?³ 	//Classificadas, Em aberto, ambos
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Validando os parametros no SX1
ValidPerg(aRegs,cPerg)

//Exibe pergunte
Pergunte(cPerg,.T.)

//Sugere o nome do diretorio
cDir := SubStr(Dtos(dDatabase-60),3,6)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela Principal                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgTrans FROM 1,20 TO 330,625 TITLE OemToAnsi(STR014) PIXEL OF oMainWnd		//"Archiving/Limpeza"

DEFINE FONT oFont NAME "Ms Sans Serif" BOLD

@ 7, 130 TO 150, 300 LABEL STR015 OF oDlgTrans 	PIXEL		//"Arquivos"
@ 7,   4 TO 107, 121 LABEL STR016 OF oDlgTrans 	PIXEL		//"Objetivo do Programa"

@ 110, 7  SAY STR017 SIZE 48, 7 OF oDlgTrans PIXEL		//"Data Limite:"
@ 111, 47 MSGET oDataIni Var dDataIni SIZE 36, 9 OF oDlgTrans PIXEL Valid NaoVazio()

@ 125, 7  SAY STR018 SIZE 48, 7 OF oDlgTrans PIXEL		//"Diretorio:"
@ 124, 47 MSGET oDir Var cDir SIZE 36, 9 OF oDlgTrans Picture "NNNNNN" PIXEL Valid NaoVazio()

DEFINE SBUTTON FROM 145,17 TYPE 1 ENABLE OF oDlgTrans ACTION (nOpcA := 1, oDlgTrans:End())

DEFINE SBUTTON FROM 145,47 TYPE 2 ENABLE OF oDlgTrans ACTION (nOpcA := 2, oDlgTrans:End())

DEFINE SBUTTON FROM 145,77 TYPE 5 ENABLE OF oDlgTrans ACTION Pergunte(cPerg)

@  15, 132 CHECKBOX oCheck1  VAR lCheck1  PROMPT OemToAnsi(STR019) SIZE 74,10 OF oDlgTrans PIXEL		//"Envelopes"
@  27, 132 CHECKBOX oCheck2  VAR lCheck2  PROMPT OemToAnsi(STR020) SIZE 74,10 OF oDlgTrans PIXEL		//"Entradas"
@  39, 132 CHECKBOX oCheck3  VAR lCheck3  PROMPT OemToAnsi(STR021) SIZE 74,10 OF oDlgTrans PIXEL		//"Saidas"
@  51, 132 CHECKBOX oCheck4  VAR lCheck4  PROMPT OemToAnsi(STR022) SIZE 74,10 OF oDlgTrans PIXEL		//"Contas a pagar"
@  63, 132 CHECKBOX oCheck5  VAR lCheck5  PROMPT OemToAnsi(STR023) SIZE 74,10 OF oDlgTrans PIXEL		//"Contas a receber"
@  75, 132 CHECKBOX oCheck6  VAR lCheck6  PROMPT OemToAnsi(STR024) SIZE 74,10 OF oDlgTrans PIXEL		//"Controle de cheques"
@  87, 132 CHECKBOX oCheck7  VAR lCheck7  PROMPT OemToAnsi(STR025) SIZE 74,10 OF oDlgTrans PIXEL		//"Guias para terceiros"
@  99, 132 CHECKBOX oCheck8  VAR lCheck8  PROMPT OemToAnsi(STR026) SIZE 74,10 OF oDlgTrans PIXEL		//"Solicitacoes de compras"
@ 111, 132 CHECKBOX oCheck9  VAR lCheck9  PROMPT OemToAnsi(STR027) SIZE 74,10 OF oDlgTrans PIXEL		//"Pedidos de compra"
@ 123, 132 CHECKBOX oCheck10 VAR lCheck10 PROMPT OemToAnsi(STR028) SIZE 74,10 OF oDlgTrans PIXEL		//"Envelopes faltantes"
@ 135, 132 CHECKBOX oCheck11 VAR lCheck11 PROMPT OemToAnsi(STR029) SIZE 74,10 OF oDlgTrans PIXEL		//"Pedidos de venda"

@  15, 220 CHECKBOX oCheck12 VAR lCheck12 PROMPT OemToAnsi(STR030) SIZE 74,10 OF oDlgTrans PIXEL		//"Comissoes de venda"
@  27, 220 CHECKBOX oCheck13 VAR lCheck13 PROMPT OemToAnsi(STR031) SIZE 74,10 OF oDlgTrans PIXEL		//"Orcamentos"
@  39, 220 CHECKBOX oCheck14 VAR lCheck14 PROMPT OemToAnsi(STR032) SIZE 74,10 OF oDlgTrans PIXEL		//"Cadastro de perdas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Guatemala - # Corte de caja / Outros - Arqueo de caja	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc <> "GUA"
   @  51, 220 CHECKBOX oCheck15 VAR lCheck15 PROMPT OemToAnsi(STR033) SIZE 74,10 OF oDlgtrans PIXEL		//"Batimento de caixa"
Else
   @  51, 220 CHECKBOX oCheck15 VAR lCheck15 PROMPT OemToAnsi(STR089) SIZE 74,10 OF oDlgtrans PIXEL		//"Corte de caja"
Endif
@  63, 220 CHECKBOX oCheck16 VAR lCheck16 PROMPT OemToAnsi(STR034) SIZE 74,10 OF oDlgTrans PIXEL		//"Contadores do Minilab"
@  75, 220 CHECKBOX oCheck17 VAR lCheck17 PROMPT OemToAnsi(STR035) SIZE 74,10 OF oDlgTrans PIXEL		//"Sangrias/troco"
@  87, 220 CHECKBOX oCheck18 VAR lCheck18 PROMPT OemToAnsi(STR036) SIZE 74,10 OF oDlgTrans PIXEL		//"Movimentos internos"
@  99, 220 CHECKBOX oCheck19 VAR lCheck19 PROMPT OemToAnsi(STR037) SIZE 74,10 OF oDlgTrans PIXEL		//"Inventario"
@ 111, 220 CHECKBOX oCheck20 VAR lCheck20 PROMPT OemToAnsi(STR038) SIZE 74,10 OF oDlgTrans PIXEL		//"Saldos finais"
@ 123, 220 CHECKBOX oCheck21 VAR lCheck21 PROMPT GetDescRem()      SIZE 74,10 OF oDlgTrans PIXEL  WHEN IIF(cPaisLoc == "BRA",.F.,.T.)	//"Remitos"
@ 135, 220 CHECKBOX oCheck22 VAR lCheck22 PROMPT OemToAnsi(STR040) SIZE 74,10 OF oDlgTrans PIXEL		//"Historico da fidelidade"

@ 17, 15 SAY OemToAnsi(STR041+STR042) SIZE 100, 60 OF oDlgTrans PIXEL FONT oFont
	//	#DEFINE STR041 "   Este programa realizara uma copia dos movimentos ate a data limite informada, "
	//	#DEFINE STR042 "efetuando o processo de limpeza da base. Deve ser executada para cada Filial."

@ 55, 15 SAY OemToAnsi(STR043+STR044+STR045+STR046) SIZE 90, 50 OF oDlgTrans PIXEL FONT oFont
	//	#DEFINE STR043 "   No quadro ao lado dever  ser informado quais arquivos "
	//	#DEFINE STR044 "serao arquivados. E recomendado que todos os arquivos "
	//	#DEFINE STR045 "sejam selecionados, para que os dados nao fiquem "
	//	#DEFINE STR046 "inconsistentes."

@ 152,132 CHECKBOX oAllAcesso VAR lAllAcesso PROMPT oemtoAnsi(STR047) SIZE 74, 09 PIXEL ;		//"Marca todos"
ON CLICK  (MarkAll(lAllAcesso)) OF oDlgTrans

ACTIVATE MSDIALOG oDlgTrans CENTERED

oFont:End()

If nOpcA == 1
	
	cSufixo := SM0->M0_CODFIL+StrZero(Day(dDataIni),2)
	
	//Verifica se todos os check's estao marcados
	For nX := 1 to nCHECKBOX
		cVariavel:="lCheck"+alltrim(str(nX))
		If !&(cVariavel)	//Se um dos check's nao estiver marcado, reforca o aviso
			If cPaisLoc == "BRA" .and. nX == 21
				Loop
			EndIf
			MsgInfo(OemToAnsi(STR048+CHR(13)+STR049+CHR(13)+	STR050+CHR(13)+CHR(13)))
			//	#DEFINE STR048 "E aconselhavel que todos os arquivos"
			//	#DEFINE STR049 "estejam selecionados para que os dados"
			//	#DEFINE STR050 "nao fiquem inconsistentes."			
			Exit
		EndIf
	Next nX
	
	//Confirma execucao da rotina	
	If MsgYesNo(OemToAnsi(STR051))	//"Confirma execucao do Archiving/Limpeza ?"
		
		Processa( {|lEnd| lOpca:=KX121Arq() },OemToAnsi(STR052),,.T. )		//"Aguarde Limpeza..."

		If lOpca
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava registro de log no arquivo									  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			KX121PD1("A",IIF(lAbortPrint,.F.,.T.),dDataIni,dDataBase,cDir)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fecha todos os arquivos e reabre-os de modo compartilahado   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbCloseAll()
			OpenFile(SubStr(cNumEmp,1,2))
		EndIf
			
	EndIf
	
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MarkAll    ³ Autor ³ almeida             ³ Data ³17/07/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca e desmarca todos as permissoes                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MarkAll(lAll,aAcesso)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lAll  - Flag de status do CHECKBOX                         ³±±
±±³          ³ aAcesso  - Array dos acessos                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MarkAll(lAll)

Local x

For x := 1 To nCHECKBOX
	if !(alltrim(str(X)) == "21" .and. cPaisloc == "BRA")
		cVariavel:="lCheck"+alltrim(str(X))
		&(cVariavel) := If(lAll,.T.,.F.)
		oVariavel:="oCheck"+alltrim(str(X))
		&(oVariavel):Refresh()
	endif
Next

Return(nil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121Arq   ³ Autor ³ Ronaldo             ³ Data ³23.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicio do processo de archiving/limpeza                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KX121Arq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121Arq()

Local nI
Local cVerDir

Private nRegs := 0
Private cArqDir := "\ARQ\"
Private cExt    := ".ARQ"
Private cTipo   := ""
Private aDbf 	 := {}

//Lista dos arquivos
//{"PA1","PA2","PA3","PA4","PA5","PA6","PA8","PB6","PB8","PC3","SB7","SB9","SC1","SC5","SC6","SC7",;
// "SC9","SD1","SD2","SD3","SE1","SE2","SE3","SE5","SEF","SF1","SF2","SL1","SL2","SL4","PE4","SF2,"SF1"}

//Monta lista com os arquivos que seram arquivados
MontaArq()

//Se nao selecionou nenhum arquivo sai da rotina
If Len(aDbf) == 0
	MsgInfo(OemToAnsi(STR087+CHR(13)+STR088),OemToAnsi(STR000))
	//"Nao foi selecionado nenhum registro!" ### "A operacao nao sera realizada." ###  "Atencao!"
	Return .F.
EndIf

cDir := Upper(Alltrim(cDir))

//Verifica se ja existe uma limpeza na data atual
DbSelectArea("PD1")
DbSetOrder(1)
If DbSeek(xFilial("PD1")+Dtos(dDataIni)+Dtos(dDataBase))
	While !PD1->(Eof()) .And. PD1->PD1_FILIAl == xFilial("PD1") .And. ;
		PD1->PD1_DTARQ == dDataIni .And. PD1->PD1_DTEXE == dDataBase
		If PD1->PD1_OKARQ == "S"
			MsgInfo(OemToAnsi(STR086)+DTOC(dDataBase),OemToAnsi(STR000))	//"Ja foi feita uma limpeza com esta data limite no dia " ### "Atenção"
		   Return(.F.)
		ElseIf PD1->PD1_OKARQ == "N" .And. Upper(PD1->PD1_DIRARQ) # Upper(cDir)
			MsgInfo(OemToAnsi(STR086)+DTOC(dDataBase),OemToAnsi(STR000))	//"Ja foi feita uma limpeza com esta data limite no dia " ### "Atenção"
		   Return(.F.)		   
		ElseIf Upper(PD1->PD1_DIRARQ) == Upper(cDir) .And. Empty(PD1->PD1_OKREST) .And. PD1->PD1_OKARQ == "S"
			MsgInfo(OemToAnsi(STR053),OemToAnsi(STR000))	//"Ja foi feita uma limpeza neste diretorio com esta data. Verifique!" ### "Atenção"
			Return(.F.)
		ElseIf Upper(PD1->PD1_DIRARQ) == Upper(cDir) .And. Empty(PD1->PD1_OKREST) .And. PD1->PD1_OKARQ == "N"
			If !MsgYesNo(OemToAnsi(STR054),OemToAnsi(STR000))	//"Deseja continuar a limpeza que foi interrompida ?" ### "Atenção"
				Return(.F.)
			Else
				cTipo := "P"
				Exit
			EndIf
		EndIf
		PD1->(DbSkip())
	End
EndIf

cArqDir := cArqDir + cDir

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o diretorio para arquivamento  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeDir("\ARQ\")		//MontaDir("\ARQ\")
MakeDir(cArqDir)		//MontaDir(cArqDir)

cArqDir +="\"
cVerDir := cArqDir

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o local indicado para copia ja esta sendo utilizado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cVerDir := AllTrim(cArqDir)+"*"+cExt

if File(cVerDir) .And. cTipo <> "P"
	If !MsgYesNo(OemToAnsi(STR055))	//"Ja existe arquivos neste local, deseja sobrepor?"
		Return(.F.)
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha Arquivos a serem processados e abre-os exclusivo 	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aDbf))
For nI := 1 to len(aDbf)
	IncProc( OemToAnsi(STR056) )	//"Gerando arquivos de copia..."
	&(aDbf[nI]+'->(dbCloseArea())')
	while !Chkfile(aDbf[nI],.T.)
		If !MsgYesNo(aDbf[nI]+' '+OemToAnsi(STR057))	//"Em uso por outra estacao, tentar novamente ?"
			Return(.F.)
		EndIf
	End
	CopiaArq(aDbf[nI])
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Conta qtos check's foram marcados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRegs := ContCheck()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento dos arquivos        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCheck1
	cRotina := "ENVELOPES"
	
	//Variaveis para a regua de registros
	nTam   := PA1->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121PA1()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck2
	cRotina := "ENTRADAS"

	//Variaveis para a regua de registros
	nTam   := SF1->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SF1()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck3
	cRotina := "SAIDAS"

	//Variaveis para a regua de registros
	nTam   := SL1->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SF2()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck4
	cRotina := "PAGAR"

	//Variaveis para a regua de registros
	nTam   := SE2->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
		
	KX121SE2()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck5
	cRotina := "RECEBER"

	//Variaveis para a regua de registros
	nTam   := SE1->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
		
	KX121SE1()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck6
	cRotina := "CHEQUES"

	//Variaveis para a regua de registros
	nTam   := SEF->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SEF()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck7
	cRotina := "GUIAS"

	//Variaveis para a regua de registros
	nTam   := PA3->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121PA3()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck8
	cRotina := "SOLICITACOES"

	//Variaveis para a regua de registros
	nTam   := SC1->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SC1()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck9
	cRotina := "PED. DE COMPRA"

	//Variaveis para a regua de registros
	nTam   := SC7->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SC7()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck10
	cRotina := "FALTANTES"

	//Variaveis para a regua de registros
	nTam   := PA6->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121PA6()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck11
	cRotina := "PED. DE VENDA"

	//Variaveis para a regua de registros
	nTam   := SC5->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SC5()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck12
	cRotina := "COMISSOES"

	//Variaveis para a regua de registros
	nTam   := SE3->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SE3()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck13
	cRotina := "ORCAMENTOS"

	//Variaveis para a regua de registros
	nTam   := SL1->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SL1()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck14
	cRotina := "PERDAS"

	//Variaveis para a regua de registros
	nTam   := PA8->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121PA8()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck15
	cRotina := "BATIMENTO"

	//Variaveis para a regua de registros
	nTam   := PB6->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121PB6()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck16
	cRotina := "CONTADORES"

	//Variaveis para a regua de registros
	nTam   := PB8->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121PB8()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck17
	cRotina := "SANGRIAS"

	//Variaveis para a regua de registros
	nTam   := SE5->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SE5()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck18
	cRotina := "INTERNOS"

	//Variaveis para a regua de registros
	nTam   := SD3->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SD3()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck19
	cRotina := "INVENTARIO"

	//Variaveis para a regua de registros
	nTam   := SB7->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SB7()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck20
	cRotina := "SALDOS"

	//Variaveis para a regua de registros
	nTam   := SB9->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121SB9()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck21 .And. cPaisLoc # "BRA"
	cRotina := "DESPACHO"

	//Variaveis para a regua de registros
	nTam   := SF2->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121Remito()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

If lCheck22
	cRotina := "HIST. FIDELIDADE"

	//Variaveis para a regua de registros
	nTam   := PE4->(LastRec())
	nCont := 1	
	ProcRegua(nTam)
	
	KX121PE4()
	If lAbortPrint
		If MsgYesNo(OemToAnsi(STR058),OemToAnsi(STR000))	//"Tem certeza que deseja cancelar?" ### "Atenção"
			Return(.T.)
		Else
			lAbortPrint := .F.
		EndIf
	EndIf
	cRotina := ""
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga os registros deletados								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aDbf))
for nI:=1 to Len(aDbf)
	IncProc( OemToAnsi(STR059) +' '+aDbf[nI])	//"Recuperando espa‡o f¡sico no arquivo"
	dbSelectArea(aDbf[nI])
	Pack
Next nI

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³CopiaArq  ³ Autor ³ Marcos Alves          ³ Data ³ 19.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera arquivos para receber os registos serem deletados     ³±±
±±³          ³ com a estrutura d tabela original                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CopiaArq(cAlias)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Tabela original                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CopiaArq(cAlias)

Local lRet:=.F.
Local cArq := cAlias + cSufixo
Local cNomArq

if Chkfile(cAlias,.T.)
	dbselectArea(cAlias)
	cNomArq := AllTrim(cArqDir)+cArq+cExt		//".BKP"
	lRet:=.T.
	//Se nao for continuacao da limpeza, apaga o arquivo	
	if File(cNomArq).and.cTipo<>'P'		
		Ferase(cNomArq)
	EndIf
	// Opcao de continuar uma limpeza parada nao e necessario criar o arquivo
	// pode ocorrer do arquivo nao existir mais mesmo com a opcao de 'continua limpeza'
	If !File(cNomArq)
		Copy Structure To &cNomArq
	EndIf
	Use &cNomArq Alias &cArq New Exclusive
	lRet:=.t.
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³KX121GRV  ³ Autor ³ Marcos Alves          ³ Data ³ 19.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava o registro a ser deletado na tabela de backup        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KX121GRV(cAlias,cChave,nOrder,cHead,lAlt)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Arquivo a ser validado (SE1/SE2)                  ³±±
±±³          ³ cChave - string de comparacao                              ³±±
±±³          ³ nOrder - Ordem da tabela                                   ³±±
±±³          ³ cHead  - string com os campos a ser comparados             ³±±
±±³          ³ lAlt   - define se altera status do envelope qdo cAlias=SL2³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KX121Grv(cAlias,cChave,nOrder,cHead,lAlt)

Local nCount
Local cCampo
Local cVal
Local nPos

Local cArq := cAlias+cSufixo
Local nCont

dbSelectArea(cAlias)
dbSetOrder(nOrder)
If dbSeek(cChave)
	
	//Gera o registro no arquivo morto
	while !eof().and.cChave==&cHead
		
		//Verifica as solicitacoes de compra e coloca na matriz aSC1
		If cAlias == "SC7" .And. cRotina == "ENTRADAS"
			If !Empty(SC7->C7_NUMSC)
				IIF(ASCAN(aSC1, { |x| x = SC7->C7_NUMSC+SC7->C7_ITEMSC})==0,AADD(aSC1,SC7->C7_NUMSC+SC7->C7_ITEMSC),)
			EndIf
		EndIf

		//Verifica se o pedido de compra pode ser arquivada
		If cAlias == "SC7" .And. mv_par02 == 1
			If Empty(SC7->C7_ENCER)	//Se for excluir somente as que foram totalmente atentidas
				dbSelectArea(cAlias)
				DbSkip()
				Loop
			EndIf		
		ElseIf cAlias == "SC7" .And. mv_par02 == 2
			If !Empty(SC7->C7_ENCER) //.Or. SC7->C7_QUJE == 0
				dbSelectArea(cAlias)
				DbSkip()
				Loop			
			EndIf		
		EndIf

		//Verifica se a solicitacao de compra ser arquivada
		If cAlias == "SC1" .And. mv_par01 == 1
			If Empty(SC1->C1_PEDIDO) .Or. (SC1->C1_QUANT - SC1->C1_QUJE) > 0	//Se for excluir somente as que foram totalmente atentidas
				dbSelectArea(cAlias)
				DbSkip()
				Loop
			EndIf		
		ElseIf cAlias == "SC1" .And. mv_par01 == 2
			If (!Empty(SC1->C1_PEDIDO) .And. (SC1->C1_QUANT - SC1->C1_QUJE) <= 0)
				dbSelectArea(cAlias)
				DbSkip()
				Loop
			EndIf
		EndIf		
		
		//Verifica os pedidos de venda e coloca na matriz aSC9
		If cAlias == "SD2" .And. cRotina == "SAIDAS"
			If !Empty(SD2->D2_PEDIDO)
				IIF(ASCAN(aSC9, { |x| x = SD2->D2_PEDIDO+SD2->D2_ITEMPV})==0,AADD(aSC9,SD2->D2_PEDIDO+SD2->D2_ITEMPV),)
				IIF(ASCAN(aSC5, { |x| x = SD2->D2_PEDIDO})==0,AADD(aSC5,SD2->D2_PEDIDO),)
			EndIf
		EndIf
		
		If cAlias == "SL2" .And. lAlt
			IIF(ASCAN(aEnvelope, { |x| x = SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV})==0,;
			AADD(aEnvelope,SL2->L2_ENVELO+SL2->L2_CLIENV+SL2->L2_LOJENV),)
		EndIf

		If cPaisLoc # "BRA"
				
			//Para Documentos de Entradas, filtra os remitos
			If cAlias $ "SF1|SD1" .And. cRotina == "ENTRADAS"
				If AllTrim(&(cAlias +'->'+ Substr(cAlias,2,2)+"_ESPECIE")) $ "RCN|RCD|RCB" //Remitos
					dbSelectArea(cAlias)
					DbSkip()
					Loop
				EndIf		
			EndIf
	
			//Para Documentos de Saidas, filtra os remitos de saida
		    If cAlias $ "SF2|SD2" .And. cRotina == "SAIDAS"
				If AllTrim(&(cAlias +'->'+ Substr(cAlias,2,2)+"_ESPECIE")) $ "RFN|RFD|RFB" //Remitos
					dbSelectArea(cAlias)
					DbSkip()
					Loop
				EndIf		
			EndIf
			
			//Filtros para Remitos de Entradas
			If cAlias $ "SF1|SD1" .And. cRotina == "DESPACHO"
				If !AllTrim(&(cAlias +'->'+ Substr(cAlias,2,2)+"_ESPECIE")) $ "RCN|RCD|RCB" //Remitos
					dbSelectArea(cAlias)
					DbSkip()
					Loop
				EndIf		
			EndIf
	
			//Filtros para Remitos de Saidas
			If cAlias $ "SF2|SD2" .And. cRotina == "DESPACHO"
				If !AllTrim(&(cAlias +'->'+ Substr(cAlias,2,2)+"_ESPECIE")) $ "RFN|RFD|RFB" //Remitos
					dbSelectArea(cAlias)
					DbSkip()
					Loop
				EndIf		
			EndIf
			
		EndIf
		
		//Inicio do processo de arquivamento
		RecLock(cArq,.T.)
		For nCont := 1 To Fcount()
			dbSelectArea(cAlias)
			cCampo	  := FieldName(nCont)
			cVal 	  := FieldGet(FieldPos(cCampo))
			dbSelectArea(cArq)
			nPos 	  := FieldPos(cCampo)
			FieldPut(nPos,cVal)
		Next nCont
		MsUnlock()
		
		//Apaga o registro no arquivo de origem
		dbSelectArea(cAlias)
		RecLock(cAlias,.F.,.T.)
		dbDelete()
		MsUnlock()
		
		dbSkip()
	End
EndIf

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³KX121AGRV ³ Autor ³ Marcos Alves          ³ Data ³ 19.06.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava o registro a ser deletado na tabela sem usar indice  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ KX121AGRV(cAlias,cChave,cHead)                 		  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Arquivo a ser validado (SE1/SE2)                  ³±±
±±³          ³ cChave - string de comparacao                              ³±±
±±³          ³ cHead  - string com os campos a ser comparados             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function KX121AGrv(cAlias,cChave,cHead)

Local nCount
Local cCampo
Local cVal
Local nPos

Local cArq := cAlias+cSufixo
Local nCont

dbSelectArea(cAlias)

//   Gera o registro no arquivo morto
while !eof().and.cChave==&cHead
	
	//Inicio do processo de arquivamento
	RecLock(cArq,.T.)
	For nCont := 1 To Fcount()
		dbSelectArea(cAlias)
		cCampo	  := FieldName(nCont)
		cVal 	  := FieldGet(FieldPos(cCampo))
		dbSelectArea(cArq)
		nPos 	  := FieldPos(cCampo)
		FieldPut(nPos,cVal)
	Next nCont
	MsUnlock()
	
	//Apaga o registro no arquivo de origem
	dbSelectArea(cAlias)
	RecLock(cAlias,.F.,.T.)
	dbDelete()
	MsUnlock()
	
	dbSkip()
End

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ContCheck  ³ Autor ³ Ronaldo             ³ Data ³23.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Conta numero de check's para montar regua					     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ContCheck()

Local nQuant := 0
Local x
Local cVariavel

For x := 1 To nCHECKBOX
	cVariavel:="lCheck"+alltrim(str(X))
	If	&(cVariavel)
		nQuant++
	EndIf
Next x

Return(nQuant)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaArq   ³ Autor ³ Ronaldo             ³ Data ³23.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta matriz com os arquivos que serao arquivados			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MontaArq()

If lCheck1
	IIF(ASCAN(aDbf, { |x| x="PA1"})==0,AADD(aDbf,"PA1"),)
	IIF(ASCAN(aDbf, { |x| x="PA2"})==0,AADD(aDbf,"PA2"),)
	IIF(ASCAN(aDbf, { |x| x="PA3"})==0,AADD(aDbf,"PA3"),)
	IIF(ASCAN(aDbf, { |x| x="PA4"})==0,AADD(aDbf,"PA4"),)
	IIF(ASCAN(aDbf, { |x| x="PA5"})==0,AADD(aDbf,"PA5"),)
	IIF(ASCAN(aDbf, { |x| x="PA6"})==0,AADD(aDbf,"PA6"),)
	IIF(ASCAN(aDbf, { |x| x="PC3"})==0,AADD(aDbf,"PC3"),)
EndIf
If lCheck2
	IIF(ASCAN(aDbf, { |x| x="SF1"})==0,AADD(aDbf,"SF1"),)
	IIF(ASCAN(aDbf, { |x| x="SD1"})==0,AADD(aDbf,"SD1"),)
	IIF(ASCAN(aDbf, { |x| x="SC1"})==0,AADD(aDbf,"SC1"),)
	IIF(ASCAN(aDbf, { |x| x="SC7"})==0,AADD(aDbf,"SC7"),)
EndIf
If lCheck3
	IIF(ASCAN(aDbf, { |x| x="SL1"})==0,AADD(aDbf,"SL1"),)
	IIF(ASCAN(aDbf, { |x| x="SL2"})==0,AADD(aDbf,"SL2"),)
	IIF(ASCAN(aDbf, { |x| x="SL4"})==0,AADD(aDbf,"SL4"),)
	IIF(ASCAN(aDbf, { |x| x="SF2"})==0,AADD(aDbf,"SF2"),)
	IIF(ASCAN(aDbf, { |x| x="SD2"})==0,AADD(aDbf,"SD2"),)
	IIF(ASCAN(aDbf, { |x| x="SC5"})==0,AADD(aDbf,"SC5"),)
	IIF(ASCAN(aDbf, { |x| x="SC6"})==0,AADD(aDbf,"SC6"),)
	IIF(ASCAN(aDbf, { |x| x="SC9"})==0,AADD(aDbf,"SC9"),)
EndIf
If lCheck4
	IIF(ASCAN(aDbf, { |x| x="SE2"})==0,AADD(aDbf,"SE2"),)
	IIF(ASCAN(aDbf, { |x| x="SE5"})==0,AADD(aDbf,"SE5"),)
	IIF(ASCAN(aDbf, { |x| x="SEF"})==0,AADD(aDbf,"SEF"),)
EndIf
If lCheck5
	IIF(ASCAN(aDbf, { |x| x="SE1"})==0,AADD(aDbf,"SE1"),)
	IIF(ASCAN(aDbf, { |x| x="SE5"})==0,AADD(aDbf,"SE5"),)
	IIF(ASCAN(aDbf, { |x| x="SEF"})==0,AADD(aDbf,"SEF"),)
EndIf
If lCheck6
	IIF(ASCAN(aDbf, { |x| x="SEF"})==0,AADD(aDbf,"SEF"),)
EndIf
If lCheck7
	IIF(ASCAN(aDbf, { |x| x="PA3"})==0,AADD(aDbf,"PA3"),)
	IIF(ASCAN(aDbf, { |x| x="PA4"})==0,AADD(aDbf,"PA3"),)
EndIf
If lCheck8
	IIF(ASCAN(aDbf, { |x| x="SC1"})==0,AADD(aDbf,"SC1"),)
EndIf
If lCheck9
	IIF(ASCAN(aDbf, { |x| x="SC7"})==0,AADD(aDbf,"SC7"),)
EndIf
If lCheck10
	IIF(ASCAN(aDbf, { |x| x="PA6"})==0,AADD(aDbf,"PA6"),)
	IIF(ASCAN(aDbf, { |x| x="PA1"})==0,AADD(aDbf,"PA1"),)
	IIF(ASCAN(aDbf, { |x| x="PA2"})==0,AADD(aDbf,"PA2"),)
	IIF(ASCAN(aDbf, { |x| x="PA3"})==0,AADD(aDbf,"PA3"),)
	IIF(ASCAN(aDbf, { |x| x="PA4"})==0,AADD(aDbf,"PA4"),)
	IIF(ASCAN(aDbf, { |x| x="PA5"})==0,AADD(aDbf,"PA5"),)
	IIF(ASCAN(aDbf, { |x| x="PC3"})==0,AADD(aDbf,"PC3"),)	
EndIf
If lCheck11
	IIF(ASCAN(aDbf, { |x| x="SC5"})==0,AADD(aDbf,"SC5"),)
	IIF(ASCAN(aDbf, { |x| x="SC6"})==0,AADD(aDbf,"SC6"),)
	IIF(ASCAN(aDbf, { |x| x="SC9"})==0,AADD(aDbf,"SC9"),)
EndIf
If lCheck12
	IIF(ASCAN(aDbf, { |x| x="SE3"})==0,AADD(aDbf,"SE3"),)
EndIf
If lCheck13
	IIF(ASCAN(aDbf, { |x| x="SL1"})==0,AADD(aDbf,"SL1"),)
	IIF(ASCAN(aDbf, { |x| x="SL2"})==0,AADD(aDbf,"SL2"),)
	IIF(ASCAN(aDbf, { |x| x="SL4"})==0,AADD(aDbf,"SL4"),)
EndIf
If lCheck14
	IIF(ASCAN(aDbf, { |x| x="PA8"})==0,AADD(aDbf,"PA8"),)
EndIf
If lCheck15
	IIF(ASCAN(aDbf, { |x| x="PB6"})==0,AADD(aDbf,"PB6"),)
EndIf
If lCheck16
	IIF(ASCAN(aDbf, { |x| x="PB8"})==0,AADD(aDbf,"PB8"),)
EndIf
If lCheck17
	IIF(ASCAN(aDbf, { |x| x="SE5"})==0,AADD(aDbf,"SE5"),)
EndIf
If lCheck18
	IIF(ASCAN(aDbf, { |x| x="SD3"})==0,AADD(aDbf,"SD3"),)
EndIf
If lCheck19
	IIF(ASCAN(aDbf, { |x| x="SB7"})==0,AADD(aDbf,"SB7"),)
EndIf
If lCheck20
	IIF(ASCAN(aDbf, { |x| x="SB9"})==0,AADD(aDbf,"SB9"),)
EndIf
If lCheck21
	If cPaisLoc # "BRA"
		IIF(ASCAN(aDbf, { |x| x="SF2"})==0,AADD(aDbf,"SF2"),)
	    IIF(ASCAN(aDbf, { |x| x="SD2"})==0,AADD(aDbf,"SD2"),)		
		IIF(ASCAN(aDbf, { |x| x="SF1"})==0,AADD(aDbf,"SF1"),)
	    IIF(ASCAN(aDbf, { |x| x="SD1"})==0,AADD(aDbf,"SD1"),)		
	EndIf
EndIf
If lCheck22
        IIF(ASCAN(aDbf, { |x| x="PE4"})==0,AADD(aDbf,"PE4"),)
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121PA1   ³ Autor ³ Ronaldo             ³ Data ³25.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check de Envelopes		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121PA1()

Local nRecno := 0
Local lPA3   := .F.

DbSelectArea("PA1")
DbSetOrder(5)
DbSeek(xFilial("PA1"))
While !PA1->(Eof()) .And. PA1->PA1_FILIAL == xFilial("PA1") .And. PA1->PA1_DTAINC <= dDataIni

	IncProc( OemToAnsi(STR060) )	//"Efetuando limpeza dos envelopes"
	
	nCont ++
	
	If PA1->PA1_FLGSTA $ "F/T/A/C"
		lPA3 := .T.
		nRecno := PA1->(Recno())
		Kx121Grv("PA2",xFilial("PA2")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA,1,"PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA1->PA1_LOJA")
		Kx121Grv("PA5",xFilial("PA5")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA,1,"PA5->PA5_FILIAL+PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA")
		Kx121Grv("PA6",xFilial("PA6")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA,2,"PA6->PA6_FILIAL+PA6->PA6_ENVELO+PA6->PA6_CLIENT+PA6->PA6_LOJA")
		Kx121Grv("PC3",xFilial("PC3")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA,1,"PC3->PC3_FILIAL+PC3->PC3_ENVELO+PC3->PC3_CODCLI+PC3->PC3_LOJA")
		Kx121Grv("PA4",xFilial("PA4")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA,2,"PA4->PA4_FILIAL+PA4->PA4_ENVELO+PA4->PA4_CODCLI+PA4->PA4_LOJA")
		Kx121Grv("PA1",xFilial("PA1")+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA,1,"PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA")
		DbSelectArea("PA1")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("PA1")
	DbSetOrder(5)
	DbSkip()
	
End

//Apaga registros do PA3 se nao existir item no PA4
If lPA3
	DbSelectArea("PA3")
	DbSetOrder(1)
	DbSeek(xFilial("PA3"))
	While !PA3->(Eof()) .And. PA3->PA3_FILIAL == xFilial("PA3")
		DbSelectArea("PA4")
		DbSetOrder(1)
		If !DbSeek(xFilial("PA4")+PA3->PA3_GUIA)
			Kx121Grv("PA3",xFilial("PA3")+PA3->PA3_GUIA,1,"PA3->PA3_FILIAL+PA3->PA3_GUIA")
		EndIf
		DbSelectArea("PA3")
		DbSkip()
	End
EndIf

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR060)	//"Efetuando limpeza dos envelopes"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SF1   ³ Autor ³ Ronaldo             ³ Data ³25.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check de Entradass		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SF1()

Local nRecno := 0
Local nSC1

Private aSC1 := {}

DbSelectArea("SF1")
DbSetOrder(6)
DbSeek(xFilial("SF1"))
While !SF1->(Eof()) .And. SF1->F1_FILIAL == xFilial("SF1") .And. SF1->F1_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR061) )	//"Efetuando limpeza das entradas"
	
	nCont++
		
	If dUlMes >= SF1->F1_EMISSAO
		nRecno := SF1->(Recno())
		Kx121Grv("SD1",xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,1,;
		"SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA")
		Kx121Grv("SF1",xFilial("SF1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,1,;
		"SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA")
		DbSelectArea("SF1")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SF1")
	DbSetOrder(6)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR061)	//"Efetuando limpeza das entradas"

nTam  := SC7->(LastRec())
nCont := 1

ProcRegua(nTam)

//Apaga os pedidos de compra
DbSelectArea("SC7")
DbSetOrder(5)
DbSeek(xFilial("SC7"))
While !SC7->(Eof()) .And. SC7->C7_FILIAL == xFilial("SC7") .And. SC7->C7_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR061) )	//"Efetuando limpeza das entradas"
	
	nCont++
	
	If dUlMes >= SC7->C7_EMISSAO
		nRecno := SC7->(Recno())
		Kx121Grv("SC7",xFilial("SC7")+SC7->C7_NUM+SC7->C7_ITEM,1,"SC7->C7_FILIAL+SC7->C7_NUM+SC7->C7_ITEM")
		DbSelectArea("SC7")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SC7")
	DbSetOrder(5)
	DbSkip()
	
End

//Apaga os registros das solicitacoes de compra
If Len(aSC1) > 0
	For nSC1 := 1 to Len(aSC1)
		Kx121Grv("SC1",xFilial("SC1")+aSC1[nSC1],1,"SC1->C1_FILIAL+SC1->C1_NUM+SC1->C1_ITEM")
	Next nSC1
EndIf

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR061)	//"Efetuando limpeza das entradas"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SF2   ³ Autor ³ Ronaldo             ³ Data ³25.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check de Saidas			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SF2()

Local nRecno := 0
Local nSC9, nSC5, nEnvelope
Local lAltEnv := .F.

Private aSC9 := {}, aSC5 := {}

DbSelectArea("SL1")
DbSetOrder(4)
DbSeek(xFilial("SL1"))
While !SL1->(Eof()) .And. SL1->L1_FILIAL == xFilial("SL1") .And. SL1->L1_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR062) )	//"Efetuando limpeza das saidas"
	
	nCont++
	
	If dUlMes >= SL1->L1_EMISSAO
		If SL1->L1_DTLIM <= dDataIni .Or. (!Empty(SL1->L1_DOC) .And. !Empty(SL1->L1_SERIE))
			lAltEnv := IIF(Empty(SL1->L1_DOC).And.Empty(SL1->L1_SERIE),.T.,.F.)
			nRecno := SL1->(Recno())
			Kx121Grv("SL2",xFilial("SL2")+SL1->L1_NUM,1,"SL2->L2_FILIAL+SL2->L2_NUM",lAltEnv)
			Kx121Grv("SL4",xFilial("SL4")+SL1->L1_NUM,1,"SL4->L4_FILIAL+SL4->L4_NUM")
			Kx121Grv("SL1",xFilial("SL1")+SL1->L1_NUM,1,"SL1->L1_FILIAL+SL1->L1_NUM")
			DbSelectArea("SL1")
			DbGoto(nRecno)
		EndIf
	EndIf
	
	lAltEnv := .F.
	DbSelectArea("SL1")
	DbSetOrder(4)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR062)	//"Efetuando limpeza das saidas"

nTam  := SF2->(LastRec())
nCont := 1

ProcRegua(nTam)

//Apaga os registro do SF2 e SD2
DbSelectArea("SF2")
//DbSetOrder(7)		//NA 508 A ORDEM E 5
DbOrderNickName("KEXSF22")
DbSeek(xFilial("SF2"))
While !SF2->(Eof()) .And. SF2->F2_FILIAL == xFilial("SF2") .And. SF2->F2_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR062) )	//"Efetuando limpeza das saidas"
	
	nCont++
	
	If dUlMes >= SF2->F2_EMISSAO
		nRecno := SF2->(Recno())
		Kx121Grv("SD2",xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA,3,;
		"SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA")
		Kx121Grv("SF2",xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA,1,;
		"SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA")
		DbSelectArea("SF2")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SF2")
//	DbSetOrder(7)
	DbOrderNickName("KEXSF22")
	DbSkip()		////NA 508 A ORDEM E 5
	
End

//Apaga os registro do SC9 e SC6
If Len(aSC9) >0
	For nSC9 := 1 to Len(aSC9)
		Kx121Grv("SC9",xFilial("SC9")+aSC9[nSC9],1,"SC9->C9_FILIAL+SC9->C9_PEDIDO+SC9->C9_ITEM")
		Kx121Grv("SC6",xFilial("SC6")+aSC9[nSC9],1,"SC6->C6_FILIAL+SC6->C6_NUM+SC6->C6_ITEM")
	Next nSC9
EndIf

//Apaga os registros do SC5
If Len(aSC5) >0
	For nSC5 := 1 to Len(aSC5)
		Kx121Grv("SC5",xFilial("SC5")+aSC5[nSC5],1,"SC5->C5_FILIAL+SC5->C5_NUM")
	Next nSC9
EndIf

If Len(aEnvelope) > 0
	For nEnvelope := 1 to Len(aEnvelope)
		AltEnv(aEnvelope[nEnvelope])		//Altera status do envelope de orcamentos que perderam a validade
	Next mEnvelope
	aEnvelope := {}
EndIf

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR062)	//"Efetuando limpeza das saidas"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SE2   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check de Contas a pagar  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq				                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³11/10/05³087374³Verifica se a tabela eh compartilhada e se³±±
±±³            ³        ³      ³for compartilhada verifica campo E2_MSFIL ³±±
±±³            ³        ³      ³ao invez do campo E2_FILIAL uma vez que   ³±±
±±³            ³        ³      ³o campo E2_FILIAL estara branco.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SE2()

Local nRecno := 0
Local cIndex := ""   
Local cChave
Local nIndex
                    
dbSelectArea("SX2")
dbSeek("SE2")
If SX2->X2_MODO == "E" //Exclusivo
	DbSelectArea("SE2")
	DbSetOrder(5) //E2_FILIAL+DTOS(E2_EMISSAO)+E2_NOMFOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
	DbSeek(xFilial("SE2"))
	While !SE2->(Eof()) .And. SE2->E2_FILIAL == xFilial("SE2") .And. SE2->E2_EMISSAO <= dDataIni
	
		IncProc( OemToAnsi(STR063) )	//"Efetuando limpeza das contas a pagar"
		
		nCont++
		
		If mv_par06 == 3 .Or. ( (mv_par06 == 1 .And. SE2->E2_SALDO = 0) .Or. (mv_par06 == 2 .And. SE2->E2_SALDO # 0))
			nRecno := SE2->(Recno())
			Kx121Grv("SE5",xFilial("SE5")+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA,7,;
			"SE5->E5_FILIAL+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE2->E2_LOJA")
			Kx121Grv("SEF",xFilial("SEF")+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO,3,;
			"SEF->EF_FILIAL+SEF->EF_PREFIXO+SEF->EF_TITULO+SEF->EF_PARCELA+SEF->EF_TIPO")
			Kx121Grv("SE2",xFilial("SE2")+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA,1,;
			"SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA")
			DbSelectArea("SE2")
			DbGoto(nRecno)
		EndIf
		
		DbSelectArea("SE2")
		DbSetOrder(5)
		DbSkip()
		
	End
Else //compartilhado
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Indice por Data da Emissao							     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE2")
	cIndex := CriaTrab(nil,.f.)
	cChave := "E2_MSFIL+DTOS(E2_EMISSAO)+E2_NOMFOR+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO"
	//	#define STR0086 "Selecionando Registros..."
	IndRegua("SE2",cIndex,cChave,,,STR065+ "SE2")	//"Criando indice para o arquivo "
	nIndex := RetIndex("SE2")
	#IFNDEF TOP
		dbSetIndex(cIndex+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndex+1)
	
	dbSeek(cFilAnt)
	While !SE2->(Eof()) .And. SE2->E2_MSFIL == cFilAnt .And. SE2->E2_EMISSAO <= dDataIni
	
		IncProc( OemToAnsi(STR063) )	//"Efetuando limpeza das contas a pagar"
	
		nCont++

		If mv_par06 == 3 .Or. ( (mv_par06 == 1 .And. SE2->E2_SALDO = 0) .Or. (mv_par06 == 2 .And. SE2->E2_SALDO # 0))
			nRecno := SE2->(Recno())
			Kx121Grv("SE5",SE2->E2_MSFIL+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA,12,;
			"SE5->E5_MSFIL+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE2->E2_LOJA")
			Kx121AGrv("SEF",SE2->E2_MSFIL+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO,;
			"SEF->EF_MSFIL+SEF->EF_PREFIXO+SEF->EF_TITULO+SEF->EF_PARCELA+SEF->EF_TIPO")
			Kx121AGrv("SE2",SE2->E2_MSFIL+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA,;
			"SE2->E2_MSFIL+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA")

			DbSelectArea("SE2")
			DbGoto(nRecno)
		Endif	

		DbSelectArea("SE2")
		dbSetOrder(nIndex+1)
		DbSkip()
	End
Endif
	
//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR063)	//"Efetuando limpeza das contas a pagar"
                    
//Apaga o indice temporario
If !Empty(cIndex)
	Ferase(cIndex+OrdBagExt())
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SE1   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check de Contas a receber³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq				                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 		 												      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³11/10/05³087374³Verifica se a tabela eh compartilhada e se³±±
±±³            ³        ³      ³for compartilhada verifica campo E1_MSFIL ³±±
±±³            ³        ³      ³ao invez do campo E1_FILIAL uma vez que   ³±±
±±³            ³        ³      ³o campo E1_FILIAL estara branco.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SE1()

Local nRecno := 0
                       

dbSelectArea("SX2")
dbSeek("SE1")
If SX2->X2_MODO == "E" //Exclusivo
    DbSelectArea("SE1")
	DbSetOrder(6)  //E1_FILIAL+DTOS(E1_EMISSAO)+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA
	DbSeek(xFilial("SE1"))
	While !SE1->(Eof()) .And. SE1->E1_FILIAL == xFilial("SE1") .And. SE1->E1_EMISSAO <= dDataIni

		IncProc( OemToAnsi(STR064) )	//"Efetuando limpeza das contas a receber"

		nCont++	
	
		If mv_par05 == 3 .Or. ((mv_par05 == 1 .And. SE1->E1_SALDO = 0) .Or. (mv_par05 == 2 .And. SE1->E1_SALDO # 0))
			nRecno := SE1->(Recno())
			Kx121Grv("SE5",xFilial("SE5")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA,7,;
			"SE5->E5_FILIAL+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE2->E2_LOJA")
			Kx121Grv("SEF",xFilial("SEF")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO,3,;
			"SEF->EF_FILIAL+SEF->EF_PREFIXO+SEF->EF_TITULO+SEF->EF_PARCELA+SEF->EF_TIPO")
			Kx121Grv("SE1",xFilial("SE1")+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO,2,;
			"SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO")
			DbSelectArea("SE1")
			DbGoto(nRecno)
		EndIf
		
		DbSelectArea("SE1")
	    DbSetOrder(6)
	    DbSkip()
	End
Else //compartilhado
    DbSelectArea("SE1")	
    DbOrderNickName("KEXSE18") //E1_MSFIL+DTOS(E1_EMISSAO)+E1_NOMCLI+E1_PREFIXO+E1_NUM+E1_PARCELA
	DbSeek(cFilAnt)
	While !SE1->(Eof()) .And. SE1->E1_MSFIL == cFilAnt .And. SE1->E1_EMISSAO <= dDataIni

		IncProc( OemToAnsi(STR064) )	//"Efetuando limpeza das contas a receber"

		nCont++	
	
		If mv_par05 == 3 .Or. ((mv_par05 == 1 .And. SE1->E1_SALDO = 0) .Or. (mv_par05 == 2 .And. SE1->E1_SALDO # 0))
			nRecno := SE1->(Recno())
			Kx121Grv("SE5",SE1->E1_MSFIL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA,12,;
			"SE5->E5_MSFIL+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE2->E2_LOJA")
			Kx121AGrv("SEF",SE1->E1_MSFIL+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO,;
			"SEF->EF_MSFIL+SEF->EF_PREFIXO+SEF->EF_TITULO+SEF->EF_PARCELA+SEF->EF_TIPO")
			Kx121AGrv("SE1",SE1->E1_MSFIL+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO,;
			"SE1->E1_MSFIL+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO")
			DbSelectArea("SE1")
			DbGoto(nRecno)
		EndIf
		
		DbSelectArea("SE1")
		DbOrderNickName("KEXSE18")
	    DbSkip()
	End                      	
Endif	


//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR064)	//"Efetuando limpeza das contas a receber"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SEF   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check de cheques 	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³11/10/05³087374³Verifica se a tabela eh compartilhada e se³±±
±±³            ³        ³      ³for compartilhada verifica campo EF_MSFIL ³±±
±±³            ³        ³      ³ao invez do campo EF_FILIAL uma vez que   ³±±
±±³            ³        ³      ³o campo EF_FILIAL estara branco.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SEF()

Local nRecno  := 0
Local cIndex
Local cChave
Local nIndex            
Local cX2Modo := "C"        

dbSelectArea("SX2")
dbSeek("SEF")
If SX2->X2_MODO == "E" //Exclusivo
   cX2Modo:= "E"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice por Data da EmissÆo							     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SEF")
cIndex := CriaTrab(nil,.f.)

If cX2Modo == "E"
	cChave := "EF_FILIAL+DTOS(EF_DATA)+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_NUM"
Else
	cChave := "EF_MSFIL+DTOS(EF_DATA)+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_NUM"
Endif

//	#define STR0086 "Selecionando Registros..."
IndRegua("SEF",cIndex,cChave,,,STR065+ "SEF")	//"Criando indice para o arquivo "
nIndex := RetIndex("SEF")
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)

If cX2Modo == "E"
	dbSeek(xFilial("SEF"))
	While !SEF->(Eof()) .And. SEF->EF_FILIAL == xFilial("SEF") .And. SEF->EF_DATA <= dDataIni
	
		IncProc( OemToAnsi(STR066) )	//"Efetuando limpeza do controle de cheques"
	
		nCont++
		
		nRecno := SEF->(Recno())
		Kx121AGrv("SEF",xFilial("SEF")+DTOS(EF_DATA)+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_NUM,;
		"SEF->EF_FILIAL+DTOS(EF_DATA)+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_NUM")
		DbSelectArea("SEF")
		DbGoto(nRecno)
		
		DbSelectArea("SEF")
		dbSetOrder(nIndex+1)
		DbSkip()
		
	End
Else   //Compartilhado
	dbSeek(cFilAnt)
	While !SEF->(Eof()) .And. SEF->EF_MSFIL == cFilAnt .And. SEF->EF_DATA <= dDataIni
	
		IncProc( OemToAnsi(STR066) )	//"Efetuando limpeza do controle de cheques"
	
		nCont++
		
		nRecno := SEF->(Recno())
		Kx121AGrv("SEF",SEF->EF_MSFIL+DTOS(EF_DATA)+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_NUM,;
		"SEF->EF_MSFIL+DTOS(EF_DATA)+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_NUM")
		DbSelectArea("SEF")
		DbGoto(nRecno)
		
		DbSelectArea("SEF")
		dbSetOrder(nIndex+1)
		DbSkip()
		
	End
Endif
	
//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR066)	//"Efetuando limpeza do controle de cheques"

//Apaga o indice temporario
If !Empty(cIndex)
	Ferase(cIndex+OrdBagExt())
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121PA3   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check guias p/ terceiros ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121PA3()

Local nRecno := 0
Local lPA3   := .F.

DbSelectArea("PA3")
DbSetOrder(4)
DbSeek(xFilial("PA3"))
While !PA3->(Eof()) .And. PA3->PA3_FILIAL == xFilial("PA3") .And. PA3->PA3_DATA <= dDataIni

	IncProc( OemToAnsi(STR067) )	//"Efetuando limpeza das guias para terceiros"

	nCont++
	
	lPA3 := .T.
	nRecno := PA3->(Recno())
	Kx121Grv("PA4",xFilial("PA4")+PA3->PA3_GUIA,1,"PA4->PA4_FILIAL+PA4->PA4_GUIA")
	DbSelectArea("PA3")
	DbGoto(nRecno)
	
	DbSelectArea("PA3")
	DbSetOrder(4)
	DbSkip()
	
End

//Apaga registros do PA3 se nao existir item no PA4
If lPA3
	DbSelectArea("PA3")
	DbSetOrder(1)
	DbSeek(xFilial("PA3"))
	While !PA3->(Eof()) .And. PA3->PA3_FILIAL == xFilial("PA3")
		DbSelectArea("PA4")
		DbSetOrder(1)
		If !DbSeek(xFilial("PA4")+PA3->PA3_GUIA)
			Kx121Grv("PA3",xFilial("PA3")+PA3->PA3_GUIA,1,"PA3->PA3_FILIAL+PA3->PA3_GUIA")
		EndIf
		DbSelectArea("PA3")
		DbSkip()
	End
EndIf

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR067)	//"Efetuando limpeza das guias para terceiros"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SC1   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check solicitacoes		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SC1()

Local nRecno := 0
Local cIndex,cChave,nIndex

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice por Data da EmissÆo										  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC1")
cIndex := CriaTrab(nil,.f.)
cChave := "C1_FILIAL+DTOS(C1_EMISSAO)+C1_NUM+C1_ITEM"
//	#define STR0086 "Selecionando Registros..."
IndRegua("SC1",cIndex,cChave,,,STR065+"SC1")	//"Criando indice para o arquivo "
nIndex := RetIndex("SC1")
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)

dbSeek(xFilial("SC1"))
While !SC1->(Eof()) .And. SC1->C1_FILIAL == xFilial("SC1") .And. SC1->C1_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR068) )	//"Efetuando limpeza das solicitacoes de compra"
	
	nCont++
	
	//Verifica se a solicitacao de compra ser arquivada
	If dUlMes >= SC1->C1_EMISSAO .And. (mv_par01 == 3 .Or. (mv_par01 == 1 .And. !Empty(SC1->C1_PEDIDO) .And. (SC1->C1_QUANT - SC1->C1_QUJE) <= 0) .Or.;
		(mv_par01 == 2 .And. (SC1->C1_QUANT - SC1->C1_QUJE) > 0) )
		nRecno := SC1->(Recno())
		Kx121AGrv("SC1",xFilial("SC1")+DTOS(SC1->C1_EMISSAO)+SC1->C1_NUM+SC1->C1_ITEM,;
		"SC1->C1_FILIAL+DTOS(SC1->C1_EMISSAO)+SC1->C1_NUM+SC1->C1_ITEM")
		DbSelectArea("SC1")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SC1")
	dbSetOrder(nIndex+1)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR068)	//"Efetuando limpeza das solicitacoes de compra"

//Apaga o indice temporario
If !Empty(cIndex)
	Ferase(cIndex+OrdBagExt())
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SC7   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check do ped. de compra  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SC7()

Local nRecno := 0

DbSelectArea("SC7")
DbSetOrder(5)
DbSeek(xFilial("SC7"))
While !SC7->(Eof()) .And. SC7->C7_FILIAL == xFilial("SC7") .And. SC7->C7_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR069) )	//"Efetuando limpeza dos pedidos de compra"

	nCont++

	//Verifica se o pedido de compra pode ser arquivado	
	If dUlMes >= SC7->C7_EMISSAO .And. (mv_par02 == 3 .Or. (mv_par02 == 1 .And. !Empty(SC7->C7_ENCER)) .Or.;
		(mv_par02 == 2 .And. Empty(SC7->C7_ENCER)) )
		nRecno := SC7->(Recno())
		Kx121Grv("SC7",xFilial("SC7")+SC7->C7_NUM+SC7->C7_ITEM+SC7->C7_SEQUEN,1,;
		"SC7->C7_FILIAL+SC7->C7_NUM+SC7->C7_ITEM+SC7->C7_SEQUEN")
		DbSelectArea("SC7")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SC7")
	DbSetOrder(5)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR069)	//"Efetuando limpeza dos pedidos de compra"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121PA6   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check de env. faltantes  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121PA6()

Local nRecno := 0
Local lPA3   := .F.

DbSelectArea("PA6")
DbSetOrder(1)
DbSeek(xFilial("PA6"))
While !PA6->(Eof()) .And. PA6->PA6_FILIAL == xFilial("PA6") .And. PA6->PA6_DATA <= dDataIni

	IncProc( OemToAnsi(STR070) )	//"Efetuando limpeza dos envelopes faltantes"
	
	nCont++
	
	lPA3 := .T.
	nRecno := PA6->(Recno())
	Kx121Grv("PA1",xFilial("PA1")+PA6->PA6_ENVELO+PA6->PA6_CLIENT+PA6->PA6_LOJA,1,"PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA")
	Kx121Grv("PA2",xFilial("PA2")+PA6->PA6_ENVELO+PA6->PA6_CLIENT+PA6->PA6_LOJA,1,"PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA1->PA1_LOJA")
	Kx121Grv("PA5",xFilial("PA5")+PA6->PA6_ENVELO+PA6->PA6_CLIENT+PA6->PA6_LOJA,1,"PA5->PA5_FILIAL+PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA")
	Kx121Grv("PC3",xFilial("PC3")+PA6->PA6_ENVELO+PA6->PA6_CLIENT+PA6->PA6_LOJA,1,"PC3->PC3_FILIAL+PC3->PC3_ENVELO+PC3->PC3_CODCLI+PC3->PC3_LOJA")
	Kx121Grv("PA4",xFilial("PA4")+PA6->PA6_ENVELO+PA6->PA6_CLIENT+PA6->PA6_LOJA,2,"PA4->PA4_FILIAL+PA4->PA4_ENVELO+PA4->PA4_CODCLI+PA4->PA4_LOJA")
	Kx121Grv("PA6",xFilial("PA6")+PA6->PA6_ENVELO+PA6->PA6_CLIENT+PA6->PA6_LOJA,2,"PA6->PA6_FILIAL+PA6->PA6_ENVELO+PA6->PA6_CLIENT+PA6->PA6_LOJA")
	DbSelectArea("PA6")
	DbGoto(nRecno)
	
	DbSelectArea("PA6")
	DbSetOrder(1)
	DbSkip()
	
End

//Apaga registros do PA3 se nao existir item no PA4
If lPA3
	DbSelectArea("PA3")
	DbSetOrder(1)
	DbSeek(xFilial("PA3"))
	While !PA3->(Eof()) .And. PA3->PA3_FILIAL == xFilial("PA3")
		DbSelectArea("PA4")
		DbSetOrder(1)
		If !DbSeek(xFilial("PA4")+PA3->PA3_GUIA)
			Kx121Grv("PA3",xFilial("PA3")+PA3->PA3_GUIA,1,"PA3->PA3_FILIAL+PA3->PA3_GUIA")
		EndIf
		DbSelectArea("PA3")
		DbSkip()
	End
EndIf

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR070)	//"Efetuando limpeza dos envelopes faltantes"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SC5   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check do ped. de venda   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SC5()

Local nRecno := 0

DbSelectArea("SC5")
DbSetOrder(2)
DbSeek(xFilial("SC5"))
While !SC5->(Eof()) .And. SC5->C5_FILIAL == xFilial("SC5") .And. SC5->C5_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR071) )	//"Efetuando limpeza dos pedidos de venda"
	
	nCont++

	//Verifica se o pedido de venda pode ser arquivado	
	If dUlMes >= SC5->C5_EMISSAO .And. (mv_par03 == 3 .Or. (mv_par03 ==1 .And. !Empty(SC5->C5_NOTA)) .Or.;
		(mv_par03 == 2 .And. Empty(SC5->C5_NOTA)) )
                nRecno := SC5->(Recno())
		Kx121Grv("SC9",xFilial("SC9")+SC5->C5_NUM,1,"SC9->C9_FILIAL+SC9->C9_PEDIDO")
		Kx121Grv("SC6",xFilial("SC6")+SC5->C5_NUM,1,"SC6->C6_FILIAL+SC6->C6_NUM")
		Kx121Grv("SC5",xFilial("SC5")+SC5->C5_NUM,1,"SC5->C5_FILIAL+SC5->C5_NUM")
		DbSelectArea("SC5")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SC5")
	DbSetOrder(2)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR071)	//"Efetuando limpeza dos pedidos de venda"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SE3   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check comissoes			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SE3()

Local nRecno := 0
Local cIndex,cChave,nIndex

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice por Data da EmissÆo										  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE3")
cIndex := CriaTrab(nil,.f.)
cChave := "E3_FILIAL+DTOS(E3_EMISSAO)+E3_VEND+E3_PREFIXO+E3_NUM+E3_PARCELA"
//	#define STR0086 "Selecionando Registros..."
IndRegua("SE3",cIndex,cChave,,,STR065+"SE3")	//"Criando indice para o arquivo "
nIndex := RetIndex("SE3")
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)

dbSeek(xFilial("SE3"))
While !SE3->(Eof()) .And. SE3->E3_FILIAL == xFilial("SE3") .And. SE3->E3_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR072) )	//"Efetuando limpeza das comissoes"
	
	nCont++
	
	If mv_par04 == 3 .Or. ((mv_par04 ==1 .And. !Empty(SE3->E3_DATA)) .Or. (mv_par04 == 2 .And. Empty(SE3->E3_DATA)) )
		nRecno := SE3->(Recno())
		Kx121AGrv("SE3",xFilial("SE3")+DTOS(SE3->E3_EMISSAO)+SE3->E3_VEND+SE3->E3_PREFIXO+SE3->E3_NUM+SE3->E3_PARCELA,;
		"SE3->E3_FILIAL+DTOS(SE3->E3_EMISSAO)+SE3->E3_VEND+SE3->E3_PREFIXO+SE3->E3_NUM+SE3->E3_PARCELA")
		DbSelectArea("SE3")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SE3")
	dbSetOrder(nIndex+1)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR072)	//"Efetuando limpeza das comissoes"

//Apaga o indice temporario
If !Empty(cIndex)
	Ferase(cIndex+OrdBagExt())
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SL1   ³ Autor ³ Ronaldo             ³ Data ³25.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check de orcamentos		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SL1()

Local nRecno := 0
Local nEnvelope
Local lAltEnv := .F.

DbSelectArea("SL1")
DbSetOrder(4)
DbSeek(xFilial("SL1"))
While !SL1->(Eof()) .And. SL1->L1_FILIAL == xFilial("SL1") .And. SL1->L1_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR073) )	//"Efetuando limpeza dos orcamentos"

	nCont++
	
	If dUlMes >= SL1->L1_EMISSAO
		If SL1->L1_DTLIM <= dDataIni .And. Empty(SL1->L1_DOC) .And. Empty(SL1->L1_SERIE)
			lAltEnv := .T.
			nRecno := SL1->(Recno())
			Kx121Grv("SL2",xFilial("SL2")+SL1->L1_NUM,1,"SL2->L2_FILIAL+SL2->L2_NUM",lAltEnv)
			Kx121Grv("SL4",xFilial("SL4")+SL1->L1_NUM,1,"SL4->L4_FILIAL+SL4->L4_NUM")
			Kx121Grv("SL1",xFilial("SL1")+SL1->L1_NUM,1,"SL1->L1_FILIAL+SL1->L1_NUM")
			DbSelectArea("SL1")
			DbGoto(nRecno)
		EndIf
	EndIf
	
	lAltEnv := .F.
	DbSelectArea("SL1")
	DbSetOrder(4)
	DbSkip()
	
End

If Len(aEnvelope) > 0
	For nEnvelope := 1 to Len(aEnvelope)
		AltEnv(aEnvelope[nEnvelope])		//Altera status do envelope de orcamentos que perderam a validade
	Next mEnvelope
	aEnvelope := {}
EndIf

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR073)	//"Efetuando limpeza dos orcamentos"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121PA8   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check das perdas			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121PA8()

Local nRecno := 0

DbSelectArea("PA8")
DbSetOrder(1)
DbSeek(xFilial("PA8"))
While !PA8->(Eof()) .And. PA8->PA8_FILIAL == xFilial("PA8") .And. PA8->PA8_DATA <= dDataIni

	IncProc( OemToAnsi(STR074) )	//"Efetuando limpeza das perdas"

	nCont++
	
	nRecno := PA8->(Recno())
	Kx121Grv("PA8",xFilial("PA8")+DTOS(PA8->PA8_DATA)+PA8->PA8_PRODUT,1,"PA8->PA8_FILIAL+DTOS(PA8->PA8_DATA)+PA8->PA8_PRODUT")
	DbSelectArea("PA8")
	DbGoto(nRecno)
	
	DbSelectArea("PA8")
	DbSetOrder(1)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR074)	//"Efetuando limpeza das perdas"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121PB6   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check do batimento de cx.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121PB6()

Local nRecno := 0
Local cIndex,cChave,nIndex

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice por Data da EmissÆo										  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PB6")
cIndex := CriaTrab(nil,.f.)
cChave := "PB6_FILIAL+DTOS(PB6_DTFECH)+PB6_COD+PB6_MOEDA"
//	#define STR0086 "Selecionando Registros..."
IndRegua("PB6",cIndex,cChave,,,STR065+"PB6")	//"Criando indice para o arquivo "
nIndex := RetIndex("PB6")
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)

DbSeek(xFilial("PB6"))
While !PB6->(Eof()) .And. PB6->PB6_FILIAL == xFilial("PB6") .And. PB6->PB6_DTFECH <= dDataIni

	IncProc( OemToAnsi(STR075) )	//"Efetuando limpeza do batimento de caixa"

	nCont++
	
	nRecno := PB6->(Recno())
	Kx121AGrv("PB6",xFilial("PB6")+DTOS(PB6->PB6_DTFECH)+PB6->PB6_COD+PB6->PB6_MOEDA,;
	"PB6->PB6_FILIAL+DTOS(PB6->PB6_DTFECH)+PB6->PB6_COD+PB6->PB6_MOEDA")
	DbSelectArea("PB6")
	DbGoto(nRecno)
	
	DbSelectArea("PB6")
	dbSetOrder(nIndex+1)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR075)	//"Efetuando limpeza do batimento de caixa"

//Apaga o indice temporario
If !Empty(cIndex)
	Ferase(cIndex+OrdBagExt())
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121PB8   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check dos contadores	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121PB8()

Local nRecno := 0

DbSelectArea("PB8")
DbSetOrder(1)
DbSeek(xFilial("PB8"))
While !PB8->(Eof()) .And. PB8->PB8_FILIAL == xFilial("PB8") .And. PB8->PB8_DATA <= dDataIni

	IncProc( OemToAnsi(STR076) )	//"Efetuando limpeza dos contadores do Minilab"

	nCont++
	
	nRecno := PB8->(Recno())
	Kx121Grv("PB8",xFilial("PB8")+DTOS(PB8->PB8_DATA)+PB8->PB8_NUMMAQ,1,"PB8->PB8_FILIAL+DTOS(PB8->PB8_DATA)+PB8->PB8_NUMMAQ")
	DbSelectArea("PB8")
	DbGoto(nRecno)
	
	DbSelectArea("PB8")
	DbSetOrder(1)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR076)	//"Efetuando limpeza dos contadores do Minilab"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SE5   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check de sangrias		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³                         ATUALIZACOES SOFRIDAS                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³           Motivo da Alteracao            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Magh Moura  ³11/10/05³087374³Verifica se a tabela eh compartilhada e se³±±
±±³            ³        ³      ³for compartilhada verifica campo E5_MSFIL ³±±
±±³            ³        ³      ³ao invez do campo E5_FILIAL uma vez que   ³±±
±±³            ³        ³      ³o campo E5_FILIAL estara branco.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SE5()

Local nRecno := 0
                        

dbSelectArea("SX2")
dbSeek("SE5")
If SX2->X2_MODO == "E" //Exclusivo
                            
	DbSelectArea("SE5")
	DbSetOrder(1) //E5_FILIAL+DTOS(E5_DATA)+E5_BANCO+E5_AGENCIA+E5_CONTA+E5_NUMCHEQ
	DbSeek(xFilial("SE5"))
	While !SE5->(Eof()) .And. SE5->E5_FILIAL == xFilial("SE5") .And. SE5->E5_DATA <= dDataIni
	
		IncProc( OemToAnsi(STR077))	//"Efetuando limpeza das sangrias e trocos"
	
		nCont++
		
		nRecno := SE5->(Recno())
		Kx121Grv("SE5",xFilial("SE5")+SE5->E5_TIPODOC+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+DTOS(SE5->E5_DATA),2,;
		"SE5->E5_FILIAL+SE5->E5_TIPODOC+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+DTOS(SE5->E5_DATA)")
		DbSelectArea("SE5")
		DbGoto(nRecno)
		
		DbSelectArea("SE5")
		DbSetOrder(1)
		DbSkip()
		
	End                     
Else //compartilhado
	DbSelectArea("SE5")
	DbOrderNickName("KEXSE53") //E5_MSFIL+DTOS(E5_DATA)+E5_BANCO+E5_AGENCIA+E5_CONTA+E5_NUMCHEQ
	DbSeek(cFilAnt)
	While !SE5->(Eof()) .And. SE5->E5_MSFIL == cFilAnt .And. SE5->E5_DATA <= dDataIni
	
		IncProc( OemToAnsi(STR077))	//"Efetuando limpeza das sangrias e trocos"
	
		nCont++
		
		nRecno := SE5->(Recno())                                                                                                      //F
		Kx121Grv("SE5",SE5->E5_MSFIL+SE5->E5_TIPODOC+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+DTOS(SE5->E5_DATA),15,;
		"SE5->E5_MSFIL+SE5->E5_TIPODOC+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+DTOS(SE5->E5_DATA)")
		DbSelectArea("SE5")
		DbGoto(nRecno)
		
		DbSelectArea("SE5")
		DbOrderNickName("KEXSE53")
		DbSkip()
		
	End                     
Endif
	
	
//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,OemToAnsi(STR077))	//"Efetuando limpeza das sangrias e trocos"
                    

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SD3   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check de movtos internos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SD3()

Local nRecno := 0

DbSelectArea("SD3")
DbSetOrder(6)
DbSeek(xFilial("SD3"))
While !SD3->(Eof()) .And. SD3->D3_FILIAL == xFilial("SD3") .And. SD3->D3_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR078) )	//"Efetuando limpeza dos movimentos internos"

	nCont++
	
	If dUlMes >= SD3->D3_EMISSAO
		nRecno := SD3->(Recno())
		Kx121Grv("SD3",xFilial("SD3")+SD3->D3_COD+SD3->D3_LOCAL+SD3->D3_NUMSEQ,3,"SD3->D3_FILIAL+SD3->D3_COD+SD3->D3_LOCAL+SD3->D3_NUMSEQ")
		DbSelectArea("SD3")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SD3")
	DbSetOrder(6)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR078)	//"Efetuando limpeza dos movimentos internos"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SB7   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check do inventario		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SB7()

Local nRecno := 0

DbSelectArea("SB7")
DbSetOrder(1)
DbSeek(xFilial("SB7"))
While !SB7->(Eof()) .And. SB7->B7_FILIAL == xFilial("SB7") .And. SB7->B7_DATA <= dDataIni

	IncProc( OemToAnsi(STR079) )	//"Efetuando limpeza do inventario"

	nCont++
	
	If dUlMes >= SB7->B7_DATA
		nRecno := SB7->(Recno())
		Kx121Grv("SB7",xFilial("SB7")+DTOS(SB7->B7_DATA)+SB7->B7_COD+SB7->B7_LOCAL+SB7->B7_LOCALIZ,1,;
		"SB7->B7_FILIAL+DTOS(SB7->B7_DATA)+SB7->B7_COD+SB7->B7_LOCAL+SB7->B7_LOCALIZ")
		DbSelectArea("SB7")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SB7")
	DbSetOrder(1)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR079)	//"Efetuando limpeza do inventario"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121SB9   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check saldos  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121SB9()

Local nRecno := 0
Local cIndex,cChave,nIndex             
Local _Local
Local _Cod
Local lAtuB9

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice por Data da EmissÆo										  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB9")
cIndex := CriaTrab(nil,.f.)
cChave := "B9_FILIAL+DTOS(B9_DATA)+B9_COD+B9_LOCAL"
//	#define STR0086 "Selecionando Registros..."
IndRegua("SB9",cIndex,cChave,,,STR065+"SB9")	//"Criando indice para o arquivo "
nIndex := RetIndex("SB9")
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)

dbSeek(xFilial("SB9"))
While !SB9->(Eof()) .And. SB9->B9_FILIAL == xFilial("SB9") .And. SB9->B9_DATA <= dDataIni

	IncProc( OemToAnsi(STR080) )	//"Efetuando limpeza dos saldos finais"

	nCont++
	
	If dUlMes > SB9->B9_DATA
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ BOPS 75151 ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Implementado  por Daniel Possebon em 29/10/2004          ³
		//³                                                         ³
		//³Checagem para nao permitir queimar registros do B9 quando³
		//³nao houver um registro posterior com data.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRecno := SB9->(Recno())
		If SB9->B9_DATA == CtoD(Space(08))
			_Cod   := SB9->B9_COD
			_Local := SB9->B9_LOCAL
			DbSelectArea("SB9")
			DbSetOrder(1)
			If DbSeek(xFilial("SB9")+_Cod+_Local)
				While SB9->B9_FILIAL == xFilial("SB9") .And. SB9->B9_COD == _Cod .And. SB9->B9_Local == _Local
					If SB9->B9_DATA != CtoD(Space(08))
						lAtuB9 := .T.
						Exit
					Else
						lAtuB9 := .F.
					EndIF
					DbSkip()
				EndDO
			EndIF
		Else
			lAtuB9 := .T.
		EndIF
		DbGoTo(nRecno)
		If lAtuB9
			Kx121AGrv("SB9",xFilial("SB9")+DTOS(SB9->B9_DATA)+SB9->B9_COD+SB9->B9_LOCAL,;
			"SB9->B9_FILIAL+DTOS(SB9->B9_DATA)+SB9->B9_COD+SB9->B9_LOCAL")
		EndIF
		DbSelectArea("SB9")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SB9")
	dbSetOrder(nIndex+1)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR080)	//"Efetuando limpeza dos saldos finais"

//Apaga o indice temporario
If !Empty(cIndex)
	Ferase(cIndex+OrdBagExt())
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³KX121Remito ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check Remitos            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq				                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121Remito()

Local nRecno  := 0
Local lRemito := .F.
Local aArea   := {}
Local cChaveRem  := ""

DbSelectArea("SF2")
DbOrderNickName("KEXSF22")
DbSeek(xFilial("SF2"))
While !SF2->(Eof()) .And. SF2->F2_FILIAL == xFilial("SF2") .And. SF2->F2_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR081) )	//"Efetuando limpeza das guias de despacho"
    
    If !AllTrim(SF2->F2_ESPECIE) $ "RFN|RFD|RFB"
       DbSkip()
       Loop
    EndIf
    
	nCont++
	
	//Dado do remito, verificar se exite NF gerada para o mesmo
	If mv_par07 != 3
	   aArea  := GetArea()
	   cChaveRem  := SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_SERIE+SF2->F2_DOC
	   SD2->(DbSetOrder(9))
	   If SD2->(DbSeek(xFilial("SD2")+cChaveRem))
	      While SD2->(!Eof()) .And. xFilial("SD2") == SD2->D2_FILIAL .And. SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_SERIREM+SD2->D2_REMITO == cChaveRem ;
	         .And. !lRemito  
	      
	         If SD2->D2_TIPODOC != "01"  //NF de Saida
	            SD2->(DbSkip())
	            Loop
	         EndIf
	         
	         lRemito  := .T.
	         
	         SD2->(DbSkip())   
	      End
	   EndIf
	   RestArea(aArea)
	EndIf
	                                                         //Classificados
	If dUlMes >= SF2->F2_EMISSAO .And. (mv_par07 == 3 .Or. (mv_par07 == 1 .And. lRemito) .Or. ;
	    (mv_par07 == 2 .And. !lRemito))    
	    //Em aberto
		nRecno := SF2->(Recno())		
		Kx121Grv("SD2",xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA,3,;
		"SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA")
		Kx121Grv("SF2",xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA,1,;
		"SF2->F2_FILIAL+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA")
		DbSelectArea("SF2")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SF2")
	DbOrderNickName("KEXSF22")
	DbSkip()		
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR081)	//"Efetuando limpeza das guias de despacho"

nTam  := SF1->(LastRec())
nCont := 1

ProcRegua(nTam)

DbSelectArea("SF1")
DbSetOrder(6)
DbSeek(xFilial("SF1"))
While !SF1->(Eof()) .And. SF1->F1_FILIAL == xFilial("SF1") .And. SF1->F1_EMISSAO <= dDataIni

	IncProc( OemToAnsi(STR082) )	//"Efetuando limpeza das guias de despacho"

    If !AllTrim(SF1->F1_ESPECIE) $ "RCN|RCD|RCB"
       DbSkip()
       Loop
    EndIf

	nCont++
	
	//Dado do remito, verificar se exite NF gerada para o mesmo
	If mv_par07 != 3
	   aArea  := GetArea()
	   cChaveRem  := SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_SERIE+SF1->F1_DOC
	   SD1->(DbSetOrder(10))
	   If SD1->(DbSeek(xFilial("SD1")+cChaveRem))
	      While SD1->(!Eof()) .And. xFilial("SD1") == SD1->D1_FILIAL .And. SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_SERIREM+SD1->D1_REMITO == cChaveRem ;
	         .And. !lRemito  
	      
	         If SD1->D1_TIPODOC != "10"  //NF de entrada
	            SD1->(DbSkip())
	            Loop
	         EndIf
	         
	         lRemito  := .T.
	         
	         SD1->(DbSkip())   
	      End
	   EndIf
	   RestArea(aArea)
	EndIf
	
	If dUlMes >= SF1->F1_EMISSAO .And. (mv_par07 == 3 .Or. (mv_par07 == 1 .And. lRemito);
		.Or. (mv_par07 == 2 .And. !lRemito) )
		nRecno := SF1->(Recno())
		Kx121Grv("SD1",xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,1,;
		"SD1->D1_FILIAL+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA")
		Kx121Grv("SF1",xFilial("SF1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,1,;
		"SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA")
		DbSelectArea("SF1")
		DbGoto(nRecno)
	EndIf
	
	DbSelectArea("SF1")
	DbSetOrder(6)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR082)	//"Efetuando limpeza das guias de despacho"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ KX121PE4   ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para arquivos registros do check do hist. fidelidade³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 																			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function KX121PE4()

Local nRecno := 0
Local cIndex,cChave,nIndex

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice por Data da EmissÆo										  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PE4")
cIndex := CriaTrab(nil,.f.)
cChave := "PE4_FILIAL+DTOS(PE4_DATA)+PE4_COD+PE4_LOJA"
//	#define STR0086 "Selecionando Registros..."
IndRegua("PE4",cIndex,cChave,,,STR065+"PE4")	//"Criando indice para o arquivo "
nIndex := RetIndex("PE4")
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF
dbSetOrder(nIndex+1)

DbSeek(xFilial("PE4"))
While !PE4->(Eof()) .And. PE4->PE4_FILIAL == xFilial("PE4") .And. PE4->PE4_DATA <= dDataIni

	IncProc( OemToAnsi(STR083) )	//"Efetuando limpeza do historico da fidelidade"

	nCont++
	
	nRecno := PE4->(Recno())
	Kx121AGrv("PE4",xFilial("PE4")+DTOS(PE4->PE4_DATA)+PE4->PE4_COD+PE4->PE4_LOJA,;
	"PE4->PE4_FILIAL+DTOS(PE4->PE4_DATA)+PE4->PE4_COD+PE4->PE4_LOJA")
	DbSelectArea("PE4")
	DbGoto(nRecno)
	
	DbSelectArea("PE4")
	dbSetOrder(nIndex+1)
	DbSkip()
	
End

//Funcao para atualizar a regua de registros
MoveRegua(nCont,nTam,STR083)	//"Efetuando limpeza do historico da fidelidade"

//Apaga o indice temporario
If !Empty(cIndex)
	Ferase(cIndex+OrdBagExt())
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AltEnv     ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Altera o status de envelopes que estao em orcamentos ven-  ³±±
±±³			 ³ cidos.																     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cChave - Chave para busca no PA1									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AltEnv(cChave)

Local cStatus := "P"

DbSelectArea("PA5")
DbSetOrder(1)
If DbSeek(xFilial("PA5")+cChave)
	While !PA5->(Eof()) .And. PA5->PA5_FILIAL == xFilial("PA5") .And. ;
		PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == cChave
		
		PA5->(DbSkip())
	End
	PA5->(DbSkip(-1))
	If	PA5->PA5_FILIAL+PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == xFilial("PA5")+cChave
		cStatus := IIF(!(PA5->PA5_STATUS $ "P/N"),cStatus,PA5->PA5_STATUS)
	EndIf
EndIf

DbSelectArea("PA1")
DbSetOrder(1)
If DbSeek(xFilial("PA1")+cChave) .And. !(PA1->PA1_FLGSTA $ "A/C/F/T")
	RecLock("PA1",.F.)
	PA1->PA1_FLGSTA := cStatus
	MsUnlock()
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MoveRegua  ³ Autor ³ Ronaldo             ³ Data ³28.10.02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para atualizar a regua de registros					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MontaArq					                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nAtu - Registro atual		   									  ³±±
±±³			 ³ nMax - Total de registros											  ³±±
±±³			 ³ cMens- Mensagem da regua											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MoveRegua(nAtu,nMax,cMens)

Local nW

For nW := nAtu to nMax

	IncProc(OemToAnsi(cMens))
	
Next nW

Return
