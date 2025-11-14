#include "protheus.ch"
#include "fileio.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA635   บAutor  ณRafael Rodrigues    บ Data ณ 17/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Integracao GE com algoritmo de sugestao de grade de aulas  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA180                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA635()
Local cMarca	:= GetMark()	// Flag de marcacao para a markbrowse
Local cArqTur	:= ""			// Nome do arquivo fisico para as turmas

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o grupo de perguntasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSX()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPerguntas da rotina              ณ
//ณ                                 ณ
//ณmv_par01	 -	Ano letivo ?        ณ
//ณmv_par02	 -	Periodo do ano ?    ณ
//ณmv_par03	 -	Area de ?           ณ
//ณmv_par04	 -	Area ate ?          ณ
//ณmv_par05	 -	Curso de ?          ณ
//ณmv_par06	 -	Curso ate ?         ณ
//ณmv_par07	 -	Unidade de ?        ณ
//ณmv_par08	 -	Unidade ate ?       ณ
//ณmv_par09	 -	Turno de ?          ณ
//ณmv_par10	 -	Turno ate ?         ณ
//ณmv_par11	 -	Periodo letivo de ? ณ
//ณmv_par12	 -	Periodo letivo ate ?ณ
//ณmv_par13	 -	Habilitacao de ?    ณ
//ณmv_par14	 -	Habilitacao ate ?   ณ
//ณmv_par15	 -	Turma de ?          ณ
//ณmv_par16	 -	Turma ate ?         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if Pergunte( "ACA635", .T. )
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFiltra as grades de acordo com os parametrosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Processa( {|| AC635Filtr( cMarca, @cArqTur ) }, "Aguarde...", "Filtrando grades para simula็ใo...", .T. )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExibe markbrowse para selecao do usuarioณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AC635Selec( cMarca )
endif

TRBTUR->( dbCloseArea() )
FErase( cArqTur+GetDBExtension() )
dbSelectArea("JA2")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC635FiltrบAutor  ณRafael Rodrigues    บ Data ณ 17/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Seleciona as turmas para simulacao de grade de acordo com  บฑฑ
ฑฑบ          ณ as perguntas preenchidas pelo usuario.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA635                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC635Filtr( cMarca, cArqTur )
Local cQuery	:= ""			// Texto da query
Local nCont		:= 0 			// Contador de linhas da query
Local aStruTur	:= {}			// Estrtura do arquivo de trabalho que sera usado na MarkBrowse das turmas

cQuery := "select JBO_CODCUR, JAH_DESC, JBO_PERLET, JBO_HABILI, JDK_DESC, JBO_TURMA, JBO_CODHOR, JAR_AULA1, JAR_AULA2, JAR_AULA3, JAR_AULA4, JAR_AULA5, JAR_AULA6, JAR_AULA7 "
cQuery += "  from "
cQuery += RetSQLName("JBO")+" JBO, "
cQuery += RetSQLName("JAR")+" JAR left join "+RetSQLName("JDK")+" JDK "
cQuery += "                    on JDK_FILIAL = '"+xFilial("JDK")+"'"
cQuery += "                   and JDK.D_E_L_E_T_ = ' '"
cQuery += "                   and JDK_CODIGO = JAR_HABILI, "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JAF")+" JAF"
cQuery += " where JBO_FILIAL = '"+xFilial("JBO")+"'"
cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"'"
cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"'"
cQuery += "   and JAF_FILIAL = '"+xFilial("JAF")+"'"
cQuery += "   and JBO_CODCUR = JAR_CODCUR"
cQuery += "   and JBO_PERLET = JAR_PERLET"
cQuery += "   and JBO_HABILI = JAR_HABILI"
cQuery += "   and JAR_CODCUR = JAH_CODIGO"
cQuery += "   and JAH_CURSO  = JAF_COD"
cQuery += "   and JAH_VERSAO = JAF_VERSAO"
cQuery += "   and JAR_ANOLET = '"+mv_par01+"'"
cQuery += "   and JAR_PERIOD = '"+mv_par02+"'"
cQuery += "   and JAF_AREA   between '"+mv_par03+"' and '"+mv_par04+"'"
cQuery += "   and JAH_CURSO  between '"+mv_par05+"' and '"+mv_par06+"'"
cQuery += "   and JAH_UNIDAD between '"+mv_par07+"' and '"+mv_par08+"'"
cQuery += "   and JAH_TURNO  between '"+mv_par09+"' and '"+mv_par10+"'"
cQuery += "   and JBO_PERLET between '"+mv_par11+"' and '"+mv_par12+"'"
cQuery += "   and JBO_HABILI between '"+mv_par13+"' and '"+mv_par14+"'"
cQuery += "   and JBO_TURMA  between '"+mv_par15+"' and '"+mv_par16+"'"
cQuery += "   and JBO_CODHOR <> '      '"
cQuery += "   and JBO.D_E_L_E_T_ = ' '"
cQuery += "   and JAR.D_E_L_E_T_ = ' '"
cQuery += "   and JAH.D_E_L_E_T_ = ' '"
cQuery += "   and JAF.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )

QRY->( dbEval( {|| nCont++ } ) )
QRY->( dbGoTop() )

ProcRegua( nCont )

