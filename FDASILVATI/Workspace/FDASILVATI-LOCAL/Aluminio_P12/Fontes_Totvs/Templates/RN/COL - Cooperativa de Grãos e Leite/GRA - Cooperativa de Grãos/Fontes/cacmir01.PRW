#include "Protheus.ch"
#include "TopConn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณ CACMIR01 ณ Autor ณMARCO AURELIO (TRT005) ณ Data ณ 25/09/01 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Levantamento das Entradas e Saidas de Graos p/ Produtores  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Cooperativa de Graos                                       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function CACMIR01()

Local cDesc1     := "Este programa tem como objetivo imprimir o relatorio de "
Local cDesc2     := "Entradas e Saidas de Graos"
Local cDesc3     := "de acordo com os parametros informados pelo usuario."
Local cPerg      := "CAMR01"
Local cString    := "LBT"

PRIVATE nStLBT_REAL := nStLBT_SAI := nStLBT_VALOR :=  nSldQtd := 0
PRIVATE nRepete  := nTLBT_REAL := nTLBT_SAI := nTLBT_VALOR := nTSldQtd := nEstDeduz := 0
PRIVATE nRepete2 := nPLBT_REAL := nPLBT_SAI := nPLBT_VALOR := nPdQtd := nTVlArm :=0
PRIVATE nVlArm := nStVlArm:= nPVlArm := nTxArm := nSec := nStSec := nPSec := nTSec := 0
PRIVATE nAcuQuebra := 0, nQBTotProd := 0, nQbTotMov := 0
PRIVATE nRecQuebra := 0, nRecTotProd := 0, nRecTotMov := 0
PRIVATE nValQuebra := 0, nValTotProd := 0, nValTotMov := 0
PRIVATE nStDiaArm:=nStRecArm:=nStDiaSec:=nStRecSec:=0
PRIVATE nPDiaArm:=nPRecArm:=nPDiaSec:=nPRecSec:=0
PRIVATE nTDiaArm:=nTRecArm:=nTDiaSec:=nTRecSec:=0
PRIVATE dDiaaDia := dDataComp := dDatabase
PRIVATE cData := ""
PRIVATE aEstIni := {}
PRIVATE lRepData := .F.

CHKTEMPLATE("COL")

aOrd       := {}
cPict      := ""
lEnd       := .F.
limite     := 80
tamanho    := "P"
nomeprog   := "CACMIR01"
nTipo      := 18  //NORMAL
aReturn    := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
nLastKey   := 0
Titulo     := "Entrada de Graos"
nLin       := 80
m_pag      := 01
lAbortPrint:= .F.
cbtxt      := Space(10)
cbcont     := 00
CONTFL     := 01
imprime    := .T.
wnrel      := "CAMR01" // Coloque aqui o nome do arquivo usado para impressao em disco

// Tratamento de perguntas
AjustaSX1(cPerg)

If !Pergunte(cPerg,.t.)
	Return
Endif

// Valida codigo do forn. e loja
If Empty(MV_PAR03) .And. !Empty(MV_PAR04)
	MsgAlert("Por favor, informe um c๓digo de fornecedor vแlido ou nใo informe nenhuma loja.")
	Return
EndIf

IF MV_PAR05 == 1
	Titulo    := "Entrada de Graos  -  Por Propriedade"
ELSEIF MV_PAR05 == 2
	Titulo    := "Entrada de Graos  -  Por Proprietario"
ELSEIF MV_PAR05 == 3
	Titulo    := "Extrato da Entrada de Graos  -  Resumido"
	nTipo     := 15  //CONDENSADO
	limite    := 132
	tamanho   := "M"
ELSEIF MV_PAR05 == 4
	Titulo    := "Entrada de Graos  -  Armazenagem    "
	nTipo     := 18  //CONDENSADO
	limite    := 132
	tamanho   := "G"
ENDIF


wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

Processa({|| RptProc("Aguarde, Selecionando Dados...")})

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRptProc   บAutor  ณ                    บ Data ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessamento principal do relatorio                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ COL_GRA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function RptProc()

Local cQuery := ""

cQuery := "SELECT"
cQuery += " COUNT(A2_COD) nCodFim, MAX(A2_COD) A2_COD, MAX(A2_LOJA) A2_LOJA, A2_NOME, A2_END, LBT_DATA, LBT_NUMNOT,"
cQuery += " MAX(LBT_NFSAID) LBT_NFSAID, SUM(LBT_QTDREA) LBT_QTDREA, SUM(LBT_QTDSAI) LBT_QTDSAI,"
cQuery += " MAX(LBT_SECAGE) LBT_SECAGE, MAX(LBT_VALOR) LBT_VALOR, MAX(LBT_STATUS) LBT_STATUS, "
cQuery += " MAX(LBT_ORIPRO) LBT_ORIPRO, LBT_TIPOGR "
cQuery += " FROM "
cQuery += " " + RetSqlName("LBT") + " LBT,"
cQuery += " " + RetSqlName("SA2") + " SA2"
cQuery += " WHERE"
cQuery += " SA2.A2_FILIAL = '" + xFilial("SA2") + "' AND"
IF !Empty(MV_PAR03)
	cQuery += " SA2.A2_COD = '" + AllTrim(MV_PAR03) + "' AND"
Endif

IF !Empty(MV_PAR03) .And. !Empty(MV_PAR04)
	cQuery += " SA2.A2_LOJA = '" + ALLTRIM(MV_PAR04) + "' AND"
Endif
cQuery += " SA2.D_E_L_E_T_ <> '*' AND"
cQuery += " LBT.LBT_FILIAL = '" + xFilial("LBT") + "' AND"
cQuery += " LBT.LBT_FORNEC = SA2.A2_COD AND"
IF !Empty(MV_PAR01)
	cQuery += " LBT_DATA BETWEEN  '" +Dtos(mv_par01)+ "' AND '" +Dtos(mv_par02) + "' AND"
ENDIF              
cQuery += " LBT.LBT_LOJA = SA2.A2_LOJA AND"
cQuery += " LBT.D_E_L_E_T_ <> '*'"
cQuery += " GROUP BY"
cQuery += "  SA2.A2_NOME, SA2.A2_END, LBT.LBT_DATA, LBT.LBT_NUMNOT, LBT.LBT_TIPOGR"
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "RQRY", .F., .T.)
TCSetField("RQRY", "LBT_DATA"  , "D", 8, 0)	
TCSetField("RQRY", "LBT_QTDREA", "N", TamSx3("LBT_QTDREA")[1], TamSx3("LBT_QTDREA")[2])	
TCSetField("RQRY", "LBT_QTDSAI", "N", TamSx3("LBT_QTDSAI")[1], TamSx3("LBT_QTDSAI")[2])	
TCSetField("RQRY", "LBT_SECAGE", "N", TamSx3("LBT_SECAGE")[1], TamSx3("LBT_SECAGE")[2])	
TCSetField("RQRY", "LBT_VALOR" , "N", TamSx3("LBT_VALOR")[1] , TamSx3("LBT_VALOR")[2])	

cabec1:=""
cabec2:=""
If MV_PAR05 == 1
	CaPropriedade()
ElseIf MV_PAR05 == 2
	CaProprietario()
ElseIf MV_PAR05 == 3
	CaGERAL()
ElseIf MV_PAR05 == 4
	CaArmazenagem()
EndIf

// Fecha o alias utilizado pelo TopConnect
dbSelectArea("RQRY")
dbCloseArea()                            

dbSelectArea("LBT")
SET DEVICE TO SCREEN
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณCaPropriedade บAutor  ณ                  บ Data ณ           บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Impressao do Relatorio Detalhado por Propriedade   		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ COL_GRA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CaPropriedade()

cProp := A2_END  ;  cProdutor := A2_NOME  ; nRepete2 := 0 

ProcRegua(nCodFim)

while !EOF()
	
	IncProc("Processando Produtor " + A2_NOME)
	
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	iif(cProdutor == A2_NOME,nRepete2++,) //para quebra de produtor
	
	if nLin>60 .or.  cProp <> A2_END
		
		cabec1 := "Produtor.: " + SUBSTRING(ALLTRIM(A2_NOME),1,30)
		cabec2 := "Propriedade: " + SUBSTRING(ALLTRIM(A2_END),1,35)+"           "+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
		
		IF cProp <> A2_END
			cProp = A2_END ; nRepete := 1 ; ProcRegua(nCodFim)
			nStLBT_REAL := nStLBT_SAI := nStLBT_VALOR := nSldQtd := 0
		ENDIF
		
		nLin++
		@ nLin,00 PSAY "  Data     NF        Entradas        Saidas         Valor         Saldo   Status"
		nLin++  ;   @ nLin,00 PSAY REPLICATE("-",80) ;   nLin++
	else
		nRepete++
	endif
	
	nStLBT_REAL += LBT_QTDREA
	nStLBT_SAI  += LBT_QTDSAI
	nStLBT_VALOR:= LBT_VALOR
	nSldQtd     := (nStLBT_REAL - nStLBT_SAI)
	
	nPLBT_REAL += LBT_QTDREA
	nPLBT_SAI  += LBT_QTDSAI
	nPLBT_VALOR:= LBT_VALOR
	nPdQtd     := (nPLBT_REAL - nPLBT_SAI)
	
	nTLBT_REAL += LBT_QTDREA
	nTLBT_SAI  += LBT_QTDSAI
	nTLBT_VALOR:= LBT_VALOR
	nTSldQtd   := (nTLBT_REAL - nTLBT_SAI)

	@ nLin,00 PSAY LBT_DATA PICTURE PesqPict("LBT","LBT_DATA")
	@ nLin,09 PSAY LBT_NUMNOT //    C	6	@!
	@ nLin,18 PSAY TRANSFORM(LBT_QTDREA,"@E 999,999,999") //  N	12	@E 999,999,999.999
	@ nLin,32 PSAY TRANSFORM(LBT_QTDSAI,"@E 999,999,999") //  N	12	@E 999,999,999.999
	@ nLin,46 PSAY TRANSFORM(LBT_VALOR,"@E 9,999,999.99") //  N	12	@E 9,999,999,999.99
	@ nLin,60 PSAY TRANSFORM(nSldQtd,"@E 999,999,999")
	@ nLin,78 PSAY LBT_STATUS  //	C	2	@!

	dbSkip()
	
	nLin++
	
	If ((nLin > 60) .Or. (cProp <> A2_END)) .And. nRepete > 1
		nLin++
		@ nLin,00 PSAY "SubTotal"
		@ nLin,18 PSAY TRANSFORM(nStLBT_REAL,"@E 999,999,999")
		@ nLin,32 PSAY TRANSFORM(nStLBT_SAI,"@E 999,999,999")
		@ nLin,46 PSAY TRANSFORM(nStLBT_VALOR,"@E 9,999,999.99")
		@ nLin,60 PSAY TRANSFORM(nSldQtd,"@E 999,999,999")
	Endif
	
	If (cProdutor <> A2_NOME) .And. (nRepete2 > 1)
		if nLin > 60
			cabec1 := "Total Produtor: " + SUBSTRING(ALLTRIM(cProdutor),1,35)+"       "+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)
			cabec2:="                     Entradas        Saidas          Valor        Saldo         "
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
		else
			nLin++ ; nLin++
			@ nLin,00 PSAY "Total Produtor: " + ALLTRIM(cProdutor)
			nLin++
			@ nLin,00 PSAY "                     Entradas        Saidas          Valor        Saldo         "
			nLin++
			@ nLin,00 PSAY REPLICATE("-",80)
			nLin++
		endif
		
		@ nLin,18 PSAY TRANSFORM(nPLBT_REAL,"@E 999,999,999")
		@ nLin,32 PSAY TRANSFORM(nPLBT_SAI,"@E 999,999,999")
		@ nLin,46 PSAY TRANSFORM(nPLBT_VALOR,"@E 9,999,999.99")
		@ nLin,60 PSAY TRANSFORM(nPdQtd,"@E 999,999,999")
		
		cProdutor := A2_NOME   ;   nLin := 90
		nPLBT_REAL := nPLBT_SAI := nPLBT_VALOR := nPdQtd := 0
	Endif
Enddo

RETURN  // fim do Relatorio CaPropriedade

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณCaProprietarioบAutor  ณ                  บ Data ณ           บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณ Impressao do Relatorio por Proprietario          		  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ COL_GRA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CaProprietario()

