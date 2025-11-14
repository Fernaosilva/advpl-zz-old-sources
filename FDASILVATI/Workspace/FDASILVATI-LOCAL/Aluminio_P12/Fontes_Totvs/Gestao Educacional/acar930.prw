#INCLUDE "ACAR930.CH"
#INCLUDE "TOPCONN.CH"
			

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ACAR930  บ Autor ณ Gustavo Henrique   บ Data ณ  27/05/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relacao de Turmas / Vagas - Real                           บฑฑ
ฑฑบ          ณ Emite as vagas das turmas por curso, unidade, periodo e    บฑฑ
ฑฑบ          ณ turma, comparando com a quantidade de alunos matriculados, บฑฑ
ฑฑบ          ณ bloqueados em resolucao 63 e cursando dependencia.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAR930()

Local aOrd       := {}
Local cString    := "JAF"
Local cTamanho    := "G"
Local titulo     := STR0001 // "Rela็ใo de Turmas / Vagas - Real"
Local cDesc1     := STR0002 // "Emite Relatorio detalhando as vagas por turma, total "
Local cDesc2     := STR0003 // "de alunos matriculados no semestre anterior e atual, "
Local cDesc3     := STR0004 // "bloqueados pela resolu็ใo 63, e cursando depend๊ncia "

Private cArqTmp  := ""
Private cPerg    := "ACR930"
Private wnrel    := "ACAR930"
Private nomeprog := "ACAR930"
Private aReturn  := { STR0005, 1,STR0006, 2, 2, 1, "",1 }  // "Zebrado"###"Administracao"
Private nLastKey := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()
 
//Adiciona os parametros mv_par10 / mv_par11 no SX1
PutSx1("ACR930","10","Area de ?","De Area ?","From Area ?","MV_CHA","C" ,6,0,0,"G","",;
"JAG", "","","mv_par10","","","","","","","","","","","","","","","","")
     
PutSx1("ACR930","11","Area ate ?","A Area ?","To Area ?","MV_CHB","C" ,6,0,0,"G","",;
"JAG", "","","mv_par11","","","","","","","","","","","","","","","","")

m_pag := 1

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
//ณ mv_par09	 // Tipo                                         ณ
//ณ mv_par10	 // Area de                                      ณ
//ณ mv_par11	 // Area ate                                     ณ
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
Processa({||ACATRB930() })

// Chamada da rotina de impressao do relatขrio...
RptStatus({|lEnd|PROCREL930(@lEnd,titulo,wnRel,cTamanho)})

Return( .T. )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัออออออออออออปฑฑ
ฑฑบPrograma  ณ ACATRB930 บ Autor ณ Gustavo Henrique   บ Data ณ  28/05/03  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯออออออออออออนฑฑ
ฑฑบDescricao ณ Gera arquivo de trabalho com os dados a imprimir no        บฑฑ
ฑฑบ          ณ relatorio.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACATRB930()

