#include "rwmake.ch"
#include "Topconn.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"

/*
Static Function TstEST2()             
                                          
   If Select("SX6") = 0
     Prepare Environment Empresa "99" Filial "01"   
   Endif
   
   chkfile("SB2")
   chkfile("SB1")
   chkfile("SBM")
   chkfile("SM2")
   chkfile("SB9")
   chkfile("SB6")   
   chkfile("SA1")      
   chkfile("SF4")         
   chkfile("SD2")            
   chkfile("SD1")               
   chkfile("SW7")                  
   chkfile("SW6")                     
   chkfile("SA2")                        

	Private ParamIXB := "01/11/2002"
             
	T_EISEst2()

Return
*/

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥ FunáÖo    ≥ EISEST2  ≥ Autor ≥ Joao Marcelo Selleiro        ≥ 05/11/02 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ DescriáÖo ≥ Estoque de Fechamento  												≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso       ≥ EIS                                                        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Alteracao ≥ Joao Marcelo Selleiro                                      ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Template Function EISEST2(aParams)
Local lMenu := .T.

//----------------------- MONTA PARAMETROS SX6

//aPARAM   := {"MV_EISDIR","C","Especifico EIS","Contem o diretÛrio a ser gerado Dbf's ","para os cubos de EIS","\EIS\"}
//IF !ExisteSX6(aParam[1])
//	SaveMv(aPARAM,"")
//ENDIF

If Select("SX6") = 0                 
  lMenu:=.f.                           
  Prepare Environment Empresa aParams[2] Filial aParams[3]
Endif
   
chkfile("SB2")
chkfile("SB1")
chkfile("SBM")
chkfile("SM2")
chkfile("SB9")
chkfile("SB6")   
chkfile("SA1")      
chkfile("SF4")         
chkfile("SD2")            
chkfile("SD1")               
chkfile("SW7")                  
chkfile("SW6")                     
chkfile("SA2")                        

//----------------------- TELA DE ENTRADA VIA MENU
//lAp5  := IIF('EIS'$FunName(), .T., .F.)

If lMenu //Pelo Menu do Protheus
	cPerg     := 'EISEST2'
//	ValidPerg()
	IF !Pergunte(cPerg,.T.)
		RETURN
	ENDIF
	dEmiDe     := MV_PAR01
ELSE                                                  
    aParam:={}             
    if Len(aParams) > 0 
   	   AAdd(aParam,aParams[1])
  	else
       AADD(aParam, CTOD("01/01/"+STR(YEAR(dDATABASE)-1,4)))  // Emissao de
	ENDIF 
	ConOut(aParam[1])
	dEmiDe     := aParam[1]
ENDIF
dEmiAte    := IIF(EMPTY(GETMV("MV_ULMES")), dDataBase, GETMV("MV_ULMES"))

//---------- TRATAMENTO PARA O PERIODO DE GERACAO DOS DADOS DO SB9 SB6

_aMesAno	:= {}
_nMes		:= MONTH(dEmiDe)
_nAno		:= YEAR(dEmiDe)

_dData	:= CTOD("01/"+STRZERO(_nMes,2)+"/" + STRZERO(_nAno,4))

While _dData < dDataBase
	AADD(_aMesAno, _dData)
	
	_dData 	:= _dData + 31
	_dData	:= CTOD("01/"+STRZERO(MONTH(_dData),2)+"/" + STRZERO(YEAR(_dData),4))
EndDo

AADD(_aMesAno, _dData)

//----------------------- GERA ARQUIVO DBF - EIS

_cDirEIS     := ALLTRIM(GETMV("MV_EISDIR"))
_cArqEIS     := _cDirEIS + "EISEST2"

_aCampos := {}
//Dimensoes
aADD(_aCampos, {"DTREF"      ,"D",08,00}) // Emissao
aADD(_aCampos, {"CODGRUPO"   ,"C",04,00}) // Grupo       
aADD(_aCampos, {"GRUPO"      ,"C",30,00}) // Descricao Grupo       
aADD(_aCampos, {"CODPROD"    ,"C",15,00}) // Produto
aADD(_aCampos, {"PRODUTO"    ,"C",40,00}) // Descricao Produto
aADD(_aCampos, {"CLIFOR"     ,"C",06,00}) // CÛdigo do Fornecedor/Cliente
aADD(_aCampos, {"NOMCLIF"    ,"C",20,00}) // Nome Reduzido Fornecedor/Cliente
aADD(_aCampos, {"CODALM"     ,"C",02,00}) // Almoxarifado ou Tupo Operacao
aADD(_aCampos, {"ALMOX"      ,"C",40,00}) // Descricao Almoxarifado ou Tipo Operacao
aADD(_aCampos, {"MOVIM"      ,"C",40,00}) // Poder 3 ou Saldo Atual

