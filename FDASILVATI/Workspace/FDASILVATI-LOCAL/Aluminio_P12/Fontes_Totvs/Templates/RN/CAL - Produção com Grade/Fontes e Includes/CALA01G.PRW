#INCLUDE "CALA01G.ch"
#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CALA01G  ³ Autor ³ Adauto                ³      ³03/10/2003³±±                                              ³ Data ³ 02/09/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao da Ficha Tecnica                                 ³±±                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PCP                                                        ³±±                                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CALA01G()

cString   	:= "LAL"
cTitulo		:= STR0001 //"Impressao da Ficha Tecnica"
Wnrel		:= "CALA01"
cperg       := ""
cDesc1  	:= STR0002 //"Emite a Ficha Tecnica selecionada"
cDesc2  	:= ""
cDesc3  	:= ""
lHabilDict	:= .F.
aOrdemIndex := NIL
lHabilCompr	:= .T.
cTamRelato	:= "M"
aReturn     := { STR0003, 1,STR0004, 2, 2, 1,"",0 } //"Especial"###"Administracao"
nLastKey    := 0
//                        1         2         3         4         5         6         7         8         9         0         1         2         3
//              012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
cCabec1		:=  STR0005 //"PRODUTO ACABADO           "
cCabec2		:=  STR0006 //"  COMPONENTE                 MP                                    CON1      CON2      CON3      CON4      CON5      CON6"
NomeProg	:= "CALA01"
nTipo		:= 15
nLin 		:= 80
m_pag      	:= 01
lAbortPrint := .F.

CHKTEMPLATE("CAL")

WNREL := SetPrint(cString,NomeProg,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,lHabilDict,aOrdemIndex,lHabilCompr,cTamRelato)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| CImp()},cTitulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ cImp     ³ Autor ³  Adauto               ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicio da Impressao                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CImp()

cCodRef := Left( Sb4->B4_Cod ,7 )

cSql := " SELECT LAL_CODREF AS PRODUTO, LAL_COMPON AS PECA, LF0_DESCRI AS DPECA,  SUBSTRING(LAL_COD,1,7) AS MP, B4_DESC AS DMP, LAL_CON1 AS CON1, LAL_CON2 AS CON2, LAL_CON3 AS CON3, LAL_CON4 AS CON4, LAL_CON5 AS CON5, LAL_CON6 AS CON6 "
cSql += " FROM "  + RetSQLName("LAL") + " A , "  + RetSQLName("SB4") + " B, "  + RetSQLName("LF0") + " C "
cSql += " WHERE A.LAL_FILIAL= '" + XFILIAL("LAL") + "' "
cSql += "   AND B.B4_FILIAL= '" + XFILIAL("SB4") + "' "
cSql += "   AND C.LF0_FILIAL= '" + XFILIAL("LF0") + "' "
cSql += "   AND LAL_CODREF = '" + cCodRef + "' "
cSql += "   AND SUBSTRING(LAL_COD,1,7) = B4_COD "
cSql += "   AND LAL_COMPON = LF0_CHAVE "
cSql += "   AND A.D_E_L_E_T_ = '' "
cSql += "   AND B.D_E_L_E_T_ = '' "
cSql += "   AND C.D_E_L_E_T_ = '' "
TCQUERY cSql NEW ALIAS "PED"

DbSelectArea("PED")
DbGoTop()

SetRegua(Reccount())


While !EOF()
	If lAbortPrint
		@nLin,00 PSAY STR0007 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	nLin:=Cabec(cTitulo,cCabec1,cCabec2,NomeProg,cTamRelato,nTipo)
	_PROD := PED->PRODUTO
	nLin++
	@ nLin,001 PSAY  PED->PRODUTO
	nLin++
	@ nLin,001 PSAY "-----------------------------------------------------------------------------------------------------------------------------------------------------"
	nLin++
	
	While _PROD == PED->PRODUTO .AND. !EOF()
		
		If nLin >= 60
			nLin:=Cabec(cTitulo,cCabec1,cCabec2,NomeProg,cTamRelato,nTipo)
			nLin:= 8
		EndIf
		
		@ nLin,002 PSAY  SUBSTRING(PED->PECA,1,3)
		@ nLin,006 PSAY  SUBSTRING(PED->DPECA,1,21)
		@ nLin,029 PSAY  PED->MP
		@ nLin,038 PSAY  SUBSTRING(PED->DMP,1,25)
		@ nLin,065 PSAY  PED->CON1                 PICTURE "@re 999.99999"
		@ nLin,075 PSAY  PED->CON2                 PICTURE "@re 999.99999"
		@ nLin,085 PSAY  PED->CON3                 PICTURE "@re 999.99999"
		@ nLin,095 PSAY  PED->CON4                 PICTURE "@re 999.99999"
		@ nLin,105 PSAY  PED->CON5                 PICTURE "@re 999.99999"
		@ nLin,115 PSAY  PED->CON6                 PICTURE "@re 999.99999"
		nLin++
		
		DbSkip()
		
	End
	
End

PED->(DbCloseArea())

SET DEVICE TO SCREEN

If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return
