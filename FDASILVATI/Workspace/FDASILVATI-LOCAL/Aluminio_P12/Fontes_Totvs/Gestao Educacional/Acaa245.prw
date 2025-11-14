#INCLUDE "ACAA245.ch"
#Include "Protheus.ch"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA245   บAutor  ณRobson Alves        บ Data ณ  04/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de registro de Diplomas\Certificados.           	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAA245()

Local cPerg     := "ACA245"
Local cArqTRB   := ""
Local cInd1TRB  := ""
Local cInd2TRB  := ""
Local cInd3TRB  := ""
Local cInd4TRB  := ""
Local cInd5TRB  := ""
Local cInd6TRB  := ""
Local lOk       := .T.
Local aCampoTRB :=	{ { "TRB_OK"    , "C", 2, 0                                                  },;
							  { "TRB_ITEM"  , "C", TamSX3( "JDU_ITEM" )[1]  , TamSX3( "JDU_ITEM" )[2]   },;
							  { "TRB_NUMRA" , "C", TamSX3( "JDU_NUMRA" )[1] , TamSX3( "JDU_NUMRA" )[2]  },;
							  { "TRB_CURSO" , "C", TamSX3( "JDU_CURSO" )[1] , TamSX3( "JDU_CURSO" )[2]  },;
							  { "TRB_VERSAO", "C", TamSX3( "JDU_VERSAO" )[1], TamSX3( "JDU_VERSAO" )[2] },;
							  { "TRB_DCURSO", "C", TamSX3( "JDU_DCURSO" )[1], TamSX3( "JDU_DCURSO" )[2] },;
							  { "TRB_PERLET", "C", TamSX3( "JDU_PERLET" )[1], TamSX3( "JDU_PERLET" )[2] },;
							  { "TRB_PERIOD", "C", TamSX3( "JDU_PERIOD" )[1], TamSX3( "JDU_PERIOD" )[2] },;
							  { "TRB_ANOLET", "C", TamSX3( "JDU_ANOLET" )[1], TamSX3( "JDU_ANOLET" )[2] },;
							  { "TRB_HABILI", "C", TamSX3( "JDU_HABILI" )[1], TamSX3( "JDU_HABILI" )[2] },;
							  { "TRB_DHABIL", "C", TamSX3( "JDU_DHABIL" )[1], TamSX3( "JDU_DHABIL" )[2] },;
							  { "TRB_HABIL2", "C", TamSX3( "JDU_HABIL2" )[1], TamSX3( "JDU_HABIL2" )[2] },;
							  { "TRB_DHABI2", "C", TamSX3( "JDU_DHABI2" )[1], TamSX3( "JDU_DHABI2" )[2] },;
							  { "TRB_DCOLAC", "D", TamSX3( "JDU_DCOLAC" )[1], TamSX3( "JDU_DCOLAC" )[2] },;
							  { "TRB_DRECEB", "D", TamSX3( "JDU_DRECEB" )[1], TamSX3( "JDU_DRECEB" )[2] },;
							  { "TRB_DDISP" , "D", TamSX3( "JDU_DDISP" )[1] , TamSX3( "JDU_DDISP" )[2]  },;
							  { "TRB_DENTR" , "D", TamSX3( "JDU_DENTR" )[1] , TamSX3( "JDU_DENTR" )[2]  },;
							  { "TRB_OFICIO", "C", TamSX3( "JDU_OFICIO" )[1], TamSX3( "JDU_OFICIO" )[2] },;
							  { "TRB_LOTE"  , "C", TamSX3( "JDU_LOTE" )[1]  , TamSX3( "JDU_LOTE" )[2]   },;
							  { "TRB_REGIST", "C", TamSX3( "JDU_REGIST" )[1], TamSX3( "JDU_REGIST" )[2] },;
							  { "TRB_DREGIS", "D", TamSX3( "JDU_DREGIS" )[1], TamSX3( "JDU_DREGIS" )[2] },;
							  { "TRB_LIVRO" , "C", TamSX3( "JDU_LIVRO" )[1] , TamSX3( "JDU_LIVRO" )[2]  },;
							  { "TRB_FOLHA" , "N", TamSX3( "JDU_FOLHA" )[1] , TamSX3( "JDU_FOLHA" )[2]  },;
							  { "TRB_IDENT" , "C", TamSX3( "JDU_IDENT" )[1] , TamSX3( "JDU_IDENT" )[2]  },;
							  { "TRB_DTMAIL", "D", TamSX3( "JDU_DTMAIL" )[1], TamSX3( "JDU_DTMAIL" )[2] },;
							  { "TRB_UNIDAD", "C", TamSX3( "JAH_UNIDAD" )[1], TamSX3( "JAH_UNIDAD" )[2] } }