cProp := A2_END  ;  cProdutor := ""  //; nRepete := 0

ProcRegua(nCodFim)

nSldQtd := (nTLBT_REAL - nTLBT_SAI)

// Controle de impressao : formulario de 33 linhas
// Incluido por Jeane - 04/07/02
_nVez:=1
nLin :=0
_nPAG:=1
while !EOF()
	
	IncProc("Processando Produtor " + A2_NOME)
	
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	if _nVez > 2
		_nVez:=1
		nLin :=0
	Endif
	
	if cProdutor <> A2_NOME  //nLin>60 .or.  cProdutor <> A2_NOME
		cabec1 := "Produtor.: " + ALLTRIM(A2_NOME)+SPACE(5)+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)
		cabec2:= "Propriedade                     Entradas       Saidas         Valor        Saldo"
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 10
		
		cProdutor := A2_NOME
		ProcRegua(nCodFim)
		nStLBT_REAL := nStLBT_SAI := nStLBT_VALOR := nSldQtd := 0
	endif
	
	nStLBT_REAL += LBT_QTDREA
	nStLBT_SAI  += LBT_QTDSAI
	nStLBT_VALOR:= LBT_VALOR
	nSldQtd     := (nStLBT_REAL - nStLBT_SAI)
	
	nPLBT_REAL += LBT_QTDREA
	nPLBT_SAI  += LBT_QTDSAI
	nPLBT_VALOR:= LBT_VALOR
	nPdQtd     := (nPLBT_REAL - nPLBT_SAI)
	
	nTLBT_REAL += LBT_QTDREA
	nTLBT_SAI  += LBT_QTDSAI
	nTLBT_VALOR:= LBT_VALOR
	nTSldQtd   := (nTLBT_REAL - nTLBT_SAI)

	dbskip()
	
	If cProp <> A2_END
		//                1         2         3         4         5         6         7         8         9
		//		0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		//		Propriedade                     Entradas       Saidas         Valor        Saldo
		
		nLin++
		//@ nLin,00 PSAY SUBSTRING(ALLTRIM(A2_END),1,28) PICTURE "@!"
		@ nLin,00 PSAY SUBSTRING(cProp,1,28)
		@ nLin,29 PSAY TRANSFORM(nStLBT_REAL,"@E 999,999,999")
		@ nLin,42 PSAY TRANSFORM(nStLBT_SAI,"@E 999,999,999")
		@ nLin,55 PSAY TRANSFORM(nStLBT_VALOR,"@E 9,999,999.99")
		@ nLin,69 PSAY TRANSFORM(nSldQtd,"@E 999,999,999")
		cProp := A2_END
	Endif
	
	If (cProdutor <> A2_NOME) //.and. nRepete > 1
		nLin++
		@ nLin,00 PSAY REPLICATE("-",80)
		nLin++
		
		@ nLin,00 PSAY "Totais"
		@ nLin,29 PSAY TRANSFORM(nPLBT_REAL,"@E 999,999,999")
		@ nLin,42 PSAY TRANSFORM(nPLBT_SAI,"@E 999,999,999")
		@ nLin,55 PSAY TRANSFORM(nPLBT_VALOR,"@E 9,999,999.99")
		@ nLin,69 PSAY TRANSFORM(nPdQtd,"@E 999,999,999")
		nLin++
		
		nPLBT_REAL := nPLBT_SAI := nPLBT_VALOR := nPdQtd := 0
		_nVez++
	Endif
EndDo

nLin++
cabec1 := "Total da Movimenta็ใo no Perํodo de "+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)
@ nLin,15 PSAY cabec1
nLin++
cabec2:="      Entradas        Saidas          Valor         Saldo"
@ nLin,15 PSAY cabec2
nLin++
@ nLin,15 PSAY TRANSFORM(nTLBT_REAL,"@E 99,999,999,999")
@ nLin,29 PSAY TRANSFORM(nTLBT_SAI,"@E 99,999,999,999")
@ nLin,45 PSAY TRANSFORM(nTLBT_VALOR,"@E 9,999,999.99")
@ nLin,57 PSAY TRANSFORM(nTSldQtd,"@E 99,999,999,999")

RETURN


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CaGeral  บAutor  ณ                    บ Data ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impressao do Relatorio Resumido por Proprietario           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ COL_GRA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CaGeral()

LOCAL k, cQuery
Local aAreaAtu := GetArea()

// 1-Para entradas com origem do proprio produtor
// 2-Para entradas com origem de outros
FOR k := 1 to 2
	nPLBT_REAL := 0
	nPLBT_SAI  := 0
	nPLBT_VALOR:= 0
	nTLBT_REAL := 0
	nTLBT_SAI  := 0
	nTLBT_VALOR:= 0
	nPdQtd     := 0
	nTSldQtd   := 0
	
	cQuery := "SELECT"
	cQuery += " COUNT(A2_COD) nTotCont,MAX(A2_COD) A2_COD, MAX(A2_LOJA) A2_LOJA, A2_NOME, A2_END,"
	cQuery += " MAX(LBT_NFSAID) LBT_NFSAID, SUM(LBT_QTDREA) LBT_QTDREA, SUM(LBT_QTDSAI) LBT_QTDSAI,"
	cQuery += " SUM(LBT_SECAGE) LBT_SECAGE, MAX(LBT_VALOR) LBT_VALOR, MAX(LBT_STATUS) LBT_STATUS, MAX(LBT_ORIPRO) LBT_ORIPRO, LBT_FORNEC, LBT_LOJA"
	cQuery += " FROM "
	cQuery += " " + RetSqlName("LBT") + " LBT,"
	cQuery += " " + RetSqlName("SA2") + " SA2"
	cQuery += " WHERE"
	cQuery += " SA2.A2_FILIAL = '" + xFilial("SA2") + "' AND"
	IF !Empty(MV_PAR03)
		cQuery += " SA2.A2_COD = '" + AllTrim(MV_PAR03) + "' AND"
	Endif
	IF !Empty(MV_PAR03) .And. !Empty(MV_PAR04)
		cQuery += " SA2.A2_LOJA = '" + ALLTRIM(MV_PAR04) + "' AND"
	Endif
	cQuery += " SA2.D_E_L_E_T_ <> '*' AND"
	cQuery += " LBT_FILIAL = '" + xFilial("LBT") + "' AND"
	cQuery += " LBT.LBT_FORNEC = SA2.A2_COD AND"
	IF DTOS(MV_PAR01) <> ""
		cQuery += " LBT.LBT_DATA BETWEEN  '" +Dtos(mv_par01)+ "' AND '" +Dtos(mv_par02) + "' AND "
	ENDIF                                                                                          
	cQuery += " LBT.LBT_LOJA = SA2.A2_LOJA AND "
	IF k == 1
		cQuery += " LBT.LBT_ORIPRO = 'S' AND "
	Elseif k == 2
		cQuery += " LBT.LBT_ORIPRO <> 'S' AND "
	Endif
	cQuery += " LBT.D_E_L_E_T_ <> '*' "
	cQuery += " GROUP BY"
	cQuery += "  SA2.A2_NOME, SA2.A2_END, LBT.LBT_FORNEC, LBT.LBT_LOJA"

	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "MOV", .F., .T.)
	TCSetField("MOV", "LBT_QTDREA", "N", TamSx3("LBT_QTDREA")[1], TamSx3("LBT_QTDREA")[2])	
	TCSetField("MOV", "LBT_QTDSAI", "N", TamSx3("LBT_QTDSAI")[1], TamSx3("LBT_QTDSAI")[2])	
	TCSetField("MOV", "LBT_SECAGE", "N", TamSx3("LBT_SECAGE")[1], TamSx3("LBT_SECAGE")[2])	
	TCSetField("MOV", "LBT_VALOR" , "N", TamSx3("LBT_VALOR")[1] , TamSx3("LBT_VALOR")[2])	
	
	DbGoTop()
	cProdutor := A2_NOME  ; cCodP := A2_COD
	ProcRegua(nTotCont)
	While !EOF()
		cFor := LBT_FORNEC
		cLoj := LBT_LOJA

		cQuery := "SELECT"
		cQuery += " COUNT(A2_COD) nTotCont,MAX(A2_COD) A2_COD, MAX(A2_LOJA) A2_LOJA, A2_NOME, A2_END,"
		cQuery += " SUM(LBT_QTDREA) LBT_QTDREA, SUM(LBT_QTDSAI) LBT_QTDSAI,"
		cQuery += " MAX(LBT_SECAGE) LBT_SECAGE, MAX(LBT_VALOR) LBT_VALOR, MAX(LBT_STATUS) LBT_STATUS, MAX(LBT_ORIPRO) LBT_ORIPRO"
		cQuery += " FROM "
		cQuery += " " + RetSqlName("LBT") + " LBT,"
		cQuery += " " + RetSqlName("SA2") + " SA2"
		cQuery += " WHERE"
		cQuery += " SA2.A2_FILIAL = '" + xFilial("SA2") + "' AND"
		cQuery += " SA2.A2_COD = '"+AllTrim(cFor)+"' AND"
		cQuery += " SA2.A2_LOJA = '"+AllTrim(cLoj)+"' AND"		
		cQuery += " SA2.D_E_L_E_T_ <> '*' AND"
		cQuery += " LBT.LBT_FILIAL = '" + xFilial("LBT") + "' AND"
		cQuery += " LBT.LBT_FORNEC = SA2.A2_COD AND"
		IF !Empty(MV_PAR01)
			cQuery += " LBT_DATA BETWEEN '20020101' AND '"+Dtos(MV_PAR01 - 1)+"' AND"
		ENDIF
		cQuery += " LBT.LBT_LOJA = SA2.A2_LOJA AND"
		If k == 1
			cQuery += " LBT_ORIPRO = 'S' AND "
		ElseIf k == 2
			cQuery += " LBT_ORIPRO <> 'S' AND "
		Endif
		cQuery += " LBT.D_E_L_E_T_ <> '*' "
		cQuery += " GROUP BY"
		cQuery += "  SA2.A2_NOME, SA2.A2_END"

		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "MOV2", .F., .T.)
		TCSetField("MOV2", "LBT_QTDREA", "N", TamSx3("LBT_QTDREA")[1], TamSx3("LBT_QTDREA")[2])	
		TCSetField("MOV2", "LBT_QTDSAI", "N", TamSx3("LBT_QTDSAI")[1], TamSx3("LBT_QTDSAI")[2])	
		TCSetField("MOV2", "LBT_SECAGE", "N", TamSx3("LBT_SECAGE")[1], TamSx3("LBT_SECAGE")[2])	
		TCSetField("MOV2", "LBT_VALOR" , "N", TamSx3("LBT_VALOR")[1] , TamSx3("LBT_VALOR")[2])	
		
		nPdQtdOld:= MOV2->LBT_QTDREAL - MOV2->LBT_QTDSAI
		nPdQtd   := nPdQtdOld
		nTSldQtd := MOV2->LBT_QTDREAL - MOV2->LBT_QTDSAI

		If Alias() == "MOV2"
			// Fecha a area MOV2		
			dbSelectArea("MOV2")		
			dbCloseArea()
			
			// Seleciona a area MOV
			dbSelectArea("MOV")
		EndIf

		IncProc("Processando Produtor " + A2_NOME)
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		IF (LBT_ORIPRO=="S" .AND. k==2) .OR. (LBT_ORIPRO#"S" .AND. k==1)
			DbSkip()
			LOOP
		ENDIF
		
		if nLin>60
			
			cabec1 := SPACE(50)+"Periodo de: " + DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02) +;
			"  Produtor: " + if(k==1,"Sim","Nao")