aAdd( aStruTur, { "TRB_OK"    , "C", 2                      , 0 } )
aAdd( aStruTur, { "JBO_CODCUR", "C", TamSX3("JBO_CODCUR")[1], 0 } )
aAdd( aStruTur, { "JAH_DESC"  , "C", TamSX3("JAH_DESC"  )[1], 0 } )
aAdd( aStruTur, { "JBO_PERLET", "C", TamSX3("JBO_PERLET")[1], 0 } )
aAdd( aStruTur, { "JBO_HABILI", "C", TamSX3("JBO_HABILI")[1], 0 } )
aAdd( aStruTur, { "JDK_DESC"  , "C", TamSX3("JDK_DESC"  )[1], 0 } )
aAdd( aStruTur, { "JBO_TURMA" , "C", TamSX3("JBO_TURMA" )[1], 0 } )
aAdd( aStruTur, { "JBO_CODHOR", "C", TamSX3("JBO_CODHOR")[1], 0 } )
aAdd( aStruTur, { "JAR_AULA1" , "C", TamSX3("JAR_AULA1" )[1], 0 } )
aAdd( aStruTur, { "JAR_AULA2" , "C", TamSX3("JAR_AULA2" )[1], 0 } )
aAdd( aStruTur, { "JAR_AULA3" , "C", TamSX3("JAR_AULA3" )[1], 0 } )
aAdd( aStruTur, { "JAR_AULA4" , "C", TamSX3("JAR_AULA4" )[1], 0 } )
aAdd( aStruTur, { "JAR_AULA5" , "C", TamSX3("JAR_AULA5" )[1], 0 } )
aAdd( aStruTur, { "JAR_AULA6" , "C", TamSX3("JAR_AULA6" )[1], 0 } )
aAdd( aStruTur, { "JAR_AULA7" , "C", TamSX3("JAR_AULA7" )[1], 0 } )

cArqTur := CriaTrab( aStruTur, .T. )
dbUseArea( .T., "DBFCDX", cArqTur, "TRBTUR", .F., .F. )

while QRY->( !eof() )
	IncProc( "Filtrando grades para simula็ใo..." )
	
	RecLock( "TRBTUR", .T. )
	TRBTUR->TRB_OK		:=	cMarca
	TRBTUR->JBO_CODCUR	:=	QRY->JBO_CODCUR
	TRBTUR->JAH_DESC	:=	QRY->JAH_DESC
	TRBTUR->JBO_PERLET	:=	QRY->JBO_PERLET
	TRBTUR->JBO_HABILI	:=	QRY->JBO_HABILI
	TRBTUR->JDK_DESC	:=	QRY->JDK_DESC
	TRBTUR->JBO_TURMA	:=	QRY->JBO_TURMA
	TRBTUR->JBO_CODHOR	:=	QRY->JBO_CODHOR
	TRBTUR->JAR_AULA1	:=	QRY->JAR_AULA1
	TRBTUR->JAR_AULA2	:=	QRY->JAR_AULA2
	TRBTUR->JAR_AULA3	:=	QRY->JAR_AULA3
	TRBTUR->JAR_AULA4	:=	QRY->JAR_AULA4
	TRBTUR->JAR_AULA5	:=	QRY->JAR_AULA5
	TRBTUR->JAR_AULA6	:=	QRY->JAR_AULA6
	TRBTUR->JAR_AULA7	:=	QRY->JAR_AULA7
	TRBTUR->( msUnlock() )
	
	QRY->( dbSkip() )
end

QRY->( dbCloseArea() )
dbSelectArea( "TRBTUR" )	// Apos um dbCloseArea, sempre ative algum outro alias

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC635SelecบAutor  ณRafael Rodrigues    บ Data ณ 18/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exibe as turmas filtradas para selecao do usuario numa     บฑฑ
ฑฑบ          ณ markbrowse                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA635                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC635Selec( cMarca )
Local oMark						// Objeto da markbrowse de turmas
Local oDlgSel					// Objeto da dialog
Local lInverte	:= .F.			// Controlador de inversao de selecao
Local aCores	:= { {"BR_VERDE", "Turma disponํvel"}, {"BR_AMARELO", "Turma sem grupo de horแrios definido"} }
Local aButtons	:= { {"br_branco", { || BrwLegenda( "Legenda", "Status para simula็ใo", aCores ) }, "Legenda"} }
Local nOpcA		:= 0			// Conrolador de confirmacao da dialog
Local nPos		:= 0 			// Ponteiro de item de array
Local aGrades	:= {}			// Gerenciador de variedade de grades (dias de aula + grupo de horarios)
Local aSeries	:= {}			// Gerenciador de series ( curso + periodo letivo + habilitacao )
Local aTurmas	:= {}			// Gerenciador de turmas x grades
Local aCpos		:= {}			// Colunas visiveis na markbrowse

aAdd( aCpos, { "TRB_OK"     ,, " "              , "" } )
aAdd( aCpos, { "JBO_CODCUR" ,, "Curso vigente"  , "" } )
aAdd( aCpos, { "JAH_DESC"   ,, "Descri็ใo"      , "" } )
aAdd( aCpos, { "JBO_PERLET" ,, "Per.Let"        , "" } )
aAdd( aCpos, { "JBO_HABILI" ,, "Habilita็ใo"    , "" } )
aAdd( aCpos, { "JDK_DESC"   ,, "Descri็ใo"      , "" } )
aAdd( aCpos, { "JBO_TURMA"  ,, "Turma"          , "" } )

