#INCLUDE "CALPCP01.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CALPCP01 ³ Autor ³ Adauto                ³      ³13/11/2003³±±                                              ³ Data ³ 02/09/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ PRODUTOS SEM ESTRUTURA                                     ³±±                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PCP                                                        ³±±                                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CALPCP01()

cPerg := "CAPC01"

CHKTEMPLATE("CAL")

GeraX1()
IF !Pergunte(cPerg,.T.) 	/// le parametros na funcao GeraX1()
	return
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString   	:= "SB1"
cTitulo		:= STR0001 //"Produtos sem Estrutura"
Wnrel		:= "CALPCP01"
cDesc1  	:= STR0001 //"Produtos sem Estrutura"
cDesc2  	:= ""
cDesc3  	:= ""
lHabilDict	:= .F.
aOrdemIndex := NIL
lHabilCompr	:= .T.
cTamRelato	:= "M"
aReturn  := { STR0002, 1,STR0003, 2, 2, 1,"",0 } //"Especial"###"Administracao"
nLastKey    := 0
//                        1         2         3         4         5         6         7         8         9         0         1         2         3
//              012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
cCabec1		:=  STR0004 //"TIPO   PRODUTO                                     COR                    "
cCabec2		:=  " "
NomeProg	:= "CALPCP01"
nTipo		:= 15
nLin 		:= 80
m_pag      	:= 01
lAbortPrint := .F.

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
±±³Programa  ³ cImp     ³ Autor ³  Adauto               ³ Data ³ 30/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inicio da Impressao                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CImp()                       
cTab_Cor := GetMv("MV_TABCOR")

cSql := "SELECT B1_TIPO, B4_COD, B4_DESC, SUBSTRING(B1_COD,8,3) AS COR, BV_DESCRI "
cSql += "  FROM "+RetSqlName("SB1")+" A,"+RetSqlName("SB4")+" B, "+RetSqlName("SBV")+" C "
cSql += " WHERE A.D_E_L_E_T_ <> '*' "
cSql += "  AND B.D_E_L_E_T_ <> '*' "
cSql += "  AND C.D_E_L_E_T_ <> '*' "
cSql += "  AND A.B1_FILIAL ='"+XFILIAL("SB1")+"'"
cSql += "  AND B.B4_FILIAL ='"+XFILIAL("SB4")+"'"
cSql += "  AND C.BV_FILIAL ='"+XFILIAL("SBV")+"'"
cSql += "  AND SUBSTRING(B1_COD,1,7) = B4_COD "
cSql += "  AND BV_TABELA = '"+cTab_Cor+"'"
cSql += "  AND BV_CHAVE = SUBSTRING(B1_COD,8,3) "
cSql += "  AND SUBSTRING(B1_COD,8,3) <> '000' "
cSql += "  AND B1_TIPO IN ('PA','PI') "
cSql += "  AND B1_ATIVO <> 'N' "
cSql += "  AND B4_COD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cSql += "  AND B1_LINREF BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
cSql += "  AND NOT EXISTS ( SELECT G1_COD FROM "+RetSqlName("SG1")+" WHERE G1_COD = B1_COD AND D_E_L_E_T_<>'*') "
cSql += " GROUP BY B1_TIPO, B4_COD, B4_DESC, SUBSTRING(B1_COD,8,3), BV_DESCRI "
cSql += " ORDER BY B1_TIPO, B4_COD , B4_DESC, SUBSTRING(B1_COD,8,3), BV_DESCRI "


NHANDLE:= FCREATE('SQLFR.TXT',0)
FWRITE(NHANDLE,CSQL)
FCLOSE(NHANDLE)

TCQUERY cSql NEW ALIAS "PED"

DbSelectArea("PED")
DbGoTop()

_TotItens :=0
SetRegua(Reccount())

While !EOF()
	If lAbortPrint
		@nLin,00 PSAY STR0005 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	If nLin >= 60
		nLin:=Cabec(cTitulo,cCabec1,cCabec2,NomeProg,cTamRelato,nTipo)
		nLin:= 8
	EndIf
	
	nLin++
	@ nLin,002 PSAY  PED->B1_TIPO
	@ nLin,007 PSAY  PED->B4_COD
	@ nLin,020 PSAY  PED->B4_DESC
	@ nLin,051 PSAY  PED->COR
	@ nLin,056 PSAY  PED->BV_DESCRI
	nLin++
	
	_TotItens++
	DbSkip()
	
End

nLin++
@ nLin,001 PSAY  STR0006 //"Total Itens"
@ nLin,015 PSAY  StrZero(_TotItens,10)
nLin++
DbSelectArea("PED")
DbCloseArea()

SET DEVICE TO SCREEN

If aReturn[5] == 1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraX1   ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraX1()
Local j, i
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

AADD(aRegs,{cPerg,"01",STR0007,STR0007,STR0007,"mv_ch1","C",07,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","L42",""}) //"Do Produto ?          "
AADD(aRegs,{cPerg,"02",STR0008,STR0008,STR0008,"mv_ch2","C",07,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","L42",""}) //"Até o Produto ?       "
AADD(aRegs,{cPerg,"03",STR0009,STR0009,STR0009,"mv_ch3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""}) //"Da Linha ?            "
AADD(aRegs,{cPerg,"04",STR0010,STR0010,STR0010,"mv_ch4","C",02,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""}) //"Até a Linha ?         "

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next

Return