//			                    10        20        30        40        50        60        70        80        90        100       110       120
//                    0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
			cabec2:= "Codido  Produtor                                              Anterior     Entradas      Saidas          Valor             Saldo"
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 8	  ;  ProcRegua(nTotCont)
		endif
		
		nPLBT_REAL += LBT_QTDREA
		nPLBT_SAI  += LBT_QTDSAI
		nPLBT_VALOR:= LBT_VALOR
		
		nTLBT_REAL += LBT_QTDREA
		nTLBT_SAI  += LBT_QTDSAI
		nTLBT_VALOR:= LBT_VALOR
		
		dbskip()
		
		If (cProdutor <> A2_NOME)
			nLin++
			
			nPdQtd := nPdQtd + (nPLBT_REAL - nPLBT_SAI)
			
			@ nLin,000 PSAY Substr(ALLTRIM(cCodP)+SPACE(1)+SUBSTRING(alltrim(cProdutor),1,30),1,54)
			@ nLin,060 PSAY TRANSFORM(nPdQtdOld,"@E 99,999,999")
			@ nLin,072 PSAY TRANSFORM(nPLBT_REAL,"@E 999,999,999")
			@ nLin,085 PSAY TRANSFORM(nPLBT_SAI,"@E 999,999,999")
			@ nLin,100 PSAY TRANSFORM(nPLBT_VALOR,"@E 999,999.99")
			@ nLin,118 PSAY TRANSFORM(nPdQtd,"@E 999,999,999")
			
			cProdutor := A2_NOME ; cCodP := A2_COD
			nPLBT_REAL := nPLBT_SAI := nPLBT_VALOR := nPdQtd := 0
		Endif
	EndDo
	
	If nTLBT_REAL>0
		if nLin > 60
			cabec1 := "Total da Movimenta็ใo no Perํodo de "+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)
			cabec2:= "                                                                     Entradas           Saidas         Valor               Saldo"
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
		Else
			nLin ++   ;   @ nLin,00 PSAY REPLICATE("-",132)    ;    nLin ++
			@ nLIn,00 PSAY "Totais"
		Endif
		nTSldQtd := nTSldQtd + (nTLBT_REAL - nTLBT_SAI)
		
		
		@ nLin,060 PSAY TRANSFORM(nPdQtdOld,"@E 99,999,999")
		@ nLin,072 PSAY TRANSFORM(nTLBT_REAL ,"@E 999,999,999")
		@ nLin,085 PSAY TRANSFORM(nTLBT_SAI,"@E 999,999,999")
		@ nLin,100 PSAY TRANSFORM(nTLBT_VALOR,"@E 999,999.99")
		@ nLin,118 PSAY TRANSFORM(nTSldQtd,"@E 999,999,999")
	Endif
	
	nLin         := 80
	m_pag     	 := 01
	lAbortPrint  := .F.

	// Fecha a area MOV			
	dbSelectArea("MOV")
	DbCloseArea()
Next

// Restaura a area original
RestArea(aAreaAtu)

Return