TRBTUR->( dbGoTop() )

define msDialog oDlgSel title "Sele็ใo de turmas" from 00,00 to 500,600 pixel
@ 13,03 say "Selecione as turmas que terใo suas grades simuladas" size 200,008 of oDlgSel pixel

oMark := MsSelect():New( "TRBTUR", "TRB_OK", , aCpos, @lInverte, @cMarca, { 022, 002, 250, 300 } ,,, oDlgSel )
oMark:oBrowse:lHasMark    := .T.
oMark:oBrowse:lCanAllMark := .F.
//oMark:oBrowse:aColumns[1]:bData := {|SETVAL| IF(SETVAL==NIL, TRBTUR->JBE_SITUAC, TRBTUR->JBE_SITUAC:= SETVAL )}
//oMark:bAval := {|| AC830Mark( cMark, cCodCur, cPerLet, cHabili, cTurma ), oMark:oBrowse:Refresh() }

oMark:oBrowse:Refresh()

activate msDialog oDlgSel on init EnchoiceBar( oDlgSel, { || (nOpcA := 1, oDlgSel:end()) },{|| (nOpca := 0, oDlgSel:end()) },,aButtons) center

if nOpcA == 1

	Processa( {|| AC635Proc( cMarca, @aTurmas, @aSeries, @aGrades ) }, "Aguarde", "Verificando varia็๕es de grades..." )

endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC635Proc บAutor  ณRafael Rodrigues    บ Data ณ 18/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gerencia o processamento das etapas da simulacao.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA635                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC635Proc( cMarca, aTurmas, aSeries, aGrades )
Local nInd		:= 0	// Controlador de laco
Local aSlots	:= {}	// Slots de grades
Local aDiscip	:= {}	// Disciplinas dos curriculos
Local aProfs	:= {}	// Professores das turmas

ProcRegua( 5 )			// 5 etapas

IncProc( "Verificando varia็๕es de grades..." )
AC635Grd( cMarca, @aTurmas, @aGrades )

IncProc( "Calculando slots de aulas..." )
for nInd := 1 to len( aGrades )
	// 	Sintaxe da AC635Slots --> AC635Slots( cCodHor, lAula1, lAula2, lAula3, lAula4, lAula5, lAula6, lAula7 )
	aAdd( aSlots, AC635Slots( aGrades[nInd,1], aGrades[nInd,2] == "1", aGrades[nInd,3] == "1", aGrades[nInd,4] == "1", aGrades[nInd,5] == "1", aGrades[nInd,6] == "1", aGrades[nInd,7] == "1", aGrades[nInd,8] == "1" ) )
next nInd

IncProc( "Verificando disciplinas das grades..." )
AC635Dis( aTurmas, @aSeries, @aDiscip )

IncProc( "Verificando professores das grades..." )
AC635Prof( aTurmas, aSeries, aDiscip, @aProfs )

IncProc( "Atualizando arquivo de saํda..." )
AC635Exp( aSlots, aSeries, aTurmas, aDiscip, aProfs, "global.cfg" )

IncProc( "Executando algoritmo..." )
WinExec( "c:\mp8\system\grasp.exe global.cfg grasp-pr.cfg _temp.cfg" )

IncProc( "Capturando resultado da simula็ใo..." )
AC635Res( aTurmas, aSlots, aDiscip, aProfs )

Aviso( "Sucesso!", "Simula็ใo finalizada! Consulte as grades de aulas para visualiza็ใo dos resultados.", {"Ok"} )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC635Grd  บAutor  ณRafael Rodrigues    บ Data ณ 18/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica as variedades de grades das turmas selecionadas,  บฑฑ
ฑฑบ          ณ de acordo com os codigos de grupos de horarios e dias      บฑฑ
ฑฑบ          ณ letivos configurados para cada uma.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA635                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC635Grd( cMarca, aTurmas, aGrades )

TRBTUR->( dbGoTop() )
while TRBTUR->( !eof() )
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica apenas as turmas marcadasณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if TRBTUR->TRB_OK == cMarca
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se ja existe outra grade com a mesma configuracao de dias letivos ณ
		//ณe codigo de horarios, pois ambas utilizarao o mesmo padrao de grades para  ณ
		//ณsimulacao da grade de aulas                                                ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if ( nPos := aScan( aGrades, {|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8] == TRBTUR->( JBO_CODHOR+JAR_AULA1+JAR_AULA2+JAR_AULA3+JAR_AULA4+JAR_AULA5+JAR_AULA6+JAR_AULA7 ) } ) ) == 0
			TRBTUR->( aAdd( aGrades, { JBO_CODHOR, JAR_AULA1, JAR_AULA2, JAR_AULA3, JAR_AULA4, JAR_AULA5, JAR_AULA6, JAR_AULA7 } ) )
			nPos := Len( aGrades )
		endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณControla qual configuracao de grade cada turma utilizaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		TRBTUR->( aAdd( aTurmas, { JBO_CODCUR, JBO_PERLET, JBO_HABILI, JBO_TURMA, nPos, {} } ) )
	endif
	
	TRBTUR->( dbSkip() )
