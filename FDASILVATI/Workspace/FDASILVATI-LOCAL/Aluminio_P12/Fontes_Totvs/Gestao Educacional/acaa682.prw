#INCLUDE "PROTHEUS.CH"
#INCLUDE "MSMGADD.CH"
#INCLUDE "TCBROWSE.CH"
#INCLUDE "SIGAWIN.CH"
#INCLUDE "ACAA682.CH"
#INCLUDE "ACADEF.CH" 
#INCLUDE "TOPCONN.CH"

#define __PERFIES  1
#define __PERBOLSA 2
#define __VLFIES   3
#define __VLBOLSA  4
#define __LIQBRU   5
#define __CONVEN   6
#define __BXAUT    7
#define __VLBXMAT  8
#define __PERPROU	9
#define __VLPROU   10

// variaveis para emissao do boleto ( SE1 )
Static cMVSIMB1, nMV_ACMULTA, nMV_TXPER, cMVACMXDIS, cMVACTVENC, cSE1NUM, cSE1NRDOC
Static cPrefixBol	:= Iif (ExistBlock("ACXFUPRE"), ExecBlock("ACXFUPRE"), "MAT")


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA682   บAutor  ณWilker Valladares   บ Data ณ  05/07/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCriar uma rotina de geracao antecipada de titulos de re-    บฑฑ
ฑฑบ          ณtricula, que possibilite a geracao dos titulos antes mesmo  บฑฑ
ฑฑบ          ณda promocao dos alunos, sempre com valor cheio e sem ava-   บฑฑ
ฑฑบ          ณliacao de percentual de frequencia ou desempenho academico  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa682()						                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA682()
                          

Local cTitTela      := STR0001						// Variavel recebe o Nome da Tela
Local cGrupoFil		:= ""
Local cCursoFil		:= ""
Local cUnidFil		:= ""
Local cTurnoFil		:= ""
Local cPrefixoFil	:= cPrefixBol
Local cAnoFil		:= ""
Local cPeriodFil	:= ""
Local cPerLetFil	:= ""
Local cTurmaFil		:= ""
Local cNaoCic		:= ""
Local nValor        := 0
Local cBtn1         := Space(01)
Local cBtn2         := Space(01)
Local lChk          := .F.

Local aGrupos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "FC"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_GRUPO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aCursos		:= {""}
Local aTurnos		:= aSort( ACToArray( "SX5" /*cAlias*/, 1/*nIndex*/, "F5"/*cChave sem filial*/, {|| PadR(SX5->X5_DESCRI,200)+PadR(SX5->X5_CHAVE,TamSX3("JAH_TURNO")[1]) }/*bRet*/, .T./*lBranco*/,/*bFiltro*/) )
Local aUnidades		:= aSort( ACToArray( "JA3" /*cAlias*/, 1/*nIndex*/,     /*cChave sem filial*/, {|| PadR(JA3->JA3_DESLOC,200)+JA3->JA3_CODLOC }/*bRet*/, .T./*lBranco*/, {|| JA3->JA3_TIPO == "1" }/*bFiltro*/) )
Local aTipAlu		:= {STR0027, STR0028} //"Ativos neste perํodo", "Ativos no perํodo anterior"
Local cTipAlu		:= ""
Local aNaoCic		:= {PadR(" ",200), PadR(STR0029,200)+"1", PadR(STR0030,200)+"2" } //SIM / NAO
Local aInadimp      := {STR0029,STR0030} // SIM / NAO
Local aFilHabili    := {STR0029,STR0030} // SIM / NAO

Local aCamposUsr	:= {} // utilizado para armazenar campos de usuแrio, que aparecerใo no MsMark
Local aStruct		:= {}
Local i
Local k

Local cGrpDesc		:= Space(TamSX3("JAH_DGRUPO")[1])
Local cCurDesc		:= Space(TamSX3("JAF_DESC")[1]  )
Local cDescUnid		:= Space(TamSX3("JAH_DUNID")[1] )
Local cDescTurno	:= Space(TamSX3("JAH_DTURNO")[1])
Local cInadimp      := aInadimp
Local cFilHabili    := aFilHabili

//******************************************************************************************************************
// O Ano Letivo e o Periodo do Ano sao obtidos atraves de um parametro, onde o usuario informa o periodo corrente
//******************************************************************************************************************
Local cAnoLet := GetNewPar( "MV_ACANOCR", Space(4) )  //Parametro que controla o Ano Letivo corrente
Local cPerAno := GetNewPar( "MV_ACPERCR", Space(2) )  //Parametro que controla o Periodo do Ano corrente
Local nCol    := 0
            
Private nTamGrupo	:= TamSx3("JAH_GRUPO")[1]
Private nTamCurso	:= TamSx3("JAF_COD")[1]
Private nTamCursoV	:= TamSx3("JAH_CODIGO")[1]
Private nTamDesc	:= TamSx3("JAF_DESC")[1]
Private nTamUnid	:= TamSx3("JAH_UNIDAD")[1]
Private nTamTurno	:= TamSx3("JAH_TURNO")[1]
Private nTamAno		:= TamSx3("JAR_ANOLET")[1]
Private nTamPeriod	:= TamSx3("JAR_PERIOD")[1]
Private nTamPerlet	:= TamSx3("JBK_PERLET")[1]
Private nTamTurma	:= TamSx3("JBK_TURMA")[1]
Private lNaoCic		:= JAH->( FieldPos("JAH_MANCIC") ) > 0  
Private lProu   	:= SE1->( FieldPos("E1_VLPROU") ) > 0            

Private dDtVct		:= dDatabase + 15
Private aCampos     := {} // utilizado para definir campos que serao exibidos no MsMark
Private oDlgOpcao, oGetD
Private aHeader		:= {}
Private aCols		:= {}
Private aRotina		:= { {"","",0,1}, {"","",0,2}, {"","",0,3}, {"","",0,4} }
Private lCombo		:= .F.
Private oGrp1,oSay1,oCursoFil,oSay4,oUnidFil,oSay5,oTurnoFil,oDescFil,oSay2,oSay3,oAnoFil,oPeriodFil,oSay6,oPerLetFil,oSay0,oGrupoFil,oSay8,oTurmaFil,oChkAll,oTipAlu,oInadimp,oFilHabili

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()
    
cGrupoFil	:= Space(nTamGrupo)
cCursoFil	:= Space(nTamCurso)
cUnidFil	:= Space(nTamUnid)
cTurnoFil	:= Space(nTamTurno)
cAnoFil		:= Space(nTamAno)
cPeriodFil	:= Space(nTamPeriod)
cPerLetFil	:= Space(nTamPerlet)
cTurmaFil	:= Space(nTamTurma)
nCol        := Iif(lNaoCic, 234, 182)

// Ajustes de dicionario
AjustaSX()                              


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ****************Cria os objetos graficos para selecao do usuario****************ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