//Indicadores
//SB2
aADD(_aCampos, {"QATU"       ,"N",15,00}) // Qtde Atual
aADD(_aCampos, {"CM1"        ,"N",15,02}) // Valor CM 1
aADD(_aCampos, {"CM2"        ,"N",15,02}) // Valor CM 2

// SW7
aADD(_aCampos, {"Q2ATU"       ,"N",15,00}) // Qtde Atual em Transito
aADD(_aCampos, {"C2M1"        ,"N",15,02}) // Valor CM 1 em Transito
aADD(_aCampos, {"C2M2"        ,"N",15,02}) // Valor CM 2 em Transito

// SB6
aADD(_aCampos, {"Q3ATU"       ,"N",15,00}) // Qtde Atual em Terceiros
aADD(_aCampos, {"C3M1"        ,"N",15,02}) // Valor CM 1 em Terceiros
aADD(_aCampos, {"C3M2"        ,"N",15,02}) // Valor CM 2 em Terceiros

//TOTAL 
aADD(_aCampos, {"QTATU"       ,"N",15,00}) // Qtde Atual Total
aADD(_aCampos, {"CTM1"        ,"N",15,02}) // Valor CM 1 Total
aADD(_aCampos, {"CTM2"        ,"N",15,02}) // Valor CM 2 Total

IF FILE(_cArqEIS+".DBF")
	fERASE(_cArqEIS+".DBF")
ENDIF

DBCreate(_cArqEIS,_aCampos)

DbUseArea(.T.,,_cArqEIS,"EIS")
DBSelectArea("EIS")

//-----------------------  ROTINA DE PROCESSO

dDataIni    := dDataBase
cHoraIni    := Time()
bMsg 			:= {|msg| MsProcTxt(msg)}

MSAguarde({|| EIS_Proc(bMsg)}, "Processando Estoque Fechamento")

EIS->(DBCloseArea())

//----------------------- GERACAO ARQUIVO DE LOG - arqeis
_cFile := _cArqEIS + ".LOG"
IF FILE(_cFile)
	fErase(_cFile)
ENDIF

_CR    := CHR(13) + CHR(10)
_hDL   := fCreate(_cFile, 0)
_cLin := "SIGAEIS - LOG de Registro" + _CR + _CR 									; fWrite(_hdl,_cLin)
_cLin := "Arquivo      : "+ _cArqEIS + ".DBF" + _CR + _CR 						; fWrite(_hdl,_cLin)
_cLin := "Data Ref     : "+ DTOC(dDataBase) + _CR                			; fWrite(_hdl,_cLin)
_cLin := "Hora Inicio  : "+ DTOC(dDataIni) + " as " + cHoraIni + _CR    	; fWrite(_hdl,_cLin)
_cLin := "Hora Termino : "+ DTOC(DATE()) + " as " + TIME() 					; fWrite(_hdl,_cLin)
fClose(_hdl)

//----------------------- ARQUIVO DE VERIFICACAO PARA O EIS
cParam   := "MV_EISEST"
aPARAM   := {CParam,"N","Especifico EIS","Contem o numero de arquivos a ser gerado ","para os importacao dos cubos de EIS","1"}
IF !ExisteSX6(aParam[1])
    SaveMv(aPARAM,"")
ENDIF                         

_nARQ := GETMV(cParam)

FOR _nCtd := 1 TO _nARQ
    _cFile  := _cArqEIS + "." + STRZERO(_nCtd,3)
    _hdl    := fCreate(_cFile,0)
    fClose(_hdl)
Next

ConOut("Estoque 2:Arquivo Gerado")
RETURN

//============================================================================
//----------------------- Processamento
//============================================================================
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±≥ Funcao   ≥ EIS_Proc 				 													≥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static FUNCTION EIS_Proc(bMsg)

RodaSB2()
RodaSB9()
RodaSB6()
RodaSW7()
RETURN

