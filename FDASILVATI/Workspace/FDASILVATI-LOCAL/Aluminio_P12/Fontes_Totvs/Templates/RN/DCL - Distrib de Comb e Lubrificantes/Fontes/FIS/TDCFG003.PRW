/*/                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ExecBlock ³TDCFG003  ³ Por:Antonio Cordeiro de Moura ³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a classificacao tributaria do cliente escolhida    ³±±
±±³          ³ pelo usuario, quando o cliente possuir 2 possiveis classif.³±±      
±±³          ³ Retorna: no C5_X_CTCLI o A1_X_CT ou A1_X_CT2               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Template Combustiveis/Fiscal                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"

Template Function TDCFG003()
Local _cRet		:= space(2)

Local cTabela   := "18"
Local cTabSX5   := "I8"

Private  _aOpcoes, _nOpcao
CHKTEMPLATE("DCLFIS")  

//+ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ+
//| Verificando se existe a tabela no LX5, senão, fazer a cópia do SX5 para LX5 |                                            
//+ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ+

	If ! LX5->(DbSeek(xFilial() + cTabela))
		If SX5->(DbSeek(xFilial() + cTabSX5))
			Do While xFilial("LX5") + cTabSX5 == SX5->X5_FILIAL + SX5->X5_TABELA
			dbSelectArea("LX5")
			dbSetOrder(1)
				RecLock("LX5",.T.)
				LX5->LX5_FILIAL := SX5->X5_FILIAL
				LX5->LX5_TABELA := cTabela
				LX5->LX5_CHAVE  := SX5->X5_CHAVE
				LX5->LX5_DESCRI := SX5->X5_DESCRI
				LX5->LX5_DESCSP := SX5->X5_DESCSPA
				LX5->LX5_DESCEN := SX5->X5_DESCENG
				MsUnLock()			
				SX5->(DbSkip())                                              	
			EndDo
		Endif
	Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Somente caso o pedido seja diferente de beneficiamento ou devolucao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !M->C5_TIPO $ "BD"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Solicita ao usuario somente quando o cliente possuir 2 possiveis    ³
	//³ classificacoes tributarias                                          ³ 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !empty(SA1->A1_X_CT2)
                _aOpcoes := 	{SA1->A1_X_CT+" - "+Tabela("18",SA1->A1_X_CT,.F.),;
                				 SA1->A1_X_CT2+" - "+Tabela("18",SA1->A1_X_CT2,.F.)}
		_nOpcao		:= 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao da Interface                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 124,125 To 284,580 Dialog cfatg03dlg Title OemToAnsi(SA1->A1_NOME)
		@ 25,7 To 51,220
		@ 4,7 Say OemToAnsi("Este cliente possui dois tipos possiveis de classificacao tributaria.") Size 190,8
		@ 13,7 Say OemToAnsi("Portanto será necessário escolher a que melhor se adeque a esta situacao") Size 190,8
		@ 31,9 Radio _aOpcoes Var _nOpcao
		@ 59,162 BmpButton Type 1 Action Close(cfatg03dlg)
		Activate Dialog cfatg03dlg
		_cRet := Left(_aOpcoes[_nOpcao],TamSX3('A1_X_CT')[1])
	else
		_cRet := SA1->A1_X_CT
	endif
	
endif	
Return(_cRet)
