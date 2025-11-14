#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "tbiconn.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUMNT02 ³ AUTOR ³ Ricardo Lima                ³ DATA ³ 09/06/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Retorna o custo do Insumo, ch 356283                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR      ³  DATA    ³ ALTERACAO OCORRIDA 		                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ William Rodrigues ³ 16/04/18 ³ #371433 - Ajustado gatilho quando nao existir³±±
±±³                   ³          ³ Local informado pelo usuario                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUMNT02

Local nRetC := 0
Local cQuery := ""  
Local _cLocPad	:= ""	// #371433.n - William Martao Rodrigues

IF M->TL_TIPOREG = 'P'

	If Select("TRB") > 0
 		TRB->(dbCloseArea())
	EndIf
 
 	// #371433.bn - William Martao Rodrigues
	IF M->TL_LOCAL == NIL
		_cLocPad	:= SB1->B1_LOCPAD
	ELSE
		_cLocPad	:= M->TL_LOCAL
	ENDIF
	// #371433.en - William Martao Rodrigues
	
	cQuery  := " SELECT * "
	cQuery  += " FROM " + RetSqlName("SB9") + " " 
	//cQuery  += " WHERE B9_COD = '" + M->TL_CODIGO + "' AND B9_LOCAL = '" + M->TL_LOCAL + "' AND B9_FILIAL = '" + xFilial("SB9") + "' "  // #371433.o - William Martao Rodrigues	
	cQuery  += " WHERE B9_COD = '" + M->TL_CODIGO + "' AND B9_LOCAL = '" + _cLocPad + "' AND B9_FILIAL = '" + xFilial("SB9") + "' "  // #371433.n - William Martao Rodrigues
	cQuery  += " ORDER BY B9_DATA DESC "

	DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRB", .F., .F. )

	nRetC := TRB->B9_CM1

ENDIF

Return(nRetC)