Local aCpoTitle := 	{{ "TRB_OK"   ,, ""                       },;
							{ "TRB_ITEM" ,, RetTitle( "JDU_ITEM" )    },;
		   				{ "TRB_NUMRA" ,, RetTitle( "JDU_NUMRA" )  },;
							{ "TRB_CURSO" ,, RetTitle( "JDU_CURSO" )  },;
							{ "TRB_VERSAO",, RetTitle( "JDU_VERSAO" ) },;
							{ "TRB_DCURSO",, RetTitle( "JDU_DCURSO" ) },;
							{ "TRB_PERLET",, RetTitle( "JDU_PERLET" ) },;
							{ "TRB_PERIOD",, RetTitle( "JDU_PERIOD" ) },;
							{ "TRB_ANOLET",, RetTitle( "JDU_ANOLET" ) },;
							{ "TRB_HABILI",, RetTitle( "JDU_HABILI" ) },;
							{ "TRB_DHABIL",, RetTitle( "JDU_DHABIL" ) },;
							{ "TRB_HABIL2",, RetTitle( "JDU_HABIL2" ) },;
							{ "TRB_DHABI2",, RetTitle( "JDU_DHABI2" ) },;
							{ "TRB_DCOLAC",, RetTitle( "JDU_DCOLAC" ) },;
							{ "TRB_DRECEB",, RetTitle( "JDU_DRECEB" ) },;
							{ "TRB_DDISP" ,, RetTitle( "JDU_DDISP" )  },;
							{ "TRB_DENTR" ,, RetTitle( "JDU_DENTR" )  },;
							{ "TRB_OFICIO",, RetTitle( "JDU_OFICIO" ) },;
							{ "TRB_LOTE"  ,, RetTitle( "JDU_LOTE" )   },;
							{ "TRB_REGIST",, RetTitle( "JDU_REGIST" ) },;
							{ "TRB_DREGIS",, RetTitle( "JDU_DREGIS" ) },;
							{ "TRB_LIVRO" ,, RetTitle( "JDU_LIVRO" )  },;
							{ "TRB_FOLHA" ,, RetTitle( "JDU_FOLHA" )  },;
							{ "TRB_IDENT" ,, RetTitle( "JDU_IDENT" )  },;
							{ "TRB_DTMAIL",, RetTitle( "JDU_DTMAIL" ) } }

Private cCadastro := STR0001 //"Registro de Diplomas\Certificados"
Private aRotina   := {	{	STR0002, "ACAA245Psq", 0, 1	},; //"Pesquisar"
							 	{	STR0003, "ACAA245Ger", 0, 3	} } //"Gerar Registro"
Private cMarca    := GetMark()

//-- Cria o grupo de perguntas.
ACAA245Sx1( cPerg )

If !Pergunte( cPerg, .T. )
	Return Nil
EndIf

//dbSelectArea( "JEV" )
//dbSelectArea( "JF2" )

//-- Cria o arquivo de trabalho.
cArqTRB := CriaTrab( aCampoTRB, .T.)

dbUseArea( .T.,, cArqTRB, "TRB", .F. )

