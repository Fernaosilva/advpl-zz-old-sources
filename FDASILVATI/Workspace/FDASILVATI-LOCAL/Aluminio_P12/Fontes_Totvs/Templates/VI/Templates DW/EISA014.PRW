//#Include "rwmake.ch"
#include "topconn.ch"
#include "tbiConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡ao    ³ EISA014   ³ Autor  ³ Douglas de Oliveira         ³ 05/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Criacao de template para o modulo SIGACOM                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Obs.      ³1.Este programa ira gerar um arquivo COMPRAS                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGAEIS - Template                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function EISA014(_aParam)

Private cPerg     := "EISA14"
Private _cIndex   := CriaTrab(NIL,.F.)
Private _nEmp     := 0
Private _lMenu    := .F.
Private _cArquivo := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de "start" da rotina via menu ou agendamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _aParam == Nil  //Via Menu
   _lMenu   := .T.
	_aParam := {}
	AAdd(_aParam,SM0->M0_CODIGO)
	AAdd(_aParam,SM0->M0_CODFIL)
	AAdd(_aParam,"19800101")
//	WfPrepEnv(_aParam[1],_aParam[2],,"EISA014")
Else   // Via Job                                           
	Prepare Environment Empresa _aParam[1] Filial _aParam[2] 
EndIf

//ChkTemplate("VICOMPRA")  //Não existe liberação

_cArquivo := "EISA014"

If _lMenu
	ValidPerg()
	If !Pergunte(cPerg,.T.)
		Return
	EndIf
//	_cArquivo := mv_par03
	Processa({||TPLC01a()} ,"Template analise de compras EIS ")
Else         
   mv_par01 := Ctod(_aParam[3])
   mv_par02 := dDatabase
   U_CONSOLE("Template analise de compras EIS "+_cArquivo,"CONSOLE.LOG")	
   TPLC01a()
EndIf

If !_lMenu
	U_CONSOLE("Termino da importacao de informacoes para para o cubo"+_cArquivo,"CONSOLE.LOG")	
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao    ³ TPLC01a ³ Autor  ³ Douglas de Oliveira         ³ 05/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Processa informacoes para o CUBO                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGAEIS 												               |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TPLC01a()

_dDataIni := mv_par01
_dDataFin := mv_par02
//_cArquivo := Upper(Rtrim(mv_par03))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o diretorio de trabalho do EIS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeDir(AllTrim(GetMv("MV_EISDIR")))

_aCampos    := {}
//AAdd(_aCampos, {"EMPRESA"  ,"C",02,0})
//_aTamSX3   := TamSx3("C7_FILIAL")
//AAdd(_aCampos, {"FILIAL"    ,"C",_aTamSX3[1],_aTamSX3[2]})
_aTamSX3   := TamSx3("C7_USER")
AAdd(_aCampos, {"CODUSR"   ,"C",_aTamSX3[1],_aTamSX3[2]})
AAdd(_aCampos, {"NOMUSR"   ,"C",20,0})
_aTamSX3   := TamSx3("C7_COND")
AAdd(_aCampos, {"COND"    ,"C",_aTamSX3[1],_aTamSX3[2]})
//_aTamSX3   := TamSx3("E4_DESCRI")
//AAdd(_aCampos, {"DESCCOND"    ,"C",_aTamSX3[1],_aTamSX3[2]})
_aTamSX3   := TamSx3("C7_EMISSAO")
AAdd(_aCampos, {"EMISSAO"    ,"D",_aTamSX3[1],_aTamSX3[2]})
_aTamSX3   := TamSx3("C7_NUM")
AAdd(_aCampos, {"NUMPED"    ,"C",_aTamSX3[1],_aTamSX3[2]})
_aTamSX3   := TamSx3("B1_COD")
AAdd(_aCampos, {"CODPROD"    ,"C",_aTamSX3[1],_aTamSX3[2]})
//_aTamSX3   := TamSx3("B1_DESC")
//AAdd(_aCampos, {"DESCPROD"    ,"C",_aTamSX3[1],_aTamSX3[2]})
_aTamSX3   := TamSx3("B1_GRUPO")
AAdd(_aCampos, {"GRUPO"    ,"C",_aTamSX3[1],_aTamSX3[2]})
_aTamSX3   := TamSx3("A2_COD")
AAdd(_aCampos, {"CODFOR"     ,"C",_aTamSX3[1],_aTamSX3[2]})
_aTamSX3   := TamSx3("A2_LOJA")
AAdd(_aCampos, {"LOJAFOR"    ,"C",_aTamSX3[1],_aTamSX3[2]})
//_aTamSX3   := TamSx3("A2_NREDUZ")
//AAdd(_aCampos, {"NOMFOR"     ,"C",_aTamSX3[1],_aTamSX3[2]})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Unidades medidas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(_aCampos, {"UM1"        ,"C",02, 0})
AAdd(_aCampos, {"UM2"        ,"C",02, 0})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quantidade e valores pedidos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(_aCampos, {"VALOR_PED" ,"N",12, 2})
AAdd(_aCampos, {"QUANT_PED" ,"N",12, 2})
AAdd(_aCampos, {"QTSEG_PED" ,"N",12, 2})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quantidade e valores entregues ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(_aCampos, {"DATA_ENT"  ,"D",08, 0})
AAdd(_aCampos, {"VALOR_ENT" ,"N",12, 2})
AAdd(_aCampos, {"QUANT_ENT" ,"N",12, 2})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quantidade e valores residuos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(_aCampos, {"VALOR_RES" ,"N",12, 2})
AAdd(_aCampos, {"QUANT_RES" ,"N",12, 2})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quantidade e valores em estoque ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(_aCampos, {"VALOR_EST" ,"N",12, 2})
AAdd(_aCampos, {"QUANT_EST" ,"N",12, 2})
AAdd(_aCampos, {"QTSEG_EST" ,"N",12, 2})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dif dias - Prazo medio entrega ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(_aCampos, {"DIFDIA" ,"N",12, 0})

