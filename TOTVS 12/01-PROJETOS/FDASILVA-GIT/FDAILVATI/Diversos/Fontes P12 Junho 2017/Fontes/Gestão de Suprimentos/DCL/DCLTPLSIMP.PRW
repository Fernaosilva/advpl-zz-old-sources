#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} DCLA010TOK()
Valida se os campos obrigatorios do SIMP estao preenchidos
Adaptação da função A010TOK
@author Itamar Oliveira
@since 18/01/2005
@version 1.0
/*/
//-------------------------------------------------------------------

Function DCLA010TOK()
Local lReturn	:= .T.
Local cMens	:= ""

If Empty(M->DH5_CLTRIB) .Or. Empty(M->DH5_PREQUI)
	cMens += "Campos obrigatórios não preenchidos. Verifique o valor dos campos Classif.Trib e Requisita na pasta Complemento DCL"
	Alert(cMens)
	lReturn := .F.
EndIf

If lReturn .And. AllTrim(M->DH5_CODSIMP) <> ""
	If AllTrim(M->B1_SEGUM) == "" .Or. M->B1_CONV == 0 .Or. AllTrim(M->B1_TIPCONV) == ""
		cMens := "E obrigatorio o preenchimento dos campos Seg.Un.Medi., Fator Conv. e Tipo de Conv "
		cMens += "na pasta Cadastrais para o calculo do peso do produto em KG. Portanto a 2nd "
		cMens += "Unidade de Medida devera ser KG caso não use a terceira unidade de medida"
		Alert(cMens)
		lReturn:=.F.
	ElseIf AllTrim(M->B1_SEGUM) != "KG"
		cMens := "A 2nd Unidade de Medida deve ser KG. Por favor, preencha corretamente o campo."
		Alert(cMens)
		lReturn:=.F.
	Endif
Endif

Return lReturn