//-- Cria 1o indice do arquivo de trabalho.
cInd1TRB := CriaTrab(Nil, .F.)
IndRegua("TRB",cInd1TRB,"TRB_CURSO+TRB_PERLET+TRB_HABILI+TRB_ANOLET",,,STR0004) //"Indexando Arquivo de Trabalho"
dbClearIndex()

//-- Cria 2o indice do arquivo de trabalho.
cInd2TRB := CriaTrab(Nil, .F.)
IndRegua("TRB",cInd2TRB,"TRB_NUMRA+TRB_ITEM",,,STR0004) //"Indexando Arquivo de Trabalho"
dbClearIndex()

//-- Cria 3o indice do arquivo de trabalho.
cInd3TRB := CriaTrab(Nil, .F.)
IndRegua("TRB",cInd3TRB,"TRB_LIVRO",,,STR0004) //"Indexando Arquivo de Trabalho"
dbClearIndex()

//-- Cria 4o indice do arquivo de trabalho.
cInd4TRB := CriaTrab(Nil, .F.)
IndRegua("TRB",cInd4TRB,"TRB_OFICIO",,,"Indexando Arquivo de Trabalho")
dbClearIndex()

//-- Cria 5o indice do arquivo de trabalho.
cInd5TRB := CriaTrab(Nil, .F.)
IndRegua("TRB",cInd5TRB,"TRB_LOTE",,,STR0004) //"Indexando Arquivo de Trabalho"
dbClearIndex()

//-- Cria 6o indice do arquivo de trabalho.
cInd6TRB := CriaTrab(Nil, .F.)
IndRegua("TRB",cInd6TRB,"TRB_REGIST",,,STR0004) //"Indexando Arquivo de Trabalho"
dbClearIndex()

dbSetIndex(cInd1TRB + OrdBagExt())
dbSetIndex(cInd2TRB + OrdBagExt())
dbSetIndex(cInd3TRB + OrdBagExt())
dbSetIndex(cInd4TRB + OrdBagExt())
dbSetIndex(cInd5TRB + OrdBagExt())
dbSetIndex(cInd6TRB + OrdBagExt())

CursorWait()
MsgRun( OemToAnsi( STR0005 ),, { || lOk := ACAA245Prc() } )   //"Aguarde, selecionando registros..."
CursorArrow()

If lOk
	MarkBrow( "TRB", "TRB_OK",, aCpoTitle,, cMarca, "ACAA245All()")
EndIf

TRB->( dbCloseArea() )

Ferase(cArqTRB  + GetDBExtension() )
Ferase(cInd1TRB + OrdBagExt() )
Ferase(cInd2TRB + OrdBagExt() )
Ferase(cInd3TRB + OrdBagExt() )
Ferase(cInd4TRB + OrdBagExt() ) 
Ferase(cInd5TRB + OrdBagExt() )
Ferase(cInd6TRB + OrdBagExt() )

Return Nil     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA245PrcบAutor  ณRobson Alves        บ Data ณ  04/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava o arquivo de trabalho.                           	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA245 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ACAA245Prc()

Local cAlias    := GetNextAlias()
Local cQuery    := ""
Local lRet      := .T.

