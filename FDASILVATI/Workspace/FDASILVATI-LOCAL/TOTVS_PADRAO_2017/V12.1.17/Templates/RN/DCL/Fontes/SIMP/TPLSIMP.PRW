#INCLUDE "PROTHEUS.CH"

// As funcoes de pontos de entrada para este template deverao estar nesse fonte

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A010TOK  ³ Autor ³ Itamar Oliveira       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se os campos obrigatorios do SIMP estao preenchidos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A010TOK()			                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function A010TOK()
Local lReturn:=.T., cMens:=""

If SB1->(Fieldpos("B1_CODSIMP")) <> 0
	If AllTrim(M->B1_CODSIMP) <> ""
		If AllTrim(M->B1_SEGUM) == "" .Or. M->B1_CONV == 0 .Or. AllTrim(M->B1_TIPCONV) == ""
			cMens:="E obrigatorio o preenchimento dos campos Seg.Un.Medi., Fator Conv. e Tipo de Conv "
			cMens:=cMens+"na pasta Cadastrais para o calculo do peso do produto em KG. Portanto a 2nd "
			cMens:=cMens+"Unidade de Medida devera ser KG caso não use a terceira unidade de medida"
			Alert(cMens)
			lReturn:=.F.
		ElseIf AllTrim(M->B1_SEGUM) != "KG" .And. SB5->(Fieldpos("B5_CONVDCL")) == 0
			cMens:="A 2nd Unidade de Medida deve ser KG. Por favor, preencha corretamente o campo."
			Alert(cMens)
			lReturn:=.F.
		Endif
	EndIf
Endif

Return lReturn