Static Function RodaSB2()

	Pergunte("MTA330",.F.)

	dDataRef := MV_PAR01

  	_cQuery := ""
  	_cQuery += " SELECT"
  	_cQuery += " '" + DTOS(dDataRef) + "' DTREF,"
	_cQuery += " B2_COD						CODPROD,"
	_cQuery += " B1_DESC						PRODUTO,"
	_cQuery += " B1_GRUPO					CODGRUPO,"
	_cQuery += " BM_DESC						GRUPO,"
	_cQuery += " B2_LOCAL					CODALM,"
	_cQuery += " X5A.X5_DESCRI				ALMOX,"
	_cQuery += " '999999'            	CLIFOR,"
	_cQuery += " 'OKIDATA DO BRASIL' 	NOMCLIF,"
	_cQuery += " 'SALDO FECHAMENTO'  	MOVIM,"

	//--------- SALDO ATUAL
	_cQuery += " B2_QFIM 					QATU,"
	_cQuery += " B2_VFIM1					CM1,"
	_cQuery += " B2_VFIM2					CM2," 

	//--------- TOTAIS
	_cQuery += " B2_QFIM 					QTATU,"
	_cQuery += " B2_VFIM1					CTM1,"
	_cQuery += " B2_VFIM2					CTM2" 

  	_cQuery += " FROM " + RetSqlName("SB2") + " SB2 "
  	_cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON (B1_COD = B2_COD AND SB1.D_E_L_E_T_ <> '*')"
  	_cQuery += " INNER JOIN " + RetSqlName("SBM") + " SBM ON (BM_GRUPO = B1_GRUPO AND SBM.D_E_L_E_T_ <> '*')"
  	_cQuery += " LEFT OUTER JOIN " + RetSqlName("SX5") + " X5A ON (X5_TABELA = 'Z2' AND B2_LOCAL = X5_CHAVE AND X5A.D_E_L_E_T_ <> '*')"

	_cQuery += " WHERE SB2.D_E_L_E_T_ <> '*'"
	_cQuery += " AND B2_QFIM <> 0"
  	_cQuery += " ORDER BY CODPROD"

	Eval(bMsg, "Consulta SB2-Estoque")

	_cQuery := ChangeQuery(_cQuery)

	TcQuery _cQuery New Alias "TRB"
	
	_aStruQuery	:= EIS->(dbStruct())
	For nLoop := 1 To Len( _aStruQuery )
			If _aStruQuery[nLoop,2] <> "C"
				TCSetField("TRB",AllTrim(_aStruQuery[nLoop,1]),_aStruQuery[nLoop,2],_aStruQuery[nLoop,3],_aStruQuery[nLoop,4])
			EndIf 										
	Next nLoop

  	DBSelectArea("EIS")
	APPEND FROM "TRB"
	
	TRB->(DBCloseArea())
	RETURN

Static Function RodaSB9()

	//------------- SB9-Estoque de Fechamento

  	_cQuery := ""
  	_cQuery += " SELECT"
  	_cQuery += " B9_DATA 					DTREF,"
	_cQuery += " B9_COD						CODPROD,"
	_cQuery += " B1_DESC						PRODUTO,"
	_cQuery += " B1_GRUPO					CODGRUPO,"
	_cQuery += " BM_DESC						GRUPO,"
	_cQuery += " B9_LOCAL					CODALM,"
	_cQuery += " X5A.X5_DESCRI				ALMOX,"
	_cQuery += " '999999'            	CLIFOR,"
	_cQuery += " 'OKIDATA DO BRASIL' 	NOMCLIF,"
	_cQuery += " 'SALDO FECHAMENTO'	   MOVIM,"

	//--------- SALDO ATUAL
	_cQuery += " B9_QINI 					QATU,"
	_cQuery += " B9_VINI1					CM1,"
	_cQuery += " B9_VINI2					CM2," 

	//--------- TOTAIS
	_cQuery += " B9_QINI 					QTATU,"
	_cQuery += " B9_VINI1					CTM1,"
	_cQuery += " B9_VINI2					CTM2"

  	_cQuery += " FROM " + RetSqlName("SB9") + " SB9 "
  	_cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON (B1_COD = B9_COD AND SB1.D_E_L_E_T_ <> '*')"
  	_cQuery += " INNER JOIN " + RetSqlName("SBM") + " SBM ON (BM_GRUPO = B1_GRUPO AND SBM.D_E_L_E_T_ <> '*')"
  	_cQuery += " LEFT OUTER JOIN " + RetSqlName("SX5") + " X5A ON (X5_TABELA = 'Z2' AND B9_LOCAL = X5_CHAVE AND X5A.D_E_L_E_T_ <> '*')"

	_cQuery += " WHERE SB9.D_E_L_E_T_ <> '*'"
	_cQuery += " AND B9_QINI <> 0"
	_cQuery += " AND B9_DATA >= '" + DTOS(dEmiDe) + "'"  
  	_cQuery += " ORDER BY CODPROD"

	Eval(bMsg, "Consulta SB9-Estoque de Fechamento")

	_cQuery := ChangeQuery(_cQuery)

	TcQuery _cQuery New Alias "TRB"
	
	_aStruQuery	:= EIS->(dbStruct())
	For nLoop := 1 To Len( _aStruQuery )
			If _aStruQuery[nLoop,2] <> "C"
				TCSetField("TRB",AllTrim(_aStruQuery[nLoop,1]),_aStruQuery[nLoop,2],_aStruQuery[nLoop,3],_aStruQuery[nLoop,4])
			EndIf 										
	Next nLoop

  	DBSelectArea("EIS")
	APPEND FROM "TRB"
	
	TRB->(DBCloseArea())
	RETURN

