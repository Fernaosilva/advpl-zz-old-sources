#include "RWMAKE.CH"
#include "PROTHEUS.CH"
#include "UPDATFMI.CH"

//Fecha de la ultima actualizacion realizada
#define CMP_LAST_UPDATED "01/11/2016"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ LdLtATFMI ³ Autor  ³ Luis Samaniego      | Fecha ³ 01/11/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descripcion³ Carga las actualizaciones del SIGAATF para MI.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso        ³ UPDCTBMI                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                          ACTUALIZACIONES                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Fecha    ³ Comentario                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ L. Samaniego ³ 30/10/14 ³ Se crea el parametro MV_PERDEPR                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³          ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function LdLtATFMI()

	Do Case
		Case cPaisLoc == "ARG"
			aAdd( aLista, { .F., "01", OemToAnsi(STR0001) + " MV_PERDEPR ", Ctod("28/10/2016"), Ctod('/ /') } )
	EndCase
	
Return (Nil)

Function LdUpATFMI( cAtu )
Local aArea		:= GetArea()

	Do Case
		Case cPaisLoc == "ARG"
			If ( cAtu == "01" )
				
				dbSelectArea("SX6")
				dbSetOrder(1)
				If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PERDEPR"))
									// "X6_FIL", 					"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",													"X6_DSCSPA",													"X6_DSCENG",													"X6_DESC2",				"X6_DSCSPA2",				"X6_DSCENG2",				"X6_DESC3",	"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
					aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PERDEPR",	"C",		"Calendario Fiscal Contable. Formato MM/DD|MM|DD.",		"Calendario Fiscal Contable. Formato MM/DD|MM|DD.",		"Calendario Fiscal Contable. Formato MM/DD|MM|DD.",		"Ejemplo 01/01|12/31.",	"Ejemplo 01/01|12/31.",	"Ejemplo 01/01|12/31.",	"",				"",				"",				"",				"",				"",				"U",			"S"	})			
				Endif
				
			EndIf
	EndCase
	
	RestArea(aArea)
Return Nil