#INCLUDE "ACAR940.CH" 
#INCLUDE "TOPCONN.CH"
			
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR940  บ Autor ณ Edney Souza        บ Data ณ  06/06/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Estatํstica de Alunos Matriculados/Cancelados/Transferidos บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑณ PROGRAMADOR  ณ DATA   ณ BOPS ณ  MOTIVO DA ALTERACAO                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณIcaro Queiroz ณ18/08/06ณ102340ณAlterado a descricao de duas colunas e, ณฑฑ
ฑฑร              ณ        ณ      ณfeito o tratamento para que o requerimentoดฑฑ
ฑฑณ              ณ        ณ      ณexiba os alunos Evadidos - JBE_ATIVO = B.ฑฑ
ฑฑณ              ณ        ณ      ณ                                        ณฑฑ
ฑฑณ              ณ        ณ      ณ                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function ACAR940()

Local aOrd       := {}
Local cString    := "JAF"
Local cTamanho    := "G"
Local titulo     := STR0001 //"Rela็ใo de Estatํstica Alunos"
Local cDesc1     := STR0002 //"Emite Relatorio detalhando os alunos em caa situacao "
Local cDesc2     := STR0003 //"Matricualados, Trancados, Transferidos, Cancelados,  "
Local cDesc3     := STR0004 //"para acompanhar o fluxo de alunos num periodo        "

