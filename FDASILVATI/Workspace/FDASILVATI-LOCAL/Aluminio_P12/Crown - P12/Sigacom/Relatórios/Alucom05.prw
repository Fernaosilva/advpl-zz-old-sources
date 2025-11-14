#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUCOM05  ³AUTOR: ³Katia Cilene Cruz Bugov³DATA: ³ 20/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Relatorio Compras por Fornecedor                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Suprimentos - Aluminio / Plastico                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto        ³27/07/07³Alteracao na query analitica pois estava      ³±±
±±³               ³        ³duplicando os registros no somatorio          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto        ³12/12/12³Chamado 245687-Criacao de opcao para escolher ³±±
±±³               ³        ³o diretorio onde ira gravar a planilha excel e³±±
±±³               ³        ³corecao na chamada das perguntas do relatorio.³±±
±±³               ³        ³Incluida condicao tambem para considerar as   ³±±
±±³               ³        ³notas de importacao que nao gerem financeiro  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUCOM05()

Local _cDesc1 :=" Imprime relatorio de compras por fornecedor "
Local _cDesc2 :=""
Local _cDesc3 :=""
Local _cString:="SF1"
Local _nRegEmp:=SM0->(RecNo())

Private _wnrel
Private _cTitulo  :=""
Private _cCabec1  :=""
Private _cCabec2  :=""