/* Essa funcao foi substituida pela Template Function CaCalcTerc, que esta localizada no arquivo
   CACMIA04 - Julio Cesar (21/09/2004)
   
Funcao:   CaCalTerc()
Descri็ใo: Calculao Estoque de acordo com os parametros abaixo:
nSaldo := CaCalcTerc(aVetVen[iForn,2],aVetVen[iForn,4],dDatIni,dDataFim)  //CLIENTE, LOJA E PERอODO

Static Function CaCalcTerc(cCodcli,cLoja,dDtFim)

Local cQuery   := ""
Local aSldTerc := {0,0}

cQuery:= "SELECT"
cQuery+= " SB6.B6_CLIFOR, SB6.B6_LOJA, SUM(SB6.B6_QUANT) B6_QUANT, SF4.F4_PODER3,MIN(SB6.B6_CRCMI) B6_CRCMI"
cQuery+= " FROM "
cQuery+= RetSqlName("SB6") + " SB6, "
cQuery+= RetSqlName("SF4") + " SF4 "
cQuery+= " WHERE"
cQuery+= " SB6.B6_FILIAL = '" + xFilial("SB6") + "' AND"
cQuery+= " SF4.F4_FILIAL = '" + xFilial("SF4") + "' AND"
cQuery+= " SB6.D_E_L_E_T_ <> '*' AND SF4.D_E_L_E_T_ <> '*' AND"
cQuery+= " SB6.B6_PRODUTO = '01374' AND"
cQuery+= " SB6.B6_TES = SF4.F4_CODIGO AND"
cQuery+= " SB6.B6_CLIFOR+SB6.B6_LOJA = '" + cCodCli+cLoja + "' AND"
cQuery+= " SB6.B6_DTDIGIT BETWEEN '20000101' AND '" + DTOS(dDtFim)  + "'"
cQuery+= " GROUP BY"
cQuery+= " SB6.B6_CLIFOR,SB6.B6_LOJA,SB6.B6_PRODUTO,SF4.F4_PODER3"

cQuery := ChangeQuery(cQuery)

TCQUERY cQuery ALIAS TERC NEW

DO WHILE !EOF()
	
	IF TERC->F4_PODER3 = 'R'
		aSldTerc[1] := TERC->B6_QUANT
	ELSEIF TERC->F4_PODER3 = 'D'
		aSldTerc[2] := TERC->B6_QUANT
	ENDIF
	
	DBSKIP()
	
ENDDO

DBCLOSEAREA("TERC")

Return(aSldTerc)
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX1     บAutor  ณ                  บ Data ณ           บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDesc.     ณCriacao do grupo de perguntas ref. a este relatorio no SX1  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ COL_GRA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX1(cPerg)

Local aArea	   := GetArea()
Local aHelpP01	:= {}
Local aHelpE01	:= {}
Local aHelpS01	:= {}
Local aHelpP02	:= {}
Local aHelpE02	:= {}
Local aHelpS02	:= {}
Local aHelpP03	:= {}
Local aHelpE03	:= {}
Local aHelpS03	:= {}
Local aHelpP04	:= {}
Local aHelpE04	:= {}
Local aHelpS04	:= {}
Local aHelpP05	:= {}
Local aHelpE05	:= {}
Local aHelpS05	:= {}
Local nTamSX1   := Len(SX1->X1_GRUPO)

dbSelectArea("SX1")
dbSetOrder(1)
If MsSeek(PADR(cPerg,nTamSX1)+"01") .And. Upper(Trim(X1_VAR01)) == "MV_PAR1"
	While !Eof() .And. Trim(X1_GRUPO) == cPerg
		RecLock("SX1",.F.)
		dbDelete()
		MsUnLock()
		dbSkip()
	EndDo		
EndIf

/*-----------------------MV_PAR01--------------------------*/
PutSx1(	cPerg,"01","Data Inicial ?","ฟFecha Inicial ?","Initial date ?","mv_ch1",;
		"D",8,0,0,"G","","","","","mv_par01","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

Aadd( aHelpP01, "Informe a data inicial para a filtragem " )
Aadd( aHelpP01, "dos dados.	                             " )

Aadd( aHelpE01, "Enter initial date to filter data.      " )

Aadd( aHelpS01, "Informe la fecha inicial para filtrado  " )
Aadd( aHelpS01, "de los datos.	                         " )

PutSX1Help("P."+cPerg+"01.",aHelpP01,aHelpE01,aHelpS01)

/*-----------------------MV_PAR02--------------------------*/
PutSx1(	cPerg,"02","Data Final ?","ฟFecha Final ?","Final date ?","mv_ch2",;
		"D",8,0,0,"G","NaoVazio()","","","","mv_par02","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

Aadd( aHelpP02, "Informe a data final para a filtragem   " )
Aadd( aHelpP02, "dos dados.	                             " )

Aadd( aHelpE02, "Enter final date to filter data.        " )

Aadd( aHelpS02, "Informe la fecha final para filtrado    " )
Aadd( aHelpS02, "de los datos.	                         " )

PutSX1Help("P."+cPerg+"02.",aHelpP02,aHelpE02,aHelpS02)

/*-----------------------MV_PAR03--------------------------*/
PutSx1(	cPerg,"03","Fornecedor ?","ฟProveedor ?","Supplier ?","mv_ch3",;
		"C",TamSx3("A2_COD")[1],0,0,"G","","FOR","","","mv_par03","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

Aadd( aHelpP03, "Informe o Fornecedor a ser considerado  " )
Aadd( aHelpP03, "na selecao dos dados ou deixe em branco " )
Aadd( aHelpP03, "para todos.                             " )

Aadd( aHelpE03, "Enter supplier to add when selecting    " )
Aadd( aHelpE03, "data or leave blank for all.            " )

Aadd( aHelpS03, "Informe el proveedor que se considerara " )
Aadd( aHelpS03, "en la seleccion de datos o deje en      " )
Aadd( aHelpS03, "blanco para todos.                      " )

PutSX1Help("P."+cPerg+"03.",aHelpP03,aHelpE03,aHelpS03)

/*-----------------------MV_PAR04--------------------------*/
PutSx1(	cPerg,"04","Loja ?","ฟTienda ?","Unit ?","mv_ch4",;
		"C",TamSx3("A2_LOJA")[1],0,0,"G","","","","","mv_par04","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

Aadd( aHelpP04, "Informe a Loja a ser considerada na     " )
Aadd( aHelpP04, "selecao dos dados ou deixe em branco    " )
Aadd( aHelpP04, "para todos.                             " )

Aadd( aHelpE04, "Enter unit or leave blank for all.      " )

Aadd( aHelpS04, "Informe la tienda que se considerara en " )
Aadd( aHelpS04, "la seleccion de datos o deje en blanco  " )
Aadd( aHelpS04, "para todos.                             " )

PutSX1Help("P."+cPerg+"04.",aHelpP04,aHelpE04,aHelpS04)

/*-----------------------MV_PAR05--------------------------*/
PutSx1(	cPerg,"05","Tipo Relatorio ?    ","ฟ Tipo Informe ?","Report type ?","mv_ch5",;
		"N",1,0,4,"C","NaoVazio()","","","","mv_par05","Propriedade","Propiedad","Property","","Proprietario","Propietario","Owner","Geral","General","General","Armazenagem","Almacenamiento","Storage",;
		"","","",{},{},{})

Aadd( aHelpP05, "Selecione o tipo do relat๓rio:          " )
Aadd( aHelpP05, "- Por Proprietแrio (Fornecedor)         " )
Aadd( aHelpP05, "- Por Propriedade  (Loja do Fornecedor) " )
Aadd( aHelpP05, "- Geral  (Extrato resumido)             " )
Aadd( aHelpP05, "- Armazenagem (simulacao do fechamento) " )

Aadd( aHelpE05, "Select report type:                     " )
Aadd( aHelpE05, "- By property (supplier unit)           " )
Aadd( aHelpE05, "- By owner (supplier)                   " )
Aadd( aHelpE05, "- General (summarized statement)        " )
Aadd( aHelpE05, "- Storage (simulation of closing)       " )

Aadd( aHelpS05, "Seleccione el tipo de informe:          " )
Aadd( aHelpS05, "- Por Propietario (Proveedor)           " )
Aadd( aHelpS05, "- Por Propiedad  (Tienda del Proveedor) " )
Aadd( aHelpS05, "- General (Extracto resumido)           " )
Aadd( aHelpS05, "- Almacenamiento(simulacion del cierre) " )

PutSX1Help("P."+cPerg+"05.",aHelpP05,aHelpE05,aHelpS05)

RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCaArmazenagemบAutor  ณMicrosiga           บ Data ณ  03/12/03   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Impressao do Relatorio Detalhado                              บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ COL_GRA                                                       บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CaArmazenagem()

Local k			:= 0
Local nKgSaca
Local aVetValQb := {}
Local aRetSafra := {}
Local cASafra   := ""
Local cPrefSEC  := T_fGetPref("SEC")
Local cPrefARM  := T_fGetPref("ARM")
Local cPrefQUE  := T_fGetPref("QUE")
Local cPrefs    := cPrefSEC+Space(TamSX3("E1_PREFIXO")[1] - Len(cPrefSEC))+"','"+;
                   cPrefARM+Space(TamSX3("E1_PREFIXO")[1] - Len(cPrefARM))+"','"+;
                   cPrefQUE+Space(TamSX3("E1_PREFIXO")[1] - Len(cPrefQUE))

PRIVATE cQuery := ""
PRIVATE nSldAnt:= 0

// Verifica se tem safra cadastrada
aRetSafra := T_CaPesqSafra(MV_PAR01,MV_PAR02) 
If !aRetSafra[1]
	ALERT("Perํodo digitado nใo coincide com nenhuma safra cadastrada!")
	Return
Else
	cASafra := aRetSafra[2]
EndIf

nKgSaca:= CaKgSaca((cASafra)->LBU_TIPOGR)
cSafra := (cASafra)->LBU_CODIGO
nTxArm := (((cASafra)->LBU_VLARM / 30) / nKgSaca)
nIndQM := (cASafra)->LBU_QUEBRA

// Fecha a area utilizada pelo TopConnect
dbSelectArea(cASafra) 
dbCloseArea()

// Abre a area utilizada pela rotina
dbSelectArea("RQRY") 
dbGoTop()

cProp := A2_END  ;  cProdutor := A2_NOME  ; nRepete2 := nRepete := 0

ProcRegua(nCodFim)

dDiaaDia := MV_PAR01
dRepData := .F.
nEstDeduz:= 0
_aSE5    := {}

// inserido em 06/05/03 para imprimir quebra quando nใo houver impressao de armazenagem
IF Eof()
	ImpQuebra()
	Return
ENDIF

// Cria Vetor com valor de quebra para cada dia
T_CalcValQB(A2_COD,A2_LOJA,MV_PAR01,MV_PAR02,LBT_TIPOGR,@aVetValQb)

// Select para buscar as baixas no Contas a receber de secagem e armazenagem
// Jeane - 24/06/02
cQuery := "SELECT E5_DATA, E5_PREFIXO, E5_NUMERO, E5_VALOR-E5_VLJUROS AS VALOR, E5_TIPODOC, E5_VLJUROS "
cQuery += "FROM " + RetSqlName("SE5") + " "
cQuery += "WHERE E5_FILIAL = '"+xFilial("SE5")+"' AND "
cQuery += "E5_TIPO = 'REC' AND E5_SITUACA <> 'C' AND "
cQuery += "E5_PREFIXO IN ('"+cPrefs+"') AND "
cQuery += "E5_DATA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02)  + "' AND "
cQuery += "E5_CLIFOR = '"+A2_COD+"' AND E5_LOJA = '"+A2_LOJA+"' AND "
cQuery += "D_E_L_E_T_ <> '*' "
cQuery += "ORDER BY E5_DATA,E5_PREFIXO,E5_NUMERO,E5_SEQ "
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QSE5", .F., .T.)
TCSetField("QSE5", "E5_DATA"	, "D", 8, 0)	
TCSetField("QSE5", "VALOR"    	, "N", TamSx3("E5_VALOR")[1]	, TamSx3("E5_VALOR")[2])	
TCSetField("QSE5", "E5_VLJUROS"	, "N", TamSx3("E5_VLJUROS")[1]	, TamSx3("E5_VLJUROS")[2])	

_nJuros:=0
_nValor:=0
dbGoTop()
While !Eof()
	// Ultimo item indica se jแ foi impresso : "P" - impresso
	// Se for Estorno diminui valor do juro
	If AllTrim(QSE5->E5_TIPODOC) == 'ES'
		_nValor := (QSE5->VALOR - _nJuros)
	Else
		_nValor := QSE5->VALOR
	Endif
	AAdd(_aSE5,{QSE5->E5_DATA,QSE5->E5_PREFIXO,_nValor,QSE5->E5_TIPODOC," ",QSE5->E5_NUMERO})
	_nJuros := QSE5->E5_VLJUROS
	dbskip()
End                 
// Fecha a area utilizada pelo TopConnect, para o arquivo SE5
dbSelectArea("QSE5")                                        
dbCloseArea()

dbSelectArea("RQRY")
cProp := A2_END ; nRepete := 1  ; ProcRegua(nCodFim)
nStLBT_REAL := nStLBT_SAI := nStLBT_VALOR := nSldQtd := nStSec := nStVlArm := 0
nStRecArm:=nStDiaArm:=nStRecSec:=nStDiaSec:=0
nAcuQuebra := 0
nValQuebra := 0
dDiaaDia := MV_PAR01  ;  lJaFez := .F.
cabec1 := "Produtor...: " + SUBSTRING(ALLTRIM(A2_NOME),1,30)
cabec2 := "Propriedade: " + SUBSTRING(ALLTRIM(A2_END),1,35)+"           "+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)

While .T.
	IncProc("Produtor " + SUBSTRING(A2_NOME,1,30) +" Dia " + dtos(dDiaaDia))
	
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	If cProdutor==A2_NOME
		nRepete2++  //para quebra de produtor
	EndIf
	
	If (nLin > 60) .Or. (cProp <> A2_END)
		If cProp <> A2_END
			// Select para buscar as baixas no Contas a receber de secagem e armazenagem
			// Jeane - 24/06/02
			cQuery := "SELECT E5_DATA, E5_PREFIXO, E5_NUMERO, E5_VALOR-E5_VLJUROS AS VALOR, E5_TIPODOC, E5_VLJUROS "
			cQuery += "FROM " + RetSqlName("SE5") + " "
			cQuery += "WHERE E5_FILIAL = '"+xFilial("SE5")+"' AND "
			cQuery += "E5_TIPO = 'REC' AND E5_SITUACA <> 'C' AND "
			cQuery += "E5_PREFIXO IN ('"+cPrefs+"') AND "
			cQuery += "E5_DATA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02)  + "' AND "
			cQuery += "E5_CLIFOR = '"+A2_COD+"' AND E5_LOJA = '"+A2_LOJA+"' AND "
			cQuery += "D_E_L_E_T_ <> '*' "
			cQuery += "ORDER BY E5_DATA,E5_PREFIXO,E5_NUMERO,E5_SEQ "
			cQuery := ChangeQuery(cQuery)
			
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QSE5", .F., .T.)
			TCSetField("QSE5", "E5_DATA"	, "D", 8, 0)	
			TCSetField("QSE5", "VALOR"    	, "N", TamSx3("E5_VALOR")[1]	, TamSx3("E5_VALOR")[2])	
			TCSetField("QSE5", "E5_VLJUROS"	, "N", TamSx3("E5_VLJUROS")[1]	, TamSx3("E5_VLJUROS")[2])	
			
			dbGoTop()
			_aSE5   := {}
			_nJuros :=0
			_nValor :=0
			While !Eof()
				// Ultimo item indica se jแ foi impresso : "P" - impresso
				// Se for Estorno diminui valor do juro
				If AllTrim(QSE5->E5_TIPODOC) == 'ES'
					_nValor := (QSE5->VALOR - _nJuros)
				Else
					_nValor := QSE5->VALOR
				Endif
				AAdd(_aSE5,{QSE5->E5_DATA,QSE5->E5_PREFIXO,_nVALOR,QSE5->E5_TIPODOC," ",QSE5->E5_NUMERO})
				_nJuros := QSE5->E5_VLJUROS
			End         
			// Fecha a area utilizada pelo TopConnect para o arquivo SE5
			dbSelectArea("QSE5")
			dbCloseArea()     
			
			cProp := A2_END ; nRepete := 1  ; ProcRegua(nCodFim)
			nStLBT_REAL := nStLBT_SAI := nStLBT_VALOR := nSldQtd := nStSec := nStVlArm := 0
			nAcuQuebra := 0
			nValQuebra := 0
			nStRecArm:=nStDiaArm:=nStRecSec:=nStDiaSec:=0
			
			dDiaaDia := MV_PAR01  ;  lJaFez := .F.
			cabec1 := "Produtor...: " + SUBSTRING(ALLTRIM(A2_NOME),1,30)
			cabec2 := "Propriedade: " + SUBSTRING(ALLTRIM(A2_END),1,35)+"           "+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)
		
			dbSelectArea("RQRY")
		Endif
		
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
		nLin++
		
		@ nLin,00 PSAY " Data     Nf Ent     Entradas  Nf Saida        Saidas      Titulo          Saldo   Armazenagem  Receb.Armaz   Acum.Armaz     Secagem   Receb.Sec   Acum.Secagem   Status          Quebra   Receb.Qbr    Acum.Qbr"
		
		//          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
		//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		//                                                                                  9,999,999.99 9,999,999.99	9,999,999.99 9,999,999.99 9,999,999.99 9,999,999.99			 9999   999.99   99,999.99   99,999.99
		// Data     Nf Ent     Entradas  Nf Saida        Saidas         Valor        Saldo   Armazenagem  Receb.Armaz   Acum.Armaz      Secagem    Receb.Sec Acum.Secagem   Status   Dias    Valor   Recebim.    Acumulado"
		
		nLin++   ;     @ nLin,00 PSAY REPLICATE("-",220)  ;    nLin++
	Else
		nRepete++
	EndIf

	nSldAnt := 0
	IF MV_PAR01 > CTOD("12/02/02")  .AND. lJaFez == .F.
		// Verifica estoque
		aEstIni := T_CaCalcTerc(A2_COD, A2_LOJA, CtoD("01/01/2001"), MV_PAR01-1, LBT_TIPOGR)  //CLIENTE, LOJA E PERIODO
		nSldAnt := aEstIni[1]
		nSldQtd := aEstIni[1]
		lJaFez  := .T.
		
		dbSelectArea("RQRY")
	ENDIF
	
	dDataComp := LBT_DATA //cTod(cData)
	While (dDiaaDia < dDataComp) .And. (nRepete == 1)
		If nLin > 60
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
			@ nLin,00 PSAY " Data     Nf Ent     Entradas  Nf Saida        Saidas      Titulo          Saldo   Armazenagem  Receb.Armaz   Acum.Armaz     Secagem   Receb.Sec   Acum.Secagem   Status          Quebra   Receb.Qbr    Acum.Qbr"
			nLin++   ;     @ nLin,00 PSAY REPLICATE("-",220)  ;    nLin++
		endif
		
		nSldQtd := (nStLBT_REAL - nStLBT_SAI) + nSldAnt
		nVlArm  := (nTxArm*nSldQtd)
		
		//cData := dToc(dDiaaDia)      //A FAZER   --- EVITAR QUE SOME TODOS OS DIAS
		nStVlArm  += nVlArm  ;  nPVlArm += nVlArm ; nTVlArm += nVlArm
		nStDiaArm += nVlArm
		nPDiaArm  += nVlArm
		nTDiaArm  += nVlArm
		
		IF nVlArm <> 0
			//cDataImp := cData
			@ nLin,000 PSAY dDiaaDia //cData
			@ nLin,008 PSAY "|"
			@ nLin,017 PSAY "|"
			@ nLin,030 PSAY "|"
			@ nLin,041 PSAY "|"
			@ nLin,054 PSAY "|"
			@ nLin,068 PSAY "|"
			@ nLin,069 PSAY TRANSFORM(nSldQtd ,"@E 999,999,999")
			@ nLin,081 PSAY "|"
			@ nLin,082 PSAY TRANSFORM(nVlArm  ,"@E 9,999,999.99")
			// Linha incluida por Jeane - 24/06/02
			@ nLin,094 PSAY "|"
			@ nLin,107 PSAY "|"
			@ nLin,108 PSAY TRANSFORM(nStVlArm,"@E 9,999,999.99")
			@ nLin,120 PSAY "|"
			@ nLin,133 PSAY "|"
			@ nLin,144 PSAY "|"
			@ nLin,161 PSAY "|"
			@ nLin,169 PSAY "|"
			
			// VERIFICA SE TEM QUEBRA NA DATA - CHOITE
			nValQBDia := T_CalcQbDia(dDiaaDia,aVetValQb)
			nAcuQuebra += nValQBDia
			nValQuebra += nValQBDia
			@ nLin,175 PSAY TRANSFORM(nValQBDia,"@E 99,999.99")
			@ nLin,185 PSAY "|"
			@ nLin,197 PSAY "|"
			@ nLin,199 PSAY TRANSFORM(nAcuQuebra,"@E 99,999.99")
			
			nQBTotProd += nValQBDia
			nValTotProd+= nValQBDia
			nQbTotMov  += nValQBDia
			nValTotMov += nValQBDia

			nLin++
		Endif
		
		
		// Imprime contas a receber de secagem ou de armazenagem ou quebra
		// Jeane - 24/06/02
		ImpReceber()
		
		dDiaaDia++
	enddo
	
	nStLBT_REAL += LBT_QTDREA  //Subtotais por propriedade
	nStLBT_SAI  += LBT_QTDSAI
	nSldQtd     := (nStLBT_REAL - nStLBT_SAI) + nSldAnt
	
	// se acaso houver 2 entradas no mesmo dia
	// o sistema cobrar deduzir da segunda entrada o valor ja cobrado na primeira
	// jแ que o saldo ้ acumulativo
	nVlArm       := (nTxArm*if(lRepData == .f.,nSldQtd,nSldQtd-nEstDeduz))
	nEstDeduz    := nSldQtd  //armazena estoque anterior
	nSec         := (LBT_QTDREA * (LBT_SECAGE / nKgSaca))
	nStLBT_VALOR := LBT_VALOR

	nStSec       += (LBT_QTDREA * (LBT_SECAGE / nKgSaca))
	nStDiaSec    += (LBT_QTDREA * (LBT_SECAGE / nKgSaca))
	nPLBT_REAL   += LBT_QTDREA  //SubTotais por Produtor
	nPLBT_SAI    += LBT_QTDSAI

	nPLBT_VALOR  := LBT_VALOR
	nPdQtd       := (nPLBT_REAL - nPLBT_SAI)

	nPSec        += (LBT_QTDREA * (LBT_SECAGE / nKgSaca))
	nPDiaSec     += (LBT_QTDREA * (LBT_SECAGE / nKgSaca))
	nTLBT_REAL   += LBT_QTDREA  //Total Geral
	nTLBT_SAI    += LBT_QTDSAI

	nTLBT_VALOR  := LBT_VALOR
	nTSldQtd     := (nTLBT_REAL - nTLBT_SAI)

	nTSec        += (LBT_QTDREA * (LBT_SECAGE / nKgSaca))
	nTDiaSec     += (LBT_QTDREA * (LBT_SECAGE / nKgSaca))
	
	dDataComp    := LBT_DATA

	nStVlArm     += nVlArm
	nStDiaArm    += nVlArm
	nPVlArm      += nVlArm
	nPDiaArm     += nVlArm
	nTDiaArm     += nVlArm
	nTVlArm      += nVlArm
	
	// Colunas de 82 em diante alterada por Jeane - 24/06/02
	@ nLin,000 PSAY LBT_DATA //cData
	@ nLin,008 PSAY "|"
	@ nLin,010 PSAY LBT_NUMNOT //    C	6	@!
	@ nLin,017 PSAY "|"
	@ nLin,018 PSAY TRANSFORM(LBT_QTDREA,"@E 999,999,999")
	@ nLin,030 PSAY "|"
	@ nLin,031 PSAY LBT_NFSAID //    C	6	@!
	@ nLin,041 PSAY "|"
	@ nLin,042 PSAY TRANSFORM(LBT_QTDSAI,"@E 999,999,999")
	@ nLin,054 PSAY "|"
	@ nLin,068 PSAY "|"
	@ nLin,069 PSAY TRANSFORM(nSldQtd   ,"@E 999,999,999")
	@ nLin,081 PSAY "|"
	@ nLin,082 PSAY TRANSFORM(nVlArm    ,"@E 9,999,999.99")
	@ nLin,094 PSAY "|"
	@ nLin,107 PSAY "|"
	@ nLin,108 PSAY TRANSFORM(nStVlArm  ,"@E 9,999,999.99")
	@ nLin,120 PSAY "|"
	@ nLin,121 PSAY TRANSFORM(nSec      ,"@E 9,999,999.99")
	@ nLin,133 PSAY "|"
	@ nLin,144 PSAY "|"
	@ nLin,145 PSAY TRANSFORM(nStSec    ,"@E 9,999,999.99")
	@ nLin,161 PSAY "|"
	@ nLin,162 PSAY LBT_STATUS  //	C	2	@!
	
	// VERIFICA SE TEM QUEBRA NA DATA - CHOITE
	nValQBDia  := T_CalcQbDia(LBT_DATA,aVetValQb)
	nAcuQuebra += nValQBDia
	nValQuebra += nValQBDia
	@ nLin,175 PSAY TRANSFORM(nValQBDia,"@E 99,999.99")
	@ nLin,185 PSAY "|"
	@ nLin,197 PSAY "|"
	@ nLin,199 PSAY TRANSFORM(nAcuQuebra,"@E 99,999.99")
	nQBTotProd += nValQBDia
	nValTotProd+= nValQBDia
	nQbTotMov  += nValQBDia
	nValTotMov += nValQBDia
	nLin++
	
	// Imprime contas a receber de secagem ou de armazenagem ou quebra
	// Jeane - 24/06/02
	ImpReceber()
	
	dbSkip()
	If dDataComp <> LBT_DATA
		dDiaaDia++
		lRepData := .F.
	Else
		lRepData := .T.
	EndIf
	dDataComp := IF(cProp == A2_END,LBT_DATA,MV_PAR02+1)
	
	//para Armazenamento dia a dia,  continua contando o mesmo valor caso nใo tenha entrada
	While (dDiaaDia < dDataComp)
		If nLin > 60
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
			@ nLin,00 PSAY " Data     Nf Ent     Entradas  Nf Saida        Saidas      Titulo          Saldo   Armazenagem  Receb.Armaz   Acum.Armaz     Secagem   Receb.Sec   Acum.Secagem   Status          Quebra   Receb.Qbr    Acum.Qbr"
			nLin++   ;     @ nLin,00 PSAY REPLICATE("-",220)  ;    nLin++
		Endif
		
		nVlArm   := (nTxArm * nSldQtd)

		nStVlArm += nVlArm
		nStDiaArm+= nVlArm
		nPVlArm  += nVlArm
		nPDiaArm += nVlArm
		nTDiaArm += nVlArm
		nTVlArm  += nVlArm
		
		@ nLin,000 PSAY dDiaaDia //cData
		@ nLin,008 PSAY "|"
		@ nLin,017 PSAY "|"
		@ nLin,030 PSAY "|"
		@ nLin,041 PSAY "|"
		@ nLin,054 PSAY "|"
		@ nLin,068 PSAY "|"
		@ nLin,069 PSAY TRANSFORM(nSldQtd ,"@E 999,999,999")
		@ nLin,081 PSAY "|"
		@ nLin,082 PSAY TRANSFORM(nVlArm  ,"@E 9,999,999.99")
		// Linha incluida por Jeane - 24/06/02
		@ nLin,094 PSAY "|"
		@ nLin,107 PSAY "|"
		@ nLin,108 PSAY TRANSFORM(nStVlArm,"@E 9,999,999.99")
		@ nLin,120 PSAY "|"
		@ nLin,133 PSAY "|"
		@ nLin,144 PSAY "|"
		@ nLin,161 PSAY "|"
		
		// VERIFICA SE TEM QUEBRA NA DATA - CHOITE
		nValQBDia  := T_CalcQbDia(dDiaaDia,aVetValQb)
		nAcuQuebra += nValQBDia
		nValQuebra += nValQBDia
		@ nLin,175 PSAY TRANSFORM(nValQBDia,"@E 99,999.99")
		@ nLin,185 PSAY "|"
		@ nLin,197 PSAY "|"
		@ nLin,199 PSAY TRANSFORM(nAcuQuebra,"@E 99,999.99")
		nQBTotProd += nValQBDia
		nValTotProd+= nValQBDia
		nQbTotMov  += nValQbDia
		nValTotMov += nValQbDia
		nLin++
		
		// Imprime contas a receber de secagem ou de armazenagem ou quebra
		// Jeane - 24/06/02
		ImpReceber()
		dDiaaDia++   ;  lRepData := .F.
	EndDo
	
	If (cProp <> A2_END) 
		@ nLin,000 PSAY REPLICATE("-",220)  ; nLin++
		@ nLin,000 PSAY "SubTotal"
		@ nLin,008 PSAY "|"
		@ nLin,017 PSAY "|"
		@ nLin,018 PSAY TRANSFORM(nStLBT_REAL,"@E 999,999,999")
		@ nLin,030 PSAY "|"
		@ nLin,041 PSAY "|"
		@ nLin,042 PSAY TRANSFORM(nStLBT_SAI,"@E 999,999,999")
		@ nLin,054 PSAY "|"
		@ nLin,068 PSAY "|"
		@ nLin,069 PSAY TRANSFORM(nSldQtd      ,"@E 999,999,999")
		@ nLin,081 PSAY "|"
		@ nLin,082 PSAY TRANSFORM(nStDiaArm    ,"@E 9,999,999.99")
		@ nLin,094 PSAY "|"
		@ nLin,095 PSAY TRANSFORM(nStRecArm    ,"@E 9,999,999.99")
		@ nLin,107 PSAY "|"
		@ nLin,108 PSAY TRANSFORM(nStDiaArm-nStRecArm,"@E 9,999,999.99")
		@ nLin,120 PSAY "|"
		@ nLin,121 PSAY TRANSFORM(nStDiaSec    ,"@E 9,999,999.99")
		@ nLin,133 PSAY "|"
		@ nLin,134 PSAY TRANSFORM(nStRecSec    ,"@E 999,999.99")
		@ nLin,144 PSAY "|"
		@ nLin,145 PSAY TRANSFORM(nStDiaSec-nStRecSec,"@E 9,999,999.99")
		@ nLin,161 PSAY "|"
		@ nLin,175 PSAY TRANSFORM(nValQuebra,"@E 99,999.99")
		@ nLin,185 PSAY "|"
		@ nLin,187 PSAY TRANSFORM(nRecQuebra,"@E 99,999.99")
		@ nLin,197 PSAY "|"
		@ nLin,199 PSAY TRANSFORM(nAcuQuebra,"@E 99,999.99")
		
		nLin++
	Endif
	
	If (cProdutor <> A2_NOME) .And. (nRepete2 > 1)
		if nLin > 60
			cabec1 := "Total Produtor: " + SUBSTRING(ALLTRIM(cProdutor),1,35)+"       "+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
			@ nLin,00 PSAY " Data     Nf Ent     Entradas  Nf Saida        Saidas       Titulo         Saldo   Armazenagem  Receb.Armaz   Acum.Armaz     Secagem   Receb.Sec   Acum.Secagem   Status"
			nLin++   ;     @ nLin,00 PSAY REPLICATE("-",220)  ;    nLin++
		else
			nLin++ ; nLin++
			@ nLin,00 PSAY "Total Produtor: " + ALLTRIM(cProdutor)
			nLin++
			@ nLin,00 PSAY "                     Entradas                  Saidas         Valor        Saldo   Armazenagem  Receb.Armaz   Acum.Armaz     Secagem   Receb.Sec   Acum.Secagem                   Quebra   Receb.Qbr    Acum.Qbr"
			nLin++
			@ nLin,00 PSAY REPLICATE("-",220)
			nLin++
		endif
		
		@ nLin,008 PSAY "|"
		@ nLin,017 PSAY "|"
		@ nLin,018 PSAY TRANSFORM(nPLBT_REAL,"@E 999,999,999")
		@ nLin,030 PSAY "|"
		@ nLin,041 PSAY "|"
		@ nLin,042 PSAY TRANSFORM(nPLBT_SAI,"@E 999,999,999")
		@ nLin,054 PSAY "|"
		@ nLin,068 PSAY "|"
		@ nLin,069 PSAY TRANSFORM(nPdQtd      ,"@E 999,999,999")
		@ nLin,081 PSAY "|"
		@ nLin,082 PSAY TRANSFORM(nPDiaArm    ,"@E 9,999,999.99")
		@ nLin,094 PSAY "|"
		@ nLin,095 PSAY TRANSFORM(nPRecArm    ,"@E 9,999,999.99")
		@ nLin,107 PSAY "|"
		@ nLin,108 PSAY TRANSFORM(nPDiaArm-nPRecArm,"@E 9,999,999.99")
		@ nLin,120 PSAY "|"
		@ nLin,121 PSAY TRANSFORM(nPDiaSec    ,"@E 9,999,999.99")
		@ nLin,133 PSAY "|"
		@ nLin,134 PSAY TRANSFORM(nPRecSec    ,"@E 999,999.99")
		@ nLin,144 PSAY "|"
		@ nLin,145 PSAY TRANSFORM(nPDiaSec-nPRecSec,"@E 9,999,999.99")
		@ nLin,161 PSAY "|"
		@ nLin,175 PSAY TRANSFORM(nValTotProd,"@E 99,999.99")
		@ nLin,185 PSAY "|"
		@ nLin,187 PSAY TRANSFORM(nRecTotProd,"@E 99,999.99")
		@ nLin,197 PSAY "|"
		@ nLin,199 PSAY TRANSFORM(nQBTotProd,"@E 99,999.99")
		
		nlin++
		
		cProdutor := A2_NOME 
		nLin := 90
		nPLBT_REAL := nPLBT_SAI := nPLBT_VALOR := nPdQtd := nPSec := nPVlArm := 0
		nPDiaArm := nPRecArm := nPDiaSec := nPRecSec := 0
		nQBTotProd  := 0
		nValTotProd := 0
	Endif
	
	IF Eof() .Or. (dDiaaDia > MV_PAR02)
		EXIT
	ENDIF
End

cabec1:= "Total da Movimenta็ใo no Perํodo de "+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)
Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
nLin  := 9
@ nLin,00 PSAY "                     Entradas                  Saidas        Titulo        Saldo   Armazenagem  Receb.Armaz   Acum.Armaz     Secagem   Receb.Sec   Acum.Secagem                   Quebra   Receb.Qbr    Acum.Qbr"
nLin++   ;     @ nLin,00 PSAY REPLICATE("-",220)  ;    nLin++


@ nLin,015 PSAY TRANSFORM(nTLBT_REAL,"@E 99,999,999,999")
@ nLin,039 PSAY TRANSFORM(nTLBT_SAI,"@E 99,999,999,999")
@ nLin,066 PSAY TRANSFORM(nTSldQtd    ,"@E 99,999,999,999")
@ nLin,082 PSAY TRANSFORM(nTDiaArm    ,"@E 9,999,999.99")
@ nLin,095 PSAY TRANSFORM(nTRecArm    ,"@E 9,999,999.99")
@ nLin,108 PSAY TRANSFORM(nTDiaArm-nTRecArm,"@E 9,999,999.99")
@ nLin,121 PSAY TRANSFORM(nTDiaSec    ,"@E 9,999,999.99")
@ nLin,134 PSAY TRANSFORM(nTRecSec    ,"@E 999,999.99")
@ nLin,145 PSAY TRANSFORM(nTDiaSec-nTRecSec,"@E 9,999,999.99")
@ nLin,175 PSAY TRANSFORM(nValTotMov,"@E 99,999.99")
@ nLin,184 PSAY TRANSFORM(nRecTotMov,"@E 9,999,999.99")
@ nLin,196 PSAY TRANSFORM(nQBTotMov,"@E 9,999,999.99")


// detalhamento da quebra tecnica
nLin+=4
@ nLin,000 PSAY "DETALHAMENTO DAS QUEBRAS"
nLin++
//               0123456789012345678901234567890123456789012345678901234567890123456789
@ nLin,000 PSAY "NF       DE         ATE         DIAS         VALOR     QUANTIDADE"
nLin++
@ nLin,00 PSAY REPLICATE("-",65)
nLin++

If Len(aVetValQb) > 0
	// Ordena por nota+data
	Asort(aVetValQb,,,{ |a,b| a[2]+dtos(a[1]) < b[2]+dtos(b[1]) })
  
	//aVetValQb  01-DATA,02-NOTA,03-VALOR,04-IMPRESSO (S/N),05-QTD.QUEBRA
	dDataDe  := aVetValQb[1,1]
	cNota    := aVetValQb[1,2]
	nDias    := 0 // qtde de dias da nota
	nValor   := 0 // valor de quebra da nota
	nQtdQB   := 0 // Total de quebra da nota
	nTotDias := 0 // qtde de dias da nota
	nTotValor:= 0 // valor de quebra da nota
	nTotQtdQB:= 0 // Total de quebra da nota

	For k := 1 To Len(aVetValQb)
		nDias++
		nValor += aVetValQb[k,3]
		nQtdQB += aVetValQb[k,5]
		
		nTotDias++
		nTotValor += aVetValQb[k,3]
		nTotQtdQB += aVetValQb[k,5]
		
		IF Len(aVetValQb) == K
			@ nLin,000 PSAY cNota
			@ nLin,009 PSAY dDataDe
			@ nLin,023 PSAY aVetValQb[K,1]
			@ nLin,031 PSAY nDias picture "99999"
			@ nLin,038 PSAY nValor picture "@E 9,999,999.99"
			@ nLin,055 PSAY nQtdQB picture "9999999.99"
			nLin++
		ELSE
			IF cNota # aVetValQb[k+1,2]
				@ nLin,000 PSAY cNota
				@ nLin,009 PSAY dDataDe
				@ nLin,023 PSAY aVetValQb[K,1]
				@ nLin,031 PSAY nDias picture "99999"
				@ nLin,038 PSAY nValor picture "@E 9,999,999.99"
				@ nLin,055 PSAY nQtdQB picture "9999999.99"

				nLin++
				dDataDe := aVetValQb[k+1,1]
				cNota   := aVetValQb[K+1,2]
				nDias   := 0
				nValor  :=0
				nQtdQB  :=0
			ENDIF
		ENDIF
	NEXT
	@ nLin,00 PSAY REPLICATE("-",65)
	nLin++
	@ nLin,031 PSAY nTotDias  picture "99999"
	@ nLin,038 PSAY nTotValor picture "@E 9,999,999.99"
	@ nLin,055 PSAY nTotQtdQB picture "9999999.99"
ENDIF

RETURN  // fim do Relatorio CaArmazenagem


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIMPRECEBERบAutor  ณMicrosiga           บ Data ณ  03/26/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImpReceber()

Local _j := 0
nRecTit := 0
For _j := 1 to len(_aSE5)
	if _aSE5[_j,1] == dtos(ctod(cData)) .and. ;
		_aSE5[_j,5] <> "P"
		
		@ nLin,000 PSAY cData
		@ nLin,008 PSAY "|"
		@ nLin,017 PSAY "|"
		@ nLin,030 PSAY "|"
		@ nLin,041 PSAY "|"
		@ nLin,054 PSAY "|"
		@ nLin,056 PSAY _aSE5[_J,2]+"-"+_aSE5[_J,6]
		@ nLin,068 PSAY "|"
		@ nLin,081 PSAY "|"
		@ nLin,094 PSAY "|"
		IF alltrim(_aSE5[_J,2]) ==  '4'			// secagem
			/*
			IF(alltrim(_aSE5[_J,4])=='ES',nStSec   += _aSE5[_J,3],nStSec   -= _aSE5[_J,3])
			nStRecSec+=_aSE5[_J,3]
			nPRecSec +=_aSE5[_J,3]
			nTRecSec +=_aSE5[_J,3]
			*/
			
			IF alltrim(_aSE5[_J,4])=='ES'
				nStSec   +=_aSE5[_J,3]
				nStRecSec-=_aSE5[_J,3]
				nPRecSec -=_aSE5[_J,3]
				nTRecSec -=_aSE5[_J,3]
			Else
				nStSec   -=_aSE5[_J,3]
				nStRecSec+=_aSE5[_J,3]
				nPRecSec +=_aSE5[_J,3]
				nTRecSec +=_aSE5[_J,3]
			Endif
			@ nLin,107 PSAY "|"
			@ nLin,120 PSAY "|"
			@ nLin,133 PSAY "|"
			@ nLin,134 PSAY TRANSFORM(_aSE5[_J,3] ,"@E 999,999.99")
			@ nLin,144 PSAY "|"
			@ nLin,145 PSAY TRANSFORM(nStSec      ,"@E 9,999,999.99")
			@ nLin,161 PSAY "|"
			@ nLin,185 PSAY "|"
			@ nLin,197 PSAY "|"
		ELSEIF alltrim(_aSE5[_J,2]) ==  '18'  // ARMAZENAGEM
			/*
			IF(alltrim(_aSE5[_J,4])=='ES',nStVlArm  += _aSE5[_J,3],nStVlArm -= _aSE5[_J,3])
			nStRecArm+=_aSE5[_J,3]
			nPRecArm +=_aSE5[_J,3]
			nTRecArm +=_aSE5[_J,3]
			*/
			
			
			IF alltrim(_aSE5[_J,4])=='ES'
				nStVlArm +=_aSE5[_J,3]
				nStRecArm-=_aSE5[_J,3]
				nPRecArm -=_aSE5[_J,3]
				nTRecArm -=_aSE5[_J,3]
			Else
				nStVlArm -=_aSE5[_J,3]
				nStRecArm+=_aSE5[_J,3]
				nPRecArm +=_aSE5[_J,3]
				nTRecArm +=_aSE5[_J,3]
			Endif
			
			@ nLin,095 PSAY TRANSFORM(_aSE5[_J,3] ,"@E 9,999,999.99")
			@ nLin,107 PSAY "|"
			@ nLin,108 PSAY TRANSFORM(nStVlArm    ,"@E 9,999,999.99")
			@ nLin,120 PSAY "|"
			@ nLin,133 PSAY "|"
			@ nLin,144 PSAY "|"
			@ nLin,161 PSAY "|"
			@ nLin,185 PSAY "|"
			@ nLin,197 PSAY "|"
		ELSEIF alltrim(_aSE5[_J,2]) ==  '20'  // quebra
			IF alltrim(_aSE5[_J,4])=='ES'
				nAcuQuebra += _aSE5[_J,3]    // atualiza acumulado
				nQBTotProd += _aSE5[_J,3]
				nQbTotMov  += _aSE5[_J,3]
				nRecQuebra  -= _aSE5[_J,3]    // totaliza recebimentos
				nRecTotProd -= _aSE5[_J,3]   // totaliza recebimentos por produtos
				nRecTotMov  -= _aSE5[_J,3]    // totaliza recebimentos por movimentacao
			ELSE
				nAcuQuebra -= _aSE5[_J,3]    // atualiza acumulado
				nQBTotProd -= _aSE5[_J,3]
				nQbTotMov  -= _aSE5[_J,3]
				nRecQuebra  += _aSE5[_J,3]    // totaliza recebimentos
				nRecTotProd += _aSE5[_J,3]   // totaliza recebimentos por produtos
				nRecTotMov  += _aSE5[_J,3]    // totaliza recebimentos por movimentacao
			Endif
			@ nLin,107 PSAY "|"
			@ nLin,120 PSAY "|"
			@ nLin,133 PSAY "|"
			@ nLin,144 PSAY "|"
			@ nLin,161 PSAY "|"
			@ nLin,185 PSAY "|"
			@ nLin,187 PSAY TRANSFORM(_aSE5[_J,3],"@E 99,999.99")
			@ nLin,197 PSAY "|"
			@ nLin,199 PSAY TRANSFORM(nAcuQuebra,"@E 99,999.99")
			
		ENDIF
		nLin++
		_aSE5[_J,5] := "P"
	endif
Next

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCalcValQB บ Autor ณMicrosiga           บ Data ณ  19/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria vetor com o valor de quebra de cada dia               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function CalcValQB(pCodi,pLoja,pDataIni,pDataFim,cTipoGr,aVetValQb)

Local cSql      := ""
Local aAreaNotas:= {}
Local aAreaAtu  := GetArea()
Local nDiasQM   := GetMV("MV_DIASQM")
Local nKgSaca
Local nValDia   := 0
Local nDec      := TamSx3("M2_MOEDA4")[2]
Local lCalcQB   := .F.
Local cMoeda
Local nValMoeda
Local nValQb	:= 0
Local nValQbDia := 0

Default cTipoGr := ""

SM2->(DbSetOrder(1))

// SELECIONA NOTAS COM SALDO MAIOR QUE ZERO OU
// QUE TENHAM MOVIMENTO DE SAIDA NO MES (SENAO, SE A NOTA ENTROU NO MES ANTERIOR AO DO FECHAMENTO A MESMA NAO
// SERA CONSIDERADA ELA PODE ESTAR COM SALDO ZERO SE TIVER SAIDA TOTAL DA NOTA NO MES)
cSql := "SELECT SB6.B6_DOC AS DOC,SB6.B6_CLIFOR AS CLIENTE,SB6.B6_LOJA AS LOJA,SB6.B6_PRODUTO AS PRODUTO, "
cSql += "SB6.B6_QUANT AS QTDE, SB6.B6_EMISSAO AS DTAENT, SB1.B1_MOEDA B1_MOEDA, SB1.B1_CONV FATORSACA "
cSql += "FROM "
cSql += RetSqlName("SB6") + " SB6, "
cSql += RetSqlName("SB1") + " SB1 "
cSql += "WHERE SB6.B6_FILIAL = '"+xFilial("SB6")+"' "                 
// cSql += "AND SB6.B6_SALDO>0 " NAO DA PARA USAR
//PROBLEMA: SUPONHANOS
//PARAMETRO DO REL. DE 07/03/03 A 07/03/03
//ENTREI COM A NOTA DIA 07/03/03 (DATA NO B6=07/03/03), APOS SAIDA SALDO FICOU 0, NAO PEGA NO 1.SELECT
//SAIDA FOI DIA 10/03/03, A MOVIMENTACAO OCORREU FORA DO PARAMETRO, NAO PEGA NO 2.SELECT
cSql += "AND SB6.B6_CLIFOR = '"+pCodi+"' "
cSql += "AND SB6.B6_LOJA = '"+pLoja+"' "
cSql += "AND SB6.B6_PODER3 = 'R' "
cSql += "AND SB6.B6_TIPO = 'D' "
cSql += "AND SB6.D_E_L_E_T_ <> '*' "
cSql += "AND SUBSTRING(SB6.B6_EMISSAO,1,4) > '2002' "	 // considerar movimento a partir de 2003
cSql += "AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
cSql += "AND SB6.B6_PRODUTO = SB1.B1_COD "
cSql += "AND SB1.B1_CONV > 0 "
If !Empty(cTipoGr)
	cSql += "AND SB1.B1_GRUPO = '"+cTipoGr+"' "
EndIf

cSql += "UNION "

cSql += "SELECT LBT.LBT_NUMNOT AS DOC,LBT.LBT_FORNEC AS CLIENTE,LBT.LBT_LOJA AS LOJA,LBT.LBT_PRODUT AS PRODUT, "
cSql += "LBT.LBT_QTDREA AS QTDE, LBT.LBT_DATA AS DTAENT, SB1.B1_MOEDA B1_MOEDA, SB1.B1_CONV FATORSACA "
cSql += "FROM "
cSql += RetSqlName("LBT") + " LBT, "
cSql += RetSqlName("SB1") + " SB1 "
cSql += "WHERE LBT.LBT_FILIAL = '"+xFilial("LBT")+"' "
cSql += "AND LBT.LBT_FORNEC = '"+pCodi+"' "
cSql += "AND LBT.LBT_DATA BETWEEN '"+DtoS(pDataIni)+"' AND '"+DtoS(pDataFim)+"' "
cSql += "AND LBT.LBT_LOJA = '"+pLoja+"' "
cSql += "AND LBT_QTDSAI > 0 "
cSql += "AND LBT.D_E_L_E_T_ <> '*' "
cSql += "AND SUBSTRING(LBT.LBT_DATA,1,4) > '2002' "	 // considerar movimento a partir de 2003
If !Empty(cTipoGr)
	cSql += "AND LBT.LBT_TIPOGR = '"+cTipoGr+"'"
EndIf
cSql += "AND SB1.B1_FILIAL = '"+xFilial("SB1")+"' "
cSql += "AND LBT.LBT_PRODUT = SB1.B1_COD "
cSql += "AND SB1.B1_CONV > 0 "
cSql += "AND SB1.D_E_L_E_T_ <> '*'"
cSql := ChangeQuery(cSql)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cSql), "NOTAS", .F., .T.)
TCSetField("NOTAS", "DTAENT"	, "D", 8, 0)
TCSetField("NOTAS", "QTDE"		, "N", TamSx3("B6_QUANT")[1], TamSx3("B6_QUANT")[2])
TCSetField("NOTAS", "B1_MOEDA"	, "N", TamSx3("B1_MOEDA")[1], TamSx3("B1_MOEDA")[2])