//------------- SB6-Em Terceiros

Static Function RodaSB6()


For _nInd := 1 TO Len(_aMesAno)
                            
	_dData	:= _aMesAno[_nInd] - 1

  	_cQuery := " SELECT "
  	_cQuery += " B6_PRODUTO					CODPROD,"
  	_cQuery += " B1_DESC						PRODUTO,"
  	_cQuery += " B1_GRUPO					CODGRUPO,"
  	_cQuery += " BM_DESC						GRUPO,"
  	_cQuery += " B6_CLIFOR 					CLIFOR,"
  	_cQuery += " A1_NREDUZ					NOMCLIF,"
  	_cQuery += " X5A.X5_CHAVE				CODALM,"
  	_cQuery += " X5A.X5_DESCRI				ALMOX,"
  	_cQuery += " MIN('"+ DTOS(_dDATA) +"')	DTREF,"
  	_cQuery += " MIN('EM TERCEIROS')				MOVIM,"
  	_cQuery += " MIN('REMESSA')					PODER3,"
  	_cQuery += " SUM( B6_QUANT ) Q3ATU,"
  	_cQuery += " (SELECT SUM(D2_CUSTO1) / SUM(D2_QUANT) FROM "+RetSqlName("SD2")+" WHERE D2_DOC = B6_DOC AND D2_SERIE = B6_SERIE AND D2_COD = B6_PRODUTO AND D_E_L_E_T_ <> '*') * SUM( B6_QUANT ) C3M1,"
  	_cQuery += " (SELECT SUM(D2_CUSTO2) / SUM(D2_QUANT) FROM "+RetSqlName("SD2")+" WHERE D2_DOC = B6_DOC AND D2_SERIE = B6_SERIE AND D2_COD = B6_PRODUTO AND D_E_L_E_T_ <> '*') * SUM( B6_QUANT ) C3M2,"

  	_cQuery += " SUM( B6_QUANT ) QTATU,"
  	_cQuery += " (SELECT SUM(D2_CUSTO1) / SUM(D2_QUANT) FROM "+RetSqlName("SD2")+" WHERE D2_DOC = B6_DOC AND D2_SERIE = B6_SERIE AND D2_COD = B6_PRODUTO AND D_E_L_E_T_ <> '*') * SUM( B6_QUANT ) CTM1,"
  	_cQuery += " (SELECT SUM(D2_CUSTO2) / SUM(D2_QUANT) FROM "+RetSqlName("SD2")+" WHERE D2_DOC = B6_DOC AND D2_SERIE = B6_SERIE AND D2_COD = B6_PRODUTO AND D_E_L_E_T_ <> '*') * SUM( B6_QUANT ) CTM2"

  	_cQuery += " FROM  " + RetSqlName("SB6") + " SB6 "
  	_cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON (B1_COD = B6_PRODUTO AND SB1.D_E_L_E_T_ <> '*')"
  	_cQuery += " INNER JOIN " + RetSqlName("SBM") + " SBM ON (BM_GRUPO = B1_GRUPO AND SBM.D_E_L_E_T_ <> '*' )"
  	_cQuery += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON (A1_COD+A1_LOJA = B6_CLIFOR +B6_LOJA AND SBM.D_E_L_E_T_ <> '*' )"
  	_cQuery += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON (F4_CODIGO = B6_TES AND SF4.D_E_L_E_T_ <> '*')"
  	_cQuery += " LEFT OUTER JOIN " + RetSqlName("SX5") + " X5A ON (X5_TABELA = 'Z4' AND F4_TIPOPER = X5_CHAVE AND X5A.D_E_L_E_T_ <> '*')"

  	_cQuery += " WHERE SB6.D_E_L_E_T_ <> '*' AND B6_TIPO = 'E'"
  	_cQuery += " AND B6_DTDIGIT < '" + DTOS(_aMesAno[_nInd]) + "'"
  	_cQuery += " AND B6_PODER3 = 'R'"

  	_cQuery += " GROUP BY"
  	_cQuery += " B6_PRODUTO,"
  	_cQuery += " B1_DESC,"
  	_cQuery += " B1_GRUPO,"
  	_cQuery += " BM_DESC,"
  	_cQuery += " B6_CLIFOR,"
  	_cQuery += " A1_NREDUZ,"
  	_cQuery += " X5A.X5_CHAVE,"
  	_cQuery += " X5A.X5_DESCRI,"
  	_cQuery += " B6_DOC,"
  	_cQuery += " B6_SERIE"

  	_cQuery += " UNION "

  	_cQuery += " SELECT "
  	_cQuery += " B6_PRODUTO					CODPROD,"
  	_cQuery += " B1_DESC						PRODUTO,"
  	_cQuery += " B1_GRUPO					CODGRUPO,"
  	_cQuery += " BM_DESC						GRUPO,"
  	_cQuery += " B6_CLIFOR 					CLIFOR,"
  	_cQuery += " A1_NREDUZ					NOMCLIF,"
  	_cQuery += " X5A.X5_CHAVE				CODALM,"
  	_cQuery += " X5A.X5_DESCRI				ALMOX,"
  	_cQuery += " MIN('"+ DTOS(_dDATA) +"')	DTREF,"
  	_cQuery += " MIN('EM TERCEIROS')				MOVIM,"
  	_cQuery += " MIN('DEVOLUCAO')					PODER3,"
  	_cQuery += " SUM( B6_QUANT * -1 ) Q3ATU,"
  	_cQuery += " (SELECT SUM(D1_CUSTO)  / SUM(D1_QUANT) FROM "+RetSqlName("SD1")+" WHERE D1_DOC = B6_DOC AND D1_SERIE = B6_SERIE AND D1_COD = B6_PRODUTO AND D_E_L_E_T_ <> '*') * SUM( B6_QUANT * -1 ) C3M1,"
  	_cQuery += " (SELECT SUM(D1_CUSTO2) / SUM(D1_QUANT) FROM "+RetSqlName("SD1")+" WHERE D1_DOC = B6_DOC AND D1_SERIE = B6_SERIE AND D1_COD = B6_PRODUTO AND D_E_L_E_T_ <> '*') * SUM( B6_QUANT * -1 ) C3M2,"
  	_cQuery += " SUM( B6_QUANT * -1 ) QTATU,"
  	_cQuery += " (SELECT SUM(D1_CUSTO)  / SUM(D1_QUANT) FROM "+RetSqlName("SD1")+" WHERE D1_DOC = B6_DOC AND D1_SERIE = B6_SERIE AND D1_COD = B6_PRODUTO AND D_E_L_E_T_ <> '*') * SUM( B6_QUANT * -1 ) CTM1,"
  	_cQuery += " (SELECT SUM(D1_CUSTO2) / SUM(D1_QUANT) FROM "+RetSqlName("SD1")+" WHERE D1_DOC = B6_DOC AND D1_SERIE = B6_SERIE AND D1_COD = B6_PRODUTO AND D_E_L_E_T_ <> '*') * SUM( B6_QUANT * -1 ) CTM2"

  	_cQuery += " FROM  " + RetSqlName("SB6") + " SB6 "
  	_cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON (B1_COD = B6_PRODUTO AND SB1.D_E_L_E_T_ <> '*')"
  	_cQuery += " INNER JOIN " + RetSqlName("SBM") + " SBM ON (BM_GRUPO = B1_GRUPO AND SBM.D_E_L_E_T_ <> '*' )"
  	_cQuery += " INNER JOIN " + RetSqlName("SA1") + " SA1 ON (A1_COD+A1_LOJA = B6_CLIFOR +B6_LOJA AND SBM.D_E_L_E_T_ <> '*' )"
  	_cQuery += " INNER JOIN " + RetSqlName("SF4") + " SF4 ON (F4_CODIGO = B6_TES AND SF4.D_E_L_E_T_ <> '*')"
  	_cQuery += " LEFT OUTER JOIN " + RetSqlName("SX5") + " X5A ON (X5_TABELA = 'Z4' AND F4_TIPOPER = X5_CHAVE AND X5A.D_E_L_E_T_ <> '*')"

  	_cQuery += " WHERE SB6.D_E_L_E_T_ <> '*' AND B6_TIPO = 'E'"
  	_cQuery += " AND B6_DTDIGIT < '" + DTOS(_aMesAno[_nInd]) + "'"
  	_cQuery += " AND B6_PODER3 = 'D'"

  	_cQuery += " GROUP BY"
  	_cQuery += " B6_PRODUTO,"
  	_cQuery += " B1_DESC,"
  	_cQuery += " B1_GRUPO,"
  	_cQuery += " BM_DESC,"
  	_cQuery += " B6_CLIFOR,"
  	_cQuery += " A1_NREDUZ,"
  	_cQuery += " X5A.X5_CHAVE,"
  	_cQuery += " X5A.X5_DESCRI,"
  	_cQuery += " B6_DOC,"
  	_cQuery += " B6_SERIE"

  	_cQuery += " ORDER BY "
  	_cQuery += " B6_PRODUTO,"
  	_cQuery += " B1_DESC,"
  	_cQuery += " B1_GRUPO,"
  	_cQuery += " BM_DESC,"
  	_cQuery += " B6_CLIFOR,"
  	_cQuery += " A1_NREDUZ"

	Eval(bMsg, "Consulta SB6-Em Terceiros Mes/Ano :" + DTOC(_aMesAno[_nInd]))