cQuery := " SELECT JDU_ITEM, JDU_NUMRA, JDU_CURSO, JDU_VERSAO, JDU_PERLET, JDU_PERIOD, JDU_ANOLET, "
cQuery += "JDU_HABILI, JDU_HABIL2, JDU_DCOLAC, JDU_DRECEB, JDU_DDISP, JDU_DENTR, "
cQuery += "JDU_OFICIO, JDU_LOTE, JDU_REGIST, JDU_DREGIS, JDU_LIVRO, JDU_FOLHA, JDU_IDENT, JDU_DTMAIL, JAH.JAH_UNIDAD "
cQuery += "	FROM " + RetSqlName("JDU") + " JDU "
cQuery += "	    INNER JOIN " + RetSqlName("JA2") + " JA2 ON"
cQuery += "	        JA2.JA2_FILIAL = '" + xFilial("JA2")  + "' AND"
cQuery += "	        JA2.JA2_NUMRA = JDU.JDU_NUMRA AND"
cQuery += "	        JA2.D_E_L_E_T_ = ' ' "
cQuery += "	    INNER JOIN " + RetSqlName("JAH") + " JAH ON"
cQuery += "	        JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND"
cQuery += "	        JAH.JAH_CURSO = JDU.JDU_CURSO AND"
cQuery += "	        JAH.JAH_VERSAO = JDU.JDU_VERSAO AND"
cQuery += "	        JAH.D_E_L_E_T_ = ' ' "
cQuery += "	    INNER JOIN " + RetSqlName("JA3") + " JA3 ON"
cQuery += "	        JA3.JA3_FILIAL = '" + xFilial("JA3") + "' AND"
cQuery += "	        JA3.JA3_CODLOC = JAH.JAH_UNIDAD AND"
cQuery += "	        JA3.D_E_L_E_T_ = ' ' "
cQuery += "	    INNER JOIN " + RetSqlName("SX5") + " SX5 ON"
cQuery += "	        SX5.X5_FILIAL = '" + xFilial("SX5") + "' AND"
cQuery += "	        SX5.X5_CHAVE = JAH_TURNO AND"
cQuery += "	        SX5.X5_TABELA = 'F5' AND "
cQuery += "	        SX5.D_E_L_E_T_ = ' ' "
cQuery += "	    INNER JOIN " + RetSqlName("JBE") + " JBE ON"
cQuery += "	        JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND"
cQuery += "	        JBE.JBE_NUMRA = JDU.JDU_NUMRA AND"
cQuery += "	        JBE.JBE_CODCUR = JAH.JAH_CODIGO AND"
cQuery += "	        JBE.JBE_PERLET = JDU.JDU_PERLET AND"
cQuery += "	        JBE.D_E_L_E_T_ = ' ' "
cQuery += "	    LEFT OUTER JOIN " + RetSqlName("JDK")    + " JDK ON"
cQuery += "	        JDK.JDK_FILIAL = '" + xFilial("JDK") + "' AND"
cQuery += "	        JDK.JDK_CODIGO = JDU.JDU_HABILI AND"
cQuery += "	        JDK.D_E_L_E_T_ = ' ' "
cQuery += "	    LEFT OUTER JOIN " + RetSqlName("JDK")    + " JDK2 ON"
cQuery += "	        JDK2.JDK_FILIAL = '" + xFilial("JDK") + "' AND"
cQuery += "	        JDK2.JDK_CODIGO = JDU.JDU_HABIL2 AND"
cQuery += "	        JDK2.D_E_L_E_T_ = ' ' "
cQuery += "	WHERE "
cQuery += "   	     JDU.JDU_FILIAL = '" + xFilial("JDU") + "' "
cQuery += "	    AND JDU.JDU_CURSO  BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += "	    AND JDU.JDU_PERLET BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
cQuery += "	    AND JDU.JDU_PERIOD BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cQuery += "	    AND JDU.JDU_HABILI BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' "
cQuery += "	    AND JDU.JDU_HABIL2 BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' "
cQuery += "	    AND JDU.JDU_ANOLET BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' "
cQuery += "	    AND JA3.JA3_CODLOC BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' "
cQuery += "	    AND SX5.X5_CHAVE   BETWEEN '" + mv_par15 + "' AND '" + mv_par16 + "' "
cQuery += "	    AND JDU.JDU_OFICIO BETWEEN '" + mv_par17 + "' AND '" + mv_par18 + "' "
cQuery += "	    AND JDU.JDU_LOTE   BETWEEN '" + mv_par19 + "' AND '" + mv_par20 + "' "
cQuery += "	    AND JDU.JDU_REGIST = ' '"
cQuery += "	    AND JBE.JBE_ATIVO = '5' "
cQuery += "	    AND JDU.D_E_L_E_T_ = ' '"
cQuery += " ORDER BY JDU.JDU_ITEM, JDU.JDU_NUMRA, JDU.JDU_CURSO "
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T. )

