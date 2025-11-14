#INCLUDE "GAVLOAD.ch"
#include "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGAVLOAD   บAutor  ณAlexandre B. Silva  บ Data ณ 11/04/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de inicializa็ใo do m๓dulo SIGAGAV                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGAV                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GAVLOAD

#IFNDEF TOP
	
	Final(STR0032) // "Este m๓dulo exige ambiente Top Connect."
	
#ENDIF

CriaFSK()
CriaFTO()
CriaFTX()

AjustaSx3()
//AjustaSX7()
AjustaSx1()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaFSK   บAutor  ณAlexandre B. Silva  บ Data ณ 11/04/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de cria็ใo da tabela de retifica็๕es de apontamentosบฑฑ
ฑฑบ          ณ (FSK)                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGAV                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaFSK

Local aFSK     := {}
Local nI       := 0
Local aAreaAtu := GetArea()
Local aAreaFSK := {}

// Cria็ใo da tabela de retifica็๕es

AAdd(aFSK,{"001",STR0001,"2"}) //"RET.COND.FIN. APONTAMENTOS REAIS"
AAdd(aFSK,{"002",STR0002,"2"}) //"RET.COND.FIN. MAXIMO DE HORAS OU VALOR"
AAdd(aFSK,{"003",STR0003,"2"}) //"RET.COND.FIN. LIMITE DE HORAS OU VALOR"
AAdd(aFSK,{"004",STR0004,"2"}) //"RET.COND.FIN. NAO FATURADO"
AAdd(aFSK,{"005",STR0005,"2"}) //"RET.COND.FIN. FECHADO POR VALOR"
AAdd(aFSK,{"006",STR0006,"2"}) //"RET.COND.FIN. VALOR FIXO POR PERIODO"
AAdd(aFSK,{"007",STR0007,"2"}) //"RET.COND.FIN. TABELA ESTAT. HORAS/VALOR"
AAdd(aFSK,{"008",STR0008,"2"}) //"RET.COND.FIN. TABELA PROGR. HORAS/VALOR"
AAdd(aFSK,{"009",STR0009,"2"}) //"RET.COND.FIN. TABELA ESTAT. DE ASSUNTOS"
AAdd(aFSK,{"010",STR0010,"2"}) //"RET.COND.FIN. TABELA PROGR. DE ASSUNTOS"
AAdd(aFSK,{"011",STR0011,"2"}) //"RET.COND.FIN. EXITO NA CONCLUSAO"
AAdd(aFSK,{"012",STR0012,"2"}) //"RET.COND.FIN. POR ATO OCORRIDO"
AAdd(aFSK,{"013",STR0013,"2"}) //"ERRO DE IMPORTAวรO"
AAdd(aFSK,{"014",STR0014,"2"}) //"APONTAMENTO RATEADO"
AAdd(aFSK,{"015",STR0015,"2"}) //"RETIFICADO POR DESCONTO CONTRATUAL"
AAdd(aFSK,{"016",STR0016,"3"}) //"APONTAMENTO ADIADO"

dbSelectArea("FSK")
aAreaFSK := GetArea()
dbSetOrder(1)
For nI := 1 To Len(aFSK)
	If !dbSeek(xFilial("FSK")+aFSK[nI][01])
		RecLock("FSK",.T.)
		FSK_FILIAL := xFilial("FSK")
		FSK_CODIGO := aFSK[nI][01]
		FSK_DESCRI := aFSK[nI][02]
		FSK_FATUR  := aFSK[nI][03]
		MsUnLock()
	EndIf
Next nI
// Restaura area do arquivo FSK
RestArea(aAreaFSK)

// Restaura area original
RestArea(aAreaAtu)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaFTO   บAutor  ณAlexandre B. Silva  บ Data ณ 11/04/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de cria็ใo da tabela de tipos de documentos         บฑฑ
ฑฑบ          ณ de despesa (FTO)                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGAV                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CriaFTO

Local aFTO     := {}
Local nI       := 0
Local aAreaAtu := GetArea()
Local aAreaFTO := {}

// Cria็ใo da tabela de tipos de documentos de despesa

AAdd(aFTO,{"1",STR0017}) //"REQUISIวรO"
AAdd(aFTO,{"2",STR0018}) //"VOUCHER"
AAdd(aFTO,{"3",STR0019}) //"DOCUMENTO FISCAL"

dbSelectArea("FTO")
aAreaFTO := GetArea()
dbSetOrder(1)
For nI := 1 To Len(aFTO)
	If !dbSeek(xFilial("FTO")+aFTO[nI][01])
		RecLock("FTO",.T.)
		FTO_FILIAL := xFilial("FTO")
		FTO_CODIGO := aFTO[nI][01]
		FTO_DESCRI := aFTO[nI][02]
		MsUnLock()
	EndIf
Next nI
// Restaura area do arquivo FTO
RestArea(aAreaFTO)

// Restaura area original
RestArea(aAreaAtu)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaFTX   บAutor  ณAlexandre B. Silva  บ Data ณ 11/04/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de cria็ใo da tabela de tipos de condi็๕es          บฑฑ
ฑฑบ          ณ financeiras(FTX)                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SIGAGAV                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function CriaFTX
Local aFTX     := {}
Local nI       := 0
Local aAreaAtu := GetArea()
Local aAreaFTX := {}

