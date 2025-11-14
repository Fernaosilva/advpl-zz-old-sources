/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TDCEE002 ³ Autor ³ Antonio Cordeiro      ³ Data ³julho/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calculo Volume de Produto no Tanque com Base em Fatores    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template Estoque Combustiveis                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"

Template Function TDCEE002()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cFaixa  :=ALLTRIM(SUPERGETMV('MV_FXARQ',.F.,'I'))


SetPrvt("_CALIAS,_CINDEX,_NRECNO,nCONTA,_VOLUME,_SELO")
CHKTEMPLATE("DCLEST")
_cAlias := Alias()
_cIndex := IndexOrd()
_nRecno := Recno()
nConta  := 0
_nVolume := 0

_SELO:= GETMV("MV_X_SELO")
dbSelectArea("LB4")
dbSetOrder(1)
dbSeek(xFilial()+M->LB3_TANQUE,.F.)

While !eof() .and. LB4->LB4_FILIAL==xFilial() .and. LB4->LB4_TANQUE==M->LB3_TANQUE
	
	If (M->LB3_ALTPRO) >= LB4->LB4_CMINI .and. (M->LB3_ALTPRO) <= LB4->LB4_CMFIM
		
		IF cFaixa=='F'
			nconta:= LB4->LB4_CMFIM - M->LB3_ALTPRO
		Else
			nconta:= M->LB3_ALTPRO - LB4->LB4_CMINI
		Endif
		
		If nconta > 0
			If M->LB3_ALTPRO >= _SELO
				IF cFaixa=='F'
					_nvolume:= Int((LB4->LB4_ACUM - NoRound(LB4->LB4_FATOR * nconta)-LB4->LB4_LASTRO))
				ELSE
					_nvolume:= Int((LB4->LB4_ACUM + NoRound(LB4->LB4_FATOR * nconta)-LB4->LB4_LASTRO))
				ENDIF
			Else
				IF cFaixa=='F'
					_nvolume:= Int(LB4->LB4_ACUM - NoRound(LB4->LB4_FATOR * nconta))
				ELSE
					_nvolume:= Int(LB4->LB4_ACUM + NoRound(LB4->LB4_FATOR * nconta))
				ENDIF
			Endif
		else
			If M->LB3_ALTPRO >= _SELO
				_nVolume:= Int(LB4->LB4_ACUM-LB4->LB4_LASTRO)
			Else
				_nVolume:= Int(LB4->LB4_ACUM)
			Endif
		endif
		Exit
	Endif
	DbSelectArea("LB4")
	DbSkip()
Enddo

dbSelectArea(_cAlias)
dbSetOrder(_cIndex)
dbGoTo(_nRecno)
Return(_nVolume)