If (cAlias)->( Eof() )
	MsgStop( STR0006 ) //"Nใo existem registros selecionados, verifique os parโmetros informados."
	Return( .F. )
EndIf

SX3->( dbSetOrder( 1 ) )
SX3->( MsSeek( "JDU" ) )

While SX3->( !Eof() .And. X3_ARQUIVO == "JDU" )
	If SX3->X3_CONTEXT <> "V" .And. SX3->X3_TIPO $ "D|N"
		TCSetField( cAlias, SX3->X3_CAMPO, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL )
	EndIf
	
	SX3->( dbSkip() )
EndDo

While (cAlias)->( !Eof() )
	RecLock( "TRB", .T. )
	TRB_ITEM   := (cAlias)->JDU_ITEM
	TRB_NUMRA  := (cAlias)->JDU_NUMRA
	TRB_CURSO  := (cAlias)->JDU_CURSO
	TRB_VERSAO := (cAlias)->JDU_VERSAO
	TRB_DCURSO := JAF->( Posicione( "JAF", 1, xFilial("JAF") + (cAlias)->( JDU_CURSO + JDU_VERSAO ), "JAF_DESC" ) )
	TRB_PERLET := (cAlias)->JDU_PERLET
	TRB_PERIOD := (cAlias)->JDU_PERIOD
	TRB_ANOLET := (cAlias)->JDU_ANOLET
	TRB_HABILI := (cAlias)->JDU_HABILI
	TRB_DHABIL := JDK->( Posicione( "JDK", 1, xFilial("JDK") + (cAlias)->JDU_HABILI, "JDK_DESC" ) )
	TRB_HABIL2 := (cAlias)->JDU_HABIL2
	TRB_DHABI2 := JDK->( Posicione( "JDK", 1, xFilial("JDK") + (cAlias)->JDU_HABIL2, "JDK_DESC" ) )
	TRB_DCOLAC := (cAlias)->JDU_DCOLAC
	TRB_DRECEB := (cAlias)->JDU_DRECEB
	TRB_DDISP  := (cAlias)->JDU_DDISP
	TRB_DENTR  := (cAlias)->JDU_DENTR
	TRB_OFICIO := (cAlias)->JDU_OFICIO
	TRB_LOTE   := (cAlias)->JDU_LOTE
	TRB_REGIST := (cAlias)->JDU_REGIST
	TRB_DREGIS := (cAlias)->JDU_DREGIS
	TRB_LIVRO  := (cAlias)->JDU_LIVRO
	TRB_FOLHA  := (cAlias)->JDU_FOLHA
	TRB_IDENT  := (cAlias)->JDU_IDENT
	TRB_DTMAIL := (cAlias)->JDU_DTMAIL
	TRB_UNIDAD := (cAlias)->JAH_UNIDAD
	TRB->( MsUnLock() )
	
	(cAlias)->( dbSkip() )
EndDo

(cAlias)->( dbCloseArea() )

TRB->( dbGoTop() )
	
