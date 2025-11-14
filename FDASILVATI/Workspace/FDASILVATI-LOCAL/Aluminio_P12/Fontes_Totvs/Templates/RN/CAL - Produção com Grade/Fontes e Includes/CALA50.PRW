#INCLUDE "CALA50.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CALA50   ³ Autor ³ Adauto                ³      ³          ³±±                                              ³ Data ³ 02/09/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pedidos por Plano                                          ³±±                                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PCP                                                        ³±±                                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CALA50()

cPerg := "CALA50"

CHKTEMPLATE("CAL")

GeraX1()

IF !Pergunte(cPerg,.T.) 	/// le parametros na funcao GeraX1()
	return
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define parametros para o SetPrint                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString   	:= "SA1"
cTitulo		:= STR0001 //"Pedidos por Plano"
Wnrel		:= "CALA50"
cDesc1  	:= STR0002 //"Emite os Pedidos por Plano"
cDesc2  	:= ""
cDesc3  	:= ""
lHabilDict	:= .F.
aOrdemIndex := NIL
lHabilCompr	:= .T.
cTamRelato	:= "M"
aReturn  := { STR0003, 1,STR0004, 2, 2, 1,"",0 } //"Especial"###"Administracao"
nLastKey    := 0
cCabec1		:= STR0005 //"REPRESENTANTE           "
cCabec2		:= STR0006 //" CLIENTE                                    CIDADE                      UF  EMISSAO   PEDIDO  LINHA   QTD      VALOR      PLANO  "
NomeProg	:= "CALA50"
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

cSql := " SELECT A3_COD AS VEND, A3_NOME AS NOME, A1_COD AS CLIENTE, A1_LOJA AS LOJA, A1_NOME AS CLINOME, "
cSql += " A1_MUN AS CIDADE, A1_EST AS UF, C5_NUM AS PEDIDO, B1_LINREF AS LINHA,  C5_EMISSAO AS EMISSAO, "
cSql += " SUM(C6_QTDVEN) AS QTD, SUM(C6_VALOR-C6_VALDESC) VALOR, C2_PLANO AS PLANO "
cSql += " FROM "  + RetSQLName("SC5") + " A , "  + RetSQLName("SA1") + " B, "  + RetSQLName("SA3") + " C, "  + RetSQLName("SC6") + " D, "  + RetSQLName("SB1") + " E, "  + RetSQLName("SC2") + " F "
cSql += " WHERE A.C5_FILIAL= '" + XFILIAL("SC5") + "' "
cSql += "  AND B.A1_FILIAL= '" + XFILIAL("SA1") + "' "
cSql += "  AND C.A3_FILIAL= '" + XFILIAL("SA3") + "' "
cSql += "  AND D.C6_FILIAL= '" + XFILIAL("SC6") + "' "
cSql += "  AND E.B1_FILIAL= '" + XFILIAL("SB1") + "' "
cSql += "  AND F.C2_FILIAL= '" + XFILIAL("SC2") + "' "
cSql += "  AND C5_CLIENTE+C5_LOJACLI = A1_COD+A1_LOJA "
cSql += "  AND C5_VEND1 = A3_COD "
cSql += "  AND A.D_E_L_E_T_ = '' "
cSql += "  AND B.D_E_L_E_T_ = '' "
cSql += "  AND C.D_E_L_E_T_ = '' "
cSql += "  AND D.D_E_L_E_T_ = '' "
cSql += "  AND E.D_E_L_E_T_ = '' "
cSql += "  AND F.D_E_L_E_T_ = '' "
cSql += "  AND A3_COD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cSql += "  AND C5_EMISSAO BETWEEN '" + DTOS(mv_par03) + "' AND '" + DTOS(mv_par04) + "' "
cSql += "  AND C5_NUM = C6_NUM "
cSql += "  AND C6_PRODUTO = B1_COD "
cSql += "  AND B1_LINREF BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cSql += "  AND C6_NUM = C2_PEDIDO "
cSql += "  AND C6_ITEM = C2_ITEMPV "
cSql += "  AND C6_NUMOP <> '' "
cSql += "  AND C2_SEQUEN = '001' "
cSql += "  AND C2_PLANO BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' "
cSql += " GROUP BY A3_COD, A3_NOME, A1_COD, A1_LOJA, A1_NOME, A1_MUN, A1_EST, C5_NUM, B1_LINREF, C5_EMISSAO , C2_PLANO "
cSql += " ORDER BY A3_COD, A1_COD , C5_NUM, B1_LINREF "