end

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC635SlotsบAutor  ณRafael Rodrigues    บ Data ณ 17/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Converte os dias de aula e codigos de horario em slots que บฑฑ
ฑฑบ          ณ contenham o minuto inicial e o minuto final da aula, a     บฑฑ
ฑฑบ          ณ partir da meia noite do domingo.                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 - Codigo da tabela de horarios a ser utilizada       บฑฑ
ฑฑบ          ณ ExpL1 - Flag se possui aula aos domingos                   บฑฑ
ฑฑบ          ณ ExpL2 - Flag se possui aula as segundas                    บฑฑ
ฑฑบ          ณ ExpL3 - Flag se possui aula as tercas                      บฑฑ
ฑฑบ          ณ ExpL4 - Flag se possui aula as quartas                     บฑฑ
ฑฑบ          ณ ExpL5 - Flag se possui aula as quintas                     บฑฑ
ฑฑบ          ณ ExpL6 - Flag se possui aula as sextas                      บฑฑ
ฑฑบ          ณ ExpL7 - Flag se possui aula aos sabados                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ ExpA1 - Array com a seguinte estrutura                     บฑฑ
ฑฑบ          ณ ExpA1[1] - Array unidimensional com os minutos iniciais de บฑฑ
ฑฑบ          ณ            cada dia letivo.                                บฑฑ
ฑฑบ          ณ            Ex: ExpA1[1,n] = 1870 (07:10 da segunda-feira)  บฑฑ
ฑฑบ          ณ ExpA1[2] - Array multidimensional com os slots de aulas de บฑฑ
ฑฑบ          ณ            cada dia letivo.                                บฑฑ
ฑฑบ          ณ ExpA1[2,n] - Array dos slots do enesimo dia letivo.        บฑฑ
ฑฑบ          ณ ExpA1[2,n,1] - Array do primeiro slot do enesimo dia.      บฑฑ
ฑฑบ          ณ ExpA1[2,n,1,1] - Minuto inicial do primeiro slot...        บฑฑ
ฑฑบ          ณ ExpA1[2,n,1,2] - Minuto final do primeiro slot...          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA635                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC635Slots( cCodHor, lAula1, lAula2, lAula3, lAula4, lAula5, lAula6, lAula7 )
Local nInd		:= 0		// contador de laco
Local aRet		:= {{},{}}	// array de retorno
Local aAulas	:= { lAula1, lAula2, lAula3, lAula4, lAula5, lAula6, lAula7 }

JBD->( dbSetOrder(1) )		// Cadastro de grupos de horarios

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLaco para calcular os slots de cada dia que tenha aulaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
for nInd := 1 to 7
	if aAulas[nInd]
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณReposiciona a JBD na primeira linha do horarioณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JBD->( dbSeek( xFilial("JBD")+cCodHor ) )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณIdentifica o horario de inicio da primeira aula do dia para acumular retornoณ
		//ณE inclui uma matriz na segunda posicao do retorno para poder acumular todos ณ
		//ณos horarios relativos a este dia.                                           ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aAdd( aRet[1], ACMinutos( Str(nInd,1), JBD->JBD_HORA1 ) )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAdiciona minuto inicial e final de cada aula no array de retornoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		while JBD->( !eof() .and. JBD_FILIAL+JBD_CODIGO == xFilial("JBD")+cCodHor )
			aAdd( aRet[2], { ACMinutos( Str(nInd,1), JBD->JBD_HORA1 ), ACMinutos( Str(nInd,1), JBD->JBD_HORA2 ) } )
			JBD->( dbSkip() )
		end
	endif
next nInd

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC635Dis  บAutor  ณRafael Rodrigues    บ Data ณ 18/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica as disciplinas das grades curriculares das turmas บฑฑ
ฑฑบ          ณ selecionadas.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA635                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC635Dis( aTurmas, aSeries, aDiscip )
Local cIn		:= ""							// Expressao que sera usada no IN da query
Local nInd		:= 0							// Contador de laco
Local cQuery	:= ""							// String de query
Local lMSSQL	:= "MSSQL"$Upper(TCGetDB())		// Indentificador se a base de dados eh MS-SQL
Local lMySQL	:= "MSSQL"$Upper(TCGetDB())		// Indentificador se a base de dados eh MySQL
Local nPos		:= 0 							// Ponteiro de item de array

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a string que sera usada na clausula IN da query, inserindo apenasณ
//ณuma vez cada chave de curso vigente + periodo letivo + habilitacao     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
for nInd := 1 to len( aTurmas )
	if !( aTurmas[nInd,1]+aTurmas[nInd,2]+aTurmas[nInd,3] $ cIn )
		cIn += "'"+aTurmas[nInd,1]+aTurmas[nInd,2]+aTurmas[nInd,3]+"', "
		
		aAdd( aSeries, { aTurmas[nInd,1], aTurmas[nInd,2], aTurmas[nInd,3], {} } )
	endif
next nInd

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRetira a ultima virgula da stringณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cIn := Left( cIn, Len(cIn) - 2 )

cQuery := "select JAS_CODCUR, JAS_PERLET, JAS_HABILI, JAS_CODDIS, JAS_QAULAS, JAY_COMPLE "
cQuery += "  from "
cQuery += RetSQLName("JAS")+" JAS, "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JAY")+" JAY "
cQuery += " where JAS_FILIAL = '"+xFilial("JAS")+"'"
cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"'"
cQuery += "   and JAY_FILIAL = '"+xFilial("JAY")+"'"
cQuery += "   and JAS_CODCUR = JAH_CODIGO"
cQuery += "   and JAH_CURSO  = JAY_CURSO"
cQuery += "   and JAH_VERSAO = JAY_VERSAO"
cQuery += "   and JAY_PERLET = JAS_PERLET"
cQuery += "   and JAY_HABILI = JAS_HABILI"
cQuery += "   and JAY_CODDIS = JAS_CODDIS"
if lMSSQL
	cQuery += "   and JAS_CODCUR + JAS_PERLET + JAS_HABILI in ("+cIn+")"