Return( lRet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA245GerบAutor  ณRobson Alves        บ Data ณ  04/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera o registro para os itens selecionados.            	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA245 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAA245Ger()

Local oMark := GetMBrowse()

Processa( { || ACAA245Grv() }, OemToAnsi( STR0007 ) ) //"Aguarde, gerando registros..."
oMark:End()

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA245GrvบAutor  ณRobson Alves        บ Data ณ  04/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera o registro para os itens selecionados.            	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA245 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAA245Grv()

JDU->( dbSetOrder( 1 ) )
JE8->( dbSetOrder( 1 ) )

TRB->( dbGotop() )
TRB->( ProcRegua( RecCount() ) )
While TRB->( !Eof() )

	IncProc()
	
	If TRB->TRB_OK == cMarca
		If JDU->( MsSeek( xFilial("JDU") + TRB->( TRB_ITEM + TRB_CURSO + TRB_NUMRA) ) )
			If JE8->( MsSeek( xFilial("JE8") + mv_par22 ) )
				
				//-- Ano + Unidade de Ensino + Curso + Sequencia do livro.
				cRegistro := StrZero( Year( mv_par21 ), 4 ) + TRB->TRB_UNIDAD + TRB->TRB_CURSO + StrZero( JE8->JE8_SEQUEN , TamSX3( "JE8_SEQUEN" )[1] )
				
				RecLock( "JDU", .F. )
				JDU->JDU_REGIST := cRegistro
				JDU->JDU_DREGIS := mv_par21
				JDU->JDU_LIVRO  := mv_par22
				JDU->JDU_FOLHA  := JE8->JE8_PAGINA
				MsUnLock()
				
				RecLock( "JE8", .F. )
				JE8->JE8_SEQUEN := ( JE8->JE8_SEQUEN + 1 )
				MsUnLock()
			EndIf
		EndIf
	EndIf
	TRB->( dbSkip() )
EndDo

Return Nil                                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณACAA245All ณ Autor ณ Robson Alves       ณ Data ณ 25.10.2002 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Marca todos os registros da MarkBrowse.                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACAA245All()                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ Nil                                                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA245 - Gestao Educacional                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Function ACAA245All()

Local lMarca := .T.

TRB->( dbGotop() )
While TRB->( !Eof() )
	lMarca := TRB->TRB_OK == cMarca
	
	RecLock( "TRB", .F. )
	TRB->TRB_OK := If( lMarca, "", cMarca )
	TRB->( MsUnLock() )

	TRB->( dbSkip() )
EndDo
TRB->( dbGotop() )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณACAA245Psq ณ Autor ณ Robson Alves       ณ Data ณ 25.10.2002 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Botao de pesquisa.                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA245 - Gestao Educacional                               ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ*/
Function ACAA245Psq()

Local cCampo  := Space( 40 )                     
Local lSeek	  := .F.
Local nOrdem  := 1
Local aCbx    := {}
Local aArea   := {}
Local oCbx, oDlg, oPsqGet, cOrd

Aadd(aCbx, RetTitle( "JDU_CURSO" ) + "+" + RetTitle( "JDU_PERLET" ) + "+" + RetTitle( "JDU_HABILI" ) + "+" + RetTitle( "JDU_ANOLET" ) )
Aadd(aCbx, AllTrim( RetTitle( "JDU_NUMRA" ) ) + "+" + RetTitle( "JDU_ITEM" ) )
Aadd(aCbx, RetTitle( "JDU_LIVRO" ) )
Aadd(aCbx, RetTitle( "JDU_OFICIO" ) )
Aadd(aCbx, RetTitle( "JDU_LOTE" ) )
Aadd(aCbx, RetTitle( "JDU_REGIST" ) )

DEFINE MSDIALOG oDlg FROM 00,00 TO 100,490 PIXEL TITLE "Pesquisa"
	@ 05,05 COMBOBOX oCbx VAR cOrd ITEMS aCbx SIZE 206,36 PIXEL OF oDlg ON CHANGE nOrdem := oCbx:nAt
	@ 22,05 MSGET oPsqGet VAR cCampo PICTURE "@!" SIZE 206,10 PIXEL

	DEFINE SBUTTON FROM 05,215 TYPE 1 OF oDlg ENABLE ACTION (lSeek := .T.,oDlg:End())
	DEFINE SBUTTON FROM 20,215 TYPE 2 OF oDlg ENABLE ACTION oDlg:End()
ACTIVATE MSDIALOG oDlg CENTERED

If lSeek
	TRB->( dbSetOrder( nOrdem ) )
	TRB->( dbSeek( AllTrim( cCampo ), .T. ) )
EndIf	

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA245SX1บAutor  ณRobson Alves        บ Data ณ  04/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cria o grupo de perguntas, caso nao exista.            	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA245 - Gestao Educacional                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ACAA245Sx1( cPerg )

PutSx1(cPerg,"01","Curso Padrใo De" 	," "," ","mv_ch1" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"         ,"JAF" ,,,"mv_par01")
PutSx1(cPerg,"02","Curso Padrใo At้" 	," "," ","mv_ch2" ,"C",06,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JAF')"  ,"JAF" ,,,"mv_par02")
PutSx1(cPerg,"03","Perํodo Letivo De" 	," "," ","mv_ch3" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par03")
PutSx1(cPerg,"04","Periodo Letivo At้" ," "," ","mv_ch4" ,"C",02,0,0,"G","'Z' $ MV_PAR04 .OR. naovazio"         ,""    ,,,"mv_par04")
PutSx1(cPerg,"05","Perํodo De" 	      ," "," ","mv_ch5" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par05")
PutSx1(cPerg,"06","Periodo At้" 	      ," "," ","mv_ch6" ,"C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio"         ,""    ,,,"mv_par06")
PutSx1(cPerg,"07","Habilita็ใo De" 	   ," "," ","mv_ch7" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par07")
PutSx1(cPerg,"08","Habilita็ใo At้" 	," "," ","mv_ch8" ,"C",06,0,0,"G","'Z' $ MV_PAR08 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par08")
PutSx1(cPerg,"09","Habilita็ใo 2 De" 	," "," ","mv_ch9" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par09")
PutSx1(cPerg,"10","Habilita็ใo 2 At้" 	," "," ","mv_cha" ,"C",06,0,0,"G","'Z' $ MV_PAR10 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par10")
PutSx1(cPerg,"11","Ano De" 	         ," "," ","mv_chb" ,"C",04,0,0,"G",""                                     ,""    ,,,"mv_par11")
PutSx1(cPerg,"12","Ano At้" 	         ," "," ","mv_chc" ,"C",04,0,0,"G","'Z' $ MV_PAR12 .OR. naovazio"         ,""    ,,,"mv_par12")
PutSx1(cPerg,"13","Unidade De" 	      ," "," ","mv_chd" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"         ,"JA3" ,,,"mv_par13")
PutSx1(cPerg,"14","Unidade At้"      	," "," ","mv_che" ,"C",06,0,0,"G","'Z' $ MV_PAR14 .OR. ExistCpo('JA3')"  ,"JA3" ,,,"mv_par14")
PutSx1(cPerg,"15","Turno De" 	         ," "," ","mv_chf" ,"C",03,0,0,"G",""                                     ,""    ,,,"mv_par15")
PutSx1(cPerg,"16","Turno At้" 	      ," "," ","mv_chg" ,"C",03,0,0,"G","'Z' $ MV_PAR16 .OR. naovazio"         ,""    ,,,"mv_par16")
PutSx1(cPerg,"17","Ofํcio De" 	      ," "," ","mv_chh" ,"C",10,0,0,"G","Vazio() .OR. ExistCpo('JDV')"         ,"JDV" ,,,"mv_par17")
PutSx1(cPerg,"18","Ofํcio At้" 	      ," "," ","mv_chi" ,"C",10,0,0,"G","'Z' $ MV_PAR18 .OR. naovazio"         ,"JDV" ,,,"mv_par18")
PutSx1(cPerg,"19","Lote De" 	         ," "," ","mv_chj" ,"C",13,0,0,"G","Vazio() .OR. ExistCpo('JE4')"         ,"JE4" ,,,"mv_par19")
PutSx1(cPerg,"20","Lote At้" 	         ," "," ","mv_chk" ,"C",13,0,0,"G","'Z' $ MV_PAR20 .OR. naovazio"         ,"JE4" ,,,"mv_par20")
PutSx1(cPerg,"21","Data Registro"     ," "," ","mv_chm" ,"D",08,0,0,"G",""                                     ,""    ,,,"mv_par21")
PutSx1(cPerg,"22","Livro" 	            ," "," ","mv_chn" ,"C",06,0,0,"G","ExistCpo('JE8')"                     ,"JE8",,,"mv_par22")

Return Nil