TCQUERY cSql NEW ALIAS "PED"

DbSelectArea("PED")
DbGoTop()

SetRegua(Reccount())

_qtdgeral := 0
_totgeral := 0

While !EOF()
	If lAbortPrint
		@nLin,00 PSAY STR0007 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	nLin:=Cabec(cTitulo,cCabec1,cCabec2,NomeProg,cTamRelato,nTipo)
	_REPRES := PED->VEND
	
	nLin++
	@ nLin,001 PSAY  PED->VEND
	@ nLin,010 PSAY  PED->NOME
	nLin++
	@ nLin,001 PSAY "-----------------------------------------------------------------------------------------------------------------------------------------------------"
	nLin++
	
	_total := 0
	_qtd   := 0
	
	While _REPRES == PED->VEND .AND. !EOF()
		
		If nLin >= 60
			nLin:=Cabec(cTitulo,cCabec1,cCabec2,NomeProg,cTamRelato,nTipo)
			nLin:= 8
		EndIf
		
		@ nLin,002 PSAY  PED->CLIENTE
		@ nLin,009 PSAY  PED->LOJA
		@ nLin,012 PSAY  SUBSTRING(PED->CLINOME,1,30)
		@ nLin,044 PSAY  SUBSTRING(PED->CIDADE,1,25)
		@ nLin,072 PSAY  PED->UF
		@ nLin,076 PSAY  SUBSTRING(PED->EMISSAO,7,2) + "/" + SUBSTRING(PED->EMISSAO,5,2) + "/" + SUBSTRING(PED->EMISSAO,1,4)
		@ nLin,087 PSAY  PED->PEDIDO
		@ nLin,097 PSAY  PED->LINHA
		@ nLin,102 PSAY  PED->QTD
		@ nLin,107 PSAY  PED->VALOR                      PICTURE "@re 999,999.99"
		@ nLin,121 PSAY  PED->PLANO
		nLin++
		
		_total    := _total + PED->VALOR
		_qtd      := _qtd   + PED->QTD
		_totgeral := _totgeral + PED->VALOR
		_qtdgeral := _qtdgeral + PED->QTD
		
		DbSkip()
		
	End
	
	
	@ nLin,060 PSAY "______________________________________________________________________"
	nLin++
	@ nLin,060 PSAY STR0008 //"Total Qtd: "
	@ nLin,080 PSAY  _qtd
	@ nLin,100 PSAY STR0009 //"Total Valor: "
	@ nLin,118 PSAY  _total PICTURE "@re 999,999.99"
	nLin++
	nLin++
	
End

@ nLin,060 PSAY "______________________________________________________________________"
nLin++
@ nLin,060 PSAY STR0010 //"Geral Qtd: "
@ nLin,080 PSAY  _qtdgeral
@ nLin,100 PSAY STR0011 //"Geral Valor: "
@ nLin,118 PSAY  _totgeral PICTURE "@re 999,999.99"

PED->(DbCloseArea())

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
Local i, j
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

AADD(aRegs,{cPerg,"01",STR0012,STR0012,STR0012,"mv_ch1","C",06,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""}) //"Do Representante ?   "
AADD(aRegs,{cPerg,"02",STR0013,STR0013,STR0013,"mv_ch2","C",06,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""}) //"Até o Representante ?"
AADD(aRegs,{cPerg,"03",STR0014,STR0014,STR0014,"mv_ch3","D",01,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""}) //"Do Data ?            "
AADD(aRegs,{cPerg,"04",STR0015,STR0015,STR0015,"mv_ch4","D",01,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""}) //"Até a Data ?         "
AADD(aRegs,{cPerg,"05",STR0016,STR0016,STR0016,"mv_ch5","C",02,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",   ""}) //"Da Linha ?           "
AADD(aRegs,{cPerg,"06",STR0017,STR0017,STR0017,"mv_ch6","C",02,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""}) //"Até a Linha ?        "
AADD(aRegs,{cPerg,"07",STR0018,STR0018,STR0018,"mv_ch7","C",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",   ""}) //"Do Plano ?           "
AADD(aRegs,{cPerg,"08",STR0019,STR0019,STR0019,"mv_ch8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","",""   ,""}) //"Até o Plano ?        "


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

dbSelectArea(_sAlias)

Return
