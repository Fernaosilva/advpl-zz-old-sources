/*/                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ExecBlock ³TDCFV001  ³ Por:Antonio Cordeiro de Moura ³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida digitacao do campo classificacao tributaria do      ³±±
±±³          ³ produto                                                    ³±±      
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Template Combustiveis/Fiscal                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"

Template Function TDCFV001()
Local _lRet		:=.T.
Local _Mens		:="" 
Local I			:=0 
Local cTabela   := "17"
Local cTabSX5   := "I7"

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
//| Validando digitacao do campo classificacao tributaria do produto            |
//+-----------------------------------------------------------------------------+

FOR I:=1 TO LEN(M->LBX_PROD)
	IF SUBSTR(M->LBX_PROD,I,1)=="/"   .AND. ! EMPTY(SUBSTR(M->LBX_PROD,I-3,3))
		IF ! LX5->(DBSEEK(XFILIAL()+"17"+SUBSTR(M->LBX_PROD,I-3,3)))
			_Mens+=" Grupo Produto :"+SUBSTR(M->LBX_PROD,I-3,3)+" Nao Localizado na Tabela 17"+CHR(13)
            _lRet:=.F.
		Else
		   lExiste:=.T.
		ENDIF
	ENDIF
NEXT

IF ! _lRet
   MsgBox (_Mens,"Dados Invalidos","Alert")
Endif
IF SUBSTR(M->LBX_PROD,1,3)=="   "
   MsgBox("Grupo de Produtos deve ser informado","Atencao","Info")
   _lRet:=.F.
ENDIF


Return(_lRet)
