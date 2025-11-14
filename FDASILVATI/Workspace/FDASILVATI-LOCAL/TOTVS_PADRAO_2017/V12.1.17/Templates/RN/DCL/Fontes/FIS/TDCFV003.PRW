/*/                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ExecBlock ³TDCFV003  ³ Por:Antonio Cordeiro de Moura ³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida digitacao do campo estado na tabela de MVA          ³±±
±±³          ³                                                            ³±±      
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Template Combustiveis/Fiscal                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#include "rwmake.ch"

Template Function TDCFV003()
Local _lRet		:=.T.
Local _Mens		:="" 
Local I:=0
CHKTEMPLATE("DCLFIS")
FOR I:=1 TO LEN(M->LBX_UF)
	IF SUBSTR(M->LBX_UF,I,1)=="/"   .AND. ! EMPTY(SUBSTR(M->LBX_UF,I-2,2))
		IF ! SX5->(DBSEEK(XFILIAL()+"12"+SUBSTR(M->LBX_UF,I-2,2)))
			_Mens+=" Estado  :"+SUBSTR(M->LBX_UF,I-2,2)+" Nao Localizado na Tabela 12"+CHR(13)
            _lRet:=.F.
		ENDIF
	ENDIF
NEXT

IF ! _lRet
   MsgBox (_Mens,"Dados Invalidos","Info")
Endif

IF SUBSTR(M->LBX_UF,1,2)=="  "
   MsgBox("Estado deve ser informado","Atencao","Info")
   _lRet:=.F.
ENDIF

Return(_lRet)