elseif lMySQL
	cQuery += "   and Concat( JAS_CODCUR, JAS_PERLET, JAS_HABILI ) in ("+cIn+")"
else
	cQuery += "   and JAS_CODCUR || JAS_PERLET || JAS_HABILI in ("+cIn+")"
endif
cQuery += "   and JAS.D_E_L_E_T_ = ' '"
cQuery += "   and JAY.D_E_L_E_T_ = ' '"
cQuery += "   and JAH.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery( cQuery )
dbUseAreA( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )
TCSetField( "QRY", "JAS_QAULAS", "N", TamSX3("JAS_QAULAS")[1], TamSX3("JAS_QAULAS")[2] )

while QRY->( !eof() )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณBusca as series da mesma chave de curso vigente + periodo letivo + habilitacaoณ
	//ณarmazenando as posicoes das disciplinas de suas grades                        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nPos := aScan( aSeries, {|x| x[1]+x[2]+x[3] == QRY->( JAS_CODCUR+JAS_PERLET+JAS_HABILI ) } )
	aAdd( aSeries[nPos,4], len( aDiscip )+1 )

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAdiciona as disciplinas de cada serie no array aDiscipณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	QRY->( aAdd( aDiscip, { JAS_CODCUR, JAS_PERLET, JAS_HABILI, JAS_CODDIS, if( !Empty(JAS_QAULAS), JAS_QAULAS, 1), if( !Empty(JAY_COMPLE), JAY_COMPLE, "1"), nPos } ) )

	QRY->( dbSkip() )
end
QRY->( dbCloseArea() )
dbSelectArea("JA2")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC635Prof บAutor  ณRafael Rodrigues    บ Data ณ 21/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Seleciona os professores alocados para cada disciplina de  บฑฑ
ฑฑบ          ณ cada grade.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA635                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC635Prof( aTurmas, aSeries, aDiscip, aProfs )
Local cIn		:= ""							// Expressao que sera usada no IN da query
Local nInd		:= 0							// Contador de laco
Local cQuery	:= ""							// String de query
Local lMSSQL	:= "MSSQL"$Upper(TCGetDB())		// Indentificador se a base de dados eh MS-SQL
Local lMySQL	:= "MSSQL"$Upper(TCGetDB())		// Indentificador se a base de dados eh MySQL
Local nPosProf	:= 0 							// Ponteiro de item de array
Local nIndDis	:= 0 							// Ponteiro de item de array
Local nPosDis	:= 0 							// Ponteiro de item de array
Local nPosTur	:= 0 							// Ponteiro de item de array

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a string que sera usada na clausula IN da query, inserindo apenasณ
//ณuma vez cada chave de curso vigente + periodo letivo + habilitacao     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
for nInd := 1 to len( aSeries )
	cIn += "'"+aSeries[nInd,1]+aSeries[nInd,2]+aSeries[nInd,3]+"', "
next nInd

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRetira a ultima virgula da stringณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cIn := Left( cIn, Len(cIn) - 2 )

cQuery := "select JAS_MATPRF, JAS_CODCUR, JAS_PERLET, JAS_HABILI, JAS_CODDIS "
cQuery += "  from "
cQuery += RetSQLName("JAS")+" JAS "
cQuery += " where JAS_FILIAL = '"+xFilial("JAS")+"'"
cQuery += "   and JAS_MATPRF <> ' '"
if lMSSQL
	cQuery += "   and JAS_CODCUR + JAS_PERLET + JAS_HABILI in ("+cIn+")"
elseif lMySQL
	cQuery += "   and Concat( JAS_CODCUR, JAS_PERLET, JAS_HABILI ) in ("+cIn+")"
else
	cQuery += "   and JAS_CODCUR || JAS_PERLET || JAS_HABILI in ("+cIn+")"
endif
cQuery += "   and JAS.D_E_L_E_T_ = ' '"
cQuery += " order by JAS_MATPRF"

cQuery := ChangeQuery( cQuery )
dbUseAreA( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )

while QRY->( !eof() )

	if ( nPosProf := aScan( aProfs, {|x| x[1] == QRY->JAS_MATPRF } ) ) == 0
		aAdd( aProfs, { QRY->JAS_MATPRF, {} } )
		nPosProf := Len( aProfs )
	endif
	
//	QRY->( aAdd( aDiscip, { JAS_CODCUR, JAS_PERLET, JAS_HABILI, JAS_CODDIS, if( !Empty(JAS_QAULAS), JAS_QAULAS, 1), if( !Empty(JAY_COMPLE), JAY_COMPLE, "1"), nPos } ) )
	nIndDis := aScan( aDiscip, {|x| x[1]+x[2]+x[3]+x[4] == QRY->( JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_CODDIS ) } )
	if ( nPosDis := aScan( aProfs[nPosProf,2], {|x| x[1] == nIndDis } ) ) == 0
		aAdd( aProfs[nPosProf,2], { nIndDis, {} } )
		nPosDis := Len( aProfs[nPosProf,2] )
	endif
	
	for nInd := 1 to len( aTurmas )
		if aTurmas[nInd,1]+aTurmas[nInd,2]+aTurmas[nInd,3] == QRY->( JAS_CODCUR+JAS_PERLET+JAS_HABILI )
			aAdd( aProfs[nPosProf,2,nPosDis,2], nInd )
		endif
	next nInd
	
	QRY->( dbSkip() )