//	_cQuery := ChangeQuery(_cQuery)

	TcQuery _cQuery New Alias "TRB"
	
	_aStruQuery	:= EIS->(dbStruct())
	For nLoop := 1 To Len( _aStruQuery )
			If _aStruQuery[nLoop,2] <> "C"
				TCSetField("TRB",AllTrim(_aStruQuery[nLoop,1]),_aStruQuery[nLoop,2],_aStruQuery[nLoop,3],_aStruQuery[nLoop,4])
			EndIf 										
	Next nLoop

  	DBSelectArea("EIS")
	APPEND FROM "TRB"
	
	TRB->(DBCloseArea())

Next
RETURN


// SALDO em TRANSITO

Static Function RodaSW7()

For _nInd := 1 TO Len(_aMesAno)
                            
	_dData	:= _aMesAno[_nInd] - 1

   //---------- TRAZ A COTACAO DO DOLAR NA DATA          
	_nCotacao := 1
	
	IF _dData > dDataBase
		_dData := dDataBase
	ENDIF
	
	DBSelectArea("SM2")
	DBSetOrder(1)
	DBSeek(_dData,.T.) 
	IF SM2->M2_DATA <> _dDATA
		DBSkip(-1)
	ENDIF

	_nCotacao := IIF(SM2->M2_MOEDA2>0, SM2->M2_MOEDA2, _nCotacao)

	//------------ QUERY
  	_cQuery := ""
  	_cQuery += " SELECT"
  	_cQuery += " W7_COD_I CODPROD,"
  	_cQuery += " B1_DESC	PRODUTO,"
  	_cQuery += " B1_GRUPO CODGRUPO,"
  	_cQuery += " BM_DESC	GRUPO,"
  	_cQuery += " W7_FORN CLIFOR,"
  	_cQuery += " A2_NOME NOMCLIF,"
  	_cQuery += " W6_HAWB ALMOX,"
  	
  	_cQuery += " MIN('"+ DTOS(_dDATA) +"')	DTREF,"
  	_cQuery += " MIN('ZZ')			CODALM,"
  	_cQuery += " MIN('EM TRANSITO')		MOVIM,"

	//--------- EM TRANSITO
  	_cQuery += " SUM(W7_QTDE) 					Q2ATU, "
  	_cQuery += " SUM(W7_QTDE * W7_PRECO) * MAX(" + STR(_nCotacao) + ")	C2M1,"
  	_cQuery += " SUM(W7_QTDE * W7_PRECO)        			C2M2,"

	_cQuery += " SUM(W7_QTDE) 					QTATU, "
  	_cQuery += " SUM(W7_QTDE * W7_PRECO) * MAX(" + STR(_nCotacao) + ")	CTM1,"
  	_cQuery += " SUM(W7_QTDE * W7_PRECO)        			CTM2"

  	_cQuery += " FROM "+RetSqlName("SW7")+" SW7 "
  	_cQuery += " INNER JOIN " + RetSqlName("SW6") + " SW6 ON (	W6_HAWB=W7_HAWB AND W6_DT_HAWB <= '" + DTOS(_dData) +"' AND (W6_CHEG > '" + DTOS(_dData) +"' OR W6_DT_ENTR > '" + DTOS(_dData) +"' OR W6_CHEG = '' OR W6_DT_ENTR = '') AND SW6.D_E_L_E_T_ <> '*')"
  	_cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 ON (B1_COD = W7_COD_I AND SB1.D_E_L_E_T_ <> '*')"
  	_cQuery += " INNER JOIN " + RetSqlName("SBM") + " SBM ON (BM_GRUPO = B1_GRUPO AND SBM.D_E_L_E_T_ <> '*' )"
  	_cQuery += " INNER JOIN " + RetSqlName("SA2") + " SA2 ON (A2_COD=W7_FORN AND SA2.D_E_L_E_T_ <> '*')"
  	_cQuery += " WHERE SW7.D_E_L_E_T_ <> '*'
  	
  	_cQuery += " GROUP BY "
  	_cQuery += " W7_COD_I,"
  	_cQuery += " B1_DESC,"
  	_cQuery += " B1_GRUPO,"
  	_cQuery += " BM_DESC,"
  	_cQuery += " W7_FORN,"
  	_cQuery += " A2_NOME,"
  	_cQuery += " W6_HAWB"


	Eval(bMsg, "Consulta SW7- Em transito Mes/Ano :" + DTOC(_aMesAno[_nInd]))

	TcQuery _cQuery New Alias "TRB"
	
	_aStruQuery	:= EIS->(dbStruct())
	For nLoop := 1 To Len( _aStruQuery )
			If _aStruQuery[nLoop,2] <> "C"
				TCSetField("TRB",AllTrim(_aStruQuery[nLoop,1]),_aStruQuery[nLoop,2],_aStruQuery[nLoop,3],_aStruQuery[nLoop,4])
			EndIf 										
	Next nLoop

  	DBSelectArea("EIS")
	APPEND FROM "TRB"
	
	TRB->(DBCloseArea())