Private _aOrd    :={}
Private aReturn  :={ "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
Private _cPerg	 :="PETC05"
Private nLastKey:=0
Private _cNomeprog:="PETCOM05"
Private _ctamanho:="G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Defini‡„o dos cabe‡alhos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cTitulo := " Posicao Compras x Fornecedor (Analitico) "
_cCabec1 := "Cod. Forn   Nome                                          Lj Produto             Descricao                                                             Total           Valor ICM       Valor IPI"

AjustaSx1()

If !pergunte("PETC05",.T.) //Alberto 12/12/12- Correcao na chamada das perguntas
	Return
Else
	_wnrel :="PETCOM05"
	aOrd  :={}
	
	RptStatus( { |lEnd| U_ALUC05Imp(@lEnd,_wnRel,_cString)},_cTitulo)  // Chamada do Relatorio
Endif
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUC05IMP ³AUTOR: ³Katia Cilene Cruz Bugov³DATA: ³ 20/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Imprime Posicao de compras por fornecedor                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Suprimentos - Aluminio / Plastico                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov    ³10082006³Ajuste na query                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUC05Imp()

Local _cQuery := ''
Local _nLin   := 59
Local _aExcel := {}
Local m_pag   := 1
Local _nX     := 0

If !ApOleClient( 'MsExcel' )
	MsgStop("MsExcel não instalado.") //"MsExcel não instalado."
	RETURN .F.
Else
	//Alberto - 12/12/12- Incluido tratamento para selecionar o diretorio onde sera gravado o arquivo
	//CRIA ARQUIVO ANTENTANDO PARA NOMENCLATURA...
	_cFileName	:= ALLTRIM(MV_PAR13)
	_cDirPad	:= "C:\"
	_cArq		:= " "
	
	IF EMPTY(ALLTRIM(_cFileName))
		_cFileName := "ALUCOM05.CSV"
	ELSE
		_cFileName := _cFileName + ".CSV"
	ENDIF
	
	_cArq := cGetFile(_cDirPad, "Selecione o diretório para salvar o arquivo...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)
	_cArq += _cFileName
	_nArq  	:= FCreate( _cArq )
	
	//Verifica se conseguiu criar arquivo
	If _nArq == -1
		ApMsgInfo("Nao conseguiu criar o arquivo! " + _cArq, FunName())
		Return
	EndIf
	
Endif

If mv_par04 = 1
	
	_cQuery := "SELECT F1_FORNECE FORN ,A2_NOME NOME ,F1_LOJA LJ,D1_COD PROD ,D1_CDESCRI DESCR ,SUM(D1_TOTAL) TOTAL,Sum(D1_QUANT) QUANT,SUM(D1_VALICM) VALICM,SUM(D1_VALIPI) VALIPI, (SUM(D1_TOTAL)-SUM(D1_VALICM)-SUM(D1_VALIPI)) TOTLIQ FROM ( "
	_cQuery += "SELECT * FROM( "
	_cQuery += "SELECT * FROM( "
	_cQuery += "SELECT * "
	_cQuery += "FROM " + RetSqlName("SF1") + " SF1 INNER JOIN "+RetSqlName("SD1")+ " SD1 "
	_cQuery += "ON( F1_FILIAL   = D1_FILIAL   AND "
	_cQuery += "F1_SERIE    = D1_SERIE    AND "
	_cQuery += "F1_EMISSAO  = D1_EMISSAO  AND "
	_cQuery += "F1_DOC      = D1_DOC      AND "
	_cQuery += "F1_FORNECE  = D1_FORNECE  AND "
	_cQuery += "F1_LOJA     = D1_LOJA     AND "
	_cQuery += "SD1.D_E_L_E_T_ = ' ' ) "
	_cQuery += "WHERE F1_DTDIGIT BETWEEN '" + Dtos(mv_par01) + "' AND '" + Dtos(mv_par02) + "'  AND "
	_cQuery += "SF1.D_E_L_E_T_ = ' '  AND "
	_cQuery += "F1_FILIAL = '"+xFilial("SF1")+"' AND "
	_cQuery += "NOT D1_TIPO IN('D','B')) INNER JOIN " + RetSqlName("SA2") + " SA2 "
	_cQuery += "ON (F1_FORNECE = A2_COD AND "
	_cQuery += "F1_LOJA = A2_LOJA AND "
	_cQuery += "F1_FILIAL = A2_FILIAL AND "
	_cQuery += "SA2.D_E_L_E_T_ = ' ' )
	_cQuery += "WHERE A2_COD BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' AND "
	_cQuery += "A2_LOJA BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' ) INNER JOIN " + RetSqlName("SF4") + " SF4 "
	_cQuery += "ON( D1_FILIAL   =  F4_FILIAL  AND "
	_cQuery += "D1_TES      =  F4_CODIGO  AND "
	_cQuery += "SF4.D_E_L_E_T_ = ' '   ) "

	//Alberto -12/12/12- Se for filial Manaus considera os tes que nao geram duplicata para importacao
	_cQuery += "WHERE F4_DUPLIC ='S' OR D1_TES IN "+FormatIn(MV_PAR03,";") +" OR  (SUBSTR(D1_CF,1,1)='3'))"
	_cQuery += " WHERE RTRIM(LTRIM(D1_COD)) BETWEEN '" + alltrim(MV_PAR05)+ "' AND '" + alltrim(MV_PAR06) + "' AND D1_LOCAL BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' "
	*---------------------
	_cQuery += "GROUP BY F1_FORNECE,A2_NOME,F1_LOJA,D1_COD,D1_CDESCRI "
	_cQuery += "ORDER BY TOTLIQ DESC, F1_FORNECE,A2_NOME,F1_LOJA,D1_COD,D1_CDESCRI "
	
Else
	
	_cQuery := "SELECT F1_FORNECE FORN,A2_NOME NOME,F1_LOJA LJ,Sum(D1_TOTAL) TOTAL,Sum(D1_QUANT) QUANT,Sum(D1_VALICM) VALICM,Sum(D1_VALIPI) VALIPI, (SUM(D1_TOTAL)-SUM(D1_VALICM)-SUM(D1_VALIPI)) TOTLIQ FROM ( "
	_cQuery += " SELECT * FROM( "
	_cQuery += " SELECT * "
	_cQuery += " FROM " + RetSqlName("SF1") + " SF1 INNER JOIN " + RetSqlName("SD1")+ " SD1 "
	_cQuery += " ON(F1_SERIE = D1_SERIE AND "
	_cQuery += " F1_EMISSAO = D1_EMISSAO AND "
	_cQuery += " F1_DOC = D1_DOC AND "
	_cQuery += " F1_FORNECE = D1_FORNECE AND "
	_cQuery += " F1_LOJA = D1_LOJA AND "
	_cQuery += " SD1.D_E_L_E_T_ = ' ' ) "
	_cQuery += " WHERE F1_DTDIGIT BETWEEN '" + Dtos(mv_par01) + "' AND '" + Dtos(mv_par02) + "' AND "
	_cQuery += " SF1.D_E_L_E_T_ = ' ' AND "
	_cQuery += " F1_FILIAL = '"+xFilial("SF1")+"' AND "
	_cQuery += " NOT D1_TIPO IN('D','B') AND "
	_cQuery += " RTrim(LTrim(D1_COD)) BETWEEN '" + alltrim(mv_par05) + "' AND '" + alltrim(mv_par06) + "' AND "
	_cQuery += " D1_LOCAL BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' ) INNER JOIN " + RetSqlName("SA2") + " SA2 "
	_cQuery += " ON( F1_FILIAL = A2_FILIAL AND "
	_cQuery += " F1_FORNECE = A2_COD AND "
	_cQuery += " F1_LOJA = A2_LOJA AND "
	_cQuery += " SA2.D_E_L_E_T_ = ' ' ) "
	_cQuery += " WHERE A2_COD BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' AND "
	_cQuery += " A2_LOJA BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' ) INNER JOIN " + RetSqlName("SF4") + " SF4 "
	_cQuery += " ON( D1_FILIAL = F4_FILIAL  AND "
	_cQuery += " D1_TES = F4_CODIGO AND "
	_cQuery += " SF4.D_E_L_E_T_ = ' ' ) "
	//Alberto -12/12/12- Se for filial Manaus considera os tes que nao geram duplicata para importacao
	_cQuery += "WHERE F4_DUPLIC ='S' OR D1_TES IN "+FormatIn(MV_PAR03,";") +" OR  (SUBSTR(D1_CF,1,1)='3'))"
	_cQuery += " GROUP BY F1_FORNECE,A2_NOME,F1_LOJA "
	_cQuery += " ORDER BY TOTLIQ DESC,F1_FORNECE,A2_NOME,F1_LOJA "
	
Endif

memowrite("ALUCOM05.SQL",_cQuery)

_cQuery := ChangeQuery(_cQuery)

DbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), 'TRB', .F., .T.)