end
QRY->( dbCloseArea() )
dbSelectArea("JA2")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC635Exp  บAutor  ณRafael Rodrigues    บ Data ณ 18/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exporta os dados para o arquivo texto                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA635                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC635Exp( aSlots, aSeries, aTurmas, aDiscip, aProfs, cArquivo )
Local nInd1	:= 	0		// Contador de laco
Local nInd2	:= 	0		// Contador de laco
Local cBuff	:= ""		// Buffer
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณApaga o arquivo antigo caso existaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if File( cArquivo )
	FErase( cArquivo )
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCabecalho da primeira secao e total de gradesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AcaLog( cArquivo, "[escola]" )
AcaLog( cArquivo, "grades="+Alltrim(Str(len(aSlots))) )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrades e slots de aulaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
for nInd1 := 1 to len( aSlots )
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณNa posicao 1 de cada grade existem os slots iniciais de cada diaณ
	//ณNa posicao 2 de cada grade existem os slots das aulas           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AcaLog( cArquivo, "codigo="+Alltrim(Str(nInd1)) )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava todos os slots da gradeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AcaLog( cArquivo, "slots="+Alltrim(Str(len( aSlots[nInd1, 2] ))) )
	for nInd2 := 1 to len( aSlots[nInd1, 2] )
`		AcaLog( cArquivo, StrZero( aSlots[nInd1, 2, nInd2, 1], 4 )+" "+StrZero( aSlots[nInd1, 2, nInd2, 2], 4 ) )
	next nInd2

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava os slots iniciais de cada dia da gradeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AcaLog( cArquivo, "dias="+Alltrim(Str(len( aSlots[nInd1, 1] ))) )
	for nInd2 := 1 to len( aSlots[nInd1, 1] )
		AcaLog( cArquivo, StrZero( aSlots[nInd1, 1, nInd2], 4 ) )
	next nInd2

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInformacao "variavel" sempre zeroณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AcaLog( cArquivo, "coordenadas=0" )

next nInd1

//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSalta linhaณ
//ภฤฤฤฤฤฤฤฤฤฤฤู
AcaLog( cArquivo, "" )

//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDisciplinasณ
//ภฤฤฤฤฤฤฤฤฤฤฤู
AcaLog( cArquivo, "[materia]" )
AcaLog( cArquivo, "quantidade="+Alltrim(Str(len(aDiscip))) )
for nInd1 := 1 to len( aDiscip )
	AcaLog( cArquivo, "codigo="+Alltrim(Str(nInd1)) )
	AcaLog( cArquivo, "cargahoraria="+Alltrim(Str(aDiscip[nInd1,5])) )
	AcaLog( cArquivo, "serie="+Alltrim(Str(aDiscip[nInd1,7])) )
	AcaLog( cArquivo, "nivel="+Alltrim(aDiscip[nInd1,6]) )
next nInd1

//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSalta linhaณ
//ภฤฤฤฤฤฤฤฤฤฤฤู
AcaLog( cArquivo, "" )

//ฺฤฤฤฤฤฟ
//ณSerieณ
//ภฤฤฤฤฤู
AcaLog( cArquivo, "[serie]" )
AcaLog( cArquivo, "quantidade="+Alltrim(Str(len(aSeries))) )
for nInd1 := 1 to len( aSeries )
	AcaLog( cArquivo, "codigo="+Alltrim(Str(nInd1)) )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณConta quantas turmas pertencem a cada serie e exporta os codigos de turma e grade utilizadas ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nInd2 := 0
	aEval( aTurmas, {|x| if( x[1]+x[2]+x[3] == aSeries[nInd1,1]+aSeries[nInd1,2]+aSeries[nInd1,3], nInd2++, nil ) } )
	AcaLog( cArquivo, "turmas="+Alltrim(Str(nInd2)) )
	for nInd2 := 1 to len( aTurmas )
		if aTurmas[nInd2,1]+aTurmas[nInd2,2]+aTurmas[nInd2,3] == aSeries[nInd1,1]+aSeries[nInd1,2]+aSeries[nInd1,3]
			AcaLog( cArquivo, Alltrim(Str(nInd2))+" "+Alltrim(Str(aTurmas[nInd2,5])) )
		endif
	next nInd2
	
	AcaLog( cArquivo, "materias="+Alltrim(Str(len(aSeries[nInd1,4]))) )
	for nInd2 := 1 to len( aSeries[nInd1,4] )
		AcaLog( cArquivo, Alltrim(Str(aSeries[nInd1,4,nInd2])) )
	next nInd2
next nInd1

//ฺฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSalta linhaณ
//ภฤฤฤฤฤฤฤฤฤฤฤู
AcaLog( cArquivo, "" )

//ฺฤฤฤฤฤฤฤฤฤฟ
//ณProfessorณ
//ภฤฤฤฤฤฤฤฤฤู
AcaLog( cArquivo, "[professor]" )
AcaLog( cArquivo, "quantidade="+Alltrim(Str(len(aProfs))) )
for nInd1 := 1 to len( aProfs )
	AcaLog( cArquivo, "codigo="+Alltrim(Str(nInd1)) )
	
	AcaLog( cArquivo, "materias="+Alltrim(Str(Len(aProfs[nInd1,2]))) )
	for nInd2 := 1 to len( aProfs[nInd1,2] )
		cBuff := Alltrim( Str( aProfs[nInd1,2,nInd2,1] ) )+" "
		cBuff += Alltrim( Str( Len( aProfs[nInd1,2,nInd2,2] ) ) )+" "
		aEval( aProfs[nInd1,2,nInd2,2], {|x| cBuff += Alltrim( Str( x ) )+" " } )
		AcaLog( cArquivo, Alltrim(cBuff) )
	next nInd2
	
	for nInd2 := 1 to len( aSlots )
		AcaLog( cArquivo, "indisponibilidades=0" )
	next nInd2

	for nInd2 := 1 to len( aSlots )
		AcaLog( cArquivo, "preferencias=0" )
	next nInd2
	
	AcaLog( cArquivo, "dayoff=0" )
next nInd1

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA635   บAutor  ณMicrosiga           บ Data ณ  08/22/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC635Res( aTurmas, aSlots, aDiscip, aProfs )
Local cLinha	:= ""
Local nQtdGrd	:= 0
Local nTurma	:= 0
Local nTurmas	:= 0
Local nInd0		:= 0
Local nInd1		:= 0
Local nInd2		:= 0
Local cDiaSem	:= ""
Local cHora1	:= ""
Local cHora2	:= ""
Local cDiaAnt	:= "0"
Local nItemJBL	:= 1

nHdl := FOpen( "_temp.cfg", FO_READ )
if nHdl < 0
	MsgStop( "Nใo foi possivel abrir o arquivo!" )
	Return
endif

while !("grades="$cLinha) .and. LeLinha( nHdl, @cLinha ) > 0
	//
end

if !("grades="$cLinha)
	MsgStop( "Nใo foi possivel encontrar o texto grades= no arquivo!" )
	Return
endif

JBK->( dbSetOrder(1) )
JBL->( dbSetOrder(1) )

nQtdGrd := Val( StrTran( cLinha, "grades=", "" ) )
for nInd0 := 1 to nQtdGrd
	while !("turmas="$cLinha) .and. LeLinha( nHdl, @cLinha ) > 0
		//
	end
	nTurmas := Val( StrTran( cLinha, "turmas=", "" ) )
	for nInd1 := 1 to nTurmas

		while !("turma="$cLinha) .and. LeLinha( nHdl, @cLinha ) > 0
			//
		end
		nTurma := Val( StrTran( cLinha, "turma=", "" ) )
		
		// Limpa a JBL para gravacao
		while JBL->( dbSeek( xFilial("JBL")+aTurmas[nTurma,1]+aTurmas[nTurma,2]+aTurmas[nTurma,3]+aTurmas[nTurma,4] ) )
			RecLock("JBL",.F.)
			JBL->( dbDelete() )
			JBL->( msUnlock() )
		end
		
		if JBK->( !dbSeek( xFilial("JBK")+aTurmas[nTurma,1]+aTurmas[nTurma,2]+aTurmas[nTurma,3]+aTurmas[nTurma,4] ) )
			RecLock("JBK",.T.)
			JBK->JBK_FILIAL	:= xFilial("JBK")
			JBK->JBK_CODCUR	:= aTurmas[nTurma,1]
			JBK->JBK_PERLET	:= aTurmas[nTurma,2]
			JBK->JBK_HABILI	:= aTurmas[nTurma,3]
			JBK->JBK_TURMA	:= aTurmas[nTurma,4]
			JBK->JBK_ATIVO	:= "1"
			JBL->( msUnlock() )
		endif
		
		cDiaAnt := ""
		for nInd2 := 1 to len( aSlots[aTurmas[nTurma,5],2] )
			LeLinha( nHdl, @cLinha )
			ACDiaHora( aSlots[aTurmas[nTurma,5],2,nInd2,1], @cDiaSem, @cHora1 )
			ACDiaHora( aSlots[aTurmas[nTurma,5],2,nInd2,2], @cDiaSem, @cHora2 )
			
			if cDiaSem <> cDiaAnt
				cDiaAnt := cDiaSem
				nItemJBL := 1
			endif
			
			RecLock("JBL",.T.)
			JBL->JBL_FILIAL	:= xFilial("JBL")
			JBL->JBL_CODCUR	:= aTurmas[nTurma,1]
			JBL->JBL_PERLET	:= aTurmas[nTurma,2]
			JBL->JBL_HABILI	:= aTurmas[nTurma,3]
			JBL->JBL_TURMA	:= aTurmas[nTurma,4]
			JBL->JBL_DIASEM	:= cDiaSem
			JBL->JBL_ITEM	:= StrZero( nItemJBL++, TamSX3("JBL_ITEM")[1] )
			JBL->JBL_CODHOR	:= Posicione("JBO",1,xFilial("JBO")+aTurmas[nTurma,1]+aTurmas[nTurma,2]+aTurmas[nTurma,3]+aTurmas[nTurma,4], "JBO_CODHOR")
			JBL->JBL_HORA1	:= cHora1
			JBL->JBL_HORA2	:= cHora2
			JBL->JBL_CODDIS	:= aDiscip[Val( cLinha ),4]
			JBL->JBL_CODLOC	:= JBO->JBO_CODLOC
			JBL->JBL_CODPRE	:= JBO->JBO_CODPRE
			JBL->JBL_ANDAR	:= JBO->JBO_ANDAR
			JBL->JBL_CODSAL	:= JBO->JBO_CODSAL
			JBL->JBL_MATPRF	:= Posicione("JAS",2,xFilial("JAS")+aTurmas[nTurma,1]+aTurmas[nTurma,2]+aTurmas[nTurma,3]+aDiscip[Val( cLinha ),4],"JAS_MATPRF")
			JBL->JBL_REMUNE	:= "1"
			JBL->( msUnlock() )
		next nInd2
	next nInd1
next nInd0

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACDiaHora บAutor  ณRafael Rodrigues    บ Data ณ 22/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Transforma minutos em dia da semana e horario.             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA635                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACDiaHora( nMinutos, cDiaSem, cHora )
Local nDia	:= NoRound( nMinutos / 1440, 0 )
Local nHora	:= NoRound( ( nMinutos - ( nDia * 1440 ) ) / 60, 0 )
Local nMin	:= nMinutos - ( nDia * 1440 ) - ( nHora * 60 )

cDiaSem	:= Str( nDia+1, 1 )
cHora	:= StrZero( nHora, 2 )+":"+StrZero( nMin, 2 )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACMinutos บAutor  ณRafael Rodrigues    บ Data ณ 17/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calcula o minuto inicial de um determinado horario de um   บฑฑ
ฑฑบ          ณ dia da semana, a partir da meia-noite de domingo.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ Explicacao do calculo:                                     บฑฑ
ฑฑบ          ณ - nDias eh o calculo dos minutos relativos aos dias ja     บฑฑ
ฑฑบ          ณ   decorridos da semana (1440 minutos por dia)              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ - nHoras eh o calculo dos minutos relativos as horas ja    บฑฑ
ฑฑบ          ณ   decorridas do dia (60 minutos por hora)                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ - nMinutos eh o calculo dos minutos relativos a hora atual บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ - A somatoria destes tres fatores resulta nos minutos desdeบฑฑ
ฑฑบ          ณ   a meia-noite do domingo.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA635                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ACMinutos( cDiaSem, cHora )
Local nDias		:= ( val( cDiaSem ) - 1 ) * 1440	// Minutos relativos aos dias cheios
Local nHoras	:= val( subs( cHora, 1, 2 ) ) * 60	// Minutos relativos as horas cheias
Local nMinutos	:= val( subs( cHora, 4, 2 ) )		// Minutos decorridos da hora incompleta

Return nDias + nHoras + nMinutos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX  บAutor  ณRafael Rodrigues    บ Data ณ 17/Ago/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Atualiza o grupo de perguntas para geracao de sugestao de  บฑฑ
ฑฑบ          ณ grade de aulas                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ ACAA635                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX()
Local aPergs	:= {}
Local aHelpPor	:= {}

aAdd( aPergs, {"Ano letivo ?"         ,"","","mv_ch1","C",4,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Perํodo do ano ?"     ,"","","mv_ch2","C",2,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Area de ?"            ,"","","mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","JAG","","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Area ate ?"           ,"","","mv_ch4","C",6,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","JAG","","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Curso de ?"           ,"","","mv_ch5","C",6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","JAF","","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Curso ate ?"          ,"","","mv_ch6","C",6,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","JAF","","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Unidade de ?"         ,"","","mv_ch7","C",6,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","JA3","","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Unidade ate ?"        ,"","","mv_ch8","C",6,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","JA3","","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Turno de ?"           ,"","","mv_ch9","C",3,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","F5" ,"","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Turno ate ?"          ,"","","mv_chA","C",3,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","F5" ,"","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Perํodo letivo de ?"  ,"","","mv_chB","C",2,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Perํodo letivo ate ?" ,"","","mv_chC","C",2,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Habilita็ใo de ?"     ,"","","mv_chD","C",6,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","JDK","","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Habilita็ใo ate ?"    ,"","","mv_chE","C",6,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","JDK","","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Turma de ?"           ,"","","mv_chF","C",3,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","","",aHelpPor,aHelpPor,aHelpPor})
aAdd( aPergs, {"Turma ate ?"          ,"","","mv_chG","C",3,0,0,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","",""   ,"","","",aHelpPor,aHelpPor,aHelpPor})

AjustaSX1( "ACA635", aPergs )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLeLinha   บAutor  ณMicrosiga           บ Data ณ  07/24/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLe uma linha inteira do arquivo binario, eliminando o CRLF  บฑฑ
ฑฑบ          ณdo final.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณValidacao off-line da grade de aulas                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LeLinha( nHdl, cRet )
Local cBuff := " "

cRet  := ""

while FRead( nHdl, @cBuff, 1 ) > 0 .and. cBuff <> Chr(13)
	cRet += cBuff
end

// O chr(13) ja foi ignorado. agora ignora o Chr(10)
FRead( nHdl, @cBuff, 1 )

Return len( cRet )
