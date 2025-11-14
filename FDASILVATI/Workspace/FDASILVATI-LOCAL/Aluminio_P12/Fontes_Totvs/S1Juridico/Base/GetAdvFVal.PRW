#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GetAdvFVal³ Autor ³ Ben-Hur M Castilho    ³ Data ³ 08/04/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Func„o para busca de valores genericos.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GetAdvFVal( ExpC1,ExpX1,ExpX2,ExpN1,ExpX3 ) -> ExpX4       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Alias do Arquivo                                   ³±±
±±³          ³ ExpX1 - Chave a Ser Pesquisada                             ³±±
±±³          ³ ExpX2 - Nome de Campo ou Array de Nomes de Campos          ³±±
±±³          ³ ExpN1 - Ordem da Chave a Ser Pesquisada                    ³±±
±±³          ³ ExpX3 - Valor Default No Caso de Falha                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpX4 - Valor do Campo ou Array de Valores dos Campos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GetAdvFVal( cKeyAlias,xKeyFields,xKeyValue,nKeyOrder,xKeyDefault )

Local xBack  := NIL,;
      lMult  := .F.,;
      nCnt01 := 0

Local cAlias := NIL,;
      nOrder := NIL,;
      nRecNo := NIL


// Begin Sequence

      If (cKeyAlias  == NIL) .Or. ;
	 (xKeyFields == NIL) .Or. ;
	 Empty( xKeyFields )
	 xBack := xKeyDefault ; Break
      EndIf

      cAlias := Alias()
      lMult  := (ValType( xKeyFields ) == "A")

      DbSelectArea( cKeyAlias )

      If !(xKeyValue == NIL)
	 nOrder := IndexOrd() ; nRecNo := Recno()
	 If !(nKeyOrder == NIL) .And. !(nOrder == nKeyOrder)
	    DbSetOrder( nKeyOrder )
	 EndIf
	 DbSeek( xKeyValue,.F. )
      EndIf

      If lMult
	 xBack := {}
	 For nCnt01 := 1 To Len( xKeyFields )
	    AAdd( xBack,FieldGet( FieldPos( xKeyFields[ nCnt01 ] ) ) )
	 Next
      Else
	 xBack := FieldGet( FieldPos( xKeyFields ) )
      EndIf

      If !(xKeyValue == NIL)
	 If !(nKeyOrder == NIL) .And. !(nOrder == nKeyOrder)
	    DbSetOrder( nOrder )
	 EndIf
	 DbGoTo( nRecNo )
      EndIf

      DbSelectArea( cAlias )
// End Sequence

Return( xBack )