Private cArqTmp  := ""
Private cPerg    := "ACR940"
Private wnrel    := "ACAR940"
Private nomeprog := "ACAR940"
Private aReturn  := { STR0005, 1,STR0006, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey := 0

m_pag := 1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ mv_par01	 // Curso Padrao de                              ณ
//ณ mv_par02	 // Curso Padrao ate                             ณ
//ณ mv_par03	 // Unidade de                                   ณ
//ณ mv_par04	 // Unidade ate                                  ณ
//ณ mv_par05	 // Ano letivo                                   ณ
//ณ mv_par06	 // Periodo letivo                               ณ
//ณ mv_par07	 // Turno de                                     ณ
//ณ mv_par08	 // Turno ate                                    ณ
//ณ mv_par09	 // Data                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Pergunte( cPerg, .F. )

wnrel := SetPrint( cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,cTamanho )

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
Processa({||ACATRB940() })

// Chamada da rotina de impressao do relatขrio...
RptStatus({|lEnd|PROCREL940(@lEnd,titulo,wnRel,cTamanho)})

Return( .T. )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ ACATRB940 บ Autor ณ Edney Souza        บ Data ณ  06/06/03  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Gera arquivo de trabalho com os dados a imprimir no        บฑฑ
ฑฑบ          ณ relatorio.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACATRB940()

local cNumRA     := ""
Local cAtivo     := ""
Local dDtSitu    := ctod("")
Local cTpTran    := ""
Local aCampos    := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Arquivo de Trabalho			       					 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AAdd( aCampos, { "UNIDAD"	, "C", TamSX3( "JAH_UNIDAD" )[1]	, 0 } )
AAdd( aCampos, { "CURSO"	, "C", TamSX3( "JAH_CURSO"  )[1]	, 0 } )
AAdd( aCampos, { "DESPAD"	, "C", 40							, 0 } )
AAdd( aCampos, { "CODCUR"	, "C", TamSX3( "JAH_CODIGO" )[1]	, 0 } )
AAdd( aCampos, { "DESC"		, "C", 40							, 0 } )
AAdd( aCampos, { "PERLET"	, "C", TamSX3( "JBE_PERLET" )[1]	, 0 } )
AAdd( aCampos, { "HABILI"	, "C", TamSX3( "JBE_HABILI" )[1]	, 0 } )
AAdd( aCampos, { "TURMA" 	, "C", TamSX3( "JBE_TURMA"  )[1]	, 0 } )
AAdd( aCampos, { "TURNO"	, "C", TamSX3( "JAH_TURNO"  )[1]	, 0 } )
AAdd( aCampos, { "MATRIC"	, "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "MOVIM"	, "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "TRANSF"	, "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "TRANC"	, "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "CANC"	    , "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "DESIST"   , "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "OBITO"    , "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )

cArqTmp := CriaTrab(aCampos,.T.)

dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )                               

IndRegua ("TRB", cArqTmp, "UNIDAD + TURNO + CURSO + CODCUR + PERLET + HABILI + TURMA" )

cQuery := "SELECT "
cQuery += " JAH.JAH_UNIDAD UNIDAD, "
cQuery += " JAF.JAF_COD CURSO, "
cQuery += " JAF.JAF_DESC DESPAD, "
cQuery += " JAH.JAH_CODIGO CODCUR, "
cQuery += " JAH.JAH_DESC DESCR, "
cQuery += " JAH.JAH_TURNO TURNO, "
cQuery += " JBE.JBE_NUMRA NUMRA, "
cQuery += " JBE.JBE_PERLET PERLET, "
cQuery += " JBE.JBE_HABILI HABILI, "
cQuery += " JBE.JBE_TURMA TURMA, "
cQuery += " JBE.JBE_ATIVO ATIVO, "
cQuery += " JBE.JBE_DTSITU DTSITU, "
cQuery += " JBE.JBE_TPTRAN TPTRAN "

cQuery += "FROM " + RetSQLName( "JAF" ) + " JAF, "
cQuery += RetSQLName( "JAH" ) + " JAH, "
cQuery += RetSQLName( "JBE" ) + " JBE "

cQuery += "WHERE "
cQuery += "JAF.JAF_FILIAL = '" + xFilial( "JAF" ) + "' AND "
cQuery += "JAH.JAH_FILIAL = '" + xFilial( "JAH" ) + "' AND "
cQuery += "JBE.JBE_FILIAL = '" + xFilial( "JBE" ) + "' AND "

cQuery += "JAH.JAH_CURSO = JAF.JAF_COD AND "
cQuery += "JAH.JAH_VERSAO = JAF.JAF_VERSAO AND "
cQuery += "JAF.JAF_COD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND "
cQuery += "JAH.JAH_UNIDAD BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
cQuery += "JAH.JAH_TURNO BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
cQuery += "JBE.JBE_CODCUR = JAH.JAH_CODIGO AND "
cQuery += "JBE.JBE_ANOLET = '" + mv_par05 + "' AND "
cQuery += "JBE.JBE_PERIOD = '" + mv_par06 + "' AND "
cQuery += "JBE.JBE_SITUAC = '2' AND "

cQuery += "JAF.D_E_L_E_T_ <> '*' AND "
cQuery += "JAH.D_E_L_E_T_ <> '*' AND "
cQuery += "JBE.D_E_L_E_T_ <> '*' "

cQuery += "ORDER BY JAH.JAH_CODIGO, JBE.JBE_PERLET, JBE.JBE_HABILI, JBE.JBE_TURMA, JBE.JBE_NUMRA "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
TCSetField("SQL","DTSITU","D")

dbSelectArea ("SQL")
dbGoTop()

Count to nCont
dbGoTop()

ProcRegua( nCont )      

While SQL->( ! EoF() )

	If TRB->( dbSeek( SQL->( UNIDAD + TURNO + CURSO + CODCUR + PERLET + HABILI + TURMA ) ) )
		Reclock( "TRB", .F. )
	else	
		Reclock( "TRB", .T. )
		TRB->UNIDAD		:= SQL->UNIDAD
		TRB->CURSO		:= SQL->CURSO
		TRB->DESPAD		:= SQL->DESPAD
		TRB->CODCUR		:= SQL->CODCUR
		TRB->DESC		:= SQL->DESCR
		TRB->PERLET		:= SQL->PERLET
		TRB->HABILI		:= SQL->HABILI
		TRB->TURMA		:= SQL->TURMA
		TRB->TURNO		:= SQL->TURNO
	endif

	cNumRA := SQL->CODCUR+SQL->PERLET+SQL->HABILI+SQL->TURMA+SQL->NUMRA
	
	While cNumRA == SQL->CODCUR+SQL->PERLET+SQL->HABILI+SQL->TURMA+SQL->NUMRA .and. ! SQL->(Eof())
		IncProc()
		cAtivo := SQL->ATIVO
		dDtSitu := SQL->DTSITU
		cTpTran := SQL->TPTRAN
		SQL->(dbSkip())
	EndDo		
		
	Do Case
	Case cAtivo $ "125" .or. dDtSitu > mv_par09
		TRB->MATRIC	++
	Case cAtivo == "B" .and. cTpTran == "002" //Transferencia Evadidos
		TRB->TRANSF ++
	Case cAtivo == "3" // Transferencia Interna
		TRB->MOVIM ++
	Case cAtivo == "4"
		TRB->TRANC ++
	Case cAtivo == "6"
		TRB->CANC ++				
	Case cAtivo == "7"
		TRB->DESIST ++
	Case cAtivo == "8"
		TRB->OBITO ++
	EndCase

	TRB->( MsUnlock() )	

enddo

Return( NIL )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ PROCREL940 บ Autor ณ Edney Souza        บ Data ณ  06/06/03 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Processa o arquivo TRB gerado montando o relatorio para    บฑฑ
ฑฑบ          ณ vizualizacao.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ EXPL1 - Indica cancelamento pelo usuario                   บฑฑ
ฑฑบ          ณ EXPC2 - Titulo do relatorio                                บฑฑ
ฑฑบ          ณ EXPC3 - Objeto do relatorio                                บฑฑ
ฑฑบ          ณ EXPC4 - Tamanho do relatorio                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                       
Static Function PROCREL940( lEnd, titulo, wnRel, cTamanho )

local lAcaLogo		:= ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
local li			:= 80					// Contadores de linha e pagina
local aTotPer		:= {}
local aTotAlu 		:= { 0, 0, 0, 0, 0, 0, 0 }
local aTotAluPer	:= {}
local aTotAluUnid	:= {}
local cCurso 		:= ""
local cPerLet		:= ""
local cHabili		:= ""
local cUnidade		:= ""
local cTurno		:= ""
local aColTot		:= { 000, 075, 085, 100, 113, 128, 143, 153 }
                                  
titulo := titulo + " / " + StrZero( Val( mv_par06 ), iif( Val( mv_par06 ) >= 10, 2, 1 ) ) + STR0007 + mv_par05 //"o. Semestre de "

/*
0  	      1		    2 		  3		    4	      5		    6		  7		    8		  9		    0         1         2         3         4         5         6         7         8         9         0         1         2
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Unidade : XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXX
Turno   : XXX - XXXXXXXXXXXXXXXXXXXXx
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Curso   : XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXX
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Curso Vigente                              Serie  Turma  Matriculados Movimentac.  Transferidos Trancados    Cancelados   Desistentes  Obitos
                                                         999999999999 999999999999 999999999999 999999999999 999999999999 999999999999 999999999999 
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa variaveis para controlar cursor de progressao     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB")
dbGoTop()

SetRegua( LastRec() )
                                                      
do while TRB->( ! Eof() )  

	IncRegua()

	if li > 55 .or. cUnidade + cTurno # TRB->( UNIDAD + TURNO )
                                
 		if cTurno # TRB->TURNO	
	 		aTotAluPer := { 0, 0, 0, 0, 0, 0, 0 }
	 	endif

 		if cUnidade # TRB->UNIDAD
 			aTotAluPer  := { 0, 0, 0, 0, 0, 0, 0 }
 			aTotAluUnid := { 0, 0, 0, 0, 0, 0, 0 }
 		endif	
 	
		cUnidade := TRB->UNIDAD 
		cTurno   := TRB->TURNO
		
		
		cCabec1 := STR0008 + TRB->UNIDAD + " - " + Posicione( "JA3", 1, xFilial("JA3") + TRB->UNIDAD, "JA3_DESLOC" ) //"Unidade : "
		cCabec2 := STR0009 + TRB->TURNO  + " - " + Tabela( "F5", TRB->TURNO, .F. ) //"Turno   : "
	                                
		if lAcaLogo
			Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo())
		else
	  		Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		endIf

		li := 8

		if cCurso == TRB->CURSO		
			li++
			@ li, 000 PSAY __PrtThinLine()
			li++
			@ li, 000 PSAY STR0011 //"Curso Vigente                              Serie  Turma  Matriculados Movimentac.  Transferidos Trancados    Cancelados   Desistentes  Obitos"
			li++
			@ li, 000 PSAY __PrtThinLine()
			li++
		EndIf		
		
	endif
	
	if cCurso # TRB->CURSO
	

		aTotAlu := { 0, 0, 0, 0, 0, 0, 0 }
		cCurso  := TRB->CURSO 
		        
		li++                                                       
		@ li, 000 PSAY STR0010 + TRB->CURSO + " - " + TRB->DESPAD	 //"Curso   : "
		li++
		@ li, 000 PSAY __PrtThinLine()
		li++
		@ li, 000 PSAY STR0011 //"Curso Vigente                              Serie  Turma  Matriculados Movimentac.  Transferidos Trancados    Cancelados   Desistentes  Obitos"
		li++
		@ li, 000 PSAY __PrtThinLine()
		li++
		
	ElseIf li == 8	
	
	li++
		
	Endif

	
	aTotPer := { 0, 0, 0, 0, 0, 0, 0 }

	cCurso 	:= TRB->CURSO
	cPerLet := TRB->PERLET
	cHabili := TRB->HABILI
	
	do while TRB->( ! EoF() .And. cCurso == TRB->CURSO .And. cPerLet == TRB->PERLET .And. cHabili == TRB->HABILI )
	         
		if cUnidade + cTurno # TRB->( UNIDAD + TURNO )
			exit
		endif	
	           
		@ li, 000 PSAY AllTrim( TRB->DESC ) + " (" + AllTrim( TRB->CODCUR ) + ")"
		@ li, 065 PSAY TRB->PERLET
		@ li, 072 PSAY TRB->TURMA
	
		
		@ li, 075 PSAY Transform( TRB->MATRIC, "@E 999999999" )
		@ li, 085 PSAY Transform( TRB->MOVIM , "@E 999999999" )
		@ li, 100 PSAY Transform( TRB->TRANSF, "@E 999999999" )
		@ li, 113 PSAY Transform( TRB->TRANC , "@E 999999999" )
		@ li, 128 PSAY Transform( TRB->CANC  , "@E 999999999" )
		@ li, 143 PSAY Transform( TRB->DESIST, "@E 999999999" )
		@ li, 153 PSAY Transform( TRB->OBITO , "@E 999999999" )

		If !Empty(TRB->HABILI)
		    li++
			@ li, 000 PSAY Alltrim(Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC")) + " (" + AllTrim(TRB->HABILI) + ")"
			li++
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Totais do periodo letivo, aluno e turma referente ao curso padraoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  		aTotPer[ 1 ] += TRB->MATRIC
  		aTotPer[ 2 ] += TRB->MOVIM
  		aTotPer[ 3 ] += TRB->TRANSF
  		aTotPer[ 4 ] += TRB->TRANC
  		aTotPer[ 5 ] += TRB->CANC
  		aTotPer[ 6 ] += TRB->DESIST
  		aTotPer[ 7 ] += TRB->OBITO
  		
  		aTotAlu[ 1 ] += TRB->MATRIC
  		aTotAlu[ 2 ] += TRB->MOVIM
  		aTotAlu[ 3 ] += TRB->TRANSF
  		aTotAlu[ 4 ] += TRB->TRANC
  		aTotAlu[ 5 ] += TRB->CANC
  		aTotAlu[ 6 ] += TRB->DESIST
  		aTotAlu[ 7 ] += TRB->OBITO

 		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Totais do aluno e de turma no periodo (manha/tarde/noite) do cursoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  		aTotAluPer[ 1 ] += TRB->MATRIC
  		aTotAluPer[ 2 ] += TRB->MOVIM
  		aTotAluPer[ 3 ] += TRB->TRANSF
  		aTotAluPer[ 4 ] += TRB->TRANC
  		aTotAluPer[ 5 ] += TRB->CANC
  		aTotAluPer[ 6 ] += TRB->DESIST
  		aTotAluPer[ 7 ] += TRB->OBITO

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Totais do aluno e de  turma na unidade do cursoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  		aTotAluUnid[ 1 ] += TRB->MATRIC
  		aTotAluUnid[ 2 ] += TRB->MOVIM
  		aTotAluUnid[ 3 ] += TRB->TRANSF
  		aTotAluUnid[ 4 ] += TRB->TRANC
  		aTotAluUnid[ 5 ] += TRB->CANC
  		aTotAluUnid[ 6 ] += TRB->DESIST
  		aTotAluUnid[ 7 ] += TRB->OBITO                 
          
		li ++
         
 		TRB->( dbSkip() )
	  
	enddo

	@ li, aColTot[1] PSAY __PrtThinLine()
   	li++
	                              
	@ li, aColTot[1] PSAY STR0012 //"TOTAL PERอODO LETIVO"
	@ li, aColTot[2] PSAY Transform( aTotPer[ 1 ], "@E 999999999" )
	@ li, aColTot[3] PSAY Transform( aTotPer[ 2 ], "@E 999999999" )
	@ li, aColTot[4] PSAY Transform( aTotPer[ 3 ], "@E 999999999" )
	@ li, aColTot[5] PSAY Transform( aTotPer[ 4 ], "@E 999999999" )
	@ li, aColTot[6] PSAY Transform( aTotPer[ 5 ], "@E 999999999" )
	@ li, aColTot[7] PSAY Transform( aTotPer[ 6 ], "@E 999999999" )
	@ li, aColTot[8] PSAY Transform( aTotPer[ 7 ], "@E 999999999" )

	if cCurso # TRB->CURSO .Or. cUnidade + cTurno # TRB->( UNIDAD + TURNO )
	    
		li ++
	
		@ li, aColTot[1] PSAY STR0013 //"TOTAL ALUNOS"
		@ li, aColTot[2] PSAY Transform( aTotAlu[ 1 ], "@E 999999999" )
		@ li, aColTot[3] PSAY Transform( aTotAlu[ 2 ], "@E 999999999" )
		@ li, aColTot[4] PSAY Transform( aTotAlu[ 3 ], "@E 999999999" )
		@ li, aColTot[5] PSAY Transform( aTotAlu[ 4 ], "@E 999999999" )
		@ li, aColTot[6] PSAY Transform( aTotAlu[ 5 ], "@E 999999999" )
		@ li, aColTot[7] PSAY Transform( aTotAlu[ 6 ], "@E 999999999" )
		@ li, aColTot[8] PSAY Transform( aTotAlu[ 7 ], "@E 999999999" )
		
	endif                                  

	if cUnidade + cTurno # TRB->( UNIDAD + TURNO )
	
		li ++
	
		@ li, aColTot[1] PSAY STR0014 //"TOTAL ALUNOS PERอODO"
		@ li, aColTot[2] PSAY Transform( aTotAluPer[ 1 ], "@E 999999999" )
		@ li, aColTot[3] PSAY Transform( aTotAluPer[ 2 ], "@E 999999999" )
		@ li, aColTot[4] PSAY Transform( aTotAluPer[ 3 ], "@E 999999999" )
		@ li, aColTot[5] PSAY Transform( aTotAluPer[ 4 ], "@E 999999999" )
		@ li, aColTot[6] PSAY Transform( aTotAluPer[ 5 ], "@E 999999999" )
		@ li, aColTot[7] PSAY Transform( aTotAluPer[ 6 ], "@E 999999999" )
		@ li, aColTot[8] PSAY Transform( aTotAluPer[ 7 ], "@E 999999999" )

		if cUnidade # TRB->UNIDAD
	
			li ++
	
			@ li, aColTot[1] PSAY STR0015 //"TOTAL ALUNOS UNIDADE"
			@ li, aColTot[2] PSAY Transform( aTotAluUnid[ 1 ], "@E 999999999" )
			@ li, aColTot[3] PSAY Transform( aTotAluUnid[ 2 ], "@E 999999999" )
			@ li, aColTot[4] PSAY Transform( aTotAluUnid[ 3 ], "@E 999999999" )
			@ li, aColTot[5] PSAY Transform( aTotAluUnid[ 4 ], "@E 999999999" )
			@ li, aColTot[6] PSAY Transform( aTotAluUnid[ 5 ], "@E 999999999" )
			@ li, aColTot[7] PSAY Transform( aTotAluUnid[ 6 ], "@E 999999999" )
			@ li, aColTot[8] PSAY Transform( aTotAluUnid[ 7 ], "@E 999999999" )
	
		endif

	endif	
	
	li += 2

enddo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If aReturn[5]==1
	dbCommitAll()
	
	SET PRINTER TO
	
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apaga arquivos tempor rios							         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SQL")
dbCloseArea()

dbSelectarea("TRB")
dbCloseArea()

Ferase( cArqTmp + GetDbExtension() )
Ferase( cArqTmp + OrdBagExt() )

Return( NIL )