// Para cada nota calcular o valor para cada dia
DbGoTop()
While !Eof()               
	lCalcQB := .T.
	aAreaNotas := GetArea()
	DbSelectArea("LBT")
	DbSetOrder(2) //LBT_NUMNOT+LBT_DATA
	
	// verifica se a nota entrou e saiu no mesmo dia, notas que entraram e sairam no mesmo dia nao cobrar quebra
	IF !MesmaData(NOTAS->DOC,NOTAS->CLIENTE,NOTAS->LOJA,NOTAS->PRODUTO)
		IF DbSeek(xFilial("LBT")+NOTAS->DOC)
			nSaldo 	 := LBT->LBT_QTDREA  // Saldo da NF Entrada
			dDataEnt := LBT->LBT_DATA    // Data do primeiro movimento da nota
			dDataRef := dDataEnt        // referencia para valor de quebra
			
			While !Eof() .And. (xFilial("LBT") == LBT->LBT_FILIAL) .And. (dDataRef <= pDataFim) .And. (LBT->LBT_NUMNOT == NOTAS->DOC)
				If dDataRef >= pDataIni
					If (dDataRef-dDataEnt+1) > nDiasQM

						SM2->(MsSeek(dDataRef,.T.))	// Posiciona moeda obtendo a tx. do dia ou data mais proxima
						cMoeda 		:= "SM2->M2_MOEDA" + AllTrim(str(NOTAS->B1_MOEDA))
						nValMoeda 	:= &cMoeda
						nKgSaca		:= NOTAS->FATORSACA
						nValDia		:= Round(nValMoeda / nKgSaca,nDec)
	
						nValQB  :=  nValDia * nIndQM  // Valor (quebra) do dia por kilo
						AAdd(aVetValQb,{dDataRef,NOTAS->DOC,Round(nValQB*nSaldo,nDec),"N",Round(nIndQM*nSaldo,nDec)})  // 01-Data,02-Nota,03-Valor,04-Impresso,05-Qrd.Quebra
					EndIf
				ENDIF   

				IF DbSeek(xFilial("LBT")+NOTAS->DOC+DTOS(dDataRef))
					// Nesta data pode ter entrada e saida na mesma data ou varias saidas em uma data
					// entใo foi implementada rotina abaixo
					While !Eof() .and. xFilial("LBT")==LBT->LBT_FILIAL .AND. NOTAS->DOC==LBT->LBT_NUMNOTA .AND.;
						dDataRef==LBT->LBT_DATA
						nSaldo -= LBT->LBT_QTDSAI
						DbSkip()
					END
				ENDIF

				// Verifica se existe movimento para esta data, para atualizar saldo
				IF nSaldo==0 // A NOTA SAIU, NAO DEVE SER MAIS COBRADO QUEBRA
					EXIT
				ENDIF
				dDataRef++ // incrementa nova data
			END
		ENDIF
	ENDIF

	// Restaura a area do arquivo Notas	
	RestArea(aAreaNotas)
	DbSkip()