local lAchou     := .F.
local aCampos    := {}
local cQuery     := ""
local cPerAnt    := ""
local cHabAnt    := ""
local nTotCurDep := 0
local nTotBloq   := 0
local nTotMatAnt := 0
local nTotMatAtu := 0
local nTotPMatBol:= 0
local nCont      := 0
local aNumra     := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Arquivo de Trabalho			       					 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AAdd( aCampos, { "UNIDAD"	, "C", TamSX3( "JAH_UNIDAD" )[1]	, 0 } )
AAdd( aCampos, { "CURSO"	, "C", TamSX3( "JAH_CURSO"  )[1]	, 0 } )
AAdd( aCampos, { "DESPAD"	, "C", 40							, 0 } )
AAdd( aCampos, { "CODCUR"	, "C", TamSX3( "JAH_CODIGO" )[1]	, 0 } )
AAdd( aCampos, { "DESC"		, "C", 40							, 0 } )
AAdd( aCampos, { "PERLET"	, "C", TamSX3( "JBE_PERLET" )[1]	, 0 } )
AAdd( aCampos, { "HABILI"   , "C", TamSX3( "JBE_HABILI" )[1]    , 0 } )
AAdd( aCampos, { "TURMA" 	, "C", TamSX3( "JBE_TURMA"  )[1]	, 0 } )
AAdd( aCampos, { "TURNO"	, "C", TamSX3( "JAH_TURNO"  )[1]	, 0 } )
AAdd( aCampos, { "CODPRE"	, "C", TamSX3( "JA5_CODPRE" )[1]	, 0 } )
AAdd( aCampos, { "CODSAL"	, "C", TamSX3( "JA5_CODSAL" )[1]	, 0 } )
AAdd( aCampos, { "VAGAS"	, "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "MATANT"	, "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "MATATU"	, "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "DEP"		, "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "ACBLOQ"	, "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "PMATBOL"	, "N", TamSX3( "JBO_LUGAR"  )[1]	, 0 } )
AAdd( aCampos, { "OBS"     	, "C", 15								} )

cArqTmp := CriaTrab(aCampos,.T.)

dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )                               

IndRegua ("TRB", cArqTmp, "UNIDAD + TURNO + CURSO + CODCUR + PERLET + HABILI + TURMA" )

cQuery := "SELECT JAH.JAH_UNIDAD UNIDAD, JAH.JAH_TURNO TURNO, JAF.JAF_COD CURSO, JAF.JAF_DESC DESPAD, "
cQuery += "JAH.JAH_CODIGO CODCUR, JAH.JAH_DESC DESCR, JAR.JAR_PERLET PERLET, JAR.JAR_DPMAX DPMAX, JBO.JBO_TURMA TURMA, "
cQuery += "JBO.JBO_CODPRE CODPRE, JBO.JBO_CODSAL CODSAL, JBO.JBO_LUGAR LUGAR, JAR.JAR_HABILI HABILI"

cQuery += "FROM " + RetSQLName( "JAF" ) + " JAF, "
cQuery += RetSQLName( "JAH" ) + " JAH, "
cQuery += RetSQLName( "JAR" ) + " JAR, "
cQuery += RetSQLName( "JBO" ) + " JBO "

cQuery += "WHERE "
cQuery += "JAF.JAF_FILIAL = '" + xFilial( "JAF" ) + "' AND "
cQuery += "JAH.JAH_FILIAL = '" + xFilial( "JAH" ) + "' AND "
cQuery += "JAR.JAR_FILIAL = '" + xFilial( "JAR" ) + "' AND "
cQuery += "JBO.JBO_FILIAL = '" + xFilial( "JBO" ) + "' AND "

cQuery += "JAH.JAH_CURSO = JAF.JAF_COD AND "
cQuery += "JAH.JAH_VERSAO = JAF.JAF_VERSAO AND "
cQuery += "JAR.JAR_CODCUR = JAH.JAH_CODIGO AND "
cQuery += "JBO.JBO_CODCUR = JAR.JAR_CODCUR AND "
cQuery += "JBO.JBO_PERLET = JAR.JAR_PERLET AND "
cQuery += "JBO.JBO_HABILI = JAR.JAR_HABILI AND "
cQuery += "JAF.JAF_COD BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' AND "
cQuery += "JAH.JAH_UNIDAD BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
cQuery += "JAH.JAH_TURNO BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
cQuery += "JAR.JAR_ANOLET = '" + mv_par05 + "' AND "
cQuery += "JAR.JAR_PERIOD = '" + mv_par06 + "' AND "
cQuery += "JAH.JAH_TIPO = '" + mv_par09 + "' AND "
cQuery += "JAF.JAF_AREA BETWEEN '" + mv_par10 + "' AND '" + mv_par11 + "' AND "

cQuery += "JAF.D_E_L_E_T_ <> '*' AND "
cQuery += "JAH.D_E_L_E_T_ <> '*' AND "
cQuery += "JAR.D_E_L_E_T_ <> '*' AND "
cQuery += "JBO.D_E_L_E_T_ <> '*' "

cQuery += "ORDER BY JAH.JAH_UNIDAD, JAH.JAH_TURNO, JAH.JAH_CURSO, JAH.JAH_CODIGO, JAR.JAR_PERLET, JAR.JAR_HABILI, JBO.JBO_TURMA "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

dbSelectArea ("SQL")
dbGoTop()

count to nCont
dbGoTop()

ProcRegua( nCont )      

JBE->( dbSetOrder( 2 ) )
JBO->( dbSetOrder( 1 ) )

do while SQL->( ! EoF() )

	IncProc()

	if SQL->PERLET > "01"
		cPerAnt := StrZero( Val( SQL->PERLET ) - 1, 2 )
		cHabAnt := AcTrazHab(SQL->CODCUR, cPerAnt, SQL->HABILI)
	else
		cPerAnt := SQL->PERLET
		cHabAnt := SQL->HABILI
	endif
         
	nTotMatAnt := 0    
	nTotMatAtu := 0
	nTotBloq   := 0
	nTotCurDep := 0    
	nTotPMatBol:= 0
	aNumra     := {}
     					
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Totaliza as colunas de matricula no periodo atual/anterior, bloqueados pela ณ
	//ณ resolucao 63 e cursando dependencia                                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JBE->( dbSeek( xFilial( "JBE" ) + SQL->CODCUR + cPerAnt + cHabAnt + SQL->TURMA ) )

	do while JBE->( ! EoF() .And. JBE_FILIAL + JBE_CODCUR + JBE_PERLET + JBE_HABILI + JBE_TURMA == 	xFilial( "JBE" ) + SQL->CODCUR + cPerAnt + cHabAnt + SQL->TURMA )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Se o ano/periodo solicitado for o primeiro, soma apenas alunos com pr้-matricula, ณ
		//ณ caso nใo seja o primeiro ano/periodo soma os matriculados no perํodo anterior     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if JBE->JBE_ATIVO $ "125" 
			if cPerAnt == SQL->PERLET .And. cHabAnt == SQL->HABILI
				if JBE->JBE_SITUAC == "1"
					nTotMatAnt ++
				endif	
			else
				nTotMatAnt ++
			endif	
		endif
                                
		if cPerAnt > "01" .And. JBE->JBE_PERLET == SQL->PERLET .and. JBE->JBE_TIPO$"25"
			nTotBloq ++
		endif
	
		JBE->( dbSkip() ) 	
	
	enddo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Totaliza as colunas de matricula no periodo atual                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JBE->( dbSeek( xFilial( "JBE" ) + SQL->CODCUR + SQL->PERLET + SQL->HABILI + SQL->TURMA ) )
	
	Do while JBE->( ! EoF() .And. JBE_FILIAL + JBE_CODCUR + JBE_PERLET + JBE_HABILI + JBE_TURMA ==;
		xFilial( "JBE" ) + SQL->CODCUR + SQL->PERLET + SQL->HABILI + SQL->TURMA )
		
		if JBE->JBE_ATIVO $ "125" .and. JBE->JBE_SITUAC == "2" .and. ! (JBE->JBE_TIPO $ "25")
			nTotMatAtu ++
		endif                         
		                  
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Totaliza os alunos que estao pre-matriculados no curso, serie e turma atuais e ณ
		//ณ que tem 100% de bolsa.                                                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if JBE->JBE_SITUAC == "1"
			JC5->( dbSeek( xFilial("JC5") + JBE->JBE_NUMRA ) )
			do while JC5->( ! EoF() .And. JC5_FILIAL + JC5_NUMRA == xFilial("JC5") + JBE->JBE_NUMRA )
				if JC5->JC5_PERBOL == 100 .and. JC5->JC5_DTVAL1 <= dDataBase .and. JC5->JC5_DTVAL2 >= dDataBase
					nTotPMatBol ++
					exit
                    endif
				JC5->( dbSkip() )
			enddo
		endif
		
		JBE->( dbSkip() )
		
	enddo
	
	JC7->( dbSetOrder( 6 ) )
	JC7->( dbSeek( xFilial( "JC7" ) + SQL->( CODCUR + PERLET + HABILI + TURMA ) ) )
	
	While JC7->( ! EoF() .And. JC7_FILIAL + JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB + JC7_OUTTUR ==	xFilial("JC7") + SQL->( CODCUR + PERLET + HABILI + TURMA ) )
		
		If Ascan(aNumRa,JC7->JC7_NUMRA) = 0
			nTotCurDep ++
			aadd(aNumra,JC7->JC7_NUMRA)
		endif
	
		JC7->( dbSkip() )
	
	enddo

	if TRB->( dbSeek( SQL->( UNIDAD + TURNO + CURSO + CODCUR + PERLET + HABILI + TURMA ) ) )
		Reclock( "TRB", .F. )
	else	
		Reclock( "TRB", .T. )
	endif
	
	TRB->UNIDAD		:= SQL->UNIDAD
	TRB->CURSO		:= SQL->CURSO
	TRB->DESPAD		:= SQL->DESPAD
	TRB->CODCUR		:= SQL->CODCUR
	TRB->DESC		:= SQL->DESCR
	TRB->PERLET		:= SQL->PERLET
	TRB->HABILI     := SQL->HABILI
	TRB->TURMA		:= SQL->TURMA
	TRB->TURNO		:= SQL->TURNO
	TRB->CODPRE		:= SQL->CODPRE
	TRB->CODSAL		:= SQL->CODSAL
	TRB->VAGAS		:= SQL->LUGAR
	TRB->MATANT		:= nTotMatAnt
	TRB->MATATU		:= nTotMatAtu
	TRB->DEP		:= nTotCurDep
	TRB->ACBLOQ		:= nTotBloq
	TRB->PMATBOL	:= nTotPMatBol
	
	TRB->( MsUnlock() )	

	if SQL->PERLET > "01" .And. JBO->( dbSeek( xFilial( "JBO" ) + SQL->CODCUR + cPerAnt + cHabAnt) )
	
		do while JBO->( ! EoF() .And. JBO_FILIAL + JBO_CODCUR + JBO_PERLET + JBO_HABILI == xFilial( "JBO" ) + SQL->CODCUR + cPerAnt + cHabAnt )
	         
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Soh inclui no relatorio se nao encontrar a turma no periodo atual ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nRegJBO := JBO->( Recno() )
			
			lAchou  := JBO->( dbSeek( xFilial("JBO") + JBO_CODCUR + SQL->PERLET + SQL->HABILI + JBO->JBO_TURMA ) )
			
			JBO->( dbGoTo( nRegJBO ) )
			
			if ! lAchou 

				Reclock( "TRB", .T. )

				TRB->UNIDAD	:= SQL->UNIDAD
				TRB->CURSO	:= SQL->CURSO
				TRB->DESPAD	:= SQL->DESPAD
				TRB->CODCUR	:= SQL->CODCUR
				TRB->DESC	:= SQL->DESCR
				TRB->PERLET	:= SQL->PERLET
				TRB->HABILI := SQL->HABILI
				TRB->TURMA	:= JBO->JBO_TURMA
				TRB->TURNO	:= SQL->TURNO
				TRB->MATANT	:= JBO->JBO_OCUPAD
				TRB->OBS    := STR0021

				TRB->( MsUnlock() )	

			endif
			
	    	JBO->( dbSkip() )
		
		enddo					
	
	endif

	SQL->( dbSkip() )

enddo
  
Return( NIL )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ PROCREL930 บ Autor ณ Gustavo Henrique   บ Data ณ  28/05/03 บฑฑ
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
Static Function PROCREL930( lEnd, titulo, wnRel, cTamanho )

local lAcaLogo		:= ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entr4ada para o Logo.
local li			:= 80					// Contadores de linha e pagina
local nTotPBol      := 0
local nTotTur		:= 0
local nToTurPer		:= 0
local nToTurUnid	:= 0
local nToPBolPer    := 0
local nToPBolUnid   := 0
local aTotPer		:= {}
local aTotAlu		:= {}
local aTotAluPer	:= {}
local aTotAluUnid	:= {}
local cCurso 		:= ""
local cPerLet		:= ""
Local cHabili       := ""
local cUnidade		:= ""
local cTurno		:= ""
                                  
nTipo  := Iif( aReturn[4] == 1, 15, 18 )
titulo := titulo + " / " + StrZero( Val( mv_par06 ), iif( Val( mv_par06 ) >= 10, 2, 1 ) ) + STR0020 + mv_par05

/*
0  	      1		    2 		  3		    4	      5		    6		  7		    8		  9		    0         1         2         3         4         5         6         7         8         9         0         1         2
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Unidade : XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXX
Turno   : XXX - XXXXXXXXXXXXXXXXXXXXx
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Curso   : XXXXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXX
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Curso Vigente                              Serie  Turma  Habilitacao                                                              Predio/      Vagas  Matriculados   Matriculados  DEP  Retidos  Observacao
Sala                Sem. Anterior                     Pre-Req.
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa variaveis para controlar cursor de progressao     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB")
dbGoTop()
aTotAluPer 	:= { 0, 0, 0, 0, 0 }
aTotAluUnid := { 0, 0, 0, 0, 0 }
aTotAlu 	:= { 0, 0, 0, 0, 0 }
aTotPer 	:= { 0, 0, 0, 0, 0 }
SetRegua( LastRec() )
                                                      
do while TRB->( ! Eof() )

	IncRegua()

	if li > 50
		li := 8
		cUnidade := TRB->UNIDAD
		cTurno   := TRB->TURNO
		cCurso   := ""
		
		// Unidade :
		cCabec1 := STR0008 + TRB->UNIDAD + " - " + Posicione( "JA3", 1, xFilial("JA3") + TRB->UNIDAD, "JA3_DESLOC" )
		// Turno   : 
		cCabec2 := STR0009 + TRB->TURNO  + " - " + Tabela( "F5", TRB->TURNO, .F. )
	                                
		if lAcaLogo
			Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo())
		else
	  		Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		endIf
	endif
	IF cUnidade + cTurno # TRB->( UNIDAD + TURNO )
		
		if cTurno # TRB->TURNO
			nToTurPer  := 0
			nToPBolPer := 0
		endif
		
		if cUnidade # TRB->UNIDAD
			nToTurPer   := 0
			nToPBolPer  := 0
			nToTurUnid  := 0
			nToPBolUnid := 0
		endif
		if li != 8
			cUnidade := TRB->UNIDAD
			cTurno   := TRB->TURNO
			li 		 := 8
			// Unidade :
			cCabec1 := STR0008 + TRB->UNIDAD + " - " + Posicione( "JA3", 1, xFilial("JA3") + TRB->UNIDAD, "JA3_DESLOC" )
			// Turno   :
			cCabec2 := STR0009 + TRB->TURNO  + " - " + Tabela( "F5", TRB->TURNO, .F. )
			if lAcaLogo
				Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo())
			else
				Cabec(titulo,cCabec1,cCabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			endIf
		endif
	endif
	
	if cCurso # TRB->CURSO
		cCurso     := TRB->CURSO
		
		li++
		// Curso   :
		@ li, 000 PSAY STR0010 + TRB->CURSO + " - " + TRB->DESPAD
		li++
		@ li, 000 PSAY __PrtThinLine()
		li++
		// Curso Vigente                              Serie  Turma  Predio/Sala  Vagas  Matriculados   Matriculados  DEP  Retidos
		@ li, 000 PSAY STR0011
		li++
		//                                                                              Sem. Anterior                     Res. 63
		@ li, 000 PSAY STR0012
		li++
		@ li, 000 PSAY __PrtThinLine()
		li++
	ENDIF
	cPerLet := TRB->PERLET
	cHabili := TRB->HABILI
	
	do while TRB->( ! EoF() .And. cCurso == TRB->CURSO .And. cPerLet == TRB->PERLET .And. cHabili == TRB->HABILI)
		
		if cUnidade + cTurno # TRB->( UNIDAD + TURNO )
			exit
		endif
	           
		@ li, 000 PSAY substr(AllTrim( TRB->DESC ), 1, 33) + " (" + AllTrim( TRB->CODCUR ) + ")"
		@ li, 043 PSAY TRB->PERLET
		@ li, 050 PSAY TRB->TURMA
		
		@ li, 057 PSAY AllTrim( TRB->CODPRE ) + "/" + AllTrim( TRB->CODSAL )
		@ li, 069 PSAY Transform( TRB->VAGAS , "@E 9999" )
		@ li, 080 PSAY Transform( TRB->MATANT, "@E 9999" )
		@ li, 095 PSAY Transform( TRB->MATATU, "@E 9999" )
		@ li, 103 PSAY Transform( TRB->DEP   , "@E 9999" )
		@ li, 110 PSAY Transform( TRB->ACBLOQ, "@E 9999" )
		@ li, 120 PSAY TRB->OBS
		
		If !Empty(TRB->HABILI)
			li++
			@ li, 000 PSAY Alltrim(Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC")) + " (" + AllTrim(TRB->HABILI) + ")"
			li++
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Totais do periodo letivo, aluno e turma referente ao curso padraoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aTotPer[ 1 ] += TRB->VAGAS
		aTotPer[ 2 ] += TRB->MATANT
		aTotPer[ 3 ] += TRB->MATATU
		aTotPer[ 4 ] += TRB->DEP
		aTotPer[ 5 ] += TRB->ACBLOQ
		
		aTotAlu[ 1 ] += TRB->VAGAS
		aTotAlu[ 2 ] += TRB->MATANT
		aTotAlu[ 3 ] += TRB->MATATU
		aTotAlu[ 4 ] += TRB->DEP
		aTotAlu[ 5 ] += TRB->ACBLOQ
		
		nTotTur	   ++
		nTotPBol   += TRB->PMATBOL
  		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Totais do aluno e de turma no periodo (manha/tarde/noite) do cursoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  		aTotAluPer[ 1 ] += TRB->VAGAS
  		aTotAluPer[ 2 ] += TRB->MATANT
  		aTotAluPer[ 3 ] += TRB->MATATU
  		aTotAluPer[ 4 ] += TRB->DEP
  		aTotAluPer[ 5 ] += TRB->ACBLOQ

    	nToTurPer	++
    	nToPBolPer += TRB->PMATBOL

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Totais do aluno e de  turma na unidade do cursoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  		aTotAluUnid[ 1 ] += TRB->VAGAS
  		aTotAluUnid[ 2 ] += TRB->MATANT
  		aTotAluUnid[ 3 ] += TRB->MATATU
  		aTotAluUnid[ 4 ] += TRB->DEP
  		aTotAluUnid[ 5 ] += TRB->ACBLOQ
                         
    	nToTurUnid	++
    	nToPBolUnid += TRB->PMATBOL
                   
		li ++
         
 		TRB->( dbSkip() )
	  
	enddo

	@ li, 000 PSAY __PrtThinLine()
	li++
	                              
	@ li, 000 PSAY STR0013	// TOTAL PERIODO LETIVO
	@ li, 069 PSAY Transform( aTotPer[ 1 ], "@E 9999" )
	@ li, 080 PSAY Transform( aTotPer[ 2 ], "@E 9999" )
	@ li, 095 PSAY Transform( aTotPer[ 3 ], "@E 9999" )
	@ li, 103 PSAY Transform( aTotPer[ 4 ], "@E 9999" )
	@ li, 110 PSAY Transform( aTotPer[ 5 ], "@E 9999" )
	aTotPer := { 0, 0, 0, 0, 0 }  // comentado para nใo zerar caso saia do loop a baixo na situa็ใo do Exit
	if cCurso # TRB->CURSO .Or. cUnidade + cTurno # TRB->( UNIDAD + TURNO )

	   	li ++

		@ li, 000 PSAY STR0014	// TOTAL ALUNOS
		@ li, 069 PSAY Transform( aTotAlu[ 1 ], "@E 9999" )
		@ li, 080 PSAY Transform( aTotAlu[ 2 ], "@E 9999" )
		@ li, 095 PSAY Transform( aTotAlu[ 3 ], "@E 9999" )
		@ li, 103 PSAY Transform( aTotAlu[ 4 ], "@E 9999" )
		@ li, 110 PSAY Transform( aTotAlu[ 5 ], "@E 9999" )

		li ++

		@ li, 000 PSAY STR0015	// TOTAL TURMAS
		@ li, 069 PSAY Transform( nTotTur, "@E 9999" )
		
		li ++

		// TOTAL ALUNOS PRE-MAT. COM 100% DE BOLSA
		@ li, 000 PSAY STR0022
		@ li, 069 PSAY Transform( nTotPBol, "@E 9999" )

		aTotAlu		:= { 0, 0, 0, 0, 0 }
		nTotTur		:= 0
		nTotPBol	:= 0
	endif

	if cUnidade + cTurno # TRB->( UNIDAD + TURNO )
	
		li ++
		@ li, 000 PSAY __PrtThinLine()
		li ++
	
		@ li, 000 PSAY STR0016	// TOTAL ALUNOS PERIODO
		@ li, 069 PSAY Transform( aTotAluPer[ 1 ], "@E 9999" )
		@ li, 080 PSAY Transform( aTotAluPer[ 2 ], "@E 9999" )
		@ li, 095 PSAY Transform( aTotAluPer[ 3 ], "@E 9999" )
		@ li, 103 PSAY Transform( aTotAluPer[ 4 ], "@E 9999" )
		@ li, 110 PSAY Transform( aTotAluPer[ 5 ], "@E 9999" )

		li ++

		@ li, 000 PSAY STR0017	// TOTAL TURMAS PERIODO
		@ li, 069 PSAY Transform( nToTurPer, "@E 9999" )
		
		li ++
                                                        
		// TOTAL ALUNOS PRE-MAT. COM 100% DE BOLSA PERIODO
		@ li, 000 PSAY STR0023
		@ li, 069 PSAY Transform( nToPBolPer, "@E 9999" )
		aTotAluPer  := { 0, 0, 0, 0, 0 }
		
		if cUnidade # TRB->UNIDAD
	
			li ++
			@ li, 000 PSAY __PrtThinLine()
			li ++
	
			@ li, 000 PSAY STR0018	// TOTAL ALUNOS UNIDADE
			@ li, 069 PSAY Transform( aTotAluUnid[ 1 ], "@E 9999" )
			@ li, 080 PSAY Transform( aTotAluUnid[ 2 ], "@E 9999" )
			@ li, 095 PSAY Transform( aTotAluUnid[ 3 ], "@E 9999" )
			@ li, 103 PSAY Transform( aTotAluUnid[ 4 ], "@E 9999" )
			@ li, 110 PSAY Transform( aTotAluUnid[ 5 ], "@E 9999" )
	
			li ++
	
			@ li, 000 PSAY STR0019	// TOTAL TURMAS UNIDADE
			@ li, 069 PSAY Transform( nToTurUnid, "@E 9999" )

			li ++
	                                                        
			// TOTAL ALUNOS PRE-MATRICULADOS COM 100% DE BOLSA UNIDADE
			@ li, 000 PSAY STR0024
			@ li, 069 PSAY Transform( nToPBolUnid, "@E 9999" )
			aTotAluUnid := { 0, 0, 0, 0, 0 }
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