DbSelectArea("TRB")
DbGotop()

While ! TRB->(Eof())
	
	If mv_par04 = 1
		aadd( _aExcel, {TRB->FORN, TRB->NOME, TRB->LJ, TRB->PROD, TRB->DESCR, TRB->QUANT, TRB->TOTAL,  TRB->VALICM, TRB->VALIPI, TRB->TOTLIQ})
	Else
		aadd(_aExcel, {TRB->FORN, TRB->NOME, TRB->LJ, TRB->QUANT, TRB->TOTAL, TRB->VALICM, TRB->VALIPI, TRB->TOTLIQ})
	Endif
	
	TRB->(DbSkip())
	
Enddo


_cLin	:= "Atualizado;" + dtoc(dDatabase) + ";" + time()
_cLin	+= CHR(13)+CHR(10)

_cLin	+= CHR(13)+CHR(10)

If mv_par04 = 1
	
	_cLin += "Cod. Forn;Nome;Lj;Produto;Descricao;Quantidade;Valor Total;Valor ICM;Valor IPI;Valor Liquido;"
Else
	_cLin += "Cod. Forn;Nome;Lj;Quantidade;Valor Total;Valor ICM;Valor IPI;Valor Liquido;"
	
Endif

_cLin	+= CHR(13)+CHR(10)

fWrite(_nArq,_cLin)