END

If !lCalcQB
	aVetValQb := {}
Else
	// Ordena por data
	Asort(aVetValQb,,,{ |a,b| a[1] < b[1] })
EndIf

// Fecha a area utilizada pelo TopConnect
DbSelectArea("NOTAS")
DbCloseArea()

// Restaura a area original
RestArea(aAreaAtu)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCalcQbDia บAutor  ณ Choite             บ Data ณ  05/03/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Retorna valor de que quebra do dia                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function CalcQbDia(pData,aVetValQb)

LOCAL nRet := 0
LOCAL nPos := 0
LOCAL aVetNotas := {} // criado para nao considerar notas que entraram e s

nPos := Ascan(aVetValQb, {|aVal| aVal[1] == pData })
IF nPos >0
	// Totaliza os valores de quebra de cada nota para a data recebida como parametro
	While aVetValQb[nPos,1] == pData
		IF aVetValQb[nPos,4] == "N"
			nRet += aVetValQb[nPos,3]
			aVetValQb[nPos,4] := "S" // MARCA QUE JA FOI IMPRESSO
		ENDIF
		nPos++
		IF nPos>len(aVetValQb)
			EXIT
		ENDIF
	END
ENDIF

RETURN(nRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MesmaDataบAutor  ณ Choite             บ Data ณ  17/04/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a quantidade de dias                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ nao considerar quebra p/ nf c/ entrada e saida no mesmo diaบฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION MesmaData(pDoc,pCliFor,pLoja,pProduto)
LOCAL aArea := GetArea()
LOCAL cSql1
LOCAL lRet := .F.

cSql1 := "SELECT SB6.B6_DOC"
cSql1 += " FROM "
cSql1 += RetSqlName("SB6") + " SB6"
cSql1 += " WHERE"
cSql1 += " SB6.B6_FILIAL = '" + XFILIAL("SB6") + "' AND"
cSql1 += " SB6.D_E_L_E_T_ <> '*' AND "
cSql1 += " SB6.B6_SALDO=0"
cSql1 += " AND SB6.B6_EMISSAO=SB6.B6_UENT "
cSql1 += " AND SB6.B6_DOC = '" + pDoc + "' "
cSql1 += " AND SB6.B6_CLIFOR = '" + pCliFor + "' "
cSql1 += " AND SB6.B6_LOJA = '" + pLoja + "' "
cSql1 += " AND SB6.B6_PRODUTO = '" + pProduto + "'"
TCQUERY cSql1 ALIAS TMP NEW
DbSelectArea("TMP")
DbGoTop()
if !eof()
	lRet := .T.
endif
DbCloseArea()

RestArea(aArea)

return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpQuebra บAutor  ณ Choite             บ Data ณ  17/04/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Imprime Relatorio de Armazenagem                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CACMIR01 - Template Graos 								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ImpQuebra()

Local _j	:= 0
Local k		:= 0

aVetValQb	:= {}
// Cria Vetor com valor de quebra para cada dia
T_CalcValQB(MV_PAR03,MV_PAR04,MV_PAR01,MV_PAR02)

// Select para buscar as baixas no Contas a receber de secagem e armazenagem
// Jeane - 24/06/02
cQuery := "SELECT E5_DATA, E5_PREFIXO, E5_NUMERO, E5_VALOR-E5_VLJUROS AS VALOR, E5_TIPODOC, E5_VLJUROS "
cQuery += "FROM " + RetSqlName("SE5") + " "
cQuery += "WHERE E5_TIPO='REC' AND E5_SITUACA <> 'C' AND "
cQuery += "E5_PREFIXO='20' AND "
cQuery += "E5_DATA BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02)  + "' AND "
cQuery += "E5_CLIFOR = '"+MV_PAR03+"' AND E5_LOJA = '"+MV_PAR04+"' AND "
cQuery += "D_E_L_E_T_ <> '*' AND "
cQuery += "E5_FILIAL = '" + XFILIAL("SE5") + "' "
cQuery += "ORDER BY E5_DATA,E5_PREFIXO,E5_NUMERO,E5_SEQ "
cQuery := ChangeQuery(cQuery)
TCQUERY cQuery ALIAS QSE5 NEW

QSE5->(dbGoTop())
_nJuros:=0
_nValor:=0
While ! QSE5->(eof())
	// Ultimo item indica se jแ foi impresso : "P" - impresso
	// Se for Estorno diminui valor do juro
	If QSE5->E5_TIPODOC == 'ES'
		_nValor:=QSE5->VALOR - _nJuros
	else
		_nValor:=QSE5->VALOR
	Endif
	aadd(_aSE5,{QSE5->E5_DATA,QSE5->E5_PREFIXO,_nValor,QSE5->E5_TIPODOC," ",QSE5->E5_NUMERO})
	_nJuros:=QSE5->E5_VLJUROS
	QSE5->(dbskip())
End
QSE5->(dbCloseArea())
DBSELECTAREA("RQRY")
cProp := MV_PAR03 ; nRepete := 1  ; ProcRegua(nCodFim)
nStLBT_REAL := nStLBT_SAI := nStLBT_VALOR := nSldQtd := nStSec := nStVlArm := 0
nStRecArm:=nStDiaArm:=nStRecSec:=nStDiaSec:=0
nAcuQuebra := 0
nValQuebra := 0
dDiaaDia := MV_PAR01  ;  lJaFez := .F.

cNomeProd := Posicione("SA2",1,xFilial("SA2")+MV_PAR03+MV_PAR04,"A2_NOME")
cEnd       := Posicione("SA2",1,xFilial("SA2")+MV_PAR03+MV_PAR04,"A2_END")

IncProc("Produtor " + SUBSTRING(cNomeProd,1,30) +" Dia " + dtos(dDiaaDia))

cabec1 := "Produtor...: " + SUBSTRING(ALLTRIM(cNomeProd),1,30)
cabec2 := "Propriedade: " + SUBSTRING(ALLTRIM(cEnd),1,35)+"           "+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)

Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
nLin := 9