#IFDEF TOP
	If TCCanOpen(_cArquivo)
		TCDelFile(_cArquivo)
		dbCreate(_cArquivo,_aCampos,"TOPCONN")
	Else
		dbCreate(_cArquivo,_aCampos,"TOPCONN")
	EndIf
	dbUseArea(.T.,"TOPCONN",_cArquivo,"TRB")
#ELSE
	Ferase(_cArquivo)
	_cChave := "NUMPED+DTOS(EMISSAO)"
    dbCreate(_cArquivo,_aCampos,"DBFCDXADS")	
	dbUseArea(.T.,,_cArquivo,"TRB",.F.,.F.)
	IndRegua("TRB",_cArquivo,_cChave,,,"Selecionando Registros ... ",.F.)
	dbGotop()
#ENDIF

_dInicio := MsDate()
_cHora   := Time()

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³ Empresas ³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SM0")
dbSetOrder(1)
dbSeek(cEmpAnt)
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Empresas e filiais pre-estabelecidas para o CUBO ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cEmpFil := cFilial //GetMv("MV_FILPROC")

dbSelectArea("SM0")
dbSetOrder(1)
dbGotop()
_nEmp := 0
While ! Eof() .And. SM0->M0_CODIGO == cEmpAnt
	_nEmp++
	If SM0->M0_CODIGO+SM0->M0_CODFIL $ _cEmpFil
		cFilAnt := SM0->M0_CODFIL
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa informacoes para o CUBO ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TPLC01b()
	dbSelectArea("SM0")
	dbSkip()
EndDo
*/           
TPLC01b()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha areas e apaga arquivo de indices temporarios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()

#IFNDEF TOP
	Ferase(_cArquivo+OrdBagExt())
//	dbSelectArea("TRB")
//	dbCloseArea()
	Ferase(_cIndex+OrdBagExt())
#ENDIF
ConOut("Template de Compras finalizado.")
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao    ³ TPLC01b  ³ Autor  ³ Douglas de Oliveira         ³ 05/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Executa o processamento p/ cada filial selecionada         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGAEIS 												               |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TPLC01b()

