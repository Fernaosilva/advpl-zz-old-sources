#INCLUDE "Protheus.ch"
#INCLUDE "RWMAKE.ch"
#INCLUDE "TopConn.ch" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FA080TIT ³ Autor ³ Allan Bonfim          ³ Data ³ 25/03/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada utilizado para bloquear o motivo de baixa ³±±     
±±º          ³ NORMAL na baixa manual do Contas a Pagar.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN - CONTAS A PAGAR                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³17/02/12³Chamado 238189 - Valida os valores informados nos³±±
±±³            ³        ³campos -Descontos e +Multa na baixa manual       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User function FA080TIT()     

Local _lRet		:= .F.
Local _cMotbxcp := UPPER(Alltrim(SuperGetMV("CE_MOTBXCP",,"NORMAL")))    
Local _nVlrSE2  := SE2->E2_VALOR

If ALLTRIM(cMotBx) $ _cMotbxcp
	MsgBox(OemToAnsi("ATENÇÃO - TÍTULO NÃO BAIXADO"+CHR(13)+CHR(10)+"Motivo de baixa "+ ALLTRIM(cMotBx)+" bloqueado."+CHR(13)+CHR(10)+"Selecione um motivo de baixa válido."), "Baixa Contas a Pagar", "STOP")      
	_lRet := .F.
Else                       
	_lRet := .T.
EndIf

//Felipe - 17/02/12 - Chamado 238189 - Valida os valores informados nos campos -Descontos e +Multa
If _lRet .AND. Alltrim(FunName()) == "FINA080"

	If nMulta < 0
		_lRet := .F.
		Aviso( "Não Permitido" , "O Valor da multa deve ser maior que zero. A baixa não será efetuada !!!" , {"Ok"} )
	ElseIf nMulta > 0.10
		_lRet := .F.
		Aviso( "Não Permitido" , "O Valor da multa deve ser no máximo 10 centavos. A baixa não será efetuada !!!" , {"Ok"} )	
	ElseIf nDescont < 0
		_lRet := .F.
		Aviso( "Não Permitido" , "O Valor do desconto deve ser maior que zero. A baixa não será efetuada !!!" , {"Ok"} )	
	ElseIf nDescont > SE2->E2_VALOR * 0.05
		_lRet := .F.
		Aviso( "Não Permitido" , "O Valor do desconto deve ser no máximo 5% do valor da baixa. A baixa não será efetuada !!!" , {"Ok"} )	
	EndIf

EndIf

Return(_lRet)