AAdd(aFTX,{"01",STR0020,"2","1"}) //"APONTAMENTOS REAIS"
AAdd(aFTX,{"02",STR0021,"2","2"}) //"MAXIMO DE HORAS OU VALOR"
AAdd(aFTX,{"03",STR0022,"1","2"}) //"LIMITE DE HORAS OU VALOR"
AAdd(aFTX,{"04",STR0023,"2","1"}) //"NAO FATURADO"
AAdd(aFTX,{"05",STR0024,"2","2"}) //"FECHADO POR VALOR"
AAdd(aFTX,{"06",STR0025,"2","2"}) //"VALOR FIXO POR PERIODO"
AAdd(aFTX,{"07",STR0026,"1","2"}) //"TABELA ESTATICA DE HORAS/VALOR"
AAdd(aFTX,{"08",STR0027,"1","2"}) //"TABELA PROGR. DE HORAS/VALOR"
AAdd(aFTX,{"09",STR0028,"2","2"}) //"TABELA ESTATICA DE ASSUNTOS"
AAdd(aFTX,{"10",STR0029,"2","2"}) //"TABELA PROGRESSIVA DE ASSUNTOS"
AAdd(aFTX,{"11",STR0030,"2","1"}) //"EXITO NA CONCLUSAO"
AAdd(aFTX,{"12",STR0031,"2","1"}) //"POR ATO OCORRIDO"

dbSelectArea("FTX")
aAreaFTX := GetArea()
dbSetOrder(1)
For nI := 1 To Len(aFTX)
	If !dbSeek(xFilial("FTX")+aFTX[nI,01])
		RecLock("FTX",.T.)
		FTX_FILIAL := xFilial("FTX")
		FTX_CODIGO := aFTX[nI,01]
		FTX_DESCRI := aFTX[nI,02]
		FTX_CALCDE := aFTX[nI,03]
		FTX_CONTAT := aFTX[nI,04]
		MsUnLock()
	EndIf
Next nI
// Restaura area do arquivo FTX
RestArea(aAreaFTX)

// Restaura area original
RestArea(aAreaAtu)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณAjustaSX3  ณAutor  ณ Adriano da Silva     ณ Data ณ 14/09/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณAjusta SX3                                                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function AjustaSx3()

Local aArea		:= GetArea()
Local aAreaSX3	:= SX3->(GetArea())

dbSelectArea("SX3")
dbSetOrder(2)

If dbSeek("FSR_TPAPON") 
	If Empty(SX3->X3_RELACAO)
		RecLock("SX3",.F.)
		X3_RELACAO := "'3'"
		MsUnlock()
	Endif
Endif

If dbSeek("FTE_CODFOR")
	If AllTrim(SX3->X3_F3) == "FTGFTE"
		RecLock("SX3",.F.)
		X3_F3 := "SA2"
		MsUnlock()
	Endif
Endif

If dbSeek("FT8_TIPDOC")
	If AllTrim(SX3->X3_F3) == "FTO"
		RecLock("SX3",.F.)
		X3_F3 := ""
		MsUnlock()
	Endif
Endif
/* Os campos comentados da Tabela FTT e FST sao especificos do cliente.
If dbSeek("FTT_CODENT")
	RecLock("SX3",.F.)
		X3_USADO   := "€€€€€€€€€€€€€€€"
		X3_BROWSE  := "N"
		X3_VISUAL  := "A"
		X3_OBRIGAT := " "
	MsUnlock()
Endif

If dbSeek("FTT_CONTRA")
	RecLock("SX3",.F.)
		X3_USADO   := "€€€€€€€€€€€€€€€"
		X3_BROWSE  := "N"
		X3_VISUAL  := "A"
		X3_OBRIGAT := " "
	MsUnlock()
Endif

If dbSeek("FTT_TIPENT")
	RecLock("SX3",.F.)
		X3_USADO   := "€€€€€€€€€€€€€€€"
		X3_BROWSE  := "N"
		X3_VISUAL  := "A"
		X3_OBRIGAT := " "
	MsUnlock()
Endif

If dbSeek("FTT_DESCRI")
	RecLock("SX3",.F.)
		X3_USADO   := "€€€€€€€€€€€€€€"
		X3_PROPRI  := "S"
		X3_BROWSE  := "S"
		X3_VISUAL  := "A"
		X3_OBRIGAT := "€"
	MsUnlock()
Endif

If dbSeek("FST_TIPENT")
	RecLock("SX3",.F.)
		X3_USADO   := "€€€€€€€€€€€€€€€"
		X3_BROWSE  := "N"
		X3_VISUAL  := "A"
		X3_OBRIGAT := " "
	MsUnlock()
Endif

If dbSeek("FST_CODENT")
	RecLock("SX3",.F.)
		X3_USADO   := "€€€€€€€€€€€€€€€"
		X3_BROWSE  := "N"
		X3_VISUAL  := "A"
		X3_OBRIGAT := " "
	MsUnlock()
Endif

If dbSeek("FST_DESTIN")
	RecLock("SX3",.F.)
		X3_USADO   := "€€€€€€€€€€€€€€€"
		X3_BROWSE  := "N"
		X3_VISUAL  := "A"
		X3_OBRIGAT := " "
	MsUnlock()
Endif

If dbSeek("FST_CODDES")
	RecLock("SX3",.F.)
		X3_USADO   := "€€€€€€€€€€€€€€€"
		X3_BROWSE  := "N"
		X3_VISUAL  := "A"
		X3_OBRIGAT := " "
	MsUnlock()
Endif

If dbSeek("FST_NOMDES")
	RecLock("SX3",.F.)
		X3_USADO   := "€€€€€€€€€€€€€€€"
		X3_BROWSE  := "N"
		X3_VISUAL  := "A"
		X3_OBRIGAT := " "
	MsUnlock()
Endif

If dbSeek("FST_TIMEK")
	RecLock("SX3",.F.)
		X3_USADO   := "€€€€€€€€€€€€€€€"
		X3_BROWSE  := "N"
		X3_VISUAL  := "A"
		X3_OBRIGAT := " "
	MsUnlock()
Endif

If dbSeek("FST_NOMTMK")
	RecLock("SX3",.F.)
		X3_USADO   := "€€€€€€€€€€€€€€€"
		X3_BROWSE  := "N"
		X3_VISUAL  := "A"
		X3_OBRIGAT := " "
	MsUnlock()
Endif
*/
If dbSeek("FSF_CLASSE")
	RecLock("SX3",.F.)
		X3_CBOX := "1=Interno;2=Externo;3=Ambos"
	MsUnlock()