//ฺฤฤฤฤฤฤฤฤฤฤฟ
//ณFormularioณ
//ภฤฤฤฤฤฤฤฤฤฤู
oDlgOpcao := MSDIALOG():Create()
oDlgOpcao:cName := "oDlgOpcao"
oDlgOpcao:cCaption := cTitTela
oDlgOpcao:nLeft := 0
oDlgOpcao:nTop := 0
oDlgOpcao:nWidth := 750
oDlgOpcao:nHeight := 495
oDlgOpcao:lShowHint := .F.
oDlgOpcao:lCentered := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBox "Filtros"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
oGrp1 := TGROUP():Create(oDlgOpcao)
oGrp1:cName := "oGrp1"
oGrp1:cCaption := STR0004
oGrp1:nLeft := 4
oGrp1:nTop := 15
oGrp1:nWidth := 730
oGrp1:nHeight := 160
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณObjetos tipo Labelณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lCombo
	TSay():New(  34/2/*<nRow>*/, 268/2/*<nCol>*/, {|| STR0006 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )//Curso
	TSay():New(  78/2/*<nRow>*/, 500/2/*<nCol>*/, {|| STR0039 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 80/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //Alunos a considerar
else
	TSay():New(  34/2/*<nRow>*/, 314/2/*<nCol>*/, {|| STR0006 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Curso
	TSay():New(  34/2/*<nRow>*/, 160/2/*<nCol>*/, {|| STR0032 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao
	TSay():New(  34/2/*<nRow>*/, 380/2/*<nCol>*/, {|| STR0032 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao
	TSay():New(  78/2/*<nRow>*/, 78/02/*<nCol>*/, {|| STR0032 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao
	TSay():New(  78/2/*<nRow>*/, 362/2/*<nCol>*/, {|| STR0032 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 35/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//"Descricao
	TSay():New(  78/2/*<nRow>*/, 580/2/*<nCol>*/, {|| STR0039 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 80/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Alunos a considerar
endif
TSay():New(  34/2/*<nRow>*/, 014/2/*<nCol>*/,  {|| STR0008 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  90/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Ano/Perํodo
TSay():New(  34/2/*<nRow>*/, 098/2/*<nCol>*/,  {|| STR0005 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Grupo
TSay():New(  78/2/*<nRow>*/, 14/2/*<nCol>*/,   {|| STR0033 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Unidade
TSay():New(  78/2/*<nRow>*/, 300/2/*<nCol>*/,  {|| STR0034 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  20/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Turno
TSay():New( 122/2/*<nRow>*/, 014/2/*<nCol>*/,  {|| STR0015 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Vencimento
TSay():New( 122/2/*<nRow>*/, 090/2/*<nCol>*/,  {|| STR0040 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/,  30/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Prefixo
TSay():New( 122/2/*<nRow>*/, nCol/2/*<nCol>*/, {|| STR0081 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 100/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Filtra Habilita็ใo
TSay():New( 122/2/*<nRow>*/, (nCol+90)/2/*<nCol>*/, {|| STR0051 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 100/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ )	//Gera para inadimplentes 

if lNaoCic
	TSay():New( 122/2/*<nRow>*/, 164/2/*<nCol>*/, {|| STR0046 }	/*<{cText}>*/, oDlgOpcao/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //Nao Ciclicos
endif                 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEdit "Ano letivo"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oAnoFil := TGET():Create(oDlgOpcao)
oAnoFil:cName := "oAnoFil"
oAnoFil:nLeft := 14
oAnoFil:nTop := 50
oAnoFil:nWidth := 48
oAnoFil:nHeight := 21
oAnoFil:lShowHint := .F.
oAnoFil:lReadOnly := .F.
oAnoFil:Align := 0
oAnoFil:cVariable := "cAnoLet"
oAnoFil:bSetGet := {|u| If(PCount()>0,cAnoLet:=u,cAnoLet) }
oAnoFil:lVisibleControl := .T.
oAnoFil:lPassword := .F.
oAnoFil:lHasButton := .F.
oAnoFil:bChange := {|| Eval( oGrupoFil:bChange ) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEdit "Periodo letivo"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oPeriodFil := TGET():Create(oDlgOpcao)
oPeriodFil:cName := "oPeriodFil"
oPeriodFil:nLeft := 64
oPeriodFil:nTop := 50
oPeriodFil:nWidth := 24
oPeriodFil:nHeight := 21
oPeriodFil:lShowHint := .F.
oPeriodFil:lReadOnly := .F.
oPeriodFil:Align := 0
oPeriodFil:cVariable := "cPerAno"
oPeriodFil:bSetGet := {|u| If(PCount()>0,cPerAno:=u,cPerAno) }
oPeriodFil:lVisibleControl := .T.
oPeriodFil:lPassword := .F.
oPeriodFil:lHasButton := .F.
oPeriodFil:bChange := {|| Eval( oGrupoFil:bChange ) }

if lCombo
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit "Grupos"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oGrupoFil := TCOMBOBOX():Create(oDlgOpcao)
	oGrupoFil:cName := "oGrupoFil"
	oGrupoFil:nLeft := 98
	oGrupoFil:nTop := 50
	oGrupoFil:nWidth := 160
	oGrupoFil:nHeight := 21
	oGrupoFil:lShowHint := .F.
	oGrupoFil:lReadOnly := .F.
	oGrupoFil:Align := 0
	oGrupoFil:cVariable := "cGrupoFil"
	oGrupoFil:bSetGet := {|u| If(PCount()>0,cGrupoFil:=u,cGrupoFil) }
	oGrupoFil:lVisibleControl := .T.
	oGrupoFil:aItems := aGrupos
	oGrupoFil:nAt := 0
	oGrupoFil:bChange := {|| aCursos := AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, @aCursos ), oCursoFil:aItems := aClone( aCursos ), oCursoFil:Refresh() }
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit "Cursos"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	oCursoFil := TCOMBOBOX():Create(oDlgOpcao)
	//oCursoFil := TGET():Create(oDlgOpcao)
	//oCursoFil:cF3 := "JAF"
	oCursoFil:cName := "oCursoFil"
	oCursoFil:nLeft := 268
	oCursoFil:nTop := 50
	oCursoFil:nWidth := 450
	oCursoFil:nHeight := 21
	oCursoFil:lShowHint := .F.
	oCursoFil:lReadOnly := .F.
	oCursoFil:Align := 0
	oCursoFil:cVariable := "cCursoFil"
	oCursoFil:bSetGet := {|u| If(PCount()>0,cCursoFil:=u,cCursoFil) }
	oCursoFil:lVisibleControl := .T.
	//oCursoFil:lPassword := .F.
	//oCursoFil:lHasButton := .F.
	//oCursoFil:bValid := {|| (Empty(cCursoFil) .or. ExistCpo("JAF",cCursoFil,1)) .and. Eval( {|| cDescFil := if( Empty(cCursoFil), "", Posicione("JAF",1,xFilial("JAF")+cCursoFil,"JAF_DESC") ) , .T.} ) .and. AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ) }
	oCursoFil:aItems := aCursos
	oCursoFil:nAt := 0
	oCursoFil:bChange := {|| AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil , cUnidFil, cTurnoFil ) }
	oCursoFil:bWhen := {|| !Empty(cGrupoFil) }
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit "Unidades"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oUnidFil := TCOMBOBOX():Create(oDlgOpcao)
	oUnidFil:cName := "oUnidFil"
	oUnidFil:nLeft := 14
	oUnidFil:nTop := 94
	oUnidFil:nWidth := 275
	oUnidFil:nHeight := 21
	oUnidFil:lShowHint := .F.
	oUnidFil:lReadOnly := .F.
	oUnidFil:Align := 0
	oUnidFil:cVariable := "cUnidFil"
	oUnidFil:bSetGet := {|u| If(PCount()>0,cUnidFil:=u,cUnidFil) }
	oUnidFil:lVisibleControl := .T.
	oUnidFil:aItems := aUnidades
	oUnidFil:nAt := 0
	oUnidFil:bChange := {|| AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ) }
	oUnidFil:bWhen := {|| !Empty(cGrupoFil) }

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit "Turno"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤู	
	oTurnoFil := TCOMBOBOX():Create(oDlgOpcao)
	oTurnoFil:cName := "oTurnoFil"
	oTurnoFil:nLeft := 300
	oTurnoFil:nTop := 94
	oTurnoFil:nWidth := 190
	oTurnoFil:nHeight := 21
	oTurnoFil:lShowHint := .F.
	oTurnoFil:lReadOnly := .F.
	oTurnoFil:Align := 0
	oTurnoFil:cVariable := "cTurnoFil"
	oTurnoFil:bSetGet := {|u| If(PCount()>0,cTurnoFil:=u,cTurnoFil) }
	oTurnoFil:lVisibleControl := .T.
	oTurnoFil:aItems := aTurnos
	oTurnoFil:nAt := 0
	oTurnoFil:bChange := {|| AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ) }
	oTurnoFil:bWhen := {|| !Empty(cGrupoFil) }
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit "Tipo de aluno"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oTipAlu := TCOMBOBOX():Create(oDlgOpcao)
	oTipAlu:cName := "oTipAlu"
	oTipAlu:nLeft := 500
	oTipAlu:nTop := 94
	oTipAlu:nWidth := 220
	oTipAlu:nHeight := 21
	oTipAlu:lShowHint := .F.
	oTipAlu:lReadOnly := .F.
	oTipAlu:Align := 0
	oTipAlu:cVariable := "cTipAlu"
	oTipAlu:bSetGet := {|u| If(PCount()>0,cTipAlu:=u,cTipAlu) }
	oTipAlu:lVisibleControl := .T.
	oTipAlu:nAt := 1
	oTipAlu:aItems := aTipAlu
	oTipAlu:bWhen := {|| cPrefixoFil == cPrefixBol }
	
else
	/***************************************************************************************************/	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit "Grupo" ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oGrupoFil := TGET():Create(oDlgOpcao)
	oGrupoFil:cName := "oGrupoFil"
	oGrupoFil:nLeft := 98
	oGrupoFil:nTop := 50
	oGrupoFil:nWidth := 48
	oGrupoFil:nHeight := 21
	oGrupoFil:lShowHint := .F.
	oGrupoFil:lReadOnly := .F.
	oGrupoFil:Align := 0
	oGrupoFil:cVariable := "cGrupoFil"
	oGrupoFil:bSetGet := {|u| If(PCount()>0,cGrupoFil:=u,cGrupoFil) }
	oGrupoFil:lVisibleControl := .T.
	oGrupoFil:lPassword := .F.
	oGrupoFil:lHasButton := .F.
	oGrupoFil:cF3 := "FC"
	oGrupoFil:bValid  := {|| iif(!empty(cGrupoFil),ExistCpo("SX5","FC"+cGrupoFil) .and. Eval({|| cGrpDesc := if( Empty(cGrupoFil),"", Tabela("FC",cGrupoFil,.F.)),.T.} ),cGrupoFil:=Space(nTamGrupo)) }

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit "Descricao Grupo"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	oGrpDesc := TGET():Create(oDlgOpcao)
	oGrpDesc:cName := "oGrpDesc"
	oGrpDesc:nLeft := 160
	oGrpDesc:nTop := 50
	oGrpDesc:nWidth := 140
	oGrpDesc:nHeight := 21
	oGrpDesc:lShowHint := .F.
	oGrpDesc:lReadOnly := .F.
	oGrpDesc:Align := 0
	oGrpDesc:cVariable := "cGrpDesc"
	oGrpDesc:bSetGet := {|u| If(PCount()>0,cGrpDesc:=u,cGrpDesc) }
	oGrpDesc:lVisibleControl := .T.
	oGrpDesc:lPassword := .F.
	oGrpDesc:lHasButton := .F.
	oGrpDesc:bWhen := {|| .F. }

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit Curso Padraoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oCursoFil := TGET():Create(oDlgOpcao)
	oCursoFil:cF3 := "JAF"
	oCursoFil:cName := "oCursoFil"
	oCursoFil:nLeft := 314
	oCursoFil:nTop := 50
	oCursoFil:nWidth := 48
	oCursoFil:nHeight := 21
	oCursoFil:lShowHint := .F.
	oCursoFil:lReadOnly := .F.
	oCursoFil:Align := 0
	oCursoFil:cVariable := "cCursoFil"
	oCursoFil:bSetGet := {|u| If(PCount()>0,cCursoFil:=u,cCursoFil) }
	oCursoFil:lVisibleControl := .T.
	oCursoFil:lPassword := .F.
	oCursoFil:lHasButton := .F.
	oCursoFil:bWhen := {|| !Empty(cGrupoFil) }
	oCursoFil:bValid := {|| (Empty(cCursoFil) .or. ExistCpo("JAF",cCursoFil,1)) .and. Eval( {|| cCurDesc := if( Empty(cCursoFil), "", Posicione("JAF",1,xFilial("JAF")+cCursoFil,"JAF_DESC") ) , .T.} ) .and. AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ) }

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit "Descricao Curso Padrao"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	oCurDesc := TGET():Create(oDlgOpcao)
	oCurDesc:cName := "oCurDesc"
	oCurDesc:nLeft := 380
	oCurDesc:nTop := 50
	oCurDesc:nWidth := 344
	oCurDesc:nHeight := 21
	oCurDesc:lShowHint := .F.
	oCurDesc:lReadOnly := .F.
	oCurDesc:Align := 0
	oCurDesc:cVariable := "cCurDesc"
	oCurDesc:bSetGet := {|u| If(PCount()>0,cCurDesc:=u,cCurDesc) }
	oCurDesc:lVisibleControl := .T.
	oCurDesc:lPassword := .F.
	oCurDesc:lHasButton := .F.
	oCurDesc:bWhen := {|| .F. }

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit "Unidade" ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	oUnidFil := TGET():Create(oDlgOpcao)
	oUnidFil:cName := "oUnidFil"
	oUnidFil:cF3 := "JA3"
	oUnidFil:nLeft := 14
	oUnidFil:nTop := 94
	oUnidFil:nWidth := 48
	oUnidFil:nHeight := 21
	oUnidFil:lShowHint := .F.
	oUnidFil:lReadOnly := .F.
	oUnidFil:Align := 0
	oUnidFil:cVariable := "cUnidFil"
	oUnidFil:bSetGet := {|u| If(PCount()>0,cUnidFil:=u,cUnidFil) }
	oUnidFil:lVisibleControl := .T.
	oUnidFil:bWhen := {|| !Empty(cGrupoFil) }
	oUnidFil:lPassword := .F.
	oUnidFil:lHasButton := .F.
	oUnidFil:bValid := {|| (Empty(cUnidFil) .or. ExistCpo("JA3",cUnidFil)) .and. Eval( {|| cDescUnid := if( Empty(cUnidFil), "", Posicione("JA3",1,xFilial("JA3")+cUnidFil, "JA3_DESLOC") ) , .T.} ) .and. AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ) }

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit "Descricao Unidade"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	oDescUnid := TGET():Create(oDlgOpcao)
	oDescUnid:cName := "oDescUnid"
	oDescUnid:nLeft := 80
	oDescUnid:nTop := 94
	oDescUnid:nWidth := 213
	oDescUnid:nHeight := 21
	oDescUnid:lShowHint := .F.
	oDescUnid:lReadOnly := .F.
	oDescUnid:Align := 0
	oDescUnid:cVariable := "cDescUnid"
	oDescUnid:bSetGet := {|u| If(PCount()>0,cDescUnid:=u,cDescUnid) }
	oDescUnid:lVisibleControl := .T.
	oDescUnid:bWhen := {|| .F. }
	oDescUnid:lPassword := .F.
	oDescUnid:lHasButton := .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit Turnoณ
	//ภฤฤฤฤฤฤฤฤฤฤู	
	oTurnoFil := TGET():Create(oDlgOpcao)
	oTurnoFil:cName := "oTurnoFil"
	oTurnoFil:cF3 := "F5"
	oTurnoFil:nLeft := 301
	oTurnoFil:nTop := 94
	oTurnoFil:nWidth := 49
	oTurnoFil:nHeight := 21
	oTurnoFil:lShowHint := .F.
	oTurnoFil:lReadOnly := .F.
	oTurnoFil:Align := 0
	oTurnoFil:cVariable := "cTurnoFil"
	oTurnoFil:bSetGet := {|u| If(PCount()>0,cTurnoFil:=u,cTurnoFil) }
	oTurnoFil:lVisibleControl := .T.
	oTurnoFil:bWhen := {|| !Empty(cGrupoFil) }
	oTurnoFil:bValid := {|| (Empty(cTurnoFil) .or. ExistCpo("SX5","F5"+cTurnoFil)) .and. Eval({|| cDescTurno := if(Empty(cTurnoFil),"", Tabela("F5",cTurnoFil,.F.)),.T.}) .and. AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil ) }

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEdit "Descricao Turno"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	oDescTurno := TGET():Create(oDlgOpcao)
	oDescTurno:cName := "oDescTurno"
	oDescTurno:nLeft := 362
	oDescTurno:nTop := 94
	oDescTurno:nWidth := 204
	oDescTurno:nHeight := 21
	oDescTurno:lShowHint := .F.
	oDescTurno:lReadOnly := .F.
	oDescTurno:Align := 0
	oDescTurno:cVariable := "cDescTurno"
	oDescTurno:bSetGet := {|u| If(PCount()>0,cDescTurno:=u,cDescTurno) }
	oDescTurno:lVisibleControl := .T.
	oDescTurno:bWhen := {|| .F. }

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCombo "Alunos a considerar"ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	oTipAlu := TCOMBOBOX():Create(oDlgOpcao)
	oTipAlu:cName := "oTipAlu"
	oTipAlu:nLeft := 580
	oTipAlu:nTop := 94
	oTipAlu:nWidth := 135
	oTipAlu:nHeight := 21
	oTipAlu:lShowHint := .F.
	oTipAlu:lReadOnly := .F.
	oTipAlu:Align := 0
	oTipAlu:cVariable := "cTipAlu"
	oTipAlu:bSetGet := {|u| If(PCount()>0,cTipAlu:=u,cTipAlu) }
	oTipAlu:lVisibleControl := .T.
	oTipAlu:nAt := 1
	oTipAlu:aItems := aTipAlu
	oTipAlu:bWhen := {|| cPrefixoFil == cPrefixBol }
	oTipAlu:bChange := {|| AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil,        , cNaoCic ) }
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEdit "Data de Vencimento"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDtVct := TGET():Create(oDlgOpcao)
oDtVct:cName := "oDtVct"
oDtVct:nLeft := 14
oDtVct:nTop := 138
oDtVct:nWidth := 62
oDtVct:nHeight := 21
oDtVct:lShowHint := .F.
oDtVct:lReadOnly := .F.
oDtVct:Align := 0
oDtVct:cVariable := "dDtVct"
oDtVct:bSetGet := {|u| If(PCount()>0,dDtVct:=u,dDtVct) }
oDtVct:lVisibleControl := .T.
oDtVct:lPassword := .F.
oDtVct:lHasButton := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCombo "Prefixo"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oPrefixo := TCOMBOBOX():Create(oDlgOpcao)
oPrefixo:cName := "oPrefixo"
oPrefixo:nLeft := 90
oPrefixo:nTop := 138
oPrefixo:nWidth := 60
oPrefixo:nHeight := 21
oPrefixo:lShowHint := .F.
oPrefixo:lReadOnly := .F.
oPrefixo:Align := 0
oPrefixo:cVariable := "cPrefixoFil"
oPrefixo:bSetGet := {|u| If(PCount()>0,cPrefixoFil:=u,cPrefixoFil) }
oPrefixo:lVisibleControl := .T.
oPrefixo:aItems := {cPrefixBol}
oPrefixo:nAt := 1
oPrefixo:bWhen := {|| .F.}
                 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCombo "Filtra Habilitacao"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oFilHabili := TCOMBOBOX():Create(oDlgOpcao)
oFilHabili:cName := "oFilHabili"
oFilHabili:nLeft := nCol
oFilHabili:nTop := 138
oFilHabili:nWidth := 60
oFilHabili:nHeight := 21
oFilHabili:lShowHint := .F.
oFilHabili:lReadOnly := .F.
oFilHabili:Align := 0
oFilHabili:cVariable := "cFilHabili"
oFilHabili:bSetGet := {|u| If(PCount()>0,cFilHabili:=u,cFilHabili) }
oFilHabili:lVisibleControl := .T.
oFilHabili:aItems := aFilHabili
oFilHabili:nAt := 1 
oFilHabili:bChange := {|| AC682FiHab({cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil,        , cNaoCic},iif(oFilHabili:nAt==1,.T.,.F.))}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCombo "Gera Inadimplentes"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oInadimp := TCOMBOBOX():Create(oDlgOpcao)
oInadimp:cName := "oInadimp"
oInadimp:nLeft := nCol+90
oInadimp:nTop := 138
oInadimp:nWidth := 60
oInadimp:nHeight := 21
oInadimp:lShowHint := .F.
oInadimp:lReadOnly := .F.
oInadimp:Align := 0
oInadimp:cVariable := "cInadimp"
oInadimp:bSetGet := {|u| If(PCount()>0,cInadimp:=u,cInadimp) }
oInadimp:lVisibleControl := .T.
oInadimp:aItems := aInadimp
oInadimp:nAt := 1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCombo "Gera Nใo Ciclicos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lNaoCic
	oNaoCic := TCOMBOBOX():Create(oDlgOpcao)
	oNaoCic:cName := "oNaoCic"
	oNaoCic:nLeft := 164
	oNaoCic:nTop := 138
	oNaoCic:nWidth := 60
	oNaoCic:nHeight := 21
	oNaoCic:lShowHint := .F.
	oNaoCic:lReadOnly := .F.
	oNaoCic:Align := 0
	oNaoCic:cVariable := "cNaoCic"
	oNaoCic:bSetGet := {|u| If(PCount()>0,cNaoCic:=u,cNaoCic) }
	oNaoCic:lVisibleControl := .T.
	oNaoCic:aItems := aNaoCic
	oNaoCic:nAt := 0
	oNaoCic:bChange := {|| AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil,        , cNaoCic ) }
	oNaoCic:bWhen := {|| !Empty(cGrupoFil) }
endif
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRadio "Marcar todos"ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oChkAll := TCHECKBOX():Create(oDlgOpcao)
oChkAll:cName := "oChkAll"
oChkAll:cCaption := STR0012 // Marcar todos os cursos
oChkAll:nLeft := 4
oChkAll:nTop := 177
oChkAll:nWidth := 200
oChkAll:nHeight := 17
oChkAll:lShowHint := .F.
oChkAll:lReadOnly := .F.
oChkAll:cVariable := "lChk"
oChkAll:bSetGet := {|u| If(PCount()>0,lChk:=u,lChk) }
oChkAll:Align := 0
oChkAll:lVisibleControl := .T.
oChkAll:bChange := {|| AC682MarkAll(lChk),oGetD:oBrowse:Refresh() } 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExecuta Refresh dos objetosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oAnoFil:Refresh()
oPeriodFil:Refresh()
oTipAlu:Refresh()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBotao Gerar Boletosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSBtn1:= SBUTTON():Create(oDlgOpcao)
oSBtn1:cName := "oSBtn1"
oSBtn1:cCaption := STR0013 // "Gerar Bol"
oSBtn1:nLeft := 4
oSBtn1:nTop := 440
oSBtn1:nWidth := 132
oSBtn1:nHeight := 22 
oSBtn1:lShowHint := .F.
oSBtn1:lReadOnly := .F.
oSBtn1:Align := 0
oSBtn1:cVariable := "cBtn1"
oSBtn1:bSetGet := {|u| If(PCount()>0,cBtn1:=u,cBtn1) }
oSBtn1:lVisibleControl := .T.
oSBtn1:nType := 1
oSBtn1:bLClicked := {|| AC682Bolet( cAnoLet, cPerAno, dDtVct, cPrefixoFil, oTipAlu:nAt, oInadimp:nAt ) }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณbotao excluirณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSBtn2:= SBUTTON():Create(oDlgOpcao)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := "Excluir" // "Cancelar"
oSBtn2:nLeft := 145
oSBtn2:nTop := 440
oSBtn2:nWidth := 132
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:cVariable := "cBtn2"
oSBtn2:bSetGet := {|u| If(PCount()>0,cBtn2:=u,cBtn2) }
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 3
oSBtn2:bLClicked := {|| AC682Exc(cAnoLet, cPerAno, dDtVct, cPrefixoFil, oTipAlu:nAt)}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBotao Cancelarณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oSBtn2:= SBUTTON():Create(oDlgOpcao)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := STR0014 // "Cancelar"
oSBtn2:nLeft := 575
oSBtn2:nTop := 440
oSBtn2:nWidth := 132
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:cVariable := "cBtn2"
oSBtn2:bSetGet := {|u| If(PCount()>0,cBtn2:=u,cBtn2) }
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 2
oSBtn2:bLClicked := {|| oDlgOpcao:End() }

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine/Atualiza getDados ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AC682FiHab({cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil,        , cNaoCic},iif(oFilHabili:nAt==1,.T.,.F.))

ACTIVATE MSDIALOG oDlgOpcao

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682CursosบAutor  ณWilker Valladares   บ Data ณ  06/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณComponente para filtrar os cursos vigentes conforme para-    บฑฑ
ฑฑบ          ณmetros informados na tela de geracao de boletos antecipados  บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpO1 : Objeto do MsSelect de sele็ใo de cursos             บฑฑ
ฑฑบ          ณ ExpC1 : Ano Letivo Atual                                    บฑฑ
ฑฑบ          ณ ExpC2 : Perํodo Letivo Atual                                บฑฑ
ฑฑบ          ณ ExpC3 : Grupo de Cursos                                     บฑฑ
ฑฑบ          ณ ExpC4 : Curso Padrใo                                        บฑฑ
ฑฑบ          ณ ExpC5 : Unidade                                             บฑฑ
ฑฑบ          ณ ExpC6 : Turno                                               บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa682()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil, aCursos, cNaoCic )
Local cQuery   := ""
Local nValor   := 0
Local lFilCur  := aCursos <> nil
Local i
Local lNaoCic		:= JAH->( FieldPos("JAH_MANCIC") ) > 0
Local cDescHabi := ''
Local lFilHabili := iif(oFilHabili:nAt == 1,.T.,.F.)
Local aPeriod := {}
Local cPerLet := ''
Local nTipAlu := oTipAlu:nAt 
Local lTPParc   := JAH->( FieldPos("JAH_TPPARC") ) > 0 //Verifica a existencia do campo na base - [FORMAS DE PAGAMENTO]
Default lFilCur := .F.
Default aCursos := {}
Default cNaoCic := ""

aCols := {}

CursorWait()

if lCombo
	cGrupoFil := iif( !Empty(cGrupoFil), Substr(cGrupoFil,201)	, "" )
	cCursoFil := iif( !Empty(cGrupoFil), Substr(cCursoFil,201)	, "" )
	cUnidFil  := iif( !Empty(cUnidFil),  Substr(cUnidFil ,201)	, "" )
	cTurnoFil := iif( !Empty(cTurnoFil), Substr(cTurnoFil,201)	, "" )
endif

if lNaoCic
	cNaoCic := if(!Empty(cNaoCic), Substr(cNaoCic,201), "" )
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta array com os cursos vigentes ativos do ano e periodo passado como parametroณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lFilHabili
	cQuery := "SELECT JAH_CODIGO, JAH_DESC, JAF_REGIME, JA3_DESLOC, JAR_ANOLET, JAR_PERLET, JAR_HABILI, X5_DESCRI"
else
	cQuery := "SELECT DISTINCT JAH_CODIGO, JAH_DESC, JAF_REGIME, JA3_DESLOC, JAR_ANOLET, JAR_PERLET, X5_DESCRI"	
endif

if lFilCur
	cQuery += ", JAF_COD, JAF_DESC"
endif

if lNaoCic
	cQuery += ", JAH_MANCIC "
endif

cQuery += "  FROM " + RetSqlName("JAR") + " JAR, "
cQuery +=  RetSqlName("JAH")+ " JAH, "
cQuery +=  RetSqlName("JAF")+ " JAF, "
cQuery +=  RetSqlName("JA3")+ " JA3, "
cQuery +=  RetSqlName("SX5")+ " SX5  "
cQuery += " WHERE JAR_FILIAL = '" + xFilial("JAR") + "' AND JAR.D_E_L_E_T_ = ' '"
cQuery += "   AND JAH_FILIAL = '" + xFilial("JAH") + "' AND JAH.D_E_L_E_T_ = ' '"
cQuery += "   AND JAF_FILIAL = '" + xFilial("JAF") + "' AND JAF.D_E_L_E_T_ = ' '"
cQuery += "   AND JA3_FILIAL = '" + xFilial("JA3") + "' AND JA3.D_E_L_E_T_ = ' '"
cQuery += "   AND X5_FILIAL  = '" + xFilial("SX5") + "' AND SX5.D_E_L_E_T_ = ' '"
cQuery += "   AND JAR_ANOLET = '" + cAnoLet + "'"
cQuery += "   AND JAR_PERIOD = '" + cPerAno + "'"
cQuery += "   AND JAF_COD    = JAH_CURSO "
cQuery += "   AND JAF_VERSAO = JAH_VERSAO "
cQuery += "   AND JAH_CODIGO = JAR_CODCUR "
cQuery += "   AND JA3_CODLOC = JAH_UNIDAD "
cQuery += "   AND X5_TABELA  = 'F5' "
cQuery += "   AND X5_CHAVE   = JAH_TURNO "

if !Empty( cGrupoFil )
	cQuery += "   AND JAH_GRUPO  = '" + cGrupoFil + "'"
endif

if !Empty( cCursoFil )
	cQuery += "   AND JAH_CURSO  = '" + cCursoFil + "'"
endif

if !Empty( cTurnoFil )
	cQuery += "   AND JAH_TURNO  = '" + cTurnoFil + "'"
endif

if !Empty( cUnidFil )
	cQuery += "   AND JAH_UNIDAD = '" + cUnidFil + "'"
endif

if lNaoCic .and. !Empty( cNaoCic )
	cQuery += " AND JAH_MANCIC = '"+ cNaoCic + "'"
endif 

If lTPParc
	cQuery += "   AND JAH_TPPARC <> '2' "
EndIf

cQuery += "  ORDER BY JAH_DESC "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYCUR", .F., .T.)
TCSetField( "QRYCUR", "VALOR", "N", 12, 2 )

while QRYCUR->( !eof() )
	if lFilCur
		if aScan( aCursos, PadR(QRYCUR->JAF_DESC, 200)+QRYCUR->JAF_COD ) == 0
			aAdd( aCursos, PadR(QRYCUR->JAF_DESC, 200)+QRYCUR->JAF_COD )
		endif
	else
		if lFilHabili
			nValor    :=  AC682Valor( QRYCUR->JAF_REGIME,  cAnoLet, cPerAno, QRYCUR->JAH_CODIGO, QRYCUR->JAR_PERLET, oTipAlu:nAt, QRYCUR->JAR_HABILI ) // vide informacao de cabecalho da fun็ao
			cDescHabi :=  Posicione('JDK',1,xFilial('JDK')+QRYCUR->JAR_HABILI,"JDK_DESC")
			QRYCUR->( aAdd( aCols, { 'LBOK', QRYCUR->JAH_CODIGO, QRYCUR->JAH_DESC, QRYCUR->JAR_HABILI, cDescHabi, QRYCUR->JA3_DESLOC, QRYCUR->X5_DESCRI, QRYCUR->JAR_PERLET, nValor, nValor, .F. } ) )
		else
		   	nValor := AC682Valor( QRYCUR->JAF_REGIME,  cAnoLet, cPerAno, QRYCUR->JAH_CODIGO, QRYCUR->JAR_PERLET, oTipAlu:nAt ) // vide informacao de cabecalho da fun็ao
		   	QRYCUR->( aAdd( aCols, { 'LBOK', QRYCUR->JAH_CODIGO, QRYCUR->JAH_DESC, QRYCUR->JA3_DESLOC, QRYCUR->X5_DESCRI, QRYCUR->JAR_PERLET, nValor, nValor, .F. } ) )
		endif
	endif
	
	QRYCUR->( dbSkip() )
end

QRYCUR->( dbCloseArea() )
dbSelectArea("JA2")

if Empty( aCols )
	aAdd( aCols, Array(Len(aHeader)+1) )
	for i := 1 to len( aHeader )
		aCols[1,i] := &( aHeader[i,12] )
	next i
	
	aCols[1,len(aHeader)+1] := .F.
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAtualiza o componente refresh do MsSelect()ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if oGetD <> nil
	oGetD:Acols := aCols
	oGetD:oBrowse:Refresh()
endif

if lFilCur
	aCursos := aSort( aCursos )
endif

CursorArrow()

Return aCursos

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682Mark  บAutor  ณWilker Valladares   บ Data ณ  06/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a marcacao da selecao do usuario no arquivo temporario   บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Selecao do usuแrio                                  บฑฑ
ฑฑบ          ณ ExpO1 : Objeto MsSelect de selecao de cursos vigentes       บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa682()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Function AC682Mark(oGetD)

if GDFieldGet("JAH_CHECK") == 'LBOK'
	GDFieldPut("JAH_CHECK", 'LBNO')
else
	GDFieldPut("JAH_CHECK", 'LBOK')
endif

Return .F.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682MarkAllบAutor  ณWilker Valladares   บ Data ณ  06/07/2006 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina que dispara a marcacao de todos os cursos vigentes     บฑฑ
ฑฑบ          ณgerados no processo de filtro                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpL1 : Status do checkbox de marcacao de todos os cursos    บฑฑ
ฑฑบ          ณ         ( .T. - Marcar todos / .F. - Nใo marcar              บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa682()						                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AC682MarkAll( lChk )
Local i

for i := 1 to len( aCols )
	GDFieldPut( "JAH_CHECK", if( lChk, 'LBOK', 'LBNO' ), i )
next i

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682Bolet  บAutor  ณWilker Valladares   บ Data ณ  07/07/2006 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotina que inicializa o processo de geracao de boletos        บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Ano Letivo a ser gerado                              บฑฑ
ฑฑบ          ณ ExpC2 : Periodo do Ano a ser gerado                          บฑฑ
ฑฑบ          ณ ExpD1 : Data de Vencimento                                   บฑฑ
ฑฑบ          ณ ExpN1 : Valor do Boleto                                      บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa682()						                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC682Bolet( cAno, cPeriodo, dDtVcto, cPrefixo, nTipAlu, nInadimp )

if Empty( dDtVcto ) .OR. dDtVcto <= dDataBase
	MsgAlert(STR0022) // Data Invแlida
	Return
endif

If MsgYesNo( STR0016, STR0017 ) //"Voc๊ tem certeza que deseja iniciar o processo de gera็ใo de boletos ?","Aten็ใo"
	Processa( {|| AC682GerBol( cAno, cPeriodo, dDtVcto, cPrefixo, nTipAlu, nInadimp ) } )
else
	MsgAlert( STR0018 ) //"Processo Cancelado !"
	oDlgOpcao:end()
endif

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682GerBolบAutor  ณWilker Valladares   บ Data ณ  09/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcedimento de gera็ใo dos boletos - gravacao no SE1        บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Ano Letivo a ser gerado                             บฑฑ
ฑฑบ          ณ ExpC2 : Periodo do Ano a ser gerado                         บฑฑ
ฑฑบ          ณ ExpD1 : Data de Vencimento                                  บฑฑ
ฑฑบ          ณ ExpN1 : Valor do Boleto                                     บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa682()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ บฑฑ
ฑฑบProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                      บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ บฑฑ
ฑฑบVOLPIX      ณ17/01/07ณ114520ณ ROTINA ALTERADA PARA REPROCESSAMENTO DOS  บฑฑ
ฑฑบ            ณ        ณ      ณ TITULOS DO CURSO QDO EXECUTADA NOVAMENTE. บฑฑ
ฑฑบ            ณ        ณ      ณ USUARIO DEVERA INFORMAR SE DESEJA OU NAO  บฑฑ
ฑฑบ            ณ        ณ      ณ REPROCESSAR O MESMO E ASSIM SERA REPROCES.บฑฑ
ฑฑบ            ณ        ณ      ณ O VALOR E VENCIMENTO DO TITULO PARA O CURSOฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function  AC682GerBol( cAno, cPeriodo, dDtVcto, cPrefixo, nTipAlu, nInadimp)
Local cQuery   := ""
Local aPeriod  := {} // carrega os valores do periodo anterior, conforme regime do curso
Local cAnoAnt  := "" // Ano do periodo anterior ao atual
Local cPerAnt  := "" // Periodo anterior ao atual
Local cPerLet  := "" // Periodo Letivo a considerar
Local nCount   := 0
Local aLog     := {}
Local cBoleto  := ""
Local nTemBol  := 0
Local nNewBol  := 0
Local i
Local nI
Local cMsg
Local aPerAn   := {}
Local lRet     := .T. //Se estiver como .F. o boleto nao sera gerado para o aluno corrente.
Local nTamE1Parc := TamSx3("E1_PARCELA")[1]
Local cVigente 	 := ''
Local lAltTit	 :=	.T.
Local nTamE1Pre := TamSx3("E1_PREFIXO")[1]
Local nTamE1Num := TamSx3("E1_NUM")[1]
Local lNaoCic		:= JAH->( FieldPos("JAH_MANCIC") ) > 0
Local cProxPer  := Space(TamSx3("JBE_PERLET")[1])
Local nValorTot := 0
Local cManCic   := ""
Local cMV_ACVALAT := GetNewPar( "MV_ACVALAT",'1')
Local nLin		 := 0
Local nX         := 0
Local nPosCur    := 0
Local nPosHabili := 0
Local lFilHabili := iif(oFilHabili:nAt == 1,.T.,.F.)
Local cPerGer    := ''
Local nValorAbat  := 0
Local cTipCur     := ''
Local cMsgPer 	 := ""
Local cMsgMat 	 := ""  
Local nResp		 := 0
Local nPercent	 := 100   
Local cCliente	 := ""
Local cLoja	     := ""      
Local aRespons   := {}  // armazena dados dos responsaveis financeiros do aluno
Local cNome		 := ""   
Local aBoleto    := {}  // armazena todos os boletos existente de MAt do aluno
Local cHabil	 := ""
Local nVlrDig	 := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTrava Cursor do mouse enquanto estiver processandoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorWait()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta as posicoes dos camposณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to len(aCampos)
	If (alltrim(aCampos[nX,1]) == 'JAH_CODIGO')
		nPosCur := nX
	elseif (alltrim(aCampos[nX,1]) == 'JAR_HABILI')
		nPosHabili := nX
	endif
Next Nx

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine tamanho da regua de processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua( len( aCols ) )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega parametros de multa e taxa permanente para geracao de boletoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cMVSIMB1 == NIL
	cMVSIMB1 := GETMV("MV_SIMB1")
EndIf
If nMV_ACMULTA == NIL
	nMV_ACMULTA	:= GETMV("MV_ACMULTA")
EndIf
If nMV_TXPER == NIL
	nMV_TXPER 	:= GETMV("MV_TXPER")
EndIf
If cMVACMXDIS == NIL
	cMVACMXDIS  := GETMV("MV_ACMXDIS")
EndIf
If cMVACTVENC == NIL
	cMVACTVENC  := GetMV("MV_ACTVENC")
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicia a gera็ใo dos boletos, conforme itens marcados na getDadosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
for i := 1 to Len( aCols )
	
	IncProc( STR0019 + Alltrim( GDFieldGet("JAH_CODIGO",i) ) ) // Gerando Boletos - Curso Vigente
	if GDFieldGet("JAH_CHECK",i) == 'LBOK' .AND. GDFieldGet("JB5_VALOR",i) > 0
		//Pega o valor do tํtulo na getdados, pois o usuแrio poderแ alterar o valor.
		nVlrDig := GDFieldGet("JB5_VALOR",i)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณDefine os periodos que ira ser geradoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if nTipAlu == 1
			cAnoAnt := cAno
			cPerAnt := cPeriodo
			cPerLet := Ac682PerPl( GDFieldGet("JAH_CODIGO",i) , cAno, cPeriodo )
		else
			aPeriod := AC682PerAnt( GDFieldGet("JAH_CODIGO",i), cAno, cPeriodo )
			cAnoAnt := aPeriod[1]
			cPerAnt := aPeriod[2]
			cPerLet := aPeriod[3]
			
		endif
		
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSelecionar os alunos que estao ativos no periodo selecionado a esta geracaoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cQuery := " SELECT DISTINCT JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_TURMA, JBE_HABILI, A1_COD, A1_LOJA, A1_NOME "
		cQuery += " FROM " + RetSqlName("JBE")+ " JBE, " + RetSqlName("JA2")+ " JA2, " + RetSqlName("SA1")+ " SA1, " + RetSqlName("JAR")+ " JAR, " + RetSqlName("JB5")+ " JB5 "
		cQuery += " WHERE JBE_FILIAL = '" + xFilial("JBE") + "' "
		cQuery += " AND JBE_CODCUR = '" + GDFieldGet("JAH_CODIGO",i) + "' "
		cQuery += " AND JBE_ANOLET = '" + cAnoAnt + "'"
		cQuery += " AND JBE_PERIOD = '" + cPerAnt + "'"
		cQuery += " AND JBE.JBE_TIPO NOT IN ('2') " // NAO PEGAR ALUNO DO TIPO DEPENDENCIA
		if lFilHabili
			cQuery += " AND JBE_HABILI = '" + GDFieldGet("JAR_HABILI",i) + "' "
		endif
	
		cQuery += " AND JBE_ATIVO = '1'   "
	
		cQuery += " AND JBE.D_E_L_E_T_ = ' '  "
		cQuery += " AND JA2_FILIAL = '" + xFilial("JA2") + "'"
		cQuery += " AND JA2_NUMRA = JBE_NUMRA "
		cQuery += " AND JA2.D_E_L_E_T_ = ' '  "
		cQuery += " AND JAR_FILIAL = '" + xFilial("JAR") + "'"
		cQuery += " AND JAR_CODCUR = JBE_CODCUR "
		cQuery += " AND JAR_PERIOD = '" + cPeriodo +"'"
		cQuery += " AND JAR_ANOLET = '" + cAno +"'"
		cQuery += " AND JAR.D_E_L_E_T_ = ' '  "
		cQuery += " AND JB5_FILIAL = '" + xFilial("JB5") + "'"
		cQuery += " AND JB5_CODCUR = JAR_CODCUR "
		cQuery += " AND JB5_PERLET = JAR_PERLET "
		cQuery += " AND JB5.D_E_L_E_T_ = ' '  "
		cQuery += " AND A1_FILIAL = '" + xFilial("SA1") + "'"
		cQuery += " AND A1_COD = JA2_CLIENT  "
		cQuery += " AND A1_LOJA = JA2_LOJA   "
		cQuery += " AND SA1.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery( cQuery )
		if Select("QRYALUNOS") > 0
			QRYALUNOS->( dbclosearea() )
		endif
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYALUNOS", .F., .T.)
	
		If	nTipAlu == 2  .AND. cPerLet == '01' .AND.( cAno == cAnoAnt .AND. cPeriodo == cPerAnt)
			cMsgPer := cMsgPer + GDFieldGet("JAH_CODIGO",i) + " " + GDFieldGet("JAH_DESC",i)
		else
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPara cada aluno ativo no periodo anterior, gerar a parcela de MATณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			While ! QRYALUNOS->( Eof() )
				lRet := .T.
				aRespons := {}
				nPercent := 100
				aPeriod := Ac682ProPe(QRYALUNOS->JBE_CODCUR,cAnoAnt, cPerAnt)
				JAR->(DbSetOrder(1))
				JAR->(DbSeek( xFilial() + QRYALUNOS->JBE_CODCUR + aPeriod[2]))
				
				If  JAR->JAR_COBMAT == '1'
							
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณCaso aluno esta inadimplente e a combo nao permita a gera็ใo para inadimplentes, exibe alertaณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If ExistBlock('Ac682Inad')
						lRet := ExecBlock("Ac682Inad",.F.,.F.,{QRYALUNOS->JBE_NUMRA,QRYALUNOS->JBE_CODCUR,QRYALUNOS->A1_COD,QRYALUNOS->A1_LOJA})
					ElseIf !Ac682Adimp(QRYALUNOS->JBE_NUMRA, QRYALUNOS->JBE_CODCUR, nInadimp)
						MsgAlert(STR0052+" "+Alltrim(QRYALUNOS->JBE_NUMRA)+" "+STR0053) // O  boleto nao sera gerado para o RA "####" pois existe(m) titulo(s) com a data vencida.
						lRet := .F.
					Endif
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณVerificar se o mesmo titulo ja foi geradoณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If lRet
						If lNaoCic
							cMancic :=  Posicione("JAH", 1, xFilial("JAH")+QRYALUNOS->JBE_CODCUR, "JAH_MANCIC")
						EndIf
						
						If cManCic == "1" // Se for nao ciclico = sim
							cProxPer := A351GetPer( QRYALUNOS->JBE_CODCUR, cAnoAnt, cPerAnt )
							cPerGer  := cProxPer
						Else
							if oTipAlu:nAt == 1
								aPeriod := Ac682ProPe(QRYALUNOS->JBE_CODCUR,cAno, cPeriodo)
							else
								aPeriod := Ac682ProPe(QRYALUNOS->JBE_CODCUR,cAnoAnt, cPerAnt)
							endif
							cProxPer := aPeriod[2]
							
							If cMV_ACVALAT == '1'
								cPerGer := Ac682PerPl(QRYALUNOS->JBE_CODCUR, cAno, cPeriodo )
							else
								aPeriod := Ac682ProPe(QRYALUNOS->JBE_CODCUR,cAno, cPeriodo)
								cPerGer := aPeriod[2]
							endif
						EndIf
						
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณVerifica se ja foi gerado o boleto para este alunoณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

						aBoleto := AC682TemBol(QRYALUNOS->JBE_NUMRA, QRYALUNOS->JBE_CODCUR, cProxPer, QRYALUNOS->JBE_HABILI, cPrefixo, dDtVcto, i )
						
						
						If GetMv("MV_1DUP") == '1'
							cSE1PARCELA := StrZero(1,nTamE1Parc)
						Else
							cSE1PARCELA := "A"
						Endif
						cSE1TIPO    := "BOL"

						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณEfetua Verifica็๕es relacionando Aluno aos responsแveis Financeiros encontrados na JC1 para posterior gera็ใo de Tํtulos.ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						JC1->( dbSetOrder(1) )
						JC1->( dbSeek(xFilial("JC1") + QRYALUNOS->JBE_NUMRA ) )
		
						while JC1->( !eof() .and. JC1_FILIAL + JC1_NUMRA == xFilial("JC1") + QRYALUNOS->JBE_NUMRA )
							If JC1->JC1_TIPO $ '23' // Responsaveis financeiros ou ambos
								// Adiciona valores relacionados a responsแveis Financeiros no Array
								AaDD( aRespons, { JC1->JC1_NUMRA,;  // 1  RA do Aluno
								JC1->JC1_NOME,;                     // 2  Nome do Responsavel
								JC1->JC1_EMAIL,;                    // 3  EMAIL do responsavel
								JC1->JC1_RG,;						// 4  RG do responsavel
								JC1->JC1_CPF,;						// 5  CPF do responsavel
								JC1->JC1_CEP,;                      // 6  CEP
								JC1->JC1_END,;                      // 7  END
								JC1->JC1_NUMEND,;                   // 8  NUMERO
								JC1->JC1_BAIRRO,;                   // 9  BAIRRO
								JC1->JC1_CIDADE,;                   // 10 CIDADE
								JC1->JC1_EST,;                      // 11 ESTADO
								JC1->JC1_DTNASC,;                   // 12 DT. NASCIMENTO
								JC1->JC1_PERC,;                     // 13 PERCENTUAL PARA GERACAO DE TITULOS
								JC1->JC1_CLIENT,;                   // 14 CLIENTE - SA1
								JC1->JC1_LOJA } )                   // 15 LOJA    - SA1
								
							EndIf	
							JC1->( dbSkip() )
						end
						
						if Len(aBoleto) == 0
							If  lFilHabili .and. Empty(QRYALUNOS->JBE_HABILI) 
								JAR->( dbSetOrder(1) )
								if JAR->( dbSeek(xFilial("JAR")+QRYALUNOS->JBE_CODCUR+cPerGer) )
									cHabil := JAR->JAR_HABILI
								endif	
							 Else
							 	cHabil := QRYALUNOS->JBE_HABILI	
							 Endif								
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณCria os titulos de acordo com a divisao entre 1 ou mais parcelas, x o percentual de cadaณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							If lFilHabili
								cQuery := "SELECT JB5.JB5_VALOR VALOR, JCC.JCC_PERC PERC, JB5.JB5_HABILI HABILI FROM "
							else
								cQuery := "SELECT JB5.JB5_VALOR VALOR, JCC.JCC_PERC PERC FROM "
							endif
							cQuery += retsqlname('JB5') + " JB5, " + retsqlname('JCC') + " JCC "
							cQuery += " WHERE JB5.JB5_FILIAL = '" + xFilial('JB5') + "' "
							cQuery += " AND JCC.JCC_FILIAL = '" + xFilial('JCC') + "' "
							cQuery += " AND JB5.JB5_CODCUR = '" + QRYALUNOS->JBE_CODCUR + "' "
							If lFilHabili 
								cQuery += " AND JB5.JB5_HABILI = '" + cHabil + "' "
							endif
							cQuery += " AND JB5.JB5_PERLET = '" + cPerGer + "' "
							cQuery += " AND JB5.JB5_PARCEL = '01' "
							cQuery += " AND JCC.JCC_CODFIN = JB5.JB5_CODFIN "
							cQuery += " AND JCC.JCC_PARCEL = '01' "
							cQuery += " AND JB5.D_E_L_E_T_ <> '*' "
							cQuery += " AND JCC.D_E_L_E_T_ <> '*' "
							cQuery := ChangeQuery(cQuery)
							TCQuery cQuery NEW ALIAS "TCQ"
							dbSelectArea('TCQ')
							TCQ->(dbGoTop())
							
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณCria os titulos de empresa caso aluno possua bolsa empresaณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							if lNaoCic
								cTipCur    := Posicione("JAH", 1, xFilial("JAH")+Alltrim(GDFieldGet("JAH_CODIGO",i)), "JAH_MANCIC")
							else
								cTipCur    := '2' 
							endif
                                        
							nValorAbat := ac682BEmp(QRYALUNOS->JBE_NUMRA,cQuery,QRYALUNOS->JBE_CODCUR,cProxPer,dDtVcto,@nNewBol,cTipCur,nVlrDig, cHabil, @aLog, nTipAlu)
								
							
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณCria os titulos do aluno, apos criar os empresa, abatendo o valor ja geradoณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							While TCQ->(!Eof())
								nPercent := 100 
								nResp	   := 1
								nValorTot := ((TCQ->PERC * IIf(TCQ->VALOR == nVlrDig, TCQ->VALOR, nVlrDig)) / 100) - nValorAbat
						       
								If nValorTot > 0 
									While nPercent > 0
										If nResp <= Len(aRespons)
											nValor := (nValorTot * aRespons[nResp][13])/100
											nPercent := nPercent - aRespons[nResp][13] 		
											cCliente := aRespons[nResp][14] 
											cLoja    := aRespons[nResp][15]  
											cNome    := aRespons[nResp][2] 
										Else
											nValor := (nValorTot * nPercent) / 100
											cCliente := QRYALUNOS->A1_COD 
											cLoja    := QRYALUNOS->A1_LOJA 
											nPercent := 0 
											cNome    := QRYALUNOS->A1_NOME		
										EndIf
										cSE1NUM     := GETSX8NUM("SE1","E1_NUM")"
										
										SE1->(dbSetOrder(1))	// Filial + Prefixo + Titulo + Parcela + Tipo
										Do While SE1->( dbSeek( xFilial( "SE1" ) + cPrefixo + cSE1NUM + cSE1PARCELA + cSE1TIPO ) )
											ConfirmSx8()
											cSE1NUM     := GETSX8NUM("SE1","E1_NUM")
										Enddo
										
										// caso a geracao de boletos seja para cursos que a matricula nao ้ ciclica o titulo serแ gerado
										// com o nrdoc sem o periodo letivo, para que a rotina de promocao saiba diferenciar.
										if !lNaoCic .or. Posicione("JAH", 1, xFilial("JAH")+Alltrim(GDFieldGet("JAH_CODIGO",i)), "JAH_MANCIC") == "2"
											cSE1NRDOC :=  QRYALUNOS->JBE_CODCUR + cProxPer
										else
											cSE1NRDOC := QRYALUNOS->(JBE_CODCUR)
										endif
										
										if SE1->(RecLock("SE1",.T.))
											SE1->E1_FILIAL  	:= xFilial("SE1")
											SE1->E1_PREFIXO 	:= cPrefixo
											SE1->E1_NUM     	:= cSE1NUM
											SE1->E1_PARCELA 	:= cSE1PARCELA
											SE1->E1_TIPO    	:= cSE1TIPO
											SE1->E1_CLIENTE 	:= cCliente
											SE1->E1_LOJA    	:= cLoja
											SE1->E1_NATUREZ 	:= &(GetMV("MV_ACNATMT"))
											SE1->E1_NOMCLI 		:= cNome
											SE1->E1_EMISSAO		:= dDataBase
											SE1->E1_VENCTO 		:= dDtVcto
											SE1->E1_VENCREA		:= DataValida( SE1->E1_VENCTO, .T. )
											SE1->E1_EMIS1  		:= SE1->E1_EMISSAO
											SE1->E1_VENCORI		:= SE1->E1_VENCTO
											SE1->E1_NUMRA  		:= QRYALUNOS->JBE_NUMRA
											SE1->E1_NRDOC  		:= cSE1NRDOC
											SE1->E1_MOEDA  		:= 1
											SE1->E1_OCORREN		:= '01'
											SE1->E1_STATUS 		:= 'A'
											SE1->E1_ORIGEM 		:= 'ACAA682'
											SE1->E1_FLUXO  		:= 'S'
											SE1->E1_SITUACA		:= '0'
											SE1->E1_MULTNAT		:= "2"
											SE1->E1_PORTADO		:= ""
											SE1->E1_AGEDEP		:= ""
											SE1->E1_CONTA		:= ""
											SE1->E1_SITUACA 	:= "0"
											SE1->E1_VALOR	    := nValor	//GDFieldGet("JB5_VALOR",i)
											SE1->E1_VLMULTA		:= ((nMV_ACMULTA / 100) * nValor )
											SE1->E1_VALJUR		:= ((nMV_TXPER / 100) * nValor )
											SE1->E1_SALDO		:= SE1->E1_VALOR
											SE1->E1_VLCRUZ		:= SE1->E1_VALOR
											SE1->(MsUnlock())
											ConfirmSx8()
											nNewBol++
											//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
											//ณVerifica bolsa de estudosณ
											//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
											AC682Bolsa(QRYALUNOS->JBE_NUMRA, QRYALUNOS->JBE_CODCUR, cPerGer, cHabil, dDtVcto,SE1->E1_VALOR, @aLog,nTipAlu, @nNewBol)//Existe bolsa para o aluno
											aAdd( aLog, { QRYALUNOS->JBE_NUMRA,  QRYALUNOS->JBE_CODCUR,  Posicione("JAH",1,xFilial("JAH")+QRYALUNOS->JBE_CODCUR,"JAH_DESC"), StrZero( Val(cPerGer)+if( nTipAlu == 1, 0, 1 ), nTamPerlet ), STR0076+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)+"." } ) // " Titulo Gerado ccm Sucesso : "
										endif
										nResp++	
									EndDo
								EndIf	
								//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
								//ณCaso tenha pr้-matricula para o proximo periodo, registrar o boleto no ณ
								//ณcampo JBE_BOLETO                                                       ณ
								//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
								if cPrefixo == cPrefixBol
									JBE->( dbsetorder(1) )
									if JBE->( dbseek( xFilial("JBE") + QRYALUNOS->JBE_NUMRA + QRYALUNOS->JBE_CODCUR + StrZero( Val(QRYALUNOS->JBE_PERLET)+if( nTipAlu == 1, 0, 1 ), nTamPerlet ) + QRYALUNOS->JBE_HABILI ) )
										if Reclock("JBE",.F.)
											if cPrefixo == cPrefixBol
												JBE->JBE_BOLETO := "X" + substr(JBE->JBE_BOLETO,2)
											else
												JBE->JBE_BOLETO := Alltrim( JBE->JBE_BOLETO ) + "X"
											endif
											JBE->( MsUnlock() )
										endif
									endif
								endif
								
								if ExistBlock( "AC682Grv" )
									ExecBlock( "AC682Grv", .F., .F. )
								endif
								
								
								TCQ->(dbSkip())
							EndDo
							//Fecha Area
							iif(Select('TCQ')>0,TCQ->(dbCloseArea()),.T.)
						else
							// existe boleto de MAT gerado
							If cVigente  <> QRYALUNOS->JBE_CODCUR
								cVigente	:= QRYALUNOS->JBE_CODCUR
								lAltTit 	:=.F.
								lAltTit	:= MsgYesNO(STR0063+QRYALUNOS->JBE_CODCUR+'/'+aCols[i][3]+STR0064 )//Existem Titulos Gerados para o Curso : ++ Deseja Alterar Vencimento ou Valor do Titulo.
							Endif

							cBoleto := aBoleto[1][1] + aBoleto[1][2] + aBoleto[1][3] + aBoleto[1][4] + aBoleto[1][5] + aBoleto[1][6]

							If lAltTit
								If Len(aBoleto) == 1
									SE1->(dbSetOrder(1))
									If SE1->(dbSeek(xFilial("SE1")+cBoleto)) // cBoleto := PREF+NUM+PARC+TIPO+CLIENTE+LOJA
									
										// Verifica se o Mesmo Nao foi Enviado ao Banco ou Se o Mesmo ja sofreu alguma baixa antes de altera-lo
										If Empty(SE1->E1_NUMBOR) .And. Empty(SE1->E1_NUMBCO) .And. SE1->E1_VALOR == SE1->E1_SALDO
											// verifica se boleto eh do aluno ou de responsaveis financeiros
											if alltrim(Posicione('JA2',1,xFilial('JA2')+QRYALUNOS->JBE_NUMRA,"JA2_CLIENT")) == alltrim(SE1->E1_CLIENTE) .or. aScan(aRespons, {|X| x[14]+x[15] == SE1->E1_CLIENTE + SE1->E1_LOJA }) > 0 
										
												//ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
												//ณSubstitui pelo valor digitado pelo usuario em "Valor a Cobrar" e "Vencimento"ณ
												//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
												For nX := 1 to len(aCols)
													if lFilHabili
														if alltrim(aCols[nX,nPosCur]) == alltrim(QRYALUNOS->JBE_CODCUR) .and.  alltrim(aCols[nX,nPosHabili]) == alltrim(QRYALUNOS->JBE_HABILI) .and. alltrim(aCols[nX,1]) == 'LBOK'
															nLin := nX
															exit
														endif
													else
														if alltrim(aCols[nX,nPosCur]) == alltrim(QRYALUNOS->JBE_CODCUR) .and.  alltrim(aCols[nX,1]) == 'LBOK'
															nLin := nX
															exit
														endif
													endif
												Next nX
									 		
											
												nValorTot := iif(nLin > 0,GDFieldGet("JB5_VALOR",nLin),SE1->E1_VALOR)
												nLin := 0
											
												SE1->(RecLock("SE1",.F.))
												SE1->E1_VENCTO 		:= dDtVcto
												SE1->E1_VENCREA		:= DataValida( SE1->E1_VENCTO, .T. )
												SE1->E1_VENCORI		:= SE1->E1_VENCTO
												SE1->E1_VENCTO      := iif(ValType(dDtVct)=='C',CTOD(dDtVct),dDtVcT)
												SE1->E1_VALOR	    := nValorTot
												SE1->E1_VLMULTA		:= ((nMV_ACMULTA / 100) * nValorTot )
												SE1->E1_VALJUR		:= ((nMV_TXPER / 100) * nValorTot )
												SE1->E1_SALDO		:= SE1->E1_VALOR
												SE1->E1_VLCRUZ		:= SE1->E1_VALOR
												SE1->(MsUnlock())
										
												//Alteracao do valor da bolsa para o tํtulo.
												AC682Bolsa(QRYALUNOS->JBE_NUMRA, QRYALUNOS->JBE_CODCUR, cPerGer, QRYALUNOS->JBE_HABILI, dDtVcto,SE1->E1_VALOR, @aLog,nTipAlu, @nNewBol)//Existe bolsa para o aluno
												aAdd( aLog, { QRYALUNOS->JBE_NUMRA,  QRYALUNOS->JBE_CODCUR,  Posicione("JAH",1,xFilial("JAH")+QRYALUNOS->JBE_CODCUR,"JAH_DESC"), StrZero( Val(QRYALUNOS->JBE_PERLET)+if( nTipAlu == 1, 0, 1 ), nTamPerlet ), STR0058+ substr(cBoleto,1,nTamE1Pre)+"-"+substr(cBoleto,nTamE1Pre+1,nTamE1Num) +"." } ) // "Titulo Alterado com Sucesso : "
											else
												//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
												//ณCaso o titulo seja de uma bolsa empresaณ
												//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
												//ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
												//ณSubstitui pelo valor digitado pelo usuario em "Valor a Cobrar" e "Vencimento"ณ
												//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
												For nX := 1 to len(aCols)
													if lFilHabili
														if alltrim(aCols[nX,nPosCur]) == alltrim(QRYALUNOS->JBE_CODCUR) .and.  alltrim(aCols[nX,nPosHabili]) == alltrim(QRYALUNOS->JBE_HABILI) .and. alltrim(aCols[nX,1]) == 'LBOK'
															nLin := nX
															exit
														endif
													else
														if alltrim(aCols[nX,nPosCur]) == alltrim(QRYALUNOS->JBE_CODCUR) .and.  alltrim(aCols[nX,1]) == 'LBOK'
															nLin := nX
															exit
														endif
													endif
												Next nX
											
												nValorTot  := GDFieldGet("JB5_VALOR",nLin)
												nValorAbat := A682BolAlt(QRYALUNOS->JBE_NUMRA,nValorTot,QRYALUNOS->JBE_CODCUR+cProxPer,cPrefixo,dDtVct,nMV_ACMULTA,nMV_TXPER,QRYALUNOS->JBE_CODCUR,QRYALUNOS->JBE_PERLET,QRYALUNOS->JBE_HABILI,@aLog,nTipAlu,@nNewBol,@nTemBol,nTamE1Pre,nTamE1Num)
											endif
										Else
											aAdd( aLog, { QRYALUNOS->JBE_NUMRA,  QRYALUNOS->JBE_CODCUR,  Posicione("JAH",1,xFilial("JAH")+QRYALUNOS->JBE_CODCUR,"JAH_DESC"), StrZero( Val(QRYALUNOS->JBE_PERLET)+if( nTipAlu == 1, 0, 1 ), nTamPerlet ), STR0059+ substr(cBoleto,1,nTamE1Pre)+"-"+substr(cBoleto,nTamE1Pre+1,nTamE1Num) +"." } ) // " Nao foi possivel alterar o titulo pois o mesmo ja foi enviado ao banco ou sofreu baixa : "
										Endif
								
									Else
										aAdd( aLog, { QRYALUNOS->JBE_NUMRA,  QRYALUNOS->JBE_CODCUR,  Posicione("JAH",1,xFilial("JAH")+QRYALUNOS->JBE_CODCUR,"JAH_DESC"), StrZero( Val(QRYALUNOS->JBE_PERLET)+if( nTipAlu == 1, 0, 1 ), nTamPerlet ), STR0060+ substr(cBoleto,1,nTamE1Pre)+"-"+substr(cBoleto,nTamE1Pre+1,nTamE1Num) +"." } ) // " Nao foi possivel alterar o Titulo : "
									Endif
								Else 
									//Possui mais de um boleto de MAT, nใo realizar altera็ใo
									aAdd( aLog, { QRYALUNOS->JBE_NUMRA,  QRYALUNOS->JBE_CODCUR,  Posicione("JAH",1,xFilial("JAH")+QRYALUNOS->JBE_CODCUR,"JAH_DESC"), StrZero( Val(QRYALUNOS->JBE_PERLET)+if( nTipAlu == 1, 0, 1 ), nTamPerlet ), STR0024 + STR0085} ) //" possui mais de um boleto de Matrํcula. Boleto nใo serแ alterado!" 
								EndIf
								
							Else
								aAdd( aLog, { QRYALUNOS->JBE_NUMRA,  QRYALUNOS->JBE_CODCUR,  Posicione("JAH",1,xFilial("JAH")+QRYALUNOS->JBE_CODCUR,"JAH_DESC"), StrZero( Val(QRYALUNOS->JBE_PERLET)+if( nTipAlu == 1, 0, 1 ), nTamPerlet ), STR0061+substr(cBoleto,1,nTamE1Pre)+"-"+substr(cBoleto,nTamE1Pre+1,nTamE1Num)+STR0062+dtoc( Posicione("SE1",1,xFilial("SE1")+cBoleto,"E1_VENCTO") )+"." } )  // "Jแ possui tํtulo "++"" para a data de vencimento "
							Endif
							
							nTemBol++
							
						endif
						
					Endif
					QRYALUNOS->( dbskip() )
					
				else
					cMsgMat := STR0082 + QRYALUNOS->JBE_CODCUR + STR0083 // Nใo foi possivel gerar boleto(s) para o(s) curso(s) xxxxx  pois o pr๓ximo periodo estแ configurado para nใo gerar
					QRYALUNOS->( dbskip() )
				Endif
			End
			
		Endif
	endif
	
	if !empty(cMsgMat)
		alert(cMsgMat)
		cMsgMat:=""
	Endif
next i

if Select("QRYALUNOS") > 0
	QRYALUNOS->( dbclosearea() )
	dbSelectArea("JA2")
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLibera o cursor do mouseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
CursorArrow()



If !empty(cMsgPer)
	cMsgPer:= STR0082 + cMsgPer + STR0084 //Nใo foi possivel gerar boleto(s) para o(s) curso(s) xxxxx curso no primeiro periodo letivo .
	Alert(cMsgPer)
Endif




//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Mostra o arquivo de Log.               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if nNewBol > 0
	cMsg := STR0042 + Alltrim(Str(nNewBol)) + STR0043 //Foram gerados XXXX titulos
else
	cMsg := STR0047 //Nenhum tํtulo gerado.
endif

if nTemBol > 0
	cMsg += Chr(13)+Chr(10)+Chr(13)+Chr(10)
	cMsg += Alltrim(Str(nTemBol))+STR0044 //" tํtulos jแ existiam na base. Consulte o log destes casos para maiores informa็๕es."
	
	if Aviso( STR0041, cMsg, {"Ok", "Log"}, 2 ) == 2 //Processo Finalizado
		GeraRel( aLog )
	endif
else
	Aviso( STR0041, cMsg, {"Ok"} )	//Processo Finalizado
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFecha a tela e encerra a rotinaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
oDlgOpcao:End()

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682PerAntบAutor  ณWilker Valladares   บ Data ณ  07/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o periodo anterior do aluno                          บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : CodCurso                                            บฑฑ
ฑฑบ          ณ ExpC2 : Ano que sera gerado                                 บฑฑ
ฑฑบ          ณ ExpC3 : Periodo que sera gerado                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa682()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Function AC682PerAnt( cCurVig, cAno, cPeriodo )
Local cAnoAnt  := cAno
Local cPerAnt  := '00'
Local cPLetAnt := '00'
Local cRegime  := ''
Local aArea    := getArea()
Local cQuery   := ''

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta qual o regime do Cursoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery += "SELECT DISTINCT JAF.JAF_REGIME REGIME FROM " 
cQuery += retsqlname('JAF') + " JAF, " + retsqlname('JAH') + " JAH "
cQuery += " WHERE JAF.JAF_FILIAL = '" + xFilial('JAF') + "' " 
cQuery += " AND JAH.JAH_FILIAL = '" + xFilial('JAH') + "' " 
cQuery += " AND JAF.JAF_COD = JAH.JAH_CURSO " 
cQuery += " AND JAH.JAH_CODIGO = '" + cCurVig + "' " 
cQuery += " AND JAF.D_E_L_E_T_ <> '*' " 
cQuery += " AND JAH.D_E_L_E_T_ <> '*' " 
cQuery := ChangeQuery(cQuery)
iif(Select('QRYREG') > 0,QRYREG->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "QRYREG", .F., .T. )
cRegime := alltrim(QRYREG->REGIME)
iif(Select('QRYREG') > 0,QRYREG->(dbCloseArea()),Nil)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณColeta o Ano e Periodo anterior, conforme o tipo de Regime do Cursoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cRegime == '001'   
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe regime for ANUALณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	cQuery := "SELECT MAX(JAR_ANOLET) ANOLET FROM " + retsqlname('JAR') 
   	cQuery += " WHERE JAR_FILIAL = '" + xFilial('JAR') + "' " 
   	cQuery += " AND JAR_CODCUR = '" + cCurVig + "' " 
   	cQuery += " AND JAR_ANOLET < '" + cAno    + "' " 
   	cQuery += " AND D_E_L_E_T_ <> '*' " 
   	cQuery := ChangeQuery(cQuery)                                      
   	//Seleciona area temporaria da query, e coleta o ano + periodo
   	iif(Select('QRYANO') > 0,QRYANO->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "QRYANO", .F., .T. )	
	cAnoAnt  := iif(alltrim(QRYANO->ANOLET) == '',cAnoAnt,alltrim(QRYANO->ANOLET))
	cPerAnt  := '01'				
	cPLetAnt := Posicione('JAR',2,xFilial('JAR')+cAnoAnt+cPerAnt+cCurVig,"JAR_PERLET")
	iif(Select('QRYANO') > 0,QRYANO->(dbCloseArea()),Nil)

else 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSe regime for BIMESTRAL, TRIMESTRAL ou SEMESTRALณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	cQuery := "SELECT JAR.JAR_ANOLET ANOLET, JAR.JAR_PERIOD PERIOD, JAR.JAR_PERLET PERLET FROM "
	cQuery += retsqlname('JAR') + " JAR " 
	cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial('JAR') + "' " 
	cQuery += " AND JAR.JAR_CODCUR = '" + cCurVig + "' " 
	If val(cPeriodo) > 1
		//Caso o periodo atual seja maior que um, considera ano igual e periodo menor que atual
		cQuery += " AND JAR.JAR_ANOLET = '" + cAno + "' " 
		cQuery += " AND JAR.JAR_PERIOD < '" + cPeriodo + "' " 
	else
		//Caso o periodo seja o 01, entao pega o ano menor que o atual
		cQuery += " AND JAR.JAR_ANOLET < '" + cAno + "' " 
	endif	                                                                         
	cQuery += " AND JAR.D_E_L_E_T_ <> '*' " 
	cQuery += " ORDER BY JAR.JAR_ANOLET, JAR.JAR_PERIOD DESC "
	cQuery := ChangeQuery(cQuery)
		                                                                                            
	//Seleciona area temporaria da query, e coleta o ano + periodo
   	iif(Select('QRYANO') > 0,QRYANO->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "QRYANO", .F., .T. )	
	
	//Grava sempre o primeiro registro conforme a ordenacao inserida na query
	QRYANO->(dbGoTop()) 
	cAnoAnt  := iif(alltrim(QRYANO->ANOLET) == '',cAnoAnt,alltrim(QRYANO->ANOLET))
	cPerAnt  := iif(alltrim(QRYANO->PERIOD) == '',cPerAnt,alltrim(QRYANO->PERIOD))
	cPLetAnt := iif(alltrim(QRYANO->PERLET) == '',cPerAnt,alltrim(QRYANO->PERLET))
	iif(Select('QRYANO') > 0,QRYANO->(dbCloseArea()),Nil)
EndIf

RestArea(aArea)
Return { cAnoAnt, cPerAnt, cPLetAnt }

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682TemBolบAutor  ณWilker Valladares   บ Data ณ  09/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe boleto de matricula para o aluno, no      บฑฑ
ฑฑบ          ณperiodo especificado pelo parametro                          บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Numero do RA                                        บฑฑ
ฑฑบ          ณ ExpC2 : C๓digo do Curso Vigente                             บฑฑ
ฑฑบ          ณ ExpC3 : Perํodo Letivo                                      บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa682()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑบ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ บฑฑ
ฑฑบProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                      บฑฑ
ฑฑบฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤ บฑฑ
ฑฑบVOLPIX      ณ17/01/07ณ114520ณ ALTERADO O RETORNO DA FUNCAO PARA QUE A   บฑฑ
ฑฑบ            ณ        ณ      ณ MESMA RETORNE A CHAVE 1 DA SE1.           บฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function AC682TemBol( cNumra, cCodCur, cPerlet, cHabili, cPrefixo, dData,nX )
Local aBoleto := {}
Local cQuery  := ""                          
Local nTamCod := TamSX3("JBE_CODCUR")[1]+TamSX3("JBE_PERLET")[1]
Local lOracle := "ORACLE"$Upper(TCGetDB())

cQuery := " SELECT E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_CLIENTE, E1_LOJA "
cQuery += "  FROM " + RetSqlName("SE1")
cQuery += "   WHERE E1_FILIAL = '" + xFilial("SE1") + "'"
cQuery += "   AND E1_PREFIXO = '"+cPrefixo+"' "
cQuery += "   AND E1_NUMRA   = '" + cNumra + "' "  
If !lNaoCic
	if lOracle                      
		cQuery += "   AND SUBSTR(E1_NRDOC,1," +Str(nTamCod) + ") = '" + alltrim(cCodCur+cPerlet) + "'"
	else	
		cQuery += "   AND substring(E1_NRDOC,1," +Str(nTamCod) + ") = '" + alltrim(cCodCur+cPerlet) + "'"
	endif
Else
	if lOracle .and. Posicione("JAH", 1, xFilial("JAH")+Alltrim(GDFieldGet("JAH_CODIGO",nX)), "JAH_MANCIC") == "2"
		cQuery += "   AND SUBSTR(E1_NRDOC,1," +Str(nTamCod) + ") = '" + alltrim(cCodCur+cPerlet) + "'"
	elseif lOracle .and. Posicione("JAH", 1, xFilial("JAH")+Alltrim(GDFieldGet("JAH_CODIGO",nX)), "JAH_MANCIC") == "1"
		cQuery += "   AND SUBSTR(E1_NRDOC,1," +Str(nTamCod) + ") = '" + alltrim(cCodCur) + "'"
	elseif Posicione("JAH", 1, xFilial("JAH")+Alltrim(GDFieldGet("JAH_CODIGO",nX)), "JAH_MANCIC") == "2"
		cQuery += "   AND substring(E1_NRDOC,1," +Str(nTamCod) + ") = '" + alltrim(cCodCur+cPerlet) + "'"
	elseif Posicione("JAH", 1, xFilial("JAH")+Alltrim(GDFieldGet("JAH_CODIGO",nX)), "JAH_MANCIC") == "1"
		cQuery += "   AND substring(E1_NRDOC,1," +Str(nTamCod) + ") = '" + alltrim(cCodCur) + "'"		
	endif 
Endif

cQuery += "   AND D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY E1_ORIGEM DESC "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "QRYBOL", .F., .T. )

While QRYBOL->( !Eof() )
	AAdd(aBoleto,{QRYBOL->E1_PREFIXO,QRYBOL->E1_NUM,QRYBOL->E1_PARCELA,QRYBOL->E1_TIPO,QRYBOL->E1_CLIENTE,QRYBOL->E1_LOJA})
	QRYBOL->(DBSkip())
EndDo

QRYBOL->( dbclosearea() )

Return aBoleto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682Valor บAutor  ณWilker Valladares   บ Data ณ  13/07/2006 บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณColeta o valor do titulo de matricula do aluno, conforme paraบฑฑ 
ฑฑบ          ณmetros MV_ACVALAT. Em caso de utilizacao sem filtro de habiliบฑฑ
ฑฑบ          ณtacao, pega o primeiro valor da JB5 ordenando por habilitacaoบฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpC1 : Regime do Curso                                     บฑฑ
ฑฑบ          ณ ExpC2 : Ano Letivo                                          บฑฑ
ฑฑบ          ณ ExpC3 : Periodo do Ano                                      บฑฑ
ฑฑบ          ณ ExpC4 : Curso Vigente                                       บฑฑ
ฑฑบ          ณ ExpC5 : Periodo Letivo                                      บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa682()						                               บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function AC682Valor( cRegime, cAno, cPeriodo, cCodCur, cPerlet, nTipAlu, cHabili )
Local cQuery  := ""
Local cPerAnt := ""
Local aPeriod := {}
Local nRet    := 0
Local cCalendF:= GetNewPar( "MV_ACVALAT", "1")  	  //Parametro que controla se utilizarแ o calendแrio financeiro futuro
Local cAnoAnt := ""	
Local cManCic := ""
Local lFilHabili := iif(oFilHabili:nAt == 1,.T.,.F.)
Local cPerGer := ''

 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCalcular o periodo anterior do aluno com base no regime do cursoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('JAR')
JAR->(dbSetOrder(2))

if nTipAlu == 1
	if JAR->(dbSeek(xFilial('JAR')+cAno+cPeriodo+cCodCur))    
    	cPerAnt := alltrim(JAR->JAR_PERLET) 	 
    endif
else
	aPeriod := AC682PerAnt( cCodCur, cAno, cPeriodo )    
	cAnoAnt := aPeriod[1]
	cPerAnt := aPeriod[3] 
endif	 
	
If cCalendF == '1'
	cPerGer := Ac682PerPl( cCodCur, cAno, cPeriodo )
else
	aPeriod := Ac682ProPe(cCodCur,cAno, cPeriodo)
	cPerGer := aPeriod[2]
endif
		
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLocalizar o periodo letivo anterior ao informado de cursos nao ciclicoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lNaoCic
	cManCic := Posicione("JAH", 1, xFilial("JAH")+cCodCur, "JAH_MANCIC")
EndIf

If  cManCic == "1" // Se for nao ciclico = sim, localizar periodo letivo conforme periodo do ano
	JAR->( dbSetOrder(2) )
	if JAR->( dbSeek(xFilial("JAR")+cAnoAnt+cPerAnt+cCodCur) )
		cPerAnt := JAR->JAR_PERLET
	endif
	
EndIf	
If lFilHabili  .And. Empty( cHabili ) 
	JAR->( dbSetOrder(1) )
	if JAR->( dbSeek(xFilial("JAR")+cCodCur+cPerGer) )
		cHabili := JAR->JAR_HABILI
	endif
Endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณA regra que foi definida para pegar o valor do boleto serแ :         ณ
//ณUltima parcela do calendario financeiro do semestre anterior do alunoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lFilHabili
	cQuery := " SELECT SUM(JB5_VALOR) AS VALOR FROM " + RetSqlName("JB5") + " JB5A "
else
	cQuery := " SELECT JB5_VALOR AS VALOR FROM " + RetSqlName("JB5") + " JB5A "
endif
cQuery += "  WHERE 	JB5_FILIAL = '" + xFilial("JB5") +"'"
cQuery += "  AND 	JB5_CODCUR = '" + cCodCur + "'"
cQuery += "  AND 	JB5_PERLET = '" + cPerGer + "'"
cQuery += "  AND    JB5_PARCEL = '01' "


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFiltra por Habilitacaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lFilHabili
	cQuery += "  AND    JB5_HABILI = '" + cHabili + "' "
endif       

cQuery += "  AND 	D_E_L_E_T_ = ' ' "
                                         
if !lFilHabili
	cQuery += " ORDER BY JB5_HABILI "
endif

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "QRYJB5", .F., .T. )
TCSetField( "QRYJB5", "VALOR", "N", 12, 2 )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso nao filtre a habilitacao, retorna sempre o  ณ
//ณprimeiro registro encontrado na JB5 sobre o cursoณ
//ณpor isso executa o dbGoTop()                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lFilHabili
 	QRYJB5->(dbGoTop())
endif

nRet := QRYJB5->VALOR

QRYJB5->( dbclosearea() )

Return nRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraRel   บAutor  ณRafael Rodrigues    บ Data ณ 26/Jul/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA682                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Static Function GeraRel( aMsgs, nTipOp )
Local cLogFile  := ""
Local cLinha	:= ""
Local aInfoExc  := {}
Local aLogs     := Array( 1 )
Local nModOld   := nModulo
Local i
Local aLogTitle := Array(1)
Local cTitulo	:= ""
Default nTipOp	:= 1 //1-Geracao / 2-Exclusao

cTitulo		:= Iif(nTipOp==1, STR0048, STR0072) //GERACAO DE BOLETOS ANTECIPADOS / EXCLUSAO DE BOLETOS ANTECIPADOS
aLogTitle[1]:= Iif(nTipOp==1,STR0074,STR0075) + Chr(13) + Chr(10) + Chr(13) + Chr(10) //"Mensagens obtidas na gera็ใo antecipada de tํtulos./"Mensagens obtidas na exclusใo de tํtulos antecipados.

aLogTitle[1] += PadR( "Curso vigente"	, 69 )
aLogTitle[1] += PadR( "Serie"			, 07 )
aLogTitle[1] += PadR( "Aluno"			, 70 )
aLogTitle[1] += PadR( "Motivo"			, 60 )

nModulo := 51

aMsgs := aSort( aMsgs,,,{|x,y| x[3]+x[2]+x[1] < y[3]+y[2]+y[1] } )

For i := 1 To Len(aMsgs)
	cLinha	:= PadR( Alltrim( aMsgs[i,3] )+ " ("+aMsgs[i,2]+")", 67 )+Space(2)
	cLinha	+= PadR( aMsgs[i,4], 5 )+Space(2)
	cLinha	+= PadR( Alltrim( aMsgs[i,1] )+" "+Alltrim( Posicione("JA2",1,xFilial("JA2")+aMsgs[i,1],"JA2_NOME") ), 68 )+Space(2)+aMsgs[i,5]
	
	aAdd( aInfoExc, cLinha )
Next i

aLogs[1]  := aClone( aInfoExc )
cLogFile  := fMakeLog( aLogs,  aLogTitle, , , "ACA682", cTitulo, "G", "L", , .F.)

nModulo := nModOld

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc682Exc  บAutor  ณCarlos Henrique T.X.บ Data ณ 22/Dez/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณREALIZA A EXCLUSAO DE TITULOS.                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA682                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac682Exc(cAno, cPeriodo, dDtVcto, cPrefixo, nTipAlu)

Local cQuery	:= ""
Local i			:= 0
Local nCount	:= 0
Local lOracle 	:= "ORACLE" $ TCGetDB()
Local lAC682Vld	:= ExistBlock("AC682Vld")
Local aLog		:= {}

SE1->(dbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

dbSelectArea("JBE")
JBE->(dbSetOrder(1)) //JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
JBE->(dbGoTop())

If MsgYesNo(STR0073, STR0017) //Deseja excluir os tํtulos de acordo com os parโmetros informados?" // ATENCAO
	For i := 1 To Len(aCols)
		If aCols[i][1] == "LBOK"
			cQuery := "SELECT E1_NUM NUMERO, E1_PREFIXO PREFIXO, E1_TIPO TIPO, E1_PARCELA PARCELA, E1_NUMRA NUMRA, E1_NRDOC NRDOC "
			cQuery += "FROM "
			cQuery += RetSqlName("SE1") + " "
			cQuery += "WHERE "
			cQuery += "E1_FILIAL = '" + xFilial("SE1") + "' AND "
			
			//Tratamento para cursos ciclicos / nao ciclicos
			If !lNaoCic
				If lOracle
		  			cQuery += "SUBSTR(E1_NRDOC, 1, "+ Str(nTamCursoV + nTamPerlet) +") = '" + aCols[i][2] + aCols[i][6] + "' AND "
				Else
					cQuery += "SUBSTRING(E1_NRDOC, 1, "+ Str(nTamCursoV + nTamPerlet) +") = '" + aCols[i][2] + aCols[i][6] + "' AND "			  	
				Endif
			Else
				If Posicione("JAH", 1, xFilial("JAH")+Alltrim(GDFieldGet("JAH_CODIGO",i)), "JAH_MANCIC") == "1"
					If lOracle
						cQuery += "SUBSTR(E1_NRDOC, 1, "+ Str(nTamCursoV) +") = '" +  aCols[i][2] + "' AND "				
					Else
						cQuery += "SUBSTRING(E1_NRDOC, 1, "+ Str(nTamCursoV) +") = '" +  aCols[i][2] + "' AND "				
					Endif
				Endif
			Endif
			
			cQuery += "E1_PREFIXO = '" + cPrefixo + "' AND "
			cQuery += "E1_ORIGEM = 'ACAA682' AND "
			cQuery += "E1_SALDO = E1_VALOR AND "
			cQuery += "E1_NUMBCO = ' ' AND " 
			cQuery += "E1_VENCTO = '" + dTos(dDtVcto) + "' AND "
			cQuery += "D_E_L_E_T_ = ' '"
	    
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TQY", .F., .T.)
	
			dbSelectArea("TQY")
			TQY->(dbGoTop())
	
		    Do While TQY->(! EOF())
				If SE1->(dbSeek(xFilial("SE1") + TQY->PREFIXO + TQY->NUMERO + TQY->PARCELA + TQY->TIPO)) .And. Iif(lAC682Vld, ExecBlock("AC682Vld", .F., .F.), .T.)
					If SE1->E1_SALDO == 0 .Or. (!Empty(SE1->E1_NUMBOR) .And. !Empty(SE1->E1_NUMBCO)) //Titulo ja baixado ou em carteira; nao pode ser excluido					
						aAdd( aLog, {SE1->E1_NUMRA, aCols[i][2],  Posicione("JAH",1,xFilial("JAH")+aCols[i][2],"JAH_DESC"), aCols[i][2], STR0065 + AllTrim(TQY->NUMERO) + "-" + AllTrim(TQY->PREFIXO) + "-" + Alltrim(TQY->PARCELA) + "-" + AllTrim(TQY->TIPO)} )
					Else
						RecLock("SE1", .F.)
						SE1->(dbDelete())
						SE1->(MsUnlock())
						aAdd( aLog, {SE1->E1_NUMRA, aCols[i][2],  Posicione("JAH",1,xFilial("JAH")+aCols[i][2],"JAH_DESC"), aCols[i][2], STR0067 + AllTrim(TQY->NUMERO) + "-" + AllTrim(TQY->PREFIXO) + "-" + Alltrim(TQY->PARCELA) + "-" + AllTrim(TQY->TIPO)} )	
						nCount := nCount + 1
					Endif
				EndIf
					
				TQY->(dbSkip())    
	    	EndDo                            
	    	
	    	SE1->(dbGoTop())
	    	JBE->(dbGoTop())
	    
		    TQY->(dbCloseArea())	
	    EndIf
	Next i  
	
	if Aviso( STR0041, STR0056 + AllTrim(Str(nCount)) + STR0057, {"Ok", "Log"}, 2 ) == 2 //Processo Finalizado
		GeraRel( aLog, 2 )
	endif
Endif

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc682AdimpบAutor  ณEduardo de Souza    บ Data ณ 16/Jan/2007 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVERIFICA A ADIMPLENCIA DO ALUNO                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA682                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac682Adimp(cNumra, cCodCur, nInadimp)
Local cQuery 	:= ""
Local lOracle 	:= "ORACLE" $ TCGetDB()
Local lRet		:= .T.

If nInadimp == 1 //Pode gerar para inadimplentes
	Return lRet
Endif

cQuery := "SELECT COUNT(*) TOTAL FROM "
cQuery += RetSQLName("SE1") + " WHERE "
cQuery += "E1_NUMRA = '" + cNumra + "' AND "

If lOracle
	cQuery += "SUBSTR(E1_NRDOC,1, " + Alltrim(Str(nTamCursoV)) +") = '" +  cCodCur + "' AND "
Else 
	cQuery += "SUBSTRING(E1_NRDOC,1, " + Alltrim(Str(nTamCursoV)) +") = '" +  cCodCur + "' AND "	 
Endif

cQuery += "E1_PREFIXO <> 'REQ' AND " 
cQuery += "E1_SALDO   <> 0 AND "
cQuery += "E1_VENCTO  < '" + DtoS(dDataBase) + "' AND "

cQuery += "E1_FILIAL  = '" + xFilial("SE1") + "' AND "
cQuery += "D_E_L_E_T_ = ' '"
 
cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "qryInad", .F., .F.)

lRet := qryInad->TOTAL == 0

qryInad->(DbCloseArea())
DbSelectArea("JA2")

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc682BolsaบAutor  ณEduardo de Souza    บ Data ณ 25/Mai/2007 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se o aluno tem bolsa de estudos                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA682                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac682Bolsa(cNumra, cCodCur, cPerlet, cHabili, dVcto, nValor, aLog, nTipAlu, nNewBol)
Local aBolsa 	:= {0,0,0,0,"","","","N",0,0}
Local aClientes	:= {}
Local cMVSIMB1		:= GETMV("MV_SIMB1")
Local nMV_ACMULTA	:= GETMV("MV_ACMULTA")
Local nMV_TXPER 	:= GETMV("MV_TXPER")
Local nCount		:= 0
Local nParcial		:= 0
Local aValTitulo
Local aBaixa
Local cTitulo		:= ""
Local aAreaJC5		:= JC5->(GetArea())
Local aAreaSA1		:= SA1->(GetArea())
Local aAreaSE1
Local aAreaJA2
Local nVlrBol       := 0
Local cQuery        := ''
Local nPerBol       := 0
Local nBolsa		:= 0

JB5->(dbSetOrder(1)) //JB5_FILIAL+JB5_CODCUR+JB5_PERLET+JB5_HABILI+JB5_PARCEL
JA2->(dbSetOrder(1))
JA2->(DbSeek(xFilial("JA2")+cNumra))
JC5->(dbSetOrder(1))
JC5->(dbSeek(xFilial("JC5")+cNumRA))

WHILE JC5->JC5_FILIAL == xFilial("JC5") .and. JC5->JC5_NUMRA == cNumRA .and. ! JC5->(Eof())    
	If Empty(JC5->JC5_CURSO) .or. alltrim(JC5->JC5_CURSO) == alltrim(cCodCur)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe a bolsa ainda for valida ou nao houver validade informada, realiza o descontoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู							
		IF JC5->JC5_DTVAL1 <= dVcto .and. JC5->JC5_DTVAL2 >= dVcto .Or. (Empty(JC5->JC5_DTVAL1) .And. Empty(JC5->JC5_DTVAL2))
			JC4->(dBSeek(xFilial("JC4")+JC5->JC5_TIPBOL))
			IF JC4->JC4_TPCONV $ "3|4" //3=Fies; 4=Profae
				aBolsa[__PERFIES] += JC5->JC5_PERBOL
				aBolsa[__VLFIES]  += JC5->JC5_VLRBOL
			Elseif JC4->JC4_TPCONV == "5" 
		   		aBolsa[__PERPROU] += JC5->JC5_PERBOL
				aBolsa[__VLPROU]  += JC5->JC5_VLRBOL 
			Elseif ! JC4->JC4_TPCONV == "2" .or. Empty(JC5->JC5_CLIENT) .or. Empty(JC5->JC5_LOJA)
				aBolsa[__PERBOLSA] += JC5->JC5_PERBOL
				aBolsa[__VLBOLSA]  += JC5->JC5_VLRBOL
			Else
				if JC4->JC4_TPCONV $ "2" //Se for bolsa "Tipo Empresa", adiciona o quinto valor do array como "2" para indicar que esse cliente eh "Cliente Empresa"
					aadd(aClientes,{JC5->JC5_CLIENT,JC5->JC5_LOJA,JC5->JC5_PERBOL,JC5->JC5_VLRBOL, "2"}) //O quinto valor do array indica que: 1=Cliente Aluno; 2=Cliente Empresa
				else
					aadd(aClientes,{JC5->JC5_CLIENT,JC5->JC5_LOJA,JC5->JC5_PERBOL,JC5->JC5_VLRBOL, "1", SE1->(RECNO())}) //O quinto valor do array indica que: 1=Cliente Aluno; 2=Cliente Empresa
				endif
			EndIF

			aBolsa[__LIQBRU] := JC4->JC4_LIQBRU
			aBolsa[__CONVEN] := JC4->JC4_CONVEN
			aBolsa[__BXAUT]  += JC4->JC4_BAIXA

			If Empty(Alltrim(JC5->JC5_MATR)) .Or. JC5->JC5_MATR == "1" //Permite gerar matricula com valor da bolsa
				aBolsa[__VLBXMAT] := "S"
			Endif
		ENDIF
	ENDIF
	JC5->(dBSkip())
ENDDO

If SE1->(E1_CLIENTE + E1_LOJA) == JA2->JA2_ClIENT+JA2->JA2_LOJA
	aadd(aClientes,{JA2->JA2_CLIENT,JA2->JA2_LOJA,100,0, "1", SE1->(RECNO())}) //O quinto valor do array indica que: 1=Cliente Aluno; 2=Cliente Empresa
EndIf	
For nCount := 1 to Len(aClientes)
	SA1->(dBSeek(xFilial("SA1")+aClientes[nCount][1]+aClientes[nCount][2]))
	If aClientes[nCount][1]+aClientes[nCount][2] == JA2->JA2_ClIENT+JA2->JA2_LOJA // Define o valor do titulo antes de gerar o resto dos campos
		//Sendo o mesmo array, deve localizar o registro
		SE1->(DbGoto(aClientes[nCount][6]))
		If RecLock("SE1",.F.)
			SE1->E1_VALOR	:= nValor-nParcial
			SE1->E1_VLMULTA	:= ((nMV_ACMULTA / 100) * (nValor-nParcial))
			SE1->E1_VALJUR	:= ((nMV_TXPER / 100) * (nValor-nParcial))
			SE1->E1_SALDO	:= nValor-nParcial
			SE1->E1_VLCRUZ	:= nValor-nParcial
			SE1->(MsUnlock())
		Endif
	Endif
		/*If A682GrvSE1(cNumra, SE1->E1_NRDOC, dVcto, @nNewBol)
			SE1->E1_VALOR	:= aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)
			SE1->E1_VLMULTA	:= ((nMV_ACMULTA / 100) * (aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)))
			SE1->E1_VALJUR	:= ((nMV_TXPER / 100) * (aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)))
			SE1->E1_SALDO	:= aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)
			SE1->E1_VLCRUZ	:= aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor)
			nParcial += (aClientes[nCount][4]+((aClientes[nCount][3]/100)*nValor))
			aAdd( aLog, { cNumRa, cCodCur, Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_DESC"), StrZero( Val(cPerlet)+if( nTipAlu == 1, 0, 1 ), nTamPerlet ), STR0076+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)+"." } ) // " Titulo Gerado ccm Sucesso : "
		Endif
	EndIf*/
	RecLock("SE1",.F.)
	If JB5->(DbSeek(xFilial("JB5")+cCodCur+StrZero( Val(cPerlet)+if( nTipAlu == 1, 0, 1 ), nTamPerlet )+cHabili+"01"))
		// Tem de ficar aqui pq o desconto por percentual e calculado sobre o valor E1_VALOR
		
		If ! Empty(JB5->JB5_PAGTO1)
			SE1->E1_DTDESC1  := RetData(dVcto,JB5->JB5_PAGTO1,JB5->JB5_TPPAG1,Posicione("JAR",1,xFilial("JAR")+cCodCur+cPerlet+cHabili,"JAR_CALACA"))    
			SE1->E1_DESCON1 := Iif(Empty(JB5->JB5_PERC1),Iif(JB5->JB5_DESC1 > SE1->E1_VALOR, SE1->E1_VALOR, JB5->JB5_DESC1 ),((JB5->JB5_PERC1/100) * SE1->E1_VALOR))
		EndIF                          			
		If ! Empty(JB5->JB5_PAGTO2)
			SE1->E1_DTDESC2 := RetData(dVcto,JB5->JB5_PAGTO2,JB5->JB5_TPPAG2,Posicione("JAR",1,xFilial("JAR")+cCodCur+cPerlet+cHabili,"JAR_CALACA"))
			SE1->E1_DESCON2 := Iif(Empty(JB5->JB5_PERC2),Iif(JB5->JB5_DESC2 > SE1->E1_VALOR, SE1->E1_VALOR, JB5->JB5_DESC2 ),((JB5->JB5_PERC2/100) * SE1->E1_VALOR))
		EndIf
		
		If ! Empty(JB5->JB5_PAGTO3)
			SE1->E1_DTDESC3 := RetData(dVcto,JB5->JB5_PAGTO3,JB5->JB5_TPPAG3, Posicione("JAR",1,xFilial("JAR")+cCodCur+cPerlet+cHabili,"JAR_CALACA"))
			SE1->E1_DESCON3 := Iif(Empty(JB5->JB5_PERC3),Iif(JB5->JB5_DESC3 > SE1->E1_VALOR, SE1->E1_VALOR, JB5->JB5_DESC3 ),((JB5->JB5_PERC3/100) * SE1->E1_VALOR))
		EndIf
	Endif	
		
	If aClientes[nCount][1]+aClientes[nCount][2] == JA2->JA2_ClIENT+JA2->JA2_LOJA
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe bolsa nao e do tipo Empresa, coleta todos as bolsas que aceitam matricula e estao com a vigencia dentro do vencimento do tituloณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		if aClientes[nCount][5] <> "2" 
			cQuery := " SELECT JC5.JC5_PERBOL PERBOL, JC5.JC5_VLRBOL VLRBOL, JC4.JC4_LIQBRU LIQBRU "
			cQuery += " FROM " + retsqlname('JC5') + " JC5, " + retsqlname('JC4') + " JC4 "
			cQuery += " WHERE JC5.JC5_FILIAL = '" + xFilial('JC5') + "' " 
			cQuery += " AND JC4.JC4_FILIAL   = '" + xFilial('JC4') + "' " 
			cQuery += " AND JC5.JC5_NUMRA    = '" + cNumRa + "' " 
			cQuery += " AND JC5.JC5_DTVAL1  <= '" + DTOS(SE1->E1_VENCTO) + "' " 
			cQuery += " AND JC5.JC5_DTVAL2  >= '" + DTOS(SE1->E1_VENCTO) + "' " 
			cQuery += " AND JC5.JC5_CURSO  = '" + alltrim(cCodCur) + "' "
			cQuery += " AND JC5.JC5_MATR <> '2' " 
			cQuery += " AND JC5.JC5_TIPBOL = JC4.JC4_COD " 
			cQuery += " AND JC4.JC4_TPCONV = '1' "  
			cQuery += " AND JC4.D_E_L_E_T_ <> '*'"  
			cQuery += " AND JC5.D_E_L_E_T_ <> '*'" 
			cQuery := ChangeQuery(cQuery)
			iif(Select('QRYBOL')>0,QRYBOL->(dbCloseArea()),Nil)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "QRYBOL", .F., .F.)
			While QRYBOL->(!Eof())
				nVlrBol += QRYBOL->VLRBOL + ((QRYBOL->PERBOL/100) * nValor)
				nBolsa  += QRYBOL->VLRBOL
				nPerBol += QRYBOL->PERBOL
				QRYBOL->(dbSkip())
			endDo
			
			SE1->E1_VLBOLSA := nVlrBol //aBolsa[__VLBOLSA] + ((aBolsa[__PERBOLSA]/100)*if(aBolsa[__LIQBRU]=="1",nValor-SE1->E1_DESCON1,nValor))
			
			//Fecha Area da query
			iif(Select('QRYBOL')>0,QRYBOL->(dbCloseArea()),Nil)
                                    			
			SE1->E1_VLFIES :=  aBolsa[__VLFIES] + ((aBolsa[__PERFIES]/100)*if(aBolsa[__LIQBRU]=="1",nValor-SE1->E1_DESCON1,nValor))
			If lProu  
				SE1->E1_VLPROU :=  aBolsa[__VLPROU] + ((aBolsa[__PERPROU]/100)*if(aBolsa[__LIQBRU]=="1",nValor-SE1->E1_DESCON1,nValor))	
			Endif
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณDefine o Campo SE1->E1_HISTณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If aBolsa[__PERFIES] > 0 .and. nPerBol > 0 	//Verifica se possui FIES e BOLSA incluidos como Porcentagem
				SE1->E1_HIST   := STR0077+AllTrim(STR(aBolsa[__PERFIES],3,0))+'% / ' + STR0078+AllTrim(STR(nPerBol,3,0))+'%' //'Fies ###%' / 'Bolsa ###% '
			ElseIf aBolsa[__VLFIES] > 0 .and. nBolsa > 0 //Verifica se possui FIES e BOLSA incluidos como Valor
				SE1->E1_HIST   := STR0077+cMVSIMB1+" "+AllTrim(STR(aBolsa[__VLFIES],15,2))+ ' / ' +STR0078+cMVSIMB1+" "+AllTrim(STR(nBolsa,15,2)) //'Fies '###' / ''Bolsa '###
			ElseIf aBolsa[__PERFIES] > 0 .and. nBolsa > 0 	//Verifica se possui FIES incluido como porcentagem e BOLSA como valor
				SE1->E1_HIST   := STR0077+AllTrim(STR(aBolsa[__PERFIES],3,0))+'% / ' + STR0078+cMVSIMB1+" "+AllTrim(STR(nBolsa,15,2)) //'Fies '###' / ''Bolsa '###
			ElseIf nPerBol > 0 .and. aBolsa[__VLFIES] > 0 	//Verifica se possui BOLSA incluido como porcentagem e FIES como valor										
				SE1->E1_HIST   := STR0078+AllTrim(STR(nPerBol,3,0))+'% / ' + STR0077+cMVSIMB1+" "+AllTrim(STR(aBolsa[__VLFIES],15,2)) //'Fies '###' / ''Bolsa '###										
			ElseIf aBolsa[__PERFIES] > 0
				SE1->E1_HIST   := STR0077+AllTrim(STR(aBolsa[__PERFIES],3,0))+'%' //'Fies '
			Elseif aBolsa[__VLFIES] > 0
				SE1->E1_HIST   := STR0077+cMVSIMB1+" "+AllTrim(STR(aBolsa[__VLFIES],15,2)) //'Fies '
			ElseIf nPerBol > 0
				SE1->E1_HIST   := STR0078+AllTrim(STR(nPerBol,3,0))+'%' //'Bolsa % '
			ElseIf nBolsa > 0
				SE1->E1_HIST   := STR0078+cMVSIMB1+" "+AllTrim(STR(nBolsa,15,2)) //'Bolsa '
			Else
				SE1->E1_HIST := ''
			EndIf
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณZera variaveisณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nVlrBol := 0
			nBolsa  := 0
			nPerBol := 0
		endif                       
	EndIf	
	//Se Baixa Automatica e Bolsa 100% baixa os titulos
	If ( "1"$aBolsa[__BXAUT] ) .and. ( SE1->E1_VLBOLSA + SE1->E1_VLFIES = SE1->E1_VALOR .or. ;
		 Iif(aClientes[nCount][5] == "2",aClientes[nCount][3] == 100 .or. aClientes[nCount][4] >= SE1->E1_VALOR, .F.)) //Se for bolsa empresa, verifica se teve 100%
		SE1->(MsUnlock())
	    If aBolsa[__VLBXMAT] == "S" //Existe alguma bolsa que pode ser baixada na parcela de matricula
		    aAreaSA1	:= SA1->( GetArea() )
		    aAreaSE1	:= SE1->( GetArea() )
		    aAreaJA2	:= JA2->( GetArea() )
		    aAreaJBE	:= JBE->( GetArea() )
	    	aValTitulo := {0,0,0}
			aBaixa 	   := {"DAC", "", "", "", SE1->E1_EMISSAO, SE1->E1_EMISSAO, "BAIXA REF - "+SE1->E1_HIST,SE1->E1_VALOR,0,0,0,0}
			cTitulo    := FaBaixaCR(aValTitulo,aBaixa,.F.,.F.,.F.)
			FA070Aca()					
			SA1->( RestArea( aAreaSA1 ) )
			SE1->( RestArea( aAreaSE1 ) )
			JA2->( RestArea( aAreaJA2 ) )
		Else
		    aAreaSA1	:= SA1->( GetArea() )
		    aAreaSE1	:= SE1->( GetArea() )
		    aAreaJA2	:= JA2->( GetArea() )
	    	aValTitulo := {0,0,0}
			aBaixa 	   := {"DAC", "", "", "", SE1->E1_EMISSAO, SE1->E1_EMISSAO, "BAIXA REF - "+SE1->E1_HIST,SE1->E1_VALOR,0,0,0,0}
			cTitulo    := FaBaixaCR(aValTitulo,aBaixa,.F.,.F.,.F.)
			FA070Aca()				
			SA1->( RestArea( aAreaSA1 ) )
			SE1->( RestArea( aAreaSE1 ) )
			JA2->( RestArea( aAreaJA2 ) )
		Endif
	Else
		SE1->(MsUnlock())
	Endif
	
Next nCount

JC5->(RestArea(aAreaJC5))
SA1->(RestArea(aAreaSA1))

Return

            
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682PerPlบAutor  ณCesar A. Bianchi    บ Data ณ  09/06/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna qual o periodo letivo do curso, conforme parametrosบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - GESTAO EDUCACIONAL                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function Ac682PerPl( cCurVig, cAno, cPeriodo )
Local cPerlet  := ''
Local aArea    := getArea()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona no perlet do cursoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('JAR')
JAR->(dbSetOrder(2))
if JAR->(dbSeek(xFilial('JAR')+cAno+cPeriodo+cCurVig))    
    cPerlet  := alltrim(JAR->JAR_PERLET) 
endif	

RestArea(aArea)
Return cPerLet       

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682ProPeบAutor  ณCesar A. Bianchi    บ Data ณ  23/06/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Obtem o proximo periodo letivo do curso, quando nao for o  บฑฑ
ฑฑบ          ณ ultimo, conforme parametros disponiveis.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Ac682ProPe( cCurVig, cAno, cPeriodo )
Local aArea   := getArea()
Local cQuery  := ''
Local aCmpTRB := {}
Local cArqTRB := ''
Local cIndTRB := ''
Local aRet    := {'',''}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o arquivo auxiliar temporario e seta os seus indicesณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Aadd( aCmpTRB, {"ANOLET","C",4,0})
Aadd( aCmpTRB, {"PERLET","C",2,0 })
Aadd( aCmpTRB, {"PERIOD","C",2,0 })

cArqTRB := CriaTrab(aCmpTRB, .T.)		
dbUseArea(.T.,,cArqTRB,"TRB",.F.)
		
cIndTRB := CriaTrab(Nil, .F.)
IndRegua("TRB",cIndTRB,"ANOLET + PERIOD",,,'Indexando')
dbClearIndex()
dbSetIndex(cIndTRB + OrdBagExt())                         

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os periodos da JAR, separando-os da habilitacaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT DISTINCT JAR.JAR_ANOLET ANOLET, JAR.JAR_PERIOD PERIOD, JAR.JAR_PERLET PERLET FROM "
cQuery += retsqlname('JAR') + " JAR "
cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial('JAR') + "' "
cQuery += " AND JAR.JAR_CODCUR = '" + cCurVig + "' " 
cQuery += " AND JAR.D_E_L_E_T_ <> '*' " 
cQuery := ChangeQuery(cQuery)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAbre area QRYJARณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(Select('QRYJAR')>0,QRYJAR->(dbCloseArea()),Nil) 
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "QRYJAR", .F., .F.)
QRYJAR->(dbGoTop())                                                     

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGrava area QRYJAR no arquivo de trabalho TRBณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While QRYJAR->(!Eof())
    RecLock('TRB',.T.)
    TRB->ANOLET := alltrim(QRYJAR->ANOLET)
    TRB->PERLET := alltrim(QRYJAR->PERLET)
    TRB->PERIOD := alltrim(QRYJAR->PERIOD)
    TRB->(msUnlock())
	QRYJAR->(dbSkip())
endDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณLocaliza qual o proximo perlet dando um seek no atual e um skip para o proximoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
TRB->(dbSetOrder(1))
TRB->(dbGoTop())
if TRB->(dbSeek(cAno+cPeriodo)) .and. TRB->(!Eof())
	 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPula para o proximo itemณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	TRB->(dbSkip())	
  	aRet := {TRB->ANOLET,TRB->PERLET}


elseif TRB->(dbSeek(cAno+cPeriodo))

	//Caso seja o utlimo PERLET, nao da o Skip e retorna ele mesmo.
	aRet := {TRB->ANOLET,TRB->PERLET}

endif
                                                     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFecha as areasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(Select('QRYJAR')>0,QRYJAR->(dbCloseArea()),Nil) 
iif(Select('TRB')>0,TRB->(dbCloseArea()),Nil)  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExclui o arquivo de trabalho + indiceณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Iif(File(cArqTRB + GetDBExtension()),FErase(cArqTRB + GetDBExtension()) ,Nil)
Iif(File(cIndTRB + OrdBagExt())     ,FErase(cIndTRB + OrdBagExt()     ) ,Nil)
            
            
RestArea(aArea)
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682FiHabบAutor  ณCesar A Bianchi     บ Data ณ  23/06/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExibe  os itens da GetDados Por habilitacao. Oculta/Exibe asบฑฑ
ฑฑบ          ณcolunas de CodHabili + DescHabili, e seta o valor a cobrar  บฑฑ
ฑฑบ          ณconforme o PRIMEIRO REGISTRO da JB5, quando nao filtra Hab. บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณMP811 - Gestao Educacional                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function AC682FiHab(aParms,lFiltra)
Local aArea     := getArea() 
Local aAreaPE   := {}
Local k         := 0
Local i			:= 0
Local cAnoLet   := aParms[1] 
Local cPerAno   := aParms[2]
Local cGrupoFil := aParms[3]
Local cCursoFil := aParms[4]
Local cUnidFil  := aParms[5]
Local cTurnoFil := aParms[6]
Local cNaoCic   := aParms[7] 
Local aCamposUsr := {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega o vetor aCampos, conforme "filtra habilitacao" = SIM/NAOณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aCampos := {}
aHeader := {}
aCols   := {}   
IF oGetD <> nil
	oGetD := nil
	MsFreeObj(oDlgOpcao,.f.)
	oDlgOpcao:Refresh()
EndIf
if lFiltra
	aAdd( aCampos, { "JAH_CHECK" , "'LBOK'"		, " " } )
	aAdd( aCampos, { "JAH_CODIGO", ""			, STR0031 } )	      //Cur.Vigente
	aAdd( aCampos, { "JAH_DESC"  , ""			, STR0032} )          //Descricao 
	aAdd( aCampos, { "JAR_HABILI", ""			, STR0079} )          //Habilitacao
	aAdd( aCampos, { "JDK_DESC"  , ""			, STR0080} )          //Desc. Habilitacao
	aAdd( aCampos, { "JAH_DUNID" , ""			, STR0033 } )	      //Unidade
	aAdd( aCampos, { "JAH_TURNO" , ""			, STR0034 } )	      //Turno
	aAdd( aCampos, { "JAR_PERLET", ""			, STR0035 } )	      //S้rie
	aAdd( aCampos, { "JB5_DESC1" , "0"			, STR0036 } )         //Ultimo valor
	aAdd( aCampos, { "JB5_VALOR" , "0"			, STR0037 } )         //Valor a cobrar
else
	aAdd( aCampos, { "JAH_CHECK" , "'LBOK'"		, " " } )
	aAdd( aCampos, { "JAH_CODIGO", ""			, STR0031 } )	      //Cur.Vigente
	aAdd( aCampos, { "JAH_DESC"  , ""			, STR0032} )          //Descricao 
	aAdd( aCampos, { "JAH_DUNID" , ""			, STR0033 } )	      //Unidade
	aAdd( aCampos, { "JAH_TURNO" , ""			, STR0034 } )	      //Turno
	aAdd( aCampos, { "JAR_PERLET", ""			, STR0035 } )	      //S้rie
	aAdd( aCampos, { "JB5_DESC1" , "0"			, STR0036 } )         //Ultimo valor
	aAdd( aCampos, { "JB5_VALOR" , "0"			, STR0037 } )         //Valor a cobrar
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPonto de Entrada que permite o usuแrio adicionar campos de usuแrio na tela, que serใoณ
//ณtratados e gravados no ponto de entrada AC682Grv.                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock( "Ac682Cpo" )
	aAreaPE := getArea()
	aCamposUsr := ExecBlock( "Ac682Cpo", .F., .F.)
	for k := 1 to len( aCamposUsr )
		aAdd(aCampos,{aCamposUsr[k,1], aCamposUsr[k,2], aCamposUsr[k,3]})
	next k              
	restArea(aAreaPE)
Endif   
   
SX3->( dbSetOrder(2) )
for i := 1 to len( aCampos )
	if SX3->( dbSeek( aCampos[i,1] ) )
		aAdd( aHeader, {	aCampos[i,3],;
		SX3->X3_CAMPO,;
		SX3->X3_PICTURE,;
		SX3->X3_TAMANHO,;
		SX3->X3_DECIMAL,;
		SX3->X3_VALID,;
		SX3->X3_USADO,;
		SX3->X3_TIPO,;
		SX3->X3_ARQUIVO,;
		SX3->X3_CONTEXT,;
		SX3->X3_CBOX,;
		aCampos[i,2],;
		"" })
	endif
next i  
  
aAdd( aCols, Array(Len(aHeader)+1) )
for i := 1 to len( aHeader )
	if Alltrim(aHeader[i,12]) == "JAH_MANDIC"
		aCols[1,i] := CriaVar(aHeader[i,12])
	endif
	aCols[1,i] := &( aHeader[i,12] )
next i
aCols[1,len(aHeader)+1] := .F.
                     
DBSELECTAREA("JAH")
DBSELECTAREA("JB5")
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega a getDados e atualiza itensณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู   

If oGetD == nil 
	oGetD := MsNewGetDados():New(100             , 2           , 215          , 365         , GD_INSERT+GD_DELETE+GD_UPDATE  ,,,, {"JAH_CHECK","JB5_VALOR"},          ,500,           ,            ,,oDlgOpcao, aHeader, aCols )
EndIf
AC682Cursos( oGetD, cAnoLet, cPerAno, cGrupoFil, cCursoFil, cUnidFil, cTurnoFil,        , cNaoCic )
oGetD:oBrowse:Refresh()
oDlgOpcao:Refresh()


                                                                                                 
RestArea(aArea)
Return    
   
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC682BEmp บAutor  ณCesar A. Bianchi    บ Data ณ  01/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera os titulos de bolsa empresa para o aluno, caso possua  บฑฑ
ฑฑบ          ณe retorna o total gerado, para ser abatido na gera็ใo do ti บฑฑ 
ฑฑบ          ณtulo do aluno.                                              บฑฑ 
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Gera Matricula Antecipada     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ac682BEmp(cNumra,cQryTit,cCodCur,cProxPer,dDtVcto,nNewBol,cTipCur,nVlrDig,cHabili, aLog, nTipAlu)
Local nVlrGerado  := 0
Local nValorTot   := 0
Local cSE1NUM     := ''
Local cSE1Parcela := Iif(GetMv("MV_1DUP") == '1',StrZero(1,TamSx3("E1_PARCELA")[1]), "A")
Local cSE1TIPO    := "BOL"
Local cSE1NRDOC   := ''
Local cCodCli     := Posicione('JA2',1,xFilial('JA2')+cNumRa,'JA2_CLIENT')
Local cNomeCli    := Posicione('SA1',1,xFilial('SA1')+cCodCli,'A1_NOME')
Local cLojaCli    := Posicione('SA1',1,xFilial('SA1')+cCodCli,'A1_LOJA')


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona as Bolsas Empresa que o aluno possui, que incidem sobre a matricula e que estao no periodo validoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT JC5.JC5_PERBOL PERBOL, JC5.JC5_VLRBOL VLRBOL, JC4.JC4_LIQBRU LIQBRU, JC5.JC5_CLIENT CLIENTE, JC4.JC4_TPCONV TIPOBOL "
cQuery += " FROM " + retsqlname('JC5') + " JC5, " + retsqlname('JC4') + " JC4 "
cQuery += " WHERE JC5.JC5_FILIAL = '" + xFilial('JC5') + "' "
cQuery += " AND JC4.JC4_FILIAL   = '" + xFilial('JC4') + "' "
cQuery += " AND JC5.JC5_NUMRA    = '" + cNumRa + "' "
cQuery += " AND JC5.JC5_DTVAL1  <= '" + DTOS(dDtVcto)  + "' "
cQuery += " AND JC5.JC5_DTVAL2  >= '" + DTOS(dDtVcto)  + "' "
cQuery += " AND JC5.JC5_MATR <> '2' "
cQuery += " AND JC5.JC5_CURSO  = '" + alltrim(cCodCur) + "' "
cQuery += " AND JC4.JC4_TPCONV = '2' "  
cQuery += " AND JC5.JC5_TIPBOL = JC4.JC4_COD "
cQuery += " AND JC4.D_E_L_E_T_ <> '*' "
cQuery += " AND JC5.D_E_L_E_T_ <> '*' "
cQuery += " ORDER BY JC4.JC4_TPCONV "
cQuery := ChangeQuery(cQuery)
iif(Select('QRYBLS')>0,QRYBLS->(dbCloseArea()),Nil)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "QRYBLS", .F., .F.)
 
cCodCli  := QRYBLS->CLIENTE
cNomeCli := Posicione('SA1',1,xFilial('SA1')+cCodCli,'A1_NOME')
cLojaCli := Posicione('SA1',1,xFilial('SA1')+cCodCli,'A1_LOJA')
                                       
While QRYBLS->(!Eof()) 	
 	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta os titulos a serem gerados para o aluno. Caso o parametro esteja em branco, funcao eh finalizadaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If alltrim(cQryTit) == ''
		Return
	else
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryTit), "QRYTIT", .F., .F.)
	    While QRYTIT->(!Eof())
	    	                		
			//Calcula o valor do titulo x o percentual definido no calend financeiro
			nValorTot := (QRYTIT->PERC * IIf(QRYTIT->VALOR == nVlrDig, QRYTIT->VALOR, nVlrDig)) / 100                       
			//Calcula o valor da Bolsa
			nValorTot := (QRYBLS->VLRBOL + ((QRYBLS->PERBOL/100) * if(QRYBLS->LIQBRU=="1",nValorTot-0/*SE1->E1_DESCON1*/,nValorTot)))
			          
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVariavel de retorno a abater no titulo do alunoณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			nVlrGerado += nValorTot
			
			// caso a geracao de boletos seja para cursos que a matricula nao ้ ciclica o titulo serแ gerado
			// com o nrdoc sem o periodo letivo, para que a rotina de promocao saiba diferenciar.
			if !lNaoCic .or. alltrim(cTipCur) == '2'
				cSE1NRDOC := cCodCur + cProxPer
			else
				cSE1NRDOC := cCodCur
			endif
			
			cSE1NUM := GETSX8NUM("SE1","E1_NUM")"
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณGera os titulos, conforme itensณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			RecLock('SE1',.T.)
			SE1->E1_FILIAL  	:= xFilial("SE1")
			SE1->E1_PREFIXO 	:= cPrefixBol
			SE1->E1_NUM     	:= cSE1NUM
			SE1->E1_PARCELA 	:= cSE1PARCELA
			SE1->E1_TIPO    	:= cSE1TIPO
			SE1->E1_CLIENTE 	:= cCodCli
			SE1->E1_LOJA    	:= cLojaCli
			SE1->E1_NATUREZ 	:= &(GetMV("MV_ACNATMT"))
			SE1->E1_NOMCLI 		:= cNomeCli
			SE1->E1_EMISSAO		:= dDataBase
			SE1->E1_VENCTO 		:= dDtVcto
			SE1->E1_VENCREA		:= DataValida( SE1->E1_VENCTO, .T. )
			SE1->E1_EMIS1  		:= SE1->E1_EMISSAO
			SE1->E1_VENCORI		:= SE1->E1_VENCTO
			SE1->E1_NUMRA  		:= cNumRa
			SE1->E1_NRDOC  		:= cSE1NRDOC
			SE1->E1_MOEDA  		:= 1
			SE1->E1_OCORREN		:= '01'
			SE1->E1_STATUS 		:= 'A'
			SE1->E1_ORIGEM 		:= 'ACAA682'
			SE1->E1_FLUXO  		:= 'S'
			SE1->E1_SITUACA		:= '0'
			SE1->E1_MULTNAT		:= "2"
			SE1->E1_PORTADO		:= ""
			SE1->E1_AGEDEP		:= ""
			SE1->E1_CONTA		:= ""
			SE1->E1_SITUACA 	:= "0"
			SE1->E1_VALOR	    := nValorTot
			SE1->E1_VLMULTA		:= ((nMV_ACMULTA / 100) * nValorTot )
			SE1->E1_VALJUR		:= ((nMV_TXPER / 100) * nValorTot )
			SE1->E1_SALDO		:= SE1->E1_VALOR
			SE1->E1_VLCRUZ		:= SE1->E1_VALOR
			SE1->(MsUnlock())
			ConfirmSx8()	     
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica bolsa de estudosณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			AC682Bolsa(cNumRa, cCodCur, cProxPer, cHabili, dDtVcto,SE1->E1_VALOR, @aLog,nTipAlu, @nNewBol)//Existe bolsa para o aluno
			aAdd( aLog, { cNumRa,  cCodCur,  Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_DESC"), StrZero( Val(cProxPer)+if( nTipAlu == 1, 0, 1 ), nTamPerlet ), STR0076+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)+"." } ) // " Titulo Gerado ccm Sucesso : "
			
	    	QRYTIT->(dbSkip())   
	    				
	    	nNewBol++          
	
	    EndDo        

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณFecha area QRYTITณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		iif(Select('QRYTIT')>0,QRYTIT->(dbCloseArea()),Nil)		
	endif
	QRYBLS->(dbSkip())	
EndDo                

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFecha area QRYBOLณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
iif(Select('QRYBOL')>0,QRYBOL->(dbCloseArea()),Nil)
 
Return(nVlrGerado)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA682BolAltบAutor  ณCesar A. Bianchi    บ Data ณ  02/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza alteracao de valor de titulos que pertencam a bolsa บฑฑ
ฑฑบ          ณdo tipo empresa. Caso algum dos titulos tenha sido baixado  บฑฑ
ฑฑบ          ณentao aborta operacao pois novo valor nao podera ser rateadoบฑฑ
ฑฑบ          ณcom um titulo ja baixado.                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - Gera Mat. Antecipada          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A682BolAlt(cNumRa,nNovoValor,cNrDoc,cPrefixo,dDtVcto,nMV_ACMULTA,nMV_TXPER,cCODCUR,cPERLET,cHABILI,aLog,nTipAlu,nNewBol,nTemBol,nTamE1Pre,nTamE1Num)
Local aArea     := getArea()
Local cQuery    := ''
Local lBaixado  := .F.
Local cMens     := 'Nใo ้ possivel realizar o rateio do novo valor a ser cobrado entre tํtulos de bolsa empresa que realizam o desconto atrav้s do campo "Valor Bolsa" - JC5_VLRBOL. O tํtulo nใo serแ alterado.'
Local nValorPer := ''
Local nTotGera  := 0
Local cCliAlu   := ''
Local lContinue := .T.
Local cBoleto   := ''

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona os titulos de mat do aluno para avaliar se nenhum foi baixado ou enviado a banco aindaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := " SELECT COUNT(*) TOTAL FROM " + retsqlname('SE1') + " SE1 "
cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "' " 
cQuery += " AND SE1.E1_NUMRA = '" + cNumRa + "' " 
cQuery += " AND SE1.E1_NRDOC = '" + cNrDoc + "' " 
cQuery += " AND SE1.E1_PREFIXO = '" + cPrefixo + "' "
cQuery += " AND (SE1.E1_PORTADO <> ' ' OR SE1.E1_SALDO <> SE1.E1_VALOR OR SE1.E1_BAIXA <> ' ')
cQuery += " AND SE1.D_E_L_E_T_ <> '*'  "
cQuery := ChangeQuery(cQuery)
iif(Select('QRYSE1')>0,QRYSE1->(dbCloseArea()),Nil)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "QRYSE1", .F., .F.) 
lBaixado := iif(QRYSE1->TOTAL > 0,.T.,.F.)
iif(Select('QRYSE1')>0,QRYSE1->(dbCloseArea()),Nil)
                                        
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCaso todos os titulos ainda estejam em condicao de alteracao ณ          
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if !lBaixado .and. nNovoValor > 0
	cQuery := " SELECT SE1.E1_PREFIXO PREFIXO, SE1.E1_NUM NRO, SE1.E1_PARCELA PARCEL, SE1.E1_TIPO TIPO, "
	cQuery += " JC5.JC5_CLIENT CODCLI, JC5.JC5_PERBOL PERBOL, JC5.JC5_VLRBOL VLRBOL " 
	cQuery += " FROM " + retsqlname('JC5') + " JC5, " + retsqlname('JC4') + " JC4, " + retsqlname('SE1') + " SE1 "
	cQuery += " WHERE JC5.JC5_FILIAL = '" + xFilial('JC5') + "' "
	cQuery += " AND JC4.JC4_FILIAL = '" + xFilial('JC4') + "' "
	cQuery += " AND SE1.E1_FILIAL = '" + xFilial('SE1') + "' "
	cQuery += " AND SE1.E1_CLIENTE = JC5.JC5_CLIENT "
	cQuery += " AND SE1.E1_LOJA = JC5.JC5_LOJA " 
	cQuery += " AND SE1.E1_NUMRA  = '" + cNumRa + "' "
	cQuery += " AND SE1.E1_PREFIXO = '" + cPrefixo + "' "
	cQuery += " AND SE1.E1_PORTADO = ' ' " 
	cQuery += " AND SE1.E1_BAIXA = ' ' " 
	cQuery += " AND SE1.E1_SALDO = SE1.E1_VALOR " 
	cQuery += " AND SE1.E1_NRDOC = '" + cNrDoc + "' " 
	cQuery += " AND JC5.JC5_NUMRA = '" + cNumRa + "' " 
	cQuery += " AND JC5.JC5_MATR <> '2'" 
	cQuery += " AND JC5.JC5_TIPBOL = JC4.JC4_COD " 
	cQuery += " AND JC4.JC4_TPCONV = '2' "            
	cQuery += " AND JC4.D_E_L_E_T_ <> '*' " 
    cQuery += " AND JC5.D_E_L_E_T_ <> '*' " 
 	cQuery += " AND SE1.D_E_L_E_T_ <> '*' " 
 	cQuery := ChangeQuery(cQuery)
 	iif(Select('QRYBOL')>0,QRYBOL->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "QRYBOL", .F., .F.)
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAltera valor do titulo conforme percentualณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea('SE1')
	SE1->(dbSetOrder(1))
	While QRYBOL->(!Eof())
		if QRYBOL->VLRBOL <= 0 .and. QRYBOL->PERBOL > 0
			nValorPer := ((QRYBOL->PERBOL * nNovoValor) / 100)
			if SE1->(dbSeek(xFilial('SE1')+QRYBOL->PREFIXO+QRYBOL->NRO+QRYBOL->PARCEL+QRYBOL->TIPO))
				
				RecLock('SE1',.F.)
				SE1->E1_VENCTO 		:= dDtVcto
				SE1->E1_VENCREA		:= DataValida( SE1->E1_VENCTO, .T. )
				SE1->E1_VENCORI		:= SE1->E1_VENCTO
				SE1->E1_VENCTO      := iif(ValType(dDtVct)=='C',CTOD(dDtVct),dDtVcT)
				SE1->E1_VALOR	    := nValorPer
				SE1->E1_VLMULTA		:= ((nMV_ACMULTA / 100) * nValorPer )
				SE1->E1_VALJUR		:= ((nMV_TXPER / 100) * nValorPer )
				SE1->E1_SALDO		:= SE1->E1_VALOR
				SE1->E1_VLCRUZ		:= SE1->E1_VALOR
				SE1->(MsUnlock()) 
				
				nTotGera += nValorPer
				nTemBol ++
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณControle do log de alteracaoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
				cBoleto := QRYBOL->PREFIXO+QRYBOL->NRO+QRYBOL->PARCEL+QRYBOL->TIPO
				aAdd( aLog, { cNumRa,  cCodCur,  Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_DESC"), StrZero( Val(cPerlet)+if( nTipAlu == 1, 0, 1 ), nTamPerlet ), STR0058+ substr(cBoleto,1,nTamE1Pre)+"-"+substr(cBoleto,nTamE1Pre+1,nTamE1Num) +"." } ) // "Titulo Alterado com Sucesso : "
			endif
		else
		   	Aviso('Aten็ใo',cMens,{'OK'})
		   	lContinue := .F.
		endif
		QRYBOL->(dbSkip())
	EndDo
 	iif(Select('QRYBOL')>0,QRYBOL->(dbCloseArea()),Nil)
 	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณApos alterar as bolsas empresa, altera o titulo do aluno com o restante do rateioณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if nTotGera < nNovoValor .and. lContinue
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSeleciona o titulo do alunoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cCliAlu := Posicione('JA2',1,xFilial('JA2')+cNumRa,"JA2_CLIENT") 
		cQuery := " SELECT SE1.E1_PREFIXO PREFIXO, SE1.E1_NUM NRO, SE1.E1_PARCELA PARCEL, SE1.E1_TIPO TIPO "
		cQuery += " FROM " + retsqlname('SE1') + " SE1 "
		cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "' "
		cQuery += " AND SE1.E1_NUMRA = '" + cNumRa + "' " 
		cQuery += " AND SE1.E1_CLIENTE = '" + cCliAlu + "' " 
		cQuery += " AND SE1.E1_PREFIXO = '" + cPrefixo + "' " 
		cQuery += " AND SE1.E1_NRDOC = '" + cNrDoc + "' " 
		cQuery += " AND SE1.D_E_L_E_T_ <> '*' " 
		cQuery := ChangeQuery(cQuery)
		iif(Select('QRYBOL')>0,QRYBOL->(dbCloseArea()),Nil)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "QRYBOL", .F., .F.)
		 
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAltera o valorณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		dbSelectArea('SE1')
		SE1->(dbSetOrder(1))
		While QRYBOL->(!Eof())
			if SE1->(dbSeek(xFilial('SE1')+QRYBOL->PREFIXO+QRYBOL->NRO+QRYBOL->PARCEL+QRYBOL->TIPO))
				
				RecLock('SE1',.F.)
				SE1->E1_VENCTO 		:= dDtVcto
				SE1->E1_VENCREA		:= DataValida( SE1->E1_VENCTO, .T. )
				SE1->E1_VENCORI		:= SE1->E1_VENCTO
				SE1->E1_VENCTO      := iif(ValType(dDtVct)=='C',CTOD(dDtVct),dDtVcT)
				SE1->E1_VALOR	    := nNovoValor - nTotGera
				SE1->E1_VLMULTA		:= ((nMV_ACMULTA / 100) * nValorPer )
				SE1->E1_VALJUR		:= ((nMV_TXPER / 100) * nValorPer )
				SE1->E1_SALDO		:= SE1->E1_VALOR
				SE1->E1_VLCRUZ		:= SE1->E1_VALOR
				SE1->(MsUnlock()) 
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณControle do log de alteracaoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
				cBoleto := QRYBOL->PREFIXO+QRYBOL->NRO+QRYBOL->PARCEL+QRYBOL->TIPO
				aAdd( aLog, { cNumRa,  cCodCur,  Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_DESC"), StrZero( Val(cPerlet)+if( nTipAlu == 1, 0, 1 ), nTamPerlet ), STR0058+ substr(cBoleto,1,nTamE1Pre)+"-"+substr(cBoleto,nTamE1Pre+1,nTamE1Num) +"." } ) // "Titulo Alterado com Sucesso : "
			endif
			QRYBOL->(dbSkip())
		EndDo
	 	iif(Select('QRYBOL')>0,QRYBOL->(dbCloseArea()),Nil)
	 	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAjusta os campos de E1_HIST e E1_VLBOLSAณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	 	AC682Bolsa(cNumRa,cCODCUR,cPERLET,cHABILI,dDtVcto,SE1->E1_VALOR,aLog,nTipAlu,nNewBol)
	 	
	endif
endif                                          
 
RestArea(aArea)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX  บAutor  ณRafael Rodrigues    บ Data ณ 24/Jul/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza o ajuste do dicionario de dados                     บฑฑ
ฑฑบ          ณManter funcao sempre no final do fonte PRW                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA682                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AjustaSX()
Local cUsado
Local cReserv

SX3->( dbSetOrder(2) )
if SX3->( !dbSeek( "JAH_CHECK" ) )
	SX3->( dbSeek( "JAH_FILIAL" ) )
	cUsado	:= SX3->X3_USADO
	cReserv	:= SX3->X3_RESERV
	
	RecLock( "SX3", .T. )
	SX3->X3_ARQUIVO	:= "JAH"
	SX3->X3_ORDEM	:= "34"
	SX3->X3_CAMPO	:= "JAH_CHECK"
	SX3->X3_TIPO	:= "C"
	SX3->X3_TAMANHO	:= 2
	SX3->X3_DECIMAL	:= 0
	SX3->X3_DESCRIC	:= STR0049
	SX3->X3_DESCSPA	:= STR0049
	SX3->X3_DESCENG	:= STR0049
	SX3->X3_PICTURE	:= "@BMP"
	SX3->X3_USADO	:= cUsado
	SX3->X3_RELACAO	:= "'LBOK'"
	SX3->X3_NIVEL	:= 1
	SX3->X3_RESERV	:= cReserv
	SX3->X3_BROWSE	:= "N"
	SX3->X3_CONTEXT	:= "V"
	SX3->X3_WHEN	:= "AC682Mark()"
	SX3->( msUnlock() )
endif

Return