Next
RETURN
//============================================================================
//---------------------- FUNCOES Utilizadas no Programa ----------------------
//============================================================================

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±≥Funcao    ≥EIS_ParamIXB 															  ≥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
                                       
Static Function EIS_ParamIXB(ParamIXB)
LOCAL nPos
LOCAL aParam, wParam

  aParam := {}
  wParam := ""

  FOR nPos := 1 TO LEN(ParamIXB)
      wCarac := SUBSTR(ParamIXB,nPos,1)
      IF ! wCarac == ',' 
         wParam += wCarac
      ELSE
         AADD(aParam, TRIM(wParam))
         wParam := ''
      ENDIF
  NEXT
                                    
  IF wCarac == ',' .OR. !Empty(wParam)
     AADD(aParam, TRIM(wParam))
  ENDIF

  For nPos := 1 To Len(aParam)
     aParam[nPos] := EIS_FormatoData(aParam[nPos])
  NEXT

  RETURN aParam
/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±≥Funcao    ≥EIS_FormatoData 														  ≥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

Static Function EIS_FormatoData(wParam)
LOCAL nPos1, nPos2
LOCAL	wDia, wMes, wAno, dDia, dMes, dAno, nDia, nMes, nAno, dParam

DO CASE
   CASE "/" $ wParam
      nPos1   := AT("/",wParam)
      nPos2   := RAT("/",wParam)
      
		IF nPos1 <> nPos2
	      wDia    := SUBSTR(wParam,1,nPos1 - 1)
	      wMes    := SUBSTR(wParam,nPos1 + 1,(nPos2 - nPos1)-1)
	      wAno    := SUBSTR(wParam,nPos2 + 1)
	
	      dDia    := STRZERO(DAY(DATE()),2)
	      dMes    := STRZERO(MONTH(DATE()),2)
	      dAno    := STRZERO(YEAR(DATE()),4)
	
	      dDia    := IIF('DD'  $ wDia, STRTRAN(wDia,'DD'  ,dDia),wDia)
	      dMes    := IIF('MM'  $ wMes, STRTRAN(wMes,'MM'  ,dMes),wMes)
	      dAno    := IIF('YYYY'$ wAno, STRTRAN(wAno,'YYYY',dAno),wAno)  // wAno
	
	      nDia    := &dDia
	      nMes    := &dMes
	      nAno    := &dAno
	
	      DO CASE
	        CASE  nMes  < 1
	            nMes  := 12 + nMes
	            nAno  := nAno - 1
	        CASE  nMes  > 12
	            nMes  := nMes - 12
	            nAno  := nAno + 1
	      ENDCASE
	
	       dMes := TRIM(STRZERO(nMes,2))
	       dAno := TRIM(STRZERO(nAno,4))
	
	      DO CASE
	        CASE  dMes $ '01,03,05,07,08,10,12'
	            IF nDia < 1
	              nDia := 31
	            ENDIF
	            IF nDia > 31
	              nDia := 1
	            ENDIF
	
	        CASE  dMes $ '04,06,09,11'
	            IF nDia < 1
	              nDia := 30
	            ENDIF
	            IF nDia > 30
	              nDia := 1
	            ENDIF
	
	        CASE  dMes $ '02'
	            IF nDia < 1
	              nDia := 28
	              IF MOD(nAno , 2) == 0
	                nDia := 29
	              ENDIF
	            ELSE
	              IF nDia > 28
	                nDia := 1
	                IF MOD(nAno , 2) == 0
	                  nDia := 29
	                ENDIF
	              ENDIF
	            ENDIF
	      ENDCASE
	
	      dDia    := TRIM(STRZERO(nDia,2))
	      dParam  := CTOD(dDia + "/" + dMES + "/" + dANO)
    ELSE
        	wAno    := SUBSTR(wParam,1,nPos1 - 1)
        	wMes    := SUBSTR(wParam,nPos1 + 1,LEN(TRIM(wParam)))
	
	      dMes    := STRZERO(MONTH(DATE()),2)
	      dAno    := STRZERO(YEAR(DATE()),4)
	
	      dMes    := IIF('MM'  $ wMes, STRTRAN(wMes,'MM'  ,dMes),wMes)
	      dAno    := IIF('YYYY'$ wAno, STRTRAN(wAno,'YYYY',dAno),wAno)  // wAno
	
	      nMes    := &dMes
	      nAno    := &dAno
	
	      DO CASE
	        CASE  nMes  < 1
	            nMes  := 12 + nMes
	            nAno  := nAno - 1
	        CASE  nMes  > 12
	            nMes  := nMes - 12
	            nAno  := nAno + 1
	      ENDCASE
	
	      dMes := TRIM(STRZERO(nMes,2))
	      dAno := TRIM(STRZERO(nAno,4))

        	dParam  := dANO + "/" + dMES
		ENDIF
		
   CASE "DATABASE" $ UPPER(wParam)
      dParam  := &wParam

   CASE LEFT(wParam,1) >= "0" .AND. LEFT(wParam,1) <= "9"
      dParam  := dDataBase - Val(wParam)

   OTHERWISE
      dParam  := wParam