#IFDEF TOP
	_cQuery1 := ""
	_cQuery1 := "SELECT C7_FILIAL,C7_NUM,C7_EMISSAO,C7_PRODUTO,C7_QUANT,C7_QUJE,C7_USER,"
	_cQuery1 += "C7_RESIDUO,C7_COND,C7_UM,C7_SEGUM,C7_QTSEGUM,C7_TOTAL,C7_PRECO, "
	_cQuery1 += "C7_FORNECE,C7_LOJA,C7_LOCAL "
	_cQuery1 += "FROM "+RetSqlName("SC7")+"  "
	_cQuery1 += "WHERE C7_EMISSAO >=  '"+Dtos(mv_par01)+"' "
	_cQuery1 += "AND C7_EMISSAO <=  '"+Dtos(mv_par02)+"' "
	_cQuery1 += "AND C7_FILIAL =  '"+SM0->M0_CODFIL+"' "
	_cQuery1 += "AND D_E_L_E_T_  <> '*'  "
	_cQuery1 := ChangeQuery(_cQuery1)
	//Memowrite("CUBO01.SQL",_cQuery1)
	dbUseArea( .T., "TOPCONN", TcGenQry(,,_cQuery1), "QUERY1", .T., .F. )
	dbSelectArea("QUERY1")
	dbGotop()