@ nLin,00 PSAY " Data     Nf Ent     Entradas  Nf Saida        Saidas      Titulo          Saldo   Armazenagem  Receb.Armaz   Acum.Armaz     Secagem   Receb.Sec   Acum.Secagem   Status          Quebra   Receb.Qbr    Acum.Qbr"
nLin++
@ nLin,00 PSAY REPLICATE("-",220)
nLin++

dDatax := MV_PAR01
WHILE dDataX<=mv_par02
	
	
	If lAbortPrint
		@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	@ nLin,000 PSAY dDatax
	@ nLin,008 PSAY "|"
	@ nLin,017 PSAY "|"
	@ nLin,030 PSAY "|"
	@ nLin,041 PSAY "|"
	@ nLin,054 PSAY "|"
	@ nLin,068 PSAY "|"
	@ nLin,081 PSAY "|"
	@ nLin,094 PSAY "|"
	@ nLin,107 PSAY "|"
	@ nLin,120 PSAY "|"
	@ nLin,133 PSAY "|"
	@ nLin,144 PSAY "|"
	@ nLin,161 PSAY "|"
	@ nLin,169 PSAY "|"
	
	nValQBDia := T_CalcQbDia(dDatax,aVetValQb)
	nAcuQuebra += nValQBDia
	nValQuebra += nValQBDia
	@ nLin,175 PSAY TRANSFORM(nValQBDia,"@E 99,999.99")
	@ nLin,185 PSAY "|"
	@ nLin,197 PSAY "|"
	@ nLin,199 PSAY TRANSFORM(nAcuQuebra,"@E 99,999.99")
	
	nQBTotProd += nValQBDia
	nValTotProd+= nValQBDia
	nQbTotMov  += nValQBDia
	nValTotMov += nValQBDia
	nLin++
	
	nRecTit := 0
	For _j := 1 to len(_aSE5)
		if _aSE5[_j,1] == dtos(dDatax) .and. ;
			_aSE5[_j,5] <> "P"
			
			@ nLin,000 PSAY dDatax
			@ nLin,008 PSAY "|"
			@ nLin,017 PSAY "|"
			@ nLin,030 PSAY "|"
			@ nLin,041 PSAY "|"
			@ nLin,054 PSAY "|"
			@ nLin,056 PSAY _aSE5[_J,2]+"-"+_aSE5[_J,6]
			@ nLin,068 PSAY "|"
			@ nLin,081 PSAY "|"
			@ nLin,094 PSAY "|"
			IF alltrim(_aSE5[_J,2]) ==  '20'  // quebra
				IF alltrim(_aSE5[_J,4])=='ES'
					nAcuQuebra += _aSE5[_J,3]    // atualiza acumulado
					nQBTotProd += _aSE5[_J,3]
					nQbTotMov  += _aSE5[_J,3]
					nRecQuebra  -= _aSE5[_J,3]    // totaliza recebimentos
					nRecTotProd -= _aSE5[_J,3]   // totaliza recebimentos por produtos
					nRecTotMov  -= _aSE5[_J,3]    // totaliza recebimentos por movimentacao
				ELSE
					nAcuQuebra -= _aSE5[_J,3]    // atualiza acumulado
					nQBTotProd -= _aSE5[_J,3]
					nQbTotMov  -= _aSE5[_J,3]
					nRecQuebra  += _aSE5[_J,3]    // totaliza recebimentos
					nRecTotProd += _aSE5[_J,3]   // totaliza recebimentos por produtos
					nRecTotMov  += _aSE5[_J,3]    // totaliza recebimentos por movimentacao
				Endif
				@ nLin,107 PSAY "|"
				@ nLin,120 PSAY "|"
				@ nLin,133 PSAY "|"
				@ nLin,144 PSAY "|"
				@ nLin,161 PSAY "|"
				@ nLin,185 PSAY "|"
				@ nLin,187 PSAY TRANSFORM(_aSE5[_J,3],"@E 99,999.99")
				@ nLin,197 PSAY "|"
				@ nLin,199 PSAY TRANSFORM(nAcuQuebra,"@E 99,999.99")
				
			ENDIF
			nLin++
			_aSE5[_J,5] := "P"
		endif
	Next
	
	dDatax++
