#INCLUDE "CALR46.ch"
#INCLUDE "TOPCONN.CH"

/*/
Programa: CALR46   -    Data  01/08/03
Autor:    Fernando Roquete
Descricao:Rel Custo Standard
Uso:      Especifico para Clientes Microsiga
/*/

Template Function CALR46()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³                                                              ³
//³ mv_par01             // Tipo De                              ³
//³ mv_par02             // Tipo Ate                             ³
//³ mv_par03             // Produto De                           ³
//³ mv_par04             // Produto Ate                          ³
//³ mv_par05             // Local De                             ³
//³ mv_par06             // Local Ate                            ³
//³ mv_par07             // Data Base                            ³
//³ mv_par08             // Lista                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

CbTxt    :=""
CbCont   :=0
nOrdem   :=0
Alfa     :=0
Z        :=0
M        :=0
tamanho  :="P"
limite   :=80
titulo   :=STR0001 //"RELATORIO CUSTO/PRODUTO"
cDesc1   :=PADC("",74)
cDesc2   :=""
cDesc3   :=PADC(" ",74)
cCabec   :=PADC(STR0002,27) //"Rel. Custo/Produto"
cCabPro  :=""
cNatureza:=""
aReturn  := { STR0003, 1,STR0004, 1, 2, 1,"",1 } //"Especial"###"Administracao"
nomeprog :="CALR46"
cPerg    :="CALR46"
nLastKey := 0
lContinua:=.T.
nLin     := 90
nCol     := 60
wnrel    := "CALR46"
nTipo    := 18
m_pag    := 01
cCabec1  :=STR0005 //"PRODUTO  DESCRICAO                AL TP UM AT        QTD    C.UNIT         C.TOTAL"
//          123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
cCabec2  :=""
cCabec3  :=""

CHKTEMPLATE("CAL")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tamanho do Formulario  (em Linhas)                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nTamNf:=83     // Apenas Informativo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas, busca o padrao                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString:="SB1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ValidPerg()
Pergunte(cPerg,.F.)               // Pergunta no SX1

WNREL := SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.t.,,.t.,Tamanho)

If nLastKey == 27
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Posicao do Formulario na Impressora                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RptDetail()})
Return


Static Function RptDetail()

_TotQtd   :=0.00
_TotCus   :=0.00
_TotAtivo :=0.00
_TotnAtivo:=0.00

cSql := "SELECT A.B1_COD,A.B1_TIPO,A.B1_DESC,A.B1_CUSTD,A.B1_UM,A.B1_ATIVO,B.B2_COD,B.B2_LOCAL  "
cSql += "FROM " + RetSQLName("SB1") + " A, "+ RetSQLName("SB2") + " B "
cSql += "WHERE A.B1_FILIAL = '" + XFILIAL("SB1") + "' AND "
cSql += "      B.B2_FILIAL = '" + XFILIAL("SB2") + "' AND "
cSql += "A.B1_TIPO  BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND "
cSql += "A.B1_COD   BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
cSql += "B.B2_LOCAL BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "
cSql += "A.B1_COD           =  B.B2_COD  AND "
cSql += "A.D_E_L_E_T_ 	<> '*'            AND "
cSql += "B.D_E_L_E_T_ 	<> '*' "
cSql += "ORDER BY B1_TIPO,B1_COD"


TCQUERY cSql NEW ALIAS "QSB1"

dbSelectArea("QSB1")
dbgotop()
While ! EoF()
	
	If nlin >= 60
		Cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho,nTipo)
		nLin:= 8
	Endif
	
	_aSaldo := CalcEst(QSB1->B1_Cod,QSB1->B2_Local,mv_par07+1)
	
	If _aSaldo[1] <> 0
		@ nlin,000 PSAY  SubStr(QSB1->B1_Cod,1,12)
		@ nlin,013 PSAY  SubStr(QSB1->B1_Desc,1,19)
		@ nlin,034 PSAY  QSB1->B2_Local
		@ nlin,037 PSAY  QSB1->B1_Tipo
		@ nlin,040 PSAY  QSB1->B1_Um
		@ nlin,043 PSAY  QSB1->B1_Ativo
		@ nlin,046 PSAY  _aSaldo[1]                  Picture "@E 9999999.99"
		@ nlin,058 PSAY  QSB1->B1_CusTd              Picture "@E 99999.99"
		@ nlin,070 PSAY  _aSaldo[1]*QSB1->B1_CusTd   Picture "@E 9999999.99"
		nlin     := nlin+1
		
		_TotQtd  :=_TotQtd+_aSaldo[1]
		_TotCus  :=_TotCus+(_aSaldo[1]*SB1->B1_CusTd)
		
		If QSB1->B1_Ativo=="N"
			_TotAtivo  := _TotAtivo+(_aSaldo[1]*SB1->B1_CusTd)
		Else
			_TotnAtivo := _TotnAtivo+(_aSaldo[1]*SB1->B1_CusTd)
		Endif
	Endif
	dbSelectArea("QSB1")
	dbSkip()
End
nlin     := nlin+1
If nlin >= 60
	Cabec(titulo,cCabec1,cCabec2,nomeprog,tamanho,nTipo)
	nLin:= 8
Endif

@ nlin,001 PSAY STR0006 //"TOTAL:"
@ nlin,046 PSAY _TotQtd  Picture "@E 9999999.99"
@ nlin,070 PSAY _TotCus  Picture "@E 9999999.99"
nlin     := nlin+1

@ nlin,001 PSAY STR0007 //"TOTAL ATIVOS:"
@ nlin,020 PSAY _TotAtivo  Picture "@E 9999999.99"

@ nlin,040 PSAY STR0008 //"TOTAL NAO ATIVOS:"
@ nlin,060 PSAY _TotNativo  Picture "@E 9999999.99"

nlin     := nlin+1


dbSelectArea("QSB1")
dbCloseArea()

Roda(cbcont,cbtxt,tamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³                      FIM DA IMPRESSAO                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


dbSelectArea("SB1")
Set Device To Screen
If aReturn[5] == 1
	Set Printer TO
	dbcommitAll()
	ourspool(wnrel)
Endif

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VALIDPERG ³ Autor ³  Fernando             ³ Data ³ 17/11/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg()
Local j, I
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,6)
aRegs:={}

// Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
AADD(aRegs,{cPerg,"01",STR0009,STR0009,STR0009,"mv_ch1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Tipo produto De  ?"
AADD(aRegs,{cPerg,"02",STR0010,STR0010,STR0010,"mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Tipo produto Ate ?"
AADD(aRegs,{cPerg,"03",STR0011,STR0011,STR0011,"mv_ch3","C",15,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Cod. produto De  ?"
AADD(aRegs,{cPerg,"04",STR0012,STR0012,STR0012,"mv_ch4","C",15,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Cod. produto Ate ?"
AADD(aRegs,{cPerg,"05",STR0013,STR0013,STR0013,"mv_ch5","C",02,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Local        De  ?"
AADD(aRegs,{cPerg,"06",STR0014,STR0014,STR0014,"mv_ch6","C",02,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Local        Ate ?"
AADD(aRegs,{cPerg,"07",STR0015,STR0015,STR0015,"mv_ch7","D",08,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Data Base        ?"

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