Endif

If dbSeek("FSZ_MOEDA")
	If Empty(SX3->X3_CBOX)
		RecLock("SX3",.F.)
			X3_CBOX   := "1=Real;2=Dolar;3=Ufir;4=Euro;5=Iene"
		MsUnlock()
	EndIf
Endif

If dbSeek("FSW_CODDES")
	If AllTrim(SX3->X3_F3) == "GVUSU1"
		RecLock("SX3",.F.)
		X3_F3 := "USR"
		MsUnlock()
	Endif
Endif
/* Atualizar os fontes GAVM002 e GAVM004 conforme versao 8.11
If dbSeek("FTJ_DATA")
	If Alltrim(SX3->X3_VLDUSER) == "GAVDesab()"
		RecLock("SX3",.F.)
		X3_VLDUSER 	:= ""
		X3_VALID	:= "GavDatMin(M->FTJ_DATA) .And. GAVDesab()"
		X3_WHEN 	:= "INCLUI"
		MsUnlock()
	Endif
Endif

If dbSeek("FSR_DATA")
	If Alltrim(SX3->X3_VLDUSER) == "GAVEvData()" 
		RecLock("SX3",.F.)
		X3_VLDUSER	:= ""
		X3_VALID 	:= "M->FSR_DATA <= dDataBase .and. GavDatMin(M->FSR_DATA) .And. GAVEvData()"
		X3_WHEN 	:= "INCLUI"
		MsUnlock()
	Endif
Endif
*/
If dbSeek("FSB_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FSC_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FSI_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FSL_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FSN_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FSP_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FSR_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FSU_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FT1_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FT3_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FTH_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FTN_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FTR_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FTS_CODCLI")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FTJ_FORNEC")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FT5_CDCLIO")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FS5_CDCLID")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

If dbSeek("FTE_CODFOR")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif
       
If dbSeek("FTG_CODFOR")
	If Empty(SX3->X3_GRPSXG)
		RecLock("SX3",.F.)
		X3_GRPSXG 	:= "001"
		X3_RESERV 	:= "€"
		MsUnlock()
	Endif
Endif

RestArea(aAreaSX3)
RestArea(aArea)

Return Nil

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณAjustaSX7 ณ Autor ณ Adriano da Silva      ณ Data ณ 28/08/08 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Ajusta o campo FSI_ASSUNT (SIGAGAV)             	          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
/*
Static Function AjustaSX7()

Local aArea	 := GetArea()
Local cCampo := "FSI_ASSUNT"
Local cSeq	 := "004"

DbSelectArea("SX7")
DbSetOrder(1)
If DbSeek(cCampo+cSeq)

	If AllTrim(SX7->X7_CHAVE) == 'XFILIAL("FSC")+M->FSI_CONTRA'
		RecLock("SX7", .F. )
		SX7->X7_CHAVE := AllTrim('XFILIAL("FSC")+FSI->FSI_CONTRA')
		MsUnLock()
	EndIf

EndiF

RestArea( aArea )

Return Nil
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณAjustaSXB  ณAutor  ณ Adriano da Silva     ณ Data ณ 11/09/07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณAjusta SX1                                                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function AjustaSx1()

Local aArea	:= GetArea()

dbSelectArea("SX1")
dbSetOrder(1)

If DbSeek("GVR00212")
	RecLock("SX1",.F.)
	dbDelete()
	MsUnlock()
Endif

RestArea(aArea)

Return Nil