ENDCASE

RETURN dParam


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫FunáÑo    ≥   STOD   ∫ Autor ≥ Marcos Zanetti     ∫ Data ≥  29/01/01   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫DescriáÑo ≥ Tranforma strings do tipo AAAAMMDD em datas no formato     ∫±±
±±∫          ≥ DD/MM/AAAA.                                                ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
static function STOD(_cData)
local _dData

_dData := ctod(substr(_cData,7,2) + "/" + substr(_cData,5,2) + "/" + substr(_cData,1,4))

return(_dData)


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ SaveMV   																  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static FUNCTION SaveMV(aPar,cInd)

IF !SX6->(DBSEEK(SM0->M0_CODFIL+aPar[1]+cInd)) .AND. !SX6->(DBSEEK("  "+aPar[1]+cInd))
	RECLOCK("SX6",.T.)
	SX6->X6_VAR      	:= aPar[1]+cInd
	SX6->X6_TIPO 		:= aPar[2]
	SX6->X6_DESCRIC	:= aPar[3]
	SX6->X6_DESC1 		:= aPar[4]
	SX6->X6_DESC2 		:= aPar[5]+cInd
	SX6->X6_CONTEUD	:= aPar[6]
	SX6->(MSUNLOCK())
ENDIF
RETURN

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±≥Funcao    ≥VALIDPERG 																  ≥±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static FUNCTION ValidPerg
Local cAlias  := Alias()

cPerg   := PADR(cPerg,6)

//------------ Grupo/Ordem/Pergunta/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/Cnt01/Var02/Def02/Cnt02/Var03/Def03/Cnt03/Var04/Def04/Cnt04/Var05/Def05/Cnt05
aRegs   := {}
If "5.07"$cVersao
	//507
  AADD(aRegs,{cPerg,"01","Data De ?","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","",""})
Else
	//508 ou superior
  AADD(aRegs,{cPerg,"01","Data De ?","","","mv_ch1","D", 8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Endif

dbSelectArea("SX1")
dbSetOrder(1)

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(cAlias)
RETURN
