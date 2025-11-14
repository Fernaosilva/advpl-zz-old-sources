#INCLUDE "UPDSGACH.ch"
#include "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UPDSGA05  ³ Autor ³Roger Rodrigues        ³ Data ³21/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Criacao dos campos das rotinas de FMR                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGASGA											          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDSGA05()

	Local cModulo := "SGA"
	Local bPrepar := {|| fSGA05INI() }
	Local bFinish := {|| fSGA05FIM() }
	Local nVersao := 01
	Private aSX3Log21 := {}
	
	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fSGA05INI ³ Autor ³Roger Rodrigues        ³ Data ³21/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as mudancas a serem feitas nos dicionarios          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDSGA05   												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fSGA05INI()
Local nTamTAZ := If((TAMSX3("TAZ_LIMMIN")[1]) < 1,9,(TAMSX3("TAZ_LIMMIN")[1]))
Local nDecTAZ := If((TAMSX3("TAZ_LIMMIN")[2]) < 1,2,(TAMSX3("TAZ_LIMMIN")[2]))
Local nTamQTD := If((TAMSX3("TB0_QTDE")[1]) < 1,9,(TAMSX3("TB0_QTDE")[1]))
Local nDecQTD := If((TAMSX3("TB0_QTDE")[2]) < 1,2,(TAMSX3("TB0_QTDE")[2]))
Local nTamTB0 := If((TAMSX3("TB0_CODOCO")[1]) < 1,6,(TAMSX3("TB0_CODOCO")[1]))
Local nTamTB6 := If((TAMSX3("TB6_CODTIP")[1]) < 1,6,(TAMSX3("TB6_CODTIP")[1]))
Local nTamSB1 := If((TAMSX3("B1_COD")[1]) < 1,15,(TAMSX3("B1_COD")[1]))
Local nTamQAA := If((TAMSX3("QAA_MAT")[1]) < 1,10,(TAMSX3("QAA_MAT")[1]))
Local nTamQI2 := If((TAMSX3("QI2_FNC")[1]) < 1,10,(TAMSX3("QI2_FNC")[1]))
Local nTamSA4 := If((TAMSX3("A4_COD")[1]) < 1,6,(TAMSX3("A4_COD")[1]))
Local nTamTA0 := If((TAMSX3("TA0_CODLEG")[1]) < 1,12,(TAMSX3("TA0_CODLEG")[1]))
Local nTamDA3 := If((TAMSX3("DA3_COD")[1]) < 1,8,(TAMSX3("DA3_COD")[1]))
Local nTamEmp := If(FindFunction("FWGrpCompany"),Len(FWGrpCompany()),Len(SM0->M0_CODIGO))
Local nTamFil := If(FindFunction("FWSizeFilial"),FWSizeFilial(),Len(SB1->B1_FILIAL))
Local cModoSA4:= "C"
Local cModoDA3:= "E"
Local cModoTaf:= "E"
Local cModoTB6:= "C"

	//Cria campos de codigo
	aSX3Log21 := {}
	aSX2 := {}
	aSX3 := {}
	fCriaCodigo()
	
	aSX2 := {}
	aSIX := {}
	aSX3 := {}
	aSX6 := {}
	aSX7 := {}
	aSX9 := {}
	aSXB := {}
	aSx3Alter := {}
	dbSelectArea("SX2")
	dbSetOrder(1)
	If dbSeek("SA4")
		cModoSA4 := SX2->X2_MODO
	Endif
	If dbSeek("DA3")
		cModoDA3 := SX2->X2_MODO
	Endif
	If dbSeek("TAF")
		cModoTAF := SX2->X2_MODO
	Endif
	If dbSeek("TB6")
		cModoTB6 := SX2->X2_MODO
	Endif
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX2,{"DA3"})
	aAdd(aSX2,{"DUT"})
	aAdd(aSX2,{"TAX"})
	aAdd(aSX2,{"TB0"})
	aAdd(aSX2,{"TB1"})
	aAdd(aSX2,{"TB5",Nil,Nil,Nil,Nil,Nil,"TB5_FILIAL+TB5_CODIGO"})
	aAdd(aSX2,{"TB6"})
	aAdd(aSX2,{"TBA"})
	aAdd(aSX2,{"TC4",Nil,Nil,Nil,Nil,Nil,"TC4_FILIAL+TC4_CODIGO+TC4_CODPRO"})
	aAdd(aSX2,{"TCP"})
	aAdd(aSX2,{"TB7",Nil,Nil,Nil,Nil,Nil,"TB7_FILIAL+TB7_CODRES+TB7_TIPO+TB7_CODTIP"})
	aAdd(aSX2,{"TBW",Nil,STR0001,STR0001,STR0001,cModoTB6,"TBW_FILIAL+TBW_CODTIP+TBW_TIPO+TBW_CODPRO"}) //"Produtos do Tipo Destinação"###"Produtos do Tipo Destinação"###"Produtos do Tipo Destinação"
	aAdd(aSX2,{"TDB",Nil,STR0002,STR0002,STR0002,cModoTAF,"TDB_FILIAL+TDB_DEPTO+TDB_CODIGO"}) //"Pontos de Coleta"###"Pontos de Coleta"###"Pontos de Coleta"
	aAdd(aSX2,{"TDC",Nil,STR0003,STR0003,STR0003,"E","TDC_FILIAL+TDC_CODFMR"}) //"Cadastro de FMRS"###"Cadastro de FMRS"###"Cadastro de FMRS"
	aAdd(aSX2,{"TDD",Nil,STR0004,STR0004,STR0004,"E","TDD_FILIAL+TDD_CODFMR+TDD_SEQUEN"}) //"Acondics. FMR"###"Acondics. FMR"###"Acondics. FMR"
	aAdd(aSX2,{"TDE",Nil,STR0005,STR0005,STR0005,"E","TDE_FILIAL+TDE_CODFMR+TDE_MAT"}) //"Responsáveis FMR"###"Responsáveis FMR"###"Responsáveis FMR"
	aAdd(aSX2,{"TDF",Nil,STR0006,STR0006,STR0006,"E","TDF_FILIAL+TDF_CODFMR+TDF_DTALT+TDF_HRALT+TDF_STATUS"}) //"Hist. Cadastro de FMRS"###"Hist. Cadastro de FMRS"###"Hist. Cadastro de FMRS"
	aAdd(aSX2,{"TDG",Nil,STR0007,STR0007,STR0007,"E","TDG_FILIAL+TDG_CODFMR+TDG_DTALT+TDG_HRALT+TDG_SEQUEN"}) //"Hist. Acondics. FMR"###"Hist. Acondics. FMR"###"Hist. Acondics. FMR"
	aAdd(aSX2,{"TDH",Nil,STR0008,STR0008,STR0008,"E","TDH_FILIAL+TDH_CODFMR+TDH_DTALT+TDH_HRALT+TDH_MAT"}) //"Hist. Responsáveis FMR"###"Hist. Responsáveis FMR"###"Hist. Responsáveis FMR"
	aAdd(aSX2,{"TDI",Nil,STR0009,STR0009,STR0009,"E","TDI_FILIAL+TDI_CODCOM"}) //"Composição de carga "###"Composição de carga "###"Composição de carga "
	aAdd(aSX2,{"TDJ",Nil,STR0010,STR0010,STR0010,"E","TDJ_FILIAL+TDJ_CODCOM+TDJ_CODOCO"}) //"Itens da Composição da Carga"###"Itens da Composição da Carga"###"Itens da Composição da Carga"
	aAdd(aSX2,{"TDK",Nil,STR0011,STR0011,STR0011,"E","TDK_FILIAL+TDK_CODCOM+TDK_CODVEI"}) //"Veículos Composição Carga"###"Veículos Composição Carga"###"Veículos Composição Carga"
	aAdd(aSX2,{"TDL",Nil,STR0012,STR0012,STR0012,cModoSA4,"TDL_FILIAL+TDL_CODTRA"}) //"Complemento Transportadora"###"Complemento Transportadora"###"Complemento Transportadora"
	aAdd(aSX2,{"TDM",Nil,STR0013,STR0013,STR0013,cModoDA3,"TDM_FILIAL+TDM_CODVEI"}) //"Veículos Transp. Resíduos"###"Veículos Transp. Resíduos"###"Veículos Transp. Resíduos"
		
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SIX º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼                                                                                                                                
	aAdd(aSix,{"TBA","2","TBA_FILIAL+TBA_CODRES+TBA_CODREC+TBA_TRANSP",STR0014,STR0014,STR0014,"S","S"}) //"Resíduo + Receptor + Cod. Transp."###"Resíduo + Receptor + Cod. Transp."###"Resíduo + Receptor + Cod. Transp."
	aAdd(aSix,{"TBA","3","TBA_FILIAL+TBA_CODRES+TBA_TRANSP+TBA_CODREC",STR0015,STR0015,STR0015,"S","S"}) //"Resíduo + Cod. Transp. + Receptor"###"Resíduo + Cod. Transp. + Receptor"###"Resíduo + Cod. Transp. + Receptor"

	aAdd(aSix,{"TB5","1","TB5_FILIAL+TB5_CODIGO",STR0016,STR0016,STR0016,"S","S"}) //"Código"###"Código"###"Código"
	aAdd(aSix,{"TB5","2","TB5_FILIAL+TB5_TPRECE+TB5_FORNEC+TB5_LOJA+TB5_CODLAM",STR0017,STR0017,STR0017,"S","S"}) //"Tp. Receptor + Receptor + Loja + Licença"###"Tp. Receptor + Receptor + Loja + Licença"###"Tp. Receptor + Receptor + Loja + Licença"
	aAdd(aSix,{"TC4","1","TC4_FILIAL+TC4_CODIGO+TC4_CODPRO",STR0018,STR0018,STR0018,"S","S"}) //"Código + Resíduo"###"Código + Resíduo"###"Código + Resíduo"
	
	aAdd(aSix,{"TCP","2","TCP_FILIAL+TCP_CODRES+TCP_CODREC",STR0019,STR0019,STR0019,"S","S"}) //"Resíduo + Receptor"###"Resíduo + Receptor"###"Resíduo + Receptor"

	aAdd(aSix,{"TB7","1","TB7_FILIAL+TB7_CODRES+TB7_TIPO+TB7_CODTIP",STR0020,STR0020,STR0020,"S","S"}) //"Resíduo + Tipo + Cód. Tipo"###"Resíduo + Tipo + Cód. Tipo"###"Resíduo + Tipo + Cód. Tipo"
	aAdd(aSix,{"TBW","1","TBW_FILIAL+TBW_CODTIP+TBW_TIPO+TBW_CODPRO",STR0021,STR0021,STR0021,"S","S"}) //"Cód. Tipo + Tipo + Produto"###"Cód. Tipo + Tipo + Produto"###"Cód. Tipo + Tipo + Produto"

	aAdd(aSix,{"TDB","1","TDB_FILIAL+TDB_DEPTO+TDB_CODIGO+TDB_DESCRI",STR0022,; //"Localização + Código + Descrição"
										STR0022,STR0022,"S","S"}) //"Localização + Código + Descrição"###"Localização + Código + Descrição"
	aAdd(aSix,{"TDB","2","TDB_FILIAL+TDB_DEPTO+TDB_DESCRI+TDB_CODIGO",STR0023,; //"Localização + Descrição + Código"
										STR0023,STR0023,"S","S"})	 //"Localização + Descrição + Código"###"Localização + Descrição + Código"

	aAdd(aSix,{"TDC","1","TDC_FILIAL+TDC_CODFMR",STR0024,STR0024,STR0024,"S","S"}) //"Cod. FMR"###"Cod. FMR"###"Cod. FMR"
	aAdd(aSix,{"TDC","2","TDC_FILIAL+TDC_DEPTO+TDC_CODPNT+TDC_CODRES+TDC_STATUS",STR0025,STR0025,STR0025,"S","S"}) //"Localização + Ponto Coleta + Resíduo + Status"###"Localização + Ponto Coleta + Resíduo + Status"###"Localização + Ponto Coleta + Resíduo + Status"
	aAdd(aSix,{"TDC","3","TDC_FILIAL+TDC_CODRES+TDC_DEPTO+TDC_STATUS",STR0026,STR0026,STR0026,"S","S"}) //"Resíduo + Localização + Status"###"Resíduo + Localização + Status"###"Resíduo + Localização + Status"
	aAdd(aSix,{"TDC","4","TDC_FILIAL+TDC_STATUS+TDC_CODRES",STR0027,STR0027,STR0027,"S","S"}) //"Status + Resíduo"###"Status + Resíduo"###"Status + Resíduo"
	aAdd(aSix,{"TDC","5","TDC_FILIAL+DTOS(TDC_DATA)+TDC_CODRES+TDC_STATUS",STR0028,STR0028,STR0028,"S","S"}) //"Data + Resíduo + Status"###"Data + Resíduo + Status"###"Data + Resíduo + Status"
	aAdd(aSix,{"TDC","6","TDC_FILIAL+TDC_CODOCO",STR0029,STR0029,STR0029,"S","S"}) //"Ocorrência"###"Ocorrência"###"Ocorrência"
	aAdd(aSix,{"TDC","7","TDC_FILIAL+TDC_FNC",STR0030,STR0030,STR0030,"S","S"}) //"Cód. FNC"###"Cód. FNC"###"Cód. FNC"

	aAdd(aSix,{"TDD","1","TDD_FILIAL+TDD_CODFMR+TDD_SEQUEN",STR0031,STR0031,STR0031,"S","S"})	 //"Cod. FMR + Sequência"###"Cod. FMR + Sequência"###"Cod. FMR + Sequência"
	
	aAdd(aSix,{"TDE","1","TDE_FILIAL+TDE_CODFMR+TDE_MAT",STR0032,STR0032,STR0032,"S","S"}) //"Cod. FMR + Usuário"###"Cod. FMR + Usuário"###"Cod. FMR + Usuário"
	aAdd(aSix,{"TDE","2","TDE_FILIAL+TDE_MAT+TDE_CODFMR",STR0033,STR0033,STR0033,"S","S"}) //"Usuário + Cod. FMR"###"Usuário + Cod. FMR"###"Usuário + Cod. FMR"
	
	aAdd(aSix,{"TDF","1","TDF_FILIAL+TDF_CODFMR+DTOS(TDF_DTALT)+TDF_HRALT+TDF_STATUS",STR0034,STR0034,STR0034,"S","S"}) //"Cod. FMR + Data Alteração + Hora Alteração + Status"###"Cod. FMR + Data Alteração + Hora Alteração + Status"###"Cod. FMR + Data Alteração + Hora Alteração + Status"

	aAdd(aSix,{"TDG","1","TDG_FILIAL+TDG_CODFMR+DTOS(TDG_DTALT)+TDG_HRALT+TDG_SEQUEN",STR0035,STR0035,STR0035,"S","S"})	 //"Cod. FMR + Data Alteração + Hora Alteração + Sequência"###"Cod. FMR + Data Alteração + Hora Alteração + Sequência"###"Cod. FMR + Data Alteração + Hora Alteração + Sequência"
	
	aAdd(aSix,{"TDH","1","TDH_FILIAL+TDH_CODFMR+DTOS(TDH_DTALT)+TDH_HRALT+TDH_MAT",STR0036,STR0036,STR0036,"S","S"})	 //"Cod. FMR + Data Alteração + Hora Alteração + Usuário"###"Cod. FMR + Data Alteração + Hora Alteração + Usuário"###"Cod. FMR + Data Alteração + Hora Alteração + Usuário"

	aAdd(aSix,{"TDI","1","TDI_FILIAL+TDI_CODCOM",STR0037,STR0037,STR0037,"","S"}) //"Composição"###"Composição"###"Composição"
	aAdd(aSix,{"TDI","2","TDI_FILIAL+TDI_CODRES",STR0038,STR0038,STR0038,"","S"}) //"Resíduo"###"Resíduo"###"Resíduo"
	aAdd(aSix,{"TDI","3","TDI_FILIAL+TDI_NUMMTR",STR0039,STR0039,STR0039,"","S"}) //"Número MTR"###"Número MTR"###"Número MTR"
	aAdd(aSix,{"TDI","4","TDI_FILIAL+TDI_NUM",STR0040,STR0040,STR0040,"S","S"}) //"Num. do Pedido"###"Num. do Pedido"###"Num. do Pedido"
	aAdd(aSix,{"TDI","5","TDI_FILIAL+TDI_DOC",STR0041,STR0041,STR0041,"S","S"})	 //"Documento"###"Documento"###"Documento"
	
	aAdd(aSix,{"TDJ","1","TDJ_FILIAL+TDJ_CODCOM+TDJ_CODOCO",STR0042,STR0042,STR0042,"","S"}) //"Composição + Ocorrência"###"Composição + Ocorrência"###"Composição + Ocorrência"
	aAdd(aSix,{"TDJ","2","TDJ_FILIAL+TDJ_CODOCO",STR0029,STR0029,STR0029,"","S"}) //"Ocorrência"###"Ocorrência"###"Ocorrência"

	aAdd(aSix,{"TDK","1","TDK_FILIAL+TDK_CODCOM+TDK_CODVEI",STR0043,STR0043,STR0043,"","S"}) //"Composição + Veículo"###"Composição + Veículo"###"Composição + Veículo"
	aAdd(aSix,{"TDK","2","TDK_FILIAL+TDK_CODVEI",STR0044,STR0044,STR0044,"","S"}) //"Veículo"###"Veículo"###"Veículo"
		
	aAdd(aSix,{"TDL","1","TDL_FILIAL+TDL_CODTRA",STR0045,STR0045,STR0045,"","S"}) //"Cód. Transp."###"Cód. Transp."###"Cód. Transp."
	
	aAdd(aSix,{"TDM","1","TDM_FILIAL+TDM_CODVEI",STR0044,STR0044,STR0044,"","S"}) //"Veículo"###"Veículo"###"Veículo"
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSx3Alter,{"TB1","TB1_QTDE","X3_TAMANHO",nTamTAZ})
	aAdd(aSx3Alter,{"TB1","TB1_QTDE","X3_DECIMAL",nDecTAZ})
	aAdd(aSx3Alter,{"TB1","TB1_QTDE","X3_PICTURE",PesqPict("TAZ","TAZ_LIMMIN")})

	aAdd(aSx3Alter,{"TC4","TC4_FORNEC","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TC4","TC4_LOJA"  ,"X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TBA","TBA_FORNEC","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TCP","TCP_FORNEC","X3_USADO",X3_NAOUSADO_USADO})
	aAdd(aSx3Alter,{"TC4","TC4_FORNEC","X3_RESERV",X3_NAOUSADO_RESERV})
	aAdd(aSx3Alter,{"TC4","TC4_LOJA"  ,"X3_RESERV",X3_NAOUSADO_RESERV})
	aAdd(aSx3Alter,{"TBA","TBA_FORNEC","X3_RESERV",X3_NAOUSADO_RESERV})
	aAdd(aSx3Alter,{"TCP","TCP_FORNEC","X3_RESERV",X3_NAOUSADO_RESERV})

	aAdd(aSx3Alter,{"TC4","TC4_FORNEC","X3_BROWSE","N"})
	aAdd(aSx3Alter,{"TC4","TC4_LOJA"  ,"X3_BROWSE","N"})
	aAdd(aSx3Alter,{"TBA","TBA_FORNEC","X3_BROWSE","N"})
	aAdd(aSx3Alter,{"TCP","TCP_FORNEC","X3_BROWSE","N"})
	
	aAdd(aSx3Alter,{"DA3","DA3_FROVEI","X3_USADO","€€„€€ˆÀ€€€€€€€"})//Original="€€„€€€A€€€€€€€€"
	aAdd(aSx3Alter,{"DA3","DA3_TIPVEI","X3_USADO","€€„€€ˆÀ€€€€€€€"})
	aAdd(aSx3Alter,{"DA3","DA3_DESTIP","X3_USADO","€€„€€ˆÀ€€€€€€€"})

	aAdd(aSx3Alter,{"DUT","DUT_TIPVEI","X3_USADO","€€„€€ˆÀ€€€€€€€"})
	aAdd(aSx3Alter,{"DUT","DUT_DESCRI","X3_USADO","€€„€€ˆÀ€€€€€€€"})
	aAdd(aSx3Alter,{"DUT","DUT_CATVEI","X3_USADO","€€„€€ˆÀ€€€€€€€"})
		
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTAX - DEFINICAOº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3,{	'TAX',Nil,'TAX_DENSID','N',8,3,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0047,STR0047,STR0047,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Densidade"###"Densidade"###"Densidade"
					STR0047,STR0047,STR0047,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Densidade"###"Densidade"###"Densidade"
					'@E 9999.999',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTB5 - RECEPTOR º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3,{	'TB5',Nil,'TB5_CODLAM','C',nTamTA0,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0048,STR0048,STR0048,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Licença"###"Licença"###"Licença"
					STR0049,STR0049,STR0049,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Licença Ambiental"###"Código Licença Ambiental"###"Código Licença Ambiental"
					'@!',;//Picture
					'ExistCpo("TA0",M->TB5_CODLAM) .and. SG280LAO()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TA0',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TB5',Nil,'TB5_DESLAM','C',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descrição"###"Descrição"###"Descrição"
					STR0051,STR0051,STR0051,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. Licença Ambiental"###"Desc. Licença Ambiental"###"Desc. Licença Ambiental"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TA0->(VDISP(M->TB5_CODLAM,"TA0_EMENTA"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TB5',Nil,'TB5_DATAVA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Dt. Validade"###"Dt. Validade"###"Dt. Validade"
					STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data da Validade"###"Data da Validade"###"Data da Validade"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("TA0",M->TB5_CODLAM,1,"TA0->TA0_DTVENC")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTB0 - OCORRENC º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3,{	'TB0',Nil,'TB0_QTDDES','N',nTamQTD,nDecQTD,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0054,STR0054,STR0054,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Qtd. Destin."###"Qtd. Destin."###"Qtd. Destin."
					STR0055,STR0055,STR0055,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Qtd. Destinada"###"Qtd. Destinada"###"Qtd. Destinada"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TB0',Nil,'TB0_QTDRED','N',nTamQTD,nDecQTD,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0056,STR0056,STR0056,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Qtd. Real D."###"Qtd. Real D."###"Qtd. Real D."
					STR0057,STR0057,STR0057,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Qtd. Real Destinada"###"Qtd. Real Destinada"###"Qtd. Real Destinada"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
									
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTBW - PROD TIP º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX3,{	'TBW',Nil,'TBW_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TBW',,'TBW_CODTIP','C',nTamTB6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0060,STR0060,STR0060,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cod. Tipo"###"Cod. Tipo"###"Cod. Tipo"
					STR0061,STR0061,STR0061,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Cod. Tipo Destinação"###"Cod. Tipo Destinação"###"Cod. Tipo Destinação"
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TBW',,'TBW_TIPO','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0062,STR0062,STR0062,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Tipo"###"Tipo"###"Tipo"
					STR0063,STR0063,STR0063,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo Destinação"###"Tipo Destinação"###"Tipo Destinação"
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TBW',,'TBW_CODPRO','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0103,STR0103,STR0103,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Coletor"###"Coletor"###"Coletor"
					STR0104,STR0104,STR0104,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Coletor"###"Código Coletor"###"Código Coletor"
					'@!',;//Picture
					'ExistCpo("SB1",M->TBW_CODPRO)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'SB1',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','M->TB6_TIPO=="6"','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3,{	'TBW',,'TBW_NOMPRO','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0106,STR0106,STR0106,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Colet."###"Desc. Colet."###"Desc. Colet."
					STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição Coletor"###"Descrição Coletor"###"Descrição Coletor"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TBW->TBW_CODPRO,"B1_DESC"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TBW->TBW_CODPRO,"B1_DESC"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDB - PT COLETAº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX3,{	'TDB',Nil,'TDB_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDB',Nil,'TDB_DEPTO','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0068,STR0068,STR0068,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Localização"###"Localização"###"Localização"
					STR0068,STR0068,STR0068,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Localização"###"Localização"###"Localização"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TDB',Nil,'TDB_CODIGO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0016,STR0016,STR0016,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Código"###"Código"###"Código"
					STR0069,STR0069,STR0069,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código do Ponto"###"Código do Ponto"###"Código do Ponto"
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','SGA490WHEN()','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDB',Nil,'TDB_DESCRI','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descrição"###"Descrição"###"Descrição"
					STR0070,STR0070,STR0070,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição do Ponto"###"Descrição do Ponto"###"Descrição do Ponto"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDB',Nil,'TDB_BITMAP','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0071,STR0071,STR0071,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Imagem"###"Imagem"###"Imagem"
					STR0072,STR0072,STR0072,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Imagem do Ponto"###"Imagem do Ponto"###"Imagem do Ponto"
					'',;//Picture
					'',;//Valid
					X3_BITMAP_USADO,;//Usado
					'',;//Relacao
					'',1,X3_BITMAP_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','','',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDC - CAD. FMR º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX3,{	'TDC',Nil,'TDC_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0024,STR0024,STR0024,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cod. FMR"###"Cod. FMR"###"Cod. FMR"
					STR0073,STR0073,STR0073,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código da FMR"###"Código da FMR"###"Código da FMR"
					'@!',;//Picture
					'ExistChav("TDC",M->TDC_CODFMR) .and. FreeForUse("TDC")',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'IF(INCLUI,GETSXENUM("TDC","TDC_CODFMR"),TDC->TDC_CODFMR)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_DATA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0074,STR0074,STR0074,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data"###"Data"###"Data"
					STR0075,STR0075,STR0075,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data da FMR"###"Data da FMR"###"Data da FMR"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'IF(INCLUI,dDataBase,TDC->TDC_DATA)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_DEPTO','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0068,STR0068,STR0068,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Localização"###"Localização"###"Localização"
					STR0076,STR0076,STR0076,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Localização da FMR"###"Localização da FMR"###"Localização da FMR"
					'@!',;//Picture
					'SG510VAL()',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'SGATAF',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_DESDEP','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0077,STR0077,STR0077,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Depto."###"Desc. Depto."###"Desc. Depto."
					STR0078,STR0078,STR0078,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. do Localização"###"Desc. do Localização"###"Desc. do Localização"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("TAF",M->TDC_DEPTO,8,"TAF->TAF_NOMNIV")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("TAF",TDC->TDC_DEPTO,8,"TAF->TAF_NOMNIV")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDC',Nil,'TDC_CODPNT','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0079,STR0079,STR0079,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Ponto Coleta"###"Ponto Coleta"###"Ponto Coleta"
					STR0069,STR0069,STR0069,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código do Ponto"###"Código do Ponto"###"Código do Ponto"
					'@!',;//Picture
					'ExistCpo("TDB",M->TDC_DEPTO+M->TDC_CODPNT)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TDB',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','!Empty(M->TDC_DEPTO)','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_DESCRI','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0080,STR0080,STR0080,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Ponto"###"Desc. Ponto"###"Desc. Ponto"
					STR0081,STR0081,STR0081,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. do Ponto"###"Desc. do Ponto"###"Desc. do Ponto"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TDB->(VDISP(M->TDC_DEPTO+M->TDC_CODPNT,"TDB->TDB_DESCRI"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TDB->(VDISP(TDC->TDC_DEPTO+TDC->TDC_CODPNT,"TDB->TDB_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_CODRES','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0038,STR0038,STR0038,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Resíduo"###"Resíduo"###"Resíduo"
					STR0082,STR0082,STR0082,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código do Resíduo"###"Código do Resíduo"###"Código do Resíduo"
					'@!',;//Picture
					'SG510VAL()',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TAX',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_DESCRE','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0083,STR0083,STR0083,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Resíd."###"Desc. Resíd."###"Desc. Resíd."
					STR0084,STR0084,STR0084,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. do Resíduo"###"Desc. do Resíduo"###"Desc. do Resíduo"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(M->TDC_CODRES,"SB1->B1_DESC"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TDC->TDC_CODRES,"SB1->B1_DESC"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDC',Nil,'TDC_RESPON','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0085,STR0085,STR0085,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Responsável"###"Responsável"###"Responsável"
					STR0086,STR0086,STR0086,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Responsável pela FMR"###"Responsável pela FMR"###"Responsável pela FMR"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG510RELAC("M->TDC_RESPON")',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_NOMRES','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0087,STR0087,STR0087,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nome Resp."###"Nome Resp."###"Nome Resp."
					STR0088,STR0088,STR0088,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome do Responsável"###"Nome do Responsável"###"Nome do Responsável"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG510NMR(M->TDC_RESPON)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SG510NMR(TDC->TDC_RESPON)','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_MMOBS','C',06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0089,STR0089,STR0089,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observação"###"Observação"###"Observação"
					STR0089,STR0089,STR0089,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observação"###"Observação"###"Observação"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
										
	aAdd(aSX3,{	'TDC',Nil,'TDC_OBSERV','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0089,STR0089,STR0089,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observação"###"Observação"###"Observação"
					STR0089,STR0089,STR0089,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observação"###"Observação"###"Observação"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(Inclui,"",MSMM(TDC->TDC_MMOBS,80))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Status"###"Status"###"Status"
					STR0091,STR0091,STR0091,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Status da FMR"###"Status da FMR"###"Status da FMR"
					'@!',;//Picture
					'Pertence("1234567") .and. SG510VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(Inclui,"1",TDC->TDC_STATUS)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0170,;//Box Port. //"1=Ponto de Coleta;2=Área de Pesagem;3=Armazém;4=Não Conforme;5=Cancelada;6=Reaberta;7=Destinado"
					STR0170,;//Box Esp. //"1=Ponto de Coleta;2=Área de Pesagem;3=Armazém;4=Não Conforme;5=Cancelada;6=Reaberta;7=Destinado"
					STR0170,;//Box Ing. //"1=Ponto de Coleta;2=Área de Pesagem;3=Armazém;4=Não Conforme;5=Cancelada;6=Reaberta;7=Destinado"
					'','!lFabrica .and. Altera','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_LIBRES','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0092,STR0092,STR0092,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Lib. Rest.?"###"Lib. Rest.?"###"Lib. Rest.?"
					STR0093,STR0093,STR0093,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Lib. C/ Restrições?"###"Lib. C/ Restrições?"###"Lib. C/ Restrições?"
					'@!',;//Picture
					'If(M->TDC_STATUS=="4",Pertence("12"),)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0171,STR0171,STR0171,;//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Não"###"1=Sim;2=Não"###"1=Sim;2=Não"
					'','!lFabrica .and. M->TDC_STATUS == "4"','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_MMNC','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0094,STR0094,STR0094,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descrição NC"###"Descrição NC"###"Descrição NC"
					STR0095,STR0095,STR0095,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. Não Conformidade"###"Desc. Não Conformidade"###"Desc. Não Conformidade"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDC',Nil,'TDC_DESCNC','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0094,STR0094,STR0094,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descrição NC"###"Descrição NC"###"Descrição NC"
					STR0095,STR0095,STR0095,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. Não Conformidade"###"Desc. Não Conformidade"###"Desc. Não Conformidade"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(Inclui,"",MSMM(TDC->TDC_MMNC,80))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','!lFabrica .and. M->TDC_STATUS == "4"','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_CODOCO','C',nTamTB0,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0029,STR0029,STR0029,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Ocorrência"###"Ocorrência"###"Ocorrência"
					STR0096,STR0096,STR0096,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Ocorrência"###"Código Ocorrência"###"Código Ocorrência"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDC',Nil,'TDC_FNC','C',nTamQI2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0030,STR0030,STR0030,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cód. FNC"###"Cód. FNC"###"Cód. FNC"
					STR0097,STR0097,STR0097,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código FNC"###"Código FNC"###"Código FNC"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDD - ACOND FMRº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX3,{	'TDD',Nil,'TDD_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDD',Nil,'TDD_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0024,STR0024,STR0024,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cod. FMR"###"Cod. FMR"###"Cod. FMR"
					STR0098,STR0098,STR0098,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Codigo da FMR"###"Codigo da FMR"###"Codigo da FMR"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDD',Nil,'TDD_SEQUEN','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0099,STR0099,STR0099,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Sequência"###"Sequência"###"Sequência"
					STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Sequência"###"Sequência"###"Sequência"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG510SEQ()',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDD',Nil,'TDD_ACONDI','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0426,STR0426,STR0426,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Acondicion."###"Acondicion."###"Acondicion."
					STR0100,STR0100,STR0100,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Acondicionamento"###"Acondicionamento"###"Acondicionamento"
					'@!',;//Picture
					'SG510ACTRB(.T.)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TB6COL',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','!lFabrica','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDD',Nil,'TDD_DESCAC','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0101,STR0101,STR0101,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Acond."###"Desc. Acond."###"Desc. Acond."
					STR0102,STR0102,STR0102,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. Acondicionamento"###"Desc. Acondicionamento"###"Desc. Acondicionamento"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TB6->(VDISP(TDD->TDD_ACONDI,"SUBSTR(TB6->TB6_DESCRI,1,30)"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TB6->(VDISP(TDD->TDD_ACONDI,"SUBSTR(TB6->TB6_DESCRI,1,30)"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDD',Nil,'TDD_COLET','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0103,STR0103,STR0103,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Coletor"###"Coletor"###"Coletor"
					STR0104,STR0104,STR0104,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Coletor"###"Código Coletor"###"Código Coletor"
					'@!',;//Picture
					'SG510COLTRB(.T.)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TBWCOL',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDD',Nil,'TDD_DESCCO','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0106,STR0106,STR0106,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Colet."###"Desc. Colet."###"Desc. Colet."
					STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição Coletor"###"Descrição Coletor"###"Descrição Coletor"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TDD->TDD_COLET,"SUBSTR(SB1->B1_DESC,1,30)"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TDD->TDD_COLET,"SUBSTR(SB1->B1_DESC,1,30)"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDD',Nil,'TDD_UNICOL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0109,STR0109,STR0109,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Un. Coletor"###"Un. Coletor"###"Un. Coletor"
					STR0110,STR0110,STR0110,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade do Coletor"###"Unidade do Coletor"###"Unidade do Coletor"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TDD->TDD_COLET,"SB1->B1_UM"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TDD->TDD_COLET,"SB1->B1_UM"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDD',Nil,'TDD_PESO','N',9,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Peso"###"Peso"###"Peso"
					STR0112,STR0112,STR0112,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Peso do Resíduo"###"Peso do Resíduo"###"Peso do Resíduo"
					'@E 999,999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDD',Nil,'TDD_UNIRES','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0114,STR0114,STR0114,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Un. Resíduo"###"Un. Resíduo"###"Un. Resíduo"
					STR0115,STR0115,STR0115,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade do Resíduo"###"Unidade do Resíduo"###"Unidade do Resíduo"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TDC->TDC_CODRES,"SB1->B1_UM"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TDC->TDC_CODRES,"SB1->B1_UM"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDE - RESP. FMRº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX3,{	'TDE',Nil,'TDE_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDE',Nil,'TDE_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0024,STR0024,STR0024,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cod. FMR"###"Cod. FMR"###"Cod. FMR"
					STR0098,STR0098,STR0098,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Codigo da FMR"###"Codigo da FMR"###"Codigo da FMR"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDE',Nil,'TDE_MAT','C',nTamQAA,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Usuário"###"Usuário"###"Usuário"
					STR0117,STR0117,STR0117,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Codigo do Usuário"###"Codigo do Usuário"###"Codigo do Usuário"
					'@!',;//Picture
					'ExistCpo("QAA",M->TDE_MAT)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'QAA',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDE',Nil,'TDE_NOME','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0118,STR0118,STR0118,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nome Usuário"###"Nome Usuário"###"Nome Usuário"
					STR0119,STR0119,STR0119,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome do Usuário"###"Nome do Usuário"###"Nome do Usuário"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("QAA",TDE->TDE_MAT,1,"QAA->QAA_NOME")',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("QAA",TDE->TDE_MAT,1,"QAA->QAA_NOME")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDF - HIST FMR º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX3,{	'TDF',Nil,'TDF_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0024,STR0024,STR0024,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cod. FMR"###"Cod. FMR"###"Cod. FMR"
					STR0098,STR0098,STR0098,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Codigo da FMR"###"Codigo da FMR"###"Codigo da FMR"
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TDF',Nil,'TDF_DTALT','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0120,STR0120,STR0120,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data Alteração"###"Data Alteração"###"Data Alteração"
					STR0121,STR0121,STR0121,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data da Alteração"###"Data da Alteração"###"Data da Alteração"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TDF',Nil,'TDF_HRALT','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0122,STR0122,STR0122,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Hora Alteração"###"Hora Alteração"###"Hora Alteração"
					STR0123,STR0123,STR0123,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Hora da Alteração"###"Hora da Alteração"###"Hora da Alteração"
					'99:99:99',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TDF',Nil,'TDF_DATA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0074,STR0074,STR0074,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data"###"Data"###"Data"
					STR0075,STR0075,STR0075,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data da FMR"###"Data da FMR"###"Data da FMR"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_DEPTO','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0068,STR0068,STR0068,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Localização"###"Localização"###"Localização"
					STR0076,STR0076,STR0076,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Localização da FMR"###"Localização da FMR"###"Localização da FMR"
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'SGATAF',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_DESDEP','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0077,STR0077,STR0077,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Depto."###"Desc. Depto."###"Desc. Depto."
					STR0078,STR0078,STR0078,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. do Localização"###"Desc. do Localização"###"Desc. do Localização"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("TAF",TDF->TDF_DEPTO,8,"TAF->TAF_NOMNIV")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("TAF",TDF->TDF_DEPTO,8,"TAF->TAF_NOMNIV")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_CODPNT','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0079,STR0079,STR0079,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Ponto Coleta"###"Ponto Coleta"###"Ponto Coleta"
					STR0124,STR0124,STR0124,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código do Ponto"###"Código do Ponto"###"Código do Ponto"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TDB',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_DESCRI','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0080,STR0080,STR0080,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Ponto"###"Desc. Ponto"###"Desc. Ponto"
					STR0081,STR0081,STR0081,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. do Ponto"###"Desc. do Ponto"###"Desc. do Ponto"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TDB->(VDISP(TDF->TDF_DEPTO+TDF->TDF_CODPNT,"TDB->TDB_DESCRI"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TDB->(VDISP(TDF->TDF_DEPTO+TDF->TDF_CODPNT,"TDB->TDB_DESCRI"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDF',Nil,'TDF_CODRES','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0038,STR0038,STR0038,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Resíduo"###"Resíduo"###"Resíduo"
					STR0082,STR0082,STR0082,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código do Resíduo"###"Código do Resíduo"###"Código do Resíduo"
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TAX',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_DESCRE','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0083,STR0083,STR0083,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Resíd."###"Desc. Resíd."###"Desc. Resíd."
					STR0125,STR0125,STR0125,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. de Resíduo"###"Desc. de Resíduo"###"Desc. de Resíduo"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(M->TDF_CODRES,"SB1->B1_DESC"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TDF->TDF_CODRES,"SB1->B1_DESC"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDF',Nil,'TDF_RESPON','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0085,STR0085,STR0085,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Responsável"###"Responsável"###"Responsável"
					STR0086,STR0086,STR0086,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Responsável pela FMR"###"Responsável pela FMR"###"Responsável pela FMR"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_NOMRES','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0087,STR0087,STR0087,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nome Resp."###"Nome Resp."###"Nome Resp."
					STR0088,STR0088,STR0088,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome do Responsável"###"Nome do Responsável"###"Nome do Responsável"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG510NMR(M->TDF_RESPON)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SG510NMR(TDF->TDF_RESPON)','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDF',Nil,'TDF_MMOBS','C',06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0089,STR0089,STR0089,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observação"###"Observação"###"Observação"
					STR0089,STR0089,STR0089,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observação"###"Observação"###"Observação"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
										
	aAdd(aSX3,{	'TDF',Nil,'TDF_OBSERV','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0089,STR0089,STR0089,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Observação"###"Observação"###"Observação"
					STR0089,STR0089,STR0089,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Observação"###"Observação"###"Observação"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(Inclui,"",MSMM(TDF->TDF_MMOBS,80))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Status"###"Status"###"Status"
					STR0091,STR0091,STR0091,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Status da FMR"###"Status da FMR"###"Status da FMR"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0170,;//Box Port. //"1=Ponto de Coleta;2=Área de Pesagem;3=Armazém;4=Não Conforme;5=Cancelada;6=Reaberta;7=Destinado"
					STR0170,;//Box Esp. //"1=Ponto de Coleta;2=Área de Pesagem;3=Armazém;4=Não Conforme;5=Cancelada;6=Reaberta;7=Destinado"
					STR0170,;//Box Ing. //"1=Ponto de Coleta;2=Área de Pesagem;3=Armazém;4=Não Conforme;5=Cancelada;6=Reaberta;7=Destinado"
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_LIBRES','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0092,STR0092,STR0092,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Lib. Rest.?"###"Lib. Rest.?"###"Lib. Rest.?"
					STR0093,STR0093,STR0093,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Lib. C/ Restrições?"###"Lib. C/ Restrições?"###"Lib. C/ Restrições?"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0171,STR0171,STR0171,;//Box Port.,Box Esp.,Box Ing. //"1=Sim;2=Não"###"1=Sim;2=Não"###"1=Sim;2=Não"
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_MMNC','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0094,STR0094,STR0094,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descrição NC"###"Descrição NC"###"Descrição NC"
					STR0095,STR0095,STR0095,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. Não Conformidade"###"Desc. Não Conformidade"###"Desc. Não Conformidade"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
										
	aAdd(aSX3,{	'TDF',Nil,'TDF_DESCNC','M',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0094,STR0094,STR0094,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descrição NC"###"Descrição NC"###"Descrição NC"
					STR0095,STR0095,STR0095,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. Não Conformidade"###"Desc. Não Conformidade"###"Desc. Não Conformidade"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(Inclui,"",MSMM(TDF->TDF_MMNC,80))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TDF',Nil,'TDF_USUALT','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0126,STR0126,STR0126,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Usuário Alteração"###"Usuário Alteração"###"Usuário Alteração"
					STR0127,STR0127,STR0127,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Usuário da Alteração"###"Usuário da Alteração"###"Usuário da Alteração"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_NOMUSU','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0128,STR0128,STR0128,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nome Usuário"###"Nome Usuário"###"Nome Usuário"
					STR0129,STR0129,STR0129,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome Usuário Alteração"###"Nome Usuário Alteração"###"Nome Usuário Alteração"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG510NMR(M->TDF_USUALT)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SG510NMR(TDF->TDF_USUALT)','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDF',Nil,'TDF_FNC','C',nTamQI2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0030,STR0030,STR0030,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cód. FNC"###"Cód. FNC"###"Cód. FNC"
					STR0097,STR0097,STR0097,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código FNC"###"Código FNC"###"Código FNC"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDF',Nil,'TDF_CODOCO','C',nTamTB0,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0029,STR0029,STR0029,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Ocorrência"###"Ocorrência"###"Ocorrência"
					STR0096,STR0096,STR0096,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Ocorrência"###"Código Ocorrência"###"Código Ocorrência"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

					
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDG - HIST ACONº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX3,{	'TDG',Nil,'TDG_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDG',Nil,'TDG_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0024,STR0024,STR0024,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cod. FMR"###"Cod. FMR"###"Cod. FMR"
					STR0098,STR0098,STR0098,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Codigo da FMR"###"Codigo da FMR"###"Codigo da FMR"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TDG',Nil,'TDG_DTALT','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0120,STR0120,STR0120,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data Alteração"###"Data Alteração"###"Data Alteração"
					STR0121,STR0121,STR0121,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data da Alteração"###"Data da Alteração"###"Data da Alteração"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TDG',Nil,'TDG_HRALT','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0122,STR0122,STR0122,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Hora Alteração"###"Hora Alteração"###"Hora Alteração"
					STR0123,STR0123,STR0123,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Hora da Alteração"###"Hora da Alteração"###"Hora da Alteração"
					'99:99:99',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	aAdd(aSX3,{	'TDG',Nil,'TDG_SEQUEN','C',3,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0099,STR0099,STR0099,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Sequência"###"Sequência"###"Sequência"
					STR0099,STR0099,STR0099,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Sequência"###"Sequência"###"Sequência"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDG',Nil,'TDG_ACONDI','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0426,STR0426,STR0426,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Acondicion."###"Acondicion."###"Acondicion."
					STR0100,STR0100,STR0100,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Acondicionamento"###"Acondicionamento"###"Acondicionamento"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDG',Nil,'TDG_DESCAC','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0101,STR0101,STR0101,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Acond."###"Desc. Acond."###"Desc. Acond."
					STR0102,STR0102,STR0102,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. Acondicionamento"###"Desc. Acondicionamento"###"Desc. Acondicionamento"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TB6->(VDISP(TDG->TDG_ACONDI,"SUBSTR(TB6->TB6_DESCRI,1,30)"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TB6->(VDISP(TDG->TDG_ACONDI,"SUBSTR(TB6->TB6_DESCRI,1,30)"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDG',Nil,'TDG_COLET','C',nTamSB1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0103,STR0103,STR0103,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Coletor"###"Coletor"###"Coletor"
					STR0104,STR0104,STR0104,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Coletor"###"Código Coletor"###"Código Coletor"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','030','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDG',Nil,'TDG_DESCCO','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0106,STR0106,STR0106,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Colet."###"Desc. Colet."###"Desc. Colet."
					STR0107,STR0107,STR0107,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição Coletor"###"Descrição Coletor"###"Descrição Coletor"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TDG->TDG_COLET,"SUBSTR(SB1->B1_DESC,1,30)"))',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TDG->TDG_COLET,"SUBSTR(SB1->B1_DESC,1,30)"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDG',Nil,'TDG_UNICOL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0109,STR0109,STR0109,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Un. Coletor"###"Un. Coletor"###"Un. Coletor"
					STR0110,STR0110,STR0110,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade do Coletor"###"Unidade do Coletor"###"Unidade do Coletor"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TDG->TDG_COLET,"SB1->B1_UM"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TDG->TDG_COLET,"SB1->B1_UM"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDG',Nil,'TDG_PESO','N',9,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0111,STR0111,STR0111,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Peso"###"Peso"###"Peso"
					STR0112,STR0112,STR0112,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Peso do Resíduo"###"Peso do Resíduo"###"Peso do Resíduo"
					'@E 999,999.99',;//Picture
					'Positivo()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDG',Nil,'TDG_UNIRES','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0114,STR0114,STR0114,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Un. Resíduo"###"Un. Resíduo"###"Un. Resíduo"
					STR0115,STR0115,STR0115,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade do Resíduo"###"Unidade do Resíduo"###"Unidade do Resíduo"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TDF->TDF_CODRES,"SB1->B1_UM"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TDF->TDF_CODRES,"SB1->B1_UM"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra		

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDH - HIST RESPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3,{	'TDH',Nil,'TDH_FILIAL','C',2,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N',' ',' ',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDH',Nil,'TDH_CODFMR','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0024,STR0024,STR0024,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cod. FMR"###"Cod. FMR"###"Cod. FMR"
					STR0098,STR0098,STR0098,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Codigo da FMR"###"Codigo da FMR"###"Codigo da FMR"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDH',Nil,'TDH_DTALT','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0120,STR0120,STR0120,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data Alteração"###"Data Alteração"###"Data Alteração"
					STR0121,STR0121,STR0121,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data da Alteração"###"Data da Alteração"###"Data da Alteração"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDH',Nil,'TDH_HRALT','C',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0122,STR0122,STR0122,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Hora Alteração"###"Hora Alteração"###"Hora Alteração"
					STR0123,STR0123,STR0123,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Hora da Alteração"###"Hora da Alteração"###"Hora da Alteração"
					'99:99:99',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder                                                    7
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDH',Nil,'TDH_MAT','C',nTamQAA,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0116,STR0116,STR0116,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Usuário"###"Usuário"###"Usuário"
					STR0117,STR0117,STR0117,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Codigo do Usuário"###"Codigo do Usuário"###"Codigo do Usuário"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'QAA',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDH',Nil,'TDH_NOME','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0118,STR0118,STR0118,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nome Usuário"###"Nome Usuário"###"Nome Usuário"
					STR0119,STR0119,STR0119,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome do Usuário"###"Nome do Usuário"###"Nome do Usuário"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("QAA",TDH->TDH_MAT,1,"QAA->QAA_NOME")',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("QAA",TDH->TDH_MAT,1,"QAA->QAA_NOME")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDI - COM CARGAº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3,{ "TDI",Nil,'TDI_FILIAL',"C",02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					"@!",;//Picture
					"" ,;//Valid
					X3_NAOUSADO_USADO,;//Usado
					" " ,;//Relacao
					" ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," ","033","1" })//PictVar,When,Ini BRW,GRP SXG,Folder
					
	aAdd(aSX3,{ "TDI",Nil,'TDI_CODCOM',"C",6,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0037,STR0037,STR0037,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Composição"###"Composição"###"Composição"
					STR0167,STR0167,STR0167,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Composição Carga"###"Composição Carga"###"Composição Carga"
					"@!",;//Picture
					"" ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'GETSXENUM("TDI","TDI_CODCOM")' ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," ","1"})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TDI",Nil,'TDI_CODRES',"C",nTamSB1,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0038,STR0038,STR0038,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Resíduo"###"Resíduo"###"Resíduo"
					STR0082,STR0082,STR0082,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código do Resíduo"###"Código do Resíduo"###"Código do Resíduo"
					"@!",;//Picture
					'ExistCpo("TAX",M->TDI_CODRES) .And. SG530RES(M->TDI_CODRES)' ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'' ,;//Relacao
					"TAX",1,X3_OBRIGAT_RESERV," ","S",; //F3,Nivel,Reserv,Check,Trigger
					" ","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" ","IsInCallStack('SG530INC')"," ","030","1"})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{	"TDI",Nil,'TDI_DESCRE','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0083,STR0083,STR0083,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Desc. Resíd."###"Desc. Resíd."###"Desc. Resíd."
					STR0084,STR0084,STR0084,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. do Resíduo"###"Desc. do Resíduo"###"Desc. do Resíduo"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SB1->(VDISP(TDI->TDI_CODRES,"SB1->B1_DESC"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SB1->(VDISP(TDI->TDI_CODRES,"SB1->B1_DESC"))','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	cInRelac := "NGRETSX3BOX('TAX_ESTADO',TAX->TAX_ESTADO)"
	aAdd(aSX3, {'TDI',Nil,'TDI_DESEST','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0366,STR0366,STR0366,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Est. Físico"###"Est. Físico"###"Est. Físico"
					STR0367,STR0367,STR0367,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Estado Físico"###"Estado Físico"###"Estado Físico"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TAX->(VDISP(TDI->TDI_CODRES,"'+cInRelac+'"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{ "TDI",Nil,'TDI_DTCOMP',"D",8,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0074,STR0074,STR0074,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Data"###"Data"###"Data"
					STR0131,STR0131,STR0131,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data Composição"###"Data Composição"###"Data Composição"
					"99/99/9999",;//Picture
					'M->TDI_DTCOMP <= dDataBase' ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"IF(INCLUI,dDataBase,TDI->TDI_DTCOMP)" ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," ","1"})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TDI",Nil,'TDI_HRCOMP',"C",5,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0132,STR0132,STR0132,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Hora"###"Hora"###"Hora"
					STR0133,STR0133,STR0133,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Hora Composição"###"Hora Composição"###"Hora Composição"
					"99:99",;//Picture
					'VALHORA(M->TDI_HRCOMP) .AND. M->TDI_HRCOMP <= Substr(Time(),1,5)' ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"IF(INCLUI,Substr(Time(),1,5),TDI->TDI_HRCOMP)" ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," ","1"})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TDI",Nil,'TDI_NUMMTR',"C",15,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0039,STR0039,STR0039,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Número MTR"###"Número MTR"###"Número MTR"
					STR0134,STR0134,STR0134,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Número do MTR"###"Número do MTR"###"Número do MTR"
					"@!",;//Picture
					'SG530EXMTR()' ,;//Valid
					X3_EMUSO_USADO,;//Usado
					'' ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" ","TDI->TDI_STATUS = '1'"," "," ","1"})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TDI",Nil,'TDI_PESOTO',"N",9,2,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0135,STR0135,STR0135,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Peso Total"###"Peso Total"###"Peso Total"
					STR0135,STR0135,STR0135,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Peso Total"###"Peso Total"###"Peso Total"
					"@E 999,999.99",;//Picture
					'NAOVAZIO()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'' ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," ","1"})//PictVar,When,Ini BRW,GRP SXG,Folder
					
	aAdd(aSX3,{ "TDI",Nil,'TDI_UNIDAD',"C",2,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0136,STR0136,STR0136,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Unid. Med."###"Unid. Med."###"Unid. Med."
					STR0137,STR0137,STR0137,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade de Medida"###"Unidade de Medida"###"Unidade de Medida"
					"@!",;//Picture
					'' ,;//Valid
					X3_EMUSO_USADO,;//Usado
					'' ,;//Relacao
					" ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","V","R","",;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," ","1"})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TDI",Nil,'TDI_PESOBA',"N",9,2,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0139,STR0139,STR0139,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Peso Balança"###"Peso Balança"###"Peso Balança"
					STR0139,STR0139,STR0139,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Peso Balança"###"Peso Balança"###"Peso Balança"
					"@E 999,999.99",;//Picture
					'NAOVAZIO()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'' ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" ","INCLUI .OR. TDI->TDI_STATUS = '1'"," "," ","1"})//PictVar,When,Ini BRW,GRP SXG,Folder

	cCombo := STR0172 //"1=Tonelada;2=Quilo;3=Metro Cúbico"
	aAdd(aSX3,{  "TDI",Nil,'TDI_UNIBAL',"C",1,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0140,STR0140,STR0140,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Unid. Balan."###"Unid. Balan."###"Unid. Balan."
					STR0141,STR0141,STR0141,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade da Balança"###"Unidade da Balança"###"Unidade da Balança"
					"@!",;//Picture
					'Pertence("123")',;//Valid
					X3_EMUSO_USADO,;//Usado
					"IF(INCLUI,'1',TDI->TDI_UNIBAL)" ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					"S","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
					" ","INCLUI .OR. TDI->TDI_STATUS = '1'"," "," ","1"})//PictVar,When,Ini BRW,GRP SXG,Folder

	cCombo := STR0173 //"1=Em Elaboração;2=Expedição;3=Finalizado;4=Cancelado"
	aAdd(aSX3,{ "TDI",Nil,'TDI_STATUS',"C",1,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0090,STR0090,STR0090,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Status"###"Status"###"Status"
					STR0090,STR0090,STR0090,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Status"###"Status"###"Status"
					"@!",;//Picture
					'SG530VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					"IF(INCLUI,'1',TDI->TDI_STATUS)" ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					cCombo,cCombo,cCombo,;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," ","1"})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3, {'TDI',Nil,'TDI_ORIGEM','C',03,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0368,STR0368,STR0368,;//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Origem"###"Origem"###"Origem"
					STR0368,STR0368,STR0368,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Origem"###"Origem"###"Origem"
					'',;//Picture
					'ExistCpo("SX5","DV"+M->TDI_ORIGEM)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'DV',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1'",'','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3, {'TDI',Nil,'TDI_DESORI','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0369,STR0370,STR0369,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Orig."###"Des. Orig."###"Desc. Orig."
					STR0371,STR0371,STR0371,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição da Origem"###"Descrição da Origem"###"Descrição da Origem"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SX5->(VDISP("DV"+TDI->TDI_ORIGEM,"X5_DESCRI"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3, {'TDI',Nil,'TDI_PROCED','C',03,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0372,STR0372,STR0372,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Procedência"###"Procedência"###"Procedência"
					STR0372,STR0372,STR0372,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Procedência"###"Procedência"###"Procedência"
					'',;//Picture
					'ExistCpo("SX5","DX"+M->TDI_PROCED)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'DX',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1'",'','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3, {'TDI',Nil,'TDI_DESPRO','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0373,STR0373,STR0373,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Proc."###"Desc. Proc."###"Desc. Proc."
					STR0374,STR0374,STR0374,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição da Procedência"###"Descrição da Procedência"###"Descrição da Procedência"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SX5->(VDISP("DX"+TDI->TDI_PROCED,"X5_DESCRI"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3, {'TDI',Nil,'TDI_CODTRA','C',03,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0375,STR0375,STR0375,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Tratamento"###"Tratamento"###"Tratamento"
					STR0375,STR0375,STR0375,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tratamento"###"Tratamento"###"Tratamento"
					'',;//Picture
					'ExistCpo("SX5","DY"+M->TDI_CODTRA)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'DY',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1'",'','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3, {'TDI',Nil,'TDI_DESTRA','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0376,STR0376,STR0376,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Trat."###"Desc. Trat."###"Desc. Trat."
					STR0377,STR0377,STR0377,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descrição do Tratamento"###"Descrição do Tratamento"###"Descrição do Tratamento"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SX5->(VDISP("DY"+TDI->TDI_CODTRA,"X5_DESCRI"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','1',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra


	aAdd(aSX3,{ "TDI",Nil,'TDI_DTALTE',"D",8,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0142,STR0142,STR0142,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Data Altera"###"Data Altera"###"Data Altera"
					STR0142,STR0142,STR0142,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data Altera"###"Data Altera"###"Data Altera"
					"99/99/9999",;//Picture
					'' ,;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"dDataBase",;//Relacao
					" ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					"","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TDI",Nil,'TDI_HRALTE',"C",5,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0143,STR0143,STR0143,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Hora Altera"###"Hora Altera"###"Hora Altera"
					STR0143,STR0143,STR0143,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Hora Altera"###"Hora Altera"###"Hora Altera"
					"99:99",;//Picture
					'' ,;//Valid
					X3_NAOUSADO_USADO,;//Usado
					"Substr(Time(),1,5)" ,;//Relacao
					" ",1,X3_NAOUSADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
					"","N","A","R","",;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "})//PictVar,When,Ini BRW,GRP SXG,Folder

	//GERADOR
	aAdd(aSX3, {"TDI",Nil,'TDI_EMPGER','C',nTamEmp,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0378,STR0378,STR0378,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Emp. Gerado"###"Emp. Gerado"###"Emp. Gerado"
					STR0379,STR0379,STR0379,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Empresa Geradora"###"Empresa Geradora"###"Empresa Geradora"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'IF(INCLUI,cEmpAnt,TDI->TDI_EMPGER)',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TDI",Nil,'TDI_FILGER','C',nTamFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0380,STR0380,STR0380,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Fil. Gerado"###"Fil. Gerado"###"Fil. Gerado"
					STR0381,STR0381,STR0381,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial Geradora"###"Filial Geradora"###"Filial Geradora"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'IF(INCLUI,cFilAnt,TDI->TDI_FILGER)',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3, {'TDI',Nil,'TDI_NOMGER','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0382,STR0382,STR0382,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Razão Social"###"Razão Social"###"Razão Social"
					STR0383,STR0383,STR0383,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Razão Social da Indústria"###"Razão Social da Indústria"###"Razão Social da Indústria"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'A530SM0INF("M0_NOMECOM")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						
				
	aAdd(aSX3, {'TDI',Nil,'TDI_ENDGER','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0384,STR0384,STR0384,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Logradouro/nº"###"Logradouro/nº"###"Logradouro/nº"
					STR0385,STR0385,STR0385,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Logradouro/número"###"Logradouro/número"###"Logradouro/número"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'A530SM0INF("M0_ENDCOB")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_CIDGER','C',20,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0386,STR0386,STR0386,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Município"###"Município"###"Município"
					STR0386,STR0386,STR0386,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Município"###"Município"###"Município"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'A530SM0INF("M0_CIDCOB")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						
				
	aAdd(aSX3, {'TDI',Nil,'TDI_ESTGER','C',02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0387,STR0387,STR0387,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"UF"###"UF"###"UF"
					STR0388,STR0388,STR0388,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade Federativa"###"Unidade Federativa"###"Unidade Federativa"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'A530SM0INF("M0_ESTCOB")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','010','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_TELGER','C',18,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0389,STR0389,STR0389,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Telefone"###"Telefone"###"Telefone"
					STR0389,STR0389,STR0389,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Telefone"###"Telefone"###"Telefone"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'A530SM0INF("M0_TEL")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_LICGER','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0390,STR0390,STR0390,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"N. Licença"###"N. Licença"###"N. Licença"
					STR0390,STR0390,STR0390,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"N. Licença"###"N. Licença"###"N. Licença"
					'@!',;//Picture
					'ExistCpo("TA0",M->TDI_LICGER)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TA0',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1'",'','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
			 		'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_RESPEX','C',10,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0391,STR0391,STR0391,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Resp. Exped."###"Resp. Exped."###"Resp. Exped."
					STR0392,STR0392,STR0392,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Responsável Expedição"###"Responsável Expedição"###"Responsável Expedição"
					'9999999999',;//Picture
					'ExistCpo("QAA",M->TDI_RESPEX)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'QAA',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1'",'','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3, {'TDI',Nil,'TDI_NMREEX','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0194,STR0194,STR0194,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nome"###"Nome"###"Nome"
					STR0393,STR0393,STR0393,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome Responsável"###"Nome Responsável"###"Nome Responsável"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'QAA->(VDISP(TDI->TDI_RESPEX,"QAA_NOME"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3, {'TDI',Nil,'TDI_CARGRE','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0394,STR0394,STR0394,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cargo"###"Cargo"###"Cargo"
					STR0395,STR0395,STR0395,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Cargo Resp. Expedição"###"Cargo Resp. Expedição"###"Cargo Resp. Expedição"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'QAC->(VDISP(NGSEEK("QAA",TDI->TDI_RESPEX,1,"QAA_CODFUN"),"QAC_DESC"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TDI',Nil,'TDI_DTEGER','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0396,STR0396,STR0396,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data Entrega"###"Data Entrega"###"Data Entrega"
					STR0396,STR0396,STR0396,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data Entrega"###"Data Entrega"###"Data Entrega"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"",'','','2',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
    //Transportador
	aAdd(aSX3, {'TDI',Nil,'TDI_TPTRAN','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0144,STR0144,STR0144,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Transporte"###"Transporte"###"Transporte"
					STR0145,STR0145,STR0145,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo do Transporte"###"Tipo do Transporte"###"Tipo do Transporte"
					'@!',;//Picture
					'SG530VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(Inclui,"1",TDI->TDI_TPTRAN)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0174,STR0174,STR0174,;//Box Port.,Box Esp.,Box Ing. //"1=Próprio;2=Terceiros"###"1=Próprio;2=Terceiros"###"1=Próprio;2=Terceiros"
					'',"TDI->TDI_STATUS = '1'",'','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra    
    
	aAdd(aSX3, {'TDI',Nil,'TDI_CDTRAN','C',06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0397,STR0397,STR0397,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Transport."###"Transport."###"Transport."
					STR0398,STR0398,STR0398,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código do Transportador"###"Código do Transportador"###"Código do Transportador"
					'@!',;//Picture
					'SG530VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TDL',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1' .and. M->TDI_TPTRAN == '2'",'','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TDI",Nil,'TDI_EMPTRA','C',nTamEmp,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0399,STR0399,STR0399,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Emp. Transp."###"Emp. Transp."###"Emp. Transp."
					STR0400,STR0400,STR0400,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Empresa Transportadora"###"Empresa Transportadora"###"Empresa Transportadora"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'IF(INCLUI,cEmpAnt,TDI->TDI_EMPTRA)',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {"TDI",Nil,'TDI_FILTRA','C',nTamFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0401,STR0401,STR0401,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Fil. Transp."###"Fil. Transp."###"Fil. Transp."
					STR0402,STR0402,STR0402,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial Transportadora"###"Filial Transportadora"###"Filial Transportadora"
					'',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'IF(INCLUI,cFilAnt,TDI->TDI_FILTRA)',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3, {'TDI',Nil,'TDI_NOMTRA','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0382,STR0382,STR0382,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Razão Social"###"Razão Social"###"Razão Social"
					STR0383,STR0383,STR0383,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Razão Social da Indústria"###"Razão Social da Indústria"###"Razão Social da Indústria"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG530REL("M->TDI_NOMTRA")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						
				
	aAdd(aSX3, {'TDI',Nil,'TDI_ENDTRA','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0384,STR0384,STR0384,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Logradouro/nº"###"Logradouro/nº"###"Logradouro/nº"
					STR0385,STR0385,STR0385,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Logradouro/número"###"Logradouro/número"###"Logradouro/número"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG530REL("M->TDI_ENDTRA")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_CIDTRA','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0386,STR0386,STR0386,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Município"###"Município"###"Município"
					STR0386,STR0386,STR0386,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Município"###"Município"###"Município"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG530REL("M->TDI_CIDTRA")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						
				
	aAdd(aSX3, {'TDI',Nil,'TDI_ESTTRA','C',02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0387,STR0387,STR0387,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"UF"###"UF"###"UF"
					STR0388,STR0388,STR0388,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade Federativa"###"Unidade Federativa"###"Unidade Federativa"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG530REL("M->TDI_ESTTRA")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','010','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_TELTRA','C',18,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0389,STR0389,STR0389,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Telefone"###"Telefone"###"Telefone"
					STR0389,STR0389,STR0389,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Telefone"###"Telefone"###"Telefone"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG530REL("M->TDI_TELTRA")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_LICTRA','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0390,STR0390,STR0390,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"N. Licença"###"N. Licença"###"N. Licença"
					STR0390,STR0390,STR0390,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"N. Licença"###"N. Licença"###"N. Licença"
					'@!',;//Picture
					'SG530VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao //
					'TA0',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1' .and. M->TDI_TPTRAN == '1'",'','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_RESPTR','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0403,STR0403,STR0403,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Resp. Trans."###"Resp. Trans."###"Resp. Trans."
					STR0404,STR0404,STR0404,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Responsável pelo Transporte"###"Responsável pelo Transporte"###"Responsável pelo Transporte"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1'",'','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TDI',Nil,'TDI_CODMOT','C',06,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0405,STR0405,STR0405,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Motorista"###"Motorista"###"Motorista"
					STR0406,STR0406,STR0406,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código do Motorista"###"Código do Motorista"###"Código do Motorista"
					'@!',;//Picture
					'SG530VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'DA4',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1' .and. M->TDI_TPTRAN == '1'",'','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TDI',Nil,'TDI_NOMMOT','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0194,STR0194,STR0194,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nome"###"Nome"###"Nome"
					STR0408,STR0408,STR0408,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome do Motorista"###"Nome do Motorista"###"Nome do Motorista"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1' .and. M->TDI_TPTRAN == '2'",'','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TDI',Nil,'TDI_DTRTRA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0410,STR0410,STR0410,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data Receb."###"Data Receb."###"Data Receb."
					STR0410,STR0410,STR0410,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data Receb."###"Data Receb."###"Data Receb."
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','3',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra    

	//Receptor
	aAdd(aSX3,{	'TDI',Nil,'TDI_CODREC','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0146,STR0146,STR0146,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Receptor"###"Receptor"###"Receptor"
					STR0147,STR0147,STR0147,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Receptor"###"Código Receptor"###"Código Receptor"
					'@!',;//Picture
					'SG530VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TB5RES',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','TDI->TDI_STATUS = "1"','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3, {'TDI',Nil,'TDI_NOMREC','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0382,STR0382,STR0382,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Razão Social"###"Razão Social"###"Razão Social"
					STR0383,STR0383,STR0383,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Razão Social da Indústria"###"Razão Social da Indústria"###"Razão Social da Indústria"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG280INFD(M->TDI_CODREC,"NOME")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						
				
	aAdd(aSX3, {'TDI',Nil,'TDI_ENDREC','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0384,STR0384,STR0384,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Logradouro/nº"###"Logradouro/nº"###"Logradouro/nº"
					STR0385,STR0385,STR0385,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Logradouro/número"###"Logradouro/número"###"Logradouro/número"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG280INFD(M->TDI_CODREC,"END")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_CIDREC','C',15,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0386,STR0386,STR0386,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Município"###"Município"###"Município"
					STR0386,STR0386,STR0386,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Município"###"Município"###"Município"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG280INFD(M->TDI_CODREC,"MUN")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						
				
	aAdd(aSX3, {'TDI',Nil,'TDI_ESTREC','C',02,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0387,STR0387,STR0387,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"UF"###"UF"###"UF"
					STR0388,STR0388,STR0388,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Unidade Federativa"###"Unidade Federativa"###"Unidade Federativa"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG280INFD(M->TDI_CODREC,"EST")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','010','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_TELREC','C',18,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0389,STR0389,STR0389,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Telefone"###"Telefone"###"Telefone"
					STR0389,STR0389,STR0389,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Telefone"###"Telefone"###"Telefone"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG280INFD(M->TDI_CODREC,"TEL")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_LICREC','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0390,STR0390,STR0390,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"N. Licença"###"N. Licença"###"N. Licença"
					STR0390,STR0390,STR0390,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"N. Licença"###"N. Licença"###"N. Licença"
					'@!',;//Picture
					'',;
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("TB5",TDI->TDI_CODREC,1,"TB5_CODLAM")',;//Relacao //
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra						

	aAdd(aSX3, {'TDI',Nil,'TDI_RESPRE','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0411,STR0411,STR0411,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Resp. Receb."###"Resp. Receb."###"Resp. Receb."
					STR0412,STR0412,STR0412,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Responsável Recebimento"###"Responsável Recebimento"###"Responsável Recebimento"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel, Reserv,Check,Trigger
					'','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1'",'','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3, {'TDI',Nil,'TDI_CARGRR','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0394,STR0394,STR0394,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cargo"###"Cargo"###"Cargo"
					STR0413,STR0413,STR0413,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Cargo Responsável Recebimento"###"Cargo Responsável Recebimento"###"Cargo Responsável Recebimento"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1'",'','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TDI',Nil,'TDI_DTEREC','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0414,STR0414,STR0414,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Data Entrega"###"Data Entrega"###"Data Entrega"
					STR0414,STR0414,STR0414,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data Entrega"###"Data Entrega"###"Data Entrega"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','4',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//Nota Fiscal
	aAdd(aSX3, {'TDI',Nil,'TDI_CONPAG','C',TAMSX3("C5_CONDPAG")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0415,STR0415,STR0415,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cond. Pagto."###"Cond. Pagto."###"Cond. Pagto."
					STR0416,STR0416,STR0416,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Condição de Pagamento"###"Condição de Pagamento"###"Condição de Pagamento"
					PesqPict("SC5","C5_CONDPAG"),;//Picture
					'ExistCpo("SE4",M->TDI_CONPAG)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'SE4',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1' .and. lIntFat",'','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TDI',Nil,'TDI_TES','C',TAMSX3("C6_TES")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0417,STR0417,STR0417,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Tipo Saída"###"Tipo Saída"###"Tipo Saída"
					STR0418,STR0418,STR0418,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo de Saída do Item"###"Tipo de Saída do Item"###"Tipo de Saída do Item"
					PesqPict("SC6","C6_TES"),;//Picture
					'ExistCpo("SF4",M->TDI_TES)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'SF4',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1' .and. lIntFat",'','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TDI',Nil,'TDI_NUM','C',TAMSX3("C5_NUM")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0419,STR0419,STR0419,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Num. Pedido"###"Num. Pedido"###"Num. Pedido"
					STR0420,STR0420,STR0420,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Número do Pedido Venda"###"Número do Pedido Venda"###"Número do Pedido Venda"
					PesqPict("SC5","C5_NUM"),;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TDI',Nil,'TDI_PREVEN','N',TAMSX3("B1_PRV1")[1],TAMSX3("B1_PRV1")[2],; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0421,STR0421,STR0421,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Preço Venda"###"Preço Venda"###"Preço Venda"
					STR0422,STR0422,STR0422,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Preço de Venda"###"Preço de Venda"###"Preço de Venda"
					PesqPict("SB1","B1_PRV1"),;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG530REL("M->TDI_PREVEN")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'',"TDI->TDI_STATUS = '1' .and. lIntFat",'','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDI',Nil,'TDI_MENNOT','C',TAMSX3("C5_MENNOTA")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0148,STR0148,STR0148,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. NF"###"Desc. NF"###"Desc. NF"
					STR0149,STR0149,STR0149,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descri. Nota Fiscal"###"Descri. Nota Fiscal"###"Descri. Nota Fiscal"
					'',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','TDI->TDI_STATUS = "1" .and. lIntFat','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDI',Nil,'TDI_MENPAD','C',TAMSX3("C5_MENPAD")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0150,STR0150,STR0150,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Mens. Padrao"###"Mens. Padrao"###"Mens. Padrao"
					STR0151,STR0151,STR0151,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Mensagem Padrão"###"Mensagem Padrão"###"Mensagem Padrão"
					'@!',;//Picture
					'Vazio().Or.ExistCpo("SM4",M->TDI_MENPAD)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'SM4',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','TDI->TDI_STATUS = "1" .and. lIntFat','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDI',Nil,'TDI_DESPAD','C',30,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0152,STR0152,STR0152,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Desc. Mens."###"Desc. Mens."###"Desc. Mens."
					STR0153,STR0153,STR0153,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. Mens. Padrão"###"Desc. Mens. Padrão"###"Desc. Mens. Padrão"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("SM4",M->TDI_MENPAD,1,"M4_DESCR")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDI',Nil,'TDI_ESPEC1','C',TAMSX3("C5_ESPECI1")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0154,STR0154,STR0154,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Espécie 1"###"Espécie 1"###"Espécie 1"
					STR0155,STR0155,STR0155,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Espécie do Volume tipo 1"###"Espécie do Volume tipo 1"###"Espécie do Volume tipo 1"
					PesqPict("SC5","C5_ESPECI1"),;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','TDI->TDI_STATUS = "1" .and. lIntFat','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDI',Nil,'TDI_VOLUM1','N',TAMSX3("C5_VOLUME1")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0156,STR0156,STR0156,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Volume 1"###"Volume 1"###"Volume 1"
					STR0157,STR0157,STR0157,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Qtde de Volumes tipo 1"###"Qtde de Volumes tipo 1"###"Qtde de Volumes tipo 1"
					PesqPict("SC5","C5_VOLUME1"),;//Picture
					'Positivo() .or. Vazio()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','TDI->TDI_STATUS = "1" .and. lIntFat','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDI',Nil,'TDI_PESOL','N',TAMSX3("C5_PESOL")[1],TAMSX3("C5_PESOL")[2],; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0158,STR0158,STR0158,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Peso Líquido"###"Peso Líquido"###"Peso Líquido"
					STR0158,STR0158,STR0158,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Peso Líquido"###"Peso Líquido"###"Peso Líquido"
					PesqPict("SC5","C5_PESOL"),;//Picture
					'Positivo() .or. Vazio()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','TDI->TDI_STATUS = "1" .and. lIntFat','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDI',Nil,'TDI_PBRUTO','N',TAMSX3("C5_PBRUTO")[1],TAMSX3("C5_PBRUTO")[2],; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0159,STR0159,STR0159,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Peso Bruto"###"Peso Bruto"###"Peso Bruto"
					STR0159,STR0159,STR0159,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Peso Bruto"###"Peso Bruto"###"Peso Bruto"
					PesqPict("SC5","C5_PBRUTO"),;//Picture
					'Positivo() .or. Vazio()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','TDI->TDI_STATUS = "1" .and. lIntFat','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDI',Nil,'TDI_TPDEST','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0160,STR0160,STR0160,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Tp. Destin."###"Tp. Destin."###"Tp. Destin."
					STR0161,STR0161,STR0161,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo Destinatário"###"Tipo Destinatário"###"Tipo Destinatário"
					'@!',;//Picture
					'SG530VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0175,STR0175,STR0175,;//Box Port.,Box Esp.,Box Ing. //"1=Fornecedor;2=Cliente"###"1=Fornecedor;2=Cliente"###"1=Fornecedor;2=Cliente"
					'','TDI->TDI_STATUS = "1" .and. lIntFat','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDI',Nil,'TDI_FORNNF','C',TAMSX3("A2_COD")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0162,STR0162,STR0162,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Dest. NF"###"Dest. NF"###"Dest. NF"
					STR0163,STR0163,STR0163,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Destinatário da NF"###"Destinatário da NF"###"Destinatário da NF"
					PesqPict("SA2","A2_COD"),;//Picture
					'SG530VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'FOR',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','TDI->TDI_STATUS = "1" .and. lIntFat','','001','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDI',Nil,'TDI_LOJANF','C',TAMSX3("A2_LOJA")[1],0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0164,STR0164,STR0164,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Loja. Dest."###"Loja. Dest."###"Loja. Dest."
					STR0165,STR0165,STR0165,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Loja Destinat. da NF"###"Loja Destinat. da NF"###"Loja Destinat. da NF"
					PesqPict("SA2","A2_LOJA"),;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','TDI->TDI_STATUS = "1" .and. lIntFat','','002','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'N','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3, {'TDI',Nil,'TDI_NOMDES','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0382,STR0382,STR0382,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Razão Social"###"Razão Social"###"Razão Social"
					STR0383,STR0383,STR0383,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Razão Social da Indústria"###"Razão Social da Indústria"###"Razão Social da Indústria"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG280RELA(M->TDI_TPDEST,M->TDI_FORNNF,M->TDI_LOJANF,"NOME")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'N','','','N','N','N'}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDI',Nil,'TDI_DOC','C',TAMSX3("D3_DOC")[1],TAMSX3("D3_DOC")[2],; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0041,STR0041,STR0041,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Documento"###"Documento"###"Documento"
					STR0166,STR0166,STR0166,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Documento Movimen."###"Documento Movimen."###"Documento Movimen."
					PesqPict("SD3","D3_DOC"),;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','5',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
						               	               			
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDJ - ITENS CARº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3,{ 'TDJ',Nil,'TDJ_FILIAL',"C",02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					"@!",;//Picture
					"" ,;//Valid
					X3_NAOUSADO_USADO,;//Usado
					" " ,;//Relacao
					" ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," ","033"," "})//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{ 'TDJ',Nil,'TDJ_CODCOM',"C",6,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0037,STR0037,STR0037,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Composição"###"Composição"###"Composição"
					STR0167,STR0167,STR0167,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Composição Carga"###"Composição Carga"###"Composição Carga"
					"@!",;//Picture
					"" ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'' ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","S","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "})//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{	'TDJ',Nil,'TDJ_CODOCO','C',nTamTB0,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0029,STR0029,STR0029,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Ocorrência"###"Ocorrência"###"Ocorrência"
					STR0096,STR0096,STR0096,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Ocorrência"###"Código Ocorrência"###"Código Ocorrência"
					'@!',;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDJ',Nil,'TDJ_PESOUT','N',9,2,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0168,STR0168,STR0168,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Peso Util."###"Peso Util."###"Peso Util."
					STR0169,STR0169,STR0169,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Peso Utilizado"###"Peso Utilizado"###"Peso Utilizado"
					"@E 999,999.99",;//Picture
					'',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					' ','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDK - ITENS CARº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3,{ 'TDK',Nil,'TDK_FILIAL',"C",02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					"@!",;//Picture
					"" ,;//Valid
					X3_NAOUSADO_USADO,;//Usado
					" " ,;//Relacao
					" ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," ","033"," "})//PictVar,When,Ini BRW,GRP SXG,Folder
	
	aAdd(aSX3,{ 'TDK',Nil,'TDK_CODCOM',"C",6,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0037,STR0037,STR0037,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Composição"###"Composição"###"Composição"
					STR0167,STR0167,STR0167,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Composição Carga"###"Composição Carga"###"Composição Carga"
					"@!",;//Picture
					"" ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'' ,;//Relacao
					" ",1,X3_OBRIGAT_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","V","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{'TDK',Nil,'TDK_CODVEI','C',nTamDA3,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0044,STR0044,STR0044,;//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Veículo"###"Veículo"###"Veículo"
					STR0176,STR0176,STR0176,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Veículo"###"Código Veículo"###"Código Veículo"
					"@!",;//Picture
					'SG530VAL()' ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'' ,;//Relacao
					'TDM',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					" ","N","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',;//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '})//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	
					
	cComboBox := STR0423//"1=Comum;2=Cavalo;3=Carreta;4=Especial;5=Utilitário"
	aAdd(aSX3,{	'TDK',Nil,'TDK_TIPVEI','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0178,STR0178,STR0178,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Tipo Veículo"###"Tipo Veículo"###"Tipo Veículo"
					STR0178,STR0178,STR0178,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo Veículo"###"Tipo Veículo"###"Tipo Veículo"
					'@!',;//Picture
					'Pertence("12345")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG530REL("M->TDK_TIPVEI")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					cComboBox,cComboBox,cComboBox,;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{ "TDK",Nil,'TDK_PLACA',"C",8,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0179,STR0179,STR0179,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Placa"###"Placa"###"Placa"
					STR0180,STR0180,STR0180,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Placa do Veículo"###"Placa do Veículo"###"Placa do Veículo"
					"@!",;//Picture
					" " ,;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG530REL("M->TDK_PLACA")' ,;//Relacao
					" ",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
					" ","N","V","V"," ",;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ "TDK",Nil,'TDK_NOMVEI',"C",30,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0181,STR0181,STR0181,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Nome Veículo"###"Nome Veículo"###"Nome Veículo"
					STR0181,STR0181,STR0181,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome Veículo"###"Nome Veículo"###"Nome Veículo"
					"@!",;//Picture
					"" ,;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG530REL("M->TDK_NOMVEI")' ,;//Relacao
					"",1,X3_USADO_RESERV," "," ",; //F3,Nivel,Reserv,Check,Trigger
					" ","N","V","V",,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" ","",''," "," "})//PictVar,When,Ini BRW,GRP SXG,Folder
					
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDL - TRANSPORTº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3,{ 'TDL',Nil,'TDL_FILIAL',"C",02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					"@!",;//Picture
					"" ,;//Valid
					X3_NAOUSADO_USADO,;//Usado
					" " ,;//Relacao
					" ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," ","033"," "})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ 'TDL',Nil,'TDL_CODTRA',"C",nTamSA4,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0045,STR0045,STR0045,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Cód. Transp."###"Cód. Transp."###"Cód. Transp."
					STR0045,STR0045,STR0045,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Cód. Transp."###"Cód. Transp."###"Cód. Transp."
					"@!",;//Picture
					"ExistCpo('SA4',M->TDL_CODTRA) .AND. ExistChav('TDL',M->TDL_CODTRA)" ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					"" ,;//Relacao
					"SA4",1,X3_OBRIGAT_RESERV," ","S",;//F3,Nivel,Reserv,Check,Trigger
					" ","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," "," "," "})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ 'TDL',Nil,'TDL_DESTRA','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0424,STR0424,STR0424,; //Tit. Port.,Tit.Esp.,Tit.Ing. "Desc. Trans."###"Desc. Trans."###"Desc. Trans."
					STR0424,STR0424,STR0424,;//Desc. Port.,Desc.Esp.,Desc.Ing."Desc. Trans."###"Desc. Trans."###"Desc. Trans."
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SA4->(VDISP(M->TDL_CODTRA,"SA4->A4_NOME"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SA4->(VDISP(TDL->TDL_CODTRA,"SA4->A4_NOME"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra	

	aAdd(aSX3,{	'TDL',Nil,'TDL_CODLAM','C',nTamTA0,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0048,STR0048,STR0048,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Licença"###"Licença"###"Licença"
					STR0182,STR0182,STR0182,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Codigo Licença Ambiental"###"Codigo Licença Ambiental"###"Codigo Licença Ambiental"
					'@!',;//Picture
					'ExistCpo("TA0",M->TDL_CODLAM) .AND. SG540LAM()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TDL',Nil,'TDL_DESLAM','C',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0050,STR0050,STR0050,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descrição"###"Descrição"###"Descrição"
					STR0051,STR0051,STR0051,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Desc. Licença Ambiental"###"Desc. Licença Ambiental"###"Desc. Licença Ambiental"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TA0->(VDISP(M->TDL_CODLAM,"TA0->TA0_EMENTA"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TA0->(VDISP(TDL->TDL_CODLAM,"TA0->TA0_EMENTA"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TDL',Nil,'TDL_OREMIS','C',12,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0183,STR0183,STR0183,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Órgão Exp."###"Órgão Exp."###"Órgão Exp."
					STR0184,STR0184,STR0184,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Órgão Expedidor"###"Órgão Expedidor"###"Órgão Expedidor"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TA0->(VDISP(M->TDL_CODLAM,"TA0->TA0_OREMIS"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TA0->(VDISP(TDL->TDL_CODLAM,"TA0->TA0_OREMIS"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TDL',Nil,'TDL_DATAVA','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Dt. Validade"###"Dt. Validade"###"Dt. Validade"
					STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data da Validade"###"Data da Validade"###"Data da Validade"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("TA0",M->TDL_CODLAM,1,"TA0->TA0_DTVENC")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("TA0",TDL->TDL_CODLAM,1,"TA0->TA0_DTVENC")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TDL',Nil,'TDL_INMETR','C',nTamTA0,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0185,STR0185,STR0185,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Cert.Inmetro"###"Cert.Inmetro"###"Cert.Inmetro"
					STR0186,STR0186,STR0186,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Certificado do Inmetro"###"Certificado do Inmetro"###"Certificado do Inmetro"
					'@!',;//Picture
					'ExistCpo("TA0",M->TDL_INMETR)',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TDL',Nil,'TDL_DESINM','C',80,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0187,STR0187,STR0187,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Descricao"###"Descricao"###"Descricao"
					STR0188,STR0188,STR0188,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Descricao Certif. Inmetro"###"Descricao Certif. Inmetro"###"Descricao Certif. Inmetro"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'TA0->(VDISP(M->TDL_INMETR,"TA0->TA0_EMENTA"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','TA0->(VDISP(TDL->TDL_INMETR,"TA0->TA0_EMENTA"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TDL',Nil,'TDL_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Status"###"Status"###"Status"
					STR0189,STR0189,STR0189,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Status da Transportadora"###"Status da Transportadora"###"Status da Transportadora"
					'@!',;//Picture
					'PERTENCE("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(Inclui,"1",TDL->TDL_STATUS)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0190,STR0190,STR0190,;//Box Port.,Box Esp.,Box Ing. //"1=Ativa;2=Inativa"###"1=Ativa;2=Inativa"###"1=Ativa;2=Inativa"
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
		
	aAdd(aSX3,{	'TDL',Nil,'TDL_DOCFIL','C',nTamFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0191,STR0191,STR0191,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial Docum"###"Filial Docum"###"Filial Docum"
					STR0192,STR0192,STR0192,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Documento"###"Filial do Documento"###"Filial do Documento"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TDL',Nil,'TDL_DOCTO','C',16,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0041,STR0041,STR0041,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Documento"###"Documento"###"Documento"
					STR0193,STR0193,STR0193,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Documento Relacionado"###"Documento Relacionado"###"Documento Relacionado"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTDM - VEICULOS º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX3,{ 'TDM',Nil,'TDM_FILIAL',"C",02,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0058,STR0058,STR0058,; //Tit. Port.,Tit.Esp.,Tit.Ing. //"Filial"###"Filial"###"Filial"
					STR0059,STR0059,STR0059,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Sistema"###"Filial do Sistema"###"Filial do Sistema"
					"@!",;//Picture
					"" ,;//Valid
					X3_NAOUSADO_USADO,;//Usado
					" " ,;//Relacao
					" ",1,X3_NAOUSADO_RESERV," "," ",;//F3,Nivel,Reserv,Check,Trigger
					" ","N","A","R"," ",;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" "," "," ","033"," "})//PictVar,When,Ini BRW,GRP SXG,Folder					
					
	aAdd(aSX3,{'TDM',Nil,'TDM_CODVEI','C',nTamDA3,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0044,STR0044,STR0044,;//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Veículo"###"Veículo"###"Veículo"
					STR0176,STR0176,STR0176,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Veículo"###"Código Veículo"###"Código Veículo"
					"@!",;//Picture
					'SG550VAL()' ,;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'' ,;//Relacao
					'DA3',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',;//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '})//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				

	aAdd(aSX3,{'TDM',Nil,'TDM_PLACA','C',8,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0179,STR0179,STR0179,;//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Placa"###"Placa"###"Placa"
					STR0180,STR0180,STR0180,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Placa do Veículo"###"Placa do Veículo"###"Placa do Veículo"
					"@!",;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'DA3->(VDISP(M->TDM_CODVEI,"DA3->DA3_PLACA"))' ,;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					"S","S","V","V",'',;//Propri,Browse,Visual,Context,Obrigat
					'',;//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','DA3->(VDISP(TDM->TDM_CODVEI,"DA3->DA3_PLACA"))','','',;//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '})//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
						
	aAdd(aSX3,{'TDM',Nil,'TDM_NOMVEI','C',40,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0194,STR0194,STR0194,;//Tit. Port.,Tit.Esp.,Tit.Ing.  //"Nome"###"Nome"###"Nome"
					STR0181,STR0181,STR0181,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Nome Veículo"###"Nome Veículo"###"Nome Veículo"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'DA3->(VDISP(M->TDM_CODVEI,"DA3->DA3_DESC"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','DA3->(VDISP(TDM->TDM_CODVEI,"DA3->DA3_DESC"))','','',;//PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '})//Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	cComboBox := STR0423//"1=Comum;2=Cavalo;3=Carreta;4=Especial;5=Utilitário"
	aAdd(aSX3,{	'TDM',Nil,'TDM_TPVEIC','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0178,STR0178,STR0178,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Tipo Veículo"###"Tipo Veículo"###"Tipo Veículo"
					STR0178,STR0178,STR0178,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo Veículo"###"Tipo Veículo"###"Tipo Veículo"
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SG550REL("M->TDM_TPVEIC")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					cComboBox,cComboBox,cComboBox,;//Box Port.,Box Esp.,Box Ing.
					'','','SG550REL("M->TDM_TPVEIC",.T.)','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{ 'TDM',Nil,'TDM_CODTRA',"C",nTamSA4,0,;//Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0045,STR0045,STR0045,;//Tit. Port.,Tit.Esp.,Tit.Ing. //"Cód. Transp."###"Cód. Transp."###"Cód. Transp."
					STR0045,STR0045,STR0045,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Cód. Transp."###"Cód. Transp."###"Cód. Transp."
					"@!",;//Picture
					"SG550VAL()" ,;//Valid
					X3_EMUSO_USADO,;//Usado
					"" ,;//Relacao
					"TDL",1,X3_USADO_RESERV," ","S",;//F3,Nivel,Reserv,Check,Trigger
					"S","S","A","R",'',;//Propri,Browse,Visual,Context,Obrigat
					" ",;//VldUser
					" "," "," ",;//Box Port.,Box Esp.,Box Ing.
					" ","SG550WHEN('TDM_CODTRA')"," "," "," "})//PictVar,When,Ini BRW,GRP SXG,Folder

	aAdd(aSX3,{ 'TDM',Nil,'TDM_DESTRA','C',40,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0424,STR0424,STR0424,; //Tit. Port.,Tit.Esp.,Tit.Ing. "Desc. Trans."###"Desc. Trans."###"Desc. Trans."
					STR0424,STR0424,STR0424,;//Desc. Port.,Desc.Esp.,Desc.Ing."Desc. Trans."###"Desc. Trans."###"Desc. Trans."
					'@!',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'SA4->(VDISP(M->TDM_CODTRA,"SA4->A4_NOME"))',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','V',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','SA4->(VDISP(TDM->TDM_CODTRA,"SA4->A4_NOME"))','','',; //PictVar,When,Ini BRW,GRP SXG,Folder		
					'','','','','',''}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TDM',Nil,'TDM_CRLV','C',nTamTA0,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0197,STR0197,STR0197,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"CRLV"###"CRLV"###"CRLV"
					STR0198,STR0198,STR0198,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código CRLV"###"Código CRLV"###"Código CRLV"
					'@!',;//Picture
					'SG550VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TA0',1,X3_OBRIGAT_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TDM',Nil,'TDM_DTCRLV','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Dt. Validade"###"Dt. Validade"###"Dt. Validade"
					STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data da Validade"###"Data da Validade"###"Data da Validade"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("TA0",M->TDM_CRLV,1,"TA0->TA0_DTVENC")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("TA0",TDM->TDM_CRLV,1,"TA0->TA0_DTVENC")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
									
	aAdd(aSX3,{	'TDM',Nil,'TDM_CIV','C',nTamTA0,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0199,STR0199,STR0199,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"CIV"###"CIV"###"CIV"
					STR0200,STR0200,STR0200,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código CIV"###"Código CIV"###"Código CIV"
					'@!',;//Picture
					'SG550VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TDM',Nil,'TDM_DTCIV','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Dt. Validade"###"Dt. Validade"###"Dt. Validade"
					STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data da Validade"###"Data da Validade"###"Data da Validade"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("TA0",M->TDM_CIV,1,"TA0->TA0_DTVENC")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("TA0",TDM->TDM_CIV,1,"TA0->TA0_DTVENC")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	aAdd(aSX3,{	'TDM',Nil,'TDM_CIPP','C',nTamTA0,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0201,STR0201,STR0201,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"CIPP"###"CIPP"###"CIPP"
					STR0202,STR0202,STR0202,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código CIPP"###"Código CIPP"###"Código CIPP"
					'@!',;//Picture
					'SG550VAL()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TA0',1,X3_USADO_RESERV,'','S',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TDM',Nil,'TDM_DTCIPP','D',8,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0052,STR0052,STR0052,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Dt. Validade"###"Dt. Validade"###"Dt. Validade"
					STR0053,STR0053,STR0053,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Data da Validade"###"Data da Validade"###"Data da Validade"
					'99/99/9999',;//Picture
					'',;//Valid
					X3_EMUSO_USADO,;//Usado
					'NGSEEK("TA0",M->TDM_CIPP,1,"TA0->TA0_DTVENC")',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','V','V','',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','NGSEEK("TA0",TDM->TDM_CIPP,1,"TA0->TA0_DTVENC")','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra				
	
	aAdd(aSX3,{	'TDM',Nil,'TDM_STATUS','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0090,STR0090,STR0090,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Status"###"Status"###"Status"
					STR0203,STR0203,STR0203,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Status do Veículo"###"Status do Veículo"###"Status do Veículo"
					'@!',;//Picture
					'Pertence("12")',;//Valid
					X3_EMUSO_USADO,;//Usado
					'If(Inclui,"1",TDM->TDM_STATUS)',;//Relacao
					'',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0204,STR0204,STR0204,;//Box Port.,Box Esp.,Box Ing. //"1=Ativo;2=Inativo"###"1=Ativo;2=Inativo"###"1=Ativo;2=Inativo"
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
				
	aAdd(aSX3,{	'TDM',Nil,'TDM_DOCFIL','C',nTamFil,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0191,STR0191,STR0191,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Filial Docum"###"Filial Docum"###"Filial Docum"
					STR0192,STR0192,STR0192,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Filial do Documento"###"Filial do Documento"###"Filial do Documento"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','033','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
	
	aAdd(aSX3,{	'TDM',Nil,'TDM_DOCTO','C',16,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0041,STR0041,STR0041,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Documento"###"Documento"###"Documento"
					STR0193,STR0193,STR0193,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Documento Relacionado"###"Documento Relacionado"###"Documento Relacionado"
					'@!',;//Picture
					'',;//Valid
					X3_NAOUSADO_USADO,;//Usado
					'',;//Relacao
					'',1,X3_NAOUSADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'S','N','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
																									
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºDELETA CAMPOS  º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek("TB6_PROD")
		RecLock("SX3",.F.)
		dbDelete()
		MsUnlock("SX3")
	Endif
	If dbSeek("TB6_NOMPRO")
		RecLock("SX3",.F.)
		dbDelete()
		MsUnlock("SX3")
	Endif
	If dbSeek("TB6_UM")
		RecLock("SX3",.F.)
		dbDelete()
		MsUnlock("SX3")
	Endif
	If dbSeek("TB6_SIGLA")
		RecLock("SX3",.F.)
		dbDelete()
		MsUnlock("SX3")
	Endif
	If dbSeek("TB6_ORIGEM")
		RecLock("SX3",.F.)
		dbDelete()
		MsUnlock("SX3")
	Endif
	
	dbSelectArea("SX7")
	dbSetOrder(1)
	If dbSeek("TBA_FORNEC")
		RecLock("SX7",.F.)
		dbDelete()
		MsUnlock("SX7")	
	Endif
	If dbSeek("TCP_FORNEC")
		RecLock("SX7",.F.)
		dbDelete()
		MsUnlock("SX7")	
	Endif
	If dbSeek("TB5_FORNEC001")
		RecLock("SX7",.F.)
		dbDelete()
		MsUnlock("SX7")	
	Endif
	If dbSeek("TB5_FORNEC002")
		RecLock("SX7",.F.)
		dbDelete()
		MsUnlock("SX7")	
	Endif
	If dbSeek("TB5_FORNEC003")
		RecLock("SX7",.F.)
		dbDelete()
		MsUnlock("SX7")	
	Endif
	If dbSeek("TB5_LOJA  001")
		RecLock("SX7",.F.)
		dbDelete()
		MsUnlock("SX7")	
	Endif
	If dbSeek("TB5_LOJA  002")
		RecLock("SX7",.F.)
		dbDelete()
		MsUnlock("SX7")	
	Endif
	If dbSeek("TB5_LOJA  003")
		RecLock("SX7",.F.)
		dbDelete()
		MsUnlock("SX7")	
	Endif
		
	dbSelectArea("SIX")
	dbSetOrder(1)
	If dbSeek("TB64") .and. AllTrim(SIX->CHAVE) == "TB6_FILIAL+TB6_CODTIP+TB6_DESCRI+TB6_TIPO+TB6_SIGLA+TB6_STATUS+TB6_ORIGEM"
		RecLock("SIX",.F.)
		dbDelete()
		MsUnlock("SIX")
	Endif
	
	dbSelectArea("SX7")
	dbSetOrder(1)
	If dbSeek("TB6_PROD  001")
		RecLock("SX7",.F.)
		dbDelete()
		MsUnlock("SX7")
	Endif
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO HELPº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aHelp,{"TAX_DENSID",STR0205}) //"Informe a densidade do resíduo.(kg/m3)"

	aAdd(aHelp,{"TB0_QTDDES",STR0206})	 //"Indica a quantidade do Resíduo utilizada para realizar as Composições de Carga."
	aAdd(aHelp,{"TB0_QTDRED",STR0207})	 //"Indica a quantidade destinada do Resíduo da ocorrência ao Receptor final."

	aAdd(aHelp,{"TB5_CODIGO",STR0208}) //"Código do Receptor de Resíduos."
	aAdd(aHelp,{"TB5_TPRECE",STR0209}) //"Tipo do Receptor de Resíduos. 1=Fornecedor;2=Cliente"
	aAdd(aHelp,{"TB5_CODLAM",STR0210}) //"Código da Licença Ambiental de Operação do Receptor."
	aAdd(aHelp,{"TB5_DESLAM",STR0211}) //"Descrição da Licença Ambiental de Operação do Receptor."
	aAdd(aHelp,{"TB5_DATAVA",STR0212}) //"Data da validade da Licença Ambiental de Operação do Receptor."

	aAdd(aHelp,{"TC4_CODIGO",STR0208}) //"Código do Receptor de Resíduos."

	aAdd(aHelp,{"TBA_CODREC",STR0208}) //"Código do Receptor de Resíduos."

	aAdd(aHelp,{"TCP_CODREC",STR0208})	 //"Código do Receptor de Resíduos."
		
	aAdd(aHelp,{"TDB_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TDB_DEPTO" ,STR0214}) //"Informe o código da Localização na Estrutura Organizacional. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDB_CODIGO",STR0215}) //"Informe o código que caracteriza o ponto de coleta."
	aAdd(aHelp,{"TDB_DESCRI",STR0216}) //"Informe a descrição do ponto de coleta."
	aAdd(aHelp,{"TDB_BITMAP",STR0217}) //"Informe uma imagem do ponto de coleta."

	aAdd(aHelp,{"TBW_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TBW_CODTIP",STR0218}) //"Código do Tipo Destinção."
	aAdd(aHelp,{"TBW_TIPO"  ,STR0219}) //"Tipo de Destinação."
	aAdd(aHelp,{"TBW_CODPRO",STR0220}) //"Código do produto que poderá ser utilizado como coletor de resíduos."
	aAdd(aHelp,{"TBW_NOMPRO",STR0221}) //"Nome do produto que poderá ser utilizado como coletor de resíduos."
	
	aAdd(aHelp,{"TDC_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TDC_CODFMR",STR0222}) //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDC_DATA"  ,STR0223}) //"Informe a data de geração da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDC_DEPTO" ,STR0214}) //"Informe o código da Localização na Estrutura Organizacional. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDC_DESDEP",STR0224}) //"Descrição da Localização da Estrutura Organizacional."
	aAdd(aHelp,{"TDC_CODPNT",STR0225}) //"Informe o código do ponto de coleta. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDC_DESCRI",STR0226}) //"Descrição do ponto de coleta."
	aAdd(aHelp,{"TDC_CODRES",STR0227}) //"Informe o código do Resíduo gerado. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDC_DESCRE",STR0228}) //"Descrição do Resíduo gerado."
	aAdd(aHelp,{"TDC_RESPON",STR0229}) //"Login do usuário que fez a inclusão da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDC_NOMRES",STR0230}) //"Nome do usuário que fez a inclusão da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDC_MMOBS"	,STR0231}) //"Informe observações pertinentes a Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDC_OBSERV",STR0231}) //"Informe observações pertinentes a Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDC_STATUS",STR0232}) //"Informe o Status referente a Ficha de Movimentação de Resíduos. 1=Ponto de Coleta;2=Área de Pesagem;3=Armazém;4=Não Conforme;5=Cancelada;6=Reaberta;7=Destinado"
	aAdd(aHelp,{"TDC_LIBRES",STR0233}) //"Verifica se libera a Ficha de Movimentação de Resíduos mesmo com Não conformidades. 1=Sim;2=Não"
	aAdd(aHelp,{"TDC_MMNC"	,STR0234}) //"Informe observações pertinentes a não conformidade encontrada Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDC_DESCNC",STR0234}) //"Informe observações pertinentes a não conformidade encontrada Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDC_FNC"   ,STR0235}) //"Código da Ficha de Não Conformidade gerada pela Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDC_CODOCO",STR0236}) //"Código da Ocorrência de Resíduos gerada pela Ficha de Movimentação de Resíduos."

	aAdd(aHelp,{"TDD_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TDD_CODFMR",STR0222}) //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDD_SEQUEN",STR0237}) //"Código da Sequência do Acondicionamento+Coletor na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDD_ACONDI",STR0238}) //"Informe o código do acondicionamento dado ao coletor. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDD_DESCAC",STR0239}) //"Descrição do acondicionamento."
	aAdd(aHelp,{"TDD_COLET" ,STR0240}) //"Informe o código do coletor utilizado para armazenar o resíduo. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDD_DESCCO",STR0241}) //"Descrição do coletor."
	aAdd(aHelp,{"TDD_UNICOL",STR0242}) //"Unidade de medida do coletor."
	aAdd(aHelp,{"TDD_PESO"  ,STR0243}) //"Informe o peso do resíduo armazenado no coletor."
	aAdd(aHelp,{"TDD_UNIRES",STR0244}) //"Unidade de medida do Resíduo."

	aAdd(aHelp,{"TDE_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TDE_CODFMR",STR0222}) //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDE_MAT"   ,STR0245}) //"Informe a matrícula do funcionário responsável pela Ficha de Movimentação de Resíduos. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDE_NOME"  ,STR0246}) //"Nome do funcionário responsável pela Ficha de Movimentação de Resíduos."
	
	aAdd(aHelp,{"TDF_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TDF_CODFMR",STR0222}) //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_DTALT" ,STR0247}) //"Data de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_HRALT" ,STR0248}) //"Hora de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_USUALT",STR0249}) //"Usuário que efetuou a alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_NOMUSU",STR0250}) //"Nome do Usuário que efetuou a alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_DATA"  ,STR0223}) //"Informe a data de geração da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_DEPTO" ,STR0214}) //"Informe o código da Localização na Estrutura Organizacional. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDF_DESDEP",STR0224}) //"Descrição da Localização da Estrutura Organizacional."
	aAdd(aHelp,{"TDF_CODPNT",STR0225}) //"Informe o código do ponto de coleta. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDF_DESCRI",STR0226}) //"Descrição do ponto de coleta."
	aAdd(aHelp,{"TDF_CODRES",STR0227}) //"Informe o código do Resíduo gerado. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDF_DESCRE",STR0228}) //"Descrição do Resíduo gerado."
	aAdd(aHelp,{"TDF_RESPON",STR0229}) //"Login do usuário que fez a inclusão da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_NOMRES",STR0230}) //"Nome do usuário que fez a inclusão da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_MMOBS"	,STR0231}) //"Informe observações pertinentes a Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_OBSERV",STR0231}) //"Informe observações pertinentes a Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_STATUS",STR0232}) //"Informe o Status referente a Ficha de Movimentação de Resíduos. 1=Ponto de Coleta;2=Área de Pesagem;3=Armazém;4=Não Conforme;5=Cancelada;6=Reaberta;7=Destinado"
	aAdd(aHelp,{"TDF_LIBRES",STR0233}) //"Verifica se libera a Ficha de Movimentação de Resíduos mesmo com Não conformidades. 1=Sim;2=Não"
	aAdd(aHelp,{"TDF_MMNC"	,STR0234}) //"Informe observações pertinentes a não conformidade encontrada Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_DESCNC",STR0234}) //"Informe observações pertinentes a não conformidade encontrada Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_FNC"   ,STR0235}) //"Código da Ficha de Não Conformidade gerada pela Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDF_CODOCO",STR0236}) //"Código da Ocorrência de Resíduos gerada pela Ficha de Movimentação de Resíduos."

	aAdd(aHelp,{"TDG_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TDG_CODFMR",STR0222}) //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDG_DTALT" ,STR0247}) //"Data de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDG_HRALT" ,STR0248}) //"Hora de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDG_SEQUEN",STR0237}) //"Código da Sequência do Acondicionamento+Coletor na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDG_ACONDI",STR0238}) //"Informe o código do acondicionamento dado ao coletor. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDG_DESCAC",STR0239}) //"Descrição do acondicionamento."
	aAdd(aHelp,{"TDG_COLET" ,STR0240}) //"Informe o código do coletor utilizado para armazenar o resíduo. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDG_DESCCO",STR0241}) //"Descrição do coletor."
	aAdd(aHelp,{"TDG_UNICOL",STR0242}) //"Unidade de medida do coletor."
	aAdd(aHelp,{"TDG_PESO"  ,STR0243}) //"Informe o peso do resíduo armazenado no coletor."
	aAdd(aHelp,{"TDG_UNIRES",STR0244}) //"Unidade de medida do Resíduo."

	aAdd(aHelp,{"TDH_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TDH_CODFMR",STR0222}) //"Código da Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDH_DTALT" ,STR0247}) //"Data de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDH_HRALT" ,STR0248}) //"Hora de alteração na Ficha de Movimentação de Resíduos."
	aAdd(aHelp,{"TDH_MAT"   ,STR0245}) //"Informe a matrícula do funcionário responsável pela Ficha de Movimentação de Resíduos. Tecla [F3] Disponível."
	aAdd(aHelp,{"TDH_NOME"  ,STR0246}) //"Nome do funcionário responsável pela Ficha de Movimentação de Resíduos."

	aAdd(aHelp,{"TDI_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TDI_CODCOM",STR0251}) //"Código da Composição de Carga."
	aAdd(aHelp,{"TDI_CODRES",STR0252}) //"Informe o código do resíduo do Manifesto de Transporte de Resíduos. Pressione a tecla [F3] para selecionar um resíduo."
	aAdd(aHelp,{"TDI_DESCRE",STR0253}) //"Descrição do resíduo do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_DESEST",STR0254}) //"Estado físico do resíduo do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_DTCOMP",STR0255}) //"Data de realização da Composição da Carga."
	aAdd(aHelp,{"TDI_HRCOMP",STR0256}) //"Hora de realização da Composição da Carga."
	aAdd(aHelp,{"TDI_NUMMTR",STR0257}) //"Número do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_PESOTO",STR0258}) //"Peso total da Composição da Carga."
	aAdd(aHelp,{"TDI_UNIDAD",STR0259}) //"Unidade do peso total da Composição da Carga."
	aAdd(aHelp,{"TDI_PESOBA",STR0260}) //"Peso da Balança do Manifesto De Transporte de Resíduos."
	aAdd(aHelp,{"TDI_UNIBAL",STR0261}) //"Unidade do peso da balança do Manifesto De Transporte de Resíduos."
	aAdd(aHelp,{"TDI_STATUS",STR0262}) //"Status do Manifesto De Transporte de Resíduos. 1=Em Elaboração;2=Expedição;3=Finalizado;4=Cancelado"
	aAdd(aHelp,{"TDI_ORIGEM",STR0263}) //"Informe a origem do resíduo para o Manifesto de Transporte de Resíduos. Pressione a tecla [F3] para selecionar uma origem."
	aAdd(aHelp,{"TDI_DESORI",STR0264}) //"Descrição da origem do resíduo do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_PROCED",STR0265}) //"Informe a procedência para o Manifesto de Transporte de Resíduos. Pressione a tecla [F3] para selecionar uma procedência."
	aAdd(aHelp,{"TDI_DESPRO",STR0266}) //"Descrição da procedência do resíduo do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_CODTRA",STR0267}) //"Informe o tratamento/disposição do resíduo para o Manifesto de Transporte de Resíduos. Pressione a tecla [F3] para selecionar um tratamento/disposição."
	aAdd(aHelp,{"TDI_DESTRA",STR0268}) //"Descrição do tratamento do resíduo do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_DTALTE",STR0269}) //"Data da última alteração do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_HRALTE",STR0270}) //"Hora da última alteração do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_EMPGER",STR0271}) //"Código da empresa geradora do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_FILGER",STR0272}) //"Código da filial geradora do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_NOMGER",STR0273}) //"Razão Social da empresa geradora do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_ENDGER",STR0274}) //"Endereço da empresa geradora do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_CIDGER",STR0275}) //"Município da empresa geradora do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_ESTGER",STR0276}) //"Unidade federativa da empresa geradora do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_TELGER",STR0277}) //"Telefone da empresa geradora do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_LICGER",STR0278}) //"Número da licença da empresa geradora do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_RESPEX",STR0279}) //"Responsável pela expedição dos resíduos."
	aAdd(aHelp,{"TDI_NMREEX",STR0280}) //"Nome do Responsável pela expedição dos resíduos."
	aAdd(aHelp,{"TDI_CARGRE",STR0281}) //"Cargo do Responsável pela expedição dos resíduos."
	aAdd(aHelp,{"TDI_DTEGER",STR0282}) //"Data de Entrega do resíduo ao Transportador."
	aAdd(aHelp,{"TDI_TPTRAN",STR0283}) //"Indica quem irá realizar o tipo do transporte do resíduo. 1=Próprio;2=Terceiros"
	aAdd(aHelp,{"TDI_CDTRAN",STR0284}) //"Código do transportador do Manifesto de Transporte de Resíduos. Pressione a tecla [F3] para selecionar um transportador."
	aAdd(aHelp,{"TDI_EMPTRA",STR0285}) //"Código da empresa transportadora do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_FILTRA",STR0286}) //"Código da filial transportadora do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_NOMTRA",STR0287}) //"Empresa/razão social do transportador do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_ENDTRA",STR0288}) //"Endereço do transportador do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_CIDTRA",STR0289}) //"Município do transportador do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_ESTTRA",STR0290}) //"Unidade federativa do transportador do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_TELTRA",STR0291}) //"Telefone do transportador do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_LICTRA",STR0292}) //"Numero da licença do transportador do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_RESPTR",STR0293}) //"Nome do responsável pela empresa de transporte do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_CODMOT",STR0294}) //"Código do motorista que realizará o transporte dos Resíduos."
	aAdd(aHelp,{"TDI_NOMMOT",STR0295}) //"Nome do motorista que realizará o transporte dos Resíduos."
	aAdd(aHelp,{"TDI_DTRTRA",STR0296}) //"Data do Recebimento do resíduo pela Transportadora."
	aAdd(aHelp,{"TDI_CODREC",STR0297}) //"Código do receptor dos resíduos do Manifesto de Transporte de Resíduos. Pressione a tecla [F3] para selecionar um receptor."
	aAdd(aHelp,{"TDI_NOMREC",STR0298}) //"Empresa/razão social do receptor dos resíduos do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_ENDREC",STR0299}) //"Endereço do receptor dos resíduos do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_CIDREC",STR0300}) //"Cidade do receptor dos resíduos do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_ESTREC",STR0301}) //"Unidade federativa do receptor dos resíduos do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_TELREC",STR0302}) //"Telefone do receptor dos resíduos do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_LICREC",STR0303}) //"Número da licença do receptor dos resíduos do Manifesto de Transporte de Resíduos."
	aAdd(aHelp,{"TDI_RESPRE",STR0304}) //"Nome do responsável pelo recebimento dos resíduos."
	aAdd(aHelp,{"TDI_CARGRR",STR0305}) //"Cargo do responsável pelo recebimento dos resíduos."
	aAdd(aHelp,{"TDI_DTEREC",STR0306}) //"Data de Entrega do Resíduo ao Receptor Final."
	aAdd(aHelp,{"TDI_CONPAG",STR0307}) //"Condição de Pagamento a ser preenchida no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_TES"   ,STR0308}) //"TES a ser preenchido no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_NUM"   ,STR0309}) //"Número do Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_PREVEN",STR0310}) //"Preço de Venda do Resíduo a ser preenchido no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_MENNOT",STR0311}) //"Mensagem a ser preenchida no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_MENPAD",STR0312}) //"Mensagem Padrão a ser preenchida no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_DESPAD",STR0313}) //"Descrição da mensagem padrão a ser preenchida no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_ESPEC1",STR0314}) //"Espécie 1 a ser preenchida no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_VOLUM1",STR0315}) //"Volume 1 a ser preenchido no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_PESOL" ,STR0316}) //"Peso líquido a ser preenchido no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_PBRUTO",STR0317}) //"Peso bruto a ser preenchido no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_TPDEST",STR0318}) //"Tipo do Destinatário a ser preenchido no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_FORNNF",STR0319}) //"Código do Destinatário a ser preenchido no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_LOJANF",STR0320}) //"Loja do Destinatário a ser preenchida no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_NOMDES",STR0321}) //"Nome do Destinatário a ser preenchido no Pedido de Venda gerado, quando integrado ao Faturamento."
	aAdd(aHelp,{"TDI_DOC"   ,STR0322}) //"Número do Documento das movimentações geradas, quando integrado ao Estoque."

	aAdd(aHelp,{"TDJ_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TDJ_CODCOM",STR0251}) //"Código da Composição de Carga."
	aAdd(aHelp,{"TDJ_CODOCO",STR0323}) //"Código da Ocorrência de Resíduos."
	aAdd(aHelp,{"TDJ_PESOUT",STR0324}) //"Peso da Ocorrência de Resíduos utilizado pela composição."

	aAdd(aHelp,{"TDK_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TDK_CODCOM",STR0251}) //"Código da Composição de Carga."
	aAdd(aHelp,{"TDK_CODVEI",STR0325}) //"Código do Veículo a ser utilizado para o Transporte."
	aAdd(aHelp,{"TDK_TIPVEI",STR0326}) //"Tipo do Veículo a ser utilizado para o Transporte. 1=Comum;2=Cavalo;3=Carreta;4=Especial;5=Utilitário"
	aAdd(aHelp,{"TDK_PLACA" ,STR0327}) //"Placa do Veículo a ser utilizado para o Transporte."
	aAdd(aHelp,{"TDK_NOMVEI",STR0328}) //"Nome do Veículo a ser utilizado para o Transporte."
	
	aAdd(aHelp,{"TDL_FILIAL",STR0213}) //"Código da Filial do Sistema."
	aAdd(aHelp,{"TDL_CODTRA",STR0329}) //"Código da transportadora."
	aAdd(aHelp,{"TDL_DESTRA",STR0330}) //"Descrição da transportadora."
	aAdd(aHelp,{"TDL_CODLAM",STR0331}) //"Código da licença ambiental da transportadora."
	aAdd(aHelp,{"TDL_DESLAM",STR0332}) //"Descrição da licença ambiental da transportadora."
	aAdd(aHelp,{"TDL_OREMIS",STR0333}) //"Órgão expedidor da licença ambiental da transportadora."
	aAdd(aHelp,{"TDL_DATAVA",STR0334}) //"Data da validade da licença."
	aAdd(aHelp,{"TDL_STATUS",STR0335}) //"Status da transportadora. Indica se a mesma está ativa ou inativa"
	aAdd(aHelp,{"TDL_INMETR",STR0336}) //"Código do certificado do Inmetro."
	aAdd(aHelp,{"TDL_DESINM",STR0337}) //"Descrição do certificado do Inmetro."
	aAdd(aHelp,{"TDL_DOCFIL",STR0338}) //"Filial do documento a ser relacionado."
	aAdd(aHelp,{"TDL_DOCTO" ,STR0339}) //"Código do documento a ser relacionado."

	aAdd(aHelp,{"TDM_FILIAL",STR0340}) //"Filial do Sistema."
	aAdd(aHelp,{"TDM_CODVEI",STR0341}) //"Informe o código do Veículo."
	aAdd(aHelp,{"TDM_PLACA"	,STR0342}) //"Placa do Veículo."
	aAdd(aHelp,{"TDM_NOMVEI",STR0343}) //"Nome do Veículo."
	aAdd(aHelp,{"TDM_TPVEIC",STR0344}) //"Tipo do Veículo. 1=Comum;2=Cavalo;3=Carreta;4=Especial;5=Utilitário"
	aAdd(aHelp,{"TDM_CODTRA",STR0329}) //"Código da transportadora."
	aAdd(aHelp,{"TDM_DESTRA",STR0345}) //"Razão social da transportadora."
	aAdd(aHelp,{"TDM_CRLV"	,STR0346}) //"Código do Certificado de Registro de Licenciamento de Veículo."
	aAdd(aHelp,{"TDM_DTCRLV",STR0347}) //"Data da validade do CRLV."
	aAdd(aHelp,{"TDM_CIV"	,STR0348}) //"Código do documento de Certificação de Inspeção Veicular(CIV)."
	aAdd(aHelp,{"TDM_DTCIV"	,STR0425}) //"Data da validade do CIV."
	aAdd(aHelp,{"TDM_CIPP"	,STR0350}) //"Código de Inspeção para Transporte de Produtos Perigosos."
	aAdd(aHelp,{"TDM_DTCIPP",STR0349}) //"Data da validade do CIPP."
	aAdd(aHelp,{"TDM_STATUS",STR0351}) //"Status do Veículo. Indica se o mesmo está ativo ou inativo."
	aAdd(aHelp,{"TDM_DOCFIL",STR0338}) //"Filial do documento a ser relacionado."
	aAdd(aHelp,{"TDM_DOCTO" ,STR0339}) //"Código do documento a ser relacionado."

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX7 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX7,{"TB5_CODLAM","001","TA0->TA0_EMENTA","TB5_DESLAM","P","S","TA0",1,'xFilial("TA0")+M->TB5_CODLAM',"","S"})
	aAdd(aSX7,{"TB5_CODLAM","002","TA0->TA0_DTVENC","TB5_DATAVA","P","S","TA0",1,'xFilial("TA0")+M->TB5_CODLAM',"","S"})

	aAdd(aSX7,{"TBW_CODPRO","001","SB1->B1_DESC","TBW_NOMPRO","P","S","SB1", 1,'xFilial("SB1")+M->TBW_CODPRO',"","S"})
	
	aAdd(aSX7,{"TDC_CODRES","001","SB1->B1_DESC","TDC_DESCRE","P","S","SB1", 1,'xFilial("SB1")+M->TDC_CODRES',"","S"})
	aAdd(aSX7,{"TDC_DEPTO" ,"001","TAF->TAF_NOMNIV","TDC_DESDEP","P","S","TAF", 8,'xFilial("TAF")+M->TDC_DEPTO',"","S"})
	aAdd(aSX7,{"TDC_CODPNT","001","TDB->TDB_DESCRI","TDC_DESCRI","P","S","TDB", 1,'xFilial("TDB")+M->TDC_DEPTO+M->TDC_CODPNT',"","S"})
	aAdd(aSX7,{"TDE_MAT"   ,"001","QAA->QAA_NOME","TDE_NOME","P","S","QAA", 1,'xFilial("QAA")+M->TDE_MAT',"","S"})
	aAdd(aSX7,{"TDD_ACONDI","001","SUBSTR(TB6->TB6_DESCRI,1,30)","TDD_DESCAC","P","S","TB6", 1,'xFilial("TB6")+M->TDD_ACONDI',"","S"})
	aAdd(aSX7,{"TDD_COLET","001","SUBSTR(SB1->B1_DESC,1,30)","TDD_DESCCO","P","S","SB1", 1,'xFilial("SB1")+M->TDD_COLET',"","S"})
	aAdd(aSX7,{"TDD_COLET","002","SB1->B1_UM","TDD_UNICOL","P","S","SB1", 1,'xFilial("SB1")+M->TDD_COLET',"","S"})
	aAdd(aSX7,{"TDD_COLET","003","SB1->B1_UM","TDD_UNIRES","P","S","SB1", 1,'xFilial("SB1")+M->TDC_CODRES',"","S"})

	aAdd(aSX7,{"TDI_CODRES","001","SB1->B1_DESC","TDI_DESCRE","P","S","SB1", 1,'xFilial("SB1")+M->TDI_CODRES',"","S"})
	aAdd(aSX7,{"TDI_CODRES","002","SB1->B1_UM","TDI_UNIDAD","P","S","SB1", 1,'xFilial("SB1")+M->TDI_CODRES',"","S"})
	aAdd(aSX7,{"TDI_CODRES","003","NGRETSX3BOX('TAX_ESTADO',TAX->TAX_ESTADO)","TDI_DESEST","P","S","TAX",1,'xFilial("TAX")+M->TDI_CODRES',"","S"})
	aAdd(aSX7,{"TDI_ORIGEM","001","X5DESCRI()","TDI_DESORI","P","S","SX5", 1,'xFilial("SX5")+"DV"+M->TDI_ORIGEM',"","S"})
	aAdd(aSX7,{"TDI_PROCED","001","X5DESCRI()","TDI_DESPRO","P","S","SX5", 1,'xFilial("SX5")+"DX"+M->TDI_PROCED',"","S"})
	aAdd(aSX7,{"TDI_CODTRA","001","X5DESCRI()","TDI_DESTRA","P","S","SX5", 1,'xFilial("SX5")+"DY"+M->TDI_CODTRA',"","S"})

	aAdd(aSx7,{"TDI_CDTRAN","001","SA4->A4_NOME","TDI_NOMTRA","P","S","SA4",1,'xFilial("SA4")+M->TDI_CDTRAN',"","S"})
	aAdd(aSx7,{"TDI_CDTRAN","002","SA4->A4_END","TDI_ENDTRA","P","S","SA4",1,'xFilial("SA4")+M->TDI_CDTRAN',"","S"})
	aAdd(aSx7,{"TDI_CDTRAN","003","SA4->A4_MUN","TDI_CIDTRA","P","S","SA4",1,'xFilial("SA4")+M->TDI_CDTRAN',"","S"})
	aAdd(aSx7,{"TDI_CDTRAN","004","SA4->A4_EST","TDI_ESTTRA","P","S","SA4",1,'xFilial("SA4")+M->TDI_CDTRAN',"","S"})
	aAdd(aSx7,{"TDI_CDTRAN","005","SA4->A4_TEL","TDI_TELTRA","P","S","SA4",1,'xFilial("SA4")+M->TDI_CDTRAN',"","S"})
	aAdd(aSx7,{"TDI_CDTRAN","006","TDL->TDL_CODLAM","TDI_LICTRA","P","S","TDL",1,'xFilial("TDL")+M->TDI_CDTRAN',"","S"})
	
	aAdd(aSx7,{"TDI_CODMOT","001","DA4->DA4_NOME","TDI_NOMMOT","P","S","DA4",1,'xFilial("DA4")+M->TDI_CODMOT',"","S"})
	
	aAdd(aSx7,{"TDI_RESPEX","001","QAA->QAA_NOME","TDI_NMREEX","P","S","QAA",1,'xFilial("QAA")+M->TDI_RESPEX',"","S"})
	aAdd(aSx7,{"TDI_RESPEX","002","NGSEEK('QAC',QAA->QAA_CODFUN,1,'QAC_DESC')","TDI_CARGRE","P","S","QAA",1,'xFilial("QAA")+M->TDI_RESPEX',"","S"})

	aAdd(aSX7,{"TDI_MENPAD","001","SM4->M4_DESCR","TDI_DESPAD","P","S","SM4", 1,'xFilial("SM4")+M->TDI_MENPAD',"","S"})

	aAdd(aSX7,{"TDK_CODVEI","001","NGSEEK('DUT',DA3->DA3_TIPVEI,1,'DUT->DUT_CATVEI')","TDK_TIPVEI","P","S","DA3",1,'xFilial("DA3")+M->TDK_CODVEI',"","S"})
	aAdd(aSX7,{"TDK_CODVEI","002","DA3->DA3_PLACA","TDK_PLACA","P","S","DA3",1,'xFilial("DA3")+M->TDK_CODVEI',"","S"})
	aAdd(aSX7,{"TDK_CODVEI","003","DA3->DA3_DESC","TDK_NOMVEI","P","S","DA3",1,'xFilial("DA3")+M->TDK_CODVEI',"","S"})
			
	aAdd(aSx7,{"TDL_CODTRA","001","SA4->A4_NOME","TDL_DESTRA","P","S","SA4",1,'xFilial("SA4")+M->TDL_CODTRA',"","S"})
	aAdd(aSX7,{"TDL_CODLAM","001","TA0->TA0_EMENTA","TDL_DESLAM","P","S","TA0",1,'xFilial("TA0")+M->TDL_CODLAM',"","S"})
	aAdd(aSX7,{"TDL_CODLAM","002","TA0->TA0_OREMIS","TDL_OREMIS","P","S","TA0",1,'xFilial("TA0")+M->TDL_CODLAM',"","S"})
	aAdd(aSX7,{"TDL_CODLAM","003","TA0->TA0_DTVENC","TDL_DATAVA","P","S","TA0",1,'xFilial("TA0")+M->TDL_CODLAM',"","S"})
	aAdd(aSX7,{"TDL_INMETR","001","TA0->TA0_EMENTA","TDL_DESINM","P","S","TA0",1,'xFilial("TA0")+M->TDL_INMETR',"","S"})	

	aAdd(aSX7,{"TDM_CODVEI","001","DA3->DA3_PLACA","TDM_PLACA","P","S","DA3",1,'xFilial("DA3")+M->TDM_CODVEI',"","S"})
	aAdd(aSX7,{"TDM_CODVEI","002","DA3->DA3_DESC","TDM_NOMVEI","P","S","DA3",1,'xFilial("DA3")+M->TDM_CODVEI',"","S"})
	aAdd(aSx7,{"TDM_CODTRA","001","SA4->A4_NOME","TDM_DESTRA","P","S","SA4",1,'xFilial("SA4")+M->TDM_CODTRA',"","S"})
	aAdd(aSX7,{"TDM_CRLV" ,"001","TA0->TA0_DTVENC","TDM_DTCRLV","P","S","TA0",1,'xFilial("TA0")+M->TDM_CRLV',"","S"})
	aAdd(aSX7,{"TDM_CIV" ,"001","TA0->TA0_DTVENC","TDM_DTCIV","P","S","TA0",1,'xFilial("TA0")+M->TDM_CIV',"","S"})
	aAdd(aSX7,{"TDM_CIPP","001","TA0->TA0_DTVENC","TDM_DTCIPP","P","S","TA0",1,'xFilial("TA0")+M->TDM_CIPP',"","S"}) 

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX9 º            	
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aADD(aSX9, {"TA0","   ","TB5","TA0_CODLEG"	,"TB5_CODLAM" ,"S","1","N"," ","S","S"})
	
	aADD(aSX9, {"TB6","   ","TBW","TB6_CODTIP+TB6_TIPO","TBW_CODTIP+TBW_TIPO","S","1","N"," ","S","S"})

	aADD(aSX9, {"TAF","   ","TDB","TAF_CODNIV","TDB_DEPTO","S","1","N"," ","S","S"})

	aADD(aSX9, {"TDB","   ","TDC","TDB_DEPTO+TDB_CODIGO","TDC_DEPTO+TDC_CODPNT","S","1","N"," ","S","S"})
	aADD(aSX9, {"TAX","   ","TDC","TAX_CODRES","TDC_CODRES","S","1","N"," ","S","S"})
	aADD(aSX9, {"QI2","   ","TDC","QI2_FNC"   ,"TDC_FNC"   ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TB0","   ","TDC","TB0_CODOCO","TDC_CODOCO","S","1","N"," ","S","S"})

	aADD(aSX9, {"TDC","   ","TDD","TDC_CODFMR","TDD_CODFMR","S","1","N"," ","S","S"})
	aADD(aSX9, {"TDC","   ","TDE","TDC_CODFMR","TDE_CODFMR","S","1","N"," ","S","S"})
	aADD(aSX9, {"TDC","   ","TDF","TDC_CODFMR","TDF_CODFMR","S","1","N"," ","S","S"})

	aADD(aSX9, {"TB6","   ","TDD","TB6_CODTIP+TB6_TIPO","TDD_ACONDI+'6'","S","1","N"," ","S","S"})	
	aADD(aSX9, {"SB1","   ","TDD","B1_COD","TDD_COLET","S","1","N"," ","S","S"})

	aADD(aSX9, {"QAA","   ","TDE","QAA_MAT","TDE_MAT","S","1","N"," ","S","S"})	
		
	aADD(aSX9, {"TDF","   ","TDG","TDF_CODFMR+TDF_DTALT+TDF_HRALT","TDG_CODFMR+TDG_DTALT+TDG_HRALT","S","1","N"," ","S","S"})
	aADD(aSX9, {"TDF","   ","TDH","TDF_CODFMR+TDF_DTALT+TDF_HRALT","TDH_CODFMR+TDH_DTALT+TDH_HRALT","S","1","N"," ","S","S"})
	
	aADD(aSX9, {"TAX","   ","TDI","TAX_CODRES","TDI_CODRES","S","1","N"," ","S","S"})
	aADD(aSX9, {"SX5","   ","TDI","X5_TABELA+X5_CHAVE","'DV'+TDI_ORIGEM","S","1","N"," ","S","S"})
	aADD(aSX9, {"SX5","   ","TDI","X5_TABELA+X5_CHAVE","'DX'+TDI_PROCED","S","1","N"," ","S","S"})
	aADD(aSX9, {"SX5","   ","TDI","X5_TABELA+X5_CHAVE","'DY'+TDI_CODTRA","S","1","N"," ","S","S"})
	aADD(aSX9, {"TA0","   ","TDI","TA0_CODLEG"	,"TDI_LICGER"   ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"QAA","   ","TDI","QAA_MAT"		,"TDI_RESPEX"   ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TDL","   ","TDI","TDL_CODTRA"	,"TDI_CDTRAN"   ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TA0","   ","TDI","TA0_CODLEG"	,"TDI_LICTRA"   ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"DA4","   ","TDI","DA4_COD"		,"TDI_CODMOT"   ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TB5","   ","TDI","TB5_CODIGO"	,"TDI_CODREC"   ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"SE4","   ","TDI","E4_CODIGO"	,"TDI_CONPAG"   ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"SF4","   ","TDI","F4_CODIGO"	,"TDI_TES"  	,"S","1","N"," ","S","S"})
	aADD(aSX9, {"SC5","   ","TDI","C5_NUM"		,"TDI_NUM"  	,"S","1","N"," ","S","S"})
	aADD(aSX9, {"SM4","   ","TDI","M4_CODIGO"	,"TDI_MENPAD"	,"S","1","N"," ","S","S"})
	aADD(aSX9, {"SD3","   ","TDI","D3_DOC"		,"TDI_DOC"	,"S","1","N"," ","S","S"})
					
	aADD(aSX9, {"TDI","   ","TDJ","TDI_CODCOM"	,"TDJ_CODCOM" ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TB0","   ","TDJ","TB0_CODOCO","TDJ_CODOCO","S","1","N"," ","S","S"})

	aADD(aSX9, {"TDI","   ","TDK","TDI_CODCOM"	,"TDK_CODCOM" ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TDM","   ","TDK","TDM_CODVEI"	,"TDK_CODVEI" ,"S","1","N"," ","S","S"})

	aADD(aSX9, {"SA4","   ","TDL","A4_COD"		,"TDL_CODTRA"   ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TA0","   ","TDL","TA0_CODLEG"	,"TDL_CODLAM"   ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TA0","   ","TDL","TA0_CODLEG"	,"TDL_INMETR"   ,"S","1","N"," ","S","S"})

	aADD(aSX9, {"DA3","   ","TDM","DA3_COD"		,"TDM_CODVEI" ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TDL","   ","TDM","TDL_CODTRA"	,"TDM_CODTRA" ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TA0","   ","TDM","TA0_CODLEG"	,"TDM_CRLV"   ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TA0","   ","TDM","TA0_CODLEG"	,"TDM_CIV"    ,"S","1","N"," ","S","S"})
	aADD(aSX9, {"TA0","   ","TDM","TA0_CODLEG"	,"TDM_CIPP"   ,"S","1","N"," ","S","S"})
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXA º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aSXA := {}
	aAdd(aSXA,{"TDI","1",STR0352,STR0352,STR0352,""}) //"Resíduos"###"Resíduos"###"Resíduos"
	aAdd(aSXA,{"TDI","2",STR0353,STR0353,STR0353,""}) //"Gerador"###"Gerador"###"Gerador"
	aAdd(aSXA,{"TDI","3",STR0354,STR0354,STR0354,""}) //"Transportador"###"Transportador"###"Transportador"
	aAdd(aSXA,{"TDI","4",STR0146,STR0146,STR0146,""}) //"Receptor"###"Receptor"###"Receptor"
	aAdd(aSXA,{"TDI","5",STR0355,STR0355,STR0355,""}) //"Nota Fiscal"###"Nota Fiscal"###"Nota Fiscal"
	
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SXB º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aADD(aSXB,{"TDB","1","01","DB",STR0002	,STR0002,STR0002,"TDB"			}) //"Pontos de Coleta"###"Pontos de Coleta"###"Pontos de Coleta"
	aADD(aSXB,{"TDB","2","01","01",STR0356	,STR0356,STR0356,"   "			}) //"Localização + Código"###"Localização + Código"###"Localização + Código"
	aADD(aSXB,{"TDB","3","01","01",STR0357	,STR0357,STR0357,"#SGA490SXB()"	}) //"Cadastra Novo"###"Cadastra Novo"###"Cadastra Novo"
	aADD(aSXB,{"TDB","4","01","01",STR0068	,STR0068,STR0068,"TDB_DEPTO"	}) //"Localização"###"Localização"###"Localização"
	aADD(aSXB,{"TDB","4","01","02",STR0016	,STR0016,STR0016,"TDB_CODIGO"	}) //"Código"###"Código"###"Código"
	aADD(aSXB,{"TDB","4","01","03",STR0050	,STR0050,STR0050,"TDB_DESCRI"	}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TDB","5","01","  "," "		," "	," "	,"TDB->TDB_CODIGO"})
	aADD(aSXB,{"TDB","6","01","  ",""		,""		,""		,"TDB->TDB_DEPTO == M->TDC_DEPTO"})

	aADD(aSXB,{"TB6COL","1","01","RE",STR0358	,STR0358,STR0358,"TB6"				}) //"Acondicionamentos"###"Acondicionamentos"###"Acondicionamentos"
	aADD(aSXB,{"TB6COL","2","01","01"," "		," "	," "	,"SG510ACTRB()"		})
	aADD(aSXB,{"TB6COL","5","01","  "," "		," "	," "	,"NGRETSXB('TB6->TB6_CODTIP')"	})	

	aADD(aSXB,{"TBWCOL","1","01","RE",STR0359	,STR0359,STR0359,"TBW"					}) //"Coletores"###"Coletores"###"Coletores"
	aADD(aSXB,{"TBWCOL","2","01","01"," "		," "	," "	,"SG510COLTRB()"		})
	aADD(aSXB,{"TBWCOL","5","01","  "," "		," "	," "	,"NGRETSXB('SB1->B1_COD')"	})

	aADD(aSXB,{"TDL","1","01","DB",STR0360	,STR0360,STR0360,"TDL"			}) //"Transportadoras"###"Transportadoras"###"Transportadoras"
	aADD(aSXB,{"TDL","2","01","01",STR0045	,STR0045,STR0045,"   "			}) //"Cód. Transp."###"Cód. Transp."###"Cód. Transp."
	aADD(aSXB,{"TDL","3","01","01",STR0357	,STR0357,STR0357,"01"			}) //"Cadastra Novo"###"Cadastra Novo"###"Cadastra Novo"
	aADD(aSXB,{"TDL","4","01","01",STR0045	,STR0045,STR0045,"TDL_CODTRA"	}) //"Cód. Transp."###"Cód. Transp."###"Cód. Transp."
	aADD(aSXB,{"TDL","4","01","02",STR0050	,STR0050,STR0050,"NGSEEK('SA4',TDL->TDL_CODTRA,1,'SA4->A4_NOME')"}) //"Descrição"###"Descrição"###"Descrição"
	aADD(aSXB,{"TDL","4","01","03",STR0048	,STR0048,STR0048,"TDL_CODLAM"	}) //"Licença"###"Licença"###"Licença"
	aADD(aSXB,{"TDL","5","01","  "," "		," "	," "	,"TDL->TDL_CODTRA"})

	aADD(aSXB,{"TDM","1","01","DB",STR0361	,STR0361,STR0361,"TDM"			}) //"Veículos"###"Veículos"###"Veículos"
	aADD(aSXB,{"TDM","2","01","01",STR0044	,STR0044,STR0044,"   "			}) //"Veículo"###"Veículo"###"Veículo"
	aADD(aSXB,{"TDM","3","01","01",STR0357	,STR0357,STR0357,"01"			}) //"Cadastra Novo"###"Cadastra Novo"###"Cadastra Novo"
	aADD(aSXB,{"TDM","4","01","01",STR0044	,STR0044,STR0044,"TDM->TDM_CODVEI"	}) //"Veículo"###"Veículo"###"Veículo"
	aADD(aSXB,{"TDM","4","01","02",STR0194	,STR0194,STR0194,"NGSEEK('DA3',TDM->TDM_CODVEI,1,'DA3->DA3_DESC')"}) //"Nome"###"Nome"###"Nome"
	aADD(aSXB,{"TDM","4","01","03",STR0179	,STR0179,STR0179,"NGSEEK('DA3',TDM->TDM_CODVEI,1,'DA3->DA3_PLACA')"	}) //"Placa"###"Placa"###"Placa"
	aADD(aSXB,{"TDM","5","01","  "," "		," "	," "	,"TDM->TDM_CODVEI"})
	aADD(aSXB,{"TDM","6","01","  "," "		," "	," "	,"Type('cCodTrans')=='U' .or. (Empty(cCodTrans) .and. Empty(TDM->TDM_CODTRA)) .or. (cCodTrans == TDM->TDM_CODTRA)"})
		
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UPDSGA05FIMºAutor  ³Roger Rodrigues    º Data ³  07/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao corrige base de dados                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UPDSGA05                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UPDSGA05FIM()
Local cCodigo := ""

dbSelectArea("TB5")
dbSetOrder(1)
dbGoTop()
While !eof()
	//Preenche Codigo
	If TB5->(FieldPos("TB5_CODIGO")) > 0
		If Empty(TB5->TB5_CODIGO)
			cCodigo := GETSXENUM("TB5","TB5_CODIGO")
			Reclock("TB5",.F.)
			TB5->TB5_CODIGO := cCodigo
			MsUnlock("TB5")
			ConfirmSX8()
			dbSelectArea("TC4")
			dbSetOrder(1)
			dbSeek(xFilial("TC4",TB5->TB5_FILIAL)+TB5->TB5_FORNEC+TB5->TB5_LOJA)
			While !eof() .and. xFilial("TC4")+TB5->TB5_FORNEC+TB5->TB5_LOJA == TC4->(TC4_FILIAL+TC4_FORNEC+TC4_LOJA)
				If Empty(TC4->TC4_CODIGO)
					Reclock("TC4",.F.)
					TC4->TC4_CODIGO := cCodigo
					MsUnlock("TC4")
				Endif
				dbSelectArea("TC4")
				dbSkip()
			End
		Endif
	Endif
	dbSelectArea("TB5")
	//Preenche com fornecedor
	If TB5->(FieldPos("TB5_TPRECE")) > 0 .and. Empty(TB5->TB5_TPRECE)
		Reclock("TB5",.F.)
		TB5->TB5_TPRECE := "1"
		MsUnlock("TB5")
	Endif
	dbSelectArea("TB5")
	dbSkip()
End

If TB5->(FieldPos("TB5_CODIGO")) > 0 .and. TBA->(FieldPos("TBA_FORNEC")) > 0
	dbSelectArea("TBA")
	dbSetOrder(1)
	dbGoTop()
	While !eof()
		If Empty(TBA->TBA_CODREC)
	        dbSelectArea("TB5")
	        dbSetOrder(1)
	        If dbSeek(xFilial("TB5",TBA->TBA_FILIAL)+TBA->TBA_FORNEC)
		        dbSelectArea("TBA")
				RecLock("TBA",.F.)
				TBA->TBA_CODREC := TB5->TB5_CODIGO
				MsUnlock("TBA")
			Endif
		Endif
		dbSelectArea("TBA")
		dbSkip()
	End
Endif

If TB5->(FieldPos("TB5_CODIGO")) > 0 .and. TCP->(FieldPos("TCP_FORNEC")) > 0
	dbSelectArea("TCP")
	dbSetOrder(1)
	dbGoTop()
	While !eof()
		If Empty(TCP->TCP_CODREC)
	        dbSelectArea("TB5")
	        dbSetOrder(1)
	        If dbSeek(xFilial("TB5",TCP->TCP_FILIAL)+TCP->TCP_FORNEC)
		        dbSelectArea("TCP")
				RecLock("TCP",.F.)
				TCP->TCP_CODREC := TB5->TB5_CODIGO
				MsUnlock("TCP")
			Endif
		Endif
		dbSelectArea("TCP")
		dbSkip()
	End
Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fCriaCodigo ºAutor  ³Roger Rodrigues   º Data ³  08/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria campos de de Codigo no licenciamento                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UPDSGA05                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fCriaCodigo()
Local nX   := 1
Local lAbriu, lRet := .t.
Local cArqIni 	 := ""

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTB5 - LICENCIA º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX2,'TB5')		
	aAdd(aSX3,{	'TB5',Nil,'TB5_CODIGO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0016,STR0016,STR0016,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Código"###"Código"###"Código"
					STR0147,STR0147,STR0147,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Receptor"###"Código Receptor"###"Código Receptor"
					'@!',;//Picture
					'ExistChav("TB5",M->TB5_CODIGO) .and. FreeForUse("TB5")',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'IF(INCLUI,GETSXENUM("TB5","TB5_CODIGO"),TB5->TB5_CODIGO)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	aAdd(aSX3,{	'TB5',Nil,'TB5_TPRECE','C',1,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0362,STR0362,STR0362,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Tp. Receptor"###"Tp. Receptor"###"Tp. Receptor"
					STR0363,STR0363,STR0363,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Tipo de Receptor"###"Tipo de Receptor"###"Tipo de Receptor"
					'@!',;//Picture
					'Pertence("12") .and. SG280LIMPA("TB5_FORNEC",,aLimpa,,,"TB5_FORNEC")',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'If(Inclui,"1",TB5->TB5_TPRECE)',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',X3_X3OBRIG,;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					STR0175,STR0175,STR0175,;//Box Port.,Box Esp.,Box Ing. //"1=Fornecedor;2=Cliente"###"1=Fornecedor;2=Cliente"###"1=Fornecedor;2=Cliente"
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTC4 - LICENCIAMº
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX2,'TC4')
	aAdd(aSX3,{	'TC4',Nil,'TC4_CODIGO','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0016,STR0016,STR0016,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Código"###"Código"###"Código"
					STR0147,STR0147,STR0147,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Receptor"###"Código Receptor"###"Código Receptor"
					'@!',;//Picture
					'ExistCpo("TB5",M->TC4_CODIGO)',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','V','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTBA - TRANSFER º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX2,'TBA')
	aAdd(aSX3,{	'TBA',Nil,'TBA_CODREC','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0146,STR0146,STR0146,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Receptor"###"Receptor"###"Receptor"
					STR0147,STR0147,STR0147,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Receptor"###"Código Receptor"###"Código Receptor"
					'@!',;//Picture
					'ExistCpo("TB5",M->TBA_CODREC) .and. Sg190Lic()',;//Valid
					X3_EMUSO_USADO,;//Usado
					'',;//Relacao
					'TB5',1,X3_USADO_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºTCP - EXPEDICAO º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	aAdd(aSX2,'TCP')
	aAdd(aSX3,{	'TCP',Nil,'TCP_CODREC','C',6,0,; //Alias,Ordem,Campo,Tipo,Tamanho,Decimais
					STR0146,STR0146,STR0146,; //Tit. Port.,Tit.Esp.,Tit.Ing.  //"Receptor"###"Receptor"###"Receptor"
					STR0147,STR0147,STR0147,;//Desc. Port.,Desc.Esp.,Desc.Ing. //"Código Receptor"###"Código Receptor"###"Código Receptor"
					'@!',;//Picture
					'ExistCpo("TB5",M->TCP_CODREC) .and. SGA420Tran()',;//Valid
					X3_NAOALTERA_USADO,;//Usado
					'',;//Relacao
					'TB5',1,X3_OBRIGAT_RESERV,'','',;//F3,Nivel,Reserv,Check,Trigger
					'','S','A','R',' ',;//Propri,Browse,Visual,Context,Obrigat
					'',;	//VldUser
					'','','',;//Box Port.,Box Esp.,Box Ing.
					'','Inclui','','','',; //PictVar,When,Ini BRW,GRP SXG,Folder
					'','','','',' ',' '}) //Pyme,CondSQL,ChkSQL,IdxSrv,Ortogra
					
	//Cria campos no SX3
	StaticCall(NGCRIAUPD,UpdAtuSX3)
	If Type("aSX3Log") == "A"
		aSX3Log21 := aSX3Log
	Endif

	//Atualiza Base
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Destrava todos os registros ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsUnlockAll()
	
	nRecnoSM0 := SM0->(RECNO())

	lOpen := .T.
	cErro := ""
	__SetX31Mode(.F.)
	For nX := 1 to Len(aSX2)
		cAliasAlt := aSX2[nX]
		
		dbSelectArea("SX2")
		dbSetOrder(1)
		If dbSeek(cAliasAlt)
			cArqIni     := AllTrim(SX2->X2_ARQUIVO)
		Endif
         
		//Fecha a tabela se estiver sendo utilizada
		lAbriu := .F.
		If Select(cAliasAlt) > 0
			lAbriu := .T.
			dbSelecTArea(aSX2[nx])
			dbCloseArea()
		EndIf
		
		X31UpdTable(aSX2[nX])
		If __GetX31Error()
			NGUpdObserv(STR0364 + cArqIni + CRLF + ; //"Não foi possível atualizar no banco de dados tabela "
							STR0365 + CRLF,.f.) //"Favor atualizar tabela manualmente."
			lRet := .f.
		ElseIf !lAbriu
			dbSelectArea(aSX2[nx])
			dbCloseArea()
		EndIf
	Next nX
	UPDSGA05FIM()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fSGA05FIM ºAutor  ³Roger Rodrigues     º Data ³  08/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Finaliza Update                                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³UPDSGA05                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fSGA05FIM()
Local i
//Reordena campos
NGSX3ORDER("TB5_CODIGO","TB5","TB5_FILIAL",,.T.)
NGSX3ORDER("TB5_TPRECE","TB5","TB5_FORNEC",,.F.)
NGSX3ORDER("TC4_CODIGO","TC4","TC4_FILIAL",,.T.)
NGSX3ORDER("TBA_CODREC","TBA","TBA_DESFOR",,.F.)
NGSX3ORDER("TCP_CODREC","TCP","TCP_DESFOR",,.F.)
//Adiciona Log
If Type("aSX3Log") == "A" .and. Len(aSX3Log21) > 0
	For i:=1 to Len(aSX3Log21)
		aAdd(aSX3Log, aSX3Log21[i])
	Next i
Endif
Return .T.