#ELSE
 		dbSelectArea("SC7")
		dbSetOrder(1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Indice e filtro especifico ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_cIndex := CriaTrab(NIL,.F.)
		_cChave  := IndexKey( )
		_cFiltro := "DTOS(C7_EMISSAO) >=  '"+DTOS(mv_par01)+"' .And. "
		_cFiltro := _cFiltro+ "DTOS(C7_EMISSAO) <=  '"+DTOS(mv_par02)+"' "
		IndRegua("SC7",_cIndex,_cChave,,_cFiltro,"Selecionando Registros...")
		_nIndex := RetIndex("SC7")
		dbSelectArea("SC7")
		dbSetIndex(_cIndex+OrdBagExt())
		dbSetOrder(_nIndex+1)
		dbGoTop()

// 		dbSelectArea("SC7")
//		dbSetOrder(5)  //Filial + Data
//		dbSeek(xFilial("SC7")+DTOS(mv_par01),.T.)	
#ENDIF

_nReg     := 0
_nVlUnEnt := 0
_nDifDia  := 0

While !Eof()
	
	#IFNDEF TOP
	    if !(C7_EMISSAO >= mv_par01 .AND. C7_EMISSAO <= mv_par02)
	       dbSkip()
	       Loop
	    endif
	#ENDIF 
	
	_nReg++
	IncProc("Proc. filial - "+StrZero(Val(SM0->M0_CODFIL),2)+" - reg "+StrZero(_nReg,6)+" - "+"Cubo: "+_cArquivo)
	
	_aArea01 := GetArea()
	
	#IFDEF TOP
		_cQuery2 := ""
		_cQuery2 := "SELECT D1_FILIAL,D1_EMISSAO,D1_COD,D1_PEDIDO,D1_FORNECE,D1_LOJA,D1_VUNIT FROM "+RetSqlName("SD1")+"  "
		_cQuery2 += "WHERE D1_COD   = '"+QUERY1->C7_PRODUTO+"' "
		_cQuery2 += "AND D1_PEDIDO  = '"+QUERY1->C7_NUM+"' "
		_cQuery2 += "AND D1_FORNECE = '"+QUERY1->C7_FORNECE+"' "
		_cQuery2 += "AND D1_LOJA    = '"+QUERY1->C7_LOJA+"' "
		_cQuery2 += "AND D1_FILIAL  = '"+xFilial("SD1")+"' "
		_cQuery2 += "AND D_E_L_E_T_  <> '*'  "
		_cQuery2 := ChangeQuery(_cQuery2)
		dbUseArea( .T., "TOPCONN", TcGenQry(,,_cQuery2), "QUERY2", .T., .F. )
		dbSelectArea("QUERY2")
		dbGotop()
		_nVlUnEnt := 0
		_nDifDia  := 0
		While !Eof()
			_nVlUnEnt := QUERY2->D1_VUNIT
			_nDifDia  += (STOD(QUERY2->D1_EMISSAO)-STOD(QUERY1->C7_EMISSAO))
			dbSelectArea("QUERY2")
			dbSkip()
		EndDo
		dbSelectArea("QUERY2")
		dbCloseArea()
	#ELSE
 		dbSelectArea("SD1")
		dbSetOrder(1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Indice e filtro especifico ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_cIndex := CriaTrab(NIL,.F.)
		_cChave  := IndexKey( )
		_cFiltro := "D1_COD   = '"+SC7->C7_PRODUTO+"' "
		_cFiltro += ".AND. D1_FORNECE = '"+SC7->C7_FORNECE+"' "
		_cFiltro += ".AND. D1_LOJA    = '"+SC7->C7_LOJA+"' "
		_cFiltro += ".AND. D1_FILIAL  = '"+xFilial("SD1")+"' "
		IndRegua("SD1",_cIndex,_cChave,,_cFiltro,"Selecionando Registros...")
		_nIndex := RetIndex("SD1")
		dbSelectArea("SD1")
		dbSetIndex(_cIndex+OrdBagExt())
		dbSetOrder(_nIndex+1)
		dbGotop()        
		_nVlUnEnt := 0
		_nDifDia  := 0
		While !Eof()
			_nVlUnEnt := SD1->D1_VUNIT
			_nDifDia  += (SD1->D1_EMISSAO - SC7->C7_EMISSAO)
			dbSelectArea("SD1")
			dbSkip()
		EndDo		
/*
 		dbSelectArea("SC7")
		dbSetOrder(1)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Indice e filtro especifico ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		_cIndex := CriaTrab(NIL,.F.)
		_cChave  := IndexKey( )
		_cFiltro := "C7_EMISSAO >=  '"+Dtos(mv_par01)+"' .And. "
		_cFiltro := _cFiltro+ "C7_EMISSAO <=  '"+Dtos(mv_par02)+"' "
		IndRegua("SC7",_cIndex,_cChave,,_cFiltro,"Selecionando Registros...")
		_nIndex := RetIndex("SC7")
		dbSelectArea("SC7")
		dbSetIndex(_cIndex+OrdBagExt())
		dbSetOrder(_nIndex+1)
		dbGotop()
*/		
	#ENDIF
	
	
	#IFDEF TOP
   		RestArea(_aArea01)
		_aSaldo := {}
		_aSaldo := CalcEst(QUERY1->C7_PRODUTO,QUERY1->C7_LOCAL,dDatabase)
	
		dbSelectArea("TRB")
		RecLock("TRB",.T.)
	//	TRB->EMPRESA   := SM0->M0_CODIGO
	//	TRB->FILIAL    := SM0->M0_CODFIL
		TRB->COND      := QUERY1->C7_COND
	//	TRB->DESCCOND  := Posicione("SE4",1,xFilial("SE4")+QUERY1->C7_COND,"E4_DESCRI")
	   TRB->CODUSR    := QUERY1->C7_USER
	   TRB->NOMUSR    := UsrRetName(QUERY1->C7_USER)
		TRB->EMISSAO   := Stod(QUERY1->C7_EMISSAO)
		TRB->NUMPED    := QUERY1->C7_NUM
		TRB->GRUPO     := Posicione("SB1",1,xFilial("SB1")+QUERY1->C7_PRODUTO,"B1_GRUPO")
		TRB->CODPROD   := QUERY1->C7_PRODUTO
	//	TRB->DESCPROD  := Posicione("SB1",1,xFilial("SB1")+QUERY1->C7_PRODUTO,"B1_DESC")
		TRB->CODFOR    := QUERY1->C7_FORNECE
		TRB->LOJAFOR   := QUERY1->C7_LOJA
	//	TRB->NOMFOR    := Posicione("SA2",1,xFilial("SA2")+QUERY1->C7_FORNECE+QUERY1->C7_LOJA,"A2_NREDUZ")
		TRB->UM1       := Posicione("SB1",1,xFilial("SB1")+QUERY1->C7_PRODUTO,"B1_UM")
		TRB->UM2       := Posicione("SB1",1,xFilial("SB1")+QUERY1->C7_PRODUTO,"B1_SEGUM")
		TRB->VALOR_PED := QUERY1->C7_TOTAL
		TRB->QUANT_PED := QUERY1->C7_QUANT
		TRB->QTSEG_PED := QUERY1->C7_QTSEGUM
		TRB->VALOR_ENT := (QUERY1->C7_QUJE * _nVlUnEnt)
		TRB->QUANT_ENT := QUERY1->C7_QUJE
		TRB->VALOR_EST := _aSaldo[1] * Posicione("SB2",1,xFilial("SB2")+QUERY1->C7_PRODUTO,"B2_CM1")
		TRB->QUANT_EST := _aSaldo[1]
		TRB->QTSEG_EST := 0
		TRB->VALOR_RES := IIF(!Empty(QUERY1->C7_RESIDUO),(QUERY1->C7_PRECO*QUERY1->C7_QUANT),0)
		TRB->QUANT_RES := IIF(!Empty(QUERY1->C7_RESIDUO),QUERY1->C7_QUANT,0)
		TRB->DIFDIA    := _nDifDia
		MsUnLock()
	
	#ELSE
   		RestArea(_aArea01)
		_aSaldo := {}
		_aSaldo := CalcEst(SC7->C7_PRODUTO,SC7->C7_LOCAL,dDatabase)
	
		dbSelectArea("TRB")
		RecLock("TRB",.T.)
		TRB->COND      := SC7->C7_COND
  	    TRB->CODUSR    := SC7->C7_USER
	    TRB->NOMUSR    := UsrRetName(SC7->C7_USER)
		TRB->EMISSAO   := SC7->C7_EMISSAO
		TRB->NUMPED    := SC7->C7_NUM
		TRB->GRUPO     := Posicione("SB1",1,xFilial("SB1")+SC7->C7_PRODUTO,"B1_GRUPO")
		TRB->CODPROD   := SC7->C7_PRODUTO
		TRB->CODFOR    := SC7->C7_FORNECE
		TRB->LOJAFOR   := SC7->C7_LOJA
		TRB->UM1       := Posicione("SB1",1,xFilial("SB1")+SC7->C7_PRODUTO,"B1_UM")
		TRB->UM2       := Posicione("SB1",1,xFilial("SB1")+SC7->C7_PRODUTO,"B1_SEGUM")
		TRB->VALOR_PED := SC7->C7_TOTAL
		TRB->QUANT_PED := SC7->C7_QUANT
		TRB->QTSEG_PED := SC7->C7_QTSEGUM
		TRB->VALOR_ENT := (SC7->C7_QUJE * _nVlUnEnt)
		TRB->QUANT_ENT := SC7->C7_QUJE
		TRB->VALOR_EST := _aSaldo[1] * Posicione("SB2",1,xFilial("SB2")+SC7->C7_PRODUTO,"B2_CM1")
		TRB->QUANT_EST := _aSaldo[1]
		TRB->QTSEG_EST := 0
		TRB->VALOR_RES := IIF(!Empty(SC7->C7_RESIDUO),(SC7->C7_PRECO*SC7->C7_QUANT),0)
		TRB->QUANT_RES := IIF(!Empty(SC7->C7_RESIDUO),SC7->C7_QUANT,0)
		TRB->DIFDIA    := _nDifDia
		MsUnLock()
	#ENDIF	

	RestArea(_aArea01)
	dbSkip()
EndDo

#IFDEF TOP
  dbSelectArea("QUERY1")
  dbCloseArea()
#ENDIF
  

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VALIDPERG ³ Autor ³ Microsiga             ³ Data ³ 05/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Verifica as perguntas incluindo-as caso n„o existam        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg
Local cAlias  := Alias(),i,j
cPerg   := PADR(cPerg,6)
//------------ Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aRegs   := {}
If "5.0" $ cVersao
	AADD(aRegs,{cPerg,"01","Data De          ?","mv_ch1","D", 08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","",""})
	AADD(aRegs,{cPerg,"02","Data Ate         ?","mv_ch2","D", 08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","",""})
//	AADD(aRegs,{cPerg,"03","Arquivo          ?","mv_ch3","C", 20,0,0,"G","","mv_par03","","","","","","","","","","","","","","","",""})
EndIf
If "6.09" $ cVersao 
	AADD(aRegs,{cPerg,"01","Data De          ?","","","mv_ch1","D", 08, 0, 0, "G", "", "mv_par01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
	AADD(aRegs,{cPerg,"02","Data Ate         ?","","","mv_ch2","D", 08, 0, 0, "G", "", "mv_par02", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
//	AADD(aRegs,{cPerg,"03","Arquivo          ?","","","mv_ch3","C", 20, 0, 0, "G", "", "mv_par03", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
EndIf
If "7.10" $ cVersao 
	AADD(aRegs,{cPerg,"01","Data De          ?","","","mv_ch1","D", 08, 0, 0, "G", "", "mv_par01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
	AADD(aRegs,{cPerg,"02","Data Ate         ?","","","mv_ch2","D", 08, 0, 0, "G", "", "mv_par02", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
//	AADD(aRegs,{cPerg,"03","Arquivo          ?","","","mv_ch3","C", 20, 0, 0, "G", "", "mv_par03", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""})
EndIf

dbSelectArea("SX1")
dbSetOrder(1)
For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to Len(aRegs[i])
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(cAlias)

Return

User Function Tst_Comp()   
   T_EISA014({'99','01','01/01/06'})
Return .T.

