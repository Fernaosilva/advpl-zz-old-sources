/*/                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ExecBlock ³TDCFV002  ³ Por:Antonio Cordeiro de Moura ³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida digitacao do campo classificacao tributaria do      ³±±
±±³          ³ cliente                                                    ³±±      
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Template Combustiveis/Fiscal                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch" 

Template Function TDCFV002()
Local _lRet		:=.T.
Local _Mens		:=""     
Local I			:=0  
Local cTabela   := "18"
Local cTabSX5   := "I8"

CHKTEMPLATE("DCLFIS")

//+-----------------------------------------------------------------------------+
//| Verificando se existe a tabela no LX5, senão, fazer a cópia do SX5 para LX5 |                                            |
//+-----------------------------------------------------------------------------+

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

//+-----------------------------------------------------------------------------+
//| Validando digitacao do campo classificacao tributaria do cliente            |
//+-----------------------------------------------------------------------------+

FOR I:=1 TO LEN(M->LBX_CTCLI)
	IF SUBSTR(M->LBX_CTCLI,I,1)=="/"   .AND. ! EMPTY(SUBSTR(M->LBX_CTCLI,I-2,2))
		IF ! LX5->(DBSEEK(XFILIAL()+"18"+SUBSTR(M->LBX_CTCLI,I-2,2)))
			_Mens+=" Grupo Cliente :"+SUBSTR(M->LBX_CTCLI,I-2,2)+" Nao Localizado na Tabela 18"+CHR(13)
            _lRet:=.F.
		Else
		   lExiste:=.T.                                      
		ENDIF
	ENDIF
NEXT

IF ! _lRet
   MsgBox (_Mens,"Dados Invalidos","Alert")
Endif

IF SUBSTR(M->LBX_CTCLI,1,2)=="  "
   MsgBox("Grupo de Clientes deve ser informado","Atencao","info")
   _lRet:=.F.
ENDIF

Return(_lRet)