For j := 1 To Len(_aExcel)
	_cLin  := ""
	
	IIf(Mv_par04 = 1,_Nx:=10,_Nx:=8)
	
	For i := 1 to _Nx
		
		If ValType(_aExcel[j,i]) = "N"
			_xLin	:= Replace(AllTrim(str(_aExcel[j,i],17,2)),".",",")
		Else
			_xLin  := _aExcel[j,i]
		Endif
		_cLin	+= iif(i==1,"",";") + _xLin
	Next
	
	_cLin	+= CHR(13)+CHR(10)
	fWrite(_nArq,_cLin)
	
Next

fClose(_nArq)

oExcelApp:= MsExcel():New()
oExcelApp:WorkBooks:Open( _nArq )
oExcelApp:SetVisible(.T.)
oExcelApp:Destroy()


TRB->(DbCloseArea())

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Katia Cilene Cruz Bugov³ Data ³ 20/07/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³PetCom05                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1 (_cPerg)

Local	lRet		:=	.T.
Local	aHelpPor	:=	{}
Local	aHelpEng	:=	{}
Local	aHelpSpa	:=	{}
//
Aadd (aHelpPor, "Informar o periodo inicial para este ")
Aadd (aHelpPor, "relatorio")
Aadd (aHelpEng, "Informar o periodo inicial para este ")
Aadd (aHelpEng, "relatorio")
Aadd (aHelpSpa, "Informar o periodo inicial para este ")
Aadd (aHelpSpa, "relatorio")
PutSx1("PETC05","01","Periodo de ?"     ,"","","MV_CH1","D",8,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "Informar o periodo inicial para este ")
Aadd (aHelpPor, "relatorio")
Aadd (aHelpEng, "Informar o periodo inicial para este ")
Aadd (aHelpEng, "relatorio")
Aadd (aHelpSpa, "Informar o periodo inicial para este ")
Aadd (aHelpSpa, "relatorio")                               "
PutSx1 ("PETC05","02","Periodo ate ?","","","MV_CH2","D",8,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
//
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "Informe os tipos de entrada que devem ser considerados ")
Aadd (aHelpPor, "tambem para o relatorio, com excessao dos TES que geram")
Aadd (aHelpPor, "financeiro ")
Aadd (aHelpEng, "Informe os tipos de entrada que devem ser considerados ")
Aadd (aHelpEng, "tambem para o relatorio, com excessao dos TES que geram")
Aadd (aHelpEng, "financeiro ")
Aadd (aHelpSpa, "Informe os tipos de entrada que devem ser considerados ")
Aadd (aHelpSpa, "tambem para o relatorio, com excessao dos TES que geram")
Aadd (aHelpSpa, "financeiro ")
PutSx1 ("PETC05","03","Considerar Tes ?","","","MV_CH3","C",40,0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

PutSx1 ("PETC05","04","Tipo do Relatorio ?","","","MV_CH4","C",1,0,0,"C","","","","","MV_PAR04","Analitico","","","","Sintetico","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("PETC05","05","Produto de ?","","","MV_CH5","C",15,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("PETC05","06","Produto ate ?","","","MV_CH6","C",15,0,0,"G","","","","","MV_PAR06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("PETC05","07","Local de ?","","","MV_CH7","C",2,0,0,"G","","","","","MV_PAR07","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("PETC05","08","Local ate ?","","","MV_CH8","C",2,0,0,"G","","","","","MV_PAR08","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("PETC05","09","Fornecedor de ?","","","MV_CH9","C",06,0,0,"G","","","","","MV_PAR09","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("PETC05","10","Fornecedor ate ?","","","MV_CHa","C",06,0,0,"G","","","","","MV_PAR10","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("PETC05","11","Loja de ?","","","MV_CHb","C",02,0,0,"G","","","","","MV_PAR11","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("PETC05","12","Loja ate ?","","","MV_CHc","C",02,0,0,"G","","","","","MV_PAR12","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("PETC05","13","Nome arquivo?","","","MV_CHd","C",20,0,0,"G","","","","","MV_PAR13","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


Return (lRet)