EndDo

@ nLin,000 PSAY REPLICATE("-",220)  ; nLin++
@ nLin,000 PSAY "SubTotal"
@ nLin,008 PSAY "|"
@ nLin,017 PSAY "|"
@ nLin,018 PSAY TRANSFORM(nStLBT_REAL,"@E 999,999,999")
@ nLin,030 PSAY "|"
@ nLin,041 PSAY "|"
@ nLin,042 PSAY TRANSFORM(nStLBT_SAI,"@E 999,999,999")
@ nLin,054 PSAY "|"
@ nLin,068 PSAY "|"
@ nLin,069 PSAY TRANSFORM(nSldQtd      ,"@E 999,999,999")
@ nLin,081 PSAY "|"
@ nLin,082 PSAY TRANSFORM(nStDiaArm    ,"@E 9,999,999.99")
@ nLin,094 PSAY "|"
@ nLin,095 PSAY TRANSFORM(nStRecArm    ,"@E 9,999,999.99")
@ nLin,107 PSAY "|"
@ nLin,108 PSAY TRANSFORM(nStDiaArm-nStRecArm,"@E 9,999,999.99")
@ nLin,120 PSAY "|"
@ nLin,121 PSAY TRANSFORM(nStDiaSec    ,"@E 9,999,999.99")
@ nLin,133 PSAY "|"
@ nLin,134 PSAY TRANSFORM(nStRecSec    ,"@E 999,999.99")
@ nLin,144 PSAY "|"
@ nLin,145 PSAY TRANSFORM(nStDiaSec-nStRecSec,"@E 9,999,999.99")
@ nLin,161 PSAY "|"
@ nLin,175 PSAY TRANSFORM(nValQuebra,"@E 99,999.99")
@ nLin,185 PSAY "|"
@ nLin,187 PSAY TRANSFORM(nRecQuebra,"@E 99,999.99")
@ nLin,197 PSAY "|"
@ nLin,199 PSAY TRANSFORM(nAcuQuebra,"@E 99,999.99")
nLin++

if nLin > 60
	cabec1 := "Total Produtor: " + SUBSTRING(ALLTRIM(cProdutor),1,35)+"       "+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)
	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	nLin := 9
	@ nLin,00 PSAY " Data     Nf Ent     Entradas  Nf Saida        Saidas       Titulo         Saldo   Armazenagem  Receb.Armaz   Acum.Armaz     Secagem   Receb.Sec   Acum.Secagem   Status"
	nLin++   ;     @ nLin,00 PSAY REPLICATE("-",220)  ;    nLin++
else
	nLin++ ; nLin++
	@ nLin,00 PSAY "Total Produtor: " + ALLTRIM(cProdutor)
	nLin++
	@ nLin,00 PSAY "                     Entradas                  Saidas         Valor        Saldo   Armazenagem  Receb.Armaz   Acum.Armaz     Secagem   Receb.Sec   Acum.Secagem                   Quebra   Receb.Qbr    Acum.Qbr"
	nLin++
	@ nLin,00 PSAY REPLICATE("-",220)
	nLin++
endif

@ nLin,008 PSAY "|"
@ nLin,017 PSAY "|"
@ nLin,030 PSAY "|"
@ nLin,041 PSAY "|"
@ nLin,054 PSAY "|"
@ nLin,068 PSAY "|"
@ nLin,081 PSAY "|"
@ nLin,094 PSAY "|"
@ nLin,107 PSAY "|"
@ nLin,120 PSAY "|"
@ nLin,133 PSAY "|"
@ nLin,144 PSAY "|"
@ nLin,161 PSAY "|"
@ nLin,175 PSAY TRANSFORM(nValTotProd,"@E 99,999.99")
@ nLin,185 PSAY "|"
@ nLin,187 PSAY TRANSFORM(nRecTotProd,"@E 99,999.99")
@ nLin,197 PSAY "|"
@ nLin,199 PSAY TRANSFORM(nQBTotProd,"@E 99,999.99")

nlin++

cabec1:= "Total da Movimenta็ใo no Perํodo de "+DTOC(MV_PAR01)+" ate "+DTOC(MV_PAR02)
Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
nLin  := 9
@ nLin,00 PSAY "                     Entradas                  Saidas        Titulo        Saldo   Armazenagem  Receb.Armaz   Acum.Armaz     Secagem   Receb.Sec   Acum.Secagem                   Quebra   Receb.Qbr    Acum.Qbr"
nLin++   ;     @ nLin,00 PSAY REPLICATE("-",220)  ;    nLin++

@ nLin,175 PSAY TRANSFORM(nValTotMov,"@E 99,999.99")
@ nLin,184 PSAY TRANSFORM(nRecTotMov,"@E 9,999,999.99")
@ nLin,196 PSAY TRANSFORM(nQBTotMov,"@E 9,999,999.99")


// detalhamento da quebra tecnica
nLin+=4
@ nLin,000 PSAY "DETALHAMENTO DAS QUEBRAS"
nLin++
//               0123456789012345678901234567890123456789012345678901234567890123456789
@ nLin,000 PSAY "NF       DE         ATE         DIAS         VALOR     QUANTIDADE"
nLin++
@ nLin,00 PSAY REPLICATE("-",65)
nLin++

IF len(aVetValQb)>0
	// Ordena por nota+data
	Asort(aVetValQb,,,{ |a,b| a[2]+dtos(a[1]) < b[2]+dtos(b[1]) })
	//aVetValQb  01-DATA,02-NOTA,03-VALOR,04-IMPRESSO (S/N),05-QTD.QUEBRA
	dDataDe := aVetValQb[1,1]
	cNota := aVetValQb[1,2]
	nDias := 0 // qtde de dias da nota
	nValor:= 0 // valor de quebra da nota
	nQtdQB:= 0 // Total de quebra da nota
	nTotDias := 0 // qtde de dias da nota
	nTotValor:= 0 // valor de quebra da nota
	nTotQtdQB:= 0 // Total de quebra da nota
	FOR k:= 1 to len(aVetValQb)
		
		nDias++
		nValor += aVetValQb[k,3]
		nQtdQB += aVetValQb[k,5]
		nTotDias++
		nTotValor += aVetValQb[k,3]
		nTotQtdQB += aVetValQb[k,5]
		
		IF len(aVetValQb)==K
			@ nLin,000 PSAY cNota
			@ nLin,009 PSAY dDataDe
			@ nLin,023 PSAY aVetValQb[K,1]
			@ nLin,031 PSAY nDias picture "99999"
			@ nLin,038 PSAY nValor picture "@E 9,999,999.99"
			@ nLin,055 PSAY nQtdQB picture "9999999.99"
			nLin++
		ELSE
			IF cNota#aVetValQb[k+1,2]
				@ nLin,000 PSAY cNota
				@ nLin,009 PSAY dDataDe
				@ nLin,023 PSAY aVetValQb[K,1]
				@ nLin,031 PSAY nDias picture "99999"
				@ nLin,038 PSAY nValor picture "@E 9,999,999.99"
				@ nLin,055 PSAY nQtdQB picture "9999999.99"
				nLin++
				dDataDe := aVetValQb[k+1,1]
				cNota := aVetValQb[K+1,2]
				nDias := 0
				nValor:=0
				nQtdQB:=0
			ENDIF
		ENDIF
		
		
	NEXT
	@ nLin,00 PSAY REPLICATE("-",65)
	nLin++
	@ nLin,031 PSAY nTotDias  picture "99999"
	@ nLin,038 PSAY nTotValor picture "@E 9,999,999.99"
	@ nLin,055 PSAY nTotQtdQB picture "9999999.99"
ENDIF

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCaKgSaca  บAutor  ณ Ricardo Berti      บ Data ณ 21/08/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณRetorna o peso da saca utilizado na Safra                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณFator de conversao da 2a.UM (= peso da saca para o produto) บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ COL_GRA                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CaKgSaca(cTGrao)

Local aAreaSB1	:= {}
Local nFatorConv:= 0
DEFAULT cTGrao := ''

If !Empty(cTGrao)
	aAreaSB1 := SB1->(GetArea())
	SB1->(DbSelectArea("SB1"))
	SB1->(dbSetOrder(4))
	SB1->(MsSeek(xFilial("SB1")+cTGrao))
	nFatorConv := SB1->B1_CONV
	RestArea(aAreaSB1)
EndIf

Return (nFatorConv)
